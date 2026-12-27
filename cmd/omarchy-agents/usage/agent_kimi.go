package usage

import (
	"bufio"
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"math"
	"net/url"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const (
	kimiAuthHelp      = "Set KIMI_API_KEY or sign in to Kimi (run `kimi login`)."
	kimiOAuthClientID = "17e5f671-d194-4dfb-9706-5516cb48c098"
	kimiRefreshSkewS  = 60.0
	kimiLockWait      = 15 * time.Second
	kimiLockStale     = 10.0
	kimiManagedPrefix = "kimi-code/"
)

var kimiProviders = map[string]bool{
	"kimi-coding":           true,
	"kimi-code":             true,
	"kimi-code-plan-global": true,
	"kimi-code-plan-cn":     true,
	"moonshotai":            true,
	"moonshotai-cn":         true,
	"moonshot":              true,
}

var kimiWireMarkers = [][]byte{
	[]byte(`"usage.record"`), []byte(`"turn.prompt"`), []byte(`"turn.steer"`),
	[]byte(`"forked"`), []byte(`"profile.bind"`), []byte(`"llm.request"`),
}

type kimiErr struct {
	msg     string
	retry   bool
	refused bool
	missing bool
}

func (e *kimiErr) Error() string { return e.msg }

func kimiLegacyHome() string {
	if share := strings.TrimSpace(os.Getenv("KIMI_SHARE_DIR")); share != "" {
		if abs, err := filepath.Abs(share); err == nil {
			return abs
		}
		return share
	}
	return filepath.Join(homeDir(), ".kimi")
}

func kimiCodeHome() string {
	if h := os.Getenv("KIMI_CODE_HOME"); h != "" {
		return ExpandPath(h)
	}
	return filepath.Join(homeDir(), ".kimi-code")
}

func kimiCredentialsDir() string {
	if h := os.Getenv("KIMI_CODE_HOME"); h != "" {
		return filepath.Join(ExpandPath(h), "credentials")
	}
	cands := []string{
		filepath.Join(homeDir(), ".kimi-code", "credentials"),
		filepath.Join(kimiLegacyHome(), "credentials"),
	}
	for _, c := range cands {
		if fileExists(filepath.Join(c, "kimi-code.json")) {
			return c
		}
	}
	return cands[0]
}

func kimiUsageURL() string {
	if u := os.Getenv("KIMI_USAGE_URL"); u != "" {
		return u
	}
	base := os.Getenv("KIMI_CODE_BASE_URL")
	if base == "" {
		base = "https://api.kimi.com/coding/v1"
	}
	return strings.TrimRight(base, "/") + "/usages"
}

func kimiTokenURL() string {
	host := os.Getenv("KIMI_CODE_OAUTH_HOST")
	if host == "" {
		host = os.Getenv("KIMI_OAUTH_HOST")
	}
	if host == "" {
		host = "https://auth.kimi.com"
	}
	return strings.TrimRight(host, "/") + "/api/oauth/token"
}

func kimiTrustedURL(rawURL string) (string, bool, error) {
	u, err := url.Parse(rawURL)
	if err != nil {
		return "", false, &kimiErr{msg: "Kimi endpoint URL is invalid"}
	}
	host := strings.ToLower(u.Hostname())
	loopback := host == "localhost" || host == "127.0.0.1" || host == "::1"
	if u.Scheme != "https" && !(loopback && u.Scheme == "http") {
		return "", false, &kimiErr{msg: "Kimi endpoint must use HTTPS"}
	}
	if u.User != nil {
		return "", false, &kimiErr{msg: "Kimi endpoint URL must not contain credentials"}
	}
	trusted := host == "kimi.com" || strings.HasSuffix(host, ".kimi.com") || host == "kimi.ai" || strings.HasSuffix(host, ".kimi.ai")
	return rawURL, trusted, nil
}

func kimiTokenFresh(creds map[string]any) bool {
	if Str(creds["access_token"]) == "" {
		return false
	}
	expVal := creds["expires_at"]
	if expVal == nil {
		return true
	}
	exp, ok := strictFloat(expVal)
	if !ok {
		return false
	}
	return exp == 0 || exp-kimiRefreshSkewS > float64(time.Now().UnixNano())/1e9
}

func kimiRequestRefresh(refreshToken string) (map[string]any, error) {
	u, trusted, err := kimiTrustedURL(kimiTokenURL())
	if err != nil {
		return nil, err
	}
	if !trusted {
		return nil, &kimiErr{msg: "Kimi login endpoint is not trusted"}
	}
	form := url.Values{
		"client_id":     {kimiOAuthClientID},
		"grant_type":    {"refresh_token"},
		"refresh_token": {refreshToken},
	}.Encode()
	raw, err := OpenJSON("POST", u, map[string]string{
		"Content-Type": "application/x-www-form-urlencoded",
	}, []byte(form), 15*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 400 || he.Status == 401 || he.Status == 403 {
				return nil, &kimiErr{msg: "Kimi rejected the sign-in; sign in again with `kimi login`", refused: true}
			}
			if he.Status != 0 {
				return nil, &kimiErr{msg: fmt.Sprintf("Kimi token refresh failed (HTTP %d)", he.Status)}
			}
			if he.Transport {
				return nil, &kimiErr{msg: "Could not reach the Kimi login service", retry: true}
			}
		}
		return nil, &kimiErr{msg: "Kimi returned an invalid token response"}
	}
	decoded, ok := raw.(map[string]any)
	if !ok {
		return nil, &kimiErr{msg: "Kimi returned an invalid token response"}
	}
	accessTok, aOK := decoded["access_token"].(string)
	refreshTok, rOK := decoded["refresh_token"].(string)
	if !aOK || accessTok == "" || !rOK || refreshTok == "" {
		return nil, &kimiErr{msg: "Kimi returned an invalid token response"}
	}
	dur, ok := strictFloat(decoded["expires_in"])
	if !ok || dur <= 0 {
		return nil, &kimiErr{msg: "Kimi returned an invalid token lifetime"}
	}
	return decoded, nil
}

