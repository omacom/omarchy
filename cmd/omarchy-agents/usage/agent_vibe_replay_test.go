package usage

import (
	"bytes"
	"encoding/json"
	"fmt"
	"math"
	"math/rand"
	"os"
	"path/filepath"
	"reflect"
	"testing"
)

// vibeApplyProjectionOpOracle is the exact O(N) per-op reference implementation
// used to verify 100% behavioral equivalence with vibeProjectionState.
func vibeApplyProjectionOpOracle(op map[string]any, entries []map[string]any, envelope map[string]any) ([]map[string]any, map[string]any) {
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

func vibeReplayJournalOracle(data []byte, entries []map[string]any, envelope, metadata map[string]any) (map[string]any, []map[string]any, map[string]any) {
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
				entries, envelope = vibeApplyProjectionOpOracle(op, entries, envelope)
			}
			if kind == "session_relocated" {
				if md, ok := payload["metadata"].(map[string]any); ok {
					metadata = md
				}
			}
		}
	}
	return envelope, entries, metadata
}

func cloneEntries(in []map[string]any) []map[string]any {
	if in == nil {
		return nil
	}
	out := make([]map[string]any, len(in))
	copy(out, in)
	return out
}

func TestVibeProjectionStateEdgeCases(t *testing.T) {
	nan := math.NaN()
	negZero := math.Copysign(0, -1)

	initial := []map[string]any{
		{"id": "a", "v": 1},
		{"id": "b", "v": 2},
		{"id": "a", "v": 3}, // duplicate initial id
		{"id": float64(0), "v": 4},
		{"id": true, "v": 5},
		{"id": nil, "v": 6},
		{"id": []any{"k", float64(1)}, "v": 7},
		{"id": map[string]any{"k": "m"}, "v": 8},
		{"id": nan, "v": 9},
	}

	ops := []map[string]any{
		// Replace missing id is a no-op (must NOT append).
		{"op": "replace_entry", "id": "missing", "entry": map[string]any{"id": "missing", "v": 99}},
		// Replace duplicate "a": only first match is replaced; changing its id exposes the second "a".
		{"op": "replace_entry", "id": "a", "entry": map[string]any{"id": "b", "v": 10}},
		// Now "b" has index 0 (new) and index 1 (original); replacing "b" must hit index 0!
		{"op": "replace_entry", "id": "b", "entry": map[string]any{"id": "b", "v": 11}},
		// Replacing "a" now hits index 2 (the formerly second "a")!
		{"op": "replace_entry", "id": "a", "entry": map[string]any{"id": "a", "v": 12}},
		// Remove "b" removes ALL matching entries (both index 0 and index 1).
		{"op": "remove_entry", "id": "b"},
		// Replace removed "b" must be a no-op.
		{"op": "replace_entry", "id": "b", "entry": map[string]any{"id": "b", "v": 13}},
		// Append "b" after removal must append at the END, not at a tombstoned slot.
		{"op": "append_entry", "entry": map[string]any{"id": "b", "v": 14}},
		// Replace "b" now updates the newly appended slot at the end.
		{"op": "replace_entry", "id": "b", "entry": map[string]any{"id": "b", "v": 15}},
		// -0.0 equals +0.0 under reflect.DeepEqual.
		{"op": "replace_entry", "id": negZero, "entry": map[string]any{"id": float64(0), "v": 16}},
		// NaN never matches NaN under reflect.DeepEqual.
		{"op": "replace_entry", "id": nan, "entry": map[string]any{"id": "should-not-replace", "v": 17}},
		{"op": "remove_entry", "id": nan},
		// Replace scalar nil with non-scalar slice id.
		{"op": "replace_entry", "id": nil, "entry": map[string]any{"id": []any{"k", float64(1)}, "v": 18}},
		// Replace non-scalar slice id hits the earlier slot (former nil slot) and converts it back to scalar.
		{"op": "replace_entry", "id": []any{"k", float64(1)}, "entry": map[string]any{"id": "promoted", "v": 19}},
		// Remove map id.
		{"op": "remove_entry", "id": map[string]any{"k": "m"}},
		// Remove remaining slice id.
		{"op": "remove_entry", "id": []any{"k", float64(1)}},
		// Set envelope.
		{"op": "set_envelope", "state": map[string]any{"rev": float64(2)}},
	}

	oracleEntries := cloneEntries(initial)
	oracleEnv := map[string]any{"rev": float64(1)}
	for _, op := range ops {
		oracleEntries, oracleEnv = vibeApplyProjectionOpOracle(op, oracleEntries, oracleEnv)
	}

	state := vibeProjectionState{entries: cloneEntries(initial), envelope: map[string]any{"rev": float64(1)}}
	for _, op := range ops {
		state.applyOp(op)
	}
	gotEntries := state.compactEntries()
	gotEnv := state.envelope

	if !reflect.DeepEqual(gotEnv, oracleEnv) {
		t.Fatalf("envelope mismatch:\ngot:  %#v\nwant: %#v", gotEnv, oracleEnv)
	}
	if len(gotEntries) != len(oracleEntries) {
		t.Fatalf("entries length mismatch: got %d, want %d\ngot:  %#v\nwant: %#v", len(gotEntries), len(oracleEntries), gotEntries, oracleEntries)
	}
	for i := range gotEntries {
		// Compare entry maps while tolerating NaN == NaN in the surviving NaN-id entry.
		gotID, wantID := gotEntries[i]["id"], oracleEntries[i]["id"]
		gf, gok := gotID.(float64)
		wf, wok := wantID.(float64)
		if gok && wok && math.IsNaN(gf) && math.IsNaN(wf) {
			if gotEntries[i]["v"] != oracleEntries[i]["v"] {
				t.Fatalf("entry[%d] value mismatch: got %v, want %v", i, gotEntries[i]["v"], oracleEntries[i]["v"])
			}
			continue
		}
		if !reflect.DeepEqual(gotEntries[i], oracleEntries[i]) {
			t.Fatalf("entry[%d] mismatch:\ngot:  %#v\nwant: %#v", i, gotEntries[i], oracleEntries[i])
		}
	}
}

