package usage

import (
	"encoding/json"
	"fmt"
	"math"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"
)

const (
	cursorAuthHelp  = "Sign in to the Grok Build editor, or run `cursor-agent login`."
	cursorAPIBase   = "https://api2.cursor.sh"
	cursorService   = "aiserver.v1.DashboardService"
	grokbotAuthHelp = "Sign in to the Grok Build editor, or run `cursor-agent login`, with your Grok Bot account."
	grokbotUsageURL = "https://api2.cursor.sh/aiserver.v1.DashboardService/GetSandUsageStatus"
)

func cursorAuthPath(override string) string {
	if override != "" {
		return ExpandPath(override)
	}
	if cfg := strings.TrimSpace(os.Getenv("CURSOR_AUTH_PATH")); cfg != "" {
		return ExpandPath(cfg)
	}
	return filepath.Join(ConfigHome(), "cursor", "auth.json")
}

func cursorStateDB() string {
	return filepath.Join(ConfigHome(), "Cursor", "User", "globalStorage", "state.vscdb")
}

func cursorLoadIDEValues(stateDB string) map[string]string {
	vals := map[string]string{}
	if !fileExists(stateDB) {
		return vals
	}
	q := "SELECT key, CAST(value AS TEXT) AS value FROM ItemTable WHERE key IN ('cursorAuth/accessToken', 'cursorAuth/cachedEmail');"
	_ = sqliteQueryEach(stateDB, q, sqliteDefaultTimeout, func(r map[string]any) error {
		k := Str(r["key"])
		if k != "" {
			vals[k] = strings.TrimSpace(Str(r["value"]))
		}
		return nil
	})
	return vals
}

func cursorIDEValue(snap *SharedSnapshot, stateDB, key string) string {
	if snap != nil {
		vals := snap.cursorIDE.get(stateDB, func() map[string]string {
			return cursorLoadIDEValues(stateDB)
		})
		return vals[key]
	}
	return cursorLoadIDEValues(stateDB)[key]
}

func cursorToken(snap *SharedSnapshot, authPath, stateDB string) string {
	if bearer := strings.TrimSpace(os.Getenv("CURSOR_AUTH_TOKEN")); bearer != "" {
		return bearer
	}
	auth := ReadJSON(authPath)
	traded := strings.TrimSpace(Str(auth["accessToken"]))
	if key := strings.TrimSpace(os.Getenv("CURSOR_API_KEY")); key != "" {
		if strings.TrimSpace(Str(auth["apiKey"])) == key {
			return traded
		}
		return ""
	}
	if traded != "" && !TokenLapsed(traded) {
		return traded
	}
	ide := cursorIDEValue(snap, stateDB, "cursorAuth/accessToken")
	if ide != "" && !TokenLapsed(ide) {
		return ide
	}
	if traded != "" {
		return traded
	}
	return ide
}

func cursorAccountName(snap *SharedSnapshot, token, stateDB string) string {
	if email := strings.TrimSpace(Str(JWTClaims(token)["email"])); email != "" {
		return email
	}
	if strings.TrimSpace(os.Getenv("CURSOR_AUTH_TOKEN")) != "" || strings.TrimSpace(os.Getenv("CURSOR_API_KEY")) != "" {
		return ""
	}
	if token != "" && token == cursorIDEValue(snap, stateDB, "cursorAuth/accessToken") {
		return cursorIDEValue(snap, stateDB, "cursorAuth/cachedEmail")
	}
	return ""
}

type cursorErr struct {
	msg       string
	auth      bool
	transport bool
}

func (e *cursorErr) Error() string { return e.msg }

type cursorClient struct {
	token   string
	baseURL string
}

