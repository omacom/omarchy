package usage

import (
	"bufio"
	"bytes"
	"cmp"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"syscall"
	"time"
)

const (
	agyAuthHelp    = "Run `agy` to sign in."
	agyRefusedHelp = "Google refused this Antigravity sign-in. Sign it in again from the panel, or run `agy login`."
)

var (
	agyProbeTimeout  = 30 * time.Second
	agyTierTimeout   = 10 * time.Second
	agyTokenFiles    = []string{filepath.Join(".gemini", "antigravity-cli", "antigravity-oauth-token"), filepath.Join(".gemini", "antigravity-cli", "antigravity-oauth-token-unified")}
	agyKeyringUsers  = []string{"antigravity", "antigravity-unified"}
	agyModelSelRe    = regexp.MustCompile("Model Selection` (?:from .+? )?to (.+?)\\.(?:\\s|$|<)")
	agyModelKeySpace = regexp.MustCompile(`[\s_]+`)
	agyModelKeyParen = regexp.MustCompile(`[()]`)
	agyModelKeyDash  = regexp.MustCompile(`-+`)
)

func agyAppRoot() string {
	if d := os.Getenv("AGY_DIR"); d != "" {
		return d
	}
	return filepath.Join(homeDir(), ".gemini", "antigravity-cli")
}

func agyParseTime(v any) (time.Time, bool) {
	if v == nil {
		return time.Time{}, false
	}
	if _, isBool := v.(bool); isBool {
		return time.Time{}, false
	}
	var parsed time.Time
	var ok bool
	if f, isNum := strictFloat(v); isNum {
		if f <= 0 {
			return time.Time{}, false
		}
		if f > 1e12 {
			f /= 1000.0
		}
		sec := int64(math.Floor(f))
		nsec := int64((f - float64(sec)) * 1e9)
		parsed = time.Unix(sec, nsec).UTC()
		ok = true
	} else {
		s := strings.TrimSpace(Str(v))
		if s == "" {
			return time.Time{}, false
		}
		if t, pOK := parseISOUTC(s); pOK {
			parsed = t.UTC()
			ok = true
		}
	}
	if !ok {
		return time.Time{}, false
	}
	epoch := time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)
	if !parsed.After(epoch) {
		return time.Time{}, false
	}
	return parsed, true
}

func agyLocalDay(v any) string {
	parsed, ok := agyParseTime(v)
	if !ok {
		return ""
	}
	local := parsed.Local()
	if local.Year() < 2000 || local.Year() > 2100 {
		return ""
	}
	return DateString(local)
}

func agyNormalizeTierLabel(name, tierID string) string {
	lowerName := strings.ToLower(name)
	lowerID := strings.ToLower(tierID)
	for _, word := range []string{"ultra", "pro", "free"} {
		if strings.Contains(lowerID, word) || strings.Contains(lowerName, word) {
			return strings.ToUpper(word[:1]) + word[1:]
		}
	}
	if strings.HasPrefix(lowerName, "google ai ") {
		return strings.TrimSpace(name[10:])
	}
	if name != "" {
		return name
	}
	trimmed := strings.ReplaceAll(tierID, "-tier", "")
	if trimmed != "" {
		return strings.ToUpper(trimmed[:1]) + trimmed[1:]
	}
	return ""
}

func agySignInToken(data map[string]any) map[string]any {
	if tok, ok := data["token"].(map[string]any); ok {
		return tok
	}
	return data
}

func agySignInIdentity(data map[string]any) string {
	claims := JWTClaims(data["id_token"])
	email := Str(data["id_token_email"])
	if email == "" {
		email = Str(claims["email"])
	}
	if email != "" {
		return strings.ToLower(email)
	}
	if sub := Str(claims["sub"]); sub != "" {
		return sub
	}
	return Str(agySignInToken(data)["refresh_token"])
}

type agyLoginInfo struct {
	refresh    string
	authMethod string
	email      string
	tier       string
	signIn     string
}

