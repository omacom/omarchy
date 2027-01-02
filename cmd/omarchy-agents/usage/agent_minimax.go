package usage

import (
	"cmp"
	"math"
	"os"
	"path/filepath"
	"strings"
	"time"
)

const (
	minimaxDefaultBase   = "https://api.minimax.io"
	minimaxCNBase        = "https://api.minimaxi.com"
	minimaxAuthHelp      = "Set MINIMAX_API_KEY, or sign in to MiniMax in opencode, to show Token Plan limits."
	minimaxAuthBadKey    = "MiniMax rejected the saved credentials. Set MINIMAX_API_KEY, or sign in to MiniMax again with `mmx` or opencode."
	minimaxTierLabel     = "Token Plan"
	minimaxStatusExhaust = 2.0
	minimaxStatusUnlim   = 3.0
)

var (
	minimaxProviders   = []string{"minimax", "minimax-cn", "minimax-coding-plan", "minimax-cn-coding-plan"}
	minimaxProviderSet = map[string]bool{
		"minimax": true, "minimax-cn": true, "minimax-coding-plan": true, "minimax-cn-coding-plan": true,
	}
	minimaxMediaWords = []string{"video", "image", "audio", "vision"}
)

type minimaxErr struct {
	msg       string
	transport bool
	rejected  bool
}

func (e *minimaxErr) Error() string { return e.msg }

func minimaxMMXConfig() map[string]any {
	dir := firstEnv("MMX_CONFIG_DIR")
	if dir == "" {
		dir = "~/.mmx"
	}
	dir = ExpandPath(dir)
	if parsed := ReadJSON(filepath.Join(dir, "config.json")); len(parsed) > 0 {
		return parsed
	}
	data, err := os.ReadFile(filepath.Join(dir, "config.yaml"))
	cfg := map[string]any{}
	if err != nil {
		return cfg
	}

	// Legacy MMX YAML only needs simple scalars from the first root mapping.
	// Never pair the root key with a nested provider's base URL.
	rootIndent := -1
	for line := range strings.SplitSeq(string(data), "\n") {
		content := strings.TrimLeft(line, " \t")
		if content == "" || strings.HasPrefix(content, "#") || content == "\r" {
			continue
		}
		indent := len(line) - len(content)
		if indent == 0 {
			marker := strings.Fields(content)
			if len(marker) > 0 && (marker[0] == "---" || marker[0] == "...") {
				if rootIndent >= 0 || marker[0] == "..." {
					break
				}
				continue
			}
		}
		if rootIndent < 0 {
			rootIndent = indent
		}
		if indent != rootIndent {
			continue
		}
		k, v, ok := strings.Cut(content, ":")
		if !ok {
			continue
		}
		key := strings.TrimSpace(k)
		switch key {
		case "api_key", "region", "base_url":
			cfg[key] = minimaxYAMLScalar(v)
		}
	}
	return cfg
}

func minimaxYAMLScalar(v string) string {
	v = strings.TrimSpace(v)
	if v == "" || v[0] == '#' {
		return ""
	}
	if v[0] == '\'' || v[0] == '"' {
		if end := strings.IndexByte(v[1:], v[0]); end >= 0 {
			return v[1 : end+1]
		}
		return ""
	}
	for i, c := range v {
		if c == '#' && (v[i-1] == ' ' || v[i-1] == '\t') {
			v = strings.TrimSpace(v[:i])
			break
		}
	}
	switch v {
	case "~", "null", "Null", "NULL":
		return ""
	}
	return v
}

func minimaxCredentials(snap *SharedSnapshot) (string, string) {
	override := strings.TrimSpace(os.Getenv("MINIMAX_BASE_URL"))
	if envKey := strings.TrimSpace(os.Getenv("MINIMAX_API_KEY")); envKey != "" {
		host := minimaxDefaultBase
		if os.Getenv("MINIMAX_REGION") == "cn" {
			host = minimaxCNBase
		}
		if override != "" {
			host = override
		}
		return envKey, host
	}
	cfg := minimaxMMXConfig()
	mmxKey := strings.TrimSpace(Str(cfg["api_key"]))
	if mmxKey == "" {
		mmxKey = strings.TrimSpace(Str(cfg["apiKey"]))
	}
	if mmxKey == "" {
		mmxKey = strings.TrimSpace(Str(Obj(cfg["oauth"])["access_token"]))
	}
	if mmxKey != "" {
		host := override
		if host == "" {
			oauth := Obj(cfg["oauth"])
			for _, v := range []string{Str(cfg["base_url"]), Str(oauth["resource_url"])} {
				if strings.TrimSpace(v) != "" {
					host = strings.TrimSpace(v)
					break
				}
			}
		}
		if host == "" {
			oauth := Obj(cfg["oauth"])
			for _, r := range []string{os.Getenv("MINIMAX_REGION"), Str(cfg["region"]), Str(oauth["region"])} {
				if r == "cn" {
					host = minimaxCNBase
					break
				}
				if r == "global" {
					host = minimaxDefaultBase
					break
				}
			}
		}
		if host == "" {
			host = minimaxDefaultBase
		}
		return mmxKey, host
	}

	hostForProvider := func(p string) string {
		if override != "" {
			return override
		}
		if strings.HasPrefix(p, "minimax-cn") {
			return minimaxCNBase
		}
		return minimaxDefaultBase
	}
	for _, prov := range minimaxProviders {
		if k := OpenCodeCredentialKeyWithSnap(snap, prov); k != "" {
			return k, hostForProvider(prov)
		}
	}
	for _, p := range append([]string{opencodeAuthPath()}, piAuthPaths()...) {
		if k, prov := readAuthJSONKey(p, minimaxProviders, []string{"key", "apiKey", "token"}, true); k != "" {
			return k, hostForProvider(prov)
		}
	}
	host := minimaxDefaultBase
	if override != "" {
		host = override
	}
	return "", host
}

