package usage

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"sync"
	"sync/atomic"
	"syscall"
	"testing"
	"time"
)

// 1. Grok auth.json preserves JSON issuer object key order (not alphabetical).
func TestGrokLoginPreservesJSONOrder(t *testing.T) {
	home := setupIsolatedHome(t)
	grokDir := filepath.Join(home, ".grok")
	if err := os.MkdirAll(grokDir, 0o755); err != nil {
		t.Fatal(err)
	}
	raw := `{"non_obj":"skip-me","zzz.issuer.first":{"key":"tok-first","email":"first@x.ai","user_id":"u-first"},"aaa.issuer.second":{"key":"tok-second","email":"second@x.ai","user_id":"u-second"}}`
	if err := os.WriteFile(filepath.Join(grokDir, "auth.json"), []byte(raw), 0o600); err != nil {
		t.Fatal(err)
	}
	got := grokLogin(grokDir)
	if Str(got["key"]) != "tok-first" || Str(got["email"]) != "first@x.ai" {
		t.Fatalf("grokLogin selected %v, want zzz.issuer.first (file order)", got)
	}
	if ck := grokCacheKey(grokDir, "fallback"); ck != "u-first" {
		t.Fatalf("grokCacheKey = %q, want u-first", ck)
	}
}

// 2. Codex RPC timeout, chatty stderr, and non-exiting subprocess under -race.
func TestCodexRPCTimeoutAndStderrBoundedUnderRace(t *testing.T) {
	home := setupIsolatedHome(t)
	codexHome := filepath.Join(home, ".codex")
	if err := os.MkdirAll(codexHome, 0o755); err != nil {
		t.Fatal(err)
	}
	// Auth file so hasCodexCredentials succeeds and it's not an API key login.
	_ = WriteJSON(filepath.Join(codexHome, "auth.json"), map[string]any{"auth_mode": "chatgpt"})

	binDir := filepath.Join(home, "bin")
	if err := os.MkdirAll(binDir, 0o755); err != nil {
		t.Fatal(err)
	}
	// Fake codex binary that spams stderr (>32KiB) and exits with an error
	// after initialize, plus a second test where it ignores EOF and hangs.
	fakeCodex := filepath.Join(binDir, "codex")
	scriptExit := `#!/bin/sh
# Spam >32KiB to stderr and exit before answering initialize.
i=0
while [ "$i" -lt 400 ]; do
  printf 'stderr-noise-line-%04d-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx\n' "$i" >&2
  i=$((i+1))
done
printf 'dns error: failed to lookup address\n' >&2
exit 1
`
	if err := os.WriteFile(fakeCodex, []byte(scriptExit), 0o755); err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", binDir+string(os.PathListSeparator)+os.Getenv("PATH"))

	// Test chatty stderr + clean exit (no race between Wait and stderr read).
	res := fetchCodexRPC(codexHome, true)
	if res["transport"] != true {
		t.Fatalf("expected transport=true on dns error stderr, got %#v", res)
	}
	help := Str(res["authHelpText"])
	if !strings.Contains(help, "dns error") || len(help) > 320 {
		t.Fatalf("unexpected bounded authHelpText (len=%d): %q", len(help), help)
	}

	// Test subprocess that exits only after SIGKILL (ignores SIGTERM, closes stdout immediately
	// after sending invalid noise, forcing the 1s failRPC wait to expire and defer to kill).
	scriptHang := `#!/bin/sh
trap '' TERM
# Close stdout so reader gets EOF while process stays alive, exercising failRPC timeout + defer Kill.
exec 1>&-
sleep 30
`
	if err := os.WriteFile(fakeCodex, []byte(scriptHang), 0o755); err != nil {
		t.Fatal(err)
	}
	beforeGoroutines := runtime.NumGoroutine()
	start := time.Now()
	res2 := fetchCodexRPC(codexHome, true)
	elapsed := time.Since(start)
	if Str(res2["usageStatusText"]) != "Codex limits unavailable" {
		t.Fatalf("expected unavailable status, got %#v", res2)
	}
	if elapsed > 6*time.Second {
		t.Fatalf("fetchCodexRPC took too long (%v); cleanup may have hung", elapsed)
	}
	// Give runtime a moment for exited goroutines to wind down and ensure no leak.
	time.Sleep(50 * time.Millisecond)
	afterGoroutines := runtime.NumGoroutine()
	if afterGoroutines > beforeGoroutines+2 {
		t.Fatalf("goroutine count grew from %d to %d (possible scanner/wait leak)", beforeGoroutines, afterGoroutines)
	}
}

