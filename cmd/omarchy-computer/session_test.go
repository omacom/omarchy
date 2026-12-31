package main

import (
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"testing"
	"time"
)

func TestSessionIsolation(t *testing.T) {
	runDir := t.TempDir()
	stateDir := t.TempDir()
	t.Setenv("XDG_RUNTIME_DIR", runDir)
	t.Setenv("OMARCHY_AGENT_RUNTIME", "")
	t.Setenv("XDG_STATE_HOME", stateDir)

	// Explicit empty session matches default human paths.
	t.Setenv("OMARCHY_AGENT_SESSION", "")
	if got := sessionID(); got != "" {
		t.Fatalf("expected empty session, got %q", got)
	}
	if got := agentWorkspace(); got != "special:agent" {
		t.Errorf("agentWorkspace = %q", got)
	}
	if dir, err := runtimeDir(); err != nil || dir != filepath.Join(runDir, "omarchy-computer") {
		t.Errorf("runtimeDir = %q, %v", dir, err)
	}
	if dir, err := home(); err != nil || dir != filepath.Join(runDir, "omarchy-browser") {
		t.Errorf("home = %q, %v", dir, err)
	}
	if got := sessionProfile("google-chrome-stable"); got != filepath.Join(stateDir, "omarchy", "browser-google-chrome-stable") {
		t.Errorf("sessionProfile = %q", got)
	}

	// Named session gets isolated workspace, runtime dirs, and browser profiles.
	t.Setenv("OMARCHY_AGENT_SESSION", "claude-abc_123!@")
	if got := sessionID(); got != "claude-abc123" {
		t.Fatalf("sanitized session = %q", got)
	}
	if got := agentWorkspace(); got != "special:agent-claude-abc123" {
		t.Errorf("agentWorkspace = %q", got)
	}
	if dir, err := runtimeDir(); err != nil || dir != filepath.Join(runDir, "omarchy-computer", "claude-abc123") {
		t.Errorf("runtimeDir = %q, %v", dir, err)
	}
	if dir, err := home(); err != nil || dir != filepath.Join(runDir, "omarchy-browser", "claude-abc123") {
		t.Errorf("home = %q, %v", dir, err)
	}
	if got := sessionProfile("chromium"); got != filepath.Join(stateDir, "omarchy", "browser-sessions", "claude-abc123", "browser") {
		t.Errorf("chromium sessionProfile = %q", got)
	}
	if got := sessionProfile("google-chrome-stable"); got != filepath.Join(stateDir, "omarchy", "browser-sessions", "claude-abc123", "browser-google-chrome-stable") {
		t.Errorf("chrome sessionProfile = %q", got)
	}
	if line := privately([]string{"chromium", "https://example.com"}); !slices.Contains(line, "--user-data-dir="+filepath.Join(stateDir, "omarchy/computer/chromium/claude-abc123")) {
		t.Errorf("privately = %v", line)
	}

	// Auto-detects session from agent env vars when OMARCHY_AGENT_SESSION is unset.
	prev, had := os.LookupEnv("OMARCHY_AGENT_SESSION")
	os.Unsetenv("OMARCHY_AGENT_SESSION")
	t.Cleanup(func() {
		if had {
			os.Setenv("OMARCHY_AGENT_SESSION", prev)
		} else {
			os.Unsetenv("OMARCHY_AGENT_SESSION")
		}
	})
	t.Setenv("CLAUDE_CODE_SESSION_ID", "")
	t.Setenv("CODEX_THREAD_ID", "0123456789abcdef0123456789")
	t.Setenv("OPENCODE_SESSION_ID", "")
	t.Setenv("PI_SESSION_ID", "")
	if got := sessionID(); got != "codex-0123456789abcd" {
		t.Errorf("auto-detected session = %q", got)
	}
}

