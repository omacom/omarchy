package usage

import (
	"encoding/json"
	"os"
	"path/filepath"
	"testing"
)

func TestRefreshDuringTranscriptAppend(t *testing.T) {
	for _, flag := range []string{"--force", "--limits-only"} {
		t.Run(flag, func(t *testing.T) {
			home := setupIsolatedHome(t)
			t.Setenv("OMARCHY_PATH", "")
			dir := filepath.Join(StateHome(), "omarchy/agents/usage")
			pi := filepath.Join(home, ".pi/agent/sessions/active.jsonl")
			writeJSONL(t, pi, []any{piReply("a", "other", 11, "")})
			if RunUpdate([]string{"--force", "pi-other"}, nil) != 0 {
				t.Fatal("initial refresh failed")
			}
			peer := filepath.Join(dir, "pi-other.json")
			before, err := os.Stat(peer)
			if err != nil {
				t.Fatal(err)
			}
			const tokens = int64(9007199254740993)
			path := filepath.Join(dir, "deepseek.json")
			old := BaseRecord("deepseek", "DeepSeek", map[string]any{
				"todayTotalTokens": tokens, "limitsStale": true, "retryAdvised": true,
				"balance": deepseekBalanceRecord(8, "USD"), "limitsFetchedAt": 100,
			})
			if err := WritePrivateJSON(path, old); err != nil {
				t.Fatal(err)
			}

			// Another reply arrives while the probes are in flight.
			deepseek, zai := Agents["deepseek"], Agents["zai"]
			defer func() { Agents["deepseek"], Agents["zai"] = deepseek, zai }()
			Agents["deepseek"] = func(CollectOptions) (map[string]any, error) {
				f, err := os.OpenFile(pi, os.O_WRONLY|os.O_APPEND, 0)
				if err != nil {
					return nil, err
				}
				defer f.Close()
				err = json.NewEncoder(f).Encode(piReply("b", "other", 13, ""))
				return BaseRecord("deepseek", "DeepSeek", map[string]any{
					"todayTotalTokens": 999, "ready": true, "tierLabel": "Prepaid",
					"balance": deepseekBalanceRecord(0, "USD"), "limitsFetchedAt": 200,
				}), err
			}
			Agents["zai"] = func(CollectOptions) (map[string]any, error) {
				return BaseRecord("zai", "Z.ai", map[string]any{
					"todayTotalTokens": 777, "ready": true, "limitsFetchedAt": 300,
					"limits": []map[string]any{{"usedPercent": 17}},
				}), nil
			}
			if rc := RunUpdate([]string{flag, "deepseek", "zai", "pi-other"}, nil); rc != 0 {
				t.Errorf("refresh during append: status %d", rc)
			}
			var got struct {
				TodayTotalTokens, LimitsFetchedAt int64
				LimitsStale, RetryAdvised, Ready  bool
				Balance                           *struct{ Remaining float64 }
			}
			raw, err := os.ReadFile(path)
			if err != nil || json.Unmarshal(raw, &got) != nil || got.TodayTotalTokens != tokens || got.LimitsFetchedAt != 200 ||
				got.LimitsStale || got.RetryAdvised || !got.Ready || got.Balance == nil || got.Balance.Remaining != 0 {
				t.Errorf("expected fresh balance and previous stats: %s", raw)
			}
			first := ReadJSON(filepath.Join(dir, "zai.json"))
			if Number(first["todayTotalTokens"]) != 0 || Number(first["limitsFetchedAt"]) != 300 || len(sliceOfMaps(first["limits"])) != 1 {
				t.Errorf("expected first quota without staged usage: %v", first)
			}
			if after, err := os.Stat(peer); err != nil || !os.SameFile(before, after) || Number(ReadJSON(peer)["todayTotalTokens"]) != 11 {
				t.Error("replaced transcript-only peer during append")
			}
			if RunUpdate([]string{"pi-other"}, nil) != 0 || Number(ReadJSON(peer)["todayTotalTokens"]) != 24 {
				t.Error("stable refresh missed appended reply")
			}
		})
	}
}
