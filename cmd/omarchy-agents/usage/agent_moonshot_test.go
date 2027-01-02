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

func writeMoonshotAuth(t *testing.T, path string, payload map[string]any) {
	t.Helper()
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		t.Fatalf("mkdir %s: %v", path, err)
	}
	if err := WriteJSON(path, payload); err != nil {
		t.Fatalf("write %s: %v", path, err)
	}
}

func requireSQLite(t *testing.T) {
	t.Helper()
	if findSystemTool("/usr/bin/sqlite3", "sqlite3") == "" {
		t.Skip("sqlite3 not installed")
	}
}

func TestMoonshotParseMoney(t *testing.T) {
	cases := []struct {
		in  any
		val float64
		ok  bool
	}{
		{19.81, 19.81, true},
		{"19.81", 19.81, true},
		{float64(0), 0, true},
		{"0", 0, true},
		{int(7), 7, true},
		{true, 0, false},
		{nil, 0, false},
		{"abc", 0, false},
		{"", 0, false},
		{float64(-1), 0, false},
		{"1e400", 0, false},
		{[]any{1}, 0, false},
	}
	for _, c := range cases {
		v, _, ok := moonshotParseMoney(c.in)
		if ok != c.ok || (ok && v != c.val) {
			t.Errorf("moonshotParseMoney(%#v) = (%v, %v), want (%v, %v)", c.in, v, ok, c.val, c.ok)
		}
	}
}

func TestMoonshotBalanceRecord(t *testing.T) {
	r := moonshotBalanceRecord(-5, "")
	if r["remaining"].(float64) != 0 || r["currency"] != "USD" || r["funded"].(float64) != 0 || r["estimated"] != false {
		t.Fatalf("moonshotBalanceRecord(-5, \"\") = %#v", r)
	}
	r = moonshotBalanceRecord(12.5, "CNY")
	if r["remaining"].(float64) != 12.5 || r["currency"] != "CNY" {
		t.Fatalf("moonshotBalanceRecord(12.5, \"CNY\") = %#v", r)
	}
}

