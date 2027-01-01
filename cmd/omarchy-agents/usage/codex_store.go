package usage

import (
	"bufio"
	"bytes"
	"context"
	"crypto/sha1"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"io"
	"io/fs"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const (
	CodexNativeProvider   = "openai"
	codexRolloutHeadBytes = 4096
	codexRefreshSeconds   = 300.0
)

var codexMarkerBytes = [][]byte{
	[]byte(`"token_count"`),
	[]byte(`"token_usage_record"`),
	[]byte(`"turn_context"`),
	[]byte(`"thread_settings_applied"`),
	[]byte(`"session_meta"`),
	[]byte(`"user_message"`),
	[]byte(`"UserMessage"`),
}

var codexUsageFields = []string{
	"input_tokens", "cached_input_tokens", "cache_write_input_tokens",
	"output_tokens", "reasoning_output_tokens", "total_tokens",
}

var codexOSeriesRe = regexp.MustCompile(`^o[1-9](-.*)?$`)

func CodexHome() string {
	if h := os.Getenv("CODEX_HOME"); h != "" {
		return h
	}
	return filepath.Join(homeDir(), ".codex")
}

func CodexNativeKey(pid string) bool {
	return pid == CodexNativeProvider || strings.HasPrefix(pid, CodexNativeProvider+"@")
}

func CodexOpenAIModel(model string) bool {
	name := strings.ToLower(strings.TrimSpace(model))
	if idx := strings.LastIndex(name, "/"); idx >= 0 {
		name = name[idx+1:]
	}
	if strings.HasPrefix(name, "gpt-oss") {
		return false
	}
	return name == "" ||
		strings.HasPrefix(name, "gpt-") ||
		strings.HasPrefix(name, "chatgpt-") ||
		strings.Contains(name, "codex") ||
		codexOSeriesRe.MatchString(name)
}

func CodexNativeClass(base string) string {
	host := URLHost(base)
	if host == "" || host == "openai.com" || host == "chatgpt.com" ||
		strings.HasSuffix(host, ".openai.com") || strings.HasSuffix(host, ".chatgpt.com") {
		return ""
	}
	if o := EndpointOwner(base); o != "" {
		return o
	}
	return "other"
}

func CodexNativeEndpoint(urls map[string]string, model string) string {
	profileKey := CodexNativeProvider + "@" + strings.ToLower(strings.TrimSpace(model))
	if base, ok := urls[profileKey]; ok {
		return CodexNativeClass(base)
	}
	return CodexNativeClass(urls[CodexNativeProvider])
}

func CodexNativeRouted(urls map[string]string) bool {
	for pid, url := range urls {
		if CodexNativeKey(pid) && CodexNativeClass(url) != "" {
			return true
		}
	}
	return false
}

func CodexRouteOwner(provider, model string, urls map[string]string) string {
	name := strings.ToLower(strings.TrimSpace(provider))
	if name == "" || name == CodexNativeProvider {
		ep := CodexNativeEndpoint(urls, model)
		if ep != "" && ep != "local" && ep != "other" {
			return ep
		}
		if ep != "" && CloudModel(model) {
			return "ollama"
		}
		if ep == "" || CodexOpenAIModel(model) {
			return "codex"
		}
		if ep == "local" {
			return "local"
		}
		return ""
	}
	owner := EndpointOwner(urls[name])
	if owner != "" && owner != "local" {
		return owner
	}
	if name == "ollama-cloud" || (name == "ollama" && CloudModel(model)) {
		return "ollama"
	}
	if owner == "local" && !CloudModel(model) {
		return "local"
	}
	return ""
}

func CodexConfigURLs() map[string]string {
	home := CodexHome()
	urls := map[string]string{}
	profiles := map[string]string{}
	profileConflict := map[string]bool{}
	plainModel := ""

	paths := []string{"/etc/codex/config.toml", filepath.Join(home, "config.toml")}
	if matches, err := filepath.Glob(filepath.Join(home, "*.config.toml")); err == nil {
		sort.Strings(matches)
		paths = append(paths, matches...)
	}

	for _, p := range paths {
		cfg, err := ReadTOMLFile(p)
		if err != nil {
			continue
		}
		if providers, ok := cfg["model_providers"].(map[string]any); ok {
			for name, rawEntry := range providers {
				if entry, ok := rawEntry.(map[string]any); ok {
					urls[strings.ToLower(name)] = Str(entry["base_url"])
				}
			}
		}
		model := ""
		if m, ok := cfg["model"].(string); ok {
			model = strings.ToLower(strings.TrimSpace(m))
		}
		base, hasBase := cfg["openai_base_url"].(string)
		if filepath.Base(p) != "config.toml" {
			if model != "" && hasBase && !CodexOpenAIModel(model) {
				if prev, exists := profiles[model]; exists && prev != base {
					profileConflict[model] = true
				} else {
					profiles[model] = base
				}
			}
			continue
		}
		if hasBase {
			urls[CodexNativeProvider] = base
		}
		if model != "" {
			plainModel = model
		}
	}
	for model, base := range profiles {
		if !profileConflict[model] && model != plainModel {
			urls[CodexNativeProvider+"@"+model] = base
		}
	}
	return urls
}

func codexProvidersPath() string {
	return filepath.Join(StateHome(), "omarchy", "agents", "local-codex-providers.json")
}

func CodexProviderURLs() map[string]string {
	path := codexProvidersPath()
	key := CodexHome()
	var urls map[string]string
	_ = os.MkdirAll(filepath.Dir(path), 0o755)
	WithExclusiveLock(path+".lock", func() {
		homes := Obj(ReadJSON(path)["homes"])
		known := map[string]string{}
		if rawKnown, ok := homes[key].(map[string]any); ok {
			for pid, rawURL := range rawKnown {
				if u, ok := rawURL.(string); ok && u != "" && !CodexNativeKey(pid) {
					known[pid] = u
				}
			}
		}
		urls = make(map[string]string, len(known))
		for pid, u := range known {
			urls[pid] = u
		}
		for pid, u := range CodexConfigURLs() {
			urls[pid] = u
		}
		remembered := map[string]string{}
		for pid, u := range urls {
			if u != "" && !CodexNativeKey(pid) {
				remembered[pid] = u
			}
		}
		if !matchEqual(remembered, known) {
			newHomes := make(map[string]any, len(homes)+1)
			for k, v := range homes {
				newHomes[k] = v
			}
			newHomes[key] = remembered
			if err := WriteJSON(path, map[string]any{"homes": newHomes}); err != nil {
				Warn("could not remember Codex providers (" + err.Error() + ")")
			}
		}
	})
	return urls
}

func CodexScanMatch() map[string]any {
	urls := CodexProviderURLs()
	pids := make([]string, 0, len(urls))
	for pid := range urls {
		pids = append(pids, pid)
	}
	sort.Strings(pids)
	routes := make([][]string, len(pids))
	for i, pid := range pids {
		u := urls[pid]
		cls := EndpointOwner(u)
		if CodexNativeKey(pid) {
			cls = CodexNativeClass(u)
		}
		routes[i] = []string{pid, cls}
	}
	return map[string]any{"codexRoutes": routes}
}

func codexTypedPrompt(entry map[string]any) bool {
	if entry["type"] != "event_msg" {
		return false
	}
	payload := Obj(entry["payload"])
	if payload["type"] == "user_message" {
		kind := payload["kind"]
		return kind == nil || kind == "plain"
	}
	return payload["type"] == "item_completed" && Obj(payload["item"])["type"] == "UserMessage"
}

func codexSettingsModel(entry map[string]any) string {
	payload := Obj(entry["payload"])
	if entry["type"] != "event_msg" || payload["type"] != "thread_settings_applied" {
		return ""
	}
	settings := Obj(payload["thread_settings"])
	if m := Str(settings["model"]); m != "" {
		return m
	}
	return Str(Obj(Obj(settings["collaboration_mode"])["settings"])["model"])
}

func codexTypedSession(meta map[string]any) bool {
	src, ok := meta["source"].(map[string]any)
	if !ok {
		return true
	}
	_, hasSub := src["subagent"]
	_, hasInt := src["internal"]
	return !hasSub && !hasInt
}

func codexRolloutSession(meta map[string]any, typed bool, path string) (string, bool) {
	thread := Str(meta["id"])
	if typed {
		if thread != "" {
			return thread, true
		}
		return path, true
	}
	for _, key := range []string{"session_id", "parent_thread_id"} {
		if starter := Str(meta[key]); starter != "" && starter != thread {
			return starter, true
		}
	}
	return "", false
}

func codexDigest(f *os.File, length int64) string {
	h := sha1.New()
	headLen := length
	if headLen > codexRolloutHeadBytes {
		headLen = codexRolloutHeadBytes
	}
	buf := make([]byte, headLen)
	_, _ = f.Seek(0, io.SeekStart)
	n, _ := io.ReadFull(f, buf)
	h.Write(buf[:n])
	tailStart := length - codexRolloutHeadBytes
	if tailStart < 0 {
		tailStart = 0
	}
	_, _ = f.Seek(tailStart, io.SeekStart)
	n2, _ := io.ReadFull(f, buf)
	h.Write(buf[:n2])
	return hex.EncodeToString(h.Sum(nil))
}

func codexResponseKey(respID string, counts [6]int64) string {
	b, _ := json.Marshal([]any{respID, counts[0], counts[1], counts[2], counts[3], counts[4], counts[5]})
	h := sha256.Sum256(b)
	return hex.EncodeToString(h[:8])
}

type codexResumeState struct {
	Dev       uint64
	Ino       uint64
	Offset    int64
	Head      string
	Model     string
	Meta      bool
	Typed     bool
	Pending   []string
	Total     map[string]any
	Records   bool
	Responses []string
	Done      bool
}

type codexRolloutRecord struct {
	Mtime      float64
	HasMtime   bool
	Size       int64
	Provider   string
	Session    string
	HasSession bool
	Skipped    bool
	Days       map[string]map[string][5]int64
	Resume     *codexResumeState
}

func codexRolloutFiles(root string) []string {
	pathSet := map[string]bool{}
	_ = walkDirFollowRoot(root, func(p string, d fs.DirEntry, err error) error {
		if err == nil && !d.IsDir() {
			name := d.Name()
			if strings.HasSuffix(name, ".jsonl") || strings.HasSuffix(name, ".jsonl.zst") {
				pathSet[p] = true
			}
		}
		return nil
	})
	var out []string
	for p := range pathSet {
		if strings.HasSuffix(p, ".zst") && pathSet[strings.TrimSuffix(p, ".zst")] {
			continue
		}
		out = append(out, p)
	}
	sort.Strings(out)
	return out
}

func openZstdStream(path string) (io.ReadCloser, func(killEarly bool) error, error) {
	zstdBin := findSystemTool("/usr/bin/zstd", "zstd")
	if zstdBin == "" {
		return nil, nil, os.ErrNotExist
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	cmd := exec.CommandContext(ctx, zstdBin, "-dc", "--", path)
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		cancel()
		return nil, nil, err
	}
	if err := cmd.Start(); err != nil {
		cancel()
		return nil, nil, err
	}
	closed := false
	finish := func(killEarly bool) error {
		if closed {
			return nil
		}
		closed = true
		defer cancel()
		if killEarly {
			_ = stdout.Close()
			cancel()
			if cmd.Process != nil {
				_ = cmd.Process.Kill()
			}
			_ = cmd.Wait()
			return nil
		}
		return cmd.Wait()
	}
	return stdout, finish, nil
}

func decompressZstd(path string, maxBytes int64) ([]byte, error) {
	zstdBin := findSystemTool("/usr/bin/zstd", "zstd")
	if zstdBin == "" {
		return nil, os.ErrNotExist
	}
	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, zstdBin, "-dc", "--", path)
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		return nil, err
	}
	if err := cmd.Start(); err != nil {
		return nil, err
	}
	var reader io.Reader = stdout
	if maxBytes > 0 {
		reader = io.LimitReader(stdout, maxBytes+1)
	}
	data, readErr := io.ReadAll(reader)
	exceeded := maxBytes > 0 && int64(len(data)) > maxBytes
	if exceeded || readErr != nil {
		_ = stdout.Close()
		cancel()
		if cmd.Process != nil {
			_ = cmd.Process.Kill()
		}
		_ = cmd.Wait()
		if exceeded {
			return nil, io.ErrShortBuffer
		}
		return nil, readErr
	}
	waitErr := cmd.Wait()
	// If zstd failed (e.g. truncated frame on dsh), return what was decompressed + error
	if waitErr != nil {
		return data, waitErr
	}
	return data, nil
}

