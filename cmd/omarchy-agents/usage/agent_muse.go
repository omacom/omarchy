package usage

import (
	"bufio"
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"io/fs"
	"math"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"time"
)

const (
	museMaxModelNameLen    = 120
	museMaxSessionBytes    = 512 * 1024 * 1024
	museCacheSchemaVersion = 7
)

var museSessionDirRe = regexp.MustCompile(`(/subagent/.*)?/session\.jsonl$`)

func museKeyEndpoint() string {
	if ep := os.Getenv("MUSE_KEY_ENDPOINT"); ep != "" {
		return ep
	}
	return "https://api.meta.ai/muse-code/key"
}

func museDataDir() string {
	if ov := strings.TrimSpace(os.Getenv("MUSE_DATA_DIR")); ov != "" {
		return ExpandPath(ov)
	}
	return filepath.Join(DataHome(), "muse")
}

func museConfigDir() string {
	return filepath.Join(ConfigHome(), "muse")
}

func museModelName(raw any) (string, bool) {
	v := lastPathSegment(Str(raw), "muse-spark")
	if len(v) > museMaxModelNameLen {
		return "", false
	}
	return v, true
}

func museLocalDay(v any) string {
	if v == nil {
		return ""
	}
	if _, isBool := v.(bool); isBool {
		return ""
	}
	var secs float64
	switch x := v.(type) {
	case int:
		secs = float64(x)
	case int64:
		secs = float64(x)
	case float64:
		secs = x
	case string:
		text := strings.TrimSpace(x)
		if text == "" {
			return ""
		}
		if f, err := strconv.ParseFloat(text, 64); err == nil {
			return museLocalDay(f)
		}
		t, ok := parseISO(text)
		if !ok {
			return ""
		}
		secs = float64(t.UnixNano()) / 1e9
		goto checkRange
	default:
		return ""
	}
	if math.IsNaN(secs) || math.IsInf(secs, 0) || secs <= 0 {
		return ""
	}
	if secs > 10_000_000_000_000 {
		secs /= 1_000_000.0
	} else if secs > 10_000_000_000 {
		secs /= 1000.0
	}
checkRange:
	now := float64(time.Now().UnixNano()) / 1e9
	if secs < 946_684_800 || secs > now+2*86400 {
		return ""
	}
	return DateString(time.Unix(int64(secs), 0).Local())
}

func musePromptsToday(dbPath string, counts map[string]int64, createdToday map[string]bool, todayStr string) map[string]int64 {
	root, err := CacheRoot()
	var path string
	kept := map[string]any{}
	if err == nil {
		path = filepath.Join(root, "muse-prompts-"+sha1Hex16(dbPath)+".json")
		kept = ReadJSON(path)
	}
	day := Str(kept["day"])
	var startRaw map[string]any
	yesterday := ""
	if t, err := time.Parse("2006-01-02", todayStr); err == nil {
		yesterday = t.AddDate(0, 0, -1).Format("2006-01-02")
	}
	if day == todayStr {
		startRaw, _ = kept["start"].(map[string]any)
	} else if day == yesterday {
		startRaw, _ = kept["last"].(map[string]any)
	}
	start := map[string]int64{}
	for k, v := range startRaw {
		start[k] = TokenCount(v)
	}
	for sid, p := range counts {
		if _, ok := start[sid]; !ok && !createdToday[sid] {
			start[sid] = p
		}
	}
	if path != "" {
		if err := WriteJSON(path, map[string]any{"day": todayStr, "start": start, "last": counts}); err != nil {
			Warn("could not keep the session prompt counts (" + err.Error() + ")")
		}
	}
	grown := map[string]int64{}
	for sid, p := range counts {
		if added := p - start[sid]; added > 0 {
			grown[sid] = added
		}
	}
	return grown
}