func kimiWithRefreshLock(credDir string, fn func(check func() error) error) error {
	deadline := time.Now().Add(kimiLockWait)
	legacy := credDir == filepath.Join(kimiLegacyHome(), "credentials") && os.Getenv("KIMI_CODE_HOME") == ""
	if legacy {
		_ = os.MkdirAll(credDir, 0700)
		f, err := os.OpenFile(filepath.Join(credDir, "kimi-code.lock"), os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0600)
		if err != nil {
			return &kimiErr{msg: "Kimi sign-in is busy; try again"}
		}
		defer f.Close()
		for {
			err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX|syscall.LOCK_NB)
			if err == nil {
				break
			}
			if time.Now().After(deadline) {
				return &kimiErr{msg: "Kimi sign-in is busy; try again"}
			}
			time.Sleep(100 * time.Millisecond)
		}
		defer syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
		return fn(func() error { return nil })
	}

	lockDir := filepath.Join(filepath.Dir(credDir), "oauth", "kimi-code.lock")
	_ = os.MkdirAll(filepath.Dir(lockDir), 0700)
	for {
		err := os.Mkdir(lockDir, 0700)
		if err == nil {
			break
		}
		if os.IsExist(err) {
			info, lerr := os.Lstat(lockDir)
			if os.IsNotExist(lerr) {
				continue
			}
			blocked := lerr != nil || !info.IsDir()
			if !blocked && time.Since(info.ModTime()).Seconds() > kimiLockStale {
				if os.Remove(lockDir) == nil {
					continue
				}
			}
			if blocked || time.Now().After(deadline) {
				return &kimiErr{msg: "Kimi sign-in is busy; start Kimi and try again"}
			}
			time.Sleep(100 * time.Millisecond)
			continue
		}
		return &kimiErr{msg: "Kimi sign-in is busy; start Kimi and try again"}
	}
	info, err := os.Stat(lockDir)
	if err != nil {
		_ = os.Remove(lockDir)
		return &kimiErr{msg: "Kimi sign-in lock was lost; start Kimi and try again"}
	}
	var ownerIno uint64
	if st, ok := info.Sys().(*syscall.Stat_t); ok {
		ownerIno = uint64(st.Ino)
	}
	stopCh := make(chan struct{})
	lostCh := make(chan struct{})
	check := func() error {
		select {
		case <-lostCh:
			return &kimiErr{msg: "Kimi sign-in lock was lost; start Kimi and try again"}
		default:
		}
		stInfo, err := os.Stat(lockDir)
		if err != nil || !stInfo.IsDir() {
			return &kimiErr{msg: "Kimi sign-in lock was lost; start Kimi and try again"}
		}
		if st, ok := stInfo.Sys().(*syscall.Stat_t); ok && uint64(st.Ino) != ownerIno {
			return &kimiErr{msg: "Kimi sign-in lock was lost; start Kimi and try again"}
		}
		return nil
	}
	doneHB := make(chan struct{})
	go func() {
		defer close(doneHB)
		ticker := time.NewTicker(time.Second)
		defer ticker.Stop()
		for {
			select {
			case <-stopCh:
				return
			case <-ticker.C:
				if check() != nil {
					close(lostCh)
					return
				}
				now := time.Now()
				if os.Chtimes(lockDir, now, now) != nil {
					close(lostCh)
					return
				}
			}
		}
	}()
	defer func() {
		close(stopCh)
		<-doneHB
		if stInfo, err := os.Stat(lockDir); err == nil && stInfo.IsDir() {
			if st, ok := stInfo.Sys().(*syscall.Stat_t); ok && uint64(st.Ino) == ownerIno {
				_ = os.Remove(lockDir)
			}
		}
	}()
	return fn(check)
}

