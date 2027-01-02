package usage

import (
	"cmp"
	"fmt"
	"math"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"

	"omarchy-agents/accounts"
)

const (
	claudeAuthHelp             = "Run `claude auth login` to restore authoritative usage."
	claudeUsageEndpoint        = "https://api.anthropic.com/api/oauth/usage"
	claudeCurrentEnoughSeconds = 900.0
)

var claudeLocalCommands = map[string]bool{
	"add-dir": true, "advisor": true, "agents": true, "allowed-tools": true, "android": true,
	"app": true, "artifacts": true, "autocompact": true, "autofix-pr": true, "auto-mode-setup": true,
	"background": true, "bashes": true, "bg": true, "branch": true, "break-reminder": true,
	"breaks": true, "brief": true, "btw": true, "bug": true, "cd": true, "checkpoint": true,
	"clear": true, "cloud-plugins": true, "color": true, "compact": true, "config": true,
	"context": true, "copy": true, "cost": true, "daemon": true, "design-consent": true,
	"design-login": true, "design-revoke": true, "desktop": true, "diff": true, "downtime": true,
	"effort": true, "exit": true, "export": true, "extra-usage": true, "fast": true,
	"feedback": true, "focus": true, "fork": true, "goal": true, "heapdump": true, "help": true,
	"hooks": true, "ide": true, "import": true, "install": true, "install-github-app": true,
	"install-slack-app": true, "ios": true, "list-agents": true, "login": true, "logout": true,
	"loops": true, "marketplace": true, "mcp": true, "memory": true, "memory-pause": true,
	"mobile": true, "model": true, "name": true, "new": true, "output-style": true, "passes": true,
	"pause-memory": true, "peers": true, "permissions": true, "plan": true, "plugin": true,
	"plugins": true, "powerup": true, "privacy-settings": true, "pro-trial-expired": true,
	"quit": true, "radio": true, "rate-limit-options": true, "rc": true, "recap": true,
	"reload-plugins": true, "reload-skills": true, "remote": true, "remote-control": true,
	"remote-env": true, "rename": true, "reset": true, "restart": true, "resume": true,
	"rewind": true, "scroll-speed": true, "session": true, "settings": true, "setup-bedrock": true,
	"setup-vertex": true, "skill-doctor": true, "skills": true, "stats": true, "status": true,
	"stickers": true, "stop": true, "subtask": true, "tasks": true, "teleport": true,
	"terminal-setup": true, "theme": true, "toggle-memory": true, "tp": true, "tui": true,
	"ultraplan": true, "ultrareview": true, "undo": true, "update": true, "upgrade": true,
	"usage": true, "usage-credits": true, "version": true, "voice": true, "web-setup": true,
	"wellbeing": true, "workflow-launch-exec": true, "workflows": true,
}

var claudeKeyClean = regexp.MustCompile(`[^A-Za-z0-9_-]`)

func claudeHistoryPrompt(display any) bool {
	text := strings.TrimSpace(Str(display))
	if !strings.HasPrefix(text, "/") {
		return true
	}
	if len(text) <= 1 {
		return true
	}
	fields := strings.Fields(text[1:])
	if len(fields) == 0 {
		return true
	}
	return !claudeLocalCommands[strings.ToLower(fields[0])]
}

func claudeHasTranscripts(projects string) bool {
	found := false
	_ = walkDirFollowRoot(projects, func(p string, d os.DirEntry, err error) error {
		if err == nil && !d.IsDir() && strings.HasSuffix(d.Name(), ".jsonl") {
			found = true
			return filepath.SkipAll
		}
		return nil
	})
	return found
}

