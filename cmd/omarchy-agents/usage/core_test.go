package usage

import (
	"encoding/base64"
	"encoding/json"
	"io"
	"math"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"
)

func setupIsolatedHome(t *testing.T) string {
	t.Helper()
	home := t.TempDir()
	t.Setenv("HOME", home)
	t.Setenv("XDG_CONFIG_HOME", filepath.Join(home, ".config"))
	t.Setenv("XDG_DATA_HOME", filepath.Join(home, ".local", "share"))
	t.Setenv("XDG_STATE_HOME", filepath.Join(home, ".local", "state"))
	t.Setenv("XDG_CACHE_HOME", filepath.Join(home, ".cache"))
	t.Setenv("TZ", "UTC")
	// Clear developer overrides that might leak from the host.
	for _, k := range []string{
		"CLAUDE_CONFIG_DIR", "CODEX_HOME", "OPENCODE_DB", "PI_CODING_AGENT_DIR",
		"PI_CODING_AGENT_SESSION_DIR", "KIMCHI_CODING_AGENT_DIR", "KIMI_SHARE_DIR",
		"QWEN_HOME", "VIBE_HOME", "HERMES_HOME", "MINIMAX_DATA_DIR", "MAVIS_DATA_DIR",
		"ANTHROPIC_BASE_URL", "OPENAI_BASE_URL", "OPENROUTER_API_KEY", "DEEPSEEK_API_KEY",
		"FIREWORKS_API_KEY", "MINIMAX_API_KEY", "ZAI_API_KEY", "SYNTHETIC_API_KEY",
		"OLLAMA_API_KEY", "XAI_API_KEY", "MOONSHOT_API_KEY", "MISTRAL_API_KEY",
		"OMARCHY_AGENT_USAGE_REFRESH_AT",
	} {
		t.Setenv(k, "")
	}
	return home
}

func TestNumberTokenCountDollars(t *testing.T) {
	if got := Number(true); got != 0 {
		t.Fatalf("Number(true) = %v, want 0", got)
	}
	if got := Number(math.NaN()); got != 0 {
		t.Fatalf("Number(NaN) = %v, want 0", got)
	}
	if got := Number(math.Inf(1)); got != 0 {
		t.Fatalf("Number(+Inf) = %v, want 0", got)
	}
	if got := Number(-5.5); got != 0 {
		t.Fatalf("Number(-5.5) = %v, want 0", got)
	}
	if got := Number("42.5"); got != 42 {
		t.Fatalf("Number(\"42.5\") = %v, want 42", got)
	}
	if got := TokenCount(12.9); got != 13 {
		t.Fatalf("TokenCount(12.9) = %d, want 13", got)
	}
	if got := TokenCount("999"); got != 0 {
		t.Fatalf("TokenCount(\"999\") = %d, want 0", got)
	}
	if got := Dollars(-1.25); got != 0 {
		t.Fatalf("Dollars(-1.25) = %v, want 0", got)
	}
	if got := Dollars(1.25); got != 1.25 {
		t.Fatalf("Dollars(1.25) = %v, want 1.25", got)
	}
	if Finite(math.NaN()) != 0 || Finite(true) != 0 || Finite(3.14) != 3.14 {
		t.Fatalf("Finite mismatch")
	}
}

func TestLocalDay(t *testing.T) {
	t.Setenv("TZ", "UTC")
	if d, ok := LocalDay(nil); !ok || d != Today() {
		t.Fatalf("LocalDay(nil) = (%q, %v), want (%q, true)", d, ok, Today())
	}
	if _, ok := LocalDay(true); ok {
		t.Fatalf("LocalDay(true) should fail")
	}
	if _, ok := LocalDay(0); ok {
		t.Fatalf("LocalDay(0) should fail")
	}
	if d, ok := LocalDay("2026-06-15T12:00:00Z"); !ok || d != "2026-06-15" {
		t.Fatalf("LocalDay(ISO) = (%q, %v)", d, ok)
	}
	if d, ok := LocalDay(int64(1781524800000)); !ok || d != "2026-06-15" {
		t.Fatalf("LocalDay(ms) = (%q, %v)", d, ok)
	}
	if d, ok := LocalDay(int64(1781524800)); !ok || d != "2026-06-15" {
		t.Fatalf("LocalDay(sec) = (%q, %v)", d, ok)
	}
	if _, ok := LocalDay("1999-12-31T23:59:59Z"); ok {
		t.Fatalf("LocalDay(1999) should fail")
	}
}

