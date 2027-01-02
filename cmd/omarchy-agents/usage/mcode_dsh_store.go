package usage

import (
	"bufio"
	"bytes"
	"encoding/json"
	"io"
	"io/fs"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
)

// ------------------------------------------------------------ MiniMax Code

func McodeDataDir() string {
	for _, name := range []string{"MINIMAX_DATA_DIR", "MAVIS_DATA_DIR"} {
		if v := strings.TrimSpace(os.Getenv(name)); v != "" {
			abs, err := filepath.Abs(ExpandPath(v))
			if err == nil {
				return abs
			}
			return ExpandPath(v)
		}
	}
	return filepath.Join(homeDir(), ".minimax")
}

func McodeRoutes(dataDir string) map[string]string {
	if dataDir == "" {
		dataDir = McodeDataDir()
	}
	data, err := os.ReadFile(filepath.Join(dataDir, "config.yaml"))
	if err != nil {
		return map[string]string{}
	}
	providers, ok := ParseYAMLBlocks(string(data))["custom_provider"].(map[string]any)
	if !ok {
		return map[string]string{}
	}
	routes := make(map[string]string, len(providers))
	for name, raw := range providers {
		entry, ok := raw.(map[string]any)
		if !ok {
			routes[name] = ""
			continue
		}
		if opts, ok := entry["options"].(map[string]any); ok {
			routes[name] = EndpointOwner(opts["baseURL"])
		} else {
			routes[name] = ""
		}
	}
	return routes
}

func McodeRouteOwner(provider any, routes map[string]string, model string) string {
	p := Str(provider)
	if p == "" || p == "minimax" || p == "minimax_api" || p == "minimax_oauth" {
		return "minimax"
	}
	if strings.HasPrefix(p, "custom_provider:") {
		name := strings.TrimPrefix(p, "custom_provider:")
		owner := routes[name]
		if owner == "" {
			return ""
		}
		if owner == "local" && CloudModel(model) {
			return "ollama"
		}
		return owner
	}
	return ""
}

func McodeScanMatch() map[string]any {
	routes := McodeRoutes("")
	keys := make([]string, 0, len(routes))
	for k := range routes {
		keys = append(keys, k)
	}
	sort.Strings(keys)
	items := make([][]string, len(keys))
	for i, k := range keys {
		items[i] = []string{k, routes[k]}
	}
	return map[string]any{"mcodeRoutes": items}
}

func mcodeTokens(usage map[string]any) (int64, int64, int64, int64) {
	in := TokenCount(usage["input"])
	out := TokenCount(usage["output"])
	cr := TokenCount(usage["cacheRead"])
	cw := TokenCount(usage["cacheWrite"])
	if in == 0 && out == 0 {
		in = TokenCount(usage["totalTokens"]) - cr - cw
		if in < 0 {
			in = 0
		}
	}
	return in, out, cr, cw
}

const mcodeIndexVersion = 1

type mcodeIndexRow struct {
	Day        string `json:"d"`
	Provider   string `json:"p,omitempty"`
	RouteModel string `json:"rm,omitempty"`
	Model      string `json:"m,omitempty"`
	Input      int64  `json:"i,omitempty"`
	Output     int64  `json:"o,omitempty"`
	CacheRead  int64  `json:"r,omitempty"`
	CacheWrite int64  `json:"w,omitempty"`
	Prompts    int64  `json:"pr,omitempty"`
}

type mcodeIndexEntry struct {
	Size    int64           `json:"s"`
	MtimeNs int64           `json:"mt"`
	Dev     uint64          `json:"d,omitempty"`
	Ino     uint64          `json:"i,omitempty"`
	Rows    []mcodeIndexRow `json:"rows,omitempty"`
}

type mcodeLine struct {
	Timestamp any `json:"timestamp"`
	Model     any `json:"model"`
	Message   *struct {
		Role      string          `json:"role"`
		Timestamp any             `json:"timestamp"`
		Model     any             `json:"model"`
		Provider  any             `json:"provider"`
		Usage     json.RawMessage `json:"usage"`
	} `json:"message"`
}

func mcodeLineDay(msgTS, entryTS any) (string, bool) {
	for _, v := range []any{msgTS, entryTS} {
		if v != nil {
			if day, ok := LocalDay(v); ok {
				return day, true
			}
		}
	}
	return "", false
}

