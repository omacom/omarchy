package main

import (
	"os"
	"path/filepath"
	"testing"
)

// A model added from a server Omarchy doesn't run is only used when it's named, even as the one running.
func TestAddedModelIsNamed(t *testing.T) {
	home := t.TempDir()
	t.Setenv("HOME", home)
	for _, name := range []string{"OMARCHY_COMPUTER_URL", "OMARCHY_COMPUTER_MODEL", "OMARCHY_COMPUTER_API_KEY"} {
		t.Setenv(name, "")
	}
	status := filepath.Join(home, ".local/state/omarchy/agent-local/status.json")
	if err := os.MkdirAll(filepath.Dir(status), 0o700); err != nil {
		t.Fatal(err)
	}
	const added = `"ext-vllm-chat": {"unit": "active", "kind": "text", "endpoint": "http://127.0.0.1:11429/v1", "external": true}`
	const ours = `"ours": {"unit": "active", "kind": "text", "endpoint": "http://127.0.0.1:8001/v1"}`
	picks := func(models, asked string) string {
		if err := os.WriteFile(status, []byte(`{"last": "ext-vllm-chat", "models": {`+models+`}}`), 0o600); err != nil {
			t.Fatal(err)
		}
		found, err := findModel("", asked)
		if err != nil {
			return ""
		}
		return found.name
	}
	if got := picks(added+","+ours, ""); got != "ours" {
		t.Errorf("with one of Omarchy's own running it took %q", got)
	}
	if got := picks(added, ""); got != "" {
		t.Errorf("with only an added one running it took %q", got)
	}
	if got := picks(added+","+ours, "ext-vllm-chat"); got != "ext-vllm-chat" {
		t.Errorf("asked for the added one it took %q", got)
	}
	t.Setenv("OMARCHY_COMPUTER_MODEL", "ext-vllm-chat")
	if got := picks(added+","+ours, ""); got != "ext-vllm-chat" {
		t.Errorf("with the added one set in the environment it took %q", got)
	}
}
