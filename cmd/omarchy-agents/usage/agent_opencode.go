package usage

import (
	"encoding/json"
	"fmt"
	"math"
	"os"
	"path/filepath"
	"strings"
	"time"
)

const (
	opencodeAPIBase        = "https://opencode.ai"
	opencodeUsagePath      = "/zen/go/v1/usage"
	opencodeConsolePath    = "/inference/go/v1/usage"
	opencodeConsoleOrgHdr  = "x-opencode-org-id"
	opencodeConsoleExpired = "OpenCode's Console session has expired. Run `opencode auth login` to refresh it."
	opencodeNoPlanSecs     = 3600.0
)

var opencodeProviderSet = map[string]bool{"opencode": true, "opencode-go": true}

type opencodeCredential struct {
	token   string
	url     string
	headers map[string]string
	expired bool
}

func opencodeModelName(raw string) string {
	v := lastPathSegment(raw, "")
	if idx := strings.Index(v, ":"); idx >= 0 {
		v = v[:idx]
	}
	if v == "" {
		v = "opencode"
	}
	if len(v) >= 3 && strings.ToLower(v[:3]) == "glm" {
		v = "GLM" + v[3:]
	}
	return v
}

func opencodeReadAuthKey(path string) string {
	parsed := ReadJSON(path)
	for _, prov := range []string{"opencode", "opencode-go"} {
		entry, ok := parsed[prov]
		if !ok {
			continue
		}
		if m, ok := entry.(map[string]any); ok {
			entry = m["key"]
		}
		if s, ok := entry.(string); ok {
			s = strings.TrimSpace(s)
			if s != "" && !strings.HasPrefix(s, "!") && !strings.HasPrefix(s, "$") {
				return s
			}
		}
	}
	return ""
}

func opencodeReadStoreCredentials(dbPath string) ([]string, *opencodeCredential) {
	if !fileExists(dbPath) {
		return nil, nil
	}
	q := "SELECT integration_id, value FROM credential WHERE active = 1 AND integration_id IN ('opencode-go', 'opencode') ORDER BY integration_id = 'opencode-go' DESC, time_updated DESC;"
	rows, err := sqliteQueryJSON(dbPath, q, sqliteDefaultTimeout)
	if err != nil {
		return nil, nil
	}
	var keys []string
	var console *opencodeCredential
	nowMs := float64(time.Now().UnixNano()) / 1e6
	for _, r := range rows {
		var val map[string]any
		if json.Unmarshal([]byte(Str(r["value"])), &val) != nil || val == nil {
			continue
		}
		if val["type"] == "key" {
			if k := strings.TrimSpace(Str(val["key"])); k != "" {
				keys = append(keys, k)
			}
		} else if val["type"] == "oauth" && console == nil {
			if acc := strings.TrimSpace(Str(val["access"])); acc != "" {
				org := strings.TrimSpace(Str(Obj(val["metadata"])["orgID"]))
				hdrs := map[string]string{}
				if org != "" {
					hdrs[opencodeConsoleOrgHdr] = org
				}
				exp := Number(val["expires"])
				expired := exp > 0 && float64(exp) <= nowMs
				console = &opencodeCredential{
					token:   acc,
					url:     opencodeAPIBase + opencodeConsolePath,
					headers: hdrs,
					expired: expired,
				}
			}
		}
	}
	return keys, console
}

func opencodeCredentialCandidates() []opencodeCredential {
	storeKeys, console := opencodeReadStoreCredentials(OpenCodeDB())
	tokens := []string{
		strings.TrimSpace(os.Getenv("OPENCODE_API_KEY")),
		strings.TrimSpace(os.Getenv("OPENCODE_GO_API_KEY")),
	}
	tokens = append(tokens, storeKeys...)
	tokens = append(tokens,
		opencodeReadAuthKey(filepath.Join(DataHome(), "opencode", "auth.json")),
		opencodeReadAuthKey(filepath.Join(piAgentDir(), "auth.json")),
		opencodeReadAuthKey(filepath.Join(homeDir(), ".omp", "agent", "auth.json")),
	)
	var cands []opencodeCredential
	seen := map[string]bool{}
	for _, t := range tokens {
		if t != "" && !seen[t] {
			seen[t] = true
			cands = append(cands, opencodeCredential{token: t, url: opencodeAPIBase + opencodeUsagePath, headers: map[string]string{}})
		}
	}
	if console != nil {
		cands = append(cands, *console)
	}
	return cands
}

