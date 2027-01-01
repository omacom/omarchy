package usage

import (
	"bufio"
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"io"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"time"
)

const (
	copilotAuthHelp     = "Run `gh auth login`, or set COPILOT_QUOTA_TOKEN, to show Copilot's monthly allowance."
	copilotUltraSeconds = 1_000_000_000.0
)

var copilotQuotaURL = "https://api.github.com/copilot_internal/user"

var copilotPlanLabels = map[string]string{
	"individual":     "Pro",
	"individual_pro": "Pro+",
	"business":       "Business",
	"enterprise":     "Enterprise",
	"free":           "Free",
	"max":            "Max",
}

func copilotPositiveFloat(v any) float64 {
	f, ok := strictFloat(v)
	if !ok || f <= 0 || f >= NumberCeiling {
		return 0
	}
	return f
}

func copilotCreditsFromNano(v any) float64 {
	return copilotPositiveFloat(v) / copilotUltraSeconds
}

func copilotTokenSplit(prompt, output, cacheRead, cacheWrite any) [4]int64 {
	cr := TokenCount(cacheRead)
	cw := TokenCount(cacheWrite)
	in := TokenCount(prompt) - cr - cw
	if in < 0 {
		in = 0
	}
	return [4]int64{in, TokenCount(output), cr, cw}
}

func copilotParseEventTime(v any) (time.Time, bool) {
	if v == nil {
		return time.Time{}, false
	}
	if _, isBool := v.(bool); isBool {
		return time.Time{}, false
	}
	if s, ok := v.(string); ok {
		s = strings.TrimSpace(s)
		if s == "" {
			return time.Time{}, false
		}
		if asciiDigitsRe.MatchString(s) {
			if n, err := strconv.ParseInt(s, 10, 64); err == nil {
				v = n
			}
		}
	}
	switch x := v.(type) {
	case int:
		v = float64(x)
	case int64:
		v = float64(x)
	}
	var parsed time.Time
	if f, ok := v.(float64); ok {
		if Number(f) <= 0 {
			return time.Time{}, false
		}
		secs := f
		if secs > 10_000_000_000 {
			secs = secs / 1000.0
		}
		sec := int64(math.Floor(secs))
		nsec := int64((secs - float64(sec)) * 1e9)
		parsed = time.Unix(sec, nsec).UTC()
	} else {
		s := strings.TrimSpace(Str(v))
		t, ok := parseISO(s)
		if !ok {
			return time.Time{}, false
		}
		// If input had no tz, treat as UTC matching copilot's parse_event_time.
		if !strings.ContainsAny(s[min(len(s), 10):], "Zz+-") {
			if tUTC, err := time.Parse("2006-01-02T15:04:05.999999999", s); err == nil {
				t = tUTC.UTC()
			} else if tUTC, err := time.Parse("2006-01-02 15:04:05.999999999", s); err == nil {
				t = tUTC.UTC()
			} else if tUTC, err := time.Parse("2006-01-02", s); err == nil {
				t = tUTC.UTC()
			}
		}
		parsed = t
	}
	if parsed.Year() < 2000 || parsed.Year() > 2100 {
		return time.Time{}, false
	}
	return parsed.Local(), true
}

func copilotUTCMonthKey(v any) string {
	t, ok := copilotParseEventTime(v)
	if !ok {
		return ""
	}
	return t.UTC().Format("2006-01")
}

func copilotBlankStats() map[string]any {
	s := EmptyStats()
	s["monthCredits"] = 0.0
	return s
}