func TestStripDesktopFlag(t *testing.T) {
	rest, desk, set, err := stripDesktopFlag([]string{"--desktop", "claude-1", "windows", "--json"})
	if err != nil || !set || desk != "claude-1" || !slices.Equal(rest, []string{"windows", "--json"}) {
		t.Fatalf("got rest=%v desk=%q set=%v err=%v", rest, desk, set, err)
	}
	rest, desk, set, err = stripDesktopFlag([]string{"launch", "--", "app", "--desktop", "other"})
	if err != nil || set || desk != "" || !slices.Equal(rest, []string{"launch", "--", "app", "--desktop", "other"}) {
		t.Fatalf("flags after -- must be preserved: rest=%v desk=%q set=%v err=%v", rest, desk, set, err)
	}
	rest, desk, set, err = stripDesktopFlag([]string{"--desktop=helper-9", "stop"})
	if err != nil || !set || desk != "helper-9" || !slices.Equal(rest, []string{"stop"}) {
		t.Fatalf("got rest=%v desk=%q set=%v err=%v", rest, desk, set, err)
	}
	if _, _, _, err := stripDesktopFlag([]string{"--desktop"}); err == nil || failed(err).code != 2 {
		t.Errorf("expected usage error for bare --desktop, got %v", err)
	}
}

func TestSeedSessionProfile(t *testing.T) {
	stateDir := t.TempDir()
	t.Setenv("XDG_STATE_HOME", stateDir)
	t.Setenv("OMARCHY_AGENT_SESSION", "claude-seed1")

	base := profile("google-chrome-stable")
	for rel, body := range map[string]string{
		"Default/Cookies":       "cookie-data",
		"Default/Sessions/tab":  "stale-tab",
		"Default/Cache/item":    "cached",
		"Default/Code Cache/js": "cached-js",
		"Default/GPUCache/bin":  "cached-gpu",
		"Local State":           `{"os_crypt":{}}`,
		"SingletonLock":         "lock",
		"Crashpad/settings.dat": "crash",
	} {
		p := filepath.Join(base, rel)
		if err := os.MkdirAll(filepath.Dir(p), 0o700); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(p, []byte(body), 0o600); err != nil {
			t.Fatal(err)
		}
	}

	if err := seedSessionProfile("google-chrome-stable"); err != nil {
		t.Fatal(err)
	}
	dst := sessionProfile("google-chrome-stable")
	got, err := os.ReadFile(filepath.Join(dst, "Default/Cookies"))
	if err != nil || string(got) != "cookie-data" {
		t.Fatalf("Cookies not seeded: %q, %v", got, err)
	}
	for _, skipped := range []string{"Local State", "SingletonLock", "Default/Sessions", "Default/Cache", "Default/Code Cache", "Default/GPUCache", "Crashpad"} {
		if exists(filepath.Join(dst, skipped)) {
			t.Errorf("%s should not be copied into session profile", skipped)
		}
	}

	// Second call leaves existing session profile untouched.
	os.WriteFile(filepath.Join(dst, "Default/Cookies"), []byte("updated"), 0o600)
	if err := seedSessionProfile("google-chrome-stable"); err != nil {
		t.Fatal(err)
	}
	if got, _ := os.ReadFile(filepath.Join(dst, "Default/Cookies")); string(got) != "updated" {
		t.Errorf("existing session profile was overwritten: %q", got)
	}
}

func TestOwnInstancesScopedBySession(t *testing.T) {
	t.Setenv("OMARCHY_PATH", "/omarchy")
	begin := func(host, sess string) int {
		p := exec.Command("sh", "-c", "read _; exit", desktopConfig())
		env := append(os.Environ(), "OMARCHY_AGENT_HOST="+host)
		if sess != "<unset>" {
			env = append(env, "OMARCHY_AGENT_SESSION="+sess)
		}
		p.Env = env
		in, _ := p.StdinPipe()
		if err := p.Start(); err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() { in.Close(); p.Wait() })
		return p.Process.Pid
	}
	pidA := begin("person", "claude-a")
	pidB := begin("person", "codex-b")
	pidHuman := begin("person", "<unset>")
	listed := plain([]object{
		{"instance": "desk-a", "pid": pidA, "wl_socket": "wayland-a"},
		{"instance": "desk-b", "pid": pidB, "wl_socket": "wayland-b"},
		{"instance": "desk-human", "pid": pidHuman, "wl_socket": "wayland-h"},
	})
	programs(t, map[string]string{"hyprctl": `echo '` + listed + `'`})
	t.Setenv("HYPRLAND_INSTANCE_SIGNATURE", "person")

	t.Setenv("OMARCHY_AGENT_SESSION", "claude-a")
	if got := ownInstances(); len(got) != 1 || got[0].Instance != "desk-a" {
		t.Errorf("claude-a got %v", got)
	}
	t.Setenv("OMARCHY_AGENT_SESSION", "codex-b")
	if got := ownInstances(); len(got) != 1 || got[0].Instance != "desk-b" {
		t.Errorf("codex-b got %v", got)
	}
	t.Setenv("OMARCHY_AGENT_SESSION", "")
	if got := ownInstances(); len(got) != 1 || got[0].Instance != "desk-human" {
		t.Errorf("human got %v", got)
	}
}

