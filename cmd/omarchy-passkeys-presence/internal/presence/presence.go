// Package presence collects the FIDO test of user presence from a physical
// keyboard: the user holds a key combination (Left Ctrl + Right Ctrl by default)
// together. Only devices attached to real hardware count; virtual input devices
// (uinput, Wayland virtual keyboards, uhid/BLE keyboards) live under
// /sys/devices/virtual or outside /sys/devices and are rejected.
package presence

import (
	"context"
	"encoding/binary"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"time"
	"unsafe"

	"golang.org/x/sys/unix"
)

const (
	evSyn         = 0x00
	evKey         = 0x01
	synDropped    = 3
	keyEsc        = 1
	keyLeftShift  = 42
	keyRightShift = 54
	keyMax        = 0x2ff
	eventSize     = 24 // struct input_event on 64-bit
)

var (
	ErrTimeout    = errors.New("presence: timed out")
	ErrDenied     = errors.New("presence: denied")
	ErrNoKeyboard = errors.New("presence: no physical keyboard")
)

// Keyboard is one physical keyboard that can confirm.
type Keyboard struct {
	Node string `json:"node"`
	Name string `json:"name"`
}

// Watcher waits for the confirm gesture on physical keyboards.
type Watcher struct {
	SysDir       string // /sys/class/input
	DevDir       string // /dev/input
	Timeout      time.Duration
	Combo        *Combo
	allowVirtual bool
}

// New returns a Watcher configured for live system paths.
func New(timeout time.Duration) *Watcher {
	return &Watcher{SysDir: "/sys/class/input", DevDir: "/dev/input", Timeout: timeout}
}

func (w *Watcher) combo() *Combo {
	if w.Combo != nil {
		return w.Combo
	}
	return DefaultCombo()
}

// Keyboards lists the physical keyboards that have every key of the combo.
func (w *Watcher) Keyboards() []Keyboard {
	entries, err := os.ReadDir(w.SysDir)
	if err != nil {
		return []Keyboard{}
	}
	out := []Keyboard{}
	for _, e := range entries {
		name := e.Name()
		if !strings.HasPrefix(name, "event") {
			continue
		}
		if kb, ok := w.inspect(name); ok {
			out = append(out, kb)
		}
	}
	return out
}

func (w *Watcher) inspect(event string) (Keyboard, bool) {
	base := filepath.Join(w.SysDir, event)
	real, err := filepath.EvalSymlinks(filepath.Join(base, "device"))
	if err != nil || (IsVirtual(real) && !w.allowVirtual) {
		return Keyboard{}, false
	}
	caps, err := os.ReadFile(filepath.Join(base, "device", "capabilities", "key"))
	if err != nil || !hasKeys(string(caps), w.combo().Codes...) {
		return Keyboard{}, false
	}
	name, _ := os.ReadFile(filepath.Join(base, "device", "name"))
	return Keyboard{Node: event, Name: strings.TrimSpace(string(name))}, true
}

// IsVirtual reports whether a resolved sysfs device path belongs to a virtual
// device created by software rather than physical hardware.
func IsVirtual(sysPath string) bool {
	return strings.Contains(sysPath, "/devices/virtual/") || !strings.HasPrefix(sysPath, "/sys/devices/")
}

func hasKeys(bitmap string, codes ...int) bool {
	words := strings.Fields(bitmap)
	for _, code := range codes {
		idx := len(words) - 1 - code/64
		if idx < 0 {
			return false
		}
		v, err := strconv.ParseUint(words[idx], 16, 64)
		if err != nil || v&(1<<(code%64)) == 0 {
			return false
		}
	}
	return true
}

type device struct {
	fd       int
	keys     []int
	down     map[int]bool
	armed    bool // every combo key was released at some point after Wait started
	keyboard Keyboard
}

func newDevice(fd int, kb Keyboard, keys []int) *device {
	down := make(map[int]bool, len(keys))
	for _, k := range keys {
		down[k] = false
	}
	return &device{fd: fd, keyboard: kb, keys: keys, down: down}
}

func (d *device) allDown() bool {
	for _, k := range d.keys {
		if !d.down[k] {
			return false
		}
	}
	return true
}

func (d *device) noneDown() bool {
	for _, k := range d.keys {
		if d.down[k] {
			return false
		}
	}
	return true
}

