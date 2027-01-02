package main

import (
	"bufio"
	"bytes"
	"encoding/json"
	"errors"
	"net"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"sync"
	"testing"
	"time"

	"omarchy-passkeys/internal/admin"
	"omarchy-passkeys/internal/ctap2"
	"omarchy-passkeys/internal/presenceclient"
	"omarchy-passkeys/internal/tpm"
)

func TestLoadConfig(t *testing.T) {
	cfgPath := filepath.Join(t.TempDir(), "passkeys.conf")
	body := `
# comment
users = 1000, 1001
min_pin_length = 8 # inline comment
presence_timeout = 45
confirm_keys = leftalt+rightalt
da_reserve = 3
`
	if err := os.WriteFile(cfgPath, []byte(body), 0o600); err != nil {
		t.Fatal(err)
	}
	cfg, err := loadConfig(cfgPath)
	if err != nil {
		t.Fatal(err)
	}
	if !cfg.users[1000] || !cfg.users[1001] || cfg.users[1002] {
		t.Fatalf("unexpected users map: %+v", cfg.users)
	}
	if cfg.minPINLength != 8 || cfg.presenceTimeout != 45*time.Second || cfg.combo.Spec != "leftalt+rightalt" {
		t.Fatalf("unexpected parsed config: %+v", cfg)
	}
	if cfg.daReserve == nil || *cfg.daReserve != 3 {
		t.Fatalf("daReserve = %v, want 3", cfg.daReserve)
	}

	if err := os.WriteFile(cfgPath, []byte("da_reserve = auto\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	cfg, err = loadConfig(cfgPath)
	if err != nil || cfg.daReserve != nil {
		t.Fatalf("da_reserve = auto failed: cfg=%+v err=%v", cfg, err)
	}

	if err := os.WriteFile(cfgPath, []byte("da_reserve = 0\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	cfg, err = loadConfig(cfgPath)
	if err != nil || cfg.daReserve == nil || *cfg.daReserve != 0 {
		t.Fatalf("da_reserve = 0 failed: cfg=%+v err=%v", cfg, err)
	}

	for _, bad := range []string{"da_reserve = -1\n", "min_pin_length = 3\n", "confirm_keys = esc+a\n", "unknown = 1\n"} {
		if err := os.WriteFile(cfgPath, []byte(bad), 0o600); err != nil {
			t.Fatal(err)
		}
		if _, err := loadConfig(cfgPath); err == nil {
			t.Errorf("expected config %q to fail", bad)
		}
	}
}

func startMockAdminAndStatus(t *testing.T, handler func(admin.Request) (any, error)) (adminSock, statusSock string) {
	t.Helper()
	dir := t.TempDir()
	adminSock = filepath.Join(dir, "admin.sock")
	statusSock = filepath.Join(dir, "status.sock")

	al, err := net.Listen("unix", adminSock)
	if err != nil {
		t.Fatal(err)
	}
	sl, err := net.Listen("unix", statusSock)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = al.Close()
		_ = sl.Close()
	})

	go func() {
		for {
			c, err := al.Accept()
			if err != nil {
				return
			}
			go func(conn net.Conn) {
				defer conn.Close()
				line, err := bufio.NewReader(conn).ReadBytes('\n')
				if err != nil {
					return
				}
				var req admin.Request
				_ = json.Unmarshal(line, &req)
				data, rerr := handler(req)
				resp := admin.Response{OK: rerr == nil}
				if rerr != nil {
					resp.Error = rerr.Error()
				} else if data != nil {
					resp.Data, _ = json.Marshal(data)
				}
				_ = json.NewEncoder(conn).Encode(resp)
			}(c)
		}
	}()

	go func() {
		for {
			c, err := sl.Accept()
			if err != nil {
				return
			}
			go func(conn net.Conn) {
				defer conn.Close()
				_ = json.NewEncoder(conn).Encode(map[string]any{
					"type": "hello",
					"state": map[string]any{
						"version":           "1.0.0",
						"pinSet":            true,
						"pinRetries":        7,
						"device":            "hidraw9",
						"keyboards":         1,
						"confirmSpec":       "leftctrl+rightctrl",
						"confirmKeys":       []string{"Left Ctrl", "Right Ctrl"},
						"lockoutProtected":  true,
						"daCooldown":        true,
						"daReserve":         2,
						"tpmLockoutCounter": 1,
						"tpmMaxAuthFail":    3,
						"tpmInLockout":      false,
					},
				})
			}(c)
		}
	}()

	return adminSock, statusSock
}

func makePipeFD(t *testing.T, content string) (int, *os.File) {
	t.Helper()
	r, w, err := os.Pipe()
	if err != nil {
		t.Fatal(err)
	}
	go func() {
		_, _ = w.WriteString(content)
		_ = w.Close()
	}()
	t.Cleanup(func() { _ = r.Close() })
	return int(r.Fd()), r
}

func TestBrokerCLIAndNonTTYFlows(t *testing.T) {
	var mu sync.Mutex
	var calls []admin.Request

	adminSock, statusSock := startMockAdminAndStatus(t, func(req admin.Request) (any, error) {
		mu.Lock()
		calls = append(calls, req)
		mu.Unlock()
		switch req.Cmd {
		case "set-pin", "change-pin", "delete", "reset", "tpm-protect":
			return nil, nil
		case "list":
			return []ctap2.AccountInfo{
				{ID: []byte{0xaa, 0xbb, 0xcc, 0xdd, 0xee, 0xff}, RPID: "example.com\x1b]52;c;xx\x07", UserName: "alice", Discoverable: true, PRF: true},
			}, nil
		case "status":
			return map[string]any{
				"version": "1.0.0",
				"device":  "hidraw9",
				"aaguid":  "6c8f3a14-7b2d-4e91-a4c3-6f6d72636879",
				"authenticator": ctap2.Status{
					PINSet: true, PINRetries: 7, Discoverable: 1, Total: 1, MinPINLength: 6,
					DACooldown: true, DAReserve: 2, TPMLockoutCounter: 1, TPMMaxAuthFail: 3,
				},
				"keyboards": []presenceclient.Keyboard{{Node: "event0", Name: "AT Keyboard"}},
				"tpm":       tpm.Info{Manufacturer: "INTC", MaxAuthFail: 3, LockoutCounter: 1},
				"da":        tpm.EvaluateDAHeadroom(tpm.Info{MaxAuthFail: 3, LockoutCounter: 1}, -1),
			}, nil
		default:
			return nil, errors.New("unexpected")
		}
	})

	newEnv := func(uid int) (*cliEnv, *bytes.Buffer, *bytes.Buffer) {
		var out, errBuf bytes.Buffer
		env := defaultCLIEnv()
		env.euid = func() int { return uid }
		env.stdin = strings.NewReader("")
		env.stdout = &out
		env.stderr = &errBuf
		env.adminSocket = adminSock
		env.statusSocket = statusSock
		return env, &out, &errBuf
	}

	// pin set --pin-fd
	r1, f1 := makePipeFD(t, "secret123\n")
	defer f1.Close()
	env, out, errBuf := newEnv(0)
	if rc := runCLI([]string{"pin", "set", "--pin-fd", itoa(r1)}, env); rc != 0 {
		t.Fatalf("pin set rc=%d stderr=%s", rc, errBuf.String())
	}

	// pin change requires distinct FDs
	env, _, _ = newEnv(0)
	if rc := runCLI([]string{"pin", "change", "--pin-fd", "5", "--new-pin-fd", "5"}, env); rc == 0 {
		t.Fatal("expected duplicate FD error")
	}
	ro, fo := makePipeFD(t, "secret123\n")
	defer fo.Close()
	rn, fn := makePipeFD(t, "newpass123\r\n")
	defer fn.Close()
	env, out, errBuf = newEnv(0)
	if rc := runCLI([]string{"pin", "change", "--pin-fd", itoa(ro), "--new-pin-fd", itoa(rn)}, env); rc != 0 {
		t.Fatalf("pin change rc=%d stderr=%s", rc, errBuf.String())
	}

	// list --json --pin-fd escapes control sequences cleanly in output JSON
	rl, fl := makePipeFD(t, "newpass123\n")
	defer fl.Close()
	env, out, errBuf = newEnv(0)
	if rc := runCLI([]string{"list", "--json", "--pin-fd", itoa(rl)}, env); rc != 0 {
		t.Fatalf("list --json rc=%d stderr=%s", rc, errBuf.String())
	}
	var accts []ctap2.AccountInfo
	if err := json.Unmarshal(out.Bytes(), &accts); err != nil || len(accts) != 1 {
		t.Fatalf("list --json output %q: err=%v", out.String(), err)
	}

	// delete --pin-fd
	rd, fd := makePipeFD(t, "newpass123\n")
	defer fd.Close()
	env, _, errBuf = newEnv(0)
	if rc := runCLI([]string{"delete", "--pin-fd", itoa(rd), "aabbcc"}, env); rc != 0 {
		t.Fatalf("delete rc=%d stderr=%s", rc, errBuf.String())
	}

	// pin set --pin-fd 0 reads cleanly from stdin (safe across sudo closefrom)
	env, _, errBuf = newEnv(0)
	env.stdin = strings.NewReader("stdinpass1\n")
	if rc := runCLI([]string{"pin", "set", "--pin-fd", "0"}, env); rc != 0 {
		t.Fatalf("pin set --pin-fd 0 rc=%d stderr=%s", rc, errBuf.String())
	}
	mu.Lock()
	lastPin := calls[len(calls)-1].PIN
	mu.Unlock()
	if lastPin != "stdinpass1" {
		t.Fatalf("--pin-fd 0 PIN = %q, want stdinpass1", lastPin)
	}

	// reset requires --yes when non-interactive, succeeds with --yes
	env, _, _ = newEnv(0)
	if rc := runCLI([]string{"reset"}, env); rc == 0 {
		t.Fatal("expected reset without prompt/yes to fail")
	}
	env, _, errBuf = newEnv(0)
	if rc := runCLI([]string{"reset", "--yes"}, env); rc != 0 {
		t.Fatalf("reset --yes rc=%d stderr=%s", rc, errBuf.String())
	}

	// status surfaces COOLDOWN both unprivileged and as root
	env, out, errBuf = newEnv(1000)
	if rc := runCLI([]string{"status"}, env); rc != 0 || !strings.Contains(out.String(), "COOLDOWN") {
		t.Fatalf("unprivileged status rc=%d out=%q err=%s", rc, out.String(), errBuf.String())
	}
	env, out, errBuf = newEnv(0)
	if rc := runCLI([]string{"status"}, env); rc != 0 || !strings.Contains(out.String(), "COOLDOWN") {
		t.Fatalf("root status rc=%d out=%q err=%s", rc, out.String(), errBuf.String())
	}

	// tpm protect --json --confirm-fd displays recovery code BEFORE locking TPM
	confirmR, confirmW, err := os.Pipe()
	if err != nil {
		t.Fatal(err)
	}
	defer confirmR.Close()
	defer confirmW.Close()
	stdoutR, stdoutW, err := os.Pipe()
	if err != nil {
		t.Fatal(err)
	}
	defer stdoutR.Close()

	env, _, errBuf = newEnv(0)
	env.stdout = stdoutW
	doneRC := make(chan int, 1)
	go func() {
		defer stdoutW.Close()
		doneRC <- runCLI([]string{"tpm", "protect", "--json", "--confirm-fd", itoa(int(confirmR.Fd()))}, env)
	}()

	stdoutBr := bufio.NewReader(stdoutR)
	firstLine, err := stdoutBr.ReadBytes('\n')
	if err != nil {
		t.Fatalf("failed reading confirm JSON line: %v", err)
	}
	var confirmMsg struct {
		Stage            string `json:"stage"`
		RecoveryCode     string `json:"recoveryCode"`
		ConfirmSuffix    string `json:"confirmSuffix"`
		LockoutProtected bool   `json:"lockoutProtected"`
	}
	if err := json.Unmarshal(firstLine, &confirmMsg); err != nil {
		t.Fatalf("bad confirm JSON %q: %v", string(firstLine), err)
	}
	if confirmMsg.Stage != "confirm" || len(confirmMsg.RecoveryCode) != 32 || confirmMsg.LockoutProtected {
		t.Fatalf("unexpected confirm payload: %+v", confirmMsg)
	}
	// Verify tpm-protect was NOT called yet before confirmation is sent!
	mu.Lock()
	calledBeforeConfirm := slices.ContainsFunc(calls, func(r admin.Request) bool { return r.Cmd == "tpm-protect" })
	mu.Unlock()
	if calledBeforeConfirm {
		t.Fatal("tpm-protect called before confirmation suffix was supplied")
	}
	_, _ = confirmW.WriteString(confirmMsg.ConfirmSuffix + "\n")
	_ = confirmW.Close()

	secondLine, err := stdoutBr.ReadBytes('\n')
	if err != nil {
		t.Fatalf("failed reading done JSON line: %v", err)
	}
	var doneMsg struct {
		Stage            string `json:"stage"`
		OK               bool   `json:"ok"`
		LockoutProtected bool   `json:"lockoutProtected"`
	}
	if err := json.Unmarshal(secondLine, &doneMsg); err != nil || !doneMsg.OK || !doneMsg.LockoutProtected || doneMsg.Stage != "done" {
		t.Fatalf("unexpected done payload %q: %v", string(secondLine), err)
	}
	if rc := <-doneRC; rc != 0 {
		t.Fatalf("tpm protect rc=%d stderr=%s", rc, errBuf.String())
	}

	mu.Lock()
	var protectCode string
	for _, c := range calls {
		if c.Cmd == "tpm-protect" {
			protectCode = c.Code
		}
	}
	mu.Unlock()
	if protectCode != confirmMsg.RecoveryCode {
		t.Fatalf("tpm-protect code mismatch: got %q, shown %q", protectCode, confirmMsg.RecoveryCode)
	}
}

func TestDefaultCLIEnvPresenceSocket(t *testing.T) {
	t.Setenv("OMARCHY_PASSKEYS_PRESENCE_SOCKET", "")
	t.Setenv("OMARCHY_PASSKEYS_RUN_DIR", "/tmp/other-run-dir")
	env := defaultCLIEnv()
	if env.presenceSocket != presenceclient.DefaultSocketPath {
		t.Fatalf("defaultCLIEnv().presenceSocket = %q, want %q", env.presenceSocket, presenceclient.DefaultSocketPath)
	}

	custom := "/tmp/custom-presence/presence.sock"
	t.Setenv("OMARCHY_PASSKEYS_PRESENCE_SOCKET", custom)
	if got := defaultCLIEnv().presenceSocket; got != custom {
		t.Fatalf("overridden presenceSocket = %q, want %q", got, custom)
	}
}

func TestKeysSetRollback(t *testing.T) {
	presSock := filepath.Join(t.TempDir(), "presence.sock")
	l, err := net.Listen("unix", presSock)
	if err != nil {
		t.Fatal(err)
	}
	defer l.Close()
	go func() {
		for {
			c, err := l.Accept()
			if err != nil {
				return
			}
			go func(conn net.Conn) {
				defer conn.Close()
				_, _ = bufio.NewReader(conn).ReadBytes('\n')
				_, _ = conn.Write([]byte(`{"ok":true,"keyboards":[{"node":"event0","name":"Test Keyboard"}]}` + "\n"))
			}(c)
		}
	}()

	// Case 1: config did not exist beforehand -> failed restart removes newly created config.
	cfgPath := filepath.Join(t.TempDir(), "passkeys.conf")
	var out, errBuf bytes.Buffer
	env := defaultCLIEnv()
	env.euid = func() int { return 0 }
	env.stdout = &out
	env.stderr = &errBuf
	env.presenceSocket = presSock
	env.configPath = cfgPath
	env.restartDaemon = func() error { return errors.New("restart failed") }

	if rc := runCLI([]string{"keys", "set", "leftalt+rightalt"}, env); rc == 0 {
		t.Fatal("expected keys set to fail when restart fails")
	}
	if _, err := os.Stat(cfgPath); !errors.Is(err, os.ErrNotExist) {
		t.Fatalf("expected newly created config to be removed on rollback, stat err=%v", err)
	}

	// Case 2: config existed beforehand -> failed restart restores prior content.
	orig := "users = 1000\nconfirm_keys = leftctrl+rightctrl\n"
	if err := os.WriteFile(cfgPath, []byte(orig), 0o644); err != nil {
		t.Fatal(err)
	}
	if rc := runCLI([]string{"keys", "set", "leftalt+rightalt"}, env); rc == 0 {
		t.Fatal("expected keys set to fail when restart fails")
	}
	got, err := os.ReadFile(cfgPath)
	if err != nil {
		t.Fatal(err)
	}
	if string(got) != orig {
		t.Fatalf("config after rollback = %q, want %q", string(got), orig)
	}
}

func TestOpenNamedFD(t *testing.T) {
	t.Setenv("LISTEN_PID", itoa(os.Getpid()))
	t.Setenv("LISTEN_FDS", "2")
	t.Setenv("LISTEN_FDNAMES", "uhid:tpmrm")

	if fd, ok := openNamedFD("uhid"); !ok || fd != 3 {
		t.Fatalf("openNamedFD(uhid) = (%d, %v), want (3, true)", fd, ok)
	}
	if fd, ok := openNamedFD("tpmrm"); !ok || fd != 4 {
		t.Fatalf("openNamedFD(tpmrm) = (%d, %v), want (4, true)", fd, ok)
	}
	if fd, ok := openNamedFD("missing"); ok || fd != -1 {
		t.Fatalf("openNamedFD(missing) = (%d, %v), want (-1, false)", fd, ok)
	}
}

func itoa(n int) string {
	if n == 0 {
		return "0"
	}
	var buf [20]byte
	i := len(buf)
	for n > 0 {
		i--
		buf[i] = byte('0' + n%10)
		n /= 10
	}
	return string(buf[i:])
}
