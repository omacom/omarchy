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

func mcodeDay(msg, entry map[string]any) (string, bool) {
	for _, v := range []any{msg["timestamp"], entry["timestamp"]} {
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
	for _, path := range found {
		session := "mcode:" + filepath.Dir(path)
		var pending []string
		route := "minimax"
		f, err := os.Open(path)
		if err != nil {
			snap.complete = false
			continue
		}
		reader := bufio.NewReaderSize(f, 64*1024)
		for {
			raw, err := reader.ReadBytes('\n')
			if len(raw) == 0 && err == io.EOF {
				break
			}
			var entry map[string]any
			if json.Unmarshal(raw, &entry) == nil && entry != nil {
				if msg, ok := entry["message"].(map[string]any); ok {
					if day, ok := mcodeDay(msg, entry); ok {
						switch msg["role"] {
						case "user":
							pending = append(pending, day)
						case "assistant":
							model := strings.TrimSpace(Str(msg["model"]))
							if model == "" {
								model = strings.TrimSpace(Str(entry["model"]))
							}
							if model == "" {
								model = "minimax"
							}
							route = McodeRouteOwner(msg["provider"], routes, model)
							if route != "" {
								for _, pd := range pending {
									snap.byOwner[route] = append(snap.byOwner[route], UsageRow{
										Day: pd, Session: session, HasSession: true,
										Provider: route, Model: model, Prompts: 1,
									})
								}
							}
							pending = nil
							if route != "" {
								if usage, ok := msg["usage"].(map[string]any); ok {
									in, out, cr, cw := mcodeTokens(usage)
									if in > 0 || out > 0 || cr > 0 || cw > 0 {
										snap.byOwner[route] = append(snap.byOwner[route], UsageRow{
											Day: day, Session: session, HasSession: true,
											Provider: route, Model: model,
											InputTokens: in, OutputTokens: out, CacheRead: cr, CacheWrite: cw,
											Prompts: 0,
										})
									}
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
				snap.complete = false
				break
			}
		}
		f.Close()
		if route != "" {
			for _, pd := range pending {
				snap.byOwner[route] = append(snap.byOwner[route], UsageRow{
					Day: pd, Session: session, HasSession: true,
					Provider: route, Model: "", Prompts: 1,
				})
			}
		}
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

type dshDiskIndex struct {
	Version int                      `json:"version"`
	Zone    []any                    `json:"zone"`
	Files   map[string]dshIndexEntry `json:"files"`
}

func dshIndexPath(root string) string {
	cacheRoot, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(cacheRoot, "dsh-index-"+sha256Hex16(resolvePath(root))+".json")
}

func loadDSHDiskIndex(path string, zone []any) map[string]dshIndexEntry {
	if path == "" {
		return map[string]dshIndexEntry{}
	}
	raw, err := os.ReadFile(path)
	if err != nil {
		return map[string]dshIndexEntry{}
	}
	var idx dshDiskIndex
	if err := json.Unmarshal(raw, &idx); err != nil || idx.Version != dshIndexVersion || !matchEqual(idx.Zone, zone) || idx.Files == nil {
		return map[string]dshIndexEntry{}
	}
	return idx.Files
}

func saveDSHDiskIndex(path string, zone []any, files map[string]dshIndexEntry) {
	if path == "" {
		return
	}
	raw, err := json.Marshal(dshDiskIndex{Version: dshIndexVersion, Zone: zone, Files: files})
	if err != nil {
		return
	}
	WithExclusiveLock(path+".lock", func() {
		_ = writeAtomicFile(path, raw, 0o700, 0o600, false)
	})
}

type dshSnapshot struct {
	slots    []dshSlot
	complete bool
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
	idxPath := dshIndexPath(root)
	zone := currentZoneKey()
	prevIdx := loadDSHDiskIndex(idxPath, zone)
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
		lines, readOK := dshLogLines(path)
		if !readOK {
			snap.complete = false
		}
		if len(lines) == 0 {
			if readOK {
				currIdx[path] = dshIndexEntry{Size: size, MtimeNs: mtimeNs, Dev: dev, Ino: ino}
				idxDirty = true
			}
			continue
		}
		var header map[string]any
		if json.Unmarshal(lines[0], &header) != nil || header["type"] != "session" {
			continue
		}
		events := make([]map[string]any, 0, len(lines)-1)
		for _, line := range lines[1:] {
			var ev map[string]any
			if json.Unmarshal(line, &ev) == nil && ev != nil {
				events = append(events, ev)
			}
		}
		start := 0
		if header["isSeeded"] == true {
			for idx, ev := range events {
				if ev["type"] == "session/end-seed" && Obj(ev["data"])["inherited"] == true {
					start = idx + 1
				}
			}
		}
		sessID := Str(header["id"])
		if sessID == "" {
			sessID = filepath.Base(filepath.Dir(path))
		}
		session := "dsh:" + sessID
		provider, model := "", ""
		request := map[string]any{}
		var slots []dshSlot
		hasLast := false
		var lastTurn, lastStep string
		var typed int64

		for idx, ev := range events {
			kind := Str(ev["type"])
			data := Obj(ev["data"])
			if kind == "user/message" {
				if idx >= start && Obj(data["source"])["kind"] == "user" {
					typed++
				}
				continue
			}
			if kind == "request/header" {
				request = Obj(Obj(data["header"])["config"])
				provider = Str(request["provider"])
				model = Str(request["model"])
				continue
			}
			if kind == "llm/retry-started" {
				if hasLast && lastTurn == Str(data["turn"]) && lastStep == Str(data["step"]) {
					hasLast = false
				}
				continue
			}
			if kind != "assistant/message" && kind != "assistant/attempt" {
				continue
			}
			usage := dshUsageSample(ev)
			if usage == nil {
				continue
			}
			turnStr, stepStr := Str(data["turn"]), Str(data["step"])
			var day string
			var dayOK, undated bool
			if ev["time"] == nil {
				dayOK = true
				undated = true
			} else {
				day, dayOK = LocalDay(ev["time"])
			}
			sl := dshSlot{
				day:      day,
				hasDay:   dayOK,
				undated:  undated,
				session:  session,
				provider: provider,
				model:    model,
				request:  request,
				sample: [4]int64{
					Number(usage["inputTokens"]),
					Number(usage["outputTokens"]),
					Number(usage["cacheReadTokens"]),
					Number(usage["cacheWriteTokens"]),
				},
				seeded: idx >= start,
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
		snap.slots = append(snap.slots, slots...)
		if readOK {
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
	}
	if snap.complete && (idxDirty || len(currIdx) != len(prevIdx)) {
		saveDSHDiskIndex(idxPath, zone, currIdx)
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
