package usage

import (
	"fmt"
	"math"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"time"
)

const (
	syntheticDefaultBase = "https://api.synthetic.new"
	syntheticAuthHelp    = "Set SYNTHETIC_API_KEY, or sign in to Synthetic in pi, omp or opencode, to read its quotas."
	syntheticRefusedHelp = "Synthetic rejected the API key. Set a current one in SYNTHETIC_API_KEY or sign in to Synthetic again."
)

func syntheticModelName(raw string) string {
	s := strings.TrimSpace(raw)
	s = strings.TrimPrefix(s, "hf:")
	return lastPathSegment(s, "synthetic")
}

func syntheticPiAgentDirs() []string {
	dirs := []string{piAgentDir(), filepath.Join(homeDir(), ".omp", "agent")}
	for _, base := range []string{filepath.Join(homeDir(), ".pi"), filepath.Join(homeDir(), ".omp")} {
		profilesDir := filepath.Join(base, "profiles")
		if entries, err := os.ReadDir(profilesDir); err == nil {
			var names []string
			for _, e := range entries {
				if dirExists(filepath.Join(profilesDir, e.Name())) {
					names = append(names, e.Name())
				}
			}
			sort.Strings(names)
			for _, n := range names {
				dirs = append(dirs, filepath.Join(profilesDir, n, "agent"))
			}
		}
	}
	return dirs
}

func syntheticAPIKey(snap *SharedSnapshot) string {
	if k := strings.TrimSpace(os.Getenv("SYNTHETIC_API_KEY")); k != "" {
		return k
	}
	if k := OpenCodeCredentialKeyWithSnap(snap, "synthetic"); k != "" {
		return k
	}
	agentDirs := syntheticPiAgentDirs()
	paths := []string{
		filepath.Join(agentDirs[0], "auth.json"),
		filepath.Join(agentDirs[1], "auth.json"),
		filepath.Join(DataHome(), "opencode", "auth.json"),
	}
	for _, d := range agentDirs[2:] {
		paths = append(paths, filepath.Join(d, "auth.json"))
	}
	for _, p := range paths {
		entry := Obj(ReadJSON(p)["synthetic"])
		if k := resolvePiKey(entry["key"]); k != "" {
			return k
		}
	}
	return ""
}

func syntheticRequestWindow(label string, payload map[string]any, title string) map[string]any {
	used, uOK := strictFloat(payload["requests"])
	maxVal, mOK := strictFloat(payload["limit"])
	if !uOK || !mOK || maxVal <= 0 {
		return nil
	}
	resetsAt := ""
	if s := strings.TrimSpace(Str(payload["renewsAt"])); s != "" {
		if _, ok := parseISO(s); ok {
			resetsAt = s
		}
	}
	w := map[string]any{
		"label":    label,
		"percent":  math.Max(0.0, math.Min(1.0, used/maxVal)),
		"resetsAt": resetsAt,
	}
	if title != "" {
		w["title"] = title
	}
	return w
}

func syntheticParseQuotas(payload map[string]any) []map[string]any {
	var limits []map[string]any
	rolling := Obj(payload["rollingFiveHourLimit"])
	rem, rOK := strictFloat(rolling["remaining"])
	maxVal, mOK := strictFloat(rolling["max"])
	if rOK && mOK && maxVal > 0 {
		pct := math.Max(0.0, math.Min(1.0, 1.0-rem/maxVal))
		if rolling["limited"] == true {
			pct = 1.0
		}
		limits = append(limits, map[string]any{"label": "Rolling (5h)", "percent": pct, "resetsAt": ""})
	}
	if weekly, ok := strictFloat(Obj(payload["weeklyTokenLimit"])["percentRemaining"]); ok {
		limits = append(limits, map[string]any{"label": "Weekly credits", "percent": math.Max(0.0, math.Min(1.0, 1.0-weekly/100.0)), "resetsAt": ""})
	}
	if len(limits) == 0 {
		if w := syntheticRequestWindow("Subscription requests", Obj(payload["subscription"]), ""); w != nil {
			limits = append(limits, w)
		}
	}
	if w := syntheticRequestWindow("Search (hourly)", Obj(Obj(payload["search"])["hourly"]), "Search"); w != nil {
		limits = append(limits, w)
	}
	if w := syntheticRequestWindow("Free tool calls", Obj(payload["freeToolCalls"]), ""); w != nil {
		limits = append(limits, w)
	}
	return limits
}