func agyPickSignIn(found []map[string]any) map[string]any {
	if len(found) == 0 {
		return nil
	}
	ids := map[string]bool{}
	for _, entry := range found {
		ids[agySignInIdentity(entry)] = true
	}
	if len(ids) > 1 {
		return nil
	}
	best := found[0]
	rank := func(d map[string]any) (bool, float64) {
		tok := agySignInToken(d)
		hasRT := Str(tok["refresh_token"]) != ""
		var exp float64
		if t, ok := agyParseTime(tok["expiry"]); ok {
			exp = float64(t.UnixNano()) / 1e9
		}
		return hasRT, exp
	}
	bestRT, bestExp := rank(best)
	for _, cand := range found[1:] {
		cRT, cExp := rank(cand)
		if (cRT && !bestRT) || (cRT == bestRT && cExp > bestExp) {
			best, bestRT, bestExp = cand, cRT, cExp
		}
	}
	return best
}

func agyLogin(home string) *agyLoginInfo {
	var found []map[string]any
	if home == "" {
		if stBin := FindCommand("secret-tool"); stBin != "" {
			for _, user := range agyKeyringUsers {
				ctx, cancel := context.WithTimeout(context.Background(), 3*time.Second)
				cmd := exec.CommandContext(ctx, stBin, "lookup", "service", "gemini", "username", user)
				cmd.Env = RuntimeEnv()
				out, err := cmd.Output()
				cancel()
				if err == nil && len(strings.TrimSpace(string(out))) > 0 {
					var entry map[string]any
					if json.Unmarshal(out, &entry) == nil && len(entry) > 0 {
						found = append(found, entry)
					}
				}
			}
		}
	}
	if len(found) == 0 {
		base := home
		if base == "" {
			base = homeDir()
		}
		for _, name := range agyTokenFiles {
			if entry := ReadJSON(filepath.Join(base, name)); len(entry) > 0 {
				found = append(found, entry)
			}
		}
	}
	data := agyPickSignIn(found)
	if data == nil {
		return nil
	}
	tok := agySignInToken(data)
	signInBytes, _ := json.Marshal(data)
	rawTier := strings.TrimSpace(Str(data["user_tier"]))
	if rawTier == "" {
		rawTier = strings.TrimSpace(Str(data["tier_display_name"]))
	}
	tier := ""
	if rawTier != "" {
		tier = agyNormalizeTierLabel(rawTier, "")
	}
	refresh := Str(tok["refresh_token"])
	if refresh == "" {
		refresh = Str(data["refresh_token"])
	}
	method := Str(data["auth_method"])
	if method == "" {
		method = "consumer"
	}
	email := Str(data["id_token_email"])
	if email == "" {
		email = Str(JWTClaims(data["id_token"])["email"])
	}
	return &agyLoginInfo{
		refresh:    refresh,
		authMethod: method,
		email:      email,
		tier:       tier,
		signIn:     string(signInBytes),
	}
}

func agyResetOf(bucket map[string]any) string {
	v := bucket["resetTime"]
	if v == nil || Str(v) == "" {
		v = bucket["reset_time"]
	}
	if t, ok := agyParseTime(v); ok {
		return FormatISOUTC(t)
	}
	return ""
}

func agyUsed(bucket map[string]any) (float64, bool) {
	if bucket["disabled"] == true {
		return 0, false
	}
	rem, hasRem := bucket["remainingFraction"]
	if !hasRem {
		rem, hasRem = bucket["remaining_fraction"]
	}
	amt, hasAmt := bucket["remainingAmount"]
	if !hasAmt {
		amt, hasAmt = bucket["remaining_amount"]
	}
	if rem == nil && amt != nil {
		if _, isBool := amt.(bool); !isBool && (amt == float64(0) || amt == int(0) || amt == "0") {
			return 1.0, true
		}
		return 0, false
	}
	if rem == nil && agyResetOf(bucket) != "" {
		return 1.0, true
	}
	if rem == nil {
		return 0, false
	}
	f, ok := strictFloat(rem)
	if !ok {
		return 0, false
	}
	return round4(math.Max(0.0, math.Min(1.0, 1.0-f))), true
}

