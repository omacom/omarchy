package usage

import (
	"cmp"
	"fmt"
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

func zaiCredentials(snap *SharedSnapshot) (string, string) {
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "zai.json"))
	key := strings.TrimSpace(Str(cfg["apiKey"]))
	platform := strings.ToLower(strings.TrimSpace(Str(cfg["platform"])))
	pick := func(v, defPlat string) bool {
		if v == "" {
			return false
		}
		key = v
		if platform == "" {
			platform = defPlat
		}
		return true
	}

	envSpecs := []struct{ name, plat string }{
		{"ZAI_API_KEY", "zai"},
		{"ZHIPU_API_KEY", "zhipu"},
		{"ZHIPUAI_API_KEY", "zhipu"},
	}
	if key == "" {
		for _, sp := range envSpecs {
			if pick(strings.TrimSpace(os.Getenv(sp.name)), sp.plat) {
				break
			}
		}
	}
	if key == "" {
		for _, envPath := range []string{filepath.Join(homeDir(), ".omp", "agent", ".env"), filepath.Join(piAgentDir(), ".env")} {
			vals := ParseDotenv(envPath)
			for _, sp := range envSpecs {
				if pick(vals[sp.name], sp.plat) {
					break
				}
			}
			if key != "" {
				break
			}
		}
	}
	if key == "" {
		if !pick(OpenCodeCredentialKeyWithSnap(snap, "zai"), "zai") {
			pick(OpenCodeCredentialKeyWithSnap(snap, "zhipuai"), "zhipu")
		}
	}
	if key == "" {
		for _, authPath := range piAuthPaths() {
			if k, prov := readAuthJSONKey(authPath, []string{"zai", "zhipu"}, nil, true); pick(k, prov) {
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
		rejected, transport, detail := classifyHTTPError(
			err,
			zaiAuthBadKey,
			"Z.ai's monitor endpoint returned HTTP %d. Local stats are still shown.",
			"Couldn't reach Z.ai's monitor endpoint. Retrying shortly. Local stats are still shown.",
			"Z.ai returned an invalid monitor response. Local stats are still shown.",
		)
		return map[string]any{"ok": false, "keyRejected": rejected, "transport": transport, "detail": detail}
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
		limits = append(limits, limitWindow(label, pctVal/100.0, zaiISOFromMs(item["nextResetTime"])))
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
	stats, _ := opts.cachedScan("zai", opts.Snapshot.sharedStoreSources(), maxAge, func() (map[string]any, bool) {
		accept := func(provider, model string, entry map[string]any) bool {
			return zaiProviders[foldProvider(provider)]
		}
		st, ok := scanSharedStores(opts.Snapshot, "zai", accept, maxAge, func(m string) string { return cmp.Or(m, "glm") })
		snap := st.Snapshot()
		snap["hasLocalStats"] = len(st.ModelUsage) > 0
		return snap, ok
	}, RoutedMatch())

	rec := BaseRecord("zai", "Z.ai", nil)
	mergeInto(rec, stats)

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
