package usage

import (
	"encoding/json"
	"fmt"
	"math"
	"net/url"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"time"
)

const (
	fireworksAuthHelp      = "Set FIREWORKS_API_KEY, run `firectl set-api-key`, or sign in to Fireworks in pi or opencode."
	fireworksDefaultBase   = "https://api.fireworks.ai"
	fireworksUncappedSpend = 9999999.0
)

var (
	fireworksDecimalPRe = regexp.MustCompile(`(\d)p(\d)`)
	piEnvRefRe          = regexp.MustCompile(`\$(?:\{([A-Za-z_][A-Za-z0-9_]*)\}|([A-Za-z_][A-Za-z0-9_]*))`)
)

type fireworksErr struct {
	msg       string
	auth      bool
	denied    bool
	transport bool
}

func (e *fireworksErr) Error() string { return e.msg }

func fireworksModelID(row map[string]any) string {
	group := Obj(row["group"])
	raw := Str(group["model_name"])
	if raw == "" {
		raw = Str(row["modelName"])
	}
	if raw == "" {
		raw = "unknown"
	}
	name := lastPathSegment(raw, "unknown")
	// Replace digit + 'p' + digit with digit + '.' + digit (repeat for adjacent pairs).
	for {
		next := fireworksDecimalPRe.ReplaceAllString(name, "$1.$2")
		if next == name {
			return next
		}
		name = next
	}
}

func fireworksRowDate(row map[string]any) string {
	raw := Str(row["startTime"])
	if raw == "" {
		return ""
	}
	if t, ok := parseISOUTC(raw); ok {
		return DateString(t.Local())
	}
	if len(raw) >= 10 {
		if t, err := time.Parse("2006-01-02", raw[:10]); err == nil {
			return t.Format("2006-01-02")
		}
	}
	return ""
}

func fireworksSummarizeUsage(rows []any, today time.Time) map[string]any {
	st := NewStatsForDate(today)
	for _, rawItem := range rows {
		raw, ok := rawItem.(map[string]any)
		if !ok {
			continue
		}
		day := fireworksRowDate(raw)
		model := fireworksModelID(raw)
		prompt := Number(raw["promptTokens"])
		cached := Number(raw["cachedPromptTokens"])
		if cached > prompt {
			cached = prompt
		}
		var uncached int64
		if _, has := raw["uncachedPromptTokens"]; has {
			uncached = Number(raw["uncachedPromptTokens"])
		} else {
			uncached = prompt - cached
			if uncached < 0 {
				uncached = 0
			}
		}
		output := Number(raw["completionTokens"])
		st.Add(day, "", false, model, uncached, output, cached, 0, 0, 0)
	}
	snap := st.Snapshot()
	return map[string]any{
		"todayTotalTokens":   snap["todayTotalTokens"],
		"todayTokensByModel": snap["todayTokensByModel"],
		"recentDays":         snap["recentDays"],
		"activeDays":         snap["activeDays"],
		"activeDates":        snap["activeDates"],
		"modelUsage":         snap["modelUsage"],
	}
}

func resolvePiKey(raw any) string {
	key := strings.TrimSpace(Str(raw))
	if key == "" || strings.HasPrefix(key, "!") {
		return ""
	}
	key = strings.ReplaceAll(key, "$$", "\x00")
	key = strings.ReplaceAll(key, "$!", "\x01")
	unresolved := false
	key = piEnvRefRe.ReplaceAllStringFunc(key, func(m string) string {
		sub := piEnvRefRe.FindStringSubmatch(m)
		name := sub[1]
		if name == "" {
			name = sub[2]
		}
		val := os.Getenv(name)
		if val == "" {
			unresolved = true
		}
		return val
	})
	if unresolved {
		return ""
	}
	key = strings.ReplaceAll(key, "\x00", "$")
	key = strings.ReplaceAll(key, "\x01", "!")
	return key
}