func agyExtractLimits(data map[string]any) ([]map[string]any, bool) {
	if data == nil {
		return nil, false
	}
	if _, hasErr := data["error"]; hasErr {
		return nil, false
	}
	if data["groups"] != nil {
		if _, ok := data["groups"].([]any); !ok {
			return nil, false
		}
	}
	if data["buckets"] != nil {
		if _, ok := data["buckets"].([]any); !ok {
			return nil, false
		}
	}
	groups := sliceOfMaps(data["groups"])
	if len(groups) == 0 && data["buckets"] != nil {
		if b, ok := data["buckets"].([]any); ok && len(b) > 0 {
			groups = []map[string]any{{"displayName": "Gemini", "buckets": b}}
		}
	}
	if len(groups) == 0 {
		return []map[string]any{}, true
	}
	geminiIdx := -1
	for i, g := range groups {
		name := Str(g["displayName"])
		if name == "" {
			name = Str(g["name"])
		}
		if strings.Contains(strings.ToLower(name), "gemini") {
			geminiIdx = i
			break
		}
	}
	if geminiIdx >= 0 && groups[geminiIdx]["buckets"] != nil {
		if _, ok := groups[geminiIdx]["buckets"].([]any); !ok {
			return nil, false
		}
	}
	limits := []map[string]any{}
	if geminiIdx >= 0 {
		var session, weekly map[string]any
		for _, b := range sliceOfMaps(groups[geminiIdx]["buckets"]) {
			if _, ok := agyUsed(b); !ok {
				continue
			}
			win := strings.ToLower(Str(b["window"]))
			bid := strings.ToLower(Str(b["bucketId"]))
			if bid == "" {
				bid = strings.ToLower(Str(b["id"]))
			}
			name := strings.ToLower(Str(b["displayName"]))
			if name == "" {
				name = strings.ToLower(Str(b["name"]))
			}
			if win == "5h" || strings.Contains(bid, "5h") || strings.Contains(name, "five") {
				session = b
			} else if win == "weekly" || strings.Contains(bid, "weekly") || strings.Contains(name, "week") {
				weekly = b
			}
		}
		if session != nil {
			u, _ := agyUsed(session)
			limits = append(limits, map[string]any{"label": "Session (5-hour)", "title": "Session", "percent": u, "resetsAt": agyResetOf(session)})
		}
		if weekly != nil {
			u, _ := agyUsed(weekly)
			limits = append(limits, map[string]any{"label": "Weekly (7-day)", "title": "Weekly", "percent": u, "resetsAt": agyResetOf(weekly)})
		}
	}
	for i, g := range groups {
		if i == geminiIdx {
			continue
		}
		gName := strings.TrimSpace(Str(g["displayName"]))
		if gName == "" {
			gName = strings.TrimSpace(Str(g["name"]))
		}
		short := gName
		if strings.Contains(strings.ToLower(gName), "claude") {
			short = "Claude/GPT"
		} else if short == "" {
			short = "3P"
		}
		for _, b := range sliceOfMaps(g["buckets"]) {
			if u, ok := agyUsed(b); ok && u > 0 {
				span := "Session"
				if strings.Contains(strings.ToLower(Str(b["window"])), "week") {
					span = "Weekly"
				}
				title := short + " " + span
				limits = append(limits, map[string]any{"label": title, "title": title, "percent": u, "resetsAt": agyResetOf(b)})
			}
		}
	}
	return limits, true
}

// agyProbeEnv is the environment a background agy runs in: no browser to open,
// and for an account that isn't seated, a scratch HOME holding only its sign-in.
func agyProbeEnv(scratch, signIn string, isolated bool) ([]string, error) {
	noBrowser := filepath.Join(scratch, "bin")
	if err := os.MkdirAll(noBrowser, 0755); err != nil {
		return nil, err
	}
	_ = os.Symlink("/usr/bin/true", filepath.Join(noBrowser, "xdg-open"))

	envMap := map[string]string{}
	for _, kv := range os.Environ() {
		if k, v, ok := strings.Cut(kv, "="); ok {
			envMap[k] = v
		}
	}
	curPath := envMap["PATH"]
	if curPath == "" {
		curPath = "/usr/bin:/bin"
	}
	envMap["PATH"] = noBrowser + string(os.PathListSeparator) + curPath

	if isolated {
		probeHome := filepath.Join(scratch, "home")
		tokPath := filepath.Join(probeHome, agyTokenFiles[0])
		if err := os.MkdirAll(filepath.Dir(tokPath), 0700); err != nil {
			return nil, err
		}
		if err := os.WriteFile(tokPath, []byte(signIn), 0600); err != nil {
			return nil, err
		}
		envMap["HOME"] = probeHome
		envMap["DBUS_SESSION_BUS_ADDRESS"] = "disabled:"
	}
	env := make([]string, 0, len(envMap))
	for k, v := range envMap {
		env = append(env, k+"="+v)
	}
	return env, nil
}