func claudeTodayPromptsFromHistory(claudeDir, baseURL string) (int64, int64) {
	if ClaudeCodeOwner("", false, baseURL) != "claude" {
		return 0, 0
	}
	data, err := os.ReadFile(filepath.Join(claudeDir, "history.jsonl"))
	if err != nil {
		return 0, 0
	}
	now := time.Now()
	startOfDay := time.Date(now.Year(), now.Month(), now.Day(), 0, 0, 0, 0, now.Location()).UnixMilli()
	lines := strings.Split(string(data), "\n")
	var prompts int64
	sessions := map[string]struct{}{}
	for i := len(lines) - 1; i >= 0; i-- {
		line := strings.TrimSpace(lines[i])
		if line == "" {
			continue
		}
		entry := parseJSONMap([]byte(line))
		if entry == nil {
			continue
		}
		if Number(entry["timestamp"]) < startOfDay {
			break
		}
		if !claudeHistoryPrompt(entry["display"]) {
			continue
		}
		prompts++
		if sid := Str(entry["sessionId"]); sid != "" {
			sessions[sid] = struct{}{}
		}
	}
	return prompts, int64(len(sessions))
}

func claudeStatsCacheFallback(claudeDir, baseURL string) map[string]any {
	data := ReadJSON(filepath.Join(claudeDir, "stats-cache.json"))
	if len(data) == 0 {
		return nil
	}
	entries := func(key string) []map[string]any {
		return sliceOfMaps(data[key])
	}
	tokensByDay := map[string]map[string]int64{}
	for _, entry := range entries("dailyModelTokens") {
		d, ok := entry["date"].(string)
		if !ok || d == "" {
			continue
		}
		if _, exists := tokensByDay[d]; exists {
			continue
		}
		m := map[string]int64{}
		for model, rawTok := range Obj(entry["tokensByModel"]) {
			if n := Number(rawTok); n > 0 && ClaudeCodeOwner(model, true, baseURL) == "claude" {
				m[model] = n
			}
		}
		tokensByDay[d] = m
	}
	todayTokens := tokensByDay[Today()]
	if todayTokens == nil {
		todayTokens = map[string]int64{}
	}
	var todayTotal int64
	for _, v := range todayTokens {
		todayTotal += v
	}
	dates := RecentDates()
	recentDays := make([]map[string]any, len(dates))
	for i, d := range dates {
		var sum int64
		for _, v := range tokensByDay[d] {
			sum += v
		}
		recentDays[i] = map[string]any{"date": d, "messageCount": sum}
	}
	modelUsage := map[string]map[string]int64{}
	for model, rawBucket := range Obj(data["modelUsage"]) {
		bm, ok := rawBucket.(map[string]any)
		if !ok || ClaudeCodeOwner(model, true, baseURL) != "claude" {
			continue
		}
		b := EmptyBucket()
		for field := range b {
			b[field] = Number(bm[field])
		}
		modelUsage[model] = b
	}
	promptsHere := ClaudeCodeOwner("", false, baseURL) == "claude"
	activeSet := map[string]struct{}{}
	if promptsHere {
		for _, dayEntry := range entries("dailyActivity") {
			if Number(dayEntry["messageCount"]) > 0 && Str(dayEntry["date"]) != "" {
				activeSet[Str(dayEntry["date"])] = struct{}{}
			}
		}
	}
	activeDates := make([]string, 0, len(activeSet))
	for d := range activeSet {
		activeDates = append(activeDates, d)
	}
	sort.Strings(activeDates)
	todayPrompts, todaySessions := claudeTodayPromptsFromHistory(claudeDir, baseURL)
	var totalPrompts, totalSessions int64
	if promptsHere {
		totalPrompts = Number(data["totalMessages"])
		totalSessions = Number(data["totalSessions"])
	}
	return map[string]any{
		"todayPrompts":       todayPrompts,
		"todaySessions":      todaySessions,
		"todayTotalTokens":   todayTotal,
		"todayTokensByModel": todayTokens,
		"recentDays":         recentDays,
		"modelUsage":         modelUsage,
		"totalPrompts":       totalPrompts,
		"totalSessions":      totalSessions,
		"activeDays":         int64(len(activeDates)),
		"activeDates":        activeDates,
	}
}

