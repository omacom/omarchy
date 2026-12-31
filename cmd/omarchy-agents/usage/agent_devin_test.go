package usage

import (
	"encoding/base64"
	"encoding/binary"
	"encoding/json"
	"math"
	"os"
	"path/filepath"
	"testing"
	"time"
)

func testProtoVarint(field uint64, val uint64) []byte {
	var out []byte
	out = binary.AppendUvarint(out, field<<3)
	out = binary.AppendUvarint(out, val)
	return out
}

func testProtoBytes(field uint64, b []byte) []byte {
	var out []byte
	out = binary.AppendUvarint(out, (field<<3)|2)
	out = binary.AppendUvarint(out, uint64(len(b)))
	return append(out, b...)
}

func TestDevinRefreshTimeoutPreservesStaleCache(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("DEVIN_CACHE_DIR", "")
	t.Setenv("DEVIN_DATA_DIR", "")
	t.Setenv("OMARCHY_AGENT_PANEL_OPEN", "1")

	creds := filepath.Join(home, ".local", "share", "devin", "credentials.toml")
	if err := os.MkdirAll(filepath.Dir(creds), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(creds, []byte("access_token = \"tok\"\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	now := time.Now()
	old := now.Add(-2 * time.Hour)
	if err := os.Chtimes(creds, old, old); err != nil {
		t.Fatal(err)
	}

	// Write a stale user_status cache file with Daily quota (60% remaining -> 40% used).
	plan := append(testProtoBytes(2, []byte("Devin Pro")), testProtoVarint(35, 2)...)
	resetUnix := uint64(now.Add(4 * time.Hour).Unix())
	var planStatus []byte
	planStatus = append(planStatus, testProtoBytes(1, plan)...)
	planStatus = append(planStatus, testProtoVarint(14, 60)...)
	planStatus = append(planStatus, testProtoVarint(17, resetUnix)...)
	payload := testProtoBytes(13, planStatus)

	cacheDir := filepath.Join(home, ".cache", "devin", "cli")
	if err := os.MkdirAll(cacheDir, 0o755); err != nil {
		t.Fatal(err)
	}
	cachePayload, err := json.Marshal(map[string]any{
		"fetched_at_secs": float64(now.Add(-time.Hour).Unix()),
		"payload":         base64.StdEncoding.EncodeToString(payload),
	})
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(cacheDir, "user_status.1.bin"), cachePayload, 0o600); err != nil {
		t.Fatal(err)
	}

	binDir := filepath.Join(home, "bin")
	if err := os.MkdirAll(binDir, 0o755); err != nil {
		t.Fatal(err)
	}
	invoked := filepath.Join(home, "devin-invoked")
	fakeDevin := filepath.Join(binDir, "devin")
	script := "#!/bin/sh\ntouch \"" + invoked + "\"\nexec sleep 5\n"
	if err := os.WriteFile(fakeDevin, []byte(script), 0o755); err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", binDir+":"+os.Getenv("PATH"))

	origTimeout := devinRefreshTimeout
	devinRefreshTimeout = 100 * time.Millisecond
	t.Cleanup(func() { devinRefreshTimeout = origTimeout })

	start := time.Now()
	rec := collectDevin(CollectOptions{Force: true, LimitsOnly: true, Snapshot: NewSharedSnapshot(false)})
	elapsed := time.Since(start)

	if _, err := os.Stat(invoked); err != nil {
		t.Fatalf("expected refresh stub to be invoked, stat %s: %v", invoked, err)
	}
	if elapsed < devinRefreshTimeout || elapsed > 2*time.Second {
		t.Fatalf("collectDevin took %v, expected timeout around %v", elapsed, devinRefreshTimeout)
	}
	if got := Str(rec["tierLabel"]); got != "Devin Pro" {
		t.Fatalf("tierLabel = %q, want %q", got, "Devin Pro")
	}
	if stale, _ := rec["limitsStale"].(bool); !stale {
		t.Fatalf("limitsStale = %v, want true", rec["limitsStale"])
	}
	limits := sliceOfMaps(rec["limits"])
	if len(limits) == 0 || Str(limits[0]["label"]) != "Daily" {
		t.Fatalf("limits = %#v, want stale Daily limit preserved", limits)
	}
	if pct, _ := strictFloat(limits[0]["percent"]); math.Abs(pct-0.4) > 1e-6 {
		t.Fatalf("Daily percent = %v, want 0.4", pct)
	}
}