func TestMoonshotAPIKeyPrecedence(t *testing.T) {
	// The environment first, on the international wallet.
	t.Run("env", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "env-key")
		k, base := moonshotAPIKey(nil)
		if k != "env-key" || base != "https://api.moonshot.ai" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want env key on api.moonshot.ai", k, base)
		}
	})

	t.Run("pi-moonshotai", func(t *testing.T) {
		home := setupIsolatedHome(t)
		writeMoonshotAuth(t, filepath.Join(home, ".pi", "agent", "auth.json"), map[string]any{"moonshotai": "pi-key"})
		k, base := moonshotAPIKey(nil)
		if k != "pi-key" || base != "https://api.moonshot.ai" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want pi key on api.moonshot.ai", k, base)
		}
	})

	t.Run("pi-moonshotai-cn", func(t *testing.T) {
		home := setupIsolatedHome(t)
		writeMoonshotAuth(t, filepath.Join(home, ".pi", "agent", "auth.json"), map[string]any{"moonshotai-cn": "cn-key"})
		k, base := moonshotAPIKey(nil)
		if k != "cn-key" || base != "https://api.moonshot.cn" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want cn key on api.moonshot.cn", k, base)
		}
	})

	t.Run("pi-coding-agent-dir", func(t *testing.T) {
		home := setupIsolatedHome(t)
		t.Setenv("PI_CODING_AGENT_DIR", filepath.Join(home, "pi-moved"))
		writeMoonshotAuth(t, filepath.Join(home, "pi-moved", "auth.json"), map[string]any{"moonshotai-cn": "moved-cn"})
		k, base := moonshotAPIKey(nil)
		if k != "moved-cn" || base != "https://api.moonshot.cn" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want moved cn key", k, base)
		}
	})

	t.Run("omp-moonshot", func(t *testing.T) {
		home := setupIsolatedHome(t)
		writeMoonshotAuth(t, filepath.Join(home, ".omp", "agent", "auth.json"), map[string]any{"moonshot": "omp-key"})
		k, base := moonshotAPIKey(nil)
		if k != "omp-key" || base != "https://api.moonshot.ai" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want omp key on api.moonshot.ai", k, base)
		}
	})

	t.Run("reject-pi-refs", func(t *testing.T) {
		home := setupIsolatedHome(t)
		writeMoonshotAuth(t, filepath.Join(home, ".pi", "agent", "auth.json"), map[string]any{
			"moonshotai":    "!pass show moonshot",
			"moonshotai-cn": "$MOONSHOT_KEY",
		})
		k, base := moonshotAPIKey(nil)
		if k != "" || base != "" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want no key for pi refs", k, base)
		}
	})

	t.Run("opencode-auth-json", func(t *testing.T) {
		home := setupIsolatedHome(t)
		writeMoonshotAuth(t, filepath.Join(home, ".local", "share", "opencode", "auth.json"), map[string]any{"moonshotai-cn": "oc-cn"})
		k, base := moonshotAPIKey(nil)
		if k != "oc-cn" || base != "https://api.moonshot.cn" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want opencode cn key", k, base)
		}
	})

	t.Run("pi-over-opencode", func(t *testing.T) {
		home := setupIsolatedHome(t)
		writeMoonshotAuth(t, filepath.Join(home, ".pi", "agent", "auth.json"), map[string]any{"moonshotai": "pi-key"})
		writeMoonshotAuth(t, filepath.Join(home, ".local", "share", "opencode", "auth.json"), map[string]any{"moonshotai": "oc-key"})
		k, base := moonshotAPIKey(nil)
		if k != "pi-key" || base != "https://api.moonshot.ai" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want pi over opencode", k, base)
		}
	})

	t.Run("opencode-credential-table", func(t *testing.T) {
		requireSQLite(t)
		home := setupIsolatedHome(t)
		dbPath := filepath.Join(home, ".local", "share", "opencode", "opencode.db")
		if err := os.MkdirAll(filepath.Dir(dbPath), 0o755); err != nil {
			t.Fatal(err)
		}
		sql := "CREATE TABLE credential (id text PRIMARY KEY, integration_id text, label text NOT NULL, value text NOT NULL, connector_id text, method_id text, active integer, time_created integer NOT NULL, time_updated integer NOT NULL);\n" +
			"INSERT INTO credential VALUES ('old', 'moonshotai', 'k', '{\"type\":\"key\",\"key\":\"db-old\"}', NULL, NULL, 0, 1, 1);\n" +
			"INSERT INTO credential VALUES ('new', 'moonshotai', 'k', '{\"type\":\"key\",\"key\":\"db-new\"}', NULL, NULL, 1, 1, 2);"
		if out, err := exec.Command("/usr/bin/sqlite3", dbPath, sql).CombinedOutput(); err != nil {
			t.Fatalf("sqlite3 create credential failed: %v: %s", err, out)
		}
		k, base := moonshotAPIKey(nil)
		if k != "db-new" || base != "https://api.moonshot.ai" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want opencode credential-table key", k, base)
		}

		// pi's saved key still outranks the credential table.
		writeMoonshotAuth(t, filepath.Join(home, ".pi", "agent", "auth.json"), map[string]any{"moonshotai": "pi-key"})
		k, base = moonshotAPIKey(nil)
		if k != "pi-key" || base != "https://api.moonshot.ai" {
			t.Fatalf("moonshotAPIKey = (%q, %q), want pi over credential table", k, base)
		}
	})
}