func museScanSessionIndex(st *Stats) (map[string]bool, bool) {
	dbPath := filepath.Join(museDataDir(), "session-index.db")
	if !fileExists(dbPath) {
		return map[string]bool{}, true
	}
	rows, err := sqliteQueryJSON(dbPath, "SELECT session_id, created_at_us, prompt_count FROM sessions;", sqliteDefaultTimeout)
	if err != nil {
		return map[string]bool{}, false
	}
	indexed := map[string]bool{}
	counts := map[string]int64{}
	created := map[string]string{}
	createdToday := map[string]bool{}
	for _, r := range rows {
		sid := Str(r["session_id"])
		indexed[sid] = true
		p := TokenCount(r["prompt_count"])
		if p == 0 {
			continue
		}
		counts[sid] = p
		d := museLocalDay(r["created_at_us"])
		created[sid] = d
		if d == st.Today {
			createdToday[sid] = true
		}
	}
	grown := musePromptsToday(dbPath, counts, createdToday, st.Today)
	for sid, p := range counts {
		tp := grown[sid]
		st.AddPrompts(created[sid], "muse-index:"+sid, true, p-tp)
		if tp > 0 {
			st.AddPrompts(st.Today, "muse-index:"+sid, true, tp)
		}
	}
	return indexed, true
}

