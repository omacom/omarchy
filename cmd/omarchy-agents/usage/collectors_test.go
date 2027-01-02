package usage

import (
	"bytes"
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"
)

type roundTripFunc func(*http.Request) (*http.Response, error)

func (f roundTripFunc) RoundTrip(r *http.Request) (*http.Response, error) {
	return f(r)
}

func jsonResponse(status int, body any, headers ...string) *http.Response {
	var raw []byte
	switch v := body.(type) {
	case string:
		raw = []byte(v)
	case []byte:
		raw = v
	default:
		raw, _ = json.Marshal(v)
	}
	h := make(http.Header)
	h.Set("Content-Type", "application/json")
	for i := 0; i+1 < len(headers); i += 2 {
		h.Set(headers[i], headers[i+1])
	}
	return &http.Response{
		StatusCode: status,
		Header:     h,
		Body:       io.NopCloser(bytes.NewReader(raw)),
	}
}

func withMockHTTP(t *testing.T, fn roundTripFunc) {
	t.Helper()
	prev := testRoundTripper
	testRoundTripper = fn
	t.Cleanup(func() { testRoundTripper = prev })
}

func TestClaudeMultiAccountLimitsAndLock(t *testing.T) {
	home := setupIsolatedHome(t)
	accountsDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "accounts")
	writeCreds := func(dir, tok string, expMs int64, tier string) {
		_ = WriteJSON(filepath.Join(dir, ".credentials.json"), map[string]any{
			"claudeAiOauth": map[string]any{
				"accessToken":      tok,
				"expiresAt":        expMs,
				"rateLimitTier":    tier,
				"subscriptionType": "max",
			},
		})
	}
	futureMs := time.Now().Add(time.Hour).UnixMilli()
	writeCreds(filepath.Join(home, ".claude"), "token-main", futureMs, "default_claude_max_20x")
	writeCreds(filepath.Join(accountsDir, "claude", "work"), "token-work", futureMs, "default_claude_max_5x")
	writeCreds(filepath.Join(accountsDir, "claude", "old"), "token-old", 1000, "default_claude_max_5x")
	_ = os.MkdirAll(filepath.Join(home, ".claude", "projects"), 0o755)

	cacheDir, err := CacheRoot()
	if err != nil {
		t.Fatal(err)
	}
	// Parked lapsed account still has last-known numbers on disk.
	_ = WriteJSON(filepath.Join(cacheDir, "claude-limits-old.json"), map[string]any{
		"fetchedAtMs": 1,
		"limits": []any{
			map[string]any{"label": "Weekly (7-day)", "percent": 0.4, "resetsAt": time.Now().Add(3 * time.Hour).UTC().Format(time.RFC3339)},
		},
	})
	_ = WriteJSON(filepath.Join(accountsDir, "claude.json"), map[string]any{
		"active":    "work",
		"threshold": 95,
		"accounts": []any{
			map[string]any{"id": "main", "label": "Main", "home": "", "primary": true, "email": "me@example.com"},
			map[string]any{"id": "work", "label": "Work", "home": filepath.Join(accountsDir, "claude", "work"), "primary": false, "email": "work@example.com", "accountId": "u-work"},
			map[string]any{"id": "old", "label": "Old", "home": filepath.Join(accountsDir, "claude", "old"), "primary": false, "email": "old@example.com"},
		},
	})

	usageByToken := map[string]float64{"token-main": 97.0, "token-work": 12.0}
	var mu sync.Mutex
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		mu.Lock()
		defer mu.Unlock()
		tok := r.Header.Get("Authorization")
		if len(tok) > 7 {
			tok = tok[7:]
		}
		u, ok := usageByToken[tok]
		if !ok {
			return nil, errors.New("down")
		}
		return jsonResponse(200, map[string]any{
			"five_hour": map[string]any{"utilization": u},
			"seven_day": map[string]any{"utilization": 5.0},
		}), nil
	})

	rec, err := collectClaude(CollectOptions{Force: true})
	if err != nil {
		t.Fatalf("collectClaude: %v", err)
	}
	accs, ok := rec["accounts"].([]map[string]any)
	if !ok || len(accs) != 3 {
		t.Fatalf("accounts = %#v, want 3 entries", rec["accounts"])
	}
	if accs[0]["plan"] != "Max 20x" || accs[1]["plan"] != "Max 5x" || accs[1]["active"] != true || accs[2]["stale"] != true {
		t.Fatalf("accounts metadata mismatch: %#v", accs)
	}
	if Str(accs[2]["usageStatusText"]) != "Sign-in expired" {
		t.Fatalf("lapsed account status = %v, want Sign-in expired", accs[2]["usageStatusText"])
	}
	if Str(rec["tierLabel"]) != "Max 5x" || Str(rec["accountName"]) != "work@example.com" {
		t.Fatalf("active account record fields mismatch: tier=%v acct=%v", rec["tierLabel"], rec["accountName"])
	}
	lim0 := rec["limits"].([]map[string]any)
	if len(lim0) == 0 || Finite(lim0[0]["percent"]) != 0.12 {
		t.Fatalf("active limits = %#v, want 0.12", lim0)
	}

	// Verify collection waits for .claude.lock during an account switch.
	lockPath := filepath.Join(accountsDir, ".claude.lock")
	lf, err := os.OpenFile(lockPath, os.O_CREATE|os.O_RDWR, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	if err := syscall.Flock(int(lf.Fd()), syscall.LOCK_EX); err != nil {
		t.Fatal(err)
	}
	done := make(chan struct{})
	go func() {
		_, _ = collectClaude(CollectOptions{Force: true})
		close(done)
	}()
	select {
	case <-done:
		t.Fatalf("collectClaude did not wait for .claude.lock")
	case <-time.After(150 * time.Millisecond):
	}
	_ = syscall.Flock(int(lf.Fd()), syscall.LOCK_UN)
	_ = lf.Close()
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		t.Fatalf("collectClaude hung after releasing .claude.lock")
	}

	// Reset windows on a lapsed account (even with future-dated cache mtime) read as 0%.
	oldCache := filepath.Join(cacheDir, "claude-limits-old.json")
	_ = WriteJSON(oldCache, map[string]any{
		"fetchedAtMs": 1,
		"limits": []any{
			map[string]any{"label": "Session (5-hour)", "percent": 0.99, "resetsAt": time.Now().Add(-5 * time.Minute).UTC().Format(time.RFC3339)},
		},
	})
	future := time.Now().Add(time.Hour)
	_ = os.Chtimes(oldCache, future, future)
	rec2, err := collectClaude(CollectOptions{Force: true})
	if err != nil {
		t.Fatalf("collectClaude rec2: %v", err)
	}
	oldAcc := rec2["accounts"].([]map[string]any)[2]
	oldLims := oldAcc["limits"].([]map[string]any)
	if len(oldLims) != 1 || Finite(oldLims[0]["percent"]) != 0 || oldAcc["stale"] != true {
		t.Fatalf("reset lapsed account = %#v, want 0%% & stale", oldAcc)
	}

	// Primary home switched to new accountUuid must not inherit old subscription's limits.
	_ = WriteJSON(filepath.Join(home, ".claude.json"), map[string]any{"oauthAccount": map[string]any{"accountUuid": "u-new"}})
	_ = WriteJSON(filepath.Join(cacheDir, "claude-limits.json"), map[string]any{
		"fetchedAtMs": NowMs(),
		"limits":      []any{map[string]any{"label": "Session (5-hour)", "percent": 0.55, "resetsAt": time.Now().Add(3 * time.Hour).UTC().Format(time.RFC3339)}},
	})
	mu.Lock()
	delete(usageByToken, "token-main")
	mu.Unlock()
	rec3, err := collectClaude(CollectOptions{Force: true})
	if err != nil {
		t.Fatalf("collectClaude rec3: %v", err)
	}
	mainLims := rec3["accounts"].([]map[string]any)[0]["limits"].([]map[string]any)
	for _, l := range mainLims {
		if Finite(l["percent"]) == 0.55 {
			t.Fatalf("primary home inherited old subscription limits: %#v", mainLims)
		}
	}
}