func fireworksINIValue(v string) string {
	v = strings.TrimSpace(v)
	if len(v) >= 2 && (v[0] == '\'' || v[0] == '"') && v[len(v)-1] == v[0] {
		return strings.TrimSpace(v[1 : len(v)-1])
	}
	return v
}

func fireworksCredentials(authPath string) (apiKey, accountID string) {
	return fireworksCredentialsWithSnap(nil, authPath)
}

func fireworksCredentialsWithSnap(snap *SharedSnapshot, authPath string) (apiKey, accountID string) {
	var fileKey, fileAcc string
	if sections := ParseINIOrdered(authPath); len(sections) > 0 {
		keyOf := func(vals map[string]string) string {
			if k := fireworksINIValue(vals["api_key"]); k != "" {
				return k
			}
			return fireworksINIValue(vals["api-key"])
		}
		accOf := func(vals map[string]string) string {
			if a := fireworksINIValue(vals["account_id"]); a != "" {
				return a
			}
			return fireworksINIValue(vals["account-id"])
		}
		// [DEFAULT] first, then sections in file order, pairing key and account ID
		// deterministically (sections inherit [DEFAULT]'s account_id like configparser;
		// if [DEFAULT] sets api_key without account_id, fall back to the first section's account_id).
		defaultAcc := accOf(sections[0].Values)
		fromDefault := false
		if k := keyOf(sections[0].Values); k != "" {
			fileKey = k
			fileAcc = defaultAcc
			fromDefault = true
		} else {
			for _, sec := range sections[1:] {
				if k := keyOf(sec.Values); k != "" {
					fileKey = k
					fileAcc = accOf(sec.Values)
					if fileAcc == "" {
						fileAcc = defaultAcc
					}
					break
				}
			}
		}
		if (fromDefault || fileKey == "") && fileAcc == "" {
			fileAcc = defaultAcc
			if fileAcc == "" {
				for _, sec := range sections[1:] {
					if a := accOf(sec.Values); a != "" {
						fileAcc = a
						break
					}
				}
			}
		}
	}
	readPi := func(p string) string {
		entry, ok := ReadJSON(p)["fireworks"].(map[string]any)
		if !ok {
			return ""
		}
		if t := entry["type"]; t != nil && t != "api_key" {
			return ""
		}
		return resolvePiKey(entry["key"])
	}
	readOC := func(p string) string {
		entry, ok := ReadJSON(p)["fireworks-ai"].(map[string]any)
		if !ok {
			return ""
		}
		return strings.TrimSpace(Str(entry["key"]))
	}
	for _, fn := range []func() string{
		func() string { return strings.TrimSpace(os.Getenv("FIREWORKS_API_KEY")) },
		func() string { return fileKey },
		func() string { return OpenCodeCredentialKeyWithSnap(snap, "fireworks-ai") },
		func() string { return readPi(filepath.Join(piAgentDir(), "auth.json")) },
		func() string { return readOC(filepath.Join(DataHome(), "opencode", "auth.json")) },
	} {
		if k := fn(); k != "" {
			apiKey = k
			break
		}
	}
	accountID = strings.TrimSpace(os.Getenv("FIREWORKS_ACCOUNT_ID"))
	if accountID == "" {
		accountID = fileAcc
	}
	return apiKey, accountID
}

func fireworksNormalizeAccountID(v string) string {
	s := strings.TrimSpace(v)
	s = strings.TrimPrefix(s, "accounts/")
	return strings.Trim(s, "/")
}

func timezoneName() string {
	tz := strings.TrimSpace(strings.TrimPrefix(firstEnv("TZ"), ":"))
	if tz != "" && !filepath.IsAbs(tz) {
		return tz
	}
	for _, path := range []string{tz, "/etc/localtime"} {
		if path == "" {
			continue
		}
		resolved, err := filepath.EvalSymlinks(path)
		if err != nil {
			resolved = filepath.Clean(path)
		}
		if _, name, ok := strings.Cut(resolved, "/zoneinfo/"); ok && name != "" {
			return name
		}
	}
	return "UTC"
}

