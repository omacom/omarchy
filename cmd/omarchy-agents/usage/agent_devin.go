package usage

import (
	"context"
	"encoding/base64"
	"encoding/json"
	"errors"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strings"
	"time"
)

const (
	devinAuthHelp            = "Run `devin auth login` so Devin can record its quota."
	devinRefreshHelp         = "Devin hasn't recorded its quota since it was signed in. Start Devin to refresh it."
	devinLimitsCurrentSecs   = 900.0
	devinRefreshCooldownSecs = devinLimitsCurrentSecs
	devinEarliestEpoch       = 946_684_800.0
	devinLatestEpoch         = 4_102_444_800.0
	devinSignInAllowance     = 30.0
)

var devinRefreshTimeout = 10 * time.Second

var devinTeamsTier = map[int64]string{
	1: "Teams", 2: "Pro", 3: "Enterprise Saas", 4: "Hybrid", 5: "Enterprise Self Hosted",
	6: "Waitlist Pro", 7: "Teams Ultimate", 8: "Pro Ultimate", 9: "Trial", 10: "Enterprise Self Serve",
	11: "Enterprise Saas Pooled", 12: "Devin Enterprise", 14: "Devin Teams", 15: "Devin Teams V2",
	16: "Devin Pro", 17: "Devin Max", 18: "Max", 19: "Devin Free", 20: "Devin Trial",
}

func devinDataDir() string {
	if d := os.Getenv("DEVIN_DATA_DIR"); d != "" {
		return d
	}
	return filepath.Join(DataHome(), "devin", "cli")
}

func devinCredentialsPath() string {
	return filepath.Join(filepath.Dir(devinDataDir()), "credentials.toml")
}

func devinUserStatusDir() string {
	if d := os.Getenv("DEVIN_CACHE_DIR"); d != "" {
		return d
	}
	base := os.Getenv("XDG_CACHE_HOME")
	if base == "" {
		base = filepath.Join(homeDir(), ".cache")
	}
	return filepath.Join(base, "devin", "cli")
}

func devinSessionDatabases() []string {
	primary := filepath.Join(devinDataDir(), "sessions.db")
	if fileExists(primary) {
		return []string{primary}
	}
	root := filepath.Join(DataHome(), "devin")
	var out []string
	for _, p := range []string{filepath.Join(root, "cli_sessions.db"), filepath.Join(root, "sessions.db")} {
		if fileExists(p) {
			out = append(out, p)
		}
	}
	return out
}

func devinEpochSeconds(v any) (float64, bool) {
	f, ok := strictFloat(v)
	if !ok {
		return 0, false
	}
	if f > 100_000_000_000 {
		f /= 1000.0
	}
	if f < devinEarliestEpoch || f >= devinLatestEpoch {
		return 0, false
	}
	return f, true
}

func devinISOFromUnix(v int64, ok bool) string {
	if !ok {
		return ""
	}
	secs, sOK := devinEpochSeconds(float64(v))
	if !sOK {
		return ""
	}
	return FormatISOUTC(time.Unix(int64(secs), 0))
}

func devinStoredDay(v any) (string, bool) {
	if v == nil {
		return "", false
	}
	return LocalDay(v)
}

