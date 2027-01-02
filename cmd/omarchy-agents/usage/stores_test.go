package usage

import (
	"encoding/json"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

func writeJSONL(t *testing.T, path string, lines []any) {
	t.Helper()
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		t.Fatalf("mkdir %s: %v", path, err)
	}
	var out []byte
	for _, line := range lines {
		b, err := json.Marshal(line)
		if err != nil {
			t.Fatalf("marshal line: %v", err)
		}
		out = append(out, b...)
		out = append(out, '\n')
	}
	if err := os.WriteFile(path, out, 0o644); err != nil {
		t.Fatalf("write %s: %v", path, err)
	}
}

func TestPiSessionsForkDedupAndSnapshot(t *testing.T) {
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	sessDir := filepath.Join(home, ".pi", "agent", "sessions")
	parentPath := filepath.Join(sessDir, "parent.jsonl")
	forkPath := filepath.Join(sessDir, "fork.jsonl")

	writeJSONL(t, parentPath, []any{
		map[string]any{"type": "session", "id": "parent", "timestamp": now},
		map[string]any{"type": "message", "id": "u1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{"type": "message", "id": "a1", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "anthropic", "model": "claude-sonnet-4-6",
			"usage": map[string]any{"input": 500, "output": 100},
		}},
		// Unanswered prompt in parent that fork answers on OpenAI:
		map[string]any{"type": "message", "id": "u2", "timestamp": now, "message": map[string]any{"role": "user", "content": "next"}},
	})
	writeJSONL(t, forkPath, []any{
		map[string]any{"type": "session", "id": "fork", "parentSession": parentPath, "timestamp": now},
		map[string]any{"type": "message", "id": "u1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{"type": "message", "id": "a1", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "anthropic", "model": "claude-sonnet-4-6",
			"usage": map[string]any{"input": 500, "output": 100},
		}},
		map[string]any{"type": "message", "id": "u2", "timestamp": now, "message": map[string]any{"role": "user", "content": "next"}},
		map[string]any{"type": "message", "id": "a2", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "openai", "model": "gpt-5.4",
			"usage": map[string]any{"input": 300, "output": 50},
		}},
	})

	snap := NewSharedSnapshot(true)
	claudeRows, ok := ScanPiSessions(snap, func(p, m string, _ map[string]any) bool { return p == "anthropic" }, nil)
	if !ok {
		t.Fatalf("claude pi scan incomplete")
	}
	openaiRows, ok := ScanPiSessions(snap, func(p, m string, _ map[string]any) bool { return p == "openai" }, nil)
	if !ok {
		t.Fatalf("openai pi scan incomplete")
	}

	var clTok, clPrompts int64
	for _, r := range claudeRows {
		clTok += r.InputTokens + r.OutputTokens
		clPrompts += r.Prompts
	}
	var oaTok, oaPrompts int64
	for _, r := range openaiRows {
		oaTok += r.InputTokens + r.OutputTokens
		oaPrompts += r.Prompts
	}
	if clTok != 600 || clPrompts != 1 {
		t.Fatalf("claude got tok=%d prompts=%d, want 600, 1", clTok, clPrompts)
	}
	if oaTok != 350 || oaPrompts != 1 {
		t.Fatalf("openai got tok=%d prompts=%d, want 350, 1", oaTok, oaPrompts)
	}
}

