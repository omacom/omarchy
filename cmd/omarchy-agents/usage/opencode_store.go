package usage

import (
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"syscall"
)

// OpenCodeDB returns the path to opencode's SQLite database.
func OpenCodeDB() string {
	root := filepath.Join(DataHome(), "opencode")
	if cfg := strings.TrimSpace(os.Getenv("OPENCODE_DB")); cfg != "" {
		p := ExpandPath(cfg)
		if filepath.IsAbs(p) {
			return p
		}
		return filepath.Join(root, p)
	}
	normal := filepath.Join(root, "opencode.db")
	legacy := filepath.Join(root, "opencode-v2.db")
	if _, err := os.Stat(normal); missingPath(normal, err) && fileExists(legacy) {
		return legacy
	}
	return normal
}

func fileExists(path string) bool {
	info, err := os.Stat(path)
	return err == nil && !info.IsDir()
}

func dirExists(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.IsDir()
}

// OpenCodeCredentialKey returns the active key for an integration from opencode.db.
func OpenCodeCredentialKey(integration string) string {
	return OpenCodeCredentialKeyWithSnap(nil, integration)
}

func parseOpenCodeCredentialKey(raw string) string {
	var val map[string]any
	if err := json.Unmarshal([]byte(raw), &val); err != nil {
		return ""
	}
	if val["type"] != "key" {
		return ""
	}
	return strings.TrimSpace(Str(val["key"]))
}

// OpenCodeCredentialKeyWithSnap returns the active key for an integration from
// opencode.db, batching all active credentials into a single sqlite3 query per
// SharedSnapshot.
func OpenCodeCredentialKeyWithSnap(snap *SharedSnapshot, integration string) string {
	db := OpenCodeDB()
	if !fileExists(db) {
		return ""
	}
	if snap != nil {
		snap.opencodeCredsOnce.Do(func() {
			creds := map[string]string{}
			_ = sqliteQueryEach(db, "SELECT integration_id, value FROM credential WHERE active = 1 ORDER BY time_updated DESC;", sqliteDefaultTimeout, func(r map[string]any) error {
				id := Str(r["integration_id"])
				if id == "" {
					return nil
				}
				if _, exists := creds[id]; exists {
					return nil
				}
				creds[id] = parseOpenCodeCredentialKey(Str(r["value"]))
				return nil
			})
			snap.opencodeCreds = creds
		})
		return snap.opencodeCreds[integration]
	}
	q := fmt.Sprintf("SELECT value FROM credential WHERE integration_id = %s AND active = 1 ORDER BY time_updated DESC LIMIT 1;", sqlQuote(integration))
	rows, err := sqliteQueryJSON(db, q, sqliteDefaultTimeout)
	if err != nil || len(rows) == 0 {
		return ""
	}
	return parseOpenCodeCredentialKey(Str(rows[0]["value"]))
}

// opencodeSlimEntry stores the flat, typed subset of an opencode message JSON
// object needed for billing and prompt attribution without retaining nested
// map[string]any trees or bulky text/diff payloads.
type opencodeSlimEntry struct {
	Role       string  `json:"r,omitempty"`
	Provider   string  `json:"p,omitempty"`
	Model      string  `json:"m,omitempty"`
	HasTokens  bool    `json:"ht,omitempty"`
	Input      int64   `json:"in,omitempty"`
	Output     int64   `json:"out,omitempty"`
	CacheRead  int64   `json:"cr,omitempty"`
	CacheWrite int64   `json:"cw,omitempty"`
	Created    any     `json:"ct,omitempty"`
	Cost       float64 `json:"co,omitempty"`
	ParentID   string  `json:"pid,omitempty"`
	Summary    bool    `json:"sum,omitempty"`
	Mode       string  `json:"md,omitempty"`
}

func parseOpenCodeSlimJSON(raw string) (opencodeSlimEntry, bool) {
	if raw == "" {
		return opencodeSlimEntry{}, false
	}
	var m struct {
		Role       any `json:"role"`
		ProviderID any `json:"providerID"`
		ModelID    any `json:"modelID"`
		Model      *struct {
			ProviderID any `json:"providerID"`
			ID         any `json:"id"`
			ModelID    any `json:"modelID"`
		} `json:"model"`
		Tokens *struct {
			Input     any `json:"input"`
			Output    any `json:"output"`
			Reasoning any `json:"reasoning"`
			Cache     *struct {
				Read  any `json:"read"`
				Write any `json:"write"`
			} `json:"cache"`
		} `json:"tokens"`
		Time *struct {
			Created any `json:"created"`
		} `json:"time"`
		Cost     any `json:"cost"`
		ParentID any `json:"parentID"`
		Summary  any `json:"summary"`
		Mode     any `json:"mode"`
	}
	if json.Unmarshal([]byte(raw), &m) != nil {
		return opencodeSlimEntry{}, false
	}
	e := opencodeSlimEntry{
		Role:     Str(m.Role),
		Provider: Str(m.ProviderID),
		Model:    Str(m.ModelID),
		Cost:     Dollars(m.Cost),
		Summary:  m.Summary == true,
		Mode:     Str(m.Mode),
	}
	if p, ok := m.ParentID.(string); ok {
		e.ParentID = p
	}
	if m.Model != nil {
		if e.Provider == "" {
			e.Provider = Str(m.Model.ProviderID)
		}
		if e.Model == "" {
			e.Model = Str(m.Model.ID)
		}
		if e.Model == "" {
			e.Model = Str(m.Model.ModelID)
		}
	}
	if m.Tokens != nil {
		e.HasTokens = true
		e.Input = TokenCount(m.Tokens.Input)
		e.Output = TokenCount(m.Tokens.Output) + TokenCount(m.Tokens.Reasoning)
		if m.Tokens.Cache != nil {
			e.CacheRead = TokenCount(m.Tokens.Cache.Read)
			e.CacheWrite = TokenCount(m.Tokens.Cache.Write)
		}
	}
	if m.Time != nil {
		e.Created = m.Time.Created
	}
	return e, true
}

