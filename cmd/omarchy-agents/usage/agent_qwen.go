package usage

import (
	"bufio"
	"bytes"
	"crypto/sha1"
	"encoding/hex"
	"encoding/json"
	"io"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"syscall"
)

const (
	qwenAPIResponseEvent = "qwen-code.api_response"
	qwenAPIErrorEvent    = "qwen-code.api_error"
	qwenMaxModelNameLen  = 120
	qwenIndexVersion     = 4
	qwenIndexHeadBytes   = 4096
)

var (
	qwenThoughtsInOutput = map[string]bool{"openai": true, "openai-responses": true, "qwen-oauth": true}
	qwenProviders        = map[string]bool{
		"alibaba-coding-plan":        true,
		"alibaba-coding-plan-cn":     true,
		"alibaba-token-plan":         true,
		"alibaba-token-plan-cn":      true,
		"qwen-token-plan":            true,
		"qwen-token-plan-cn":         true,
		"qwen-token-plan-individual": true,
		"qwen-portal":                true,
	}
	qwenBaseURLEnv = map[string]string{
		"openai":           "OPENAI_BASE_URL",
		"openai-responses": "OPENAI_BASE_URL",
		"anthropic":        "ANTHROPIC_BASE_URL",
	}
)

func qwenModelLabel(raw any) (string, bool) {
	v := lastPathSegment(Str(raw), "")
	if len(v) > qwenMaxModelNameLen {
		return "", false
	}
	if v == "" {
		return "qwen", true
	}
	return v, true
}

func qwenResolveDir(v string) string {
	s := strings.TrimSpace(v)
	if s == "" {
		return ""
	}
	p := ExpandPath(s)
	if filepath.IsAbs(p) {
		return p
	}
	return ""
}

func qwenHome() string {
	if d := qwenResolveDir(os.Getenv("QWEN_HOME")); d != "" {
		return d
	}
	return filepath.Join(homeDir(), ".qwen")
}

func qwenRuntimeDirs() []string {
	home := qwenHome()
	rtOut := qwenResolveDir(Str(Obj(ReadJSON(filepath.Join(home, "settings.json"))["advanced"])["runtimeOutputDir"]))
	var dirs []string
	seen := map[string]bool{}
	for _, cand := range []string{qwenResolveDir(os.Getenv("QWEN_RUNTIME_DIR")), rtOut, home} {
		if cand != "" && !seen[cand] {
			seen[cand] = true
			dirs = append(dirs, cand)
		}
	}
	return dirs
}

func qwenChatFiles() []string {
	var files []string
	seen := map[string]bool{}
	for _, base := range qwenRuntimeDirs() {
		matches, err := filepath.Glob(filepath.Join(base, "projects", "*", "chats", "*.jsonl"))
		if err != nil {
			continue
		}
		sort.Strings(matches)
		for _, p := range matches {
			if !strings.HasSuffix(p, ".ledger.jsonl") && !seen[p] {
				seen[p] = true
				files = append(files, p)
			}
		}
	}
	return files
}

func qwenEnvFiles(home string) []string {
	cands := []string{
		filepath.Join(home, ".env"),
		filepath.Join(homeDir(), ".qwen", ".env"),
	}
	if dirExists(home) || dirExists(filepath.Join(homeDir(), ".qwen")) || FindCommand("qwen") != "" {
		cands = append(cands, filepath.Join(homeDir(), ".env"))
	}
	var out []string
	seen := map[string]bool{}
	for _, p := range cands {
		if !seen[p] {
			seen[p] = true
			out = append(out, p)
		}
	}
	return out
}

type qwenRouteConfig struct {
	routes   map[[2]string]string
	urls     map[string]string
	selAuth  string
	selModel string
	launched map[[2]string]bool
}

