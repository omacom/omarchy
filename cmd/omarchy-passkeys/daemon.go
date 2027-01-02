package main

import (
	"bufio"
	"context"
	"crypto/rand"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"log/slog"
	"net"
	"os"
	"os/signal"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"syscall"
	"time"

	"golang.org/x/sys/unix"

	"omarchy-passkeys/internal/admin"
	"omarchy-passkeys/internal/ctap2"
	"omarchy-passkeys/internal/ctaphid"
	"omarchy-passkeys/internal/presenceclient"
	"omarchy-passkeys/internal/status"
	"omarchy-passkeys/internal/tpm"
	"omarchy-passkeys/internal/uhid"
	"omarchy-passkeys/internal/vault"
)

const (
	defaultConfigPath = "/etc/omarchy/passkeys.conf"
	defaultStatePath  = "/var/lib/omarchy-passkeys/state.json"
	defaultTPMPath    = "/dev/tpmrm0"
	defaultUHIDPath   = "/dev/uhid"
	defaultRunDir     = "/run/omarchy-passkeys"
)

// AAGUID 6c8f3a14-7b2d-4e91-a4c3-6f6d72636879 uniquely identifies Omarchy Passkeys.
var aaguid = [16]byte{0x6c, 0x8f, 0x3a, 0x14, 0x7b, 0x2d, 0x4e, 0x91, 0xa4, 0xc3, 0x6f, 0x6d, 0x72, 0x63, 0x68, 0x79}

const (
	hidName    = "Omarchy Passkeys"
	hidPhys    = "omarchy-passkeys"
	hidVendor  = 0x4F50 // "OP"
	hidProduct = 0x4B59 // "KY"
)

type daemonConfig struct {
	users           map[uint32]bool
	minPINLength    int
	presenceTimeout time.Duration
	combo           *presenceclient.Combo
	daReserve       *int
}

func (c *daemonConfig) daReserveArg() int {
	if c.daReserve == nil || *c.daReserve < 0 {
		return -1
	}
	return *c.daReserve
}

func runDaemon(args []string) error {
	fs := flag.NewFlagSet("serve", flag.ContinueOnError)
	configPath := fs.String("config", envOr("OMARCHY_PASSKEYS_CONFIG", defaultConfigPath), "configuration file")
	statePath := fs.String("state", envOr("OMARCHY_PASSKEYS_STATE", defaultStatePath), "state file")
	tpmPath := fs.String("tpm", defaultTPMPath, "TPM resource manager device")
	uhidPath := fs.String("uhid", defaultUHIDPath, "uhid device, unless passed in by systemd")
	runDir := fs.String("run", envOr("OMARCHY_PASSKEYS_RUN_DIR", defaultRunDir), "runtime directory for sockets")
	presSock := fs.String("presence-socket", envOr("OMARCHY_PASSKEYS_PRESENCE_SOCKET", presenceclient.DefaultSocketPath), "presence helper AF_UNIX socket")
	showVer := fs.Bool("version", false, "print the version and exit")
	if err := fs.Parse(args); err != nil {
		return err
	}
	if *showVer {
		fmt.Println(version)
		return nil
	}
	slog.SetDefault(slog.New(slog.NewTextHandler(os.Stderr, &slog.HandlerOptions{Level: slog.LevelInfo})))
	return serveDaemon(*configPath, *statePath, *tpmPath, *uhidPath, *runDir, *presSock)
}

