package usage

import (
	"fmt"
	"math"
	"os"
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
	if env := strings.TrimSpace(os.Getenv("OLLAMA_API_KEY")); env != "" {
		return env
	}
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "ollama.json"))
	if k := strings.TrimSpace(Str(cfg["apiKey"])); k != "" {
		return k
	}
	for _, p := range []string{
		filepath.Join(piAgentDir(), "auth.json"),
		filepath.Join(homeDir(), ".omp", "agent", "auth.json"),
	} {
		if entry, ok := ReadJSON(p)["ollama-cloud"].(map[string]any); ok {
			k := strings.TrimSpace(Str(entry["key"]))
			if k != "" && !strings.HasPrefix(k, "!") && !strings.HasPrefix(k, "$") {
				return k
			}
		}
	}
	return ""
}

func ollamaResetTime(v any) string {
	s, ok := v.(string)
	if !ok {
		return ""
	}
	s = strings.TrimSpace(s)
	if _, ok := parseISO(s); !ok {
		return ""
	}
	return s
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
			frac := math.Min(1.0, rem/100.0)
			out = append(out, map[string]any{
				"label":    sp.label,
				"percent":  1.0 - frac,
				"resetsAt": ollamaResetTime(win["resets_at"]),
			})
		}
	}
	bal, bOK := strictFloat(included["balance_usd"])
	allow, aOK := strictFloat(included["allowance_usd"])
	if bOK && aOK && allow > 0 {
		resetsAt := ""
		if p, ok := included["period"].(map[string]any); ok {
			resetsAt = ollamaResetTime(p["until"])
		}
		out = append(out, map[string]any{
			"label":    "Included credits",
			"title":    "Monthly",
			"percent":  math.Max(0.0, math.Min(1.0, (allow-bal)/allow)),
			"resetsAt": resetsAt,
		})
	}
	return out
}

func ollamaPurchasedBalance(payload any) map[string]any {
	purchased, ok := Obj(payload)["purchased"].(map[string]any)
	if !ok {
		return nil
	}
	rem, ok := strictFloat(purchased["balance_usd"])
	if !ok || rem <= 0 {
		return nil
	}
	return map[string]any{"remaining": rem, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": false}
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

	sources := append(PiSessionRoots(), OpenCodeDB())
	sources = append(sources, RoutedSources()...)
	match := RoutedMatch()
	match["modelPrefix"] = modelPrefix

	stats, _ := CachedScan("ollama", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		accept := func(provider, model string, entry map[string]any) bool {
			return provider == "ollama-cloud" || (provider == "ollama" && CloudModel(model))
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "ollama", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, dbRows, routedRows} {
			for _, r := range list {
				m := r.Model
				if m == "" {
					m = "ollama"
				}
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
	for k, v := range stats {
		rec[k] = v
	}
	if key == "" && !hasStats {
		return rec
	}

	limits := []map[string]any{}
	var balance map[string]any
	tierLabel := ""
	usageStatus := ""
	authHelp := ""
	live := false
	var fetchedAt int64
	retryAdvised := false

	if key == "" {
		usageStatus = "Waiting for auth"
		authHelp = ollamaAuthNoKey
	} else {
		cache, _ := NewLimitsCache("ollama", "limits", key)
		cachedPlan := ""
		var cachedBal map[string]any
		if cache != nil {
			cachedPlan = Str(cache.Data["plan"])
			if b, ok := cache.Data["balance"].(map[string]any); ok {
				cachedBal = b
			}
			if cache.Fresh(opts.Force, ProbeMinIntervalSeconds, cachedBal != nil) {
				limits = cache.Limits
				tierLabel = cachedPlan
				live = true
				fetchedAt = cache.FetchedAt
				balance = cachedBal
				goto doneLimits
			}
		}

		raw, err := OpenJSON("GET", ollamaBalanceEndpoint, map[string]string{
			"Authorization": "Bearer " + key,
			"Accept":        "application/json",
		}, nil, 10*time.Second, HTTPBodyLimit)
		if err != nil {
			authErr := false
			if he, ok := err.(*HTTPError); ok {
				if he.Status == 401 || he.Status == 403 {
					authErr = true
					authHelp = ollamaAuthBadKey
				} else if he.Status != 0 {
					authHelp = fmt.Sprintf("Ollama's balance endpoint returned status %d. Local stats are still shown.", he.Status)
				} else if he.Transport {
					retryAdvised = true
					authHelp = "Couldn't reach Ollama's balance endpoint. Retrying shortly. Local stats are still shown."
				} else {
					authHelp = "Ollama's balance endpoint returned an invalid answer. Local stats are still shown."
				}
			} else {
				authHelp = "Ollama's balance endpoint returned an invalid answer. Local stats are still shown."
			}
			var fb []map[string]any
			if cache != nil {
				fb = cache.KeptFirst()
			}
			if len(fb) > 0 || cachedBal != nil {
				limits = fb
				tierLabel = cachedPlan
				if cache != nil {
					fetchedAt = cache.FetchedAt
				}
				balance = cachedBal
			}
			if authErr {
				usageStatus = "Sign-in expired"
			} else if len(fb) == 0 && cachedBal == nil {
				usageStatus = "Ollama limits unavailable"
			}
		} else {
			out := ollamaBalanceLimits(raw)
			bal := ollamaPurchasedBalance(raw)
			if len(out) == 0 && bal == nil {
				authHelp = "Ollama's balance endpoint returned no limits. Local stats are still shown."
				var fb []map[string]any
				if cache != nil {
					fb = cache.KeptFirst()
				}
				if len(fb) > 0 || cachedBal != nil {
					limits = fb
					tierLabel = cachedPlan
					if cache != nil {
						fetchedAt = cache.FetchedAt
					}
					balance = cachedBal
				} else {
					usageStatus = "Ollama limits unavailable"
				}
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
				limits = out
				tierLabel = plan
				live = true
				balance = bal
			}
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

func (c *LimitsCache) KeptFirst() []map[string]any {
	fb, _ := c.Kept()
	return fb
}