func TestOwnGroupAndSupervisedDesktopCommand(t *testing.T) {
	runDir := t.TempDir()
	t.Setenv("XDG_RUNTIME_DIR", runDir)
	t.Setenv("OMARCHY_AGENT_RUNTIME", runDir)
	t.Setenv("OMARCHY_AGENT_SESSION", "claude-scope1")
	t.Setenv("HYPRLAND_INSTANCE_SIGNATURE", "host-sig")
	programs(t, map[string]string{"hyprctl": `echo '{}'`, "systemd-run": ""})

	// Without systemd/private socket, ownGroup returns nil.
	if g := ownGroup(); len(g) != 0 {
		t.Fatalf("expected nil without systemd/private, got %v", g)
	}

	// With systemd/private present, supervisedDesktopCommand uses app-omarchyagents.slice with OOMPolicy=continue.
	if err := os.MkdirAll(filepath.Join(runDir, "systemd"), 0o700); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(runDir, "systemd", "private"), nil, 0o600); err != nil {
		t.Fatal(err)
	}
	cmd, err := supervisedDesktopCommand(filepath.Join(runDir, "omarchy-computer", "claude-scope1", "desktop"))
	if err != nil {
		t.Fatal(err)
	}
	joined := strings.Join(cmd, " ")
	for _, want := range []string{
		"systemd-run --user --scope --quiet --collect --expand-environment=no --slice=app-omarchyagents.slice",
		"MemoryMax=25%",
		"MemorySwapMax=1G",
		"OOMPolicy=continue",
		"CPUWeight=20",
		" supervise ",
		"OMARCHY_AGENT_SESSION=claude-scope1",
		"OMARCHY_AGENT_ID=",
	} {
		if !strings.Contains(joined, want) {
			t.Errorf("missing %q in %q", want, joined)
		}
	}
}

func TestMakeRoomEvictsOldestDeadDesktops(t *testing.T) {
	runDir := t.TempDir()
	t.Setenv("XDG_RUNTIME_DIR", runDir)
	t.Setenv("OMARCHY_AGENT_RUNTIME", runDir)

	mk := func(name string, age time.Duration, live bool) string {
		dir := filepath.Join(runDir, "omarchy-computer", name, "desktop")
		os.MkdirAll(dir, 0o700)
		os.WriteFile(filepath.Join(dir, "up"), []byte("id\n"), 0o600)
		used := filepath.Join(dir, "used")
		os.WriteFile(used, nil, 0o600)
		ts := time.Now().Add(-age)
		os.Chtimes(used, ts, ts)
		if live {
			os.WriteFile(filepath.Join(dir, "agent"), []byte(fmt.Sprintf("%d %s\n", os.Getpid(), procStartTime(os.Getpid()))), 0o600)
		} else {
			os.WriteFile(filepath.Join(dir, "agent"), []byte("99999999 1\n"), 0o600)
		}
		return dir
	}

	cur := mk("current", time.Second, false)
	live := mk("live", 5*time.Hour, true)
	deadNewest := mk("dead-1", 1*time.Minute, false)
	deadSecond := mk("dead-2", 2*time.Minute, false)
	deadOld1 := mk("dead-3", 10*time.Minute, false)
	deadOld2 := mk("dead-4", 20*time.Minute, false)

	makeRoom(cur, 2)

	isZeroed := func(dir string) bool {
		info, err := os.Stat(filepath.Join(dir, "used"))
		return err == nil && info.ModTime().Unix() == 0
	}
	if isZeroed(cur) || isZeroed(live) || isZeroed(deadNewest) || isZeroed(deadSecond) {
		t.Errorf("current, live, and 2 newest dead desktops must stay")
	}
	if !isZeroed(deadOld1) || !isZeroed(deadOld2) {
		t.Errorf("oldest dead desktops beyond waiting limit should be expired")
	}
}