func claudeProfilePath(home string) string {
	legacy := filepath.Join(home, ".config.json")
	if _, err := os.Stat(legacy); err == nil {
		return legacy
	}
	configured := os.Getenv("CLAUDE_CONFIG_DIR")
	defaultHome := ExpandAbs("~/.claude")
	if home == defaultHome && !(configured != "" && ExpandAbs(configured) == home) {
		return filepath.Join(homeDir(), ".claude.json")
	}
	return filepath.Join(home, ".claude.json")
}

func claudeOAuthLogin(claudeDir string) map[string]any {
	return Obj(ReadJSON(filepath.Join(claudeDir, ".credentials.json"))["claudeAiOauth"])
}

func claudeNormalizeUtil(v any) float64 {
	if v == nil {
		return -1
	}
	s := strings.TrimSpace(strings.ReplaceAll(Str(v), "%", ""))
	if s == "" {
		return -1
	}
	f, err := strconv.ParseFloat(s, 64)
	if err != nil || math.IsNaN(f) || math.IsInf(f, 0) || f < 0 {
		return -1
	}
	if f/100.0 > 1.0 {
		return 1.0
	}
	return f / 100.0
}

func claudeNormalizeResetAt(v any) string {
	if v == nil {
		return ""
	}
	raw := strings.TrimSpace(Str(v))
	if raw == "" {
		return ""
	}
	if asciiDigitsRe.MatchString(raw) {
		if ts, err := strconv.ParseInt(raw, 10, 64); err == nil {
			if ts < 1_000_000_000_000 {
				ts *= 1000
			}
			return FormatISOUTC(time.UnixMilli(ts))
		}
	}
	if t, ok := parseISO(raw); ok {
		return t.Format(time.RFC3339Nano)
	}
	return raw
}

func claudeScopedWindow(kind string) string {
	text := strings.ToLower(kind)
	if strings.Contains(text, "month") {
		return "Monthly"
	}
	if strings.Contains(text, "week") || strings.Contains(text, "day") {
		return "Weekly"
	}
	if strings.Contains(text, "hour") || strings.Contains(text, "session") {
		return "Session"
	}
	return ""
}

func claudeScopedLimits(payload map[string]any) []map[string]any {
	entries := sliceOfMaps(payload["limits"])
	if len(entries) == 0 {
		return nil
	}
	var out []map[string]any
	seen := map[[2]string]bool{}
	for _, entry := range entries {
		model, ok := Obj(entry["scope"])["model"].(map[string]any)
		if !ok {
			continue
		}
		name := strings.TrimSpace(Str(model["display_name"]))
		if name == "" {
			name = strings.TrimSpace(Str(model["id"]))
		}
		kind := strings.TrimSpace(Str(entry["kind"]))
		if name == "" || seen[[2]string{name, kind}] {
			continue
		}
		pct := claudeNormalizeUtil(entry["percent"])
		if pct < 0 {
			continue
		}
		seen[[2]string{name, kind}] = true
		win := claudeScopedWindow(kind)
		title := name
		if win != "" {
			title = name + " " + win
		}
		out = append(out, map[string]any{
			"label":    title,
			"title":    title,
			"percent":  pct,
			"resetsAt": claudeNormalizeResetAt(entry["resets_at"]),
		})
	}
	return out
}

