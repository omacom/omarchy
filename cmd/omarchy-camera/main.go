package main

import (
	"bufio"
	"bytes"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math"
	"os"
	"os/exec"
	"os/signal"
	"path/filepath"
	"runtime"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"unsafe"
)

const (
	prSetPdeathsig            = 1
	vidiocSubscribeEvent      = 0x4020565A
	vidiocDqEvent             = 0x80885659
	v4l2EventPriClientUsage   = 0x10E00001
	v4l2EventSubFlSendInitial = 1
	sysV4LDir                 = "/sys/devices/virtual/video4linux"
)

type controlSpec struct {
	key             string
	envKey          string
	lo              float64
	hi              float64
	fallbackDefault float64
	signed          bool
}

var controls = []controlSpec{
	{"brightness", "BRIGHTNESS", -1.0, 1.0, 0.0, true},
	{"gamma", "GAMMA", 0.5, 3.0, 1.5, false},
	{"contrast", "CONTRAST", 0.0, 2.0, 1.0, false},
	{"saturation", "SATURATION", 0.0, 2.0, 1.0, false},
	{"warmth", "WARMTH", -1.0, 1.0, 0.0, true},
	{"tint", "TINT", -1.0, 1.0, 0.0, true},
}

var controlMap = func() map[string]controlSpec {
	m := make(map[string]controlSpec, len(controls))
	for _, c := range controls {
		m[c.key] = c
	}
	return m
}()

type resolutionPreset struct {
	width  int
	height int
}

var resolutionPresets = map[string]resolutionPreset{
	"720p":      {1280, 720},
	"720":       {1280, 720},
	"1280x720":  {1280, 720},
	"1080p":     {1920, 1080},
	"1080":      {1920, 1080},
	"1920x1080": {1920, 1080},
}

const usageText = `Usage: omarchy camera [--json] <command> [args...]

  status [--json]                   Show current camera image settings
  brightness [--live] [-1.0..1.0]   Show or set camera brightness
  gamma [--live] [0.5..3.0]         Show or set camera gamma
  contrast [--live] [0.0..2.0]      Show or set camera contrast
  saturation [--live] [0.0..2.0]    Show or set camera saturation
  warmth [--live] [-1.0..1.0]       Show or set white-balance warmth (cool to warm)
  tint [--live] [-1.0..1.0]         Show or set white-balance tint (green to magenta)
  resolution [720p|1080p]           Show or set camera resolution
  set [--live] <key=value ...>      Set multiple camera image controls at once
  reset [control]                   Restore all controls (or one control) to defaults
  watch                             Stream active/inactive state and live-apply stdin commands
`

type usageError struct {
	msg string
}

func (e *usageError) Error() string { return e.msg }

type runtimeError struct {
	msg string
}

func (e *runtimeError) Error() string { return e.msg }

type cameraState struct {
	Installed   bool               `json:"installed"`
	Tuning      string             `json:"tuning"`
	Label       string             `json:"label"`
	Description string             `json:"description"`
	Width       int                `json:"width"`
	Height      int                `json:"height"`
	Format      string             `json:"format"`
	Framerate   string             `json:"framerate"`
	Values      map[string]float64 `json:"values"`
	Defaults    map[string]float64 `json:"defaults"`
}

type orderedUpdate struct {
	key string
	val float64
}

type orderedUpdates struct {
	keys []string
	vals map[string]float64
}

func newOrderedUpdates() *orderedUpdates {
	return &orderedUpdates{vals: make(map[string]float64)}
}

func (u *orderedUpdates) set(key string, val float64) {
	if _, exists := u.vals[key]; !exists {
		u.keys = append(u.keys, key)
	}
	u.vals[key] = val
}

func (u *orderedUpdates) len() int {
	return len(u.keys)
}

func (u *orderedUpdates) items() []orderedUpdate {
	out := make([]orderedUpdate, 0, len(u.keys))
	for _, k := range u.keys {
		out = append(out, orderedUpdate{key: k, val: u.vals[k]})
	}
	return out
}

type deps struct {
	stdout      io.Writer
	stderr      io.Writer
	openDevice  func(path string, flags int, mode uint32) (int, error)
	ioctlCall   func(fd int, req uintptr, buf []byte) error
	closeDevice func(fd int) error
	persistRaw  func(pairs []string) error
	readStdin   func(fd int, p []byte) (int, error)
	stdinFd     int
	stopCh      <-chan struct{}
}

