package main

import (
	"bufio"
	wire "encoding/binary"
	"errors"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"time"
	"unsafe"
)

// wayland is just enough of the Wayland wire protocol to bind a global and send it requests. The first thing to go wrong is
// kept in err, so a run of requests needs asking only once, by the sync it ends with.
type wayland struct {
	sock    *net.UnixConn
	events  *bufio.Reader
	last    uint32 // the newest object id
	offered map[string]global
	err     error
	gone    bool // nothing more can be sent
}

type global struct{ name, version uint32 }

const (
	waylandDisplay  = 1
	waylandRegistry = 2
)

func connectWayland() (*wayland, error) {
	runtime, display := os.Getenv("XDG_RUNTIME_DIR"), os.Getenv("WAYLAND_DISPLAY")
	if runtime == "" || display == "" {
		return nil, fail("No Wayland session: XDG_RUNTIME_DIR and WAYLAND_DISPLAY must be set")
	}
	path := display
	if !strings.HasPrefix(display, "/") {
		path = filepath.Join(runtime, display)
	}
	sock, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: path, Net: "unix"})
	if err != nil {
		return nil, fail("Cannot reach the Wayland display at %s: %v", path, err)
	}
	c := &wayland{sock: sock, events: bufio.NewReader(sock), last: waylandRegistry, offered: map[string]global{}}
	c.send(waylandDisplay, 1, waylandRegistry)
	if err := c.sync(); err != nil {
		sock.Close()
		return nil, err
	}
	return c, nil
}

func (c *wayland) newID() uint32 {
	c.last++
	return c.last
}

func (c *wayland) send(object, opcode uint32, words ...uint32) {
	c.sendFile(object, opcode, nil, words...)
}

// sendFile sends a request that carries an open file.
func (c *wayland) sendFile(object, opcode uint32, file *os.File, words ...uint32) {
	if c.gone { // after an answer that did not come in time a held button can still be let go
		return
	}
	message := wire.LittleEndian.AppendUint32(nil, object)
	message = wire.LittleEndian.AppendUint32(message, uint32(8+4*len(words))<<16|opcode)
	for _, word := range words {
		message = wire.LittleEndian.AppendUint32(message, word)
	}
	var rights []byte
	if file != nil {
		rights = syscall.UnixRights(int(file.Fd()))
	}
	c.sock.SetDeadline(time.Now().Add(5 * time.Second)) // one that stops answering fails the command rather than hanging it
	sent, _, err := c.sock.WriteMsgUnix(message, rights, nil)
	if err == nil && sent != len(message) {
		c.err = fail("The Wayland display took only part of a request")
	}
	c.gone = c.gone || err != nil || sent != len(message)
	c.broke(err)
}

func (c *wayland) broke(err error) {
	switch {
	case err == nil || c.err != nil:
	case errors.Is(err, os.ErrDeadlineExceeded):
		c.err = fail("The Wayland display stopped answering")
	case errors.Is(err, io.EOF) || errors.Is(err, io.ErrUnexpectedEOF):
		c.err = fail("The Wayland display closed the connection")
	default:
		c.err = fail("The Wayland display went away: %v", err)
	}
}

// bind is the new object for a global. purpose names it for the person where the compositor has none.
func (c *wayland) bind(name string, version uint32, purpose string) uint32 {
	g, known := c.offered[name]
	if !known {
		if c.err == nil {
			c.err = fail("The compositor offers no %s (%s)", purpose, name)
		}
		return 0
	}
	id := c.newID()
	words := []uint32{g.name, uint32(len(name) + 1)}
	padded := append([]byte(name), 0, 0, 0, 0)
	for i := 0; i <= len(name); i += 4 {
		words = append(words, wire.LittleEndian.Uint32(padded[i:]))
	}
	c.send(waylandRegistry, 0, append(words, min(version, g.version), id)...)
	return id
}

// sync waits until the compositor has done all that was sent, and is what went wrong since the connection was made.
func (c *wayland) sync() error {
	callback := c.newID()
	c.send(waylandDisplay, 0, callback)
	for c.err == nil {
		c.sock.SetDeadline(time.Now().Add(5 * time.Second))
		var head [8]byte
		if _, err := io.ReadFull(c.events, head[:]); err != nil {
			c.broke(err)
			break
		}
		object, word := wire.LittleEndian.Uint32(head[:]), wire.LittleEndian.Uint32(head[4:])
		body := make([]byte, max(word>>16, 8)-8)
		if _, err := io.ReadFull(c.events, body); err != nil {
			c.broke(err)
			break
		}
		switch opcode := word & 0xffff; {
		case object == waylandDisplay && opcode == 0 && len(body) >= 12:
			c.err = fail("The compositor refused a request: %s (error %d)", waylandString(body[8:]), wire.LittleEndian.Uint32(body[4:]))
		case object == waylandRegistry && opcode == 0 && len(body) >= 12:
			c.offered[waylandString(body[4:])] = global{wire.LittleEndian.Uint32(body), wire.LittleEndian.Uint32(body[len(body)-4:])}
		case object == callback:
			return nil
		}
	}
	return c.err
}

// waylandString is the string a message goes on with: its length with the NUL that ends it, then its bytes.
func waylandString(from []byte) string {
	length := int(wire.LittleEndian.Uint32(from))
	return strings.TrimRight(string(from[4:min(4+length, len(from))]), "\x00")
}

func (c *wayland) close() { c.sock.Close() }

// waylandTime is the clock real input is stamped with, in milliseconds, which apps tell a double click by.
func waylandTime() uint32 {
	var now syscall.Timespec
	const monotonic = 1
	syscall.Syscall(syscall.SYS_CLOCK_GETTIME, monotonic, uintptr(unsafe.Pointer(&now)), 0) //nolint:gosec // G103: clock_gettime syscall requires pointer to Timespec struct
	return uint32(now.Nano() / int64(time.Millisecond))
}
