package usage

import (
	"encoding/json"
	"math"
	"net/http"
	"net/http/httptest"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"
	"unicode/utf8"
)

func init() {
	updateRunInProcess = true
}

func makeCountingSQLite(t *testing.T) (binPath, countFile string) {
	t.Helper()
	realSQLite := findSystemTool("/usr/bin/sqlite3", "sqlite3")
	if realSQLite == "" {
		t.Skip("sqlite3 not installed")
	}
	dir := t.TempDir()
	countFile = filepath.Join(dir, "calls.log")
	binPath = filepath.Join(dir, "sqlite3-wrap")
	script := "#!/bin/sh\necho 1 >> \"" + countFile + "\"\nexec \"" + realSQLite + "\" \"$@\"\n"
	if err := os.WriteFile(binPath, []byte(script), 0o755); err != nil {
		t.Fatal(err)
	}
	return binPath, countFile
}

func countLines(path string) int {
	raw, err := os.ReadFile(path)
	if err != nil {
		return 0
	}
	n := 0
	for _, line := range strings.Split(strings.TrimSpace(string(raw)), "\n") {
		if line != "" {
			n++
		}
	}
	return n
}

func TestOpenCodePersistentSlimCache(t *testing.T) {
	home := setupIsolatedHome(t)
	realSQLite := findSystemTool("/usr/bin/sqlite3", "sqlite3")
	if realSQLite == "" {
		t.Skip("sqlite3 not installed")
	}

	ocDir := filepath.Join(home, ".local", "share", "opencode")
	if err := os.MkdirAll(ocDir, 0o755); err != nil {
		t.Fatal(err)
	}
	dbPath := filepath.Join(ocDir, "opencode.db")
	bulky := strings.Repeat("HUGE-DIFF-PAYLOAD-", 2000)
	nowMs := time.Now().UnixMilli()
	msgJSON, _ := json.Marshal(map[string]any{
		"role":       "assistant",
		"providerID": "anthropic",
		"modelID":    "claude-sonnet-4",
		"tokens":     map[string]any{"input": 100, "output": 50, "cache": map[string]any{"read": 20, "write": 5}},
		"time":       map[string]any{"created": nowMs},
		"cost":       0.12,
		"summary":    map[string]any{"diffs": bulky},
		"content":    bulky,
	})
	initSQL := `
PRAGMA journal_mode=WAL;
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT, time_created INTEGER);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL, ` + Str(nowMs-1000) + `);
INSERT INTO message VALUES ('m1', 's1', ` + Str(nowMs) + `, ` + sqlQuote(string(msgJSON)) + `);
`
	if out, err := exec.Command(realSQLite, dbPath, initSQL).CombinedOutput(); err != nil {
		t.Fatalf("init sqlite: %v: %s", err, out)
	}

	wrapBin, countFile := makeCountingSQLite(t)
	prevBin := testSQLiteBin
	testSQLiteBin = wrapBin
	defer func() { testSQLiteBin = prevBin }()

	accept := func(provider, model string, entry map[string]any) bool { return provider == "anthropic" }

	// First scan populates persistent slim disk cache.
	rows1, ok1 := ScanOpenCode(NewSharedSnapshot(false), accept)
	if !ok1 || len(rows1) != 1 || rows1[0].InputTokens != 100 || rows1[0].OutputTokens != 50 {
		t.Fatalf("first scan unexpected: ok=%v rows=%+v", ok1, rows1)
	}
	firstCalls := countLines(countFile)
	if firstCalls == 0 {
		t.Fatal("expected sqlite3 calls on cold scan")
	}

	// Verify disk cache stripped the bulky payload.
	cachePath := opencodeCachePath(resolvePath(dbPath))
	rawCache, err := os.ReadFile(cachePath)
	if err != nil {
		t.Fatalf("expected persistent opencode cache at %s: %v", cachePath, err)
	}
	if strings.Contains(string(rawCache), "HUGE-DIFF-PAYLOAD-") {
		t.Fatal("opencode disk cache retained bulky message payload instead of slimming")
	}

	// Second scan with a fresh SharedSnapshot hits persistent disk cache with ZERO sqlite3 spawns.
	rows2, ok2 := ScanOpenCode(NewSharedSnapshot(false), accept)
	if !ok2 || len(rows2) != 1 || rows2[0].InputTokens != 100 {
		t.Fatalf("second scan unexpected: ok=%v rows=%+v", ok2, rows2)
	}
	if got := countLines(countFile); got != firstCalls {
		t.Fatalf("expected 0 sqlite3 calls on warm disk cache hit, got %d new calls", got-firstCalls)
	}

	// Mutating DB invalidates persistent cache and picks up the new row.
	msg2JSON, _ := json.Marshal(map[string]any{
		"role":       "assistant",
		"providerID": "anthropic",
		"modelID":    "claude-sonnet-4",
		"tokens":     map[string]any{"input": 200, "output": 80},
		"time":       map[string]any{"created": nowMs + 10},
	})
	updSQL := `INSERT INTO message VALUES ('m2', 's1', ` + Str(nowMs+10) + `, ` + sqlQuote(string(msg2JSON)) + `);`
	if out, err := exec.Command(realSQLite, dbPath, updSQL).CombinedOutput(); err != nil {
		t.Fatalf("update sqlite: %v: %s", err, out)
	}
	rows3, ok3 := ScanOpenCode(NewSharedSnapshot(false), accept)
	if !ok3 || len(rows3) != 2 {
		t.Fatalf("expected 2 rows after DB update, got ok=%v len=%d", ok3, len(rows3))
	}
}

func TestSQLiteJSONSanitizerAndInf(t *testing.T) {
	if findSystemTool("/usr/bin/sqlite3", "sqlite3") == "" {
		t.Skip("sqlite3 not installed")
	}
	dbPath := filepath.Join(t.TempDir(), "inf.db")
	if out, err := exec.Command(sqlite3Path(), dbPath, "CREATE TABLE t (x REAL); INSERT INTO t VALUES (9e999), (-9e999), (42.5);").CombinedOutput(); err != nil {
		t.Fatalf("init db: %v: %s", err, out)
	}
	rows, err := sqliteQueryJSON(dbPath, "SELECT x FROM t ORDER BY rowid;", sqliteDefaultTimeout)
	if err != nil {
		t.Fatalf("sqliteQueryJSON failed on Infinity: %v", err)
	}
	isNaN := func(v any) bool {
		f, ok := v.(float64)
		return ok && math.IsNaN(f)
	}
	if len(rows) != 3 || !isNaN(rows[0]["x"]) || !isNaN(rows[1]["x"]) || rows[2]["x"] != 42.5 {
		t.Fatalf("unexpected rows: %+v", rows)
	}
	if _, ok := LocalDay(rows[0]["x"]); ok {
		t.Fatal("NaN from SQLite Inf must not resolve as Today() in LocalDay")
	}

	// Also verify sanitizer handles older sqlite3 bare Inf/-Inf/Infinity/NaN without touching strings.
	raw := `[{"a":Inf,"b":-Inf,"c":Infinity,"d":-Infinity,"e":NaN,"s":"Inf -Inf NaN \"Inf\""}]`
	var decoded []map[string]any
	dec := json.NewDecoder(newSQLiteJSONSanitizer(strings.NewReader(raw)))
	dec.UseNumber()
	if err := dec.Decode(&decoded); err != nil {
		t.Fatalf("sanitizer decode failed: %v", err)
	}
	for k, v := range decoded[0] {
		decoded[0][k] = normalizeSQLiteValue(v)
	}
	if len(decoded) != 1 || !isNaN(decoded[0]["a"]) || !isNaN(decoded[0]["e"]) || decoded[0]["s"] != `Inf -Inf NaN "Inf"` {
		t.Fatalf("unexpected sanitized output: %+v", decoded)
	}
}