// 3. Symlinked projects / sessions / archived_sessions roots are walked properly.
func TestSymlinkedRootsWalked(t *testing.T) {
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")

	// Symlinked Claude projects directory (secondary account setup).
	realProjects := filepath.Join(home, "real-claude-projects")
	writeJSONL(t, filepath.Join(realProjects, "p1", "s1.jsonl"), []any{
		map[string]any{"type": "user", "uuid": "u1", "sessionId": "s1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{
			"type": "assistant", "sessionId": "s1", "timestamp": now, "requestId": "r1",
			"message": map[string]any{
				"id": "m1", "role": "assistant", "model": "claude-sonnet-4-6",
				"usage": map[string]any{"input_tokens": 120, "output_tokens": 30},
			},
		},
	})
	linkClaudeHome := filepath.Join(home, "secondary-claude")
	if err := os.MkdirAll(linkClaudeHome, 0o755); err != nil {
		t.Fatal(err)
	}
	linkProjects := filepath.Join(linkClaudeHome, "projects")
	if err := os.Symlink(realProjects, linkProjects); err != nil {
		t.Fatal(err)
	}

	if !claudeHasTranscripts(linkProjects) {
		t.Fatalf("claudeHasTranscripts returned false on symlinked projects dir")
	}
	clRows, clOK := ClaudeCodeUsage(nil, "claude", linkProjects, "", false, true)
	if !clOK {
		t.Fatalf("ClaudeCodeUsage on symlinked projects dir was incomplete")
	}
	var clIn int64
	for _, r := range clRows {
		clIn += r.InputTokens
	}
	if clIn != 120 {
		t.Fatalf("ClaudeCodeUsage on symlinked projects dir got input=%d, want 120", clIn)
	}

	// Symlinked Codex sessions & archived_sessions directories.
	realSessions := filepath.Join(home, "real-codex-sessions")
	realArchived := filepath.Join(home, "real-codex-archived")
	writeJSONL(t, filepath.Join(realSessions, "2026", "12", "25", "r1.jsonl"), []any{
		map[string]any{"type": "session_meta", "timestamp": now, "payload": map[string]any{"id": "cx-s1", "model_provider": "openai"}},
		map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{
			"type": "token_count",
			"info": map[string]any{"last_token_usage": map[string]any{"input_tokens": 200, "output_tokens": 50}},
		}},
	})
	writeJSONL(t, filepath.Join(realArchived, "r2.jsonl"), []any{
		map[string]any{"type": "session_meta", "timestamp": now, "payload": map[string]any{"id": "cx-a1", "model_provider": "openai"}},
		map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{
			"type": "token_count",
			"info": map[string]any{"last_token_usage": map[string]any{"input_tokens": 100, "output_tokens": 25}},
		}},
	})
	linkCodexHome := filepath.Join(home, "secondary-codex")
	if err := os.MkdirAll(linkCodexHome, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(realSessions, filepath.Join(linkCodexHome, "sessions")); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(realArchived, filepath.Join(linkCodexHome, "archived_sessions")); err != nil {
		t.Fatal(err)
	}
	t.Setenv("CODEX_HOME", linkCodexHome)

	// The same rollout can also be reachable from the archive. Count it once
	// even if one name is a symlink and another is a hard link.
	active := filepath.Join(realSessions, "2026", "12", "25", "r1.jsonl")
	if err := os.Symlink(active, filepath.Join(realArchived, "alias.jsonl")); err != nil {
		t.Fatal(err)
	}
	if err := os.Link(active, filepath.Join(realArchived, "linked.jsonl")); err != nil {
		t.Fatal(err)
	}
	recs, ok := loadCodexRollouts("", false, true)
	if !ok || len(recs) != 2 {
		t.Fatalf("loadCodexRollouts on symlinked sessions/archived_sessions got %d records (ok=%v), want 2", len(recs), ok)
	}
}

func TestCodexRolloutReplacedWithSameSizeAndMtime(t *testing.T) {
	home := setupIsolatedHome(t)
	path := filepath.Join(home, ".codex", "sessions", "active.jsonl")
	stamp := time.Now().Truncate(time.Second)
	for _, id := range []string{"first", "other"} {
		writeJSONL(t, path+".new", []any{
			map[string]any{"type": "session_meta", "payload": map[string]any{"id": id, "model_provider": "openai"}},
		})
		if err := os.Chtimes(path+".new", stamp, stamp); err != nil {
			t.Fatal(err)
		}
		if err := os.Rename(path+".new", path); err != nil {
			t.Fatal(err)
		}
		recs, ok := loadCodexRollouts(CodexRolloutCachePath(), true, true)
		if !ok || recs[path] == nil || recs[path].Session != id {
			t.Fatalf("expected session %q after replacement, got %+v (ok=%v)", id, recs[path], ok)
		}
	}
}

// 4. Fail-closed account lock in WithAccountsLock, collectClaude, and collectAgy.
func TestWithAccountsLockFailsClosed(t *testing.T) {
	home := setupIsolatedHome(t)
	accountsDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "accounts")
	// Make .claude.lock a directory so os.OpenFile(O_WRONLY) fails even as root.
	lockAsDir := filepath.Join(accountsDir, ".claude.lock")
	if err := os.MkdirAll(lockAsDir, 0o700); err != nil {
		t.Fatal(err)
	}
	called := false
	err := WithAccountsLock("claude", func() { called = true })
	if err == nil {
		t.Fatalf("WithAccountsLock succeeded when lock file could not be opened")
	}
	if called {
		t.Fatalf("WithAccountsLock executed callback without acquiring lock")
	}

	if _, err := collectClaude(CollectOptions{Force: true}); err == nil {
		t.Fatalf("collectClaude should fail closed when accounts lock fails")
	}

	agyLockAsDir := filepath.Join(accountsDir, ".agy.lock")
	if err := os.MkdirAll(agyLockAsDir, 0o700); err != nil {
		t.Fatal(err)
	}
	if _, err := collectAgy(CollectOptions{Force: true}); err == nil {
		t.Fatalf("collectAgy should fail closed when accounts lock fails")
	}
}