func defaultDeps() deps {
	return deps{
		stdout:      os.Stdout,
		stderr:      os.Stderr,
		openDevice:  syscall.Open,
		ioctlCall:   syscallIoctl,
		closeDevice: syscall.Close,
		persistRaw:  persistRawUpdates,
		readStdin:   syscall.Read,
		stdinFd:     -1,
	}
}

func syscallIoctl(fd int, req uintptr, buf []byte) error {
	var ptr uintptr
	if len(buf) > 0 {
		ptr = uintptr(unsafe.Pointer(&buf[0]))
	}
	_, _, errno := syscall.Syscall(syscall.SYS_IOCTL, uintptr(fd), req, ptr)
	if errno != 0 {
		return errno
	}
	return nil
}

func clientUsageSubscription() []byte {
	buf := make([]byte, 32)
	binary.LittleEndian.PutUint32(buf[0:4], v4l2EventPriClientUsage)
	binary.LittleEndian.PutUint32(buf[4:8], 0)
	binary.LittleEndian.PutUint32(buf[8:12], v4l2EventSubFlSendInitial)
	return buf
}

func configHome() string {
	if v := os.Getenv("XDG_CONFIG_HOME"); v != "" {
		return v
	}
	home, err := os.UserHomeDir()
	if err != nil {
		return ".config"
	}
	return filepath.Join(home, ".config")
}

func envFilePath() string {
	if v := os.Getenv("OMARCHY_CAMERA_RELAY_ENV"); v != "" {
		return v
	}
	return filepath.Join(configHome(), "omarchy", "camera-relay.env")
}

func relaySocketPath() string {
	if v := os.Getenv("OMARCHY_CAMERA_RELAY_SOCKET"); v != "" {
		return v
	}
	runtimeDir := os.Getenv("XDG_RUNTIME_DIR")
	if runtimeDir == "" {
		runtimeDir = fmt.Sprintf("/run/user/%d", os.Getuid())
	}
	return filepath.Join(runtimeDir, "omarchy-camera-relay.sock")
}

func isExecutableFile(path string) bool {
	info, err := os.Stat(path)
	if err != nil || info.IsDir() {
		return false
	}
	return info.Mode()&0o111 != 0
}

func tuningBinPath() string {
	if override := os.Getenv("OMARCHY_CAMERA_TUNING_BIN"); override != "" {
		return override
	}
	if exe, err := os.Executable(); err == nil {
		if resolved, err := filepath.EvalSymlinks(exe); err == nil {
			exe = resolved
		}
		sibling := filepath.Join(filepath.Dir(exe), "omarchy-camera-tuning")
		if isExecutableFile(sibling) {
			return sibling
		}
	}
	if found, err := exec.LookPath("omarchy-camera-tuning"); err == nil {
		return found
	}
	if omarchyPath := os.Getenv("OMARCHY_PATH"); omarchyPath != "" {
		return filepath.Join(omarchyPath, "bin", "omarchy-camera-tuning")
	}
	return "omarchy-camera-tuning"
}

func shlexFirstToken(raw string) string {
	var b strings.Builder
	inSingle := false
	inDouble := false
	hasToken := false
	i := 0
	for i < len(raw) {
		ch := raw[i]
		if inSingle {
			if ch == '\'' {
				inSingle = false
			} else {
				b.WriteByte(ch)
			}
			i++
			continue
		}
		if inDouble {
			if ch == '\\' && i+1 < len(raw) {
				next := raw[i+1]
				if next == '"' || next == '\\' || next == '$' || next == '`' || next == '\n' {
					if next != '\n' {
						b.WriteByte(next)
					}
					i += 2
					continue
				}
			}
			if ch == '"' {
				inDouble = false
			} else {
				b.WriteByte(ch)
			}
			i++
			continue
		}
		if ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n' {
			if hasToken {
				break
			}
			i++
			continue
		}
		if ch == '#' && !hasToken {
			return ""
		}
		hasToken = true
		switch ch {
		case '\'':
			inSingle = true
			i++
		case '"':
			inDouble = true
			i++
		case '\\':
			if i+1 >= len(raw) {
				return strings.Trim(raw, "\"'")
			}
			if raw[i+1] != '\n' {
				b.WriteByte(raw[i+1])
			}
			i += 2
		default:
			b.WriteByte(ch)
			i++
		}
	}
	if inSingle || inDouble {
		return strings.Trim(raw, "\"'")
	}
	return b.String()
}