func TestCursorIDEValuesCastTextAndBatched(t *testing.T) {
	home := setupIsolatedHome(t)
	realSQLite := findSystemTool("/usr/bin/sqlite3", "sqlite3")
	if realSQLite == "" {
		t.Skip("sqlite3 not installed")
	}
	dbPath := filepath.Join(home, ".config", "Cursor", "User", "globalStorage", "state.vscdb")
	if err := os.MkdirAll(filepath.Dir(dbPath), 0o755); err != nil {
		t.Fatal(err)
	}
	// Store UTF-8 email as BLOB to verify CAST(value AS TEXT) avoids mojibake.
	sql := `
CREATE TABLE ItemTable (key TEXT PRIMARY KEY, value BLOB);
INSERT INTO ItemTable VALUES ('cursorAuth/accessToken', CAST('tok-blob-123' AS BLOB));
INSERT INTO ItemTable VALUES ('cursorAuth/cachedEmail', CAST(X'C3BC406578616D706C652E636F6D' AS BLOB));
`
	if out, err := exec.Command(realSQLite, dbPath, sql).CombinedOutput(); err != nil {
		t.Fatalf("init vscdb: %v: %s", err, out)
	}

	wrapBin, countFile := makeCountingSQLite(t)
	prevBin := testSQLiteBin
	testSQLiteBin = wrapBin
	defer func() { testSQLiteBin = prevBin }()

	snap := NewSharedSnapshot(false)
	tok := cursorToken(snap, filepath.Join(home, "missing.json"), dbPath)
	email := cursorAccountName(snap, tok, dbPath)
	if tok != "tok-blob-123" || email != "ü@example.com" {
		t.Fatalf("got tok=%q email=%q", tok, email)
	}
	if calls := countLines(countFile); calls != 1 {
		t.Fatalf("expected 1 batched sqlite3 call for Cursor IDE values, got %d", calls)
	}
}

func TestPiLineMarkersSkipBareToolResult(t *testing.T) {
	for _, m := range piLineMarkers {
		if string(m) == `"toolResult"` {
			t.Fatal("piLineMarkers must not include bare \"toolResult\"")
		}
	}
	home := setupIsolatedHome(t)
	sessDir := filepath.Join(home, ".pi", "agent", "sessions")
	if err := os.MkdirAll(sessDir, 0o755); err != nil {
		t.Fatal(err)
	}
	nowISO := time.Now().UTC().Format(time.RFC3339)
	lines := strings.Join([]string{
		`{"type":"model_change","timestamp":"` + nowISO + `","provider":"anthropic","modelId":"claude-sonnet-4"}`,
		`{"type":"message","id":"tr-no-usage","timestamp":"` + nowISO + `","message":{"role":"toolResult","content":"huge blob without tokens"}}`,
		`{"type":"message","id":"tr-with-usage","timestamp":"` + nowISO + `","message":{"role":"toolResult","usage":{"input":77,"output":33}}}`,
	}, "\n") + "\n"
	if err := os.WriteFile(filepath.Join(sessDir, "s1.jsonl"), []byte(lines), 0o600); err != nil {
		t.Fatal(err)
	}
	rows, ok := ScanPiSessions(NewSharedSnapshot(false), func(provider, model string, entry map[string]any) bool {
		return provider == "anthropic"
	}, []string{sessDir})
	if !ok || len(rows) != 1 || rows[0].InputTokens != 77 || rows[0].OutputTokens != 33 {
		t.Fatalf("expected toolResult with usage to be counted, got ok=%v rows=%+v", ok, rows)
	}
}