func opencodeRow(sessionID any, entry opencodeSlimEntry, rowType string, created any, allowEmpty bool) (UsageRow, bool) {
	role := entry.Role
	if role == "" {
		role = rowType
	}
	if allowEmpty {
		if role != "assistant" && role != "compaction" && role != "user" {
			return UsageRow{}, false
		}
	} else {
		if role != "assistant" && role != "compaction" {
			return UsageRow{}, false
		}
	}
	if strings.TrimSpace(entry.Provider) == "" {
		return UsageRow{}, false
	}
	var in, out, cr, cw int64
	if entry.Role != "user" {
		in, out, cr, cw = entry.Input, entry.Output, entry.CacheRead, entry.CacheWrite
	}
	if in == 0 && out == 0 && cr == 0 && cw == 0 && !allowEmpty {
		return UsageRow{}, false
	}
	ts := created
	if entry.Created != nil {
		ts = entry.Created
	}
	day, ok := LocalDay(ts)
	if !ok {
		return UsageRow{}, false
	}
	cost := 0.0
	if entry.Role != "user" {
		cost = entry.Cost
	}
	return UsageRow{
		Day: day, Session: "opencode:" + Str(sessionID), HasSession: true,
		Provider: entry.Provider, Model: entry.Model,
		InputTokens: in, OutputTokens: out, CacheRead: cr, CacheWrite: cw,
		Prompts: 1, Cost: cost,
	}, true
}

type opencodeV2Msg struct {
	ID          string            `json:"id"`
	SessionID   string            `json:"s"`
	RowType     string            `json:"t,omitempty"`
	TimeCreated any               `json:"tc,omitempty"`
	Entry       opencodeSlimEntry `json:"e"`
}

type opencodeV1Msg struct {
	ID             string            `json:"id"`
	SessionID      string            `json:"s"`
	Entry          opencodeSlimEntry `json:"e"`
	SessionCreated any               `json:"sc,omitempty"`
	OrderCreated   any               `json:"oc,omitempty"`
	TimeUpdated    any               `json:"tu,omitempty"`
	Bytes          int64             `json:"b,omitempty"`
}

type opencodeDBSnapshot struct {
	rowsOnce  sync.Once
	rows      []UsageRow
	complete  bool
	children  map[string]bool
	v2Asked   map[string]bool
	v2Replies map[string]string // reply_id -> typed day ("" if untrusted)
	v2HasDay  map[string]bool
	v2Msgs    []opencodeV2Msg
	v1Firsts  map[[2]string]string // (session, parentID) -> first valid step id
	v1Steps   map[[2]string]string // (session, parentID) -> first any step id
	v1Compact map[[2]string]bool   // (session, parentID) -> compacted
	v1Assist  []opencodeV1Msg
	v1Users   []opencodeV1Msg
}