func kimiAPIKey(credDir string, auth map[string]string) (string, error) {
	if key := strings.TrimSpace(os.Getenv("KIMI_API_KEY")); key != "" {
		auth["key"] = key
		return key, nil
	}
	credPath := filepath.Join(credDir, "kimi-code.json")
	creds := ReadJSON(credPath)
	auth["key"] = Str(creds["access_token"])
	if auth["key"] == "" {
		return "", &kimiErr{msg: kimiAuthHelp, missing: true}
	}
	if kimiTokenFresh(creds) {
		return auth["key"], nil
	}
	var refreshed map[string]any
	err := kimiWithRefreshLock(credDir, func(check func() error) error {
		creds = ReadJSON(credPath)
		prevKey := Str(creds["access_token"])
		auth["key"] = prevKey
		if kimiTokenFresh(creds) {
			refreshed = creds
			return nil
		}
		rt := Str(creds["refresh_token"])
		if rt == "" {
			return &kimiErr{msg: "Kimi sign-in expired; sign in again with `kimi login`", refused: true}
		}
		granted, err := kimiRequestRefresh(rt)
		if err != nil {
			return err
		}
		if err := check(); err != nil {
			return err
		}
		latest := ReadJSON(credPath)
		if !matchEqual(latest, creds) {
			auth["key"] = Str(latest["access_token"])
			if kimiTokenFresh(latest) {
				refreshed = latest
				return nil
			}
			return &kimiErr{msg: "Kimi sign-in changed during refresh; try again"}
		}
		expIn := Finite(granted["expires_in"])
		newCreds := make(map[string]any, len(creds)+6)
		for k, v := range creds {
			newCreds[k] = v
		}
		accessTok, _ := granted["access_token"].(string)
		refreshTok, _ := granted["refresh_token"].(string)
		newCreds["access_token"] = accessTok
		if refreshTok != "" {
			newCreds["refresh_token"] = refreshTok
		} else {
			newCreds["refresh_token"] = rt
		}
		newCreds["expires_at"] = float64(time.Now().UnixNano())/1e9 + expIn
		newCreds["expires_in"] = expIn
		if sc, ok := granted["scope"].(string); ok && sc != "" {
			newCreds["scope"] = sc
		} else {
			newCreds["scope"] = Str(creds["scope"])
		}
		if tt, ok := granted["token_type"].(string); ok && tt != "" {
			newCreds["token_type"] = tt
		} else {
			newCreds["token_type"] = "Bearer"
		}
		_ = os.MkdirAll(credDir, 0700)
		_ = os.Chmod(credDir, 0700)
		if err := WritePrivateJSON(credPath, newCreds); err != nil {
			return err
		}
		auth["previous_key"] = prevKey
		auth["key"] = Str(newCreds["access_token"])
		refreshed = newCreds
		return nil
	})
	if err != nil {
		return "", err
	}
	return Str(refreshed["access_token"]), nil
}