// 5. Usage JSON records published with 0600 permissions.
func TestPublishedUsageFilePermissions0600(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OMARCHY_PATH", "")
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return nil, errors.New("offline")
	})

	if rc := RunUpdate([]string{"claude"}, nil); rc != 0 {
		t.Fatalf("RunUpdate claude rc=%d", rc)
	}
	p := filepath.Join(home, ".local", "state", "omarchy", "agents", "usage", "claude.json")
	info, err := os.Stat(p)
	if err != nil {
		t.Fatalf("stat claude.json: %v", err)
	}
	if perm := info.Mode().Perm(); perm != 0o600 {
		t.Fatalf("claude.json permissions = %04o, want 0600", perm)
	}
}

// 6. --cache-seconds 0 (and negative) vs omitted --cache-seconds.
func TestClaudeCacheSecondsZeroBypassesScanCache(t *testing.T) {
	home := setupIsolatedHome(t)
	optsDefault, err := ParseCollectArgs("claude", nil)
	if err != nil || optsDefault.CacheSeconds != nil {
		t.Fatalf("omitted --cache-seconds: opts=%+v err=%v", optsDefault, err)
	}
	optsZero, err := ParseCollectArgs("claude", []string{"--cache-seconds", "0"})
	if err != nil || optsZero.CacheSeconds == nil || *optsZero.CacheSeconds != 0 {
		t.Fatalf("--cache-seconds 0: opts=%+v err=%v", optsZero, err)
	}
	optsNeg, err := ParseCollectArgs("claude", []string{"--cache-seconds=-5"})
	if err != nil || optsNeg.CacheSeconds == nil || *optsNeg.CacheSeconds != -5 {
		t.Fatalf("--cache-seconds=-5: opts=%+v err=%v", optsNeg, err)
	}

	// Populate a transcript, run collectClaude once to populate scan cache,
	// then add a second prompt and verify --cache-seconds 0 rescans immediately
	// while omitted --cache-seconds reuses the cached scan.
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	proj := filepath.Join(home, ".claude", "projects", "p1")
	tPath := filepath.Join(proj, "s1.jsonl")
	line1 := []any{
		map[string]any{"type": "user", "uuid": "u1", "sessionId": "s1", "timestamp": now, "message": map[string]any{"role": "user", "content": "one"}},
		map[string]any{"type": "assistant", "sessionId": "s1", "timestamp": now, "requestId": "r1", "message": map[string]any{"id": "m1", "role": "assistant", "model": "claude-sonnet-4-6", "usage": map[string]any{"input_tokens": 100, "output_tokens": 10}}},
	}
	writeJSONL(t, tPath, line1)

	rec1, err := collectClaude(optsDefault)
	if err != nil || TokenCount(rec1["todayTotalTokens"]) != 110 {
		t.Fatalf("first collectClaude: tokens=%v err=%v", rec1["todayTotalTokens"], err)
	}

	// Update transcript with a second turn.
	line2 := append(line1,
		map[string]any{"type": "user", "uuid": "u2", "sessionId": "s1", "timestamp": now, "message": map[string]any{"role": "user", "content": "two"}},
		map[string]any{"type": "assistant", "sessionId": "s1", "timestamp": now, "requestId": "r2", "message": map[string]any{"id": "m2", "role": "assistant", "model": "claude-sonnet-4-6", "usage": map[string]any{"input_tokens": 200, "output_tokens": 20}}},
	)
	writeJSONL(t, tPath, line2)

	// Default (omitted --cache-seconds -> 20s) should return cached 110 tokens.
	recCached, err := collectClaude(optsDefault)
	if err != nil || TokenCount(recCached["todayTotalTokens"]) != 110 {
		t.Fatalf("omitted --cache-seconds should reuse scan cache (110), got %v err=%v", recCached["todayTotalTokens"], err)
	}

	// Explicit --cache-seconds 0 must bypass scan cache and see 330 tokens.
	recFresh, err := collectClaude(optsZero)
	if err != nil || TokenCount(recFresh["todayTotalTokens"]) != 330 {
		t.Fatalf("--cache-seconds 0 should bypass scan cache (want 330), got %v err=%v", recFresh["todayTotalTokens"], err)
	}
}

// 7. TZ key format matches Python [TZ, [stdName, dstName], timezone, altzone].
func TestCurrentZoneKeyMatchesPython(t *testing.T) {
	cases := []struct {
		tz   string
		want string
	}{
		{"UTC", `["UTC",["UTC","UTC"],0,0]`},
		{"", `["",["UTC","UTC"],0,0]`},
		{"America/New_York", `["America/New_York",["EST","EDT"],18000,14400]`},
		{"Europe/Copenhagen", `["Europe/Copenhagen",["CET","CEST"],-3600,-7200]`},
		{"Asia/Tokyo", `["Asia/Tokyo",["JST","JST"],-32400,-32400]`},
		{"Australia/Sydney", `["Australia/Sydney",["AEST","AEDT"],-36000,-39600]`},
		{"Europe/Dublin", `["Europe/Dublin",["GMT","IST"],0,-3600]`},
	}
	for _, tc := range cases {
		t.Setenv("TZ", tc.tz)
		gotBytes, err := json.Marshal(currentZoneKey())
		if err != nil {
			t.Fatal(err)
		}
		if string(gotBytes) != tc.want {
			t.Errorf("TZ=%q: currentZoneKey() = %s, want %s", tc.tz, gotBytes, tc.want)
		}
	}
}