func minimaxResetAt(entry map[string]any, endKey, remainsKey string) string {
	if endMs, ok := strictFloat(entry[endKey]); ok && endMs > 0 {
		return FormatISOUTC(time.UnixMilli(int64(endMs)))
	}
	if remMs, ok := strictFloat(entry[remainsKey]); ok && remMs > 0 {
		return FormatISOUTC(time.Now().UTC().Add(time.Duration(remMs) * time.Millisecond))
	}
	return ""
}

func minimaxWindowUsed(row map[string]any, pctKey, statusKey string) (float64, bool) {
	if st, ok := strictFloat(row[statusKey]); ok {
		if st == minimaxStatusExhaust {
			return 1.0, true
		}
		if st == minimaxStatusUnlim {
			return 0, false
		}
	}
	rem, ok := strictFloat(row[pctKey])
	if !ok {
		return 0, false
	}
	return math.Max(0.0, math.Min(1.0, 1.0-rem/100.0)), true
}

func minimaxNotInPlan(row map[string]any) bool {
	c1, ok1 := strictFloat(row["current_interval_total_count"])
	c2, ok2 := strictFloat(row["current_weekly_total_count"])
	s1, ok3 := strictFloat(row["current_interval_status"])
	s2, ok4 := strictFloat(row["current_weekly_status"])
	return ok1 && c1 == 0 && ok2 && c2 == 0 && ok3 && s1 == minimaxStatusUnlim && ok4 && s2 == minimaxStatusUnlim
}

func minimaxQuotaLimits(payload map[string]any) ([]map[string]any, *minimaxErr) {
	rawRows, ok := payload["model_remains"].([]any)
	if !ok {
		return nil, &minimaxErr{msg: "MiniMax returned no Token Plan quotas"}
	}
	var rows []map[string]any
	for _, r := range sliceOfMaps(rawRows) {
		if !minimaxNotInPlan(r) {
			rows = append(rows, r)
		}
	}
	var general map[string]any
	for _, r := range rows {
		if r["model_name"] == "general" {
			general = r
			break
		}
	}
	if general == nil {
		for _, r := range rows {
			name := strings.ToLower(strings.TrimSpace(Str(r["model_name"])))
			isMedia := false
			for _, w := range minimaxMediaWords {
				if strings.Contains(name, w) {
					isMedia = true
					break
				}
			}
			if !isMedia {
				general = r
				break
			}
		}
	}
	if general == nil {
		return nil, &minimaxErr{msg: "MiniMax returned no usable Token Plan quota"}
	}
	var limits []map[string]any
	if iv, ok := minimaxWindowUsed(general, "current_interval_remaining_percent", "current_interval_status"); ok {
		limits = append(limits, map[string]any{
			"label":    "Session (5-hour)",
			"percent":  iv,
			"resetsAt": minimaxResetAt(general, "end_time", "remains_time"),
		})
	}
	if wk, ok := minimaxWindowUsed(general, "current_weekly_remaining_percent", "current_weekly_status"); ok {
		limits = append(limits, map[string]any{
			"label":    "Weekly (7-day)",
			"percent":  wk,
			"resetsAt": minimaxResetAt(general, "weekly_end_time", "weekly_remains_time"),
		})
	}
	if len(limits) == 0 {
		return nil, &minimaxErr{msg: "MiniMax returned no percentage-based Token Plan quotas"}
	}
	return limits, nil
}

