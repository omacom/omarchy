package usage

import (
	"cmp"
	"math"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"time"
)

const (
	deepseekDefaultBase    = "https://api.deepseek.com"
	deepseekOutOfCredsHelp = "DeepSeek says the balance no longer covers API calls. Top up at platform.deepseek.com."
)

var deepseekDSHProviders = map[string]bool{
	"deepseek-official": true,
	"deepseek-account":  true,
	"deepseek":          true,
}

type deepseekErr struct {
	msg       string
	transport bool
	refused   bool
}

func (e *deepseekErr) Error() string { return e.msg }

func deepseekUnquote(v string) string {
	v = strings.TrimSpace(v)
	if len(v) > 0 && (v[0] == '\'' || v[0] == '"' || v[0] == '`') {
		if end := strings.IndexByte(v[1:], v[0]); end >= 0 {
			return strings.TrimSpace(v[1 : 1+end])
		}
		return ""
	}
	for i, c := range v {
		if c == '#' && (i == 0 || v[i-1] == ' ' || v[i-1] == '\t') {
			return strings.TrimSpace(v[:i])
		}
	}
	return v
}

func deepseekReadDSHCredsKey(path string) string {
	data, err := os.ReadFile(path)
	if err != nil {
		return ""
	}
	section := ""
	for _, line := range strings.Split(string(data), "\n") {
		trimmed := strings.TrimSpace(line)
		if trimmed == "" || strings.HasPrefix(trimmed, "#") {
			continue
		}
		name, val, ok := strings.Cut(trimmed, ":")
		name = strings.TrimSpace(name)
		if line[0] != ' ' && line[0] != '\t' {
			section = ""
			if ok {
				section = name
			}
		} else if section != "refs" {
			continue
		}
		if name == "DEEPSEEK_API_KEY" {
			if key := deepseekUnquote(val); key != "" {
				return key
			}
		}
	}
	return ""
}

// DSH may leave blank placeholders after a valid assignment.
func deepseekDotenvKey(path string) string {
	info, err := os.Stat(path)
	if err != nil || !info.Mode().IsRegular() {
		return ""
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return ""
	}
	key := ""
	for line := range strings.SplitSeq(string(data), "\n") {
		name, val, ok := strings.Cut(strings.TrimPrefix(strings.TrimSpace(line), "export "), "=")
		if ok && strings.TrimSpace(name) == "DEEPSEEK_API_KEY" {
			if v := deepseekUnquote(val); v != "" {
				key = v
			}
		}
	}
	return key
}

func deepseekAPIKey(snap *SharedSnapshot) string {
	if k := firstEnv("DEEPSEEK_API_KEY"); k != "" {
		return k
	}
	dsh := DSHHome()
	fields := []string{"key", "apiKey", "api_key"}
	for _, fn := range []func() string{
		func() string { k, _ := readAuthJSONKey(piAuthPaths()[0], []string{"deepseek"}, fields, true); return k },
		func() string { k, _ := readAuthJSONKey(piAuthPaths()[1], []string{"deepseek"}, fields, true); return k },
		func() string { return OpenCodeCredentialKeyWithSnap(snap, "deepseek") },
		func() string {
			k, _ := readAuthJSONKey(opencodeAuthPath(), []string{"deepseek"}, fields, true)
			return k
		},
		func() string { return deepseekReadDSHCredsKey(filepath.Join(dsh, ".credentials.yaml")) },
		func() string { return deepseekDotenvKey(filepath.Join(dsh, ".env")) },
	} {
		if k := fn(); k != "" {
			return k
		}
	}
	return ""
}

func deepseekParseMoney(v any) (float64, string, bool) {
	if v == nil {
		return 0, "", false
	}
	if _, isBool := v.(bool); isBool {
		return 0, "", false
	}
	s := strings.TrimSpace(Str(v))
	if s == "" {
		return 0, "", false
	}
	f, err := strconv.ParseFloat(s, 64)
	if err != nil || math.IsNaN(f) || math.IsInf(f, 0) {
		return 0, "", false
	}
	return f, s, true
}

