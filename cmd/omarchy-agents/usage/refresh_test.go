package usage

import (
	"errors"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestRefreshKeepsIndexesAndForceRebuildsThem(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OMARCHY_PATH", "")
	t.Setenv("AGY_DIR", filepath.Join(home, "agy"))
	t.Setenv("DSH_HOME", "")
	stubDir := t.TempDir()
	for _, name := range []string{"agy", "codex", "secret-tool"} {
		if err := os.WriteFile(filepath.Join(stubDir, name), []byte("#!/bin/bash\nexit 1\n"), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	t.Setenv("PATH", stubDir+":/usr/bin:/bin")
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return nil, errors.New("offline")
	})

	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	claudeReply := func(id string, input int) map[string]any {
		return map[string]any{
			"type": "assistant", "uuid": id, "sessionId": id, "timestamp": now,
			"message": map[string]any{
				"id": id, "role": "assistant", "model": "claude-sonnet-4-6",
				"usage": map[string]any{"input_tokens": input, "output_tokens": 0},
			},
		}
	}
	codexSession := func(id string, input int) []any {
		return []any{
			map[string]any{"type": "session_meta", "timestamp": now, "payload": map[string]any{"id": id, "model_provider": "openai"}},
			map[string]any{"type": "event_msg", "timestamp": now, "payload": map[string]any{
				"type": "token_count",
				"info": map[string]any{"last_token_usage": map[string]any{"input_tokens": input, "output_tokens": 0}},
			}},
		}
	}
	agyStep := func(input int) map[string]any {
		return map[string]any{"model": "gemini-3-pro", "created_at": now, "input_tokens": input, "output_tokens": 0}
	}

	piReply := func(id string, input int) map[string]any {
		return map[string]any{"type": "message", "id": id, "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "zai", "model": "glm-5", "usage": map[string]any{"input": input, "output": 0},
		}}
	}
	qwenReply := func(id string, input int) map[string]any {
		return map[string]any{"type": "system", "subtype": "ui_telemetry", "uuid": id, "sessionId": id, "timestamp": now,
			"systemPayload": map[string]any{"uiEvent": map[string]any{
				"event.name": "qwen-code.api_response", "auth_type": "qwen-oauth", "model": "qwen3-coder",
				"input_token_count": input, "output_token_count": 0,
			}}}
	}
	vibeSession := func(input int) map[string]any {
		return map[string]any{
			"start_time": now,
			"config": map[string]any{
				"active_model": "mistral-medium-3.5",
				"models":       []any{map[string]any{"alias": "mistral-medium-3.5", "name": "mistral-vibe-cli-latest", "provider": "mistral"}},
			},
			"stats": map[string]any{"session_prompt_tokens": input, "session_completion_tokens": 0},
		}
	}
	dshSession := func(id string, input int) []any {
		return []any{
			map[string]any{"type": "session", "id": id},
			map[string]any{"type": "request/header", "data": map[string]any{"header": map[string]any{
				"config": map[string]any{"provider": "deepseek", "model": "deepseek-chat"},
			}}},
			map[string]any{"type": "assistant/message", "data": map[string]any{
				"turn": "1", "step": "1", "usage": map[string]any{"inputTokens": input, "outputTokens": 0},
			}},
		}
	}

	claudeDir := filepath.Join(home, ".claude", "projects", "demo")
	codexDir := filepath.Join(home, ".codex", "sessions")
	agyFile := func(name string) string {
		return filepath.Join(home, "agy", "brain", name, ".system_generated", "logs", "transcript.jsonl")
	}
	piDir := filepath.Join(home, ".pi", "agent", "sessions")
	qwenDir := filepath.Join(home, ".qwen", "projects", "demo", "chats")
	vibeDir := filepath.Join(home, ".vibe", "logs", "session")
	dshDir := filepath.Join(home, ".dsh", "sessions")
	stores := []struct {
		agent, held, added string
		lines              func(id string, input int) []any
	}{
		{"claude", filepath.Join(claudeDir, "held.jsonl"), filepath.Join(claudeDir, "added.jsonl"),
			func(id string, input int) []any { return []any{claudeReply(id, input)} }},
		{"codex", filepath.Join(codexDir, "held.jsonl"), filepath.Join(codexDir, "added.jsonl"), codexSession},
		{"agy", agyFile("held"), agyFile("added"),
			func(id string, input int) []any { return []any{agyStep(input)} }},
		{"zai", filepath.Join(piDir, "held.jsonl"), filepath.Join(piDir, "added.jsonl"),
			func(id string, input int) []any { return []any{piReply(id, input)} }},
		{"qwen", filepath.Join(qwenDir, "held.jsonl"), filepath.Join(qwenDir, "added.jsonl"),
			func(id string, input int) []any { return []any{qwenReply(id, input)} }},
		{"vibe", filepath.Join(vibeDir, "session_held", "meta.json"), filepath.Join(vibeDir, "session_added", "meta.json"),
			func(id string, input int) []any { return []any{vibeSession(input)} }},
		{"deepseek", filepath.Join(dshDir, "held", "session.jsonl"), filepath.Join(dshDir, "added", "session.jsonl"), dshSession},
	}
	var agents []string
	for _, s := range stores {
		agents = append(agents, s.agent)
	}

	update := func(flags ...string) {
		t.Helper()
		t.Setenv("OMARCHY_AGENT_USAGE_REFRESH_AT", "")
		if rc := RunUpdate(append(flags, agents...), nil); rc != 0 {
			t.Fatalf("RunUpdate %v returned %d", flags, rc)
		}
	}
	expect := func(step string, want int64) {
		t.Helper()
		for _, s := range stores {
			rec := ReadJSON(filepath.Join(home, ".local", "state", "omarchy", "agents", "usage", s.agent+".json"))
			if got := TokenCount(rec["todayTotalTokens"]); got != want {
				t.Errorf("%s: %s counted %d tokens, want %d", step, s.agent, got, want)
			}
		}
	}

	for _, s := range stores {
		writeJSONL(t, s.held, s.lines("held", 100))
	}
	update()
	expect("first run", 100)

	edit := func(from, to string) {
		t.Helper()
		for _, s := range stores {
			info, err := os.Stat(s.held)
			if err != nil {
				t.Fatal(err)
			}
			raw, err := os.ReadFile(s.held)
			if err != nil {
				t.Fatal(err)
			}
			edited := strings.Replace(string(raw), `":`+from, `":`+to, 1)
			if edited == string(raw) {
				t.Fatalf("%s: nothing edited", s.agent)
			}
			if err := os.WriteFile(s.held, []byte(edited), 0o644); err != nil {
				t.Fatal(err)
			}
			if err := os.Chtimes(s.held, info.ModTime(), info.ModTime()); err != nil {
				t.Fatal(err)
			}
		}
	}

	edit("100", "900")
	for _, s := range stores {
		writeJSONL(t, s.added, s.lines("added", 7))
	}

	update()
	expect("normal run inside the reuse window", 100)
	update("--refresh")
	expect("refresh", 107)
	update("--refresh", "--force")
	expect("refresh with force", 907)

	edit("900", "800")
	update("--refresh")
	expect("refresh after a second edit", 907)
	update("--force")
	expect("force", 807)
}

