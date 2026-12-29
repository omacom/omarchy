package usage

import (
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
)

const hermesNousHost = "nousresearch.com"

func hermesStatePaths() []string {
	h := homeDir()
	native := filepath.Join(h, ".hermes"+os.Getenv("HERMES_DATA_DIR_SUFFIX"))
	configured := strings.TrimSpace(os.Getenv("HERMES_HOME"))
	home := native
	if configured != "" {
		home = ExpandPath(configured)
	}
	root := native
	if !isRelativeTo(resolvePath(home), resolvePath(native)) {
		if filepath.Base(filepath.Dir(home)) == "profiles" {
			root = filepath.Dir(filepath.Dir(home))
		} else {
			root = home
		}
	}
	roots := []string{}
	seenRoots := map[string]bool{}
	for _, r := range []string{root, native, filepath.Join(h, ".hermes")} {
		if !seenRoots[r] {
			seenRoots[r] = true
			roots = append(roots, r)
		}
	}
	candidates := []string{filepath.Join(home, "state.db")}
	for _, r := range roots {
		candidates = append(candidates, filepath.Join(r, "state.db"))
	}
	for _, r := range roots {
		profDir := filepath.Join(r, "profiles")
		if entries, err := os.ReadDir(profDir); err == nil {
			var names []string
			for _, e := range entries {
				if dirExists(filepath.Join(profDir, e.Name())) {
					names = append(names, e.Name())
				}
			}
			sort.Strings(names)
			for _, n := range names {
				candidates = append(candidates, filepath.Join(profDir, n, "state.db"))
			}
		}
	}
	var paths []string
	seen := map[string]bool{}
	for _, c := range candidates {
		if !fileExists(c) {
			continue
		}
		resolved := resolvePath(c)
		if !seen[resolved] {
			seen[resolved] = true
			paths = append(paths, c)
		}
	}
	return paths
}

func hermesRouteOwner(provider, baseURL, model string) string {
	u := strings.TrimSpace(baseURL)
	if u != "" {
		host := URLHost(u)
		if host == hermesNousHost || strings.HasSuffix(host, "."+hermesNousHost) {
			return "hermes"
		}
		return ClaudeCodeOwner(model, true, u)
	}
	p := strings.ToLower(strings.TrimSpace(provider))
	if p == "" || p == "nous" {
		return "hermes"
	}
	return ""
}

func hermesStampDay(v any) string {
	switch v.(type) {
	case float64, int, int64:
		if d, ok := LocalDay(v); ok {
			return d
		}
	}
	return ""
}

func hermesTrustedSum(col string) string {
	return fmt.Sprintf("SUM(CASE WHEN typeof(%s) IN ('integer', 'real') AND %s >= 0 AND %s < %d THEN %s ELSE 0 END)", col, col, col, int64(NumberCeiling), col)
}

type hermesHarnessSnapshot struct {
	byOwner    map[string][]UsageRow
	unreadable []string
}

