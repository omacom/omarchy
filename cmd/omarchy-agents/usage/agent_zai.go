package usage

import (
	"fmt"
	"math"
	"os"
	"path/filepath"
	"strings"
	"time"
)

const (
	zaiAuthNoKey  = "Set ZAI_API_KEY (or add ~/.config/omarchy/agents/zai.json) to show Coding Plan limits."
	zaiAuthBadKey = "Z.ai rejected the saved API key. Update it in ~/.config/omarchy/agents/zai.json or ZAI_API_KEY."
	zaiQuotaPath  = "/api/monitor/usage/quota/limit"
	zaiNoPlanSecs = 3600.0
)

var (
	zaiPlatforms = map[string]string{
		"zai":   "https://api.z.ai",
		"zhipu": "https://open.bigmodel.cn",
	}
	zaiAuthErrorCodes = map[string]bool{"1000": true, "1001": true, "1003": true, "1005": true}
	zaiProviders      = map[string]bool{
		"zai": true, "zhipu": true, "zai-coding-cn": true, "zhipu-coding-plan": true,
		"zhipuai": true, "zai-coding-plan": true, "zhipuai-coding-plan": true,
	}
	zaiLimitTypes   = map[string]bool{"CREDIT_LIMIT": true, "TOKENS_LIMIT": true}
	zaiLimitWindows = map[[2]int64]string{
		{3, 5}: "Session (5-hour)",
		{6, 1}: "Weekly (7-day)",
	}
)

func zaiAuthJSONKey(path, provider string) string {
	entry, ok := ReadJSON(path)[provider].(map[string]any)
	if !ok {
		return ""
	}
	k := strings.TrimSpace(Str(entry["key"]))
	if strings.HasPrefix(k, "!") || strings.HasPrefix(k, "$") {
		return ""
	}
	return k
}

func zaiCredentials(snap *SharedSnapshot) (string, string) {
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "zai.json"))
	key := strings.TrimSpace(Str(cfg["apiKey"]))
	platform := strings.ToLower(strings.TrimSpace(Str(cfg["platform"])))

	setPlat := func(def string) {
		if platform == "" {
			platform = def
		}
	}

	if key == "" {
		if v := strings.TrimSpace(os.Getenv("ZAI_API_KEY")); v != "" {
			key = v
			setPlat("zai")
		} else if v := strings.TrimSpace(os.Getenv("ZHIPU_API_KEY")); v != "" {
			key = v
			setPlat("zhipu")
		} else if v := strings.TrimSpace(os.Getenv("ZHIPUAI_API_KEY")); v != "" {
			key = v
			setPlat("zhipu")
		}
	}
	if key == "" {
		for _, envPath := range []string{
			filepath.Join(homeDir(), ".omp", "agent", ".env"),
			filepath.Join(piAgentDir(), ".env"),
		} {
			vals := ParseDotenv(envPath)
			if v := vals["ZAI_API_KEY"]; v != "" {
				key = v
				setPlat("zai")
				break
			}
			if v := vals["ZHIPU_API_KEY"]; v != "" {
				key = v
				setPlat("zhipu")
				break
			}
			if v := vals["ZHIPUAI_API_KEY"]; v != "" {
				key = v
				setPlat("zhipu")
				break
			}
		}
	}
	if key == "" {
		if v := OpenCodeCredentialKeyWithSnap(snap, "zai"); v != "" {
			key = v
			setPlat("zai")
		} else if v := OpenCodeCredentialKeyWithSnap(snap, "zhipuai"); v != "" {
			key = v
			setPlat("zhipu")
		}
	}
	if key == "" {
		for _, authPath := range []string{
			filepath.Join(piAgentDir(), "auth.json"),
			filepath.Join(homeDir(), ".omp", "agent", "auth.json"),
		} {
			if v := zaiAuthJSONKey(authPath, "zai"); v != "" {
				key = v
				setPlat("zai")
				break
			}
			if v := zaiAuthJSONKey(authPath, "zhipu"); v != "" {
				key = v
				setPlat("zhipu")
				break
			}
		}
	}
	if _, ok := zaiPlatforms[platform]; !ok {
		platform = "zai"
	}
	return key, platform
}