// agyCommand runs agy in a process group of its own, so its children go with it.
func agyCommand(ctx context.Context, agyBin string, env []string, args ...string) *exec.Cmd {
	cmd := exec.CommandContext(ctx, agyBin, args...)
	cmd.Env = env
	cmd.SysProcAttr = &syscall.SysProcAttr{Setpgid: true}
	cmd.Cancel = func() error {
		if cmd.Process == nil {
			return nil
		}
		err := syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL)
		if errors.Is(err, syscall.ESRCH) {
			return os.ErrProcessDone
		}
		return err
	}
	cmd.WaitDelay = 500 * time.Millisecond
	return cmd
}

func agyRunUsage(agyBin, signIn string, isolated bool) ([]map[string]any, string) {
	const authPrompt = "authentication required."
	scratch, err := os.MkdirTemp("", "omarchy-agy-*")
	if err != nil {
		return nil, "error"
	}
	defer os.RemoveAll(scratch)
	env, err := agyProbeEnv(scratch, signIn, isolated)
	if err != nil {
		return nil, "error"
	}
	args := []string{"-p", "/usage", "--output-format", "json", "--log-file", "/dev/null"}
	if isolated {
		args = append(args, "--no-server")
	}

	ctx, cancel := context.WithTimeout(context.Background(), agyProbeTimeout)
	defer cancel()
	cmd := agyCommand(ctx, agyBin, env, args...)
	var stdout, stderr strings.Builder
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	runErr := cmd.Run()
	if cmd.Process != nil {
		// Reap any MCP server children left behind by `agy -p /usage` after agy exits.
		_ = syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL)
	}

	combinedLower := strings.ToLower(stdout.String() + stderr.String())
	if ctx.Err() == context.DeadlineExceeded {
		if strings.Contains(combinedLower, authPrompt) {
			return nil, "auth"
		}
		return nil, "transport"
	}
	if strings.Contains(combinedLower, authPrompt) {
		return nil, "auth"
	}
	rawOut := strings.TrimSpace(stdout.String())
	if rawOut == "" {
		return nil, "error"
	}
	var payload map[string]any
	if json.Unmarshal([]byte(rawOut), &payload) != nil || payload == nil {
		return nil, "error"
	}
	status := strings.ToUpper(Str(payload["status"]))
	if runErr != nil || (status != "" && status != "SUCCESS") {
		errText := strings.ToLower(Str(payload["error"]) + " " + Str(payload["response"]) + " " + stderr.String())
		for _, w := range []string{"auth", "login", "sign in", "sign-in", "eligib", "unauthenticated", "unauthorized", "401", "403"} {
			if strings.Contains(errText, w) {
				return nil, "auth"
			}
		}
		for _, w := range []string{"timeout", "timed out", "connection", "dial", "lookup", "dns", "network", "unreachable", "eof"} {
			if strings.Contains(errText, w) {
				return nil, "transport"
			}
		}
		return nil, "error"
	}
	data, ok := Obj(payload["command"])["data"].(map[string]any)
	if !ok {
		return nil, "error"
	}
	limits, ok := agyExtractLimits(data)
	if !ok {
		return nil, "error"
	}
	return limits, ""
}

// agyRunTier asks agy which plan the account is on. `/usage` leaves it out, but
// agy's ACP server names it when a client authenticates with the kept sign-in.
// Only asked once `/usage` has answered, so that sign-in is known to work.
// Returns "" when agy doesn't say.
func agyRunTier(agyBin, signIn string, isolated bool) string {
	scratch, err := os.MkdirTemp("", "omarchy-agy-*")
	if err != nil {
		return ""
	}
	defer os.RemoveAll(scratch)
	env, err := agyProbeEnv(scratch, signIn, isolated)
	if err != nil {
		return ""
	}

	ctx, cancel := context.WithTimeout(context.Background(), agyTierTimeout)
	defer cancel()
	cmd := agyCommand(ctx, agyBin, env, "acp")
	// agy cancels the request when stdin closes, so it stays open until the
	// answer is in.
	stdin, err := cmd.StdinPipe()
	if err != nil {
		return ""
	}
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		return ""
	}
	if cmd.Start() != nil {
		return ""
	}
	defer func() {
		_ = syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL)
		_ = cmd.Wait()
	}()

	const requests = `{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":1,"clientCapabilities":{}}}
{"jsonrpc":"2.0","id":2,"method":"authenticate","params":{"methodId":"oauth-personal"}}
`
	if _, err := io.WriteString(stdin, requests); err != nil {
		return ""
	}
	decoder := json.NewDecoder(stdout)
	for {
		var message map[string]any
		if decoder.Decode(&message) != nil {
			return ""
		}
		if message["id"] != float64(2) {
			continue
		}
		meta := Obj(Obj(message["result"])["_meta"])
		tier := Obj(Obj(meta["antigravity"])["tier"])
		return agyNormalizeTierLabel(strings.TrimSpace(Str(tier["name"])), strings.TrimSpace(Str(tier["id"])))
	}
}