func serveDaemon(configPath, statePath, tpmPath, uhidPath, runDir, presSock string) error {
	_ = unix.Prctl(unix.PR_SET_DUMPABLE, 0, 0, 0, 0)
	unix.Umask(0o077)

	cfg, err := loadConfig(configPath)
	if err != nil {
		return err
	}

	t, err := openTPM(tpmPath)
	if err != nil {
		return fmt.Errorf("opening the TPM: %w", err)
	}
	defer t.Close()

	if err := os.MkdirAll(filepath.Dir(statePath), 0o700); err != nil {
		return err
	}
	v, err := vault.Open(statePath, t)
	if err != nil {
		return err
	}

	presClient := presenceclient.New(presSock, cfg.presenceTimeout)
	presClient.Combo = cfg.combo
	var hub *status.Hub
	var device atomic.Value
	device.Store("")
	pres := newPresence(presClient, func(ev any) { hub.Publish(ev) })

	var auth *ctap2.Authenticator
	hub = status.NewHub(func(uid uint32) bool { return cfg.users[uid] }, func() status.Snapshot {
		s := auth.AdminStatus()
		return status.Snapshot{
			Version:           version,
			PINSet:            s.PINSet,
			PINRetries:        s.PINRetries,
			Device:            device.Load().(string),
			Keyboards:         len(presenceclient.ProbePhysicalKeyboardsSysfs("", cfg.combo)),
			Prompt:            pres.Current(),
			ConfirmSpec:       cfg.combo.Spec,
			ConfirmKeys:       cfg.combo.Labels,
			LockoutProtected:  lockoutCache.Load(),
			DACooldown:        s.DACooldown,
			DAReserve:         s.DAReserve,
			TPMLockoutCounter: s.TPMLockoutCounter,
			TPMMaxAuthFail:    s.TPMMaxAuthFail,
			TPMInLockout:      s.TPMInLockout,
		}
	})
	events := &eventBridge{hub: hub, snapshot: func() any {
		s := auth.AdminStatus()
		return map[string]any{
			"pinSet":            s.PINSet,
			"pinRetries":        s.PINRetries,
			"lockoutProtected":  lockoutCache.Load(),
			"daCooldown":        s.DACooldown,
			"daReserve":         s.DAReserve,
			"tpmLockoutCounter": s.TPMLockoutCounter,
			"tpmMaxAuthFail":    s.TPMMaxAuthFail,
			"tpmInLockout":      s.TPMInLockout,
		}
	}}
	auth, err = ctap2.New(ctap2.Config{
		AAGUID:       aaguid,
		MinPINLength: cfg.minPINLength,
		Firmware:     firmware(),
		DAReserve:    cfg.daReserve,
	}, v, pres, events)
	if err != nil {
		return err
	}

	if err := os.MkdirAll(runDir, 0o755); err != nil {
		return err
	}
	statusL, err := hub.Listen(filepath.Join(runDir, "status.sock"))
	if err != nil {
		return err
	}
	defer statusL.Close()
	adminL, err := listenAdmin(filepath.Join(runDir, "admin.sock"), auth, t, cfg, presClient, events, &device)
	if err != nil {
		return err
	}
	defer adminL.Close()
	manageL, err := listenManage(filepath.Join(runDir, "manage.sock"), auth, func(uid uint32) bool { return cfg.users[uid] })
	if err != nil {
		return err
	}
	defer manageL.Close()

	dev, err := openUHID(uhidPath)
	if err != nil {
		return fmt.Errorf("opening uhid: %w", err)
	}
	defer dev.Close()
	uniq := make([]byte, 8)
	_, _ = rand.Read(uniq)
	if err := dev.Create(uhid.Config{
		Name: hidName, Phys: hidPhys, Uniq: fmt.Sprintf("%x", uniq),
		Bus: uhid.BusUSB, Vendor: hidVendor, Product: hidProduct, Version: 0x0100,
		Descriptor: uhid.FIDODescriptor,
	}); err != nil {
		return fmt.Errorf("creating the HID device: %w", err)
	}
	defer dev.Destroy()
	server := ctaphid.NewServer(dev, auth, ctaphid.Version{Major: 1, Minor: 0, Build: 0})

	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer stop()
	errc := make(chan error, 1)
	go func() { errc <- pump(dev, server) }()
	go func() {
		for i := 0; i < 50; i++ {
			if n := findHidraw(); n != "" {
				device.Store(n)
				events.StateChanged()
				return
			}
			time.Sleep(100 * time.Millisecond)
		}
	}()
	sdNotify("READY=1\nSTATUS=Omarchy Passkeys ready")
	if !lockoutProtected(t) {
		slog.Warn("the TPM lockout authorization is empty: root could reset the PIN guess limit; run 'sudo omarchy-passkeys-core tpm protect'")
	}
	if da, derr := auth.RefreshDA(); derr == nil && da.Blocked() {
		slog.Warn("TPM dictionary-attack headroom active: passkey PIN checks paused to preserve LUKS unlock",
			"counter", da.LockoutCounter, "maxAuthFail", da.MaxAuthFail, "reserve", da.Reserve, "inLockout", da.InLockout)
	}
	slog.Info("omarchy-passkeysd ready", "version", version, "pinSet", v.PINSet(),
		"keyboards", len(presenceclient.ProbePhysicalKeyboardsSysfs("", cfg.combo)))

	select {
	case <-ctx.Done():
		sdNotify("STOPPING=1")
		return nil
	case err := <-errc:
		return err
	}
}

func firmware() uint64 {
	var out uint64
	for _, part := range strings.SplitN(strings.TrimPrefix(version, "v"), ".", 3) {
		n, _ := strconv.Atoi(strings.TrimFunc(part, func(r rune) bool { return r < '0' || r > '9' }))
		out = out*100 + uint64(n)
	}
	return out
}