// 8. Codex cache rejects missing/malformed days, missing session, and non-integer counts.
func TestCodexCacheStrictValidation(t *testing.T) {
	home := setupIsolatedHome(t)
	cachePath := filepath.Join(home, "codex-rollouts.json")
	_ = WriteJSON(cachePath, map[string]any{
		"schemaVersion": CodexRolloutSchema,
		"zone":          currentZoneKey(),
		"forcedAt":      nil,
		"files": map[string]any{
			"missing-days": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": "s1",
			},
			"bad-days-type": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": "s1", "days": []any{},
			},
			"string-count": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": "s1",
				"days": map[string]any{"2026-12-25": map[string]any{"gpt-5": []any{"10", 0, 0, 0, 1}}},
			},
			"float-count": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": "s1",
				"days": map[string]any{"2026-12-25": map[string]any{"gpt-5": []any{10.5, 0, 0, 0, 1}}},
			},
			"bool-count": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": "s1",
				"days": map[string]any{"2026-12-25": map[string]any{"gpt-5": []any{true, 0, 0, 0, 1}}},
			},
			"missing-session-key": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai",
				"days": map[string]any{},
			},
			"valid-rec": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": "s-ok",
				"days": map[string]any{"2026-12-25": map[string]any{"gpt-5": []any{100, 20, 10, 0, 1}}},
			},
			"valid-null-session": map[string]any{
				"mtime": 100.0, "size": 50, "provider": "openai", "session": nil,
				"days": map[string]any{},
			},
		},
	})
	loaded, _, _ := loadCodexCache(cachePath, true, 0)
	if len(loaded) != 2 || loaded["valid-rec"] == nil || loaded["valid-null-session"] == nil {
		t.Fatalf("loadCodexCache accepted invalid records: keys=%v", loaded)
	}
}

// 9. Copilot legacy cache preserved when replacement write fails.
func TestCopilotLegacyCacheKeptOnWriteFailure(t *testing.T) {
	home := setupIsolatedHome(t)
	tok := "gho_legacy_test_token"
	t.Setenv("GH_TOKEN", tok)

	root, err := CacheRoot()
	if err != nil {
		t.Fatal(err)
	}
	legacy := filepath.Join(root, "copilot-quota-"+sha256Hex16(tok)+".json")
	_ = WriteJSON(legacy, map[string]any{
		"available":   true,
		"entitlement": 300.0,
		"used":        42.0,
		"resetsAt":    time.Now().Add(24 * time.Hour).UTC().Format(time.RFC3339),
	})

	// Block the replacement cache path by creating a directory at cache.Path!
	identity, _ := copilotCredential()
	newCachePath, err := LimitsCachePath("copilot", "limits", identity)
	if err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(newCachePath, 0o700); err != nil {
		t.Fatal(err)
	}
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return nil, errors.New("offline")
	})

	_ = copilotFetchRemoteQuota(true)
	if !fileExists(legacy) {
		t.Fatalf("legacy Copilot cache was deleted even though replacement write failed")
	}

	// Now unblock replacement cache path and verify migration deletes legacy after write succeeds.
	_ = os.RemoveAll(newCachePath)
	_ = copilotFetchRemoteQuota(true)
	if fileExists(legacy) {
		t.Fatalf("legacy Copilot cache should be deleted after replacement write succeeds")
	}
	if !fileExists(newCachePath) {
		t.Fatalf("expected replacement Copilot cache at %s", newCachePath)
	}
	_ = home
}

// 10. Malformed TOML returns real parse errors and makes Codex decline stale auth.json.
func TestMalformedTOMLReturnsErrorAndProtectsCodexIdentity(t *testing.T) {
	home := setupIsolatedHome(t)
	badCases := []string{
		"not valid toml at all",
		"cli_auth_credentials_store = keyring", // unquoted bare string
		`cli_auth_credentials_store = "unclosed`,
		`[unclosed_table`,
		`[[half_closed]`,
		`key = `,
		`= "value"`,
		"a = 1\na = 2\n", // duplicate key
		`arr = [1 2]`,    // missing comma
		`tbl = { a = 1`,  // unclosed inline table
	}
	for _, bad := range badCases {
		if _, err := ParseTOML(bad); err == nil {
			t.Errorf("ParseTOML(%q) succeeded, want error", bad)
		}
	}

	// Malformed config.toml must cause codexSignedInIdentity to return "" (decline auth.json)
	// and hasCodexCredentials to return true (conservative, matching Python).
	codexHome := filepath.Join(home, ".codex")
	_ = os.MkdirAll(codexHome, 0o755)
	_ = os.WriteFile(filepath.Join(codexHome, "config.toml"), []byte("cli_auth_credentials_store = \"broken\n"), 0o644)
	_ = WriteJSON(filepath.Join(codexHome, "auth.json"), map[string]any{
		"auth_mode": "apikey",
		"tokens": map[string]any{
			"account_id": "ws-1",
			"id_token":   "hdr.eyJodHRwczovL2FwaS5vcGVuYWkuY29tL2F1dGgiOnsiY2hhdGdwdF91c2VyX2lkIjoidS0xIn0sImVtYWlsIjoiYUBiLmNvbSJ9.sig",
		},
	})
	if _, err := ReadTOMLFile(filepath.Join(codexHome, "config.toml")); err == nil {
		t.Fatalf("ReadTOMLFile did not return error for malformed config.toml")
	}
	if id := codexSignedInIdentity(codexHome, false); id != "" {
		t.Fatalf("codexSignedInIdentity trusted auth.json despite malformed config.toml: %q", id)
	}
	if email := codexSignedInEmail(codexHome, false); email != "" {
		t.Fatalf("codexSignedInEmail trusted auth.json despite malformed config.toml: %q", email)
	}
	if codexAPIKeyLogin(codexHome, nil) {
		t.Fatalf("codexAPIKeyLogin trusted auth.json despite malformed config.toml")
	}
	if !hasCodexCredentials(codexHome, nil) {
		t.Fatalf("hasCodexCredentials should return true conservatively on malformed config.toml")
	}
}

