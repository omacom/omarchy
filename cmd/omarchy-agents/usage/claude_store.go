package usage

import (
	"bufio"
	"bytes"
	"crypto/sha1"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"io/fs"
	"math"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

var claudeCodeModelOwners = []struct {
	prefix string
	owner  string
}{
	{"glm-", "zai"},
	{"minimax-", "minimax"},
	{"deepseek-", "deepseek"},
	{"kimi-", "kimi"},
	{"moonshot", "kimi"},
	{"hf:", "synthetic"},
	{"syn:", "synthetic"},
}

func ClaudeCodeDir() string {
	dir := os.Getenv("CLAUDE_CONFIG_DIR")
	if dir == "" {
		dir = "~/.claude"
	}
	return ExpandAbs(dir)
}

func ClaudeCodeBaseURL(claudeDir string) string {
	if claudeDir == "" {
		claudeDir = ClaudeCodeDir()
	}
	settings := ReadJSON(filepath.Join(claudeDir, "settings.json"))
	if env, ok := settings["env"].(map[string]any); ok {
		if v := strings.TrimSpace(Str(env["ANTHROPIC_BASE_URL"])); v != "" {
			return v
		}
	}
	return strings.TrimSpace(os.Getenv("ANTHROPIC_BASE_URL"))
}

func ClaudeCodeEndpoint(baseURL string) string {
	host := URLHost(baseURL)
	if host == "" || host == "anthropic.com" || strings.HasSuffix(host, ".anthropic.com") {
		return ""
	}
	if owner := EndpointOwner(baseURL); owner != "" {
		return owner
	}
	return "other"
}

// ClaudeCodeOwner returns the collector that owns a Claude Code reply by model
// (hasModel=false for unanswered prompt) while sent to baseURL, or "" for none.
func ClaudeCodeOwner(model string, hasModel bool, baseURL string) string {
	ep := ClaudeCodeEndpoint(baseURL)
	if ep != "" && ep != "local" && ep != "other" {
		return ep
	}
	name := ""
	if hasModel {
		name = strings.ToLower(model)
	}
	if CloudModel(name) {
		return "ollama"
	}
	if !hasModel || strings.Contains(name, "claude") {
		return "claude"
	}
	if ep == "local" {
		return "local"
	}
	if ep == "other" {
		return ""
	}
	for _, mo := range claudeCodeModelOwners {
		if strings.HasPrefix(name, mo.prefix) {
			return mo.owner
		}
	}
	return ""
}

func ClaudeCodeScanMatch(claudeDir string) map[string]any {
	return map[string]any{
		"claudeCodeEndpoint": ClaudeCodeEndpoint(ClaudeCodeBaseURL(claudeDir)),
	}
}

const claudeCodeIndexHeadBytes = 4096

var claudeCodeMachinePrompts = []string{
	"<task-notification>", "<local-command-stdout>", "<local-command-stderr>", "<local-command-caveat>", "[Request interrupted",
}
var claudeCodeLocalOutput = []string{"<local-command-stdout>", "<local-command-stderr>"}
var claudeCodeMachineSources = map[string]bool{"system": true, "task-notification": true, "peer": true}
var claudeCodeStampRe = regexp.MustCompile(`"timestamp":\s*"([^"\\]{1,64})"`)
var claudeCodeCostModelSuffixRe = regexp.MustCompile(`(?i)\[1m\]$`)

func ClaudeCodeIndexPath(projects string) (string, error) {
	root, err := CacheRoot()
	if err != nil {
		return "", err
	}
	return filepath.Join(root, "claude-index-"+sha1Hex16(projects)+".json"), nil
}

func currentZoneKey() []any {
	var tzVal any
	loc := time.Local
	if tz, ok := os.LookupEnv("TZ"); ok {
		tzVal = tz
		if tz == "" {
			loc = time.UTC
		} else if loaded, err := time.LoadLocation(strings.TrimPrefix(tz, ":")); err == nil {
			loc = loaded
		}
	}
	year := time.Now().In(loc).Year()
	janName, janOff := time.Date(year, time.January, 1, 0, 0, 0, 0, loc).Zone()
	julName, julOff := time.Date(year, time.July, 1, 0, 0, 0, 0, loc).Zone()
	janWest := -janOff
	julWest := -julOff
	var stdName, dstName string
	var tzSec, altSec int
	if janWest < julWest {
		stdName, dstName = julName, janName
		tzSec, altSec = julWest, janWest
	} else if janWest > julWest {
		stdName, dstName = janName, julName
		tzSec, altSec = janWest, julWest
	} else {
		stdName, dstName = janName, janName
		tzSec, altSec = janWest, janWest
	}
	return []any{tzVal, []string{stdName, dstName}, tzSec, altSec}
}

func claudeCodeDigest(path string, length int64) string {
	f, err := os.Open(path)
	if err != nil {
		return ""
	}
	defer f.Close()
	h := sha1.New()
	headLen := length
	if headLen > claudeCodeIndexHeadBytes {
		headLen = claudeCodeIndexHeadBytes
	}
	buf := make([]byte, headLen)
	n, _ := io.ReadFull(f, buf)
	h.Write(buf[:n])
	tailStart := length - claudeCodeIndexHeadBytes
	if tailStart < 0 {
		tailStart = 0
	}
	if _, err := f.Seek(tailStart, io.SeekStart); err == nil {
		n2, _ := io.ReadFull(f, buf)
		h.Write(buf[:n2])
	}
	return hex.EncodeToString(h.Sum(nil))
}

func claudeCodeUserText(line map[string]any) (string, bool) {
	msg, ok := line["message"].(map[string]any)
	if !ok {
		return "", false
	}
	content := msg["content"]
	if s, ok := content.(string); ok {
		return s, true
	}
	if list, ok := content.([]any); ok {
		var blocks []map[string]any
		for _, b := range list {
			if bm, ok := b.(map[string]any); ok {
				blocks = append(blocks, bm)
			}
		}
		if len(blocks) == 0 {
			return "", false
		}
		for _, b := range blocks {
			if b["type"] == "tool_result" {
				return "", false
			}
		}
		for _, b := range blocks {
			if b["type"] == "text" {
				return Str(b["text"]), true
			}
		}
		return "", true
	}
	return "", false
}

func claudeCodeTypedPrompt(line map[string]any) bool {
	if isTruthy(line["isMeta"]) || isTruthy(line["isSidechain"]) || isTruthy(line["isCompactSummary"]) {
		return false
	}
	if line["type"] == "attachment" {
		queued, ok := line["attachment"].(map[string]any)
		if !ok || queued["type"] != "queued_command" || queued["commandMode"] != "prompt" || isTruthy(queued["isMeta"]) {
			return false
		}
		if origin, ok := queued["origin"].(map[string]any); ok && claudeCodeMachineSources[Str(origin["kind"])] {
			return false
		}
		return true
	}
	if line["type"] != "user" || claudeCodeMachineSources[Str(line["promptSource"])] {
		return false
	}
	text, ok := claudeCodeUserText(line)
	if !ok {
		return false
	}
	trimmed := strings.TrimLeft(text, " \t\r\n")
	for _, prefix := range claudeCodeMachinePrompts {
		if strings.HasPrefix(trimmed, prefix) {
			return false
		}
	}
	return true
}

func isTruthy(v any) bool {
	if v == nil {
		return false
	}
	switch x := v.(type) {
	case bool:
		return x
	case string:
		return x != ""
	case int:
		return x != 0
	case int64:
		return x != 0
	case float64:
		return x != 0
	default:
		return true
	}
}

func claudeCodeLocalCommand(line map[string]any) string {
	var text string
	var ok bool
	switch line["type"] {
	case "system":
		text, ok = line["content"].(string)
	case "user":
		text, ok = claudeCodeUserText(line)
	default:
		return ""
	}
	parent, pOk := line["parentUuid"].(string)
	if !ok || !pOk {
		return ""
	}
	trimmed := strings.TrimLeft(text, " \t\r\n")
	for _, prefix := range claudeCodeLocalOutput {
		if strings.HasPrefix(trimmed, prefix) {
			return parent
		}
	}
	return ""
}

func claudeCodeLineDay(parsed, msg map[string]any) (trusted bool, day string) {
	ts := parsed["timestamp"]
	if ts == nil {
		ts = msg["timestamp"]
	}
	if ts == nil {
		return true, ""
	}
	d, ok := LocalDay(ts)
	return ok, d
}

func claudeCodeMoment(val any) (float64, bool) {
	if val == nil {
		return 0, false
	}
	if _, isBool := val.(bool); isBool {
		return 0, false
	}
	if s, ok := val.(string); ok {
		trimmed := strings.TrimSpace(s)
		if asciiDigitsRe.MatchString(trimmed) {
			if n, err := strconv.ParseInt(trimmed, 10, 64); err == nil {
				val = n
			}
		}
	}
	switch v := val.(type) {
	case int:
		val = float64(v)
	case int64:
		val = float64(v)
	case json.Number:
		if f, err := v.Float64(); err == nil {
			val = f
		}
	}
	if f, ok := val.(float64); ok {
		secs := math.Floor(float64(Number(f)))
		if secs > 10_000_000_000 {
			return secs / 1000.0, true
		}
		return secs, true
	}
	t, ok := parseISO(Str(val))
	if !ok {
		return 0, false
	}
	return float64(t.UnixNano()) / 1e9, true
}

func claudeCodeCostState(parsed map[string]any) (string, map[string][4]int64, bool) {
	usage, ok := parsed["modelUsage"].(map[string]any)
	start := parsed["startTime"]
	if !ok || start == nil {
		return "", nil, false
	}
	switch start.(type) {
	case bool, map[string]any, []any:
		return "", nil, false
	}
	startStr := Str(start)
	if startStr == "" {
		return "", nil, false
	}
	models := map[string][4]int64{}
	for name, rawCounts := range usage {
		counts, ok := rawCounts.(map[string]any)
		if !ok {
			continue
		}
		t := [4]int64{
			UsageTokens(counts, "inputTokens", "input_tokens"),
			UsageTokens(counts, "outputTokens", "output_tokens"),
			UsageTokens(counts, "cacheReadInputTokens", "cache_read_input_tokens"),
			UsageTokens(counts, "cacheCreationInputTokens", "cache_creation_input_tokens"),
		}
		clean := claudeCodeCostModelSuffixRe.ReplaceAllString(name, "")
		held := models[clean]
		for i := 0; i < 4; i++ {
			held[i] += t[i]
		}
		models[clean] = held
	}
	return startStr, models, true
}

type claudeRecord struct {
	Key        string
	Model      string
	Day        string // "" means undated (today)
	Input      int64
	Output     int64
	CacheRead  int64
	CacheWrite int64
	Session    string
	MessageID  string
	Sidechain  bool
	HasMoment  bool
	Moment     float64
}

type claudePrompt struct {
	Key      string
	Day      string // "" means undated
	Session  string
	HasModel bool
	Model    string
}

type claudeCostEvent struct {
	Lineage   string
	Session   string
	Day       string
	HasMoment bool
	Moment    float64
	Models    map[string][4]int64
}

type claudeFileEntry struct {
	Size    int64
	Dev     uint64
	Ino     uint64
	MtimeNs int64
	Head    string
	Offset  int64
	Lines   int64
	Records []claudeRecord
	Prompts []claudePrompt
	Costs   []claudeCostEvent
	Stamp   string
}

func readClaudeTranscript(path string, prev *claudeFileEntry) (*claudeFileEntry, error) {
	info, err := os.Stat(path)
	if err != nil {
		return nil, err
	}
	size := info.Size()
	mtime := info.ModTime().UnixNano()
	var dev, ino uint64
	if st, ok := info.Sys().(*syscall.Stat_t); ok {
		dev, ino = uint64(st.Dev), uint64(st.Ino)
	}
	if prev != nil && prev.Size == size && prev.MtimeNs == mtime && prev.Dev == dev && prev.Ino == ino {
		return prev, nil
	}

	var records []claudeRecord
	var prompts []claudePrompt
	var costs []claudeCostEvent
	stamp := ""
	var offset int64
	var lineNumber int64

	if prev != nil && size > prev.Size && prev.Dev == dev && prev.Ino == ino && prev.Head == claudeCodeDigest(path, prev.Offset) {
		records = append([]claudeRecord(nil), prev.Records...)
		prompts = append([]claudePrompt(nil), prev.Prompts...)
		costs = append([]claudeCostEvent(nil), prev.Costs...)
		stamp = prev.Stamp
		offset = prev.Offset
		lineNumber = prev.Lines
	}

	positions := make(map[string]int, len(records))
	for i, r := range records {
		positions[r.Key] = i
	}
	prompted := make(map[string]bool, len(prompts))
	var unansweredIdx []int
	for i, p := range prompts {
		prompted[p.Key] = true
		if !p.HasModel {
			unansweredIdx = append(unansweredIdx, i)
		}
	}

	var stampedRaw []byte
	stampedAt := -1
	lastStamp := func() string {
		if stampedAt >= 0 {
			if m := claudeCodeStampRe.FindSubmatch(stampedRaw[stampedAt:]); len(m) == 2 {
				return string(m[1])
			}
		}
		return stamp
	}

	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	if offset > 0 {
		if _, err := f.Seek(offset, io.SeekStart); err != nil {
			return nil, err
		}
	}
	reader := bufio.NewReaderSize(f, 64*1024)
	for {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		if err != nil && err != io.EOF {
			return nil, err
		}
		if len(raw) == 0 || raw[len(raw)-1] != '\n' {
			// Line still being written.
			break
		}
		offset += int64(len(raw))
		lineNumber++

		if at := bytes.LastIndex(raw, []byte(`"timestamp":`)); at >= 0 {
			stampedRaw = raw
			stampedAt = at
		}

		if !bytes.Contains(raw, []byte(`"usage":`)) &&
			!bytes.Contains(raw, []byte(`"user"`)) &&
			!bytes.Contains(raw, []byte(`"queued_command"`)) &&
			!bytes.Contains(raw, []byte(`<local-command-std`)) &&
			!bytes.Contains(raw, []byte(`"cost-state"`)) {
			continue
		}

		var parsed map[string]any
		if json.Unmarshal(raw, &parsed) != nil || parsed == nil {
			continue
		}
		msg := Obj(parsed["message"])

		if parsed["type"] == "cost-state" {
			stamp = lastStamp()
			stampedRaw, stampedAt = nil, -1
			lineage, models, ok := claudeCodeCostState(parsed)
			if ok {
				day := ""
				dayOK := true
				var moment float64
				hasMoment := false
				if stamp != "" {
					day, dayOK = LocalDay(stamp)
					moment, hasMoment = claudeCodeMoment(stamp)
				}
				if dayOK {
					sess := Str(parsed["sessionId"])
					if sess == "" {
						sess = path
					}
					costs = append(costs, claudeCostEvent{
						Lineage:   lineage,
						Session:   sess,
						Day:       day,
						HasMoment: hasMoment,
						Moment:    moment,
						Models:    models,
					})
				}
			}
			continue
		}

		if cmd := claudeCodeLocalCommand(parsed); cmd != "" {
			for idx, p := range prompts {
				if p.Key == cmd {
					prompts = append(prompts[:idx], prompts[idx+1:]...)
					// Rebuild unansweredIdx since indices shifted.
					unansweredIdx = unansweredIdx[:0]
					for i, pr := range prompts {
						if !pr.HasModel {
							unansweredIdx = append(unansweredIdx, i)
						}
					}
					break
				}
			}
			continue
		}

		if parsed["type"] == "user" || parsed["type"] == "attachment" {
			if claudeCodeTypedPrompt(parsed) {
				trusted, day := claudeCodeLineDay(parsed, msg)
				pKey := Str(parsed["uuid"])
				if pKey == "" {
					pKey = fmt.Sprintf("%s:%d", path, lineNumber)
				}
				if trusted && !prompted[pKey] {
					prompted[pKey] = true
					sess := Str(parsed["sessionId"])
					if sess == "" {
						sess = path
					}
					prompts = append(prompts, claudePrompt{Key: pKey, Day: day, Session: sess})
					unansweredIdx = append(unansweredIdx, len(prompts)-1)
				}
			}
			continue
		}

		if parsed["type"] != "assistant" && msg["role"] != "assistant" {
			continue
		}
		usage, ok := msg["usage"].(map[string]any)
		if !ok {
			usage, ok = parsed["usage"].(map[string]any)
		}
		if !ok {
			continue
		}

		messageID := Str(msg["id"])
		if messageID == "" {
			messageID = Str(parsed["messageId"])
		}
		requestID := Str(parsed["requestId"])
		var key string
		if messageID != "" {
			if requestID != "" {
				key = messageID + ":" + requestID
			} else {
				key = messageID
			}
		} else {
			tail := Str(parsed["uuid"])
			if tail == "" {
				tail = requestID
			}
			if tail == "" {
				tail = strconv.FormatInt(lineNumber, 10)
			}
			key = path + ":" + tail
		}

		trusted, day := claudeCodeLineDay(parsed, msg)
		if !trusted {
			continue
		}
		var moment float64
		hasMoment := false
		if day != "" {
			ts := parsed["timestamp"]
			if ts == nil {
				ts = msg["timestamp"]
			}
			moment, hasMoment = claudeCodeMoment(ts)
		}

		sessKey := Str(parsed["sessionId"])
		if sessKey == "" {
			sessKey = path
		}
		sidechain := parsed["isSidechain"] == true
		baseModel := Str(msg["model"])
		if baseModel == "" {
			baseModel = Str(parsed["model"])
		}
		if baseModel == "" {
			baseModel = "claude"
		}

		type servedItem struct {
			key    string
			id     string
			model  string
			counts map[string]any
		}
		served := []servedItem{{key: key, id: messageID, model: baseModel, counts: usage}}
		if iters, ok := usage["iterations"].([]any); ok {
			for idx, rawIter := range iters {
				if iter, ok := rawIter.(map[string]any); ok && iter["type"] == "advisor_message" && Str(iter["model"]) != "" {
					advID := ""
					if messageID != "" {
						advID = fmt.Sprintf("%s:advisor:%d", messageID, idx)
					}
					served = append(served, servedItem{
						key:    fmt.Sprintf("%s:advisor:%d", key, idx),
						id:     advID,
						model:  Str(iter["model"]),
						counts: iter,
					})
				}
			}
		}

		for _, sv := range served {
			in := UsageTokens(sv.counts, "input_tokens", "inputTokens")
			out := UsageTokens(sv.counts, "output_tokens", "outputTokens")
			cr := UsageTokens(sv.counts, "cache_read_input_tokens", "cacheReadInputTokens")
			cw := UsageTokens(sv.counts, "cache_creation_input_tokens", "cacheCreationInputTokens")
			if in+out+cr+cw <= 0 {
				continue
			}
			if sv.key == key && !sidechain {
				for _, idx := range unansweredIdx {
					prompts[idx].HasModel = true
					prompts[idx].Model = sv.model
				}
				unansweredIdx = unansweredIdx[:0]
			}
			rec := claudeRecord{
				Key: sv.key, Model: sv.model, Day: day,
				Input: in, Output: out, CacheRead: cr, CacheWrite: cw,
				Session: sessKey, MessageID: sv.id, Sidechain: sidechain,
				HasMoment: hasMoment, Moment: moment,
			}
			if held, exists := positions[sv.key]; exists {
				if out < records[held].Output {
					continue
				}
				records[held] = rec
			} else {
				positions[sv.key] = len(records)
				records = append(records, rec)
			}
		}
	}

	return &claudeFileEntry{
		Size:    size,
		Dev:     dev,
		Ino:     ino,
		MtimeNs: mtime,
		Head:    claudeCodeDigest(path, offset),
		Offset:  offset,
		Lines:   lineNumber,
		Records: records,
		Prompts: prompts,
		Costs:   costs,
		Stamp:   lastStamp(),
	}, nil
}

func readJSONUseNumber(path string) map[string]any {
	raw, err := os.ReadFile(path)
	if err != nil {
		return map[string]any{}
	}
	dec := json.NewDecoder(bytes.NewReader(raw))
	dec.UseNumber()
	var out map[string]any
	if err := dec.Decode(&out); err != nil || out == nil {
		return map[string]any{}
	}
	return out
}

func parseExactInt64(v any) int64 {
	switch x := v.(type) {
	case json.Number:
		if n, err := x.Int64(); err == nil && n >= 0 {
			return n
		}
	case int64:
		if x >= 0 {
			return x
		}
	case int:
		if x >= 0 {
			return int64(x)
		}
	case float64:
		if !math.IsNaN(x) && !math.IsInf(x, 0) && x >= 0 && x <= math.MaxInt64 {
			return int64(x)
		}
	}
	return 0
}

func parseExactUint64(v any) uint64 {
	switch x := v.(type) {
	case json.Number:
		if n, err := strconv.ParseUint(x.String(), 10, 64); err == nil {
			return n
		}
	case uint64:
		return x
	case int64:
		if x >= 0 {
			return uint64(x)
		}
	case int:
		if x >= 0 {
			return uint64(x)
		}
	case float64:
		if !math.IsNaN(x) && !math.IsInf(x, 0) && x >= 0 && x <= math.MaxUint64 {
			return uint64(x)
		}
	}
	return 0
}

const claudeDeltaCompactBytes = 2 * 1024 * 1024

func claudeDeltaPath(indexFile string) string {
	return strings.TrimSuffix(indexFile, ".json") + ".delta.jsonl"
}

func decodeClaudeFileEntry(m map[string]any) *claudeFileEntry {
	fe := &claudeFileEntry{
		Size:    parseExactInt64(m["size"]),
		MtimeNs: parseExactInt64(m["mtime"]),
		Head:    Str(m["head"]),
		Offset:  parseExactInt64(m["offset"]),
		Lines:   Number(m["lines"]),
		Stamp:   Str(m["stamp"]),
	}
	if fArr, ok := m["file"].([]any); ok && len(fArr) == 2 {
		fe.Dev = parseExactUint64(fArr[0])
		fe.Ino = parseExactUint64(fArr[1])
	}
	if recs, ok := m["records"].([]any); ok {
		for _, rr := range recs {
			arr, ok := rr.([]any)
			if !ok || len(arr) < 11 {
				continue
			}
			rec := claudeRecord{
				Key:        Str(arr[0]),
				Model:      Str(arr[1]),
				Day:        Str(arr[2]),
				Input:      Number(arr[3]),
				Output:     Number(arr[4]),
				CacheRead:  Number(arr[5]),
				CacheWrite: Number(arr[6]),
				Session:    Str(arr[7]),
				MessageID:  Str(arr[8]),
				Sidechain:  arr[9] == true,
			}
			if arr[10] != nil {
				rec.HasMoment = true
				rec.Moment = Finite(arr[10])
			}
			fe.Records = append(fe.Records, rec)
		}
	}
	if prs, ok := m["prompts"].([]any); ok {
		for _, rp := range prs {
			arr, ok := rp.([]any)
			if !ok || len(arr) < 4 {
				continue
			}
			pr := claudePrompt{
				Key:     Str(arr[0]),
				Day:     Str(arr[1]),
				Session: Str(arr[2]),
			}
			if arr[3] != nil {
				pr.HasModel = true
				pr.Model = Str(arr[3])
			}
			fe.Prompts = append(fe.Prompts, pr)
		}
	}
	if cs, ok := m["costs"].([]any); ok {
		for _, rc := range cs {
			arr, ok := rc.([]any)
			if !ok || len(arr) < 5 {
				continue
			}
			ce := claudeCostEvent{
				Lineage: Str(arr[0]),
				Session: Str(arr[1]),
				Day:     Str(arr[2]),
				Models:  map[string][4]int64{},
			}
			if arr[3] != nil {
				ce.HasMoment = true
				ce.Moment = Finite(arr[3])
			}
			if mm, ok := arr[4].(map[string]any); ok {
				for mn, rawC := range mm {
					if ca, ok := rawC.([]any); ok && len(ca) >= 4 {
						ce.Models[mn] = [4]int64{Number(ca[0]), Number(ca[1]), Number(ca[2]), Number(ca[3])}
					}
				}
			}
			fe.Costs = append(fe.Costs, ce)
		}
	}
	return fe
}

func encodeClaudeFileEntry(fe *claudeFileEntry) map[string]any {
	recs := make([]any, len(fe.Records))
	for i, r := range fe.Records {
		var dayVal any = nil
		if r.Day != "" {
			dayVal = r.Day
		}
		var momVal any = nil
		if r.HasMoment {
			momVal = r.Moment
		}
		recs[i] = []any{r.Key, r.Model, dayVal, r.Input, r.Output, r.CacheRead, r.CacheWrite, r.Session, r.MessageID, r.Sidechain, momVal}
	}
	prs := make([]any, len(fe.Prompts))
	for i, p := range fe.Prompts {
		var dayVal any = nil
		if p.Day != "" {
			dayVal = p.Day
		}
		var modVal any = nil
		if p.HasModel {
			modVal = p.Model
		}
		prs[i] = []any{p.Key, dayVal, p.Session, modVal}
	}
	cs := make([]any, len(fe.Costs))
	for i, c := range fe.Costs {
		var dayVal any = nil
		if c.Day != "" {
			dayVal = c.Day
		}
		var momVal any = nil
		if c.HasMoment {
			momVal = c.Moment
		}
		models := make(map[string]any, len(c.Models))
		for mn, cnt := range c.Models {
			models[mn] = []int64{cnt[0], cnt[1], cnt[2], cnt[3]}
		}
		cs[i] = []any{c.Lineage, c.Session, dayVal, momVal, models}
	}
	var stampVal any = nil
	if fe.Stamp != "" {
		stampVal = fe.Stamp
	}
	return map[string]any{
		"size":    fe.Size,
		"file":    []uint64{fe.Dev, fe.Ino},
		"mtime":   fe.MtimeNs,
		"head":    fe.Head,
		"offset":  fe.Offset,
		"lines":   fe.Lines,
		"records": recs,
		"prompts": prs,
		"costs":   cs,
		"stamp":   stampVal,
	}
}

// Serialization for claude-index-<hash>.json (version 12 compatible) plus
// append-only .delta.jsonl journal so active chats avoid rewriting the full index.
func loadClaudeIndexWithBase(indexFile string) (map[string]*claudeFileEntry, bool, string) {
	data := readJSONUseNumber(indexFile)
	if Number(data["version"]) != ClaudeCodeIndexVersion || !matchEqual(data["zone"], currentZoneKey()) {
		return map[string]*claudeFileEntry{}, false, ""
	}
	rawFiles, ok := data["files"].(map[string]any)
	if !ok {
		return map[string]*claudeFileEntry{}, false, ""
	}
	baseGen := Str(data["gen"])
	out := make(map[string]*claudeFileEntry, len(rawFiles))
	for path, rawEntry := range rawFiles {
		m, ok := rawEntry.(map[string]any)
		if !ok {
			continue
		}
		out[path] = decodeClaudeFileEntry(m)
	}
	if baseGen != "" {
		if f, err := os.Open(claudeDeltaPath(indexFile)); err == nil {
			defer f.Close()
			reader := bufio.NewReaderSize(f, 64*1024)
			for {
				line, rerr := reader.ReadBytes('\n')
				if len(line) > 0 && line[len(line)-1] == '\n' {
					trimmed := bytes.TrimSpace(line)
					if len(trimmed) > 0 {
						dec := json.NewDecoder(bytes.NewReader(trimmed))
						dec.UseNumber()
						var rec map[string]any
						if dec.Decode(&rec) == nil && rec != nil && Str(rec["g"]) == baseGen {
							if p := Str(rec["p"]); p != "" {
								if m, ok := rec["e"].(map[string]any); ok {
									out[p] = decodeClaudeFileEntry(m)
								} else if rec["e"] == nil {
									delete(out, p)
								}
							}
						}
					}
				}
				if rerr != nil {
					break
				}
			}
		}
	}
	return out, true, baseGen
}

func loadClaudeIndex(indexFile string) map[string]*claudeFileEntry {
	out, _, _ := loadClaudeIndexWithBase(indexFile)
	return out
}

func saveClaudeIndex(indexFile string, files map[string]*claudeFileEntry) error {
	rawFiles := make(map[string]any, len(files))
	for path, fe := range files {
		rawFiles[path] = encodeClaudeFileEntry(fe)
	}
	if err := WriteJSON(indexFile, map[string]any{
		"version": ClaudeCodeIndexVersion,
		"zone":    currentZoneKey(),
		"gen":     strconv.FormatInt(time.Now().UnixNano(), 10),
		"files":   rawFiles,
	}); err != nil {
		return err
	}
	_ = os.Remove(claudeDeltaPath(indexFile))
	return nil
}

func persistClaudeIndex(indexFile string, hasBase bool, baseGen string, prev, current map[string]*claudeFileEntry) error {
	if !hasBase || baseGen == "" {
		return saveClaudeIndex(indexFile, current)
	}
	var buf bytes.Buffer
	var changed int
	for p, fe := range current {
		if prev[p] == fe {
			continue
		}
		line, err := json.Marshal(map[string]any{"g": baseGen, "p": p, "e": encodeClaudeFileEntry(fe)})
		if err != nil {
			return saveClaudeIndex(indexFile, current)
		}
		buf.Write(line)
		buf.WriteByte('\n')
		changed++
	}
	for p := range prev {
		if _, ok := current[p]; !ok {
			line, err := json.Marshal(map[string]any{"g": baseGen, "p": p, "e": nil})
			if err != nil {
				return saveClaudeIndex(indexFile, current)
			}
			buf.Write(line)
			buf.WriteByte('\n')
			changed++
		}
	}
	if changed == 0 {
		return nil
	}
	deltaPath := claudeDeltaPath(indexFile)
	var existingSize int64
	if info, err := os.Stat(deltaPath); err == nil {
		existingSize = info.Size()
	}
	if existingSize+int64(buf.Len()) > claudeDeltaCompactBytes {
		return saveClaudeIndex(indexFile, current)
	}
	f, err := os.OpenFile(deltaPath, os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o600)
	if err != nil {
		return saveClaudeIndex(indexFile, current)
	}
	_, werr := f.Write(buf.Bytes())
	cerr := f.Close()
	if werr != nil || cerr != nil {
		return saveClaudeIndex(indexFile, current)
	}
	return nil
}

type claudeParsedStore struct {
	current    map[string]*claudeFileEntry
	order      []string
	complete   bool
	replies    []claudeRecord
	unrecorded []claudeUnrecordedItem
	typed      []claudePrompt
}

type claudeUnrecordedItem struct {
	day     string
	session string
	model   string
	counts  [4]int64
}

func computeClaudeUnrecorded(current map[string]*claudeFileEntry, order []string, replies []claudeRecord, earliest map[string]float64) []claudeUnrecordedItem {
	lineages := map[string][]claudeCostEvent{}
	for _, key := range order {
		for _, c := range current[key].Costs {
			lineages[c.Lineage] = append(lineages[c.Lineage], c)
		}
	}
	if len(lineages) == 0 {
		return nil
	}
	type sessReply struct {
		moment float64
		model  string
		counts [4]int64
	}
	bySession := map[string][]sessReply{}
	for _, r := range replies {
		m := math.Inf(-1)
		if em, ok := earliest[r.Key]; ok {
			m = em
		}
		bySession[r.Session] = append(bySession[r.Session], sessReply{
			moment: m,
			model:  r.Model,
			counts: [4]int64{r.Input, r.Output, r.CacheRead, r.CacheWrite},
		})
	}

	type uKey struct{ day, session, model string }
	unrecorded := map[uKey][4]int64{}
	for _, events := range lineages {
		sessions := map[string]bool{}
		for _, e := range events {
			sessions[e.Session] = true
		}
		var linReplies []sessReply
		for s := range sessions {
			linReplies = append(linReplies, bySession[s]...)
		}
		sort.Slice(linReplies, func(i, j int) bool { return linReplies[i].moment < linReplies[j].moment })
		sort.Slice(events, func(i, j int) bool {
			mi, mj := math.Inf(1), math.Inf(1)
			if events[i].HasMoment {
				mi = events[i].Moment
			}
			if events[j].HasMoment {
				mj = events[j].Moment
			}
			return mi < mj
		})
		replied := map[string][4]int64{}
		var repliedTotal [4]int64
		counted := map[string][4]int64{}
		pos := 0
		for _, ev := range events {
			until := math.Inf(1)
			if ev.HasMoment {
				until = ev.Moment
			}
			for pos < len(linReplies) && linReplies[pos].moment <= until {
				lr := linReplies[pos]
				held := replied[lr.model]
				for k := 0; k < 4; k++ {
					held[k] += lr.counts[k]
					repliedTotal[k] += lr.counts[k]
				}
				replied[lr.model] = held
				pos++
			}
			beyond := make(map[string][4]int64, len(ev.Models))
			for m, totals := range ev.Models {
				r := replied[m]
				var b [4]int64
				for k := 0; k < 4; k++ {
					if totals[k] > r[k] {
						b[k] = totals[k] - r[k]
					}
				}
				beyond[m] = b
			}
			for k := 0; k < 4; k++ {
				var sumModels, claimed int64
				for _, totals := range ev.Models {
					sumModels += totals[k]
				}
				room := sumModels - repliedTotal[k]
				if room < 0 {
					room = 0
				}
				for _, b := range beyond {
					claimed += b[k]
				}
				if claimed > room {
					for m, b := range beyond {
						b[k] = b[k] * room / claimed
						beyond[m] = b
					}
				}
			}
			for m, extra := range beyond {
				done := counted[m]
				var nw [4]int64
				anyNew := false
				for k := 0; k < 4; k++ {
					if extra[k] > done[k] {
						nw[k] = extra[k] - done[k]
						done[k] = extra[k]
						anyNew = true
					}
				}
				if anyNew {
					counted[m] = done
					uk := uKey{ev.Day, ev.Session, m}
					held := unrecorded[uk]
					for k := 0; k < 4; k++ {
						held[k] += nw[k]
					}
					unrecorded[uk] = held
				}
			}
		}
	}
	out := make([]claudeUnrecordedItem, 0, len(unrecorded))
	for k, c := range unrecorded {
		out = append(out, claudeUnrecordedItem{day: k.day, session: k.session, model: k.model, counts: c})
	}
	return out
}

func loadClaudeParsedStore(projects string, useIndex bool, reread bool) *claudeParsedStore {
	var files []string
	if dirExists(projects) {
		_ = walkDirFollowRoot(projects, func(p string, d fs.DirEntry, err error) error {
			if err == nil && !d.IsDir() && strings.HasSuffix(d.Name(), ".jsonl") {
				if d.Type()&fs.ModeSymlink != 0 {
					info, statErr := os.Stat(p)
					if os.IsNotExist(statErr) || errors.Is(statErr, syscall.ELOOP) || errors.Is(statErr, syscall.ENOTDIR) || (statErr == nil && !info.Mode().IsRegular()) {
						return nil
					}
				} else if !d.Type().IsRegular() {
					return nil
				}
				files = append(files, p)
			}
			return nil
		})
	}

	readAll := func(prev map[string]*claudeFileEntry) (map[string]*claudeFileEntry, []string, bool) {
		cur := make(map[string]*claudeFileEntry, len(files))
		order := make([]string, 0, len(files))
		unreadable := 0
		var examples []string
		for _, p := range files {
			fe, err := readClaudeTranscript(p, prev[p])
			if err != nil {
				unreadable++
				if len(examples) < 3 {
					examples = append(examples, fmt.Sprintf("%s: %v", p, err))
				}
				if old, ok := prev[p]; ok {
					cur[p] = old
				}
			} else {
				cur[p] = fe
			}
			if _, ok := cur[p]; ok {
				order = append(order, p)
			}
		}
		if unreadable > 0 {
			fmt.Fprintf(os.Stderr, "Ignoring %d unreadable Claude project files (examples: %s)\n", unreadable, strings.Join(examples, "; "))
		}
		return cur, order, unreadable == 0
	}

	indexFresh := func(idx map[string]*claudeFileEntry) bool {
		if len(idx) != len(files) {
			return false
		}
		for _, p := range files {
			fe, ok := idx[p]
			if !ok {
				return false
			}
			info, err := os.Stat(p)
			if err != nil || fe.Size != info.Size() || fe.MtimeNs != info.ModTime().UnixNano() {
				return false
			}
			if st, ok := info.Sys().(*syscall.Stat_t); ok && (fe.Dev != uint64(st.Dev) || fe.Ino != uint64(st.Ino)) {
				return false
			}
		}
		return true
	}

	var current map[string]*claudeFileEntry
	var order []string
	var complete bool

	indexFile := ""
	if useIndex {
		if p, err := ClaudeCodeIndexPath(projects); err == nil {
			indexFile = p
		} else {
			Warn("scan index unavailable (" + err.Error() + ")")
		}
	}

	if indexFile == "" {
		current, order, complete = readAll(map[string]*claudeFileEntry{})
	} else {
		prev := map[string]*claudeFileEntry{}
		hasBase := false
		baseGen := ""
		if !reread {
			prev, hasBase, baseGen = loadClaudeIndexWithBase(indexFile)
		}
		if !reread && hasBase && indexFresh(prev) {
			current, order, complete = prev, files, true
		} else {
			WithExclusiveLock(indexFile+".lock", func() {
				if !reread {
					prev, hasBase, baseGen = loadClaudeIndexWithBase(indexFile)
					if hasBase && indexFresh(prev) {
						current, order, complete = prev, files, true
						return
					}
				}
				current, order, complete = readAll(prev)
				if err := persistClaudeIndex(indexFile, !reread && hasBase, baseGen, prev, current); err != nil {
					Warn("could not write the Claude scan index " + indexFile + " (" + err.Error() + ")")
				}
			})
		}
	}

	// Deduplicate replies across transcripts.
	seen := map[string]claudeRecord{}
	seenOrder := make([]string, 0)
	earliest := map[string]float64{}
	for _, key := range order {
		for _, rec := range current[key].Records {
			if rec.HasMoment {
				if prev, ok := earliest[rec.Key]; !ok || rec.Moment < prev {
					earliest[rec.Key] = rec.Moment
				}
			}
			if held, exists := seen[rec.Key]; exists {
				if rec.Output < held.Output {
					continue
				}
				seen[rec.Key] = rec
			} else {
				seen[rec.Key] = rec
				seenOrder = append(seenOrder, rec.Key)
			}
		}
	}

	type parentSig struct {
		msgID, sess                    string
		in, out, cacheRead, cacheWrite int64
	}
	parents := map[parentSig]bool{}
	for _, k := range seenOrder {
		r := seen[k]
		if r.MessageID != "" && !r.Sidechain {
			parents[parentSig{r.MessageID, r.Session, r.Input, r.Output, r.CacheRead, r.CacheWrite}] = true
		}
	}

	var replies []claudeRecord
	for _, k := range seenOrder {
		r := seen[k]
		if r.Sidechain && parents[parentSig{r.MessageID, r.Session, r.Input, r.Output, r.CacheRead, r.CacheWrite}] {
			continue
		}
		replies = append(replies, r)
	}
	unrecorded := computeClaudeUnrecorded(current, order, replies, earliest)

	typedSeen := map[string]bool{}
	var typed []claudePrompt
	for _, key := range order {
		for _, pr := range current[key].Prompts {
			if !typedSeen[pr.Key] {
				typedSeen[pr.Key] = true
				typed = append(typed, pr)
			}
		}
	}

	return &claudeParsedStore{
		current:    current,
		order:      order,
		complete:   complete,
		replies:    replies,
		unrecorded: unrecorded,
		typed:      typed,
	}
}

func (s *SharedSnapshot) getClaudeStore(projects string, useIndex, reread bool) *claudeParsedStore {
	if s == nil {
		return loadClaudeParsedStore(projects, useIndex, reread)
	}
	key := claudeScanKey{projects: filepath.Clean(projects), useIndex: useIndex}
	return s.claudeScans.get(key, func() *claudeParsedStore {
		var loaded *claudeParsedStore
		s.withScanSlot(func() {
			loaded = loadClaudeParsedStore(projects, useIndex, reread || s.RereadClaude)
		})
		return loaded
	})
}

// ClaudeCodeUsage returns the Claude Code usage rows owned by owner.
func ClaudeCodeUsage(snap *SharedSnapshot, owner, projects, baseURL string, useIndex, reread bool) ([]UsageRow, bool) {
	if projects == "" {
		projects = filepath.Join(ClaudeCodeDir(), "projects")
	}
	if baseURL == "" {
		baseURL = ClaudeCodeBaseURL(filepath.Dir(projects))
	}
	store := snap.getClaudeStore(projects, useIndex, reread)

	owners := map[string]string{}
	ours := func(model string, hasModel bool) bool {
		if !hasModel {
			return ClaudeCodeOwner("", false, baseURL) == owner
		}
		if o, ok := owners[model]; ok {
			return o == owner
		}
		o := ClaudeCodeOwner(model, true, baseURL)
		owners[model] = o
		return o == owner
	}

	type activeKey struct{ day, session, model string }
	active := map[activeKey]bool{}
	for _, key := range store.order {
		for _, rec := range store.current[key].Records {
			if ours(rec.Model, true) {
				active[activeKey{rec.Day, rec.Session, rec.Model}] = true
			}
		}
		for _, pr := range store.current[key].Prompts {
			if ours(pr.Model, pr.HasModel) {
				active[activeKey{pr.Day, pr.Session, pr.Model}] = true
			}
		}
	}

	scanDay := Today()
	var rows []UsageRow
	for _, r := range store.replies {
		if ours(r.Model, true) {
			day := r.Day
			if day == "" {
				day = scanDay
			}
			rows = append(rows, UsageRow{
				Day: day, Session: r.Session, HasSession: true,
				Provider: owner, Model: r.Model,
				InputTokens: r.Input, OutputTokens: r.Output, CacheRead: r.CacheRead, CacheWrite: r.CacheWrite,
				Prompts: 0,
			})
		}
	}
	for _, u := range store.unrecorded {
		if ours(u.model, true) {
			day := u.day
			if day == "" {
				day = scanDay
			}
			rows = append(rows, UsageRow{
				Day: day, Session: u.session, HasSession: true,
				Provider: owner, Model: u.model,
				InputTokens: u.counts[0], OutputTokens: u.counts[1], CacheRead: u.counts[2], CacheWrite: u.counts[3],
				Prompts: 0,
			})
		}
	}
	for _, pr := range store.typed {
		if ours(pr.Model, pr.HasModel) {
			day := pr.Day
			if day == "" {
				day = scanDay
			}
			rows = append(rows, UsageRow{
				Day: day, Session: pr.Session, HasSession: true,
				Provider: owner, Model: pr.Model,
				Prompts: 1,
			})
		}
	}
	activeList := make([]activeKey, 0, len(active))
	for k := range active {
		activeList = append(activeList, k)
	}
	sort.Slice(activeList, func(i, j int) bool {
		if activeList[i].day != activeList[j].day {
			return activeList[i].day < activeList[j].day
		}
		if activeList[i].session != activeList[j].session {
			return activeList[i].session < activeList[j].session
		}
		return activeList[i].model < activeList[j].model
	})
	for _, k := range activeList {
		day := k.day
		if day == "" {
			day = scanDay
		}
		rows = append(rows, UsageRow{
			Day: day, Session: k.session, HasSession: true,
			Provider: owner, Model: k.model, Prompts: 0,
		})
	}
	return rows, store.complete
}