func TestOpenRouterDeepSeekMiniMaxZaiHTTP(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OPENROUTER_API_KEY", "sk-or-test")
	t.Setenv("DEEPSEEK_API_KEY", "sk-ds-test")
	t.Setenv("MINIMAX_API_KEY", "sk-mm-test")
	t.Setenv("ZAI_API_KEY", "sk-zai-test")

	resetMs := time.Now().Add(2 * time.Hour).UnixMilli()
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		switch r.URL.Host + r.URL.Path {
		case "openrouter.ai/api/v1/key":
			return jsonResponse(200, map[string]any{"data": map[string]any{"limit": 100.0, "limit_remaining": 75.0, "usage_daily": 2.5, "usage_monthly": 25.0}}), nil
		case "openrouter.ai/api/v1/credits":
			return jsonResponse(200, map[string]any{"data": map[string]any{"total_credits": 50.0, "total_usage": 10.0}}), nil
		case "openrouter.ai/api/v1/activity":
			return jsonResponse(200, map[string]any{"data": []any{}}), nil
		case "api.deepseek.com/user/balance":
			return jsonResponse(200, map[string]any{"is_available": true, "balance_infos": []any{map[string]any{"currency": "USD", "total_balance": "12.34"}}}), nil
		case "api.minimax.io/v1/api/openplatform/coding_plan/remains":
			return jsonResponse(200, map[string]any{
				"base_resp": map[string]any{"status_code": 0},
				"model_remains": []any{map[string]any{
					"model_name":                   "MiniMax-M2.5",
					"current_interval_total_count": 100,
					"current_interval_usage_count": 70, // remaining = 70 -> used = 30%
					"end_time":                     resetMs,
				}},
			}), nil
		case "api.z.ai/api/monitor/usage/quota/limit":
			return jsonResponse(200, map[string]any{
				"code": 200, "success": true,
				"data": map[string]any{
					"level": "pro",
					"limits": []any{
						map[string]any{"type": "TOKENS_LIMIT", "unit": 3, "number": 5, "percentage": 40, "nextResetTime": resetMs},
					},
				},
			}), nil
		}
		return jsonResponse(404, map[string]any{}), nil
	})
	_ = home

	orRec := collectOpenRouter(CollectOptions{Force: true})
	if orRec["ready"] != true || Finite(Obj(orRec["balance"])["remaining"]) != 40 {
		t.Fatalf("openrouter record unexpected: ready=%v balance=%#v", orRec["ready"], orRec["balance"])
	}

	dsRec := collectDeepSeek(CollectOptions{Force: true})
	if dsRec["ready"] != true || Finite(Obj(dsRec["balance"])["remaining"]) != 12.34 {
		t.Fatalf("deepseek record unexpected: ready=%v balance=%#v", dsRec["ready"], dsRec["balance"])
	}

	mmRec := collectMiniMax(CollectOptions{Force: true})
	if mmRec["ready"] != true {
		t.Fatalf("minimax record unexpected: %#v", mmRec)
	}

	zaiRec := collectZai(CollectOptions{Force: true})
	if zaiRec["ready"] != true || Str(zaiRec["tierLabel"]) != "Pro" {
		t.Fatalf("zai record unexpected: ready=%v tier=%v", zaiRec["ready"], zaiRec["tierLabel"])
	}
}

