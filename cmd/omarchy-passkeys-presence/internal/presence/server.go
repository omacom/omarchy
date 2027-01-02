package presence

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"time"

	"golang.org/x/sys/unix"
)

const (
	DefaultSocketPath  = "/run/omarchy-passkeys-presence/presence.sock"
	DefaultWaitTimeout = 30 * time.Second
	maxWaitTimeout     = 10 * time.Minute
	maxRequestBytes    = 4096
	readLineTimeout    = 5 * time.Second
)

// Request is a single JSON-lines request on the presence socket.
type Request struct {
	Cmd       string `json:"cmd"`
	Combo     string `json:"combo,omitempty"`
	TimeoutMs int64  `json:"timeoutMs,omitempty"`
}

// Response is a single JSON-lines response on the presence socket.
type Response struct {
	OK        bool        `json:"ok"`
	Result    string      `json:"result,omitempty"`
	Keyboards *[]Keyboard `json:"keyboards,omitempty"`
	Error     string      `json:"error,omitempty"`
}

// Server exposes physical keyboard presence over a restricted AF_UNIX socket
// without using net or exposing raw key events.
type Server struct {
	SysDir       string
	DevDir       string
	AllowedUID   int // < 0 means allow root and same UID as server process
	AllowVirtual bool

	waitSem chan struct{}
	once    sync.Once
	waitFn  func(context.Context, *Watcher) error
}

func (s *Server) init() {
	s.once.Do(func() {
		s.waitSem = make(chan struct{}, 1)
	})
}

// ListenBound binds a SOCK_STREAM AF_UNIX socket at path with the requested mode
// and optional owning group ID (when gid >= 0 and running as root).
func ListenBound(path string, mode os.FileMode, gid int) (int, error) {
	if path == "" {
		return -1, errors.New("presence: empty socket path")
	}
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		return -1, fmt.Errorf("create socket directory: %w", err)
	}
	if err := removeStaleSocket(path); err != nil {
		return -1, err
	}
	fd, err := unix.Socket(unix.AF_UNIX, unix.SOCK_STREAM|unix.SOCK_CLOEXEC|unix.SOCK_NONBLOCK, 0)
	if err != nil {
		return -1, fmt.Errorf("create unix socket: %w", err)
	}
	if err := unix.Bind(fd, &unix.SockaddrUnix{Name: path}); err != nil {
		_ = unix.Close(fd)
		return -1, fmt.Errorf("bind %s: %w", path, err)
	}
	if gid >= 0 && os.Geteuid() == 0 {
		if err := os.Chown(path, -1, gid); err != nil {
			_ = unix.Close(fd)
			_ = os.Remove(path)
			return -1, fmt.Errorf("chown %s: %w", path, err)
		}
	}
	if mode == 0 {
		mode = 0o660
	}
	if err := os.Chmod(path, mode); err != nil {
		_ = unix.Close(fd)
		_ = os.Remove(path)
		return -1, fmt.Errorf("chmod %s: %w", path, err)
	}
	if err := unix.Listen(fd, 16); err != nil {
		_ = unix.Close(fd)
		_ = os.Remove(path)
		return -1, fmt.Errorf("listen %s: %w", path, err)
	}
	return fd, nil
}

func removeStaleSocket(path string) error {
	info, err := os.Lstat(path)
	if errors.Is(err, os.ErrNotExist) {
		return nil
	}
	if err != nil {
		return fmt.Errorf("stat %s: %w", path, err)
	}
	if info.Mode()&os.ModeSocket == 0 {
		return fmt.Errorf("refusing to remove non-socket %s", path)
	}
	if err := os.Remove(path); err != nil && !errors.Is(err, os.ErrNotExist) {
		return fmt.Errorf("remove stale socket %s: %w", path, err)
	}
	return nil
}

