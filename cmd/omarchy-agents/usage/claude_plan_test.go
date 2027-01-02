package usage

import (
	"net/http"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

// #26322: after a cancellation the saved sign-in still says Max and the usage
// endpoint answers 429, so the last limits were kept and read 0% once reset.
func TestClaudeCancelledAccountDropsPaidLimits(t *testing.T) {
	home := setupIsolatedHome(t)
	claudeDir := filepath.Join(home, ".claude")
	accountsDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "accounts")
	personalDir := filepath.Join(accountsDir, "claude", "personal")
	expires := time.Now().Add(time.Hour).UnixMilli()
	for dir, token := range map[string]string{claudeDir: "token-work", personalDir: "token-personal"} {
		_ = WriteJSON(filepath.Join(dir, ".credentials.json"), map[string]any{"claudeAiOauth": map[string]any{
			"accessToken": token, "expiresAt": expires, "rateLimitTier": "default_claude_max_20x", "subscriptionType": "max",
		}})
	}
	_ = WriteJSON(filepath.Join(accountsDir, "claude.json"), map[string]any{
		"active": "work", "threshold": 95,
		"accounts": []any{
			map[string]any{"id": "work", "label": "Work", "home": "", "primary": true},
			map[string]any{"id": "personal", "label": "Personal", "home": personalDir, "primary": false},
		},
	})
	cacheDir, err := CacheRoot()
	if err != nil {
		t.Fatal(err)
	}
	cachePath := filepath.Join(cacheDir, "claude-limits-personal.json")
	seedCache := func(age time.Duration) {
		_ = WriteJSON(cachePath, map[string]any{
			"fetchedAtMs": time.Now().Add(-age).UnixMilli(),
			"limits": []any{map[string]any{
				"label": "Weekly (7-day)", "percent": 1.0, "resetsAt": time.Now().Add(-time.Minute).UTC().Format(time.RFC3339),
			}},
		})
	}

	orgType, profileStatus, usageStatus := "claude_free", 200, 429
	profileCalls := 0
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		if strings.HasSuffix(r.URL.Path, "/profile") {
			if r.Header.Get("Authorization") != "Bearer token-personal" {
				t.Fatal("profile requested for the wrong account")
			}
			profileCalls++
			return jsonResponse(profileStatus, map[string]any{"organization": map[string]any{"organization_type": orgType}}), nil
		}
		if r.Header.Get("Authorization") == "Bearer token-personal" && usageStatus != 200 {
			return jsonResponse(usageStatus, "{}"), nil
		}
		return jsonResponse(200, map[string]any{"seven_day": map[string]any{"utilization": 97.0}}), nil
	})
	personal := func(force bool) map[string]any {
		t.Helper()
		rec, err := collectClaude(CollectOptions{Force: force})
		if err != nil {
			t.Fatal(err)
		}
		return rec["accounts"].([]map[string]any)[1]
	}
	expectKept := func(why string, acc map[string]any) {
		t.Helper()
		if acc["plan"] != "Max 20x" || len(sliceOfMaps(acc["limits"])) != 1 || acc["subscribed"] == false {
			t.Fatalf("%s: paid account should keep its plan and limits, got %#v", why, acc)
		}
	}
	expectFree := func(why string, acc map[string]any) {
		t.Helper()
		if acc["plan"] != "Free" || len(sliceOfMaps(acc["limits"])) != 0 || acc["subscribed"] != false || acc["usageStatusText"] != "" {
			t.Fatalf("%s: want Free with no limits, got %#v", why, acc)
		}
	}

	// Paid accounts get a 429 too, and a profile that can't be read proves nothing.
	orgType = "claude_max"
	seedCache(time.Hour)
	expectKept("profile says Max", personal(true))
	orgType, profileStatus = "claude_free", 500
	expectKept("profile unavailable", personal(true))

	// Limits measured minutes ago are still current, so the profile isn't asked.
	profileStatus, profileCalls = 200, 0
	seedCache(time.Minute)
	expectKept("recent limits", personal(true))
	if profileCalls != 0 {
		t.Fatalf("asked the profile %d times over recent limits", profileCalls)
	}

	seedCache(time.Hour)
	expectFree("cancelled", personal(true))
	// The answer is remembered: no request right after, and none once the
	// access token lapses, when nothing can be asked.
	profileCalls = 0
	expectFree("remembered", personal(false))
	if profileCalls != 0 {
		t.Fatalf("asked the profile %d times right after it answered", profileCalls)
	}
	profileStatus = 503
	expectFree("profile temporarily unavailable", personal(true))
	profileStatus = 200
	creds := ReadJSON(filepath.Join(personalDir, ".credentials.json"))
	Obj(creds["claudeAiOauth"])["expiresAt"] = 1000
	_ = WriteJSON(filepath.Join(personalDir, ".credentials.json"), creds)
	if acc := personal(true); acc["plan"] != "Free" || acc["subscribed"] != false || acc["usageStatusText"] != "Sign-in expired" {
		t.Fatalf("lapsed free account: got %#v", acc)
	}

	// Subscribing again brings the plan back, and the limits once they're read.
	Obj(creds["claudeAiOauth"])["expiresAt"] = expires
	_ = WriteJSON(filepath.Join(personalDir, ".credentials.json"), creds)
	orgType = "claude_max"
	for _, force := range []bool{true, false} {
		if acc := personal(force); acc["plan"] != "Max 20x" || acc["subscribed"] == false {
			t.Fatalf("subscribed again but rate limited: got %#v", acc)
		}
	}
	usageStatus = 200
	expectKept("subscribed again", personal(true))
}

func TestClaudeFreeWithoutHistory(t *testing.T) {
	home := setupIsolatedHome(t)
	_ = WriteJSON(filepath.Join(home, ".claude", ".credentials.json"), map[string]any{
		"claudeAiOauth": map[string]any{"accessToken": "token-personal", "subscriptionType": "max"},
	})
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		if strings.HasSuffix(r.URL.Path, "/profile") {
			return jsonResponse(200, map[string]any{"organization": map[string]any{"organization_type": "claude_free"}}), nil
		}
		return jsonResponse(429, "{}"), nil
	})
	rec, err := collectClaude(CollectOptions{})
	if err != nil {
		t.Fatal(err)
	}
	if rec["ready"] != true || rec["tierLabel"] != "Free" {
		t.Fatalf("free account hidden before first prompt: ready=%v, tier=%v", rec["ready"], rec["tierLabel"])
	}

	t.Setenv("CLAUDE_CONFIG_DIR", t.TempDir())
	rec, err = collectClaude(CollectOptions{})
	if err != nil {
		t.Fatal(err)
	}
	if rec["ready"] == true || rec["tierLabel"] != "" {
		t.Fatal("cached Free plan shown without a login")
	}
}