func copilotScanStore(dbPath string) (map[string]any, int, bool) {
	tables, err := sqliteTables(dbPath)
	if err != nil {
		return nil, 0, false
	}
	if !tables["assistant_usage_events"] {
		return nil, 0, true
	}
	cols, err := sqliteTableColumns(dbPath, "assistant_usage_events")
	if err != nil {
		return copilotBlankStats(), 0, true
	}
	knowsInitiator := cols["initiator"]
	knowsBilling := cols["copilot_usage_model"]
	var extra strings.Builder
	for _, name := range []string{"initiator", "agent_id", "copilot_usage_model"} {
		if cols[name] {
			extra.WriteString(", " + name)
		}
	}
	q := "SELECT session_id, model, created_at, total_nano_aiu, input_tokens, output_tokens, cache_read_tokens, cache_write_tokens" + extra.String() + " FROM assistant_usage_events;"
	st := NewStats()
	curMonth := time.Now().UTC().Format("2006-01")
	monthCredits := 0.0
	rowsSeen := 0
	err = sqliteQueryEach(dbPath, q, sqliteDefaultTimeout, func(r map[string]any) error {
		sid := strings.TrimSpace(Str(r["session_id"]))
		day, ok := LocalDay(r["created_at"])
		if !ok {
			return nil
		}
		rowsSeen++
		if knowsBilling && r["copilot_usage_model"] == nil && r["total_nano_aiu"] == nil {
			return nil
		}
		if sid == "" {
			sid = "unknown"
		}
		if knowsInitiator {
			typed := strings.TrimSpace(Str(r["initiator"])) == "user" && !(cols["agent_id"] && strings.TrimSpace(Str(r["agent_id"])) != "")
			var cnt int64
			if typed {
				cnt = 1
			}
			st.AddPrompts(day, sid, true, cnt)
		} else {
			st.AddPrompts(day, sid, true, 1)
		}
		if copilotUTCMonthKey(r["created_at"]) == curMonth {
			monthCredits += copilotCreditsFromNano(r["total_nano_aiu"])
		}
		model := strings.TrimSpace(Str(r["model"]))
		if model == "" {
			model = "copilot"
		}
		toks := copilotTokenSplit(r["input_tokens"], r["output_tokens"], r["cache_read_tokens"], r["cache_write_tokens"])
		st.Add(day, "", false, model, toks[0], toks[1], toks[2], toks[3], 0, 0)
		return nil
	})
	if err != nil {
		return copilotBlankStats(), 0, true
	}
	snap := st.Snapshot()
	snap["monthCredits"] = round6(monthCredits)
	snap["hasPromptStats"] = knowsInitiator
	return snap, rowsSeen, true
}

func copilotApportion(total int64, weights []int64) []int64 {
	var whole int64
	for _, w := range weights {
		whole += w
	}
	shares := make([]int64, len(weights))
	if whole <= 0 {
		return shares
	}
	var given, running int64
	for i, w := range weights {
		running += w
		share := total*running/whole - given
		shares[i] = share
		given += share
	}
	return shares
}