func TestFireworksCheckKeyAndCursorRPC(t *testing.T) {
	home := setupIsolatedHome(t)
	fwAuth := filepath.Join(home, "auth.ini")
	_ = os.WriteFile(fwAuth, []byte("[default]\napi_key = fw-key\naccount_id = acct-1\n"), 0o600)

	curAuth := filepath.Join(home, "cursor.json")
	_ = WriteJSON(curAuth, map[string]any{"accessToken": "cur-tok"})

	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		switch {
		case r.URL.Path == "/v1/accounts/acct-1":
			return jsonResponse(200, map[string]any{"name": "accounts/acct-1"}), nil
		case r.URL.Path == "/agent.v1.DashboardService/GetUsageSummary":
			return jsonResponse(200, map[string]any{
				"billingCycleStart": "1700000000000",
				"billingCycleEnd":   "1900000000000",
				"individualUsage": map[string]any{
					"plan": map[string]any{"enabled": true, "used": 2500, "limit": 10000},
				},
			}), nil
		case r.URL.Path == "/agent.v1.DashboardService/GetCurrentPeriodUsage":
			return jsonResponse(200, map[string]any{}), nil
		}
		return jsonResponse(404, map[string]any{}), nil
	})

	fwRec := collectFireworks(CollectOptions{CheckKey: true, AuthPath: fwAuth, APIBaseURL: "https://api.fireworks.ai"})
	if fwRec["ready"] != true || Str(fwRec["usageStatusText"]) != "" {
		t.Fatalf("fireworks --check-key failed: %#v", fwRec)
	}

	curRec := collectCursor(CollectOptions{Force: true, AuthPath: curAuth, APIBaseURL: "https://api2.cursor.sh"})
	if curRec["ready"] != true {
		t.Fatalf("cursor record unexpected: %#v", curRec)
	}
}

func TestGrokUnifiedLimitsAndMultiAccount(t *testing.T) {
	home := setupIsolatedHome(t)
	accountsDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "accounts")
	periodEnd := time.Now().Add(9 * 24 * time.Hour).UTC().Format(time.RFC3339)
	expFuture := time.Now().Add(6 * time.Hour).UTC().Format(time.RFC3339)
	writeGrok := func(dir, tok, user, tier string) {
		_ = WriteJSON(filepath.Join(dir, "auth.json"), map[string]any{
			"https://auth.x.ai::client": map[string]any{
				"key": tok, "user_id": user, "email": user + "@example.com", "expires_at": expFuture,
			},
		})
		_ = WriteJSON(filepath.Join(dir, "settings_cache.json"), map[string]any{
			"payload": `{"settings":{"subscription_tier_display":"` + tier + `"}}`,
		})
	}
	writeGrok(filepath.Join(home, ".grok"), "token-main", "u-main", "X Premium+")
	sideHome := filepath.Join(accountsDir, "grok", "side")
	writeGrok(sideHome, "token-side", "u-side", "SuperGrok")
	_ = WriteJSON(filepath.Join(accountsDir, "grok.json"), map[string]any{
		"active":    "side",
		"threshold": 90,
		"accounts": []any{
			map[string]any{"id": "main", "label": "Main", "home": "", "primary": true},
			map[string]any{"id": "side", "label": "Side", "home": sideHome, "primary": false},
		},
	})

	used := map[string]float64{"token-main": 42.0, "token-side": 7.0}
	var dropMonthlyUsed bool
	var forcePeriodEnd string
	var forceCreditPct *float64
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		tok := strings.TrimPrefix(r.Header.Get("Authorization"), "Bearer ")
		if r.URL.RawQuery == "format=credits" {
			end := periodEnd
			if forcePeriodEnd != "" {
				end = forcePeriodEnd
			}
			cfg := map[string]any{
				"currentPeriod":    map[string]any{"type": "USAGE_PERIOD_TYPE_WEEKLY", "end": end},
				"billingPeriodEnd": periodEnd,
			}
			if v, ok := used[tok]; ok && v != 0 {
				cfg["creditUsagePercent"] = v
			}
			if forceCreditPct != nil {
				cfg["creditUsagePercent"] = *forceCreditPct
			}
			if tok == "token-unified" || tok == "token-unified-new" {
				cfg["isUnifiedBillingUser"] = true
			}
			return jsonResponse(200, map[string]any{"config": cfg}), nil
		}
		quota, u := 1000.0, 900.0
		if tok == "token-unified-new" {
			quota, u = 0, 0
		}
		cfg := map[string]any{
			"isUnifiedBillingUser": true,
			"billingPeriodStart":   time.Now().Add(-20 * 24 * time.Hour).UTC().Format(time.RFC3339),
			"billingPeriodEnd":     periodEnd,
			"monthlyLimit":         map[string]any{"val": quota},
		}
		if !dropMonthlyUsed {
			cfg["used"] = map[string]any{"val": u}
		}
		return jsonResponse(200, map[string]any{"config": cfg}), nil
	})

	rec := collectGrok(CollectOptions{Force: true})
	accs, ok := rec["accounts"].([]map[string]any)
	if !ok || len(accs) != 2 {
		t.Fatalf("grok accounts = %#v", rec["accounts"])
	}
	if Str(rec["tierLabel"]) != "SuperGrok" || accs[0]["id"] != "main" || accs[1]["id"] != "side" || accs[1]["active"] != true {
		t.Fatalf("grok multi-account mismatch: tier=%v accs=%#v", rec["tierLabel"], accs)
	}
	limMain := accs[0]["limits"].([]map[string]any)
	limSide := accs[1]["limits"].([]map[string]any)
	if len(limMain) != 1 || Finite(limMain[0]["percent"]) != 0.42 || len(limSide) != 1 || Finite(limSide[0]["percent"]) != 0.07 {
		t.Fatalf("grok limits mismatch: main=%#v side=%#v", limMain, limSide)
	}

	// Single-account unified billing: monthly quota, missing `used` keeps stale,
	// new unified (quota=0) shows Weekly 0%, weekly+monthly shows both.
	_ = os.Remove(filepath.Join(accountsDir, "grok.json"))
	writeGrok(filepath.Join(home, ".grok"), "token-unified", "u-uni", "SuperGrok")
	uni := collectGrok(CollectOptions{Force: true})
	uniLims := uni["limits"].([]map[string]any)
	if len(uniLims) != 1 || Str(uniLims[0]["label"]) != "Monthly" || Finite(uniLims[0]["percent"]) != 0.9 || uni["limitsStale"] != false {
		t.Fatalf("unified monthly = %#v", uni)
	}
	dropMonthlyUsed = true
	uniMissing := collectGrok(CollectOptions{Force: true})
	dropMonthlyUsed = false
	uniMissLims := uniMissing["limits"].([]map[string]any)
	if len(uniMissLims) != 1 || Finite(uniMissLims[0]["percent"]) != 0.9 || uniMissing["limitsStale"] != true {
		t.Fatalf("unified missing used should keep stale 0.9: %#v", uniMissing)
	}
	pct30 := 30.0
	forceCreditPct = &pct30
	uniBoth := collectGrok(CollectOptions{Force: true})
	forceCreditPct = nil
	bothLims := uniBoth["limits"].([]map[string]any)
	if len(bothLims) != 2 || Str(bothLims[0]["label"]) != "Weekly" || Finite(bothLims[0]["percent"]) != 0.3 || Str(bothLims[1]["label"]) != "Monthly" || Finite(bothLims[1]["percent"]) != 0.9 {
		t.Fatalf("unified weekly+monthly = %#v", bothLims)
	}
	writeGrok(filepath.Join(home, ".grok"), "token-unified-new", "u-uninew", "SuperGrok")
	uniNew := collectGrok(CollectOptions{Force: true})
	newLims := uniNew["limits"].([]map[string]any)
	if len(newLims) != 1 || Str(newLims[0]["label"]) != "Weekly" || Finite(newLims[0]["percent"]) != 0 {
		t.Fatalf("new unified = %#v", newLims)
	}
	// Untouched period (0%) followed by ended period without percentage keeps stale 0%.
	writeGrok(filepath.Join(home, ".grok"), "token-fresh", "u-fresh", "X Premium+")
	freshRec := collectGrok(CollectOptions{Force: true})
	freshLims := freshRec["limits"].([]map[string]any)
	if len(freshLims) != 1 || Finite(freshLims[0]["percent"]) != 0 || freshRec["limitsStale"] != false {
		t.Fatalf("fresh untouched = %#v", freshRec)
	}
	forcePeriodEnd = time.Now().Add(-time.Hour).UTC().Format(time.RFC3339)
	endedRec := collectGrok(CollectOptions{Force: true})
	forcePeriodEnd = ""
	if endedRec["limitsStale"] != true {
		t.Fatalf("ended period without pct should keep stale: %#v", endedRec)
	}
}

