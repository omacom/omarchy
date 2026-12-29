package main

import (
	"bytes"
	"encoding/binary"
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"sync/atomic"
	"syscall"
	"testing"
	"time"
)

func TestParseShellEnv(t *testing.T) {
	dir := t.TempDir()
	path := filepath.Join(dir, "camera.env")
	content := strings.Join([]string{
		"# comment",
		"",
		"no_equals_line",
		`CAMERA_NAME="Front Camera"`,
		"TUNING_NAME='anduril-bluechip'",
		"EMPTY=",
		"UNTERMINATED=\"abc",
		"ESCAPED=foo\\ bar",
		"COMMENTED= # trailing",
	}, "\n")
	if err := os.WriteFile(path, []byte(content), 0o600); err != nil {
		t.Fatal(err)
	}

	got := parseShellEnv(path)
	want := map[string]string{
		"CAMERA_NAME":  "Front Camera",
		"TUNING_NAME":  "anduril-bluechip",
		"EMPTY":        "",
		"UNTERMINATED": "abc",
		"ESCAPED":      "foo bar",
		"COMMENTED":    "",
	}
	if !reflect.DeepEqual(got, want) {
		t.Fatalf("parseShellEnv() = %#v, want %#v", got, want)
	}
}

func TestFormatValues(t *testing.T) {
	wireCases := []struct {
		in   float64
		want string
	}{
		{0, "0"},
		{-0.0, "0"},
		{1e-7, "0"},
		{-1e-7, "0"},
		{0.004, "0.004"},
		{1.5, "1.5"},
		{2.0, "2"},
		{-0.15, "-0.15"},
	}
	for _, tc := range wireCases {
		if got := formatWireValue(tc.in); got != tc.want {
			t.Errorf("formatWireValue(%v) = %q, want %q", tc.in, got, tc.want)
		}
	}

	displayCases := []struct {
		key         string
		in          float64
		includePlus bool
		want        string
	}{
		{"brightness", 0, true, "0.00"},
		{"brightness", 0.25, true, "+0.25"},
		{"brightness", 0.25, false, "0.25"},
		{"brightness", -0.15, true, "-0.15"},
		{"brightness", 0.004, true, "+0.004"},
		{"gamma", 1.5, true, "1.50"},
		{"gamma", 1.654, false, "1.654"},
	}
	for _, tc := range displayCases {
		if got := formatValue(tc.key, tc.in, tc.includePlus); got != tc.want {
			t.Errorf("formatValue(%q, %v, %v) = %q, want %q", tc.key, tc.in, tc.includePlus, got, tc.want)
		}
	}
}

func TestParseControlValue(t *testing.T) {
	if v, err := parseControlValue("brightness", "-0.15"); err != nil || v != -0.15 {
		t.Fatalf("got (%v, %v), want (-0.15, nil)", v, err)
	}
	if v, err := parseControlValue("brightness", "-1e-8"); err != nil || v != 0 {
		t.Fatalf("got (%v, %v), want (0, nil)", v, err)
	}
	for _, bad := range []string{"2.0", "-1.1", "NaN", "Inf", "-Inf", "bogus"} {
		if _, err := parseControlValue("brightness", bad); err == nil {
			t.Errorf("expected error for brightness=%q", bad)
		}
	}
	for _, bad := range []string{"0.4", "3.1"} {
		if _, err := parseControlValue("gamma", bad); err == nil {
			t.Errorf("expected error for gamma=%q", bad)
		}
	}
}

func TestParseArgs(t *testing.T) {
	asJSON, live, rest := parseArgs([]string{"--json", "--live", "brightness", "--", "-0.15"})
	if !asJSON || !live || !reflect.DeepEqual(rest, []string{"brightness", "-0.15"}) {
		t.Fatalf("unexpected parseArgs result: json=%v live=%v rest=%#v", asJSON, live, rest)
	}

	var out bytes.Buffer
	code, err := run([]string{"--help"}, deps{stdout: &out, stderr: &bytes.Buffer{}})
	if code != 0 || err != nil || !strings.Contains(out.String(), "Usage: omarchy camera") {
		t.Fatalf("help returned code=%d err=%v out=%q", code, err, out.String())
	}
}