func fireworksLocalMidnightUTC(day time.Time) string {
	localMid := time.Date(day.Year(), day.Month(), day.Day(), 0, 0, 0, 0, time.Local)
	return localMid.UTC().Format("2006-01-02T15:04:05Z")
}

type fireworksClient struct {
	apiKey  string
	baseURL string
}

func (c *fireworksClient) request(path string, query url.Values, body map[string]any) (map[string]any, *fireworksErr) {
	u := strings.TrimRight(c.baseURL, "/") + path
	if !TrustedEndpoint(u) {
		return nil, &fireworksErr{msg: "FIREWORKS_API_BASE_URL must use HTTPS (plain HTTP only for loopback)"}
	}
	if len(query) > 0 {
		u += "?" + query.Encode()
	}
	method := "GET"
	var bodyBytes []byte
	if body != nil {
		method = "POST"
		bodyBytes, _ = json.Marshal(body)
	}
	raw, err := OpenJSON(method, u, map[string]string{
		"Authorization": "Bearer " + c.apiKey,
		"Accept":        "application/json",
		"Content-Type":  "application/json",
	}, bodyBytes, 15*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			switch he.Status {
			case 401:
				return nil, &fireworksErr{msg: "Fireworks rejected the API key", auth: true}
			case 403:
				return nil, &fireworksErr{msg: "The Fireworks API key cannot read billing data", denied: true}
			case 404:
				return nil, &fireworksErr{msg: "Fireworks account not found"}
			}
			if he.Status != 0 {
				return nil, &fireworksErr{msg: fmt.Sprintf("Fireworks API returned HTTP %d", he.Status)}
			}
			if he.Transport {
				return nil, &fireworksErr{msg: "Could not reach the Fireworks API", transport: true}
			}
		}
		return nil, &fireworksErr{msg: "Fireworks returned an invalid billing response"}
	}
	decoded, ok := raw.(map[string]any)
	if !ok {
		return nil, &fireworksErr{msg: "Fireworks returned an invalid billing response"}
	}
	return decoded, nil
}

func (c *fireworksClient) discoverAccount() (string, map[string]any, *fireworksErr) {
	payload, err := c.request("/v1/accounts", url.Values{"pageSize": {"100"}}, nil)
	if err != nil {
		return "", nil, err
	}
	rawAccounts := payload["accounts"]
	if rawAccounts == nil {
		return "", nil, &fireworksErr{msg: "No Fireworks account is available for this API key"}
	}
	if _, ok := rawAccounts.([]any); !ok {
		return "", nil, &fireworksErr{msg: "Fireworks returned an invalid billing response"}
	}
	accounts := sliceOfMaps(rawAccounts)
	if len(accounts) == 1 {
		return fireworksNormalizeAccountID(Str(accounts[0]["name"])), accounts[0], nil
	}
	if len(accounts) == 0 {
		return "", nil, &fireworksErr{msg: "No Fireworks account is available for this API key"}
	}
	return "", nil, &fireworksErr{msg: "Set FIREWORKS_ACCOUNT_ID when the API key can access multiple accounts"}
}

func (c *fireworksClient) account(accountID string) (map[string]any, *fireworksErr) {
	return c.request("/v1/accounts/"+url.PathEscape(fireworksNormalizeAccountID(accountID)), nil, nil)
}

func (c *fireworksClient) usage(accountID string, startDay, endDay time.Time) ([]any, *fireworksErr) {
	q := url.Values{
		"startTime": {fireworksLocalMidnightUTC(startDay)},
		"endTime":   {fireworksLocalMidnightUTC(endDay)},
		"usageType": {"SERVERLESS"},
		"timezone":  {timezoneName()},
		"groupBy":   {"model_name"},
	}
	quoted := url.PathEscape(fireworksNormalizeAccountID(accountID))
	var rows []any
	for page := 0; page < 20; page++ {
		payload, err := c.request("/v1/accounts/"+quoted+"/billingUsage", q, nil)
		if err != nil {
			return nil, err
		}
		if rawPage, exists := payload["serverlessCosts"]; exists && rawPage != nil {
			list, ok := rawPage.([]any)
			if !ok {
				return nil, &fireworksErr{msg: "Fireworks returned an invalid billing response"}
			}
			rows = append(rows, list...)
		}
		tok := Str(payload["nextPageToken"])
		if tok == "" {
			break
		}
		q.Set("pageToken", tok)
	}
	return rows, nil
}

