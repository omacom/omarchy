package usage

import (
	"fmt"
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
	if len(v) > 0 && (v[0] == '\'' || v[0] == '"') {
		if end := strings.IndexByte(v[1:], v[0]); end >= 0 {
			return v[1 : 1+end]
		}
		return ""
	}
	if before, _, ok := strings.Cut(v, " #"); ok {
		return strings.TrimSpace(before)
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
		if line[0] != ' ' && line[0] != '\t' {
			name, val, _ := strings.Cut(line, ":")
			section = strings.TrimSpace(name)
			if section == "DEEPSEEK_API_KEY" {
				return deepseekUnquote(val)
			}
			continue
		}
		if section == "refs" {
			name, val, _ := strings.Cut(trimmed, ":")
			if strings.TrimSpace(name) == "DEEPSEEK_API_KEY" {
				return deepseekUnquote(val)
			}
		}
	}
	return ""
}

func deepseekReadJSONKey(path string) string {
	parsed := ReadJSON(path)
	entry := parsed["deepseek"]
	var raw string
	switch v := entry.(type) {
	case string:
		raw = v
	case map[string]any:
		for _, f := range []string{"key", "apiKey", "api_key"} {
			if s, ok := v[f].(string); ok && strings.TrimSpace(s) != "" {
				raw = s
				break
			}
		}
	}
	k := strings.TrimSpace(raw)
	if strings.HasPrefix(k, "!") || strings.HasPrefix(k, "$") {
		return ""
	}
	return k
}

func deepseekAPIKey(snap *SharedSnapshot) string {
	if k := strings.TrimSpace(os.Getenv("DEEPSEEK_API_KEY")); k != "" {
		return k
	}
	dsh := DSHHome()
	for _, fn := range []func() string{
		func() string { return deepseekReadJSONKey(filepath.Join(piAgentDir(), "auth.json")) },
		func() string { return deepseekReadJSONKey(filepath.Join(homeDir(), ".omp", "agent", "auth.json")) },
		func() string { return OpenCodeCredentialKeyWithSnap(snap, "deepseek") },
		func() string { return deepseekReadJSONKey(filepath.Join(DataHome(), "opencode", "auth.json")) },
		func() string { return deepseekReadDSHCredsKey(filepath.Join(dsh, ".credentials.yaml")) },
		func() string { return ParseDotenv(filepath.Join(dsh, ".env"))["DEEPSEEK_API_KEY"] },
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
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				return 0, "", "", false, &deepseekErr{msg: "DeepSeek rejected the saved API key. Set a current one in DEEPSEEK_API_KEY or the agent that holds it.", refused: true}
			}
			if he.Status != 0 {
				return 0, "", "", false, &deepseekErr{msg: fmt.Sprintf("DeepSeek's balance endpoint returned HTTP %d.", he.Status)}
			}
			if he.Transport {
				return 0, "", "", false, &deepseekErr{msg: "Couldn't reach the DeepSeek API. Retrying shortly.", transport: true}
			}
		}
		return 0, "", "", false, &deepseekErr{msg: "DeepSeek returned an invalid balance response."}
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
	baseURL := opts.APIBaseURL
	if baseURL == "" {
		baseURL = os.Getenv("DEEPSEEK_API_BASE_URL")
	}
	if baseURL == "" {
		baseURL = deepseekDefaultBase
	}
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	sources := append([]string{OpenCodeDB(), DSHHome()}, PiSessionRoots()...)
	sources = append(sources, RoutedSources()...)
	stats, _ := CachedScan("deepseek", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool { return provider == "deepseek" }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		for _, r := range piRows {
			m := r.Model
			if m == "" {
				m = "deepseek"
			}
			st.AddRow(r, m)
		}
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		for _, r := range dbRows {
			st.AddRow(r, lastPathSegment(r.Model, "deepseek"))
		}
		dshRows, dshOK := ScanDSHSessions(opts.Snapshot, func(provider, model string, req map[string]any) bool {
			return deepseekDSHProviders[provider]
		})
		for _, r := range dshRows {
			m := r.Model
			if m == "" {
				m = "deepseek"
			}
			st.AddRow(r, m)
		}
		routedRows, routedOK := ScanRouted(opts.Snapshot, "deepseek", maxAge > 0)
		for _, r := range routedRows {
			m := r.Model
			if m == "" {
				m = "deepseek"
			}
			st.AddRow(r, m)
		}
		return st.SnapshotWithSpend(), piOK && dbOK && dshOK && routedOK
	}, RoutedMatch())

	rec := BaseRecord("deepseek", "DeepSeek", nil)
	for k, v := range stats {
		rec[k] = v
	}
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