func TestAgyCLITimeoutAndNoBrowserOpen(t *testing.T) {
	home := setupIsolatedHome(t)
	binDir := filepath.Join(home, "bin")
	if err := os.MkdirAll(binDir, 0o755); err != nil {
		t.Fatal(err)
	}
	prevTimeout := agyProbeTimeout
	agyProbeTimeout = 200 * time.Millisecond
	t.Cleanup(func() { agyProbeTimeout = prevTimeout })

	writeExec := func(name, content string) {
		t.Helper()
		if err := os.WriteFile(filepath.Join(binDir, name), []byte(content), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	writeExec("xdg-open", "#!/bin/bash\n: > \"$HOME/browser-opened\"\n")
	writeExec("secret-tool", "#!/bin/bash\ncat \"$HOME/keyring.json\" 2>/dev/null\n")
	t.Setenv("PATH", binDir+":/usr/bin:/bin")
	t.Setenv("AGY_DIR", filepath.Join(home, "agy"))
	_ = WriteJSON(filepath.Join(home, "keyring.json"), map[string]any{
		"auth_method": "consumer",
		"token":       map[string]any{"access_token": "tok", "refresh_token": "ref", "expiry": time.Now().Add(time.Hour).UTC().Format(time.RFC3339)},
	})
	// Seed cached limits via a successful run first.
	resetAt := time.Now().Add(2 * time.Hour).UTC().Format(time.RFC3339)
	writeExec("agy", `#!/bin/bash
printf '{"status":"SUCCESS","command":{"name":"usage","data":{"groups":[{"name":"Gemini Models","buckets":[{"id":"gemini-5h","window":"5h","remaining_fraction":0.9,"reset_time":"`+resetAt+`"}]}]}}}\n'
`)
	okRec, err := collectAgy(CollectOptions{Force: true})
	if err != nil || len(okRec["limits"].([]map[string]any)) != 1 {
		t.Fatalf("initial agy collect failed: %v %#v", err, okRec)
	}

	// Sign-in prompt + deadline: must not open browser, must report Sign-in expired & no retry,
	// and must terminate the process group cleanly well under the child's 5s sleep.
	writeExec("agy", "#!/bin/bash\nxdg-open https://example.test/\necho 'Authentication required. Please visit the URL to log in:' >&2\nsleep 5\n")
	start := time.Now()
	authRec, err := collectAgy(CollectOptions{Force: true})
	elapsed := time.Since(start)
	if err != nil {
		t.Fatalf("auth timeout agy collect err: %v", err)
	}
	if elapsed >= 2*time.Second {
		t.Fatalf("auth timeout probe hung past deadline: elapsed=%v", elapsed)
	}
	if _, err := os.Stat(filepath.Join(home, "browser-opened")); err == nil {
		t.Fatal("background agy probe opened browser via xdg-open")
	}
	if Str(authRec["usageStatusText"]) != "Sign-in expired" || authRec["limitsStale"] != true || authRec["retryAdvised"] != false {
		t.Fatalf("auth prompt timeout record = %#v", authRec)
	}

	// Silent timeout: must keep stale limits, set retryAdvised=true, and stay bounded.
	writeExec("agy", "#!/bin/bash\nsleep 5\n")
	start = time.Now()
	silentRec, err := collectAgy(CollectOptions{Force: true})
	elapsed = time.Since(start)
	if err != nil {
		t.Fatalf("silent timeout agy collect err: %v", err)
	}
	if elapsed >= 2*time.Second {
		t.Fatalf("silent timeout probe hung past deadline: elapsed=%v", elapsed)
	}
	if silentRec["retryAdvised"] != true || silentRec["limitsStale"] != true {
		t.Fatalf("silent timeout record = %#v", silentRec)
	}
}

func TestRunUpdateConcurrentAllBuiltins(t *testing.T) {
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	writeJSONL(t, filepath.Join(home, ".pi", "agent", "sessions", "s1.jsonl"), []any{
		map[string]any{"type": "session", "id": "s1", "timestamp": now},
		map[string]any{"type": "message", "id": "u1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{"type": "message", "id": "a1", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "anthropic", "model": "claude-sonnet-4-6",
			"usage": map[string]any{"input": 100, "output": 50},
		}},
	})

	// Run all 23 built-in collectors concurrently under -race with empty OMARCHY_PATH.
	t.Setenv("OMARCHY_PATH", "")
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return nil, errors.New("offline")
	})

	rc := RunUpdate([]string{"--force"}, nil)
	if rc != 0 {
		t.Fatalf("RunUpdate returned %d, want 0", rc)
	}
	usageDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "usage")
	for _, agent := range AgentNames {
		raw, err := os.ReadFile(filepath.Join(usageDir, agent+".json"))
		if err != nil {
			t.Errorf("missing output for %s: %v", agent, err)
			continue
		}
		var rec map[string]any
		if err := json.Unmarshal(raw, &rec); err != nil {
			t.Errorf("invalid JSON for %s: %v", agent, err)
			continue
		}
		if Str(rec["id"]) != agent {
			t.Errorf("%s record id = %v", agent, rec["id"])
		}
	}
	clRec := ReadJSON(filepath.Join(usageDir, "claude.json"))
	if TokenCount(clRec["todayTotalTokens"]) != 150 {
		t.Errorf("claude todayTotalTokens = %v, want 150", clRec["todayTotalTokens"])
	}
}