func loadQwenRouteConfig(home string) qwenRouteConfig {
	settings := ReadJSON(filepath.Join(home, "settings.json"))
	// modelRoutes
	routes := map[[2]string]string{}
	providers := Obj(settings["modelProviders"])
	for prov, rawEntries := range providers {
		for _, entry := range sliceOfMaps(rawEntries) {
			id, idOK := entry["id"].(string)
			u, uOK := entry["baseUrl"].(string)
			if idOK && uOK && strings.TrimSpace(u) != "" {
				auth := prov
				if prov == "openai" && entry["wireApi"] == "responses" {
					auth = "openai-responses"
				}
				k := [2]string{auth, id}
				if _, exists := routes[k]; !exists {
					routes[k] = strings.TrimSpace(u)
				}
			}
		}
	}
	// baseURLs
	envLayer := map[string]string{}
	for _, kv := range os.Environ() {
		if k, v, ok := strings.Cut(kv, "="); ok {
			envLayer[k] = v
		}
	}
	layers := []map[string]string{envLayer}
	for _, ef := range qwenEnvFiles(home) {
		layers = append(layers, ParseDotenv(ef))
	}
	settingsEnv := map[string]string{}
	for k, v := range Obj(settings["env"]) {
		if s, ok := v.(string); ok {
			settingsEnv[k] = s
		}
	}
	layers = append(layers, settingsEnv)

	authObj := Obj(Obj(settings["security"])["auth"])
	savedBase := ""
	if s, ok := authObj["baseUrl"].(string); ok {
		savedBase = strings.TrimSpace(s)
	}
	urls := map[string]string{}
	for authType, envKey := range qwenBaseURLEnv {
		u := ""
		for _, layer := range layers {
			if v := strings.TrimSpace(layer[envKey]); v != "" {
				u = v
				break
			}
		}
		if u == "" && (authObj["selectedType"] == nil || authObj["selectedType"] == authType) {
			u = savedBase
		}
		if u != "" {
			urls[authType] = u
		}
	}
	// selectedRoute
	selAuth, _ := authObj["selectedType"].(string)
	selModel, _ := Obj(settings["model"])["name"].(string)

	// omarchyLaunches
	launched := map[[2]string]bool{}
	overlayMatches, _ := filepath.Glob(filepath.Join(homeDir(), ".config", "omarchy", "agent-local", "overlays", "qwen-*.json"))
	sort.Strings(overlayMatches)
	for _, p := range overlayMatches {
		if m, ok := ReadJSON(p)["model"].(string); ok && m != "" {
			launched[[2]string{"openai", m}] = true
		}
	}
	return qwenRouteConfig{routes: routes, urls: urls, selAuth: selAuth, selModel: selModel, launched: launched}
}

func (rc qwenRouteConfig) owner(authType, model string) string {
	if authType == "qwen-oauth" {
		return "qwen"
	}
	k := [2]string{authType, model}
	if rc.launched[k] {
		if _, hasRoute := rc.routes[k]; !hasRoute {
			return "local"
		}
	}
	u := rc.routes[k]
	if u == "" {
		// Deterministic fallback across routes matching model.
		var matchingKeys [][2]string
		for rk := range rc.routes {
			if rk[1] == model {
				matchingKeys = append(matchingKeys, rk)
			}
		}
		sort.Slice(matchingKeys, func(i, j int) bool { return matchingKeys[i][0] < matchingKeys[j][0] })
		if len(matchingKeys) > 0 {
			u = rc.routes[matchingKeys[0]]
		}
	}
	if u == "" {
		u = rc.urls[authType]
	}
	if u != "" {
		return ClaudeCodeOwner(model, true, u)
	}
	if authType == "" {
		return "qwen"
	}
	return ""
}

func QwenHarnessSources() []string {
	return qwenRuntimeDirs()
}

func QwenHarnessMatch() map[string]any {
	rc := loadQwenRouteConfig(qwenHome())
	var routeArr [][]string
	for k, u := range rc.routes {
		routeArr = append(routeArr, []string{k[0], k[1], u})
	}
	sort.Slice(routeArr, func(i, j int) bool {
		if routeArr[i][0] != routeArr[j][0] {
			return routeArr[i][0] < routeArr[j][0]
		}
		return routeArr[i][1] < routeArr[j][1]
	})
	var urlArr [][]string
	for k, u := range rc.urls {
		urlArr = append(urlArr, []string{k, u})
	}
	sort.Slice(urlArr, func(i, j int) bool { return urlArr[i][0] < urlArr[j][0] })
	var launchArr [][]string
	for k := range rc.launched {
		launchArr = append(launchArr, []string{k[0], k[1]})
	}
	sort.Slice(launchArr, func(i, j int) bool {
		if launchArr[i][0] != launchArr[j][0] {
			return launchArr[i][0] < launchArr[j][0]
		}
		return launchArr[i][1] < launchArr[j][1]
	})
	b, _ := json.Marshal([]any{routeArr, urlArr, []string{rc.selAuth, rc.selModel}, launchArr})
	h := sha1.Sum(b)
	return map[string]any{"qwenRoutes": hex.EncodeToString(h[:])}
}

type qwenIndexRow struct {
	Kind     string   `json:"k"` // "p", "r", "e"
	Key      string   `json:"id"`
	Stamp    any      `json:"ts,omitempty"`
	Session  string   `json:"s"`
	Model    string   `json:"m,omitempty"`
	Counts   [3]int64 `json:"c,omitempty"`
	AuthType string   `json:"a,omitempty"`
	RawModel string   `json:"rm,omitempty"`
	IsCopy   bool     `json:"cp,omitempty"`
}