func pump(dev *uhid.Device, server *ctaphid.Server) error {
	for {
		ev, err := dev.ReadEvent()
		if errors.Is(err, uhid.ErrBadEvent) {
			slog.Warn("ignoring a malformed uhid event", "err", err)
			continue
		}
		if err != nil {
			if errors.Is(err, os.ErrClosed) {
				return nil
			}
			return err
		}
		switch ev.Type {
		case uhid.EventOutput:
			server.HandleReport(ev.Data)
		case uhid.EventGetReport:
			_ = dev.ReplyGetReport(ev.ID, unix.EIO)
		case uhid.EventSetReport:
			_ = dev.ReplySetReport(ev.ID, unix.EIO)
		}
	}
}

func openNamedFD(name string) (int, bool) {
	if os.Getenv("LISTEN_PID") != strconv.Itoa(os.Getpid()) {
		return -1, false
	}
	n, _ := strconv.Atoi(os.Getenv("LISTEN_FDS"))
	names := strings.Split(os.Getenv("LISTEN_FDNAMES"), ":")
	for i := 0; i < n; i++ {
		if i < len(names) && names[i] == name {
			return 3 + i, true
		}
	}
	return -1, false
}

func openTPM(path string) (*tpm.TPM, error) {
	if fd, ok := openNamedFD("tpmrm"); ok {
		return tpm.OpenFD(os.NewFile(uintptr(fd), "tpmrm"))
	}
	return tpm.Open(path)
}

func openUHID(path string) (*uhid.Device, error) {
	if fd, ok := openNamedFD("uhid"); ok {
		return uhid.FromFD(fd, "uhid")
	}
	return uhid.Open(path)
}

func findHidraw() string {
	entries, _ := os.ReadDir("/sys/class/hidraw")
	for _, e := range entries {
		data, err := os.ReadFile(filepath.Join("/sys/class/hidraw", e.Name(), "device", "uevent"))
		if err != nil {
			continue
		}
		if strings.Contains(string(data), "HID_PHYS="+hidPhys+"\n") {
			return e.Name()
		}
	}
	return ""
}

func sdNotify(state string) {
	addr := os.Getenv("NOTIFY_SOCKET")
	if addr == "" {
		return
	}
	if addr[0] == '@' {
		addr = "\x00" + addr[1:]
	}
	conn, err := net.DialUnix("unixgram", nil, &net.UnixAddr{Name: addr, Net: "unixgram"})
	if err != nil {
		return
	}
	defer conn.Close()
	_, _ = conn.Write([]byte(state))
}

func loadConfig(path string) (*daemonConfig, error) {
	cfg := &daemonConfig{
		users:           map[uint32]bool{},
		minPINLength:    6,
		presenceTimeout: 30 * time.Second,
		combo:           presenceclient.DefaultCombo(),
	}
	f, err := os.Open(path)
	if errors.Is(err, os.ErrNotExist) {
		return cfg, nil
	}
	if err != nil {
		return nil, err
	}
	defer f.Close()
	sc := bufio.NewScanner(f)
	for line := 1; sc.Scan(); line++ {
		text := sc.Text()
		if i := strings.Index(text, "#"); i >= 0 {
			text = text[:i]
		}
		text = strings.TrimSpace(text)
		if text == "" {
			continue
		}
		key, value, ok := strings.Cut(text, "=")
		if !ok {
			return nil, fmt.Errorf("%s:%d: expected key = value", path, line)
		}
		key, value = strings.TrimSpace(key), strings.TrimSpace(value)
		switch key {
		case "users":
			for _, u := range strings.FieldsFunc(value, func(r rune) bool { return r == ',' || r == ' ' }) {
				id, err := strconv.ParseUint(u, 10, 32)
				if err != nil {
					return nil, fmt.Errorf("%s:%d: users takes numeric UIDs", path, line)
				}
				cfg.users[uint32(id)] = true
			}
		case "min_pin_length":
			n, err := strconv.Atoi(value)
			if err != nil || n < 4 || n > 63 {
				return nil, fmt.Errorf("%s:%d: min_pin_length must be 4..63", path, line)
			}
			cfg.minPINLength = n
		case "presence_timeout":
			n, err := strconv.Atoi(value)
			if err != nil || n < 5 || n > 120 {
				return nil, fmt.Errorf("%s:%d: presence_timeout must be 5..120 seconds", path, line)
			}
			cfg.presenceTimeout = time.Duration(n) * time.Second
		case "confirm_keys":
			c, err := presenceclient.ParseCombo(value)
			if err != nil {
				return nil, fmt.Errorf("%s:%d: confirm_keys: %w", path, line, err)
			}
			cfg.combo = c
		case "da_reserve":
			if strings.EqualFold(value, "auto") {
				cfg.daReserve = nil
				continue
			}
			n, err := strconv.Atoi(value)
			if err != nil || n < 0 {
				return nil, fmt.Errorf("%s:%d: da_reserve must be 'auto' or >= 0", path, line)
			}
			val := n
			cfg.daReserve = &val
		default:
			return nil, fmt.Errorf("%s:%d: unknown setting %q", path, line, key)
		}
	}
	return cfg, sc.Err()
}