func cloneCodexDays(src map[string]map[string][5]int64) map[string]map[string][5]int64 {
	out := make(map[string]map[string][5]int64, len(src))
	for d, models := range src {
		nm := make(map[string][5]int64, len(models))
		for m, t := range models {
			nm[m] = t
		}
		out[d] = nm
	}
	return out
}

func codexFileID(info os.FileInfo) (dev, ino uint64) {
	if st, ok := info.Sys().(*syscall.Stat_t); ok {
		return uint64(st.Dev), uint64(st.Ino)
	}
	return 0, 0
}

func tryCodexResume(f *os.File, prev *codexRolloutRecord) (*codexResumeState, map[string]map[string][5]int64) {
	if prev == nil || prev.Resume == nil {
		return nil, nil
	}
	st, err := f.Stat()
	if err != nil {
		return nil, nil
	}
	dev, ino := codexFileID(st)
	rs := prev.Resume
	if st.Size() <= prev.Size || st.Size() < rs.Offset || rs.Dev != dev || rs.Ino != ino || rs.Head != codexDigest(f, rs.Offset) {
		return nil, nil
	}
	days := cloneCodexDays(prev.Days)
	for _, day := range rs.Pending {
		models, ok := days[day]
		if !ok {
			return nil, nil
		}
		t, ok := models[rs.Model]
		if !ok || t[4] < 1 {
			return nil, nil
		}
		t[4]--
		if t == [5]int64{} {
			delete(models, rs.Model)
			if len(models) == 0 {
				delete(days, day)
			}
		} else {
			models[rs.Model] = t
		}
	}
	return rs, days
}