func agyCollectLimits(entry *agyLoginInfo, agyBin string, force, isolated bool) map[string]any {
	res := map[string]any{
		"limits":          []map[string]any{},
		"tierLabel":       "",
		"accountName":     "",
		"usageStatusText": "",
		"authHelpText":    "",
		"live":            false,
		"fetchedAtMs":     int64(0),
		"retryAdvised":    false,
	}
	if entry == nil {
		res["usageStatusText"] = "Waiting for auth"
		res["authHelpText"] = agyAuthHelp
		return res
	}
	identity := entry.email
	if identity == "" {
		identity = entry.refresh
	}
	var cache *LimitsCache
	if identity != "" {
		cache, _ = NewLimitsCache("agy", "limits", identity)
	}
	tier := entry.tier
	if tier == "" && cache != nil {
		tier = Str(cache.Data["tierLabel"])
	}
	res["tierLabel"] = tier
	res["accountName"] = entry.email
	if cache != nil {
		res["limits"] = cache.Limits
		res["fetchedAtMs"] = cache.FetchedAt
		if cache.Fresh(force, ProbeMinIntervalSeconds, true) {
			res["live"] = true
			return res
		}
	}
	if agyBin == "" {
		res["authHelpText"] = "Install `agy` to read Gemini's limits."
		if len(sliceOfMaps(res["limits"])) == 0 {
			res["usageStatusText"] = "Gemini limits unavailable"
		}
		return res
	}
	limits, errKind := agyRunUsage(agyBin, entry.signIn, isolated)
	if limits != nil {
		if entry.tier == "" {
			if asked := agyRunTier(agyBin, entry.signIn, isolated); asked != "" {
				tier = asked
				res["tierLabel"] = tier
			}
		}
		var fetched int64
		if cache != nil {
			fetched = cache.Save(limits, false, map[string]any{"tierLabel": tier})
		} else {
			fetched = NowMs()
		}
		res["limits"] = limits
		res["live"] = true
		res["fetchedAtMs"] = fetched
	} else if errKind == "auth" {
		res["usageStatusText"] = "Sign-in expired"
		res["authHelpText"] = agyRefusedHelp
	} else {
		transport := errKind == "transport"
		if transport {
			res["authHelpText"] = "Couldn't reach Google's quota service. Retrying shortly."
		} else {
			res["authHelpText"] = "Couldn't read usage from `agy`."
		}
		res["retryAdvised"] = transport
		if len(sliceOfMaps(res["limits"])) == 0 {
			res["usageStatusText"] = "Gemini limits unavailable"
		}
	}
	return res
}

func agyModelKey(name string) string {
	s := agyModelKeyParen.ReplaceAllString(name, " ")
	s = strings.ToLower(strings.TrimSpace(s))
	s = agyModelKeySpace.ReplaceAllString(s, "-")
	s = agyModelKeyDash.ReplaceAllString(s, "-")
	return strings.Trim(s, "-")
}