func TestMoonshotFetchBalance(t *testing.T) {
	balanceBody := func(amount any) map[string]any {
		return map[string]any{"code": 0, "status": true, "data": map[string]any{"available_balance": amount}}
	}

	t.Run("usd", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			if r.URL.String() != "https://api.moonshot.ai/v1/users/me/balance" || r.Header.Get("Authorization") != "Bearer key" {
				t.Fatalf("unexpected request: %s auth=%q", r.URL.String(), r.Header.Get("Authorization"))
			}
			return jsonResponse(200, balanceBody(19.81)), nil
		})
		rem, remStr, cur, avail, err := moonshotFetchBalance("https://api.moonshot.ai", "key")
		if err != nil || rem != 19.81 || remStr != "19.81" || cur != "USD" || !avail {
			t.Fatalf("moonshotFetchBalance = (%v, %q, %q, %v, %v)", rem, remStr, cur, avail, err)
		}
	})

	t.Run("cny", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			if r.URL.String() != "https://api.moonshot.cn/v1/users/me/balance" {
				t.Fatalf("unexpected URL: %s", r.URL.String())
			}
			return jsonResponse(200, balanceBody(50.0)), nil
		})
		_, _, cur, _, err := moonshotFetchBalance("https://api.moonshot.cn", "key")
		if err != nil || cur != "CNY" {
			t.Fatalf("moonshotFetchBalance cny currency = %q, err=%v", cur, err)
		}
	})

	t.Run("refused", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(401, map[string]any{"error": "unauthorized"}), nil
		})
		_, _, _, _, merr := moonshotFetchBalance("https://api.moonshot.ai", "key")
		if merr == nil || !merr.refused || merr.Error() != "Moonshot rejected the saved API key. Set a current one in MOONSHOT_API_KEY or the agent that holds it." {
			t.Fatalf("moonshotFetchBalance refused = %#v", merr)
		}
	})

	t.Run("http-error", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(500, map[string]any{}), nil
		})
		_, _, _, _, err := moonshotFetchBalance("https://api.moonshot.ai", "key")
		if err == nil || err.Error() != "Moonshot's balance endpoint returned HTTP 500." {
			t.Fatalf("moonshotFetchBalance 500 = %#v", err)
		}
	})

	t.Run("transport", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return nil, errors.New("connection refused")
		})
		_, _, _, _, merr := moonshotFetchBalance("https://api.moonshot.ai", "key")
		if merr == nil || !merr.transport || merr.Error() != "Couldn't reach the Moonshot API. Retrying shortly." {
			t.Fatalf("moonshotFetchBalance transport = %#v", merr)
		}
	})

	t.Run("invalid-json", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, "garbage"), nil
		})
		_, _, _, _, err := moonshotFetchBalance("https://api.moonshot.ai", "key")
		if err == nil || err.Error() != "Moonshot returned an invalid balance response." {
			t.Fatalf("moonshotFetchBalance invalid json = %#v", err)
		}
	})

	t.Run("missing-data", func(t *testing.T) {
		setupIsolatedHome(t)
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, map[string]any{"code": 0}), nil
		})
		_, _, _, _, err := moonshotFetchBalance("https://api.moonshot.ai", "key")
		if err == nil || err.Error() != "Moonshot returned an invalid balance response." {
			t.Fatalf("moonshotFetchBalance missing data = %#v", err)
		}
	})

	// An answer without a readable available_balance is a failed check, never
	// a balance of zero (an empty payload has no data at all, the shape above).
	badShapes := []any{
		map[string]any{"data": map[string]any{}},
		map[string]any{"data": map[string]any{"available_balance": nil}},
		map[string]any{"data": map[string]any{"available_balance": true}},
		map[string]any{"data": map[string]any{"available_balance": "abc"}},
		map[string]any{"data": map[string]any{"available_balance": -1}},
		map[string]any{"data": map[string]any{"available_balance": "1e400"}},
	}
	for _, shape := range badShapes {
		func(shape any) {
			setupIsolatedHome(t)
			withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
				return jsonResponse(200, shape), nil
			})
			_, _, _, _, err := moonshotFetchBalance("https://api.moonshot.ai", "key")
			if err == nil || err.Error() != "Moonshot's balance response carried no available_balance." {
				t.Errorf("moonshotFetchBalance %#v = %#v, want missing-balance error", shape, err)
			}
		}(shape)
	}

	t.Run("untrusted", func(t *testing.T) {
		setupIsolatedHome(t)
		_, _, _, _, err := moonshotFetchBalance("http://evil.example", "key")
		if err == nil || err.Error() != "The Moonshot endpoint must use HTTPS (plain HTTP only for loopback)." {
			t.Fatalf("moonshotFetchBalance untrusted = %#v", err)
		}
	})
}

