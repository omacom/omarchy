package usage

import (
	"bufio"
	"bytes"
	"encoding/json"
	"io"
	"io/fs"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"syscall"
)

// PiSessionRoots returns canonicalized pi and omp session directories.
func PiSessionRoots() []string {
	h := homeDir()
	var agentDirs []string
	for _, base := range []string{filepath.Join(h, ".pi"), filepath.Join(h, ".omp")} {
		agentDirs = append(agentDirs, filepath.Join(base, "agent"))
		profilesDir := filepath.Join(base, "profiles")
		if entries, err := os.ReadDir(profilesDir); err == nil {
			names := make([]string, 0, len(entries))
			for _, e := range entries {
				if dirExists(filepath.Join(profilesDir, e.Name())) {
					names = append(names, e.Name())
				}
			}
			sort.Strings(names)
			for _, name := range names {
				agentDirs = append(agentDirs, filepath.Join(profilesDir, name, "agent"))
			}
		}
	}
	if dir := strings.TrimSpace(os.Getenv("PI_CODING_AGENT_DIR")); dir != "" {
		agentDirs = append(agentDirs, ExpandPath(dir))
	}
	roots := make([]string, 0, len(agentDirs)+2)
	for _, d := range agentDirs {
		roots = append(roots, filepath.Join(d, "sessions"))
	}
	for _, d := range agentDirs {
		if cfg, ok := ReadJSON(filepath.Join(d, "settings.json"))["sessionDir"].(string); ok && strings.TrimSpace(cfg) != "" {
			p := ExpandPath(cfg)
			if filepath.IsAbs(p) {
				roots = append(roots, p)
			}
		}
	}
	if dir := strings.TrimSpace(os.Getenv("PI_CODING_AGENT_SESSION_DIR")); dir != "" {
		roots = append(roots, ExpandPath(dir))
	}
	return CanonicalRoots(roots)
}

func resolvePath(p string) string {
	abs, err := filepath.Abs(p)
	if err != nil {
		abs = filepath.Clean(p)
	}
	if real, err := filepath.EvalSymlinks(abs); err == nil {
		return real
	}
	return abs
}

func isRelativeTo(path, base string) bool {
	if path == base {
		return true
	}
	rel, err := filepath.Rel(base, path)
	if err != nil {
		return false
	}
	return rel != ".." && !strings.HasPrefix(rel, ".."+string(os.PathSeparator))
}

// CanonicalRoots deduplicates by realpath and drops roots nested inside another.
func CanonicalRoots(roots []string) []string {
	seen := make(map[string]struct{}, len(roots))
	canonical := make([]string, 0, len(roots))
	for _, r := range roots {
		c := resolvePath(r)
		if _, ok := seen[c]; !ok {
			seen[c] = struct{}{}
			canonical = append(canonical, c)
		}
	}
	out := make([]string, 0, len(canonical))
	for _, r := range canonical {
		nested := false
		for _, other := range canonical {
			if other != r && isRelativeTo(r, other) {
				nested = true
				break
			}
		}
		if !nested {
			out = append(out, r)
		}
	}
	return out
}

// KimchiSessionsRoot returns Kimchi's pi-format sessions directory.
func KimchiSessionsRoot() string {
	if d := os.Getenv("KIMCHI_CODING_AGENT_DIR"); d != "" {
		return filepath.Join(d, "sessions")
	}
	return filepath.Join(homeDir(), ".config", "kimchi", "harness", "sessions")
}

// piParentSession reads the parentSession from the first line of a regular file.
func piParentSession(path string) string {
	info, err := os.Stat(path)
	if err != nil || !info.Mode().IsRegular() {
		return ""
	}
	f, err := os.Open(path)
	if err != nil {
		return ""
	}
	defer f.Close()
	r := bufio.NewReader(f)
	line, err := r.ReadBytes('\n')
	if err != nil && err != io.EOF {
		return ""
	}
	var header map[string]any
	if err := json.Unmarshal(line, &header); err != nil {
		return ""
	}
	parent, ok := header["parentSession"].(string)
	if !ok || parent == "" {
		return ""
	}
	return resolvePath(ExpandPath(parent))
}

type piParsedLine struct {
	lineNum   int
	kind      string // "model", "reply", "spent", "summary", "prompt"
	provider  string
	model     string
	reference map[string]any
	usage     map[string]any
	entry     map[string]any
}

