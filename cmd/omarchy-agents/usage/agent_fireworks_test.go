package usage

import (
	"net/http"
	"os"
	"path/filepath"
	"testing"
)

func TestFireworksTimezoneName(t *testing.T) {
	t.Setenv("TZ", "")
	local := timezoneName()
	for tz, want := range map[string]string{
		":America/New_York":                  "America/New_York",
		":/usr/share/zoneinfo/Europe/Berlin": "Europe/Berlin",
		"/usr/share/zoneinfo/Europe/Berlin":  "Europe/Berlin",
		":/etc/localtime":                    local, ":": local,
	} {
		t.Setenv("TZ", tz)
		if got := timezoneName(); got != want {
			t.Errorf("TZ=%q: got %q, want %q", tz, got, want)
		}
	}
}

func TestFireworksQuotedCredentials(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("FIREWORKS_ACCOUNT_ID", "")
	t.Setenv("FIREWORKS_AUTH_PATH", " ")
	t.Setenv("FIREWORKS_API_BASE_URL", " ")
	dir := filepath.Join(home, ".fireworks")
	if err := os.Mkdir(dir, 0700); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(dir, "auth.ini"), []byte("[default]\napi_key = \"fw_key\"\naccount_id = 'my-account'\n"), 0600); err != nil {
		t.Fatal(err)
	}
	called := false
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		called = true
		if r.URL.String() != fireworksDefaultBase+"/v1/accounts/my-account" || r.Header.Get("Authorization") != "Bearer fw_key" {
			t.Errorf("unexpected account request %s with %q", r.URL, r.Header.Get("Authorization"))
		}
		return jsonResponse(200, map[string]any{"name": "accounts/my-account"}), nil
	})
	if rec := collectFireworks(CollectOptions{CheckKey: true}); !called || rec["ready"] != true {
		t.Fatalf("account check failed: %v", rec)
	}
}