func (c *cursorClient) call(method string, payload map[string]any) (map[string]any, *cursorErr) {
	body, _ := json.Marshal(payload)
	raw, err := OpenJSON("POST", strings.TrimRight(c.baseURL, "/")+"/"+cursorService+"/"+method, map[string]string{
		"Content-Type":             "application/json",
		"Connect-Protocol-Version": "1",
		"Authorization":            "Bearer " + c.token,
		"x-cursor-client-type":     "cli",
	}, body, 20*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				return nil, &cursorErr{msg: cursorAuthHelp, auth: true}
			}
			if he.Status != 0 {
				return nil, &cursorErr{msg: fmt.Sprintf("Cursor's dashboard returned status %d.", he.Status)}
			}
			if he.CutShort {
				return nil, &cursorErr{msg: "Cursor's dashboard cut its reply short."}
			}
			if he.Transport {
				return nil, &cursorErr{msg: "Couldn't reach Cursor's dashboard. Retrying shortly.", transport: true}
			}
		}
		return nil, &cursorErr{msg: "Cursor's dashboard returned malformed JSON."}
	}
	m, ok := raw.(map[string]any)
	if !ok {
		return nil, &cursorErr{msg: "Cursor's dashboard returned malformed JSON."}
	}
	return m, nil
}

func cursorISO(ms any) string {
	n := Number(ms)
	if n <= 0 {
		return ""
	}
	return FormatISOUTC(time.UnixMilli(n))
}

func cursorDayWindows(today time.Time, count int) []struct {
	day     string
	startMs int64
	endMs   int64
} {
	out := make([]struct {
		day     string
		startMs int64
		endMs   int64
	}, count)
	for i := 0; i < count; i++ {
		d := today.AddDate(0, 0, i-(count-1))
		start := time.Date(d.Year(), d.Month(), d.Day(), 0, 0, 0, 0, time.Local)
		end := time.Date(d.Year(), d.Month(), d.Day()+1, 0, 0, 0, 0, time.Local)
		out[i].day = DateString(d)
		out[i].startMs = start.UnixMilli()
		out[i].endMs = end.UnixMilli()
	}
	return out
}

func cursorSummarizeDay(rows []any) map[string]map[string]int64 {
	usage := map[string]map[string]int64{}
	for _, rawRow := range rows {
		row, ok := rawRow.(map[string]any)
		if !ok {
			continue
		}
		model := Str(row["modelIntent"])
		if model == "" {
			model = "cursor"
		}
		b, ok := usage[model]
		if !ok {
			b = EmptyBucket()
			usage[model] = b
		}
		b["inputTokens"] += Number(row["inputTokens"])
		b["outputTokens"] += Number(row["outputTokens"])
		b["cacheReadInputTokens"] += Number(row["cacheReadTokens"])
		b["cacheCreationInputTokens"] += Number(row["cacheWriteTokens"])
	}
	return usage
}

type cursorDayEntry struct {
	day   string
	usage map[string]map[string]int64
}

func cursorSummarizeUsage(days []cursorDayEntry) map[string]any {
	recentDays := make([]map[string]any, 0, len(days))
	activeDates := []string{}
	modelUsage := map[string]map[string]int64{}
	todayByModel := map[string]int64{}
	var todayTotal int64

	for idx, entry := range days {
		var tokens int64
		for model, bucket := range entry.usage {
			carried, ok := modelUsage[model]
			if !ok {
				carried = EmptyBucket()
				modelUsage[model] = carried
			}
			var modelToks int64
			for name, val := range bucket {
				carried[name] += val
				modelToks += val
			}
			tokens += modelToks
			if idx == len(days)-1 && modelToks > 0 {
				todayByModel[model] = modelToks
				todayTotal += modelToks
			}
		}
		recentDays = append(recentDays, map[string]any{"date": entry.day, "messageCount": tokens})
		if tokens > 0 {
			activeDates = append(activeDates, entry.day)
		}
	}
	return map[string]any{
		"hasLocalStats":      len(modelUsage) > 0,
		"todayTotalTokens":   todayTotal,
		"todayTokensByModel": todayByModel,
		"recentDays":         recentDays,
		"activeDays":         int64(len(activeDates)),
		"activeDates":        activeDates,
		"modelUsage":         modelUsage,
	}
}

