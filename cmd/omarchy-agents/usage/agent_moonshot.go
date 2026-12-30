package usage

import (
	"cmp"
	"math"
	"os"
	"strconv"
	"strings"
	"time"
)

const moonshotOutOfCredsHelp = "Moonshot's balance no longer covers API calls. Top up on the Moonshot platform."

// The wallets pi, omp and opencode name: the international API and China's,
// each with its own balance and currency.
var moonshotProviders = map[string]bool{
	"moonshotai":    true,
	"moonshotai-cn": true,
	"moonshot":      true,
}

var moonshotBaseURLs = map[string]string{
	"moonshotai":    "https://api.moonshot.ai",
	"moonshotai-cn": "https://api.moonshot.cn",
	"moonshot":      "https://api.moonshot.ai",
}

type moonshotErr struct {
	msg       string
	transport bool
	refused   bool
}

func (e *moonshotErr) Error() string { return e.msg }

// moonshotAPIKey returns the wallet's key and its base URL, ("", "") when
// there is none. The environment first, then the agents that keep a Moonshot
// key, read only: pi and omp, then opencode's credential table and auth.json.
// Only a literal key is taken: a pi $VAR or !command entry is skipped.
func moonshotAPIKey(snap *SharedSnapshot) (string, string) {
	if k := firstEnv("MOONSHOT_API_KEY"); k != "" {
		return k, moonshotBaseURLs["moonshotai"]
	}
	fields := []string{"key", "apiKey", "api_key"}
	for _, prov := range []string{"moonshotai", "moonshotai-cn"} {
		if k, _ := readAuthJSONKey(piAuthPaths()[0], []string{prov}, fields, true); k != "" {
			return k, moonshotBaseURLs[prov]
		}
	}
	if k, _ := readAuthJSONKey(piAuthPaths()[1], []string{"moonshot"}, fields, true); k != "" {
		return k, moonshotBaseURLs["moonshot"]
	}
	for _, prov := range []string{"moonshotai", "moonshotai-cn"} {
		if k := OpenCodeCredentialKeyWithSnap(snap, prov); k != "" {
			return k, moonshotBaseURLs[prov]
		}
	}
	for _, prov := range []string{"moonshotai", "moonshotai-cn"} {
		if k, _ := readAuthJSONKey(opencodeAuthPath(), []string{prov}, fields, true); k != "" {
			return k, moonshotBaseURLs[prov]
		}
	}
	return "", ""
}

// moonshotParseMoney parses available_balance: a strict JSON number or string
// that is finite and non-negative. bool, null, non-numeric, NaN, Inf and
// negative values all read as missing.
func moonshotParseMoney(v any) (float64, string, bool) {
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
	if err != nil || math.IsNaN(f) || math.IsInf(f, 0) || f < 0 {
		return 0, "", false
	}
	return f, s, true
}

// moonshotFetchBalance asks GET /v1/users/me/balance for the available balance
// and its currency. China's wallet answers in yuan, the international one in
// dollars.
func moonshotFetchBalance(baseURL, key string) (remaining float64, remStr, currency string, available bool, merr *moonshotErr) {
	u := strings.TrimRight(baseURL, "/") + "/v1/users/me/balance"
	if !TrustedEndpoint(u) {
		return 0, "", "", false, &moonshotErr{msg: "The Moonshot endpoint must use HTTPS (plain HTTP only for loopback)."}
	}
	raw, err := OpenJSON("GET", u, map[string]string{
		"Authorization": "Bearer " + key,
		"Accept":        "application/json",
	}, nil, 15*time.Second, HTTPBodyLimit)
	if err != nil {
		refused, transport, msg := classifyHTTPError(
			err,
			"Moonshot rejected the saved API key. Set a current one in MOONSHOT_API_KEY or the agent that holds it.",
			"Moonshot's balance endpoint returned HTTP %d.",
			"Couldn't reach the Moonshot API. Retrying shortly.",
			"Moonshot returned an invalid balance response.",
		)
		return 0, "", "", false, &moonshotErr{msg: msg, transport: transport, refused: refused}
	}
	payload, ok := raw.(map[string]any)
	if !ok {
		return 0, "", "", false, &moonshotErr{msg: "Moonshot returned an invalid balance response."}
	}
	data, ok := payload["data"].(map[string]any)
	if !ok {
		return 0, "", "", false, &moonshotErr{msg: "Moonshot returned an invalid balance response."}
	}
	rem, remStr, ok := moonshotParseMoney(data["available_balance"])
	if !ok {
		return 0, "", "", false, &moonshotErr{msg: "Moonshot's balance response carried no available_balance."}
	}
	cur := "USD"
	if strings.HasSuffix(strings.ToLower(URLHost(u)), ".cn") {
		cur = "CNY"
	}
	return rem, remStr, cur, rem > 0, nil
}