func collectSynthetic(opts CollectOptions) map[string]any {
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	sources := append([]string{homeDir(), OpenCodeDB()}, PiSessionRoots()...)
	sources = append(sources, RoutedSources()...)
	stats, _ := CachedScan("synthetic", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool { return provider == "synthetic" }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "synthetic", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, dbRows, routedRows} {
			for _, r := range list {
				st.AddRow(r, syntheticModelName(r.Model))
			}
		}
		return st.Snapshot(), piOK && dbOK && routedOK
	}, RoutedMatch())

	key := syntheticAPIKey(opts.Snapshot)
	baseURL := os.Getenv("SYNTHETIC_API_BASE_URL")
	if baseURL == "" {
		baseURL = syntheticDefaultBase
	}

	limits := []map[string]any{}
	usageStatus := ""
	authHelp := ""
	stale := false
	var fetchedAt int64
	retryAdvised := false

	if key != "" {
		cache, _ := NewLimitsCache("synthetic", "limits", key)
		if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, false) {
			limits = cache.Limits
			fetchedAt = cache.FetchedAt
		} else {
			ok := false
			refused := false
			transport := false
			helpText := ""
			var liveLimits []map[string]any
			if !TrustedEndpoint(baseURL) {
				helpText = "SYNTHETIC_API_BASE_URL must use HTTPS (plain HTTP only for loopback). Local Synthetic stats are still shown."
			} else {
				raw, err := OpenJSON("GET", strings.TrimRight(baseURL, "/")+"/v2/quotas", map[string]string{
					"Authorization": "Bearer " + key,
					"Accept":        "application/json",
					"User-Agent":    "omarchy-agent-usage-synthetic/1.0",
				}, nil, 10*time.Second, HTTPBodyLimit)
				if err != nil {
					if he, isHTTP := err.(*HTTPError); isHTTP {
						if he.Status == 401 || he.Status == 403 {
							refused = true
							helpText = syntheticRefusedHelp
						} else if he.Status != 0 {
							helpText = fmt.Sprintf("Synthetic's quota endpoint returned status %d. Local Synthetic stats are still shown.", he.Status)
						} else if he.Transport {
							transport = true
							helpText = "Couldn't reach Synthetic's quota endpoint. Retrying shortly. Local Synthetic stats are still shown."
						} else {
							helpText = "Synthetic returned an unreadable quota answer. Local Synthetic stats are still shown."
						}
					} else {
						helpText = "Synthetic returned an unreadable quota answer. Local Synthetic stats are still shown."
					}
				} else if m, isMap := raw.(map[string]any); isMap {
					liveLimits = syntheticParseQuotas(m)
					if len(liveLimits) > 0 {
						ok = true
					} else {
						helpText = "Synthetic's quota endpoint returned no quotas. Local Synthetic stats are still shown."
					}
				} else {
					helpText = "Synthetic's quota endpoint returned no quotas. Local Synthetic stats are still shown."
				}
			}
			if ok {
				limits = liveLimits
				if cache != nil {
					fetchedAt = cache.Save(liveLimits, true, nil)
				} else {
					fetchedAt = NowMs()
				}
			} else {
				fb := []map[string]any{}
				var fa int64
				if cache != nil {
					fb, fa = cache.Kept()
				}
				limits = fb
				stale = len(fb) > 0
				fetchedAt = fa
				retryAdvised = transport
				if refused {
					usageStatus = "Sign-in expired"
					authHelp = helpText
				} else if len(fb) == 0 {
					usageStatus = "Synthetic limits unavailable"
					authHelp = helpText
				}
			}
		}
	}

	inUse := Number(stats["totalPrompts"]) > 0
	rec := BaseRecord("synthetic", "Synthetic", map[string]any{
		"ready":           inUse || key != "",
		"hasLocalStats":   Number(stats["totalSessions"]) > 0 || inUse || hasModelUsage(stats),
		"tierLabel":       "",
		"usageStatusText": usageStatus,
		"authHelpText":    authHelp,
		"limits":          limits,
		"limitsStale":     stale,
		"limitsFetchedAt": fetchedAt,
	})
	if inUse && key == "" {
		rec["usageStatusText"] = "Waiting for auth"
		rec["authHelpText"] = syntheticAuthHelp
	}
	if retryAdvised {
		rec["retryAdvised"] = true
	}
	for k, v := range stats {
		rec[k] = v
	}
	return rec
}
