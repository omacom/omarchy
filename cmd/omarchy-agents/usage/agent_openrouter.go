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
	openrouterAuthHelp           = "Set OPENROUTER_API_KEY, or sign in to OpenRouter in opencode, pi or omp. For the 30-day history, add a management key as OPENROUTER_MANAGEMENT_KEY (openrouter.ai/settings/management-keys)."
	openrouterManagementAuthHelp = "Replace OPENROUTER_MANAGEMENT_KEY (or managementKey in ~/.config/omarchy/agents/openrouter.json) with a working one from openrouter.ai/settings/management-keys."
	openrouterAPIBase            = "https://openrouter.ai/api/v1"
	openrouterCreditsRefusalSecs = 24 * 3600.0
)

type openrouterErr struct {
	msg       string
	authCode  int
	transport bool
}

func (e *openrouterErr) Error() string { return e.msg }

func piAgentDir() string {
	if cfg := strings.TrimSpace(os.Getenv("PI_CODING_AGENT_DIR")); cfg != "" {
		return ExpandPath(cfg)
	}
	return filepath.Join(homeDir(), ".pi", "agent")
}

func openrouterReadKey(path string, stripPiRef bool) string {
	entry, ok := ReadJSON(path)["openrouter"].(map[string]any)
	if !ok {
		return ""
	}
	key := strings.TrimSpace(Str(entry["key"]))
	if stripPiRef && (strings.HasPrefix(key, "!") || strings.HasPrefix(key, "$")) {
		return ""
	}
	return key
}

func openrouterAPIKey(snap *SharedSnapshot, cfg map[string]any) string {
	for _, fn := range []func() string{
		func() string { return strings.TrimSpace(os.Getenv("OPENROUTER_API_KEY")) },
		func() string { return OpenCodeCredentialKeyWithSnap(snap, "openrouter") },
		func() string { return openrouterReadKey(filepath.Join(DataHome(), "opencode", "auth.json"), false) },
		func() string { return openrouterReadKey(filepath.Join(piAgentDir(), "auth.json"), true) },
		func() string { return openrouterReadKey(filepath.Join(homeDir(), ".omp", "agent", "auth.json"), true) },
		func() string { return strings.TrimSpace(Str(cfg["apiKey"])) },
	} {
		if candidate := fn(); candidate != "" {
			return candidate
		}
	}
	return ""
}

func openrouterManagementKey(cfg map[string]any) string {
	if k := strings.TrimSpace(os.Getenv("OPENROUTER_MANAGEMENT_KEY")); k != "" {
		return k
	}
	return strings.TrimSpace(Str(cfg["managementKey"]))
}

func openrouterAPIGet(path, key string) (map[string]any, *openrouterErr) {
	raw, err := OpenJSON("GET", openrouterAPIBase+path, map[string]string{
		"Authorization": "Bearer " + key,
		"Accept":        "application/json",
	}, nil, 15*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				return nil, &openrouterErr{msg: fmt.Sprintf("OpenRouter refused the key (status %d)", he.Status), authCode: he.Status}
			}
			if he.Status != 0 {
				return nil, &openrouterErr{msg: fmt.Sprintf("OpenRouter's API returned status %d.", he.Status)}
			}
			if he.Transport {
				return nil, &openrouterErr{msg: "Couldn't reach the OpenRouter API. Retrying shortly.", transport: true}
			}
		}
		return nil, &openrouterErr{msg: "OpenRouter returned an invalid response."}
	}
	return Obj(raw), nil
}

func openrouterActivityDay(v any) string {
	text := strings.TrimSpace(Str(v))
	if len(text) > 10 {
		text = text[:10]
	}
	t, err := time.Parse("2006-01-02", text)
	if err != nil {
		return ""
	}
	return t.Format("2006-01-02")
}