func readCodexRollout(path string, info os.FileInfo, prev *codexRolloutRecord, native bool) *codexRolloutRecord {
	mtime := float64(info.ModTime().UnixNano()) / 1e9
	rec := &codexRolloutRecord{
		Mtime:      mtime,
		HasMtime:   true,
		Size:       info.Size(),
		Session:    path,
		HasSession: true,
		Days:       map[string]map[string][5]int64{},
	}
	currentModel := "local"
	seenMeta := false
	typed := true
	var pendingPrompts []string
	var prevTotalUsage map[string]any
	seenRecords := false
	seenResponses := map[string]bool{}
	var offset int64
	done := false
	compressed := strings.HasSuffix(path, ".zst")
	resumable := !compressed

	addBucket := func(day, model string, delta [5]int64) {
		models, ok := rec.Days[day]
		if !ok {
			models = map[string][5]int64{}
			rec.Days[day] = models
		}
		cur := models[model]
		for i := 0; i < 5; i++ {
			cur[i] += delta[i]
		}
		models[model] = cur
	}

	var reader *bufio.Reader
	var file *os.File
	var zstdFinish func(killEarly bool) error
	if compressed {
		f, err := os.Open(path)
		if err != nil {
			rec.HasMtime = false
			resumable = false
			return rec
		}
		f.Close()
		stream, finish, err := openZstdStream(path)
		if err != nil {
			rec.HasMtime = false
			resumable = false
			return rec
		}
		zstdFinish = finish
		defer func() {
			if zstdFinish != nil {
				_ = zstdFinish(true)
			}
		}()
		reader = bufio.NewReaderSize(stream, 64*1024)
	} else {
		f, err := os.Open(path)
		if err != nil {
			rec.HasMtime = false
			return rec
		}
		defer f.Close()
		file = f
		if rs, days := tryCodexResume(f, prev); rs != nil {
			rec.Provider = prev.Provider
			rec.Session = prev.Session
			rec.HasSession = prev.HasSession
			rec.Days = days
			currentModel = rs.Model
			seenMeta = rs.Meta
			typed = rs.Typed
			pendingPrompts = append([]string(nil), rs.Pending...)
			prevTotalUsage = rs.Total
			seenRecords = rs.Records
			for _, k := range rs.Responses {
				seenResponses[k] = true
			}
			offset = rs.Offset
			done = rs.Done
		}
		_, _ = f.Seek(offset, io.SeekStart)
		reader = bufio.NewReaderSize(f, 64*1024)
	}

	processLine := func(line []byte, whole bool) {
		hasMarker := false
		for _, m := range codexMarkerBytes {
			if bytes.Contains(line, m) {
				hasMarker = true
				break
			}
		}
		if !hasMarker {
			return
		}
		var entry map[string]any
		if json.Unmarshal(line, &entry) != nil || entry == nil {
			return
		}
		if !whole {
			resumable = false
		}
		if entry["type"] == "session_meta" {
			if seenMeta {
				return
			}
			seenMeta = true
			meta := Obj(entry["payload"])
			rec.Provider = strings.ToLower(strings.TrimSpace(Str(meta["model_provider"])))
			if rec.Provider == "" || rec.Provider == CodexNativeProvider {
				if !native {
					rec.Skipped = true
					done = true
					return
				}
				currentModel = "codex"
			}
			typed = codexTypedSession(meta)
			rec.Session, rec.HasSession = codexRolloutSession(meta, typed, path)
			return
		}
		if !seenMeta {
			if !native {
				rec.Skipped = true
				done = true
				return
			}
			seenMeta = true
			currentModel = "codex"
		}
		if codexTypedPrompt(entry) {
			ts := entry["timestamp"]
			if ts == nil {
				resumable = false
				ts = mtime
			}
			if day, ok := LocalDay(ts); ok && typed {
				pendingPrompts = append(pendingPrompts, day)
			}
			return
		}
		if entry["type"] == "turn_context" {
			payload := Obj(entry["payload"])
			if m := Str(payload["model"]); m != "" {
				currentModel = m
			} else if m := Str(payload["model_slug"]); m != "" {
				currentModel = m
			}
			return
		}
		if sw := codexSettingsModel(entry); sw != "" {
			currentModel = sw
			return
		}

		var usage map[string]any
		var totalUsage map[string]any
		if entry["type"] == "token_usage_record" {
			seenRecords = true
			payload := Obj(entry["payload"])
			threadUsage := Obj(payload["thread_token_usage"])
			var counts [6]int64
			for i, field := range codexUsageFields {
				counts[i] = TokenCount(threadUsage[field])
			}
			respKey := codexResponseKey(Str(payload["response_id"]), counts)
			if seenResponses[respKey] {
				return
			}
			seenResponses[respKey] = true
			usage = Obj(payload["usage"])
		} else {
			payload, ok := entry["payload"].(map[string]any)
			if !ok {
				payload = entry
			}
			if entry["type"] == "response_item" {
				if inner, ok := payload["payload"].(map[string]any); ok {
					payload = inner
				}
			}
			if payload["type"] != "token_count" || seenRecords {
				return
			}
			infoObj := Obj(payload["info"])
			usage = Obj(infoObj["last_token_usage"])
			if tu, ok := infoObj["total_token_usage"].(map[string]any); ok && len(tu) > 0 {
				totalUsage = tu
			}
		}

		cacheRead := TokenCount(usage["cached_input_tokens"])
		cacheWrite := TokenCount(usage["cache_write_input_tokens"])
		in := TokenCount(usage["input_tokens"]) - cacheRead - cacheWrite
		if in < 0 {
			in = 0
		}
		out := TokenCount(usage["output_tokens"])
		if in == 0 && out == 0 && cacheRead == 0 && cacheWrite == 0 {
			return
		}
		if len(totalUsage) > 0 {
			if prevTotalUsage != nil && matchEqual(totalUsage, prevTotalUsage) {
				return
			}
			prevTotalUsage = totalUsage
		}
		ts := entry["timestamp"]
		if ts == nil {
			resumable = false
			ts = mtime
		}
		day, ok := LocalDay(ts)
		if !ok {
			return
		}
		addBucket(day, currentModel, [5]int64{in, out, cacheRead, cacheWrite, 0})
		for _, pDay := range pendingPrompts {
			addBucket(pDay, currentModel, [5]int64{0, 0, 0, 0, 1})
		}
		pendingPrompts = nil
	}

	readErr := false
	for !done {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		if err != nil && err != io.EOF {
			readErr = true
			break
		}
		whole := len(raw) > 0 && raw[len(raw)-1] == '\n'
		if whole {
			offset += int64(len(raw))
		}
		if bytes.IndexByte(raw, '\r') >= 0 {
			// Split on \r\n, \r, or \n
			norm := bytes.ReplaceAll(raw, []byte("\r\n"), []byte("\n"))
			norm = bytes.ReplaceAll(norm, []byte("\r"), []byte("\n"))
			for _, part := range bytes.Split(norm, []byte("\n")) {
				if len(part) > 0 {
					processLine(part, whole)
					if done {
						break
					}
				}
			}
		} else {
			processLine(raw, whole)
		}
		if err == io.EOF {
			break
		}
	}

	if zstdFinish != nil {
		if err := zstdFinish(done || readErr); err != nil {
			readErr = true
		}
	}

	if readErr {
		rec.HasMtime = false
		resumable = false
	} else if resumable && file != nil {
		if st, err := file.Stat(); err == nil {
			dev, ino := codexFileID(st)
			resps := make([]string, 0, len(seenResponses))
			for k := range seenResponses {
				resps = append(resps, k)
			}
			sort.Strings(resps)
			rec.Resume = &codexResumeState{
				Dev: dev, Ino: ino, Offset: offset, Head: codexDigest(file, offset),
				Model: currentModel, Meta: seenMeta, Typed: typed,
				Pending: append([]string(nil), pendingPrompts...),
				Total:   prevTotalUsage, Records: seenRecords, Responses: resps, Done: done,
			}
		}
	}

	for _, pDay := range pendingPrompts {
		addBucket(pDay, currentModel, [5]int64{0, 0, 0, 0, 1})
	}
	return rec
}