const piIndexVersion = 1

type piIndexLine struct {
	LineNum   int            `json:"ln"`
	Kind      string         `json:"k"`
	Provider  string         `json:"p,omitempty"`
	Model     string         `json:"m,omitempty"`
	Reference map[string]any `json:"r,omitempty"`
	Usage     map[string]any `json:"u,omitempty"`
	Entry     map[string]any `json:"e,omitempty"`
}

type piIndexEntry struct {
	Size          int64         `json:"s"`
	MtimeNs       int64         `json:"mt"`
	Dev           uint64        `json:"d"`
	Ino           uint64        `json:"i"`
	ParentSession string        `json:"ps,omitempty"`
	HasPrompt     bool          `json:"hp,omitempty"`
	Lines         []piIndexLine `json:"l,omitempty"`
}

type piDiskIndex struct {
	Version int                     `json:"version"`
	Files   map[string]piIndexEntry `json:"files"`
}

func piIndexPath(root string) string {
	cacheRoot, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(cacheRoot, "pi-index-"+sha256Hex16(resolvePath(root))+".json")
}

func loadPiDiskIndex(path string) map[string]piIndexEntry {
	if path == "" {
		return map[string]piIndexEntry{}
	}
	raw, err := os.ReadFile(path)
	if err != nil {
		return map[string]piIndexEntry{}
	}
	var idx piDiskIndex
	if err := json.Unmarshal(raw, &idx); err != nil || idx.Version != piIndexVersion || idx.Files == nil {
		return map[string]piIndexEntry{}
	}
	return idx.Files
}

func savePiDiskIndex(path string, files map[string]piIndexEntry) {
	if path == "" {
		return
	}
	raw, err := json.Marshal(piDiskIndex{Version: piIndexVersion, Files: files})
	if err != nil {
		return
	}
	WithExclusiveLock(path+".lock", func() {
		_ = writeAtomicFile(path, raw, 0o700, 0o600, false)
	})
}

type piFileData struct {
	realPath      string
	parentSession string
	lines         []piParsedLine
	hasPrompt     bool
	unreadable    bool
}

type piRootScan struct {
	files    []*piFileData
	complete bool
}

var piLineMarkers = [][]byte{
	[]byte(`"model_change"`),
	[]byte(`"compaction"`),
	[]byte(`"branch_summary"`),
	[]byte(`"user"`),
	[]byte(`"assistant"`),
	[]byte(`"usage"`),
}

// piTrimEntry keeps only the lightweight identity/timestamp fields needed for
// deduplication and prompt booking so bulky message.content / summary payloads
// are not retained in the SharedSnapshot across a multi-agent refresh.
func piTrimEntry(entry map[string]any) map[string]any {
	out := make(map[string]any, 3)
	if id, ok := entry["id"]; ok {
		out["id"] = id
	}
	if ts, ok := entry["timestamp"]; ok {
		out["timestamp"] = ts
	}
	if msg, ok := entry["message"].(map[string]any); ok && msg != nil {
		m := make(map[string]any, 4)
		for _, k := range []string{"role", "provider", "responseId", "timestamp"} {
			if v, exists := msg[k]; exists {
				m[k] = v
			}
		}
		if len(m) > 0 {
			out["message"] = m
		}
	}
	return out
}

