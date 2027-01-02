package usage

import (
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func coverageSQL(t *testing.T, sql string) {
	t.Helper()
	db := OpenCodeDB()
	if err := os.MkdirAll(filepath.Dir(db), 0700); err != nil {
		t.Fatal(err)
	}
	if out, err := exec.Command("/usr/bin/sqlite3", "-init", "/dev/null", db, sql).CombinedOutput(); err != nil {
		t.Fatalf("sqlite3: %v: %s", err, out)
	}
}

func TestOpenCodeMigrationBeforeOwnership(t *testing.T) {
	setupIsolatedHome(t)
	yesterday := time.Now().AddDate(0, 0, -1).UnixMilli()
	coverageSQL(t, fmt.Sprintf(`
CREATE TABLE message(id TEXT PRIMARY KEY, session_id TEXT, data TEXT);
CREATE TABLE session_message(id TEXT PRIMARY KEY, session_id TEXT, type TEXT, seq INTEGER, data TEXT);
INSERT INTO message VALUES
 ('moved','s','{"role":"assistant","providerID":"old","tokens":{"input":43}}'),
 ('invalid','s','{"role":"assistant","providerID":"old","tokens":{"input":47}}'),
 ('empty','s','{"role":"assistant","providerID":"old","tokens":{"input":59}}');
INSERT INTO session_message VALUES
 ('moved','s','compaction',1,'{"model":{"providerID":"anthropic","id":"claude-test"},"tokens":{"input":43}}'),
 ('invalid','s','assistant',2,'{"providerID":" ","tokens":{"input":47}}'),
 ('q','s','user',3,'{}'),('empty','s','assistant',4,'{"providerID":"new"}'),
 ('q2','s','user',5,'{"time":{"created":%d}}'),
 ('paid','s','assistant',6,'{"providerID":"new","tokens":{"input":5,"reasoning":6}}'),
 ('q3','s','user',7,'{"time":{"created":0}}'),
 ('bad-date','s','assistant',8,'{"providerID":"new","tokens":{"input":13}}'),
 ('q4','s','user',9,'{}'),('failed','s','assistant',10,'{"providerID":"new"}');`, yesterday))
	snap := NewSharedSnapshot(true)
	for provider, want := range map[string][3]int64{"old": {106, 2, 2}, "new": {24, 2, 1}} {
		rows, ok := ScanOpenCode(snap, func(p, m string, entry map[string]any) bool { return p == provider })
		st := NewStats()
		for _, r := range rows {
			st.AddRow(r, r.Model)
		}
		if got := [3]int64{st.TodayTokens, st.TotalPrompts, st.TodayPrompts}; !ok || got != want {
			t.Errorf("%s tokens/prompts/todayPrompts=%v, want %v; rows=%+v", provider, got, want, rows)
		}
	}
	rec, err := Collect("claude", CollectOptions{Force: true, Snapshot: snap})
	if err != nil || Number(rec["todayTotalTokens"]) != 43 || Number(rec["totalPrompts"]) != 0 {
		t.Fatalf("compaction alone: %v tokens, %v prompts, err=%v", rec["todayTotalTokens"], rec["totalPrompts"], err)
	}
}

func piReply(id, provider string, tokens int, api string) map[string]any {
	return map[string]any{"type": "message", "id": id, "timestamp": Today(), "message": map[string]any{
		"role": "assistant", "provider": provider, "model": "model", "api": api, "usage": map[string]any{"input": tokens},
	}}
}

func TestPiOwnerBeforeSelection(t *testing.T) {
	home := setupIsolatedHome(t)
	sessions := filepath.Join(home, ".pi/agent/sessions")
	parent := filepath.Join(sessions, "z-parent.jsonl")
	ask := map[string]any{"type": "message", "id": "q", "timestamp": Today(), "message": map[string]any{"role": "user"}}
	original := piReply("signed", "anthropic", 91, "openai-codex-responses")
	renamed := piReply("signed", "kimchi", 91, "")
	distinct := piReply("different", "kimchi", 11, "")
	for _, reply := range []map[string]any{original, renamed, distinct} {
		msg := Obj(reply["message"])
		msg["responseId"] = "shared"
		msg["timestamp"] = 1234
	}
	writeJSONL(t, parent, []any{ask, original, piReply("shared", "ollama", 71, "")})
	writeJSONL(t, filepath.Join(sessions, "a-copy.jsonl"), []any{ask, renamed, distinct})
	writeJSONL(t, filepath.Join(sessions, "b-fork.jsonl"), []any{map[string]any{"parentSession": parent}, piReply("shared", "zai", 71, ""), piReply("tail", "zai", 13, "")})
	// Identical response, new entry id. Only its continuation belongs to the harness.
	resumed := piReply("resumed", "anthropic", 91, "openai-codex-responses")
	Obj(resumed["message"])["responseId"] = "shared"
	Obj(resumed["message"])["timestamp"] = 1234
	writeJSONL(t, filepath.Join(KimchiSessionsRoot(), "session.jsonl"), []any{resumed, piReply("unique", "kimchi", 17, "openai-codex-responses")})
	snap := NewSharedSnapshot(true)
	for agent, want := range map[string][2]int64{"claude": {0, 0}, "codex": {91, 1}, "kimchi": {28, 1}, "zai": {13, 1}, "local": {71, 0}} {
		rec, err := Collect(agent, CollectOptions{Force: true, Snapshot: snap})
		if got := [2]int64{Number(rec["todayTotalTokens"]), Number(rec["todayPrompts"])}; err != nil || got != want {
			t.Errorf("%s tokens/prompts=%v want %v, err=%v", agent, got, want, err)
		}
	}
	harness := KimchiSessionsRoot()
	for _, roots := range [][]string{{sessions, harness}, {harness, sessions}, {harness}} {
		rows, ok := ScanPiSessions(snap, func(p, m string, _ map[string]any) bool { return p == "anthropic" }, roots)
		if !ok || len(rows) != 0 {
			t.Errorf("sign-in response repeated under %v: %+v", roots, rows)
		}
	}
	bad := filepath.Join(home, "not-a-directory")
	if err := os.WriteFile(bad, nil, 0600); err != nil {
		t.Fatal(err)
	}
	rows, ok := ScanPiSessions(snap, kimchiRoute, []string{harness, bad})
	if ok || len(rows) != 1 || rows[0].InputTokens != 17 {
		t.Errorf("partial scan: complete=%t rows=%+v", ok, rows)
	}
}

func TestPiLinkedTranscript(t *testing.T) {
	home := setupIsolatedHome(t)
	sessions := filepath.Join(home, ".pi/agent/sessions")
	target := filepath.Join(home, "archive/outside.jsonl")
	writeJSONL(t, target, []any{piReply("ordinary", "openai", 37, ""), piReply("signed", "openai", 19, "openai-codex-responses")})
	if err := os.MkdirAll(sessions, 0700); err != nil {
		t.Fatal(err)
	}
	for _, link := range []string{"archive.jsonl", "alias.jsonl"} {
		if err := os.Symlink(target, filepath.Join(sessions, link)); err != nil {
			t.Fatal(err)
		}
	}
	// A fresh snapshot reuses the disk index, not the previous discovery.
	for range 2 {
		snap := NewSharedSnapshot(true)
		for agent, want := range map[string]int64{"pi-other": 37, "codex": 19} {
			rec, err := Collect(agent, CollectOptions{Force: true, Snapshot: snap})
			if got := Number(rec["todayTotalTokens"]); err != nil || got != want {
				t.Errorf("%s: got %d, want %d, err=%v", agent, got, want, err)
			}
		}
	}
}

func TestPiRenamedHarnessReply(t *testing.T) {
	home := setupIsolatedHome(t)
	writeJSONL(t, filepath.Join(home, ".pi/agent/sessions/original.jsonl"), []any{piReply("copy", "openai", 37, "")})
	// No parentSession, and the harness path sorts before the original.
	writeJSONL(t, filepath.Join(KimchiSessionsRoot(), "resumed.jsonl"), []any{
		piReply("copy", "kimchi", 37, ""), piReply("tail", "kimchi", 11, ""),
	})
	snap := NewSharedSnapshot(true)
	for agent, want := range map[string]int64{"kimchi": 11, "pi-other": 37} {
		rec, err := Collect(agent, CollectOptions{Force: true, Snapshot: snap})
		if got := Number(rec["todayTotalTokens"]); err != nil || got != want || Number(rec["todayPrompts"]) != 1 {
			t.Errorf("%s: got %d tokens/%v prompts, want %d/1, err=%v", agent, got, rec["todayPrompts"], want, err)
		}
	}
}

func TestFallbackRoutesByStore(t *testing.T) {
	home := setupIsolatedHome(t)
	providers := []string{"openai-codex", "google-antigravity", "google", "openai", "fireworks", "qwen-portal"}
	config := filepath.Join(ConfigHome(), "omarchy/agents/local.json")
	if err := WriteJSON(config, map[string]any{"providers": providers}); err != nil {
		t.Fatal(err)
	}
	writeJSONL(t, filepath.Join(home, ".omp/agent/sessions/test.jsonl"), []any{
		piReply("1", "openai", 11, "openai-responses"), piReply("2", "openai", 13, "openai-codex-responses"),
		piReply("3", "openai-codex", 17, ""), piReply("4", "google-antigravity", 19, ""),
		piReply("5", "Anthropic", 23, ""), piReply("6", "ZAI", 29, ""), piReply("7", "fireworks", 31, ""),
		piReply("8", "QWEN-PORTAL", 37, ""), piReply("9", "KIMCHI-DEV/bridge", 41, ""), piReply("10", "Kimchi", 43, ""),
		map[string]any{"type": "usage", "provider": 123, "usage": map[string]any{"input": 47}},
		map[string]any{"type": "usage", "provider": "custom", "usage": map[string]any{"totalTokens": 53}},
	})
	coverageSQL(t, `CREATE TABLE message (id INTEGER PRIMARY KEY,session_id TEXT,data TEXT);
INSERT INTO message VALUES
 (1,'s','{"role":"assistant","providerID":"openai-codex","modelID":"custom","tokens":{"input":17}}'),
 (2,'s','{"role":"assistant","providerID":"google-antigravity","modelID":"custom","tokens":{"input":19}}'),
 (3,'s','{"role":"assistant","providerID":"google","modelID":"antigravity-test","tokens":{"input":23}}'),
 (4,'s','{"role":"assistant","providerID":"openai","modelID":"gpt","tokens":{"input":29}}'),
 (5,'s','{"role":"assistant","providerID":"other","tokens":{"input":31}}'),
 (6,'s','{"role":"assistant","providerID":"Google-Similar","modelID":"antigravity-test","tokens":{"input":37}}'),
 (7,'s','{"role":"assistant","providerID":"fireworks","tokens":{"input":59}}');`)
	snap := NewSharedSnapshot(true)
	for agent, want := range map[string]int64{"codex": 59, "agy": 42, "local": 36, "zai": 29, "qwen": 37, "kimchi": 41, "pi-other": 130, "opencode-other": 68} {
		rec, err := Collect(agent, CollectOptions{Force: true, Snapshot: snap})
		if err != nil || Number(rec["todayTotalTokens"]) != want {
			t.Errorf("%s: got %v, want %v, err=%v", agent, rec["todayTokensByModel"], want, err)
			continue
		}
		if agent == "pi-other" || agent == "opencode-other" {
			byModel := mapToInt64Map(rec["todayTokensByModel"])
			if rec["ready"] != true || rec["hasLocalStats"] != true || len(sliceOfMaps(rec["limits"])) != 0 || (agent == "pi-other" && byModel["custom/unknown"] != 53) || (agent == "opencode-other" && byModel["other/unknown"] != 31) {
				t.Errorf("invalid fallback: %+v", rec)
			}
		}
	}
	if err := os.WriteFile(config, []byte(`{"providers":[9]}`), 0600); err != nil {
		t.Fatal(err)
	}
	for _, agent := range []string{"local", "pi-other", "opencode-other"} {
		if _, err := Collect(agent, CollectOptions{}); err == nil {
			t.Errorf("%s accepted malformed routes", agent)
		}
	}
}

func TestWarmStoreTransfers(t *testing.T) {
	home := setupIsolatedHome(t)
	check := func(id string, want int64) {
		t.Helper()
		rec, err := Collect(id, CollectOptions{LimitsOnly: true})
		if got := Number(rec["todayTotalTokens"]); err != nil || got != want {
			t.Errorf("%s: got %d, want %d, err=%v", id, got, want, err)
		}
	}
	reply := piReply("copy", "KIMCHI-DEV/bridge", 307, "openai-codex-responses")
	writeJSONL(t, filepath.Join(KimchiSessionsRoot(), "session.jsonl"), []any{reply})
	check("kimchi", 307)
	check("codex", 0)
	path := filepath.Join(home, ".pi/agent/sessions/copied.jsonl")
	writeJSONL(t, path, []any{reply})
	check("kimchi", 0)
	check("codex", 307)
	if err := os.Truncate(path, 0); err != nil {
		t.Fatal(err)
	}
	check("kimchi", 307)
	check("codex", 0)
	coverageSQL(t, `CREATE TABLE message(id TEXT PRIMARY KEY, session_id TEXT, data TEXT);
 CREATE TABLE session_message(id TEXT PRIMARY KEY, session_id TEXT,type TEXT,seq INTEGER,data TEXT);
 INSERT INTO message VALUES ('old','s','{"role":"assistant","providerID":"unclaimed","tokens":{"input":101}}');`)
	check("opencode-other", 101)
	check("local", 0)
	coverageSQL(t, `INSERT INTO session_message VALUES ('old','s','assistant',1,'{"providerID":"ollama","tokens":{"input":101}}');`)
	check("local", 101)
	check("opencode-other", 0)
	coverageSQL(t, `DELETE FROM session_message;`)
	check("local", 0)
	check("opencode-other", 101)
}

func TestPiProfileDiscoveryIsComplete(t *testing.T) {
	home := setupIsolatedHome(t)
	profiles := filepath.Join(home, ".omp/profiles")
	if err := os.MkdirAll(profiles, 0700); err != nil {
		t.Fatal(err)
	}
	profile := filepath.Join(home, "external")
	sessions := filepath.Join(profile, "agent/sessions")
	writeJSONL(t, filepath.Join(sessions, "used.jsonl"), []any{piReply("x", "custom", 67, "")})
	for _, p := range []string{"first", "second", "stale"} {
		target := profile
		if p == "stale" {
			target = "missing"
		}
		if err := os.Symlink(target, filepath.Join(profiles, p)); err != nil {
			t.Fatal(err)
		}
	}
	if err := os.Symlink("missing", filepath.Join(sessions, "gone.jsonl")); err != nil {
		t.Fatal(err)
	}
	check := func(valid bool) {
		t.Helper()
		rec, err := Collect("pi-other", CollectOptions{LimitsOnly: true})
		if (err == nil) != valid || valid && Number(rec["todayTotalTokens"]) != 67 {
			t.Errorf("valid=%v, got %v, err=%v", valid, rec["todayTotalTokens"], err)
		}
	}
	check(true)
	loop := filepath.Join(profiles, "loop")
	if err := os.Symlink("loop", loop); err != nil {
		t.Fatal(err)
	}
	check(false)
	if err := os.Remove(loop); err != nil {
		t.Fatal(err)
	}
	cfg := filepath.Join(profile, "agent/settings.json")
	for _, text := range []string{`[]`, `{`, `{"sessionDir":42}`} {
		if err := os.WriteFile(cfg, []byte(text), 0600); err != nil {
			t.Fatal(err)
		}
		check(false)
	}
	if err := os.Remove(cfg); err != nil {
		t.Fatal(err)
	}
	check(true)
}

func TestRefreshTranscriptOwners(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OMARCHY_PATH", "")
	dir := filepath.Join(StateHome(), "omarchy/agents/usage")
	path := func(id string) string { return filepath.Join(dir, id+".json") }
	type receipt struct {
		file os.FileInfo
		data string
	}
	current := func(id string) receipt {
		t.Helper()
		file, err := os.Stat(path(id))
		if err != nil {
			t.Fatal(err)
		}
		data, err := os.ReadFile(path(id))
		if err != nil {
			t.Fatal(err)
		}
		if file.Mode().Perm() != 0600 {
			t.Errorf("%s mode: %v", id, file.Mode())
		}
		return receipt{file, string(data)}
	}
	update := func(want int, args ...string) {
		t.Helper()
		if got := RunUpdate(args, nil); got != want {
			t.Errorf("update %v: got %d want %d", args, got, want)
		}
	}
	unchanged := func(id string, old receipt) {
		t.Helper()
		if got := current(id); !os.SameFile(got.file, old.file) || old.data != got.data {
			t.Errorf("%s replaced", id)
		}
	}
	writeJSONL(t, filepath.Join(home, ".pi/agent/sessions/a.jsonl"), []any{piReply("a", "my-model", 11, ""), piReply("b", "zai", 13, "")})
	update(0, "--force", "pi-other")
	local, pi, db := current("local"), current("pi-other"), current("opencode-other")
	if _, err := os.Stat(path("zai")); !os.IsNotExist(err) {
		t.Fatal("started unselected dedicated collector")
	}
	update(0, "--except", "pi-other", "--limits-only", "local")
	unchanged("pi-other", pi)
	if os.SameFile(current("opencode-other").file, db.file) || os.SameFile(current("local").file, local.file) {
		t.Fatal("did not publish all enabled owners")
	}
	local, db = current("local"), current("opencode-other")
	config := filepath.Join(ConfigHome(), "omarchy/agents/local.json")
	if err := WriteJSON(config, map[string]any{"providers": []any{123}}); err != nil {
		t.Fatal(err)
	}
	update(0, "--force", "zai", "kimchi")
	zai, kimchi := current("zai"), current("kimchi")
	update(1, "opencode-other", "zai", "grok")
	current("grok")
	unchanged("zai", zai)
	unchanged("local", local)
	unchanged("pi-other", pi)
	unchanged("opencode-other", db)
	if err := os.MkdirAll(filepath.Dir(KimchiSessionsRoot()), 0700); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(KimchiSessionsRoot(), nil, 0600); err != nil {
		t.Fatal(err)
	}
	update(1, "--limits-only", "zai", "kimchi")
	unchanged("zai", zai)
	unchanged("kimchi", kimchi)
	if err := os.Remove(config); err != nil {
		t.Fatal(err)
	}
	update(0, "local", "kimchi", "--except", "kimchi")
	unchanged("kimchi", kimchi)
	if err := os.WriteFile(filepath.Join(home, ".pi/agent/settings.json"), []byte(`{`), 0600); err != nil {
		t.Fatal(err)
	}
	update(1, "--limits-only", "zai")
	unchanged("zai", zai)
}

func TestInvalidOpenCodeTimesNeverBecomeToday(t *testing.T) {
	setupIsolatedHome(t)
	coverageSQL(t, `CREATE TABLE message(id TEXT PRIMARY KEY, session_id TEXT, data TEXT);
 CREATE TABLE session_message(id TEXT PRIMARY KEY, session_id TEXT,type TEXT,seq INTEGER,data TEXT);
 INSERT INTO message VALUES ('saved','a','{"role":"assistant","providerID":"custom","tokens":{"input":17}}');
 INSERT INTO session_message VALUES
 ('saved','a','assistant',1,'{"providerID":"zai","time":{"created":true},"tokens":{"input":83}}'),
 ('ask','b','user',2,'{"time":{"created":false}}'),
 ('reply','b','assistant',3,'{"providerID":"custom","tokens":{"input":19}}'),
 ('invalid','c','assistant',4,'{"providerID":"custom","time":{"created":[]},"tokens":{"input":71}}'),
 ('empty','d','assistant',5,'{"providerID":"custom","time":{"created":null},"tokens":{"input":23}}');`)
	for agent, want := range map[string][2]int64{"opencode-other": {59, 2}, "zai": {0, 0}} {
		rec, err := Collect(agent, CollectOptions{Force: true})
		if got := [2]int64{Number(rec["todayTotalTokens"]), Number(rec["todayPrompts"])}; err != nil || got != want {
			t.Errorf("%s: got %v, want %v, err=%v", agent, got, want, err)
		}
	}
}
