package presenceclient

import (
	"bufio"
	"context"
	"encoding/json"
	"errors"
	"net"
	"path/filepath"
	"testing"
	"time"
)

func startFakePresenceServer(t *testing.T, handler func(net.Conn, rpcRequest)) string {
	t.Helper()
	sock := filepath.Join(t.TempDir(), "presence.sock")
	ln, err := net.Listen("unix", sock)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = ln.Close() })
	go func() {
		for {
			c, err := ln.Accept()
			if err != nil {
				return
			}
			go func(conn net.Conn) {
				defer conn.Close()
				line, err := bufio.NewReader(conn).ReadBytes('\n')
				if err != nil {
					return
				}
				var req rpcRequest
				if err := json.Unmarshal(line, &req); err != nil {
					return
				}
				handler(conn, req)
			}(c)
		}
	}()
	return sock
}

func TestClientWaitResults(t *testing.T) {
	cases := []struct {
		resp rpcResponse
		want error
	}{
		{rpcResponse{OK: true, Result: "confirmed"}, nil},
		{rpcResponse{OK: false, Result: "timeout"}, ErrTimeout},
		{rpcResponse{OK: false, Result: "denied"}, ErrDenied},
		{rpcResponse{OK: false, Result: "no-keyboard"}, ErrNoKeyboard},
	}

	for _, tc := range cases {
		sock := startFakePresenceServer(t, func(c net.Conn, req rpcRequest) {
			if req.Cmd != "wait" || req.Combo != "leftctrl+rightctrl" {
				t.Errorf("unexpected req: %+v", req)
			}
			_ = json.NewEncoder(c).Encode(tc.resp)
		})
		cl := New(sock, 2*time.Second)
		err := cl.Wait(context.Background())
		if !errors.Is(err, tc.want) {
			t.Fatalf("resp %+v: got err=%v, want %v", tc.resp, err, tc.want)
		}
	}
}

func TestClientCancelClosesSocketPromptly(t *testing.T) {
	closedOnServer := make(chan struct{})
	sock := startFakePresenceServer(t, func(c net.Conn, _ rpcRequest) {
		var buf [1]byte
		_, _ = c.Read(buf[:])
		close(closedOnServer)
	})
	cl := New(sock, 10*time.Second)
	ctx, cancel := context.WithCancel(context.Background())
	go func() {
		time.Sleep(30 * time.Millisecond)
		cancel()
	}()
	err := cl.Wait(ctx)
	if !errors.Is(err, context.Canceled) {
		t.Fatalf("got err=%v, want context.Canceled", err)
	}
	select {
	case <-closedOnServer:
	case <-time.After(time.Second):
		t.Fatal("server did not observe peer close after context cancel")
	}
}

func TestClientKeyboards(t *testing.T) {
	sock := startFakePresenceServer(t, func(c net.Conn, req rpcRequest) {
		if req.Cmd != "keyboards" {
			t.Errorf("cmd = %q, want keyboards", req.Cmd)
		}
		_ = json.NewEncoder(c).Encode(rpcResponse{
			OK:        true,
			Keyboards: []Keyboard{{Node: "event3", Name: "AT Translated Set 2 keyboard"}},
		})
	})
	cl := New(sock, time.Second)
	kbs, err := cl.Keyboards(context.Background())
	if err != nil {
		t.Fatal(err)
	}
	if len(kbs) != 1 || kbs[0].Node != "event3" {
		t.Fatalf("unexpected keyboards: %+v", kbs)
	}
}