func TestMoonshotCollectBalance(t *testing.T) {
	balanceBody := func(amount any) map[string]any {
		return map[string]any{"data": map[string]any{"available_balance": amount}}
	}

	t.Run("no-key", func(t *testing.T) {
		setupIsolatedHome(t)
		calls := 0
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			calls++
			return jsonResponse(200, balanceBody(1.0)), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if calls != 0 || rec["ready"] != false {
			t.Fatalf("no-key record asked Moonshot %d times: %#v", calls, rec)
		}
		if _, ok := rec["balance"]; ok {
			t.Fatalf("no-key record carries a balance: %#v", rec)
		}
	})

	t.Run("live-and-cache", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		calls := 0
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			calls++
			if r.Header.Get("Authorization") != "Bearer key-123" {
				t.Fatalf("unexpected auth: %q", r.Header.Get("Authorization"))
			}
			return jsonResponse(200, balanceBody(19.81)), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if calls != 1 || rec["ready"] != true || rec["tierLabel"] != "Prepaid" {
			t.Fatalf("live record = %#v (calls=%d)", rec, calls)
		}
		bal := Obj(rec["balance"])
		if Finite(bal["remaining"]) != 19.81 || Str(bal["currency"]) != "USD" || bal["estimated"] != false {
			t.Fatalf("live balance = %#v", bal)
		}
		if Number(rec["limitsFetchedAt"]) <= 0 || rec["limitsStale"] != false {
			t.Fatalf("live limits stamps = %#v", rec)
		}

		// A panel reopened right away reuses the balance it just read.
		rec2 := collectMoonshot(CollectOptions{})
		if calls != 1 || Finite(Obj(rec2["balance"])["remaining"]) != 19.81 {
			t.Fatalf("cache reuse asked Moonshot %d times: %#v", calls, rec2)
		}

		// --force asks past the reuse window.
		rec3 := collectMoonshot(CollectOptions{Force: true})
		if calls != 2 || Finite(Obj(rec3["balance"])["remaining"]) != 19.81 {
			t.Fatalf("force asked Moonshot %d times: %#v", calls, rec3)
		}
	})

	t.Run("stale-fallback", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, balanceBody(20.5)), nil
		})
		first := collectMoonshot(CollectOptions{Force: true})
		if Finite(Obj(first["balance"])["remaining"]) != 20.5 {
			t.Fatalf("first balance = %#v", first)
		}

		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(500, map[string]any{}), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		bal := Obj(rec["balance"])
		if Finite(bal["remaining"]) != 20.5 || rec["limitsStale"] != true || rec["usageStatusText"] != "" {
			t.Fatalf("stale fallback = %#v", rec)
		}
		if rec["authHelpText"] != "Moonshot's balance endpoint returned HTTP 500." {
			t.Fatalf("stale fallback help = %#v", rec["authHelpText"])
		}
	})

	t.Run("refused", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(401, map[string]any{}), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if rec["usageStatusText"] != "Sign-in expired" {
			t.Fatalf("refused status = %#v", rec)
		}
		if _, ok := rec["balance"]; ok {
			t.Fatalf("refused with nothing kept carries a balance: %#v", rec)
		}
	})

	t.Run("transport", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return nil, errors.New("down")
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if rec["retryAdvised"] != true || rec["usageStatusText"] != "Balance unavailable" {
			t.Fatalf("transport record = %#v", rec)
		}
		if rec["authHelpText"] != "Couldn't reach the Moonshot API. Retrying shortly." {
			t.Fatalf("transport help = %#v", rec["authHelpText"])
		}
	})

	t.Run("zero-out-of-credits", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, balanceBody(0)), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if Finite(Obj(rec["balance"])["remaining"]) != 0 || rec["usageStatusText"] != "Out of credits" {
			t.Fatalf("zero record = %#v", rec)
		}
		if rec["authHelpText"] != moonshotOutOfCredsHelp {
			t.Fatalf("zero help = %#v", rec["authHelpText"])
		}

		// The kept zero balance is still shown, but a refresh failure keeps
		// its own reason instead of being masked by the cached out-of-credits.
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return nil, errors.New("down")
		})
		rec2 := collectMoonshot(CollectOptions{Force: true})
		if Finite(Obj(rec2["balance"])["remaining"]) != 0 || rec2["limitsStale"] != true || rec2["retryAdvised"] != true {
			t.Fatalf("kept out-of-credits = %#v", rec2)
		}
		if rec2["usageStatusText"] != "" || rec2["authHelpText"] != "Couldn't reach the Moonshot API. Retrying shortly." {
			t.Fatalf("kept out-of-credits error = %#v", rec2)
		}
	})

	t.Run("refused-after-zero", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, balanceBody(0)), nil
		})
		collectMoonshot(CollectOptions{Force: true})

		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(401, map[string]any{}), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if Finite(Obj(rec["balance"])["remaining"]) != 0 || rec["limitsStale"] != true || rec["usageStatusText"] != "Sign-in expired" {
			t.Fatalf("refused after zero = %#v", rec)
		}
		if rec["authHelpText"] != "Moonshot rejected the saved API key. Set a current one in MOONSHOT_API_KEY or the agent that holds it." {
			t.Fatalf("refused after zero help = %#v", rec["authHelpText"])
		}
	})

	t.Run("http-error-after-zero", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, balanceBody(0)), nil
		})
		collectMoonshot(CollectOptions{Force: true})

		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(500, map[string]any{}), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if Finite(Obj(rec["balance"])["remaining"]) != 0 || rec["limitsStale"] != true || rec["usageStatusText"] != "" {
			t.Fatalf("500 after zero = %#v", rec)
		}
		if rec["authHelpText"] != "Moonshot's balance endpoint returned HTTP 500." {
			t.Fatalf("500 after zero help = %#v", rec["authHelpText"])
		}
	})

	t.Run("per-key-cache", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return jsonResponse(200, balanceBody(19.81)), nil
		})
		collectMoonshot(CollectOptions{Force: true})

		// Another key never shows this one's balance.
		t.Setenv("MOONSHOT_API_KEY", "key-other")
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			return nil, errors.New("down")
		})
		rec := collectMoonshot(CollectOptions{Force: true})
		if _, ok := rec["balance"]; ok {
			t.Fatalf("another key shows this one's balance: %#v", rec)
		}
		if rec["usageStatusText"] != "Balance unavailable" || rec["retryAdvised"] != true {
			t.Fatalf("per-key record = %#v", rec)
		}
	})

	t.Run("untrusted-base-url", func(t *testing.T) {
		setupIsolatedHome(t)
		t.Setenv("MOONSHOT_API_KEY", "key-123")
		calls := 0
		withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
			calls++
			return jsonResponse(200, balanceBody(1.0)), nil
		})
		rec := collectMoonshot(CollectOptions{Force: true, APIBaseURL: "http://evil.example"})
		if calls != 0 || rec["usageStatusText"] != "Balance unavailable" {
			t.Fatalf("untrusted record = %#v (calls=%d)", rec, calls)
		}
		if !strings.Contains(Str(rec["authHelpText"]), "HTTPS") {
			t.Fatalf("untrusted help = %#v", rec["authHelpText"])
		}
	})
}

