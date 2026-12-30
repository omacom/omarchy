package usage

import (
	"bufio"
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math"
	"os/exec"
	"path/filepath"
	"strings"
	"time"
)

var testSQLiteBin string

func sqlite3Path() string {
	if testSQLiteBin != "" {
		return testSQLiteBin
	}
	return findSystemTool("/usr/bin/sqlite3", "sqlite3")
}

// sqlQuote safely single-quotes a string literal for SQLite SQL.
func sqlQuote(s string) string {
	return "'" + strings.ReplaceAll(s, "'", "''") + "'"
}

const sqliteDefaultTimeout = 120 * time.Second

// sqliteJSONSanitizer replaces non-standard bare Inf/-Inf/Infinity/-Infinity/NaN
// tokens emitted by older sqlite3 -json builds outside JSON strings with null.
type sqliteJSONSanitizer struct {
	r        *bufio.Reader
	buf      []byte
	inString bool
	escaped  bool
	prevWord bool
}

func newSQLiteJSONSanitizer(r io.Reader) *sqliteJSONSanitizer {
	return &sqliteJSONSanitizer{r: bufio.NewReaderSize(r, 64*1024)}
}

func isJSONWordByte(b byte) bool {
	return (b >= '0' && b <= '9') || (b >= 'a' && b <= 'z') || (b >= 'A' && b <= 'Z') || b == '_' || b == '.'
}

var sqliteInvalidTokens = [][]byte{
	[]byte("-Infinity"),
	[]byte("Infinity"),
	[]byte("-Inf"),
	[]byte("Inf"),
	[]byte("NaN"),
}

func (s *sqliteJSONSanitizer) Read(p []byte) (int, error) {
	if len(s.buf) > 0 {
		n := copy(p, s.buf)
		s.buf = s.buf[n:]
		return n, nil
	}
	if len(p) == 0 {
		return 0, nil
	}
	written := 0
	for written < len(p) {
		b, err := s.r.ReadByte()
		if err != nil {
			if written > 0 {
				return written, nil
			}
			return 0, err
		}
		if s.inString {
			p[written] = b
			written++
			if s.escaped {
				s.escaped = false
			} else if b == '\\' {
				s.escaped = true
			} else if b == '"' {
				s.inString = false
				s.prevWord = false
			}
			continue
		}
		if b == '"' {
			s.inString = true
			s.prevWord = false
			p[written] = b
			written++
			continue
		}
		if !s.prevWord && (b == '-' || b == 'I' || b == 'N') {
			_ = s.r.UnreadByte()
			peek, _ := s.r.Peek(10)
			matched := 0
			for _, tok := range sqliteInvalidTokens {
				if len(peek) >= len(tok) && bytes.Equal(peek[:len(tok)], tok) {
					if len(peek) == len(tok) || !isJSONWordByte(peek[len(tok)]) {
						matched = len(tok)
						break
					}
				}
			}
			if matched > 0 {
				_, _ = s.r.Discard(matched)
				s.prevWord = true
				// Emit an out-of-range JSON number so normalizeSQLiteValue turns it
				// into math.NaN() instead of nil (which LocalDay treats as today).
				repl := []byte("9e999")
				n := copy(p[written:], repl)
				written += n
				if n < len(repl) {
					s.buf = append(s.buf, repl[n:]...)
					return written, nil
				}
				continue
			}
			b, _ = s.r.ReadByte()
		}
		s.prevWord = isJSONWordByte(b)
		p[written] = b
		written++
	}
	return written, nil
}

// normalizeSQLiteValue converts json.Number to float64 (matching default
// json.Decoder behavior) while turning out-of-range values like sqlite3's
// 9.0e+999 / -9.0e+999 infinity representation into nil instead of failing.
func normalizeSQLiteValue(v any) any {
	switch x := v.(type) {
	case json.Number:
		f, err := x.Float64()
		if err != nil || math.IsInf(f, 0) || math.IsNaN(f) {
			return math.NaN()
		}
		return f
	case map[string]any:
		for k, val := range x {
			x[k] = normalizeSQLiteValue(val)
		}
		return x
	case []any:
		for i, val := range x {
			x[i] = normalizeSQLiteValue(val)
		}
		return x
	default:
		return v
	}
}