func parsePiLine(lineNum int, entry map[string]any) *piParsedLine {
	kind := Str(entry["type"])
	switch kind {
	case "message":
		msg := Obj(entry["message"])
		role := Str(msg["role"])
		if role == "assistant" {
			provider := Str(msg["provider"])
			model := Str(msg["model"])
			ref := make(map[string]any, len(msg))
			for k, v := range msg {
				if k != "content" {
					ref[k] = v
				}
			}
			return &piParsedLine{
				lineNum:   lineNum,
				kind:      "reply",
				provider:  provider,
				model:     model,
				reference: ref,
				usage:     Obj(msg["usage"]),
				entry:     piTrimEntry(entry),
			}
		}
		if role == "toolResult" {
			if u, ok := msg["usage"].(map[string]any); ok {
				return &piParsedLine{
					lineNum: lineNum,
					kind:    "summary",
					usage:   u,
					entry:   piTrimEntry(entry),
				}
			}
		}
		if role == "user" && msg["attribution"] != "agent" && msg["synthetic"] != true {
			return &piParsedLine{
				lineNum: lineNum,
				kind:    "prompt",
				entry:   piTrimEntry(entry),
			}
		}
		return nil
	case "model_change":
		provider := Str(entry["provider"])
		model := Str(entry["modelId"])
		if provider == "" {
			if m, ok := entry["model"].(string); ok {
				if p, rest, found := strings.Cut(m, "/"); found {
					provider, model = p, rest
				} else {
					provider, model = m, ""
				}
			}
		}
		if provider == "" {
			return nil
		}
		return &piParsedLine{
			lineNum:   lineNum,
			kind:      "model",
			provider:  provider,
			model:     model,
			reference: map[string]any{"provider": provider, "model": model},
		}
	case "usage":
		ref := make(map[string]any, len(entry))
		for k, v := range entry {
			if k != "content" && k != "message" {
				ref[k] = v
			}
		}
		return &piParsedLine{
			lineNum:   lineNum,
			kind:      "spent",
			provider:  Str(entry["provider"]),
			model:     Str(entry["model"]),
			reference: ref,
			usage:     Obj(entry["usage"]),
			entry:     piTrimEntry(entry),
		}
	case "compaction", "branch_summary":
		if u, ok := entry["usage"].(map[string]any); ok {
			return &piParsedLine{
				lineNum: lineNum,
				kind:    "summary",
				usage:   u,
				entry:   piTrimEntry(entry),
			}
		}
	}
	return nil
}

func scanPiFile(path string) *piFileData {
	realPath := resolvePath(path)
	fd := &piFileData{realPath: realPath}
	info, err := os.Stat(path)
	if err != nil {
		fd.unreadable = true
		return fd
	}
	if !info.Mode().IsRegular() {
		return fd
	}
	f, err := os.Open(path)
	if err != nil {
		fd.unreadable = true
		return fd
	}
	defer f.Close()

	reader := bufio.NewReaderSize(f, 64*1024)
	lineNum := 0
	for {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		lineNum++
		if lineNum == 1 && bytes.Contains(raw, []byte(`"parentSession"`)) {
			var header map[string]any
			if json.Unmarshal(raw, &header) == nil {
				if p, ok := header["parentSession"].(string); ok && p != "" {
					fd.parentSession = resolvePath(ExpandPath(p))
				}
			}
		}
		matched := false
		for _, m := range piLineMarkers {
			if bytes.Contains(raw, m) {
				matched = true
				break
			}
		}
		if matched {
			var entry map[string]any
			if json.Unmarshal(raw, &entry) == nil && entry != nil {
				if pl := parsePiLine(lineNum, entry); pl != nil {
					if pl.kind == "prompt" {
						fd.hasPrompt = true
					}
					fd.lines = append(fd.lines, *pl)
				}
			}
		}
		if err == io.EOF {
			break
		}
		if err != nil {
			fd.unreadable = true
			break
		}
	}
	return fd
}

