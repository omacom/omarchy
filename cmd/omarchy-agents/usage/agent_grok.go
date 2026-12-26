package usage

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"math"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"time"
)

const (
	grokAuthHelp       = "Start Grok, or run `grok login`, to sign in."
	grokCreditsURL     = "https://cli-chat-proxy.grok.com/v1/billing?format=credits"
	grokMonthlyURL     = "https://cli-chat-proxy.grok.com/v1/billing"
	grokRefreshLifeSec = 30 * 24 * 3600.0
)

func grokDefaultHome() string {
	if h := os.Getenv("GROK_HOME"); h != "" {
		return h
	}
	return filepath.Join(homeDir(), ".grok")
}

func grokParseTime(v any) (time.Time, bool) {
	s := strings.TrimSpace(Str(v))
	if s == "" {
		return time.Time{}, false
	}
	t, ok := parseISO(s)
	if !ok {
		return time.Time{}, false
	}
	if !strings.ContainsAny(s[min(len(s), 10):], "Zz+-") {
		if tUTC, err := time.Parse("2006-01-02T15:04:05.999999999", s); err == nil {
			t = tUTC.UTC()
		} else if tUTC, err := time.Parse("2006-01-02 15:04:05.999999999", s); err == nil {
			t = tUTC.UTC()
		}
	}
	return t, true
}

func grokActiveDay(v any) string {
	if v == nil {
		return ""
	}
	if s, ok := v.(string); ok {
		if t, tOK := grokParseTime(s); tOK {
			d, dOK := LocalDay(t.Format(time.RFC3339Nano))
			if dOK {
				return d
			}
			return ""
		}
	}
	d, ok := LocalDay(v)
	if ok {
		return d
	}
	return ""
}

func grokLocalStats(home string) map[string]any {
	now := time.Now()
	today := DateString(now)
	week := RecentDates()
	byDay := make(map[string]int64, 7)
	for _, d := range week {
		byDay[d] = 0
	}
	var prompts, sessions, todaySessions, todayPrompts, todayTokens int64
	days := map[string]bool{}
	todayByModel := map[string]int64{}
	models := map[string]map[string]int64{}
	seen := map[string]bool{}

	matches, _ := filepath.Glob(filepath.Join(home, "sessions", "*", "*"))
	sort.Strings(matches)
	for _, sessDir := range matches {
		if !dirExists(sessDir) {
			continue
		}
		summary := ReadJSON(filepath.Join(sessDir, "summary.json"))
		subagent := false
		if len(summary) > 0 {
			subagent = strings.HasPrefix(Str(summary["session_kind"]), "subagent")
			if day := grokActiveDay(summary["last_active_at"]); day != "" {
				sessions++
				days[day] = true
				if day == today {
					todaySessions++
				}
			}
		}
		usage := ReadJSON(filepath.Join(sessDir, "usage.json"))
		for _, turn := range sliceOfMaps(usage["turns"]) {
			day := grokActiveDay(turn["endedAt"])
			if day == "" {
				continue
			}
			sigBytes, _ := json.Marshal([]any{turn["endedAt"], turn["modelUsage"]})
			sig := string(sigBytes)
			if seen[sig] {
				continue
			}
			seen[sig] = true
			days[day] = true
			if !subagent {
				prompts++
				if day == today {
					todayPrompts++
				}
			}
			for model, rawBucket := range Obj(turn["modelUsage"]) {
				bm, ok := rawBucket.(map[string]any)
				if !ok {
					continue
				}
				cached := TokenCount(bm["cachedReadTokens"])
				uncached := TokenCount(bm["inputTokens"]) - cached
				if uncached < 0 {
					uncached = 0
				}
				output := TokenCount(bm["outputTokens"])
				created := TokenCount(bm["cacheCreationTokens"])
				toks := uncached + cached + output + created
				totals, ok := models[model]
				if !ok {
					totals = EmptyBucket()
					models[model] = totals
				}
				totals["inputTokens"] += uncached
				totals["outputTokens"] += output
				totals["cacheReadInputTokens"] += cached
				totals["cacheCreationInputTokens"] += created
				if _, ok := byDay[day]; ok {
					byDay[day] += toks
				}
				if day == today {
					todayTokens += toks
					todayByModel[model] += toks
				}
			}
		}
	}

	recent := make([]map[string]any, len(week))
	for i, d := range week {
		recent[i] = map[string]any{"date": d, "messageCount": byDay[d]}
	}
	activeDates := make([]string, 0, len(days))
	for d := range days {
		activeDates = append(activeDates, d)
	}
	sort.Strings(activeDates)
	return map[string]any{
		"hasLocalStats":      sessions > 0,
		"todayPrompts":       todayPrompts,
		"todaySessions":      todaySessions,
		"todayTotalTokens":   todayTokens,
		"todayTokensByModel": todayByModel,
		"recentDays":         recent,
		"totalPrompts":       prompts,
		"totalSessions":      sessions,
		"activeDays":         int64(len(activeDates)),
		"activeDates":        activeDates,
		"modelUsage":         models,
	}
}