func agyStepTokens(step map[string]any) ([4]int64, bool) {
	sources := []map[string]any{}
	if u, ok := step["usage"].(map[string]any); ok {
		sources = append(sources, u)
	}
	sources = append(sources, step)
	for _, src := range sources {
		_, hasP := src["prompt_token_count"]
		_, hasC := src["candidates_token_count"]
		if hasP || hasC {
			prompt := Number(src["prompt_token_count"])
			cached := Number(src["cached_content_token_count"])
			if cached > prompt {
				cached = prompt
			}
			output := Number(src["candidates_token_count"]) + Number(src["thoughts_token_count"])
			return [4]int64{prompt - cached, output, cached, 0}, true
		}
		for _, k := range []string{"input_tokens", "output_tokens", "cache_read_tokens", "cache_write_tokens"} {
			if _, ok := src[k]; ok {
				return [4]int64{
					Number(src["input_tokens"]),
					Number(src["output_tokens"]),
					Number(src["cache_read_tokens"]),
					Number(src["cache_write_tokens"]),
				}, true
			}
		}
	}
	return [4]int64{}, false
}

func agySessionRoots() []string {
	roots := PiSessionRoots()
	openclaw := os.Getenv("OPENCLAW_STATE_DIR")
	if openclaw == "" {
		openclaw = filepath.Join(homeDir(), ".openclaw")
	}
	agentsDir := filepath.Join(openclaw, "agents")
	if entries, err := os.ReadDir(agentsDir); err == nil {
		var names []string
		for _, e := range entries {
			if e.IsDir() {
				names = append(names, e.Name())
			}
		}
		sort.Strings(names)
		for _, n := range names {
			roots = append(roots, filepath.Join(agentsDir, n, "sessions"))
		}
	}
	return CanonicalRoots(roots)
}

