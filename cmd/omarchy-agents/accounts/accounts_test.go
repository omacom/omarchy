package accounts

import (
	"bytes"
	"encoding/base64"
	"encoding/json"
	"errors"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strings"
	"syscall"
	"testing"
	"time"
)

// setupTestEnv isolates HOME, XDG_STATE_HOME, XDG_CONFIG_HOME, and clears
// provider home overrides for a single test.
func setupTestEnv(t *testing.T) (home, state string) {
	t.Helper()
	root := t.TempDir()
	home = filepath.Join(root, "home")
	state = filepath.Join(root, "state")
	cfg := filepath.Join(root, "config")
	for _, d := range []string{home, state, cfg} {
		if err := os.MkdirAll(d, 0o700); err != nil {
			t.Fatal(err)
		}
	}
	t.Setenv("HOME", home)
	t.Setenv("XDG_STATE_HOME", state)
	t.Setenv("XDG_CONFIG_HOME", cfg)
	for _, k := range []string{
		"CLAUDE_CONFIG_DIR", "CODEX_HOME", "GROK_HOME",
		"OMARCHY_AGENT_CLAUDE_HOME", "OMARCHY_AGENT_CODEX_HOME", "OMARCHY_AGENT_GROK_HOME",
	} {
		t.Setenv(k, "")
	}
	return home, state
}

func writeJSONTest(t *testing.T, path string, v any) {
	t.Helper()
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		t.Fatal(err)
	}
	b, err := json.Marshal(v)
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(path, b, 0o600); err != nil {
		t.Fatal(err)
	}
}

func seedClaude(t *testing.T, home, uuid, email, token, tier string) {
	t.Helper()
	if err := os.MkdirAll(home, 0o700); err != nil {
		t.Fatal(err)
	}
	accFile := claudeAccountFile(home)
	existing := readJSONMap(accFile)
	if existing == nil {
		existing = map[string]any{}
	}
	existing["oauthAccount"] = map[string]any{
		"accountUuid":      uuid,
		"emailAddress":     email,
		"organizationName": "Org",
	}
	writeJSONTest(t, accFile, existing)
	writeJSONTest(t, filepath.Join(home, ".credentials.json"), map[string]any{
		"claudeAiOauth": map[string]any{
			"accessToken":      token,
			"refreshToken":     "rt-" + token,
			"rateLimitTier":    tier,
			"subscriptionType": "max",
		},
	})
}

func seedCodex(t *testing.T, home, accountID, email, plan string) {
	t.Helper()
	claimsJSON, _ := json.Marshal(map[string]any{
		"email": email,
		"https://api.openai.com/auth": map[string]any{
			"chatgpt_plan_type":  plan,
			"chatgpt_account_id": accountID,
		},
	})
	tok := "h." + base64.RawURLEncoding.EncodeToString(claimsJSON) + ".s"
	writeJSONTest(t, filepath.Join(home, "auth.json"), map[string]any{
		"auth_mode": "chatgpt",
		"tokens": map[string]any{
			"account_id":   accountID,
			"access_token": "tok-" + accountID,
			"id_token":     tok,
		},
	})
}

func seedGrok(t *testing.T, home, userID, email, tier string) {
	t.Helper()
	writeJSONTest(t, filepath.Join(home, "auth.json"), map[string]any{
		"https://auth.x.ai::client": map[string]any{
			"key":     "secret-" + userID,
			"user_id": userID,
			"email":   email,
		},
	})
	payload, _ := json.Marshal(map[string]any{
		"settings": map[string]any{"subscription_tier_display": tier},
	})
	writeJSONTest(t, filepath.Join(home, "settings_cache.json"), map[string]any{
		"payload": string(payload),
	})
}

func TestIdentityAllProvidersAndTokenHygiene(t *testing.T) {
	home, _ := setupTestEnv(t)

	seedClaude(t, filepath.Join(home, ".claude"), "u-claude", "c@example.com", "SECRET_CLAUDE_TOKEN", "default_claude_max_20x")
	cid := identity("claude", primaryHome("claude"))
	if cid.AccountID != "u-claude" || cid.Email != "c@example.com" || cid.Org != "Org" || cid.Plan != "Max 20x" {
		t.Fatalf("unexpected claude identity: %+v", cid)
	}

	seedCodex(t, filepath.Join(home, ".codex"), "u-codex", "x@example.com", "pro")
	xid := identity("codex", primaryHome("codex"))
	if xid.AccountID != "u-codex" || xid.Email != "x@example.com" || xid.Plan != "Pro" {
		t.Fatalf("unexpected codex identity: %+v", xid)
	}

	seedGrok(t, filepath.Join(home, ".grok"), "u-grok", "g@example.com", "SuperGrok")
	gid := identity("grok", primaryHome("grok"))
	if gid.AccountID != "u-grok" || gid.Email != "g@example.com" || gid.Plan != "SuperGrok" {
		t.Fatalf("unexpected grok identity: %+v", gid)
	}

	// Malformed Grok settings_cache (settings is a string, not an object) costs only the plan.
	oddGrok := filepath.Join(home, "odd-grok")
	seedGrok(t, oddGrok, "u-odd", "odd@example.com", "Ignored")
	writeJSONTest(t, filepath.Join(oddGrok, "settings_cache.json"), map[string]any{
		"payload": `{"settings":"not-an-object"}`,
	})
	oddID := grokIdentity(oddGrok)
	if oddID.Plan != "" || oddID.Email != "odd@example.com" || oddID.AccountID != "u-odd" {
		t.Fatalf("expected empty plan for malformed grok settings_cache, got %+v", oddID)
	}

	// Agy identity from id_token_email + tier_display_name stripping "Google AI ".
	agyRaw := `{"id_token_email":"User@Example.com","tier_display_name":"Google AI Ultra","token":{"refresh_token":"rt-1","expiry":4102444800}}`
	aid := agyAccount(agyRaw)
	if aid.AccountID != "user@example.com" || aid.Email != "User@Example.com" || aid.Plan != "Ultra" {
		t.Fatalf("unexpected agy identity: %+v", aid)
	}
	// Agy expiry handles ms and ISO8601.
	if got := agyExpiry(`{"token":{"expiry":4102444800000}}`); got != 4102444800 {
		t.Fatalf("expected ms expiry 4102444800, got %v", got)
	}
	if got := agyExpiry(`{"token":{"expiry":"2030-01-01T00:00:00Z"}}`); got != 1893456000 {
		t.Fatalf("expected ISO expiry 1893456000, got %v", got)
	}
	// agyPick selects fresher entry for same account, rejects different accounts.
	older := `{"id_token_email":"a@example.com","token":{"refresh_token":"rt-old","expiry":1000}}`
	newer := `{"id_token_email":"a@example.com","token":{"refresh_token":"rt-new","expiry":2000}}`
	picked, err := agyPick([]string{older, newer})
	if err != nil || picked != newer {
		t.Fatalf("expected newer entry, got %q err=%v", picked, err)
	}
	other := `{"id_token_email":"b@example.com","token":{"refresh_token":"rt-other","expiry":3000}}`
	if _, err := agyPick([]string{older, other}); err == nil {
		t.Fatal("expected error for two different agy accounts")
	}

	// Registry JSON schema & token hygiene: no tokens written, seated key only for seated providers.
	for _, p := range []string{"claude", "codex", "grok"} {
		reg := loadRegistry(p)
		if err := saveRegistry(p, reg); err != nil {
			t.Fatalf("saveRegistry(%s): %v", p, err)
		}
		raw, err := os.ReadFile(registryPath(p))
		if err != nil {
			t.Fatal(err)
		}
		text := string(raw)
		if strings.Contains(text, "SECRET_CLAUDE_TOKEN") || strings.Contains(text, "tok-u-codex") || strings.Contains(text, "secret-u-grok") || strings.Contains(text, "rt-") {
			t.Fatalf("token leaked into %s registry: %s", p, text)
		}
		var m map[string]any
		if err := json.Unmarshal(raw, &m); err != nil {
			t.Fatal(err)
		}
		_, hasSeated := m["seated"]
		if hasSeated != providers[p].Seated {
			t.Fatalf("%s registry seated presence=%v want %v", p, hasSeated, providers[p].Seated)
		}
		info, _ := os.Stat(registryPath(p))
		if info.Mode().Perm() != 0o600 {
			t.Fatalf("%s registry mode=%o want 600", p, info.Mode().Perm())
		}
	}
}