func deepseekFetchBalance(baseURL, key string) (remaining float64, remStr, currency string, available bool, derr *deepseekErr) {
	u := strings.TrimRight(baseURL, "/") + "/user/balance"
	if !TrustedEndpoint(u) {
		return 0, "", "", false, &deepseekErr{msg: "DEEPSEEK_API_BASE_URL must use HTTPS (plain HTTP only for loopback)."}
	}
	raw, err := OpenJSON("GET", u, map[string]string{
		"Authorization": "Bearer " + key,
		"Accept":        "application/json",
	}, nil, 15*time.Second, HTTPBodyLimit)
	if err != nil {
		refused, transport, msg := classifyHTTPError(
			err,
			"DeepSeek rejected the saved API key. Set a current one in DEEPSEEK_API_KEY or the agent that holds it.",
			"DeepSeek's balance endpoint returned HTTP %d.",
			"Couldn't reach the DeepSeek API. Retrying shortly.",
			"DeepSeek returned an invalid balance response.",
		)
		return 0, "", "", false, &deepseekErr{msg: msg, transport: transport, refused: refused}
	}
	payload, ok := raw.(map[string]any)
	if !ok {
		return 0, "", "", false, &deepseekErr{msg: "DeepSeek returned an invalid balance response."}
	}
	infos := sliceOfMaps(payload["balance_infos"])
	if len(infos) == 0 {
		return 0, "", "", false, &deepseekErr{msg: "DeepSeek's balance response carried no balance_infos."}
	}
	type entry struct {
		val float64
		str string
		cur string
	}
	var readable []entry
	for _, info := range infos {
		if val, str, ok := deepseekParseMoney(info["total_balance"]); ok {
			cur := Str(info["currency"])
			if cur == "" {
				cur = "CNY"
			}
			readable = append(readable, entry{val: val, str: str, cur: cur})
		}
	}
	if len(readable) == 0 {
		return 0, "", "", false, &deepseekErr{msg: "DeepSeek's balance response carried no total_balance."}
	}
	picked := readable[0]
	for _, e := range readable {
		if e.val > 0 {
			picked = e
			break
		}
	}
	avail := payload["is_available"] != false && picked.val > 0
	return picked.val, picked.str, picked.cur, avail, nil
}

func deepseekBalanceRecord(rem float64, currency string) map[string]any {
	if currency == "" {
		currency = "CNY"
	}
	return map[string]any{
		"remaining": math.Max(0, rem),
		"funded":    0.0,
		"spent":     0.0,
		"currency":  currency,
		"estimated": false,
	}
}

func collectDeepSeek(opts CollectOptions) map[string]any {
	baseURL := cmp.Or(opts.APIBaseURL, firstEnv("DEEPSEEK_API_BASE_URL"), deepseekDefaultBase)
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	stats, _ := CachedScan("deepseek", sharedStoreSources(DSHHome()), maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool { return provider == "deepseek" }
		def := func(m string) string { return cmp.Or(m, "deepseek") }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		dshRows, dshOK := ScanDSHSessions(opts.Snapshot, func(provider, model string, req map[string]any) bool {
			return deepseekDSHProviders[provider]
		})
		routedRows, routedOK := ScanRouted(opts.Snapshot, "deepseek", maxAge > 0)
		addRows(st, def, piRows, dshRows, routedRows)
		addRows(st, func(m string) string { return lastPathSegment(m, "deepseek") }, dbRows)
		return st.SnapshotWithSpend(), piOK && dbOK && dshOK && routedOK
	}, RoutedMatch())

	rec := BaseRecord("deepseek", "DeepSeek", nil)
	mergeInto(rec, stats)
	hasLocal := Number(stats["totalSessions"]) > 0 || hasModelUsage(stats)
	rec["hasLocalStats"] = hasLocal
	rec["ready"] = hasLocal

	key := deepseekAPIKey(opts.Snapshot)
	if key == "" {
		return rec
	}
	rec["ready"] = true
	rec["tierLabel"] = "Prepaid"

	cache, err := NewLimitsCache("deepseek", "limits", strings.TrimRight(baseURL, "/"), key)
	if err != nil {
		Warn("could not read the balance cache (" + err.Error() + ")")
	}
	kept := map[string]any{}
	var fetchedAt int64
	if cache != nil {
		kept = Obj(cache.Data["balance"])
		fetchedAt = cache.FetchedAt
	}

	applyOutOfCredits := func(avail any) {
		if avail == false {
			rec["usageStatusText"] = "Out of credits"
			rec["authHelpText"] = deepseekOutOfCredsHelp
		}
	}

	if len(kept) > 0 && cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
		rem, _, _ := deepseekParseMoney(kept["remaining"])
		rec["balance"] = deepseekBalanceRecord(rem, Str(kept["currency"]))
		rec["limitsFetchedAt"] = fetchedAt
		applyOutOfCredits(kept["available"])
		return rec
	}

	rem, remStr, cur, avail, derr := deepseekFetchBalance(baseURL, key)
	if derr != nil {
		if derr.transport {
			rec["retryAdvised"] = true
		}
		rec["authHelpText"] = derr.Error()
		if len(kept) > 0 {
			kRem, _, _ := deepseekParseMoney(kept["remaining"])
			rec["balance"] = deepseekBalanceRecord(kRem, Str(kept["currency"]))
			rec["limitsStale"] = true
			rec["limitsFetchedAt"] = fetchedAt
			applyOutOfCredits(kept["available"])
			rec["authHelpText"] = derr.Error()
		}
		if derr.refused {
			rec["usageStatusText"] = "Sign-in expired"
		} else if len(kept) == 0 {
			rec["usageStatusText"] = "Balance unavailable"
		}
		return rec
	}

	balObj := map[string]any{"remaining": remStr, "currency": cur, "available": avail}
	var savedAt int64
	if cache != nil {
		savedAt = cache.Save([]map[string]any{}, true, map[string]any{"balance": balObj})
	} else {
		savedAt = NowMs()
	}
	rec["balance"] = deepseekBalanceRecord(rem, cur)
	rec["limitsFetchedAt"] = savedAt
	applyOutOfCredits(avail)
	return rec
}