func TestRunUpdateThinWrappersAndAccountStateStubs(t *testing.T) {
	home := setupIsolatedHome(t)
	fakeOmarchy := t.TempDir()
	binDir := filepath.Join(fakeOmarchy, "bin")
	if err := os.MkdirAll(binDir, 0o755); err != nil {
		t.Fatal(err)
	}

	// Thin wrapper for built-in collector claude: must run in-process (even with
	// no omarchy-agents-core binary on PATH!).
	writeFile := func(path, content string) {
		t.Helper()
		if err := os.WriteFile(path, []byte(content), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	writeFile(filepath.Join(binDir, "omarchy-agent-usage-claude"),
		"#!/bin/bash\n\n# omarchy:summary=Print the Claude Code usage record as JSON\n# omarchy:hidden=true\n\nexec omarchy-agents-core usage collect claude \"$@\"\n")
	// Custom third-party collector: must run externally.
	writeFile(filepath.Join(binDir, "omarchy-agent-usage-custom"),
		"#!/bin/bash\necho '{\"id\":\"custom\",\"name\":\"Custom\"}'\n")
	// Thin wrapper for account state: must run in-process when no PATH stub overrides it.
	writeFile(filepath.Join(binDir, "omarchy-agent-account-state"),
		"#!/bin/bash\n\n# omarchy:summary=State\n\nexec omarchy-agents-core account state \"$@\"\n")

	accountsDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "accounts")
	if err := os.MkdirAll(accountsDir, 0o755); err != nil {
		t.Fatal(err)
	}
	writeFile(filepath.Join(accountsDir, "claude.json"), "{}\n")

	t.Setenv("OMARCHY_PATH", fakeOmarchy)
	t.Setenv("PATH", "/bin:/usr/bin")
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return nil, errors.New("offline")
	})

	var calls []string
	rc := RunUpdate([]string{"--force"}, func(args []string) int {
		calls = append(calls, strings.Join(args, " "))
		return 0
	})
	if rc != 0 {
		t.Fatalf("RunUpdate returned %d, want 0", rc)
	}
	usageDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "usage")
	if cl := ReadJSON(filepath.Join(usageDir, "claude.json")); Str(cl["id"]) != "claude" {
		t.Fatalf("claude.json missing or wrong: %#v", cl)
	}
	if cu := ReadJSON(filepath.Join(usageDir, "custom.json")); Str(cu["name"]) != "Custom" {
		t.Fatalf("custom.json missing or wrong: %#v", cu)
	}
	if len(calls) != 2 || calls[0] != "refresh" || calls[1] != "alert claude" {
		t.Fatalf("in-process account state calls = %#v, want [refresh, alert claude]", calls)
	}

	// A PATH stub for omarchy-agent-account-state must override the thin wrapper.
	stubDir := t.TempDir()
	stubLog := filepath.Join(stubDir, "calls.log")
	writeFile(filepath.Join(stubDir, "omarchy-agent-account-state"),
		"#!/bin/bash\nprintf '%s\\n' \"$*\" >>"+stubLog+"\n")
	t.Setenv("PATH", stubDir+":/bin:/usr/bin")
	calls = nil
	if rc := RunUpdate([]string{"claude"}, func(args []string) int {
		calls = append(calls, strings.Join(args, " "))
		return 0
	}); rc != 0 {
		t.Fatalf("RunUpdate with PATH stub returned %d, want 0", rc)
	}
	if len(calls) != 0 {
		t.Fatalf("expected PATH stub to run instead of in-process, got %#v", calls)
	}
	rawLog, err := os.ReadFile(stubLog)
	if err != nil {
		t.Fatalf("read stub log: %v", err)
	}
	if got := strings.TrimSpace(string(rawLog)); got != "refresh\nalert claude" {
		t.Fatalf("PATH stub log = %q, want %q", got, "refresh\nalert claude")
	}
}