func openrouterSummarizeActivity(items []any, today time.Time) map[string]any {
	todayDate := DateString(today)
	recentDates := make([]string, 7)
	recent := make(map[string]int64, 7)
	for i := 0; i < 7; i++ {
		d := DateString(today.AddDate(0, 0, i-6))
		recentDates[i] = d
		recent[d] = 0
	}
	spendDates := make([]string, SpendDays)
	spendCosts := make(map[string]float64, SpendDays)
	for i := 0; i < SpendDays; i++ {
		d := DateString(today.AddDate(0, 0, i-(SpendDays-1)))
		spendDates[i] = d
		spendCosts[d] = 0
	}
	todayByModel := map[string]int64{}
	modelUsage := map[string]map[string]int64{}
	activeDates := map[string]bool{}

	for _, rawItem := range items {
		raw, ok := rawItem.(map[string]any)
		if !ok {
			continue
		}
		day := openrouterActivityDay(raw["date"])
		if _, ok := spendCosts[day]; ok {
			if u, ok := strictFloat(raw["usage"]); ok && u > 0 {
				spendCosts[day] += u
			}
		}
		modelSrc := Str(raw["model_permaslug"])
		if modelSrc == "" {
			modelSrc = Str(raw["model"])
		}
		model := lastPathSegment(modelSrc, "openrouter")
		prompt := Number(raw["prompt_tokens"])
		out := Number(raw["completion_tokens"])
		if r := Number(raw["reasoning_tokens"]); r > out {
			out = r
		}
		total := prompt + out
		if total <= 0 {
			continue
		}
		b, ok := modelUsage[model]
		if !ok {
			b = EmptyBucket()
			modelUsage[model] = b
		}
		b["inputTokens"] += prompt
		b["outputTokens"] += out
		if day != "" {
			activeDates[day] = true
		}
		if _, ok := recent[day]; ok {
			recent[day] += total
		}
		if day == todayDate {
			todayByModel[model] += total
		}
	}

	var todayTotal int64
	for _, v := range todayByModel {
		todayTotal += v
	}
	recentSlice := make([]map[string]any, len(recentDates))
	for i, d := range recentDates {
		recentSlice[i] = map[string]any{"date": d, "messageCount": recent[d]}
	}
	activeList := make([]string, 0, len(activeDates))
	for d := range activeDates {
		activeList = append(activeList, d)
	}
	sort.Strings(activeList)

	summary := map[string]any{
		"todayTokensByModel": todayByModel,
		"todayTotalTokens":   todayTotal,
		"recentDays":         recentSlice,
		"activeDays":         int64(len(activeList)),
		"activeDates":        activeList,
		"modelUsage":         modelUsage,
	}
	days := make([]float64, len(spendDates))
	anySpend := false
	sumSpend := 0.0
	for i, d := range spendDates {
		c := round4(spendCosts[d])
		days[i] = c
		if c != 0 {
			anySpend = true
		}
		sumSpend += c
	}
	if anySpend {
		summary["spend"] = map[string]any{
			"amount":    round4(sumSpend),
			"cap":       0.0,
			"currency":  "USD",
			"days":      days,
			"estimated": false,
		}
	}
	return summary
}

func openrouterActivityStats(key string, today time.Time, maxAge float64) (map[string]any, bool) {
	if key == "" {
		return nil, false
	}
	scanDate := DateString(today)
	cachePath, err := LimitsCachePath("openrouter", "activity", key)
	var cached map[string]any
	if err == nil {
		cached = ReadJSON(cachePath)
	}
	var kept map[string]any
	if Str(cached["scanDate"]) == scanDate {
		if st, ok := cached["stats"].(map[string]any); ok {
			kept = st
		}
	}
	if kept != nil && AgeBelow(float64(Stamp(cached["fetchedAtMs"]))/1000.0, maxAge) {
		return kept, false
	}
	payload, apiErr := openrouterAPIGet("/activity", key)
	if apiErr != nil {
		if apiErr.authCode != 0 {
			return nil, false
		}
		Warn("activity lookup failed (" + apiErr.Error() + ")")
		return kept, apiErr.transport
	}
	items, ok := payload["data"].([]any)
	if !ok {
		return kept, false
	}
	stats := EmptyStats()
	for k, v := range openrouterSummarizeActivity(items, today) {
		stats[k] = v
	}
	if cachePath != "" {
		if err := WriteJSON(cachePath, map[string]any{
			"schemaVersion": 1,
			"scanDate":      scanDate,
			"fetchedAtMs":   NowMs(),
			"stats":         stats,
		}); err != nil {
			Warn("could not write activity cache (" + err.Error() + ")")
		}
	}
	return stats, false
}

func openrouterKeyLimitMeter(keyInfo map[string]any) ([]map[string]any, *openrouterErr) {
	rawLim, hasLim := keyInfo["limit"]
	if !hasLim {
		return nil, &openrouterErr{msg: "OpenRouter answered /key without a credit limit."}
	}
	if rawLim == nil {
		return []map[string]any{}, nil
	}
	lim, lOK := strictFloat(rawLim)
	rem, rOK := strictFloat(keyInfo["limit_remaining"])
	if !lOK || !rOK {
		return nil, &openrouterErr{msg: "OpenRouter answered /key with an unreadable credit limit."}
	}
	if rem < 0 {
		rem = 0
	}
	if lim <= 0 {
		return []map[string]any{}, nil
	}
	periods := map[string]string{"daily": "Daily", "weekly": "Weekly", "monthly": "Monthly"}
	label := "Key limit"
	if p := periods[strings.ToLower(strings.TrimSpace(Str(keyInfo["limit_reset"])))]; p != "" {
		label = p + " key limit"
	}
	pct := math.Min(1.0, (lim-math.Min(rem, lim))/lim)
	return []map[string]any{{"label": label, "title": label, "percent": pct, "resetsAt": ""}}, nil
}

