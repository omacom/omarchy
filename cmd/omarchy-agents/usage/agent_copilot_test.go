package usage

import (
	"net/http"
	"testing"
)

func TestCopilotQuotaCreditsUsed(t *testing.T) {
	for _, tc := range []struct {
		name     string
		snapshot map[string]any
		want     float64
	}{
		{"positive usage takes precedence", map[string]any{"credits_used": 40, "quota_remaining": 199.9}, 40},
		{"explicit zero without remaining", map[string]any{"credits_used": 0}, 0},
		{"zero with percentage only", map[string]any{"credits_used": 0, "percent_remaining": 75}, 50},
	} {
		t.Run(tc.name, func(t *testing.T) {
			tc.snapshot["entitlement"] = 200
			withMockHTTP(t, func(*http.Request) (*http.Response, error) {
				return jsonResponse(200, map[string]any{"quota_snapshots": map[string]any{"premium_interactions": tc.snapshot}}), nil
			})
			got := copilotAskQuota("test-token")
			if got["available"] != true || got["used"] != tc.want {
				t.Fatalf("want %v credits used, got %v", tc.want, got)
			}
		})
	}
}