func TestFireworksMultiAccountINIOrder(t *testing.T) {
	setupIsolatedHome(t)
	t.Setenv("FIREWORKS_API_KEY", "")
	t.Setenv("FIREWORKS_ACCOUNT_ID", "")

	// 1. Multiple named sections: first section in file order wins deterministically.
	multiPath := filepath.Join(t.TempDir(), "multi.ini")
	if err := os.WriteFile(multiPath, []byte(
		"[z-first]\napi_key = fw-first\naccount_id = acc-first\n\n"+
			"[a-second]\napi_key = fw-second\naccount_id = acc-second\n\n"+
			"[m-third]\napi_key = fw-third\naccount_id = acc-third\n",
	), 0o600); err != nil {
		t.Fatal(err)
	}
	for i := 0; i < 20; i++ {
		key, acc := fireworksCredentials(multiPath)
		if key != "fw-first" || acc != "acc-first" {
			t.Fatalf("iter %d: got (%q, %q), want (fw-first, acc-first)", i, key, acc)
		}
	}

	// 2. [DEFAULT] takes precedence over named sections.
	defPath := filepath.Join(t.TempDir(), "default.ini")
	if err := os.WriteFile(defPath, []byte(
		"[first]\napi_key = fw-first\naccount_id = acc-first\n\n"+
			"[DEFAULT]\napi_key = fw-default\naccount_id = acc-default\n",
	), 0o600); err != nil {
		t.Fatal(err)
	}
	if key, acc := fireworksCredentials(defPath); key != "fw-default" || acc != "acc-default" {
		t.Fatalf("[DEFAULT] precedence: got (%q, %q), want (fw-default, acc-default)", key, acc)
	}

	// 3. Key-only first section must not borrow account_id from a different later section.
	unpairedPath := filepath.Join(t.TempDir(), "unpaired.ini")
	if err := os.WriteFile(unpairedPath, []byte(
		"[first]\napi_key = fw-first\n\n"+
			"[second]\napi_key = fw-second\naccount_id = acc-second\n",
	), 0o600); err != nil {
		t.Fatal(err)
	}
	if key, acc := fireworksCredentials(unpairedPath); key != "fw-first" || acc != "" {
		t.Fatalf("key-only first section: got (%q, %q), want (fw-first, \"\")", key, acc)
	}

	// 4. First section with only account_id must not mis-pair with second section's api_key.
	acctFirstPath := filepath.Join(t.TempDir(), "acct-first.ini")
	if err := os.WriteFile(acctFirstPath, []byte(
		"[first]\naccount_id = acc-first\n\n"+
			"[second]\napi_key = fw-second\naccount_id = acc-second\n",
	), 0o600); err != nil {
		t.Fatal(err)
	}
	if key, acc := fireworksCredentials(acctFirstPath); key != "fw-second" || acc != "acc-second" {
		t.Fatalf("second section paired key+account: got (%q, %q), want (fw-second, acc-second)", key, acc)
	}

	// 5. Named section inherits [DEFAULT] account_id when unset locally.
	inheritPath := filepath.Join(t.TempDir(), "inherit.ini")
	if err := os.WriteFile(inheritPath, []byte(
		"[DEFAULT]\naccount_id = acc-default\n\n"+
			"[work]\napi_key = fw-work\n",
	), 0o600); err != nil {
		t.Fatal(err)
	}
	if key, acc := fireworksCredentials(inheritPath); key != "fw-work" || acc != "acc-default" {
		t.Fatalf("[DEFAULT] account inheritance: got (%q, %q), want (fw-work, acc-default)", key, acc)
	}
}