// moonshotBalanceRecord is what is left, never what was bought: no funded
// figure, and what was spent is the record's local spend.
func moonshotBalanceRecord(rem float64, currency string) map[string]any {
	if currency == "" {
		currency = "USD"
	}
	return map[string]any{
		"remaining": math.Max(0, rem),
		"funded":    0.0,
		"spent":     0.0,
		"currency":  currency,
		"estimated": false,
	}
}

// moonshotModelName keeps the wallet region on a shared-store model. The
// international and China wallets list the same short names ("kimi-k2.5") but
// hold separate balances, so a model the launcher reopens must resolve to the
// region that actually used it rather than whichever provider OpenCode lists
// first.
func moonshotModelName(provider, model string) string {
	if provider == "" {
		return model
	}
	m := strings.TrimRight(model, "/")
	if m == "" {
		return provider
	}
	return provider + "/" + m
}

func collectMoonshot(opts CollectOptions) map[string]any {
	baseURL := cmp.Or(opts.APIBaseURL, os.Getenv("MOONSHOT_API_BASE_URL"))
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)

	sources := append(KimiHarnessSources(), sharedStoreSources()...)
	match := RoutedMatch()
	for k, v := range KimiHarnessMatch() {
		match[k] = v
	}
	stats, _ := CachedScan("moonshot", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool { return moonshotProviders[provider] }
		def := func(m string) string { return cmp.Or(m, "moonshot") }
		codeRows, codeOK := KimiHarnessRows(opts.Snapshot, "moonshot")
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "moonshot", maxAge > 0)
		addRows(st, def, codeRows, routedRows)
		// pi and OpenCode list the same Moonshot models on both wallets, so a
		// bare short name cannot say which region a session spent on. Keep the
		// provider on the key ("moonshotai-cn/kimi-k2.5") so the launcher can
		// reopen the wallet actually used, not the first OpenCode lists.
		for _, rows := range [][]UsageRow{piRows, dbRows} {
			for _, r := range rows {
				st.AddRow(r, moonshotModelName(r.Provider, r.Model))
			}
		}
		return st.SnapshotWithSpend(), codeOK && piOK && dbOK && routedOK
	}, match)

	rec := BaseRecord("moonshot", "Moonshot", nil)
	mergeInto(rec, stats)
	hasLocal := Number(stats["totalSessions"]) > 0 || hasModelUsage(stats)
	rec["hasLocalStats"] = hasLocal
	rec["ready"] = hasLocal

	key, defaultURL := moonshotAPIKey(opts.Snapshot)
	if key == "" {
		return rec
	}
	if baseURL == "" {
		baseURL = defaultURL
	}
	rec["ready"] = true
	rec["tierLabel"] = "Prepaid"

	cache, err := NewLimitsCache("moonshot", "limits", strings.TrimRight(baseURL, "/"), key)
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
			rec["authHelpText"] = moonshotOutOfCredsHelp
		}
	}

	if len(kept) > 0 && cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
		rem, _, _ := moonshotParseMoney(kept["remaining"])
		rec["balance"] = moonshotBalanceRecord(rem, Str(kept["currency"]))
		rec["limitsFetchedAt"] = fetchedAt
		applyOutOfCredits(kept["available"])
		return rec
	}

	rem, remStr, cur, avail, merr := moonshotFetchBalance(baseURL, key)
	if merr != nil {
		if merr.transport {
			rec["retryAdvised"] = true
		}
		rec["authHelpText"] = merr.Error()
		if len(kept) > 0 {
			kRem, _, _ := moonshotParseMoney(kept["remaining"])
			rec["balance"] = moonshotBalanceRecord(kRem, Str(kept["currency"]))
			rec["limitsStale"] = true
			rec["limitsFetchedAt"] = fetchedAt
		}
		if merr.refused {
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
	rec["balance"] = moonshotBalanceRecord(rem, cur)
	rec["limitsFetchedAt"] = savedAt
	applyOutOfCredits(avail)
	return rec
}