func grokLogin(home string) map[string]any {
	data, err := os.ReadFile(filepath.Join(home, "auth.json"))
	if err != nil {
		return map[string]any{}
	}
	dec := json.NewDecoder(bytes.NewReader(data))
	tok, err := dec.Token()
	if err != nil || tok != json.Delim('{') {
		return map[string]any{}
	}
	var entries []any
	indexByKey := map[string]int{}
	for dec.More() {
		kTok, err := dec.Token()
		if err != nil {
			return map[string]any{}
		}
		key, ok := kTok.(string)
		if !ok {
			return map[string]any{}
		}
		var val any
		if err := dec.Decode(&val); err != nil {
			return map[string]any{}
		}
		if idx, exists := indexByKey[key]; exists {
			entries[idx] = val
		} else {
			indexByKey[key] = len(entries)
			entries = append(entries, val)
		}
	}
	endTok, err := dec.Token()
	if err != nil || endTok != json.Delim('}') {
		return map[string]any{}
	}
	if _, err := dec.Token(); err != io.EOF {
		return map[string]any{}
	}
	for _, val := range entries {
		if m, ok := val.(map[string]any); ok {
			return m
		}
	}
	return map[string]any{}
}

func grokPlan(home string) string {
	cached := ReadJSON(filepath.Join(home, "settings_cache.json"))
	var payload map[string]any
	if json.Unmarshal([]byte(Str(cached["payload"])), &payload) != nil {
		return ""
	}
	return Str(Obj(payload["settings"])["subscription_tier_display"])
}

func grokAmount(v any) (float64, bool) {
	if m, ok := v.(map[string]any); ok {
		v = m["val"]
		if v == nil {
			v = 0.0
		}
	}
	return strictFloat(v)
}

func grokCreditsLimit(data map[string]any, unified bool) (map[string]any, bool, error) {
	cfg, ok := data["config"].(map[string]any)
	if !ok {
		return nil, false, fmt.Errorf("missing config")
	}
	period, ok := cfg["currentPeriod"].(map[string]any)
	if !ok {
		return nil, false, fmt.Errorf("missing currentPeriod")
	}
	ends, ok := grokParseTime(period["end"])
	if !ok {
		return nil, false, fmt.Errorf("invalid period end")
	}
	used, hasUsed := cfg["creditUsagePercent"]
	if !hasUsed || used == nil {
		if unified && cfg["isUnifiedBillingUser"] == true {
			return nil, true, nil
		}
		if !ends.After(time.Now()) {
			return nil, false, fmt.Errorf("ended period without percentage")
		}
		used = 0.0
	}
	amt, ok := grokAmount(used)
	if !ok {
		return nil, false, fmt.Errorf("not a number")
	}
	label := "Monthly"
	if strings.Contains(Str(period["type"]), "WEEK") {
		label = "Weekly"
	}
	return map[string]any{
		"label":    label,
		"percent":  math.Max(0.0, math.Min(1.0, amt/100.0)),
		"resetsAt": FormatISOUTC(ends),
	}, false, nil
}