// sqliteQueryEach runs a read-only SQL query against dbPath via
// `sqlite3 -init /dev/null -readonly -json` and streams each decoded row to fn.
func sqliteQueryEach(dbPath, query string, timeout time.Duration, fn func(map[string]any) error) error {
	bin := sqlite3Path()
	if bin == "" {
		return fmt.Errorf("sqlite3 not found")
	}
	if timeout <= 0 {
		timeout = sqliteDefaultTimeout
	}
	resolved, err := filepath.EvalSymlinks(dbPath)
	if err != nil {
		resolved = dbPath
	}
	ctx, cancel := context.WithTimeout(context.Background(), timeout)
	defer cancel()

	// -init /dev/null prevents user ~/.sqliterc settings from altering output format
	// and works across both older Debian and current Arch sqlite3 builds.
	// -readonly opens read-only (works with live WAL databases).
	cmd := exec.CommandContext(ctx, bin, "-init", "/dev/null", "-readonly", "-json", "-cmd", ".timeout 5000", "-cmd", "PRAGMA query_only = ON;", resolved, query)
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		return fmt.Errorf("sqlite3 pipe: %w", err)
	}
	stderr := &tailBuffer{max: 8 * 1024}
	cmd.Stderr = stderr
	if err := cmd.Start(); err != nil {
		return fmt.Errorf("sqlite3 start: %w", err)
	}

	var decodeErr error
	dec := json.NewDecoder(newSQLiteJSONSanitizer(stdout))
	dec.UseNumber()
	tok, err := dec.Token()
	if err == nil {
		delim, ok := tok.(json.Delim)
		if !ok || delim != '[' {
			decodeErr = fmt.Errorf("sqlite3 json: expected array, got %v", tok)
		} else {
			for dec.More() {
				var row map[string]any
				if err := dec.Decode(&row); err != nil {
					decodeErr = fmt.Errorf("sqlite3 json: %w", err)
					break
				}
				normalizeSQLiteValue(row)
				if err := fn(row); err != nil {
					decodeErr = err
					break
				}
			}
			if decodeErr == nil {
				if _, err := dec.Token(); err != nil {
					decodeErr = fmt.Errorf("sqlite3 json: %w", err)
				}
			}
		}
	} else if !errors.Is(err, io.EOF) {
		decodeErr = fmt.Errorf("sqlite3 json: %w", err)
	}

	canceledForDecode := false
	if decodeErr != nil {
		canceledForDecode = true
		cancel()
		_, _ = io.Copy(io.Discard, stdout)
	}
	waitErr := cmd.Wait()
	if waitErr != nil && (!canceledForDecode || strings.TrimSpace(stderr.String()) != "") {
		return fmt.Errorf("sqlite3: %w (%s)", waitErr, strings.TrimSpace(stderr.String()))
	}
	if decodeErr != nil {
		return decodeErr
	}
	return nil
}

// sqliteQueryJSON runs a read-only SQL query against dbPath via
// `sqlite3 -init /dev/null -readonly -json` and returns the decoded slice of row maps.
func sqliteQueryJSON(dbPath, query string, timeout time.Duration) ([]map[string]any, error) {
	rows := []map[string]any{}
	err := sqliteQueryEach(dbPath, query, timeout, func(row map[string]any) error {
		rows = append(rows, row)
		return nil
	})
	if err != nil {
		return nil, err
	}
	return rows, nil
}

func sqliteTables(dbPath string) (map[string]bool, error) {
	rows, err := sqliteQueryJSON(dbPath, "SELECT name FROM sqlite_master WHERE type = 'table';", sqliteDefaultTimeout)
	if err != nil {
		return nil, err
	}
	tables := make(map[string]bool, len(rows))
	for _, r := range rows {
		if name := Str(r["name"]); name != "" {
			tables[name] = true
		}
	}
	return tables, nil
}

func sqliteTableColumns(dbPath, table string) (map[string]bool, error) {
	rows, err := sqliteQueryJSON(dbPath, fmt.Sprintf("PRAGMA table_info(%s);", table), sqliteDefaultTimeout)
	if err != nil {
		return nil, err
	}
	cols := make(map[string]bool, len(rows))
	for _, r := range rows {
		if name := Str(r["name"]); name != "" {
			cols[name] = true
		}
	}
	return cols, nil
}

func hasAllColumns(cols map[string]bool, required ...string) bool {
	for _, r := range required {
		if !cols[r] {
			return false
		}
	}
	return true
}