func claudeProbeLimits(accessToken string) (limits []map[string]any, ok bool, rateLimited, refused, transport bool, helpText string) {
	raw, err := OpenJSON("GET", claudeUsageEndpoint, map[string]string{
		"Authorization":  "Bearer " + accessToken,
		"anthropic-beta": "oauth-2025-04-20",
		"Accept":         "application/json",
	}, nil, 10*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, isHTTP := err.(*HTTPError); isHTTP && he.Status == 429 {
			suffix := ""
			if he.Headers != nil {
				if retryAfter := he.Headers.Get("retry-after"); retryAfter != "" {
					suffix = fmt.Sprintf(" (retry after %ss)", retryAfter)
				}
			}
			return nil, false, true, false, false, "Anthropic's usage endpoint is rate limiting checks right now" + suffix + ". Local Claude Code stats are still shown."
		}
		refused, transport, detail := classifyHTTPError(
			err,
			"Anthropic refused Claude Code's sign-in. Start Claude Code, or run `claude auth login`, to sign in again.",
			"Anthropic's usage endpoint returned status %d. Local Claude Code stats are still shown.",
			"Couldn't reach Anthropic's usage endpoint. Retrying shortly. Local Claude Code stats are still shown.",
			"Anthropic's usage endpoint returned an invalid answer. Local Claude Code stats are still shown.",
		)
		return nil, false, false, refused, transport, detail
	}
	payload := Obj(raw)
	if session, ok := payload["five_hour"].(map[string]any); ok {
		if pct := claudeNormalizeUtil(session["utilization"]); pct >= 0 {
			limits = append(limits, map[string]any{
				"label":    "Session (5-hour)",
				"percent":  pct,
				"resetsAt": claudeNormalizeResetAt(session["resets_at"]),
			})
		}
	}
	if weekly, ok := payload["seven_day"].(map[string]any); ok {
		if pct := claudeNormalizeUtil(weekly["utilization"]); pct >= 0 {
			limits = append(limits, map[string]any{
				"label":    "Weekly (7-day)",
				"percent":  pct,
				"resetsAt": claudeNormalizeResetAt(weekly["resets_at"]),
			})
		}
	}
	limits = append(limits, claudeScopedLimits(payload)...)
	if len(limits) == 0 {
		return nil, false, false, false, false, "Anthropic's usage endpoint returned no limits. Local Claude Code stats are still shown."
	}
	return limits, true, false, false, false, ""
}

// claudeLoginLimits keeps a cache for each subscription, so one never stands in
// for another's allowance. Until Anthropic has said whose a login is, its token
// keeps its own, which the subscription's takes over from while it's newer.
func claudeLoginLimits(login map[string]any, profile accounts.ClaudeProfile, force bool) map[string]any {
	cacheName, previousName := "claude-limits-signed-out.json", ""
	if key := accounts.ClaudeTokenKey(login); key != "" {
		cacheName = "claude-limits-token-" + key + ".json"
	}
	if id := claudeKeyClean.ReplaceAllString(profile.AccountID, ""); id != "" {
		cacheName, previousName = "claude-limits-oauth-"+id+".json", cacheName
	}
	return claudeCollectLimits(login, force, cacheName, previousName)
}