func codexRefreshStarted(now float64) float64 {
	raw := os.Getenv("OMARCHY_AGENT_USAGE_REFRESH_AT")
	if raw == "" {
		return now
	}
	started, err := strconv.ParseFloat(raw, 64)
	if err != nil {
		return now
	}
	if now-codexRefreshSeconds <= started && started <= now {
		return started
	}
	return now
}

func CodexRolloutCachePath() string {
	root, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(root, "codex-rollouts-"+sha1Hex16(CodexHome())+".json")
}

type codexCounts [5]int64

func (c *codexCounts) UnmarshalJSON(data []byte) error {
	var s []int64
	if err := json.Unmarshal(data, &s); err != nil || len(s) != 5 {
		return errors.New("bad codex counts")
	}
	copy(c[:], s)
	return nil
}

type codexOptString struct {
	present bool
	hasVal  bool
	val     string
}

func (o *codexOptString) UnmarshalJSON(data []byte) error {
	o.present = true
	if bytes.Equal(bytes.TrimSpace(data), []byte("null")) {
		o.hasVal = false
		return nil
	}
	var s string
	if err := json.Unmarshal(data, &s); err != nil {
		return err
	}
	o.hasVal = true
	o.val = s
	return nil
}

type codexDiskResume struct {
	File      []uint64       `json:"file"`
	Offset    int64          `json:"offset"`
	Head      string         `json:"head"`
	Model     string         `json:"model"`
	Meta      bool           `json:"meta"`
	Typed     bool           `json:"typed"`
	Pending   []string       `json:"pending"`
	Total     map[string]any `json:"total"`
	Records   bool           `json:"records"`
	Responses []string       `json:"responses"`
	Done      bool           `json:"done"`
}