func kimiQuota(key string) (map[string]any, error) {
	u, trusted, err := kimiTrustedURL(kimiUsageURL())
	if err != nil {
		return nil, err
	}
	headers := map[string]string{"Accept": "application/json"}
	if trusted {
		headers["Authorization"] = "Bearer " + key
	}
	raw, err := OpenJSON("GET", u, headers, nil, 15*time.Second, HTTPBodyLimit)
	if err != nil {
		if he, ok := err.(*HTTPError); ok {
			if he.Status == 401 || he.Status == 403 {
				remedy := "Sign in again with `kimi login`."
				if strings.TrimSpace(os.Getenv("KIMI_API_KEY")) != "" {
					remedy = "Update or unset KIMI_API_KEY."
				}
				return nil, &kimiErr{msg: "Kimi rejected the credentials. " + remedy, refused: true}
			}
			if he.Status == 404 {
				return nil, &kimiErr{msg: "Kimi usage endpoint not available. Try Kimi for Coding."}
			}
			if he.Status != 0 {
				return nil, &kimiErr{msg: fmt.Sprintf("Kimi API returned HTTP %d", he.Status)}
			}
			if he.Transport {
				return nil, &kimiErr{msg: "Could not reach the Kimi API", retry: true}
			}
		}
		return nil, &kimiErr{msg: "Kimi returned an invalid usage response"}
	}
	decoded, ok := raw.(map[string]any)
	if !ok {
		return nil, &kimiErr{msg: "Kimi returned an empty usage response"}
	}
	_, hasUsages := decoded["usages"]
	_, hasUsage := decoded["usage"]
	_, hasLimits := decoded["limits"]
	if !hasUsages && !hasUsage && !hasLimits {
		return nil, &kimiErr{msg: "Kimi returned an invalid usage response"}
	}
	return decoded, nil
}

func kimiResetAt(detail map[string]any) string {
	for _, key := range []string{"reset_at", "resetAt", "reset_time", "resetTime"} {
		raw := strings.TrimSpace(Str(detail[key]))
		if raw == "" {
			continue
		}
		if asciiDigitsRe.MatchString(raw) {
			ts, err := strconv.ParseInt(raw, 10, 64)
			if err != nil {
				return ""
			}
			if ts <= 0 {
				continue
			}
			if ts < 1_000_000_000_000 {
				ts *= 1000
			}
			return FormatISOUTCZ(time.UnixMilli(ts))
		}
		if t, ok := parseISO(raw); ok {
			return t.UTC().Format("2006-01-02T15:04:05.999999Z")
		}
		return ""
	}
	return ""
}

func kimiToInt(v any) (int64, bool) {
	if v == nil {
		return 0, false
	}
	if _, isBool := v.(bool); isBool {
		return 0, false
	}
	switch x := v.(type) {
	case int:
		return int64(x), true
	case int64:
		return x, true
	case float64:
		if math.IsNaN(x) || math.IsInf(x, 0) {
			return 0, false
		}
		return int64(x), true
	case string:
		n, err := strconv.ParseInt(strings.TrimSpace(x), 10, 64)
		if err != nil {
			return 0, false
		}
		return n, true
	}
	return 0, false
}