func claudeCollectLimits(login map[string]any, force bool, cacheName, previousName string) map[string]any {
	accessToken := Str(login["accessToken"])
	expiresAtMs, refreshExpiresAtMs := Number(login["expiresAt"]), Number(login["refreshTokenExpiresAt"])
	res := map[string]any{
		"limits":          []map[string]any{},
		"usageStatusText": "",
		"authHelpText":    claudeAuthHelp,
		"live":            false,
		"fetchedAtMs":     int64(0),
	}
	root, err := CacheRoot()
	var cache, kept *LimitsCache
	var fallback []map[string]any
	if err == nil {
		cache = LimitsCacheAt(filepath.Join(root, cacheName))
		kept = cache
		if previousName != "" {
			previous := LimitsCacheAt(filepath.Join(root, previousName))
			if len(previous.Limits) > 0 && (len(cache.Limits) == 0 || previous.FetchedAt > cache.FetchedAt) {
				kept = previous
			}
		}
		fb, fa := kept.Kept()
		fallback = fb
		res["fetchedAtMs"] = fa
	} else {
		fallback = []map[string]any{}
	}

	if accessToken == "" {
		res["limits"] = fallback
		res["usageStatusText"] = "Waiting for auth"
		return res
	}
	nowMs := float64(time.Now().UnixNano()) / 1e6
	if expiresAtMs > 0 && float64(expiresAtMs) <= nowMs {
		res["limits"] = fallback
		extra := "."
		if len(fallback) > 0 {
			extra = " — showing the last known limits."
		}
		if float64(refreshExpiresAtMs) > nowMs {
			res["usageStatusText"] = "Limits paused"
			res["authHelpText"] = "Claude Code's access token has lapsed" + extra + " Start Claude Code to refresh it; signing in again is not needed."
			return res
		}
		res["usageStatusText"] = "Sign-in expired"
		res["authHelpText"] = "Claude Code's saved sign-in expired" + extra + " Start Claude Code, or run `claude auth login`, to refresh it."
		return res
	}
	if kept != nil && kept.Fresh(force, ProbeMinIntervalSeconds, false) {
		res["limits"] = fallback
		res["live"] = true
		res["authHelpText"] = ""
		return res
	}
	limits, ok, rateLimited, refused, transport, helpText := claudeProbeLimits(accessToken)
	if ok {
		res["limits"] = limits
		res["live"] = true
		res["authHelpText"] = ""
		if cache != nil {
			res["fetchedAtMs"] = cache.Save(limits, false, nil)
		} else {
			res["fetchedAtMs"] = NowMs()
		}
		return res
	}
	if transport {
		res["retryAdvised"] = true
	}
	if len(fallback) > 0 {
		res["limits"] = fallback
		res["authHelpText"] = helpText
		res["live"] = rateLimited && kept != nil && kept.YoungerThan(claudeCurrentEnoughSeconds)
	} else {
		res["usageStatusText"] = "Claude limits unavailable"
		res["authHelpText"] = helpText
	}
	if refused {
		res["usageStatusText"] = "Sign-in expired"
	}
	return res
}

