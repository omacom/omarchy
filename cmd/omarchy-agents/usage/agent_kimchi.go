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
	kimchiAuthHelp       = "Start Kimchi and log in, or set KIMCHI_API_KEY."
	kimchiRejectedHelp   = "Kimchi rejected its API key. Log in again in Kimchi, or update KIMCHI_API_KEY."
	kimchiOutOfCredsHelp = "Kimchi's gateway is rate limiting requests until the account has credits again."
	kimchiSelfHosted     = "self-hosted"
)

var (
	kimchiRegionLLMBase = map[string]string{
		"us": "https://llm.kimchi.dev",
		"eu": "https://llm.eu.kimchi.dev",
	}
	kimchiPlanLabels = map[string]string{
		"community":  "Community",
		"coder":      "Coder",
		"teams":      "Teams",
		"enterprise": "Enterprise",
	}
	kimchiBudgetLabels = map[string]string{
		"API_KEY":           "API key budget",
		"USER":              "Budget",
		"TEAM_PER_USER":     "Team budget",
		"TEAM_POOLED":       "Team pool",
		"ORGANIZATION_SOFT": "Org budget",
		"ORGANIZATION_HARD": "Org budget",
	}
	kimchiCreditsFields = []string{"serverless", "remaining", "has_credits", "hasCredits", "tier", "tier_name", "tierName"}
)

func kimchiUSD(v any) (float64, bool) {
	if v == nil {
		return 0, false
	}
	if _, isBool := v.(bool); isBool {
		return 0, false
	}
	switch x := v.(type) {
	case int:
		return float64(x), true
	case int64:
		return float64(x), true
	case float64:
		if math.IsNaN(x) || math.IsInf(x, 0) {
			return 0, false
		}
		return x, true
	default:
		text := strings.ToLower(Str(v))
		text = strings.ReplaceAll(text, "$", "")
		text = strings.ReplaceAll(text, "usd", "")
		text = strings.ReplaceAll(text, ",", ".")
		text = strings.TrimSpace(text)
		if text == "" {
			return 0, false
		}
		f, err := strconv.ParseFloat(text, 64)
		if err != nil || math.IsNaN(f) || math.IsInf(f, 0) {
			return 0, false
		}
		return f, true
	}
}

func kimchiRoute(provider, model string, entry map[string]any) bool {
	name := strings.ToLower(provider)
	return name == "kimchi" || name == "kimchi-dev" || name == "kimchi-experimental" || strings.HasPrefix(name, "kimchi-dev/")
}

func kimchiGateway() (string, string) {
	cfg := ReadJSON(filepath.Join(homeDir(), ".config", "kimchi", "config.json"))
	key := os.Getenv("KIMCHI_API_KEY")
	if key == "" {
		key = Str(cfg["apiKey"])
	}
	if key == "" {
		key = Str(cfg["api_key"])
	}
	base := os.Getenv("KIMCHI_BASE_URL")
	region := "us"
	for _, raw := range []any{os.Getenv("KIMCHI_REGION"), cfg["region"]} {
		if s, ok := raw.(string); ok {
			v := strings.ToLower(strings.TrimSpace(s))
			if v == "us" || v == "eu" || v == kimchiSelfHosted {
				region = v
				break
			}
		}
	}
	if base == "" && region == kimchiSelfHosted {
		sh := os.Getenv("KIMCHI_SELF_HOSTED_URL")
		if sh == "" {
			sh = Str(cfg["selfHostedUrl"])
		}
		sh = strings.TrimSpace(sh)
		if sh == "" {
			return strings.TrimSpace(key), ""
		}
		base = strings.TrimRight(sh, "/") + "/llm"
	}
	if base == "" {
		base = Str(cfg["llmEndpoint"])
	}
	if base == "" {
		base = kimchiRegionLLMBase[region]
	}
	base = strings.TrimRight(strings.TrimSpace(base), "/")
	if strings.HasSuffix(strings.ToLower(base), "/openai/v1") {
		base = base[:len(base)-len("/openai/v1")]
	}
	return strings.TrimSpace(key), base
}

func kimchiPlanLabel(raw any) string {
	text := strings.ToLower(strings.TrimSpace(Str(raw)))
	text = strings.ReplaceAll(strings.ReplaceAll(text, "_", "-"), " ", "-")
	switch text {
	case "community", "free", "free-tier", "free-slow":
		return kimchiPlanLabels["community"]
	case "starter", "individual":
		return kimchiPlanLabels["coder"]
	case "team":
		return kimchiPlanLabels["teams"]
	}
	for _, p := range []string{"coder", "teams", "enterprise"} {
		if text == p || strings.HasPrefix(text, p+"-") {
			return kimchiPlanLabels[p]
		}
	}
	return Str(raw)
}

