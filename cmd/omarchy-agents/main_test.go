package main

import (
	"bytes"
	"encoding/json"
	"io"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"testing"
)

func captureStdout(t *testing.T, fn func() int) (int, string) {
	t.Helper()
	orig := os.Stdout
	r, w, err := os.Pipe()
	if err != nil {
		t.Fatal(err)
	}
	os.Stdout = w
	rc := fn()
	_ = w.Close()
	os.Stdout = orig
	var buf bytes.Buffer
	_, _ = io.Copy(&buf, r)
	_ = r.Close()
	return rc, buf.String()
}

func TestMultiCallDispatch(t *testing.T) {
	home := t.TempDir()
	t.Setenv("HOME", home)
	t.Setenv("XDG_CONFIG_HOME", filepath.Join(home, ".config"))
	t.Setenv("XDG_DATA_HOME", filepath.Join(home, ".local", "share"))
	t.Setenv("XDG_STATE_HOME", filepath.Join(home, ".local", "state"))
	t.Setenv("XDG_CACHE_HOME", filepath.Join(home, ".cache"))
	t.Setenv("OMARCHY_PATH", "")
	t.Setenv("TZ", "UTC")

	// Symlink dispatch: omarchy-agent-usage-claude
	rc, out := captureStdout(t, func() int {
		return run([]string{"/usr/local/bin/omarchy-agent-usage-claude"})
	})
	if rc != 0 {
		t.Fatalf("omarchy-agent-usage-claude rc=%d", rc)
	}
	var rec map[string]any
	if err := json.Unmarshal([]byte(out), &rec); err != nil || rec["id"] != "claude" {
		t.Fatalf("unexpected claude output: %q (err=%v)", out, err)
	}

	// Subcommand dispatch: omarchy-agents usage collect codex
	rc, out = captureStdout(t, func() int {
		return run([]string{"omarchy-agents", "usage", "collect", "codex"})
	})
	if rc != 0 {
		t.Fatalf("usage collect codex rc=%d", rc)
	}
	rec = nil
	if err := json.Unmarshal([]byte(out), &rec); err != nil || rec["id"] != "codex" {
		t.Fatalf("unexpected codex output: %q (err=%v)", out, err)
	}

	// Subcommand dispatch: omarchy-agents usage list
	rc, out = captureStdout(t, func() int {
		return run([]string{"omarchy-agents", "usage", "list"})
	})
	names := strings.Fields(out)
	if rc != 0 || len(names) != 25 || !slices.Contains(names, "opencode-other") || !slices.Contains(names, "pi-other") {
		t.Fatalf("usage list rc=%d names=%v", rc, names)
	}

	// Symlink dispatch: omarchy-agent-usage-update claude
	rc = run([]string{"omarchy-agent-usage-update", "claude"})
	if rc != 0 {
		t.Fatalf("omarchy-agent-usage-update claude rc=%d", rc)
	}
	if _, err := os.Stat(filepath.Join(home, ".local", "state", "omarchy", "agents", "usage", "claude.json")); err != nil {
		t.Fatalf("expected claude.json written by update: %v", err)
	}

	// Symlink & subcommand dispatch: omarchy-agent-account-state list
	rc, out = captureStdout(t, func() int {
		return run([]string{"omarchy-agent-account-state", "list"})
	})
	if rc != 0 || !strings.HasPrefix(strings.TrimSpace(out), "[") {
		t.Fatalf("omarchy-agent-account-state list rc=%d out=%q", rc, out)
	}
	rc, out = captureStdout(t, func() int {
		return run([]string{"omarchy-agents", "account", "state", "list"})
	})
	if rc != 0 || !strings.HasPrefix(strings.TrimSpace(out), "[") {
		t.Fatalf("account state list rc=%d out=%q", rc, out)
	}

	// Error cases
	if rc := run([]string{"omarchy-agents", "unknown"}); rc == 0 {
		t.Fatalf("unknown command should return non-zero")
	}
	if rc := run([]string{"omarchy-agent-usage-nonexistent"}); rc == 0 {
		t.Fatalf("unknown agent symlink should return non-zero")
	}
}