func museScanNativeSessions(st *Stats, indexed map[string]bool) bool {
	root := filepath.Join(museDataDir(), "sessions")
	if !dirExists(root) {
		return true
	}
	resolvedRoot := resolvePath(root)
	var files []string
	err := walkDirFollowRoot(root, func(p string, d fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if d.IsDir() {
			if strings.HasPrefix(d.Name(), ".msp-view") && p != root {
				return filepath.SkipDir
			}
			return nil
		}
		if d.Name() == "session.jsonl" {
			files = append(files, p)
		}
		return nil
	})
	if err != nil {
		return false
	}
	complete := true
	seenEventIDs := map[string]bool{}
	logged := map[string]bool{}
	for _, p := range files {
		logged[filepath.Base(filepath.Dir(p))] = true
	}
	seenUsageIDs := map[string]bool{}

	for _, p := range files {
		linfo, err := os.Lstat(p)
		if err != nil {
			complete = false
			continue
		}
		if linfo.Mode()&os.ModeSymlink != 0 {
			continue
		}
		if !isRelativeTo(resolvePath(p), resolvedRoot) {
			continue
		}
		info, err := os.Stat(p)
		if err != nil {
			complete = false
			continue
		}
		if info.Size() > museMaxSessionBytes {
			continue
		}
		mtimeDay := museLocalDay(float64(info.ModTime().UnixNano()) / 1e9)
		sessDir := museSessionDirRe.ReplaceAllString(p, "")
		counted := !indexed[filepath.Base(sessDir)]
		currentModel := ""
		modelRejected := false

		f, err := os.Open(p)
		if err != nil {
			complete = false
			continue
		}
		reader := bufio.NewReaderSize(f, 64*1024)
		for {
			raw, err := reader.ReadBytes('\n')
			if len(raw) == 0 && err == io.EOF {
				break
			}
			if bytes.Contains(raw, []byte("usage")) || bytes.Contains(raw, []byte("model_id")) {
				var entry map[string]any
				if json.Unmarshal(raw, &entry) == nil && entry != nil {
					candidates := []map[string]any{entry}
					for _, child := range sliceOfMaps(entry["children"]) {
						if nested, ok := child["record_json"].(string); ok && nested != "" {
							var parsed map[string]any
							if json.Unmarshal([]byte(nested), &parsed) == nil && parsed != nil {
								candidates = append(candidates, parsed)
							}
						}
					}
					for _, ev := range candidates {
						payload, ok := ev["payload"].(map[string]any)
						if !ok {
							continue
						}
						recordedAt := ev["recorded_at"]
						eventID := Str(ev["id"])
						kind := Str(payload["kind"])
						if kind == "metadata" || kind == "run_model" {
							rec := Obj(payload["record"])
							if rec["model_id"] != nil && Str(rec["model_id"]) != "" {
								if m, mOK := museModelName(rec["model_id"]); mOK {
									currentModel = m
									modelRejected = false
								} else {
									currentModel = ""
									modelRejected = true
								}
							}
							continue
						}
						if kind != "run" && kind != "" {
							continue
						}
						event, ok := payload["event"].(map[string]any)
						if !ok {
							continue
						}
						if event["kind"] == "goal_usage_attribution" {
							rec, ok := event["record"].(map[string]any)
							if !ok {
								continue
							}
							owner := Obj(rec["owner"])
							qty := Obj(rec["quantity"])
							ownerID, oOK := owner["owner_id"].(string)
							usageID, uOK := rec["usage_id"].(string)
							if !oOK || owner["owner_type"] == "main_root" || logged[ownerID] {
								continue
							}
							if qty["unit"] != "tokens" || qty["reported"] == false {
								continue
							}
							if !uOK || usageID == "" || seenUsageIDs[usageID] {
								continue
							}
							in := TokenCount(qty["input_tokens"])
							cr := TokenCount(qty["cached_tokens"])
							if cr > in {
								cr = in
							}
							out := TokenCount(qty["output_tokens"])
							if in == 0 && out == 0 {
								continue
							}
							if modelRejected {
								continue
							}
							model, mOK := museModelName(currentModel)
							if !mOK {
								continue
							}
							seenUsageIDs[usageID] = true
							day := museLocalDay(recordedAt)
							if day == "" {
								day = mtimeDay
							}
							sess := ""
							if counted {
								sess = "muse:" + sessDir
							}
							st.Add(day, sess, counted, model, in-cr, out, cr, 0, 0, 0)
							continue
						}
						if event["kind"] != "model_completed" {
							continue
						}
						usage, ok := event["usage"].(map[string]any)
						if !ok {
							continue
						}
						rawModel := event["model"]
						if (rawModel == nil || Str(rawModel) == "") && modelRejected {
							continue
						}
						modelSrc := rawModel
						if modelSrc == nil || Str(modelSrc) == "" {
							modelSrc = currentModel
						}
						model, mOK := museModelName(modelSrc)
						if !mOK {
							continue
						}
						in := TokenCount(usage["input_tokens"])
						out := TokenCount(usage["output_tokens"])
						crVal := usage["cache_read_tokens"]
						if _, has := usage["cache_read_tokens"]; !has {
							crVal = usage["cached_tokens"]
						}
						cr := TokenCount(crVal)
						if cr > in {
							cr = in
						}
						cw := TokenCount(usage["cache_write_tokens"])
						if cw > in-cr {
							cw = in - cr
						}
						in = in - cr - cw
						if in == 0 && out == 0 && cr == 0 && cw == 0 {
							continue
						}
						if eventID != "" {
							if seenEventIDs[eventID] {
								continue
							}
							seenEventIDs[eventID] = true
						}
						day := museLocalDay(recordedAt)
						if day == "" {
							day = mtimeDay
						}
						sess := ""
						var prompts int64
						if counted {
							sess = "muse:" + sessDir
							prompts = 1
						}
						st.Add(day, sess, counted, model, in, out, cr, cw, prompts, 0)
					}
				}
			}
			if err == io.EOF {
				break
			}
			if err != nil {
				complete = false
				break
			}
		}
		f.Close()
	}
	return complete
}

func museReadAccessToken() string {
	raw := strings.TrimSpace(os.Getenv("MUSE_AUTH_PATH"))
	p := filepath.Join(museConfigDir(), "auth.json")
	if raw != "" {
		p = ExpandPath(raw)
	}
	return Str(Obj(Obj(ReadJSON(p)["providers"])["meta"])["access_token"])
}

