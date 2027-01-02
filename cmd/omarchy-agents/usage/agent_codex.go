package usage

import (
	"bufio"
	"bytes"
	"cmp"
	"context"
	"crypto/sha1"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const (
	codexAuthHelp   = "Run `codex login` to authenticate."
	codexAPIKeyHelp = "Signed in with an API key, which has no plan limits."
)

var codexTransportErrors = []string{
	"error sending request",
	"dns error",
	"failed to lookup address",
	"connection refused",
	"connection reset",
	"network is unreachable",
	"timed out",
}

var codexPlanNames = map[string]string{
	"free":                            "Free",
	"go":                              "Go",
	"plus":                            "Plus",
	"pro":                             "Pro 200",
	"prolite":                         "Pro 100",
	"promax":                          "Pro 500",
	"team":                            "Business",
	"self_serve_business_usage_based": "Business",
	"self_serve_business_prolite":     "Business Premium",
	"business":                        "Enterprise",
	"enterprise_cbp_automation":       "Enterprise (Automation)",
	"enterprise_cbp_usage_based":      "Enterprise",
	"ent26":                           "Enterprise",
	"enterprise":                      "Enterprise",
	"edu":                             "Edu",
	"edu_plus":                        "Edu Plus",
	"edu_pro":                         "Edu Pro",
}

func codexPlanName(plan string) string {
	if name, ok := codexPlanNames[plan]; ok {
		return name
	}
	return strings.ReplaceAll(plan, "_", " ")
}

func codexMiseShimsDir() string {
	dataDir := os.Getenv("MISE_DATA_DIR")
	if dataDir == "" {
		dataDir = filepath.Join(DataHome(), "mise")
	}
	return filepath.Join(dataDir, "shims")
}

func codexIsLazyLauncher(path string) bool {
	abs, err := filepath.Abs(path)
	if err == nil && filepath.Dir(abs) == codexMiseShimsDir() {
		return true
	}
	if info, err := os.Lstat(path); err == nil && info.Mode()&os.ModeSymlink != 0 {
		if mise := FindCommand("mise"); mise != "" {
			if resolvePath(path) == resolvePath(mise) {
				return true
			}
		}
	}
	f, err := os.Open(path)
	if err != nil {
		return false
	}
	defer f.Close()
	buf := make([]byte, 4096)
	n, _ := f.Read(buf)
	head := buf[:n]
	return bytes.Contains(head, []byte("mise use")) || bytes.Contains(head, []byte("mise x "))
}

func findCodexBinary() string {
	for _, dir := range filepath.SplitList(runtimePath()) {
		if dir == "" {
			continue
		}
		cand := filepath.Join(dir, "codex")
		if info, err := os.Stat(cand); err == nil && !info.IsDir() && info.Mode()&0111 != 0 && !codexIsLazyLauncher(cand) {
			return cand
		}
	}
	if mise := FindCommand("mise"); mise != "" {
		ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
		defer cancel()
		cmd := exec.CommandContext(ctx, mise, "which", "codex")
		cmd.Env = append(RuntimeEnv(), "MISE_OFFLINE=1")
		out, err := cmd.Output()
		if err == nil {
			resolved := strings.TrimSpace(string(out))
			if resolved != "" && fileExists(resolved) && !codexIsLazyLauncher(resolved) {
				return resolved
			}
		}
	}
	return ""
}

func codexEnvForHome(home string, primary bool) []string {
	base := RuntimeEnv()
	out := make([]string, 0, len(base)+1)
	replacedHome := false
	for _, kv := range base {
		if !primary && strings.HasPrefix(kv, "CODEX_ACCESS_TOKEN=") {
			continue
		}
		if home != "" && strings.HasPrefix(kv, "CODEX_HOME=") {
			out = append(out, "CODEX_HOME="+home)
			replacedHome = true
			continue
		}
		out = append(out, kv)
	}
	if home != "" && !replacedHome {
		out = append(out, "CODEX_HOME="+home)
	}
	return out
}

func envLookup(env []string, key string) string {
	prefix := key + "="
	for i := len(env) - 1; i >= 0; i-- {
		if strings.HasPrefix(env[i], prefix) {
			return env[i][len(prefix):]
		}
	}
	return ""
}

func hasCodexCredentials(home string, env []string) bool {
	if envLookup(env, "CODEX_ACCESS_TOKEN") != "" {
		return true
	}
	cfgPath := filepath.Join(home, "config.toml")
	if _, err := os.Stat(cfgPath); err == nil {
		cfg, err := ReadTOMLFile(cfgPath)
		if err != nil {
			return true
		}
		store := Str(cfg["cli_auth_credentials_store"])
		if store != "" && store != "file" {
			return true
		}
	}
	return fileExists(filepath.Join(home, "auth.json"))
}

func codexAPIKeyLogin(home string, env []string) bool {
	if envLookup(env, "CODEX_ACCESS_TOKEN") != "" {
		return false
	}
	cfgPath := filepath.Join(home, "config.toml")
	if _, err := os.Stat(cfgPath); err == nil {
		cfg, err := ReadTOMLFile(cfgPath)
		if err != nil {
			return false
		}
		store := Str(cfg["cli_auth_credentials_store"])
		if store != "" && store != "file" {
			return false
		}
	}
	auth := ReadJSON(filepath.Join(home, "auth.json"))
	if len(auth) == 0 {
		return false
	}
	if mode, exists := auth["auth_mode"]; exists && mode != nil {
		return mode == "apikey"
	}
	return isTruthy(auth["OPENAI_API_KEY"])
}

func codexLimitWindow(raw any) (map[string]any, int64, bool) {
	win, ok := raw.(map[string]any)
	if !ok {
		return nil, 0, false
	}
	if _, isBool := win["usedPercent"].(bool); isBool {
		return nil, 0, false
	}
	if win["usedPercent"] == nil {
		return nil, 0, false
	}
	used, ok := strictFloat(win["usedPercent"])
	if !ok {
		return nil, 0, false
	}
	mins := Number(win["windowDurationMins"])
	label := "Limit"
	if mins == 10080 {
		label = "Weekly (7-day)"
	} else if mins > 0 && mins%60 == 0 {
		label = fmt.Sprintf("%dh window", mins/60)
	} else if mins > 0 {
		label = fmt.Sprintf("%dm window", mins)
	}
	resetsAt := ""
	if r := Number(win["resetsAt"]); r > 0 {
		resetsAt = FormatISOUTC(time.Unix(r, 0))
	}
	pct := math.Max(0.0, math.Min(1.0, used/100.0))
	return map[string]any{
		"label":    label,
		"percent":  pct,
		"resetsAt": resetsAt,
	}, mins, true
}

func strictFloat(v any) (float64, bool) {
	if v == nil {
		return 0, false
	}
	if _, isBool := v.(bool); isBool {
		return 0, false
	}
	var f float64
	switch x := v.(type) {
	case float64:
		f = x
	case int:
		f = float64(x)
	case int64:
		f = float64(x)
	case string:
		var err error
		f, err = strconv.ParseFloat(strings.TrimSpace(x), 64)
		if err != nil {
			return 0, false
		}
	default:
		return 0, false
	}
	if math.IsNaN(f) || math.IsInf(f, 0) {
		return 0, false
	}
	return f, true
}

func codexWindowTitle(mins int64) string {
	if mins >= 28*24*60 {
		return "Monthly"
	}
	if mins >= 24*60 {
		return "Weekly"
	}
	if mins > 0 {
		return "Session"
	}
	return ""
}

type codexBucket struct {
	id   string
	data map[string]any
}

func codexRateLimitBuckets(result map[string]any) []codexBucket {
	if buckets, ok := result["rateLimitsByLimitId"].(map[string]any); ok {
		var entries []codexBucket
		for k, v := range buckets {
			if m, ok := v.(map[string]any); ok {
				entries = append(entries, codexBucket{id: k, data: m})
			}
		}
		if len(entries) > 0 {
			sort.SliceStable(entries, func(i, j int) bool {
				ci := entries[i].id == "codex"
				cj := entries[j].id == "codex"
				if ci != cj {
					return ci
				}
				return entries[i].id < entries[j].id
			})
			return entries
		}
	}
	if legacy, ok := result["rateLimits"].(map[string]any); ok {
		return []codexBucket{{id: "codex", data: legacy}}
	}
	return nil
}

func codexBucketLimits(buckets []codexBucket) []map[string]any {
	var limits []map[string]any
	for _, b := range buckets {
		general := b.id == "codex" || (len(buckets) == 1 && Str(b.data["limitName"]) == "")
		name := strings.TrimSpace(Str(b.data["limitName"]))
		if name == "" {
			name = b.id
		}
		for _, w := range []any{b.data["primary"], b.data["secondary"]} {
			entry, mins, ok := codexLimitWindow(w)
			if !ok {
				continue
			}
			if !general {
				if span := codexWindowTitle(mins); span != "" {
					entry["title"] = name + " " + span
				} else {
					entry["title"] = name
				}
			}
			limits = append(limits, entry)
		}
	}
	if limits == nil {
		limits = []map[string]any{}
	}
	return limits
}

func codexSpendLimit(raw any) map[string]any {
	snap, ok := raw.(map[string]any)
	if !ok {
		return nil
	}
	capVal, capOK := strictFloat(snap["limit"])
	usedVal, usedOK := strictFloat(snap["used"])
	var share float64
	if capOK && capVal > 0 && usedOK {
		share = usedVal / capVal
	} else {
		rem, remOK := strictFloat(snap["remainingPercent"])
		if !remOK {
			return nil
		}
		share = 1.0 - rem/100.0
	}
	resetsAt := ""
	if r := Number(snap["resetsAt"]); r > 0 {
		resetsAt = FormatISOUTC(time.Unix(r, 0))
	}
	return map[string]any{
		"label":    "Spend limit",
		"percent":  math.Max(0.0, math.Min(1.0, share)),
		"resetsAt": resetsAt,
		"title":    "Spend limit",
	}
}

func codexResetCredits(result map[string]any) map[string]any {
	granted := sliceOfMaps(Obj(result["rateLimitResetCredits"])["credits"])
	var available int
	var minExp int64
	for _, c := range granted {
		if c["status"] == "available" {
			available++
			if exp := Number(c["expiresAt"]); exp > 0 {
				if minExp == 0 || exp < minExp {
					minExp = exp
				}
			}
		}
	}
	if available == 0 {
		return nil
	}
	nextExp := ""
	if minExp > 0 {
		nextExp = FormatISOUTC(time.Unix(minExp, 0))
	}
	return map[string]any{"available": available, "nextExpiresAt": nextExp}
}

const codexStderrMaxBytes = 16 * 1024

// tailBuffer retains up to max trailing bytes written to it.
type tailBuffer struct {
	max int
	buf []byte
}

func (b *tailBuffer) Write(p []byte) (int, error) {
	n := len(p)
	if b.max <= 0 {
		return n, nil
	}
	if n >= b.max {
		b.buf = append(b.buf[:0], p[n-b.max:]...)
		return n, nil
	}
	if len(b.buf)+n > b.max {
		drop := len(b.buf) + n - b.max
		copy(b.buf, b.buf[drop:])
		b.buf = b.buf[:len(b.buf)-drop]
	}
	b.buf = append(b.buf, p...)
	return n, nil
}

func (b *tailBuffer) String() string {
	return string(b.buf)
}

func fetchCodexRPC(home string, primary bool) map[string]any {
	res := map[string]any{
		"limits":          []map[string]any{},
		"tierLabel":       "",
		"usageStatusText": "",
		"authHelpText":    codexAuthHelp,
	}
	env := codexEnvForHome(home, primary)
	codexBin := findCodexBinary()
	if codexBin == "" {
		res["usageStatusText"] = "Codex limits unavailable"
		res["authHelpText"] = "codex not found in PATH"
		return res
	}
	effectiveHome := envLookup(env, "CODEX_HOME")
	if effectiveHome == "" {
		effectiveHome = filepath.Join(homeDir(), ".codex")
	}
	if !hasCodexCredentials(effectiveHome, env) {
		res["usageStatusText"] = "Waiting for auth"
		res["authHelpText"] = codexAuthHelp
		return res
	}
	if codexAPIKeyLogin(effectiveHome, env) {
		res["authHelpText"] = codexAPIKeyHelp
		res["ok"] = true
		return res
	}

	cmd := exec.Command(codexBin, "-c", "features.plugins=false", "-s", "read-only", "-a", "on-request", "app-server")
	cmd.Env = env
	cmd.SysProcAttr = &syscall.SysProcAttr{Setpgid: true}
	cmd.WaitDelay = 1 * time.Second
	stdoutR, stdoutW, err := os.Pipe()
	if err != nil {
		res["usageStatusText"] = "Codex limits unavailable"
		res["authHelpText"] = err.Error()
		return res
	}
	stdin, err := cmd.StdinPipe()
	if err != nil {
		_ = stdoutR.Close()
		_ = stdoutW.Close()
		res["usageStatusText"] = "Codex limits unavailable"
		res["authHelpText"] = err.Error()
		return res
	}
	cmd.Stdout = stdoutW
	stderrBuf := &tailBuffer{max: codexStderrMaxBytes}
	cmd.Stderr = stderrBuf
	if err := cmd.Start(); err != nil {
		_ = stdoutR.Close()
		_ = stdoutW.Close()
		res["usageStatusText"] = "Codex limits unavailable"
		res["authHelpText"] = err.Error()
		return res
	}
	_ = stdoutW.Close()

	// Wait for leader exit without reaping so its PID/PGID stays pinned
	// until we finish signaling -pid and reap via cmd.Wait().
	pid := cmd.Process.Pid
	exited := make(chan struct{})
	go func() {
		waitProcessNoReap(pid)
		close(exited)
	}()
	reaped := false
	reap := func() {
		if reaped {
			return
		}
		reaped = true
		_ = syscall.Kill(-pid, syscall.SIGKILL)
		<-exited
		_ = cmd.Wait()
	}

	// Background goroutine reads stdout lines into a channel so we can select
	// with timeout cleanly and stop promptly when fetchCodexRPC returns.
	type rpcLine struct {
		msg map[string]any
		eof bool
	}
	linesCh := make(chan rpcLine, 16)
	stopReader := make(chan struct{})
	readerDone := make(chan struct{})
	go func() {
		defer close(readerDone)
		scanner := bufio.NewScanner(stdoutR)
		scanner.Buffer(make([]byte, 64*1024), 4*1024*1024)
		for scanner.Scan() {
			var msg map[string]any
			if json.Unmarshal(scanner.Bytes(), &msg) == nil && msg != nil {
				select {
				case linesCh <- rpcLine{msg: msg}:
				case <-stopReader:
					return
				}
			}
		}
		select {
		case linesCh <- rpcLine{eof: true}:
		case <-stopReader:
		}
	}()

	defer func() {
		_ = stdin.Close()
		close(stopReader)
		_ = stdoutR.Close()
		if !reaped {
			select {
			case <-exited:
			default:
				_ = syscall.Kill(-pid, syscall.SIGTERM)
				select {
				case <-exited:
				case <-time.After(1 * time.Second):
				}
			}
			reap()
		}
		<-readerDone
	}()

	sendFrame := func(payload map[string]any, op string) error {
		b, err := json.Marshal(payload)
		if err != nil {
			return err
		}
		if _, err := stdin.Write(append(b, '\n')); err != nil {
			return fmt.Errorf("Codex app-server exited before %s", op)
		}
		return nil
	}

	requestRPC := func(id int, method string, params map[string]any, timeout time.Duration) (map[string]any, bool, error) {
		if params == nil {
			params = map[string]any{}
		}
		if err := sendFrame(map[string]any{"id": id, "method": method, "params": params}, method); err != nil {
			return nil, false, err
		}
		timer := time.NewTimer(timeout)
		defer timer.Stop()
		for {
			select {
			case item := <-linesCh:
				if item.eof {
					return nil, false, fmt.Errorf("Codex app-server exited before %s", method)
				}
				if Number(item.msg["id"]) == int64(id) && item.msg["id"] != nil {
					return item.msg, false, nil
				}
			case <-timer.C:
				return nil, true, fmt.Errorf("Codex app-server did not answer %s", method)
			}
		}
	}

	failRPC := func(timedOut bool, err error) map[string]any {
		res["usageStatusText"] = "Codex limits unavailable"
		if timedOut {
			res["authHelpText"] = err.Error()
			res["transport"] = true
			return res
		}
		// Give process a brief moment to finish writing stderr.
		select {
		case <-exited:
			reap()
		case <-time.After(1 * time.Second):
			msg := strings.TrimSpace(err.Error())
			if len(msg) > 300 {
				msg = msg[:300]
			}
			if msg == "" {
				msg = codexAuthHelp
			}
			res["authHelpText"] = msg
			return res
		}
		rawLines := strings.Split(stderrBuf.String(), "\n")
		var nonEmpty []string
		for _, l := range rawLines {
			if t := strings.TrimSpace(l); t != "" {
				nonEmpty = append(nonEmpty, t)
			}
		}
		if len(nonEmpty) > 0 {
			joined := strings.Join(nonEmpty, " ")
			if len(joined) > 275 {
				joined = joined[len(joined)-275:]
			}
			help := "codex app-server exited: " + joined
			res["authHelpText"] = help
			lower := strings.ToLower(help)
			for _, te := range codexTransportErrors {
				if strings.Contains(lower, te) {
					res["transport"] = true
					break
				}
			}
			return res
		}
		res["authHelpText"] = codexAuthHelp
		return res
	}

	if _, timedOut, err := requestRPC(1, "initialize", map[string]any{"clientInfo": map[string]any{"name": "omarchy-agent-usage", "version": "1"}}, 8*time.Second); err != nil {
		return failRPC(timedOut, err)
	}
	if err := sendFrame(map[string]any{"method": "initialized", "params": map[string]any{}}, "initialized"); err != nil {
		return failRPC(false, err)
	}
	limitsMsg, timedOut, err := requestRPC(2, "account/rateLimits/read", nil, 8*time.Second)
	if err != nil {
		return failRPC(timedOut, err)
	}

	if errObj, ok := limitsMsg["error"].(map[string]any); ok {
		msg := Str(errObj["message"])
		if strings.Contains(strings.ToLower(msg), "auth") {
			res["usageStatusText"] = "Waiting for auth"
			res["authHelpText"] = codexAuthHelp
		} else {
			res["usageStatusText"] = "Codex limits unavailable"
			res["authHelpText"] = msg
		}
		return res
	}

	rpcResult := Obj(limitsMsg["result"])
	buckets := codexRateLimitBuckets(rpcResult)
	if len(buckets) == 0 {
		res["usageStatusText"] = "Codex limits unavailable"
		res["authHelpText"] = "Codex's app-server answered without its rate limits."
		return res
	}
	res["authHelpText"] = ""
	plan := ""
	for _, b := range buckets {
		if p := Str(b.data["planType"]); p != "" {
			plan = p
			break
		}
	}
	if plan == "" {
		plan = Str(Obj(rpcResult["rateLimits"])["planType"])
	}
	if plan == "" {
		if accMsg, _, err := requestRPC(3, "account/read", nil, 2*time.Second); err == nil {
			acc := Obj(Obj(accMsg["result"])["account"])
			plan = Str(acc["planType"])
			if plan == "" {
				plan = Str(acc["type"])
			}
		}
	}
	res["tierLabel"] = codexPlanName(plan)
	limits := codexBucketLimits(buckets)
	for _, b := range buckets {
		if ind, ok := b.data["individualLimit"].(map[string]any); ok {
			if sp := codexSpendLimit(ind); sp != nil {
				limits = append(limits, sp)
			}
			goto afterSpend
		}
	}
	if legacy, ok := rpcResult["rateLimits"].(map[string]any); ok {
		if ind, ok := legacy["individualLimit"].(map[string]any); ok {
			if sp := codexSpendLimit(ind); sp != nil {
				limits = append(limits, sp)
			}
		}
	}
afterSpend:
	res["limits"] = limits
	if creds := codexResetCredits(rpcResult); creds != nil {
		res["resetCredits"] = creds
	}
	res["ok"] = true
	return res
}

func codexSignedInIdentity(home string, primary bool) string {
	if primary {
		if tok := os.Getenv("CODEX_ACCESS_TOKEN"); tok != "" {
			h := sha1.Sum([]byte(tok))
			return "token:" + hex.EncodeToString(h[:])
		}
	}
	cfgPath := filepath.Join(home, "config.toml")
	if _, err := os.Stat(cfgPath); err == nil {
		cfg, err := ReadTOMLFile(cfgPath)
		if err != nil {
			return ""
		}
		if s := Str(cfg["cli_auth_credentials_store"]); s != "" && s != "file" {
			return ""
		}
	}
	tokens := Obj(ReadJSON(filepath.Join(home, "auth.json"))["tokens"])
	claims := Obj(JWTClaims(tokens["id_token"])["https://api.openai.com/auth"])
	workspace := Str(tokens["account_id"])
	user := Str(claims["chatgpt_user_id"])
	if user == "" {
		user = Str(claims["user_id"])
	}
	if workspace != "" && user != "" {
		return workspace + "\n" + user
	}
	return ""
}

func codexSignedInEmail(home string, primary bool) string {
	if primary && os.Getenv("CODEX_ACCESS_TOKEN") != "" {
		return ""
	}
	cfgPath := filepath.Join(home, "config.toml")
	if _, err := os.Stat(cfgPath); err == nil {
		cfg, err := ReadTOMLFile(cfgPath)
		if err != nil {
			return ""
		}
		if s := Str(cfg["cli_auth_credentials_store"]); s != "" && s != "file" {
			return ""
		}
	}
	tokens := Obj(ReadJSON(filepath.Join(home, "auth.json"))["tokens"])
	return Str(JWTClaims(tokens["id_token"])["email"])
}

func codexLimitsCache(home string, primary bool) *LimitsCache {
	if home == "" {
		home = CodexHome()
	}
	id := codexSignedInIdentity(home, primary)
	if id == "" {
		return nil
	}
	c, err := NewLimitsCache("codex", "limits", home, id)
	if err != nil {
		Warn("limits cache unavailable (" + err.Error() + ")")
		return nil
	}
	return c
}

func codexCollectLimits(home string, force, primary bool) map[string]any {
	cache := codexLimitsCache(home, primary)
	var fallback []map[string]any
	var fetchedAtMs int64
	if cache != nil {
		fallback, fetchedAtMs = cache.Kept()
	} else {
		fallback = []map[string]any{}
	}
	if cache != nil && cache.Fresh(force, ProbeMinIntervalSeconds, true) {
		res := map[string]any{
			"limits":          fallback,
			"tierLabel":       Str(cache.Data["tierLabel"]),
			"usageStatusText": "",
			"authHelpText":    "",
			"live":            true,
			"fetchedAtMs":     cache.FetchedAt,
		}
		if rc, ok := cache.Data["resetCredits"].(map[string]any); ok {
			res["resetCredits"] = rc
		}
		return res
	}
	rpc := fetchCodexRPC(home, primary)
	ok, _ := rpc["ok"].(bool)
	delete(rpc, "ok")
	transport, _ := rpc["transport"].(bool)
	delete(rpc, "transport")

	var after *LimitsCache
	if cache != nil {
		after = codexLimitsCache(home, primary)
	}
	sameLogin := cache != nil && after != nil && after.Path == cache.Path

	if ok {
		rpc["live"] = true
		if sameLogin {
			extra := map[string]any{"tierLabel": rpc["tierLabel"], "resetCredits": rpc["resetCredits"]}
			rpc["fetchedAtMs"] = cache.Save(sliceOfMaps(rpc["limits"]), false, extra)
		} else {
			rpc["fetchedAtMs"] = NowMs()
		}
		return rpc
	}
	rpc["live"] = false
	rpc["fetchedAtMs"] = int64(0)
	if transport {
		rpc["retryAdvised"] = true
	}
	if len(fallback) > 0 && sameLogin {
		rpc["limits"] = fallback
		rpc["fetchedAtMs"] = fetchedAtMs
		if Str(rpc["tierLabel"]) == "" {
			rpc["tierLabel"] = Str(cache.Data["tierLabel"])
		}
		if rpc["usageStatusText"] == "Codex limits unavailable" {
			rpc["usageStatusText"] = ""
		}
	} else if sameLogin && cache.FetchedAt > 0 {
		if Str(rpc["tierLabel"]) == "" {
			rpc["tierLabel"] = Str(cache.Data["tierLabel"])
		}
		if rpc["usageStatusText"] == "Codex limits unavailable" {
			rpc["usageStatusText"] = ""
			rpc["authHelpText"] = ""
		}
	}
	return rpc
}

func collectCodex(opts CollectOptions) map[string]any {
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	sources := append([]string{homeDir(), CodexHome(), OpenCodeDB()}, PiSessionRoots()...)
	stats, _ := CachedScan("codex", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		piAccept := func(provider, model string, entry map[string]any) bool {
			return provider == "openai-codex" || strings.HasPrefix(Str(entry["api"]), "openai-codex")
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, piAccept, nil)
		for _, r := range piRows {
			m := r.Model
			if m == "" {
				m = "codex"
			}
			st.AddRow(r, m)
		}
		urls, records, codexOK := opts.Snapshot.getCodexData(maxAge > 0, true)
		owners := map[string]bool{}
		for _, rec := range records {
			if rec.Provider != "" && rec.Provider != CodexNativeProvider {
				continue
			}
			for day, models := range rec.Days {
				for model, t := range models {
					ours, cached := owners[model]
					if !cached {
						ours = CodexRouteOwner(CodexNativeProvider, model, urls) == "codex"
						owners[model] = ours
					}
					if !ours {
						continue
					}
					if t[0] > 0 || t[1] > 0 || t[2] > 0 || t[3] > 0 {
						st.Add(day, rec.Session, rec.HasSession, model, t[0], t[1], t[2], t[3], 0, 0)
					}
					if t[4] > 0 {
						st.AddPrompts(day, rec.Session, rec.HasSession, t[4])
					}
				}
			}
		}
		dbAccept := func(provider, model string, entry map[string]any) bool { return provider == "openai" }
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, dbAccept)
		for _, r := range dbRows {
			st.AddRow(r, lastPathSegment(r.Model, "codex"))
		}
		return st.Snapshot(), piOK && codexOK && dbOK
	}, CodexScanMatch())

	registered := RegisteredAccounts("codex")
	accounts, current := collectAccounts(registered, func(_ int, acc map[string]any) map[string]any {
		h := cmp.Or(Str(acc["home"]), filepath.Join(homeDir(), ".codex"))
		primary, _ := acc["primary"].(bool)
		rpc := codexCollectLimits(h, opts.Force, primary)
		extra := map[string]any{"resetCredits": rpc["resetCredits"]}
		if email := codexSignedInEmail(h, primary); email != "" {
			extra["email"] = email
		}
		return AccountEntry(acc, rpc, Str(rpc["tierLabel"]), extra)
	})

	var rpc map[string]any
	var accountName string
	var stale, retry bool
	var fetchedAt int64
	if current != nil {
		rpc = map[string]any{
			"limits":          current["limits"],
			"tierLabel":       current["plan"],
			"usageStatusText": current["usageStatusText"],
			"authHelpText":    current["authHelpText"],
		}
		if rc, ok := current["resetCredits"].(map[string]any); ok && len(rc) > 0 {
			rpc["resetCredits"] = rc
		}
		accountName = Str(current["email"])
		stale, _ = current["stale"].(bool)
		fetchedAt = Stamp(current["fetchedAt"])
		retry, _ = current["retryAdvised"].(bool)
	} else {
		_, codexHomeErr := os.Stat(CodexHome())
		inUse := FindCommand("codex") != "" || findCodexBinary() != "" || codexHomeErr == nil || os.Getenv("CODEX_ACCESS_TOKEN") != "" || Number(stats["totalSessions"]) > 0
		if inUse {
			rpc = codexCollectLimits("", opts.Force, true)
			accountName = codexSignedInEmail(CodexHome(), true)
			live, _ := rpc["live"].(bool)
			delete(rpc, "live")
			fetchedAt = Stamp(rpc["fetchedAtMs"])
			delete(rpc, "fetchedAtMs")
			retry, _ = rpc["retryAdvised"].(bool)
			delete(rpc, "retryAdvised")
			stale = !live
		} else {
			rpc = map[string]any{"limits": []map[string]any{}, "tierLabel": "", "usageStatusText": "", "authHelpText": ""}
		}
	}

	limList := sliceOfMaps(rpc["limits"])
	rec := BaseRecord("codex", "Codex", map[string]any{
		// A business plan can have no limits: there the plan is all a new sign-in has to show.
		"ready":         Number(stats["totalSessions"]) > 0 || len(limList) > 0 || Str(rpc["tierLabel"]) != "" || len(accounts) > 0,
		"hasLocalStats": true,
	})
	mergeInto(rec, stats)
	mergeInto(rec, rpc)
	if accountName != "" {
		rec["accountName"] = accountName
	}
	rec["limitsStale"] = stale
	rec["limitsFetchedAt"] = fetchedAt
	if retry {
		rec["retryAdvised"] = true
	}
	if len(accounts) > 0 {
		rec["accountSwitch"] = registered[0]["switch"]
		rec["accounts"] = accounts
	}
	return rec
}