func parseShellEnv(path string) map[string]string {
	data := make(map[string]string)
	f, err := os.Open(path)
	if err != nil {
		return data
	}
	defer f.Close()

	scanner := bufio.NewScanner(f)
	for scanner.Scan() {
		line := strings.TrimSpace(scanner.Text())
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		key, rawVal, ok := strings.Cut(line, "=")
		if !ok {
			continue
		}
		key = strings.TrimSpace(key)
		rawVal = strings.TrimSpace(rawVal)
		if rawVal == "" {
			data[key] = ""
			continue
		}
		data[key] = shlexFirstToken(rawVal)
	}
	return data
}

func isFinite(v float64) bool {
	return !math.IsNaN(v) && !math.IsInf(v, 0)
}

func clamp(v, lo, hi float64) float64 {
	if v < lo {
		return lo
	}
	if v > hi {
		return hi
	}
	return v
}

func round6(v float64) float64 {
	r := math.Round(v*1e6) / 1e6
	if r == 0 {
		return 0
	}
	return r
}

func isDigits(s string) bool {
	if s == "" {
		return false
	}
	for i := 0; i < len(s); i++ {
		if s[i] < '0' || s[i] > '9' {
			return false
		}
	}
	return true
}

func readShippedDefaults(tuningName string) map[string]float64 {
	defaults := make(map[string]float64, len(controls))
	for _, c := range controls {
		defaults[c.key] = c.fallbackDefault
	}
	omarchyPath := os.Getenv("OMARCHY_PATH")
	if tuningName == "" || omarchyPath == "" {
		return defaults
	}
	confPath := filepath.Join(omarchyPath, "default", "camera", "tunings", tuningName, "tuning.conf")
	parsed := parseShellEnv(confPath)
	for _, c := range controls {
		raw := parsed[c.key]
		if raw == "" {
			continue
		}
		val, err := strconv.ParseFloat(raw, 64)
		if err == nil && isFinite(val) {
			defaults[c.key] = clamp(val, c.lo, c.hi)
		}
	}
	return defaults
}

func readState() cameraState {
	env := parseShellEnv(envFilePath())
	installed := env["CAMERA_NAME"] != "" || env["TUNING_NAME"] != ""
	tuningName := env["TUNING_NAME"]
	defaults := readShippedDefaults(tuningName)
	values := make(map[string]float64, len(controls))
	roundedDefaults := make(map[string]float64, len(controls))

	for _, c := range controls {
		val := defaults[c.key]
		if raw := env[c.envKey]; raw != "" {
			if parsed, err := strconv.ParseFloat(raw, 64); err == nil && isFinite(parsed) {
				val = clamp(parsed, c.lo, c.hi)
			}
		}
		values[c.key] = round6(val)
		roundedDefaults[c.key] = round6(defaults[c.key])
	}

	width := 1920
	if w := env["WIDTH"]; isDigits(w) {
		if n, err := strconv.Atoi(w); err == nil {
			width = n
		}
	}
	height := 1080
	if h := env["HEIGHT"]; isDigits(h) {
		if n, err := strconv.Atoi(h); err == nil {
			height = n
		}
	}

	label := env["CARD_LABEL"]
	if label == "" {
		label = "Camera"
	}
	format := env["FORMAT"]
	if format == "" {
		format = "NV12"
	}
	framerate := env["FRAMERATE"]
	if framerate == "" {
		framerate = "30/1"
	}

	return cameraState{
		Installed:   installed,
		Tuning:      tuningName,
		Label:       label,
		Description: env["DESCRIPTION"],
		Width:       width,
		Height:      height,
		Format:      format,
		Framerate:   framerate,
		Values:      values,
		Defaults:    roundedDefaults,
	}
}

func formatWireValue(value float64) string {
	num := value
	if math.Abs(num) < 1e-6 {
		num = 0
	}
	text := strconv.FormatFloat(num, 'f', 6, 64)
	text = strings.TrimRight(text, "0")
	text = strings.TrimRight(text, ".")
	if text == "" || text == "-0" {
		return "0"
	}
	return text
}

func formatValue(key string, value float64, includePlus bool) string {
	num := value
	if math.Abs(num) < 1e-6 {
		num = 0
	}
	wire := formatWireValue(num)
	var text string
	if _, frac, hasDot := strings.Cut(wire, "."); hasDot && len(frac) > 2 {
		text = wire
	} else {
		text = fmt.Sprintf("%.2f", num)
	}
	if includePlus && controlMap[key].signed && num > 0 {
		return "+" + text
	}
	return text
}