func kimchiCreditsPart(data map[string]any) (map[string]any, error) {
	if data == nil {
		return nil, fmt.Errorf("not a credits answer")
	}
	hasAny := false
	for _, f := range kimchiCreditsFields {
		if _, ok := data[f]; ok {
			hasAny = true
			break
		}
	}
	if !hasAny {
		return nil, fmt.Errorf("not a credits answer")
	}
	if data["serverless"] == false {
		return map[string]any{}, nil
	}
	var tier any
	for _, k := range []string{"tier", "tier_name", "tierName"} {
		if v, ok := data[k]; ok {
			tier = v
			break
		}
	}
	part := map[string]any{"tierLabel": kimchiPlanLabel(tier)}
	rem, remOK := kimchiUSD(data["remaining"])
	if remOK && rem >= 0 {
		part["balance"] = map[string]any{
			"remaining": rem,
			"funded":    0.0,
			"spent":     0.0,
			"currency":  "USD",
			"estimated": false,
		}
	}
	var hasCreds any
	for _, k := range []string{"has_credits", "hasCredits"} {
		if v, ok := data[k]; ok {
			hasCreds = v
			break
		}
	}
	if hasCreds == false || (remOK && rem <= 0) {
		part["outOfCredits"] = true
	}
	return part, nil
}

func kimchiPeriodTitle(period map[string]any) string {
	start, sOK := grokParseTime(period["startTime"])
	end, eOK := grokParseTime(period["endTime"])
	if !sOK || !eOK {
		return ""
	}
	days := int(end.Sub(start).Hours() / 24)
	if days >= 27 && days <= 31 {
		return "Monthly"
	}
	if days == 7 {
		return "Weekly"
	}
	return ""
}

func kimchiBudgetPart(data map[string]any) (map[string]any, error) {
	if data == nil {
		return nil, fmt.Errorf("not a budget answer")
	}
	rawBudgets, exists := data["budgets"]
	if !exists {
		return nil, fmt.Errorf("not a budget answer")
	}
	if rawBudgets != nil {
		if _, ok := rawBudgets.([]any); !ok {
			return nil, fmt.Errorf("not a budget answer")
		}
	}
	period := Obj(data["period"])
	resets := ""
	if _, ok := grokParseTime(period["endTime"]); ok {
		resets = Str(period["endTime"])
	}
	title := kimchiPeriodTitle(period)

	type validBudget struct {
		entry map[string]any
		share float64
	}
	var budgets []validBudget
	for _, entry := range sliceOfMaps(rawBudgets) {
		capVal, cOK := kimchiUSD(entry["budgetLimitUsd"])
		spent, sOK := kimchiUSD(entry["totalSpendUsd"])
		if cOK && capVal > 0 && sOK {
			budgets = append(budgets, validBudget{entry: entry, share: spent / capVal})
		}
	}
	shared := len(budgets) > 1
	limits := []map[string]any{}
	for _, b := range budgets {
		label := kimchiBudgetLabels[Str(b.entry["scope"])]
		if label == "" {
			label = "Budget"
		}
		lim := map[string]any{
			"label":    label,
			"percent":  math.Max(0.0, math.Min(1.0, b.share)),
			"resetsAt": resets,
		}
		if title != "" {
			if shared {
				lim["title"] = label + " " + title
			} else {
				lim["title"] = title
			}
		}
		limits = append(limits, lim)
		for _, prov := range sliceOfMaps(b.entry["providerBudgets"]) {
			if !strings.HasSuffix(Str(prov["limitType"]), "CAPPED") {
				continue
			}
			pCap, pcOK := kimchiUSD(prov["budgetLimitUsd"])
			used, uOK := kimchiUSD(prov["usageUsd"])
			name := strings.TrimSpace(Str(prov["provider"]))
			if !(pcOK && pCap > 0 && uOK && name != "") {
				continue
			}
			name = strings.ToUpper(name[:1]) + name[1:]
			pTitle := name + " budget"
			if shared {
				pTitle = fmt.Sprintf("%s budget (%s)", name, label)
			} else if title != "" {
				pTitle = name + " " + title
			}
			limits = append(limits, map[string]any{
				"label":    name + " budget",
				"title":    pTitle,
				"percent":  math.Max(0.0, math.Min(1.0, used/pCap)),
				"resetsAt": resets,
			})
		}
	}
	return map[string]any{"limits": limits}, nil
}