func cursorCarriedStats(key string, today time.Time) map[string]any {
	stats := EmptyStats()
	stats["hasLocalStats"] = false
	cacheFile, _, err := ScanCachePaths("cursor", []string{key})
	if err != nil {
		return stats
	}
	cached := ReadJSON(cacheFile)
	prev, ok := cached["stats"].(map[string]any)
	if !ok {
		return stats
	}
	for k := range stats {
		if v, exists := prev[k]; exists {
			stats[k] = v
		}
	}
	if Str(cached["scanDate"]) != DateString(today) {
		wins := cursorDayWindows(today, 7)
		week := make([]string, len(wins))
		weekSet := make(map[string]bool, len(wins))
		for i, w := range wins {
			week[i] = w.day
			weekSet[w.day] = true
		}
		keptDays := map[string]map[string]map[string]int64{}
		if rawDays, ok := prev["days"].([]any); ok {
			for _, item := range rawDays {
				if pair, ok := item.([]any); ok && len(pair) == 2 {
					if uMap := mapToModelUsage(pair[1]); len(uMap) > 0 || pair[1] != nil {
						keptDays[Str(pair[0])] = uMap
					}
				}
			}
		}
		if len(keptDays) > 0 {
			entries := make([]cursorDayEntry, len(week))
			for i, d := range week {
				entries[i] = cursorDayEntry{day: d, usage: keptDays[d]}
			}
			hadLocal := stats["hasLocalStats"]
			for k, v := range cursorSummarizeUsage(entries) {
				stats[k] = v
			}
			stats["hasLocalStats"] = hadLocal
		} else {
			counts := map[string]int64{}
			for _, row := range sliceOfMaps(stats["recentDays"]) {
				counts[Str(row["date"])] = Number(row["messageCount"])
			}
			recent := make([]map[string]any, len(week))
			for i, d := range week {
				recent[i] = map[string]any{"date": d, "messageCount": counts[d]}
			}
			stats["recentDays"] = recent
			var active []string
			for _, d := range stringSlice(stats["activeDates"]) {
				if weekSet[d] {
					active = append(active, d)
				}
			}
			if active == nil {
				active = []string{}
			}
			stats["activeDates"] = active
			stats["activeDays"] = int64(len(active))
		}
		stats["todayTotalTokens"] = int64(0)
		stats["todayTokensByModel"] = map[string]int64{}
	}
	return stats
}

func cursorWeekStats(client *cursorClient, today time.Time, key string, maxAge float64) map[string]any {
	var scanFailed bool
	stats, _ := CachedScan("cursor", []string{key}, maxAge, func() (map[string]any, bool) {
		wins := cursorDayWindows(today, 7)
		results := make([][]any, len(wins))
		errs := make([]*cursorErr, len(wins))
		var wg sync.WaitGroup
		sem := make(chan struct{}, 4)
		for i, w := range wins {
			wg.Add(1)
			go func(idx int, startMs, endMs int64) {
				defer wg.Done()
				sem <- struct{}{}
				defer func() { <-sem }()
				res, err := client.call("GetAggregatedUsageEvents", map[string]any{
					"startDate": fmt.Sprintf("%d", startMs),
					"endDate":   fmt.Sprintf("%d", endMs),
				})
				if err != nil {
					errs[idx] = err
					return
				}
				if aggs, ok := res["aggregations"].([]any); ok {
					results[idx] = aggs
				}
			}(i, w.startMs, w.endMs)
		}
		wg.Wait()
		for _, e := range errs {
			if e != nil {
				scanFailed = true
				return nil, false
			}
		}
		days := make([]cursorDayEntry, len(wins))
		rawDays := make([]any, len(wins))
		for i, w := range wins {
			u := cursorSummarizeDay(results[i])
			days[i] = cursorDayEntry{day: w.day, usage: u}
			rawDays[i] = []any{w.day, u}
		}
		out := EmptyStats()
		for k, v := range cursorSummarizeUsage(days) {
			out[k] = v
		}
		out["days"] = rawDays
		return out, true
	}, nil)
	if scanFailed || stats == nil {
		return cursorCarriedStats(key, today)
	}
	out := make(map[string]any, len(stats))
	for k, v := range stats {
		if k != "days" {
			out[k] = v
		}
	}
	return out
}

func cursorWeeklyIncluded(plan map[string]any) bool {
	if plan == nil {
		return false
	}
	v := plan["includedUsagePeriod"]
	if _, isBool := v.(bool); isBool {
		return false
	}
	if f, ok := strictFloat(v); ok && f == 2 {
		return true
	}
	if s, ok := v.(string); ok {
		u := strings.ToUpper(strings.TrimSpace(s))
		return u == "WEEKLY" || u == "INCLUDED_USAGE_PERIOD_WEEKLY"
	}
	return false
}