type qwenIndexEntry struct {
	Size    int64          `json:"size"`
	MtimeNs int64          `json:"mtime"`
	Dev     uint64         `json:"dev"`
	Ino     uint64         `json:"ino"`
	Offset  int64          `json:"offset"`
	Head    string         `json:"head"`
	Tail    string         `json:"tail,omitempty"`
	Rows    []qwenIndexRow `json:"rows,omitempty"`
}

type qwenDiskIndex struct {
	Version int                       `json:"version"`
	Files   map[string]qwenIndexEntry `json:"files"`
}

func qwenIndexPath() string {
	root, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(root, "qwen-index-"+sha256Hex16(strings.Join(QwenHarnessSources(), "\x00"))+".json")
}

func qwenReadDigests(path string, length int64) (head, tail string) {
	f, err := os.Open(path)
	if err != nil {
		return "", ""
	}
	defer f.Close()
	if length <= 0 {
		empty := hex.EncodeToString(sha1.New().Sum(nil))
		return empty, empty
	}
	n := length
	if n > qwenIndexHeadBytes {
		n = qwenIndexHeadBytes
	}
	h := sha1.New()
	if _, err := io.CopyN(h, f, n); err != nil {
		return "", ""
	}
	head = hex.EncodeToString(h.Sum(nil))
	if length <= qwenIndexHeadBytes {
		return head, head
	}
	if _, err := f.Seek(length-qwenIndexHeadBytes, io.SeekStart); err != nil {
		return "", ""
	}
	ht := sha1.New()
	if _, err := io.CopyN(ht, f, qwenIndexHeadBytes); err != nil {
		return "", ""
	}
	return head, hex.EncodeToString(ht.Sum(nil))
}

func loadQwenDiskIndex(path string) map[string]qwenIndexEntry {
	if path == "" {
		return map[string]qwenIndexEntry{}
	}
	raw, err := os.ReadFile(path)
	if err != nil {
		return map[string]qwenIndexEntry{}
	}
	var idx qwenDiskIndex
	if err := json.Unmarshal(raw, &idx); err != nil || idx.Version != qwenIndexVersion || idx.Files == nil {
		return map[string]qwenIndexEntry{}
	}
	return idx.Files
}

func saveQwenDiskIndex(path string, files map[string]qwenIndexEntry) {
	if path == "" {
		return
	}
	raw, err := json.Marshal(qwenDiskIndex{Version: qwenIndexVersion, Files: files})
	if err != nil {
		return
	}
	WithExclusiveLock(path+".lock", func() {
		_ = writeAtomicFile(path, raw, 0o700, 0o600, false)
	})
}