func openrouterCreditsBalance(credits map[string]any) (map[string]any, *openrouterErr) {
	if credits["total_credits"] == nil || credits["total_usage"] == nil {
		return nil, &openrouterErr{msg: "OpenRouter answered /credits without a balance."}
	}
	totalCredits, cOK := strictFloat(credits["total_credits"])
	totalUsage, uOK := strictFloat(credits["total_usage"])
	if !cOK || !uOK {
		return nil, &openrouterErr{msg: "OpenRouter answered /credits without a balance."}
	}
	if totalCredits <= 0 {
		return nil, nil
	}
	return map[string]any{
		"remaining": round6(math.Max(0, totalCredits-totalUsage)),
		"funded":    round6(totalCredits),
		"spent":     round6(math.Max(0, totalUsage)),
		"currency":  "USD",
		"estimated": false,
	}, nil
}

func openrouterProbe(endpoint, key, kind string, parse func(map[string]any) (map[string]any, *openrouterErr), force bool) (map[string]any, *openrouterErr) {
	cache, _ := NewLimitsCache("openrouter", kind, key)
	var kept map[string]any
	if cache != nil && cache.FetchedAt > 0 {
		kept = make(map[string]any, len(cache.Data)+1)
		for k, v := range cache.Data {
			kept[k] = v
		}
		kept["fetchedAtMs"] = cache.FetchedAt
		if cache.Fresh(force, ProbeMinIntervalSeconds, true) {
			return kept, nil
		}
	}
	payload, apiErr := openrouterAPIGet(endpoint, key)
	if apiErr != nil {
		return kept, apiErr
	}
	part, parseErr := parse(Obj(payload["data"]))
	if parseErr != nil {
		return kept, parseErr
	}
	lim := sliceOfMaps(part["limits"])
	delete(part, "limits")
	if cache != nil {
		cache.Save(lim, true, part)
		return cache.Data, nil
	}
	part["limits"] = lim
	part["fetchedAtMs"] = NowMs()
	return part, nil
}