func parseControlValue(key, raw string) (float64, error) {
	spec := controlMap[key]
	val, err := strconv.ParseFloat(strings.TrimSpace(raw), 64)
	if err != nil {
		return 0, &usageError{msg: fmt.Sprintf("invalid %s value '%s' (expected number in [%g, %g])", key, raw, spec.lo, spec.hi)}
	}
	if !isFinite(val) {
		return 0, &usageError{msg: fmt.Sprintf("invalid %s value '%s'", key, raw)}
	}
	if val < spec.lo || val > spec.hi {
		return 0, &usageError{msg: fmt.Sprintf("%s value %g out of range [%g, %g]", key, val, spec.lo, spec.hi)}
	}
	if math.Abs(val) < 1e-6 {
		return 0, nil
	}
	return val, nil
}

func sendLiveDatagram(updates *orderedUpdates, fd int) bool {
	if updates == nil || updates.len() == 0 {
		return true
	}
	parts := make([]string, 0, updates.len())
	for _, it := range updates.items() {
		parts = append(parts, it.key+"="+formatWireValue(it.val))
	}
	payload := []byte(strings.Join(parts, " "))
	sockPath := relaySocketPath()
	owned := fd < 0
	if owned {
		var err error
		fd, err = syscall.Socket(syscall.AF_UNIX, syscall.SOCK_DGRAM|syscall.SOCK_CLOEXEC, 0)
		if err != nil {
			return false
		}
		defer syscall.Close(fd)
	}
	addr := &syscall.SockaddrUnix{Name: sockPath}
	return syscall.Sendto(fd, payload, 0, addr) == nil
}

func persistRawUpdates(pairs []string) error {
	args := make([]string, 0, 1+len(pairs))
	args = append(args, "set")
	args = append(args, pairs...)
	cmd := exec.Command(tuningBinPath(), args...)
	var stdout, stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	err := cmd.Run()
	if err == nil {
		return nil
	}
	errMsg := strings.TrimSpace(stderr.String())
	if errMsg == "" {
		errMsg = strings.TrimSpace(stdout.String())
	}
	if errMsg == "" {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			errMsg = fmt.Sprintf("omarchy-camera-tuning exited with status %d", exitErr.ExitCode())
		} else {
			errMsg = err.Error()
		}
	}
	return &runtimeError{msg: errMsg}
}

func persistUpdates(d deps, updates *orderedUpdates) error {
	pairs := make([]string, 0, updates.len())
	for _, it := range updates.items() {
		pairs = append(pairs, it.key+"="+formatWireValue(it.val))
	}
	return d.persistRaw(pairs)
}

func persistResetAll() error {
	cmd := exec.Command(tuningBinPath(), "reset")
	var stdout, stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	err := cmd.Run()
	if err == nil {
		return nil
	}
	errMsg := strings.TrimSpace(stderr.String())
	if errMsg == "" {
		errMsg = strings.TrimSpace(stdout.String())
	}
	if errMsg == "" {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			errMsg = fmt.Sprintf("omarchy-camera-tuning exited with status %d", exitErr.ExitCode())
		} else {
			errMsg = err.Error()
		}
	}
	return &runtimeError{msg: errMsg}
}

func writeJSON(w io.Writer, v any) {
	enc := json.NewEncoder(w)
	enc.SetEscapeHTML(false)
	_ = enc.Encode(v)
}

func printStatus(w io.Writer, state cameraState, asJSON bool) {
	if asJSON {
		writeJSON(w, state)
		return
	}
	if !state.Installed {
		fmt.Fprintln(w, "Camera tuning is not installed on this machine.")
		return
	}
	fmt.Fprintf(w, "Camera:      %s (%dx%d %s %s)\n", state.Label, state.Width, state.Height, state.Format, state.Framerate)
	if state.Description != "" {
		fmt.Fprintf(w, "Tuning:      %s\n", state.Description)
	}
	for _, c := range controls {
		val := state.Values[c.key]
		def := state.Defaults[c.key]
		suffix := ""
		if math.Abs(val-def) > 0.005 {
			suffix = fmt.Sprintf(" (default %s)", formatValue(c.key, def, true))
		}
		label := strings.ToUpper(c.key[:1]) + c.key[1:] + ":"
		fmt.Fprintf(w, "%-13s%s%s\n", label, formatValue(c.key, val, true), suffix)
	}
}