func TestVibeJournalReplayEquivalenceRandomized(t *testing.T) {
	rng := rand.New(rand.NewSource(42))
	idPool := []any{
		"id-0", "id-1", "id-2", "id-3", "id-4", "id-5", "id-6", "id-7",
		float64(0), float64(1), float64(2),
		true, false, nil,
		[]any{"s", float64(1)},
		[]any{"s", float64(2)},
		map[string]any{"m": "a"},
		map[string]any{"m": "b"},
	}
	pickID := func() any {
		return idPool[rng.Intn(len(idPool))]
	}
	makeEntry := func(id any, seq int) map[string]any {
		return map[string]any{
			"id":     id,
			"type":   "message",
			"role":   "user",
			"source": "turn_start",
			"seq":    float64(seq),
		}
	}

	for trial := 0; trial < 40; trial++ {
		initN := rng.Intn(30)
		initEntries := make([]map[string]any, initN)
		for i := 0; i < initN; i++ {
			initEntries[i] = makeEntry(pickID(), i)
		}

		var buf bytes.Buffer
		seq := initN
		records := 10 + rng.Intn(50)
		for r := 0; r < records; r++ {
			var rec map[string]any
			roll := rng.Intn(100)
			switch {
			case roll < 10:
				snapN := rng.Intn(15)
				snapEntries := make([]any, snapN)
				for i := 0; i < snapN; i++ {
					seq++
					snapEntries[i] = makeEntry(pickID(), seq)
				}
				rec = map[string]any{
					"type": "projection_advanced",
					"payload": map[string]any{
						"snapshot": map[string]any{
							"rev":     float64(r),
							"history": map[string]any{"entries": snapEntries},
						},
					},
				}
			default:
				kind := "projection_delta"
				if roll >= 85 {
					kind = "session_relocated"
				}
				numOps := 1 + rng.Intn(8)
				delta := make([]any, 0, numOps)
				for o := 0; o < numOps; o++ {
					seq++
					switch rng.Intn(10) {
					case 0, 1:
						delta = append(delta, map[string]any{
							"op":    "append_entry",
							"entry": makeEntry(pickID(), seq),
						})
					case 2, 3, 4:
						targetID := pickID()
						newID := targetID
						if rng.Intn(3) == 0 {
							newID = pickID()
						}
						delta = append(delta, map[string]any{
							"op":    "replace_entry",
							"id":    targetID,
							"entry": makeEntry(newID, seq),
						})
					case 5, 6, 7:
						delta = append(delta, map[string]any{
							"op": "remove_entry",
							"id": pickID(),
						})
					case 8:
						subN := rng.Intn(10)
						sub := make([]any, subN)
						for i := 0; i < subN; i++ {
							seq++
							sub[i] = makeEntry(pickID(), seq)
						}
						delta = append(delta, map[string]any{
							"op":      "set_history_entries",
							"entries": sub,
						})
					case 9:
						delta = append(delta, map[string]any{
							"op":    "set_envelope",
							"state": map[string]any{"rev": float64(seq)},
						})
					}
				}
				payload := map[string]any{"delta": delta}
				if kind == "session_relocated" {
					payload["metadata"] = map[string]any{"active_model": fmt.Sprintf("model-%d", r)}
				}
				rec = map[string]any{"type": kind, "payload": payload}
			}
			line, err := json.Marshal(rec)
			if err != nil {
				t.Fatalf("marshal record: %v", err)
			}
			buf.Write(line)
			buf.WriteByte('\n')
		}

		journalBytes := buf.Bytes()
		initEnv := map[string]any{"rev": float64(-1)}
		initMeta := map[string]any{"active_model": "init"}

		wantEnv, wantEntries, wantMeta := vibeReplayJournalOracle(journalBytes, cloneEntries(initEntries), initEnv, initMeta)
		gotEnv, gotEntries, gotMeta := vibeReplayJournal(journalBytes, cloneEntries(initEntries), initEnv, initMeta)

		if !reflect.DeepEqual(gotEnv, wantEnv) {
			t.Fatalf("trial %d envelope mismatch:\ngot:  %#v\nwant: %#v", trial, gotEnv, wantEnv)
		}
		if !reflect.DeepEqual(gotEntries, wantEntries) {
			t.Fatalf("trial %d entries mismatch:\ngot:  %#v\nwant: %#v", trial, gotEntries, wantEntries)
		}
		if !reflect.DeepEqual(gotMeta, wantMeta) {
			t.Fatalf("trial %d metadata mismatch:\ngot:  %#v\nwant: %#v", trial, gotMeta, wantMeta)
		}
	}
}