// 11. Single-scan deduplication in onceMap / SharedSnapshot under concurrent misses.
func TestOnceMapAndSnapshotSingleScanDedup(t *testing.T) {
	var m onceMap[string, int]
	var calls atomic.Int32
	var wg sync.WaitGroup
	const goroutines = 12
	start := make(chan struct{})
	results := make([]int, goroutines)
	for i := 0; i < goroutines; i++ {
		wg.Add(1)
		go func(idx int) {
			defer wg.Done()
			<-start
			results[idx] = m.get("same-key", func() int {
				n := int(calls.Add(1))
				time.Sleep(30 * time.Millisecond)
				return n * 100
			})
		}(i)
	}
	close(start)
	wg.Wait()
	if got := calls.Load(); got != 1 {
		t.Fatalf("onceMap executed loader %d times concurrently, want 1", got)
	}
	for i, v := range results {
		if v != 100 {
			t.Fatalf("goroutine %d got %d, want 100", i, v)
		}
	}

	// Also verify concurrent SharedSnapshot pi & claude store misses return the exact same pointer.
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	piRoot := filepath.Join(home, ".pi", "agent", "sessions")
	writeJSONL(t, filepath.Join(piRoot, "s1.jsonl"), []any{
		map[string]any{"type": "session", "id": "s1", "timestamp": now},
	})
	clRoot := filepath.Join(home, ".claude", "projects")
	writeJSONL(t, filepath.Join(clRoot, "p1", "s1.jsonl"), []any{
		map[string]any{"type": "user", "uuid": "u1", "sessionId": "s1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
	})

	snap := NewSharedSnapshot(true)
	piPtrs := make([]*piRootScan, goroutines)
	clPtrs := make([]*claudeParsedStore, goroutines)
	start2 := make(chan struct{})
	for i := 0; i < goroutines; i++ {
		wg.Add(1)
		go func(idx int) {
			defer wg.Done()
			<-start2
			piPtrs[idx] = snap.getPiRoot(piRoot)
			clPtrs[idx] = snap.getClaudeStore(clRoot, false, true)
		}(i)
	}
	close(start2)
	wg.Wait()
	for i := 1; i < goroutines; i++ {
		if piPtrs[i] != piPtrs[0] {
			t.Fatalf("piRootScan not deduplicated: got distinct pointers")
		}
		if clPtrs[i] != clPtrs[0] {
			t.Fatalf("claudeParsedStore not deduplicated: got distinct pointers")
		}
	}
}

// 12. Oversized compressed log kills zstd immediately instead of stalling 30s.
func TestDecompressZstdKillsOversizedImmediately(t *testing.T) {
	if findSystemTool("/usr/bin/zstd", "zstd") == "" {
		t.Skip("zstd not installed")
	}
	dir := t.TempDir()
	// Create a 2 MiB highly compressible file (all zeros -> tiny .zst, inflates to 2 MiB).
	rawPath := filepath.Join(dir, "big.jsonl")
	if err := os.WriteFile(rawPath, bytes.Repeat([]byte("a"), 2*1024*1024), 0o644); err != nil {
		t.Fatal(err)
	}
	zstPath := filepath.Join(dir, "big.jsonl.zst")
	if out, err := exec.Command("/usr/bin/zstd", "-q", "-o", zstPath, rawPath).CombinedOutput(); err != nil {
		t.Fatalf("zstd compress failed: %v: %s", err, out)
	}

	start := time.Now()
	_, err := decompressZstd(zstPath, 1024)
	elapsed := time.Since(start)
	if !errors.Is(err, io.ErrShortBuffer) {
		t.Fatalf("decompressZstd oversized err = %v, want io.ErrShortBuffer", err)
	}
	if elapsed > 3*time.Second {
		t.Fatalf("decompressZstd took %v on oversized log (should kill immediately)", elapsed)
	}
}

// 13. Kimi rejects non-string replacement tokens (bool, number, object).
func TestKimiRejectsNonStringTokens(t *testing.T) {
	cases := []map[string]any{
		{"access_token": true, "refresh_token": "rt-ok", "expires_in": 3600},
		{"access_token": "at-ok", "refresh_token": 12345, "expires_in": 3600},
		{"access_token": map[string]any{"bad": 1}, "refresh_token": "rt-ok", "expires_in": 3600},
		{"access_token": "", "refresh_token": "rt-ok", "expires_in": 3600},
	}
	for _, body := range cases {
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, body), nil
		})
		if _, err := kimiRequestRefresh("old-rt"); err == nil {
			t.Errorf("kimiRequestRefresh accepted malformed token payload %#v", body)
		}
	}
	// Valid string tokens succeed.
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return jsonResponse(200, map[string]any{
			"access_token":  "new-at",
			"refresh_token": "new-rt",
			"expires_in":    3600,
		}), nil
	})
	got, err := kimiRequestRefresh("old-rt")
	if err != nil || got["access_token"] != "new-at" {
		t.Fatalf("valid kimiRequestRefresh failed: got=%v err=%v", got, err)
	}
}