func opencodeParseUsage(payload map[string]any) []map[string]any {
	usage := payload
	if u, ok := payload["usage"].(map[string]any); ok {
		usage = u
	}
	specs := []struct{ name, label string }{
		{"rolling", "Rolling (5h)"},
		{"weekly", "Weekly (7-day)"},
		{"monthly", "Monthly"},
	}
	var limits []map[string]any
	for _, sp := range specs {
		win, ok := usage[sp.name].(map[string]any)
		if !ok {
			win, ok = payload[sp.name+"Usage"].(map[string]any)
		}
		if !ok {
			continue
		}
		rawPct, has := win["percent"]
		if !has {
			rawPct = win["usagePercent"]
		}
		f, fOK := strictFloat(rawPct)
		if !fOK {
			continue
		}
		pct := f / 100.0
		if pct < 0 {
			continue
		}
		if Str(win["status"]) == "rate-limited" {
			pct = 1.0
		}
		resetsAt := ""
		if s, ok := win["resetsAt"].(string); ok && strings.TrimSpace(s) != "" {
			if _, tOK := parseISO(s); tOK {
				resetsAt = strings.TrimSpace(s)
			}
		}
		if resetsAt == "" {
			if secs := Number(win["resetInSec"]); secs > 0 && secs <= 9_000_000_000 {
				resetsAt = FormatISOUTC(time.Now().UTC().Add(time.Duration(secs) * time.Second))
			}
		}
		limits = append(limits, map[string]any{
			"label":    sp.label,
			"percent":  math.Max(0.0, math.Min(1.0, pct)),
			"resetsAt": resetsAt,
		})
	}
	return limits
}

func opencodeProbeLimits(cred opencodeCredential) map[string]any {
	headers := map[string]string{
		"Authorization": "Bearer " + cred.token,
		"Accept":        "application/json",
		"User-Agent":    "omarchy-agent-usage-opencode/1.0",
	}
	for k, v := range cred.headers {
		headers[k] = v
	}
	raw, err := OpenJSON("GET", cred.url, headers, nil, 10*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Transport {
				return map[string]any{"ok": false, "transport": true, "helpText": "Couldn't reach OpenCode's usage endpoint. Retrying shortly. Local OpenCode stats are still shown."}
			}
			if he.Status == 401 {
				return map[string]any{"ok": false, "refused": true, "helpText": "OpenCode rejected the saved key. Reconnect OpenCode Go with /connect in the TUI, or set OPENCODE_API_KEY."}
			}
			if he.Status == 403 {
				return map[string]any{"ok": false, "noPlan": true}
			}
			if he.Status != 0 {
				return map[string]any{"ok": false, "helpText": fmt.Sprintf("OpenCode's usage endpoint returned status %d. Local OpenCode stats are still shown.", he.Status)}
			}
		}
		return map[string]any{"ok": false, "helpText": "OpenCode's usage endpoint returned no data. Local OpenCode stats are still shown."}
	}
	payload, ok := raw.(map[string]any)
	if !ok || len(payload) == 0 {
		return map[string]any{"ok": false, "helpText": "OpenCode's usage endpoint returned no data. Local OpenCode stats are still shown."}
	}
	limits := opencodeParseUsage(payload)
	if len(limits) == 0 {
		return map[string]any{"ok": false, "helpText": "OpenCode's usage endpoint returned no quota windows. Local OpenCode stats are still shown."}
	}
	return map[string]any{"ok": true, "limits": limits}
}