func kimiWindowLabel(item, detail, window map[string]any, index int) string {
	for _, k := range []string{"name", "title", "scope"} {
		if v := Str(item[k]); v != "" {
			return v
		}
		if v := Str(detail[k]); v != "" {
			return v
		}
	}
	dur, ok := kimiToInt(window["duration"])
	if !ok {
		dur, ok = kimiToInt(item["duration"])
	}
	if !ok {
		dur, ok = kimiToInt(detail["duration"])
	}
	unit := Str(window["timeUnit"])
	if unit == "" {
		unit = Str(item["timeUnit"])
	}
	if unit == "" {
		unit = Str(detail["timeUnit"])
	}
	if ok && dur > 0 {
		u := strings.ToUpper(unit)
		if strings.Contains(u, "MINUTE") {
			if dur == 300 {
				return "Session (5-hour)"
			}
			return fmt.Sprintf("%dm limit", dur)
		}
		if strings.Contains(u, "HOUR") {
			return fmt.Sprintf("%dh limit", dur)
		}
		if strings.Contains(u, "DAY") {
			if dur == 7 {
				return "Weekly (7-day)"
			}
			return fmt.Sprintf("%dd limit", dur)
		}
		return fmt.Sprintf("%d limit", dur)
	}
	return fmt.Sprintf("Limit #%d", index+1)
}

func kimiLimitRow(detail map[string]any, defaultLabel string) map[string]any {
	limit, lOK := kimiToInt(detail["limit"])
	used, uOK := kimiToInt(detail["used"])
	if !uOK && lOK {
		if rem, rOK := kimiToInt(detail["remaining"]); rOK {
			used, uOK = limit-rem, true
		}
	}
	if !lOK || limit <= 0 || !uOK {
		return nil
	}
	label := Str(detail["name"])
	if label == "" {
		label = Str(detail["title"])
	}
	if label == "" {
		label = defaultLabel
	}
	pct := math.Min(1.0, math.Max(0.0, float64(used)/float64(limit)))
	return map[string]any{"label": label, "percent": pct, "resetsAt": kimiResetAt(detail)}
}

func kimiToLimits(data map[string]any) []map[string]any {
	limits := []map[string]any{}
	if usages, ok := data["usages"].(map[string]any); ok {
		specs := []struct{ key, label string }{
			{"limit_5h", "Session (5-hour)"},
			{"limit_7d", "Weekly limit"},
			{"limit_month_total", "Monthly total"},
			{"limit_month_code", "Monthly code"},
		}
		for _, sp := range specs {
			detail, ok := usages[sp.key].(map[string]any)
			if !ok {
				continue
			}
			ratio, ok := strictFloat(detail["used_ratio"])
			if !ok {
				continue
			}
			row := map[string]any{
				"label":    sp.label,
				"percent":  math.Min(1.0, math.Max(0.0, ratio)),
				"resetsAt": kimiResetAt(detail),
			}
			if sp.key == "limit_month_code" {
				row["title"] = "Code Monthly"
			}
			limits = append(limits, row)
		}
		return limits
	}
	if usage, ok := data["usage"].(map[string]any); ok {
		if row := kimiLimitRow(usage, "Weekly limit"); row != nil {
			limits = append(limits, row)
		}
	}
	for idx, entry := range sliceOfMaps(data["limits"]) {
		detail := entry
		if d, ok := entry["detail"].(map[string]any); ok {
			detail = d
		}
		window := Obj(entry["window"])
		if row := kimiLimitRow(detail, kimiWindowLabel(entry, detail, window, idx)); row != nil {
			limits = append(limits, row)
		}
	}
	return limits
}

// ------------------------------------------------ Kimi Code harness (shared with local)

type kimiRoute struct {
	kind  string
	url   string
	model string
}

func kimiCodeRoutes() map[string]kimiRoute {
	cfg, err := ReadTOMLFile(filepath.Join(kimiCodeHome(), "config.toml"))
	if err != nil {
		return map[string]kimiRoute{}
	}
	providers := Obj(cfg["providers"])
	models := Obj(cfg["models"])
	routes := make(map[string]kimiRoute, len(models))
	for alias, rawM := range models {
		m := Obj(rawM)
		prov := Obj(providers[Str(m["provider"])])
		env := Obj(prov["env"])
		u := ""
		if isTruthy(m["protocol"]) {
			u = Str(m["base_url"])
		}
		if u == "" {
			u = Str(prov["base_url"])
		}
		if u == "" {
			envKeys := make([]string, 0, len(env))
			for k := range env {
				envKeys = append(envKeys, k)
			}
			sort.Strings(envKeys)
			for _, k := range envKeys {
				if strings.HasSuffix(k, "_BASE_URL") {
					u = Str(env[k])
					break
				}
			}
		}
		modelID := Str(m["model"])
		if modelID == "" {
			modelID = alias
		}
		routes[alias] = kimiRoute{kind: Str(prov["type"]), url: strings.TrimSpace(u), model: modelID}
	}
	return routes
}