func scanPiRoot(root string) *piRootScan {
	res := &piRootScan{complete: true}
	realRoot := resolvePath(root)
	type piCand struct {
		path      string
		isSymlink bool
	}
	var cands []piCand
	err := walkDirFollowRoot(realRoot, func(p string, d fs.DirEntry, err error) error {
		if err != nil {
			res.complete = false
			return nil
		}
		if !d.IsDir() && strings.HasSuffix(d.Name(), ".jsonl") {
			cands = append(cands, piCand{path: p, isSymlink: d.Type()&fs.ModeSymlink != 0})
		}
		return nil
	})
	if err != nil {
		res.complete = false
	}
	sort.Slice(cands, func(i, j int) bool { return cands[i].path < cands[j].path })

	idxPath := piIndexPath(realRoot)
	prevIndex := loadPiDiskIndex(idxPath)
	currIndex := make(map[string]piIndexEntry, len(cands))
	indexDirty := false

	seenReal := make(map[string]bool, len(cands))
	for _, cand := range cands {
		p := cand.path
		info, statErr := os.Stat(p)
		if statErr != nil {
			if cand.isSymlink && os.IsNotExist(statErr) {
				// Dangling symlink (e.g. cleaned-up target): ignore without poisoning cache.
				continue
			}
			res.complete = false
			continue
		}
		realPath := p
		if cand.isSymlink {
			realPath = resolvePath(p)
		}
		if seenReal[realPath] {
			continue
		}
		seenReal[realPath] = true
		if !info.Mode().IsRegular() {
			res.files = append(res.files, &piFileData{realPath: realPath})
			continue
		}
		var dev, ino uint64
		if st, ok := info.Sys().(*syscall.Stat_t); ok {
			dev, ino = uint64(st.Dev), uint64(st.Ino)
		}
		size := info.Size()
		mtimeNs := info.ModTime().UnixNano()
		if held, ok := prevIndex[realPath]; ok && held.Size == size && held.MtimeNs == mtimeNs && held.Dev == dev && held.Ino == ino {
			currIndex[realPath] = held
			lines := make([]piParsedLine, len(held.Lines))
			for i, l := range held.Lines {
				lines[i] = piParsedLine{
					lineNum: l.LineNum, kind: l.Kind, provider: l.Provider, model: l.Model,
					reference: l.Reference, usage: l.Usage, entry: l.Entry,
				}
			}
			res.files = append(res.files, &piFileData{
				realPath:      realPath,
				parentSession: held.ParentSession,
				hasPrompt:     held.HasPrompt,
				lines:         lines,
			})
			continue
		}
		fd := scanPiFile(p)
		if fd.unreadable {
			res.complete = false
			continue
		}
		res.files = append(res.files, fd)
		idxLines := make([]piIndexLine, len(fd.lines))
		for i, l := range fd.lines {
			idxLines[i] = piIndexLine{
				LineNum: l.lineNum, Kind: l.kind, Provider: l.provider, Model: l.model,
				Reference: l.reference, Usage: l.usage, Entry: l.entry,
			}
		}
		currIndex[realPath] = piIndexEntry{
			Size: size, MtimeNs: mtimeNs, Dev: dev, Ino: ino,
			ParentSession: fd.parentSession, HasPrompt: fd.hasPrompt, Lines: idxLines,
		}
		indexDirty = true
	}
	if res.complete && (indexDirty || len(currIndex) != len(prevIndex)) {
		savePiDiskIndex(idxPath, currIndex)
	}
	return res
}

func (s *SharedSnapshot) getPiRoot(root string) *piRootScan {
	if s == nil {
		return scanPiRoot(root)
	}
	return s.piScans.get(root, func() *piRootScan {
		var scanned *piRootScan
		s.withScanSlot(func() {
			scanned = scanPiRoot(root)
		})
		return scanned
	})
}

type piKey struct {
	kind string // "response", "entry", "path", "line", "asked", "prompt"
	a    string
	b    string
	c    string
	d    string
	seq  int // unique for "line" keys
}

func piUnsent(msg map[string]any) bool {
	if msg["stopReason"] != "error" {
		return false
	}
	if _, hasErrID := msg["errorId"]; !hasErrID {
		return false
	}
	for _, k := range []string{"duration", "errorStatus", "responseId"} {
		if _, ok := msg[k]; ok {
			return false
		}
	}
	return true
}

func makePiKey(entry map[string]any, ts any, path string, seq *int) piKey {
	msg := Obj(entry["message"])
	resp, _ := msg["responseId"].(string)
	if msg["role"] == "assistant" && resp != "" && msg["timestamp"] != nil {
		return piKey{kind: "response", a: Str(msg["provider"]), b: resp, c: Str(msg["timestamp"])}
	}
	msgID := Str(entry["id"])
	if msgID != "" && ts != nil && Str(ts) != "" && ts != false && ts != 0 && ts != float64(0) {
		return piKey{kind: "entry", a: msgID, b: Str(ts)}
	}
	if msgID != "" {
		return piKey{kind: "path", a: path, b: msgID}
	}
	*seq++
	return piKey{kind: "line", a: path, seq: *seq}
}

func piRowFromLine(entry map[string]any, ts any, path, provider, model string, usage map[string]any, prompts int64, seq *int) (piKey, UsageRow, bool) {
	in := UsageTokens(usage, "input", "inputTokens", "input_tokens")
	out := UsageTokens(usage, "output", "outputTokens", "output_tokens")
	cr := UsageTokens(usage, "cacheRead", "cacheReadTokens", "cache_read", "cache_read_input_tokens")
	cw := UsageTokens(usage, "cacheWrite", "cacheWriteTokens", "cache_write", "cache_creation_input_tokens")
	if in == 0 && out == 0 && cr == 0 && cw == 0 {
		in = UsageTokens(usage, "totalTokens", "total_tokens")
		if in == 0 {
			return piKey{}, UsageRow{}, false
		}
	}
	day, ok := LocalDay(ts)
	if !ok {
		return piKey{}, UsageRow{}, false
	}
	cost := Dollars(Obj(usage["cost"])["total"])
	key := makePiKey(entry, ts, path, seq)
	return key, UsageRow{
		Day: day, Session: path, HasSession: true,
		Provider: provider, Model: model,
		InputTokens: in, OutputTokens: out, CacheRead: cr, CacheWrite: cw,
		Prompts: prompts, Cost: cost,
	}, true
}