func (c *fireworksClient) monthlySpend(accountID string) (map[string]any, *fireworksErr) {
	quoted := url.PathEscape(fireworksNormalizeAccountID(accountID))
	p, err := c.request("/v1/accounts/"+quoted+"/quotas/monthly-spend-usd", nil, nil)
	if err != nil && err.denied {
		return nil, nil
	}
	return p, err
}

func fireworksMoney(v any) (float64, *fireworksErr) {
	m, ok := v.(map[string]any)
	if !ok {
		return 0, &fireworksErr{msg: "Fireworks returned an unreadable cost"}
	}
	uVal := m["units"]
	if uVal == nil {
		uVal = 0.0
	}
	nVal := m["nanos"]
	if nVal == nil {
		nVal = 0.0
	}
	u, uOK := strictFloat(uVal)
	n, nOK := strictFloat(nVal)
	if !uOK || !nOK {
		return 0, &fireworksErr{msg: "Fireworks returned an unreadable cost"}
	}
	amount := u + n/1e9
	if math.IsNaN(amount) || math.IsInf(amount, 0) {
		return 0, &fireworksErr{msg: "Fireworks returned an unreadable cost"}
	}
	return math.Max(0, amount), nil
}

func (c *fireworksClient) dailyCosts(accountID string, now time.Time) ([]float64, *fireworksErr) {
	quoted := url.PathEscape(fireworksNormalizeAccountID(accountID))
	start := time.Date(now.Year(), now.Month(), now.Day(), 0, 0, 0, 0, time.UTC).AddDate(0, 0, -(SpendDays - 1))
	payload, err := c.request("/v1/accounts/"+quoted+"/usageCosts:query", nil, map[string]any{
		"startTime": start.Format("2006-01-02T15:04:05Z"),
		"endTime":   now.UTC().Format("2006-01-02T15:04:05.999999Z"),
		"scope":     "ACCOUNT",
		"groupBy":   []string{"DAY"},
	})
	if err != nil {
		return nil, err
	}
	if rawRows, exists := payload["rows"]; exists && rawRows != nil {
		if _, ok := rawRows.([]any); !ok {
			return nil, &fireworksErr{msg: "Fireworks returned an invalid billing response"}
		}
	}
	days := make([]float64, SpendDays)
	for _, r := range sliceOfMaps(payload["rows"]) {
		dims := Obj(r["dimensions"])
		when, ok := parseISOUTC(Str(dims["startTime"]))
		if !ok {
			continue
		}
		idx := int(when.UTC().Truncate(24*time.Hour).Sub(start).Hours() / 24)
		if idx >= 0 && idx < SpendDays {
			cost, mErr := fireworksMoney(r["subtotal"])
			if mErr != nil {
				return nil, mErr
			}
			days[idx] += cost
		}
	}
	for i, d := range days {
		days[i] = round4(d)
	}
	return days, nil
}

func fireworksCurrentSpend(quota map[string]any, days []float64, through string) (map[string]any, *fireworksErr) {
	if quota == nil {
		quota = map[string]any{"usage": 0.0, "value": 0.0}
	}
	amount, aOK := strictFloat(quota["usage"])
	vVal := quota["value"]
	if vVal == nil {
		vVal = 0.0
	}
	capVal, cOK := strictFloat(vVal)
	if !aOK || !cOK {
		return nil, &fireworksErr{msg: "Fireworks returned an unreadable monthly spend"}
	}
	if capVal <= 0 || capVal >= fireworksUncappedSpend {
		capVal = 0
	}
	var sum float64
	for _, d := range days {
		sum += d
	}
	finalAmt := round4(sum)
	if capVal > 0 {
		finalAmt = math.Max(0, amount)
	}
	return map[string]any{
		"amount":   finalAmt,
		"cap":      capVal,
		"currency": "USD",
		"days":     days,
		"through":  through,
		"utc":      true,
	}, nil
}