func minimaxFetchQuota(apiKey, baseURL string) (map[string]any, *minimaxErr) {
	ep := strings.TrimRight(baseURL, "/") + "/v1/token_plan/remains"
	if !TrustedEndpoint(ep) {
		return nil, &minimaxErr{msg: "The MiniMax endpoint must use HTTPS (plain HTTP only for loopback); the key was not sent."}
	}
	raw, err := OpenJSON("GET", ep, map[string]string{
		"Authorization": "Bearer " + apiKey,
		"Content-Type":  "application/json",
	}, nil, 12*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok && he.Status >= 300 && he.Status < 400 {
			return nil, &minimaxErr{msg: "MiniMax's quota endpoint redirected elsewhere; the key was not sent on."}
		}
		rejected, transport, msg := classifyHTTPError(
			err,
			minimaxAuthBadKey,
			"MiniMax's quota endpoint returned HTTP %d.",
			"Couldn't reach the MiniMax API. Retrying shortly.",
			"MiniMax returned an invalid quota response.",
		)
		return nil, &minimaxErr{msg: msg, rejected: rejected, transport: transport}
	}
	payload, ok := raw.(map[string]any)
	if !ok {
		return nil, &minimaxErr{msg: "MiniMax returned an invalid quota response."}
	}
	if br, ok := payload["base_resp"].(map[string]any); ok {
		if code, cOK := strictFloat(br["status_code"]); cOK && code != 0 {
			if int(code) == 1004 || int(code) == 2049 {
				return nil, &minimaxErr{msg: minimaxAuthBadKey, rejected: true}
			}
			msg := Str(br["status_msg"])
			if msg == "" {
				msg = "MiniMax rejected the quota request"
			}
			msg = truncateRunes(msg, 200)
			return nil, &minimaxErr{msg: msg}
		}
	}
	return payload, nil
}

func collectMiniMax(opts CollectOptions) map[string]any {
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	stats, _ := CachedScan("minimax", sharedStoreSources(), maxAge, func() (map[string]any, bool) {
		st := NewStats()
		def := func(m string) string { return cmp.Or(m, "minimax") }
		routedRows, routedOK := ScanRouted(opts.Snapshot, "minimax", maxAge > 0)
		accept := func(provider, model string, entry map[string]any) bool { return minimaxProviderSet[provider] }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		addRows(st, def, routedRows, piRows)
		addRows(st, func(m string) string { return lastPathSegment(m, "minimax") }, dbRows)
		return st.Snapshot(), routedOK && piOK && dbOK
	}, RoutedMatch())

	rec := BaseRecord("minimax", "MiniMax", nil)
	mergeInto(rec, stats)
	hasStats := hasModelUsage(rec) || Number(rec["totalPrompts"]) > 0
	rec["hasLocalStats"] = hasStats

	apiKey, savedBase := minimaxCredentials(opts.Snapshot)
	if apiKey == "" {
		if hasStats {
			rec["ready"] = true
			rec["usageStatusText"] = "Waiting for auth"
			rec["authHelpText"] = minimaxAuthHelp
		}
		return rec
	}
	baseURL := opts.APIBaseURL
	if baseURL == "" {
		baseURL = savedBase
	}

	cache, _ := NewLimitsCache("minimax", "limits", strings.TrimRight(baseURL, "/"), apiKey)
	if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, false) {
		rec["ready"] = true
		if len(cache.Limits) > 0 {
			rec["tierLabel"] = minimaxTierLabel
		}
		rec["limits"] = cache.Limits
		rec["limitsStale"] = false
		rec["limitsFetchedAt"] = cache.FetchedAt
		return rec
	}

	var liveLimits []map[string]any
	var liveFetchedAt int64
	var failure *minimaxErr
	runProbe := func() {
		if !opts.Force && cache != nil {
			cache.Reload()
			if cache.Fresh(opts.Force, ProbeMinIntervalSeconds, false) {
				liveLimits = cache.Limits
				liveFetchedAt = cache.FetchedAt
				return
			}
		}
		payload, err := minimaxFetchQuota(apiKey, baseURL)
		if err != nil {
			failure = err
			return
		}
		lims, err := minimaxQuotaLimits(payload)
		if err != nil {
			failure = err
			return
		}
		liveLimits = lims
		if cache != nil {
			liveFetchedAt = cache.Save(lims, false, nil)
		} else {
			liveFetchedAt = NowMs()
		}
	}
	if cache != nil {
		cache.WithLock(runProbe)
	} else {
		runProbe()
	}

	if failure == nil {
		rec["ready"] = true
		if len(liveLimits) > 0 {
			rec["tierLabel"] = minimaxTierLabel
		}
		rec["limits"] = liveLimits
		rec["limitsStale"] = false
		rec["limitsFetchedAt"] = liveFetchedAt
		return rec
	}

	fallback := []map[string]any{}
	var fetchedAt int64
	if cache != nil {
		fallback, fetchedAt = cache.Kept()
	}
	rec["ready"] = true
	if len(fallback) > 0 {
		rec["tierLabel"] = minimaxTierLabel
	}
	rec["limits"] = fallback
	rec["limitsStale"] = len(fallback) > 0
	rec["limitsFetchedAt"] = fetchedAt
	rec["authHelpText"] = failure.Error()
	if failure.rejected {
		rec["usageStatusText"] = "Sign-in expired"
	} else if len(fallback) == 0 {
		rec["usageStatusText"] = "MiniMax limits unavailable"
	}
	if failure.transport {
		rec["retryAdvised"] = true
	}
	return rec
}