func TestStatsAndMerge(t *testing.T) {
	t.Setenv("TZ", "UTC")
	today := Today()
	s1 := NewStats()
	s1.Add(today, "sess-1", true, "model-a", 100, 50, 20, 10, 2, 0.05)
	s2 := NewStats()
	s2.Add(today, "sess-1", true, "model-a", 40, 10, 0, 0, 1, 0.02)
	s2.Add(today, "sess-2", true, "model-b", 10, 5, 0, 0, 1, 0.01)

	rec := MergeStats(s1.Snapshot(), s2.Snapshot())
	if got := TokenCount(rec["todayTotalTokens"]); got != 245 {
		t.Fatalf("todayTotalTokens = %d, want 245", got)
	}
	if got := TokenCount(rec["todayPrompts"]); got != 4 {
		t.Fatalf("todayPrompts = %d, want 4", got)
	}
	if got := TokenCount(rec["totalSessions"]); got != 3 {
		t.Fatalf("totalSessions = %d, want 3", got)
	}
	days, ok := rec["recentDays"].([]map[string]any)
	if !ok || len(days) != 7 {
		t.Fatalf("recentDays len = %d, want 7", len(days))
	}
	if days[len(days)-1]["date"] != today {
		t.Fatalf("last recentDay = %v, want %s", days[len(days)-1]["date"], today)
	}
}

func TestJWTClaimsAndAccountKey(t *testing.T) {
	payload, _ := json.Marshal(map[string]any{"sub": "u-123", "exp": time.Now().Add(time.Hour).Unix()})
	tok := "hdr." + base64.RawURLEncoding.EncodeToString(payload) + ".sig"
	claims := JWTClaims(tok)
	if Str(claims["sub"]) != "u-123" {
		t.Fatalf("JWTClaims sub = %v", claims["sub"])
	}
	if TokenLapsed(tok) {
		t.Fatalf("fresh JWT reported lapsed")
	}
	expiredPayload, _ := json.Marshal(map[string]any{"sub": "u-123", "exp": 1000})
	expiredTok := "hdr." + base64.RawURLEncoding.EncodeToString(expiredPayload) + ".sig"
	if !TokenLapsed(expiredTok) {
		t.Fatalf("expired JWT should be lapsed")
	}
	if got := AccountKey(tok); got != "u-123" {
		t.Fatalf("AccountKey(jwt) = %q, want u-123", got)
	}
	if got := AccountKey("plain-token"); got != "plain-token" {
		t.Fatalf("AccountKey(plain) = %q, want plain-token", got)
	}

	deep := []byte(`{"nested":` + strings.Repeat("[", 10000) + "0" + strings.Repeat("]", 10000) + "}")
	deepTok := "h." + base64.RawURLEncoding.EncodeToString(deep) + ".s"
	if JWTClaims(deepTok) == nil {
		t.Fatalf("deeply nested JWT claims returned nil")
	}

	oversizedPayload, _ := json.Marshal(map[string]any{"sub": strings.Repeat("x", 65536)})
	oversized := "hdr." + base64.RawURLEncoding.EncodeToString(oversizedPayload) + ".sig"
	if len(JWTClaims(oversized)) != 0 {
		t.Fatalf("oversized JWT was decoded")
	}

	valid := "hdr." + base64.RawURLEncoding.EncodeToString(payload) + ".sig"
	tampered := strings.Replace(valid, "hdr.", "hdr.!!!!", 1)
	if len(JWTClaims(tampered)) != 0 {
		t.Fatalf("invalid base64 characters were accepted in JWT claims")
	}
}