type eventBridge struct {
	hub      *status.Hub
	snapshot func() any
}

func (e *eventBridge) Done(op, rpID string, ok bool) {
	e.hub.Publish(map[string]any{"type": "done", "op": op, "rp": rpID, "ok": ok})
}

func (e *eventBridge) Wink() { e.hub.Publish(map[string]any{"type": "wink"}) }

func (e *eventBridge) StateChanged() {
	e.hub.Publish(map[string]any{"type": "state", "state": e.snapshot()})
}

type promptPresence interface {
	ctap2.Presence
	Current() *status.Prompt
}

type presenceBridge struct {
	client  *presenceclient.Client
	publish func(any)
	next    atomic.Uint64
	mu      sync.Mutex
	current *status.Prompt
}

func (p *presenceBridge) Current() *status.Prompt {
	p.mu.Lock()
	defer p.mu.Unlock()
	return p.current
}

func (p *presenceBridge) Confirm(ctx context.Context, pr ctap2.Prompt) error {
	kctx, kcancel := context.WithTimeout(ctx, 2*time.Second)
	kbs, kerr := p.client.Keyboards(kctx)
	kcancel()
	if kerr != nil {
		kbs = presenceclient.ProbePhysicalKeyboardsSysfs("", p.client.Combo)
	}
	var names []string
	for _, kb := range kbs {
		names = append(names, kb.Name)
	}
	labels := presenceclient.DefaultCombo().Labels
	if p.client.Combo != nil {
		labels = p.client.Combo.Labels
	}
	prompt := &status.Prompt{
		ID:        p.next.Add(1),
		Op:        pr.Op,
		RPID:      pr.RPID,
		TimeoutMs: p.client.Timeout.Milliseconds(),
		Keyboards: names,
		Keys:      labels,
	}
	p.mu.Lock()
	p.current = prompt
	p.mu.Unlock()
	p.publish(map[string]any{"type": "prompt", "prompt": prompt})

	err := p.client.Wait(ctx)

	p.mu.Lock()
	p.current = nil
	p.mu.Unlock()
	result := "confirmed"
	switch {
	case err == nil:
	case ctx.Err() != nil:
		result = "cancelled"
	case errors.Is(err, presenceclient.ErrTimeout):
		result = "timeout"
	case errors.Is(err, presenceclient.ErrDenied):
		result = "denied"
	case errors.Is(err, presenceclient.ErrNoKeyboard):
		result = "no-keyboard"
	default:
		result = "error"
		slog.Warn("presence check failed", "err", err)
	}
	p.publish(map[string]any{"type": "prompt-end", "id": prompt.ID, "result": result})
	slog.Info("confirmation", "op", pr.Op, "result", result)
	switch result {
	case "confirmed":
		return nil
	case "timeout":
		return ctap2.ErrPresenceTimeout
	}
	return ctap2.ErrPresenceDenied
}

func listenAdmin(path string, auth *ctap2.Authenticator, t *tpm.TPM, cfg *daemonConfig, pres *presenceclient.Client, events *eventBridge, device *atomic.Value) (net.Listener, error) {
	_ = os.Remove(path)
	l, err := net.Listen("unix", path)
	if err != nil {
		return nil, err
	}
	if err := os.Chmod(path, 0o600); err != nil {
		_ = l.Close()
		return nil, err
	}
	go func() {
		for {
			conn, err := l.Accept()
			if err != nil {
				return
			}
			go serveAdmin(conn, auth, t, cfg, pres, events, device)
		}
	}()
	return l, nil
}