type codexDiskFile struct {
	Mtime    *float64                          `json:"mtime"`
	Size     *int64                            `json:"size"`
	Provider *string                           `json:"provider"`
	Session  codexOptString                    `json:"session"`
	Skipped  bool                              `json:"skipped,omitempty"`
	Days     map[string]map[string]codexCounts `json:"days"`
	Resume   json.RawMessage                   `json:"resume,omitempty"`
}

type codexDiskCache struct {
	SchemaVersion int                        `json:"schemaVersion"`
	Zone          any                        `json:"zone"`
	ForcedAt      json.RawMessage            `json:"forcedAt"`
	Files         map[string]json.RawMessage `json:"files"`
}

func loadCodexCache(shared string, reuse bool, started float64) (map[string]*codexRolloutRecord, float64, bool) {
	if shared == "" {
		return map[string]*codexRolloutRecord{}, 0, false
	}
	raw, err := os.ReadFile(shared)
	if err != nil {
		return map[string]*codexRolloutRecord{}, 0, false
	}
	var disk codexDiskCache
	if json.Unmarshal(raw, &disk) != nil || disk.SchemaVersion != CodexRolloutSchema || !matchEqual(disk.Zone, currentZoneKey()) {
		return map[string]*codexRolloutRecord{}, 0, false
	}
	var forcedAt float64
	hasForcedAt := false
	if trimmed := bytes.TrimSpace(disk.ForcedAt); len(trimmed) > 0 && !bytes.Equal(trimmed, []byte("null")) {
		var f float64
		if json.Unmarshal(trimmed, &f) == nil && !math.IsNaN(f) && !math.IsInf(f, 0) {
			forcedAt = f
			hasForcedAt = true
		}
	}
	if !reuse && (!hasForcedAt || forcedAt < started) {
		return map[string]*codexRolloutRecord{}, 0, false
	}
	out := make(map[string]*codexRolloutRecord, len(disk.Files))
	for p, rawRec := range disk.Files {
		var df codexDiskFile
		if json.Unmarshal(rawRec, &df) != nil || df.Mtime == nil || math.IsNaN(*df.Mtime) || math.IsInf(*df.Mtime, 0) ||
			df.Size == nil || df.Provider == nil || !df.Session.present || df.Days == nil {
			continue
		}
		days := make(map[string]map[string][5]int64, len(df.Days))
		valid := true
		for day, mm := range df.Days {
			if mm == nil {
				valid = false
				break
			}
			dm := make(map[string][5]int64, len(mm))
			for model, counts := range mm {
				dm[model] = [5]int64(counts)
			}
			days[day] = dm
		}
		if !valid {
			continue
		}
		rec := &codexRolloutRecord{
			Mtime:      *df.Mtime,
			HasMtime:   true,
			Size:       *df.Size,
			Provider:   *df.Provider,
			Session:    df.Session.val,
			HasSession: df.Session.hasVal,
			Skipped:    df.Skipped,
			Days:       days,
		}
		if len(df.Resume) > 0 {
			var dr codexDiskResume
			if json.Unmarshal(df.Resume, &dr) == nil && len(dr.File) == 2 {
				rec.Resume = &codexResumeState{
					Dev: dr.File[0], Ino: dr.File[1], Offset: dr.Offset,
					Head: dr.Head, Model: dr.Model, Meta: dr.Meta, Typed: dr.Typed,
					Pending: dr.Pending, Total: dr.Total, Records: dr.Records,
					Responses: dr.Responses, Done: dr.Done,
				}
			}
		}
		out[p] = rec
	}
	return out, forcedAt, hasForcedAt
}