func cursorOnDemandNames(usedCents, limitCents float64) (string, string) {
	label := fmt.Sprintf("On-demand $%.2f / $%.2f", usedCents/100.0, limitCents/100.0)
	return label, label + " Monthly"
}

func cursorSummarizeLimits(period, planInfo map[string]any) ([]map[string]any, *cursorErr) {
	section := func(key string) (map[string]any, *cursorErr) {
		v := period[key]
		if v == nil {
			return map[string]any{}, nil
		}
		m, ok := v.(map[string]any)
		if !ok {
			return nil, &cursorErr{msg: "Cursor's dashboard sent usage in a form this doesn't read."}
		}
		return m, nil
	}
	plan, err := section("planUsage")
	if err != nil {
		return nil, err
	}
	spend, err := section("spendLimitUsage")
	if err != nil {
		return nil, err
	}
	resetsAt := cursorISO(period["billingCycleEnd"])
	window, includedResetsAt := "Monthly", resetsAt
	if cursorWeeklyIncluded(planInfo) {
		window = "Weekly"
		st := Number(planInfo["includedUsageResetsAt"])
		if st > 0 && st < 100_000_000_000 {
			st *= 1000
		}
		includedResetsAt = cursorISO(st)
	}
	limits := []map[string]any{}
	specs := []struct{ label, title, key string }{
		{"Included total", window, "totalPercentUsed"},
		{"Auto models", "Auto models " + window, "autoPercentUsed"},
		{"Named models", "Named models " + window, "apiPercentUsed"},
	}
	for _, sp := range specs {
		if val, exists := plan[sp.key]; exists {
			pct := math.Min(1.0, math.Max(0.0, Finite(val)/100.0))
			limits = append(limits, map[string]any{
				"label":    sp.label,
				"title":    sp.title,
				"percent":  pct,
				"resetsAt": includedResetsAt,
			})
		}
	}
	limitCents := Number(spend["individualLimit"])
	if limitCents > 0 {
		usedCents := Number(spend["individualUsed"])
		lbl, title := cursorOnDemandNames(float64(usedCents), float64(limitCents))
		limits = append(limits, map[string]any{
			"label":              lbl,
			"title":              title,
			"percent":            math.Min(1.0, float64(usedCents)/float64(limitCents)),
			"resetsAt":           resetsAt,
			"onDemandLimitCents": limitCents,
		})
	}
	return limits, nil
}

func cursorKeptLimits(cache *LimitsCache) []map[string]any {
	raw := sliceOfMaps(cache.Data["limits"])
	opened := cache.Limits
	out := make([]map[string]any, 0, len(opened))
	for i := 0; i < len(raw) && i < len(opened); i++ {
		item := make(map[string]any, len(opened[i]))
		for k, v := range opened[i] {
			item[k] = v
		}
		cents := Number(raw[i]["onDemandLimitCents"])
		if cents > 0 && Str(raw[i]["resetsAt"]) != "" && Str(item["resetsAt"]) == "" {
			lbl, title := cursorOnDemandNames(0, float64(cents))
			item["label"] = lbl
			item["title"] = title
		}
		out = append(out, item)
	}
	return out
}

func cursorBaseRecord(overrides map[string]any) map[string]any {
	m := map[string]any{"scope": "account", "hasPromptStats": false}
	for k, v := range overrides {
		m[k] = v
	}
	return BaseRecord("cursor", "Cursor", m)
}

