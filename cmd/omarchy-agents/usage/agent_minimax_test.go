package usage

import (
	"os"
	"path/filepath"
	"testing"
)

func TestMiniMaxLegacyYAML(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("MMX_CONFIG_DIR", " ")
	t.Setenv("MINIMAX_BASE_URL", "")
	t.Setenv("MINIMAX_REGION", "")
	dir := filepath.Join(home, ".mmx")
	if err := os.Mkdir(dir, 0700); err != nil {
		t.Fatal(err)
	}
	check := func(yaml, key, host string) {
		t.Helper()
		if err := os.WriteFile(filepath.Join(dir, "config.yaml"), []byte(yaml), 0600); err != nil {
			t.Fatal(err)
		}
		gotKey, gotHost := minimaxCredentials(nil)
		if gotKey != key || gotHost != host {
			t.Errorf("config %q gave %q, %q, want %q, %q", yaml, gotKey, gotHost, key, host)
		}
	}
	check(`# indented mapping
  api_key: 'test#key' # saved by mmx
  region: cn
  other:
    api_key: wrong
    base_url: https://wrong.example
`, "test#key", minimaxCNBase)
	check(`---
api_key: test-key
notes: |
  ---
  base_url: https://wrong.example
base_url: "https://custom.example" # explicit host
---
base_url: https://other.example
`, "test-key", "https://custom.example")
	check("other:\n  api_key: unrelated\n", "", minimaxDefaultBase)
	for _, null := range []string{"null", "Null", "NULL", "~", ""} {
		check("api_key: test-key\nbase_url: "+null+"\t# unset\n", "test-key", minimaxDefaultBase)
	}
}