func TestOpenCodeV1AndV2(t *testing.T) {
	if findSystemTool("/usr/bin/sqlite3", "sqlite3") == "" {
		t.Skip("sqlite3 not installed")
	}
	home := setupIsolatedHome(t)
	nowMs := time.Now().UnixMilli()
	dbPath := filepath.Join(home, ".local", "share", "opencode", "opencode.db")
	if err := os.MkdirAll(filepath.Dir(dbPath), 0o755); err != nil {
		t.Fatal(err)
	}

	sql := `
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL);
INSERT INTO message VALUES ('m1', 's1', ` + intToStr(nowMs) + `, '{"role":"assistant","providerID":"deepseek","modelID":"deepseek-chat","time":{"created":` + intToStr(nowMs) + `,"completed":` + intToStr(nowMs+10) + `},"tokens":{"input":400,"output":100,"cache":{"read":50,"write":10}}}');
`
	cmd := exec.Command("/usr/bin/sqlite3", dbPath, sql)
	if out, err := cmd.CombinedOutput(); err != nil {
		t.Fatalf("sqlite3 create V1 failed: %v: %s", err, out)
	}

	snap := NewSharedSnapshot(true)
	rows, ok := ScanOpenCode(snap, func(p, m string, _ map[string]any) bool { return p == "deepseek" })
	if !ok || len(rows) != 1 || rows[0].InputTokens != 400 || rows[0].OutputTokens != 100 || rows[0].CacheRead != 50 {
		t.Fatalf("OpenCode V1 rows=%+v ok=%v", rows, ok)
	}

	// Test V2 schema in a separate DB via relative OPENCODE_DB.
	v2Dir := filepath.Join(home, "custom-oc")
	_ = os.MkdirAll(v2Dir, 0o755)
	v2Path := filepath.Join(v2Dir, "v2.db")
	sqlV2 := `
CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT);
CREATE TABLE session_message (id TEXT PRIMARY KEY, session_id TEXT, type TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s2', NULL);
INSERT INTO session_message VALUES ('m2', 's2', 'assistant', ` + intToStr(nowMs) + `, '{"role":"assistant","providerID":"zai","modelID":"glm-5","time":{"created":` + intToStr(nowMs) + `,"completed":` + intToStr(nowMs+10) + `},"tokens":{"input":700,"output":200,"cache":{"read":0,"write":0}}}');
`
	if out, err := exec.Command("/usr/bin/sqlite3", v2Path, sqlV2).CombinedOutput(); err != nil {
		t.Fatalf("sqlite3 create V2 failed: %v: %s", err, out)
	}
	t.Setenv("OPENCODE_DB", v2Path)
	rows2, ok2 := ScanOpenCode(nil, func(p, m string, _ map[string]any) bool { return p == "zai" })
	if !ok2 || len(rows2) != 1 || rows2[0].InputTokens != 700 || rows2[0].OutputTokens != 200 {
		t.Fatalf("OpenCode V2 rows=%+v ok=%v", rows2, ok2)
	}
}

func TestClaudeTranscriptCostStateAndIndex(t *testing.T) {
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	proj := filepath.Join(home, ".claude", "projects", "p1")
	writeJSONL(t, filepath.Join(proj, "s1.jsonl"), []any{
		map[string]any{"type": "user", "uuid": "u1", "sessionId": "s1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{
			"type": "assistant", "sessionId": "s1", "timestamp": now, "requestId": "req1",
			"message": map[string]any{
				"id": "msg1", "role": "assistant", "model": "claude-sonnet-4-6",
				"usage": map[string]any{"input_tokens": 1000, "output_tokens": 250, "cache_read_input_tokens": 500, "cache_creation_input_tokens": 100},
			},
		},
		// cost-state records 500 extra unrecorded input tokens (e.g. /compact).
		map[string]any{
			"type": "cost-state", "sessionId": "s1", "startTime": time.Now().UnixMilli(),
			"modelUsage": map[string]any{
				"claude-sonnet-4-6[1m]": map[string]any{
					"inputTokens": 1500, "outputTokens": 250, "cacheReadInputTokens": 500, "cacheCreationInputTokens": 100,
				},
			},
		},
	})

	rows, ok := ClaudeCodeUsage(nil, "claude", proj, "", true, false)
	if !ok {
		t.Fatalf("ClaudeCodeUsage incomplete")
	}
	var inTok, outTok, prompts int64
	for _, r := range rows {
		inTok += r.InputTokens
		outTok += r.OutputTokens
		prompts += r.Prompts
	}
	if inTok != 1500 || outTok != 250 || prompts != 1 {
		t.Fatalf("ClaudeCodeUsage got in=%d out=%d prompts=%d, want 1500, 250, 1", inTok, outTok, prompts)
	}
}