func TestRunSuperviseReapsTaggedChildren(t *testing.T) {
	dir := t.TempDir()
	runID := "deadbeef01020304"
	touchFile(filepath.Join(dir, "used"))
	// Mark used old enough to expire immediately once keepSec elapses.
	old := time.Now().Add(-10 * time.Second)
	os.Chtimes(filepath.Join(dir, "used"), old, old)
	os.WriteFile(filepath.Join(dir, "agent"), []byte("99999999 1\n"), 0o600)

	pidFile := filepath.Join(dir, "grandchild.pid")
	// Spawn a detached sleeper carrying OMARCHY_AGENT_ID=<runID>, then exit the direct child immediately.
	script := `env OMARCHY_AGENT_ID=` + runID + ` sleep 30 </dev/null >/dev/null 2>&1 & echo $! >` + pidFile + `; wait $!`
	err := runSupervise([]string{dir, runID, "1", "--", "sh", "-c", script})
	if err != nil {
		t.Fatal(err)
	}
	if exists(filepath.Join(dir, "up")) {
		t.Error("up marker should be removed on exit")
	}
	raw, err := os.ReadFile(pidFile)
	if err != nil {
		t.Fatal(err)
	}
	gpid, err := strconv.Atoi(strings.TrimSpace(string(raw)))
	if err != nil {
		t.Fatal(err)
	}
	if alive(gpid) {
		t.Errorf("tagged grandchild pid %d survived supervisor exit", gpid)
	}
}

func TestLaunchReportsEarlyExitAndOutsideWindows(t *testing.T) {
	runDir := t.TempDir()
	t.Setenv("XDG_RUNTIME_DIR", runDir)
	t.Setenv("OMARCHY_AGENT_RUNTIME", runDir)
	t.Setenv("OMARCHY_AGENT_SESSION", "claude-crash")

	dir, err := desktopDir()
	if err != nil {
		t.Fatal(err)
	}
	saidLog := filepath.Join(dir, "launch.log")
	os.WriteFile(saidLog, []byte("fatal: missing shader\n"), 0o600)
	os.WriteFile(saidLog+".ended", []byte("1\n"), 0o600)

	// Stub hyprctl so execute succeeds without actually launching, then recreate the ended marker.
	programs(t, map[string]string{
		"hyprctl": `printf 'fatal: missing shader\n' >` + saidLog + `; printf '1\n' >` + saidLog + `.ended; echo ok`,
		"broken":  "",
	})
	hyprlandSays(t, func(what string) string {
		switch what {
		case "clients":
			return "[]"
		case "monitors":
			return `[{"name":"one","width":1920,"height":1080,"scale":1,"focused":true,"activeWorkspace":{"id":1,"name":"1"}}]`
		}
		return "{}"
	})
	_, err = launch([]string{"broken"}, false, 2*time.Second)
	refused(t, err, 1, "fatal: missing shader")

	// outsideWindows lists shell-launched windows on the host's agent workspace, ignoring aquamarine and omarchy-browser.
	prevOwn, prevHost, prevCtl := ownDesktop, hostDesktop, hyprctl
	defer func() { ownDesktop, hostDesktop, hyprctl = prevOwn, prevHost, prevCtl }()
	ownDesktop = true
	hostDesktop = desktopEnv{Instance: "host-sig"}
	hyprctl = func(instance string, args ...string) (string, error) {
		return plain([]object{
			{"address": "0x1", "class": "aquamarine", "title": "Hyprland", "pid": 10, "workspace": object{"name": agentWorkspace()}},
			{"address": "0x2", "class": "omarchy-browser", "title": "Browser", "pid": 11, "workspace": object{"name": agentWorkspace()}},
			{"address": "0x3", "class": "myapp", "title": "Dev App", "pid": 12, "workspace": object{"name": agentWorkspace()}},
			{"address": "0x4", "class": "other", "title": "Other", "pid": 13, "workspace": object{"name": "1"}},
		}), nil
	}
	outside := outsideWindows()
	if len(outside) != 1 || outside[0]["class"] != "myapp" {
		t.Errorf("outsideWindows = %v", outside)
	}
}
