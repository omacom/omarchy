package usage

import (
	"cmp"
	"math"
	"path/filepath"
	"strings"
	"time"
)

const (
	ollamaBalanceEndpoint = "https://ollama.com/api/balance"
	ollamaMeEndpoint      = "https://ollama.com/api/me"
	ollamaAuthNoKey       = "Set OLLAMA_API_KEY, or sign in to pi with an Ollama Cloud key, to show the account limits."
	ollamaAuthBadKey      = "Ollama Cloud rejected the API key. Update OLLAMA_API_KEY or ~/.config/omarchy/agents/ollama.json, or sign in to pi again. Local stats are still shown."
)

func ollamaAPIKey() string {
	if env := firstEnv("OLLAMA_API_KEY"); env != "" {
		return env
	}
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "ollama.json"))
	if k := strings.TrimSpace(Str(cfg["apiKey"])); k != "" {
		return k
	}
	for _, p := range piAuthPaths() {
		if k, _ := readAuthJSONKey(p, []string{"ollama-cloud"}, nil, true); k != "" {
			return k
		}
	}
	return ""
}

func ollamaBalanceLimits(payload any) []map[string]any {
	included, ok := Obj(payload)["included"].(map[string]any)
	if !ok {
		return nil
	}
	var out []map[string]any
	for _, sp := range []struct{ key, label string }{
		{"session", "Session (5-hour)"},
		{"weekly", "Weekly (7-day)"},
	} {
		win, ok := included[sp.key].(map[string]any)
		if !ok {
			continue
		}
		if rem, ok := strictFloat(win["remaining_percent"]); ok && rem >= 0 {
			out = append(out, limitWindow(sp.label, 1.0-math.Min(1.0, rem/100.0), validISO(win["resets_at"])))
		}
	}
	bal, bOK := strictFloat(included["balance_usd"])
	allow, aOK := strictFloat(included["allowance_usd"])
	if bOK && aOK && allow > 0 {
		w := limitWindow("Included credits", (allow-bal)/allow, validISO(Obj(included["period"])["until"]))
		w["title"] = "Monthly"
		out = append(out, w)
	}
	return out
}