func collectOpenCode(opts CollectOptions) map[string]any {
	sources := append([]string{OpenCodeDB()}, PiSessionRoots()...)
	stats, _ := CachedScan("opencode", sources, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool { return opencodeProviderSet[provider] }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		for _, list := range [][]UsageRow{piRows, dbRows} {
			for _, r := range list {
				st.AddRow(r, opencodeModelName(r.Model))
			}
		}
		return st.Snapshot(), piOK && dbOK
	}, nil)

	limits := []map[string]any{}
	tierLabel := ""
	usageStatus := ""
	authHelp := ""
	retryAdvised := false
	stale := false
	var fetchedAt int64
	signedIn := false

	candidates := opencodeCredentialCandidates()
	if len(candidates) > 0 {
		signedIn = true
		setAnswer := func(l []map[string]any, fa int64, isStale bool) {
			limits = l
			if len(l) > 0 {
				tierLabel = "Go"
				stale = isStale
				fetchedAt = fa
			} else {
				tierLabel = ""
				stale = false
				fetchedAt = 0
			}
		}

		type refusedInfo struct {
			probe     map[string]any
			fallback  []map[string]any
			fetchedAt int64
			expired   bool
		}
		var refused *refusedInfo
		noPlan := false
		done := false

		for _, cand := range candidates {
			cache, _ := NewLimitsCache("opencode", "limits", cand.token)
			fallback := []map[string]any{}
			var cFetched int64
			if cache != nil {
				fallback = cache.Limits
				cFetched = cache.FetchedAt
				if cache.Data["noPlan"] == true && !opts.Force && cache.YoungerThan(opencodeNoPlanSecs) {
					noPlan = true
					continue
				}
				if cache.Fresh(opts.Force, ProbeMinIntervalSeconds, false) {
					setAnswer(fallback, cFetched, false)
					done = true
					break
				}
			}
			probe := opencodeProbeLimits(cand)
			if probe["ok"] == true {
				lims := sliceOfMaps(probe["limits"])
				var savedAt int64
				if cache != nil {
					savedAt = cache.Save(lims, true, nil)
				} else {
					savedAt = NowMs()
				}
				setAnswer(lims, savedAt, false)
				done = true
				break
			}
			if probe["noPlan"] == true {
				if cache != nil {
					cache.Save([]map[string]any{}, true, map[string]any{"noPlan": true})
				}
				noPlan = true
				continue
			}
			if probe["refused"] == true {
				exp := cand.expired || (refused != nil && refused.expired)
				if refused == nil || (len(refused.fallback) == 0 && len(fallback) > 0) {
					refused = &refusedInfo{probe: probe, fallback: fallback, fetchedAt: cFetched, expired: exp}
				} else {
					refused.expired = exp
				}
				continue
			}
			retryAdvised = probe["transport"] == true
			setAnswer(fallback, cFetched, true)
			if len(fallback) > 0 {
				authHelp = Str(probe["helpText"])
			} else if !noPlan {
				usageStatus = "OpenCode limits unavailable"
				authHelp = Str(probe["helpText"])
			}
			done = true
			break
		}

		if !done && !noPlan && refused != nil {
			setAnswer(refused.fallback, refused.fetchedAt, true)
			usageStatus = "Sign-in expired"
			if refused.expired {
				authHelp = opencodeConsoleExpired
			} else {
				authHelp = Str(refused.probe["helpText"])
			}
		}
	}

	rec := BaseRecord("opencode", "OpenCode", map[string]any{
		"ready":           Number(stats["totalPrompts"]) > 0 || len(limits) > 0 || signedIn,
		"hasLocalStats":   Number(stats["totalSessions"]) > 0 || Number(stats["totalPrompts"]) > 0 || hasModelUsage(stats),
		"tierLabel":       tierLabel,
		"usageStatusText": usageStatus,
		"authHelpText":    authHelp,
		"limits":          limits,
		"limitsStale":     stale,
		"limitsFetchedAt": fetchedAt,
	})
	for k, v := range stats {
		rec[k] = v
	}
	if retryAdvised {
		rec["retryAdvised"] = true
	}
	return rec
}