func zaiISOFromMs(v any) string {
	f, ok := strictFloat(v)
	if !ok || f <= 0 {
		return ""
	}
	if f < 1e12 {
		f *= 1000.0
	}
	return FormatISOUTC(time.UnixMilli(int64(f)))
}

func zaiFetchLimits(apiKey, platform string) map[string]any {
	raw, err := OpenJSON("GET", zaiPlatforms[platform]+zaiQuotaPath, map[string]string{
		"Authorization":   apiKey,
		"Accept-Language": "en-US,en",
		"Content-Type":    "application/json",
	}, nil, 15*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				return map[string]any{"ok": false, "keyRejected": true, "detail": zaiAuthBadKey}
			}
			if he.Status != 0 {
				return map[string]any{"ok": false, "detail": fmt.Sprintf("Z.ai's monitor endpoint returned HTTP %d. Local stats are still shown.", he.Status)}
			}
			if he.Transport {
				return map[string]any{"ok": false, "transport": true, "detail": "Couldn't reach Z.ai's monitor endpoint. Retrying shortly. Local stats are still shown."}
			}
		}
		return map[string]any{"ok": false, "detail": "Z.ai returned an invalid monitor response. Local stats are still shown."}
	}
	body, _ := raw.(map[string]any)
	data, dataOK := Obj(body)["data"].(map[string]any)
	rawLimits, limOK := data["limits"].([]any)
	if !dataOK || !limOK {
		msg := strings.TrimSpace(Str(Obj(body)["msg"]))
		msg = truncateRunes(msg, 200)
		code := strings.TrimSpace(Str(Obj(body)["code"]))
		if zaiAuthErrorCodes[code] {
			return map[string]any{"ok": false, "keyRejected": true, "detail": zaiAuthBadKey}
		}
		if strings.Contains(strings.ToLower(msg), "coding plan") {
			return map[string]any{"ok": false, "noPlan": true, "detail": ""}
		}
		if msg == "" {
			msg = "Z.ai's monitor endpoint returned no limits"
		}
		return map[string]any{"ok": false, "detail": msg + ". Local stats are still shown."}
	}

	var limits []map[string]any
	for _, item := range sliceOfMaps(rawLimits) {
		if !zaiLimitTypes[Str(item["type"])] {
			continue
		}
		u, uOK := kimiToInt(item["unit"])
		n, nOK := kimiToInt(item["number"])
		label := ""
		if uOK && nOK {
			label = zaiLimitWindows[[2]int64{u, n}]
		}
		if label == "" {
			fmt.Fprintf(os.Stderr, "omarchy-agent-usage-zai: unmapped limit window (unit=%v, number=%v)\n", item["unit"], item["number"])
			continue
		}
		pctVal, ok := strictFloat(item["percentage"])
		if !ok {
			continue
		}
		limits = append(limits, map[string]any{
			"label":    label,
			"percent":  math.Max(0.0, math.Min(1.0, pctVal/100.0)),
			"resetsAt": zaiISOFromMs(item["nextResetTime"]),
		})
	}
	if len(limits) == 0 {
		return map[string]any{"ok": false, "detail": "Z.ai's monitor endpoint returned no limits. Local stats are still shown."}
	}
	tier := truncateRunes(strings.TrimSpace(Str(data["level"])), 64)
	if tier != "" {
		r := []rune(tier)
		tier = strings.ToUpper(string(r[:1])) + strings.ToLower(string(r[1:]))
	}
	return map[string]any{"ok": true, "limits": limits, "tierLabel": tier}
}