func collectClaude(opts CollectOptions) (map[string]any, error) {
	claudeDir := ClaudeCodeDir()
	cacheSecs := ScanReuseSeconds
	if opts.CacheSeconds != nil {
		cacheSecs = *opts.CacheSeconds
	}
	var scanAge float64
	if opts.Force {
		scanAge = 0
	} else if opts.LimitsOnly {
		scanAge = LimitsOnlyReuseSeconds
	} else {
		scanAge = cacheSecs
	}

	sources := append([]string{filepath.Join(claudeDir, "projects"), claudeDir}, PiSessionRoots()...)
	sources = append(sources, OpenCodeDB())
	stats, _ := CachedScan("claude", sources, scanAge, func() (map[string]any, bool) {
		baseURL := ClaudeCodeBaseURL(claudeDir)
		projects := filepath.Join(claudeDir, "projects")
		st := NewStats()
		rows, transcriptsComplete := ClaudeCodeUsage(opts.Snapshot, "claude", projects, baseURL, true, opts.Force)
		for _, r := range rows {
			st.AddRow(r, r.Model)
		}
		accept := func(provider, model string, entry map[string]any) bool { return provider == "anthropic" }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		complete := transcriptsComplete && piOK && dbOK

		addShared := func(target *Stats) {
			for _, r := range piRows {
				m := r.Model
				if m == "" {
					m = "claude"
				}
				target.AddRow(r, m)
			}
			for _, r := range dbRows {
				m := lastPathSegment(r.Model, "claude")
				target.AddRow(r, m)
			}
		}

		if st.TotalPrompts > 0 || len(st.ModelUsage) > 0 || claudeHasTranscripts(projects) {
			addShared(st)
			return st.Snapshot(), complete
		}
		local := claudeStatsCacheFallback(claudeDir, baseURL)
		if local == nil {
			local = st.Snapshot()
			tp, ts := claudeTodayPromptsFromHistory(claudeDir, baseURL)
			if tp > 0 || ts > 0 {
				local["todayPrompts"] = tp
				local["todaySessions"] = ts
			}
		}
		extra := NewStats()
		addShared(extra)
		if extra.TotalPrompts > 0 {
			local = MergeStats(local, extra.Snapshot())
		}
		return local, complete
	}, ClaudeCodeScanMatch(claudeDir))

	var registered, logins []map[string]any
	if err := WithAccountsLock("claude", func() {
		registered = RegisteredAccounts("claude")
		for _, acc := range registered {
			h := ExpandAbs(cmp.Or(Str(acc["login"]), Str(acc["home"]), "~/.claude"))
			logins = append(logins, claudeOAuthLogin(h))
		}
	}); err != nil {
		return nil, fmt.Errorf("failed to lock claude accounts: %w", err)
	}

	entries, current := collectAccounts(registered, func(i int, acc map[string]any) map[string]any {
		profile := accounts.ClaudeOAuthProfile(logins[i], opts.Force)
		limits := claudeLoginLimits(logins[i], profile, opts.Force)
		return AccountEntry(acc, limits, accounts.ClaudePlan(logins[i], profile), map[string]any{"email": profile.Email})
	})

	var plan, accountName string
	var limits map[string]any
	var stale bool
	var fetchedAt int64

	if current != nil {
		plan = Str(current["plan"])
		accountName = Str(current["email"])
		limits = map[string]any{
			"limits":          current["limits"],
			"usageStatusText": current["usageStatusText"],
			"authHelpText":    current["authHelpText"],
			"retryAdvised":    current["retryAdvised"],
		}
		stale, _ = current["stale"].(bool)
		fetchedAt = Stamp(current["fetchedAt"])
	} else {
		login := claudeOAuthLogin(claudeDir)
		profile := accounts.ClaudeOAuthProfile(login, opts.Force)
		plan = accounts.ClaudePlan(login, profile)
		limits = claudeLoginLimits(login, profile, opts.Force)
		live, _ := limits["live"].(bool)
		limList := sliceOfMaps(limits["limits"])
		stale = !live && len(limList) > 0
		fetchedAt = Stamp(limits["fetchedAtMs"])
		_, dirErr := os.Stat(claudeDir)
		_, profErr := os.Stat(claudeProfilePath(claudeDir))
		inUse := dirErr == nil || profErr == nil ||
			Number(stats["totalPrompts"]) > 0 ||
			hasModelUsage(stats) ||
			Number(stats["todayPrompts"]) > 0 ||
			len(limList) > 0
		if inUse {
			accountName = profile.Email
		} else {
			limits = map[string]any{"limits": []map[string]any{}, "usageStatusText": "", "authHelpText": ""}
			stale, fetchedAt = false, 0
		}
	}

	limList := sliceOfMaps(limits["limits"])
	if limList == nil {
		limList = []map[string]any{}
	}
	rec := BaseRecord("claude", "Claude", map[string]any{
		"ready":           Number(stats["totalPrompts"]) > 0 || hasModelUsage(stats) || len(limList) > 0,
		"hasLocalStats":   true,
		"tierLabel":       plan,
		"usageStatusText": Str(limits["usageStatusText"]),
		"authHelpText":    Str(limits["authHelpText"]),
		"limits":          limList,
		"limitsStale":     stale,
		"limitsFetchedAt": fetchedAt,
	})
	if accountName != "" {
		rec["accountName"] = accountName
	}
	if limits["retryAdvised"] == true {
		rec["retryAdvised"] = true
	}
	if len(entries) > 0 {
		rec["accountSwitch"] = registered[0]["switch"]
		rec["accounts"] = entries
	}
	mergeInto(rec, stats)
	return rec, nil
}

func lastPathSegment(raw, fallback string) string {
	s := strings.TrimRight(raw, "/")
	if idx := strings.LastIndex(s, "/"); idx >= 0 {
		s = s[idx+1:]
	}
	if s == "" {
		return fallback
	}
	return s
}