func TestPiSnapshotDropsBulkyContent(t *testing.T) {
	home := setupIsolatedHome(t)
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	bigText := strings.Repeat("X", 64*1024)
	sessPath := filepath.Join(home, ".pi", "agent", "sessions", "bulky.jsonl")
	writeJSONL(t, sessPath, []any{
		map[string]any{"type": "session", "id": "s-bulk", "timestamp": now},
		map[string]any{"type": "message", "id": "u1", "timestamp": now, "message": map[string]any{
			"role": "user", "content": []any{map[string]any{"type": "text", "text": bigText}},
		}},
		map[string]any{"type": "message", "id": "a1", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "anthropic", "model": "claude-sonnet-4-6",
			"responseId": "resp-1", "timestamp": now,
			"content": bigText,
			"usage":   map[string]any{"input": 120, "output": 80},
		}},
		map[string]any{"type": "message", "id": "t1", "timestamp": now, "message": map[string]any{
			"role": "toolResult", "content": bigText,
			"usage": map[string]any{"input": 30, "output": 10},
		}},
		map[string]any{"type": "compaction", "id": "c1", "timestamp": now, "summary": bigText, "usage": map[string]any{"input": 20, "output": 5}},
	})

	snap := NewSharedSnapshot(true)
	rows, ok := ScanPiSessions(snap, func(p, _ string, _ map[string]any) bool { return p == "anthropic" }, nil)
	if !ok || len(rows) == 0 {
		t.Fatalf("ScanPiSessions failed: ok=%v rows=%#v", ok, rows)
	}
	var totalIn, totalPrompts int64
	for _, r := range rows {
		totalIn += r.InputTokens
		totalPrompts += r.Prompts
	}
	if totalIn != 170 || totalPrompts != 1 {
		t.Fatalf("got in=%d prompts=%d, want in=170 prompts=1", totalIn, totalPrompts)
	}

	root := filepath.Join(home, ".pi", "agent", "sessions")
	rs := snap.getPiRoot(resolvePath(root))
	if rs == nil || len(rs.files) != 1 {
		t.Fatalf("expected 1 cached pi file, got %#v", rs)
	}
	for _, pl := range rs.files[0].lines {
		if pl.entry != nil {
			if _, has := pl.entry["summary"]; has {
				t.Fatalf("retained pi entry still holds summary: %#v", pl.entry)
			}
			if msg, ok := pl.entry["message"].(map[string]any); ok {
				if _, has := msg["content"]; has {
					t.Fatalf("retained pi entry.message still holds content: %#v", pl.entry)
				}
			}
		}
		if pl.reference != nil {
			if _, has := pl.reference["content"]; has {
				t.Fatalf("retained pi reference still holds content: %#v", pl.reference)
			}
		}
	}
}

func TestRunUpdateRecoversPanickingCollector(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("OMARCHY_PATH", "")

	origOpenRouter := Agents["openrouter"]
	origLocal := Agents["local"]
	origClaude := Agents["claude"]
	t.Cleanup(func() {
		Agents["openrouter"] = origOpenRouter
		Agents["local"] = origLocal
		Agents["claude"] = origClaude
	})

	Agents["openrouter"] = func(opts CollectOptions) (map[string]any, error) {
		panic("boom in collector")
	}
	Agents["local"] = func(opts CollectOptions) (map[string]any, error) {
		opts.Snapshot.withScanSlot(func() {
			panic("boom inside idle scan slot")
		})
		return nil, nil
	}
	Agents["claude"] = func(opts CollectOptions) (map[string]any, error) {
		return BaseRecord("claude", "Claude", map[string]any{"ready": true}), nil
	}

	rc := RunUpdate([]string{"--force", "openrouter", "local", "claude"}, nil)
	if rc == 0 {
		t.Fatalf("expected non-zero exit when a collector panics, got %d", rc)
	}
	usageDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "usage")
	if cl := ReadJSON(filepath.Join(usageDir, "claude.json")); Str(cl["id"]) != "claude" || cl["ready"] != true {
		t.Fatalf("healthy collector claude.json was not written after sibling panic: %#v", cl)
	}
	if _, err := os.Stat(filepath.Join(usageDir, "openrouter.json")); err == nil {
		t.Fatal("panicking collector openrouter.json should not have been written")
	}
	if _, err := os.Stat(filepath.Join(usageDir, "local.json")); err == nil {
		t.Fatal("panicking collector local.json should not have been written")
	}
}

func TestClaudeIndexNanosecondMtimeSkipsReread(t *testing.T) {
	home := setupIsolatedHome(t)
	projects := filepath.Join(home, ".claude", "projects")
	projDir := filepath.Join(projects, "demo")
	transcript := filepath.Join(projDir, "sess-1.jsonl")
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")
	writeJSONL(t, transcript, []any{
		map[string]any{
			"type": "user", "uuid": "u1", "sessionId": "s1", "timestamp": now,
			"message": map[string]any{"role": "user", "content": "hello"},
		},
		map[string]any{
			"type": "assistant", "uuid": "a1", "sessionId": "s1", "timestamp": now,
			"message": map[string]any{
				"id": "msg-1", "role": "assistant", "model": "claude-sonnet-4-6",
				"usage": map[string]any{"input_tokens": 250, "output_tokens": 75},
			},
		},
	})

	// Set a timestamp with sub-microsecond nanosecond digits that float64 (~53 bits)
	// cannot represent accurately and that Number() (>= 1e15) previously clamped to 0.
	targetTime := time.Unix(1776000000, 123456789)
	if err := os.Chtimes(transcript, targetTime, targetTime); err != nil {
		t.Fatal(err)
	}
	info, err := os.Stat(transcript)
	if err != nil {
		t.Fatal(err)
	}
	wantNs := info.ModTime().UnixNano()

	rows1, ok1 := ClaudeCodeUsage(nil, "claude", projects, "", true, false)
	if !ok1 || len(rows1) == 0 {
		t.Fatalf("initial ClaudeCodeUsage failed: ok=%v rows=%#v", ok1, rows1)
	}

	indexPath, err := ClaudeCodeIndexPath(projects)
	if err != nil {
		t.Fatal(err)
	}
	idx := loadClaudeIndex(indexPath)
	fe := idx[transcript]
	if fe == nil {
		t.Fatalf("expected index entry for %s, got %#v", transcript, idx)
	}
	if fe.MtimeNs != wantNs {
		t.Fatalf("reloaded index MtimeNs = %d, want exact %d", fe.MtimeNs, wantNs)
	}

	idxStatBefore, err := os.Stat(indexPath)
	if err != nil {
		t.Fatal(err)
	}
	// Make transcript unreadable (without altering mtime) when non-root so any
	// accidental re-read would fail and set complete=false.
	if os.Geteuid() != 0 {
		if err := os.Chmod(transcript, 0o000); err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() { _ = os.Chmod(transcript, 0o600) })
	}

	rows2, ok2 := ClaudeCodeUsage(nil, "claude", projects, "", true, false)
	if !ok2 || len(rows2) != len(rows1) {
		t.Fatalf("cached reload re-read or failed: ok=%v rows=%#v (want %#v)", ok2, rows2, rows1)
	}
	idxStatAfter, err := os.Stat(indexPath)
	if err != nil {
		t.Fatal(err)
	}
	if !os.SameFile(idxStatBefore, idxStatAfter) || idxStatAfter.ModTime() != idxStatBefore.ModTime() {
		t.Fatal("claude index file was rewritten even though transcript was unchanged")
	}
}