const (
	opencodeCacheVersion = 4
	// opencodeSlimDataExpr projects only the usage/billing metadata fields from
	// message JSON inside SQLite with strict json_type guards (preventing SQLite
	// from coercing JSON booleans like true into integer 1) so bulky assistant
	// text, tool outputs, and summary file diffs never cross the pipe.
	opencodeSlimDataExpr = "CASE WHEN json_valid(m.data) AND json_type(m.data) = 'object' THEN json_object(" +
		"'role', CASE WHEN json_type(m.data, '$.role') = 'text' THEN json_extract(m.data, '$.role') END, " +
		"'providerID', CASE WHEN json_type(m.data, '$.providerID') = 'text' THEN json_extract(m.data, '$.providerID') END, " +
		"'modelID', CASE WHEN json_type(m.data, '$.modelID') = 'text' THEN json_extract(m.data, '$.modelID') END, " +
		"'model', CASE WHEN json_type(m.data, '$.model') = 'object' THEN json_object(" +
		"'providerID', CASE WHEN json_type(m.data, '$.model.providerID') = 'text' THEN json_extract(m.data, '$.model.providerID') END, " +
		"'id', CASE WHEN json_type(m.data, '$.model.id') = 'text' THEN json_extract(m.data, '$.model.id') END, " +
		"'modelID', CASE WHEN json_type(m.data, '$.model.modelID') = 'text' THEN json_extract(m.data, '$.model.modelID') END) END, " +
		"'tokens', CASE WHEN json_type(m.data, '$.tokens') = 'object' THEN json_object(" +
		"'input', CASE WHEN json_type(m.data, '$.tokens.input') IN ('integer', 'real') THEN json_extract(m.data, '$.tokens.input') END, " +
		"'output', CASE WHEN json_type(m.data, '$.tokens.output') IN ('integer', 'real') THEN json_extract(m.data, '$.tokens.output') END, " +
		"'reasoning', CASE WHEN json_type(m.data, '$.tokens.reasoning') IN ('integer', 'real') THEN json_extract(m.data, '$.tokens.reasoning') END, " +
		"'cache', CASE WHEN json_type(m.data, '$.tokens.cache') = 'object' THEN json_object(" +
		"'read', CASE WHEN json_type(m.data, '$.tokens.cache.read') IN ('integer', 'real') THEN json_extract(m.data, '$.tokens.cache.read') END, " +
		"'write', CASE WHEN json_type(m.data, '$.tokens.cache.write') IN ('integer', 'real') THEN json_extract(m.data, '$.tokens.cache.write') END) END) END, " +
		"'time', CASE WHEN json_type(m.data, '$.time') = 'object' THEN json_object(" +
		// A missing/null date means today, not a malformed date. Keep
		// the latter distinguishable without projecting arbitrary JSON.
		"'created', CASE WHEN json_type(m.data, '$.time.created') NOT IN ('integer','real','text','null') THEN 0 ELSE json_extract(m.data, '$.time.created') END) END, " +
		"'cost', CASE WHEN json_type(m.data, '$.cost') IN ('integer', 'real') THEN json_extract(m.data, '$.cost') END, " +
		"'parentID', CASE WHEN json_type(m.data, '$.parentID') = 'text' THEN json_extract(m.data, '$.parentID') END, " +
		"'summary', CASE WHEN json_type(m.data, '$.summary') = 'true' THEN json('true') END, " +
		"'mode', CASE WHEN json_type(m.data, '$.mode') = 'text' THEN json_extract(m.data, '$.mode') END" +
		") END"
)

type opencodeFileSig struct {
	Exists  bool   `json:"exists"`
	Dev     uint64 `json:"dev,omitempty"`
	Ino     uint64 `json:"ino,omitempty"`
	Size    int64  `json:"size,omitempty"`
	MtimeNs int64  `json:"mtimeNs,omitempty"`
	CtimeNs int64  `json:"ctimeNs,omitempty"`
}

// statOpenCodeWAL treats a 0-byte -wal (which sqlite3 -readonly creates when
// opening an idle WAL database) identically to an absent -wal.
func statOpenCodeWAL(path string) (opencodeFileSig, bool) {
	sig, ok := statOpenCodeFile(path)
	if ok && sig.Exists && sig.Size == 0 {
		return opencodeFileSig{Exists: false}, true
	}
	return sig, ok
}

func statOpenCodeFile(path string) (opencodeFileSig, bool) {
	info, err := os.Stat(path)
	if err != nil {
		if missingPath(path, err) {
			return opencodeFileSig{Exists: false}, true
		}
		return opencodeFileSig{}, false
	}
	if !info.Mode().IsRegular() {
		return opencodeFileSig{}, false
	}
	return fileSignature(info), true
}

func fileSignature(info os.FileInfo) opencodeFileSig {
	sig := opencodeFileSig{
		Exists:  true,
		Size:    info.Size(),
		MtimeNs: info.ModTime().UnixNano(),
	}
	if st, ok := info.Sys().(*syscall.Stat_t); ok {
		sig.Dev = uint64(st.Dev)
		sig.Ino = uint64(st.Ino)
		sig.CtimeNs = st.Ctim.Nano()
	}
	return sig
}

type opencodeRowMeta struct {
	TimeUpdated any   `json:"tu,omitempty"`
	Bytes       int64 `json:"b"`
}

type opencodePairVal struct {
	Session string `json:"s"`
	Parent  string `json:"p"`
	Value   string `json:"v,omitempty"`
}

type opencodeDiskCache struct {
	Version   int                        `json:"version"`
	Zone      []any                      `json:"zone"`
	DB        opencodeFileSig            `json:"db"`
	WAL       opencodeFileSig            `json:"wal"`
	Children  []string                   `json:"children,omitempty"`
	V2Asked   []string                   `json:"v2Asked,omitempty"`
	V2Replies map[string]string          `json:"v2Replies,omitempty"`
	V2HasDay  map[string]bool            `json:"v2HasDay,omitempty"`
	V2Msgs    []opencodeV2Msg            `json:"v2Msgs,omitempty"`
	V1Firsts  []opencodePairVal          `json:"v1Firsts,omitempty"`
	V1Steps   []opencodePairVal          `json:"v1Steps,omitempty"`
	V1Compact []opencodePairVal          `json:"v1Compact,omitempty"`
	V1Assist  []opencodeV1Msg            `json:"v1Assist,omitempty"`
	V1Users   []opencodeV1Msg            `json:"v1Users,omitempty"`
	V1Ignored map[string]opencodeRowMeta `json:"v1Ign,omitempty"`
}

func opencodeCachePath(resolvedDB string) string {
	root, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(root, "opencode-db-"+sha256Hex16(resolvedDB)+".json")
}

