package usage

import (
	"errors"
	"fmt"
	"math"
	"os"
	"path/filepath"
	"strings"
	"syscall"
	"unsafe"
)

func clampUnit(v float64) float64 {
	return math.Max(0.0, math.Min(1.0, v))
}

func validISO(v any) string {
	s, ok := v.(string)
	if !ok {
		return ""
	}
	s = strings.TrimSpace(s)
	if s == "" {
		return ""
	}
	if _, ok := parseISO(s); !ok {
		return ""
	}
	return s
}

func firstEnv(names ...string) string {
	for _, name := range names {
		if v := strings.TrimSpace(os.Getenv(name)); v != "" {
			return v
		}
	}
	return ""
}

func piAuthPaths() []string {
	return []string{
		filepath.Join(piAgentDir(), "auth.json"),
		filepath.Join(homeDir(), ".omp", "agent", "auth.json"),
	}
}

func opencodeAuthPath() string {
	return filepath.Join(DataHome(), "opencode", "auth.json")
}

// readAuthJSONKey looks up the first non-empty credential in a harness auth.json
// for any of providers (in order), checking string entries or object fields.
// When stripPiRef is true, pi shell/env references ("!..." / "$...") are skipped.
func readAuthJSONKey(path string, providers, fields []string, stripPiRef bool) (string, string) {
	parsed := ReadJSON(path)
	if len(parsed) == 0 {
		return "", ""
	}
	if len(fields) == 0 {
		fields = []string{"key"}
	}
	for _, prov := range providers {
		rawEntry, ok := parsed[prov]
		if !ok {
			continue
		}
		var raw string
		switch v := rawEntry.(type) {
		case string:
			raw = v
		case map[string]any:
			for _, f := range fields {
				if s, ok := v[f].(string); ok && strings.TrimSpace(s) != "" {
					raw = s
					break
				}
			}
		}
		k := strings.TrimSpace(raw)
		if k == "" {
			continue
		}
		if stripPiRef && (strings.HasPrefix(k, "!") || strings.HasPrefix(k, "$")) {
			continue
		}
		return k, prov
	}
	return "", ""
}

func sharedStoreSources(extra ...string) []string {
	sources := append(PiSessionRoots(), OpenCodeDB())
	sources = append(sources, RoutedSources()...)
	return append(sources, extra...)
}

func addRows(st *Stats, normalize func(string) string, rowSets ...[]UsageRow) {
	for _, rows := range rowSets {
		for _, r := range rows {
			m := r.Model
			if normalize != nil {
				m = normalize(m)
			}
			st.AddRow(r, m)
		}
	}
}

func scanSharedStores(snap *SharedSnapshot, owner string, accept AcceptFunc, maxAge float64, normalize func(string) string) (*Stats, bool) {
	st := NewStats()
	piRows, piOK := ScanPiSessions(snap, accept, nil)
	dbRows, dbOK := ScanOpenCode(snap, accept)
	routedRows, routedOK := ScanRouted(snap, owner, maxAge > 0)
	addRows(st, normalize, piRows, dbRows, routedRows)
	return st, piOK && dbOK && routedOK
}

func mergeInto(dst, src map[string]any) {
	for k, v := range src {
		dst[k] = v
	}
}

func collectAccounts(registered []map[string]any, build func(i int, acc map[string]any) map[string]any) (accounts []map[string]any, active map[string]any) {
	for i, acc := range registered {
		entry := build(i, acc)
		accounts = append(accounts, entry)
		if entry["active"] == true && active == nil {
			active = entry
		}
	}
	return accounts, active
}

func limitWindow(label string, pct float64, resetsAt string) map[string]any {
	return map[string]any{
		"label":    label,
		"percent":  clampUnit(pct),
		"resetsAt": resetsAt,
	}
}

// classifyHTTPError turns an OpenJSON error into standard collector flags and message.
// statusFmt receives he.Status via fmt.Sprintf when non-empty.
func classifyHTTPError(err error, refusedMsg, statusFmt, transportMsg, invalidMsg string) (refused, transport bool, detail string) {
	var he *HTTPError
	if errors.As(err, &he) {
		if he.Status == 401 || he.Status == 403 {
			return true, false, refusedMsg
		}
		if he.Status != 0 {
			return false, false, fmt.Sprintf(statusFmt, he.Status)
		}
		if he.Transport {
			return false, true, transportMsg
		}
	}
	return false, false, invalidMsg
}

// waitProcessNoReap blocks until child pid exits without reaping it, keeping
// its PID and process group pinned so callers can signal -pid safely before
// calling cmd.Wait().
func waitProcessNoReap(pid int) {
	const pPID = 1 // Linux P_PID
	var siginfo [16]uint64
	for {
		_, _, errno := syscall.Syscall6(
			syscall.SYS_WAITID,
			pPID,
			uintptr(pid),
			uintptr(unsafe.Pointer(&siginfo[0])), //nolint:gosec // Linux waitid(2) requires a siginfo_t buffer pointer
			syscall.WEXITED|syscall.WNOWAIT,
			0,
			0,
		)
		if errno != syscall.EINTR {
			return
		}
	}
}