func TestCachedScanAndLimitsCache(t *testing.T) {
	home := setupIsolatedHome(t)
	src := filepath.Join(home, "source.jsonl")
	_ = os.WriteFile(src, []byte("a\n"), 0o644)

	calls := 0
	scan := func() (map[string]any, bool) {
		calls++
		st := EmptyStats()
		st["totalPrompts"] = int64(calls)
		return st, true
	}

	got1, ok1 := CachedScan("demo", []string{src}, 60, scan, nil)
	if !ok1 || calls != 1 || TokenCount(got1["totalPrompts"]) != 1 {
		t.Fatalf("first scan: got=%v ok=%v calls=%d", got1, ok1, calls)
	}
	got2, ok2 := CachedScan("demo", []string{src}, 60, scan, nil)
	if !ok2 || calls != 1 || TokenCount(got2["totalPrompts"]) != 1 {
		t.Fatalf("cached scan hit failed: got=%v ok=%v calls=%d", got2, ok2, calls)
	}
	// Force bypasses cache.
	got3, ok3 := CachedScan("demo", []string{src}, 0, scan, nil)
	if !ok3 || calls != 2 || TokenCount(got3["totalPrompts"]) != 2 {
		t.Fatalf("forced scan failed: got=%v ok=%v calls=%d", got3, ok3, calls)
	}

	// Incomplete scan must not overwrite cache.
	_, okInc := CachedScan("demo", []string{src}, 0, func() (map[string]any, bool) {
		st := EmptyStats()
		st["totalPrompts"] = int64(99)
		return st, false
	}, nil)
	if okInc {
		t.Fatalf("incomplete scan should return complete=false")
	}
	got4, _ := CachedScan("demo", []string{src}, 60, scan, nil)
	if TokenCount(got4["totalPrompts"]) != 2 {
		t.Fatalf("incomplete scan corrupted cache: got=%v", got4)
	}

	// LimitsCache round-trip + Fresh + future-dated mtime safety.
	lc, err := NewLimitsCache("demo", "limits", "tok-1")
	if err != nil {
		t.Fatalf("NewLimitsCache: %v", err)
	}
	if lc.Fresh(false, 60, false) {
		t.Fatalf("empty LimitsCache should not be Fresh")
	}
	if ts := lc.Save([]map[string]any{{"label": "5h", "percent": 0.2}}, true, nil); ts <= 0 {
		t.Fatalf("Save returned %d", ts)
	}
	lc2, _ := NewLimitsCache("demo", "limits", "tok-1")
	if !lc2.Fresh(false, 60, true) {
		t.Fatalf("saved LimitsCache should be Fresh")
	}
	if lc2.Fresh(true, 60, true) {
		t.Fatalf("force=true should not be Fresh")
	}
}

func TestOpenJSONContract(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		switch r.URL.Path {
		case "/ok":
			w.Header().Set("Content-Type", "application/json")
			_, _ = io.WriteString(w, `{"hello":"world"}`)
		case "/redirect":
			http.Redirect(w, r, "/ok", http.StatusFound)
		case "/big":
			_, _ = w.Write([]byte(`"` + strings.Repeat("x", 200) + `"`))
		case "/429":
			w.Header().Set("Retry-After", "12")
			w.WriteHeader(http.StatusTooManyRequests)
			_, _ = io.WriteString(w, `{"error":"rate_limited"}`)
		}
	}))
	defer srv.Close()

	got, err := OpenJSON("GET", srv.URL+"/ok", nil, nil, 2*time.Second, 1024)
	if err != nil || Str(Obj(got)["hello"]) != "world" {
		t.Fatalf("/ok failed: got=%v err=%v", got, err)
	}
	// Redirects must NOT be followed.
	if _, err := OpenJSON("GET", srv.URL+"/redirect", nil, nil, 2*time.Second, 1024); err == nil {
		t.Fatalf("/redirect should fail with HTTP 302")
	} else if he, ok := err.(*HTTPError); !ok || he.Status != 302 {
		t.Fatalf("/redirect err = %#v, want Status 302", err)
	}
	// Body exceeding limit must fail.
	if _, err := OpenJSON("GET", srv.URL+"/big", nil, nil, 2*time.Second, 64); err == nil {
		t.Fatalf("/big should fail over limit")
	}
	// 429 carries status, headers, and body.
	if _, err := OpenJSON("GET", srv.URL+"/429", nil, nil, 2*time.Second, 1024); err == nil {
		t.Fatalf("/429 should fail")
	} else if he, ok := err.(*HTTPError); !ok || he.Status != 429 || he.Headers.Get("Retry-After") != "12" {
		t.Fatalf("/429 err = %#v", err)
	}
}