func ollamaBalance(payload any) ([]map[string]any, map[string]any) {
	limits := ollamaBalanceLimits(payload)
	rem, ok := strictFloat(Obj(Obj(payload)["purchased"])["balance_usd"])
	// Hide empty purchased credits alongside plan limits, but keep zero when it's the only reading.
	if !ok || rem < 0 || (rem == 0 && len(limits) > 0) {
		return limits, nil
	}
	return limits, map[string]any{"remaining": rem, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": false}
}

func ollamaProbePlan(key string) (string, bool) {
	raw, err := OpenJSON("POST", ollamaMeEndpoint, map[string]string{
		"Authorization": "Bearer " + key,
		"Accept":        "application/json",
	}, nil, 10*time.Second, HTTPBodyLimit)
	if err != nil {
		return "", false
	}
	m := Obj(raw)
	plan := strings.TrimSpace(Str(m["plan"]))
	if plan == "" {
		plan = strings.TrimSpace(Str(m["Plan"]))
	}
	if len(plan) > 64 {
		plan = plan[:64]
	}
	if plan != "" {
		plan = strings.ToUpper(plan[:1]) + plan[1:]
	}
	return plan, true
}

func collectOllama(opts CollectOptions) map[string]any {
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "ollama.json"))
	modelPrefix := strings.ToLower(strings.TrimSpace(Str(cfg["modelPrefix"])))
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)

	match := RoutedMatch()
	match["modelPrefix"] = modelPrefix

	stats, _ := CachedScan("ollama", sharedStoreSources(), maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool {
			return provider == "ollama-cloud" || (provider == "ollama" && CloudModel(model))
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "ollama", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, dbRows, routedRows} {
			for _, r := range list {
				m := cmp.Or(r.Model, "ollama")
				if before, _, hasColon := strings.Cut(m, ":"); hasColon {
					m = before
				}
				if modelPrefix != "" && !strings.HasPrefix(strings.ToLower(m), modelPrefix) {
					continue
				}
				st.AddRow(r, m)
			}
		}
		return st.SnapshotWithSpend(), piOK && dbOK && routedOK
	}, match)

	hasStats := hasModelUsage(stats)
	key := ollamaAPIKey()
	rec := BaseRecord("ollama", "Ollama Cloud", map[string]any{"hasLocalStats": hasStats})
	mergeInto(rec, stats)
	if key == "" && !hasStats {
		return rec
	}

	limits := []map[string]any{}
	var balance map[string]any
	tierLabel, usageStatus, authHelp := "", "", ""
	live, retryAdvised := false, false
	var fetchedAt int64

	if key == "" {
		usageStatus, authHelp = "Waiting for auth", ollamaAuthNoKey
	} else {
		cache, _ := NewLimitsCache("ollama", "limits", key)
		cachedPlan := ""
		var cachedBal map[string]any
		if cache != nil {
			cachedPlan = Str(cache.Data["plan"])
			cachedBal, _ = cache.Data["balance"].(map[string]any)
			if cache.Fresh(opts.Force, ProbeMinIntervalSeconds, cachedBal != nil) {
				limits, tierLabel, live, fetchedAt, balance = cache.Limits, cachedPlan, true, cache.FetchedAt, cachedBal
				goto doneLimits
			}
		}

		keepStale := func(authErr bool) {
			var fb []map[string]any
			if cache != nil {
				fb, _ = cache.Kept()
			}
			if len(fb) > 0 || cachedBal != nil {
				limits, tierLabel, balance = fb, cachedPlan, cachedBal
				if cache != nil {
					fetchedAt = cache.FetchedAt
				}
			}
			if authErr {
				usageStatus = "Sign-in expired"
			} else if len(fb) == 0 && cachedBal == nil {
				usageStatus = "Ollama limits unavailable"
			}
		}

		raw, err := OpenJSON("GET", ollamaBalanceEndpoint, map[string]string{
			"Authorization": "Bearer " + key,
			"Accept":        "application/json",
		}, nil, 10*time.Second, HTTPBodyLimit)
		if err != nil {
			var authErr bool
			authErr, retryAdvised, authHelp = classifyHTTPError(
				err,
				ollamaAuthBadKey,
				"Ollama's balance endpoint returned status %d. Local stats are still shown.",
				"Couldn't reach Ollama's balance endpoint. Retrying shortly. Local stats are still shown.",
				"Ollama's balance endpoint returned an invalid answer. Local stats are still shown.",
			)
			keepStale(authErr)
		} else if out, bal := ollamaBalance(raw); len(out) == 0 && bal == nil {
			authHelp = "Ollama's balance endpoint returned no limits. Local stats are still shown."
			keepStale(false)
		} else {
			plan, pOK := ollamaProbePlan(key)
			if !pOK {
				plan = cachedPlan
			}
			if out == nil {
				out = []map[string]any{}
			}
			if cache != nil {
				fetchedAt = cache.Save(out, true, map[string]any{"plan": plan, "balance": bal})
			} else {
				fetchedAt = NowMs()
			}
			limits, tierLabel, live, balance = out, plan, true, bal
		}
	}

doneLimits:
	rec["ready"] = true
	rec["tierLabel"] = tierLabel
	rec["usageStatusText"] = usageStatus
	rec["authHelpText"] = authHelp
	rec["limits"] = limits
	rec["limitsStale"] = (len(limits) > 0 || balance != nil) && !live
	rec["limitsFetchedAt"] = fetchedAt
	if balance != nil {
		rec["balance"] = balance
	}
	if retryAdvised {
		rec["retryAdvised"] = true
	}
	return rec
}