type piFoldedRow struct {
	lineNum int
	key     piKey
	row     UsageRow
	asks    []piKey
	taken   bool
}

type piModelCtx struct {
	provider  string
	model     string
	reference map[string]any
}

func foldPiFile(fd *piFileData, accept AcceptFunc, seq *int) []piFoldedRow {
	var out []piFoldedRow
	typed := fd.hasPrompt
	var ctx *piModelCtx

	type askedPrompt struct {
		lineNum int
		key     piKey
		day     string
		hasDay  bool
		before  *piModelCtx
	}
	var asked []askedPrompt
	failedSet := false
	var failed *piModelCtx // nil with failedSet=true means omp unsent ()

	takes := func(provider, model string, ref map[string]any) bool {
		if accept == nil {
			return false
		}
		return accept(provider, model, ref)
	}

	emitUnanswered := func() {
		for _, a := range asked {
			var target *piModelCtx
			if !failedSet {
				target = a.before
			} else {
				target = failed
			}
			if !a.hasDay || target == nil {
				continue
			}
			out = append(out, piFoldedRow{
				lineNum: a.lineNum,
				key:     piKey{kind: "asked", a: a.key.kind, b: a.key.a, c: a.key.b, d: a.key.c, seq: a.key.seq},
				row: UsageRow{
					Day: a.day, Session: fd.realPath, HasSession: true,
					Provider: target.provider, Model: target.model, Prompts: 1,
				},
				asks:  []piKey{a.key},
				taken: takes(target.provider, target.model, target.reference),
			})
		}
	}

	for _, pl := range fd.lines {
		if pl.kind == "model" {
			ctx = &piModelCtx{provider: pl.provider, model: pl.model, reference: pl.reference}
			continue
		}
		ts := pl.entry["timestamp"]
		if ts == nil {
			ts = Obj(pl.entry["message"])["timestamp"]
		}
		if pl.kind == "prompt" {
			if len(asked) > 0 {
				emitUnanswered()
				kept := asked[:0]
				if !failedSet {
					for _, a := range asked {
						if a.before == nil {
							kept = append(kept, a)
						}
					}
				}
				asked = kept
				failedSet = false
				failed = nil
			}
			day, ok := LocalDay(ts)
			asked = append(asked, askedPrompt{
				lineNum: pl.lineNum,
				key:     makePiKey(pl.entry, ts, fd.realPath, seq),
				day:     day,
				hasDay:  ok,
				before:  ctx,
			})
			continue
		}
		var provider, model string
		var ref, usage map[string]any
		if pl.kind == "summary" {
			if ctx == nil {
				continue
			}
			provider, model, ref = ctx.provider, ctx.model, ctx.reference
			usage = pl.usage
		} else {
			provider, model, ref, usage = pl.provider, pl.model, pl.reference, pl.usage
			if pl.kind == "reply" {
				ctx = &piModelCtx{provider: provider, model: model, reference: ref}
			}
		}
		defaultPrompts := int64(0)
		if pl.kind == "reply" && !typed {
			defaultPrompts = 1
		}
		key, row, counted := piRowFromLine(pl.entry, ts, fd.realPath, provider, model, usage, defaultPrompts, seq)
		var answered []askedPrompt
		if pl.kind == "reply" {
			if counted {
				answered = asked
				asked = nil
				failedSet = false
				failed = nil
			} else if len(asked) > 0 && !failedSet {
				failedSet = true
				if piUnsent(ref) {
					failed = nil
				} else {
					failed = &piModelCtx{provider: provider, model: model, reference: ref}
				}
			}
		}
		if !counted {
			continue
		}
		taken := takes(provider, model, ref)
		byDay := map[string][]piKey{}
		for _, a := range answered {
			if a.hasDay {
				byDay[a.day] = append(byDay[a.day], a.key)
			}
		}
		sameDayAsks := byDay[row.Day]
		delete(byDay, row.Day)
		row.Prompts += int64(len(sameDayAsks))
		out = append(out, piFoldedRow{
			lineNum: pl.lineNum,
			key:     key,
			row:     row,
			asks:    sameDayAsks,
			taken:   taken,
		})
		if len(byDay) > 0 {
			days := make([]string, 0, len(byDay))
			for d := range byDay {
				days = append(days, d)
			}
			sort.Strings(days)
			for _, d := range days {
				asks := byDay[d]
				out = append(out, piFoldedRow{
					lineNum: pl.lineNum,
					key:     piKey{kind: "prompt", a: d, b: key.kind + ":" + key.a + ":" + key.b + ":" + key.c + ":" + strconv.Itoa(key.seq)},
					row: UsageRow{
						Day: d, Session: fd.realPath, HasSession: true,
						Provider: provider, Model: model, Prompts: int64(len(asks)),
					},
					asks:  asks,
					taken: taken,
				})
			}
		}
	}
	emitUnanswered()
	return out
}