func collectAgy(opts CollectOptions) (map[string]any, error) {
	root := agyAppRoot()
	sessRoots := agySessionRoots()
	sources := append([]string{root, OpenCodeDB()}, sessRoots...)
	stats, _ := CachedScan("agy", sources, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		complete := true
		st := NewStats()
		parents := map[string]string{}

		type summaryRow struct {
			convID   string
			modified any
		}
		var summaries []summaryRow
		opts.Snapshot.withScanSlot(func() {
			sumDB := filepath.Join(root, "conversation_summaries.db")
			if fileExists(sumDB) {
				cols, err := sqliteTableColumns(sumDB, "conversation_summaries")
				if err != nil {
					complete = false
				} else {
					parentCol := "NULL"
					if cols["parent_conversation_id"] {
						parentCol = "parent_conversation_id"
					}
					rows, err := sqliteQueryJSON(sumDB, "SELECT conversation_id, last_modified_time, "+parentCol+" AS parent_conversation_id FROM conversation_summaries;", sqliteDefaultTimeout)
					if err != nil {
						complete = false
					} else {
						for _, r := range rows {
							cid := Str(r["conversation_id"])
							pid := Str(r["parent_conversation_id"])
							if cid != "" && pid != "" {
								parents[cid] = pid
							}
							summaries = append(summaries, summaryRow{convID: cid, modified: r["last_modified_time"]})
						}
					}
				}
			}

			sessionOf := func(conv string) string {
				seen := map[string]bool{}
				for {
					p, ok := parents[conv]
					if !ok || seen[conv] {
						break
					}
					seen[conv] = true
					conv = p
				}
				return conv
			}

			histPath := filepath.Join(root, "history.jsonl")
			if data, err := os.ReadFile(histPath); err == nil {
				for _, line := range strings.Split(string(data), "\n") {
					entry := parseJSONMap([]byte(line))
					if entry == nil {
						continue
					}
					day := agyLocalDay(entry["timestamp"])
					if day == "" {
						continue
					}
					conv := Str(entry["conversationId"])
					if conv == "" {
						conv = Str(entry["conversation_id"])
					}
					if conv == "" {
						conv = Str(entry["sessionId"])
					}
					if conv != "" {
						st.AddPrompts(day, sessionOf(conv), true, 1)
					} else {
						st.AddPrompts(day, "", false, 1)
					}
				}
			} else if !os.IsNotExist(err) {
				complete = false
			}

			for _, s := range summaries {
				if s.convID != "" {
					day := ""
					if agyLocalDay(s.modified) == st.Today {
						day = st.Today
					}
					st.AddPrompts(day, sessionOf(s.convID), true, 0)
				}
			}

			matches, _ := filepath.Glob(filepath.Join(root, "brain", "*", ".system_generated", "logs", "transcript.jsonl"))
			agyIdxPath := diskIndexPath("agy-transcripts", resolvePath(root))
			zone := currentZoneKey()
			prevAgyIdx := map[string]agyTranscriptEntry{}
			if !opts.Force {
				prevAgyIdx = loadDiskIndex[agyTranscriptEntry](agyIdxPath, agyTranscriptIndexVersion, zone)
			}
			currAgyIdx := make(map[string]agyTranscriptEntry, len(matches))
			agyIdxDirty := false
			for _, tr := range matches {
				info, err := os.Stat(tr)
				if err != nil {
					complete = false
					continue
				}
				var dev, ino uint64
				if st, ok := info.Sys().(*syscall.Stat_t); ok {
					dev, ino = uint64(st.Dev), uint64(st.Ino)
				}
				size, mtimeNs := info.Size(), info.ModTime().UnixNano()
				if held, ok := prevAgyIdx[tr]; ok && held.Size == size && held.MtimeNs == mtimeNs && held.Dev == dev && held.Ino == ino {
					currAgyIdx[tr] = held
					for _, b := range held.Buckets {
						st.Add(b.Day, "", false, b.Model, b.Counts[0], b.Counts[1], b.Counts[2], b.Counts[3], 0, 0)
					}
					continue
				}
				buckets, err := scanAgyTranscriptFile(tr)
				if err != nil {
					complete = false
					continue
				}
				for _, b := range buckets {
					st.Add(b.Day, "", false, b.Model, b.Counts[0], b.Counts[1], b.Counts[2], b.Counts[3], 0, 0)
				}
				currAgyIdx[tr] = agyTranscriptEntry{Dev: dev, Ino: ino, Size: size, MtimeNs: mtimeNs, Buckets: buckets}
				agyIdxDirty = true
			}
			if complete && (agyIdxDirty || len(currAgyIdx) != len(prevAgyIdx)) {
				saveDiskIndex(agyIdxPath, agyTranscriptIndexVersion, zone, currAgyIdx)
			}
		})

		piAccept := func(provider, model string, entry map[string]any) bool { return provider == "google-antigravity" }
		piRows, piOK := ScanPiSessions(opts.Snapshot, piAccept, sessRoots)
		dbAccept := func(provider, model string, entry map[string]any) bool {
			return strings.HasPrefix(provider, "google") && strings.HasPrefix(model, "antigravity-")
		}
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, dbAccept)
		if !piOK || !dbOK {
			complete = false
		}
		for _, list := range [][]UsageRow{piRows, dbRows} {
			for _, r := range list {
				mk := agyModelKey(r.Model)
				if mk == "" {
					mk = "unknown"
				}
				st.AddRow(r, mk)
			}
		}
		snap := st.Snapshot()
		snap["hasLocalStats"] = Number(snap["totalPrompts"]) > 0 || len(st.Sessions) > 0 || hasModelUsage(snap)
		return snap, complete
	}, nil)

	agyBin := FindCommand("agy")
	var registered []map[string]any
	var entries []*agyLoginInfo
	var seated *agyLoginInfo
	if err := WithAccountsLock("agy", func() {
		registered = RegisteredAccounts("agy")
		for _, acc := range registered {
			where := Str(acc["login"])
			if where == "" {
				where = Str(acc["home"])
			}
			h := ""
			if where != "" && ExpandPath(where) != homeDir() {
				h = ExpandPath(where)
			}
			entries = append(entries, agyLogin(h))
		}
		seated = agyLogin("")
	}); err != nil {
		return nil, fmt.Errorf("failed to lock agy accounts: %w", err)
	}

	accounts, current := collectAccounts(registered, func(i int, acc map[string]any) map[string]any {
		lim := agyCollectLimits(entries[i], agyBin, opts.Force, true)
		email := cmp.Or(Str(lim["accountName"]), Str(acc["email"]))
		return AccountEntry(acc, lim, Str(lim["tierLabel"]), map[string]any{"email": email})
	})

	ready := seated != nil || stats["hasLocalStats"] == true
	var limits map[string]any
	if current != nil {
		stale, _ := current["stale"].(bool)
		limits = map[string]any{
			"limits":          current["limits"],
			"tierLabel":       current["plan"],
			"accountName":     current["email"],
			"usageStatusText": current["usageStatusText"],
			"authHelpText":    current["authHelpText"],
			"live":            !stale,
			"fetchedAtMs":     current["fetchedAt"],
			"retryAdvised":    current["retryAdvised"],
		}
	} else if ready {
		limits = agyCollectLimits(seated, agyBin, opts.Force, false)
	} else {
		limits = map[string]any{
			"limits": []map[string]any{}, "tierLabel": "", "accountName": "",
			"usageStatusText": "", "authHelpText": "", "live": false,
			"fetchedAtMs": int64(0), "retryAdvised": false,
		}
	}

	tier := Str(limits["tierLabel"])
	if tier == "" && seated != nil {
		if seated.authMethod == "enterprise" {
			tier = "Enterprise"
		} else if seated.authMethod == "cloud" || seated.authMethod == "vertex" {
			tier = "Cloud"
		}
	}
	limList := sliceOfMaps(limits["limits"])
	live, _ := limits["live"].(bool)
	retry, _ := limits["retryAdvised"].(bool)
	rec := BaseRecord("agy", "Gemini", map[string]any{
		"ready":           ready,
		"tierLabel":       tier,
		"usageStatusText": Str(limits["usageStatusText"]),
		"authHelpText":    Str(limits["authHelpText"]),
		"limits":          limList,
		"limitsStale":     !live && len(limList) > 0,
		"limitsFetchedAt": Stamp(limits["fetchedAtMs"]),
		"retryAdvised":    retry,
	})
	if an := Str(limits["accountName"]); an != "" {
		rec["accountName"] = an
	}
	if len(accounts) > 0 {
		rec["accountSwitch"] = registered[0]["switch"]
		rec["accounts"] = accounts
	}
	mergeInto(rec, stats)
	return rec, nil
}