func collectOpenRouter(opts CollectOptions) map[string]any {
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "openrouter.json"))
	key := openrouterAPIKey(opts.Snapshot, cfg)
	manager := openrouterManagementKey(cfg)
	today := time.Now()
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)

	cachedLocal := func() (map[string]any, bool) {
		piRoots := append(PiSessionRoots(), KimchiSessionsRoot())
		sources := append([]string{OpenCodeDB()}, piRoots...)
		sources = append(sources, DSHHome())
		sources = append(sources, RoutedSources()...)
		return CachedScan("openrouter", sources, maxAge, func() (map[string]any, bool) {
			st := NewStats()
			accept := func(provider, model string, entry map[string]any) bool { return provider == "openrouter" }
			dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
			piRows, piOK := ScanPiSessions(opts.Snapshot, accept, piRoots)
			dshRows, dshOK := ScanDSHSessions(opts.Snapshot, accept)
			routedRows, routedOK := ScanRouted(opts.Snapshot, "openrouter", maxAge > 0)
			for _, list := range [][]UsageRow{dbRows, piRows, dshRows, routedRows} {
				for _, r := range list {
					st.AddRow(r, lastPathSegment(r.Model, "openrouter"))
				}
			}
			return st.SnapshotWithSpend(), dbOK && piOK && dshOK && routedOK
		}, RoutedMatch())
	}

	if key == "" && manager == "" {
		stats, complete := cachedLocal()
		if Number(stats["totalPrompts"]) <= 0 && !hasModelUsage(stats) {
			return BaseRecord("openrouter", "OpenRouter", nil)
		}
		rec := BaseRecord("openrouter", "OpenRouter", map[string]any{
			"ready":           true,
			"hasLocalStats":   complete,
			"usageStatusText": "Waiting for auth",
			"authHelpText":    openrouterAuthHelp,
		})
		for k, v := range stats {
			rec[k] = v
		}
		return rec
	}

	managed, activityUnreachable := openrouterActivityStats(manager, today, maxAge)
	var stats map[string]any
	var complete, hasPromptStats bool
	if managed != nil {
		stats = make(map[string]any, len(managed)+1)
		for k, v := range managed {
			stats[k] = v
		}
		stats["scope"] = "account"
		complete = true
		hasPromptStats = false
	} else {
		stats, complete = cachedLocal()
		hasPromptStats = true
	}
	hasData := Number(stats["totalPrompts"]) > 0 || hasModelUsage(stats)

	parts := map[string]map[string]any{}
	errs := map[string]*openrouterErr{}
	if key != "" {
		p, err := openrouterProbe("/key", key, "limits", func(data map[string]any) (map[string]any, *openrouterErr) {
			m, e := openrouterKeyLimitMeter(data)
			if e != nil {
				return nil, e
			}
			return map[string]any{"limits": m}, nil
		}, opts.Force)
		parts["key"] = p
		if err != nil {
			errs["key"] = err
		}
	}
	var credErr, managerErr *openrouterErr
	if manager != "" {
		p, err := openrouterProbe("/credits", manager, "credits", func(data map[string]any) (map[string]any, *openrouterErr) {
			b, e := openrouterCreditsBalance(data)
			if e != nil {
				return nil, e
			}
			return map[string]any{"balance": b}, nil
		}, opts.Force)
		parts["credits"] = p
		credErr = err
		managerErr = err
	}
	if key != "" && (manager == "" || (credErr != nil && credErr.authCode != 0)) {
		managedPart, managedErr := parts["credits"], credErr
		refusal, _ := NewLimitsCache("openrouter", "credits", key)
		if refusal != nil && refusal.Data["refused"] == true && refusal.YoungerThan(openrouterCreditsRefusalSecs) {
			parts["credits"], credErr = managedPart, managedErr
		} else {
			p, err := openrouterProbe("/credits", key, "credits", func(data map[string]any) (map[string]any, *openrouterErr) {
				b, e := openrouterCreditsBalance(data)
				if e != nil {
					return nil, e
				}
				return map[string]any{"balance": b}, nil
			}, opts.Force)
			if err != nil && err.authCode == 403 {
				if refusal != nil {
					refusal.Save([]map[string]any{}, false, map[string]any{"refused": true})
				}
				parts["credits"], credErr = managedPart, managedErr
			} else {
				parts["credits"], credErr = p, err
			}
		}
	}
	if credErr != nil {
		errs["credits"] = credErr
	}

	limits := []map[string]any{}
	if meter := parts["key"]; meter != nil {
		limits = OpenLimits(meter["limits"])
	}
	var balance map[string]any
	if cr := parts["credits"]; cr != nil {
		if b, ok := cr["balance"].(map[string]any); ok {
			balance = b
		}
	}
	var fetchedAt int64
	for _, p := range parts {
		if p != nil {
			f := Stamp(p["fetchedAtMs"])
			if fetchedAt == 0 || f < fetchedAt {
				fetchedAt = f
			}
		}
	}
	limitsStale := len(errs) > 0
	retryAdvised := activityUnreachable
	var refused []*openrouterErr
	for _, e := range errs {
		if e.transport {
			retryAdvised = true
		}
		if e.authCode != 0 {
			refused = append(refused, e)
		}
	}
	usageStatus := ""
	authHelp := ""
	if len(refused) == 1 && managerErr != nil && refused[0] == managerErr {
		usageStatus = "Sign-in expired"
		authHelp = "OpenRouter refused the management key. " + openrouterManagementAuthHelp
	} else if len(refused) > 0 {
		usageStatus = "Sign-in expired"
		authHelp = "OpenRouter refused the API key. " + openrouterAuthHelp
	} else if e, ok := errs["key"]; ok && parts["key"] == nil {
		usageStatus = "OpenRouter limits unavailable"
		authHelp = e.Error()
	} else if e, ok := errs["credits"]; ok && parts["credits"] == nil {
		usageStatus = "Balance unavailable"
		authHelp = e.Error()
	} else if len(errs) > 0 {
		if e, ok := errs["key"]; ok {
			authHelp = e.Error()
		} else {
			authHelp = errs["credits"].Error()
		}
	}

	rec := BaseRecord("openrouter", "OpenRouter", map[string]any{
		"ready":           true,
		"tierLabel":       "Prepaid",
		"hasLocalStats":   complete,
		"hasPromptStats":  hasPromptStats,
		"limits":          limits,
		"limitsStale":     limitsStale,
		"limitsFetchedAt": fetchedAt,
		"usageStatusText": usageStatus,
		"authHelpText":    authHelp,
	})
	if retryAdvised {
		rec["retryAdvised"] = true
	}
	for k, v := range stats {
		rec[k] = v
	}
	if balance != nil {
		rec["balance"] = balance
	}
	if !hasData && balance == nil && len(limits) == 0 && usageStatus == "" && !limitsStale {
		rec["ready"] = false
		rec["tierLabel"] = ""
	}
	return rec
}
