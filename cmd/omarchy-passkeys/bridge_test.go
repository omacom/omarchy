package main

import (
	"context"
	"crypto/rand"
	"encoding/binary"
	"errors"
	"fmt"
	"io"
	"log/slog"
	"net"
	"os"
	"os/signal"
	"path/filepath"
	"sync"
	"sync/atomic"
	"syscall"
	"testing"
	"time"

	"github.com/google/go-tpm/tpm2/transport/simulator"

	"omarchy-passkeys/internal/ctap2"
	"omarchy-passkeys/internal/ctaphid"
	"omarchy-passkeys/internal/presenceclient"
	"omarchy-passkeys/internal/status"
	"omarchy-passkeys/internal/tpm"
	"omarchy-passkeys/internal/vault"
)

func TestMain(m *testing.M) {
	if sock := os.Getenv("OMARCHY_PASSKEYS_BRIDGE_SOCKET"); sock != "" {
		if err := runSimBridge(sock); err != nil {
			fmt.Fprintf(os.Stderr, "bridge error: %v\n", err)
			os.Exit(1)
		}
		return
	}
	os.Exit(m.Run())
}

type unixHIDSender struct {
	mu   sync.Mutex
	conn net.Conn
}

func (s *unixHIDSender) setConn(c net.Conn) {
	s.mu.Lock()
	s.conn = c
	s.mu.Unlock()
}

func (s *unixHIDSender) clearConn(c net.Conn) {
	s.mu.Lock()
	if s.conn == c {
		s.conn = nil
	}
	s.mu.Unlock()
}

func (s *unixHIDSender) Input(rep []byte) error {
	if len(rep) < ctaphid.ReportSize {
		return errors.New("short input report")
	}
	var pkt [ctaphid.ReportSize]byte
	copy(pkt[:], rep[:ctaphid.ReportSize])
	s.mu.Lock()
	c := s.conn
	if c == nil {
		s.mu.Unlock()
		return errors.New("no connected HID bridge client")
	}
	_ = c.SetWriteDeadline(time.Now().Add(5 * time.Second))
	_, err := c.Write(pkt[:])
	_ = c.SetWriteDeadline(time.Time{})
	s.mu.Unlock()
	return err
}

func openBridgeSimulator(widenDA bool) (*tpm.TPM, error) {
	sim, err := simulator.OpenSimulator()
	if err != nil {
		return nil, err
	}
	if widenDA {
		// Mirror TestDA's widen option cleanly when positive functional runs need > 1 guess.
		lockoutAuth := []byte{0x00, 0x00, 0x00, 0x09, 0x40, 0x00, 0x00, 0x09, 0x00, 0x00, 0x00, 0x00, 0x00}
		params := append([]byte{0x80, 0x02, 0x00, 0x00, 0x00, 0x27, 0x00, 0x00, 0x01, 0x3A, 0x40, 0x00, 0x00, 0x0A}, lockoutAuth...)
		params = append(params, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0)
		rsp, serr := sim.Send(params)
		if serr != nil || len(rsp) < 10 || rsp[6] != 0 || rsp[7] != 0 || rsp[8] != 0 || rsp[9] != 0 {
			_ = sim.Close()
			return nil, fmt.Errorf("DictionaryAttackParameters failed: rsp=%x err=%v", rsp, serr)
		}
	}
	return tpm.New(sim)
}