func fireworksBaseRecord(overrides map[string]any) map[string]any {
	m := map[string]any{"scope": "account", "hasPromptStats": false}
	for k, v := range overrides {
		m[k] = v
	}
	return BaseRecord("fireworks", "Fireworks", m)
}

func collectFireworks(opts CollectOptions) map[string]any {
	authPath := opts.AuthPath
	if authPath == "" {
		authPath = firstEnv("FIREWORKS_AUTH_PATH")
	}
	if authPath == "" {
		authPath = "~/.fireworks/auth.ini"
	}
	authPath = ExpandPath(authPath)
	baseURL := opts.APIBaseURL
	if baseURL == "" {
		baseURL = firstEnv("FIREWORKS_API_BASE_URL")
	}
	if baseURL == "" {
		baseURL = fireworksDefaultBase
	}

	apiKey, accountID := fireworksCredentialsWithSnap(opts.Snapshot, authPath)
	if apiKey == "" {
		return fireworksBaseRecord(nil)
	}
	accountID = fireworksNormalizeAccountID(accountID)

	if opts.CheckKey {
		rec := fireworksBaseRecord(map[string]any{"ready": true})
		client := &fireworksClient{apiKey: apiKey, baseURL: baseURL}
		var err *fireworksErr
		if accountID != "" {
			_, err = client.account(accountID)
		} else {
			_, _, err = client.discoverAccount()
		}
		if err != nil {
			if err.auth {
				rec["usageStatusText"] = "Sign-in expired"
				rec["authHelpText"] = "Fireworks rejected the API key. " + fireworksAuthHelp
			} else {
				rec["usageStatusText"] = "Fireworks unavailable"
				rec["authHelpText"] = err.Error()
			}
		}
		return rec
	}

	usageCache, _ := NewLimitsCache("fireworks", "usage", apiKey)
	spendCache, _ := NewLimitsCache("fireworks", "limits", apiKey)

	cachedPart := func(c *LimitsCache, accID string) map[string]any {
		if c == nil || c.FetchedAt == 0 {
			return nil
		}
		if accID != "" && fireworksNormalizeAccountID(Str(c.Data["accountId"])) != accID {
			return nil
		}
		cp := make(map[string]any, len(c.Data)+1)
		for k, v := range c.Data {
			cp[k] = v
		}
		cp["fetchedAtMs"] = c.FetchedAt
		return cp
	}

	usagePart := cachedPart(usageCache, accountID)
	spendPart := cachedPart(spendCache, accountID)

	usageFresh := usagePart != nil && usageCache != nil && usageCache.Fresh(opts.Force, ScanMaxAge(opts.Force, opts.LimitsOnly), true)
	spendFresh := spendPart != nil && spendCache != nil && spendCache.Fresh(opts.Force, ProbeMinIntervalSeconds, true)

	var errs []*fireworksErr
	failed := map[string]bool{}
	today := time.Now()

	if !(usageFresh && spendFresh) {
		client := &fireworksClient{apiKey: apiKey, baseURL: baseURL}
		var account map[string]any
		var discErr *fireworksErr
		if accountID == "" {
			accountID, account, discErr = client.discoverAccount()
			if discErr == nil {
				if usagePart != nil && fireworksNormalizeAccountID(Str(usagePart["accountId"])) != accountID {
					usagePart, usageFresh = nil, false
				}
				if spendPart != nil && fireworksNormalizeAccountID(Str(spendPart["accountId"])) != accountID {
					spendPart, spendFresh = nil, false
				}
			}
		}
		if discErr != nil {
			errs = append(errs, discErr)
			if !usageFresh {
				failed["usage"] = true
			}
			if !spendFresh {
				failed["spend"] = true
			}
		} else {
			if !usageFresh {
				rows, err := client.usage(accountID, today.AddDate(0, 0, -29), today.AddDate(0, 0, 1))
				if err != nil {
					errs = append(errs, err)
					failed["usage"] = true
				} else {
					if rows == nil {
						rows = []any{}
					}
					extra := map[string]any{"accountId": accountID, "serverlessCosts": rows}
					if usageCache != nil {
						usageCache.Save([]map[string]any{}, true, extra)
						usagePart = usageCache.Data
					} else {
						extra["fetchedAtMs"] = NowMs()
						usagePart = extra
					}
				}
			}
			if !spendFresh {
				now := time.Now().UTC()
				quota, err := client.monthlySpend(accountID)
				if err == nil && quota == nil {
					if sp, ok := Obj(spendPart)["spend"].(map[string]any); ok {
						if capVal, cOK := strictFloat(sp["cap"]); cOK && capVal > 0 && capVal < fireworksUncappedSpend {
							err = &fireworksErr{msg: "The Fireworks API key cannot read billing data", denied: true}
						}
					}
				}
				var days []float64
				if err == nil {
					days, err = client.dailyCosts(accountID, now)
				}
				var spend map[string]any
				if err == nil {
					spend, err = fireworksCurrentSpend(quota, days, now.Format("2006-01-02"))
				}
				var acct map[string]any
				if err == nil {
					if len(account) > 0 {
						acct = account
					} else {
						acct, err = client.account(accountID)
					}
				}
				if err != nil {
					errs = append(errs, err)
					failed["spend"] = true
				} else {
					tier := ""
					if t := Number(acct["ratelimitTier"]); t > 0 {
						tier = fmt.Sprintf("Tier %d", t)
					}
					accName := Str(acct["email"])
					if accName == "" {
						accName = accountID
					}
					extra := map[string]any{"accountId": accountID, "spend": spend, "tierLabel": tier, "accountName": accName}
					if spendCache != nil {
						spendCache.Save([]map[string]any{}, true, extra)
						spendPart = spendCache.Data
					} else {
						extra["fetchedAtMs"] = NowMs()
						spendPart = extra
					}
				}
			}
		}
	}

	rec := fireworksBaseRecord(map[string]any{"ready": true})
	if usagePart != nil {
		rows, _ := usagePart["serverlessCosts"].([]any)
		mergeInto(rec, fireworksSummarizeUsage(rows, today))
		rec["hasLocalStats"] = true
	}
	if spendPart != nil {
		if sp, ok := spendPart["spend"].(map[string]any); ok {
			rec["spend"] = sp
			rec["tierLabel"] = Str(spendPart["tierLabel"])
		}
	}
	accName := Str(Obj(spendPart)["accountName"])
	if accName == "" {
		accName = Str(Obj(spendPart)["accountId"])
	}
	if accName == "" {
		accName = accountID
	}
	if accName != "" {
		rec["accountName"] = accName
	}
	var fetchedAt int64
	for _, p := range []map[string]any{usagePart, spendPart} {
		if p != nil {
			f := Stamp(p["fetchedAtMs"])
			if fetchedAt == 0 || f < fetchedAt {
				fetchedAt = f
			}
		}
	}
	if fetchedAt > 0 {
		rec["limitsFetchedAt"] = fetchedAt
	}
	rec["limitsStale"] = len(failed) > 0
	anyAuth, anyTransport := false, false
	for _, e := range errs {
		if e.auth {
			anyAuth = true
		}
		if e.transport {
			anyTransport = true
		}
	}
	if anyTransport {
		rec["retryAdvised"] = true
	}
	if anyAuth {
		rec["usageStatusText"] = "Sign-in expired"
		rec["authHelpText"] = "Fireworks rejected the API key. " + fireworksAuthHelp
	} else if failed["usage"] && usagePart == nil && len(errs) > 0 {
		rec["usageStatusText"] = "Fireworks unavailable"
		rec["authHelpText"] = errs[0].Error()
	} else if len(errs) > 0 {
		rec["authHelpText"] = errs[0].Error()
	}
	return rec
}