// 14. HTTP body error classification: transport/socket errors vs CutShort.
type errBodyReader struct {
	err error
}

func (e errBodyReader) Read([]byte) (int, error) { return 0, e.err }
func (e errBodyReader) Close() error             { return nil }

func TestOpenJSONTransportVsCutShort(t *testing.T) {
	// Socket ECONNRESET during body read -> Transport: true.
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return &http.Response{
			StatusCode: 200,
			Header:     make(http.Header),
			Body: errBodyReader{err: &net.OpError{
				Op: "read", Net: "tcp", Err: syscall.ECONNRESET,
			}},
		}, nil
	})
	_, err := OpenJSON("GET", "https://example.test/reset", nil, nil, time.Second, 1024)
	if he, ok := err.(*HTTPError); !ok || !he.Transport || he.CutShort {
		t.Fatalf("ECONNRESET classified as %#v, want Transport=true CutShort=false", err)
	}

	// io.ErrUnexpectedEOF during body read -> CutShort: true, Transport: false.
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return &http.Response{
			StatusCode: 200,
			Header:     make(http.Header),
			Body:       errBodyReader{err: io.ErrUnexpectedEOF},
		}, nil
	})
	_, err = OpenJSON("GET", "https://example.test/eof", nil, nil, time.Second, 1024)
	if he, ok := err.(*HTTPError); !ok || !he.CutShort || he.Transport {
		t.Fatalf("ErrUnexpectedEOF classified as %#v, want CutShort=true Transport=false", err)
	}

	// context.DeadlineExceeded during body read -> CutShort: true, Transport: false.
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return &http.Response{
			StatusCode: 200,
			Header:     make(http.Header),
			Body:       errBodyReader{err: context.DeadlineExceeded},
		}, nil
	})
	_, err = OpenJSON("GET", "https://example.test/slow", nil, nil, time.Second, 1024)
	if he, ok := err.(*HTTPError); !ok || !he.CutShort || he.Transport {
		t.Fatalf("DeadlineExceeded classified as %#v, want CutShort=true Transport=false", err)
	}

	// Real server dripping slowly past 3*timeout -> CutShort: true.
	// Real server stalling silently past 1*timeout -> Transport: true.
	testRoundTripper = nil
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		flusher, _ := w.(http.Flusher)
		w.WriteHeader(200)
		switch r.URL.Path {
		case "/drip":
			for i := 0; i < 20; i++ {
				_, _ = w.Write([]byte(" "))
				if flusher != nil {
					flusher.Flush()
				}
				time.Sleep(40 * time.Millisecond)
			}
		case "/stall":
			_, _ = w.Write([]byte("{"))
			if flusher != nil {
				flusher.Flush()
			}
			time.Sleep(400 * time.Millisecond)
		}
	}))
	defer srv.Close()

	_, err = OpenJSON("GET", srv.URL+"/drip", nil, nil, 100*time.Millisecond, 1024)
	if he, ok := err.(*HTTPError); !ok || !he.CutShort || he.Transport {
		t.Fatalf("slow drip classified as %#v, want CutShort=true Transport=false", err)
	}

	_, err = OpenJSON("GET", srv.URL+"/stall", nil, nil, 120*time.Millisecond, 1024)
	if he, ok := err.(*HTTPError); !ok || !he.Transport || he.CutShort {
		t.Fatalf("socket read stall classified as %#v, want Transport=true CutShort=false", err)
	}
}