func collectCursor(opts CollectOptions) map[string]any {
	authPath := cursorAuthPath(opts.AuthPath)
	baseURL := opts.APIBaseURL
	if baseURL == "" {
		baseURL = os.Getenv("CURSOR_API_ENDPOINT")
	}
	if baseURL == "" {
		baseURL = cursorAPIBase
	}
	stateDB := cursorStateDB()
	token := cursorToken(opts.Snapshot, authPath, stateDB)
	if token == "" {
		if dirExists(filepath.Dir(authPath)) || dirExists(filepath.Join(ConfigHome(), "Cursor")) || dirExists(filepath.Join(homeDir(), ".cursor")) {
			return cursorBaseRecord(map[string]any{"ready": true, "usageStatusText": "Waiting for auth", "authHelpText": cursorAuthHelp})
		}
		return cursorBaseRecord(nil)
	}

	client := &cursorClient{token: token, baseURL: baseURL}
	accountName := cursorAccountName(opts.Snapshot, token, stateDB)
	key := AccountKey(token)
	cache, _ := NewLimitsCache("cursor", "limits", key)
	var kept []map[string]any
	var fetchedAt int64
	keptTier := ""
	if cache != nil {
		kept = cursorKeptLimits(cache)
		fetchedAt = cache.FetchedAt
		keptTier = Str(cache.Data["tierLabel"])
	} else {
		kept = []map[string]any{}
	}
	today := time.Now()
	scanAge := ScanMaxAge(opts.Force, opts.LimitsOnly)

	failed := func(status, detail string, retry bool) map[string]any {
		suffix := ""
		var fa int64
		if len(kept) > 0 {
			suffix = " Showing the last known limits."
			fa = fetchedAt
		}
		rec := cursorBaseRecord(map[string]any{
			"ready":           true,
			"tierLabel":       keptTier,
			"usageStatusText": status,
			"authHelpText":    detail + suffix,
			"limits":          kept,
			"limitsStale":     true,
			"limitsFetchedAt": fa,
		})
		if accountName != "" {
			rec["accountName"] = accountName
		}
		if retry {
			rec["retryAdvised"] = true
		}
		for k, v := range cursorCarriedStats(key, today) {
			rec[k] = v
		}
		return rec
	}

	if !TrustedEndpoint(baseURL) {
		st := "Cursor limits unavailable"
		if len(kept) > 0 {
			st = ""
		}
		return failed(st, "CURSOR_API_ENDPOINT must use HTTPS (plain HTTP only for loopback).", false)
	}
	if TokenLapsed(token) {
		return failed("Limits paused", "Cursor's access token has lapsed. Open the Grok Build editor, or run `cursor-agent`, to renew it; signing in again is not needed.", false)
	}
	if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
		rec := cursorBaseRecord(map[string]any{
			"ready":           true,
			"tierLabel":       keptTier,
			"limits":          kept,
			"limitsFetchedAt": fetchedAt,
		})
		if accountName != "" {
			rec["accountName"] = accountName
		}
		for k, v := range cursorWeekStats(client, today, key, scanAge) {
			rec[k] = v
		}
		return rec
	}

	period, err := client.call("GetCurrentPeriodUsage", map[string]any{})
	var plan map[string]any
	var limits []map[string]any
	if err == nil {
		if pResp, pErr := client.call("GetPlanInfo", map[string]any{}); pErr == nil {
			if pi, ok := pResp["planInfo"].(map[string]any); ok {
				plan = pi
			} else {
				plan = map[string]any{}
			}
		}
		if plan == nil && cache != nil && cache.Data["weekly"] == true {
			err = &cursorErr{msg: "Cursor's plan couldn't be checked."}
		}
	}
	if err == nil {
		limits, err = cursorSummarizeLimits(period, plan)
	}
	if err != nil {
		if err.auth {
			return failed("Sign-in expired", "Cursor refused the saved sign-in. "+cursorAuthHelp, false)
		}
		st := "Cursor limits unavailable"
		if len(kept) > 0 {
			st = ""
		}
		return failed(st, err.Error(), err.transport)
	}

	tier := keptTier
	weekly := cache != nil && cache.Data["weekly"] == true
	if plan != nil {
		tier = Str(plan["planName"])
		weekly = cursorWeeklyIncluded(plan)
	}
	var savedAt int64
	if cache != nil {
		savedAt = cache.Save(limits, false, map[string]any{"tierLabel": tier, "weekly": weekly})
	} else {
		savedAt = NowMs()
	}
	rec := cursorBaseRecord(map[string]any{
		"ready":           true,
		"tierLabel":       tier,
		"limits":          limits,
		"limitsFetchedAt": savedAt,
	})
	if accountName != "" {
		rec["accountName"] = accountName
	}
	for k, v := range cursorWeekStats(client, today, key, scanAge) {
		rec[k] = v
	}
	return rec
}

// ------------------------------------------------------------------ Grok Bot