func devinScanDatabase(dbPath string, st *Stats) bool {
	tables, err := sqliteTables(dbPath)
	if err != nil {
		return false
	}
	prefix := "devin:" + filepath.Base(dbPath) + ":"
	known := false

	if tables["message_nodes"] {
		cols, err := sqliteTableColumns(dbPath, "message_nodes")
		if err != nil {
			return false
		}
		if hasAllColumns(cols, "session_id", "created_at", "chat_message") {
			known = true
			err := sqliteQueryEach(dbPath, `SELECT session_id, created_at, chat_message FROM message_nodes WHERE chat_message LIKE '%"metrics"%';`, sqliteDefaultTimeout, func(r map[string]any) error {
				var msg map[string]any
				if json.Unmarshal([]byte(Str(r["chat_message"])), &msg) != nil {
					return nil
				}
				meta := Obj(msg["metadata"])
				metrics := Obj(meta["metrics"])
				day, ok := devinStoredDay(r["created_at"])
				if len(metrics) == 0 || !ok {
					return nil
				}
				model := strings.TrimSpace(Str(meta["generation_model"]))
				if model == "" {
					model = "devin"
				}
				st.Add(day, prefix+Str(r["session_id"]), true, model,
					TokenCount(metrics["input_tokens"]), TokenCount(metrics["output_tokens"]),
					TokenCount(metrics["cache_read_tokens"]), TokenCount(metrics["cache_creation_tokens"]),
					0, 0)
				return nil
			})
			if err != nil {
				Warn(dbPath + ": " + err.Error())
				return false
			}
		}
	}
	if tables["prompt_history"] {
		cols, err := sqliteTableColumns(dbPath, "prompt_history")
		if err != nil {
			return false
		}
		if hasAllColumns(cols, "session_id", "timestamp") {
			known = true
			err := sqliteQueryEach(dbPath, "SELECT session_id, timestamp FROM prompt_history;", sqliteDefaultTimeout, func(r map[string]any) error {
				if day, ok := devinStoredDay(r["timestamp"]); ok {
					st.AddPrompts(day, prefix+Str(r["session_id"]), true, 1)
				}
				return nil
			})
			if err != nil {
				Warn(dbPath + ": " + err.Error())
				return false
			}
		}
	}
	if !known && tables["sessions"] {
		cols, err := sqliteTableColumns(dbPath, "sessions")
		if err != nil {
			return false
		}
		if hasAllColumns(cols, "id", "model", "created_at", "last_activity_at", "total_tokens") {
			known = true
			rows, err := sqliteQueryJSON(dbPath, "SELECT id, model, created_at, last_activity_at, total_tokens FROM sessions;", sqliteDefaultTimeout)
			if err != nil {
				Warn(dbPath + ": " + err.Error())
				return false
			}
			for _, r := range rows {
				day, ok := devinStoredDay(r["last_activity_at"])
				if !ok {
					day, ok = devinStoredDay(r["created_at"])
				}
				if ok {
					model := strings.TrimSpace(Str(r["model"]))
					if model == "" {
						model = "devin"
					}
					st.Add(day, prefix+Str(r["id"]), true, model, TokenCount(r["total_tokens"]), 0, 0, 0, 0, 0)
				}
			}
			if tables["messages"] {
				mcols, err := sqliteTableColumns(dbPath, "messages")
				if err != nil {
					Warn(dbPath + ": " + err.Error())
					return false
				}
				if hasAllColumns(mcols, "role", "timestamp", "session_id") {
					err := sqliteQueryEach(dbPath, "SELECT session_id, role, timestamp FROM messages WHERE role = 'assistant';", sqliteDefaultTimeout, func(r map[string]any) error {
						if day, ok := devinStoredDay(r["timestamp"]); ok {
							st.AddPrompts(day, prefix+Str(r["session_id"]), true, 1)
						}
						return nil
					})
					if err != nil {
						Warn(dbPath + ": " + err.Error())
						return false
					}
				}
			}
		}
	}
	if !known {
		Warn(dbPath + " has no session tables this collector reads")
	}
	return true
}

func devinParseUserStatus(payload []byte) (string, []map[string]any) {
	status := protoFields(payload)
	planStatus := protoMessage(status, 13)
	plan := protoMessage(planStatus, 1)
	tier := protoText(plan, 2)
	if tier == "" {
		if v, ok := protoVarint(plan, 1); ok {
			tier = devinTeamsTier[v]
		}
	}
	if tier == "" {
		if v, ok := protoVarint(status, 10); ok {
			tier = devinTeamsTier[v]
		}
	}
	limits := []map[string]any{}
	if len(planStatus) > 0 {
		v35, _ := protoVarint(plan, 35)
		quotaPlan := v35 == 2
		winSpecs := []struct {
			label                           string
			hiddenField, remField, rstField uint64
		}{
			{"Daily", 36, 14, 17},
			{"Weekly", 37, 15, 18},
		}
		for _, ws := range winSpecs {
			if h, ok := protoVarint(plan, ws.hiddenField); ok && h != 0 {
				continue
			}
			rst, rstOK := protoVarint(planStatus, ws.rstField)
			if (rstOK && rst > 0) || quotaPlan {
				rem, _ := protoVarint(planStatus, ws.remField)
				if rem < 0 {
					rem = 0
				} else if rem > 100 {
					rem = 100
				}
				limits = append(limits, map[string]any{
					"label":    ws.label,
					"percent":  float64(100-rem) / 100.0,
					"resetsAt": devinISOFromUnix(rst, rstOK),
				})
			}
		}
		planEndVal, planEndOK := protoVarint(protoMessage(planStatus, 3), 1)
		planEnd := devinISOFromUnix(planEndVal, planEndOK)
		creditSpecs := []struct {
			label                 string
			limitField, usedField uint64
		}{
			{"Prompt credits", 12, 6},
			{"Flow credits", 13, 5},
			{"Flex credits", 14, 7},
		}
		for _, cs := range creditSpecs {
			lim, _ := protoVarint(plan, cs.limitField)
			used, _ := protoVarint(planStatus, cs.usedField)
			if used < 0 {
				used = 0
			}
			if lim > 0 {
				limits = append(limits, map[string]any{
					"label":    cs.label,
					"percent":  math.Min(1.0, float64(used)/float64(lim)),
					"resetsAt": planEnd,
				})
			}
		}
	}
	return tier, limits
}