func qwenParseLine(raw []byte, stem string, mtimeMs int64) (qwenIndexRow, bool) {
	if !bytes.Contains(raw, []byte(`"user"`)) &&
		!bytes.Contains(raw, []byte(qwenAPIResponseEvent)) &&
		!bytes.Contains(raw, []byte(qwenAPIErrorEvent)) {
		return qwenIndexRow{}, false
	}
	var rec map[string]any
	if json.Unmarshal(raw, &rec) != nil || rec == nil {
		return qwenIndexRow{}, false
	}
	sess := Str(rec["sessionId"])
	if sess == "" {
		sess = stem
	}
	uuid := Str(rec["uuid"])
	isCopy := rec["forkedFrom"] != nil

	if rec["type"] == "user" {
		sub := rec["subtype"]
		if sub != nil && sub != "mid_turn_user_message" {
			return qwenIndexRow{}, false
		}
		stVal, ok := qwenTrustedTime(rec["timestamp"])
		if !ok || uuid == "" {
			return qwenIndexRow{}, false
		}
		if stVal == nil {
			stVal = mtimeMs
		}
		return qwenIndexRow{Kind: "p", Key: uuid, Stamp: stVal, Session: sess, IsCopy: isCopy}, true
	}
	if rec["type"] != "system" || rec["subtype"] != "ui_telemetry" {
		return qwenIndexRow{}, false
	}
	ev := Obj(Obj(rec["systemPayload"])["uiEvent"])
	evName := Str(ev["event.name"])
	if evName == qwenAPIErrorEvent && uuid != "" {
		stVal, _ := qwenTrustedTime(ev["event.timestamp"], rec["timestamp"])
		if stVal == nil {
			stVal = mtimeMs
		}
		return qwenIndexRow{
			Kind: "e", Key: uuid, Stamp: stVal, Session: sess,
			AuthType: Str(ev["auth_type"]), RawModel: Str(ev["model"]), IsCopy: isCopy,
		}, true
	}
	if evName != qwenAPIResponseEvent {
		return qwenIndexRow{}, false
	}
	stVal, ok := qwenTrustedTime(ev["event.timestamp"], rec["timestamp"])
	model, mOK := qwenModelLabel(ev["model"])
	if !ok || !mOK {
		return qwenIndexRow{}, false
	}
	if stVal == nil {
		stVal = mtimeMs
	}
	if _, dOK := LocalDay(stVal); !dOK {
		return qwenIndexRow{}, false
	}
	cached := TokenCount(ev["cached_content_token_count"])
	prompt := TokenCount(ev["input_token_count"])
	if prompt == 0 {
		prompt = cached
	}
	if cached > prompt {
		cached = prompt
	}
	output := TokenCount(ev["output_token_count"])
	authType := Str(ev["auth_type"])
	if !qwenThoughtsInOutput[authType] {
		thoughts := TokenCount(ev["thoughts_token_count"])
		total := TokenCount(ev["total_token_count"])
		if total > 0 {
			rem := total - prompt - output
			if rem < 0 {
				rem = 0
			}
			if thoughts > rem {
				thoughts = rem
			}
		}
		output += thoughts
	}
	if prompt+output <= 0 {
		return qwenIndexRow{}, false
	}
	key := uuid
	if key == "" {
		key = Str(ev["response_id"])
	}
	if key == "" {
		return qwenIndexRow{}, false
	}
	return qwenIndexRow{
		Kind: "r", Key: key, Stamp: stVal, Session: sess, Model: model,
		Counts:   [3]int64{prompt - cached, output, cached},
		AuthType: authType, RawModel: Str(ev["model"]), IsCopy: isCopy,
	}, true
}

type qwenHarnessSnapshot struct {
	byOwner  map[string][]UsageRow
	complete bool
}

func qwenTrustedTime(values ...any) (any, bool) {
	present := false
	for _, v := range values {
		if v != nil {
			present = true
			if _, ok := LocalDay(v); ok {
				return v, true
			}
		}
	}
	return nil, !present
}