func runSimBridge(bridgeSock string) error {
	slog.SetDefault(slog.New(slog.NewTextHandler(os.Stderr, &slog.HandlerOptions{Level: slog.LevelWarn})))

	configPath := envOr("OMARCHY_PASSKEYS_CONFIG", "")
	statePath := envOr("OMARCHY_PASSKEYS_STATE", filepath.Join(filepath.Dir(bridgeSock), "state.json"))
	runDir := envOr("OMARCHY_PASSKEYS_RUN_DIR", filepath.Dir(bridgeSock))
	presSock := envOr("OMARCHY_PASSKEYS_PRESENCE_SOCKET", filepath.Join(filepath.Dir(bridgeSock), "presence.sock"))

	var cfg *daemonConfig
	if configPath != "" {
		var err error
		cfg, err = loadConfig(configPath)
		if err != nil {
			return err
		}
	} else {
		cfg = &daemonConfig{
			users:           map[uint32]bool{uint32(os.Getuid()): true},
			minPINLength:    6,
			presenceTimeout: 30 * time.Second,
			combo:           presenceclient.DefaultCombo(),
		}
	}

	widenDA := os.Getenv("OMARCHY_PASSKEYS_BRIDGE_WIDEN_DA") == "1"
	t, err := openBridgeSimulator(widenDA)
	if err != nil {
		return fmt.Errorf("opening TPM simulator: %w", err)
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
	device.Store("hidraw-sim")
	pres := newPresence(presClient, func(ev any) { hub.Publish(ev) })

	var auth *ctap2.Authenticator
	hub = status.NewHub(func(uid uint32) bool { return cfg.users[uid] }, func() status.Snapshot {
		s := auth.AdminStatus()
		return status.Snapshot{
			Version:           version,
			PINSet:            s.PINSet,
			PINRetries:        s.PINRetries,
			Device:            device.Load().(string),
			Keyboards:         1,
			Prompt:            pres.Current(),
			ConfirmSpec:       cfg.combo.Spec,
			ConfirmKeys:       cfg.combo.Labels,
			LockoutProtected:  lockoutProtected(t),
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

	_ = os.Remove(bridgeSock)
	hidL, err := net.Listen("unix", bridgeSock)
	if err != nil {
		return err
	}
	defer hidL.Close()

	sender := &unixHIDSender{}
	server := ctaphid.NewServer(sender, auth, ctaphid.Version{Major: 1, Minor: 0, Build: 0})

	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer stop()
	go func() {
		<-ctx.Done()
		_ = hidL.Close()
	}()

	fmt.Println("READY")
	_ = os.Stdout.Sync()

	for {
		conn, err := hidL.Accept()
		if err != nil {
			if ctx.Err() != nil {
				return nil
			}
			return err
		}
		serveBridgeHIDConn(conn, sender, server)
	}
}

func serveBridgeHIDConn(conn net.Conn, sender *unixHIDSender, server *ctaphid.Server) {
	defer conn.Close()
	sender.setConn(conn)
	defer sender.clearConn(conn)

	var pkt [ctaphid.ReportSize]byte
	for {
		if _, err := io.ReadFull(conn, pkt[:]); err != nil {
			return
		}
		server.HandleReport(pkt[:])
	}
}

func TestBridgeSmoke(t *testing.T) {
	sim, err := openBridgeSimulator(true)
	if err != nil {
		t.Skipf("TPM simulator unavailable: %v", err)
	}
	defer sim.Close()

	v, err := vault.Open(filepath.Join(t.TempDir(), "state.json"), sim)
	if err != nil {
		t.Fatal(err)
	}
	auth, err := ctap2.New(ctap2.Config{AAGUID: aaguid, MinPINLength: 6, Firmware: 1}, v, nil, nil)
	if err != nil {
		t.Fatal(err)
	}

	c1, c2 := net.Pipe()
	defer c1.Close()
	defer c2.Close()

	sender := &unixHIDSender{}
	sender.setConn(c2)
	server := ctaphid.NewServer(sender, auth, ctaphid.Version{Major: 1, Minor: 0, Build: 0})
	go serveBridgeHIDConn(c2, sender, server)

	nonce := make([]byte, 8)
	if _, err := rand.Read(nonce); err != nil {
		t.Fatal(err)
	}
	var req [ctaphid.ReportSize]byte
	binary.BigEndian.PutUint32(req[0:4], 0xFFFFFFFF)
	req[4] = ctaphid.CmdInit
	binary.BigEndian.PutUint16(req[5:7], uint16(len(nonce)))
	copy(req[7:], nonce)
	if _, err := c1.Write(req[:]); err != nil {
		t.Fatal(err)
	}

	var rsp [ctaphid.ReportSize]byte
	if _, err := io.ReadFull(c1, rsp[:]); err != nil {
		t.Fatal(err)
	}
	if rsp[4] != ctaphid.CmdInit || string(rsp[7:15]) != string(nonce) {
		t.Fatalf("unexpected CTAPHID INIT reply: cmd=%x nonce=%x", rsp[4], rsp[7:15])
	}
	cid := binary.BigEndian.Uint32(rsp[15:19])
	if cid == 0 {
		t.Fatal("CTAPHID INIT returned zero channel ID")
	}

	// Send CBOR GET_INFO (0x04).
	var infoReq [ctaphid.ReportSize]byte
	binary.BigEndian.PutUint32(infoReq[0:4], cid)
	infoReq[4] = ctaphid.CmdCBOR
	binary.BigEndian.PutUint16(infoReq[5:7], 1)
	infoReq[7] = 0x04
	if _, err := c1.Write(infoReq[:]); err != nil {
		t.Fatal(err)
	}
	if _, err := io.ReadFull(c1, rsp[:]); err != nil {
		t.Fatal(err)
	}
	if rsp[4] != ctaphid.CmdCBOR || rsp[7] != 0x00 {
		t.Fatalf("GET_INFO over HID bridge failed: cmd=%x status=%x", rsp[4], rsp[7])
	}
}
