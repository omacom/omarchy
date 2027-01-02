// Package status tells the desktop what the authenticator is doing: a
// read-only stream of JSON lines on a Unix socket. Nothing a client sends is
// ever read, so a client — or anything impersonating one — can show prompts
// but never answer them.
package status

import (
	"encoding/json"
	"net"
	"os"
	"sync"
	"time"

	"golang.org/x/sys/unix"
)

// maxClients bounds the connected desktop clients (a shell per seat and a
// few `omarchy-passkeys watch` sessions are normal).
const maxClients = 32

// Prompt is a confirmation the user is being asked for.
type Prompt struct {
	ID        uint64   `json:"id"`
	Op        string   `json:"op"`
	RPID      string   `json:"rp,omitempty"`
	TimeoutMs int64    `json:"timeoutMs"`
	Keyboards []string `json:"keyboards"`
	Keys      []string `json:"keys"`
}

// Snapshot is the state a new client starts from.
type Snapshot struct {
	Version           string   `json:"version"`
	PINSet            bool     `json:"pinSet"`
	PINRetries        int      `json:"pinRetries"`
	Device            string   `json:"device,omitempty"`
	Keyboards         int      `json:"keyboards"`
	Prompt            *Prompt  `json:"prompt,omitempty"`
	ConfirmSpec       string   `json:"confirmSpec"`
	ConfirmKeys       []string `json:"confirmKeys"`
	LockoutProtected  bool     `json:"lockoutProtected"`
	DACooldown        bool     `json:"daCooldown"`
	DAReserve         int      `json:"daReserve"`
	TPMLockoutCounter uint32   `json:"tpmLockoutCounter"`
	TPMMaxAuthFail    uint32   `json:"tpmMaxAuthFail"`
	TPMInLockout      bool     `json:"tpmInLockout"`
}

// Hub fans events out to connected clients.
type Hub struct {
	mu       sync.Mutex
	clients  map[*client]struct{}
	Allowed  func(uid uint32) bool
	snapshot func() Snapshot
}

type client struct {
	conn    net.Conn
	out     chan []byte
	ready   bool
	pending [][]byte
}

// NewHub returns a hub; snapshot builds the hello message.
func NewHub(allowed func(uint32) bool, snapshot func() Snapshot) *Hub {
	return &Hub{clients: map[*client]struct{}{}, Allowed: allowed, snapshot: snapshot}
}

// Listen creates the socket at path, world-connectable; access is decided
// per connection from the peer's credentials.
func (h *Hub) Listen(path string) (net.Listener, error) {
	_ = os.Remove(path)
	l, err := net.Listen("unix", path)
	if err != nil {
		return nil, err
	}
	if err := os.Chmod(path, 0o666); err != nil {
		_ = l.Close()
		return nil, err
	}
	go h.serve(l)
	return l, nil
}

func (h *Hub) serve(l net.Listener) {
	for {
		conn, err := l.Accept()
		if err != nil {
			return
		}
		uid, ok := PeerUID(conn)
		if !ok || (uid != 0 && (h.Allowed == nil || !h.Allowed(uid))) {
			_ = conn.Close()
			continue
		}
		c := &client{conn: conn, out: make(chan []byte, 32)}
		h.mu.Lock()
		if len(h.clients) >= maxClients {
			h.mu.Unlock()
			_ = conn.Close()
			continue
		}
		h.clients[c] = struct{}{}
		h.mu.Unlock()
		go h.write(c)
		go h.discard(c)
		go h.sendHello(c)
	}
}

// PeerUID returns the UID of the process on the other end of a Unix socket.
func PeerUID(conn net.Conn) (uint32, bool) {
	uc, ok := conn.(*net.UnixConn)
	if !ok {
		return 0, false
	}
	raw, err := uc.SyscallConn()
	if err != nil {
		return 0, false
	}
	var cred *unix.Ucred
	var cerr error
	_ = raw.Control(func(fd uintptr) {
		cred, cerr = unix.GetsockoptUcred(int(fd), unix.SOL_SOCKET, unix.SO_PEERCRED)
	})
	if cerr != nil || cred == nil {
		return 0, false
	}
	return cred.Uid, true
}

func (h *Hub) write(c *client) {
	for line := range c.out {
		_ = c.conn.SetWriteDeadline(time.Now().Add(2 * time.Second))
		if _, err := c.conn.Write(line); err != nil {
			h.drop(c)
			return
		}
	}
}

func (h *Hub) discard(c *client) {
	buf := make([]byte, 512)
	for {
		if _, err := c.conn.Read(buf); err != nil {
			h.drop(c)
			return
		}
	}
}

func (h *Hub) sendHello(c *client) {
	line, err := json.Marshal(map[string]any{"type": "hello", "state": h.snapshot()})
	if err != nil {
		h.drop(c)
		return
	}
	line = append(line, '\n')

	h.mu.Lock()
	defer h.mu.Unlock()
	if _, ok := h.clients[c]; !ok {
		return
	}
	if !h.enqueueLocked(c, line) {
		return
	}
	for _, queued := range c.pending {
		if !h.enqueueLocked(c, queued) {
			return
		}
	}
	c.pending = nil
	c.ready = true
}

func (h *Hub) dropLocked(c *client) {
	if _, ok := h.clients[c]; !ok {
		return
	}
	delete(h.clients, c)
	close(c.out)
	_ = c.conn.Close()
}

func (h *Hub) drop(c *client) {
	h.mu.Lock()
	defer h.mu.Unlock()
	h.dropLocked(c)
}

func (h *Hub) enqueueLocked(c *client, line []byte) bool {
	select {
	case c.out <- line:
		return true
	default:
		h.dropLocked(c)
		return false
	}
}

func (h *Hub) sendTo(c *client, v any) {
	line, err := json.Marshal(v)
	if err != nil {
		return
	}
	line = append(line, '\n')
	h.mu.Lock()
	defer h.mu.Unlock()
	if _, ok := h.clients[c]; !ok {
		return
	}
	if !c.ready {
		if len(c.pending) >= cap(c.out) {
			h.dropLocked(c)
			return
		}
		c.pending = append(c.pending, line)
		return
	}
	h.enqueueLocked(c, line)
}

// Publish sends an event to every client.
func (h *Hub) Publish(v any) {
	h.mu.Lock()
	clients := make([]*client, 0, len(h.clients))
	for c := range h.clients {
		clients = append(clients, c)
	}
	h.mu.Unlock()
	for _, c := range clients {
		h.sendTo(c, v)
	}
}
