// Package admin defines the root-only control socket contract for
// omarchy-passkeys-core: one JSON request and one JSON response per connection.
package admin

import (
	"bufio"
	"encoding/json"
	"errors"
	"net"
	"time"
)

const (
	// SocketPath is the root-only control socket.
	SocketPath = "/run/omarchy-passkeys/admin.sock"
	// StatusSocketPath is the read-only desktop status stream.
	StatusSocketPath = "/run/omarchy-passkeys/status.sock"
	// ManageSocketPath is the desktop passkey manager socket.
	ManageSocketPath = "/run/omarchy-passkeys/manage.sock"
	// PresenceSocketPath is the isolated presence helper socket.
	PresenceSocketPath = "/run/omarchy-passkeys-presence/presence.sock"
)

// Request is one admin or manage command.
type Request struct {
	Cmd    string `json:"cmd"`
	PIN    string `json:"pin,omitempty"`
	NewPIN string `json:"newPin,omitempty"`
	ID     []byte `json:"id,omitempty"`
	Code   string `json:"code,omitempty"`
}

// Response is the answer returned by the daemon.
type Response struct {
	OK    bool            `json:"ok"`
	Error string          `json:"error,omitempty"`
	Data  json.RawMessage `json:"data,omitempty"`
}

// Call sends one request to the daemon over path.
func Call(path string, req Request, timeout time.Duration) (*Response, error) {
	conn, err := net.DialTimeout("unix", path, 5*time.Second)
	if err != nil {
		return nil, err
	}
	defer conn.Close()
	_ = conn.SetDeadline(time.Now().Add(timeout))
	if err := json.NewEncoder(conn).Encode(req); err != nil {
		return nil, err
	}
	line, err := bufio.NewReader(conn).ReadBytes('\n')
	if err != nil {
		return nil, err
	}
	var resp Response
	if err := json.Unmarshal(line, &resp); err != nil {
		return nil, err
	}
	if !resp.OK {
		return &resp, errors.New(resp.Error)
	}
	return &resp, nil
}