const agyTranscriptIndexVersion = 2

type agyTranscriptBucket struct {
	Day    string   `json:"d"`
	Model  string   `json:"m"`
	Counts [4]int64 `json:"c"`
}

type agyTranscriptEntry struct {
	Dev     uint64                `json:"d"`
	Ino     uint64                `json:"i"`
	Size    int64                 `json:"s"`
	MtimeNs int64                 `json:"mt"`
	Buckets []agyTranscriptBucket `json:"b,omitempty"`
}

var agyLineMarkers = [][]byte{
	[]byte("model"),
	[]byte("Model Selection"),
	[]byte("input_tokens"),
	[]byte("output_tokens"),
	[]byte("cache_read_tokens"),
	[]byte("cache_write_tokens"),
	[]byte("prompt_token_count"),
	[]byte("candidates_token_count"),
	[]byte("usage"),
	[]byte("Usage"),
}

func scanAgyTranscriptFile(tr string) ([]agyTranscriptBucket, error) {
	f, err := os.Open(tr)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	reader := bufio.NewReaderSize(f, 64*1024)
	current := ""
	agg := map[[2]string][4]int64{}
	for {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		if err != nil && err != io.EOF {
			return nil, err
		}
		matched := false
		for _, m := range agyLineMarkers {
			if bytes.Contains(raw, m) {
				matched = true
				break
			}
		}
		if matched {
			if step := parseJSONMap(raw); step != nil {
				for _, fld := range []string{"model", "model_name", "model_id"} {
					if sv, ok := step[fld].(string); ok {
						if k := agyModelKey(sv); k != "" {
							current = k
							break
						}
					}
				}
				if content, ok := step["content"].(string); ok && strings.Contains(content, "Model Selection") {
					if m := agyModelSelRe.FindStringSubmatch(content); len(m) == 2 {
						if k := agyModelKey(m[1]); k != "" {
							current = k
						}
					}
				}
				if toks, ok := agyStepTokens(step); ok && (toks[0] != 0 || toks[1] != 0 || toks[2] != 0 || toks[3] != 0) {
					ts := step["created_at"]
					if ts == nil {
						ts = step["timestamp"]
					}
					model := current
					if model == "" {
						model = "unknown"
					}
					key := [2]string{agyLocalDay(ts), model}
					cur := agg[key]
					for i := 0; i < 4; i++ {
						cur[i] += toks[i]
					}
					agg[key] = cur
				}
			}
		}
		if err == io.EOF {
			break
		}
	}
	buckets := make([]agyTranscriptBucket, 0, len(agg))
	for k, c := range agg {
		buckets = append(buckets, agyTranscriptBucket{Day: k[0], Model: k[1], Counts: c})
	}
	return buckets, nil
}
