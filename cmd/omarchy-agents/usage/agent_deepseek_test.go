package usage

import (
	"net/http"
	"os"
	"path/filepath"
	"testing"
)

func TestDeepSeekDSHKeys(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("DSH_HOME", home)
	t.Setenv("DEEPSEEK_API_BASE_URL", " ")
	yaml := filepath.Join(home, ".credentials.yaml")
	if err := os.WriteFile(yaml, []byte("DEEPSEEK_API_KEY\nDEEPSEEK_API_KEY: # placeholder\nrefs:\n  DEEPSEEK_API_KEY: '  '\n  DEEPSEEK_API_KEY: sk#refs\t# comment\n"), 0600); err != nil {
		t.Fatal(err)
	}
	if got := deepseekAPIKey(nil); got != "sk#refs" {
		t.Fatalf("refs key = %q", got)
	}
	if err := os.Remove(yaml); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(home, ".env"), []byte("DEEPSEEK_API_KEY=old\nexport DEEPSEEK_API_KEY=new\t# comment\nDEEPSEEK_API_KEY='  '\n"), 0600); err != nil {
		t.Fatal(err)
	}
	called := false
	withMockHTTP(t, func(r *http.Request) (*http.Response, error) {
		called = true
		if r.URL.String() != deepseekDefaultBase+"/user/balance" || r.Header.Get("Authorization") != "Bearer new" {
			t.Errorf("unexpected balance request %s with %q", r.URL, r.Header.Get("Authorization"))
		}
		return jsonResponse(200, map[string]any{}), nil
	})
	collectDeepSeek(CollectOptions{Force: true})
	if !called {
		t.Fatal("missing balance request")
	}
}