func TestCodexRolloutsZstdAndRouting(t *testing.T) {
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")

	// Configure a Z.ai provider in ~/.codex/config.toml
	codexDir := filepath.Join(home, ".codex")
	_ = os.MkdirAll(filepath.Join(codexDir, "sessions", "2026", "12", "25"), 0o755)
	_ = os.WriteFile(filepath.Join(codexDir, "config.toml"), []byte("[model_providers.glm]\nbase_url = \"https://api.z.ai/v1\"\n"), 0o644)

	rolloutPath := filepath.Join(codexDir, "sessions", "2026", "12", "25", "r1.jsonl")
	writeJSONL(t, rolloutPath, []any{
		map[string]any{"type": "session_meta", "timestamp": now, "payload": map[string]any{"id": "cx-1", "model_provider": "glm"}},
		map[string]any{"type": "turn_context", "timestamp": now, "payload": map[string]any{"model": "glm-5"}},
		map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{"type": "user_message", "message": "go"}},
		map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{
			"type": "token_count",
			"info": map[string]any{
				"last_token_usage":  map[string]any{"input_tokens": 800, "output_tokens": 120, "cached_input_tokens": 200},
				"total_token_usage": map[string]any{"input_tokens": 800, "output_tokens": 120, "cached_input_tokens": 200},
			},
		}},
	})

	if findSystemTool("/usr/bin/zstd", "zstd") == "" {
		t.Skip("zstd not installed")
	}
	// Compress a second rollout with zstd to verify .jsonl.zst reading!
	zstRaw := filepath.Join(home, "tmp-r2.jsonl")
	writeJSONL(t, zstRaw, []any{
		map[string]any{"type": "session_meta", "timestamp": now, "payload": map[string]any{"id": "cx-2", "model_provider": "glm"}},
		map[string]any{"type": "turn_context", "timestamp": now, "payload": map[string]any{"model": "glm-5"}},
		map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{"type": "user_message", "message": "go2"}},
		map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{
			"type": "token_count",
			"info": map[string]any{
				"last_token_usage":  map[string]any{"input_tokens": 300, "output_tokens": 80, "cached_input_tokens": 0},
				"total_token_usage": map[string]any{"input_tokens": 300, "output_tokens": 80, "cached_input_tokens": 0},
			},
		}},
	})
	zstOut := filepath.Join(codexDir, "sessions", "2026", "12", "25", "r2.jsonl.zst")
	if out, err := exec.Command("/usr/bin/zstd", "-q", "-o", zstOut, zstRaw).CombinedOutput(); err != nil {
		t.Fatalf("zstd compress failed: %v: %s", err, out)
	}

	rows, ok := ScanCodexRouted(NewSharedSnapshot(true), "zai", false)
	if !ok {
		t.Fatalf("ScanCodexRouted incomplete")
	}
	var totalIn, totalOut, totalPrompts int64
	for _, r := range rows {
		totalIn += r.InputTokens
		totalOut += r.OutputTokens
		totalPrompts += r.Prompts
	}
	// Note: Codex input_tokens includes cached_input_tokens, so non-cached input = (800-200) + 300 = 900.
	if totalIn != 900 || totalOut != 200 || totalPrompts != 2 {
		t.Fatalf("ScanCodexRouted zai got in=%d out=%d prompts=%d, want 900, 200, 2", totalIn, totalOut, totalPrompts)
	}
}

func intToStr(n int64) string {
	b, _ := json.Marshal(n)
	return string(b)
}

func TestCodexConfigURLsUsesLiteralHome(t *testing.T) {
	home := setupIsolatedHome(t)
	for _, name := range []string{"work[1]", "work1"} {
		dir := filepath.Join(home, name)
		if err := os.Mkdir(dir, 0o700); err != nil {
			t.Fatal(err)
		}
		config := "[model_providers.fixture]\nbase_url = \"https://example.test/" + name + "\"\n"
		if err := os.WriteFile(filepath.Join(dir, "test.config.toml"), []byte(config), 0o600); err != nil {
			t.Fatal(err)
		}
	}
	for _, root := range []string{home + "/work[1]", home + "/missing/../work[1]"} {
		t.Setenv("CODEX_HOME", root)
		if got := CodexConfigURLs()["fixture"]; got != "https://example.test/work[1]" {
			t.Fatalf("CODEX_HOME=%q returned provider URL %q", root, got)
		}
	}
}