func copilotScanTranscripts(sessionRoot string) (map[string]any, bool) {
	if !dirExists(sessionRoot) {
		return copilotBlankStats(), true
	}
	entries, err := os.ReadDir(sessionRoot)
	if err != nil {
		return copilotBlankStats(), false
	}
	var dirs []string
	for _, e := range entries {
		if e.IsDir() {
			dirs = append(dirs, e.Name())
		}
	}
	sort.Strings(dirs)

	st := NewStats()
	curMonth := time.Now().UTC().Format("2006-01")
	monthCredits := 0.0
	complete := true

	type reply struct {
		model, day, month string
		output            int64
	}
	type modelTotals struct {
		toks    [4]int64
		credits float64
	}

	for _, name := range dirs {
		eventFile := filepath.Join(sessionRoot, name, "events.jsonl")
		if !fileExists(eventFile) {
			continue
		}
		var mtime float64
		if info, err := os.Stat(eventFile); err == nil {
			mtime = float64(info.ModTime().UnixNano()) / 1e9
		}
		f, err := os.Open(eventFile)
		if err != nil {
			complete = false
			continue
		}
		reported := map[string]modelTotals{}
		var replies []reply
		reader := bufio.NewReaderSize(f, 64*1024)
		for {
			raw, err := reader.ReadBytes('\n')
			if len(raw) == 0 && err == io.EOF {
				break
			}
			var entry map[string]any
			if !bytes.Contains(raw, []byte(`"user.message"`)) &&
				!bytes.Contains(raw, []byte(`"assistant.message"`)) &&
				!bytes.Contains(raw, []byte(`"session.shutdown"`)) {
				goto nextLine
			}
			if json.Unmarshal(raw, &entry) == nil && entry != nil {
				if data, ok := entry["data"].(map[string]any); ok {
					evType := Str(entry["type"])
					stamped := entry["timestamp"]
					parsed, pOK := copilotParseEventTime(stamped)
					if !pOK && stamped != nil {
						goto nextLine
					}
					if !pOK && mtime > 0 {
						parsed = time.Unix(int64(mtime), 0).Local()
						pOK = true
					}
					day := st.Today
					monthKey := ""
					if pOK {
						day = DateString(parsed)
						monthKey = parsed.UTC().Format("2006-01")
					}
					if evType == "user.message" && (strings.TrimSpace(Str(data["source"])) == "" || strings.TrimSpace(Str(data["source"])) == "user") {
						st.AddPrompts(day, name, true, 1)
					} else if evType == "assistant.message" {
						m := strings.TrimSpace(Str(data["model"]))
						if m == "" {
							m = "copilot"
						}
						replies = append(replies, reply{model: m, day: day, month: monthKey, output: TokenCount(data["outputTokens"])})
					} else if evType == "session.shutdown" {
						if metrics, ok := data["modelMetrics"].(map[string]any); ok {
							for rawModel, rawMetric := range metrics {
								me, ok := rawMetric.(map[string]any)
								if !ok {
									continue
								}
								m := strings.TrimSpace(rawModel)
								if m == "" {
									m = "copilot"
								}
								u := Obj(me["usage"])
								cur := modelTotals{
									toks:    copilotTokenSplit(u["inputTokens"], u["outputTokens"], u["cacheReadTokens"], u["cacheWriteTokens"]),
									credits: copilotCreditsFromNano(me["totalNanoAiu"]),
								}
								before := reported[m]
								var delta [4]int64
								for k := 0; k < 4; k++ {
									if cur.toks[k] > before.toks[k] {
										delta[k] = cur.toks[k] - before.toks[k]
									}
								}
								dCredits := math.Max(0, cur.credits-before.credits)
								// Spread across days
								type slotKey struct{ day, month string }
								var slotOrder []slotKey
								slots := map[slotKey][2]int64{}
								for _, rp := range replies {
									if rp.model == m {
										sk := slotKey{rp.day, rp.month}
										if _, exists := slots[sk]; !exists {
											slotOrder = append(slotOrder, sk)
										}
										c := slots[sk]
										c[0]++
										c[1] += rp.output
										slots[sk] = c
									}
								}
								if len(slots) == 0 {
									sk := slotKey{day, monthKey}
									slotOrder = []slotKey{sk}
									slots[sk] = [2]int64{1, 0}
								}
								calls := make([]int64, len(slotOrder))
								outputs := make([]int64, len(slotOrder))
								var allCalls, allOutputs int64
								for i, sk := range slotOrder {
									calls[i] = slots[sk][0]
									outputs[i] = slots[sk][1]
									allCalls += calls[i]
									allOutputs += outputs[i]
								}
								outWeights := outputs
								if allOutputs <= 0 {
									outWeights = calls
								}
								var split [4][]int64
								for k := 0; k < 4; k++ {
									if k == 1 {
										split[k] = copilotApportion(delta[k], outWeights)
									} else {
										split[k] = copilotApportion(delta[k], calls)
									}
								}
								for i, sk := range slotOrder {
									st.Add(sk.day, "", false, m, split[0][i], split[1][i], split[2][i], split[3][i], 0, 0)
									if sk.month == curMonth && allCalls > 0 {
										monthCredits += dCredits * float64(calls[i]) / float64(allCalls)
									}
								}
								reported[m] = cur
							}
						}
						replies = nil
					}
				}
			}
		nextLine:
			if err == io.EOF {
				break
			}
			if err != nil {
				complete = false
				break
			}
		}
		f.Close()
		for _, rp := range replies {
			st.Add(rp.day, "", false, rp.model, 0, rp.output, 0, 0, 0, 0)
		}
	}
	snap := st.Snapshot()
	snap["monthCredits"] = round6(monthCredits)
	return snap, complete
}