func TestConfigParsersAndProtobuf(t *testing.T) {
	tomlDoc := `
# comment
model = "gpt-5.4"
openai_base_url = "https://api.z.ai/v1"

[model_providers.my_provider]
base_url = "http://127.0.0.1:8080/v1"
headers = { Authorization = "Bearer abc" }

[profiles.work]
model = "glm-5"
openai_base_url = "https://api.synthetic.new/openai/v1"
`
	parsed, err := ParseTOML(tomlDoc)
	if err != nil {
		t.Fatalf("ParseTOML failed: %v", err)
	}
	if Str(parsed["model"]) != "gpt-5.4" {
		t.Fatalf("TOML model = %v", parsed["model"])
	}
	mp := Obj(Obj(parsed["model_providers"])["my_provider"])
	if Str(mp["base_url"]) != "http://127.0.0.1:8080/v1" {
		t.Fatalf("TOML base_url = %v", mp["base_url"])
	}
	prof := Obj(Obj(parsed["profiles"])["work"])
	if Str(prof["model"]) != "glm-5" {
		t.Fatalf("TOML profile model = %v", prof["model"])
	}

	yamlDoc := `
custom_provider:
  zai_custom:
    options:
      baseURL: https://api.z.ai/api/anthropic
`
	ym := ParseYAMLBlocks(yamlDoc)
	zc := Obj(Obj(Obj(ym["custom_provider"])["zai_custom"])["options"])
	if Str(zc["baseURL"]) != "https://api.z.ai/api/anthropic" {
		t.Fatalf("YAML baseURL = %v", zc["baseURL"])
	}

	dotenvPath := filepath.Join(t.TempDir(), ".env")
	_ = os.WriteFile(dotenvPath, []byte("FOO=bar\nexport BAZ=\"hello world\"\n# ignored\n"), 0o644)
	env := ParseDotenv(dotenvPath)
	if env["FOO"] != "bar" || env["BAZ"] != "hello world" {
		t.Fatalf("ParseDotenv = %v", env)
	}

	iniPath := filepath.Join(t.TempDir(), "auth.ini")
	_ = os.WriteFile(iniPath, []byte("[default]\napi_key = sk-123\n[other]\nurl = https://x.example\n"), 0o644)
	ini := ParseINIOrdered(iniPath)
	if len(ini) < 3 || ini[1].Name != "default" || ini[1].Values["api_key"] != "sk-123" || ini[2].Name != "other" || ini[2].Values["url"] != "https://x.example" {
		t.Fatalf("ParseINIOrdered = %v", ini)
	}

	// Protobuf wire: field 1 varint 42, field 2 bytes "ok"
	wire := []byte{0x08, 42, 0x12, 2, 'o', 'k'}
	fields := protoFields(wire)
	if fields[1].u64 != 42 || string(fields[2].raw) != "ok" {
		t.Fatalf("protoFields mismatch: %v", fields)
	}
}

func TestEndpointOwnersAndClaimedProviders(t *testing.T) {
	cases := map[string]string{
		"https://api.z.ai/api/anthropic":             "zai",
		"https://api.minimax.io/anthropic":           "minimax",
		"https://api.deepseek.com/v1":                "deepseek",
		"https://api.kimi.com/coding/v1":             "kimi",
		"https://openrouter.ai/api/v1":               "openrouter",
		"https://api.synthetic.new/openai/v1":        "synthetic",
		"https://coding-intl.dashscope.aliyuncs.com": "qwen",
		"https://ollama.com/v1":                      "ollama",
		"http://127.0.0.1:11434/v1":                  "local",
		"http://localhost:8000/v1":                   "local",
	}
	for u, want := range cases {
		if got := EndpointOwner(u); got != want {
			t.Errorf("EndpointOwner(%q) = %q, want %q", u, got, want)
		}
	}

	// Verify ClaimedProviders holds every claimed provider ID from every other collector
	// (equivalent to the AST check in agent-usage-partition-test.sh).
	expectedClaimed := []string{
		"anthropic", "openai", "openai-codex",
		"moonshot", "moonshotai", "moonshotai-cn", "kimi-coding", "kimi-code",
		"kimi-code-plan-global", "kimi-code-plan-cn",
		"muse-code", "meta", "mistral", "google-antigravity",
		"openrouter", "fireworks", "fireworks-ai",
		"qwen-portal", "alibaba-coding-plan", "alibaba-coding-plan-cn",
		"alibaba-token-plan", "alibaba-token-plan-cn",
		"qwen-token-plan", "qwen-token-plan-cn", "qwen-token-plan-individual",
		"devin", "minimax", "minimax-cn", "minimax-coding-plan", "minimax-cn-coding-plan",
		"zai", "zai-coding-plan", "zhipuai-coding-plan", "deepseek",
		"opencode", "opencode-go", "kimchi", "kimchi-dev", "kimchi-experimental",
		"ollama-cloud", "synthetic",
	}
	for _, pid := range expectedClaimed {
		if !ClaimedProviders[pid] {
			t.Errorf("ClaimedProviders missing %q", pid)
		}
	}
}