func grokMonthlyLimit(data map[string]any) (map[string]any, error) {
	cfg, ok := data["config"].(map[string]any)
	if !ok {
		return nil, fmt.Errorf("missing config")
	}
	quota, qOK := grokAmount(cfg["monthlyLimit"])
	if !qOK || quota <= 0 {
		return nil, fmt.Errorf("no monthly quota")
	}
	used, uOK := grokAmount(cfg["used"])
	if !uOK {
		return nil, fmt.Errorf("missing used")
	}
	ends, eOK := grokParseTime(cfg["billingPeriodEnd"])
	if !eOK {
		return nil, fmt.Errorf("missing billingPeriodEnd")
	}
	return map[string]any{
		"label":    "Monthly",
		"percent":  math.Max(0.0, math.Min(1.0, used/quota)),
		"resetsAt": FormatISOUTC(ends),
	}, nil
}

func grokCollectLimits(home, key string, force bool) map[string]any {
	res := map[string]any{
		"limits":          []map[string]any{},
		"usageStatusText": "",
		"authHelpText":    grokAuthHelp,
		"live":            false,
		"fetchedAtMs":     int64(0),
	}
	entry := grokLogin(home)
	token := Str(entry["key"])
	if token == "" {
		res["usageStatusText"] = "Waiting for auth"
		return res
	}
	cache, _ := NewLimitsCache("grok", "limits", key)
	fallback := []map[string]any{}
	if cache != nil {
		fb, fa := cache.Kept()
		fallback = fb
		res["fetchedAtMs"] = fa
	}
	if exp, ok := grokParseTime(entry["expires_at"]); ok && !exp.After(time.Now()) {
		res["limits"] = fallback
		if isTruthy(entry["refresh_token"]) && time.Since(exp).Seconds() < grokRefreshLifeSec {
			extra := "."
			if len(fallback) > 0 {
				extra = " — showing the last known limits."
			}
			res["usageStatusText"] = "Limits paused"
			res["authHelpText"] = "Grok's access token has lapsed" + extra + " Start Grok to refresh it; signing in again is not needed."
		} else {
			res["usageStatusText"] = "Sign-in expired"
			res["authHelpText"] = "Grok's saved sign-in expired. Start Grok to refresh it."
		}
		return res
	}
	if cache != nil && cache.Fresh(force, ProbeMinIntervalSeconds, false) {
		res["limits"] = fallback
		res["live"] = true
		res["authHelpText"] = ""
		return res
	}

	headers := map[string]string{"Authorization": "Bearer " + token, "Accept": "application/json"}
	var limits []map[string]any
	rawCreds, err := OpenJSON("GET", grokCreditsURL, headers, nil, 8*time.Second, HTTPBodyLimit)
	if err == nil {
		credits, _ := rawCreds.(map[string]any)
		weekly, isUnifiedEmpty, lErr := grokCreditsLimit(credits, true)
		if lErr != nil {
			err = lErr
		} else if isUnifiedEmpty {
			rawM, mErr := OpenJSON("GET", grokMonthlyURL, headers, nil, 8*time.Second, HTTPBodyLimit)
			if mErr != nil {
				err = mErr
			} else {
				monthly, _ := rawM.(map[string]any)
				q, qOK := grokAmount(Obj(monthly["config"])["monthlyLimit"])
				if qOK && q <= 0 {
					w, _, wErr := grokCreditsLimit(credits, false)
					if wErr != nil {
						err = wErr
					} else {
						limits = []map[string]any{w}
					}
				} else {
					mLim, mlErr := grokMonthlyLimit(monthly)
					if mlErr != nil {
						err = mlErr
					} else {
						limits = []map[string]any{mLim}
					}
				}
			}
		} else {
			limits = []map[string]any{weekly}
			if Obj(credits["config"])["isUnifiedBillingUser"] == true && weekly["label"] == "Weekly" {
				if rawM, mErr := OpenJSON("GET", grokMonthlyURL, headers, nil, 8*time.Second, HTTPBodyLimit); mErr == nil {
					if mLim, mlErr := grokMonthlyLimit(Obj(rawM)); mlErr == nil {
						limits = append(limits, mLim)
					}
				}
			}
		}
	}

	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				res["usageStatusText"] = "Sign-in expired"
				res["authHelpText"] = "xAI refused Grok's saved sign-in. Start Grok, or run `grok login`, to sign in again."
			} else if he.Status != 0 {
				res["authHelpText"] = fmt.Sprintf("Grok's usage endpoint returned status %d. Local Grok stats are still shown.", he.Status)
			} else if he.Transport {
				res["retryAdvised"] = true
				res["authHelpText"] = "Couldn't reach Grok's usage endpoint. Retrying shortly. Local Grok stats are still shown."
			} else {
				res["authHelpText"] = "Grok's usage endpoint answered without a usable limit. Local Grok stats are still shown."
			}
		} else {
			res["authHelpText"] = "Grok's usage endpoint answered without a usable limit. Local Grok stats are still shown."
		}
	}

	if len(limits) > 0 {
		res["limits"] = limits
		res["live"] = true
		res["authHelpText"] = ""
		if cache != nil {
			res["fetchedAtMs"] = cache.Save(limits, false, nil)
		} else {
			res["fetchedAtMs"] = NowMs()
		}
	} else {
		res["limits"] = fallback
		if Str(res["usageStatusText"]) == "" && len(fallback) == 0 {
			res["usageStatusText"] = "Grok limits unavailable"
		}
	}
	return res
}