func loadQwenHarnessSnapshot() *qwenHarnessSnapshot {
	snap := &qwenHarnessSnapshot{byOwner: map[string][]UsageRow{}, complete: true}
	rc := loadQwenRouteConfig(qwenHome())

	indexPath := qwenIndexPath()
	prevIndex := loadQwenDiskIndex(indexPath)
	currIndex := make(map[string]qwenIndexEntry, len(prevIndex))
	indexDirty := false

	type keyedRow struct {
		rowKey [2]string
		owner  string
		row    UsageRow
	}
	var originals, copies []keyedRow

	for _, path := range qwenChatFiles() {
		info, err := os.Stat(path)
		if err != nil {
			Warn("skipping " + path + ": " + err.Error())
			snap.complete = false
			continue
		}
		var dev, ino uint64
		if st, ok := info.Sys().(*syscall.Stat_t); ok {
			dev, ino = uint64(st.Dev), uint64(st.Ino)
		}
		size := info.Size()
		mtimeNs := info.ModTime().UnixNano()

		entry, hasPrev := prevIndex[path]
		if !hasPrev || entry.Size != size || entry.MtimeNs != mtimeNs || entry.Dev != dev || entry.Ino != ino {
			var offset int64
			var rows []qwenIndexRow
			if hasPrev && entry.Offset > 0 && size > entry.Offset && entry.Dev == dev && entry.Ino == ino && entry.Head != "" && entry.Tail != "" {
				h, tl := qwenReadDigests(path, entry.Offset)
				if h == entry.Head && tl == entry.Tail {
					offset = entry.Offset
					rows = append([]qwenIndexRow(nil), entry.Rows...)
				}
			}
			f, err := os.Open(path)
			if err != nil {
				Warn("skipping " + path + ": " + err.Error())
				snap.complete = false
				continue
			}
			if offset > 0 {
				if _, err := f.Seek(offset, io.SeekStart); err != nil {
					f.Close()
					Warn("skipping " + path + ": " + err.Error())
					snap.complete = false
					continue
				}
			}
			stem := strings.TrimSuffix(filepath.Base(path), filepath.Ext(path))
			mtimeMs := mtimeNs / 1_000_000
			reader := bufio.NewReaderSize(f, 64*1024)
			readOK := true
			for {
				raw, err := reader.ReadBytes('\n')
				if len(raw) == 0 && err == io.EOF {
					break
				}
				if err != nil && err != io.EOF {
					snap.complete = false
					readOK = false
					break
				}
				if len(raw) == 0 || raw[len(raw)-1] != '\n' {
					break
				}
				offset += int64(len(raw))
				if row, ok := qwenParseLine(raw, stem, mtimeMs); ok {
					rows = append(rows, row)
				}
			}
			f.Close()
			h, tl := qwenReadDigests(path, offset)
			entry = qwenIndexEntry{
				Size:    size,
				MtimeNs: mtimeNs,
				Dev:     dev,
				Ino:     ino,
				Offset:  offset,
				Head:    h,
				Tail:    tl,
				Rows:    rows,
			}
			if readOK {
				currIndex[path] = entry
				indexDirty = true
			}
		} else {
			currIndex[path] = entry
		}

		// Backward pass: assign each prompt the owner of the next request.
		billed := make([]string, len(entry.Rows))
		answered := rc.owner(rc.selAuth, rc.selModel)
		for i := len(entry.Rows) - 1; i >= 0; i-- {
			r := entry.Rows[i]
			if r.Kind == "r" || r.Kind == "e" {
				answered = rc.owner(r.AuthType, r.RawModel)
				billed[i] = answered
			} else {
				billed[i] = answered
			}
		}
		for i, r := range entry.Rows {
			if r.Kind == "e" || billed[i] == "" {
				continue
			}
			day, dOK := LocalDay(r.Stamp)
			if !dOK || day == "" {
				continue
			}
			var prompts int64
			if r.Kind == "p" {
				prompts = 1
			}
			kr := keyedRow{
				rowKey: [2]string{r.Kind, r.Key},
				owner:  billed[i],
				row: UsageRow{
					Day: day, Session: r.Session, HasSession: true, Model: r.Model,
					InputTokens: r.Counts[0], OutputTokens: r.Counts[1], CacheRead: r.Counts[2],
					Prompts: prompts,
				},
			}
			if r.IsCopy {
				copies = append(copies, kr)
			} else {
				originals = append(originals, kr)
			}
		}
	}
	if snap.complete && (indexDirty || len(currIndex) != len(prevIndex)) {
		saveQwenDiskIndex(indexPath, currIndex)
	}

	seenPerOwner := map[string]map[[2]string]bool{}
	for _, list := range [][]keyedRow{originals, copies} {
		for _, kr := range list {
			seen, ok := seenPerOwner[kr.owner]
			if !ok {
				seen = map[[2]string]bool{}
				seenPerOwner[kr.owner] = seen
			}
			if !seen[kr.rowKey] {
				seen[kr.rowKey] = true
				snap.byOwner[kr.owner] = append(snap.byOwner[kr.owner], kr.row)
			}
		}
	}
	return snap
}

func QwenHarnessRows(snap *SharedSnapshot, owner string) ([]UsageRow, bool) {
	var qs *qwenHarnessSnapshot
	if snap != nil {
		snap.qwenOnce.Do(func() {
			snap.withScanSlot(func() {
				snap.qwenSnap = loadQwenHarnessSnapshot()
			})
		})
		qs = snap.qwenSnap
	} else {
		qs = loadQwenHarnessSnapshot()
	}
	return qs.byOwner[owner], qs.complete
}

func collectQwen(opts CollectOptions) map[string]any {
	sources := append([]string{}, qwenRuntimeDirs()...)
	sources = append(sources, PiSessionRoots()...)
	sources = append(sources, OpenCodeDB())
	sources = append(sources, RoutedSources()...)
	match := QwenHarnessMatch()
	for k, v := range RoutedMatch() {
		match[k] = v
	}
	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	stats, _ := CachedScan("qwen", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		tRows, tOK := QwenHarnessRows(opts.Snapshot, "qwen")
		for _, r := range tRows {
			st.AddRow(r, r.Model)
		}
		accept := func(provider, model string, entry map[string]any) bool {
			return qwenProviders[strings.ToLower(provider)]
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "qwen", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, dbRows, routedRows} {
			for _, r := range list {
				m, ok := qwenModelLabel(r.Model)
				if !ok || m == "" {
					m = "qwen"
				}
				st.AddRow(r, m)
			}
		}
		return st.Snapshot(), tOK && piOK && dbOK && routedOK
	}, match)

	inUse := Number(stats["totalSessions"]) > 0
	rec := BaseRecord("qwen", "Qwen Code", map[string]any{
		"ready":         inUse,
		"hasLocalStats": inUse,
	})
	for k, v := range stats {
		rec[k] = v
	}
	return rec
}