type mcodeSnapshot struct {
	byOwner  map[string][]UsageRow
	complete bool
}

func appendMcodeRows(snap *mcodeSnapshot, session string, routes map[string]string, rows []mcodeIndexRow) {
	for _, r := range rows {
		routeModel := r.Model
		if r.RouteModel != "" {
			routeModel = r.RouteModel
		}
		route := McodeRouteOwner(r.Provider, routes, routeModel)
		if route == "" {
			continue
		}
		snap.byOwner[route] = append(snap.byOwner[route], UsageRow{
			Day:          r.Day,
			Session:      session,
			HasSession:   true,
			Provider:     route,
			Model:        r.Model,
			InputTokens:  r.Input,
			OutputTokens: r.Output,
			CacheRead:    r.CacheRead,
			CacheWrite:   r.CacheWrite,
			Prompts:      r.Prompts,
		})
	}
}

func parseMcodeSessionFile(path string) ([]mcodeIndexRow, bool) {
	f, err := os.Open(path)
	if err != nil {
		return nil, false
	}
	defer f.Close()

	type rowKey struct {
		day        string
		provider   string
		routeModel string
		model      string
	}
	var rows []mcodeIndexRow
	pos := map[rowKey]int{}
	addRow := func(day, provider, routeModel, model string, in, out, cr, cw, prompts int64) {
		k := rowKey{day: day, provider: provider, routeModel: routeModel, model: model}
		if idx, ok := pos[k]; ok {
			rows[idx].Input += in
			rows[idx].Output += out
			rows[idx].CacheRead += cr
			rows[idx].CacheWrite += cw
			rows[idx].Prompts += prompts
			return
		}
		pos[k] = len(rows)
		rows = append(rows, mcodeIndexRow{
			Day:        day,
			Provider:   provider,
			RouteModel: routeModel,
			Model:      model,
			Input:      in,
			Output:     out,
			CacheRead:  cr,
			CacheWrite: cw,
			Prompts:    prompts,
		})
	}

	var pending []string
	rawProvider := ""
	lastRouteModel := ""
	complete := true
	reader := bufio.NewReaderSize(f, 64*1024)
	for {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		var entry mcodeLine
		if json.Unmarshal(raw, &entry) == nil && entry.Message != nil {
			msg := entry.Message
			if day, ok := mcodeLineDay(msg.Timestamp, entry.Timestamp); ok {
				switch msg.Role {
				case "user":
					pending = append(pending, day)
				case "assistant":
					model := strings.TrimSpace(Str(msg.Model))
					if model == "" {
						model = strings.TrimSpace(Str(entry.Model))
					}
					if model == "" {
						model = "minimax"
					}
					rawProvider = Str(msg.Provider)
					lastRouteModel = model
					for _, pd := range pending {
						addRow(pd, rawProvider, "", model, 0, 0, 0, 0, 1)
					}
					pending = nil
					if u := bytes.TrimSpace(msg.Usage); len(u) > 0 && u[0] == '{' {
						var usage map[string]any
						if json.Unmarshal(u, &usage) == nil && usage != nil {
							in, out, cr, cw := mcodeTokens(usage)
							if in > 0 || out > 0 || cr > 0 || cw > 0 {
								addRow(day, rawProvider, "", model, in, out, cr, cw, 0)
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
			complete = false
			break
		}
	}
	for _, pd := range pending {
		addRow(pd, rawProvider, lastRouteModel, "", 0, 0, 0, 0, 1)
	}
	return rows, complete
}

func loadMcodeSnapshot() *mcodeSnapshot {
	snap := &mcodeSnapshot{byOwner: map[string][]UsageRow{}, complete: true}
	root := filepath.Join(McodeDataDir(), "v2", "sessions")
	if !dirExists(root) {
		return snap
	}
	routes := McodeRoutes("")
	var found []string
	_ = walkDirFollowRoot(root, func(p string, d fs.DirEntry, err error) error {
		if err != nil {
			snap.complete = false
			return nil
		}
		if !d.IsDir() && d.Name() == "messages.jsonl" {
			found = append(found, p)
		}
		return nil
	})
	sort.Strings(found)

	idxPath := diskIndexPath("mcode-index", resolvePath(root))
	zone := currentZoneKey()
	prevIdx := loadDiskIndex[mcodeIndexEntry](idxPath, mcodeIndexVersion, zone)
	currIdx := make(map[string]mcodeIndexEntry, len(found))
	idxDirty := false

	for _, path := range found {
		info, statErr := os.Stat(path)
		if statErr != nil {
			snap.complete = false
			continue
		}
		size, mtimeNs := info.Size(), info.ModTime().UnixNano()
		var dev, ino uint64
		if st, ok := info.Sys().(*syscall.Stat_t); ok {
			dev, ino = uint64(st.Dev), uint64(st.Ino)
		}
		session := "mcode:" + filepath.Dir(path)
		if held, ok := prevIdx[path]; ok && held.Size == size && held.MtimeNs == mtimeNs && held.Dev == dev && held.Ino == ino {
			currIdx[path] = held
			appendMcodeRows(snap, session, routes, held.Rows)
			continue
		}
		rows, fileOK := parseMcodeSessionFile(path)
		if !fileOK {
			snap.complete = false
		}
		appendMcodeRows(snap, session, routes, rows)
		if fileOK {
			currIdx[path] = mcodeIndexEntry{
				Size: size, MtimeNs: mtimeNs, Dev: dev, Ino: ino, Rows: rows,
			}
			idxDirty = true
		}
	}
	if snap.complete && (idxDirty || len(currIdx) != len(prevIdx)) {
		saveDiskIndex(idxPath, mcodeIndexVersion, zone, currIdx)
	}
	return snap
}

func ScanMcode(snap *SharedSnapshot, owner string) ([]UsageRow, bool) {
	var ms *mcodeSnapshot
	if snap != nil {
		snap.mcodeOnce.Do(func() {
			snap.withScanSlot(func() {
				snap.mcodeSnap = loadMcodeSnapshot()
			})
		})
		ms = snap.mcodeSnap
	} else {
		ms = loadMcodeSnapshot()
	}
	return ms.byOwner[owner], ms.complete
}

// ------------------------------------------------------------ Routed harnesses

func RoutedSources() []string {
	return []string{filepath.Join(ClaudeCodeDir(), "projects"), McodeDataDir(), CodexHome()}
}

func RoutedMatch() map[string]any {
	out := map[string]any{}
	for k, v := range ClaudeCodeScanMatch("") {
		out[k] = v
	}
	for k, v := range McodeScanMatch() {
		out[k] = v
	}
	for k, v := range CodexScanMatch() {
		out[k] = v
	}
	return out
}

func ScanRouted(snap *SharedSnapshot, owner string, reuse bool) ([]UsageRow, bool) {
	claudeRows, claudeOK := ClaudeCodeUsage(snap, owner, "", "", true, false)
	mcodeRows, mcodeOK := ScanMcode(snap, owner)
	var codexRows []UsageRow
	codexOK := true
	if owner != "local" {
		codexRows, codexOK = ScanCodexRouted(snap, owner, reuse)
	}
	out := make([]UsageRow, 0, len(claudeRows)+len(mcodeRows)+len(codexRows))
	out = append(out, claudeRows...)
	out = append(out, mcodeRows...)
	out = append(out, codexRows...)
	return out, claudeOK && mcodeOK && codexOK
}

// ------------------------------------------------------------ DeepSeek Harness (dsh)

const dshMaxLogBytes = 64 * 1024 * 1024

var dshLogNameRe = regexp.MustCompile(`^session(?:\.v([1-9][0-9]*))?\.jsonl(\.zstd)?$`)

func DSHHome() string {
	if cfg := strings.TrimSpace(os.Getenv("DSH_HOME")); cfg != "" {
		return ExpandPath(cfg)
	}
	return filepath.Join(homeDir(), ".dsh")
}

func dshSessionLogs(root string) ([]string, bool) {
	type gen struct {
		version int
		path    string
	}
	newest := map[string]gen{}
	complete := true
	_ = walkDirFollowRoot(root, func(p string, d fs.DirEntry, err error) error {
		if err != nil {
			complete = false
			return nil
		}
		if d.IsDir() {
			return nil
		}
		m := dshLogNameRe.FindStringSubmatch(d.Name())
		if m == nil {
			return nil
		}
		ver := 0
		if m[1] != "" {
			ver, _ = strconv.Atoi(m[1])
		}
		dir := filepath.Dir(p)
		if cur, ok := newest[dir]; !ok || ver > cur.version {
			newest[dir] = gen{version: ver, path: p}
		}
		return nil
	})
	out := make([]string, 0, len(newest))
	for _, g := range newest {
		out = append(out, g.path)
	}
	sort.Strings(out)
	return out, complete
}

func dshLogLines(path string) ([][]byte, bool) {
	var data []byte
	var err error
	if strings.HasSuffix(path, ".zstd") {
		f, openErr := os.Open(path)
		if openErr != nil {
			return nil, false
		}
		f.Close()
		data, err = decompressZstd(path, dshMaxLogBytes)
		if err != nil {
			if err == io.ErrShortBuffer {
				Warn("a DeepSeek Harness session log inflates past 64 MiB and was not scanned")
				return nil, false
			}
			if os.IsNotExist(err) {
				Warn("zstd is unavailable; DeepSeek Harness sessions were not scanned")
				return nil, false
			}
			if len(data) == 0 {
				return nil, false
			}
			// A torn final frame still leaves the complete frames before it.
		}
	} else {
		data, err = os.ReadFile(path)
		if err != nil {
			return nil, false
		}
	}
	parts := bytes.Split(data, []byte("\n"))
	if len(parts) <= 1 {
		return nil, true
	}
	return parts[:len(parts)-1], true
}

func dshUsageSample(event map[string]any) map[string]any {
	data := Obj(event["data"])
	if event["type"] == "assistant/message" {
		if u, ok := data["usage"].(map[string]any); ok {
			return u
		}
	}
	stream, ok := data["stream"].([]any)
	if !ok {
		return nil
	}
	for i := len(stream) - 1; i >= 0; i-- {
		rec := Obj(stream[i])
		chunk := Obj(rec["chunk"])
		if rec["type"] == "chunk" && chunk["type"] == "usage" {
			return Obj(chunk["usage"])
		}
	}
	return nil
}

type dshSlot struct {
	day      string
	hasDay   bool
	undated  bool
	session  string
	provider string
	model    string
	request  map[string]any
	sample   [4]int64
	prompts  int64
	seeded   bool // true if index >= start
}

const dshIndexVersion = 2

type dshIndexSlot struct {
	Day      string         `json:"d,omitempty"`
	HasDay   bool           `json:"hd,omitempty"`
	Undated  bool           `json:"ud,omitempty"`
	Session  string         `json:"s"`
	Provider string         `json:"p,omitempty"`
	Model    string         `json:"m,omitempty"`
	Request  map[string]any `json:"r,omitempty"`
	Sample   [4]int64       `json:"t,omitempty"`
	Prompts  int64          `json:"pr,omitempty"`
	Seeded   bool           `json:"sd,omitempty"`
}

type dshIndexEntry struct {
	Size    int64          `json:"s"`
	MtimeNs int64          `json:"mt"`
	Dev     uint64         `json:"d,omitempty"`
	Ino     uint64         `json:"i,omitempty"`
	Slots   []dshIndexSlot `json:"sl,omitempty"`
}

type dshSnapshot struct {
	slots    []dshSlot
	complete bool
}

var dshEventMarkers = [][]byte{
	[]byte(`"user/message"`),
	[]byte(`"request/header"`),
	[]byte(`"llm/retry-started"`),
	[]byte(`"assistant/message"`),
	[]byte(`"assistant/attempt"`),
	[]byte(`"session/end-seed"`),
	[]byte(`\/`),
}

type dshHeaderLine struct {
	Type     string `json:"type"`
	ID       any    `json:"id"`
	IsSeeded any    `json:"isSeeded"`
}

type dshUsageTokens struct {
	InputTokens      any `json:"inputTokens"`
	OutputTokens     any `json:"outputTokens"`
	CacheReadTokens  any `json:"cacheReadTokens"`
	CacheWriteTokens any `json:"cacheWriteTokens"`
}

type dshStreamChunk struct {
	Type  any             `json:"type"`
	Usage *dshUsageTokens `json:"usage"`
}

type dshStreamRec struct {
	Type  any             `json:"type"`
	Chunk *dshStreamChunk `json:"chunk"`
}

type dshEventData struct {
	Inherited any `json:"inherited"`
	Source    *struct {
		Kind any `json:"kind"`
	} `json:"source"`
	Header *struct {
		Config map[string]any `json:"config"`
	} `json:"header"`
	Turn   any             `json:"turn"`
	Step   any             `json:"step"`
	Usage  *dshUsageTokens `json:"usage"`
	Stream []dshStreamRec  `json:"stream"`
}

type dshParsedEvent struct {
	Type string        `json:"type"`
	Time any           `json:"time"`
	Data *dshEventData `json:"data"`
}

func dshLineHasEventMarker(line []byte) bool {
	for _, m := range dshEventMarkers {
		if bytes.Contains(line, m) {
			return true
		}
	}
	return false
}

func dshTypedUsageSample(kind string, data *dshEventData) ([4]int64, bool) {
	if data == nil {
		return [4]int64{}, false
	}
	if kind == "assistant/message" && data.Usage != nil {
		return [4]int64{
			Number(data.Usage.InputTokens),
			Number(data.Usage.OutputTokens),
			Number(data.Usage.CacheReadTokens),
			Number(data.Usage.CacheWriteTokens),
		}, true
	}
	for i := len(data.Stream) - 1; i >= 0; i-- {
		rec := data.Stream[i]
		if rec.Type == "chunk" && rec.Chunk != nil && rec.Chunk.Type == "usage" {
			if rec.Chunk.Usage == nil {
				return [4]int64{}, true
			}
			return [4]int64{
				Number(rec.Chunk.Usage.InputTokens),
				Number(rec.Chunk.Usage.OutputTokens),
				Number(rec.Chunk.Usage.CacheReadTokens),
				Number(rec.Chunk.Usage.CacheWriteTokens),
			}, true
		}
	}
	return [4]int64{}, false
}

func dshReadLine(r *bufio.Reader, scratch *[]byte) (line []byte, complete bool, n int64, err error) {
	frag, rerr := r.ReadSlice('\n')
	n = int64(len(frag))
	if rerr == nil {
		return frag[:len(frag)-1], true, n, nil
	}
	if rerr != bufio.ErrBufferFull {
		return nil, false, n, rerr
	}
	buf := (*scratch)[:0]
	buf = append(buf, frag...)
	for rerr == bufio.ErrBufferFull {
		frag, rerr = r.ReadSlice('\n')
		n += int64(len(frag))
		buf = append(buf, frag...)
	}
	*scratch = buf
	if rerr == nil {
		return buf[:len(buf)-1], true, n, nil
	}
	return nil, false, n, rerr
}

func dshStreamLog(path string, fn func(line []byte) bool) bool {
	var scratch []byte
	if strings.HasSuffix(path, ".zstd") {
		f, openErr := os.Open(path)
		if openErr != nil {
			return false
		}
		f.Close()
		stream, finish, err := openZstdStream(path)
		if err != nil {
			if os.IsNotExist(err) {
				Warn("zstd is unavailable; DeepSeek Harness sessions were not scanned")
			}
			return false
		}
		killEarly := false
		defer func() {
			_ = finish(killEarly)
		}()
		var totalBytes int64
		reader := bufio.NewReaderSize(io.LimitReader(stream, dshMaxLogBytes+1), 64*1024)
		for {
			line, complete, n, rerr := dshReadLine(reader, &scratch)
			totalBytes += n
			if totalBytes > dshMaxLogBytes {
				killEarly = true
				Warn("a DeepSeek Harness session log inflates past 64 MiB and was not scanned")
				return false
			}
			if complete {
				if !fn(line) {
					killEarly = true
					return true
				}
				continue
			}
			if rerr == io.EOF {
				break
			}
			if rerr != nil {
				killEarly = true
				return false
			}
		}
		waitErr := finish(false)
		if waitErr != nil && totalBytes == 0 {
			return false
		}
		// A torn final frame still leaves the complete frames before it.
		return true
	}

	f, err := os.Open(path)
	if err != nil {
		return false
	}
	defer f.Close()
	reader := bufio.NewReaderSize(f, 64*1024)
	for {
		line, complete, _, rerr := dshReadLine(reader, &scratch)
		if complete {
			if !fn(line) {
				return true
			}
			continue
		}
		if rerr == io.EOF {
			return true
		}
		if rerr != nil {
			return false
		}
	}
}

func parseDSHSessionLog(path string) (slots []dshSlot, sawLines bool, validHeader bool, readOK bool) {
	isSeeded := false
	session := ""
	provider, model := "", ""
	request := map[string]any{}
	hasLast := false
	var lastTurn, lastStep string
	var typed int64

	applySlot := func(turnStr, stepStr string, evTime any, sample [4]int64) {
		var day string
		var dayOK, undated bool
		if evTime == nil {
			dayOK = true
			undated = true
		} else {
			day, dayOK = LocalDay(evTime)
		}
		sl := dshSlot{
			day:      day,
			hasDay:   dayOK,
			undated:  undated,
			session:  session,
			provider: provider,
			model:    model,
			request:  request,
			sample:   sample,
			seeded:   true,
		}
		if hasLast && lastTurn == turnStr && lastStep == stepStr && len(slots) > 0 {
			sl.prompts = slots[len(slots)-1].prompts
			slots[len(slots)-1] = sl
		} else {
			sl.prompts = typed
			typed = 0
			slots = append(slots, sl)
		}
		hasLast = true
		lastTurn, lastStep = turnStr, stepStr
	}

	applyFallbackMap := func(ev map[string]any) {
		kind := Str(ev["type"])
		data := Obj(ev["data"])
		switch kind {
		case "session/end-seed":
			if isSeeded && data["inherited"] == true {
				for i := range slots {
					slots[i].seeded = false
					slots[i].prompts = 0
				}
				typed = 0
			}
		case "user/message":
			if Obj(data["source"])["kind"] == "user" {
				typed++
			}
		case "request/header":
			request = Obj(Obj(data["header"])["config"])
			provider = Str(request["provider"])
			model = Str(request["model"])
		case "llm/retry-started":
			if hasLast && lastTurn == Str(data["turn"]) && lastStep == Str(data["step"]) {
				hasLast = false
			}
		case "assistant/message", "assistant/attempt":
			usage := dshUsageSample(ev)
			if usage == nil {
				return
			}
			applySlot(Str(data["turn"]), Str(data["step"]), ev["time"], [4]int64{
				Number(usage["inputTokens"]),
				Number(usage["outputTokens"]),
				Number(usage["cacheReadTokens"]),
				Number(usage["cacheWriteTokens"]),
			})
		}
	}

	readOK = dshStreamLog(path, func(line []byte) bool {
		if !sawLines {
			sawLines = true
			var header dshHeaderLine
			if json.Unmarshal(line, &header) != nil || header.Type != "session" {
				return false
			}
			validHeader = true
			isSeeded = header.IsSeeded == true
			sessID := Str(header.ID)
			if sessID == "" {
				sessID = filepath.Base(filepath.Dir(path))
			}
			session = "dsh:" + sessID
			return true
		}
		if !dshLineHasEventMarker(line) {
			return true
		}
		var ev dshParsedEvent
		if err := json.Unmarshal(line, &ev); err != nil {
			// Fall back to generic map decoding on unexpected field shapes
			// (e.g. non-object data or non-array stream) for exact equivalence.
			if _, isTypeErr := err.(*json.UnmarshalTypeError); isTypeErr {
				var rawEv map[string]any
				if json.Unmarshal(line, &rawEv) == nil && rawEv != nil {
					applyFallbackMap(rawEv)
				}
			}
			return true
		}
		switch ev.Type {
		case "session/end-seed":
			if isSeeded && ev.Data != nil && ev.Data.Inherited == true {
				// Everything prior to this seed boundary is inherited history.
				for i := range slots {
					slots[i].seeded = false
					slots[i].prompts = 0
				}
				typed = 0
			}
		case "user/message":
			if ev.Data != nil && ev.Data.Source != nil && ev.Data.Source.Kind == "user" {
				typed++
			}
		case "request/header":
			request = map[string]any{}
			if ev.Data != nil && ev.Data.Header != nil && ev.Data.Header.Config != nil {
				request = ev.Data.Header.Config
			}
			provider = Str(request["provider"])
			model = Str(request["model"])
		case "llm/retry-started":
			turnStr, stepStr := "", ""
			if ev.Data != nil {
				turnStr, stepStr = Str(ev.Data.Turn), Str(ev.Data.Step)
			}
			if hasLast && lastTurn == turnStr && lastStep == stepStr {
				hasLast = false
			}
		case "assistant/message", "assistant/attempt":
			sample, ok := dshTypedUsageSample(ev.Type, ev.Data)
			if !ok {
				return true
			}
			applySlot(Str(ev.Data.Turn), Str(ev.Data.Step), ev.Time, sample)
		}
		return true
	})
	if !readOK {
		return nil, false, false, false
	}
	return slots, sawLines, validHeader, true
}

func loadDSHSnapshot() *dshSnapshot {
	snap := &dshSnapshot{complete: true}
	root := filepath.Join(DSHHome(), "sessions")
	if !dirExists(root) {
		return snap
	}
	logs, ok := dshSessionLogs(root)
	if !ok {
		snap.complete = false
	}
	idxPath := diskIndexPath("dsh-index", resolvePath(root))
	zone := currentZoneKey()
	prevIdx := loadDiskIndex[dshIndexEntry](idxPath, dshIndexVersion, zone)
	currIdx := make(map[string]dshIndexEntry, len(logs))
	idxDirty := false
	for _, path := range logs {
		info, statErr := os.Stat(path)
		if statErr != nil {
			snap.complete = false
			continue
		}
		size, mtimeNs := info.Size(), info.ModTime().UnixNano()
		var dev, ino uint64
		if st, ok := info.Sys().(*syscall.Stat_t); ok {
			dev, ino = uint64(st.Dev), uint64(st.Ino)
		}
		if held, ok := prevIdx[path]; ok && held.Size == size && held.MtimeNs == mtimeNs && held.Dev == dev && held.Ino == ino {
			currIdx[path] = held
			for _, s := range held.Slots {
				snap.slots = append(snap.slots, dshSlot{
					day: s.Day, hasDay: s.HasDay, undated: s.Undated, session: s.Session, provider: s.Provider,
					model: s.Model, request: s.Request, sample: s.Sample, prompts: s.Prompts, seeded: s.Seeded,
				})
			}
			continue
		}
		slots, sawLines, validHeader, readOK := parseDSHSessionLog(path)
		if !readOK {
			snap.complete = false
			continue
		}
		if !sawLines {
			currIdx[path] = dshIndexEntry{Size: size, MtimeNs: mtimeNs, Dev: dev, Ino: ino}
			idxDirty = true
			continue
		}
		if !validHeader {
			continue
		}
		snap.slots = append(snap.slots, slots...)
		idxSlots := make([]dshIndexSlot, len(slots))
		for i, s := range slots {
			idxSlots[i] = dshIndexSlot{
				Day: s.day, HasDay: s.hasDay, Undated: s.undated, Session: s.session, Provider: s.provider,
				Model: s.model, Request: s.request, Sample: s.sample, Prompts: s.prompts, Seeded: s.seeded,
			}
		}
		currIdx[path] = dshIndexEntry{Size: size, MtimeNs: mtimeNs, Dev: dev, Ino: ino, Slots: idxSlots}
		idxDirty = true
	}
	if snap.complete && (idxDirty || len(currIdx) != len(prevIdx)) {
		saveDiskIndex(idxPath, dshIndexVersion, zone, currIdx)
	}
	return snap
}

func ScanDSHSessions(snap *SharedSnapshot, accept AcceptFunc) ([]UsageRow, bool) {
	var ds *dshSnapshot
	if snap != nil {
		snap.dshOnce.Do(func() {
			snap.withScanSlot(func() {
				snap.dshSnap = loadDSHSnapshot()
			})
		})
		ds = snap.dshSnap
	} else {
		ds = loadDSHSnapshot()
	}
	today := Today()
	var rows []UsageRow
	for _, sl := range ds.slots {
		if !sl.seeded || !sl.hasDay {
			continue
		}
		if !accept(sl.provider, sl.model, sl.request) {
			continue
		}
		if sl.sample[0] == 0 && sl.sample[1] == 0 && sl.sample[2] == 0 && sl.sample[3] == 0 && sl.prompts == 0 {
			continue
		}
		day := sl.day
		if sl.undated {
			day = today
		}
		rows = append(rows, UsageRow{
			Day: day, Session: sl.session, HasSession: true,
			Provider: sl.provider, Model: sl.model,
			InputTokens: sl.sample[0], OutputTokens: sl.sample[1],
			CacheRead: sl.sample[2], CacheWrite: sl.sample[3],
			Prompts: sl.prompts,
		})
	}
	return rows, ds.complete
}