func TestVibeUnifiedStateJournalReplayEndToEnd(t *testing.T) {
	sessDir := t.TempDir()
	genDir := filepath.Join(sessDir, "generations", "gen-001")
	journalDir := filepath.Join(sessDir, "journal")
	if err := os.MkdirAll(genDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(journalDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := WriteJSON(filepath.Join(sessDir, "CURRENT"), map[string]any{"generation": "gen-001"}); err != nil {
		t.Fatal(err)
	}
	if err := WriteJSON(filepath.Join(genDir, "manifest.json"), map[string]any{
		"runtime_state":            map[string]any{"path": "runtime-state.json"},
		"projection_state":         map[string]any{"path": "projection-state.json"},
		"recovery_journal_segment": map[string]any{"path": "journal/0000000000000001.jsonl"},
	}); err != nil {
		t.Fatal(err)
	}
	if err := WriteJSON(filepath.Join(genDir, "runtime-state.json"), map[string]any{
		"session_metadata": map[string]any{"active_model": "mistral-medium-3.5"},
	}); err != nil {
		t.Fatal(err)
	}
	if err := WriteJSON(filepath.Join(genDir, "projection-state.json"), map[string]any{
		"snapshot": map[string]any{
			"history": map[string]any{
				"entries": []any{
					map[string]any{"id": "e1", "type": "message", "role": "user", "source": "turn_start"},
					map[string]any{"id": "e2", "type": "message", "role": "assistant", "source": "turn_end"},
					map[string]any{"id": "e3", "type": "message", "role": "user", "source": "turn_start"},
				},
			},
		},
	}); err != nil {
		t.Fatal(err)
	}

	var jBuf bytes.Buffer
	records := []map[string]any{
		{
			"type": "projection_delta",
			"payload": map[string]any{
				"delta": []any{
					map[string]any{"op": "remove_entry", "id": "e1"},
					map[string]any{"op": "append_entry", "entry": map[string]any{"id": "e1", "type": "message", "role": "user", "source": "turn_steer"}},
					map[string]any{"op": "replace_entry", "id": "e2", "entry": map[string]any{"id": "e2", "type": "message", "role": "assistant", "source": "updated"}},
				},
			},
		},
		{
			"type": "session_relocated",
			"payload": map[string]any{
				"metadata": map[string]any{"active_model": "devstral-2"},
				"delta": []any{
					map[string]any{"op": "replace_entry", "id": "e3", "entry": map[string]any{"id": "e3", "type": "message", "role": "user", "source": "turn_steer"}},
				},
			},
		},
	}
	for _, rec := range records {
		b, err := json.Marshal(rec)
		if err != nil {
			t.Fatal(err)
		}
		jBuf.Write(b)
		jBuf.WriteByte('\n')
	}
	if err := os.WriteFile(filepath.Join(journalDir, "0000000000000001.jsonl"), jBuf.Bytes(), 0o644); err != nil {
		t.Fatal(err)
	}

	_, entries, metadata, err := vibeUnifiedState(sessDir)
	if err != nil {
		t.Fatalf("vibeUnifiedState failed: %v", err)
	}
	if metadata["active_model"] != "devstral-2" {
		t.Fatalf("expected relocated active_model=devstral-2, got %v", metadata["active_model"])
	}
	wantIDs := []string{"e2", "e3", "e1"}
	if len(entries) != len(wantIDs) {
		t.Fatalf("expected %d entries, got %d: %#v", len(wantIDs), len(entries), entries)
	}
	for i, wantID := range wantIDs {
		if entries[i]["id"] != wantID {
			t.Fatalf("entry[%d] id = %v, want %s (entries=%#v)", i, entries[i]["id"], wantID, entries)
		}
	}
	if entries[0]["source"] != "updated" || entries[1]["source"] != "turn_steer" || entries[2]["source"] != "turn_steer" {
		t.Fatalf("unexpected entry sources: %#v", entries)
	}
}

func buildVibeReplayBenchmarkFixture(b *testing.B, nEntries, nOps int) ([]map[string]any, []map[string]any) {
	b.Helper()
	initial := make([]map[string]any, nEntries)
	for i := 0; i < nEntries; i++ {
		initial[i] = map[string]any{
			"id":     fmt.Sprintf("entry-%06d", i),
			"type":   "message",
			"role":   "user",
			"source": "turn_start",
			"seq":    float64(i),
		}
	}
	ops := make([]map[string]any, 0, nOps)
	for i := 0; i < nOps; i++ {
		target := fmt.Sprintf("entry-%06d", (i*17+nEntries/2)%nEntries)
		switch i % 4 {
		case 0, 1:
			ops = append(ops, map[string]any{
				"op": "replace_entry",
				"id": target,
				"entry": map[string]any{
					"id":     target,
					"type":   "message",
					"role":   "user",
					"source": "turn_steer",
					"seq":    float64(nEntries + i),
				},
			})
		case 2:
			ops = append(ops, map[string]any{
				"op": "remove_entry",
				"id": target,
			})
		case 3:
			readdID := fmt.Sprintf("entry-%06d", ((i-1)*17+nEntries/2)%nEntries)
			ops = append(ops, map[string]any{
				"op": "append_entry",
				"entry": map[string]any{
					"id":     readdID,
					"type":   "message",
					"role":   "user",
					"source": "turn_start",
					"seq":    float64(nEntries + i),
				},
			})
		}
	}
	return initial, ops
}

func BenchmarkVibeJournalReplay(b *testing.B) {
	const (
		nEntries = 2000
		nOps     = 2000
	)
	initial, ops := buildVibeReplayBenchmarkFixture(b, nEntries, nOps)

	b.Run("Indexed", func(b *testing.B) {
		b.ReportAllocs()
		for i := 0; i < b.N; i++ {
			state := vibeProjectionState{entries: cloneEntries(initial)}
			for _, op := range ops {
				state.applyOp(op)
			}
			got := state.compactEntries()
			if len(got) == 0 {
				b.Fatal("unexpected empty entries")
			}
		}
	})

	b.Run("BaselineOracle", func(b *testing.B) {
		b.ReportAllocs()
		for i := 0; i < b.N; i++ {
			entries := cloneEntries(initial)
			var env map[string]any
			for _, op := range ops {
				entries, env = vibeApplyProjectionOpOracle(op, entries, env)
			}
			if len(entries) == 0 {
				b.Fatal("unexpected empty entries")
			}
		}
	})
}