func readOpenCodeDiskCacheRaw(cachePath string) *opencodeDiskCache {
	if cachePath == "" {
		return nil
	}
	raw, err := os.ReadFile(cachePath)
	if err != nil {
		return nil
	}
	var c opencodeDiskCache
	if err := json.Unmarshal(raw, &c); err != nil || c.Version != opencodeCacheVersion {
		return nil
	}
	return &c
}

func openCodeSnapFromDiskCache(c *opencodeDiskCache) *opencodeDBSnapshot {
	snap := &opencodeDBSnapshot{
		complete:  true,
		children:  make(map[string]bool, len(c.Children)),
		v2Asked:   make(map[string]bool, len(c.V2Asked)),
		v2Replies: c.V2Replies,
		v2HasDay:  c.V2HasDay,
		v2Msgs:    c.V2Msgs,
		v1Firsts:  make(map[[2]string]string, len(c.V1Firsts)),
		v1Steps:   make(map[[2]string]string, len(c.V1Steps)),
		v1Compact: make(map[[2]string]bool, len(c.V1Compact)),
		v1Assist:  c.V1Assist,
		v1Users:   c.V1Users,
	}
	if snap.v2Replies == nil {
		snap.v2Replies = map[string]string{}
	}
	if snap.v2HasDay == nil {
		snap.v2HasDay = map[string]bool{}
	}
	for _, id := range c.Children {
		snap.children[id] = true
	}
	for _, id := range c.V2Asked {
		snap.v2Asked[id] = true
	}
	for _, p := range c.V1Firsts {
		snap.v1Firsts[[2]string{p.Session, p.Parent}] = p.Value
	}
	for _, p := range c.V1Steps {
		snap.v1Steps[[2]string{p.Session, p.Parent}] = p.Value
	}
	for _, p := range c.V1Compact {
		snap.v1Compact[[2]string{p.Session, p.Parent}] = true
	}
	return snap
}

func saveOpenCodeDiskCache(cachePath string, snap *opencodeDBSnapshot, v1Ignored map[string]opencodeRowMeta, dbSig, walSig opencodeFileSig, zone []any) {
	if cachePath == "" || snap == nil || !snap.complete {
		return
	}
	c := opencodeDiskCache{
		Version:   opencodeCacheVersion,
		Zone:      zone,
		DB:        dbSig,
		WAL:       walSig,
		Children:  make([]string, 0, len(snap.children)),
		V2Asked:   make([]string, 0, len(snap.v2Asked)),
		V2Replies: snap.v2Replies,
		V2HasDay:  snap.v2HasDay,
		V2Msgs:    snap.v2Msgs,
		V1Firsts:  make([]opencodePairVal, 0, len(snap.v1Firsts)),
		V1Steps:   make([]opencodePairVal, 0, len(snap.v1Steps)),
		V1Compact: make([]opencodePairVal, 0, len(snap.v1Compact)),
		V1Assist:  snap.v1Assist,
		V1Users:   snap.v1Users,
		V1Ignored: v1Ignored,
	}
	for id := range snap.children {
		c.Children = append(c.Children, id)
	}
	for id := range snap.v2Asked {
		c.V2Asked = append(c.V2Asked, id)
	}
	for k, v := range snap.v1Firsts {
		c.V1Firsts = append(c.V1Firsts, opencodePairVal{Session: k[0], Parent: k[1], Value: v})
	}
	for k, v := range snap.v1Steps {
		c.V1Steps = append(c.V1Steps, opencodePairVal{Session: k[0], Parent: k[1], Value: v})
	}
	for k := range snap.v1Compact {
		c.V1Compact = append(c.V1Compact, opencodePairVal{Session: k[0], Parent: k[1]})
	}
	raw, err := json.Marshal(c)
	if err != nil {
		return
	}
	WithExclusiveLock(cachePath+".lock", func() {
		_ = writeAtomicFile(cachePath, raw, 0o700, 0o600, false)
	})
}