// One claude.ai user in two organizations has two allowances, so each keeps
// its own last-known limits.
func TestClaudeLimitsCachePerOrganization(t *testing.T) {
	home := setupIsolatedHome(t)
	accountsDir := filepath.Join(home, ".local", "state", "omarchy", "agents", "accounts")
	primary := filepath.Join(home, ".claude")
	team := filepath.Join(accountsDir, "claude", "team")
	signIn := func(dir, profile, org, tok string) {
		account := map[string]any{"accountUuid": "u-shared", "emailAddress": "me@example.com"}
		if org != "" {
			account["organizationUuid"] = org
		}
		_ = WriteJSON(profile, map[string]any{"oauthAccount": account})
		_ = WriteJSON(filepath.Join(dir, ".credentials.json"), map[string]any{"claudeAiOauth": map[string]any{
			"accessToken": tok, "expiresAt": time.Now().Add(time.Hour).UnixMilli(), "subscriptionType": "max",
		}})
	}
	signIn(primary, filepath.Join(home, ".claude.json"), "org-personal", "token-personal")
	signIn(team, filepath.Join(team, ".claude.json"), "org-team", "token-team")
	registry := filepath.Join(accountsDir, "claude.json")
	register := func(orgs bool) {
		main := map[string]any{"id": "main", "label": "Main", "home": "", "primary": true, "accountId": "u-shared"}
		work := map[string]any{"id": "team", "label": "Team", "home": team, "primary": false, "accountId": "u-shared"}
		if orgs {
			main["orgId"], work["orgId"] = "org-personal", "org-team"
		}
		_ = WriteJSON(registry, map[string]any{"active": "main", "accounts": []any{main, work}})
	}

	cacheDir, err := CacheRoot()
	if err != nil {
		t.Fatal(err)
	}
	// Written before organizations were told apart, so whose it is is unknown.
	_ = WriteJSON(filepath.Join(cacheDir, "claude-limits-u-shared.json"), map[string]any{
		"fetchedAtMs": NowMs(),
		"limits":      []any{map[string]any{"label": "Session (5-hour)", "percent": 0.55, "resetsAt": time.Now().Add(3 * time.Hour).UTC().Format(time.RFC3339)}},
	})

	online := false
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		used, ok := map[string]float64{"Bearer token-personal": 90, "Bearer token-team": 10}[r.Header.Get("Authorization")]
		if !online || !ok {
			return nil, errors.New("down")
		}
		return jsonResponse(200, map[string]any{"five_hour": map[string]any{
			"utilization": used, "resets_at": time.Now().Add(3 * time.Hour).UTC().Format(time.RFC3339),
		}}), nil
	})
	collect := func() map[string]any {
		t.Helper()
		rec, err := collectClaude(CollectOptions{Force: true})
		if err != nil {
			t.Fatal(err)
		}
		return rec
	}
	percents := func(rec map[string]any) []float64 {
		var out []float64
		accounts, _ := rec["accounts"].([]map[string]any)
		for _, a := range accounts {
			used := -1.0
			if limits := a["limits"].([]map[string]any); len(limits) > 0 {
				used = Finite(limits[0]["percent"])
			}
			out = append(out, used)
		}
		return out
	}
	expect := func(what string, personal, teamUsed float64) {
		t.Helper()
		if got := percents(collect()); len(got) != 2 || got[0] != personal || got[1] != teamUsed {
			t.Fatalf("%s: limits = %v, want [%v %v]", what, got, personal, teamUsed)
		}
	}

	register(true)
	expect("only the shared cache", -1, -1)
	online = true
	expect("online", 0.9, 0.1)
	online = false
	expect("offline", 0.9, 0.1)
	register(false)
	expect("registry without organizations", 0.9, 0.1)

	register(true)
	signIn(team, filepath.Join(team, ".claude.json"), "", "token-team")
	expect("profile lost its organization", 0.9, 0.1)
	_ = WriteJSON(filepath.Join(primary, ".config.json"), map[string]any{"oauthAccount": map[string]any{
		"accountUuid": "u-shared", "organizationUuid": "org-team",
	}})
	expect("stale legacy profile", 0.9, 0.1)
	_ = os.Remove(filepath.Join(primary, ".config.json"))

	// With the profile gone, the registry still says whose cache it is.
	register(true)
	_ = os.Remove(filepath.Join(team, ".claude.json"))
	expect("profile gone", 0.9, 0.1)

	// A home nobody registered shares the cache of its subscription.
	_ = os.Remove(registry)
	if limits := collect()["limits"].([]map[string]any); len(limits) != 1 || Finite(limits[0]["percent"]) != 0.9 {
		t.Fatalf("unregistered home: limits = %v", limits)
	}
	// A profile that names no organization keeps the per-user cache.
	signIn(primary, filepath.Join(home, ".claude.json"), "", "token-personal")
	if limits := collect()["limits"].([]map[string]any); len(limits) != 1 || Finite(limits[0]["percent"]) != 0.55 {
		t.Fatalf("no organization: limits = %v", limits)
	}
}