func copilotGHUser() string {
	cfgDir := os.Getenv("GH_CONFIG_DIR")
	if cfgDir == "" {
		cfgDir = filepath.Join(ConfigHome(), "gh")
	}
	data, err := os.ReadFile(filepath.Join(cfgDir, "hosts.yml"))
	if err != nil {
		return ""
	}
	inHost := false
	childIndent := -1
	for _, line := range strings.Split(string(data), "\n") {
		stripped := strings.TrimSpace(line)
		if stripped == "" || strings.HasPrefix(stripped, "#") {
			continue
		}
		indent := len(line) - len(strings.TrimLeft(line, " "))
		if indent == 0 {
			inHost = stripped == "github.com:"
			childIndent = -1
			continue
		}
		if !inHost {
			continue
		}
		if childIndent < 0 {
			childIndent = indent
		}
		if indent == childIndent && strings.HasPrefix(stripped, "user:") {
			_, val, _ := strings.Cut(stripped, ":")
			return strings.Trim(strings.TrimSpace(val), "'\"")
		}
	}
	return ""
}

func copilotGHToken() string {
	exe := FindCommand("gh")
	if exe == "" {
		return ""
	}
	ctx, cancel := context.WithTimeout(context.Background(), 6*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, exe, "auth", "token", "--hostname", "github.com")
	cmd.Env = RuntimeEnv()
	out, err := cmd.Output()
	if err != nil {
		return ""
	}
	return strings.TrimSpace(string(out))
}

func copilotCredential() (identity, token string) {
	for _, v := range []string{"COPILOT_QUOTA_TOKEN", "GH_TOKEN", "GITHUB_TOKEN"} {
		if tok := strings.TrimSpace(os.Getenv(v)); tok != "" {
			return tok, tok
		}
	}
	if FindCommand("gh") != "" {
		if user := copilotGHUser(); user != "" {
			return "gh:github.com:" + user, ""
		}
	}
	if tok := copilotGHToken(); tok != "" {
		return tok, tok
	}
	return "", ""
}

func copilotAskQuota(token string) map[string]any {
	raw, err := OpenJSON("GET", copilotQuotaURL, map[string]string{
		"Authorization": "Bearer " + token,
		"Accept":        "application/json",
		"User-Agent":    "omarchy-agent-usage",
	}, nil, 6*time.Second, 2_000_000)
	if err != nil {
		var he *HTTPError
		if errors.As(err, &he) {
			if he.Status != 0 {
				return map[string]any{"available": false, "reason": "http-" + strconv.Itoa(he.Status)}
			}
			if he.Transport {
				return map[string]any{"available": false, "reason": "unreachable"}
			}
		}
		return map[string]any{"available": false, "reason": "bad-payload"}
	}
	payload, ok := raw.(map[string]any)
	if !ok {
		return map[string]any{"available": false, "reason": "bad-payload"}
	}
	snapshot, ok := Obj(payload["quota_snapshots"])["premium_interactions"].(map[string]any)
	if !ok {
		return map[string]any{"available": false, "reason": "no-quota"}
	}
	unlimited := snapshot["unlimited"] == true
	ent, entOK := nonNegFloat(snapshot["entitlement"])
	used, usedOK := nonNegFloat(snapshot["credits_used"])
	if (!usedOK || used == 0) && entOK {
		var derived float64
		derivedOK := false
		if rem, ok := nonNegFloat(snapshot["quota_remaining"]); ok {
			derived, derivedOK = math.Max(0, ent-rem), true
		} else if rem, ok := nonNegFloat(snapshot["remaining"]); ok {
			derived, derivedOK = math.Max(0, ent-rem), true
		} else if pctRem, ok := nonNegFloat(snapshot["percent_remaining"]); ok {
			derived, derivedOK = ent*math.Max(0, 100.0-pctRem)/100.0, true
		}
		if derivedOK && (!usedOK || derived > used) {
			used, usedOK = derived, true
		}
	}
	if !unlimited && (!entOK || !usedOK) {
		return map[string]any{"available": false, "reason": "bad-payload"}
	}
	planKey := strings.ToLower(strings.TrimSpace(Str(payload["copilot_plan"])))
	return map[string]any{
		"available":   true,
		"unlimited":   unlimited,
		"entitlement": ent,
		"used":        used,
		"resetsAt":    Str(payload["quota_reset_date_utc"]),
		"planLabel":   copilotPlanLabels[planKey],
	}
}