func loadHermesHarnessSnapshot() *hermesHarnessSnapshot {
	snap := &hermesHarnessSnapshot{byOwner: map[string][]UsageRow{}}
	today := Today()
	for _, path := range hermesStatePaths() {
		tables, err := sqliteTables(path)
		if err != nil {
			snap.unreadable = append(snap.unreadable, fmt.Sprintf("%s: %v", path, err))
			continue
		}
		routeCols := func(table, alias string) (string, bool, error) {
			cols, err := sqliteTableColumns(path, table)
			if err != nil {
				return "", false, err
			}
			if cols["billing_provider"] && cols["billing_base_url"] {
				return alias + ".billing_provider AS bp, " + alias + ".billing_base_url AS bu", true, nil
			}
			return "NULL AS bp, NULL AS bu", false, nil
		}

		type usageEntry struct {
			sessionID, model, provider, url string
			counts                          [4]int64
		}
		var usageRows []usageEntry
		if tables["session_model_usage"] {
			rc, _, err := routeCols("session_model_usage", "smu")
			if err != nil {
				snap.unreadable = append(snap.unreadable, fmt.Sprintf("%s: %v", path, err))
				continue
			}
			q := fmt.Sprintf(
				"SELECT smu.session_id, smu.model, %s, %s AS c0, %s AS c1, %s AS c2, %s AS c3 FROM session_model_usage smu GROUP BY 1, 2, 3, 4;",
				rc,
				hermesTrustedSum("smu.input_tokens"),
				hermesTrustedSum("smu.output_tokens"),
				hermesTrustedSum("smu.cache_read_tokens"),
				hermesTrustedSum("smu.cache_write_tokens"),
			)
			rows, err := sqliteQueryJSON(path, q, sqliteDefaultTimeout)
			if err != nil {
				snap.unreadable = append(snap.unreadable, fmt.Sprintf("%s: %v", path, err))
				continue
			}
			for _, r := range rows {
				usageRows = append(usageRows, usageEntry{
					sessionID: Str(r["session_id"]),
					model:     Str(r["model"]),
					provider:  Str(r["bp"]),
					url:       Str(r["bu"]),
					counts:    [4]int64{Number(r["c0"]), Number(r["c1"]), Number(r["c2"]), Number(r["c3"])},
				})
			}
		}

		firstOwner := map[string]string{}
		for _, u := range usageRows {
			if _, exists := firstOwner[u.sessionID]; !exists {
				firstOwner[u.sessionID] = hermesRouteOwner(u.provider, u.url, u.model)
			}
		}

		sessCols, err := sqliteTableColumns(path, "sessions")
		if err != nil {
			snap.unreadable = append(snap.unreadable, fmt.Sprintf("%s: %v", path, err))
			continue
		}
		modelCol := "NULL AS model"
		if sessCols["model"] {
			modelCol = "s.model AS model"
		}
		sessRC := "NULL AS bp, NULL AS bu"
		hasSessRoutes := false
		if sessCols["billing_provider"] && sessCols["billing_base_url"] {
			sessRC = "s.billing_provider AS bp, s.billing_base_url AS bu"
			hasSessRoutes = true
		}
		unrouted := "hermes"
		if tables["session_model_usage"] && hasSessRoutes {
			unrouted = ""
		}
		sessRows, err := sqliteQueryJSON(path, fmt.Sprintf("SELECT s.id, s.started_at, %s, %s FROM sessions s;", modelCol, sessRC), sqliteDefaultTimeout)
		if err != nil {
			snap.unreadable = append(snap.unreadable, fmt.Sprintf("%s: %v", path, err))
			continue
		}
		type sessInfo struct {
			day   string
			owner string
		}
		sessions := map[string]sessInfo{}
		dbKey := resolvePath(path)
		for _, r := range sessRows {
			sid := Str(r["id"])
			prov := Str(r["bp"])
			u := Str(r["bu"])
			var billed string
			if strings.TrimSpace(prov) != "" || strings.TrimSpace(u) != "" {
				billed = hermesRouteOwner(prov, u, Str(r["model"]))
			} else if fo, ok := firstOwner[sid]; ok {
				billed = fo
			} else {
				billed = unrouted
			}
			sessions[sid] = sessInfo{day: hermesStampDay(r["started_at"]), owner: billed}
		}
		msgRows, err := sqliteQueryJSON(path, "SELECT session_id, CASE WHEN typeof(timestamp) IN ('integer', 'real') THEN timestamp END AS ts, COUNT(*) AS cnt FROM messages WHERE role = 'user' GROUP BY 1, 2;", sqliteDefaultTimeout)
		if err != nil {
			snap.unreadable = append(snap.unreadable, fmt.Sprintf("%s: %v", path, err))
			continue
		}
		for sid, si := range sessions {
			if si.owner != "" {
				snap.byOwner[si.owner] = append(snap.byOwner[si.owner], UsageRow{
					Day: si.day, Session: dbKey + ":" + sid, HasSession: true, Prompts: 0,
				})
			}
		}
		for _, u := range usageRows {
			si, ok := sessions[u.sessionID]
			if !ok {
				continue
			}
			owner := hermesRouteOwner(u.provider, u.url, u.model)
			if owner == "" {
				continue
			}
			if u.counts[0]+u.counts[1]+u.counts[2]+u.counts[3] > 0 {
				m := u.model
				if m == "" {
					m = "hermes"
				}
				snap.byOwner[owner] = append(snap.byOwner[owner], UsageRow{
					Day: si.day, Session: dbKey + ":" + u.sessionID, HasSession: true,
					Provider: u.provider, Model: m,
					InputTokens: u.counts[0], OutputTokens: u.counts[1],
					CacheRead: u.counts[2], CacheWrite: u.counts[3],
					Prompts: 0,
				})
			}
		}
		for _, r := range msgRows {
			sid := Str(r["session_id"])
			owner := "hermes"
			if si, ok := sessions[sid]; ok {
				owner = si.owner
			}
			if owner == "" {
				continue
			}
			day := hermesStampDay(r["ts"])
			if day != "" && day > today {
				day = ""
			}
			snap.byOwner[owner] = append(snap.byOwner[owner], UsageRow{
				Day: day, Session: dbKey + ":" + sid, HasSession: true, Prompts: Number(r["cnt"]),
			})
		}
	}
	return snap
}

func HermesHarnessSources() []string {
	paths := hermesStatePaths()
	out := make([]string, len(paths))
	for i, p := range paths {
		out[i] = resolvePath(p)
	}
	return out
}

func HermesHarnessRows(snap *SharedSnapshot, owner string) ([]UsageRow, []string) {
	var hs *hermesHarnessSnapshot
	if snap != nil {
		snap.hermesOnce.Do(func() {
			snap.withScanSlot(func() {
				snap.hermesSnap = loadHermesHarnessSnapshot()
			})
		})
		hs = snap.hermesSnap
	} else {
		hs = loadHermesHarnessSnapshot()
	}
	return hs.byOwner[owner], hs.unreadable
}

func collectHermes(opts CollectOptions) map[string]any {
	rec := BaseRecord("hermes", "Hermes", nil)
	paths := hermesStatePaths()
	if len(paths) == 0 {
		return rec
	}
	sources := make([]string, len(paths))
	for i, p := range paths {
		sources[i] = resolvePath(p)
	}
	var unreadable []string
	stats, _ := CachedScan("hermes", sources, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
		st := NewStats()
		rows, missed := HermesHarnessRows(opts.Snapshot, "hermes")
		unreadable = missed
		for _, r := range rows {
			st.AddRow(r, r.Model)
		}
		return st.Snapshot(), len(missed) == 0
	}, nil)
	for k, v := range stats {
		rec[k] = v
	}
	hasLocal := hasModelUsage(stats) || Number(stats["totalSessions"]) > 0
	rec["hasLocalStats"] = hasLocal
	rec["ready"] = hasLocal || len(unreadable) > 0
	if len(unreadable) > 0 {
		rec["usageStatusText"] = "Hermes unavailable"
		rec["authHelpText"] = "Couldn't read Hermes' state.db (" + strings.Join(unreadable, "; ") + ")."
	}
	return rec
}