func collectGrokBot(opts CollectOptions) map[string]any {
	rec := BaseRecord("grokbot", "Grok Bot", map[string]any{"hasPromptStats": false})
	authPath := cursorAuthPath("")
	stateDB := cursorStateDB()
	token := cursorToken(opts.Snapshot, authPath, stateDB)
	if token == "" {
		return rec
	}
	accountName := cursorAccountName(opts.Snapshot, token, stateDB)
	cache, _ := NewLimitsCache("grokbot", "limits", AccountKey(token))
	kept := []map[string]any{}
	var fetchedAt int64
	keptTier := ""
	if cache != nil {
		kept = cache.Limits
		fetchedAt = cache.FetchedAt
		keptTier = Str(cache.Data["tierLabel"])
	}
	if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
		rec["ready"] = len(kept) > 0
		rec["tierLabel"] = keptTier
		rec["limits"] = kept
		rec["limitsFetchedAt"] = fetchedAt
		if accountName != "" && len(kept) > 0 {
			rec["accountName"] = accountName
		}
		return rec
	}

	retry := false
	status := ""
	detail := ""
	if TokenLapsed(token) {
		status = "Limits paused"
		detail = "Cursor's access token has lapsed. Open the Grok Build editor, or run `cursor-agent`, to renew it; signing in again is not needed."
	} else {
		raw, err := OpenJSON("POST", grokbotUsageURL, map[string]string{
			"Content-Type":             "application/json",
			"Connect-Protocol-Version": "1",
			"Authorization":            "Bearer " + token,
			"x-cursor-client-type":     "cli",
		}, []byte("{}"), 15*time.Second, HTTPBodyLimit)
		if err != nil {
			if he, ok := err.(*HTTPError); ok {
				if he.Status == 401 || he.Status == 403 {
					status = "Sign-in expired"
					detail = "Cursor refused the saved sign-in. " + grokbotAuthHelp
				} else if he.Status != 0 {
					detail = fmt.Sprintf("Cursor's dashboard returned status %d.", he.Status)
				} else if he.Transport {
					detail = "Couldn't reach Cursor's dashboard. Retrying shortly."
					retry = true
				} else {
					detail = "Cursor's dashboard sent a reply that couldn't be read."
				}
			} else {
				detail = "Cursor's dashboard sent a reply that couldn't be read."
			}
		} else if answer, ok := raw.(map[string]any); !ok {
			detail = "Cursor's dashboard sent a reply that couldn't be read."
		} else {
			limits := []map[string]any{}
			if answer["hasNonZeroIncludedLimit"] == true {
				resets := ""
				if t, tOK := parseISOUTC(Str(answer["nextResetTimestampUtc"])); tOK {
					resets = FormatISOUTC(t)
				}
				limits = []map[string]any{{
					"label":    "Weekly",
					"percent":  math.Max(0.0, math.Min(1.0, Finite(answer["usagePercent"])/100.0)),
					"resetsAt": resets,
				}}
			}
			tier := Str(answer["grokPlanLabel"])
			var savedAt int64
			if cache != nil {
				savedAt = cache.Save(limits, false, map[string]any{"tierLabel": tier})
			} else {
				savedAt = NowMs()
			}
			rec["ready"] = len(limits) > 0
			rec["tierLabel"] = tier
			rec["limits"] = limits
			rec["limitsFetchedAt"] = savedAt
			if accountName != "" && len(limits) > 0 {
				rec["accountName"] = accountName
			}
			return rec
		}
	}

	rec["ready"] = len(kept) > 0
	if len(kept) > 0 {
		rec["tierLabel"] = keptTier
		rec["limitsFetchedAt"] = fetchedAt
		rec["authHelpText"] = detail + " Showing the last known limit."
	} else {
		rec["tierLabel"] = ""
		rec["limitsFetchedAt"] = int64(0)
		rec["authHelpText"] = detail
	}
	if status != "" {
		rec["usageStatusText"] = status
	} else if len(kept) == 0 {
		rec["usageStatusText"] = "Grok Bot limits unavailable"
	}
	rec["limits"] = kept
	rec["limitsStale"] = true
	if accountName != "" && len(kept) > 0 {
		rec["accountName"] = accountName
	}
	if retry {
		rec["retryAdvised"] = true
	}
	return rec
}