func TestCollectForceRereadsOpenCode(t *testing.T) {
	home := setupIsolatedHome(t)
	sqlite := findSystemTool("/usr/bin/sqlite3", "sqlite3")
	if sqlite == "" {
		t.Skip("sqlite3 not installed")
	}
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return nil, errors.New("offline")
	})
	dbPath := filepath.Join(home, ".local", "share", "opencode", "opencode.db")
	if err := os.MkdirAll(filepath.Dir(dbPath), 0o755); err != nil {
		t.Fatal(err)
	}
	query := func(sql string) {
		t.Helper()
		if out, err := exec.Command(sqlite, dbPath, sql).CombinedOutput(); err != nil {
			t.Fatalf("sqlite3: %v: %s", err, out)
		}
	}
	nowMs := Str(time.Now().UnixMilli())
	query(`CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT, time_created INTEGER);
CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, data TEXT);
INSERT INTO session VALUES ('s1', NULL, ` + nowMs + `);
INSERT INTO message VALUES ('m1', 's1', ` + nowMs + `, '{"role":"assistant","providerID":"opencode","modelID":"big-pickle","tokens":{"input":100,"output":0},"time":{"created":` + nowMs + `}}');`)

	collect := func(flag string, want int64) {
		t.Helper()
		out, err := os.Create(filepath.Join(t.TempDir(), "record.json"))
		if err != nil {
			t.Fatal(err)
		}
		defer out.Close()
		stdout := os.Stdout
		os.Stdout = out
		rc := RunCollect("opencode", []string{flag})
		os.Stdout = stdout
		if got := TokenCount(ReadJSON(out.Name())["todayTotalTokens"]); rc != 0 || got != want {
			t.Errorf("%s returned %d and counted %d tokens, want %d", flag, rc, got, want)
		}
	}

	collect("--refresh", 100)
	info, err := os.Stat(dbPath)
	if err != nil {
		t.Fatal(err)
	}
	query(`UPDATE message SET data = replace(data, ':100,', ':900,');`)
	if err := os.Chtimes(dbPath, info.ModTime(), info.ModTime()); err != nil {
		t.Fatal(err)
	}
	collect("--refresh", 100)
	collect("--force", 900)
}