// ScanPiSessions scans pi/omp (or custom) JSONL session trees using an optional
// SharedSnapshot for zero redundant disk reads across collectors.
func ScanPiSessions(snap *SharedSnapshot, accept AcceptFunc, roots []string) ([]UsageRow, bool) {
	if roots == nil {
		roots = PiSessionRoots()
	}
	canon := CanonicalRoots(roots)
	var existingRoots []string
	for _, r := range canon {
		if info, err := os.Stat(r); err == nil && info.IsDir() {
			existingRoots = append(existingRoots, r)
		}
	}
	if len(existingRoots) == 0 {
		return nil, true
	}

	complete := true
	parents := map[string]string{}
	fileByPath := map[string]*piFileData{}
	type rootFile struct {
		rootIdx int
		fd      *piFileData
	}
	var allFiles []rootFile
	for idx, r := range existingRoots {
		rs := snap.getPiRoot(r)
		if !rs.complete {
			complete = false
		}
		for _, fd := range rs.files {
			allFiles = append(allFiles, rootFile{rootIdx: idx, fd: fd})
			fileByPath[fd.realPath] = fd
			parents[fd.realPath] = fd.parentSession
		}
	}

	getParent := func(path string) string {
		if p, ok := parents[path]; ok {
			return p
		}
		p := piParentSession(path)
		parents[path] = p
		return p
	}
	ancestors := func(path string) map[string]bool {
		found := map[string]bool{}
		p := getParent(path)
		for p != "" && !found[p] && p != path {
			found[p] = true
			p = getParent(p)
		}
		return found
	}

	bookings := map[piKey][]piBookingCandidate{}

	type foundItem struct {
		rootIdx int
		path    string
		lineNum int
		key     piKey
		row     UsageRow
		asks    []piKey
	}
	var found []foundItem
	readPaths := map[string]bool{}
	seq := 0

	// First determine which files belong to this collector (matching Python's
	// owned set: files with at least one line matching accept).
	fileMatchesCollector := func(fd *piFileData) bool {
		for _, pl := range fd.lines {
			switch pl.kind {
			case "reply", "spent", "model":
				if accept(pl.provider, pl.model, pl.reference) {
					return true
				}
			}
		}
		return false
	}

	fold := func(rootIdx int, fd *piFileData, collect bool) {
		readPaths[fd.realPath] = true
		depth := len(ancestors(fd.realPath))
		for _, fr := range foldPiFile(fd, accept, &seq) {
			for _, ask := range fr.asks {
				bookings[ask] = append(bookings[ask], piBookingCandidate{
					isAsked: fr.key.kind == "asked",
					depth:   depth,
					path:    fd.realPath,
					lineNum: fr.lineNum,
					owner:   piBookingOwner{key: fr.key, provider: fr.row.Provider, model: fr.row.Model},
				})
			}
			if fr.taken && collect {
				found = append(found, foundItem{
					rootIdx: rootIdx,
					path:    fd.realPath,
					lineNum: fr.lineNum,
					key:     fr.key,
					row:     fr.row,
					asks:    fr.asks,
				})
			}
		}
	}

	for _, rf := range allFiles {
		if fileMatchesCollector(rf.fd) {
			fold(rf.rootIdx, rf.fd, true)
		}
	}

	// Cross-fork prompt ownership resolution: fold unread files in the same fork family.
	hasEntryAsk := false
	for _, f := range found {
		for _, ask := range f.asks {
			if ask.kind == "entry" {
				hasEntryAsk = true
				break
			}
		}
		if hasEntryAsk {
			break
		}
	}
	if hasEntryAsk {
		children := map[string][]string{}
		for _, rf := range allFiles {
			if p := rf.fd.parentSession; p != "" {
				children[p] = append(children[p], rf.fd.realPath)
			}
		}
		family := map[string]bool{}
		queue := make([]string, 0, len(readPaths))
		for p := range readPaths {
			queue = append(queue, p)
		}
		for len(queue) > 0 {
			p := queue[len(queue)-1]
			queue = queue[:len(queue)-1]
			if family[p] {
				continue
			}
			family[p] = true
			for anc := range ancestors(p) {
				if !family[anc] {
					queue = append(queue, anc)
				}
			}
			for _, ch := range children[p] {
				if !family[ch] {
					queue = append(queue, ch)
				}
			}
		}
		var otherPaths []string
		for p := range family {
			if !readPaths[p] {
				if fd, ok := fileByPath[p]; ok && fd != nil {
					otherPaths = append(otherPaths, p)
				}
			}
		}
		sort.Strings(otherPaths)
		for _, p := range otherPaths {
			fold(-1, fileByPath[p], false)
		}
	}

	// Compute winning owner for each typed prompt.
	ownerOf := make(map[piKey]piBookingOwner, len(bookings))
	for ask, cands := range bookings {
		best := cands[0]
		for _, c := range cands[1:] {
			if bookingLess(c, best) {
				best = c
			}
		}
		ownerOf[ask] = best.owner
	}

	sort.Slice(found, func(i, j int) bool {
		if found[i].rootIdx != found[j].rootIdx {
			return found[i].rootIdx < found[j].rootIdx
		}
		if found[i].path != found[j].path {
			return found[i].path < found[j].path
		}
		return found[i].lineNum < found[j].lineNum
	})

	first := map[piKey]UsageRow{}
	orderKeys := make([]piKey, 0, len(found))
	holders := map[piKey][]string{}
	for _, item := range found {
		if _, exists := first[item.key]; !exists {
			var repeated int64
			for _, ask := range item.asks {
				if ownerOf[ask] != (piBookingOwner{key: item.key, provider: item.row.Provider, model: item.row.Model}) {
					repeated++
				}
			}
			r := item.row
			r.Prompts -= repeated
			first[item.key] = r
			orderKeys = append(orderKeys, item.key)
		}
		h := holders[item.key]
		has := false
		for _, p := range h {
			if p == item.path {
				has = true
				break
			}
		}
		if !has {
			holders[item.key] = append(h, item.path)
		}
	}

	rows := make([]UsageRow, 0, len(orderKeys))
	for _, key := range orderKeys {
		row := first[key]
		if row.Prompts == 0 && row.InputTokens == 0 && row.OutputTokens == 0 && row.CacheRead == 0 && row.CacheWrite == 0 {
			continue
		}
		paths := holders[key]
		if len(paths) > 1 {
			pathSet := make(map[string]bool, len(paths))
			for _, p := range paths {
				pathSet[p] = true
			}
			var rootCopies []string
			for _, p := range paths {
				hasAnc := false
				for anc := range ancestors(p) {
					if pathSet[anc] {
						hasAnc = true
						break
					}
				}
				if !hasAnc {
					rootCopies = append(rootCopies, p)
				}
			}
			pick := rootCopies
			if len(pick) == 0 {
				pick = paths
			}
			sort.Strings(pick)
			row.Session = pick[0]
		}
		rows = append(rows, row)
	}
	return rows, complete
}

type piBookingOwner struct {
	key      piKey
	provider string
	model    string
}

type piBookingCandidate struct {
	isAsked bool
	depth   int
	path    string
	lineNum int
	owner   piBookingOwner
}

func bookingLess(a, b piBookingCandidate) bool {
	if a.isAsked != b.isAsked {
		return !a.isAsked && b.isAsked
	}
	if a.depth != b.depth {
		return a.depth < b.depth
	}
	if a.path != b.path {
		return a.path < b.path
	}
	return a.lineNum < b.lineNum
}