func grokCacheKey(home, fallback string) string {
	user := Str(grokLogin(home)["user_id"])
	clean := claudeKeyClean.ReplaceAllString(user, "")
	if clean != "" {
		return clean
	}
	return fallback
}

func collectGrok(opts CollectOptions) map[string]any {
	registered := RegisteredAccounts("grok")
	var accounts []map[string]any
	var current map[string]any
	for _, acc := range registered {
		h := Str(acc["home"])
		if h == "" {
			h = filepath.Join(homeDir(), ".grok")
		}
		lim := grokCollectLimits(h, grokCacheKey(h, Str(acc["id"])), opts.Force)
		email := Str(grokLogin(h)["email"])
		var extra map[string]any
		if email != "" {
			extra = map[string]any{"email": email}
		}
		entry := AccountEntry(acc, lim, grokPlan(h), extra)
		accounts = append(accounts, entry)
		if entry["active"] == true && current == nil {
			current = entry
		}
	}

	var tier, accountName string
	var limits map[string]any
	var stale bool
	var fetchedAt int64
	if current != nil {
		tier = Str(current["plan"])
		accountName = Str(current["email"])
		limits = current
		stale, _ = current["stale"].(bool)
		fetchedAt = Stamp(current["fetchedAt"])
	} else {
		h := grokDefaultHome()
		tier = grokPlan(h)
		accountName = Str(grokLogin(h)["email"])
		limits = grokCollectLimits(h, grokCacheKey(h, "main"), opts.Force)
		live, _ := limits["live"].(bool)
		stale = !live && len(sliceOfMaps(limits["limits"])) > 0
		fetchedAt = Stamp(limits["fetchedAtMs"])
	}

	statsHome := grokDefaultHome()
	if len(accounts) > 0 {
		statsHome = filepath.Join(homeDir(), ".grok")
	}
	stats, _ := CachedScan("grok", []string{statsHome}, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		var out map[string]any
		opts.Snapshot.withScanSlot(func() {
			out = grokLocalStats(statsHome)
		})
		return out, true
	}, nil)

	inUse := len(accounts) > 0 || len(grokLogin(statsHome)) > 0 || Number(stats["totalSessions"]) > 0
	_, statsHomeErr := os.Stat(statsHome)
	limList := sliceOfMaps(limits["limits"])
	if !inUse && statsHomeErr != nil && len(limList) == 0 {
		limits = map[string]any{"limits": []map[string]any{}, "usageStatusText": "", "authHelpText": ""}
		limList = []map[string]any{}
		stale, fetchedAt = false, 0
	}

	rec := BaseRecord("grok", "Grok", map[string]any{
		"ready":           inUse,
		"tierLabel":       tier,
		"usageStatusText": Str(limits["usageStatusText"]),
		"authHelpText":    Str(limits["authHelpText"]),
		"limits":          limList,
		"limitsStale":     stale,
		"limitsFetchedAt": fetchedAt,
	})
	if accountName != "" && inUse {
		rec["accountName"] = accountName
	}
	if limits["retryAdvised"] == true {
		rec["retryAdvised"] = true
	}
	for k, v := range stats {
		rec[k] = v
	}
	if len(accounts) > 0 {
		rec["accountSwitch"] = registered[0]["switch"]
		rec["accounts"] = accounts
	}
	return rec
}