func serveAdmin(conn net.Conn, auth *ctap2.Authenticator, t *tpm.TPM, cfg *daemonConfig, pres *presenceclient.Client, events *eventBridge, device *atomic.Value) {
	defer conn.Close()
	if uid, ok := status.PeerUID(conn); !ok || uid != 0 {
		return
	}
	_ = conn.SetReadDeadline(time.Now().Add(5 * time.Second))
	line, err := bufio.NewReader(io.LimitReader(conn, 4096)).ReadBytes('\n')
	if err != nil {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(adminDeadline))
	var req admin.Request
	reply := func(data any, err error) {
		resp := admin.Response{OK: err == nil}
		if err != nil {
			resp.Error = err.Error()
		} else if data != nil {
			resp.Data, _ = json.Marshal(data)
		}
		_ = json.NewEncoder(conn).Encode(resp)
	}
	if err := json.Unmarshal(line, &req); err != nil {
		reply(nil, errors.New("bad request"))
		return
	}
	switch req.Cmd {
	case "status":
		_, _ = auth.RefreshDA()
		info, terr := t.Info()
		kctx, kcancel := context.WithTimeout(context.Background(), 2*time.Second)
		kbs, kerr := pres.Keyboards(kctx)
		kcancel()
		if kerr != nil {
			kbs = presenceclient.ProbePhysicalKeyboardsSysfs("", cfg.combo)
		}
		if kbs == nil {
			kbs = []presenceclient.Keyboard{}
		}
		out := map[string]any{
			"version":       version,
			"authenticator": auth.AdminStatus(),
			"device":        device.Load().(string),
			"keyboards":     kbs,
			"confirmSpec":   cfg.combo.Spec,
			"confirmKeys":   cfg.combo.Labels,
			"aaguid":        fmt.Sprintf("%x-%x-%x-%x-%x", aaguid[0:4], aaguid[4:6], aaguid[6:8], aaguid[8:10], aaguid[10:16]),
		}
		if terr == nil {
			out["tpm"] = info
			out["da"] = tpm.EvaluateDAHeadroom(info, cfg.daReserveArg())
		}
		reply(out, nil)
	case "set-pin":
		reply(nil, auth.AdminSetPIN(req.PIN))
	case "change-pin":
		reply(nil, auth.AdminChangePIN(req.PIN, req.NewPIN))
	case "list":
		reply(auth.AdminList(req.PIN))
	case "delete":
		reply(nil, auth.AdminDelete(req.PIN, req.ID))
	case "reset":
		reply(nil, auth.AdminReset())
	case "tpm-protect":
		err := t.ProtectLockout([]byte(req.Code))
		if err == nil {
			lockoutCache.Store(true)
			events.StateChanged()
		}
		reply(nil, err)
	default:
		reply(nil, errors.New("unknown command"))
	}
}

func listenManage(path string, auth *ctap2.Authenticator, allowed func(uint32) bool) (net.Listener, error) {
	_ = os.Remove(path)
	l, err := net.Listen("unix", path)
	if err != nil {
		return nil, err
	}
	if err := os.Chmod(path, 0o666); err != nil {
		_ = l.Close()
		return nil, err
	}
	go func() {
		for {
			conn, err := l.Accept()
			if err != nil {
				return
			}
			go serveManage(conn, auth, allowed)
		}
	}()
	return l, nil
}

func serveManage(conn net.Conn, auth *ctap2.Authenticator, allowed func(uint32) bool) {
	defer conn.Close()
	if uid, ok := status.PeerUID(conn); !ok || (uid != 0 && !allowed(uid)) {
		return
	}
	_ = conn.SetDeadline(time.Now().Add(manageDeadline))
	line, err := bufio.NewReader(io.LimitReader(conn, 4096)).ReadBytes('\n')
	if err != nil {
		return
	}
	var req admin.Request
	reply := func(data any, err error) {
		resp := admin.Response{OK: err == nil}
		if err != nil {
			resp.Error = err.Error()
		} else if data != nil {
			resp.Data, _ = json.Marshal(data)
		}
		_ = json.NewEncoder(conn).Encode(resp)
	}
	if err := json.Unmarshal(line, &req); err != nil {
		reply(nil, errors.New("bad request"))
		return
	}
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()
	go func() {
		buf := make([]byte, 64)
		for {
			if _, err := conn.Read(buf); err != nil {
				cancel()
				return
			}
		}
	}()
	switch req.Cmd {
	case "list":
		reply(auth.UserList(ctx, req.PIN))
	case "delete":
		reply(auth.UserDelete(ctx, req.PIN, req.ID))
	default:
		reply(nil, errors.New("unknown command"))
	}
}

var lockoutCache atomic.Bool

func lockoutProtected(t *tpm.TPM) bool {
	info, err := t.Info()
	ok := err == nil && info.LockoutAuthSet
	lockoutCache.Store(ok)
	return ok
}

const (
	adminDeadline  = 150 * time.Second
	manageDeadline = 150 * time.Second
)

func envOr(key, fallback string) string {
	if v := strings.TrimSpace(os.Getenv(key)); v != "" {
		return v
	}
	return fallback
}