func TestQwenPersistentIndexPreservesUndatedMtimeAndTailResumes(t *testing.T) {
	home := setupIsolatedHome(t)
	qwenDir := filepath.Join(home, ".qwen")
	chatDir := filepath.Join(qwenDir, "projects", "p1", "chats")
	if err := os.MkdirAll(chatDir, 0o755); err != nil {
		t.Fatal(err)
	}
	chatFile := filepath.Join(chatDir, "c1.jsonl")
	oldTime := time.Now().AddDate(0, 0, -2)
	oldDay := DateString(oldTime.Local())
	today := Today()

	// Undated user prompt + response dated via file mtime (2 days ago).
	line1 := `{"type":"user","uuid":"u1","sessionId":"s1"}` + "\n" +
		`{"type":"system","subtype":"ui_telemetry","uuid":"r1","sessionId":"s1","systemPayload":{"uiEvent":{"event.name":"qwen-code.api_response","auth_type":"qwen-oauth","model":"qwen3-coder","input_token_count":50,"output_token_count":10}}}` + "\n"
	if err := os.WriteFile(chatFile, []byte(line1), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.Chtimes(chatFile, oldTime, oldTime); err != nil {
		t.Fatal(err)
	}

	snap1 := loadQwenHarnessSnapshot()
	if !snap1.complete || len(snap1.byOwner["qwen"]) != 2 {
		t.Fatalf("first qwen scan failed: complete=%v rows=%+v", snap1.complete, snap1.byOwner["qwen"])
	}
	for _, r := range snap1.byOwner["qwen"] {
		if r.Day != oldDay {
			t.Fatalf("expected undated row on %s, got %s", oldDay, r.Day)
		}
	}

	// Append a new dated record today (mtime becomes today); historical undated rows must stay on oldDay.
	f, err := os.OpenFile(chatFile, os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	line2 := `{"type":"system","subtype":"ui_telemetry","uuid":"r2","sessionId":"s1","timestamp":"` + time.Now().UTC().Format(time.RFC3339) + `","systemPayload":{"uiEvent":{"event.name":"qwen-code.api_response","auth_type":"qwen-oauth","model":"qwen3-coder","input_token_count":90,"output_token_count":20}}}` + "\n"
	if _, err := f.WriteString(line2); err != nil {
		t.Fatal(err)
	}
	f.Close()

	snap2 := loadQwenHarnessSnapshot()
	if !snap2.complete || len(snap2.byOwner["qwen"]) != 3 {
		t.Fatalf("second qwen scan failed: complete=%v rows=%+v", snap2.complete, snap2.byOwner["qwen"])
	}
	oldCount, todayCount := 0, 0
	for _, r := range snap2.byOwner["qwen"] {
		if r.Day == oldDay {
			oldCount++
		} else if r.Day == today {
			todayCount++
		}
	}
	if oldCount != 2 || todayCount != 1 {
		t.Fatalf("undated historical rows were re-dated: oldCount=%d todayCount=%d rows=%+v", oldCount, todayCount, snap2.byOwner["qwen"])
	}
}

func TestVibeCatalogRoutesCachedSessions(t *testing.T) {
	home := filepath.Join(setupIsolatedHome(t), ".vibe")
	write := func(name, data string) {
		t.Helper()
		path := filepath.Join(home, name)
		if err := os.MkdirAll(filepath.Dir(path), 0755); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(path, []byte(data), 0644); err != nil {
			t.Fatal(err)
		}
	}
	for _, model := range []string{"mistral-5-0-flash", "flash", "shared", "foreign"} {
		dir := "logs/session/unified/" + model + "/"
		write(dir+"CURRENT", `{"generation":"g1"}`)
		write(dir+"meta.json", `{"config":{"active_model":"`+model+`"}}`)
		write(dir+"generations/g1/manifest.json", "{}")
		write(dir+"generations/g1/runtime-state.json", "{}")
		write(dir+"generations/g1/projection-state.json", `{"snapshot":{"session":{"createdAt":1700000000,"tokenUsage":{"inputTokens":42000}}}}`)
	}
	if rec := collectVibe(CollectOptions{}); rec["hasLocalStats"] != false {
		t.Fatalf("unknown models counted before the catalog arrived: %v", rec["modelUsage"])
	}
	write("model_catalog_cache.json", `{"account":{"payload":{"models":[
		{"id":"mistral-5-0-flash","label":"Flash","provider":null,"aliases":["flash","shared"]},
		{"id":"second","label":"Second","provider":"mistral","aliases":["shared"]},
		{"id":"foreign","label":"Foreign","provider":"other"}]}}}`)
	usage := mapToModelUsage(collectVibe(CollectOptions{})["modelUsage"])
	if len(usage) != 2 || usage["mistral-5-0-flash"]["inputTokens"] != 42000 || usage["flash"]["inputTokens"] != 42000 {
		t.Fatalf("expected only the catalog ID and its unique alias, got %v", usage)
	}
	write("config.toml", `[models.custom]
alias = "flash"
name = "my-local-model"
provider = "llamacpp"
[models.other]
name = "shared"
provider = "llamacpp"
`)
	usage = mapToModelUsage(collectVibe(CollectOptions{})["modelUsage"])
	local := mapToModelUsage(collectLocal(CollectOptions{})["modelUsage"])
	if usage["flash"] != nil || local["flash"]["inputTokens"] != 42000 || local["shared"]["inputTokens"] != 42000 {
		t.Fatalf("expected the configured alias and name fallback under Local, got Vibe %v, Local %v", usage, local)
	}
	write("config.toml", "[models.mistral-5-0-flash]\nprovider = \"llamacpp\"\n")
	if rec := collectVibe(CollectOptions{}); rec["hasLocalStats"] != false {
		t.Fatalf("Vibe counted a local override: %v", rec["modelUsage"])
	}
	if rec := collectLocal(CollectOptions{}); Number(rec["totalSessions"]) != 2 {
		t.Fatalf("local override missed catalog sessions: %v", rec["modelUsage"])
	}
}

func TestVibeIndexDeepEqualAndEACCES(t *testing.T) {
	// Uncomparable JSON id (slice) must not panic in vibeApplyProjectionOp.
	entries := []map[string]any{{"id": []any{1, 2}, "v": "old"}}
	entries, _ = vibeApplyProjectionOp(map[string]any{
		"op":    "replace_entry",
		"id":    []any{1, 2},
		"entry": map[string]any{"id": []any{1, 2}, "v": "new"},
	}, entries, nil)
	if len(entries) != 1 || entries[0]["v"] != "new" {
		t.Fatalf("replace_entry with slice id failed: %+v", entries)
	}
	entries, _ = vibeApplyProjectionOp(map[string]any{"op": "remove_entry", "id": []any{1, 2}}, entries, nil)
	if len(entries) != 0 {
		t.Fatalf("remove_entry with slice id failed: %+v", entries)
	}

	// Persistent index + EACCES detection on save_dir.
	home := setupIsolatedHome(t)
	saveDir := filepath.Join(home, ".vibe", "logs", "session")
	sessDir := filepath.Join(saveDir, "session_001")
	if err := os.MkdirAll(sessDir, 0o755); err != nil {
		t.Fatal(err)
	}
	meta := map[string]any{
		"start_time": float64(time.Now().Unix()),
		"config": map[string]any{
			"active_model": "mistral-medium-3.5",
			"models":       []any{map[string]any{"alias": "mistral-medium-3.5", "name": "mistral-vibe-cli-latest", "provider": "mistral"}},
		},
		"stats": map[string]any{"session_prompt_tokens": 120, "session_completion_tokens": 40},
	}
	if err := WriteJSON(filepath.Join(sessDir, "meta.json"), meta); err != nil {
		t.Fatal(err)
	}
	snap1 := loadVibeHarnessSnapshot()
	if !snap1.complete || len(snap1.byOwner["vibe"]) != 1 || snap1.byOwner["vibe"][0].InputTokens != 120 {
		t.Fatalf("vibe scan failed: complete=%v rows=%+v", snap1.complete, snap1.byOwner["vibe"])
	}
	if !fileExists(diskIndexPath("vibe-index", resolvePath(saveDir)+"\x00session")) {
		t.Fatal("expected vibe persistent index file to be created")
	}

	if os.Geteuid() != 0 {
		if err := os.Chmod(saveDir, 0o000); err != nil {
			t.Fatal(err)
		}
		defer os.Chmod(saveDir, 0o755)
		snap2 := loadVibeHarnessSnapshot()
		if snap2.complete {
			t.Fatal("expected unreadable vibe save_dir to set complete=false")
		}
	}
}

func TestCodexSchemaV9And64BitIno(t *testing.T) {
	if CodexRolloutSchema != 9 {
		t.Fatalf("expected CodexRolloutSchema=9, got %d", CodexRolloutSchema)
	}
	cachePath := filepath.Join(t.TempDir(), "codex-cache.json")
	const bigDev uint64 = 18446744073709551000
	const bigIno uint64 = 9007199254740993 // 2^53 + 1
	raw := `{"schemaVersion":9,"zone":` + mustJSON(currentZoneKey()) + `,"files":{"/tmp/r.jsonl":{"mtime":100.5,"size":10,"provider":"openai","session":"s1","days":{"2026-12-27":{"gpt-5":[100,40,20,5,2]}},"resume":{"file":[18446744073709551000,9007199254740993],"offset":10,"head":"abc","model":"gpt-5","meta":true,"typed":true}}}}`
	if err := os.WriteFile(cachePath, []byte(raw), 0o600); err != nil {
		t.Fatal(err)
	}
	loaded, _, _ := loadCodexCache(cachePath, true, 0)
	rec := loaded["/tmp/r.jsonl"]
	if rec == nil || rec.Resume == nil || rec.Resume.Dev != bigDev || rec.Resume.Ino != bigIno {
		t.Fatalf("64-bit dev/ino truncated: rec=%+v", rec)
	}
	if got := rec.Days["2026-12-27"]["gpt-5"]; got != [5]int64{100, 40, 20, 5, 2} {
		t.Fatalf("populated days mismatch: got %+v", got)
	}
}

func mustJSON(v any) string {
	b, _ := json.Marshal(v)
	return string(b)
}

func TestTimezonesProtoOverflowKimiGrokbotUTF8SyntheticHermesLazyCreds(t *testing.T) {
	// 1. parseISO colonless offset (+0200)
	ts, ok := parseISO("2026-12-27T10:00:00+0200")
	if !ok || ts.UTC().Format(time.RFC3339) != "2026-12-27T08:00:00Z" {
		t.Fatalf("parseISO +0200 failed: ok=%v ts=%v", ok, ts)
	}

	// 2. LimitWindowOpen parses naive ISO as UTC even when time.Local is UTC+9
	prevLocal := time.Local
	time.Local = time.FixedZone("JST", 9*3600)
	now := time.Date(2026, 12, 27, 9, 30, 0, 0, time.UTC)
	open := LimitWindowOpen(map[string]any{"resetsAt": "2026-12-27T10:00:00"}, now)
	time.Local = prevLocal
	if !open {
		t.Fatal("naive future UTC resetsAt treated as expired")
	}

	// 3. protoFields huge varint length must not panic/OOM
	crafted := []byte{0x0a, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x7f}
	if fields := protoFields(crafted); len(fields) != 0 {
		t.Fatalf("expected empty fields on overflowing length, got %+v", fields)
	}

	// 4. opencode resetInSec overflow guard
	lims := opencodeParseUsage(map[string]any{
		"rollingUsage": map[string]any{"usagePercent": 10.0, "resetInSec": 1e15},
	})
	if len(lims) != 1 || lims[0]["resetsAt"] != "" {
		t.Fatalf("expected empty resetsAt on huge resetInSec, got %+v", lims)
	}

	// 5. kimiResetAt skips numeric 0
	if got := kimiResetAt(map[string]any{"reset_at": 0}); got != "" {
		t.Fatalf("expected empty resetAt for 0, got %q", got)
	}
	if got := kimiResetAt(map[string]any{"reset_at": 0, "resetAt": "2026-12-28T00:00:00Z"}); got == "" {
		t.Fatal("expected kimiResetAt to fall through to resetAt after 0")
	}

	// 6. grokbot rejects --auth-path and --api-base-url
	if _, err := ParseCollectArgs("grokbot", []string{"--auth-path", "/tmp/a"}); err == nil {
		t.Fatal("grokbot should reject --auth-path")
	}
	if _, err := ParseCollectArgs("grokbot", []string{"--api-base-url", "https://example.com"}); err == nil {
		t.Fatal("grokbot should reject --api-base-url")
	}

	// 7. truncateRunes preserves valid UTF-8
	trunc := truncateRunes("测试中文字符串长度截断", 4)
	if trunc != "测试中文" || !utf8.ValidString(trunc) {
		t.Fatalf("truncateRunes corrupted UTF-8: %q", trunc)
	}

	// 8. Lazy credentials do not invoke sqlite3 when env key is set
	home := setupIsolatedHome(t)
	ocDir := filepath.Join(home, ".local", "share", "opencode")
	_ = os.MkdirAll(ocDir, 0o755)
	_ = os.WriteFile(filepath.Join(ocDir, "opencode.db"), []byte("not-a-db"), 0o600)
	wrapBin, countFile := makeCountingSQLite(t)
	prevBin := testSQLiteBin
	testSQLiteBin = wrapBin
	defer func() { testSQLiteBin = prevBin }()

	t.Setenv("DEEPSEEK_API_KEY", "ds-env-key")
	t.Setenv("FIREWORKS_API_KEY", "fw-env-key")
	t.Setenv("OPENROUTER_API_KEY", "or-env-key")
	if deepseekAPIKey(nil) != "ds-env-key" {
		t.Fatal("deepseek env key failed")
	}
	if k, _ := fireworksCredentialsWithSnap(nil, filepath.Join(home, "no.ini")); k != "fw-env-key" {
		t.Fatal("fireworks env key failed")
	}
	if openrouterAPIKey(nil, nil) != "or-env-key" {
		t.Fatal("openrouter env key failed")
	}
	if calls := countLines(countFile); calls != 0 {
		t.Fatalf("lazy credentials spawned sqlite3 %d times despite env keys", calls)
	}

	// 9. dshLogLines unreadable .zstd returns complete=false
	if os.Geteuid() != 0 {
		zst := filepath.Join(t.TempDir(), "unreadable.zstd")
		_ = os.WriteFile(zst, []byte("abc"), 0o000)
		defer os.Chmod(zst, 0o600)
		if _, ok := dshLogLines(zst); ok {
			t.Fatal("unreadable .zstd should return complete=false")
		}
	}

	// 10. Hermes partial-failure rollback (missing messages table must not leak sessions rows)
	testSQLiteBin = prevBin
	if findSystemTool("/usr/bin/sqlite3", "sqlite3") != "" {
		hDir := filepath.Join(home, ".hermes")
		_ = os.MkdirAll(hDir, 0o755)
		hDB := filepath.Join(hDir, "state.db")
		if out, err := exec.Command(sqlite3Path(), hDB, "CREATE TABLE sessions (id TEXT, started_at REAL, model TEXT); INSERT INTO sessions VALUES ('s1', 1735000000, 'hermes-3');").CombinedOutput(); err != nil {
			t.Fatalf("init hermes db: %v: %s", err, out)
		}
		hSnap := loadHermesHarnessSnapshot()
		if len(hSnap.unreadable) == 0 || len(hSnap.byOwner["hermes"]) != 0 {
			t.Fatalf("hermes leaked partial rows on messages failure: unreadable=%v rows=%+v", hSnap.unreadable, hSnap.byOwner["hermes"])
		}
	}
}

func TestOpenCodeIncrementalSyncOnActiveChat(t *testing.T) {
	home := setupIsolatedHome(t)
	realSQLite := findSystemTool("/usr/bin/sqlite3", "sqlite3")
	if realSQLite == "" {
		t.Skip("sqlite3 not installed")
	}
	ocDir := filepath.Join(home, ".local", "share", "opencode")
	if err := os.MkdirAll(ocDir, 0o755); err != nil {
		t.Fatal(err)
	}
	dbPath := filepath.Join(ocDir, "opencode.db")
	nowMs := time.Now().UnixMilli()
	msg1, _ := json.Marshal(map[string]any{
		"role": "assistant", "providerID": "anthropic", "modelID": "claude-sonnet-4",
		"tokens": map[string]any{"input": 100, "output": 40}, "time": map[string]any{"created": nowMs},
	})
	initSQL := `
PRAGMA journal_mode=WAL;
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT, time_created INTEGER);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, time_updated INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL, ` + Str(nowMs-1000) + `);
INSERT INTO message VALUES ('m1', 's1', ` + Str(nowMs) + `, ` + Str(nowMs) + `, ` + sqlQuote(string(msg1)) + `);
`
	if out, err := exec.Command(realSQLite, dbPath, initSQL).CombinedOutput(); err != nil {
		t.Fatalf("init db: %v: %s", err, out)
	}
	accept := func(provider, model string, entry map[string]any) bool { return provider == "anthropic" }
	rows1, ok1 := ScanOpenCode(NewSharedSnapshot(false), accept)
	if !ok1 || len(rows1) != 1 || rows1[0].InputTokens != 100 {
		t.Fatalf("cold scan failed: ok=%v rows=%+v", ok1, rows1)
	}

	// Simulate active chat: insert m2 and edit m1's time_updated+data, plus verify deletion drops rows.
	msg1Edited, _ := json.Marshal(map[string]any{
		"role": "assistant", "providerID": "anthropic", "modelID": "claude-sonnet-4",
		"tokens": map[string]any{"input": 150, "output": 60}, "time": map[string]any{"created": nowMs},
	})
	msg2, _ := json.Marshal(map[string]any{
		"role": "assistant", "providerID": "anthropic", "modelID": "claude-sonnet-4",
		"tokens": map[string]any{"input": 200, "output": 80}, "time": map[string]any{"created": nowMs + 10},
	})
	updSQL := `
UPDATE message SET time_updated = ` + Str(nowMs+5) + `, data = ` + sqlQuote(string(msg1Edited)) + ` WHERE id = 'm1';
INSERT INTO message VALUES ('m2', 's1', ` + Str(nowMs+10) + `, ` + Str(nowMs+10) + `, ` + sqlQuote(string(msg2)) + `);
`
	if out, err := exec.Command(realSQLite, dbPath, updSQL).CombinedOutput(); err != nil {
		t.Fatalf("update db: %v: %s", err, out)
	}
	rows2, ok2 := ScanOpenCode(NewSharedSnapshot(false), accept)
	if !ok2 || len(rows2) != 2 {
		t.Fatalf("incremental update failed: ok=%v rows=%+v", ok2, rows2)
	}
	var sumIn int64
	for _, r := range rows2 {
		sumIn += r.InputTokens
	}
	if sumIn != 350 {
		t.Fatalf("expected sumIn=350 after incremental edit+insert, got %d", sumIn)
	}

	// Delete m1 and verify incremental sync removes it.
	if out, err := exec.Command(realSQLite, dbPath, `DELETE FROM message WHERE id = 'm1';`).CombinedOutput(); err != nil {
		t.Fatalf("delete row: %v: %s", err, out)
	}
	rows3, ok3 := ScanOpenCode(NewSharedSnapshot(false), accept)
	if !ok3 || len(rows3) != 1 || rows3[0].InputTokens != 200 {
		t.Fatalf("incremental delete failed: ok=%v rows=%+v", ok3, rows3)
	}
}

func TestPiPersistentDiskIndex(t *testing.T) {
	home := setupIsolatedHome(t)
	sessDir := filepath.Join(home, ".pi", "agent", "sessions")
	if err := os.MkdirAll(sessDir, 0o755); err != nil {
		t.Fatal(err)
	}
	nowISO := time.Now().UTC().Format(time.RFC3339)
	p := filepath.Join(sessDir, "s1.jsonl")
	line := `{"type":"message","id":"m1","timestamp":"` + nowISO + `","message":{"role":"assistant","provider":"anthropic","model":"claude-sonnet-4","usage":{"input":42,"output":18}}}` + "\n"
	if err := os.WriteFile(p, []byte(line), 0o600); err != nil {
		t.Fatal(err)
	}
	accept := func(provider, model string, entry map[string]any) bool { return provider == "anthropic" }
	rows1, ok1 := ScanPiSessions(NewSharedSnapshot(false), accept, []string{sessDir})
	if !ok1 || len(rows1) != 1 || rows1[0].InputTokens != 42 {
		t.Fatalf("first pi scan failed: ok=%v rows=%+v", ok1, rows1)
	}
	if !fileExists(diskIndexPath("pi-index", resolvePath(sessDir))) {
		t.Fatal("expected pi persistent disk index to be written")
	}
	// Second scan with fresh SharedSnapshot must hit disk index cleanly.
	rows2, ok2 := ScanPiSessions(NewSharedSnapshot(false), accept, []string{sessDir})
	if !ok2 || len(rows2) != 1 || rows2[0].InputTokens != 42 {
		t.Fatalf("second pi scan failed: ok=%v rows=%+v", ok2, rows2)
	}
}

func TestRunUpdateLocalAndCodexRace(t *testing.T) {
	home := setupIsolatedHome(t)
	codexDir := filepath.Join(home, ".codex")
	if err := os.MkdirAll(codexDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(codexDir, "config.toml"), []byte("model_provider = \"local\"\n[model_providers.local]\nbase_url = \"http://127.0.0.1:11434/v1\"\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	// Exercise Agents["local"] and Agents["codex"] concurrently against one shared
	// snapshot so -race always tests Snapshot.getCodexURLs() regardless of OMARCHY_PATH.
	snap := NewSharedSnapshot(false)
	var wg sync.WaitGroup
	errs := make(chan error, 2)
	for _, name := range []string{"local", "codex"} {
		wg.Add(1)
		go func(agent string) {
			defer wg.Done()
			rec, err := Agents[agent](CollectOptions{Snapshot: snap})
			if err != nil {
				errs <- err
				return
			}
			if Str(rec["id"]) != agent {
				errs <- os.ErrInvalid
			}
		}(name)
	}
	wg.Wait()
	close(errs)
	for err := range errs {
		t.Fatalf("concurrent local/codex collector failed: %v", err)
	}
}

func TestOpenCodeBooleanJSONNotCoerced(t *testing.T) {
	home := setupIsolatedHome(t)
	realSQLite := findSystemTool("/usr/bin/sqlite3", "sqlite3")
	if realSQLite == "" {
		t.Skip("sqlite3 not installed")
	}
	ocDir := filepath.Join(home, ".local", "share", "opencode")
	if err := os.MkdirAll(ocDir, 0o755); err != nil {
		t.Fatal(err)
	}
	dbPath := filepath.Join(ocDir, "opencode.db")
	nowMs := time.Now().UnixMilli()
	badMsg := `{"role":"assistant","providerID":"anthropic","modelID":"claude-sonnet-4","tokens":{"input":true,"output":true,"cache":{"read":true,"write":true}},"cost":true,"time":{"created":` + Str(nowMs) + `}}`
	initSQL := `
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT, time_created INTEGER);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL, ` + Str(nowMs-1000) + `);
INSERT INTO message VALUES ('m1', 's1', ` + Str(nowMs) + `, ` + sqlQuote(badMsg) + `);
`
	if out, err := exec.Command(realSQLite, dbPath, initSQL).CombinedOutput(); err != nil {
		t.Fatalf("init db: %v: %s", err, out)
	}
	rows, ok := ScanOpenCode(NewSharedSnapshot(false), func(provider, model string, entry map[string]any) bool {
		return provider == "anthropic"
	})
	if !ok {
		t.Fatal("ScanOpenCode incomplete")
	}
	for _, r := range rows {
		if r.InputTokens != 0 || r.OutputTokens != 0 || r.CacheRead != 0 || r.CacheWrite != 0 || r.Cost != 0 {
			t.Fatalf("boolean JSON coerced into usage counts: %+v", r)
		}
	}
}

func TestParseISOUTCBareDateLocalTimezone(t *testing.T) {
	prevLocal := time.Local
	time.Local = time.FixedZone("EDT", -4*3600)
	defer func() { time.Local = prevLocal }()

	ts, ok := parseISOUTC("2026-04-15")
	if !ok {
		t.Fatal("parseISOUTC failed on bare date")
	}
	if got := DateString(ts.Local()); got != "2026-04-15" {
		t.Fatalf("bare date shifted in UTC-minus zone: got %s, want 2026-04-15", got)
	}
}

func TestClaudeDanglingSymlinkAndDeltaJournal(t *testing.T) {
	home := setupIsolatedHome(t)
	projects := filepath.Join(home, ".claude", "projects", "proj1")
	if err := os.MkdirAll(projects, 0o755); err != nil {
		t.Fatal(err)
	}
	// #18625: dangling symlink, symlink loop, and FIFO .jsonl must not block or mark scan incomplete.
	if err := os.Symlink(filepath.Join(projects, "does-not-exist.jsonl"), filepath.Join(projects, "broken.jsonl")); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(filepath.Join(projects, "loop-a.jsonl"), filepath.Join(projects, "loop-b.jsonl")); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(filepath.Join(projects, "loop-b.jsonl"), filepath.Join(projects, "loop-a.jsonl")); err != nil {
		t.Fatal(err)
	}
	notDir := filepath.Join(projects, "not-a-dir")
	if err := os.WriteFile(notDir, []byte("x"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(filepath.Join(notDir, "child.jsonl"), filepath.Join(projects, "enotdir.jsonl")); err != nil {
		t.Fatal(err)
	}
	if err := syscall.Mkfifo(filepath.Join(projects, "pipe.jsonl"), 0o600); err != nil {
		t.Fatal(err)
	}
	nowISO := time.Now().UTC().Format(time.RFC3339)
	mkLine := func(id string, inTok, outTok int) string {
		return `{"type":"assistant","timestamp":"` + nowISO + `","sessionId":"s1","uuid":"` + id + `","message":{"id":"` + id + `","model":"claude-sonnet-4","usage":{"input_tokens":` + strconv.Itoa(inTok) + `,"output_tokens":` + strconv.Itoa(outTok) + `}}}` + "\n"
	}
	f1 := filepath.Join(projects, "a.jsonl")
	f2 := filepath.Join(projects, "b.jsonl")
	f3 := filepath.Join(projects, "c.jsonl")
	_ = os.WriteFile(f1, []byte(mkLine("m1", 100, 10)), 0o600)
	_ = os.WriteFile(f2, []byte(mkLine("m2", 200, 20)), 0o600)
	_ = os.WriteFile(f3, []byte(mkLine("m3", 300, 30)), 0o600)

	projRoot := filepath.Join(home, ".claude", "projects")
	rows1, ok1 := ClaudeCodeUsage(nil, "claude", projRoot, "", true, false)
	if !ok1 {
		t.Fatal("#18625 regression: dangling symlink marked Claude scan incomplete")
	}
	sumIn := func(rows []UsageRow) int64 {
		var s int64
		for _, r := range rows {
			s += r.InputTokens
		}
		return s
	}
	if got := sumIn(rows1); got != 600 {
		t.Fatalf("cold scan sumIn=%d, want 600", got)
	}

	idxPath, err := ClaudeCodeIndexPath(projRoot)
	if err != nil {
		t.Fatal(err)
	}
	baseBefore, err := os.Stat(idxPath)
	if err != nil {
		t.Fatal(err)
	}

	// #24168: append to one active file; base index must NOT be rewritten, delta journal records update.
	f, err := os.OpenFile(f1, os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	_, _ = f.WriteString(mkLine("m1b", 50, 5))
	f.Close()

	rows2, ok2 := ClaudeCodeUsage(nil, "claude", projRoot, "", true, false)
	if !ok2 || sumIn(rows2) != 650 {
		t.Fatalf("delta append scan failed: ok=%v sumIn=%d", ok2, sumIn(rows2))
	}
	baseAfter, err := os.Stat(idxPath)
	if err != nil {
		t.Fatal(err)
	}
	if !os.SameFile(baseBefore, baseAfter) || baseAfter.ModTime() != baseBefore.ModTime() {
		t.Fatal("#24168 regression: base Claude index was rewritten on single-file append")
	}
	if !fileExists(claudeDeltaPath(idxPath)) {
		t.Fatal("expected Claude delta journal to be created")
	}

	// Warm reload must replay delta journal cleanly.
	rows3, ok3 := ClaudeCodeUsage(nil, "claude", projRoot, "", true, false)
	if !ok3 || sumIn(rows3) != 650 {
		t.Fatalf("delta replay failed: ok=%v sumIn=%d", ok3, sumIn(rows3))
	}

	// Delete f3 -> tombstone in delta, base still untouched.
	_ = os.Remove(f3)
	rows4, ok4 := ClaudeCodeUsage(nil, "claude", projRoot, "", true, false)
	if !ok4 || sumIn(rows4) != 350 {
		t.Fatalf("delta deletion failed: ok=%v sumIn=%d", ok4, sumIn(rows4))
	}
	baseAfterDel, _ := os.Stat(idxPath)
	if !os.SameFile(baseBefore, baseAfterDel) || baseAfterDel.ModTime() != baseBefore.ModTime() {
		t.Fatal("base Claude index rewritten on single-file delete")
	}

	// Stale-generation delta entries and unterminated trailing lines must be ignored.
	df, err := os.OpenFile(claudeDeltaPath(idxPath), os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	_, _ = df.WriteString(`{"g":"stale-gen","p":` + mustJSON(f2) + `,"e":null}` + "\n" + `{"g":"partial","p":` + mustJSON(f1) + `,"e":null}`)
	df.Close()
	rows4b, ok4b := ClaudeCodeUsage(nil, "claude", projRoot, "", true, false)
	if !ok4b || sumIn(rows4b) != 350 {
		t.Fatalf("stale-gen/partial delta line corrupted state: ok=%v sumIn=%d (want 350)", ok4b, sumIn(rows4b))
	}

	// reread=true compacts base index and removes delta journal.
	rows5, ok5 := ClaudeCodeUsage(nil, "claude", projRoot, "", true, true)
	if !ok5 || sumIn(rows5) != 350 {
		t.Fatalf("compaction reread failed: ok=%v sumIn=%d", ok5, sumIn(rows5))
	}
	if fileExists(claudeDeltaPath(idxPath)) {
		t.Fatal("expected delta journal to be removed after compaction")
	}
}

func TestDSHUndatedMidnightRolloverAndInodeSwap(t *testing.T) {
	home := setupIsolatedHome(t)
	sessDir := filepath.Join(home, ".dsh", "sessions", "s1")
	if err := os.MkdirAll(sessDir, 0o755); err != nil {
		t.Fatal(err)
	}
	logPath := filepath.Join(sessDir, "session.jsonl")
	content := strings.Join([]string{
		`{"type":"session","id":"s1"}`,
		`{"type":"request/header","data":{"header":{"config":{"provider":"deepseek","model":"deepseek-chat"}}}}`,
		`{"type":"assistant/message","data":{"turn":"1","step":"1","usage":{"inputTokens":123,"outputTokens":45}}}`,
	}, "\n") + "\n"
	if err := os.WriteFile(logPath, []byte(content), 0o600); err != nil {
		t.Fatal(err)
	}
	accept := func(provider, model string, entry map[string]any) bool { return provider == "deepseek" }
	rows1, ok1 := ScanDSHSessions(nil, accept)
	if !ok1 || len(rows1) != 1 || rows1[0].Day != Today() || rows1[0].InputTokens != 123 {
		t.Fatalf("first DSH scan failed: ok=%v rows=%+v", ok1, rows1)
	}
	idxPath := diskIndexPath("dsh-index", resolvePath(filepath.Join(home, ".dsh", "sessions")))
	loaded := loadDiskIndex[dshIndexEntry](idxPath, dshIndexVersion, currentZoneKey())
	if len(loaded[logPath].Slots) != 1 || !loaded[logPath].Slots[0].Undated {
		t.Fatalf("expected Undated=true in DSH disk index, got %+v", loaded[logPath])
	}

	info, err := os.Stat(logPath)
	if err != nil {
		t.Fatal(err)
	}
	mt := info.ModTime()
	altContent := strings.Replace(content, "123", "789", 1)
	tmpPath := filepath.Join(sessDir, "session.tmp")
	if err := os.WriteFile(tmpPath, []byte(altContent), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.Chtimes(tmpPath, mt, mt); err != nil {
		t.Fatal(err)
	}
	if err := os.Rename(tmpPath, logPath); err != nil {
		t.Fatal(err)
	}
	rows2, ok2 := ScanDSHSessions(nil, accept)
	if !ok2 || len(rows2) != 1 || rows2[0].InputTokens != 789 {
		t.Fatalf("DSH inode swap missed updated content: ok=%v rows=%+v", ok2, rows2)
	}
}

func TestParseDotenvSkipsFIFOAndQwenEnvGate(t *testing.T) {
	home := setupIsolatedHome(t)
	fifo := filepath.Join(home, ".env")
	if err := syscall.Mkfifo(fifo, 0o600); err != nil {
		t.Skipf("mkfifo unsupported: %v", err)
	}
	done := make(chan map[string]string, 1)
	go func() {
		done <- ParseDotenv(fifo)
	}()
	select {
	case got := <-done:
		if len(got) != 0 {
			t.Fatalf("expected empty map for FIFO, got %+v", got)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("#21515 regression: ParseDotenv blocked on FIFO")
	}
	t.Setenv("PATH", t.TempDir())
	for _, p := range qwenEnvFiles(filepath.Join(home, ".qwen")) {
		if p == fifo {
			t.Fatal("#21515 regression: qwenEnvFiles included ~/.env when Qwen is not installed")
		}
	}
}

func TestAgyUsageKillsChildProcessGroup(t *testing.T) {
	tmp := t.TempDir()
	pidFile := filepath.Join(tmp, "child.pid")
	fakeAgy := filepath.Join(tmp, "agy")
	script := "#!/bin/sh\nsleep 300 >/dev/null 2>&1 &\necho $! > \"" + pidFile + "\"\necho '{\"models\":[]}'\n"
	if err := os.WriteFile(fakeAgy, []byte(script), 0o755); err != nil {
		t.Fatal(err)
	}
	_, _ = agyRunUsage(fakeAgy, "", false)
	raw, err := os.ReadFile(pidFile)
	if err != nil {
		t.Fatalf("fake agy did not record child pid: %v", err)
	}
	pid, err := strconv.Atoi(strings.TrimSpace(string(raw)))
	if err != nil || pid <= 0 {
		t.Fatalf("bad child pid %q", string(raw))
	}
	if waitChildDeadOrZombie(t, pid, 1*time.Second) {
		return
	}
	_ = syscall.Kill(pid, syscall.SIGKILL)
	t.Fatalf("#22455 regression: child pid %d survived agyRunUsage", pid)
}

func TestCopilotQuotaRemainingFallback(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		_, _ = w.Write([]byte(`{
			"copilot_plan": "individual_pro",
			"quota_reset_date_utc": "2027-01-01T00:00:00Z",
			"quota_snapshots": {
				"premium_interactions": {
					"entitlement": 200,
					"credits_used": 0,
					"remaining": 199,
					"quota_remaining": 199.9,
					"unlimited": false
				}
			}
		}`))
	}))
	defer srv.Close()

	prevURL := copilotQuotaURL
	copilotQuotaURL = srv.URL
	defer func() { copilotQuotaURL = prevURL }()

	got := copilotAskQuota("tok")
	used, _ := got["used"].(float64)
	if got["available"] != true || math.Abs(used-0.1) > 1e-9 {
		t.Fatalf("#23462 regression: expected fractional used=0.1 from quota_remaining over integer remaining, got %+v", got)
	}
}

func TestQwenMidFileRewriteInvalidatesTailResume(t *testing.T) {
	home := setupIsolatedHome(t)
	chatDir := filepath.Join(home, ".qwen", "projects", "p1", "chats")
	if err := os.MkdirAll(chatDir, 0o755); err != nil {
		t.Fatal(err)
	}
	chatFile := filepath.Join(chatDir, "c1.jsonl")
	nowISO := time.Now().UTC().Format(time.RFC3339)
	pad := strings.Repeat("x", 5000)
	mkRec := func(id string, inTok int) string {
		return `{"type":"system","subtype":"ui_telemetry","uuid":"` + id + `","sessionId":"s1","timestamp":"` + nowISO + `","pad":"` + pad + `","systemPayload":{"uiEvent":{"event.name":"qwen-code.api_response","auth_type":"qwen-oauth","model":"qwen3-coder","input_token_count":` + strconv.Itoa(inTok) + `,"output_token_count":10}}}` + "\n"
	}
	if err := os.WriteFile(chatFile, []byte(mkRec("r1", 100)), 0o600); err != nil {
		t.Fatal(err)
	}
	snap1 := loadQwenHarnessSnapshot()
	if !snap1.complete || len(snap1.byOwner["qwen"]) != 1 || snap1.byOwner["qwen"][0].InputTokens != 100 {
		t.Fatalf("first qwen scan failed: %+v", snap1.byOwner["qwen"])
	}
	rewritten := mkRec("r1", 250) + mkRec("r2", 50)
	if err := os.WriteFile(chatFile, []byte(rewritten), 0o600); err != nil {
		t.Fatal(err)
	}
	snap2 := loadQwenHarnessSnapshot()
	var sumIn int64
	for _, r := range snap2.byOwner["qwen"] {
		sumIn += r.InputTokens
	}
	if !snap2.complete || sumIn != 300 {
		t.Fatalf("qwen mid-file rewrite not detected: complete=%v sumIn=%d (want 300)", snap2.complete, sumIn)
	}
}

func TestAgyTranscriptTopLevelTokensWithoutModelOrUsage(t *testing.T) {
	tr := filepath.Join(t.TempDir(), "transcript.jsonl")
	nowISO := time.Now().UTC().Format(time.RFC3339)
	line := `{"timestamp":"` + nowISO + `","input_tokens":150,"output_tokens":45}` + "\n"
	if err := os.WriteFile(tr, []byte(line), 0o600); err != nil {
		t.Fatal(err)
	}
	buckets, err := scanAgyTranscriptFile(tr)
	if err != nil {
		t.Fatal(err)
	}
	if len(buckets) != 1 || buckets[0].Model != "unknown" || buckets[0].Counts[0] != 150 || buckets[0].Counts[1] != 45 {
		t.Fatalf("top-level input_tokens/output_tokens step dropped: %+v", buckets)
	}
}

func waitChildDeadOrZombie(t *testing.T, pid int, timeout time.Duration) bool {
	t.Helper()
	isGoneOrZombie := func(p int) bool {
		if err := syscall.Kill(p, 0); err != nil {
			return true
		}
		if status, err := os.ReadFile("/proc/" + strconv.Itoa(p) + "/status"); err == nil {
			for _, line := range strings.Split(string(status), "\n") {
				if strings.HasPrefix(line, "State:") && strings.Contains(line, "Z") {
					return true
				}
			}
		}
		return false
	}
	deadline := time.Now().Add(timeout)
	for time.Now().Before(deadline) {
		if isGoneOrZombie(pid) {
			return true
		}
		time.Sleep(20 * time.Millisecond)
	}
	return isGoneOrZombie(pid)
}

func TestAgyUsageKillsInheritedStdioChildBeforeWait(t *testing.T) {
	tmp := t.TempDir()
	pidFile := filepath.Join(tmp, "child.pid")
	fakeAgy := filepath.Join(tmp, "agy")
	script := "#!/bin/bash\nsleep 300 &\necho \"$!\" > \"" + pidFile + "\"\necho '{\"status\":\"SUCCESS\",\"command\":{\"data\":{\"models\":[{\"label\":\"Gemini\",\"remainingFraction\":0.75}]}}}'\n"
	if err := os.WriteFile(fakeAgy, []byte(script), 0o755); err != nil {
		t.Fatal(err)
	}
	data, kind := agyRunUsage(fakeAgy, "", false)
	raw, err := os.ReadFile(pidFile)
	if err != nil {
		t.Fatalf("fake agy did not record child pid: %v", err)
	}
	pid, err := strconv.Atoi(strings.TrimSpace(string(raw)))
	if err != nil || pid <= 0 {
		t.Fatalf("bad child pid %q", string(raw))
	}
	if !waitChildDeadOrZombie(t, pid, 1*time.Second) {
		_ = syscall.Kill(pid, syscall.SIGKILL)
		t.Fatalf("inherited-stdio child pid %d survived agyRunUsage", pid)
	}
	if kind != "" || data == nil {
		t.Fatalf("agyRunUsage failed when child inherited stdio (WaitDelay before PGID kill): kind=%q data=%+v", kind, data)
	}
}

func TestCodexRPCKillsChildGroupWhenServerExitsEarly(t *testing.T) {
	home := setupIsolatedHome(t)
	codexHome := filepath.Join(home, ".codex")
	if err := os.MkdirAll(codexHome, 0o700); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(codexHome, "auth.json"), []byte(`{"tokens":{"access_token":"tok"}}`), 0o600); err != nil {
		t.Fatal(err)
	}
	tmp := t.TempDir()
	pidFile := filepath.Join(tmp, "child.pid")
	fakeCodex := filepath.Join(tmp, "codex")
	script := "#!/bin/bash\nsleep 300 >/dev/null 2>&1 &\necho \"$!\" > \"" + pidFile + "\"\necho \"boom\" >&2\nexit 1\n"
	if err := os.WriteFile(fakeCodex, []byte(script), 0o755); err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", tmp+string(os.PathListSeparator)+os.Getenv("PATH"))

	res := fetchCodexRPC(codexHome, true)
	raw, err := os.ReadFile(pidFile)
	if err != nil {
		t.Fatalf("fake codex did not record child pid: %v", err)
	}
	pid, err := strconv.Atoi(strings.TrimSpace(string(raw)))
	if err != nil || pid <= 0 {
		t.Fatalf("bad child pid %q", string(raw))
	}
	if !waitChildDeadOrZombie(t, pid, 1*time.Second) {
		_ = syscall.Kill(pid, syscall.SIGKILL)
		t.Fatalf("child pid %d survived fetchCodexRPC after server exited", pid)
	}
	if !strings.Contains(Str(res["authHelpText"]), "boom") {
		t.Fatalf("expected stderr detail in authHelpText, got %+v", res)
	}
}

func TestCodexProviderURLsSubprocessHelper(t *testing.T) {
	if os.Getenv("OMARCHY_TEST_CODEX_PROVIDER_SUBPROC") != "1" {
		return
	}
	if ready := os.Getenv("OMARCHY_TEST_READY_FILE"); ready != "" {
		_ = os.WriteFile(ready, []byte("1"), 0o600)
	}
	_ = CodexProviderURLs()
}

func TestCodexProviderURLsConcurrentUpdatesPreserveHomes(t *testing.T) {
	exe, err := os.Executable()
	if err != nil {
		t.Fatal(err)
	}
	writeCodexCfg := func(dir, name, url string) {
		t.Helper()
		if err := os.MkdirAll(dir, 0o755); err != nil {
			t.Fatal(err)
		}
		cfg := "[model_providers." + name + "]\nbase_url = \"" + url + "\"\n"
		if err := os.WriteFile(filepath.Join(dir, "config.toml"), []byte(cfg), 0o600); err != nil {
			t.Fatal(err)
		}
	}
	spawn := func(stateHome, codexHome, readyFile string) *exec.Cmd {
		cmd := exec.Command(exe, "-test.run=^TestCodexProviderURLsSubprocessHelper$")
		env := append(os.Environ(),
			"OMARCHY_TEST_CODEX_PROVIDER_SUBPROC=1",
			"XDG_STATE_HOME="+stateHome,
			"CODEX_HOME="+codexHome,
		)
		if readyFile != "" {
			env = append(env, "OMARCHY_TEST_READY_FILE="+readyFile)
		}
		cmd.Env = env
		return cmd
	}

	// 1. Deterministic lock serialization: hold local-codex-providers.json.lock
	// while a child runs CodexProviderURLs, write a sibling home entry under the
	// lock, release, and verify both homes survive.
	state1 := t.TempDir()
	t.Setenv("XDG_STATE_HOME", state1)
	providersPath := codexProvidersPath()
	if err := os.MkdirAll(filepath.Dir(providersPath), 0o755); err != nil {
		t.Fatal(err)
	}
	lockFD, err := syscall.Open(providersPath+".lock", syscall.O_WRONLY|syscall.O_CREAT|syscall.O_NOFOLLOW|syscall.O_CLOEXEC, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	if err := syscall.Flock(lockFD, syscall.LOCK_EX); err != nil {
		_ = syscall.Close(lockFD)
		t.Fatal(err)
	}
	lockClosed := false
	defer func() {
		if !lockClosed {
			_ = syscall.Close(lockFD)
		}
	}()

	homeA := filepath.Join(t.TempDir(), "codex-a")
	homeB := filepath.Join(t.TempDir(), "codex-b")
	readyFile := filepath.Join(t.TempDir(), "ready")
	writeCodexCfg(homeA, "alpha", "https://alpha.example/v1")

	cmdA := spawn(state1, homeA, readyFile)
	if err := cmdA.Start(); err != nil {
		t.Fatal(err)
	}
	doneA := make(chan error, 1)
	go func() { doneA <- cmdA.Wait() }()

	deadline := time.Now().Add(5 * time.Second)
	for time.Now().Before(deadline) {
		if _, err := os.Stat(readyFile); err == nil {
			break
		}
		time.Sleep(10 * time.Millisecond)
	}
	select {
	case err := <-doneA:
		t.Fatalf("CodexProviderURLs exited without waiting for %s.lock (err=%v)", providersPath, err)
	case <-time.After(150 * time.Millisecond):
	}
	if err := WriteJSON(providersPath, map[string]any{
		"homes": map[string]any{
			homeB: map[string]any{"beta": "https://beta.example/v1"},
		},
	}); err != nil {
		t.Fatal(err)
	}
	lockClosed = true
	_ = syscall.Close(lockFD)
	if err := <-doneA; err != nil {
		t.Fatalf("child A failed: %v", err)
	}

	homes := Obj(ReadJSON(providersPath)["homes"])
	if Str(Obj(homes[homeA])["alpha"]) != "https://alpha.example/v1" || Str(Obj(homes[homeB])["beta"]) != "https://beta.example/v1" {
		t.Fatalf("expected both homeA and homeB preserved, got %#v", homes)
	}

	// 2. Concurrent multi-process updates on a brand-new XDG_STATE_HOME where
	// the state directory does not exist yet must preserve every home entry.
	state2 := t.TempDir()
	const n = 8
	baseDir := t.TempDir()
	homeDirs := make([]string, n)
	cmds := make([]*exec.Cmd, n)
	for i := range n {
		homeDirs[i] = filepath.Join(baseDir, "codex-"+strconv.Itoa(i))
		writeCodexCfg(homeDirs[i], "prov"+strconv.Itoa(i), "https://p"+strconv.Itoa(i)+".example/v1")
		cmds[i] = spawn(state2, homeDirs[i], "")
	}
	for _, c := range cmds {
		if err := c.Start(); err != nil {
			t.Fatal(err)
		}
	}
	for i, c := range cmds {
		if err := c.Wait(); err != nil {
			t.Fatalf("concurrent child %d failed: %v", i, err)
		}
	}
	t.Setenv("XDG_STATE_HOME", state2)
	homes2 := Obj(ReadJSON(codexProvidersPath())["homes"])
	for i := range n {
		want := "https://p" + strconv.Itoa(i) + ".example/v1"
		got := Str(Obj(homes2[homeDirs[i]])["prov"+strconv.Itoa(i)])
		if got != want {
			t.Fatalf("concurrent home %d lost or corrupted: got %q, want %q (all=%#v)", i, got, want, homes2)
		}
	}
}