type codexDiskFileOut struct {
	Mtime    float64                        `json:"mtime"`
	Size     int64                          `json:"size"`
	Provider string                         `json:"provider"`
	Session  *string                        `json:"session"`
	Skipped  bool                           `json:"skipped,omitempty"`
	Days     map[string]map[string][5]int64 `json:"days"`
	Resume   *codexDiskResume               `json:"resume,omitempty"`
}

func saveCodexCache(shared string, files map[string]*codexRolloutRecord, forcedAt float64, hasForcedAt bool) error {
	rawFiles := make(map[string]codexDiskFileOut, len(files))
	for p, rec := range files {
		days := rec.Days
		if days == nil {
			days = map[string]map[string][5]int64{}
		}
		entry := codexDiskFileOut{
			Mtime: rec.Mtime, Size: rec.Size, Provider: rec.Provider,
			Skipped: rec.Skipped, Days: days,
		}
		if rec.HasSession {
			s := rec.Session
			entry.Session = &s
		}
		if rec.Resume != nil {
			pending, resps := rec.Resume.Pending, rec.Resume.Responses
			if pending == nil {
				pending = []string{}
			}
			if resps == nil {
				resps = []string{}
			}
			entry.Resume = &codexDiskResume{
				File: []uint64{rec.Resume.Dev, rec.Resume.Ino}, Offset: rec.Resume.Offset,
				Head: rec.Resume.Head, Model: rec.Resume.Model, Meta: rec.Resume.Meta,
				Typed: rec.Resume.Typed, Pending: pending, Total: rec.Resume.Total,
				Records: rec.Resume.Records, Responses: resps, Done: rec.Resume.Done,
			}
		}
		rawFiles[p] = entry
	}
	var forcedPtr *float64
	if hasForcedAt {
		forcedPtr = &forcedAt
	}
	return WriteJSON(shared, struct {
		SchemaVersion int                         `json:"schemaVersion"`
		Zone          any                         `json:"zone"`
		ForcedAt      *float64                    `json:"forcedAt"`
		Files         map[string]codexDiskFileOut `json:"files"`
	}{
		SchemaVersion: CodexRolloutSchema,
		Zone:          currentZoneKey(),
		ForcedAt:      forcedPtr,
		Files:         rawFiles,
	})
}

