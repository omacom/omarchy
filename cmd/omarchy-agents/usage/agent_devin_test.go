package usage

import (
	"os"
	"path/filepath"
	"testing"
	"time"
)

func TestDevinRefreshTimeoutPreservesStaleCache(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OMARCHY_AGENT_PANEL_OPEN", "1")

	creds := filepath.Join(home, ".local", "share", "devin", "credentials.toml")
	if err := os.MkdirAll(filepath.Dir(creds), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(creds, []byte("access_token = \"tok\"\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	old := time.Now().Add(-2 * time.Hour)
	if err := os.Chtimes(creds, old, old); err != nil {
		t.Fatal(err)
	}

	binDir := filepath.Join(home, "bin")
	if err := os.MkdirAll(binDir, 0o755); err != nil {
		t.Fatal(err)
	}
	fakeDevin := filepath.Join(binDir, "devin")
	if err := os.WriteFile(fakeDevin, []byte("#!/bin/sh\nsleep 5\n"), 0o755); err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", binDir+":"+os.Getenv("PATH"))

	origTimeout := devinRefreshTimeout
	devinRefreshTimeout = 100 * time.Millisecond
	t.Cleanup(func() { devinRefreshTimeout = origTimeout })

	start := time.Now()
	if got := devinRefreshUserStatusCache(true); got {
		t.Fatal("devinRefreshUserStatusCache(true) = true on timeout, want false")
	}
	if elapsed := time.Since(start); elapsed > 2*time.Second {
		t.Fatalf("devinRefreshUserStatusCache took %v, expected prompt timeout", elapsed)
	}
}
