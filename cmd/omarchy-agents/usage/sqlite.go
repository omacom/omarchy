package usage

import (
	"context"
	"encoding/json"
	"fmt"
	"io"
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
	dec := json.NewDecoder(stdout)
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
	} else if err != io.EOF {
		decodeErr = fmt.Errorf("sqlite3 json: %w", err)
	}

	if decodeErr != nil {
		cancel()
		_, _ = io.Copy(io.Discard, stdout)
	}
	waitErr := cmd.Wait()
	if waitErr != nil {
		return fmt.Errorf("sqlite3: %w (%s)", waitErr, strings.TrimSpace(stderr.String()))
	}
	return decodeErr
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