func findLoopbackDevice(cardLabel string) string {
	v4lDir := os.Getenv("OMARCHY_V4L_VIRTUAL_PATH")
	if v4lDir == "" {
		v4lDir = sysV4LDir
	}
	devDir := os.Getenv("OMARCHY_DEV_PATH")
	if devDir == "" {
		devDir = "/dev"
	}
	entries, err := os.ReadDir(v4lDir)
	if err != nil {
		return ""
	}
	names := make([]string, 0, len(entries))
	for _, e := range entries {
		names = append(names, e.Name())
	}
	sort.Strings(names)
	for _, name := range names {
		raw, err := os.ReadFile(filepath.Join(v4lDir, name, "name"))
		if err != nil {
			continue
		}
		if strings.TrimSpace(string(raw)) == cardLabel {
			devPath := filepath.Join(devDir, name)
			if _, err := os.Stat(devPath); err == nil {
				return devPath
			}
		}
	}
	return ""
}

func hasActiveClients(d deps, cardLabel string) (bool, error) {
	devPath := findLoopbackDevice(cardLabel)
	if devPath == "" {
		return false, nil
	}
	fd, err := d.openDevice(devPath, syscall.O_RDONLY|syscall.O_NONBLOCK|syscall.O_CLOEXEC, 0)
	if err != nil {
		return false, &runtimeError{msg: fmt.Sprintf("cannot check whether the camera is in use: %v", err)}
	}
	defer d.closeDevice(fd)

	sub := clientUsageSubscription()
	if err := d.ioctlCall(fd, vidiocSubscribeEvent, sub); err != nil {
		return false, &runtimeError{msg: fmt.Sprintf("cannot check whether the camera is in use: %v", err)}
	}
	eventBuf := make([]byte, 136)
	if err := d.ioctlCall(fd, vidiocDqEvent, eventBuf); err != nil {
		return false, &runtimeError{msg: fmt.Sprintf("cannot check whether the camera is in use: %v", err)}
	}
	eventType := binary.LittleEndian.Uint32(eventBuf[0:4])
	clients := binary.LittleEndian.Uint32(eventBuf[8:12])
	if eventType != v4l2EventPriClientUsage {
		return false, &runtimeError{msg: "unexpected camera usage event"}
	}
	return clients > 0, nil
}

func parseWatchCommand(line string, defaults map[string]float64) *orderedUpdates {
	tokens := strings.Fields(line)
	updates := newOrderedUpdates()
	if len(tokens) == 0 {
		return updates
	}
	if tokens[0] == "reset" {
		if len(tokens) == 1 {
			for _, c := range controls {
				updates.set(c.key, defaults[c.key])
			}
			return updates
		}
		target := tokens[1]
		if _, ok := controlMap[target]; ok {
			updates.set(target, defaults[target])
		}
		return updates
	}
	if len(tokens) == 2 && !strings.Contains(tokens[0], "=") {
		if _, ok := controlMap[tokens[0]]; ok {
			if val, err := parseControlValue(tokens[0], tokens[1]); err == nil {
				updates.set(tokens[0], val)
			}
			return updates
		}
	}
	for _, tok := range tokens {
		k, rawV, ok := strings.Cut(tok, "=")
		if !ok {
			continue
		}
		if _, exists := controlMap[k]; !exists {
			continue
		}
		if val, err := parseControlValue(k, rawV); err == nil {
			updates.set(k, val)
		}
	}
	return updates
}

func emitWatch(w io.Writer, text string) {
	fmt.Fprintln(w, text)
}