func collectKimchi(opts CollectOptions) map[string]any {
	sessRoot := KimchiSessionsRoot()
	sources := append([]string{sessRoot}, PiSessionRoots()...)
	sources = append(sources, OpenCodeDB())
	sources = append(sources, RoutedSources()...)
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)

	stats, _ := CachedScan("kimchi", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		piRoots := append(PiSessionRoots(), sessRoot)
		piRows, piOK := ScanPiSessions(opts.Snapshot, kimchiRoute, piRoots)
		unnamed := func(provider, model string, entry map[string]any) bool { return provider == "" }
		harnessRows, harnessOK := ScanPiSessions(opts.Snapshot, unnamed, []string{sessRoot})
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, kimchiRoute)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "kimchi", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, harnessRows, dbRows, routedRows} {
			for _, r := range list {
				m := r.Model
				if m == "" {
					m = "kimchi"
				}
				st.AddRow(r, m)
			}
		}
		snap := st.SnapshotWithSpend()
		snap["hasLocalStats"] = len(st.Sessions) > 0
		return snap, piOK && harnessOK && dbOK && routedOK
	}, RoutedMatch())

	billing := map[string]any{
		"tierLabel":       "",
		"limits":          []map[string]any{},
		"usageStatusText": "",
		"authHelpText":    "",
		"limitsStale":     false,
		"limitsFetchedAt": int64(0),
	}
	signedIn := false
	key, base := kimchiGateway()
	if key != "" {
		signedIn = true
		if base == "" {
			billing["usageStatusText"] = "Balance unavailable"
			billing["authHelpText"] = "Kimchi is set to its self-hosted region but names no self-hosted URL. Local Kimchi stats are still shown."
		} else if !TrustedEndpoint(base) {
			billing["usageStatusText"] = "Balance unavailable"
			billing["authHelpText"] = "Kimchi's gateway must use HTTPS (plain HTTP only for loopback). Local Kimchi stats are still shown."
		} else {
			parts := map[string]map[string]any{}
			failed := map[string]bool{}
			rejected, unreachable := false, false

			resources := []struct {
				name  string
				parse func(map[string]any) (map[string]any, error)
			}{
				{"credits", kimchiCreditsPart},
				{"budget", kimchiBudgetPart},
			}
			for _, res := range resources {
				var cache, kept *LimitsCache
				if res.name == "credits" {
					cache, _ = NewLimitsCache("kimchi", "credits", base, key)
					kept = cache
				} else {
					cache, _ = NewLimitsCache("kimchi", "limits", base, key)
					kept = cache
					if cache != nil && len(cache.Data) == 0 {
						if legacy, err := NewLimitsCache("kimchi", "budget", base, key); err == nil {
							kept = legacy
						}
					}
				}
				var cached map[string]any
				if kept != nil && kept.FetchedAt > 0 {
					cached = make(map[string]any, len(kept.Data)+2)
					for k, v := range kept.Data {
						cached[k] = v
					}
					cached["limits"] = kept.Limits
					cached["fetchedAtMs"] = kept.FetchedAt
					if kept.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
						parts[res.name] = cached
						continue
					}
				}
				raw, err := OpenJSON("GET", base+"/v1/"+res.name, map[string]string{
					"Authorization": "Bearer " + key,
					"Accept":        "application/json",
					"User-Agent":    "omarchy-agent-usage-kimchi",
				}, nil, 8*time.Second, HTTPBodyLimit)
				if err != nil {
					if he, ok := err.(*HTTPError); ok {
						if he.Status == 401 || he.Status == 403 {
							rejected = true
						}
						if he.Transport {
							unreachable = true
						}
					}
					failed[res.name] = true
					if cached != nil {
						parts[res.name] = cached
					}
					continue
				}
				m, _ := raw.(map[string]any)
				part, pErr := res.parse(m)
				if pErr != nil {
					failed[res.name] = true
					if cached != nil {
						parts[res.name] = cached
					}
					continue
				}
				lim := sliceOfMaps(part["limits"])
				delete(part, "limits")
				if cache != nil {
					cache.Save(lim, true, part)
					parts[res.name] = cache.Data
				} else {
					part["limits"] = lim
					part["fetchedAtMs"] = NowMs()
					parts[res.name] = part
				}
			}

			credits := Obj(parts["credits"])
			billing["tierLabel"] = Str(credits["tierLabel"])
			if b, ok := credits["balance"].(map[string]any); ok {
				billing["balance"] = b
			}
			lim := sliceOfMaps(Obj(parts["budget"])["limits"])
			if lim == nil {
				lim = []map[string]any{}
			}
			billing["limits"] = lim
			billing["limitsStale"] = len(failed) > 0
			if len(parts) > 0 {
				var minFA int64
				first := true
				for _, p := range parts {
					fa := Stamp(p["fetchedAtMs"])
					if first || fa < minFA {
						minFA = fa
						first = false
					}
				}
				billing["limitsFetchedAt"] = minFA
			}
			if rejected {
				billing["usageStatusText"] = "Sign-in expired"
				billing["authHelpText"] = kimchiRejectedHelp
			} else if credits["outOfCredits"] == true || Str(credits["usageStatusText"]) != "" {
				billing["usageStatusText"] = "Out of credits"
				billing["authHelpText"] = kimchiOutOfCredsHelp
			} else if _, hasCreds := parts["credits"]; !hasCreds {
				billing["usageStatusText"] = "Balance unavailable"
				if unreachable {
					billing["authHelpText"] = "Couldn't reach Kimchi's gateway. Local Kimchi stats are still shown."
				} else {
					billing["authHelpText"] = "Kimchi's gateway didn't return the credits. Local Kimchi stats are still shown."
				}
			}
			if unreachable && !rejected {
				billing["retryAdvised"] = true
			}
		}
	}

	hasLocal := stats["hasLocalStats"] == true
	if !signedIn && hasLocal {
		billing["usageStatusText"] = "Waiting for auth"
		billing["authHelpText"] = kimchiAuthHelp
	}
	rec := BaseRecord("kimchi", "Kimchi", map[string]any{"ready": signedIn || hasLocal})
	for k, v := range billing {
		rec[k] = v
	}
	for k, v := range stats {
		rec[k] = v
	}
	return rec
}