// 15. SQLite -init /dev/null ignores ~/.sqliterc AND OpenCode schema introspection failure -> complete=false.
func TestSQLiteNoInitAndOpenCodeSchemaErrorIncomplete(t *testing.T) {
	if findSystemTool("/usr/bin/sqlite3", "sqlite3") == "" {
		t.Skip("sqlite3 not installed")
	}
	home := setupIsolatedHome(t)
	// Write a hostile ~/.sqliterc that would break JSON output if -init /dev/null weren't passed.
	if err := os.WriteFile(filepath.Join(home, ".sqliterc"), []byte(".mode list\n.headers off\nSELECT 'GARBAGE';\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	dbPath := filepath.Join(home, ".local", "share", "opencode", "opencode.db")
	if err := os.MkdirAll(filepath.Dir(dbPath), 0o755); err != nil {
		t.Fatal(err)
	}
	nowMs := time.Now().UnixMilli()
	sql := `
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL);
INSERT INTO message VALUES ('m1', 's1', ` + intToStr(nowMs) + `, '{"role":"assistant","providerID":"deepseek","modelID":"deepseek-chat","time":{"created":` + intToStr(nowMs) + `},"tokens":{"input":50,"output":25}}');
`
	if out, err := exec.Command("/usr/bin/sqlite3", "-init", "/dev/null", dbPath, sql).CombinedOutput(); err != nil {
		t.Fatalf("sqlite3 create failed: %v: %s", err, out)
	}
	rows, ok := ScanOpenCode(nil, func(p, m string, _ map[string]any) bool { return p == "deepseek" })
	if !ok || len(rows) != 1 || rows[0].InputTokens != 50 {
		t.Fatalf("ScanOpenCode with hostile ~/.sqliterc failed: rows=%+v ok=%v", rows, ok)
	}

	// Now corrupt the DB (non-sqlite bytes) -> sqlite introspection fails -> must return complete=false.
	corruptDB := filepath.Join(home, "corrupt.db")
	if err := os.WriteFile(corruptDB, []byte("not a sqlite database"), 0o644); err != nil {
		t.Fatal(err)
	}
	t.Setenv("OPENCODE_DB", corruptDB)
	_, ok2 := ScanOpenCode(nil, func(p, m string, _ map[string]any) bool { return true })
	if ok2 {
		t.Fatalf("ScanOpenCode on corrupt DB returned complete=true, want false")
	}

	// Verify a failure specifically during PRAGMA table_info(session) or PRAGMA table_info(session_v2)
	// marks complete=false instead of treating the columns as absent.
	for _, failPragma := range []string{"table_info(session)", "table_info(session_v2)"} {
		t.Run("fail_"+failPragma, func(t *testing.T) {
			wrapper := filepath.Join(home, "fake-sqlite3-"+strings.ReplaceAll(failPragma, "(", "_")+".sh")
			script := `#!/bin/sh
for arg in "$@"; do
  case "$arg" in
    *"` + failPragma + `"*) echo "database is locked" >&2; exit 5 ;;
  esac
done
exec /usr/bin/sqlite3 "$@"
`
			if err := os.WriteFile(wrapper, []byte(script), 0o755); err != nil {
				t.Fatal(err)
			}
			v2DB := filepath.Join(home, "v2-introspect-"+strings.ReplaceAll(failPragma, "(", "_")+".db")
			sqlV2 := `
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT);
CREATE TABLE session_v2 (id TEXT PRIMARY KEY, fork_session_id TEXT, time_created INTEGER);
CREATE TABLE session_message (id TEXT PRIMARY KEY, session_id TEXT, type TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL);
INSERT INTO session_message VALUES ('m1', 's1', 'assistant', ` + intToStr(nowMs) + `, '{"role":"assistant","providerID":"deepseek","modelID":"deepseek-chat","time":{"created":` + intToStr(nowMs) + `},"tokens":{"input":50,"output":25}}');
`
			if out, err := exec.Command("/usr/bin/sqlite3", "-init", "/dev/null", v2DB, sqlV2).CombinedOutput(); err != nil {
				t.Fatalf("sqlite3 create v2 failed: %v: %s", err, out)
			}
			prev := testSQLiteBin
			testSQLiteBin = wrapper
			t.Cleanup(func() { testSQLiteBin = prev })
			t.Setenv("OPENCODE_DB", v2DB)
			_, complete := ScanOpenCode(nil, func(p, m string, _ map[string]any) bool { return p == "deepseek" })
			if complete {
				t.Fatalf("ScanOpenCode returned complete=true despite %s error", failPragma)
			}
		})
	}

	// Verify an older schema (session without parent_id) still succeeds with complete=true.
	oldDB := filepath.Join(home, "old.db")
	sqlOld := `
CREATE TABLE session (id TEXT PRIMARY KEY);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1');
INSERT INTO message VALUES ('m1', 's1', ` + intToStr(nowMs) + `, '{"role":"assistant","providerID":"deepseek","modelID":"deepseek-chat","time":{"created":` + intToStr(nowMs) + `},"tokens":{"input":77,"output":3}}');
`
	if out, err := exec.Command("/usr/bin/sqlite3", "-init", "/dev/null", oldDB, sqlOld).CombinedOutput(); err != nil {
		t.Fatalf("sqlite3 create old schema failed: %v: %s", err, out)
	}
	t.Setenv("OPENCODE_DB", oldDB)
	rowsOld, okOld := ScanOpenCode(nil, func(p, m string, _ map[string]any) bool { return p == "deepseek" })
	if !okOld || len(rowsOld) != 1 || rowsOld[0].InputTokens != 77 {
		t.Fatalf("ScanOpenCode on older schema (no parent_id) failed: rows=%+v ok=%v", rowsOld, okOld)
	}
}

func TestTOMLDuplicateTablesAndLeadingZeroNumbers(t *testing.T) {
	invalidDocs := []struct {
		name string
		src  string
	}{
		{"dup_table", "[a]\nx = 1\n[a]\ny = 2\n"},
		{"dup_nested_table", "[a.b]\nx = 1\n[a.b]\ny = 2\n"},
		{"dup_super_after_sub", "[a.b]\nx = 1\n[a]\ny = 2\n[a]\nz = 3\n"},
		{"dotted_then_table", "a.b = 1\n[a]\nc = 2\n"},
		{"table_then_dotted_reopen_sub", "[a]\nb.c = 1\n[a.b]\nd = 2\n"},
		{"sub_then_super_dotted_into_sub", "[a.b]\nx = 1\n[a]\nb.y = 2\n"},
		{"inline_then_table", "a = { b = 1 }\n[a]\nc = 2\n"},
		{"inline_then_subtable", "a = { b = 1 }\n[a.c]\nd = 2\n"},
		{"inline_then_dotted", "a = { b = 1 }\na.c = 2\n"},
		{"aot_then_table", "[[a]]\nx = 1\n[a]\ny = 2\n"},
		{"aot_dup_subtable", "[[p]]\n[p.d]\nx = 1\n[p.d]\ny = 2\n"},
		{"static_array_then_aot", "a = []\n[[a]]\nx = 1\n"},
		{"lead_zero_int", "x = 01\n"},
		{"pos_lead_zero_int", "x = +01\n"},
		{"neg_lead_zero_int", "x = -01\n"},
		{"double_zero_int", "x = 00\n"},
		{"zero_underscore_int", "x = 0_0\n"},
		{"signed_hex", "x = +0x1\n"},
		{"hex_underscore_after_prefix", "x = 0x_1\n"},
		{"sign_underscore", "x = +_1\n"},
		{"lead_zero_float", "x = 01.5\n"},
		{"neg_lead_zero_float", "x = -01.5\n"},
		{"lead_zero_exp_int", "x = 01e2\n"},
		{"dot_start_float", "x = .5\n"},
		{"dot_end_float", "x = 5.\n"},
		{"exp_after_dot", "x = 1.e2\n"},
	}
	for _, tc := range invalidDocs {
		if _, err := ParseTOML(tc.src); err == nil {
			t.Errorf("ParseTOML(%s) succeeded, want error; src=%q", tc.name, tc.src)
		}
	}

	validDocs := []struct {
		name string
		src  string
	}{
		{"super_after_sub", "[a.b]\nx = 1\n[a]\ny = 2\n"},
		{"aot_subtables_separate_items", "[[p]]\n[p.d]\nx = 1\n[[p]]\n[p.d]\nx = 2\n"},
		{"dotted_siblings_and_subtable", "a.b = 1\na.c = 2\n[a.d]\ne = 3\n"},
		{"inline_dotted", "a = { b.c = 1, b.d = 2 }\n"},
		{"valid_numbers", "z = 0\npz = +0\nnz = -0\nhx = 0x01\noc = 0o07\nbn = 0b01\nf1 = 0.05\nf2 = -0.0\nf3 = 1e02\nbig = 1_000\n"},
	}
	for _, tc := range validDocs {
		if _, err := ParseTOML(tc.src); err != nil {
			t.Errorf("ParseTOML(%s) failed: %v; src=%q", tc.name, err, tc.src)
		}
	}

	// Verify Codex refuses stale auth.json on duplicate table and leading-zero integer configs.
	for _, tc := range []struct {
		name string
		toml string
	}{
		{"duplicate_table", "[features]\na = true\n[features]\nb = false\n"},
		{"leading_zero_int", "timeout = 01\n"},
	} {
		t.Run(tc.name, func(t *testing.T) {
			home := setupIsolatedHome(t)
			codexHome := filepath.Join(home, ".codex")
			if err := os.MkdirAll(codexHome, 0o755); err != nil {
				t.Fatal(err)
			}
			if err := os.WriteFile(filepath.Join(codexHome, "config.toml"), []byte(tc.toml), 0o644); err != nil {
				t.Fatal(err)
			}
			_ = WriteJSON(filepath.Join(codexHome, "auth.json"), map[string]any{
				"auth_mode": "chatgpt",
				"tokens": map[string]any{
					"account_id": "ws-1",
					"id_token":   "hdr.eyJodHRwczovL2FwaS5vcGVuYWkuY29tL2F1dGgiOnsiY2hhdGdwdF91c2VyX2lkIjoidS0xIn0sImVtYWlsIjoiYUBiLmNvbSJ9.sig",
				},
			})
			if id := codexSignedInIdentity(codexHome, false); id != "" {
				t.Fatalf("codexSignedInIdentity trusted auth.json despite %s config.toml: %q", tc.name, id)
			}
		})
	}
}

func TestGrokLoginRejectsTruncatedAndHandlesDuplicateIssuerKeys(t *testing.T) {
	writeAuth := func(t *testing.T, raw string) string {
		t.Helper()
		dir := t.TempDir()
		if err := os.WriteFile(filepath.Join(dir, "auth.json"), []byte(raw), 0o600); err != nil {
			t.Fatal(err)
		}
		return dir
	}

	// Truncated or trailing-garbage auth.json must be rejected even after a valid first issuer object.
	for _, tc := range []struct {
		name string
		raw  string
	}{
		{"missing_closing_brace", `{"issuer":{"key":"tok","email":"a@x.ai","user_id":"u1"}`},
		{"truncated_second_entry", `{"issuer1":{"key":"tok"},"issuer2":{"key":`},
		{"trailing_garbage", `{"issuer":{"key":"tok"}} trailing`},
		{"trailing_comma", `{"issuer":{"key":"tok"},}`},
	} {
		t.Run(tc.name, func(t *testing.T) {
			dir := writeAuth(t, tc.raw)
			if got := grokLogin(dir); len(got) != 0 {
				t.Fatalf("grokLogin accepted malformed JSON (%s): got %v", tc.name, got)
			}
		})
	}

	// Duplicate issuer key keeps first key's position with its last value (matching parseOrderedJSONObject).
	dupDir := writeAuth(t, `{"z-first":{"key":"tok-old","user_id":"u-old"},"a-second":{"key":"tok-second","user_id":"u-second"},"z-first":{"key":"tok-new","user_id":"u-new"}}`)
	gotDup := grokLogin(dupDir)
	if Str(gotDup["key"]) != "tok-new" || Str(gotDup["user_id"]) != "u-new" {
		t.Fatalf("grokLogin duplicate issuer key = %v, want z-first's last value (tok-new/u-new)", gotDup)
	}

	// Duplicate issuer key overwritten with null falls through to the next object in key order.
	nullOverrideDir := writeAuth(t, `{"z-first":{"key":"tok-old"},"a-second":{"key":"tok-second"},"z-first":null}`)
	gotNull := grokLogin(nullOverrideDir)
	if Str(gotNull["key"]) != "tok-second" {
		t.Fatalf("grokLogin duplicate issuer key null override = %v, want a-second (tok-second)", gotNull)
	}
}