// ListenFD returns a systemd socket-activated listening file descriptor named
// "presence" (or the single passed descriptor) when running under systemd.
func ListenFD() (int, bool, error) {
	pidStr := os.Getenv("LISTEN_PID")
	fdsStr := os.Getenv("LISTEN_FDS")
	if pidStr == "" || fdsStr == "" {
		return -1, false, nil
	}
	pid, err := strconv.Atoi(pidStr)
	if err != nil || pid != os.Getpid() {
		return -1, false, nil
	}
	nfds, err := strconv.Atoi(fdsStr)
	if err != nil || nfds <= 0 {
		return -1, false, nil
	}
	names := strings.Split(os.Getenv("LISTEN_FDNAMES"), ":")
	chosen := -1
	for i := 0; i < nfds; i++ {
		if i < len(names) && names[i] == "presence" {
			chosen = 3 + i
			break
		}
	}
	if chosen < 0 && nfds == 1 {
		chosen = 3
	}
	if chosen < 0 {
		return -1, false, nil
	}
	for i := 0; i < nfds; i++ {
		fd := 3 + i
		unix.CloseOnExec(fd)
		if fd != chosen {
			_ = unix.Close(fd)
		}
	}
	_ = os.Unsetenv("LISTEN_PID")
	_ = os.Unsetenv("LISTEN_FDS")
	_ = os.Unsetenv("LISTEN_FDNAMES")
	if err := unix.SetNonblock(chosen, true); err != nil {
		_ = unix.Close(chosen)
		return -1, false, fmt.Errorf("configure activated fd: %w", err)
	}
	return chosen, true, nil
}

// Serve accepts connections on listenFD until ctx is cancelled, then waits for
// active client handlers to return. It does not close listenFD.
func (s *Server) Serve(ctx context.Context, listenFD int) error {
	s.init()
	if err := unix.SetNonblock(listenFD, true); err != nil {
		return fmt.Errorf("set listener nonblock: %w", err)
	}
	var pipeFDs [2]int
	if err := unix.Pipe2(pipeFDs[:], unix.O_NONBLOCK|unix.O_CLOEXEC); err != nil {
		return fmt.Errorf("create wakeup pipe: %w", err)
	}
	stopWatch := make(chan struct{})
	defer close(stopWatch)
	defer unix.Close(pipeFDs[0])
	go func() {
		select {
		case <-ctx.Done():
		case <-stopWatch:
		}
		_ = unix.Close(pipeFDs[1])
	}()

	var wg sync.WaitGroup
	defer wg.Wait()

	fds := []unix.PollFd{
		{Fd: int32(listenFD), Events: unix.POLLIN},
		{Fd: int32(pipeFDs[0]), Events: unix.POLLIN},
	}
	for {
		if ctx.Err() != nil {
			return nil
		}
		fds[0].Revents = 0
		fds[1].Revents = 0
		if _, err := unix.Poll(fds, -1); err != nil {
			if errors.Is(err, unix.EINTR) {
				continue
			}
			return err
		}
		if fds[1].Revents != 0 || ctx.Err() != nil {
			return nil
		}
		if fds[0].Revents&unix.POLLIN == 0 {
			if fds[0].Revents&(unix.POLLERR|unix.POLLHUP|unix.POLLNVAL) != 0 {
				return errors.New("presence: listener closed")
			}
			continue
		}
		for {
			connFD, _, err := unix.Accept4(listenFD, unix.SOCK_CLOEXEC)
			if errors.Is(err, unix.EAGAIN) || errors.Is(err, unix.EWOULDBLOCK) {
				break
			}
			if errors.Is(err, unix.EINTR) {
				continue
			}
			if err != nil {
				if ctx.Err() != nil {
					return nil
				}
				return err
			}
			if !s.allowPeer(connFD) {
				_ = unix.Close(connFD)
				continue
			}
			wg.Add(1)
			go func(fd int) {
				defer wg.Done()
				s.handleConn(ctx, fd)
			}(connFD)
		}
	}
}