func TestParseWatchCommand(t *testing.T) {
	defaults := map[string]float64{
		"brightness": 0.0,
		"gamma":      1.5,
		"contrast":   1.0,
		"saturation": 1.0,
		"warmth":     0.0,
		"tint":       0.0,
	}

	all := parseWatchCommand("reset", defaults)
	if all.len() != len(controls) || all.vals["gamma"] != 1.5 {
		t.Fatalf("reset = %#v", all)
	}
	one := parseWatchCommand("reset warmth", defaults)
	if one.len() != 1 || one.vals["warmth"] != 0.0 {
		t.Fatalf("reset warmth = %#v", one)
	}
	single := parseWatchCommand("brightness -0.15", defaults)
	if single.len() != 1 || single.vals["brightness"] != -0.15 {
		t.Fatalf("single = %#v", single)
	}
	multi := parseWatchCommand("gamma=1.7 unknown=1 brightness=9 warmth=0.2", defaults)
	if multi.len() != 2 || multi.vals["gamma"] != 1.7 || multi.vals["warmth"] != 0.2 {
		t.Fatalf("multi = %#v", multi)
	}
}

func TestReadState(t *testing.T) {
	dir := t.TempDir()
	omarchyDir := filepath.Join(dir, "omarchy")
	tuningDir := filepath.Join(omarchyDir, "default", "camera", "tunings", "test-cam")
	if err := os.MkdirAll(tuningDir, 0o755); err != nil {
		t.Fatal(err)
	}
	tuningConf := "gamma=1.7\nbrightness=0.1\n"
	if err := os.WriteFile(filepath.Join(tuningDir, "tuning.conf"), []byte(tuningConf), 0o600); err != nil {
		t.Fatal(err)
	}
	envPath := filepath.Join(dir, "camera-relay.env")
	envContent := strings.Join([]string{
		"CAMERA_NAME=cam0",
		"TUNING_NAME=test-cam",
		`CARD_LABEL="Test Camera"`,
		"WIDTH=1280",
		"HEIGHT=720",
		"GAMMA=9.9",
	}, "\n")
	if err := os.WriteFile(envPath, []byte(envContent), 0o600); err != nil {
		t.Fatal(err)
	}

	t.Setenv("OMARCHY_PATH", omarchyDir)
	t.Setenv("OMARCHY_CAMERA_RELAY_ENV", envPath)

	state := readState()
	if !state.Installed || state.Label != "Test Camera" || state.Width != 1280 || state.Height != 720 {
		t.Fatalf("unexpected state metadata: %#v", state)
	}
	if state.Defaults["gamma"] != 1.7 || state.Values["gamma"] != 3.0 {
		t.Fatalf("unexpected gamma defaults=%v value=%v", state.Defaults["gamma"], state.Values["gamma"])
	}
	if state.Values["brightness"] != 0.1 {
		t.Fatalf("expected brightness fallback to shipped default 0.1, got %v", state.Values["brightness"])
	}
}

func TestSendLiveDatagram(t *testing.T) {
	dir := t.TempDir()
	sockPath := filepath.Join(dir, "relay.sock")
	t.Setenv("OMARCHY_CAMERA_RELAY_SOCKET", sockPath)

	updates := newOrderedUpdates()
	updates.set("warmth", 0.45)
	if sendLiveDatagram(updates, -1) {
		t.Fatal("expected sendLiveDatagram to fail when socket does not exist")
	}

	fd, err := syscall.Socket(syscall.AF_UNIX, syscall.SOCK_DGRAM|syscall.SOCK_CLOEXEC, 0)
	if err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(fd)
	if err := syscall.Bind(fd, &syscall.SockaddrUnix{Name: sockPath}); err != nil {
		t.Fatal(err)
	}
	tv := syscall.Timeval{Sec: 2}
	if err := syscall.SetsockoptTimeval(fd, syscall.SOL_SOCKET, syscall.SO_RCVTIMEO, &tv); err != nil {
		t.Fatal(err)
	}

	if !sendLiveDatagram(updates, -1) {
		t.Fatal("expected sendLiveDatagram to succeed")
	}
	buf := make([]byte, 128)
	n, _, err := syscall.Recvfrom(fd, buf, 0)
	if err != nil {
		t.Fatalf("recvfrom failed: %v", err)
	}
	if got := string(buf[:n]); got != "warmth=0.45" {
		t.Fatalf("got payload %q, want %q", got, "warmth=0.45")
	}
}

