package presence

import (
	"bufio"
	"context"
	"encoding/json"
	"net"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"golang.org/x/sys/unix"
)

type testServerHandle struct {
	sockPath string
	srv      *Server
	cancel   context.CancelFunc
	done     chan error
}

func startTestServer(t *testing.T, srv *Server) *testServerHandle {
	t.Helper()
	sockPath := filepath.Join(t.TempDir(), "presence.sock")
	listenFD, err := ListenBound(sockPath, 0o600, -1)
	if err != nil {
		t.Fatalf("ListenBound: %v", err)
	}
	ctx, cancel := context.WithCancel(context.Background())
	done := make(chan error, 1)
	go func() {
		defer unix.Close(listenFD)
		done <- srv.Serve(ctx, listenFD)
	}()
	h := &testServerHandle{sockPath: sockPath, srv: srv, cancel: cancel, done: done}
	t.Cleanup(func() {
		cancel()
		<-done
	})
	return h
}

func callSocket(t *testing.T, sockPath string, req Request) Response {
	t.Helper()
	conn, err := net.Dial("unix", sockPath)
	if err != nil {
		t.Fatalf("Dial: %v", err)
	}
	defer conn.Close()
	if err := json.NewEncoder(conn).Encode(req); err != nil {
		t.Fatalf("Encode: %v", err)
	}
	line, err := bufio.NewReader(conn).ReadBytes('\n')
	if err != nil {
		t.Fatalf("ReadBytes: %v", err)
	}
	var resp Response
	if err := json.Unmarshal(line, &resp); err != nil {
		t.Fatalf("Unmarshal %q: %v", string(line), err)
	}
	return resp
}

func TestServerKeyboardsAndValidation(t *testing.T) {
	srv := &Server{
		SysDir:     filepath.Join(t.TempDir(), "missing-sys"),
		DevDir:     filepath.Join(t.TempDir(), "missing-dev"),
		AllowedUID: os.Getuid(),
	}
	h := startTestServer(t, srv)

	// Verify empty slice encodes as [] and not null.
	conn, err := net.Dial("unix", h.sockPath)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := conn.Write([]byte(`{"cmd":"keyboards","combo":"leftctrl+rightctrl"}` + "\n")); err != nil {
		t.Fatal(err)
	}
	raw, err := bufio.NewReader(conn).ReadString('\n')
	conn.Close()
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(raw, `"ok":true`) || !strings.Contains(raw, `"keyboards":[]`) {
		t.Fatalf("unexpected keyboards response: %s", raw)
	}

	// Bad combo returns structured error.
	resp := callSocket(t, h.sockPath, Request{Cmd: "wait", Combo: "esc+leftctrl"})
	if resp.OK || resp.Result != "error" || resp.Error == "" {
		t.Fatalf("expected combo validation error, got %+v", resp)
	}

	// Unknown command returns structured error.
	resp = callSocket(t, h.sockPath, Request{Cmd: "sniff"})
	if resp.OK || resp.Result != "error" {
		t.Fatalf("expected unknown cmd error, got %+v", resp)
	}

	// Missing physical keyboard returns no-keyboard cleanly without AllowVirtual.
	resp = callSocket(t, h.sockPath, Request{Cmd: "wait", TimeoutMs: 50})
	if resp.OK || resp.Result != "no-keyboard" {
		t.Fatalf("expected no-keyboard, got %+v", resp)
	}
}

func TestServerPeerDisconnectCancelsWait(t *testing.T) {
	started := make(chan struct{})
	cancelled := make(chan struct{})
	srv := &Server{
		AllowedUID: os.Getuid(),
		waitFn: func(ctx context.Context, _ *Watcher) error {
			close(started)
			<-ctx.Done()
			close(cancelled)
			return ctx.Err()
		},
	}
	h := startTestServer(t, srv)

	conn, err := net.Dial("unix", h.sockPath)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := conn.Write([]byte(`{"cmd":"wait","timeoutMs":30000}` + "\n")); err != nil {
		t.Fatal(err)
	}
	<-started
	conn.Close()

	select {
	case <-cancelled:
	case <-time.After(2 * time.Second):
		t.Fatal("server did not cancel Wait promptly after peer closed connection")
	}
}

