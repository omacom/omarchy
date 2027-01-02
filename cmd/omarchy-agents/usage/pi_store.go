package usage

import (
	"bufio"
	"bytes"
	"encoding/json"
	"io"
	"io/fs"
	"os"
	"path/filepath"
	"slices"
	"sort"
	"strings"
	"syscall"
)

// PiSessionRoots returns canonicalized pi and omp session directories.
func PiSessionRoots() []string {
	roots, _ := discoverPiRoots()
	return roots
}

// Freeze profile discovery for all readers. Clip capacity so appending a
// harness directory never changes another reader's slice.
func (s *SharedSnapshot) piSessionRoots() []string {
	if s == nil {
		return PiSessionRoots()
	}
	s.piRootsOnce.Do(func() { s.piDirs, s.piErr = discoverPiRoots() })
	return s.piDirs[:len(s.piDirs):len(s.piDirs)]
}

func missingPath(path string, err error) bool {
	if !os.IsNotExist(err) {
		return false
	}
	_, err = os.Lstat(path)
	return os.IsNotExist(err)
}

func discoverPiRoots() ([]string, error) {
	h := homeDir()
	var agentDirs []string
	var problem error
	for _, base := range []string{filepath.Join(h, ".pi"), filepath.Join(h, ".omp")} {
		agentDirs = append(agentDirs, filepath.Join(base, "agent"))
		profiles := filepath.Join(base, "profiles")
		entries, err := os.ReadDir(profiles)
		if err != nil && !missingPath(profiles, err) {
			problem = err
		}
		for _, e := range entries {
			path := filepath.Join(profiles, e.Name())
			info, err := os.Stat(path)
			if err != nil {
				// A stale link is harmless; a vanished directory, cycle or denied
				// profile would make the resulting usage incomplete.
				if os.IsNotExist(err) && e.Type()&fs.ModeSymlink != 0 {
					continue
				}
				problem = err
			} else if info.IsDir() {
				agentDirs = append(agentDirs, filepath.Join(path, "agent"))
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
		settings, err := optionalSettings(filepath.Join(d, "settings.json"))
		cfg, ok := settings["sessionDir"].(string)
		if err != nil || (!ok && settings["sessionDir"] != nil) {
			problem = os.ErrInvalid
			continue
		}
		if cfg = strings.TrimSpace(cfg); cfg != "" {
			if p := ExpandPath(cfg); filepath.IsAbs(p) {
				roots = append(roots, p)
			}
		}
	}
	if dir := strings.TrimSpace(os.Getenv("PI_CODING_AGENT_SESSION_DIR")); dir != "" {
		roots = append(roots, ExpandPath(dir))
	}
	for _, root := range roots {
		info, err := os.Stat(root)
		if missingPath(root, err) {
			continue
		}
		if err != nil || !info.IsDir() {
			problem = os.ErrInvalid
		}
	}
	return CanonicalRoots(roots), problem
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

type piParsedLine struct {
	lineNum   int
	kind      string // "model", "reply", "spent", "summary", "prompt"
	provider  string
	model     string
	reference map[string]any
	usage     map[string]any
	entry     map[string]any
}

const piIndexVersion = 2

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
	CtimeNs       int64         `json:"ct"`
	Dev           uint64        `json:"d"`
	Ino           uint64        `json:"i"`
	ParentSession string        `json:"ps,omitempty"`
	HasPrompt     bool          `json:"hp,omitempty"`
	Lines         []piIndexLine `json:"l,omitempty"`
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

	idxPath := diskIndexPath("pi-index", resolvePath(realRoot))
	prevIndex := loadDiskIndex[piIndexEntry](idxPath, piIndexVersion, nil)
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
		var ctimeNs int64
		if st, ok := info.Sys().(*syscall.Stat_t); ok {
			dev, ino = uint64(st.Dev), uint64(st.Ino)
			ctimeNs = st.Ctim.Nano()
		}
		size := info.Size()
		mtimeNs := info.ModTime().UnixNano()
		if held, ok := prevIndex[realPath]; ok && held.Size == size && held.MtimeNs == mtimeNs && held.CtimeNs == ctimeNs && held.Dev == dev && held.Ino == ino {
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
			Size: size, MtimeNs: mtimeNs, CtimeNs: ctimeNs, Dev: dev, Ino: ino,
			ParentSession: fd.parentSession, HasPrompt: fd.hasPrompt, Lines: idxLines,
		}
		indexDirty = true
	}
	if res.complete && (indexDirty || len(currIndex) != len(prevIndex)) {
		saveDiskIndex(idxPath, piIndexVersion, nil, currIndex)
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
	kind      string // "response", "entry", "path", "line", "asked", "prompt"
	a         string
	b         string
	c         string
	d         string
	promptDay string
	seq       int // unique for "line" keys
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
	lineNum   int
	key       piKey
	row       UsageRow
	asks      []piKey
	entryKey  piKey
	signedIn  bool
	reference map[string]any
}

type piModelCtx struct {
	provider  string
	model     string
	reference map[string]any
}

func foldPiFile(fd *piFileData, seq *int) []piFoldedRow {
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
			key := piKey{kind: "asked", a: a.key.kind, b: a.key.a, c: a.key.b, d: a.key.c, seq: a.key.seq}
			out = append(out, piFoldedRow{
				lineNum: a.lineNum,
				key:     key, entryKey: key,
				row: UsageRow{
					Day: a.day, Session: fd.realPath, HasSession: true,
					Provider: target.provider, Model: target.model, Prompts: 1,
				},
				asks:      []piKey{a.key},
				reference: target.reference,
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
		entryKey := key
		if id := Str(pl.entry["id"]); key.kind == "response" && id != "" && ts != nil {
			entryKey = piKey{kind: "entry", a: id, b: Str(ts)}
		}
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
			lineNum:   pl.lineNum,
			key:       key,
			row:       row,
			asks:      sameDayAsks,
			reference: ref, entryKey: entryKey,
		})
		if len(byDay) > 0 {
			days := make([]string, 0, len(byDay))
			for d := range byDay {
				days = append(days, d)
			}
			sort.Strings(days)
			for _, d := range days {
				asks := byDay[d]
				key.promptDay, entryKey.promptDay = d, d
				out = append(out, piFoldedRow{
					lineNum: pl.lineNum,
					key:     key, entryKey: entryKey,
					row: UsageRow{
						Day: d, Session: fd.realPath, HasSession: true,
						Provider: provider, Model: model, Prompts: int64(len(asks)),
					},
					asks:      asks,
					reference: ref,
				})
			}
		}
	}
	emitUnanswered()
	return out
}

// ScanPiSessions selects replies after allocating copied usage and prompts.
// Only the Codex collector takes sign-in replies from Pi/omp themselves.
func ScanPiSessions(snap *SharedSnapshot, accept AcceptFunc, roots []string) ([]UsageRow, bool) {
	return scanPiSessions(snap, accept, roots, false)
}

func piCodexReply(provider, model string, entry map[string]any) bool {
	return provider == "openai-codex" || strings.HasPrefix(Str(entry["api"]), "openai-codex")
}

type piPartition struct {
	rows     []piFoldedRow
	complete bool
}

func scanPiSessions(snap *SharedSnapshot, accept AcceptFunc, roots []string, codex bool) ([]UsageRow, bool) {
	if snap == nil {
		snap = NewSharedSnapshot(false)
	}
	piRoots := snap.piSessionRoots()
	if roots == nil {
		roots = piRoots
	} else {
		roots = CanonicalRoots(roots)
	}
	partition := snap.piPartitions.get(strings.Join(roots, "\x00"), func() *piPartition {
		return snap.partitionPi(roots, piRoots)
	})
	var rows []UsageRow
	for _, item := range partition.rows {
		r := item.row
		if item.signedIn == codex && accept(r.Provider, r.Model, item.reference) {
			rows = append(rows, r)
		}
	}
	return rows, partition.complete && snap.piErr == nil
}

// Count distinct ancestors once per path, without recursively following a
// header into arbitrary files. Members of a cycle have the same depth.
func piDepths(parents map[string]string) map[string]int {
	depths := make(map[string]int, len(parents))
	for start := range parents {
		var trail []string
		visited := map[string]int{}
		for p := start; p != ""; p = parents[p] {
			if _, ok := depths[p]; ok {
				break
			}
			if i, cycle := visited[p]; cycle {
				for _, node := range trail[i:] {
					depths[node] = len(trail) - i - 1
				}
				trail = trail[:i]
				break
			}
			visited[p] = len(trail)
			trail = append(trail, p)
		}
		for i := len(trail) - 1; i >= 0; i-- {
			p := trail[i]
			depths[p] = 0
			if parent := parents[p]; parent != "" {
				depths[p] = 1 + depths[parent]
			}
		}
	}
	return depths
}

func (s *SharedSnapshot) partitionPi(roots, piRoots []string) *piPartition {
	result := &piPartition{complete: true}
	// Membership comes from the directory that discovered a transcript, not
	// its symlink target. Fold each real file once, even across two roots.
	var files []*piFileData
	piFiles := map[string]bool{}
	selected := map[string]bool{}
	seen := map[string]bool{}
	for _, root := range slices.Concat(piRoots, roots) {
		if seen[root] {
			continue
		}
		seen[root] = true
		info, err := os.Stat(root)
		if missingPath(root, err) {
			continue
		}
		if err != nil || !info.IsDir() {
			result.complete = false
			continue
		}
		scan := s.getPiRoot(root)
		if !scan.complete {
			result.complete = false
		}
		inPi, wanted := slices.Contains(piRoots, root), slices.Contains(roots, root)
		for _, fd := range scan.files {
			path := fd.realPath
			if !piFiles[path] && !selected[path] {
				files = append(files, fd)
			}
			piFiles[path] = piFiles[path] || inPi
			selected[path] = selected[path] || wanted
		}
	}
	parents := map[string]string{}
	var items []piFoldedRow
	reserved := map[piKey]bool{}
	seq := 0
	for _, fd := range files {
		parents[fd.realPath] = fd.parentSession
		for _, item := range foldPiFile(fd, &seq) {
			item.signedIn = piFiles[fd.realPath] && piCodexReply(item.row.Provider, item.row.Model, item.reference)
			if item.signedIn {
				reserved[item.key] = true
				reserved[item.entryKey] = true
			}
			items = append(items, item)
		}
	}
	depths := piDepths(parents)
	older := func(i, j int) bool {
		a, b := items[i], items[j]
		p, q := a.row.Session, b.row.Session
		// Pi-only readers cannot see a harness copy. Give them the same
		// winner even when that copy has no parent and sorts first.
		if piFiles[p] != piFiles[q] {
			return piFiles[p]
		}
		if depths[p] != depths[q] {
			return depths[p] < depths[q]
		}
		if p != q {
			return p < q
		}
		return a.lineNum < b.lineNum
	}
	// Resolve aliases by outer entry first. A renamed response can have a
	// different provider-scoped response id but still be the same entry.
	origins := map[piKey]int{}
	bookings := map[piKey]int{}
	for i, item := range items {
		if !item.signedIn && (reserved[item.key] || reserved[item.entryKey]) {
			continue
		}
		if j, ok := origins[item.entryKey]; !ok || older(i, j) {
			origins[item.entryKey] = i
		}
		for _, ask := range item.asks {
			j, ok := bookings[ask]
			// Prefer an answer over the parent's unanswered prompt.
			unanswered, previous := item.key.kind == "asked", items[j].key.kind == "asked"
			if !ok || (!unanswered && previous) || (unanswered == previous && older(i, j)) {
				bookings[ask] = i
			}
		}
	}
	first := map[piKey]int{}
	for i, item := range items {
		if j, ok := origins[item.entryKey]; !ok || j != i {
			continue
		}
		for _, ask := range item.asks {
			if bookings[ask] != i {
				items[i].row.Prompts--
			}
		}
		r := items[i].row
		if r.Prompts == 0 && r.InputTokens == 0 && r.OutputTokens == 0 && r.CacheRead == 0 && r.CacheWrite == 0 {
			continue
		}
		if j, ok := first[item.key]; !ok || older(i, j) {
			first[item.key] = i
		}
	}
	for i, item := range items {
		if j, ok := first[item.key]; ok && i == j && selected[item.row.Session] {
			result.rows = append(result.rows, item)
		}
	}
	return result
}