func cmdWatch(d deps) int {
	runtime.LockOSThread()
	defer runtime.UnlockOSThread()
	_, _, _ = syscall.RawSyscall(syscall.SYS_PRCTL, prSetPdeathsig, uintptr(syscall.SIGTERM), 0)

	sigPipe := make([]int, 2)
	if err := syscall.Pipe2(sigPipe, syscall.O_NONBLOCK|syscall.O_CLOEXEC); err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}
	defer syscall.Close(sigPipe[0])
	defer syscall.Close(sigPipe[1])

	sigCh := make(chan os.Signal, 1)
	signal.Notify(sigCh, syscall.SIGTERM, syscall.SIGINT)
	defer signal.Stop(sigCh)
	doneCh := make(chan struct{})
	sigDone := make(chan struct{})
	go func() {
		defer close(sigDone)
		select {
		case <-sigCh:
			_, _ = syscall.Write(sigPipe[1], []byte{1})
		case <-d.stopCh:
			_, _ = syscall.Write(sigPipe[1], []byte{1})
		case <-doneCh:
		}
	}()
	defer func() {
		close(doneCh)
		<-sigDone
	}()

	state := readState()
	devPath := findLoopbackDevice(state.Label)
	if devPath == "" {
		emitWatch(d.stdout, "inactive")
		return 0
	}
	fd, err := d.openDevice(devPath, syscall.O_RDONLY|syscall.O_NONBLOCK|syscall.O_CLOEXEC, 0)
	if err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}
	defer d.closeDevice(fd)

	sub := clientUsageSubscription()
	if err := d.ioctlCall(fd, vidiocSubscribeEvent, sub); err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}

	epfd, err := syscall.EpollCreate1(syscall.EPOLL_CLOEXEC)
	if err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}
	defer syscall.Close(epfd)

	v4lEv := syscall.EpollEvent{Events: syscall.EPOLLPRI | syscall.EPOLLERR | syscall.EPOLLHUP, Fd: int32(fd)}
	if err := syscall.EpollCtl(epfd, syscall.EPOLL_CTL_ADD, fd, &v4lEv); err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}
	sigEv := syscall.EpollEvent{Events: syscall.EPOLLIN, Fd: int32(sigPipe[0])}
	if err := syscall.EpollCtl(epfd, syscall.EPOLL_CTL_ADD, sigPipe[0], &sigEv); err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}

	stdinFd := d.stdinFd
	if stdinFd < 0 {
		stdinFd = int(os.Stdin.Fd())
	}
	readStdin := d.readStdin
	if readStdin == nil {
		readStdin = syscall.Read
	}
	watchStdin := false
	var st syscall.Stat_t
	if err := syscall.Fstat(stdinFd, &st); err == nil {
		mode := st.Mode & syscall.S_IFMT
		if mode == syscall.S_IFIFO || mode == syscall.S_IFSOCK {
			if err := syscall.SetNonblock(stdinFd, true); err == nil {
				inEv := syscall.EpollEvent{Events: syscall.EPOLLIN, Fd: int32(stdinFd)}
				if err := syscall.EpollCtl(epfd, syscall.EPOLL_CTL_ADD, stdinFd, &inEv); err == nil {
					watchStdin = true
				}
			}
		}
	}

	ctrlSock, err := syscall.Socket(syscall.AF_UNIX, syscall.SOCK_DGRAM|syscall.SOCK_CLOEXEC, 0)
	if err != nil {
		emitWatch(d.stdout, "inactive")
		return 0
	}
	defer syscall.Close(ctrlSock)

	defaults := state.Defaults
	lastState := ""
	eventBuf := make([]byte, 136)
	readBuf := make([]byte, 4096)
	var stdinBuf []byte
	events := make([]syscall.EpollEvent, 8)

	for {
		n, err := syscall.EpollWait(epfd, events, -1)
		if err != nil {
			if errors.Is(err, syscall.EINTR) {
				continue
			}
			return 0
		}
		for i := 0; i < n; i++ {
			evFd := int(events[i].Fd)
			mask := events[i].Events
			switch evFd {
			case sigPipe[0]:
				return 0
			case fd:
				if mask&(syscall.EPOLLERR|syscall.EPOLLHUP) != 0 {
					if lastState != "inactive" {
						emitWatch(d.stdout, "inactive")
					}
					return 0
				}
				if mask&syscall.EPOLLPRI != 0 {
					for {
						err := d.ioctlCall(fd, vidiocDqEvent, eventBuf)
						if err != nil {
							if errors.Is(err, syscall.EAGAIN) || errors.Is(err, syscall.ENOENT) {
								break
							}
							return 0
						}
						evType := binary.LittleEndian.Uint32(eventBuf[0:4])
						if evType != v4l2EventPriClientUsage {
							continue
						}
						clientCount := binary.LittleEndian.Uint32(eventBuf[8:12])
						nextState := "inactive"
						if clientCount > 0 {
							nextState = "active"
						}
						if nextState != lastState {
							emitWatch(d.stdout, nextState)
							lastState = nextState
						}
					}
				}
			case stdinFd:
				if !watchStdin {
					continue
				}
				if mask&syscall.EPOLLIN != 0 {
					for {
						nr, rerr := readStdin(stdinFd, readBuf)
						if nr > 0 {
							stdinBuf = append(stdinBuf, readBuf[:nr]...)
							for {
								idx := bytes.IndexByte(stdinBuf, '\n')
								if idx < 0 {
									break
								}
								rawLine := string(stdinBuf[:idx])
								stdinBuf = stdinBuf[idx+1:]
								updates := parseWatchCommand(rawLine, defaults)
								if updates.len() > 0 {
									sendLiveDatagram(updates, ctrlSock)
								}
							}
							continue
						}
						if nr == 0 && rerr == nil {
							_ = syscall.EpollCtl(epfd, syscall.EPOLL_CTL_DEL, stdinFd, nil)
							watchStdin = false
							break
						}
						if errors.Is(rerr, syscall.EINTR) {
							continue
						}
						if errors.Is(rerr, syscall.EAGAIN) {
							break
						}
						_ = syscall.EpollCtl(epfd, syscall.EPOLL_CTL_DEL, stdinFd, nil)
						watchStdin = false
						break
					}
				} else if mask&(syscall.EPOLLHUP|syscall.EPOLLERR) != 0 {
					_ = syscall.EpollCtl(epfd, syscall.EPOLL_CTL_DEL, stdinFd, nil)
					watchStdin = false
				}
			}
		}
	}
}