func loadOpenCodeDB(dbPath string, reread bool) *opencodeDBSnapshot {
	snap := &opencodeDBSnapshot{
		complete:  true,
		children:  map[string]bool{},
		v2Asked:   map[string]bool{},
		v2Replies: map[string]string{},
		v2HasDay:  map[string]bool{},
		v1Firsts:  map[[2]string]string{},
		v1Steps:   map[[2]string]string{},
		v1Compact: map[[2]string]bool{},
	}

	resolved := resolvePath(dbPath)
	cachePath := opencodeCachePath(resolved)
	zone := append(currentZoneKey(), Today())
	dbSig, dbSigOK := statOpenCodeFile(resolved)
	if !dbSigOK || !dbSig.Exists {
		snap.complete = dbSigOK
		return snap
	}
	walSig, walSigOK := statOpenCodeWAL(resolved + "-wal")
	if !walSigOK {
		snap.complete = false
		return snap
	}
	var prevCache *opencodeDiskCache
	if dbSigOK && walSigOK && dbSig.Exists {
		prevCache = readOpenCodeDiskCacheRaw(cachePath)
		if !reread && prevCache != nil && prevCache.DB == dbSig && prevCache.WAL == walSig && matchEqual(prevCache.Zone, zone) {
			return openCodeSnapFromDiskCache(prevCache)
		}
	}
	v1Ignored := map[string]opencodeRowMeta{}
	tables, err := sqliteTables(dbPath)
	if err != nil {
		snap.complete = false
		return snap
	}

	var sessionCols map[string]bool
	if tables["session"] {
		cols, err := sqliteTableColumns(dbPath, "session")
		if err != nil {
			snap.complete = false
			return snap
		}
		sessionCols = cols
		if hasAllColumns(cols, "id", "parent_id") {
			err := sqliteQueryEach(dbPath, "SELECT id FROM session WHERE parent_id IS NOT NULL;", sqliteDefaultTimeout, func(r map[string]any) error {
				snap.children[Str(r["id"])] = true
				return nil
			})
			if err != nil {
				snap.complete = false
				return snap
			}
		}
	}

	// V2 session_message table
	if tables["session_message"] {
		cols, err := sqliteTableColumns(dbPath, "session_message")
		if err != nil {
			snap.complete = false
			return snap
		}
		if hasAllColumns(cols, "id", "session_id", "type", "data") {
			order := ""
			if cols["seq"] {
				order = "seq"
			} else if cols["time_created"] {
				order = "time_created"
			}
			if order != "" {
				uTimeCol := "NULL"
				if cols["time_created"] {
					uTimeCol = "u.time_created"
				}
				q := fmt.Sprintf(
					"SELECT u.session_id, (SELECT a.id FROM session_message a WHERE a.session_id = u.session_id AND a.type = 'assistant'"+
						" AND (a.%s > u.%s OR (a.%s = u.%s AND a.id > u.id)) ORDER BY a.%s, a.id LIMIT 1) AS reply_id,"+
						" CASE WHEN json_valid(u.data) THEN CASE WHEN json_type(u.data, '$.time.created') NOT IN ('integer','real','text','null') THEN 0 ELSE json_extract(u.data, '$.time.created') END END AS created_at,"+
						" %s AS typed_at FROM session_message u WHERE u.type = 'user' ORDER BY u.%s, u.id;",
					order, order, order, order, order, uTimeCol, order,
				)
				rows, err := sqliteQueryJSON(dbPath, q, sqliteDefaultTimeout)
				if err != nil {
					snap.complete = false
					return snap
				}
				for _, r := range rows {
					sid := Str(r["session_id"])
					snap.v2Asked[sid] = true
					if r["reply_id"] != nil {
						rid := Str(r["reply_id"])
						if _, exists := snap.v2HasDay[rid]; !exists {
							ts := r["typed_at"]
							if r["created_at"] != nil {
								ts = r["created_at"]
							}
							day, ok := LocalDay(ts)
							snap.v2Replies[rid] = day
							snap.v2HasDay[rid] = ok
						}
					}
				}
			}

			createdCol := "NULL"
			if cols["time_created"] {
				createdCol = "m.time_created"
			}
			source := "session_message m"
			forkFilter := ""
			if cols["time_created"] && tables["session_v2"] {
				s2cols, err := sqliteTableColumns(dbPath, "session_v2")
				if err != nil {
					snap.complete = false
					return snap
				}
				if hasAllColumns(s2cols, "id", "fork_session_id", "time_created") {
					source += " LEFT JOIN session_v2 s ON s.id = m.session_id"
					forkFilter = " AND (s.fork_session_id IS NULL OR m.time_created >= s.time_created)"
				}
			}
			q := fmt.Sprintf("SELECT m.id, m.session_id, m.type, %s AS time_created, %s AS data FROM %s WHERE m.type IN ('assistant', 'compaction')%s;", createdCol, opencodeSlimDataExpr, source, forkFilter)
			err := sqliteQueryEach(dbPath, q, sqliteDefaultTimeout, func(r map[string]any) error {
				entry, ok := parseOpenCodeSlimJSON(Str(r["data"]))
				if !ok {
					return nil
				}
				snap.v2Msgs = append(snap.v2Msgs, opencodeV2Msg{
					ID:          Str(r["id"]),
					SessionID:   Str(r["session_id"]),
					RowType:     Str(r["type"]),
					TimeCreated: r["time_created"],
					Entry:       entry,
				})
				return nil
			})
			if err != nil {
				snap.complete = false
				return snap
			}
		}
	}

	// V1 message table
	if tables["message"] {
		cols, err := sqliteTableColumns(dbPath, "message")
		if err != nil {
			snap.complete = false
			return snap
		}
		if hasAllColumns(cols, "session_id", "data") {
			rowID := "m.rowid"
			if cols["id"] {
				rowID = "m.id"
			}
			source := "message m"
			sessionCreated := "NULL"
			if tables["session"] && hasAllColumns(sessionCols, "id", "time_created") {
				source += " LEFT JOIN session s ON s.id = m.session_id"
				sessionCreated = "s.time_created"
			}
			orderCol := "NULL"
			if cols["time_created"] {
				orderCol = "m.time_created"
			}
			hasIncCols := cols["id"] && cols["time_updated"]
			updatedCol := "NULL"
			if hasIncCols {
				updatedCol = "m.time_updated"
			}
			processV1Row := func(r map[string]any) {
				id := Str(r["id"])
				sz := Number(r["sz"])
				tu := r["tu"]
				entry, ok := parseOpenCodeSlimJSON(Str(r["data"]))
				if !ok {
					if hasIncCols && id != "" {
						v1Ignored[id] = opencodeRowMeta{TimeUpdated: tu, Bytes: sz}
					}
					return
				}
				msg := opencodeV1Msg{
					ID:             id,
					SessionID:      Str(r["session_id"]),
					Entry:          entry,
					SessionCreated: r["session_created"],
					OrderCreated:   r["msg_created"],
					TimeUpdated:    tu,
					Bytes:          sz,
				}
				if entry.Role == "assistant" {
					snap.v1Assist = append(snap.v1Assist, msg)
				} else if entry.Role == "user" {
					snap.v1Users = append(snap.v1Users, msg)
				} else if hasIncCols && id != "" {
					v1Ignored[id] = opencodeRowMeta{TimeUpdated: tu, Bytes: sz}
				}
			}

			incOK := false
			// Only use incremental sync when not forced (reread == false) and the DB
			// inode matches prevCache. Re-stat DB+WAL afterwards so a concurrent write
			// between the metadata query and delta query falls back to a single-query
			// atomic snapshot rather than mixing two transactions.
			if !reread && hasIncCols && dbSigOK && walSigOK && prevCache != nil && prevCache.DB.Exists && prevCache.DB.Dev == dbSig.Dev && prevCache.DB.Ino == dbSig.Ino {
				prevAssist := make(map[string]opencodeV1Msg, len(prevCache.V1Assist))
				for _, m := range prevCache.V1Assist {
					prevAssist[m.ID] = m
				}
				prevUsers := make(map[string]opencodeV1Msg, len(prevCache.V1Users))
				for _, m := range prevCache.V1Users {
					prevUsers[m.ID] = m
				}
				metaQ := fmt.Sprintf("SELECT m.id, m.session_id, m.time_updated AS tu, octet_length(m.data) AS sz, %s AS session_created, %s AS msg_created FROM %s;", sessionCreated, orderCol, source)
				var changedIDs []string
				hasNullID := false
				metaErr := sqliteQueryEach(dbPath, metaQ, sqliteDefaultTimeout, func(r map[string]any) error {
					id := Str(r["id"])
					if id == "" {
						hasNullID = true
						return nil
					}
					tu := r["tu"]
					sz := Number(r["sz"])
					sid := Str(r["session_id"])
					sc := r["session_created"]
					oc := r["msg_created"]
					if m, ok := prevAssist[id]; ok && m.SessionID == sid && m.Bytes == sz && matchEqual(m.TimeUpdated, tu) && matchEqual(m.SessionCreated, sc) && matchEqual(m.OrderCreated, oc) {
						snap.v1Assist = append(snap.v1Assist, m)
						return nil
					}
					if m, ok := prevUsers[id]; ok && m.SessionID == sid && m.Bytes == sz && matchEqual(m.TimeUpdated, tu) && matchEqual(m.SessionCreated, sc) && matchEqual(m.OrderCreated, oc) {
						snap.v1Users = append(snap.v1Users, m)
						return nil
					}
					if ign, ok := prevCache.V1Ignored[id]; ok && ign.Bytes == sz && matchEqual(ign.TimeUpdated, tu) {
						v1Ignored[id] = ign
						return nil
					}
					changedIDs = append(changedIDs, id)
					return nil
				})
				if metaErr == nil && !hasNullID && len(changedIDs) <= 500 {
					incOK = true
					if len(changedIDs) > 0 {
						quoted := make([]string, len(changedIDs))
						for i, id := range changedIDs {
							quoted[i] = sqlQuote(id)
						}
						deltaQ := fmt.Sprintf("SELECT m.id AS id, m.session_id, %s AS data, %s AS session_created, %s AS msg_created, m.time_updated AS tu, octet_length(m.data) AS sz FROM %s WHERE m.id IN (%s);", opencodeSlimDataExpr, sessionCreated, orderCol, source, strings.Join(quoted, ","))
						if err := sqliteQueryEach(dbPath, deltaQ, sqliteDefaultTimeout, func(r map[string]any) error {
							processV1Row(r)
							return nil
						}); err != nil {
							incOK = false
						}
					}
					if incOK {
						dbCheck, ok1 := statOpenCodeFile(resolved)
						walCheck, ok2 := statOpenCodeWAL(resolved + "-wal")
						if !ok1 || !ok2 || dbCheck != dbSig || walCheck != walSig {
							incOK = false
						}
					}
				}
				if !incOK {
					snap.v1Assist = nil
					snap.v1Users = nil
					v1Ignored = map[string]opencodeRowMeta{}
				}
			}

			if !incOK {
				szCol := "0"
				if hasIncCols {
					szCol = "octet_length(m.data)"
				}
				q := fmt.Sprintf("SELECT %s AS id, m.session_id, %s AS data, %s AS session_created, %s AS msg_created, %s AS tu, %s AS sz FROM %s;", rowID, opencodeSlimDataExpr, sessionCreated, orderCol, updatedCol, szCol, source)
				err := sqliteQueryEach(dbPath, q, sqliteDefaultTimeout, func(r map[string]any) error {
					processV1Row(r)
					return nil
				})
				if err != nil && hasIncCols {
					// Fallback for older SQLite builds without octet_length().
					snap.v1Assist = nil
					snap.v1Users = nil
					v1Ignored = map[string]opencodeRowMeta{}
					qFallback := fmt.Sprintf("SELECT %s AS id, m.session_id, %s AS data, %s AS session_created, %s AS msg_created, NULL AS tu, 0 AS sz FROM %s;", rowID, opencodeSlimDataExpr, sessionCreated, orderCol, source)
					err = sqliteQueryEach(dbPath, qFallback, sqliteDefaultTimeout, func(r map[string]any) error {
						processV1Row(r)
						return nil
					})
				}
				if err != nil {
					snap.complete = false
					return snap
				}
			}

			type firstCand struct {
				sessionID string
				parent    string
				id        string
				created   int64
			}
			var validCands []firstCand
			type stepCand struct {
				sessionID string
				parent    string
				id        string
				timeCrea  int64
				compacted bool
			}
			var allStepCands []stepCand
			for _, msg := range snap.v1Assist {
				entry := msg.Entry
				if entry.ParentID != "" {
					compacted := entry.Summary || entry.Mode == "compaction"
					allStepCands = append(allStepCands, stepCand{
						sessionID: msg.SessionID,
						parent:    entry.ParentID,
						id:        msg.ID,
						timeCrea:  Number(msg.OrderCreated),
						compacted: compacted,
					})
					if !compacted && entry.HasTokens {
						if entry.Input > 0 || entry.Output > 0 || entry.CacheRead > 0 || entry.CacheWrite > 0 {
							spentAt := Number(entry.Created)
							if _, ok := LocalDay(entry.Created); ok {
								if !(spentAt > 0 && spentAt < Number(msg.SessionCreated)) {
									validCands = append(validCands, firstCand{
										sessionID: msg.SessionID,
										parent:    entry.ParentID,
										id:        msg.ID,
										created:   spentAt,
									})
								}
							}
						}
					}
				}
			}

			sort.Slice(validCands, func(i, j int) bool {
				a, b := validCands[i], validCands[j]
				if a.sessionID != b.sessionID {
					return a.sessionID < b.sessionID
				}
				if a.parent != b.parent {
					return a.parent < b.parent
				}
				if a.created != b.created {
					return a.created < b.created
				}
				return a.id < b.id
			})
			for _, c := range validCands {
				k := [2]string{c.sessionID, c.parent}
				if _, exists := snap.v1Firsts[k]; !exists {
					snap.v1Firsts[k] = c.id
				}
			}

			sort.Slice(allStepCands, func(i, j int) bool {
				a, b := allStepCands[i], allStepCands[j]
				if a.timeCrea != b.timeCrea {
					return a.timeCrea < b.timeCrea
				}
				return a.id < b.id
			})
			for _, c := range allStepCands {
				k := [2]string{c.sessionID, c.parent}
				if c.compacted {
					snap.v1Compact[k] = true
				}
				if _, exists := snap.v1Steps[k]; !exists {
					snap.v1Steps[k] = c.id
				}
			}
		}
	}
	if snap.complete && dbSigOK && walSigOK && dbSig.Exists {
		// Re-stat after querying so concurrent writes during the scan do not
		// stamp a stale signature onto disk.
		dbSig2, ok1 := statOpenCodeFile(resolved)
		walSig2, ok2 := statOpenCodeWAL(resolved + "-wal")
		if ok1 && ok2 && dbSig2 == dbSig && walSig2 == walSig {
			saveOpenCodeDiskCache(cachePath, snap, v1Ignored, dbSig, walSig, zone)
		} else {
			snap.complete = false
		}
	}
	return snap
}

