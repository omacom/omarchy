package usage

import (
	"bytes"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

// Built-ins run in the same worker. Mutate one shared input after the real
// Local scan but before the updater can publish the group. The other reader
// may already have run: neither scheduling order may split a generation.
func TestRefreshAcrossRouteChanges(t *testing.T) {
	for _, change := range []string{"local config", "OpenCode migration", "Claude endpoint"} {
		t.Run(change, func(t *testing.T) {
			home := setupIsolatedHome(t)
			t.Setenv("OMARCHY_PATH", "")
			usage := filepath.Join(StateHome(), "omarchy", "agents", "usage")
			peer := "opencode-other"
			before, after := [2]int{114, 0}, [2]int{0, 114}
			var mutate func() error
			if change == "Claude endpoint" {
				peer = "zai"
				before, after = [2]int{211, 0}, [2]int{0, 211}
				settings := filepath.Join(home, ".claude", "settings.json")
				writeJSONL(t, settings, []any{json.RawMessage(`{"env":{"ANTHROPIC_BASE_URL":"http://localhost:11434"}}`)})
				writeJSONL(t, filepath.Join(home, ".claude/projects/project/route.jsonl"), []any{map[string]any{
					"type": "assistant", "sessionId": "transfer", "requestId": "transfer-1", "timestamp": time.Now().UTC(),
					"message": json.RawMessage(`{"id":"msg-1","role":"assistant","model":"glm-zq901","usage":{"input_tokens":211,"output_tokens":0}}`),
				}})
				mutate = func() error { return os.Remove(settings) }
			} else {
				db := filepath.Join(home, ".local/share/opencode/opencode.db")
				if err := os.MkdirAll(filepath.Dir(db), 0o700); err != nil {
					t.Fatal(err)
				}
				sql := func(query string) error {
					return exec.Command("sqlite3", "-init", "/dev/null", db, query).Run()
				}
				if err := sql(fmt.Sprintf(`CREATE TABLE message (id TEXT PRIMARY KEY, session_id TEXT, data TEXT);
INSERT INTO message VALUES ('reply','session','{"role":"assistant","providerID":"amazon-bedrock","modelID":"m","tokens":{"input":114},"time":{"created":%d}}');`, time.Now().UnixMilli())); err != nil {
					t.Fatal(err)
				}
				if change == "local config" {
					config := filepath.Join(home, ".config/omarchy/agents/local.json")
					writeJSONL(t, config, []any{json.RawMessage(`{"providers":["amazon-bedrock"]}`)})
					mutate = func() error { return os.Remove(config) }
				} else {
					before, after = after, before
					mutate = func() error {
						return sql(`CREATE TABLE session_message (id TEXT PRIMARY KEY, session_id TEXT, type TEXT, data TEXT);
INSERT INTO session_message VALUES ('reply','session','assistant','{"model":{"providerID":"llama-cpp","id":"local-model"},"tokens":{"input":114}}');`)
					}
				}
			}

			read := func() (totals [2]int, files [2][]byte, info [2]os.FileInfo) {
				t.Helper()
				for i, name := range []string{"local", peer} {
					path := filepath.Join(usage, name+".json")
					var err error
					if info[i], err = os.Stat(path); err != nil {
						t.Fatal(err)
					}
					if files[i], err = os.ReadFile(path); err != nil {
						t.Fatal(err)
					}
					var rec struct{ TodayTotalTokens int }
					if err := json.Unmarshal(files[i], &rec); err != nil {
						t.Fatal(err)
					}
					totals[i] = rec.TodayTotalTokens
				}
				return
			}
			args := []string{"--force", "local", peer}
			if RunUpdate(args, nil) != 0 {
				t.Fatal("initial update failed")
			}
			initial, oldFiles, oldInfo := read()
			if initial != before {
				t.Fatalf("initial totals %v, want %v", initial, before)
			}
			original := Agents["local"]
			changed := make(chan error, 1)
			Agents["local"] = func(opts CollectOptions) (map[string]any, error) {
				record, err := original(opts)
				changed <- mutate()
				return record, err
			}
			defer func() { Agents["local"] = original }()
			status := RunUpdate(args, nil)
			Agents["local"] = original
			select {
			case err := <-changed:
				if err != nil {
					t.Fatal(err)
				}
			default:
				t.Fatal("did not exercise the Local reader")
			}
			during, files, info := read()
			switch status {
			case 0:
				if during != before && during != after {
					t.Fatalf("split publication: %v", during)
				}
			case 1:
				for i := range files {
					if !bytes.Equal(files[i], oldFiles[i]) || !os.SameFile(oldInfo[i], info[i]) {
						t.Fatalf("refused update replaced publication %d", i)
					}
				}
			default:
				t.Fatalf("unexpected update status %d", status)
			}
			if RunUpdate(args[1:], nil) != 0 {
				t.Fatal("stable update failed")
			}
			if got, _, _ := read(); got != after {
				t.Fatalf("warm totals %v, want %v", got, after)
			}
		})
	}
}
