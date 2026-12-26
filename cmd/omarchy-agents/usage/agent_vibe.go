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
	"regexp"
	"sort"
	"strconv"
	"strings"
	"time"
)

const (
	vibeDefaultModelAlias = "mistral-medium-3.5"
	vibeIndexVersion      = 4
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
				if cur["id"] == id {
					entries[i] = e
					break
				}
			}
		}
	case "remove_entry":
		id := op["id"]
		out := entries[:0]
		for _, cur := range entries {
			if cur["id"] != id {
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
		for _, v := range m {
			models = append(models, v)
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

func loadVibeHarnessSnapshot() *vibeHarnessSnapshot {
	snap := &vibeHarnessSnapshot{byOwner: map[string][]UsageRow{}, complete: true}
	saveDir, prefix := vibeSessionLogging()

	if dirExists(saveDir) {
		matches, err := filepath.Glob(filepath.Join(saveDir, prefix+"_*"))
		if err != nil {
			snap.complete = false
		}
		sort.Strings(matches)
		for _, sessDir := range matches {
			if !dirExists(sessDir) {
				continue
			}
			metas := []string{filepath.Join(sessDir, "meta.json")}
			agentsDir := filepath.Join(sessDir, "agents")
			if dirExists(agentsDir) {
				var sub []string
				_ = walkDirFollowRoot(agentsDir, func(p string, d fs.DirEntry, err error) error {
					if err == nil && !d.IsDir() && d.Name() == "meta.json" {
						sub = append(sub, p)
					}
					return nil
				})
				sort.Strings(sub)
				metas = append(metas, sub...)
			}
			for _, metaPath := range metas {
				if !fileExists(metaPath) {
					continue
				}
				topLevel := filepath.Dir(metaPath) == sessDir
				raw, err := vibeReadStrictJSON(metaPath)
				if err != nil {
					Warn("skipping " + metaPath + ": " + err.Error())
					snap.complete = false
					continue
				}
				meta, ok := raw.(map[string]any)
				if !ok {
					continue
				}
				model, owner, routed := vibeSessionModel(meta)
				started, sOK := vibeEpochSeconds(meta["start_time"])
				if !routed || !sOK {
					continue
				}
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
				if promptToks+comp <= 0 && prompts <= 0 {
					continue
				}
				if owner != "" {
					day := DateString(time.Unix(int64(started), 0).Local())
					snap.byOwner[owner] = append(snap.byOwner[owner], UsageRow{
						Day: day, Session: sessDir, HasSession: true, Model: model,
						InputTokens: promptToks - cached, OutputTokens: comp, CacheRead: cached,
						Prompts: prompts,
					})
				}
			}
		}

		// Unified Harness sessions
		cfg := vibeConfig()
		unifiedDir := filepath.Join(saveDir, "unified")
		if dirExists(unifiedDir) {
			entries, err := os.ReadDir(unifiedDir)
			if err != nil {
				snap.complete = false
			} else {
				var dirs []string
				for _, e := range entries {
					if e.IsDir() {
						dirs = append(dirs, filepath.Join(unifiedDir, e.Name()))
					}
				}
				sort.Strings(dirs)
				for _, sessDir := range dirs {
					if !fileExists(filepath.Join(sessDir, "CURRENT")) {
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
					model, billed, ok := vibeUnifiedModel(alias, cfg)
					if !ok {
						continue
					}
					session := Obj(envelope["session"])
					started, sOK := vibeEpochSeconds(meta["start_time"])
					if !sOK {
						started, sOK = vibeEpochSeconds(session["createdAt"])
					}
					if !sOK {
						continue
					}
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
					if in+out <= 0 && prompts <= 0 {
						continue
					}
					if billed != "" {
						day := DateString(time.Unix(int64(started), 0).Local())
						snap.byOwner[billed] = append(snap.byOwner[billed], UsageRow{
							Day: day, Session: filepath.Join(filepath.Dir(sessDir), ownerSess), HasSession: true,
							Model: model, InputTokens: in - cached, OutputTokens: out, CacheRead: cached,
							Prompts: prompts,
						})
					}
				}
			}
		}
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