func (s *SharedSnapshot) getOpenCodeDB(dbPath string) *opencodeDBSnapshot {
	if s == nil {
		return loadOpenCodeDB(dbPath, false)
	}
	s.opencodeOnce.Do(func() {
		s.withScanSlot(func() {
			s.opencodeSnap = loadOpenCodeDB(dbPath, s.RereadClaude)
		})
	})
	return s.opencodeSnap
}

// ScanOpenCode returns all opencode replies accepted by accept and whether the scan was complete.
func ScanOpenCode(snap *SharedSnapshot, accept AcceptFunc) ([]UsageRow, bool) {
	dbPath := OpenCodeDB()
	db := snap.getOpenCodeDB(dbPath)
	// A migration can change the owner. Resolve both stores together before
	// filtering, so a valid V2 row also supersedes V1 for every other reader.
	db.rowsOnce.Do(func() { db.rows = db.usageRows() })
	var rows []UsageRow
	for _, row := range db.rows {
		if accept(row.Provider, row.Model, nil) {
			rows = append(rows, row)
		}
	}
	return rows, db.complete
}

func (db *opencodeDBSnapshot) usageRows() []UsageRow {
	// An empty V2 answer only books a prompt. It must not supersede spend
	// still recorded by the old store, even under a different provider.
	legacySpent := map[string]bool{}
	if len(db.v2Replies) > 0 {
		for _, m := range db.v1Assist {
			if _, asked := db.v2Replies[m.ID]; !asked {
				continue
			}
			if spent := Number(m.Entry.Created); spent > 0 && spent < Number(m.SessionCreated) {
				continue
			}
			if _, ok := opencodeRow(m.SessionID, m.Entry, "", nil, false); ok {
				legacySpent[m.ID] = true
			}
		}
	}

	type turnKey struct {
		kind string // "", "message", "parent", "asked"
		a    string
		b    string
	}
	type turnOrder struct {
		spentAt int64
		msgID   string
	}
	type rowTurn struct {
		row   UsageRow
		turn  turnKey
		has   bool
		order turnOrder
	}
	var items []rowTurn
	seen := map[string]bool{}

	take := func(msgID, sid string, entry opencodeSlimEntry, rowType string, created, since any, hasTurn, explicitNone bool, turn turnKey, allowEmpty bool, typedDay string, hasTyped bool) {
		spentAt := Number(entry.Created)
		if spentAt > 0 && spentAt < Number(since) {
			return
		}
		row, ok := opencodeRow(sid, entry, rowType, created, allowEmpty)
		if !ok || seen[msgID] {
			return
		}
		if allowEmpty && row.InputTokens == 0 && row.OutputTokens == 0 && row.CacheRead == 0 && row.CacheWrite == 0 {
			if !hasTyped || legacySpent[msgID] {
				return
			}
			row.Day = typedDay
		}
		seen[msgID] = true
		if !hasTurn && !explicitNone {
			if entry.Summary || entry.Mode == "compaction" {
				explicitNone = true
			} else if entry.ParentID != "" {
				k := [2]string{sid, entry.ParentID}
				if first, ok := db.v1Firsts[k]; ok && first != msgID {
					explicitNone = true
				} else {
					turn = turnKey{kind: "parent", a: sid, b: entry.ParentID}
					hasTurn = true
				}
			} else {
				turn = turnKey{kind: "message", a: msgID}
				hasTurn = true
			}
		}
		if db.children[sid] {
			hasTurn = false
		}
		// Tokens stay on the reply day. A typed prompt belongs to its own
		// day, or nowhere if that timestamp was untrustworthy.
		if allowEmpty && hasTurn && typedDay != row.Day {
			if hasTyped {
				prompt := UsageRow{Day: typedDay, Session: row.Session, HasSession: true, Provider: row.Provider, Model: row.Model}
				items = append(items, rowTurn{row: prompt, turn: turn, has: true, order: turnOrder{spentAt: spentAt, msgID: msgID}})
			}
			hasTurn = false
		}
		items = append(items, rowTurn{
			row:   row,
			turn:  turn,
			has:   hasTurn && !explicitNone,
			order: turnOrder{spentAt: spentAt, msgID: msgID},
		})
	}

	// V2 messages
	for _, m := range db.v2Msgs {
		_, hasReply := db.v2HasDay[m.ID]
		typedDay := db.v2Replies[m.ID]
		isCompaction := m.RowType == "compaction"
		explicitNone := isCompaction || (db.v2Asked[m.SessionID] && !hasReply)
		var turn turnKey
		hasTurn := false
		if !explicitNone {
			turn = turnKey{kind: "message", a: m.ID}
			hasTurn = true
		}
		allowEmpty := hasTurn && db.v2Asked[m.SessionID]
		take(m.ID, m.SessionID, m.Entry, m.RowType, m.TimeCreated, nil, hasTurn, explicitNone, turn, allowEmpty, typedDay, hasReply && typedDay != "")
	}

	// V1 assistant steps
	for _, m := range db.v1Assist {
		take(m.ID, m.SessionID, m.Entry, "", nil, m.SessionCreated, false, false, turnKey{}, false, "", false)
	}

	// V1 unanswered user prompts
	for _, m := range db.v1Users {
		if db.children[m.SessionID] {
			continue
		}
		k := [2]string{m.SessionID, m.ID}
		if _, answered := db.v1Firsts[k]; answered {
			continue
		}
		typedAt := Number(m.Entry.Created)
		if typedAt > 0 && typedAt < Number(m.SessionCreated) {
			continue
		}
		stepID, hasStep := db.v1Steps[k]
		if !hasStep || db.v1Compact[k] || seen[stepID] {
			continue
		}
		row, ok := opencodeRow(m.SessionID, m.Entry, "user", nil, true)
		if !ok {
			continue
		}
		seen[stepID] = true
		items = append(items, rowTurn{
			row:   row,
			turn:  turnKey{kind: "asked", a: m.SessionID, b: m.ID},
			has:   true,
			order: turnOrder{spentAt: 0, msgID: m.ID},
		})
	}

	firstByTurn := map[turnKey]int{}
	for idx, it := range items {
		if !it.has {
			continue
		}
		prev, exists := firstByTurn[it.turn]
		if !exists || it.order.spentAt < items[prev].order.spentAt || (it.order.spentAt == items[prev].order.spentAt && it.order.msgID < items[prev].order.msgID) {
			firstByTurn[it.turn] = idx
		}
	}
	rows := make([]UsageRow, len(items))
	for idx, it := range items {
		r := it.row
		if it.has && firstByTurn[it.turn] == idx {
			r.Prompts = 1
		} else {
			r.Prompts = 0
		}
		rows[idx] = r
	}
	return rows
}