func (s *Server) allowPeer(connFD int) bool {
	ucred, err := unix.GetsockoptUcred(connFD, unix.SOL_SOCKET, unix.SO_PEERCRED)
	if err != nil {
		return false
	}
	if ucred.Uid == 0 {
		return true
	}
	if s.AllowedUID >= 0 {
		return int(ucred.Uid) == s.AllowedUID
	}
	return int(ucred.Uid) == os.Getuid()
}

func (s *Server) handleConn(ctx context.Context, connFD int) {
	defer unix.Close(connFD)

	line, err := readLineWithTimeout(connFD, maxRequestBytes, readLineTimeout)
	if err != nil {
		return
	}
	var req Request
	if err := json.Unmarshal(line, &req); err != nil {
		writeResponse(connFD, errorResp(fmt.Sprintf("invalid request: %v", err)))
		return
	}
	resp := s.dispatch(ctx, connFD, req)
	writeResponse(connFD, resp)
}

func (s *Server) dispatch(ctx context.Context, connFD int, req Request) Response {
	combo, err := parseRequestCombo(req.Combo)
	if err != nil {
		return errorResp(err.Error())
	}
	w := &Watcher{
		SysDir:       s.sysDir(),
		DevDir:       s.devDir(),
		Combo:        combo,
		allowVirtual: s.AllowVirtual,
	}

	switch req.Cmd {
	case "keyboards":
		kbs := w.Keyboards()
		if kbs == nil {
			kbs = []Keyboard{}
		}
		return Response{OK: true, Keyboards: &kbs}
	case "wait":
		timeout := DefaultWaitTimeout
		if req.TimeoutMs < 0 {
			return errorResp("negative timeoutMs")
		}
		if req.TimeoutMs > 0 {
			timeout = time.Duration(req.TimeoutMs) * time.Millisecond
		}
		if timeout > maxWaitTimeout {
			timeout = maxWaitTimeout
		}
		w.Timeout = timeout
		return s.handleWait(ctx, connFD, w)
	default:
		return errorResp(fmt.Sprintf("unknown cmd %q", req.Cmd))
	}
}

func (s *Server) handleWait(ctx context.Context, connFD int, w *Watcher) Response {
	waitCtx, cancel := context.WithCancel(ctx)
	defer cancel()

	// Cancel wait immediately if the client closes its socket while waiting.
	stopMonitor := make(chan struct{})
	monitorDone := make(chan struct{})
	go func() {
		defer close(monitorDone)
		watchPeerDisconnect(connFD, stopMonitor, cancel)
	}()
	defer func() {
		close(stopMonitor)
		<-monitorDone
	}()

	select {
	case s.waitSem <- struct{}{}:
		defer func() { <-s.waitSem }()
	case <-waitCtx.Done():
		return errorResp("request cancelled")
	}

	waitFn := s.waitFn
	if waitFn == nil {
		waitFn = func(ctx context.Context, watcher *Watcher) error {
			return watcher.Wait(ctx)
		}
	}
	err := waitFn(waitCtx, w)
	switch {
	case err == nil:
		return Response{OK: true, Result: "confirmed"}
	case errors.Is(err, ErrTimeout):
		return Response{OK: false, Result: "timeout"}
	case errors.Is(err, ErrDenied):
		return Response{OK: false, Result: "denied"}
	case errors.Is(err, ErrNoKeyboard):
		return Response{OK: false, Result: "no-keyboard"}
	default:
		return errorResp(err.Error())
	}
}

func (s *Server) sysDir() string {
	if s.SysDir != "" {
		return s.SysDir
	}
	return "/sys/class/input"
}

func (s *Server) devDir() string {
	if s.DevDir != "" {
		return s.DevDir
	}
	return "/dev/input"
}

func parseRequestCombo(spec string) (*Combo, error) {
	if strings.TrimSpace(spec) == "" {
		return DefaultCombo(), nil
	}
	return ParseCombo(spec)
}