func parseArgs(argv []string) (asJSON, liveOnly bool, rest []string) {
	afterDash := false
	for _, arg := range argv {
		if !afterDash && arg == "--" {
			afterDash = true
			continue
		}
		if !afterDash && arg == "--json" {
			asJSON = true
			continue
		}
		if !afterDash && arg == "--live" {
			liveOnly = true
			continue
		}
		rest = append(rest, arg)
	}
	return asJSON, liveOnly, rest
}

func allowedControlsList() string {
	names := make([]string, len(controls))
	for i, c := range controls {
		names[i] = c.key
	}
	return strings.Join(names, ", ")
}

func run(argv []string, d deps) (int, error) {
	head := argv
	if len(head) > 2 {
		head = head[:2]
	}
	hasDash := false
	hasHelp := false
	for _, a := range head {
		if a == "--" {
			hasDash = true
		}
		if a == "-h" || a == "--help" {
			hasHelp = true
		}
	}
	if hasHelp && !hasDash {
		fmt.Fprint(d.stdout, usageText)
		return 0, nil
	}

	asJSON, liveOnly, args := parseArgs(argv)
	cmd := "status"
	var rest []string
	if len(args) > 0 {
		cmd = args[0]
		rest = args[1:]
	}

	if cmd == "watch" {
		return cmdWatch(d), nil
	}

	if cmd == "status" {
		if len(rest) > 0 {
			return 2, &usageError{msg: "status takes no positional arguments"}
		}
		printStatus(d.stdout, readState(), asJSON)
		return 0, nil
	}

	if cmd == "resolution" {
		if liveOnly {
			return 2, &usageError{msg: "resolution cannot be changed with --live (restarts the camera relay)"}
		}
		if len(rest) == 0 {
			state := readState()
			if asJSON {
				writeJSON(d.stdout, map[string]int{"width": state.Width, "height": state.Height})
			} else {
				fmt.Fprintf(d.stdout, "%dp (%dx%d)\n", state.Height, state.Width, state.Height)
			}
			return 0, nil
		}
		if len(rest) > 1 {
			return 2, &usageError{msg: "Usage: omarchy camera resolution [720p|1080p]"}
		}
		preset, ok := resolutionPresets[strings.ToLower(rest[0])]
		if !ok {
			return 2, &usageError{msg: fmt.Sprintf("unsupported resolution '%s' (expected 720p or 1080p)", rest[0])}
		}
		state := readState()
		active := false
		if state.Installed {
			var err error
			active, err = hasActiveClients(d, state.Label)
			if err != nil {
				return 1, err
			}
		}
		if active {
			if state.Width != preset.width || state.Height != preset.height {
				return 1, &runtimeError{msg: "cannot change camera resolution while an app is using the camera; stop the video stream first"}
			}
		} else {
			if err := d.persistRaw([]string{fmt.Sprintf("width=%d", preset.width), fmt.Sprintf("height=%d", preset.height)}); err != nil {
				return 1, err
			}
		}
		if asJSON {
			writeJSON(d.stdout, readState())
		} else {
			fmt.Fprintf(d.stdout, "%dp (%dx%d)\n", preset.height, preset.width, preset.height)
		}
		return 0, nil
	}

	if _, ok := controlMap[cmd]; ok {
		state := readState()
		if len(rest) == 0 {
			val := state.Values[cmd]
			if asJSON {
				writeJSON(d.stdout, map[string]float64{cmd: val})
			} else {
				fmt.Fprintln(d.stdout, formatValue(cmd, val, false))
			}
			return 0, nil
		}
		if len(rest) > 1 {
			return 2, &usageError{msg: fmt.Sprintf("Usage: omarchy camera %s [--live] [value]", cmd)}
		}
		val, err := parseControlValue(cmd, rest[0])
		if err != nil {
			return 2, err
		}
		updates := newOrderedUpdates()
		updates.set(cmd, val)
		if liveOnly {
			if !sendLiveDatagram(updates, -1) {
				return 1, &runtimeError{msg: "camera relay live control socket is not available"}
			}
		} else {
			if err := persistUpdates(d, updates); err != nil {
				return 1, err
			}
		}
		if asJSON {
			writeJSON(d.stdout, readState())
		} else {
			fmt.Fprintf(d.stdout, "%s=%s\n", cmd, formatValue(cmd, val, false))
		}
		return 0, nil
	}

	if cmd == "set" {
		if len(rest) == 0 {
			return 2, &usageError{msg: "Usage: omarchy camera set [--live] <key=value ...>"}
		}
		updates := newOrderedUpdates()
		for _, item := range rest {
			key, rawVal, ok := strings.Cut(item, "=")
			if !ok {
				return 2, &usageError{msg: fmt.Sprintf("invalid argument '%s' (expected key=value)", item)}
			}
			if _, exists := controlMap[key]; !exists {
				return 2, &usageError{msg: fmt.Sprintf("unknown control '%s' (allowed: %s)", key, allowedControlsList())}
			}
			val, err := parseControlValue(key, rawVal)
			if err != nil {
				return 2, err
			}
			updates.set(key, val)
		}
		if liveOnly {
			if !sendLiveDatagram(updates, -1) {
				return 1, &runtimeError{msg: "camera relay live control socket is not available"}
			}
		} else {
			if err := persistUpdates(d, updates); err != nil {
				return 1, err
			}
		}
		if asJSON {
			writeJSON(d.stdout, readState())
		} else {
			parts := make([]string, 0, updates.len())
			for _, it := range updates.items() {
				parts = append(parts, it.key+"="+formatValue(it.key, it.val, false))
			}
			fmt.Fprintln(d.stdout, strings.Join(parts, " "))
		}
		return 0, nil
	}

	if cmd == "reset" {
		if len(rest) > 1 {
			return 2, &usageError{msg: "Usage: omarchy camera reset [control]"}
		}
		state := readState()
		if len(rest) == 0 {
			if liveOnly {
				updates := newOrderedUpdates()
				for _, c := range controls {
					updates.set(c.key, state.Defaults[c.key])
				}
				if !sendLiveDatagram(updates, -1) {
					return 1, &runtimeError{msg: "camera relay live control socket is not available"}
				}
			} else {
				if err := persistResetAll(); err != nil {
					return 1, err
				}
			}
		} else {
			target := rest[0]
			if _, exists := controlMap[target]; !exists {
				return 2, &usageError{msg: fmt.Sprintf("unknown control '%s' (allowed: %s)", target, allowedControlsList())}
			}
			updates := newOrderedUpdates()
			updates.set(target, state.Defaults[target])
			if liveOnly {
				if !sendLiveDatagram(updates, -1) {
					return 1, &runtimeError{msg: "camera relay live control socket is not available"}
				}
			} else {
				if err := persistUpdates(d, updates); err != nil {
					return 1, err
				}
			}
		}
		if asJSON {
			writeJSON(d.stdout, readState())
		} else {
			printStatus(d.stdout, readState(), false)
		}
		return 0, nil
	}

	return 2, &usageError{msg: fmt.Sprintf("unknown command '%s'\n\n%s", cmd, usageText)}
}

func main() {
	code, err := run(os.Args[1:], defaultDeps())
	if err != nil {
		fmt.Fprintf(os.Stderr, "omarchy-camera: %s\n", err)
	}
	os.Exit(code)
}