func nonNegFloat(v any) (float64, bool) {
	f, ok := strictFloat(v)
	if !ok || f < 0 {
		return 0, false
	}
	return f, true
}

func copilotOpenQuota(cached map[string]any) map[string]any {
	cp := make(map[string]any, len(cached))
	for k, v := range cached {
		cp[k] = v
	}
	if t, ok := copilotParseEventTime(Str(cp["resetsAt"])); ok && !t.After(time.Now().UTC()) {
		cp["used"] = 0.0
		cp["resetsAt"] = ""
	}
	return cp
}

func copilotFetchRemoteQuota(force bool) map[string]any {
	identity, token := copilotCredential()
	if identity == "" {
		return map[string]any{"available": false, "reason": "no-token"}
	}
	accountName := ""
	if strings.HasPrefix(identity, "gh:github.com:") {
		accountName = strings.TrimPrefix(identity, "gh:github.com:")
	}
	cache, err := NewLimitsCache("copilot", "limits", identity)
	var cached map[string]any
	if err == nil {
		cached = cache.Data
		if cached["available"] == true && cache.Fresh(force, ProbeMinIntervalSeconds, true) {
			out := copilotOpenQuota(cached)
			out["stale"] = false
			out["accountName"] = accountName
			return out
		}
	}
	if token == "" {
		token = copilotGHToken()
	}
	var quota map[string]any
	if token == "" {
		quota = map[string]any{"available": false, "reason": "no-token"}
	} else {
		if len(cached) == 0 && cache != nil {
			if root, err := CacheRoot(); err == nil {
				legacy := filepath.Join(root, "copilot-quota-"+sha256Hex16(token)+".json")
				lc := ReadJSON(legacy)
				if lc["available"] == true {
					cached = lc
					if err := WriteJSON(cache.Path, lc); err == nil {
						_ = os.Remove(legacy)
					}
				}
			}
		}
		quota = copilotAskQuota(token)
	}
	if quota["available"] == true {
		quota["stale"] = false
		if cache != nil {
			quota["fetchedAtMs"] = cache.Save([]map[string]any{}, false, quota)
		} else {
			quota["fetchedAtMs"] = NowMs()
		}
		quota["accountName"] = accountName
		return quota
	}
	if cached["available"] == true {
		out := copilotOpenQuota(cached)
		out["stale"] = true
		out["failure"] = Str(quota["reason"])
		out["accountName"] = accountName
		return out
	}
	if accountName != "" {
		quota["accountName"] = accountName
	}
	return quota
}

func copilotQuotaTrouble(reason string) string {
	switch reason {
	case "unreachable":
		return "Couldn't reach GitHub's Copilot quota endpoint. Retrying shortly."
	case "no-token":
		return "The gh CLI didn't hand over its GitHub token; check `gh auth status`."
	case "http-401", "http-403":
		return "GitHub refused the token for Copilot's quota. " + copilotAuthHelp
	}
	if strings.HasPrefix(reason, "http-") {
		return "GitHub's Copilot quota endpoint returned status " + reason[5:] + "."
	}
	return "GitHub's Copilot quota endpoint sent no allowance."
}

