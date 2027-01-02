package usage

import (
	"bytes"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
	"time"
)

func writeMcodeSessionFile(t *testing.T, path string, lines []map[string]any) {
	t.Helper()
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		t.Fatal(err)
	}
	var buf bytes.Buffer
	for _, l := range lines {
		b, err := json.Marshal(l)
		if err != nil {
			t.Fatal(err)
		}
		buf.Write(b)
		buf.WriteByte('\n')
	}
	if err := os.WriteFile(path, buf.Bytes(), 0o600); err != nil {
		t.Fatal(err)
	}
}

func sumMcodeRows(rows []UsageRow) (in, out, cr, cw, prompts int64) {
	for _, r := range rows {
		in += r.InputTokens
		out += r.OutputTokens
		cr += r.CacheRead
		cw += r.CacheWrite
		prompts += r.Prompts
	}
	return
}

func TestMcodeDiskIndexWarmHitAndInvalidation(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("DSH_HOME", "")

	sessRoot := filepath.Join(home, ".minimax", "v2", "sessions")
	s1Path := filepath.Join(sessRoot, "s1", "messages.jsonl")
	s2Path := filepath.Join(sessRoot, "s2", "messages.jsonl")

	// Configure a custom_provider route to verify route resolution works on warm cache hits.
	cfgPath := filepath.Join(home, ".minimax", "config.yaml")
	if err := os.MkdirAll(filepath.Dir(cfgPath), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(cfgPath, []byte("custom_provider:\n  local_ollama:\n    options:\n      baseURL: http://127.0.0.1:11434/v1\n"), 0o600); err != nil {
		t.Fatal(err)
	}

	ts1 := "2026-12-20T10:00:00Z"
	ts2 := "2026-12-21T11:00:00Z"
	writeMcodeSessionFile(t, s1Path, []map[string]any{
		{"timestamp": ts1, "message": map[string]any{"role": "user", "timestamp": ts1}},
		{"timestamp": ts1, "message": map[string]any{
			"role": "assistant", "timestamp": ts1, "provider": "minimax", "model": "MiniMax-M2.5",
			"usage": map[string]any{"input": 100, "output": 40, "cacheRead": 20, "cacheWrite": 5},
		}},
		// Trailing unanswered prompt should inherit last assistant route.
		{"timestamp": ts1, "message": map[string]any{"role": "user", "timestamp": ts1}},
	})
	writeMcodeSessionFile(t, s2Path, []map[string]any{
		{"timestamp": ts2, "message": map[string]any{"role": "user", "timestamp": ts2}},
		{"timestamp": ts2, "message": map[string]any{
			"role": "assistant", "timestamp": ts2, "provider": "custom_provider:local_ollama", "model": "qwen3:cloud",
			"usage": map[string]any{"input": 300, "output": 70},
		}},
	})

	// 1. Cold scan saves disk index.
	snap1 := loadMcodeSnapshot()
	if !snap1.complete {
		t.Fatal("cold mcode snapshot incomplete")
	}
	in, out, cr, cw, prompts := sumMcodeRows(snap1.byOwner["minimax"])
	if in != 100 || out != 40 || cr != 20 || cw != 5 || prompts != 2 {
		t.Fatalf("cold minimax got (%d,%d,%d,%d,%d), want (100,40,20,5,2)", in, out, cr, cw, prompts)
	}
	oIn, oOut, _, _, oPrompts := sumMcodeRows(snap1.byOwner["ollama"])
	if oIn != 300 || oOut != 70 || oPrompts != 1 {
		t.Fatalf("cold ollama got (%d,%d,%d), want (300,70,1)", oIn, oOut, oPrompts)
	}

	idxPath := diskIndexPath("mcode-index", resolvePath(sessRoot))
	if !fileExists(idxPath) {
		t.Fatalf("expected mcode disk index at %s", idxPath)
	}

	// 2. Warm cache hit must succeed without opening messages.jsonl (chmod 000 still allows os.Stat).
	if os.Geteuid() != 0 {
		if err := os.Chmod(s1Path, 0o000); err != nil {
			t.Fatal(err)
		}
		snapWarm := loadMcodeSnapshot()
		_ = os.Chmod(s1Path, 0o600)
		if !snapWarm.complete {
			t.Fatal("warm mcode cache hit should not open unchanged messages.jsonl")
		}
		if !reflect.DeepEqual(snapWarm.byOwner, snap1.byOwner) {
			t.Fatalf("warm cache rows differ from cold scan:\nwarm=%+v\ncold=%+v", snapWarm.byOwner, snap1.byOwner)
		}
	}

	// 3. Updating config.yaml reroutes cached custom_provider rows without re-reading messages.jsonl.
	if err := os.WriteFile(cfgPath, []byte("custom_provider:\n  local_ollama:\n    options:\n      baseURL: https://api.z.ai/v1\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	snapRerouted := loadMcodeSnapshot()
	if !snapRerouted.complete {
		t.Fatal("rerouted mcode snapshot incomplete")
	}
	if len(snapRerouted.byOwner["ollama"]) != 0 {
		t.Fatalf("expected 0 ollama rows after reroute, got %+v", snapRerouted.byOwner["ollama"])
	}
	zIn, zOut, _, _, zPrompts := sumMcodeRows(snapRerouted.byOwner["zai"])
	if zIn != 300 || zOut != 70 || zPrompts != 1 {
		t.Fatalf("rerouted zai got (%d,%d,%d), want (300,70,1)", zIn, zOut, zPrompts)
	}

	// 4. File append invalidates cache and picks up new tokens.
	f, err := os.OpenFile(s1Path, os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		t.Fatal(err)
	}
	appendLine, _ := json.Marshal(map[string]any{
		"timestamp": ts1,
		"message": map[string]any{
			"role": "assistant", "timestamp": ts1, "provider": "minimax", "model": "MiniMax-M2.5",
			"usage": map[string]any{"input": 50, "output": 10},
		},
	})
	if _, err := f.Write(append(appendLine, '\n')); err != nil {
		f.Close()
		t.Fatal(err)
	}
	f.Close()

	snapAppend := loadMcodeSnapshot()
	if !snapAppend.complete {
		t.Fatal("append mcode snapshot incomplete")
	}
	in, out, _, _, prompts = sumMcodeRows(snapAppend.byOwner["minimax"])
	if in != 150 || out != 50 || prompts != 2 {
		t.Fatalf("after append minimax got (%d,%d,%d), want (150,50,2)", in, out, prompts)
	}

	// 5. Same-size, same-mtime inode swap invalidates cache via dev/ino check.
	info, err := os.Stat(s1Path)
	if err != nil {
		t.Fatal(err)
	}
	origBytes, err := os.ReadFile(s1Path)
	if err != nil {
		t.Fatal(err)
	}
	swappedBytes := bytes.Replace(origBytes, []byte(`"input":100`), []byte(`"input":999`), 1)
	if len(swappedBytes) != len(origBytes) {
		t.Fatalf("expected identical size for inode-swap test: %d vs %d", len(swappedBytes), len(origBytes))
	}
	tmpSwap := filepath.Join(filepath.Dir(s1Path), "messages.tmp")
	if err := os.WriteFile(tmpSwap, swappedBytes, 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.Chtimes(tmpSwap, info.ModTime(), info.ModTime()); err != nil {
		t.Fatal(err)
	}
	if err := os.Rename(tmpSwap, s1Path); err != nil {
		t.Fatal(err)
	}
	snapSwap := loadMcodeSnapshot()
	if !snapSwap.complete {
		t.Fatal("inode-swap mcode snapshot incomplete")
	}
	in, _, _, _, _ = sumMcodeRows(snapSwap.byOwner["minimax"])
	if in != 1049 {
		t.Fatalf("inode-swap minimax input=%d, want 1049", in)
	}

	// 6. File truncation invalidates cache.
	if err := os.Truncate(s1Path, 0); err != nil {
		t.Fatal(err)
	}
	snapTrunc := loadMcodeSnapshot()
	if !snapTrunc.complete {
		t.Fatal("truncate mcode snapshot incomplete")
	}
	if len(snapTrunc.byOwner["minimax"]) != 0 {
		t.Fatalf("expected 0 minimax rows after truncation, got %+v", snapTrunc.byOwner["minimax"])
	}

	// 7. File deletion prunes deleted entry from the saved disk index.
	if err := os.Remove(s2Path); err != nil {
		t.Fatal(err)
	}
	snapDel := loadMcodeSnapshot()
	if !snapDel.complete {
		t.Fatal("delete mcode snapshot incomplete")
	}
	if len(snapDel.byOwner["zai"]) != 0 {
		t.Fatalf("expected 0 zai rows after deleting s2, got %+v", snapDel.byOwner["zai"])
	}
	loaded := loadDiskIndex[mcodeIndexEntry](idxPath, mcodeIndexVersion, currentZoneKey())
	if _, exists := loaded[s2Path]; exists {
		t.Fatalf("deleted path %s was not pruned from mcode disk index", s2Path)
	}
	if _, exists := loaded[s1Path]; !exists {
		t.Fatalf("existing path %s missing from mcode disk index", s1Path)
	}
}

func TestMcodeReadOnlyCacheDirResilience(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("root ignores directory read-only permissions")
	}
	home := setupIsolatedHome(t)
	roCache := filepath.Join(home, "ro-cache")
	if err := os.MkdirAll(roCache, 0o500); err != nil {
		t.Fatal(err)
	}
	defer os.Chmod(roCache, 0o700)
	t.Setenv("XDG_CACHE_HOME", roCache)

	s1Path := filepath.Join(home, ".minimax", "v2", "sessions", "s1", "messages.jsonl")
	ts := "2026-12-22T12:00:00Z"
	writeMcodeSessionFile(t, s1Path, []map[string]any{
		{"timestamp": ts, "message": map[string]any{"role": "user", "timestamp": ts}},
		{"timestamp": ts, "message": map[string]any{
			"role": "assistant", "timestamp": ts, "provider": "minimax", "model": "MiniMax-M2.5",
			"usage": map[string]any{"input": 250, "output": 60},
		}},
	})

	snap := loadMcodeSnapshot()
	if !snap.complete {
		t.Fatal("read-only cache dir must not mark mcode snapshot incomplete")
	}
	in, out, _, _, prompts := sumMcodeRows(snap.byOwner["minimax"])
	if in != 250 || out != 60 || prompts != 1 {
		t.Fatalf("got (%d,%d,%d), want (250,60,1)", in, out, prompts)
	}
}

// referenceParseDSHLog mirrors the original two-pass []map[string]any parser so
// tests can assert 100% slot-for-slot equivalence against the streaming parser.
func referenceParseDSHLog(path string) ([]dshSlot, bool) {
	lines, readOK := dshLogLines(path)
	if !readOK || len(lines) == 0 {
		return nil, readOK
	}
	var header map[string]any
	if json.Unmarshal(lines[0], &header) != nil || header["type"] != "session" {
		return nil, true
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
			day: day, hasDay: dayOK, undated: undated,
			session: session, provider: provider, model: model, request: request,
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
	return slots, true
}

func TestDSHStreamingEquivalenceAndEdgeCases(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("DSH_HOME", "")

	sessDir := filepath.Join(home, ".dsh", "sessions", "edge-sess")
	if err := os.MkdirAll(sessDir, 0o755); err != nil {
		t.Fatal(err)
	}
	logPath := filepath.Join(sessDir, "session.jsonl")

	oversizedPad := strings.Repeat("Z", 128*1024)
	var buf bytes.Buffer
	lines := []string{
		`{"type":"session","id":"edge-1","isSeeded":true}`,
		// Inherited history before first end-seed:
		`{"type":"request/header","data":{"header":{"config":{"provider":"deepseek","model":"deepseek-chat","baseURL":"https://api.deepseek.com"}}}}`,
		`{"type":"user/message","data":{"source":{"kind":"user"}}}`,
		`{"type":"assistant/attempt","time":"2026-12-20T09:00:00Z","data":{"turn":"1","step":"1","stream":[{"type":"chunk","chunk":{"type":"usage","usage":{"inputTokens":10,"outputTokens":2}}}]}}`,
		// Non-inherited end-seed must NOT reset:
		`{"type":"session/end-seed","data":{"inherited":false}}`,
		// First inherited end-seed resets prior slots and typed counter:
		`{"type":"session/end-seed","data":{"inherited":true}}`,
		// Same turn/step after end-seed overwrites prior slot with seeded=true, prompts=0:
		`{"type":"assistant/message","time":"2026-12-20T09:01:00Z","data":{"turn":"1","step":"1","usage":{"inputTokens":25,"outputTokens":5,"cacheReadTokens":3,"cacheWriteTokens":1}}}`,
		// Second inherited end-seed resets everything again:
		`{"type":"session/end-seed","data":{"inherited":true}}`,
		// Non-user message must not increment prompts:
		`{"type":"user/message","data":{"source":{"kind":"system"}}}`,
		// Real user prompt + oversized line (>128 KiB):
		`{"type":"user/message","data":{"source":{"kind":"user"},"blob":"` + oversizedPad + `"}}`,
		// Malformed JSON line must be skipped cleanly:
		`{"type":"assistant/message", broken json`,
		// Escaped slash in type must still be recognized:
		`{"type":"request\/header","data":{"header":{"config":{"provider":"openrouter","model":"deepseek/deepseek-r1"}}}}`,
		// Assistant attempt via stream chunks (multiple chunks, last usage wins):
		`{"type":"assistant/attempt","time":"2026-12-24T12:00:00Z","data":{"turn":"2","step":"1","stream":[{"type":"chunk","chunk":{"type":"text","text":"` + oversizedPad + `"}},{"type":"chunk","chunk":{"type":"usage","usage":{"inputTokens":111,"outputTokens":22}}},{"type":"chunk","chunk":{"type":"usage","usage":{"inputTokens":200,"outputTokens":40,"cacheReadTokens":10,"cacheWriteTokens":5}}}]}}`,
		// Retry on same turn/step clears hasLast so next message appends a new slot:
		`{"type":"llm/retry-started","data":{"turn":"2","step":"1"}}`,
		// Undated assistant/message with unexpected non-array stream field (tests fallback path):
		`{"type":"assistant/message","data":{"turn":"2","step":"1","stream":"not-an-array","usage":{"inputTokens":300,"outputTokens":60}}}`,
		// Assistant message with empty usage object still creates a slot:
		`{"type":"user/message","data":{"source":{"kind":"user"}}}`,
		`{"type":"assistant/message","time":"2026-12-25T15:00:00Z","data":{"turn":"3","step":"1","usage":{}}}`,
		// Assistant message with non-object usage falls back to stream:
		`{"type":"assistant/message","time":"2026-12-25T15:01:00Z","data":{"turn":"3","step":"1","usage":"bad","stream":[{"type":"chunk","chunk":{"type":"usage","usage":{"inputTokens":500,"outputTokens":90}}}]}}`,
	}
	for _, l := range lines {
		buf.WriteString(l)
		buf.WriteByte('\n')
	}
	// Trailing unterminated partial line must be ignored (no trailing '\n').
	buf.WriteString(`{"type":"assistant/message","time":"2026-12-26T00:00:00Z","data":{"turn":"9","step":"1","usage":{"inputTokens":9999}}}`)
	if err := os.WriteFile(logPath, buf.Bytes(), 0o600); err != nil {
		t.Fatal(err)
	}

	wantSlots, wantOK := referenceParseDSHLog(logPath)
	if !wantOK {
		t.Fatal("reference parser failed")
	}

	snap := loadDSHSnapshot()
	if !snap.complete {
		t.Fatal("streaming loadDSHSnapshot incomplete")
	}
	if !reflect.DeepEqual(snap.slots, wantSlots) {
		t.Fatalf("streaming DSH slots differ from reference:\ngot:  %+v\nwant: %+v", snap.slots, wantSlots)
	}

	// Verify zstd streaming equivalence as well when zstd is available.
	if zstdBin := findSystemTool("/usr/bin/zstd", "zstd"); zstdBin != "" {
		zstDir := filepath.Join(home, ".dsh", "sessions", "zst-sess")
		if err := os.MkdirAll(zstDir, 0o755); err != nil {
			t.Fatal(err)
		}
		zstPath := filepath.Join(zstDir, "session.v2.jsonl.zstd")
		if out, err := exec.Command(zstdBin, "-q", "-o", zstPath, logPath).CombinedOutput(); err != nil {
			t.Fatalf("zstd compress failed: %v: %s", err, out)
		}
		gotZst, sawLines, validHdr, readOK := parseDSHSessionLog(zstPath)
		if !readOK || !sawLines || !validHdr {
			t.Fatalf("zstd streaming parse failed: sawLines=%v validHdr=%v readOK=%v", sawLines, validHdr, readOK)
		}
		if !reflect.DeepEqual(gotZst, wantSlots) {
			t.Fatalf("zstd streaming DSH slots differ from reference:\ngot:  %+v\nwant: %+v", gotZst, wantSlots)
		}
	}
}

func TestDSHStreamingMultiMBMemoryBudget(t *testing.T) {
	home := setupIsolatedHome(t)
	t.Setenv("DSH_HOME", "")

	logPath := filepath.Join(home, ".dsh", "sessions", "big-sess", "session.jsonl")
	buildDSHLogFile(t, logPath, 6*1024*1024)

	cacheBlocker := filepath.Join(home, "cache-blocker")
	if err := os.WriteFile(cacheBlocker, []byte("x"), 0o600); err != nil {
		t.Fatal(err)
	}
	t.Setenv("XDG_CACHE_HOME", cacheBlocker)

	// Measure bytes allocated per run using testing.Benchmark.
	res := testing.Benchmark(func(b *testing.B) {
		b.ReportAllocs()
		for i := 0; i < b.N; i++ {
			s := loadDSHSnapshot()
			if !s.complete || len(s.slots) == 0 {
				b.Fatalf("unexpected snapshot: complete=%v slots=%d", s.complete, len(s.slots))
			}
		}
	})
	bytesPerOp := res.AllocedBytesPerOp()
	// Retaining []map[string]any for a 6 MiB log allocates ~15+ MiB/op; streaming
	// must stay well below half the raw log size.
	const maxAllowed = 2 * 1024 * 1024
	if bytesPerOp > maxAllowed {
		t.Fatalf("streaming loadDSHSnapshot allocated %d B/op on 6 MiB log, want <= %d B/op", bytesPerOp, maxAllowed)
	}
}

func setupIsolatedBenchHome(b *testing.B) string {
	b.Helper()
	home := b.TempDir()
	b.Setenv("HOME", home)
	b.Setenv("XDG_CONFIG_HOME", filepath.Join(home, ".config"))
	b.Setenv("XDG_DATA_HOME", filepath.Join(home, ".local", "share"))
	b.Setenv("XDG_STATE_HOME", filepath.Join(home, ".local", "state"))
	b.Setenv("XDG_CACHE_HOME", filepath.Join(home, ".cache"))
	b.Setenv("TZ", "UTC")
	b.Setenv("MINIMAX_DATA_DIR", "")
	b.Setenv("MAVIS_DATA_DIR", "")
	b.Setenv("DSH_HOME", "")
	return home
}

func buildBenchMcodeSessions(b *testing.B, home string, numSessions, turnsPerSession int) {
	b.Helper()
	root := filepath.Join(home, ".minimax", "v2", "sessions")
	payload := strings.Repeat("assistant response content block ", 32)
	for s := 0; s < numSessions; s++ {
		dir := filepath.Join(root, fmt.Sprintf("sess-%03d", s))
		if err := os.MkdirAll(dir, 0o755); err != nil {
			b.Fatal(err)
		}
		var buf bytes.Buffer
		for t := 0; t < turnsPerSession; t++ {
			ts := fmt.Sprintf("2026-12-%02dT10:%02d:%02dZ", (s%20)+1, (t/60)%60, t%60)
			uLine, _ := json.Marshal(map[string]any{
				"timestamp": ts,
				"message": map[string]any{
					"role":      "user",
					"timestamp": ts,
					"content":   payload,
				},
			})
			aLine, _ := json.Marshal(map[string]any{
				"timestamp": ts,
				"message": map[string]any{
					"role":      "assistant",
					"timestamp": ts,
					"provider":  "minimax",
					"model":     "MiniMax-M2.5",
					"content":   payload,
					"usage": map[string]any{
						"input":      500 + t,
						"output":     120 + (t % 50),
						"cacheRead":  200,
						"cacheWrite": 40,
					},
				},
			})
			buf.Write(uLine)
			buf.WriteByte('\n')
			buf.Write(aLine)
			buf.WriteByte('\n')
		}
		if err := os.WriteFile(filepath.Join(dir, "messages.jsonl"), buf.Bytes(), 0o600); err != nil {
			b.Fatal(err)
		}
	}
}

func buildDSHLogFile(tb testing.TB, path string, targetBytes int) {
	tb.Helper()
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		tb.Fatal(err)
	}
	var buf bytes.Buffer
	buf.WriteString(`{"type":"session","id":"bench-dsh","isSeeded":true}` + "\n")
	buf.WriteString(`{"type":"request/header","data":{"header":{"config":{"provider":"deepseek","model":"deepseek-chat"}}}}` + "\n")
	buf.WriteString(`{"type":"user/message","data":{"source":{"kind":"user"}}}` + "\n")
	buf.WriteString(`{"type":"assistant/message","time":"2026-12-20T10:00:00Z","data":{"turn":"0","step":"0","usage":{"inputTokens":100,"outputTokens":20}}}` + "\n")
	buf.WriteString(`{"type":"session/end-seed","data":{"inherited":true}}` + "\n")

	bulky := strings.Repeat("x", 4096)
	turn := 1
	for buf.Len() < targetBytes {
		ts := fmt.Sprintf("2026-12-25T12:%02d:%02dZ", (turn/60)%60, turn%60)
		buf.WriteString(fmt.Sprintf(`{"type":"user/message","time":"%s","data":{"source":{"kind":"user"},"content":"%s"}}`, ts, bulky))
		buf.WriteByte('\n')
		for k := 0; k < 4; k++ {
			buf.WriteString(fmt.Sprintf(`{"type":"tool/result","time":"%s","data":{"turn":"%d","step":"%d","output":"%s"}}`, ts, turn, k, bulky))
			buf.WriteByte('\n')
		}
		buf.WriteString(fmt.Sprintf(`{"type":"assistant/attempt","time":"%s","data":{"turn":"%d","step":"1","stream":[{"type":"chunk","chunk":{"type":"text","text":"%s"}},{"type":"chunk","chunk":{"type":"usage","usage":{"inputTokens":400,"outputTokens":80,"cacheReadTokens":50,"cacheWriteTokens":10}}}]}}`, ts, turn, bulky))
		buf.WriteByte('\n')
		buf.WriteString(fmt.Sprintf(`{"type":"assistant/message","time":"%s","data":{"turn":"%d","step":"1","content":"%s","usage":{"inputTokens":450,"outputTokens":95,"cacheReadTokens":60,"cacheWriteTokens":15}}}`, ts, turn, bulky))
		buf.WriteByte('\n')
		turn++
	}
	if err := os.WriteFile(path, buf.Bytes(), 0o600); err != nil {
		tb.Fatal(err)
	}
}

func BenchmarkLoadMcodeSnapshotWarm(b *testing.B) {
	home := setupIsolatedBenchHome(b)
	buildBenchMcodeSessions(b, home, 20, 80)

	// Cold warm-up call populates disk index when caching is enabled.
	snap := loadMcodeSnapshot()
	if !snap.complete || len(snap.byOwner["minimax"]) == 0 {
		b.Fatalf("unexpected cold mcode snapshot: complete=%v rows=%d", snap.complete, len(snap.byOwner["minimax"]))
	}

	b.ReportAllocs()
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		s := loadMcodeSnapshot()
		if !s.complete {
			b.Fatal("incomplete mcode snapshot")
		}
	}
}

func BenchmarkLoadDSHSnapshot(b *testing.B) {
	home := setupIsolatedBenchHome(b)
	logPath := filepath.Join(home, ".dsh", "sessions", "bench-dsh", "session.jsonl")
	buildDSHLogFile(b, logPath, 8*1024*1024)

	// Point XDG_CACHE_HOME at a regular file so loadDSHSnapshot exercises the
	// uncached JSONL streaming path on every iteration without disk index hits.
	cacheBlocker := filepath.Join(home, "cache-blocker")
	if err := os.WriteFile(cacheBlocker, []byte("x"), 0o600); err != nil {
		b.Fatal(err)
	}
	b.Setenv("XDG_CACHE_HOME", cacheBlocker)

	// Ensure file mtime is settled before benchmarking.
	now := time.Now()
	_ = os.Chtimes(logPath, now, now)

	b.ReportAllocs()
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		s := loadDSHSnapshot()
		if !s.complete || len(s.slots) == 0 {
			b.Fatalf("unexpected dsh snapshot: complete=%v slots=%d", s.complete, len(s.slots))
		}
	}
}