func collectZai(opts CollectOptions) map[string]any {
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	sources := append(PiSessionRoots(), OpenCodeDB())
	sources = append(sources, RoutedSources()...)
	stats, _ := CachedScan("zai", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool {
			return zaiProviders[strings.ToLower(provider)]
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "zai", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, dbRows, routedRows} {
			for _, r := range list {
				m := r.Model
				if m == "" {
					m = "glm"
				}
				st.AddRow(r, m)
			}
		}
		snap := st.Snapshot()
		snap["hasLocalStats"] = len(st.ModelUsage) > 0
		return snap, piOK && dbOK && routedOK
	}, RoutedMatch())

	rec := BaseRecord("zai", "Z.ai", nil)
	for k, v := range stats {
		rec[k] = v
	}

	apiKey, platform := zaiCredentials(opts.Snapshot)
	if apiKey == "" {
		if rec["hasLocalStats"] == true {
			rec["ready"] = true
			rec["usageStatusText"] = "Waiting for auth"
			rec["authHelpText"] = zaiAuthNoKey
		}
		return rec
	}

	cache, _ := NewLimitsCache("zai", "limits", platform, apiKey)
	noPlan := func() bool { return cache != nil && cache.Data["noWindows"] == true }
	standsIn := func() bool {
		if cache == nil {
			return false
		}
		if noPlan() && !opts.Force && cache.YoungerThan(zaiNoPlanSecs) {
			return true
		}
		return cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true)
	}

	applyReuse := func() map[string]any {
		var fa int64
		if len(cache.Limits) > 0 {
			fa = cache.FetchedAt
		}
		rec["ready"] = true
		rec["limits"] = cache.Limits
		rec["limitsStale"] = false
		rec["limitsFetchedAt"] = fa
		rec["tierLabel"] = Str(cache.Data["tierLabel"])
		return rec
	}

	if standsIn() {
		return applyReuse()
	}

	var probe map[string]any
	reused := false
	run := func() {
		if !opts.Force && cache != nil {
			cache.Reload()
			if standsIn() {
				reused = true
				return
			}
		}
		probe = zaiFetchLimits(apiKey, platform)
		if probe["ok"] == true {
			lims := sliceOfMaps(probe["limits"])
			tl := Str(probe["tierLabel"])
			var fa int64
			if cache != nil {
				fa = cache.Save(lims, false, map[string]any{"tierLabel": tl})
			} else {
				fa = NowMs()
			}
			probe["fetchedAt"] = fa
		} else if probe["noPlan"] == true && cache != nil {
			cache.Save([]map[string]any{}, false, map[string]any{"tierLabel": "", "noWindows": true})
		}
	}
	if cache != nil {
		cache.WithLock(run)
	} else {
		run()
	}

	if reused {
		return applyReuse()
	}
	if probe["ok"] == true {
		rec["ready"] = true
		rec["limits"] = sliceOfMaps(probe["limits"])
		rec["limitsStale"] = false
		rec["limitsFetchedAt"] = Stamp(probe["fetchedAt"])
		rec["tierLabel"] = Str(probe["tierLabel"])
		return rec
	}
	if probe["noPlan"] == true {
		rec["ready"] = true
		return rec
	}

	fallback := []map[string]any{}
	var fetchedAt int64
	tierLabel := ""
	if cache != nil {
		fallback, fetchedAt = cache.Kept()
		tierLabel = Str(cache.Data["tierLabel"])
	}
	rec["ready"] = true
	rec["limits"] = fallback
	rec["limitsStale"] = len(fallback) > 0
	rec["limitsFetchedAt"] = fetchedAt
	rec["tierLabel"] = tierLabel
	if probe["transport"] == true {
		rec["retryAdvised"] = true
	}
	if probe["keyRejected"] == true {
		rec["usageStatusText"] = "Sign-in expired"
		rec["authHelpText"] = Str(probe["detail"])
	} else if len(fallback) > 0 {
		rec["authHelpText"] = Str(probe["detail"])
	} else if !noPlan() {
		rec["usageStatusText"] = "Z.ai limits unavailable"
		rec["authHelpText"] = Str(probe["detail"])
	}
	return rec
}