func TestResolutionActiveStreamGuard(t *testing.T) {
	dir := t.TempDir()
	v4lDir := filepath.Join(dir, "v4l")
	devDir := filepath.Join(dir, "dev")
	if err := os.MkdirAll(filepath.Join(v4lDir, "video50"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(devDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(v4lDir, "video50", "name"), []byte("Front Camera\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(devDir, "video50"), nil, 0o600); err != nil {
		t.Fatal(err)
	}
	envPath := filepath.Join(dir, "camera-relay.env")
	envContent := "CAMERA_NAME=cam0\nTUNING_NAME=anduril-bluechip\nCARD_LABEL=\"Front Camera\"\nWIDTH=1920\nHEIGHT=1080\n"
	if err := os.WriteFile(envPath, []byte(envContent), 0o600); err != nil {
		t.Fatal(err)
	}

	t.Setenv("OMARCHY_PATH", dir)
	t.Setenv("OMARCHY_CAMERA_RELAY_ENV", envPath)
	t.Setenv("OMARCHY_V4L_VIRTUAL_PATH", v4lDir)
	t.Setenv("OMARCHY_DEV_PATH", devDir)

	var persisted [][]string
	var clients uint32
	var openErr error
	var out bytes.Buffer

	d := deps{
		stdout: &out,
		stderr: &bytes.Buffer{},
		openDevice: func(path string, flags int, mode uint32) (int, error) {
			if openErr != nil {
				return -1, openErr
			}
			return 42, nil
		},
		ioctlCall: func(fd int, req uintptr, buf []byte) error {
			if req == vidiocDqEvent {
				binary.LittleEndian.PutUint32(buf[0:4], v4l2EventPriClientUsage)
				binary.LittleEndian.PutUint32(buf[8:12], clients)
			}
			return nil
		},
		closeDevice: func(fd int) error { return nil },
		persistRaw: func(pairs []string) error {
			cp := append([]string(nil), pairs...)
			persisted = append(persisted, cp)
			return nil
		},
	}

	openErr = syscall.EBUSY
	code, err := run([]string{"resolution", "720p"}, d)
	if code != 1 || err == nil || !strings.Contains(err.Error(), "camera") {
		t.Fatalf("EBUSY expected camera runtime error, got code=%d err=%v", code, err)
	}
	if len(persisted) != 0 {
		t.Fatalf("expected no persist on EBUSY, got %#v", persisted)
	}

	openErr = nil
	clients = 1
	code, err = run([]string{"resolution", "720p"}, d)
	if code != 1 || err == nil || !strings.Contains(err.Error(), "using the camera") {
		t.Fatalf("active client expected error, got code=%d err=%v", code, err)
	}
	if len(persisted) != 0 {
		t.Fatalf("expected no persist with active client, got %#v", persisted)
	}

	out.Reset()
	code, err = run([]string{"resolution", "1080p"}, d)
	if code != 0 || err != nil || strings.TrimSpace(out.String()) != "1080p (1920x1080)" {
		t.Fatalf("same resolution with active client got code=%d err=%v out=%q", code, err, out.String())
	}
	if len(persisted) != 0 {
		t.Fatalf("expected no persist for unchanged resolution, got %#v", persisted)
	}

	clients = 0
	out.Reset()
	code, err = run([]string{"resolution", "1080p"}, d)
	if code != 0 || err != nil {
		t.Fatalf("idle resolution 1080p failed: code=%d err=%v", code, err)
	}
	wantPersist := [][]string{{"width=1920", "height=1080"}}
	if !reflect.DeepEqual(persisted, wantPersist) {
		t.Fatalf("persisted = %#v, want %#v", persisted, wantPersist)
	}
}

func TestWatchStdinCommandsAndEOF(t *testing.T) {
	dir := t.TempDir()
	v4lDir := filepath.Join(dir, "v4l")
	devDir := filepath.Join(dir, "dev")
	if err := os.MkdirAll(filepath.Join(v4lDir, "video50"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(devDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(v4lDir, "video50", "name"), []byte("Front Camera\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(devDir, "video50"), nil, 0o600); err != nil {
		t.Fatal(err)
	}
	envPath := filepath.Join(dir, "camera-relay.env")
	envContent := "CAMERA_NAME=cam0\nTUNING_NAME=anduril-bluechip\nCARD_LABEL=\"Front Camera\"\nWIDTH=1920\nHEIGHT=1080\n"
	if err := os.WriteFile(envPath, []byte(envContent), 0o600); err != nil {
		t.Fatal(err)
	}
	sockPath := filepath.Join(dir, "relay.sock")
	t.Setenv("OMARCHY_PATH", dir)
	t.Setenv("OMARCHY_CAMERA_RELAY_ENV", envPath)
	t.Setenv("OMARCHY_V4L_VIRTUAL_PATH", v4lDir)
	t.Setenv("OMARCHY_DEV_PATH", devDir)
	t.Setenv("OMARCHY_CAMERA_RELAY_SOCKET", sockPath)

	rxFd, err := syscall.Socket(syscall.AF_UNIX, syscall.SOCK_DGRAM|syscall.SOCK_CLOEXEC, 0)
	if err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(rxFd)
	if err := syscall.Bind(rxFd, &syscall.SockaddrUnix{Name: sockPath}); err != nil {
		t.Fatal(err)
	}
	tv := syscall.Timeval{Sec: 2}
	if err := syscall.SetsockoptTimeval(rxFd, syscall.SOL_SOCKET, syscall.SO_RCVTIMEO, &tv); err != nil {
		t.Fatal(err)
	}

	v4lPipe := make([]int, 2)
	if err := syscall.Pipe2(v4lPipe, syscall.O_NONBLOCK|syscall.O_CLOEXEC); err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(v4lPipe[1])

	inPair, err := syscall.Socketpair(syscall.AF_UNIX, syscall.SOCK_STREAM|syscall.SOCK_CLOEXEC, 0)
	if err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(inPair[0])
	defer syscall.Close(inPair[1])

	stopCh := make(chan struct{})
	exitCh := make(chan int, 1)
	var reads atomic.Int64
	var eofSeen atomic.Bool
	d := deps{
		stdout: &bytes.Buffer{},
		stderr: &bytes.Buffer{},
		openDevice: func(path string, flags int, mode uint32) (int, error) {
			return v4lPipe[0], nil
		},
		ioctlCall: func(fd int, req uintptr, buf []byte) error {
			if req == vidiocDqEvent {
				return syscall.EAGAIN
			}
			return nil
		},
		closeDevice: syscall.Close,
		persistRaw:  func(pairs []string) error { return nil },
		readStdin: func(fd int, p []byte) (int, error) {
			reads.Add(1)
			n, err := syscall.Read(fd, p)
			if n == 0 && err == nil {
				eofSeen.Store(true)
			}
			return n, err
		},
		stdinFd: inPair[0],
		stopCh:  stopCh,
	}

	go func() {
		exitCh <- cmdWatch(d)
	}()

	if _, err := syscall.Write(inPair[1], []byte("warmth=0.35\n")); err != nil {
		t.Fatal(err)
	}
	buf := make([]byte, 128)
	n, _, err := syscall.Recvfrom(rxFd, buf, 0)
	if err != nil {
		t.Fatalf("recvfrom failed: %v", err)
	}
	if got := string(buf[:n]); got != "warmth=0.35" {
		t.Fatalf("got payload %q, want %q", got, "warmth=0.35")
	}

	if err := syscall.Shutdown(inPair[1], syscall.SHUT_WR); err != nil {
		t.Fatal(err)
	}
	deadline := time.Now().Add(time.Second)
	for !eofSeen.Load() && time.Now().Before(deadline) {
		time.Sleep(5 * time.Millisecond)
	}
	if !eofSeen.Load() {
		t.Fatal("cmdWatch never read EOF on half-closed stdin socket")
	}
	countAfterEOF := reads.Load()
	time.Sleep(50 * time.Millisecond)
	if got := reads.Load(); got != countAfterEOF {
		t.Fatalf("cmdWatch spun on stdin after EOF: reads jumped from %d to %d", countAfterEOF, got)
	}
	close(stopCh)

	select {
	case code := <-exitCh:
		if code != 0 {
			t.Fatalf("cmdWatch exited with %d, want 0", code)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("cmdWatch did not exit after stopCh closed")
	}
}

func TestWatchDrainsLargeStdinBeforeClose(t *testing.T) {
	dir := t.TempDir()
	v4lDir := filepath.Join(dir, "v4l")
	devDir := filepath.Join(dir, "dev")
	if err := os.MkdirAll(filepath.Join(v4lDir, "video50"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(devDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(v4lDir, "video50", "name"), []byte("Front Camera\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(devDir, "video50"), nil, 0o600); err != nil {
		t.Fatal(err)
	}
	envPath := filepath.Join(dir, "camera-relay.env")
	envContent := "CAMERA_NAME=cam0\nTUNING_NAME=anduril-bluechip\nCARD_LABEL=\"Front Camera\"\nWIDTH=1920\nHEIGHT=1080\n"
	if err := os.WriteFile(envPath, []byte(envContent), 0o600); err != nil {
		t.Fatal(err)
	}
	sockPath := filepath.Join(dir, "relay.sock")
	t.Setenv("OMARCHY_PATH", dir)
	t.Setenv("OMARCHY_CAMERA_RELAY_ENV", envPath)
	t.Setenv("OMARCHY_V4L_VIRTUAL_PATH", v4lDir)
	t.Setenv("OMARCHY_DEV_PATH", devDir)
	t.Setenv("OMARCHY_CAMERA_RELAY_SOCKET", sockPath)

	rxFd, err := syscall.Socket(syscall.AF_UNIX, syscall.SOCK_DGRAM|syscall.SOCK_CLOEXEC, 0)
	if err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(rxFd)
	if err := syscall.Bind(rxFd, &syscall.SockaddrUnix{Name: sockPath}); err != nil {
		t.Fatal(err)
	}
	tv := syscall.Timeval{Sec: 2}
	if err := syscall.SetsockoptTimeval(rxFd, syscall.SOL_SOCKET, syscall.SO_RCVTIMEO, &tv); err != nil {
		t.Fatal(err)
	}

	v4lPipe := make([]int, 2)
	if err := syscall.Pipe2(v4lPipe, syscall.O_NONBLOCK|syscall.O_CLOEXEC); err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(v4lPipe[1])

	inPipe := make([]int, 2)
	if err := syscall.Pipe2(inPipe, syscall.O_CLOEXEC); err != nil {
		t.Fatal(err)
	}
	defer syscall.Close(inPipe[0])

	payload := []byte(strings.Repeat("\n", 5000) + "brightness=0.42\n")
	if _, err := syscall.Write(inPipe[1], payload); err != nil {
		t.Fatal(err)
	}
	if err := syscall.Close(inPipe[1]); err != nil {
		t.Fatal(err)
	}

	stopCh := make(chan struct{})
	exitCh := make(chan int, 1)
	d := deps{
		stdout: &bytes.Buffer{},
		stderr: &bytes.Buffer{},
		openDevice: func(path string, flags int, mode uint32) (int, error) {
			return v4lPipe[0], nil
		},
		ioctlCall: func(fd int, req uintptr, buf []byte) error {
			if req == vidiocDqEvent {
				return syscall.EAGAIN
			}
			return nil
		},
		closeDevice: syscall.Close,
		persistRaw:  func(pairs []string) error { return nil },
		stdinFd:     inPipe[0],
		stopCh:      stopCh,
	}

	go func() {
		exitCh <- cmdWatch(d)
	}()

	buf := make([]byte, 128)
	n, _, err := syscall.Recvfrom(rxFd, buf, 0)
	if err != nil {
		t.Fatalf("recvfrom failed: %v", err)
	}
	if got := string(buf[:n]); got != "brightness=0.42" {
		t.Fatalf("got payload %q, want %q", got, "brightness=0.42")
	}

	close(stopCh)
	select {
	case code := <-exitCh:
		if code != 0 {
			t.Fatalf("cmdWatch exited with %d, want 0", code)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("cmdWatch did not exit after stopCh closed")
	}
}