func TestMoonshotSpendEstimate(t *testing.T) {
	requireSQLite(t)
	home := setupIsolatedHome(t)
	t.Setenv("MOONSHOT_API_KEY", "key-123")
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")

	// pi and opencode reply costs on Moonshot add up; another provider's never.
	writeJSONL(t, filepath.Join(home, ".pi", "agent", "sessions", "project", "pi.jsonl"), []any{
		map[string]any{"type": "session", "id": "s1", "timestamp": now},
		map[string]any{"type": "message", "id": "u1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{"type": "message", "id": "a1", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "moonshotai", "model": "kimi-k2",
			"usage": map[string]any{"input": 10, "output": 0, "cost": map[string]any{"total": 0.25}},
		}},
		map[string]any{"type": "message", "id": "a2", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "anthropic", "model": "claude",
			"usage": map[string]any{"input": 10, "output": 0, "cost": map[string]any{"total": 9}},
		}},
	})

	dbPath := filepath.Join(home, ".local", "share", "opencode", "opencode.db")
	if err := os.MkdirAll(filepath.Dir(dbPath), 0o755); err != nil {
		t.Fatal(err)
	}
	nowMs := time.Now().UnixMilli()
	sql := "CREATE TABLE session (id TEXT PRIMARY KEY, parent_id TEXT);\n" +
		"CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, time_created INTEGER, time_updated INTEGER, data TEXT);\n" +
		"INSERT INTO session VALUES ('ses_1', NULL);\n" +
		"INSERT INTO message VALUES ('m-1', 'ses_1', " + intToStr(nowMs) + ", " + intToStr(nowMs) + ", '{\"role\":\"assistant\",\"providerID\":\"moonshotai\",\"modelID\":\"kimi-k2\",\"time\":{\"created\":" + intToStr(nowMs) + ",\"completed\":" + intToStr(nowMs) + "},\"tokens\":{\"input\":10,\"output\":0,\"cache\":{\"read\":0,\"write\":0}},\"cost\":0.5}');"
	if out, err := exec.Command("/usr/bin/sqlite3", dbPath, sql).CombinedOutput(); err != nil {
		t.Fatalf("sqlite3 create failed: %v: %s", err, out)
	}

	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return jsonResponse(200, map[string]any{"data": map[string]any{"available_balance": 19.81}}), nil
	})
	rec := collectMoonshot(CollectOptions{Force: true, Snapshot: NewSharedSnapshot(true)})
	spend := Obj(rec["spend"])
	if Finite(spend["amount"]) != 0.75 || Str(spend["currency"]) != "USD" || spend["estimated"] != true {
		t.Fatalf("spend = %#v", spend)
	}
}