func errorResp(msg string) Response {
	clean := strings.TrimSpace(strings.ReplaceAll(strings.ReplaceAll(msg, "\r", " "), "\n", " "))
	return Response{OK: false, Result: "error", Error: clean}
}

func writeResponse(fd int, resp Response) {
	b, err := json.Marshal(resp)
	if err != nil {
		b = []byte(`{"ok":false,"result":"error","error":"encode failure"}`)
	}
	b = append(b, '\n')
	for len(b) > 0 {
		n, werr := unix.Write(fd, b)
		if errors.Is(werr, unix.EINTR) {
			continue
		}
		if errors.Is(werr, unix.EAGAIN) || errors.Is(werr, unix.EWOULDBLOCK) {
			fds := []unix.PollFd{{Fd: int32(fd), Events: unix.POLLOUT}}
			if _, perr := unix.Poll(fds, 1000); perr != nil && !errors.Is(perr, unix.EINTR) {
				return
			}
			continue
		}
		if werr != nil || n <= 0 {
			return
		}
		b = b[n:]
	}
}

func readLineWithTimeout(fd int, maxBytes int, timeout time.Duration) ([]byte, error) {
	deadline := time.Now().Add(timeout)
	var line []byte
	var one [256]byte
	for {
		left := time.Until(deadline)
		if left <= 0 {
			return nil, errors.New("read timeout")
		}
		ms := int(left/time.Millisecond) + 1
		fds := []unix.PollFd{{Fd: int32(fd), Events: unix.POLLIN}}
		nReady, err := unix.Poll(fds, ms)
		if errors.Is(err, unix.EINTR) {
			continue
		}
		if err != nil {
			return nil, err
		}
		if nReady == 0 {
			return nil, errors.New("read timeout")
		}
		if fds[0].Revents&(unix.POLLERR|unix.POLLNVAL) != 0 {
			return nil, errors.New("socket error")
		}
		n, rerr := unix.Read(fd, one[:])
		if errors.Is(rerr, unix.EINTR) || errors.Is(rerr, unix.EAGAIN) {
			continue
		}
		if rerr != nil {
			return nil, rerr
		}
		if n == 0 {
			if len(line) == 0 {
				return nil, errors.New("unexpected EOF")
			}
			return line, nil
		}
		if idx := bytes.IndexByte(one[:n], '\n'); idx >= 0 {
			if len(line)+idx > maxBytes {
				return nil, errors.New("request too large")
			}
			line = append(line, one[:idx]...)
			return bytes.TrimSpace(line), nil
		}
		if len(line)+n > maxBytes {
			return nil, errors.New("request too large")
		}
		line = append(line, one[:n]...)
	}
}

func watchPeerDisconnect(connFD int, stop <-chan struct{}, cancel context.CancelFunc) {
	var pipeFDs [2]int
	if err := unix.Pipe2(pipeFDs[:], unix.O_NONBLOCK|unix.O_CLOEXEC); err != nil {
		return
	}
	stopDone := make(chan struct{})
	defer close(stopDone)
	defer unix.Close(pipeFDs[0])
	go func() {
		select {
		case <-stop:
		case <-stopDone:
		}
		_ = unix.Close(pipeFDs[1])
	}()

	fds := []unix.PollFd{
		{Fd: int32(connFD), Events: 0},
		{Fd: int32(pipeFDs[0]), Events: unix.POLLIN},
	}
	for {
		fds[0].Revents = 0
		fds[1].Revents = 0
		if _, err := unix.Poll(fds, -1); err != nil {
			if errors.Is(err, unix.EINTR) {
				continue
			}
			cancel()
			return
		}
		if fds[1].Revents != 0 {
			return
		}
		if fds[0].Revents&(unix.POLLHUP|unix.POLLERR|unix.POLLNVAL) != 0 {
			cancel()
			return
		}
	}
}
