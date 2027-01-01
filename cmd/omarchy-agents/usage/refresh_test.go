package usage

import (
	"errors"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func TestRefreshKeepsIndexesAndForceRebuildsThem(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OMARCHY_PATH", "")
	t.Setenv("AGY_DIR", filepath.Join(home, "agy"))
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

	claudeDir := filepath.Join(home, ".claude", "projects", "demo")
	codexDir := filepath.Join(home, ".codex", "sessions")
	agyFile := func(name string) string {
		return filepath.Join(home, "agy", "brain", name, ".system_generated", "logs", "transcript.jsonl")
	}
	stores := []struct {
		agent, held, added string
		lines              func(id string, input int) []any
	}{
		{"claude", filepath.Join(claudeDir, "held.jsonl"), filepath.Join(claudeDir, "added.jsonl"),
			func(id string, input int) []any { return []any{claudeReply(id, input)} }},
		{"codex", filepath.Join(codexDir, "held.jsonl"), filepath.Join(codexDir, "added.jsonl"), codexSession},
		{"agy", agyFile("held"), agyFile("added"),
			func(id string, input int) []any { return []any{agyStep(input)} }},
	}

	update := func(flags ...string) {
		t.Helper()
		t.Setenv("OMARCHY_AGENT_USAGE_REFRESH_AT", "")
		if rc := RunUpdate(append(flags, "claude", "codex", "agy"), nil); rc != 0 {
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

	for _, s := range stores {
		info, err := os.Stat(s.held)
		if err != nil {
			t.Fatal(err)
		}
		raw, err := os.ReadFile(s.held)
		if err != nil {
			t.Fatal(err)
		}
		edited := strings.Replace(string(raw), `"input_tokens":100`, `"input_tokens":900`, 1)
		if edited == string(raw) {
			t.Fatalf("%s: nothing edited", s.agent)
		}
		if err := os.WriteFile(s.held, []byte(edited), 0o644); err != nil {
			t.Fatal(err)
		}
		if err := os.Chtimes(s.held, info.ModTime(), info.ModTime()); err != nil {
			t.Fatal(err)
		}
		writeJSONL(t, s.added, s.lines("added", 7))
	}

	update()
	expect("normal run inside the reuse window", 100)
	update("--refresh")
	expect("refresh", 107)
	update("--force")
	expect("force", 907)
	update("--refresh", "--force")
	expect("refresh with force", 907)
}