func collectCopilot(opts CollectOptions) map[string]any {
	copilotHome := opts.CopilotHome
	if copilotHome == "" {
		copilotHome = os.Getenv("COPILOT_HOME")
	}
	if copilotHome == "" {
		copilotHome = "~/.copilot"
	}
	homeDir := ExpandAbs(copilotHome)

	stats, _ := CachedScan("copilot", []string{homeDir}, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		var out map[string]any
		var ok bool
		opts.Snapshot.withScanSlot(func() {
			store := filepath.Join(homeDir, "session-store.db")
			opened := true
			if fileExists(store) {
				var st map[string]any
				var rowsSeen int
				st, rowsSeen, opened = copilotScanStore(store)
				if opened && rowsSeen > 0 {
					out, ok = st, true
					return
				}
			}
			ts, tsOK := copilotScanTranscripts(filepath.Join(homeDir, "session-state"))
			if !opened {
				out, ok = ts, false
				return
			}
			out, ok = ts, tsOK
		})
		return out, ok
	}, nil)

	config := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "copilot.json"))
	now := time.Now().UTC()
	remote := map[string]any{"available": false, "reason": "disabled"}
	if config["remote"] == true || (config["remote"] != false && dirExists(homeDir)) {
		remote = copilotFetchRemoteQuota(opts.Force)
	}

	monthCredits := Finite(stats["monthCredits"])
	hasStats := Number(stats["totalPrompts"]) > 0 || monthCredits > 0

	reason := Str(remote["failure"])
	if reason == "" {
		reason = Str(remote["reason"])
	}
	retryAdvised := reason == "unreachable"
	limits := []map[string]any{}
	tierLabel := ""
	accountName := ""
	usageStatus := ""
	authHelp := ""
	limitsStale := false
	var limitsFetchedAt int64

	if remote["available"] == true {
		tierLabel = Str(remote["planLabel"])
		accountName = Str(remote["accountName"])
		if remote["stale"] == true {
			authHelp = copilotQuotaTrouble(reason) + " Showing the last known allowance."
			if reason == "http-401" || reason == "http-403" {
				usageStatus = "Sign-in expired"
			}
		}
		ent := Finite(remote["entitlement"])
		if remote["unlimited"] != true && ent > 0 {
			resetsAt := ""
			if parsed, ok := copilotParseEventTime(Str(remote["resetsAt"])); ok && parsed.After(now) {
				resetsAt = parsed.Format(time.RFC3339Nano)
			}
			limits = []map[string]any{{
				"label":    "Monthly allowance",
				"percent":  math.Min(1.0, Finite(remote["used"])/ent),
				"resetsAt": resetsAt,
			}}
			limitsStale = remote["stale"] == true
			limitsFetchedAt = Stamp(remote["fetchedAtMs"])
		}
	} else {
		if reason == "no-token" {
			usageStatus = "Waiting for auth"
			authHelp = copilotAuthHelp
		} else if reason == "http-401" || reason == "http-403" {
			usageStatus = "Sign-in expired"
			authHelp = copilotQuotaTrouble(reason)
		} else if reason != "" && reason != "disabled" {
			usageStatus = "Copilot limits unavailable"
			authHelp = copilotQuotaTrouble(reason)
		}
		if budget, ok := strictFloat(config["monthlyCredits"]); ok && budget > 0 && hasStats {
			nextMonth := time.Date(now.Year(), now.Month()+1, 1, 0, 0, 0, 0, time.UTC)
			limits = []map[string]any{{
				"label":    "Monthly allowance (est.)",
				"percent":  math.Min(1.0, monthCredits/budget),
				"resetsAt": FormatISOUTC(nextMonth),
			}}
		}
	}

	ready := Number(stats["totalPrompts"]) > 0 || len(limits) > 0
	rec := BaseRecord("copilot", "GitHub Copilot", map[string]any{
		"ready":           ready,
		"hasLocalStats":   Number(stats["totalSessions"]) > 0 || hasModelUsage(stats),
		"hasPromptStats":  stats["hasPromptStats"] != false,
		"tierLabel":       tierLabel,
		"usageStatusText": usageStatus,
		"authHelpText":    authHelp,
		"limits":          limits,
		"limitsStale":     limitsStale,
		"limitsFetchedAt": limitsFetchedAt,
	})
	if accountName != "" {
		rec["accountName"] = accountName
	}
	if retryAdvised {
		rec["retryAdvised"] = true
	}
	for _, k := range []string{"todayPrompts", "todaySessions", "todayTotalTokens", "totalPrompts", "totalSessions", "activeDays"} {
		rec[k] = Number(stats[k])
	}
	if m := stats["todayTokensByModel"]; m != nil {
		rec["todayTokensByModel"] = m
	}
	if m := stats["recentDays"]; m != nil {
		rec["recentDays"] = m
	}
	if m := stats["modelUsage"]; m != nil {
		rec["modelUsage"] = m
	}
	if m := stats["activeDates"]; m != nil {
		rec["activeDates"] = m
	}
	return rec
}