func TestServerHalfCloseDoesNotCancelWait(t *testing.T) {
	srv := &Server{
		AllowedUID: os.Getuid(),
		waitFn: func(ctx context.Context, _ *Watcher) error {
			select {
			case <-time.After(50 * time.Millisecond):
				return nil
			case <-ctx.Done():
				return ctx.Err()
			}
		},
	}
	h := startTestServer(t, srv)

	conn, err := net.DialUnix("unix", nil, &net.UnixAddr{Name: h.sockPath, Net: "unix"})
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	if _, err := conn.Write([]byte(`{"cmd":"wait","timeoutMs":500}` + "\n")); err != nil {
		t.Fatal(err)
	}
	if err := conn.CloseWrite(); err != nil {
		t.Fatal(err)
	}
	var resp Response
	if err := json.NewDecoder(conn).Decode(&resp); err != nil {
		t.Fatalf("Decode after CloseWrite: %v", err)
	}
	if !resp.OK || resp.Result != "confirmed" {
		t.Fatalf("expected confirmed after CloseWrite, got %+v", resp)
	}
}

func TestServerWaitResultMappingAndSerialization(t *testing.T) {
	var mu sync.Mutex
	var inFlight, maxInFlight int

	srv := &Server{
		AllowedUID: os.Getuid(),
		waitFn: func(_ context.Context, w *Watcher) error {
			mu.Lock()
			inFlight++
			if inFlight > maxInFlight {
				maxInFlight = inFlight
			}
			mu.Unlock()
			time.Sleep(25 * time.Millisecond)
			mu.Lock()
			inFlight--
			mu.Unlock()

			switch w.Combo.Spec {
			case "leftctrl+rightctrl":
				return nil
			case "leftalt+rightalt":
				return ErrTimeout
			case "leftshift+rightshift":
				return ErrDenied
			default:
				return ErrNoKeyboard
			}
		},
	}
	h := startTestServer(t, srv)

	cases := []struct {
		combo string
		ok    bool
		res   string
	}{
		{"leftctrl+rightctrl", true, "confirmed"},
		{"leftalt+rightalt", false, "timeout"},
		{"leftshift+rightshift", false, "denied"},
		{"f1+f2", false, "no-keyboard"},
	}

	var wg sync.WaitGroup
	for _, tc := range cases {
		wg.Add(1)
		go func(tc struct {
			combo string
			ok    bool
			res   string
		}) {
			defer wg.Done()
			resp := callSocket(t, h.sockPath, Request{Cmd: "wait", Combo: tc.combo, TimeoutMs: 1000})
			if resp.OK != tc.ok || resp.Result != tc.res {
				t.Errorf("combo %q: got %+v, want ok=%v result=%q", tc.combo, resp, tc.ok, tc.res)
			}
		}(tc)
	}
	wg.Wait()
	mu.Lock()
	gotMax := maxInFlight
	mu.Unlock()
	if gotMax != 1 {
		t.Fatalf("expected concurrent wait requests to serialize (maxInFlight=1), got %d", gotMax)
	}
}

func TestServerSO_PEERCREDRejectsWrongUID(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("root uid 0 is always permitted by SO_PEERCRED policy")
	}
	srv := &Server{
		SysDir:     filepath.Join(t.TempDir(), "missing"),
		DevDir:     filepath.Join(t.TempDir(), "missing"),
		AllowedUID: os.Getuid() + 1,
	}
	h := startTestServer(t, srv)

	conn, err := net.Dial("unix", h.sockPath)
	if err != nil {
		t.Fatal(err)
	}
	defer conn.Close()
	_, _ = conn.Write([]byte(`{"cmd":"keyboards"}` + "\n"))
	_ = conn.SetReadDeadline(time.Now().Add(time.Second))
	var buf [64]byte
	if n, err := conn.Read(buf[:]); err == nil || n > 0 {
		t.Fatalf("expected unauthorized UID to be dropped immediately, got n=%d %q", n, string(buf[:n]))
	}
}
