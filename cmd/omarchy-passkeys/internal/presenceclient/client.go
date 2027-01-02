// Package presenceclient talks to omarchy-passkeys-presence-core over its
// restricted AF_UNIX IPC socket and also offers read-only sysfs inspection for
// unprivileged diagnostics.
package presenceclient

import (
	"bufio"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"net"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"time"
)

const (
	DefaultSocketPath = "/run/omarchy-passkeys-presence/presence.sock"
	dialTimeout       = 2 * time.Second
)

var (
	ErrTimeout    = errors.New("presence: timed out")
	ErrDenied     = errors.New("presence: denied")
	ErrNoKeyboard = errors.New("presence: no physical keyboard")
)

// Keyboard describes one physical keyboard eligible to confirm user presence.
type Keyboard struct {
	Node string `json:"node"`
	Name string `json:"name"`
}

type rpcRequest struct {
	Cmd       string `json:"cmd"`
	Combo     string `json:"combo,omitempty"`
	TimeoutMs int64  `json:"timeoutMs,omitempty"`
}

type rpcResponse struct {
	OK        bool       `json:"ok"`
	Result    string     `json:"result,omitempty"`
	Keyboards []Keyboard `json:"keyboards,omitempty"`
	Error     string     `json:"error,omitempty"`
}

// Client queries the isolated presence helper daemon over AF_UNIX.
type Client struct {
	SocketPath string
	Timeout    time.Duration
	Combo      *Combo
}

// New creates a Client for socketPath with the given confirmation timeout.
func New(socketPath string, timeout time.Duration) *Client {
	if socketPath == "" {
		socketPath = DefaultSocketPath
	}
	if timeout <= 0 {
		timeout = 30 * time.Second
	}
	return &Client{SocketPath: socketPath, Timeout: timeout}
}

func (c *Client) combo() *Combo {
	if c.Combo != nil {
		return c.Combo
	}
	return DefaultCombo()
}

// Keyboards asks the presence helper for eligible physical keyboards.
func (c *Client) Keyboards(ctx context.Context) ([]Keyboard, error) {
	resp, err := c.call(ctx, rpcRequest{Cmd: "keyboards", Combo: c.combo().Spec}, dialTimeout+time.Second)
	if err != nil {
		return nil, err
	}
	if !resp.OK {
		return nil, fmt.Errorf("presence helper: %s", resp.Error)
	}
	if resp.Keyboards == nil {
		return []Keyboard{}, nil
	}
	return resp.Keyboards, nil
}

// Wait blocks until the configured physical-keyboard combo is confirmed, denied,
// timed out, or ctx is cancelled (which closes the socket to abort the helper wait).
func (c *Client) Wait(ctx context.Context) error {
	timeout := c.Timeout
	if timeout <= 0 {
		timeout = 30 * time.Second
	}
	resp, err := c.call(ctx, rpcRequest{
		Cmd:       "wait",
		Combo:     c.combo().Spec,
		TimeoutMs: timeout.Milliseconds(),
	}, timeout+2*time.Second)
	if err != nil {
		if ctx.Err() != nil {
			return ctx.Err()
		}
		return err
	}
	if resp.OK && resp.Result == "confirmed" {
		return nil
	}
	switch resp.Result {
	case "timeout":
		return ErrTimeout
	case "denied":
		return ErrDenied
	case "no-keyboard":
		return ErrNoKeyboard
	default:
		if resp.Error != "" {
			return fmt.Errorf("presence: %s", resp.Error)
		}
		return fmt.Errorf("presence: unexpected result %q", resp.Result)
	}
}

func (c *Client) call(ctx context.Context, req rpcRequest, deadline time.Duration) (rpcResponse, error) {
	sock := c.SocketPath
	if sock == "" {
		sock = DefaultSocketPath
	}
	conn, err := (&net.Dialer{Timeout: dialTimeout}).DialContext(ctx, "unix", sock)
	if err != nil {
		return rpcResponse{}, err
	}

	stopClose := make(chan struct{})
	defer close(stopClose)
	go func() {
		select {
		case <-ctx.Done():
			_ = conn.Close()
		case <-stopClose:
		}
	}()
	defer conn.Close()

	_ = conn.SetDeadline(time.Now().Add(deadline))
	payload, err := json.Marshal(req)
	if err != nil {
		return rpcResponse{}, err
	}
	payload = append(payload, '\n')
	if _, err := conn.Write(payload); err != nil {
		return rpcResponse{}, err
	}
	line, err := bufio.NewReader(conn).ReadBytes('\n')
	if err != nil {
		return rpcResponse{}, err
	}
	var resp rpcResponse
	if err := json.Unmarshal(line, &resp); err != nil {
		return rpcResponse{}, fmt.Errorf("invalid presence response: %w", err)
	}
	return resp, nil
}

// ProbePhysicalKeyboardsSysfs inspects sysfs directly without opening any
// /dev/input node, for unprivileged diagnostics when the helper is stopped.
func ProbePhysicalKeyboardsSysfs(sysDir string, combo *Combo) []Keyboard {
	if sysDir == "" {
		sysDir = "/sys/class/input"
	}
	if combo == nil {
		combo = DefaultCombo()
	}
	entries, err := os.ReadDir(sysDir)
	if err != nil {
		return nil
	}
	var out []Keyboard
	for _, e := range entries {
		name := e.Name()
		if !strings.HasPrefix(name, "event") {
			continue
		}
		base := filepath.Join(sysDir, name)
		real, err := filepath.EvalSymlinks(filepath.Join(base, "device"))
		if err != nil || strings.Contains(real, "/devices/virtual/") || !strings.HasPrefix(real, "/sys/devices/") {
			continue
		}
		caps, err := os.ReadFile(filepath.Join(base, "device", "capabilities", "key"))
		if err != nil || !hasKeys(string(caps), combo.Codes...) {
			continue
		}
		kbName, _ := os.ReadFile(filepath.Join(base, "device", "name"))
		out = append(out, Keyboard{Node: name, Name: strings.TrimSpace(string(kbName))})
	}
	return out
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