func kimiRouteOwner(alias string, routes map[string]kimiRoute) string {
	r, ok := routes[alias]
	if !ok {
		if !strings.Contains(alias, "/") || strings.HasPrefix(alias, kimiManagedPrefix) {
			return "kimi"
		}
		return ""
	}
	if r.url != "" {
		return ClaudeCodeOwner(r.model, true, r.url)
	}
	if r.kind == "kimi" {
		return "kimi"
	}
	return ""
}

func KimiHarnessSources() []string {
	return []string{kimiCodeHome()}
}

func KimiHarnessMatch() map[string]any {
	routes := kimiCodeRoutes()
	keys := make([]string, 0, len(routes))
	for k := range routes {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	arr := make([][]any, len(keys))
	for i, k := range keys {
		r := routes[k]
		arr[i] = []any{k, []string{r.kind, r.url, r.model}}
	}
	b, _ := json.Marshal(arr)
	return map[string]any{"kimiCodeRoutes": sha256Hex16(string(b))}
}

type kimiWireRow struct {
	kind   string // "u", "p", "b", "r"
	dedup  string
	day    string
	model  string // or alias for b/r
	counts [4]int64
}

type kimiHarnessSnapshot struct {
	byOwner  map[string][]UsageRow
	complete bool
}

func readKimiWire(path string) (bool, []kimiWireRow, error) {
	f, err := os.Open(path)
	if err != nil {
		return false, nil, err
	}
	defer f.Close()
	forked := false
	var rows []kimiWireRow
	reader := bufio.NewReaderSize(f, 64*1024)
	for {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		matched := false
		for _, m := range kimiWireMarkers {
			if bytes.Contains(raw, m) {
				matched = true
				break
			}
		}
		if matched {
			var rec map[string]any
			if json.Unmarshal(raw, &rec) == nil && rec != nil {
				kind := Str(rec["type"])
				if kind == "forked" {
					forked = true
				} else if (kind == "profile.bind" || kind == "llm.request") && strings.TrimSpace(Str(rec["modelAlias"])) != "" {
					k := "b"
					if kind == "llm.request" {
						k = "r"
					}
					rows = append(rows, kimiWireRow{kind: k, model: strings.TrimSpace(Str(rec["modelAlias"]))})
				} else {
					timeMs := rec["time"]
					var day string
					var dayOK bool
					switch timeMs.(type) {
					case float64, int, int64:
						day, dayOK = LocalDay(timeMs)
					}
					if dayOK {
						if kind == "usage.record" {
							model := strings.TrimSpace(Str(rec["model"]))
							u := Obj(rec["usage"])
							counts := [4]int64{
								TokenCount(u["inputOther"]),
								TokenCount(u["output"]),
								TokenCount(u["inputCacheRead"]),
								TokenCount(u["inputCacheCreation"]),
							}
							if model != "" && counts[0]+counts[1]+counts[2]+counts[3] > 0 {
								dedup := fmt.Sprintf("u:%s:%v:%s:%d:%d:%d:%d", Str(rec["agentId"]), timeMs, model, counts[0], counts[1], counts[2], counts[3])
								rows = append(rows, kimiWireRow{kind: "u", dedup: dedup, day: day, model: model, counts: counts})
							}
						} else if kind == "turn.prompt" || kind == "turn.steer" {
							origin := Obj(rec["origin"])
							okind := Str(origin["kind"])
							if okind == "user" || ((okind == "skill_activation" || okind == "plugin_command") && origin["trigger"] == "user-slash") {
								keyField := "promptId"
								if kind == "turn.steer" {
									keyField = "messageId"
								}
								k := Str(rec[keyField])
								if k == "" {
									k = fmt.Sprintf("%s:%v", Str(rec["agentId"]), timeMs)
								}
								rows = append(rows, kimiWireRow{kind: "p", dedup: "p:" + kind + ":" + k, day: day})
							}
						}
					}
				}
			}
		}
		if err == io.EOF {
			break
		}
		if err != nil {
			return forked, rows, err
		}
	}
	return forked, rows, nil
}

func loadKimiHarnessSnapshot() *kimiHarnessSnapshot {
	snap := &kimiHarnessSnapshot{byOwner: map[string][]UsageRow{}, complete: true}
	routes := kimiCodeRoutes()
	pattern := filepath.Join(kimiCodeHome(), "sessions", "*", "*", "agents", "*", "wire.jsonl")
	matches, _ := filepath.Glob(pattern)
	sort.Strings(matches)
	type wireFile struct {
		forked bool
		path   string
		rows   []kimiWireRow
	}
	var wires []wireFile
	for _, p := range matches {
		forked, rows, err := readKimiWire(p)
		if err != nil {
			Warn("skipping " + p + ": " + err.Error())
			snap.complete = false
			continue
		}
		wires = append(wires, wireFile{forked: forked, path: p, rows: rows})
	}
	sort.SliceStable(wires, func(i, j int) bool {
		return !wires[i].forked && wires[j].forked
	})
	seen := map[string]bool{}
	for _, w := range wires {
		session := filepath.Base(filepath.Dir(filepath.Dir(filepath.Dir(w.path))))
		bound := "kimi"
		unanswered := make([]string, len(w.rows))
		for i, r := range w.rows {
			if r.kind == "b" {
				bound = kimiRouteOwner(r.model, routes)
			}
			unanswered[i] = bound
		}
		requested := false
		answered := ""
		owners := make([]string, len(w.rows))
		for i := len(w.rows) - 1; i >= 0; i-- {
			r := w.rows[i]
			if r.kind == "u" || r.kind == "r" {
				requested = true
				answered = kimiRouteOwner(r.model, routes)
			}
			if requested {
				owners[i] = answered
			} else {
				owners[i] = unanswered[i]
			}
		}
		for i, r := range w.rows {
			if (r.kind != "u" && r.kind != "p") || seen[r.dedup] {
				continue
			}
			seen[r.dedup] = true
			billed := owners[i]
			if billed == "" {
				continue
			}
			if r.kind == "u" {
				snap.byOwner[billed] = append(snap.byOwner[billed], UsageRow{
					Day: r.day, Session: session, HasSession: true,
					Model:       r.model,
					InputTokens: r.counts[0], OutputTokens: r.counts[1],
					CacheRead: r.counts[2], CacheWrite: r.counts[3],
					Prompts: 0,
				})
			} else {
				snap.byOwner[billed] = append(snap.byOwner[billed], UsageRow{
					Day: r.day, Session: session, HasSession: true,
					Prompts: 1,
				})
			}
		}
	}
	return snap
}

func KimiHarnessRows(snap *SharedSnapshot, owner string) ([]UsageRow, bool) {
	var ks *kimiHarnessSnapshot
	if snap != nil {
		snap.kimiOnce.Do(func() {
			snap.withScanSlot(func() {
				snap.kimiSnap = loadKimiHarnessSnapshot()
			})
		})
		ks = snap.kimiSnap
	} else {
		ks = loadKimiHarnessSnapshot()
	}
	return ks.byOwner[owner], ks.complete
}

func collectKimi(opts CollectOptions) map[string]any {
	credDir := kimiCredentialsDir()
	credPath := filepath.Join(credDir, "kimi-code.json")
	sources := append([]string{kimiCodeHome()}, PiSessionRoots()...)
	sources = append(sources, OpenCodeDB())
	sources = append(sources, RoutedSources()...)
	match := RoutedMatch()
	for k, v := range KimiHarnessMatch() {
		match[k] = v
	}
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	stats, _ := CachedScan("kimi", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		codeRows, codeOK := KimiHarnessRows(opts.Snapshot, "kimi")
		for _, r := range codeRows {
			st.AddRow(r, r.Model)
		}
		routedRows, routedOK := ScanRouted(opts.Snapshot, "kimi", maxAge > 0)
		accept := func(provider, model string, entry map[string]any) bool { return kimiProviders[provider] }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		for _, list := range [][]UsageRow{routedRows, piRows, dbRows} {
			for _, r := range list {
				st.AddRow(r, lastPathSegment(r.Model, "kimi"))
			}
		}
		return st.Snapshot(), codeOK && routedOK && piOK && dbOK
	}, match)

	hasCred := func() bool {
		return strings.TrimSpace(os.Getenv("KIMI_API_KEY")) != "" || Str(ReadJSON(credPath)["access_token"]) != ""
	}
	inUse := func() bool {
		if hasCred() || fileExists(credPath) {
			return true
		}
		if h := os.Getenv("KIMI_CODE_HOME"); h != "" {
			return dirExists(ExpandPath(h))
		}
		return dirExists(filepath.Join(homeDir(), ".kimi-code")) || dirExists(kimiLegacyHome())
	}

	if !inUse() && !hasModelUsage(stats) && Number(stats["totalPrompts"]) == 0 {
		return BaseRecord("kimi", "Kimi", nil)
	}

	var cache *LimitsCache
	auth := map[string]string{}
	var rec map[string]any

	key, err := kimiAPIKey(credDir, auth)
	if err == nil && key == "" {
		err = &kimiErr{msg: kimiAuthHelp, missing: true}
	}
	if err == nil {
		cache, _ = NewLimitsCache("kimi", "limits", credPath, kimiUsageURL(), key)
		if cache != nil && cache.FetchedAt == 0 && auth["previous_key"] != "" {
			if prev, perr := NewLimitsCache("kimi", "limits", credPath, kimiUsageURL(), auth["previous_key"]); perr == nil && prev.FetchedAt > 0 {
				_ = WriteJSON(cache.Path, prev.Data)
				cache.Reload()
			}
		}
		if cache != nil && cache.Fresh(opts.Force, ProbeMinIntervalSeconds, true) {
			rec = BaseRecord("kimi", "Kimi", map[string]any{
				"ready":           true,
				"limits":          cache.Limits,
				"limitsFetchedAt": cache.FetchedAt,
			})
		} else {
			var payload map[string]any
			payload, err = kimiQuota(key)
			if err == nil {
				limits := kimiToLimits(payload)
				var fetchedAt int64
				if cache != nil {
					fetchedAt = cache.Save(limits, false, nil)
				} else {
					fetchedAt = NowMs()
				}
				rec = BaseRecord("kimi", "Kimi", map[string]any{
					"ready":           true,
					"limits":          limits,
					"limitsFetchedAt": fetchedAt,
				})
			}
		}
	}
	if err != nil {
		if (cache == nil || cache.FetchedAt == 0) && auth["key"] != "" {
			cache, _ = NewLimitsCache("kimi", "limits", credPath, kimiUsageURL(), auth["key"])
		}
		fallback := []map[string]any{}
		var fetchedAt int64
		if cache != nil {
			fallback, fetchedAt = cache.Kept()
		}
		ke, isKE := err.(*kimiErr)
		helpText := "Kimi usage scan failed"
		if isKE {
			helpText = ke.msg
		}
		status := ""
		if (isKE && ke.missing) || !hasCred() {
			status = "Waiting for auth"
			helpText = kimiAuthHelp
		} else if isKE && ke.refused {
			status = "Sign-in expired"
		} else if len(fallback) == 0 {
			status = "Kimi limits unavailable"
		}
		rec = BaseRecord("kimi", "Kimi", map[string]any{
			"ready":           true,
			"usageStatusText": status,
			"authHelpText":    helpText,
			"limits":          fallback,
			"limitsStale":     len(fallback) > 0,
			"limitsFetchedAt": fetchedAt,
		})
		if isKE && ke.retry {
			rec["retryAdvised"] = true
		}
	}
	for k, v := range stats {
		rec[k] = v
	}
	rec["hasLocalStats"] = hasModelUsage(stats) || Number(stats["totalSessions"]) > 0
	return rec
}