func loadCodexRollouts(cacheFile string, reuse, native bool) (map[string]*codexRolloutRecord, bool) {
	shared := ""
	if cacheFile != "" {
		shared = CodexRolloutCachePath()
	}
	type fileStat struct {
		path string
		info os.FileInfo
	}
	findRollouts := func() []fileStat {
		cutoff := float64(time.Now().UnixNano())/1e9 - float64(CodexWindowDays*24*3600)
		var found []fileStat
		seen := make(map[[2]uint64]bool)
		for _, root := range []string{filepath.Join(CodexHome(), "sessions"), filepath.Join(CodexHome(), "archived_sessions")} {
			if !dirExists(root) {
				continue
			}
			for _, p := range codexRolloutFiles(root) {
				info, err := os.Stat(p)
				if err != nil || !info.Mode().IsRegular() || float64(info.ModTime().UnixNano())/1e9 < cutoff {
					continue
				}
				// An archive may link to a live rollout. Separate files can
				// still contribute usage to the same session.
				if dev, ino := codexFileID(info); dev != 0 || ino != 0 {
					id := [2]uint64{dev, ino}
					if seen[id] {
						continue
					}
					seen[id] = true
				}
				found = append(found, fileStat{path: p, info: info})
			}
		}
		return found
	}

	started := codexRefreshStarted(float64(time.Now().UnixNano()) / 1e9)
	isCurrent := func(rec *codexRolloutRecord, info os.FileInfo) bool {
		if rec == nil || !rec.HasMtime {
			return false
		}
		if rs := rec.Resume; rs != nil {
			dev, ino := codexFileID(info)
			if rs.Dev != dev || rs.Ino != ino {
				return false
			}
		}
		mtime := float64(info.ModTime().UnixNano()) / 1e9
		return math.Abs(rec.Mtime-mtime) < 1e-6 && rec.Size == info.Size() && !(native && rec.Skipped)
	}

	scan := func(files []fileStat, cached map[string]*codexRolloutRecord, forcedAt float64, hasForcedAt bool) (map[string]*codexRolloutRecord, bool) {
		records := make(map[string]*codexRolloutRecord, len(files))
		kept := make(map[string]*codexRolloutRecord, len(files))
		complete := true
		changed := len(cached) != len(files)
		for _, fs := range files {
			rec := cached[fs.path]
			if !isCurrent(rec, fs.info) {
				changed = true
				prev := rec
				if prev != nil && prev.Skipped {
					prev = nil
				}
				rec = readCodexRollout(fs.path, fs.info, prev, native)
			}
			if !rec.HasMtime {
				complete = false
			} else {
				kept[fs.path] = rec
			}
			records[fs.path] = rec
		}
		if shared != "" && changed {
			stamp := forcedAt
			hasStamp := hasForcedAt
			if !reuse {
				stamp = float64(time.Now().UnixNano()) / 1e9
				hasStamp = true
			}
			if err := saveCodexCache(shared, kept, stamp, hasStamp); err != nil {
				Warn("could not write file cache (" + err.Error() + ")")
			}
		}
		return records, complete
	}

	if shared == "" {
		return scan(findRollouts(), map[string]*codexRolloutRecord{}, 0, false)
	}
	files := findRollouts()
	cached, forcedAt, hasForcedAt := loadCodexCache(shared, reuse, started)
	canReuse := reuse || (started > 0 && hasForcedAt && forcedAt >= started)
	allHit := canReuse && len(cached) == len(files)
	if allHit {
		for _, fs := range files {
			if !isCurrent(cached[fs.path], fs.info) {
				allHit = false
				break
			}
		}
	}
	if allHit {
		return cached, true
	}
	var records map[string]*codexRolloutRecord
	var complete bool
	WithExclusiveLock(shared+".lock", func() {
		c, fa, hfa := loadCodexCache(shared, reuse, started)
		records, complete = scan(findRollouts(), c, fa, hfa)
	})
	return records, complete
}