// Wait blocks until the combination is held on one physical keyboard, Escape is
// pressed, ctx ends, or the timeout elapses. Keys already held before Wait
// begins must be released before a new press counts.
func (w *Watcher) Wait(ctx context.Context) error {
	devs, err := w.open()
	if err != nil {
		return err
	}
	defer func() {
		for _, d := range devs {
			unix.Close(d.fd)
		}
	}()

	deadline := time.Now().Add(w.Timeout)
	var pipeFDs [2]int
	wakeEnabled := unix.Pipe2(pipeFDs[:], unix.O_NONBLOCK|unix.O_CLOEXEC) == nil
	stopWatch := make(chan struct{})
	defer close(stopWatch)

	fds := make([]unix.PollFd, len(devs), len(devs)+1)
	for i, d := range devs {
		fds[i] = unix.PollFd{Fd: int32(d.fd), Events: unix.POLLIN}
	}
	if wakeEnabled {
		defer unix.Close(pipeFDs[0])
		fds = append(fds, unix.PollFd{Fd: int32(pipeFDs[0]), Events: unix.POLLIN})
		go func() {
			select {
			case <-ctx.Done():
			case <-stopWatch:
			}
			_ = unix.Close(pipeFDs[1])
		}()
	}

	buf := make([]byte, eventSize*64)
	for {
		if err := ctx.Err(); err != nil {
			return err
		}
		left := time.Until(deadline)
		if left <= 0 {
			return ErrTimeout
		}
		wait := 100 * time.Millisecond
		if left < wait {
			wait = left
		}
		for i := range fds {
			fds[i].Revents = 0
		}
		if _, err := unix.Poll(fds, int(wait/time.Millisecond)+1); err != nil && !errors.Is(err, unix.EINTR) {
			return err
		}
		alive := 0
		for i := range devs {
			if fds[i].Fd >= 0 {
				alive++
			}
		}
		if alive == 0 {
			return ErrNoKeyboard
		}
		for i, d := range devs {
			if fds[i].Fd < 0 {
				continue
			}
			if fds[i].Revents&(unix.POLLERR|unix.POLLHUP|unix.POLLNVAL) != 0 {
				fds[i].Fd = -1
				continue
			}
			if fds[i].Revents&unix.POLLIN == 0 {
				continue
			}
			done, derr, rerr := d.drain(buf)
			if rerr != nil {
				fds[i].Fd = -1
				continue
			}
			if derr != nil {
				return derr
			}
			if done {
				return nil
			}
		}
	}
}

func (w *Watcher) open() ([]*device, error) {
	kbs := w.Keyboards()
	var devs []*device
	for _, kb := range kbs {
		fd, err := unix.Open(filepath.Join(w.DevDir, kb.Node), unix.O_RDONLY|unix.O_NONBLOCK|unix.O_CLOEXEC, 0)
		if err != nil {
			continue
		}
		if !w.sameDevice(fd, kb.Node) {
			unix.Close(fd)
			continue
		}
		d := newDevice(fd, kb, w.combo().Codes)
		if err := d.sync(); err != nil {
			unix.Close(fd)
			continue
		}
		var buf [eventSize * 64]byte
		for {
			n, err := unix.Read(fd, buf[:])
			if n <= 0 || err != nil {
				break
			}
		}
		devs = append(devs, d)
	}
	if len(devs) == 0 {
		return nil, ErrNoKeyboard
	}
	return devs, nil
}

func (w *Watcher) sameDevice(fd int, event string) bool {
	var st unix.Stat_t
	if err := unix.Fstat(fd, &st); err != nil || st.Mode&unix.S_IFMT != unix.S_IFCHR {
		return false
	}
	want, err := os.ReadFile(filepath.Join(w.SysDir, event, "dev"))
	if err != nil {
		return false
	}
	got := fmt.Sprintf("%d:%d", unix.Major(uint64(st.Rdev)), unix.Minor(uint64(st.Rdev)))
	return strings.TrimSpace(string(want)) == got
}

func (d *device) sync() error {
	var keys [(keyMax + 7) / 8]byte
	req := uint(2)<<30 | uint(len(keys))<<16 | uint('E')<<8 | 0x18 // EVIOCGKEY(len)
	if _, _, errno := unix.Syscall(unix.SYS_IOCTL, uintptr(d.fd), uintptr(req), uintptr(unsafe.Pointer(&keys[0]))); errno != 0 {
		return errno
	}
	for _, k := range d.keys {
		d.down[k] = keys[k/8]&(1<<(k%8)) != 0
	}
	if d.noneDown() {
		d.armed = true
	}
	return nil
}

func (d *device) drain(buf []byte) (confirmed bool, denied error, readErr error) {
	for {
		n, err := unix.Read(d.fd, buf)
		if errors.Is(err, unix.EAGAIN) {
			return false, nil, nil
		}
		if err != nil {
			return false, nil, err
		}
		if n <= 0 {
			return false, nil, nil
		}
		confirmed, serr := d.stepEvents(buf[:n])
		if errors.Is(serr, ErrDenied) {
			return false, ErrDenied, nil
		}
		if serr != nil {
			return false, nil, serr
		}
		if confirmed {
			return true, nil, nil
		}
	}
}

// stepEvents processes raw input_event records without holding raw key data.
func (d *device) stepEvents(buf []byte) (confirmed bool, err error) {
	for off := 0; off+eventSize <= len(buf); off += eventSize {
		ev := buf[off : off+eventSize]
		typ := binary.NativeEndian.Uint16(ev[16:])
		code := int(binary.NativeEndian.Uint16(ev[18:]))
		value := int32(binary.NativeEndian.Uint32(ev[20:]))
		switch {
		case typ == evSyn && code == synDropped:
			if serr := d.sync(); serr != nil {
				return false, serr
			}
		case typ == evKey && code == keyEsc && value == 1:
			return false, ErrDenied
		case typ == evKey:
			if _, ours := d.down[code]; !ours {
				continue
			}
			d.down[code] = value != 0
			if d.noneDown() {
				d.armed = true
			}
			if d.armed && d.allDown() {
				return true, nil
			}
		}
	}
	return false, nil
}