func TestLinkSharedAndWritePrivateSymlink(t *testing.T) {
	home, _ := setupTestEnv(t)
	primary := primaryHome("claude")
	if err := os.MkdirAll(primary, 0o700); err != nil {
		t.Fatal(err)
	}
	// Dangling symlink in primary home must be left alone and linked.
	danglingTarget := filepath.Join(home, "dotfiles", "claude-skills")
	if err := os.Symlink(danglingTarget, filepath.Join(primary, "skills")); err != nil {
		t.Fatal(err)
	}
	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatalf("beginLogin with dangling symlink failed: %v", err)
	}
	gotLink, err := os.Readlink(filepath.Join(pending, "skills"))
	if err != nil || gotLink != filepath.Join(primary, "skills") {
		t.Fatalf("expected skills link to primary, got %q err=%v", gotLink, err)
	}
	// Regular file colliding with shared dir must fail and clean up pending home.
	_ = os.RemoveAll(filepath.Join(primary, "commands"))
	if err := os.WriteFile(filepath.Join(primary, "commands"), []byte("file"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := beginLogin("claude", "Broken", 0); err == nil {
		t.Fatal("expected beginLogin to fail when shared dir is a regular file")
	}
	entries, _ := os.ReadDir(filepath.Join(accountsRoot(), "claude", ".pending"))
	if len(entries) != 1 || entries[0].Name() != filepath.Base(pending) {
		t.Fatalf("failed beginLogin left debris: %v", entries)
	}

	// writePrivate preserves a dotfiles symlink and updates its target with 0600.
	realFile := filepath.Join(home, "real-claude.json")
	if err := os.WriteFile(realFile, []byte(`{"old":true}`), 0o644); err != nil {
		t.Fatal(err)
	}
	linkPath := filepath.Join(home, "link-claude.json")
	if err := os.Symlink(realFile, linkPath); err != nil {
		t.Fatal(err)
	}
	if err := writePrivate(linkPath, []byte(`{"new":true}`)); err != nil {
		t.Fatal(err)
	}
	if info, err := os.Lstat(linkPath); err != nil || info.Mode()&os.ModeSymlink == 0 {
		t.Fatal("writePrivate replaced symlink instead of its target")
	}
	got, _ := os.ReadFile(realFile)
	if string(got) != `{"new":true}` {
		t.Fatalf("unexpected target content: %s", got)
	}
	if info, _ := os.Stat(realFile); info.Mode().Perm() != 0o600 {
		t.Fatalf("expected 0600 on target, got %o", info.Mode().Perm())
	}
}

func TestRegisterRollbackAndRecovery(t *testing.T) {
	home, _ := setupTestEnv(t)
	t.Setenv("XDG_STATE_HOME", filepath.Join(home, "state[1]"))
	seedClaude(t, filepath.Join(home, ".claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_20x")

	pending, err := beginLogin("claude", "Stranded", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-stranded", "stranded@example.com", "tok-stranded", "default_claude_max_5x")

	// Failed save rolls the moved home back to .pending/.
	origSave := saveRegistryFunc
	saveRegistryFunc = func(provider string, reg *Registry) error {
		return errors.New("disk full")
	}
	_, err = registerAccount("claude", "Stranded", pending)
	saveRegistryFunc = origSave
	if err == nil {
		t.Fatal("expected registerAccount to fail on broken save")
	}
	if !isDir(pending) {
		t.Fatal("expected pending dir to be restored on save failure")
	}
	if pathExists(filepath.Join(accountsRoot(), "claude", "stranded")) {
		t.Fatal("expected no orphaned account dir outside registry")
	}

	// Recovery registers the stranded pending login.
	recovered := recoverProvider("claude")
	if len(recovered) != 1 || recovered[0].ID != "stranded" {
		t.Fatalf("expected stranded account recovered, got %+v", recovered)
	}

	// Simulate crash after moving pending -> final home but before registry save.
	writeJSONTest(t, launchModesPath(), map[string]string{"claude/main": "cli"})
	// Rename main first so expand_launch_mode_key is exercised when recovering a 2nd account.
	_, _ = removeAccount("claude", "stranded")
	_, err = renameAccount("claude", "main", "Local")
	if err != nil {
		t.Fatal(err)
	}
	crashHome := filepath.Join(accountsRoot(), "claude", "crash")
	if err := os.MkdirAll(crashHome, 0o700); err != nil {
		t.Fatal(err)
	}
	seedClaude(t, crashHome, "u-crash", "crash@example.com", "tok-crash", "default_claude_max_5x")
	if err := writeReceipt(crashHome, &loginReceiptData{
		Label:   "Crash",
		Owner:   99999999,
		Started: "1",
		Entry: &Account{
			ID:        "crash",
			Label:     "Crash",
			Home:      crashHome,
			Primary:   false,
			AccountID: "u-crash",
		},
	}); err != nil {
		t.Fatal(err)
	}
	recovered = recoverProvider("claude")
	if len(recovered) != 1 || recovered[0].ID != "crash" {
		t.Fatalf("expected crash account recovered, got %+v", recovered)
	}
	if pathExists(filepath.Join(crashHome, loginReceipt)) {
		t.Fatal("expected receipt removed after recovery")
	}
	modes := readJSONMap(launchModesPath())
	if modes["claude/local"] != "cli" {
		t.Fatalf("expected single-account launch mode expanded to claude/local, got %v", modes)
	}
}

func TestSeatingSettleLocksAndRelogin(t *testing.T) {
	home, _ := setupTestEnv(t)
	seedClaude(t, filepath.Join(home, ".claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_20x")
	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
	if _, err := registerAccount("claude", "Work", pending); err != nil {
		t.Fatal(err)
	}

	// Switch to work: seats work into ~/.claude and parks main in .primary.
	_, active, followed, err := useAccount("claude", "work")
	if err != nil || !followed.Seated || !followed.Moved || active.ID != "work" {
		t.Fatalf("useAccount work failed: active=%+v followed=%+v err=%v", active, followed, err)
	}
	workHome := filepath.Join(accountsRoot(), "claude", "work")
	parked := filepath.Join(accountsRoot(), "claude", ".primary")
	if pathExists(filepath.Join(workHome, ".credentials.json")) {
		t.Fatal("moved credentials must not leave a copy behind")
	}
	if identity("claude", primaryHome("claude")).AccountID != "u-work" {
		t.Fatal("expected work seated in ~/.claude")
	}
	if identity("claude", parked).AccountID != "u-main" {
		t.Fatal("expected main parked in .primary")
	}

	// Stale Claude lock dir is taken over and released.
	staleLock := filepath.Join(primaryHome("claude"), ".oauth_refresh.lock")
	if err := os.Mkdir(staleLock, 0o755); err != nil {
		t.Fatal(err)
	}
	oldTime := time.Now().Add(-2 * time.Minute)
	_ = os.Chtimes(staleLock, oldTime, oldTime)
	if _, _, _, err := useAccount("claude", "main"); err != nil {
		t.Fatalf("expected stale lock takeover to succeed: %v", err)
	}
	if pathExists(staleLock) {
		t.Fatal("stale lock was not removed")
	}

	// Half-made move: copy work's credentials over ~/.claude while leaving main's profile.
	// settle must recognize the token, restore work's profile, seat work, and drop the copy.
	workCred, _ := os.ReadFile(filepath.Join(workHome, ".credentials.json"))
	mainCred, _ := os.ReadFile(filepath.Join(primaryHome("claude"), ".credentials.json"))
	_ = os.WriteFile(filepath.Join(parked, ".credentials.json"), mainCred, 0o600)
	_ = os.WriteFile(filepath.Join(primaryHome("claude"), ".credentials.json"), workCred, 0o600)
	if err := refreshProvider("claude"); err != nil {
		t.Fatal(err)
	}
	reg := loadRegistry("claude")
	if reg.seatedID() != "work" || pathExists(filepath.Join(workHome, ".credentials.json")) {
		t.Fatalf("settle failed: seated=%s copyExists=%v", reg.seatedID(), pathExists(filepath.Join(workHome, ".credentials.json")))
	}
	if identity("claude", primaryHome("claude")).AccountID != "u-work" {
		t.Fatal("settle did not restore work profile")
	}

	// Relogin rejects wrong account and accepts matching account.
	badPending, _ := beginLogin("claude", "", 0)
	seedClaude(t, badPending, "u-stranger", "stranger@example.com", "tok-stranger", "default_claude_max_5x")
	if _, err := reloginAccount("claude", "work", badPending); err == nil {
		t.Fatal("expected relogin with wrong account to fail")
	}
	goodPending, _ := beginLogin("claude", "", 0)
	seedClaude(t, goodPending, "u-work", "work@example.com", "tok-work-refreshed", "default_claude_max_5x")
	if _, err := reloginAccount("claude", "work", goodPending); err != nil {
		t.Fatalf("expected relogin with matching account to succeed: %v", err)
	}
	if oauth := claudeOAuth(primaryHome("claude")); oauth["accessToken"] != "tok-work-refreshed" {
		t.Fatalf("expected refreshed token in primary home, got %v", oauth)
	}
}

func TestCodexPromoteSaveFailurePreservesLogin(t *testing.T) {
	home, _ := setupTestEnv(t)
	seedCodex(t, filepath.Join(home, ".codex"), "c-main", "main@example.com", "plus")
	pending, err := beginLogin("codex", "Side", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedCodex(t, pending, "c-side", "side@example.com", "pro")
	if _, err := registerAccount("codex", "Side", pending); err != nil {
		t.Fatal(err)
	}

	origSave := saveRegistryFunc
	saveRegistryFunc = func(provider string, reg *Registry) error {
		return errors.New("disk full")
	}
	_, err = removeAccount("codex", "main")
	saveRegistryFunc = origSave
	if err == nil {
		t.Fatal("expected removeAccount to fail on broken save")
	}
	sideAuth := filepath.Join(accountsRoot(), "codex", "side", "auth.json")
	if !pathExists(sideAuth) || identity("codex", filepath.Dir(sideAuth)).AccountID != "c-side" {
		t.Fatal("next primary's own home must keep its login when save fails")
	}

	removed, err := removeAccount("codex", "main")
	if err != nil || removed.Last {
		t.Fatalf("expected codex main removal to succeed: removed=%+v err=%v", removed, err)
	}
	if identity("codex", primaryHome("codex")).AccountID != "c-side" {
		t.Fatal("expected side promoted to ~/.codex")
	}
}

func TestFlockSerialization(t *testing.T) {
	setupTestEnv(t)
	if err := os.MkdirAll(accountsRoot(), 0o700); err != nil {
		t.Fatal(err)
	}
	lockPath := filepath.Join(accountsRoot(), ".claude.lock")
	f, err := os.OpenFile(lockPath, os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	defer f.Close()
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX); err != nil {
		t.Fatal(err)
	}
	done := make(chan struct{})
	go func() {
		_ = withLock("claude", false, func(reg *Registry) error {
			return nil
		})
		close(done)
	}()
	select {
	case <-done:
		t.Fatal("withLock did not block on held flock")
	case <-time.After(150 * time.Millisecond):
	}
	_ = syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("withLock did not proceed after flock release")
	}
}

func ptrFloat(v float64) *float64 { return &v }

func TestAlertPolicyDecide(t *testing.T) {
	now := time.Date(2026, 6, 1, 12, 0, 0, 0, time.UTC)
	reg := &Registry{
		Active:    "main",
		Threshold: 95,
		Accounts: []*Account{
			{ID: "main", Label: "Main", Primary: true},
			{ID: "work", Label: "Work"},
			{ID: "side", Label: "Side"},
		},
	}

	// Expired window counts as 0%, clearing alert and releasing held when fresh.
	reg.Alert = "notify:main:work"
	reg.Held = "main"
	usage := map[string][]LimitEntry{
		"main": {{Label: "Session", Percent: ptrFloat(0.99), ResetsAt: now.Add(-time.Minute).Format(time.RFC3339)}},
	}
	d := decideAlert(reg, usage, now, map[string]bool{})
	if d == nil || d.Action != "clear" || !d.Release {
		t.Fatalf("expected clear+release on reset window, got %+v", d)
	}
	// Stale under-threshold check clears alert but does NOT release held.
	d = decideAlert(reg, usage, now, map[string]bool{"main": true})
	if d == nil || d.Action != "clear" || d.Release {
		t.Fatalf("expected clear without release when stale, got %+v", d)
	}

	// Held active account over threshold produces no notification.
	usage["main"] = []LimitEntry{{Label: "Session", Percent: ptrFloat(0.96), ResetsAt: now.Add(time.Hour).Format(time.RFC3339)}}
	if d := decideAlert(reg, usage, now, map[string]bool{}); d != nil {
		t.Fatalf("expected nil when active account is held, got %+v", d)
	}

	// Unheld: candidate with >15 points headroom (even stale) beats near-limit fresh candidate.
	reg.Held = ""
	reg.Alert = ""
	usage["work"] = []LimitEntry{{Label: "Session", Percent: ptrFloat(0.85), ResetsAt: now.Add(time.Hour).Format(time.RFC3339)}} // near limit (>= 80)
	usage["side"] = []LimitEntry{{Label: "Session", Percent: ptrFloat(0.40), ResetsAt: now.Add(2 * time.Hour).Format(time.RFC3339)}}
	d = decideAlert(reg, usage, now, map[string]bool{"side": true})
	if d == nil || d.Action != "notify" || d.To.ID != "side" || d.Alert != "notify:main:side" {
		t.Fatalf("expected room candidate side to beat near-limit work, got %+v", d)
	}
	// Duplicate alert suppressed.
	reg.Alert = d.Alert
	if d2 := decideAlert(reg, usage, now, map[string]bool{"side": true}); d2 != nil {
		t.Fatalf("expected duplicate alert suppressed, got %+v", d2)
	}

	// Exhausted when all accounts are over threshold: picks soonest availableAt.
	reg.Alert = ""
	usage["main"] = []LimitEntry{
		{Label: "5h", Percent: ptrFloat(0.97), ResetsAt: now.Add(1 * time.Hour).Format(time.RFC3339)},
		{Label: "7d", Percent: ptrFloat(0.98), ResetsAt: now.Add(48 * time.Hour).Format(time.RFC3339)},
	}
	usage["work"] = []LimitEntry{{Label: "5h", Percent: ptrFloat(0.96), ResetsAt: now.Add(3 * time.Hour).Format(time.RFC3339)}}
	usage["side"] = []LimitEntry{{Label: "5h", Percent: ptrFloat(0.99), ResetsAt: now.Add(5 * time.Hour).Format(time.RFC3339)}}
	d = decideAlert(reg, usage, now, map[string]bool{})
	if d == nil || d.Action != "exhausted" || d.SoonestAcc == nil || d.SoonestAcc.ID != "work" {
		t.Fatalf("expected exhausted with work resetting soonest (3h vs main 48h), got %+v", d)
	}
	if got := formatDuration(3 * time.Hour); got != "3h 0m" {
		t.Fatalf("unexpected duration: %q", got)
	}
	if got := formatDuration(26 * time.Hour); got != "1d 2h" {
		t.Fatalf("unexpected day duration: %q", got)
	}

	// If any account has unknown limits, do not declare exhausted.
	delete(usage, "side")
	if d := decideAlert(reg, usage, now, map[string]bool{}); d != nil {
		t.Fatalf("expected nil when an account has unknown limits, got %+v", d)
	}
}

func TestTransferExportImportValidationAndRollback(t *testing.T) {
	// Source machine
	srcHome, _ := setupTestEnv(t)
	seedClaude(t, filepath.Join(srcHome, ".claude"), "personal", "personal@example.com", "fake-personal", "default_claude_max_20x")
	cfg := readJSONMap(filepath.Join(srcHome, ".claude.json"))
	cfg["mcpServers"] = map[string]any{"private": "SOURCE_SETTINGS_SENTINEL"}
	writeJSONTest(t, filepath.Join(srcHome, ".claude.json"), cfg)

	for _, lbl := range []string{"Work", "Third"} {
		p, err := beginLogin("claude", lbl, 0)
		if err != nil {
			t.Fatal(err)
		}
		seedClaude(t, p, strings.ToLower(lbl), strings.ToLower(lbl)+"@example.com", "fake-"+strings.ToLower(lbl), "default_claude_max_5x")
		if _, err := registerAccount("claude", lbl, p); err != nil {
			t.Fatal(err)
		}
	}
	reg := loadRegistry("claude")
	reg.Accounts[0].Label = "Personal"
	reg.Active = "third"
	reg.Threshold = 90
	if err := saveRegistry("claude", reg); err != nil {
		t.Fatal(err)
	}
	seedCodex(t, filepath.Join(srcHome, ".codex"), "codex-main", "codex@example.com", "pro")
	seedGrok(t, filepath.Join(srcHome, ".grok"), "grok-main", "grok@example.com", "SuperGrok")

	payload, err := exportAccounts([]string{"claude", "codex", "grok"})
	if err != nil {
		t.Fatalf("exportAccounts: %v", err)
	}
	encoded, err := marshalCompact(payload)
	if err != nil {
		t.Fatal(err)
	}
	if strings.Contains(string(encoded), srcHome) {
		t.Fatal("source paths must not be exported")
	}
	if strings.Contains(string(encoded), "SOURCE_SETTINGS_SENTINEL") {
		t.Fatal("local mcpServers must not be exported")
	}
	parsed, err := parseAndValidateTransfer(encoded)
	if err != nil {
		t.Fatalf("parseAndValidateTransfer: %v", err)
	}

	// Destination machine
	dstHome, _ := setupTestEnv(t)
	writeJSONTest(t, filepath.Join(dstHome, ".claude.json"), map[string]any{
		"mcpServers": map[string]any{"local": "destination-settings"},
	})
	for _, p := range []string{"claude", "codex", "grok"} {
		lines, err := importProvider(p, parsed[p], false)
		if err != nil {
			t.Fatalf("importProvider(%s): %v", p, err)
		}
		for _, line := range lines {
			if strings.Contains(line, "fake-") {
				t.Fatalf("status line leaked token: %s", line)
			}
		}
	}
	dstReg := loadRegistry("claude")
	var labels []string
	for _, a := range dstReg.Accounts {
		labels = append(labels, a.Label)
	}
	if !slices.Equal(labels, []string{"Personal", "Work", "Third"}) || dstReg.Active != "third" || dstReg.Threshold != 90 {
		t.Fatalf("unexpected imported registry: labels=%v active=%s threshold=%d", labels, dstReg.Active, dstReg.Threshold)
	}
	if mcp := mapField(readJSONMap(filepath.Join(dstHome, ".claude.json")), "mcpServers"); mcp["local"] != "destination-settings" {
		t.Fatalf("destination mcpServers lost: %v", mcp)
	}

	// Idempotent import keeps existing token; swapped names sync back to source names + launch modes follow.
	seedClaude(t, filepath.Join(dstHome, ".claude"), "personal", "personal@example.com", "destination-token", "default_claude_max_20x")
	_, _ = renameAccount("claude", "main", "Holding")
	_, _ = renameAccount("claude", "work", "Personal")
	_, _ = renameAccount("claude", "holding", "Work")
	_, _, _, _ = useAccount("claude", "personal")
	writeJSONTest(t, launchModesPath(), map[string]string{
		"claude/personal": "cli",
		"claude/work":     "gui",
		"codex/main":      "cli",
	})
	if _, err := importProvider("claude", parsed["claude"], false); err != nil {
		t.Fatal(err)
	}
	dstReg = loadRegistry("claude")
	if dstReg.Active != "work" {
		t.Fatalf("expected active identity preserved as 'work', got %s", dstReg.Active)
	}
	mainLoginPath := filepath.Join(loginHome("claude", dstReg, findAccount(dstReg, "primary")), ".credentials.json")
	if mapField(readJSONMap(mainLoginPath), "claudeAiOauth")["accessToken"] != "destination-token" {
		t.Fatal("default import replaced existing token")
	}
	modes := readJSONMap(launchModesPath())
	if modes["claude/work"] != "cli" || modes["claude/main"] != "gui" || modes["codex/main"] != "cli" {
		t.Fatalf("launch modes did not follow swapped accounts: %v", modes)
	}

	// Failed save during --replace rolls back credentials while holding flock.
	origSave := saveRegistryFunc
	saveRegistryFunc = func(provider string, reg *Registry) error {
		// Verify flock is held right now.
		f, err := os.OpenFile(filepath.Join(accountsRoot(), ".claude.lock"), os.O_WRONLY, 0o600)
		if err != nil {
			t.Errorf("open lock: %v", err)
		} else {
			defer f.Close()
			if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX|syscall.LOCK_NB); err == nil {
				t.Error("expected flock to be held during rollback")
				_ = syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
			}
		}
		return errors.New("disk full")
	}
	_, err = importProvider("claude", parsed["claude"], true)
	saveRegistryFunc = origSave
	if err == nil {
		t.Fatal("expected importProvider to fail when save fails")
	}
	if mapField(readJSONMap(mainLoginPath), "claudeAiOauth")["accessToken"] != "destination-token" {
		t.Fatal("rollback did not restore original token")
	}
	// Explicit replace succeeds and updates token.
	if _, err := importProvider("claude", parsed["claude"], true); err != nil {
		t.Fatal(err)
	}
	if mapField(readJSONMap(mainLoginPath), "claudeAiOauth")["accessToken"] != "fake-personal" {
		t.Fatal("explicit replace did not install new token")
	}
}

func TestTransferValidationRejectsMalformedStreams(t *testing.T) {
	valid := `{"version":1,"providers":{"claude":{"active":"main","threshold":95,"accounts":[{"id":"main","label":"Main","primary":true,"accountId":"u1","files":{".claude.json":{"oauthAccount":{"accountUuid":"u1"}},".credentials.json":{"claudeAiOauth":{"accessToken":"t"}}}}]}}}`
	if _, err := parseAndValidateTransfer([]byte(valid)); err != nil {
		t.Fatalf("valid payload rejected: %v", err)
	}

	badCases := []struct {
		name string
		raw  string
	}{
		{"wrong version", strings.Replace(valid, `"version":1`, `"version":2`, 1)},
		{"float threshold", strings.Replace(valid, `"threshold":95`, `"threshold":95.5`, 1)},
		{"low threshold", strings.Replace(valid, `"threshold":95`, `"threshold":40`, 1)},
		{"reserved id", strings.Replace(valid, `"id":"main"`, `"id":"next"`, 1)},
		{"bad active", strings.Replace(valid, `"active":"main"`, `"active":"missing"`, 1)},
		{"path traversal file", strings.Replace(valid, `".credentials.json"`, `"../../bad"`, 1)},
		{"extra claude settings", strings.Replace(valid, `"oauthAccount":{"accountUuid":"u1"}`, `"oauthAccount":{"accountUuid":"u1"},"mcpServers":{}`, 1)},
		{"trailing garbage", valid + "garbage"},
		{"trailing garbage empty providers", `{"version":1,"providers":{}}garbage`},
		{"trailing second json object", valid + `{}`},
		{"trailing number", valid + " 123"},
	}
	for _, tc := range badCases {
		if _, err := parseAndValidateTransfer([]byte(tc.raw)); err == nil {
			t.Errorf("%s: expected validation error", tc.name)
		}
	}
	if _, err := parseAndValidateTransfer([]byte(valid + "  \n\t ")); err != nil {
		t.Fatalf("valid payload with trailing whitespace rejected: %v", err)
	}
}

func TestTransferHomeInUseDetection(t *testing.T) {
	home, _ := setupTestEnv(t)
	if err := os.MkdirAll(filepath.Join(home, ".claude"), 0o700); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(filepath.Join(home, ".codex"), 0o700); err != nil {
		t.Fatal(err)
	}

	// Pinned primary session via OMARCHY_AGENT_CLAUDE_HOME=""
	cmd := exec.Command("sleep", "30")
	cmd.Env = append(os.Environ(), "OMARCHY_AGENT_CLAUDE_HOME=")
	if err := cmd.Start(); err != nil {
		t.Fatal(err)
	}
	defer func() {
		_ = cmd.Process.Kill()
		_ = cmd.Wait()
	}()
	if !transferHomeInUse("claude", primaryHome("claude")) {
		t.Fatal("expected pinned primary session to be detected")
	}

	// Release binary symlink codex-x86_64-release
	sleepBin, err := exec.LookPath("sleep")
	if err != nil {
		t.Skip("sleep not found")
	}
	relBin := filepath.Join(t.TempDir(), "codex-x86_64-release")
	if err := os.Symlink(sleepBin, relBin); err != nil {
		t.Fatal(err)
	}
	cmd2 := exec.Command(relBin, "30")
	if err := cmd2.Start(); err != nil {
		t.Fatal(err)
	}
	defer func() {
		_ = cmd2.Process.Kill()
		_ = cmd2.Wait()
	}()
	if !transferHomeInUse("codex", primaryHome("codex")) {
		t.Fatal("expected release binary codex-x86_64-release to be detected")
	}
}

func TestRunStateAndRunTransferCLI(t *testing.T) {
	srcHome, _ := setupTestEnv(t)
	seedClaude(t, filepath.Join(srcHome, ".claude"), "u-cli", "cli@example.com", "tok-cli", "default_claude_max_5x")

	// Stub omarchy-agent-usage-update and omarchy-notification-send so CLI tests
	// never spawn host daemons or write outside the test dir.
	stubBin := t.TempDir()
	notifLog := filepath.Join(stubBin, "notifications.log")
	writeStub := func(name, body string) {
		p := filepath.Join(stubBin, name)
		if err := os.WriteFile(p, []byte("#!/bin/bash\n"+body+"\n"), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	writeStub("omarchy-agent-usage-update", "exit 0")
	writeStub("omarchy-i18n", "exit 1")
	writeStub("omarchy-agent-logo", "exit 1")
	writeStub("omarchy-notification-send", `printf '%s\n' "$*" >>`+notifLog)
	t.Setenv("PATH", stubBin+":"+os.Getenv("PATH"))

	capture := func(fn func() int, stdin string) (int, string, string) {
		origOut, origErr, origIn := os.Stdout, os.Stderr, os.Stdin
		rOut, wOut, _ := os.Pipe()
		rErr, wErr, _ := os.Pipe()
		rIn, wIn, _ := os.Pipe()
		_, _ = io.WriteString(wIn, stdin)
		_ = wIn.Close()
		os.Stdout, os.Stderr, os.Stdin = wOut, wErr, rIn
		code := fn()
		_ = wOut.Close()
		_ = wErr.Close()
		os.Stdout, os.Stderr, os.Stdin = origOut, origErr, origIn
		var outBuf, errBuf bytes.Buffer
		_, _ = io.Copy(&outBuf, rOut)
		_, _ = io.Copy(&errBuf, rErr)
		return code, outBuf.String(), errBuf.String()
	}

	code, out, errOut := capture(func() int { return RunState([]string{"registry", "claude"}) }, "")
	if code != 0 || !strings.Contains(out, `"email":"cli@example.com"`) {
		t.Fatalf("RunState registry failed: code=%d out=%s err=%s", code, out, errOut)
	}

	code, caps, _ := capture(func() int { return RunTransfer([]string{"capabilities"}) }, "")
	if code != 0 || !strings.Contains(caps, `"sourceNames":true`) {
		t.Fatalf("RunTransfer capabilities failed: code=%d out=%s", code, caps)
	}

	code, exported, errOut := capture(func() int { return RunTransfer([]string{"export", "claude"}) }, "")
	if code != 0 {
		t.Fatalf("RunTransfer export failed: code=%d err=%s", code, errOut)
	}

	// Import into fresh destination via RunTransfer.
	setupTestEnv(t)
	code, importOut, _ := capture(func() int { return RunTransfer([]string{"import"}) }, exported)
	if code != 0 || !strings.Contains(importOut, "Claude: copied Main (cli@example.com)") {
		t.Fatalf("RunTransfer import failed: code=%d out=%s", code, importOut)
	}

	// End-to-end RunState alert notifies with switch action when active crosses threshold.
	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
	if _, err := registerAccount("claude", "Work", pending); err != nil {
		t.Fatal(err)
	}
	future := time.Now().UTC().Add(2 * time.Hour).Format(time.RFC3339)
	writeJSONTest(t, usageRecordPath("claude"), map[string]any{
		"accounts": []map[string]any{
			{"id": "main", "limits": []map[string]any{{"label": "5h", "percent": 0.97, "resetsAt": future}}},
			{"id": "work", "limits": []map[string]any{{"label": "5h", "percent": 0.12, "resetsAt": future}}},
		},
	})
	if code, _, errOut := capture(func() int { return RunState([]string{"alert", "claude"}) }, ""); code != 0 {
		t.Fatalf("RunState alert failed: code=%d err=%s", code, errOut)
	}
	notifs, err := os.ReadFile(notifLog)
	if err != nil || !strings.Contains(string(notifs), "Main is at 97% of a Claude limit") || !strings.Contains(string(notifs), "omarchy-agent-account-use claude work") {
		t.Fatalf("unexpected alert notification: %q err=%v", string(notifs), err)
	}
}

func TestGrokIssuerOrderPreservedInIdentityAndTransfer(t *testing.T) {
	srcHome, _ := setupTestEnv(t)
	grokDir := filepath.Join(srcHome, ".grok")
	if err := os.MkdirAll(grokDir, 0o700); err != nil {
		t.Fatal(err)
	}
	// Non-alphabetical issuer order: "z-first" appears before "a-second",
	// preceded by a non-object metadata field that must be skipped.
	authRaw := `{
  "_meta": "ignore-non-object",
  "https://z-first.x.ai::client": {
    "key": "secret-z",
    "user_id": "user-z",
    "email": "z@example.com"
  },
  "https://a-second.x.ai::client": {
    "key": "secret-a",
    "user_id": "user-a",
    "email": "a@example.com"
  }
}`
	if err := os.WriteFile(filepath.Join(grokDir, "auth.json"), []byte(authRaw), 0o600); err != nil {
		t.Fatal(err)
	}

	got := identity("grok", grokDir)
	if got.AccountID != "user-z" || got.Email != "z@example.com" {
		t.Fatalf("expected first issuer in file order (user-z), got %+v", got)
	}

	payload, err := exportAccounts([]string{"grok"})
	if err != nil {
		t.Fatalf("exportAccounts(grok): %v", err)
	}
	encoded, err := marshalCompact(payload)
	if err != nil {
		t.Fatal(err)
	}
	zIdx := strings.Index(string(encoded), "https://z-first.x.ai::client")
	aIdx := strings.Index(string(encoded), "https://a-second.x.ai::client")
	if zIdx < 0 || aIdx < 0 || zIdx >= aIdx {
		t.Fatalf("exported transfer did not preserve Grok issuer key order: %s", encoded)
	}

	parsed, err := parseAndValidateTransfer(encoded)
	if err != nil {
		t.Fatalf("parseAndValidateTransfer: %v", err)
	}

	dstHome, _ := setupTestEnv(t)
	if _, err := importProvider("grok", parsed["grok"], false); err != nil {
		t.Fatalf("importProvider(grok): %v", err)
	}
	dstAuthBytes, err := os.ReadFile(filepath.Join(dstHome, ".grok", "auth.json"))
	if err != nil {
		t.Fatal(err)
	}
	dstZ := strings.Index(string(dstAuthBytes), "https://z-first.x.ai::client")
	dstA := strings.Index(string(dstAuthBytes), "https://a-second.x.ai::client")
	if dstZ < 0 || dstA < 0 || dstZ >= dstA {
		t.Fatalf("imported Grok auth.json did not preserve issuer key order: %s", dstAuthBytes)
	}
	dstID := identity("grok", primaryHome("grok"))
	if dstID.AccountID != "user-z" || dstID.Email != "z@example.com" {
		t.Fatalf("expected destination Grok identity user-z, got %+v", dstID)
	}
}

func TestStrictJSONRejectsTrailingGarbage(t *testing.T) {
	home, _ := setupTestEnv(t)
	badTrailing := filepath.Join(home, "bad-trailing.json")
	badExtraObj := filepath.Join(home, "bad-extra.json")
	goodWS := filepath.Join(home, "good-ws.json")
	_ = os.WriteFile(badTrailing, []byte(`{"a":1}garbage`), 0o600)
	_ = os.WriteFile(badExtraObj, []byte(`{"a":1}{"b":2}`), 0o600)
	_ = os.WriteFile(goodWS, []byte("{\"z\":1,\"a\":2}  \n"), 0o600)

	if m := readJSONMap(badTrailing); m != nil {
		t.Fatalf("readJSONMap accepted trailing garbage: %v", m)
	}
	if m := readJSONMap(badExtraObj); m != nil {
		t.Fatalf("readJSONMap accepted extra JSON object: %v", m)
	}
	if m := readJSONMap(goodWS); m == nil || len(m) != 2 {
		t.Fatalf("readJSONMap rejected valid JSON with trailing whitespace: %v", m)
	}
	if entries := readOrderedJSONObject(badTrailing); entries != nil {
		t.Fatalf("readOrderedJSONObject accepted trailing garbage: %v", entries)
	}
	if entries := readOrderedJSONObject(badExtraObj); entries != nil {
		t.Fatalf("readOrderedJSONObject accepted extra JSON object: %v", entries)
	}
	entries := readOrderedJSONObject(goodWS)
	if len(entries) != 2 || entries[0].key != "z" || entries[1].key != "a" {
		t.Fatalf("readOrderedJSONObject did not preserve order: %+v", entries)
	}
}

func TestAccountJSONKeepsEmptyIdentityFieldsAndNullableSeated(t *testing.T) {
	home, _ := setupTestEnv(t)
	// Signed-in Codex and Grok have empty org; unsigned-in Claude and agy have all empty identity fields.
	seedCodex(t, filepath.Join(home, ".codex"), "c-id", "c@example.com", "plus")
	seedGrok(t, filepath.Join(home, ".grok"), "g-id", "g@example.com", "")

	for _, p := range providerOrder {
		reg := loadRegistry(p)
		if err := saveRegistry(p, reg); err != nil {
			t.Fatalf("saveRegistry(%s): %v", p, err)
		}
		raw, err := os.ReadFile(registryPath(p))
		if err != nil {
			t.Fatal(err)
		}
		var doc map[string]any
		if err := json.Unmarshal(raw, &doc); err != nil {
			t.Fatal(err)
		}
		_, hasSeated := doc["seated"]
		if hasSeated != providers[p].Seated {
			t.Fatalf("%s: seated presence=%v want %v", p, hasSeated, providers[p].Seated)
		}
		accs, ok := doc["accounts"].([]any)
		if !ok || len(accs) == 0 {
			t.Fatalf("%s: missing accounts array", p)
		}
		acc := accs[0].(map[string]any)
		for _, field := range []string{"accountId", "email", "org", "plan"} {
			if _, ok := acc[field]; !ok {
				t.Errorf("%s: registry account JSON dropped empty field %q: %s", p, field, raw)
			}
		}
	}

	// Empty-string seated pointer still serializes `"seated":""`.
	empty := emptyRegistry("claude")
	b, err := json.Marshal(empty)
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(string(b), `"seated":""`) {
		t.Fatalf("expected empty seated string to be serialized, got %s", b)
	}
}

func TestCredentialUnlinkErrorsPropagated(t *testing.T) {
	home, _ := setupTestEnv(t)

	// Helper: make a non-empty directory at path so os.Remove always fails with ENOTEMPTY/EISDIR.
	makeUnremovable := func(p string) {
		if err := os.MkdirAll(filepath.Join(p, "child"), 0o700); err != nil {
			t.Fatal(err)
		}
	}

	// 1. agyClear & dropCopy("agy", ...) propagate non-ENOENT error.
	agyStore := filepath.Join(home, "agy-store")
	makeUnremovable(filepath.Join(agyStore, agyTokens[1]))
	if err := agyClear(agyStore); err == nil {
		t.Fatal("expected agyClear to propagate non-ENOENT unlink error")
	}
	if err := dropCopy("agy", agyStore); err == nil {
		t.Fatal("expected dropCopy(agy) to propagate non-ENOENT unlink error")
	}
	// Missing files are ignored cleanly.
	if err := dropCopy("agy", filepath.Join(home, "empty-agy")); err != nil {
		t.Fatalf("expected dropCopy on missing files to succeed, got %v", err)
	}

	// 2. forgetLogin propagates non-ENOENT error for codex and claude.
	makeUnremovable(filepath.Join(primaryHome("codex"), "auth.json"))
	if err := forgetLogin("codex", primaryHome("codex")); err == nil {
		t.Fatal("expected forgetLogin(codex) to propagate non-ENOENT unlink error")
	}
	claudeDir := primaryHome("claude")
	makeUnremovable(filepath.Join(claudeDir, ".credentials.json"))
	if err := forgetLogin("claude", claudeDir); err == nil {
		t.Fatal("expected forgetLogin(claude) to propagate non-ENOENT unlink error")
	}
	_ = os.RemoveAll(filepath.Join(claudeDir, ".credentials.json"))

	// 3. promoteAccount propagates non-ENOENT error when removing stale primary login file.
	grokPrimary := primaryHome("grok")
	if err := os.MkdirAll(grokPrimary, 0o700); err != nil {
		t.Fatal(err)
	}
	grokSide := filepath.Join(accountsRoot(), "grok", "side")
	if err := os.MkdirAll(grokSide, 0o700); err != nil {
		t.Fatal(err)
	}
	// Side has auth.json, no settings_cache.json; primary has unremovable settings_cache.json.
	writeJSONTest(t, filepath.Join(grokSide, "auth.json"), map[string]any{
		"https://auth.x.ai::client": map[string]any{"user_id": "u-side", "email": "side@example.com"},
	})
	makeUnremovable(filepath.Join(grokPrimary, "settings_cache.json"))
	grokReg := &Registry{
		Active: "main",
		Accounts: []*Account{
			{ID: "main", Label: "Main", Primary: true},
			{ID: "side", Label: "Side", Home: grokSide},
		},
	}
	if _, err := promoteAccount("grok", grokReg, grokReg.Accounts[0], grokReg.Accounts[1]); err == nil {
		t.Fatal("expected promoteAccount(grok) to propagate non-ENOENT unlink error")
	}

	// 4. settle propagates non-ENOENT dropCopy error (via read-only store directory).
	if os.Geteuid() != 0 {
		setupTestEnv(t)
		seedClaude(t, primaryHome("claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_20x")
		pending, err := beginLogin("claude", "Work", 0)
		if err != nil {
			t.Fatal(err)
		}
		seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
		if _, err := registerAccount("claude", "Work", pending); err != nil {
			t.Fatal(err)
		}
		workHome := filepath.Join(accountsRoot(), "claude", "work")
		workCred, _ := os.ReadFile(filepath.Join(workHome, ".credentials.json"))
		if err := os.WriteFile(filepath.Join(primaryHome("claude"), ".credentials.json"), workCred, 0o600); err != nil {
			t.Fatal(err)
		}
		if err := os.Chmod(workHome, 0o500); err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() { _ = os.Chmod(workHome, 0o700) })

		reg := loadRegistry("claude")
		if err := settle("claude", reg); err == nil {
			t.Fatal("expected settle to propagate non-ENOENT unlink error from dropCopy")
		}
		_ = os.Chmod(workHome, 0o700)

		// 5. seat propagates non-ENOENT dropCopy error after saveRegistry succeeds.
		setupTestEnv(t)
		seedClaude(t, primaryHome("claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_20x")
		pending2, err := beginLogin("claude", "Work", 0)
		if err != nil {
			t.Fatal(err)
		}
		seedClaude(t, pending2, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
		if _, err := registerAccount("claude", "Work", pending2); err != nil {
			t.Fatal(err)
		}
		workHome2 := filepath.Join(accountsRoot(), "claude", "work")
		origSave := saveRegistryFunc
		saveRegistryFunc = func(provider string, reg *Registry) error {
			if err := saveRegistryImpl(provider, reg); err != nil {
				return err
			}
			// Make source read-only right before dropCopy unlinks .credentials.json.
			return os.Chmod(workHome2, 0o500)
		}
		t.Cleanup(func() {
			saveRegistryFunc = origSave
			_ = os.Chmod(workHome2, 0o700)
		})
		reg2 := loadRegistry("claude")
		_, err = seat("claude", reg2, findAccount(reg2, "work"))
		saveRegistryFunc = origSave
		_ = os.Chmod(workHome2, 0o700)
		if err == nil {
			t.Fatal("expected seat to propagate non-ENOENT unlink error from dropCopy")
		}
	}
}

func TestTransferRollbackPreservesFailedBackups(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("chmod 0500 permission test requires non-root")
	}
	// Export a Codex account from source.
	srcHome, _ := setupTestEnv(t)
	seedCodex(t, filepath.Join(srcHome, ".codex"), "c-1", "one@example.com", "pro")
	payload, err := exportAccounts([]string{"codex"})
	if err != nil {
		t.Fatal(err)
	}
	encoded, err := marshalCompact(payload)
	if err != nil {
		t.Fatal(err)
	}
	parsed, err := parseAndValidateTransfer(encoded)
	if err != nil {
		t.Fatal(err)
	}

	// Destination already has c-1 with an existing token that will be backed up during --replace.
	dstHome, _ := setupTestEnv(t)
	dstCodexDir := filepath.Join(dstHome, ".codex")
	seedCodex(t, dstCodexDir, "c-1", "one@example.com", "plus")
	// Overwrite access_token so we can recognize the original backup contents.
	origAuth := readJSONMap(filepath.Join(dstCodexDir, "auth.json"))
	origAuth["tokens"].(map[string]any)["access_token"] = "ORIGINAL-DST-TOKEN"
	writeJSONTest(t, filepath.Join(dstCodexDir, "auth.json"), origAuth)

	origSave := saveRegistryFunc
	saveRegistryFunc = func(provider string, reg *Registry) error {
		// Make ~/.codex read-only right before rollback so restoring backup -> auth.json fails.
		_ = os.Chmod(dstCodexDir, 0o500)
		return errors.New("disk full")
	}
	t.Cleanup(func() {
		saveRegistryFunc = origSave
		_ = os.Chmod(dstCodexDir, 0o700)
	})

	_, err = importProvider("codex", parsed["codex"], true)
	saveRegistryFunc = origSave
	_ = os.Chmod(dstCodexDir, 0o700)

	if err == nil {
		t.Fatal("expected importProvider to fail")
	}
	errMsg := err.Error()
	if !strings.Contains(errMsg, "disk full") || !strings.Contains(errMsg, "preserved backup") {
		t.Fatalf("expected aggregated error mentioning save failure and preserved backup, got: %v", err)
	}

	// Verify backup directory was preserved on disk and contains the original token.
	backups, err := filepath.Glob(filepath.Join(dstCodexDir, ".account-copy-backup-*"))
	if err != nil || len(backups) != 1 {
		t.Fatalf("expected 1 preserved backup dir in %s, got %v err=%v", dstCodexDir, backups, err)
	}
	if !strings.Contains(errMsg, backups[0]) {
		t.Fatalf("expected error to name preserved backup path %q, got: %v", backups[0], err)
	}
	backupRaw, err := os.ReadFile(filepath.Join(backups[0], "original"))
	if err != nil || !strings.Contains(string(backupRaw), "ORIGINAL-DST-TOKEN") {
		t.Fatalf("preserved backup missing original token: %q err=%v", string(backupRaw), err)
	}
}

func TestAcquireLockDirsStaleUnremovableHonorsDeadline(t *testing.T) {
	home, _ := setupTestEnv(t)
	lockPath := filepath.Join(home, "stale.lock")
	if err := os.MkdirAll(filepath.Join(lockPath, "nonempty"), 0o755); err != nil {
		t.Fatal(err)
	}
	old := time.Now().Add(-5 * time.Minute)
	if err := os.Chtimes(lockPath, old, old); err != nil {
		t.Fatal(err)
	}

	wait := 120 * time.Millisecond
	start := time.Now()
	_, err := acquireLockDirs([]lockSpec{{path: lockPath, stale: time.Second}}, wait)
	elapsed := time.Since(start)

	var accErr *AccountError
	if !errors.As(err, &accErr) {
		t.Fatalf("expected AccountError on unremovable stale lock, got %v", err)
	}
	if elapsed < 100*time.Millisecond || elapsed > 2*time.Second {
		t.Fatalf("expected acquireLockDirs to honor deadline (~%v) without spinning or hanging, elapsed=%v", wait, elapsed)
	}
}

func TestDisappearingLoginDoesNotPanic(t *testing.T) {
	home, _ := setupTestEnv(t)
	if err := putSeated("claude", home, nil); err == nil {
		t.Fatal("expected putSeated(claude, nil) to return error")
	}
	if err := putSeated("agy", home, nil); err == nil {
		t.Fatal("expected putSeated(agy, nil) to return error")
	}

	// Race in seat(): credentials vanish between hasLogin and takeLogin under lock.
	// Hold the final lock in claudeLocks() and wait until seat() acquires the first
	// lock (proving it passed hasLogin and is blocked in acquireLockDirs) before
	// removing credentials and releasing the final lock.
	waitLockAndDrop := func(firstLock, blockingLock, credPath string) <-chan bool {
		done := make(chan bool, 1)
		go func() {
			deadline := time.Now().Add(5 * time.Second)
			for !pathExists(firstLock) {
				if time.Now().After(deadline) {
					_ = os.Remove(blockingLock)
					done <- false
					return
				}
				time.Sleep(5 * time.Millisecond)
			}
			_ = os.Remove(credPath)
			_ = os.Remove(blockingLock)
			done <- true
		}()
		return done
	}

	seedClaude(t, filepath.Join(home, ".claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_20x")
	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
	if _, err := registerAccount("claude", "Work", pending); err != nil {
		t.Fatal(err)
	}

	workHome := filepath.Join(accountsRoot(), "claude", "work")
	firstLock := filepath.Join(primaryHome("claude"), ".oauth_refresh.lock")
	accountLock := claudeAccountFile(primaryHome("claude")) + ".lock"
	if err := os.Mkdir(accountLock, 0o755); err != nil {
		t.Fatal(err)
	}
	seatDone := waitLockAndDrop(firstLock, accountLock, filepath.Join(workHome, ".credentials.json"))

	reg := loadRegistry("claude")
	work := findAccount(reg, "work")
	holders, err := seat("claude", reg, work)
	if !<-seatDone {
		t.Fatal("seat() did not reach lock wait before timeout")
	}
	if err != nil {
		t.Fatalf("expected seat to return nil when source login vanishes under lock, got %v", err)
	}
	if len(holders) != 0 || reg.seatedID() != "main" {
		t.Fatalf("expected seat to leave main seated with no holders, got seated=%q holders=%v", reg.seatedID(), holders)
	}
	if identity("claude", primaryHome("claude")).AccountID != "u-main" {
		t.Fatal("primary login was clobbered when source login vanished")
	}
	if pathExists(filepath.Join(accountsRoot(), "claude", ".primary", ".credentials.json")) {
		t.Fatal("primary login should not be parked when source login vanished under lock")
	}

	// Race in reloginAccount(): pending credentials vanish between hasLogin and takeLogin under lock.
	rePending, err := beginLogin("claude", "", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, rePending, "u-main", "main@example.com", "tok-new", "default_claude_max_20x")
	if err := os.Mkdir(accountLock, 0o755); err != nil {
		t.Fatal(err)
	}
	reloginDone := waitLockAndDrop(firstLock, accountLock, filepath.Join(rePending, ".credentials.json"))
	if _, err := reloginAccount("claude", "main", rePending); err == nil {
		t.Fatal("expected reloginAccount to fail when pending credentials vanish under lock")
	}
	if !<-reloginDone {
		t.Fatal("reloginAccount() did not reach lock wait before timeout")
	}
	if oauth := claudeOAuth(primaryHome("claude")); oauth["accessToken"] != "tok-main" {
		t.Fatalf("primary token was modified despite vanished relogin credentials: %v", oauth)
	}
	// setThreshold refuses out-of-range values instead of clamping.
	for _, bad := range []string{"-5", "0", "49", "101", "150", "abc"} {
		if err := setThreshold("claude", bad); err == nil {
			t.Fatalf("expected setThreshold(%q) to fail", bad)
		}
	}
	if err := setThreshold("claude", "85"); err != nil {
		t.Fatalf("expected setThreshold(85) to succeed: %v", err)
	}
	if got := loadRegistry("claude").Threshold; got != 85 {
		t.Fatalf("expected threshold 85, got %d", got)
	}
	if err := setThreshold("claude", "150"); err == nil {
		t.Fatal("expected out-of-range setThreshold(150) to fail")
	}
	if got := loadRegistry("claude").Threshold; got != 85 {
		t.Fatalf("failed setThreshold should keep previous threshold 85, got %d", got)
	}
}

func TestAlertSettleErrorPropagatesAndFollowAccountErrorCaught(t *testing.T) {
	home, _ := setupTestEnv(t)
	stubBin := t.TempDir()
	notifLog := filepath.Join(stubBin, "notifications.log")
	writeStub := func(name, body string) {
		p := filepath.Join(stubBin, name)
		if err := os.WriteFile(p, []byte("#!/bin/bash\n"+body+"\n"), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	writeStub("omarchy-i18n", "exit 1")
	writeStub("omarchy-agent-logo", "exit 1")
	writeStub("omarchy-notification-send", `printf '%s\n' "$*" >>`+notifLog)
	t.Setenv("PATH", stubBin+":"+os.Getenv("PATH"))

	seedClaude(t, filepath.Join(home, ".claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_20x")
	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
	if _, err := registerAccount("claude", "Work", pending); err != nil {
		t.Fatal(err)
	}

	now := time.Date(2026, 6, 1, 12, 0, 0, 0, time.UTC)
	future := now.Add(2 * time.Hour).Format(time.RFC3339)
	writeJSONTest(t, usageRecordPath("claude"), map[string]any{
		"accounts": []map[string]any{
			{"id": "main", "limits": []map[string]any{{"label": "5h", "percent": 0.97, "resetsAt": future}}},
			{"id": "work", "limits": []map[string]any{{"label": "5h", "percent": 0.12, "resetsAt": future}}},
		},
	})

	// Part 1: settle failure (corrupt primary .claude.json during duplicate-copy settle) MUST propagate.
	workHome := filepath.Join(accountsRoot(), "claude", "work")
	workCred, _ := os.ReadFile(filepath.Join(workHome, ".credentials.json"))
	mainCred, _ := os.ReadFile(filepath.Join(primaryHome("claude"), ".credentials.json"))
	if err := os.WriteFile(filepath.Join(primaryHome("claude"), ".credentials.json"), workCred, 0o600); err != nil {
		t.Fatal(err)
	}
	origClaudeJSON, _ := os.ReadFile(claudeAccountFile(primaryHome("claude")))
	if err := os.WriteFile(claudeAccountFile(primaryHome("claude")), []byte("{not valid json"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := runAlert("claude", now); err == nil {
		t.Fatal("expected runAlert to propagate settle error")
	}
	if reg := loadRegistry("claude"); reg.Alert != "" {
		t.Fatalf("expected alert not saved when settle fails, got %q", reg.Alert)
	}

	// Part 2: restore primary credentials (so settle is a no-op), switch active to work while main stays seated,
	// keep primary .claude.json corrupt so follow() hits *AccountError. runAlert must catch AccountError and continue.
	if err := os.WriteFile(filepath.Join(primaryHome("claude"), ".credentials.json"), mainCred, 0o600); err != nil {
		t.Fatal(err)
	}
	reg := loadRegistry("claude")
	reg.Active = "work"
	reg.setSeated("main")
	if err := saveRegistry("claude", reg); err != nil {
		t.Fatal(err)
	}
	// Make work over threshold and main under threshold so alert fires once follow's AccountError is caught.
	writeJSONTest(t, usageRecordPath("claude"), map[string]any{
		"accounts": []map[string]any{
			{"id": "main", "limits": []map[string]any{{"label": "5h", "percent": 0.10, "resetsAt": future}}},
			{"id": "work", "limits": []map[string]any{{"label": "5h", "percent": 0.98, "resetsAt": future}}},
		},
	})
	if err := runAlert("claude", now); err != nil {
		t.Fatalf("expected runAlert to catch follow AccountError and succeed, got %v", err)
	}
	if got := loadRegistry("claude"); got.Alert != "notify:work:main" {
		t.Fatalf("expected alert evaluated after follow AccountError, got alert=%q", got.Alert)
	}
	_ = os.WriteFile(claudeAccountFile(primaryHome("claude")), origClaudeJSON, 0o600)
}

func TestFallbackPythonReceiverCompatibility(t *testing.T) {
	if _, err := exec.LookPath("python3"); err != nil {
		t.Skip("python3 not available")
	}
	// Build a Go export bundle with claude, codex, and multi-issuer grok.
	srcHome, _ := setupTestEnv(t)
	seedClaude(t, filepath.Join(srcHome, ".claude"), "u-claude", "claude@example.com", "tok-c", "default_claude_max_20x")
	seedCodex(t, filepath.Join(srcHome, ".codex"), "u-codex", "codex@example.com", "pro")
	grokDir := filepath.Join(srcHome, ".grok")
	if err := os.MkdirAll(grokDir, 0o700); err != nil {
		t.Fatal(err)
	}
	grokAuth := `{"https://z-first.x.ai::client":{"key":"kz","user_id":"u-grok-z","email":"z@example.com"},"https://a-second.x.ai::client":{"key":"ka","user_id":"u-grok-a","email":"a@example.com"}}`
	if err := os.WriteFile(filepath.Join(grokDir, "auth.json"), []byte(grokAuth), 0o600); err != nil {
		t.Fatal(err)
	}

	payload, err := exportAccounts([]string{"claude", "codex", "grok"})
	if err != nil {
		t.Fatal(err)
	}
	bundle, err := marshalCompact(map[string]any{
		"version":  1,
		"backend":  fallbackBackendPy,
		"receiver": fallbackReceiverPy,
		"accounts": payload,
	})
	if err != nil {
		t.Fatal(err)
	}

	// Execute receiverBootstrap in an isolated destination with no installed transfer binary.
	dstHome, dstState := setupTestEnv(t)
	stubBin := t.TempDir()
	if err := os.WriteFile(filepath.Join(stubBin, "omarchy-agent-usage-update"), []byte("#!/bin/sh\nexit 0\n"), 0o755); err != nil {
		t.Fatal(err)
	}
	pyBin, err := exec.LookPath("python3")
	if err != nil {
		t.Skip("python3 not available")
	}
	cmd := exec.Command(pyBin, "-I", "-c", receiverBootstrap)
	cmd.Stdin = bytes.NewReader(bundle)
	cmd.Env = []string{
		"HOME=" + dstHome,
		"XDG_STATE_HOME=" + dstState,
		"XDG_CONFIG_HOME=" + filepath.Join(filepath.Dir(dstHome), "config"),
		"PATH=" + stubBin,
	}
	out, err := cmd.CombinedOutput()
	if err != nil {
		t.Fatalf("fallback Python receiver failed: %v\noutput:\n%s", err, string(out))
	}
	for _, want := range []string{"Claude: copied Main (claude@example.com)", "Codex: copied Main (codex@example.com)", "Grok: copied Main (z@example.com)"} {
		if !strings.Contains(string(out), want) {
			t.Fatalf("expected %q in fallback receiver output, got:\n%s", want, string(out))
		}
	}
	dstGrokAuth, err := os.ReadFile(filepath.Join(dstHome, ".grok", "auth.json"))
	if err != nil {
		t.Fatal(err)
	}
	if strings.Index(string(dstGrokAuth), "z-first") >= strings.Index(string(dstGrokAuth), "a-second") {
		t.Fatalf("fallback receiver did not preserve Grok issuer order: %s", dstGrokAuth)
	}

	// Verify fallback_backend.py settle() recovers an interrupted move seeded under
	// dstHome/dstState and acquires & releases dstHome/.claude.json.lock (including stale lock takeover).
	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_5x")
	if _, err := registerAccount("claude", "Work", pending); err != nil {
		t.Fatal(err)
	}
	dstClaudeHome := filepath.Join(dstHome, ".claude")
	dstAccountsRoot := filepath.Join(dstState, "omarchy", "agents", "accounts")
	workHome := filepath.Join(dstAccountsRoot, "claude", "work")
	workCredPath := filepath.Join(workHome, ".credentials.json")
	workCred, err := os.ReadFile(workCredPath)
	if err != nil {
		t.Fatalf("expected work credentials under dstState: %v", err)
	}
	if got := identity("claude", dstClaudeHome); got.AccountID != "u-claude" {
		t.Fatalf("expected primary under dstHome to start on u-claude, got %+v", got)
	}
	if reg := loadRegistry("claude"); reg.seatedID() != "main" {
		t.Fatalf("expected registry under dstState to start seated on main, got %q", reg.seatedID())
	}
	// Simulate an interrupted move: work's credentials were copied to dstHome/.claude
	// before ~/.claude.json, seated registry, and duplicate store copy were updated.
	if err := os.WriteFile(filepath.Join(dstClaudeHome, ".credentials.json"), workCred, 0o600); err != nil {
		t.Fatal(err)
	}
	profileLock := filepath.Join(dstHome, ".claude.json.lock")
	if err := os.Mkdir(profileLock, 0o755); err != nil {
		t.Fatal(err)
	}
	old := time.Now().Add(-2 * time.Minute)
	if err := os.Chtimes(profileLock, old, old); err != nil {
		t.Fatal(err)
	}

	pyCheck := `import sys, types
m = types.ModuleType("fb")
exec(compile(sys.stdin.read(), "<fb>", "exec"), m.__dict__)
with m.Locked("claude") as reg:
  m.settle("claude", reg)
`
	cmd2 := exec.Command("python3", "-I", "-c", pyCheck)
	cmd2.Stdin = strings.NewReader(fallbackBackendPy)
	cmd2.Env = []string{
		"HOME=" + dstHome,
		"XDG_STATE_HOME=" + dstState,
		"PATH=" + stubBin + ":/usr/bin:/bin",
	}
	if out2, err := cmd2.CombinedOutput(); err != nil {
		t.Fatalf("fallback_backend settle failed: %v\noutput:\n%s", err, string(out2))
	}
	if pathExists(profileLock) {
		t.Fatal("fallback_backend settle did not take over and release stale ~/.claude.json.lock")
	}
	if got := identity("claude", dstClaudeHome); got.AccountID != "u-work" {
		t.Fatalf("fallback_backend settle did not restore work profile under dstHome, got %+v", got)
	}
	if reg := loadRegistry("claude"); reg.seatedID() != "work" {
		t.Fatalf("fallback_backend settle did not seat work, got %q", reg.seatedID())
	}
	if pathExists(workCredPath) {
		t.Fatal("fallback_backend settle did not drop duplicate work credentials copy after recovery")
	}
}

func TestPreservedRollbackBackupSurvivesSubsequentImport(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("chmod 0500 does not block root")
	}
	// Export a codex account from a source environment.
	srcHome, _ := setupTestEnv(t)
	seedCodex(t, filepath.Join(srcHome, ".codex"), "c-1", "one@example.com", "plus")
	payload, err := exportAccounts([]string{"codex"})
	if err != nil {
		t.Fatal(err)
	}
	encoded, err := marshalCompact(payload)
	if err != nil {
		t.Fatal(err)
	}
	parsed, err := parseAndValidateTransfer(encoded)
	if err != nil {
		t.Fatal(err)
	}

	dstHome, _ := setupTestEnv(t)
	dstCodexDir := filepath.Join(dstHome, ".codex")
	seedCodex(t, dstCodexDir, "c-1", "one@example.com", "plus")
	origAuth := readJSONMap(filepath.Join(dstCodexDir, "auth.json"))
	origAuth["tokens"].(map[string]any)["access_token"] = "ORIGINAL-RECOVERY-TOKEN"
	writeJSONTest(t, filepath.Join(dstCodexDir, "auth.json"), origAuth)

	origSave := saveRegistryFunc
	saveRegistryFunc = func(provider string, reg *Registry) error {
		_ = os.Chmod(dstCodexDir, 0o500)
		return errors.New("disk full")
	}
	t.Cleanup(func() {
		saveRegistryFunc = origSave
		_ = os.Chmod(dstCodexDir, 0o700)
	})

	_, err = importProvider("codex", parsed["codex"], true)
	saveRegistryFunc = origSave
	if chmodErr := os.Chmod(dstCodexDir, 0o700); chmodErr != nil {
		t.Fatal(chmodErr)
	}
	if err == nil {
		t.Fatal("expected importProvider to fail")
	}

	backups, err := filepath.Glob(filepath.Join(dstCodexDir, ".account-copy-backup-*"))
	if err != nil || len(backups) != 1 {
		t.Fatalf("expected 1 preserved backup dir, got %v err=%v", backups, err)
	}
	preservedDir := backups[0]
	if !pathLexists(filepath.Join(preservedDir, preservedBackupMarker)) {
		t.Fatalf("expected %s marker in preserved backup %s", preservedBackupMarker, preservedDir)
	}
	if pathLexists(filepath.Join(preservedDir, "owner.json")) {
		t.Fatalf("expected owner.json to be detached from preserved backup %s", preservedDir)
	}

	// Also plant (a) a preserved backup that still has a dead-PID owner.json + PRESERVED marker,
	// and (b) a normal stale non-preserved staging dir with a dead PID.
	preservedWithOwner := filepath.Join(dstCodexDir, ".account-copy-backup-dead-preserved")
	if err := os.MkdirAll(preservedWithOwner, 0o700); err != nil {
		t.Fatal(err)
	}
	writeJSONTest(t, filepath.Join(preservedWithOwner, "owner.json"), map[string]any{"pid": 999999, "started": "stale-start"})
	if err := os.WriteFile(filepath.Join(preservedWithOwner, preservedBackupMarker), []byte("rollback failed\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	staleDir := filepath.Join(dstCodexDir, ".account-copy-backup-dead-stale")
	if err := os.MkdirAll(staleDir, 0o700); err != nil {
		t.Fatal(err)
	}
	writeJSONTest(t, filepath.Join(staleDir, "owner.json"), map[string]any{"pid": 999999, "started": "stale-start"})

	// Run a subsequent import (which invokes cleanupTransfers).
	if _, err := importProvider("codex", parsed["codex"], true); err != nil {
		t.Fatalf("subsequent importProvider failed: %v", err)
	}

	// Both preserved backups must survive; only the unpreserved stale staging dir is removed.
	raw, err := os.ReadFile(filepath.Join(preservedDir, "original"))
	if err != nil || !strings.Contains(string(raw), "ORIGINAL-RECOVERY-TOKEN") {
		t.Fatalf("preserved rollback backup destroyed or corrupted after subsequent import: %q err=%v", string(raw), err)
	}
	if !pathExists(preservedWithOwner) {
		t.Fatal("preserved backup with PRESERVED marker was deleted by cleanupTransfers")
	}
	if pathExists(staleDir) {
		t.Fatal("unpreserved stale staging dir should have been removed by cleanupTransfers")
	}
}

func TestRemoveSecondaryAccountPropagatesRemoveAllFailure(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("chmod 0500 does not block root")
	}
	home, _ := setupTestEnv(t)
	seedCodex(t, filepath.Join(home, ".codex"), "c-main", "main@example.com", "plus")

	pending, err := beginLogin("codex", "Side", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedCodex(t, pending, "c-side", "side@example.com", "pro")
	if _, err := registerAccount("codex", "Side", pending); err != nil {
		t.Fatal(err)
	}

	sideHome := filepath.Join(accountsRoot(), "codex", "side")
	sideAuth := filepath.Join(sideHome, "auth.json")
	if !pathExists(sideAuth) {
		t.Fatalf("expected %s to exist", sideAuth)
	}

	// Make secondary home read-only so os.RemoveAll(sideHome) fails with EACCES.
	if err := os.Chmod(sideHome, 0o500); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = os.Chmod(sideHome, 0o700)
		_ = os.Chmod(filepath.Join(accountsRoot(), "codex"), 0o700)
	})

	if _, err := removeAccount("codex", "side"); err == nil {
		t.Fatal("expected removeAccount to fail when os.RemoveAll(sideHome) fails")
	}
	if !pathExists(sideAuth) {
		t.Fatal("expected side auth.json to still exist after failed os.RemoveAll")
	}
	if findAccount(loadRegistry("codex"), "side") != nil {
		t.Fatal("expected side account to be removed from registry before cleanup os.RemoveAll runs")
	}
	if err := os.Chmod(sideHome, 0o700); err != nil {
		t.Fatal(err)
	}
	if err := os.RemoveAll(sideHome); err != nil {
		t.Fatal(err)
	}

	// Also verify primary removal propagates removeHome failure on the promoted account's old store.
	pending2, err := beginLogin("codex", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedCodex(t, pending2, "c-work", "work@example.com", "pro")
	if _, err := registerAccount("codex", "Work", pending2); err != nil {
		t.Fatal(err)
	}
	workHome := filepath.Join(accountsRoot(), "codex", "work")
	if err := os.Chmod(workHome, 0o500); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.Chmod(workHome, 0o700) })

	if _, err := removeAccount("codex", "main"); err == nil {
		t.Fatal("expected primary removeAccount to propagate removeHome failure")
	}
}

func TestRemoveSecondaryAccountPreservesHomeWhenSaveRegistryFails(t *testing.T) {
	home, _ := setupTestEnv(t)
	seedCodex(t, filepath.Join(home, ".codex"), "c-main", "main@example.com", "plus")

	pending, err := beginLogin("codex", "Side", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedCodex(t, pending, "c-side", "side@example.com", "pro")
	if _, err := registerAccount("codex", "Side", pending); err != nil {
		t.Fatal(err)
	}

	sideHome := filepath.Join(accountsRoot(), "codex", "side")
	sideAuth := filepath.Join(sideHome, "auth.json")

	origSave := saveRegistryFunc
	saveRegistryFunc = func(provider string, reg *Registry) error {
		return errors.New("disk full")
	}
	t.Cleanup(func() { saveRegistryFunc = origSave })

	if _, err := removeAccount("codex", "side"); err == nil {
		t.Fatal("expected removeAccount to fail when saveRegistry fails")
	}
	if !pathExists(sideAuth) {
		t.Fatal("expected non-primary home/login to be preserved when saveRegistry fails")
	}
	if findAccount(loadRegistry("codex"), "side") == nil {
		t.Fatal("expected side account to remain in registry when saveRegistry fails")
	}

	saveRegistryFunc = origSave
	if removed, err := removeAccount("codex", "side"); err != nil || removed == nil || removed.Last {
		t.Fatalf("expected retry removeAccount to succeed, got removed=%+v err=%v", removed, err)
	}
	if pathExists(sideHome) {
		t.Fatal("expected sideHome to be deleted once saveRegistry succeeds")
	}
}

func TestSettleNonComparableAccountUUIDDoesNotPanic(t *testing.T) {
	home, _ := setupTestEnv(t)
	seedClaude(t, filepath.Join(home, ".claude"), "u-main", "main@example.com", "tok-main", "default_claude_max_5x")

	pending, err := beginLogin("claude", "Work", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaude(t, pending, "u-work", "work@example.com", "tok-work", "default_claude_max_20x")
	if _, err := registerAccount("claude", "Work", pending); err != nil {
		t.Fatal(err)
	}

	workHome := filepath.Join(accountsRoot(), "claude", "work")
	workCred, err := os.ReadFile(filepath.Join(workHome, ".credentials.json"))
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(primaryHome("claude"), ".credentials.json"), workCred, 0o600); err != nil {
		t.Fatal(err)
	}

	// Write non-comparable JSON values (object and array) into accountUuid.
	writeJSONTest(t, claudeAccountFile(primaryHome("claude")), map[string]any{
		"oauthAccount": map[string]any{
			"accountUuid":  map[string]any{"nested": "live"},
			"emailAddress": "main@example.com",
		},
	})
	writeJSONTest(t, claudeAccountFile(workHome), map[string]any{
		"oauthAccount": map[string]any{
			"accountUuid":  []any{"stored", "array"},
			"emailAddress": "work@example.com",
		},
	})

	reg := loadRegistry("claude")
	if err := settle("claude", reg); err != nil {
		t.Fatalf("settle with non-comparable accountUuid failed: %v", err)
	}
	live := readJSONMap(claudeAccountFile(primaryHome("claude")))
	oauthObj, _ := live["oauthAccount"].(map[string]any)
	arr, ok := oauthObj["accountUuid"].([]any)
	if !ok || len(arr) != 2 || arr[0] != "stored" {
		t.Fatalf("expected settle to sync stored oauthAccount when non-comparable UUIDs differ, got %#v", oauthObj)
	}

	// Re-seed duplicate copy with equal slice UUIDs to confirm equal non-comparable values also do not panic.
	if err := os.WriteFile(filepath.Join(workHome, ".credentials.json"), workCred, 0o600); err != nil {
		t.Fatal(err)
	}
	if err := settle("claude", reg); err != nil {
		t.Fatalf("settle with equal non-comparable accountUuid failed: %v", err)
	}
}

func TestCleanupTransfersUsesLiteralParent(t *testing.T) {
	root := t.TempDir()
	parent := filepath.Join(root, "state[1]")
	sibling := filepath.Join(root, "state1")
	const stage = ".account-copy-stale"
	for _, dir := range []string{parent, sibling} {
		writeJSONTest(t, filepath.Join(dir, stage, "owner.json"), map[string]any{"pid": 999999, "started": "stale-start"})
	}

	cleanupTransfers(parent)
	if pathExists(filepath.Join(parent, stage)) {
		t.Error("stale transfer left in the selected directory")
	}
	if !pathExists(filepath.Join(sibling, stage)) {
		t.Error("removed a transfer from another directory")
	}
}
