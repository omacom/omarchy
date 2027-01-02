package usage

import (
	"cmp"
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
	w := limitWindow(label, used/maxVal, validISO(payload["renewsAt"]))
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
		pct := clampUnit(1.0 - rem/maxVal)
		if rolling["limited"] == true {
			pct = 1.0
		}
		limits = append(limits, limitWindow("Rolling (5h)", pct, ""))
	}
	if weekly, ok := strictFloat(Obj(payload["weeklyTokenLimit"])["percentRemaining"]); ok {
		limits = append(limits, limitWindow("Weekly credits", 1.0-weekly/100.0, ""))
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
	stats, _ := opts.cachedScan("synthetic", opts.Snapshot.sharedStoreSources(homeDir()), maxAge, func() (map[string]any, bool) {
		accept := func(provider, model string, entry map[string]any) bool { return provider == "synthetic" }
		st, ok := scanSharedStores(opts.Snapshot, "synthetic", accept, maxAge, syntheticModelName)
		return st.Snapshot(), ok
	}, RoutedMatch())

	key := syntheticAPIKey(opts.Snapshot)
	baseURL := cmp.Or(os.Getenv("SYNTHETIC_API_BASE_URL"), syntheticDefaultBase)

	limits := []map[string]any{}
	usageStatus, authHelp := "", ""
	stale, retryAdvised := false, false
	var fetchedAt int64

	if key != "" {
		cache, _ := NewLimitsCache("synthetic", "limits", key)
		if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, false) {
			limits, fetchedAt = cache.Limits, cache.FetchedAt
		} else {
			var liveLimits []map[string]any
			var refused, transport bool
			helpText := ""
			if !TrustedEndpoint(baseURL) {
				helpText = "SYNTHETIC_API_BASE_URL must use HTTPS (plain HTTP only for loopback). Local Synthetic stats are still shown."
			} else if raw, err := OpenJSON("GET", strings.TrimRight(baseURL, "/")+"/v2/quotas", map[string]string{
				"Authorization": "Bearer " + key,
				"Accept":        "application/json",
				"User-Agent":    "omarchy-agent-usage-synthetic/1.0",
			}, nil, 10*time.Second, HTTPBodyLimit); err != nil {
				refused, transport, helpText = classifyHTTPError(
					err,
					syntheticRefusedHelp,
					"Synthetic's quota endpoint returned status %d. Local Synthetic stats are still shown.",
					"Couldn't reach Synthetic's quota endpoint. Retrying shortly. Local Synthetic stats are still shown.",
					"Synthetic returned an unreadable quota answer. Local Synthetic stats are still shown.",
				)
			} else if m, isMap := raw.(map[string]any); isMap {
				liveLimits = syntheticParseQuotas(m)
				if len(liveLimits) == 0 {
					helpText = "Synthetic's quota endpoint returned no quotas. Local Synthetic stats are still shown."
				}
			} else {
				helpText = "Synthetic's quota endpoint returned no quotas. Local Synthetic stats are still shown."
			}

			if len(liveLimits) > 0 {
				limits = liveLimits
				if cache != nil {
					fetchedAt = cache.Save(liveLimits, true, nil)
				} else {
					fetchedAt = NowMs()
				}
			} else {
				if cache != nil {
					limits, fetchedAt = cache.Kept()
				}
				stale = len(limits) > 0
				retryAdvised = transport
				if refused {
					usageStatus, authHelp = "Sign-in expired", helpText
				} else if len(limits) == 0 {
					usageStatus, authHelp = "Synthetic limits unavailable", helpText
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
	mergeInto(rec, stats)
	return rec
}