func TestMoonshotRegionQualifiedModels(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("MOONSHOT_API_KEY", "key-123")
	now := time.Now().UTC().Format("2006-01-02T15:04:05.000Z")

	// The China and international wallets list the same short name
	// (kimi-k2.5), so the record must keep the provider to tell them apart.
	writeJSONL(t, filepath.Join(home, ".pi", "agent", "sessions", "project", "pi.jsonl"), []any{
		map[string]any{"type": "session", "id": "s1", "timestamp": now},
		map[string]any{"type": "message", "id": "u1", "timestamp": now, "message": map[string]any{"role": "user", "content": "hi"}},
		map[string]any{"type": "message", "id": "a1", "timestamp": now, "message": map[string]any{
			"role": "assistant", "provider": "moonshotai-cn", "model": "kimi-k2.5",
			"usage": map[string]any{"input": 10, "output": 0, "cost": map[string]any{"total": 0.25}},
		}},
	})

	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return jsonResponse(200, map[string]any{"data": map[string]any{"available_balance": 19.81}}), nil
	})
	rec := collectMoonshot(CollectOptions{Force: true, Snapshot: NewSharedSnapshot(true)})

	byModel := mapToInt64Map(rec["todayTokensByModel"])
	if byModel["moonshotai-cn/kimi-k2.5"] != 10 {
		t.Fatalf("todayTokensByModel = %#v, want moonshotai-cn/kimi-k2.5 = 10", byModel)
	}
	usage := mapToModelUsage(rec["modelUsage"])
	if bucket := usage["moonshotai-cn/kimi-k2.5"]; bucket == nil || bucket["inputTokens"] != 10 {
		t.Fatalf("modelUsage = %#v, want moonshotai-cn/kimi-k2.5 inputTokens 10", usage)
	}
}

func TestMoonshotKimiHarnessRouting(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("MOONSHOT_API_KEY", "key-123")

	configDir := filepath.Join(home, ".kimi-code")
	writeConfig := func(baseURL string) {
		if err := os.MkdirAll(configDir, 0o755); err != nil {
			t.Fatal(err)
		}
		cfg := "[providers.moon]\ntype = \"kimi\"\nbase_url = \"" + baseURL + "\"\n\n[models.\"moon/kimi-k2\"]\nprovider = \"moon\"\nmodel = \"kimi-k2\"\n"
		if err := os.WriteFile(filepath.Join(configDir, "config.toml"), []byte(cfg), 0o644); err != nil {
			t.Fatal(err)
		}
	}
	writeConfig("https://api.moonshot.ai/v1")

	now := time.Now().UnixMilli()
	wirePath := filepath.Join(configDir, "sessions", "wd_p_1", "session_1", "agents", "main", "wire.jsonl")
	writeJSONL(t, wirePath, []any{
		map[string]any{"type": "metadata", "protocol_version": "1.5", "created_at": now},
		map[string]any{"type": "profile.bind", "agentId": "main", "modelAlias": "moon/kimi-k2", "time": now},
		map[string]any{"type": "llm.request", "agentId": "main", "modelAlias": "moon/kimi-k2", "time": now},
		map[string]any{"type": "turn.prompt", "agentId": "main", "input": []any{map[string]any{"type": "text", "text": "hi"}}, "origin": map[string]any{"kind": "user"}, "promptId": "p1", "turnId": 0, "time": now},
		map[string]any{"type": "usage.record", "agentId": "main", "model": "moon/kimi-k2", "usage": map[string]any{"inputOther": 100, "output": 20, "inputCacheRead": 5, "inputCacheCreation": 2}, "usageScope": "turn", "time": now},
	})

	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		return jsonResponse(200, map[string]any{"data": map[string]any{"available_balance": 19.81}}), nil
	})
	rec := collectMoonshot(CollectOptions{Force: true, Snapshot: NewSharedSnapshot(true)})
	if Number(rec["todayPrompts"]) != 1 || Number(rec["todaySessions"]) != 1 {
		t.Fatalf("kimi harness rows not counted: %#v", rec)
	}
	if got := mapToInt64Map(rec["todayTokensByModel"])["moon/kimi-k2"]; got != 127 {
		t.Fatalf("kimi harness tokens = %d, want 127 (%#v)", got, rec["todayTokensByModel"])
	}

	// A route change to a self-hosted server leaves nothing for Moonshot.
	writeConfig("http://localhost:8000/v1")
	rec2 := collectMoonshot(CollectOptions{Force: true, Snapshot: NewSharedSnapshot(true)})
	if Number(rec2["todayTotalTokens"]) != 0 || Number(rec2["todayPrompts"]) != 0 {
		t.Fatalf("re-routed kimi harness rows still counted: %#v", rec2)
	}
}