func devinSignInTime() (float64, bool) {
	info, err := os.Stat(devinCredentialsPath())
	if err != nil || info.IsDir() {
		return 0, false
	}
	return float64(info.ModTime().UnixNano()) / 1e9, true
}

func devinRefreshStatePath() string {
	root, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(root, "devin-refresh.json")
}

func devinRefreshInCooldown(signedInAt float64) bool {
	p := devinRefreshStatePath()
	if p == "" {
		return false
	}
	state := ReadJSON(p)
	rawAt, ok := state["signedInAt"].(float64)
	if !ok || math.Abs(rawAt-signedInAt) >= 1e-6 {
		return false
	}
	attemptedAt, aOK := devinEpochSeconds(state["attemptedAt"])
	if !aOK {
		return false
	}
	age := float64(time.Now().UnixNano())/1e9 - attemptedAt
	return age >= 0 && age < devinRefreshCooldownSecs
}

func devinRecordRefreshAttempt(signedInAt float64) {
	p := devinRefreshStatePath()
	if p == "" {
		return
	}
	if err := WriteJSON(p, map[string]any{
		"signedInAt":  signedInAt,
		"attemptedAt": float64(time.Now().UnixNano()) / 1e9,
	}); err != nil {
		Warn("could not write the refresh state (" + err.Error() + ")")
	}
}

func devinShouldRefreshQuota(force, limitsOnly bool) bool {
	if force {
		return true
	}
	return limitsOnly && os.Getenv("OMARCHY_AGENT_PANEL_OPEN") != "0"
}

// devinRefreshUserStatusCache triggers a one-shot CLI startup so Devin refreshes
// user_status.*.bin. Returns true whenever the subprocess ran to completion
// (regardless of exit code, since devin ls with closed stdin may exit non-zero
// after fetching startup status), and false when skipped, failed to start, or
// timed out.
func devinRefreshUserStatusCache(force bool) bool {
	if os.Getenv("DEVIN_CACHE_DIR") != "" {
		return false
	}
	signedInAt, ok := devinSignInTime()
	if !ok {
		return false
	}
	devin, err := exec.LookPath("devin")
	if err != nil {
		return false
	}
	if !force && devinRefreshInCooldown(signedInAt) {
		return false
	}
	devinRecordRefreshAttempt(signedInAt)
	ctx, cancel := context.WithTimeout(context.Background(), devinRefreshTimeout)
	defer cancel()
	cmd := exec.CommandContext(ctx, devin, "--process-model=in-process", "ls")
	err = cmd.Run()
	if ctx.Err() != nil {
		return false
	}
	if err != nil {
		var exitErr *exec.ExitError
		if !errors.As(err, &exitErr) {
			return false
		}
	}
	return true
}