func museNormalizeResetAt(v any) string {
	if v == nil {
		return ""
	}
	if _, isBool := v.(bool); isBool {
		return ""
	}
	if f, ok := strictFloat(v); ok {
		if f <= 0 {
			return ""
		}
		if f >= 1e12 {
			f /= 1000.0
		}
		return FormatISOUTC(time.Unix(int64(f), 0))
	}
	if t, ok := parseISOUTC(Str(v)); ok {
		return FormatISOUTC(t)
	}
	return ""
}

func musePercent(v any) float64 {
	f, ok := strictFloat(v)
	if !ok {
		return -1
	}
	return math.Min(1.0, math.Max(0.0, f/100.0))
}

func museProbeKey(token string) map[string]any {
	ep := museKeyEndpoint()
	if !TrustedEndpoint(ep) {
		return map[string]any{"ok": false, "helpText": "MUSE_KEY_ENDPOINT must use HTTPS (plain HTTP only for loopback). Local Muse stats are still shown."}
	}
	raw, err := OpenJSON("POST", ep, map[string]string{
		"Authorization": "Bearer " + token,
		"Accept":        "application/json",
		"Content-Type":  "application/json",
	}, []byte("{}"), 10*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				return map[string]any{"ok": false, "expired": true, "helpText": "Muse's saved sign-in was rejected. Run `muse login` to refresh it."}
			}
			if he.Status != 0 {
				return map[string]any{"ok": false, "helpText": fmt.Sprintf("Muse's usage endpoint returned status %d. Local Muse stats are still shown.", he.Status)}
			}
			if he.Transport {
				return map[string]any{"ok": false, "transport": true, "helpText": "Couldn't reach Muse's usage endpoint. Retrying shortly. Local Muse stats are still shown."}
			}
		}
		return map[string]any{"ok": false, "helpText": "Muse's usage endpoint returned an unreadable response. Local Muse stats are still shown."}
	}
	payload, _ := raw.(map[string]any)
	usage, hasUsage := Obj(payload)["subs_usage"].(map[string]any)
	if !hasUsage {
		if payload != nil && payload["is_subs_active"] == false {
			return map[string]any{"ok": false, "payg": true}
		}
		if payload != nil && payload["is_subs_active"] == true {
			return map[string]any{"ok": false, "silent": true, "tierLabel": Str(payload["subs_tier_name"])}
		}
		return map[string]any{"ok": false, "tierLabel": Str(Obj(payload)["subs_tier_name"]), "helpText": "Muse's usage endpoint returned no usage. Local Muse stats are still shown."}
	}
	limits := []map[string]any{}
	if win, ok := usage["window"].(map[string]any); ok && win["used_percent"] != nil {
		if pct := musePercent(win["used_percent"]); pct >= 0 {
			mins := Number(win["window_duration_mins"])
			label := "Session"
			if mins >= 60 && mins%60 == 0 {
				label = fmt.Sprintf("Session (%d-hour)", mins/60)
			} else if mins > 0 {
				label = fmt.Sprintf("Session (%dm)", mins)
			}
			limits = append(limits, map[string]any{"label": label, "percent": pct, "resetsAt": museNormalizeResetAt(win["resets_at"])})
		}
	}
	if wk, ok := usage["weekly"].(map[string]any); ok && wk["used_percent"] != nil {
		if pct := musePercent(wk["used_percent"]); pct >= 0 {
			limits = append(limits, map[string]any{"label": "Weekly (7-day)", "percent": pct, "resetsAt": museNormalizeResetAt(wk["resets_at"])})
		}
	}
	if len(limits) == 0 {
		return map[string]any{"ok": false, "tierLabel": Str(Obj(payload)["subs_tier_name"]), "helpText": "Muse's usage endpoint returned no limits. Local Muse stats are still shown."}
	}
	return map[string]any{"ok": true, "limits": limits, "tierLabel": Str(Obj(payload)["subs_tier_name"])}
}