func (s *SharedSnapshot) getCodexURLs() map[string]string {
	if s == nil {
		return CodexProviderURLs()
	}
	s.codexURLsOnce.Do(func() {
		s.codexURLs = CodexProviderURLs()
	})
	return s.codexURLs
}

func (s *SharedSnapshot) getCodexData(reuse, native bool) (map[string]string, map[string]*codexRolloutRecord, bool) {
	if s == nil {
		urls := CodexProviderURLs()
		recs, ok := loadCodexRollouts(CodexRolloutCachePath(), reuse, native)
		return urls, recs, ok
	}
	urls := s.getCodexURLs()
	s.codexMu.Lock()
	defer s.codexMu.Unlock()
	if s.codexRecords == nil || (native && !s.codexNative) {
		needNative := native || s.preferCodexNative || CodexNativeRouted(urls)
		s.withScanSlot(func() {
			s.codexRecords, s.codexOK = loadCodexRollouts(CodexRolloutCachePath(), s.ReuseCodex && reuse, needNative)
		})
		s.codexNative = needNative
	}
	return urls, s.codexRecords, s.codexOK
}

func ScanCodexRouted(snap *SharedSnapshot, owner string, reuse bool) ([]UsageRow, bool) {
	urls := snap.getCodexURLs()
	if owner != "ollama" {
		hasOwner := false
		for _, u := range urls {
			if EndpointOwner(u) == owner {
				hasOwner = true
				break
			}
		}
		if !hasOwner {
			return nil, true
		}
	}
	urls, records, complete := snap.getCodexData(reuse, CodexNativeRouted(urls))
	var rows []UsageRow
	for _, rec := range records {
		for day, models := range rec.Days {
			for model, totals := range models {
				if CodexRouteOwner(rec.Provider, model, urls) == owner {
					rows = append(rows, UsageRow{
						Day: day, Session: rec.Session, HasSession: rec.HasSession,
						Provider: owner, Model: model,
						InputTokens: totals[0], OutputTokens: totals[1],
						CacheRead: totals[2], CacheWrite: totals[3],
						Prompts: totals[4],
					})
				}
			}
		}
	}
	return rows, complete
}