func devinReadQuota() map[string]any {
	signedInAt, hasSignedIn := devinSignInTime()
	var statePath string
	var stateCurrent, statePrevious []string
	if hasSignedIn {
		if root, err := CacheRoot(); err == nil {
			statePath = filepath.Join(root, "devin-sign-in.json")
			raw := ReadJSON(statePath)
			cur := stringSlice(raw["current"])
			prev := stringSlice(raw["previous"])
			if rawAt, ok := raw["signedInAt"].(float64); ok && math.Abs(rawAt-signedInAt) < 1e-6 {
				stateCurrent = cur
				statePrevious = prev
			} else {
				stateCurrent = []string{}
				if _, exists := raw["signedInAt"]; exists {
					statePrevious = cur
				} else {
					statePrevious = []string{}
				}
			}
		}
	}
	prevSet := map[string]bool{}
	for _, n := range statePrevious {
		prevSet[n] = true
	}

	matches, _ := filepath.Glob(filepath.Join(devinUserStatusDir(), "user_status.*.bin"))
	sort.Strings(matches)
	hasBest := false
	var bestFetched float64
	var bestTier, bestName string
	var bestLimits []map[string]any

	for _, p := range matches {
		cache := ReadJSON(p)
		b64, ok := cache["payload"].(string)
		if !ok {
			continue
		}
		fetchedAt, fOK := devinEpochSeconds(cache["fetched_at_secs"])
		if !fOK {
			continue
		}
		if hasSignedIn && fetchedAt < signedInAt-devinSignInAllowance {
			continue
		}
		name := filepath.Base(p)
		if hasSignedIn && fetchedAt < signedInAt && prevSet[name] {
			continue
		}
		rawBytes, err := base64.StdEncoding.DecodeString(b64)
		if err != nil {
			continue
		}
		tier, limits := devinParseUserStatus(rawBytes)
		if len(limits) == 0 && tier == "" {
			continue
		}
		if !hasBest || fetchedAt > bestFetched {
			hasBest = true
			bestFetched = fetchedAt
			bestTier = tier
			bestLimits = limits
			bestName = name
		}
	}
	if !hasBest {
		return nil
	}
	if hasSignedIn && statePath != "" {
		found := false
		for _, n := range stateCurrent {
			if n == bestName {
				found = true
				break
			}
		}
		if !found {
			stateCurrent = append(stateCurrent, bestName)
			if err := WriteJSON(statePath, map[string]any{
				"signedInAt": signedInAt,
				"current":    stateCurrent,
				"previous":   statePrevious,
			}); err != nil {
				Warn("could not write the sign-in state (" + err.Error() + ")")
			}
		}
	}
	age := float64(time.Now().UnixNano())/1e9 - bestFetched
	return map[string]any{
		"tierLabel":       bestTier,
		"limits":          OpenLimits(bestLimits),
		"limitsFetchedAt": int64(bestFetched * 1000),
		"limitsStale":     !(age >= 0 && age < devinLimitsCurrentSecs),
	}
}

func collectDevin(opts CollectOptions) map[string]any {
	sources := append([]string{homeDir(), devinDataDir(), DataHome()}, PiSessionRoots()...)
	sources = append(sources, OpenCodeDB())
	var unreadable []string
	stats, _ := CachedScan("devin", sources, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool { return provider == "devin" }
		piRows, complete := ScanPiSessions(opts.Snapshot, accept, nil)
		opts.Snapshot.withScanSlot(func() {
			for _, dbPath := range devinSessionDatabases() {
				if !devinScanDatabase(dbPath, st) {
					complete = false
					unreadable = append(unreadable, dbPath)
				}
			}
		})
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		addRows(st, func(m string) string {
			if m = strings.TrimSpace(m); m != "" {
				return m
			}
			return "devin"
		}, piRows, dbRows)
		return st.Snapshot(), complete && dbOK
	}, nil)

	quota := devinReadQuota()
	signedIn := fileExists(devinCredentialsPath())
	quotaStale := quota != nil && quota["limitsStale"] == true
	if signedIn && (opts.Force || quota == nil || quotaStale) && devinShouldRefreshQuota(opts.Force, opts.LimitsOnly) {
		if devinRefreshUserStatusCache(opts.Force) {
			if refreshed := devinReadQuota(); refreshed != nil {
				quota = refreshed
			}
		}
	}
	inUse := Number(stats["totalPrompts"]) > 0 || hasModelUsage(stats)
	local := inUse || Number(stats["totalSessions"]) > 0
	hasQuotaLimits := quota != nil && len(sliceOfMaps(quota["limits"])) > 0
	rec := BaseRecord("devin", "Devin", map[string]any{
		"ready":         inUse || signedIn || hasQuotaLimits,
		"hasLocalStats": local,
	})
	if quota != nil {
		mergeInto(rec, quota)
	} else if signedIn {
		rec["usageStatusText"] = "Devin limits unavailable"
		rec["authHelpText"] = devinRefreshHelp
	} else if inUse {
		rec["usageStatusText"] = "Waiting for auth"
		rec["authHelpText"] = devinAuthHelp
	} else if len(unreadable) > 0 {
		rec["ready"] = true
		rec["usageStatusText"] = "Devin unavailable"
		rec["authHelpText"] = "Couldn't read Devin's session database (" + strings.Join(unreadable, "; ") + ")."
	}
	mergeInto(rec, stats)
	return rec
}
