package usage

import (
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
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
	if !fileExists(normal) && fileExists(legacy) {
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
	db := OpenCodeDB()
	if !fileExists(db) {
		return ""
	}
	q := fmt.Sprintf("SELECT value FROM credential WHERE integration_id = %s AND active = 1 ORDER BY time_updated DESC LIMIT 1;", sqlQuote(integration))
	rows, err := sqliteQueryJSON(db, q, sqliteDefaultTimeout)
	if err != nil || len(rows) == 0 {
		return ""
	}
	var val map[string]any
	if err := json.Unmarshal([]byte(Str(rows[0]["value"])), &val); err != nil {
		return ""
	}
	if val["type"] != "key" {
		return ""
	}
	return strings.TrimSpace(Str(val["key"]))
}

func opencodeTokens(value any) (int64, int64, int64, int64) {
	tokens := Obj(value)
	cache := Obj(tokens["cache"])
	return TokenCount(tokens["input"]),
		TokenCount(tokens["output"]) + TokenCount(tokens["reasoning"]),
		TokenCount(cache["read"]),
		TokenCount(cache["write"])
}

func opencodeRow(sessionID any, entry map[string]any, rowType string, created any, accept AcceptFunc, allowEmpty bool) (UsageRow, bool) {
	role := Str(entry["role"])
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
	nested := Obj(entry["model"])
	provider := Str(entry["providerID"])
	if provider == "" {
		provider = Str(nested["providerID"])
	}
	model := Str(entry["modelID"])
	if model == "" {
		model = Str(nested["id"])
	}
	if model == "" {
		model = Str(nested["modelID"])
	}
	if !accept(provider, model, entry) {
		return UsageRow{}, false
	}
	var in, out, cr, cw int64
	if entry["role"] != "user" {
		in, out, cr, cw = opencodeTokens(entry["tokens"])
	}
	if in == 0 && out == 0 && cr == 0 && cw == 0 && !allowEmpty {
		return UsageRow{}, false
	}
	createdAt := Obj(entry["time"])["created"]
	ts := created
	if createdAt != nil {
		ts = createdAt
	}
	day, ok := LocalDay(ts)
	if !ok {
		return UsageRow{}, false
	}
	cost := 0.0
	if entry["role"] != "user" {
		cost = Dollars(entry["cost"])
	}
	return UsageRow{
		Day: day, Session: "opencode:" + Str(sessionID), HasSession: true,
		Provider: provider, Model: model,
		InputTokens: in, OutputTokens: out, CacheRead: cr, CacheWrite: cw,
		Prompts: 1, Cost: cost,
	}, true
}

type opencodeV2Msg struct {
	id          string
	sessionID   string
	rowType     string
	timeCreated any
	entry       map[string]any
}

type opencodeV1Msg struct {
	id             string
	sessionID      string
	entry          map[string]any
	sessionCreated any
	orderCreated   any
}

type opencodeDBSnapshot struct {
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

func loadOpenCodeDB(dbPath string) *opencodeDBSnapshot {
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
	if !fileExists(dbPath) {
		return snap
	}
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
						" CASE WHEN json_valid(u.data) THEN json_extract(u.data, '$.time.created') END AS created_at,"+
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
			q := fmt.Sprintf("SELECT m.id, m.session_id, m.type, %s AS time_created, m.data FROM %s WHERE m.type IN ('assistant', 'compaction')%s;", createdCol, source, forkFilter)
			err := sqliteQueryEach(dbPath, q, sqliteDefaultTimeout, func(r map[string]any) error {
				raw := Str(r["data"])
				var entry map[string]any
				if json.Unmarshal([]byte(raw), &entry) != nil || entry == nil {
					return nil
				}
				snap.v2Msgs = append(snap.v2Msgs, opencodeV2Msg{
					id:          Str(r["id"]),
					sessionID:   Str(r["session_id"]),
					rowType:     Str(r["type"]),
					timeCreated: r["time_created"],
					entry:       entry,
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
			q := fmt.Sprintf("SELECT %s AS id, m.session_id, m.data, %s AS session_created, %s AS msg_created FROM %s;", rowID, sessionCreated, orderCol, source)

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

			err := sqliteQueryEach(dbPath, q, sqliteDefaultTimeout, func(r map[string]any) error {
				raw := Str(r["data"])
				var entry map[string]any
				if json.Unmarshal([]byte(raw), &entry) != nil || entry == nil {
					return nil
				}
				role := Str(entry["role"])
				msg := opencodeV1Msg{
					id:             Str(r["id"]),
					sessionID:      Str(r["session_id"]),
					entry:          entry,
					sessionCreated: r["session_created"],
					orderCreated:   r["msg_created"],
				}
				if role == "assistant" {
					snap.v1Assist = append(snap.v1Assist, msg)
					if parent, ok := entry["parentID"].(string); ok && parent != "" {
						compacted := entry["summary"] == true || Str(entry["mode"]) == "compaction"
						allStepCands = append(allStepCands, stepCand{
							sessionID: msg.sessionID,
							parent:    parent,
							id:        msg.id,
							timeCrea:  Number(msg.orderCreated),
							compacted: compacted,
						})
						if !compacted {
							if _, hasTokens := entry["tokens"].(map[string]any); hasTokens {
								in, out, cr, cw := opencodeTokens(entry["tokens"])
								created := Obj(entry["time"])["created"]
								spentAt := Number(created)
								if in > 0 || out > 0 || cr > 0 || cw > 0 {
									if _, ok := LocalDay(created); ok {
										if !(spentAt > 0 && spentAt < Number(msg.sessionCreated)) {
											validCands = append(validCands, firstCand{
												sessionID: msg.sessionID,
												parent:    parent,
												id:        msg.id,
												created:   spentAt,
											})
										}
									}
								}
							}
						}
					}
				} else if role == "user" {
					snap.v1Users = append(snap.v1Users, msg)
				}
				return nil
			})
			if err != nil {
				snap.complete = false
				return snap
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
	return snap
}

func (s *SharedSnapshot) getOpenCodeDB(dbPath string) *opencodeDBSnapshot {
	if s == nil {
		return loadOpenCodeDB(dbPath)
	}
	s.opencodeOnce.Do(func() {
		s.withScanSlot(func() {
			s.opencodeSnap = loadOpenCodeDB(dbPath)
		})
	})
	return s.opencodeSnap
}

// ScanOpenCode returns all opencode replies accepted by accept and whether the scan was complete.
func ScanOpenCode(snap *SharedSnapshot, accept AcceptFunc) ([]UsageRow, bool) {
	dbPath := OpenCodeDB()
	if !fileExists(dbPath) {
		return nil, true
	}
	db := snap.getOpenCodeDB(dbPath)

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

	take := func(msgID, sid string, entry map[string]any, rowType string, created, since any, hasTurn, explicitNone bool, turn turnKey, allowEmpty bool, typedDay string, hasTyped bool) {
		spentAt := Number(Obj(entry["time"])["created"])
		if spentAt > 0 && spentAt < Number(since) {
			return
		}
		row, ok := opencodeRow(sid, entry, rowType, created, accept, allowEmpty)
		if !ok || seen[msgID] {
			return
		}
		seen[msgID] = true
		if allowEmpty && row.InputTokens == 0 && row.OutputTokens == 0 && row.CacheRead == 0 && row.CacheWrite == 0 {
			if !hasTyped {
				return
			}
			row.Day = typedDay
		}
		if !hasTurn && !explicitNone {
			parent, _ := entry["parentID"].(string)
			if entry["summary"] == true || Str(entry["mode"]) == "compaction" {
				explicitNone = true
			} else if parent != "" {
				k := [2]string{sid, parent}
				if first, ok := db.v1Firsts[k]; ok && first != msgID {
					explicitNone = true
				} else {
					turn = turnKey{kind: "parent", a: sid, b: parent}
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
		items = append(items, rowTurn{
			row:   row,
			turn:  turn,
			has:   hasTurn && !explicitNone,
			order: turnOrder{spentAt: spentAt, msgID: msgID},
		})
	}

	// V2 messages
	for _, m := range db.v2Msgs {
		_, hasReply := db.v2HasDay[m.id]
		typedDay := db.v2Replies[m.id]
		isCompaction := m.rowType == "compaction"
		explicitNone := isCompaction || (db.v2Asked[m.sessionID] && !hasReply)
		var turn turnKey
		hasTurn := false
		if !explicitNone {
			turn = turnKey{kind: "message", a: m.id}
			hasTurn = true
		}
		allowEmpty := hasTurn && db.v2Asked[m.sessionID]
		take(m.id, m.sessionID, m.entry, m.rowType, m.timeCreated, nil, hasTurn, explicitNone, turn, allowEmpty, typedDay, hasReply && typedDay != "")
	}

	// V1 assistant steps
	for _, m := range db.v1Assist {
		take(m.id, m.sessionID, m.entry, "", nil, m.sessionCreated, false, false, turnKey{}, false, "", false)
	}

	// V1 unanswered user prompts
	for _, m := range db.v1Users {
		if db.children[m.sessionID] {
			continue
		}
		k := [2]string{m.sessionID, m.id}
		if _, answered := db.v1Firsts[k]; answered {
			continue
		}
		typedAt := Number(Obj(m.entry["time"])["created"])
		if typedAt > 0 && typedAt < Number(m.sessionCreated) {
			continue
		}
		stepID, hasStep := db.v1Steps[k]
		if !hasStep || db.v1Compact[k] || seen[stepID] {
			continue
		}
		row, ok := opencodeRow(m.sessionID, m.entry, "user", nil, accept, true)
		if !ok {
			continue
		}
		seen[stepID] = true
		items = append(items, rowTurn{
			row:   row,
			turn:  turnKey{kind: "asked", a: m.sessionID, b: m.id},
			has:   true,
			order: turnOrder{spentAt: 0, msgID: m.id},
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
	return rows, db.complete
}