func collectMuse(opts CollectOptions) map[string]any {
	sources := append([]string{homeDir(), filepath.Join(museDataDir(), "sessions"), OpenCodeDB()}, PiSessionRoots()...)
	stats, _ := CachedScan("muse", sources, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		st := NewStats()
		var idxOK, nativeOK bool
		opts.Snapshot.withScanSlot(func() {
			var indexed map[string]bool
			indexed, idxOK = museScanSessionIndex(st)
			nativeOK = museScanNativeSessions(st, indexed)
		})
		accept := func(provider, model string, entry map[string]any) bool {
			return provider == "meta" || provider == "muse-code"
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		for _, list := range [][]UsageRow{dbRows, piRows} {
			for _, r := range list {
				if m, ok := museModelName(r.Model); ok {
					st.AddRow(r, m)
				}
			}
		}
		return st.Snapshot(), idxOK && nativeOK && piOK && dbOK
	}, map[string]any{"museSchema": museCacheSchemaVersion})

	limits := []map[string]any{}
	tierLabel := ""
	usageStatus := ""
	authHelp := ""
	stale := false
	var fetchedAt int64
	signedIn := false
	retryAdvised := false

	token := museReadAccessToken()
	if token == "" {
		if dirExists(museConfigDir()) || dirExists(filepath.Join(museDataDir(), "sessions")) {
			usageStatus = "Waiting for auth"
			authHelp = "Run `muse login` to show Muse's session and weekly limits."
		}
	} else {
		signedIn = true
		cache, err := NewLimitsCache("muse", "limits", AccountKey(token))
		var fallback []map[string]any
		var cachedFetchedAt int64
		if err != nil {
			Warn("could not read limits cache (" + err.Error() + ")")
			fallback = []map[string]any{}
		} else {
			fallback = cache.Limits
			cachedFetchedAt = cache.FetchedAt
			tierLabel = Str(cache.Data["tierLabel"])
		}
		if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
			limits = fallback
			if len(fallback) > 0 {
				fetchedAt = cachedFetchedAt
			}
		} else {
			probe := museProbeKey(token)
			if probe["ok"] == true {
				limits = sliceOfMaps(probe["limits"])
				if tl := Str(probe["tierLabel"]); tl != "" {
					tierLabel = tl
				}
				if cache != nil {
					fetchedAt = cache.Save(limits, false, map[string]any{"tierLabel": tierLabel})
				} else {
					fetchedAt = NowMs()
				}
			} else {
				if probe["transport"] == true {
					retryAdvised = true
				}
				if probe["payg"] == true || probe["silent"] == true {
					if probe["payg"] == true {
						tierLabel = ""
					} else if tl := Str(probe["tierLabel"]); tl != "" {
						tierLabel = tl
					}
					if cache != nil {
						cache.Save([]map[string]any{}, false, map[string]any{"tierLabel": tierLabel, "noWindows": true})
					}
				} else {
					limits = fallback
					stale = true
					if len(fallback) > 0 {
						fetchedAt = cachedFetchedAt
					}
					if probe["expired"] == true {
						usageStatus = "Sign-in expired"
						authHelp = Str(probe["helpText"])
					} else if len(fallback) == 0 {
						usageStatus = "Muse limits unavailable"
						authHelp = Str(probe["helpText"])
						if tl := Str(probe["tierLabel"]); tl != "" {
							tierLabel = tl
						}
					}
				}
			}
		}
	}

	rec := BaseRecord("muse", "Muse", map[string]any{
		"ready":           Number(stats["totalPrompts"]) > 0 || len(limits) > 0 || signedIn || usageStatus != "",
		"hasLocalStats":   Number(stats["totalSessions"]) > 0 || Number(stats["totalPrompts"]) > 0 || hasModelUsage(stats),
		"hasPromptStats":  true,
		"tierLabel":       tierLabel,
		"limits":          limits,
		"limitsStale":     stale,
		"limitsFetchedAt": fetchedAt,
		"usageStatusText": usageStatus,
		"authHelpText":    authHelp,
	})
	for k, v := range stats {
		rec[k] = v
	}
	if retryAdvised {
		rec["retryAdvised"] = true
	}
	return rec
}
