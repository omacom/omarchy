package usage

import (
	"bufio"
	"bytes"
	"encoding/json"
	"io"
	"io/fs"
	"math"
	"os"
	"path/filepath"
	"reflect"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const (
	vibeDefaultModelAlias = "mistral-medium-3.5"
	vibeIndexVersion      = 6
	vibeMinEpochSeconds   = 946_684_800.0
	vibeMaxModelNameLen   = 120
)

var (
	vibeStoreNameRe   = regexp.MustCompile(`^[A-Za-z0-9._-]+$`)
	vibeJournalPathRe = regexp.MustCompile(`^journal/[0-9]{16}\.jsonl$`)
	vibeChunkDigestRe = regexp.MustCompile(`^[0-9a-f]{64}$`)
	vibeDefaultBases  = map[string]string{
		"mistral":  "https://api.mistral.ai/v1",
		"llamacpp": "http://127.0.0.1:8080/v1",
	}
	vibeDefaultModel = map[string]any{
		"alias":    vibeDefaultModelAlias,
		"name":     "mistral-vibe-cli-latest",
		"provider": "mistral",
	}
)

func vibeHome() string {
	if cfg := strings.TrimSpace(os.Getenv("VIBE_HOME")); cfg != "" {
		return ExpandAbs(cfg)
	}
	return filepath.Join(homeDir(), ".vibe")
}

func vibeConfig() map[string]any {
	cfg, err := ReadTOMLFile(filepath.Join(vibeHome(), "config.toml"))
	if err != nil {
		return map[string]any{}
	}
	return cfg
}

func vibeSessionLogging() (string, string) {
	home := vibeHome()
	saveDir := filepath.Join(home, "logs", "session")
	prefix := "session"
	sec := Obj(vibeConfig()["session_logging"])
	if d, ok := sec["save_dir"].(string); ok && strings.TrimSpace(d) != "" {
		p := ExpandPath(d)
		if filepath.IsAbs(p) {
			saveDir = p
		}
	}
	if p, ok := sec["session_prefix"].(string); ok && strings.TrimSpace(p) != "" && !strings.Contains(p, "/") {
		prefix = strings.TrimSpace(p)
	}
	return saveDir, prefix
}

func vibeEpochSeconds(v any) (float64, bool) {
	if v == nil {
		return 0, false
	}
	if _, isBool := v.(bool); isBool {
		return 0, false
	}
	var secs float64
	switch x := v.(type) {
	case int:
		secs = float64(x)
	case int64:
		secs = float64(x)
	case float64:
		secs = x
	case string:
		t := strings.TrimSpace(x)
		if t == "" {
			return 0, false
		}
		if f, err := strconv.ParseFloat(t, 64); err == nil {
			secs = f
		} else if parsed, ok := parseISO(t); ok {
			secs = float64(parsed.UnixNano()) / 1e9
		} else {
			return 0, false
		}
	default:
		return 0, false
	}
	if math.IsNaN(secs) || math.IsInf(secs, 0) {
		return 0, false
	}
	if secs > 10_000_000_000 {
		secs /= 1000.0
	}
	now := float64(time.Now().UnixNano()) / 1e9
	if secs < vibeMinEpochSeconds || secs > now+86400 {
		return 0, false
	}
	return secs, true
}

func vibeModelLabel(raw any) (string, bool) {
	s := strings.TrimRight(Str(raw), "/")
	if idx := strings.LastIndex(s, "/"); idx >= 0 {
		s = s[idx+1:]
	}
	if idx := strings.Index(s, ":"); idx >= 0 {
		s = s[:idx]
	}
	if len(s) > vibeMaxModelNameLen {
		return "", false
	}
	if s == "" {
		return "mistral", true
	}
	return s, true
}

func vibeResolveModel(config map[string]any) map[string]any {
	var entries []map[string]any
	switch m := config["models"].(type) {
	case map[string]any:
		keys := make([]string, 0, len(m))
		for k := range m {
			keys = append(keys, k)
		}
		sort.Strings(keys)
		for _, k := range keys {
			if em, ok := m[k].(map[string]any); ok {
				entries = append(entries, em)
			}
		}
	case []any:
		entries = sliceOfMaps(m)
	case []map[string]any:
		entries = m
	default:
		return nil
	}
	byAlias := map[string]map[string]any{}
	var first map[string]any
	for _, entry := range entries {
		alias := Str(entry["alias"])
		if alias == "" {
			alias = Str(entry["name"])
		}
		if alias != "" {
			if _, ok := byAlias[alias]; !ok {
				byAlias[alias] = entry
				if first == nil {
					first = entry
				}
			}
		}
	}
	for _, key := range []any{config["active_model"], config["routed_default_model"], vibeDefaultModelAlias} {
		if a, ok := key.(string); ok {
			if m, exists := byAlias[a]; exists {
				return m
			}
		}
	}
	return first
}

func vibeProviderOwner(name string, providers any, model string) string {
	apiBase := vibeDefaultBases[name]
	for _, p := range sliceOfMaps(providers) {
		if Str(p["name"]) != name {
			continue
		}
		apiBase = strings.TrimSpace(Str(p["api_base"]))
		if apiBase == "" && strings.ToLower(Str(p["backend"])) == "mistral" {
			return "vibe"
		}
		break
	}
	host := URLHost(apiBase)
	if host == "mistral.ai" || strings.HasSuffix(host, ".mistral.ai") {
		return "vibe"
	}
	if apiBase != "" {
		return ClaudeCodeOwner(model, true, apiBase)
	}
	return ""
}

func vibeSessionModel(meta map[string]any) (string, string, bool) {
	cfg := Obj(meta["config"])
	m := vibeResolveModel(cfg)
	if m == nil {
		return "", "", false
	}
	labelSrc := m["alias"]
	if Str(labelSrc) == "" {
		labelSrc = m["name"]
	}
	label, ok := vibeModelLabel(labelSrc)
	if !ok {
		return "", "", false
	}
	owner := vibeProviderOwner(Str(m["provider"]), cfg["providers"], Str(m["name"]))
	return label, owner, true
}

func vibeCountPrompts(messagesPath string) (int64, error) {
	f, err := os.Open(messagesPath)
	if err != nil {
		return 0, err
	}
	defer f.Close()
	var prompts int64
	reader := bufio.NewReaderSize(f, 64*1024)
	for {
		raw, err := reader.ReadBytes('\n')
		if len(raw) == 0 && err == io.EOF {
			break
		}
		if bytes.Contains(raw, []byte(`"user"`)) {
			var msg map[string]any
			if json.Unmarshal(raw, &msg) == nil && msg != nil {
				if msg["role"] == "user" && msg["injected"] != true && !isTruthy(msg["context_boundary"]) {
					prompts++
				}
			}
		}
		if err == io.EOF {
			break
		}
		if err != nil {
			return prompts, err
		}
	}
	return prompts, nil
}

func vibeStoreName(v any) string {
	s, ok := v.(string)
	if ok && vibeStoreNameRe.MatchString(s) && s != "." && s != ".." {
		return s
	}
	return ""
}

func vibeReadStrictJSON(path string) (any, error) {
	data, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	var v any
	if err := json.Unmarshal(data, &v); err != nil {
		return nil, err
	}
	return v, nil
}

func vibeApplyProjectionOp(op map[string]any, entries []map[string]any, envelope map[string]any) ([]map[string]any, map[string]any) {
	switch Str(op["op"]) {
	case "append_entry":
		if e, ok := op["entry"].(map[string]any); ok {
			entries = append(entries, e)
		}
	case "replace_entry":
		if e, ok := op["entry"].(map[string]any); ok {
			id := op["id"]
			for i, cur := range entries {
				if reflect.DeepEqual(cur["id"], id) {
					entries[i] = e
					break
				}
			}
		}
	case "remove_entry":
		id := op["id"]
		out := entries[:0]
		for _, cur := range entries {
			if !reflect.DeepEqual(cur["id"], id) {
				out = append(out, cur)
			}
		}
		entries = out
	case "set_history_entries":
		entries = sliceOfMaps(op["entries"])
	case "set_envelope":
		if st, ok := op["state"].(map[string]any); ok {
			envelope = st
		}
	}
	return entries, envelope
}

func vibeUnifiedState(sessionDir string) (map[string]any, []map[string]any, map[string]any, error) {
	curRaw, err := vibeReadStrictJSON(filepath.Join(sessionDir, "CURRENT"))
	if err != nil {
		return nil, nil, nil, err
	}
	gen := vibeStoreName(Obj(curRaw)["generation"])
	if gen == "" {
		return nil, nil, nil, os.ErrInvalid
	}
	genDir := filepath.Join(sessionDir, "generations", gen)
	manRaw, err := vibeReadStrictJSON(filepath.Join(genDir, "manifest.json"))
	if err != nil {
		return nil, nil, nil, err
	}
	manifest := Obj(manRaw)
	genDoc := func(described any, def string) (map[string]any, error) {
		p := Str(Obj(described)["path"])
		if p == "" {
			p = def
		}
		name := vibeStoreName(p)
		if name == "" {
			return nil, os.ErrInvalid
		}
		raw, err := vibeReadStrictJSON(filepath.Join(genDir, name))
		if err != nil {
			return nil, err
		}
		return Obj(raw), nil
	}
	rtDoc, err := genDoc(manifest["runtime_state"], "runtime-state.json")
	if err != nil {
		return nil, nil, nil, err
	}
	metadata := Obj(rtDoc["session_metadata"])
	described := Obj(manifest["projection_state"])
	projDoc, err := genDoc(described, "projection-state.json")
	if err != nil {
		return nil, nil, nil, err
	}
	envelope := Obj(projDoc["snapshot"])
	entries := sliceOfMaps(Obj(envelope["history"])["entries"])
	if chunks, ok := described["chunks"].([]any); ok {
		entries = nil
		for _, rawD := range chunks {
			d, ok := rawD.(string)
			if !ok || !vibeChunkDigestRe.MatchString(d) {
				return nil, nil, nil, os.ErrInvalid
			}
			chRaw, err := vibeReadStrictJSON(filepath.Join(sessionDir, "chunks", d+".json"))
			if err != nil {
				return nil, nil, nil, err
			}
			entries = append(entries, sliceOfMaps(chRaw)...)
		}
	}
	if journal, ok := Obj(manifest["recovery_journal_segment"])["path"].(string); ok && vibeJournalPathRe.MatchString(journal) {
		jPath := filepath.Join(sessionDir, journal)
		if fileExists(jPath) {
			data, err := os.ReadFile(jPath)
			if err != nil {
				return nil, nil, nil, err
			}
			for _, raw := range bytes.SplitAfter(data, []byte("\n")) {
				if len(raw) == 0 || raw[len(raw)-1] != '\n' {
					break
				}
				var rec map[string]any
				if json.Unmarshal(raw, &rec) != nil || rec == nil {
					continue
				}
				payload := Obj(rec["payload"])
				kind := Str(rec["type"])
				if kind == "projection_advanced" {
					if snap, ok := payload["snapshot"].(map[string]any); ok {
						envelope = snap
						entries = sliceOfMaps(Obj(envelope["history"])["entries"])
					}
				} else if kind == "projection_delta" || kind == "session_relocated" {
					for _, op := range sliceOfMaps(payload["delta"]) {
						entries, envelope = vibeApplyProjectionOp(op, entries, envelope)
					}
					if kind == "session_relocated" {
						if md, ok := payload["metadata"].(map[string]any); ok {
							metadata = md
						}
					}
				}
			}
		}
	}
	return envelope, entries, metadata, nil
}

func vibeUnifiedModel(alias any, config map[string]any) (string, string, bool) {
	var models []any
	switch m := config["models"].(type) {
	case map[string]any:
		keys := make([]string, 0, len(m))
		for k := range m {
			keys = append(keys, k)
		}
		sort.Strings(keys)
		for _, k := range keys {
			models = append(models, m[k])
		}
	case []any:
		models = append(models, m...)
	}
	models = append(models, vibeDefaultModel)
	if a, ok := alias.(string); ok && a != "" {
		known := map[string]bool{}
		for _, raw := range models {
			if em, ok := raw.(map[string]any); ok {
				k := Str(em["alias"])
				if k == "" {
					k = Str(em["name"])
				}
				known[k] = true
			}
		}
		if !known[a] {
			label, ok := vibeModelLabel(a)
			if !ok {
				return "", "", false
			}
			return label, "", true
		}
	}
	return vibeSessionModel(map[string]any{
		"config": map[string]any{
			"active_model": alias,
			"models":       models,
			"providers":    config["providers"],
		},
	})
}

type vibeHarnessSnapshot struct {
	byOwner  map[string][]UsageRow
	complete bool
}

func VibeScanSources() []string {
	saveDir, prefix := vibeSessionLogging()
	out := []string{homeDir(), saveDir, prefix, OpenCodeDB()}
	return append(out, PiSessionRoots()...)
}

func VibeHarnessMatch() map[string]any {
	cfg := vibeConfig()
	b, _ := json.Marshal([]any{cfg["active_model"], cfg["models"], cfg["providers"]})
	return map[string]any{"vibeRoutes": sha256Hex16(string(b))}
}

type vibeFileSig struct {
	Exists  bool   `json:"e"`
	Dev     uint64 `json:"d,omitempty"`
	Ino     uint64 `json:"i,omitempty"`
	Size    int64  `json:"s,omitempty"`
	MtimeNs int64  `json:"m,omitempty"`
}

type vibeNamedSig struct {
	Name string      `json:"n"`
	Sig  vibeFileSig `json:"s"`
}

type vibeIndexRow struct {
	Started      float64 `json:"st"`
	Model        string  `json:"m"`
	InputTokens  int64   `json:"in"`
	OutputTokens int64   `json:"out"`
	CacheRead    int64   `json:"cr"`
	Prompts      int64   `json:"p"`
	Session      string  `json:"sess"`
	Owner        string  `json:"o"`
}

type vibeIndexEntry struct {
	Sig      []vibeFileSig  `json:"sig,omitempty"`
	Journals []vibeNamedSig `json:"j,omitempty"`
	Row      *vibeIndexRow  `json:"row,omitempty"`
}

type vibeDiskIndex struct {
	Version int                       `json:"version"`
	Files   map[string]vibeIndexEntry `json:"files"`
}

func vibeFileSignature(path string) (vibeFileSig, error) {
	info, err := os.Stat(path)
	if err != nil {
		if os.IsNotExist(err) {
			return vibeFileSig{Exists: false}, nil
		}
		return vibeFileSig{}, err
	}
	sig := vibeFileSig{Exists: true, Size: info.Size(), MtimeNs: info.ModTime().UnixNano()}
	if st, ok := info.Sys().(*syscall.Stat_t); ok {
		sig.Dev = uint64(st.Dev)
		sig.Ino = uint64(st.Ino)
	}
	return sig, nil
}

func vibeUnifiedSignature(sessDir, configPath string) ([]vibeFileSig, []vibeNamedSig, error) {
	curPath := filepath.Join(sessDir, "CURRENT")
	curSig, err := vibeFileSignature(curPath)
	if err != nil {
		return nil, nil, err
	}
	metaSig, err := vibeFileSignature(filepath.Join(sessDir, "meta.json"))
	if err != nil {
		return nil, nil, err
	}
	cfgSig, err := vibeFileSignature(configPath)
	if err != nil {
		return nil, nil, err
	}
	var extras []vibeNamedSig
	if curSig.Exists {
		if curRaw, err := vibeReadStrictJSON(curPath); err == nil {
			if gen := vibeStoreName(Obj(curRaw)["generation"]); gen != "" {
				genDir := filepath.Join(sessDir, "generations", gen)
				manPath := filepath.Join(genDir, "manifest.json")
				if ms, err := vibeFileSignature(manPath); err == nil {
					extras = append(extras, vibeNamedSig{Name: "gen/" + gen + "/manifest.json", Sig: ms})
				}
				if manRaw, err := vibeReadStrictJSON(manPath); err == nil {
					man := Obj(manRaw)
					for _, pair := range [][2]string{{"runtime_state", "runtime-state.json"}, {"projection_state", "projection-state.json"}} {
						p := Str(Obj(man[pair[0]])["path"])
						if p == "" {
							p = pair[1]
						}
						if name := vibeStoreName(p); name != "" {
							if fsig, err := vibeFileSignature(filepath.Join(genDir, name)); err == nil {
								extras = append(extras, vibeNamedSig{Name: "gen/" + gen + "/" + name, Sig: fsig})
							}
						}
					}
					if chunks, ok := Obj(man["projection_state"])["chunks"].([]any); ok {
						for _, rawD := range chunks {
							if d, ok := rawD.(string); ok && vibeChunkDigestRe.MatchString(d) {
								if csig, err := vibeFileSignature(filepath.Join(sessDir, "chunks", d+".json")); err == nil {
									extras = append(extras, vibeNamedSig{Name: "chunks/" + d, Sig: csig})
								}
							}
						}
					}
				}
			}
		}
	}
	jDir := filepath.Join(sessDir, "journal")
	if entries, err := os.ReadDir(jDir); err == nil {
		var names []string
		for _, e := range entries {
			if strings.HasSuffix(e.Name(), ".jsonl") {
				names = append(names, e.Name())
			}
		}
		sort.Strings(names)
		for _, n := range names {
			sig, err := vibeFileSignature(filepath.Join(jDir, n))
			if err != nil {
				return nil, nil, err
			}
			extras = append(extras, vibeNamedSig{Name: "journal/" + n, Sig: sig})
		}
	} else if !os.IsNotExist(err) {
		return nil, nil, err
	}
	return []vibeFileSig{curSig, metaSig, cfgSig}, extras, nil
}

func vibeIndexPath(saveDir, prefix string) string {
	root, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(root, "vibe-index-"+sha256Hex16(resolvePath(saveDir)+"\x00"+prefix)+".json")
}

func loadVibeDiskIndex(path string) map[string]vibeIndexEntry {
	if path == "" {
		return map[string]vibeIndexEntry{}
	}
	raw, err := os.ReadFile(path)
	if err != nil {
		return map[string]vibeIndexEntry{}
	}
	var idx vibeDiskIndex
	if err := json.Unmarshal(raw, &idx); err != nil || idx.Version != vibeIndexVersion || idx.Files == nil {
		return map[string]vibeIndexEntry{}
	}
	return idx.Files
}

func saveVibeDiskIndex(path string, files map[string]vibeIndexEntry) {
	if path == "" {
		return
	}
	raw, err := json.Marshal(vibeDiskIndex{Version: vibeIndexVersion, Files: files})
	if err != nil {
		return
	}
	WithExclusiveLock(path+".lock", func() {
		_ = writeAtomicFile(path, raw, 0o700, 0o600, false)
	})
}

func vibeEntryMatches(a vibeIndexEntry, sig []vibeFileSig, journals []vibeNamedSig) bool {
	return reflect.DeepEqual(a.Sig, sig) && reflect.DeepEqual(a.Journals, journals)
}

func loadVibeHarnessSnapshot() *vibeHarnessSnapshot {
	snap := &vibeHarnessSnapshot{byOwner: map[string][]UsageRow{}, complete: true}
	saveDir, prefix := vibeSessionLogging()

	entries, dirErr := os.ReadDir(saveDir)
	if dirErr != nil {
		if !os.IsNotExist(dirErr) {
			snap.complete = false
		}
		return snap
	}

	indexPath := vibeIndexPath(saveDir, prefix)
	prevIndex := loadVibeDiskIndex(indexPath)
	currIndex := make(map[string]vibeIndexEntry, len(prevIndex))
	indexDirty := false

	appendRow := func(r *vibeIndexRow) {
		if r == nil || r.Owner == "" {
			return
		}
		day := DateString(time.Unix(int64(r.Started), 0).Local())
		snap.byOwner[r.Owner] = append(snap.byOwner[r.Owner], UsageRow{
			Day: day, Session: r.Session, HasSession: true, Model: r.Model,
			InputTokens: r.InputTokens, OutputTokens: r.OutputTokens, CacheRead: r.CacheRead,
			Prompts: r.Prompts,
		})
	}

	var matches []string
	matchPrefix := prefix + "_"
	for _, e := range entries {
		if strings.HasPrefix(e.Name(), matchPrefix) {
			p := filepath.Join(saveDir, e.Name())
			if dirExists(p) {
				matches = append(matches, p)
			}
		}
	}
	sort.Strings(matches)
	for _, sessDir := range matches {
		metas := []string{filepath.Join(sessDir, "meta.json")}
		agentsDir := filepath.Join(sessDir, "agents")
		if dirExists(agentsDir) {
			var sub []string
			walkErr := walkDirFollowRoot(agentsDir, func(p string, d fs.DirEntry, err error) error {
				if err != nil {
					snap.complete = false
					return nil
				}
				if !d.IsDir() && d.Name() == "meta.json" {
					sub = append(sub, p)
				}
				return nil
			})
			if walkErr != nil {
				snap.complete = false
			}
			sort.Strings(sub)
			metas = append(metas, sub...)
		}
		for _, metaPath := range metas {
			topLevel := filepath.Dir(metaPath) == sessDir
			metaSig, err := vibeFileSignature(metaPath)
			if err != nil {
				Warn("skipping " + metaPath + ": " + err.Error())
				snap.complete = false
				continue
			}
			if !metaSig.Exists {
				continue
			}
			sig := []vibeFileSig{metaSig}
			if topLevel {
				msgSig, err := vibeFileSignature(filepath.Join(filepath.Dir(metaPath), "messages.jsonl"))
				if err != nil {
					Warn("skipping " + metaPath + ": " + err.Error())
					snap.complete = false
					continue
				}
				sig = append(sig, msgSig)
			}
			if held, ok := prevIndex[metaPath]; ok && vibeEntryMatches(held, sig, nil) {
				currIndex[metaPath] = held
				appendRow(held.Row)
				continue
			}
			raw, err := vibeReadStrictJSON(metaPath)
			if err != nil {
				Warn("skipping " + metaPath + ": " + err.Error())
				snap.complete = false
				continue
			}
			var row *vibeIndexRow
			if meta, ok := raw.(map[string]any); ok {
				model, owner, routed := vibeSessionModel(meta)
				started, sOK := vibeEpochSeconds(meta["start_time"])
				if routed && sOK {
					stObj := Obj(meta["stats"])
					promptToks := TokenCount(stObj["session_prompt_tokens"])
					cached := TokenCount(stObj["session_cached_tokens"])
					if cached > promptToks {
						cached = promptToks
					}
					comp := TokenCount(stObj["session_completion_tokens"])
					var prompts int64
					if topLevel {
						msgPath := filepath.Join(filepath.Dir(metaPath), "messages.jsonl")
						if fileExists(msgPath) {
							p, err := vibeCountPrompts(msgPath)
							if err != nil {
								Warn("skipping " + metaPath + ": " + err.Error())
								snap.complete = false
								continue
							}
							prompts = p
						}
					}
					if promptToks+comp > 0 || prompts > 0 {
						row = &vibeIndexRow{
							Started: started, Model: model,
							InputTokens: promptToks - cached, OutputTokens: comp, CacheRead: cached,
							Prompts: prompts, Session: sessDir, Owner: owner,
						}
					}
				}
			}
			currIndex[metaPath] = vibeIndexEntry{Sig: sig, Row: row}
			indexDirty = true
			appendRow(row)
		}
	}

	// Unified Harness sessions
	cfg := vibeConfig()
	configPath := filepath.Join(vibeHome(), "config.toml")
	unifiedDir := filepath.Join(saveDir, "unified")
	if dirExists(unifiedDir) {
		uEntries, err := os.ReadDir(unifiedDir)
		if err != nil {
			snap.complete = false
		} else {
			var dirs []string
			for _, e := range uEntries {
				p := filepath.Join(unifiedDir, e.Name())
				if dirExists(p) {
					dirs = append(dirs, p)
				}
			}
			sort.Strings(dirs)
			for _, sessDir := range dirs {
				key := filepath.Join(sessDir, "CURRENT")
				sig, journals, err := vibeUnifiedSignature(sessDir, configPath)
				if err != nil {
					Warn("skipping " + sessDir + ": " + err.Error())
					snap.complete = false
					continue
				}
				if !sig[0].Exists {
					continue
				}
				if held, ok := prevIndex[key]; ok && vibeEntryMatches(held, sig, journals) {
					currIndex[key] = held
					appendRow(held.Row)
					continue
				}
				meta := map[string]any{}
				if mp := filepath.Join(sessDir, "meta.json"); fileExists(mp) {
					if raw, err := vibeReadStrictJSON(mp); err == nil {
						meta = Obj(raw)
					} else {
						Warn("skipping " + sessDir + ": " + err.Error())
						snap.complete = false
						continue
					}
				}
				envelope, histEntries, metadata, err := vibeUnifiedState(sessDir)
				if err != nil {
					Warn("skipping " + sessDir + ": " + err.Error())
					snap.complete = false
					continue
				}
				alias := Obj(meta["config"])["active_model"]
				if Str(alias) == "" {
					alias = metadata["active_model"]
				}
				if Str(alias) == "" {
					alias = cfg["active_model"]
				}
				var row *vibeIndexRow
				if model, billed, ok := vibeUnifiedModel(alias, cfg); ok {
					session := Obj(envelope["session"])
					started, sOK := vibeEpochSeconds(meta["start_time"])
					if !sOK {
						started, sOK = vibeEpochSeconds(session["createdAt"])
					}
					if sOK {
						u := Obj(session["tokenUsage"])
						in := TokenCount(u["inputTokens"])
						cached := TokenCount(u["cachedInputTokens"])
						if cached > in {
							cached = in
						}
						out := TokenCount(u["outputTokens"])
						ownerSess := filepath.Base(sessDir)
						var prompts int64
						if isTruthy(metadata["subagent_spawn_key"]) {
							if r := vibeStoreName(metadata["root_session_id"]); r != "" {
								ownerSess = r
							} else if r := vibeStoreName(session["rootSessionId"]); r != "" {
								ownerSess = r
							}
						} else {
							for _, e := range histEntries {
								if e["type"] == "message" && e["role"] == "user" && (e["source"] == "turn_start" || e["source"] == "turn_steer") {
									prompts++
								}
							}
						}
						if in+out > 0 || prompts > 0 {
							row = &vibeIndexRow{
								Started: started, Model: model,
								InputTokens: in - cached, OutputTokens: out, CacheRead: cached,
								Prompts: prompts, Session: filepath.Join(filepath.Dir(sessDir), ownerSess), Owner: billed,
							}
						}
					}
				}
				currIndex[key] = vibeIndexEntry{Sig: sig, Journals: journals, Row: row}
				indexDirty = true
				appendRow(row)
			}
		}
	}
	if snap.complete && (indexDirty || len(currIndex) != len(prevIndex)) {
		saveVibeDiskIndex(indexPath, currIndex)
	}
	return snap
}

func VibeHarnessRows(snap *SharedSnapshot, owner string) ([]UsageRow, bool) {
	var vs *vibeHarnessSnapshot
	if snap != nil {
		snap.vibeOnce.Do(func() {
			snap.withScanSlot(func() {
				snap.vibeSnap = loadVibeHarnessSnapshot()
			})
		})
		vs = snap.vibeSnap
	} else {
		vs = loadVibeHarnessSnapshot()
	}
	return vs.byOwner[owner], vs.complete
}

func vibeTierLabel() string {
	entries := ReadJSON(filepath.Join(vibeHome(), "whoami_cache.json"))
	hasNewest := false
	var newestTS float64
	var newestPayload map[string]any
	for _, raw := range entries {
		entry := Obj(raw)
		ts, ok := strictFloat(entry["stored_at_timestamp"])
		payload := Obj(entry["payload"])
		if !ok || len(payload) == 0 {
			continue
		}
		if !hasNewest || ts > newestTS {
			hasNewest = true
			newestTS = ts
			newestPayload = payload
		}
	}
	if !hasNewest {
		return ""
	}
	kind := strings.ToLower(strings.TrimSpace(Str(newestPayload["plan_type"])))
	name := strings.ToUpper(strings.TrimSpace(Str(newestPayload["plan_name"])))
	switch kind {
	case "chat":
		return map[string]string{"FREE": "Free", "INDIVIDUAL": "Pro", "EDU": "Student", "TEAM": "Team"}[name]
	case "mistral_code":
		return map[string]string{"F": "Free Codestral", "E": "Code Enterprise"}[name]
	case "api":
		if name != "" {
			if strings.Contains(name, "FREE") {
				return "Free API"
			}
			return "PAYG API"
		}
	}
	return ""
}

func collectVibe(opts CollectOptions) map[string]any {
	stats, _ := CachedScan("vibe", VibeScanSources(), ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		st := NewStats()
		rows, complete := VibeHarnessRows(opts.Snapshot, "vibe")
		for _, r := range rows {
			st.AddRow(r, r.Model)
		}
		accept := func(provider, model string, entry map[string]any) bool { return provider == "mistral" }
		piRows, piOK := ScanPiSessions(opts.Snapshot, accept, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, accept)
		for _, list := range [][]UsageRow{piRows, dbRows} {
			for _, r := range list {
				if m, ok := vibeModelLabel(r.Model); ok {
					st.AddRow(r, m)
				}
			}
		}
		return st.Snapshot(), complete && piOK && dbOK
	}, VibeHarnessMatch())

	tier := vibeTierLabel()
	inUse := Number(stats["totalSessions"]) > 0
	rec := BaseRecord("vibe", "Mistral Vibe", map[string]any{
		"ready":         inUse || tier != "",
		"hasLocalStats": inUse,
		"tierLabel":     tier,
	})
	for k, v := range stats {
		rec[k] = v
	}
	return rec
}
