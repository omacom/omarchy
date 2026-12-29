// Package usage collects AI agent usage statistics and rate limits into
// display-ready JSON records for the Omarchy agents panel.
package usage

import (
	"crypto/sha1"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io/fs"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const (
	ScanReuseSeconds        = 20.0
	LimitsOnlyReuseSeconds  = 900.0
	ProbeMinIntervalSeconds = 15.0
	ScanCacheVersion        = 2
	SpendDays               = 30
	NumberCeiling           = 1e15
	HTTPBodyLimit           = 1_048_576
	CodexWindowDays         = 30
	CodexRolloutSchema      = 9
	ClaudeCodeIndexVersion  = 12
)

var statsKeys = []string{"todayPrompts", "todayTotalTokens", "recentDays", "activeDates", "modelUsage"}

// ProgramName returns the collector name for stderr diagnostics.
func ProgramName() string {
	if len(os.Args) > 0 && os.Args[0] != "" {
		name := filepath.Base(os.Args[0])
		if strings.HasPrefix(name, "omarchy-agent-usage-") {
			return name
		}
	}
	return "omarchy-agent-usage"
}

// Warn prints a diagnostic message to stderr named for the collector.
func Warn(message string) {
	fmt.Fprintf(os.Stderr, "%s: %s\n", ProgramName(), message)
}

// Keep glob metacharacters in configured directories literal.
func globUnder(root, pattern string) []string {
	matches, _ := fs.Glob(os.DirFS(root), pattern)
	for i, path := range matches {
		matches[i] = filepath.Join(root, path)
	}
	sort.Strings(matches)
	return matches
}

func homeDir() string {
	if h := os.Getenv("HOME"); h != "" {
		return h
	}
	h, _ := os.UserHomeDir()
	return h
}

// ExpandPath expands a leading ~ and environment variables.
func ExpandPath(p string) string {
	p = strings.TrimSpace(p)
	if p == "" {
		return ""
	}
	if p == "~" {
		p = homeDir()
	} else if strings.HasPrefix(p, "~/") {
		p = filepath.Join(homeDir(), p[2:])
	}
	p = os.ExpandEnv(p)
	return p
}

// ExpandAbs expands ~ and env vars and resolves to a cleaned absolute path.
func ExpandAbs(p string) string {
	p = ExpandPath(p)
	if p == "" {
		return ""
	}
	abs, err := filepath.Abs(p)
	if err != nil {
		return filepath.Clean(p)
	}
	if resolved, err := filepath.EvalSymlinks(abs); err == nil {
		return resolved
	}
	return abs
}

// RuntimeEnv returns os.Environ() with ~/.local/bin, ~/.npm-global/bin,
// and ~/.local/share/mise/shims appended to PATH.
func RuntimeEnv() []string {
	newPath := runtimePath()
	env := os.Environ()
	out := make([]string, 0, len(env)+1)
	replaced := false
	for _, kv := range env {
		if strings.HasPrefix(kv, "PATH=") {
			out = append(out, "PATH="+newPath)
			replaced = true
		} else {
			out = append(out, kv)
		}
	}
	if !replaced {
		out = append(out, "PATH="+newPath)
	}
	return out
}

func runtimePath() string {
	h := homeDir()
	parts := []string{}
	if p := os.Getenv("PATH"); p != "" {
		parts = append(parts, p)
	}
	parts = append(parts,
		filepath.Join(h, ".local", "bin"),
		filepath.Join(h, ".npm-global", "bin"),
		filepath.Join(h, ".local", "share", "mise", "shims"),
	)
	return strings.Join(parts, string(os.PathListSeparator))
}

// FindCommand looks up an executable on RuntimeEnv()'s PATH.
func FindCommand(name string) string {
	if strings.ContainsRune(name, os.PathSeparator) {
		if info, err := os.Stat(name); err == nil && !info.IsDir() && info.Mode()&0111 != 0 {
			return name
		}
		return ""
	}
	for _, dir := range filepath.SplitList(runtimePath()) {
		if dir == "" {
			continue
		}
		cand := filepath.Join(dir, name)
		if info, err := os.Stat(cand); err == nil && !info.IsDir() && info.Mode()&0111 != 0 {
			return cand
		}
	}
	return ""
}

func findSystemTool(absPath, name string) string {
	if info, err := os.Stat(absPath); err == nil && !info.IsDir() && info.Mode()&0111 != 0 {
		return absPath
	}
	if p := FindCommand(name); p != "" {
		return p
	}
	p, _ := exec.LookPath(name)
	return p
}

// --------------------------------------------------------- untrusted values

// Obj returns value if it is a JSON object, else an empty map.
func Obj(value any) map[string]any {
	if m, ok := value.(map[string]any); ok && m != nil {
		return m
	}
	return map[string]any{}
}

// Number parses an untrusted count or time into a non-negative int64, or 0.
func Number(value any) int64 {
	if value == nil {
		return 0
	}
	var n float64
	switch v := value.(type) {
	case bool:
		return 0
	case int:
		n = float64(v)
	case int64:
		n = float64(v)
	case float64:
		n = v
	case json.Number:
		f, err := v.Float64()
		if err != nil {
			return 0
		}
		n = f
	case string:
		s := strings.TrimSpace(v)
		if s == "" {
			return 0
		}
		f, err := strconv.ParseFloat(s, 64)
		if err != nil {
			return 0
		}
		n = f
	default:
		return 0
	}
	if math.IsNaN(n) || math.IsInf(n, 0) || n < 0 || n >= NumberCeiling {
		return 0
	}
	return int64(math.RoundToEven(n))
}

// TokenCount parses a strict JSON number token count (strings/bools return 0).
func TokenCount(value any) int64 {
	switch v := value.(type) {
	case int:
		return Number(v)
	case int64:
		return Number(v)
	case float64:
		return Number(v)
	case json.Number:
		return Number(v)
	default:
		return 0
	}
}

// Dollars parses a strict positive finite JSON dollar cost.
func Dollars(value any) float64 {
	var n float64
	switch v := value.(type) {
	case int:
		n = float64(v)
	case int64:
		n = float64(v)
	case float64:
		n = v
	case json.Number:
		f, err := v.Float64()
		if err != nil {
			return 0
		}
		n = f
	default:
		return 0
	}
	if math.IsNaN(n) || math.IsInf(n, 0) || n <= 0 || n >= NumberCeiling {
		return 0
	}
	return n
}

// Finite parses any numeric or string value into a finite float64, else 0.0.
func Finite(value any) float64 {
	if value == nil {
		return 0
	}
	var n float64
	switch v := value.(type) {
	case bool:
		return 0
	case int:
		n = float64(v)
	case int64:
		n = float64(v)
	case float64:
		n = v
	case json.Number:
		f, err := v.Float64()
		if err != nil {
			return 0
		}
		n = f
	case string:
		s := strings.TrimSpace(v)
		if s == "" {
			return 0
		}
		f, err := strconv.ParseFloat(s, 64)
		if err != nil {
			return 0
		}
		n = f
	default:
		return 0
	}
	if math.IsNaN(n) || math.IsInf(n, 0) {
		return 0
	}
	return n
}

// UsageTokens returns the first present token field from usage.
func UsageTokens(usage map[string]any, keys ...string) int64 {
	for _, key := range keys {
		if val, ok := usage[key]; ok {
			return TokenCount(val)
		}
	}
	return 0
}

func Str(v any) string {
	if v == nil {
		return ""
	}
	switch s := v.(type) {
	case string:
		return s
	case int:
		return strconv.Itoa(s)
	case int64:
		return strconv.FormatInt(s, 10)
	case float64:
		return strconv.FormatFloat(s, 'f', -1, 64)
	case json.Number:
		return s.String()
	case bool:
		if s {
			return "true"
		}
		return "false"
	default:
		return fmt.Sprint(v)
	}
}

// -------------------------------------------------------------------- time

var asciiDigitsRe = regexp.MustCompile(`^[0-9]{1,20}$`)

func DateString(t time.Time) string {
	return t.Format("2006-01-02")
}

func Today() string {
	return DateString(time.Now())
}

func RecentDates() []string {
	now := time.Now()
	out := make([]string, 7)
	for i := 0; i < 7; i++ {
		out[i] = DateString(now.AddDate(0, 0, i-6))
	}
	return out
}

var isoZoneLayouts = []string{
	time.RFC3339Nano,
	"2006-01-02T15:04:05.999999999-07:00",
	"2006-01-02T15:04:05-07:00",
	"2006-01-02T15:04:05.999999999Z07:00",
	"2006-01-02 15:04:05.999999999-07:00",
	"2006-01-02 15:04:05-07:00",
	"2006-01-02 15:04:05.999999999Z07:00",
	"2006-01-02 15:04:05Z07:00",
	"2006-01-02T15:04:05.999999999-0700",
	"2006-01-02T15:04:05-0700",
	"2006-01-02 15:04:05.999999999-0700",
	"2006-01-02 15:04:05-0700",
}

var isoNaiveTimeLayouts = []string{
	"2006-01-02T15:04:05.999999999",
	"2006-01-02T15:04:05",
	"2006-01-02 15:04:05.999999999",
	"2006-01-02 15:04:05",
}

func parseISO(raw string) (time.Time, bool) {
	s := strings.TrimSpace(raw)
	if s == "" {
		return time.Time{}, false
	}
	for _, layout := range isoZoneLayouts {
		if t, err := time.Parse(layout, s); err == nil {
			return t, true
		}
	}
	for _, layout := range isoNaiveTimeLayouts {
		if t, err := time.ParseInLocation(layout, s, time.Local); err == nil {
			return t, true
		}
	}
	if t, err := time.ParseInLocation("2006-01-02", s, time.Local); err == nil {
		return t, true
	}
	return time.Time{}, false
}

// parseISOUTC parses an ISO-8601 timestamp, interpreting naive datetimes as UTC
// while keeping bare YYYY-MM-DD calendar dates in Local so west-of-UTC zones
// never shift a date-only field back by one day.
func parseISOUTC(raw string) (time.Time, bool) {
	s := strings.TrimSpace(raw)
	if s == "" {
		return time.Time{}, false
	}
	for _, layout := range isoZoneLayouts {
		if t, err := time.Parse(layout, s); err == nil {
			return t.UTC(), true
		}
	}
	for _, layout := range isoNaiveTimeLayouts {
		if t, err := time.ParseInLocation(layout, s, time.UTC); err == nil {
			return t, true
		}
	}
	if t, err := time.ParseInLocation("2006-01-02", s, time.Local); err == nil {
		return t, true
	}
	return time.Time{}, false
}

func truncateRunes(s string, limit int) string {
	if limit <= 0 || len(s) <= limit {
		return s
	}
	r := []rune(s)
	if len(r) <= limit {
		return s
	}
	return string(r[:limit])
}

// LocalDay parses an untrusted timestamp to local YYYY-MM-DD, or "" when untrusted.
// Nil value returns Today(), matching collectors.py local_day(None).
func LocalDay(value any) (string, bool) {
	if value == nil {
		return Today(), true
	}
	if s, ok := value.(string); ok {
		trimmed := strings.TrimSpace(s)
		if asciiDigitsRe.MatchString(trimmed) {
			if n, err := strconv.ParseInt(trimmed, 10, 64); err == nil {
				value = n
			}
		}
	}
	if _, ok := value.(bool); ok {
		return "", false
	}
	var parsed time.Time
	switch v := value.(type) {
	case int:
		value = float64(v)
	case int64:
		value = float64(v)
	case json.Number:
		if f, err := v.Float64(); err == nil {
			value = f
		}
	}
	if f, ok := value.(float64); ok {
		if Number(f) <= 0 {
			return "", false
		}
		secs := math.Floor(f)
		var sec int64
		var nsec int64
		if secs > 10_000_000_000 {
			ms := int64(secs)
			sec = ms / 1000
			nsec = (ms % 1000) * 1_000_000
		} else {
			sec = int64(secs)
		}
		parsed = time.Unix(sec, nsec).Local()
	} else {
		t, ok := parseISO(Str(value))
		if !ok {
			return "", false
		}
		parsed = t.Local()
	}
	if parsed.Year() < 2000 || parsed.Year() > 2100 {
		return "", false
	}
	return DateString(parsed), true
}

func NowMs() int64 {
	return time.Now().UnixMilli()
}

func Stamp(value any) int64 {
	switch v := value.(type) {
	case int:
		if v < 0 {
			return 0
		}
		return int64(v)
	case int64:
		if v < 0 {
			return 0
		}
		return v
	case float64:
		if math.IsNaN(v) || math.IsInf(v, 0) || v < 0 {
			return 0
		}
		return int64(v)
	case json.Number:
		f, err := v.Float64()
		if err != nil || math.IsNaN(f) || math.IsInf(f, 0) || f < 0 {
			return 0
		}
		return int64(f)
	default:
		return 0
	}
}

func AgeBelow(stampSeconds, limitSeconds float64) bool {
	age := float64(time.Now().UnixNano())/1e9 - stampSeconds
	return age >= 0 && age < limitSeconds
}

func FormatISOUTC(t time.Time) string {
	return t.UTC().Format("2006-01-02T15:04:05.000000+00:00")
}

func FormatISOUTCZ(t time.Time) string {
	return t.UTC().Format("2006-01-02T15:04:05.999999Z")
}

// ------------------------------------------------------------------- paths

func CacheRoot() (string, error) {
	base := os.Getenv("XDG_CACHE_HOME")
	if base == "" {
		base = filepath.Join(homeDir(), ".cache")
	}
	root := filepath.Join(base, "omarchy", "agent-usage")
	if err := os.MkdirAll(root, 0755); err != nil {
		return "", err
	}
	return root, nil
}

func DataHome() string {
	if v := os.Getenv("XDG_DATA_HOME"); v != "" {
		return v
	}
	return filepath.Join(homeDir(), ".local", "share")
}

func ConfigHome() string {
	if v := os.Getenv("XDG_CONFIG_HOME"); v != "" {
		return v
	}
	return filepath.Join(homeDir(), ".config")
}

func StateHome() string {
	if v := os.Getenv("XDG_STATE_HOME"); v != "" {
		return v
	}
	return filepath.Join(homeDir(), ".local", "state")
}

// ------------------------------------------------------------------- files

func ReadJSON(path string) map[string]any {
	data, err := os.ReadFile(path)
	if err != nil {
		return map[string]any{}
	}
	var parsed any
	if err := json.Unmarshal(data, &parsed); err != nil {
		return map[string]any{}
	}
	if m, ok := parsed.(map[string]any); ok {
		return m
	}
	return map[string]any{}
}

func parseJSONMap(raw []byte) map[string]any {
	var v map[string]any
	if err := json.Unmarshal(raw, &v); err != nil {
		return nil
	}
	return v
}

func writeAtomicFile(path string, data []byte, dirMode, fileMode os.FileMode, syncFile bool) error {
	dir := filepath.Dir(path)
	if err := os.MkdirAll(dir, dirMode); err != nil {
		return err
	}
	tmp, err := os.CreateTemp(dir, "."+filepath.Base(path)+".*")
	if err != nil {
		return err
	}
	tmpName := tmp.Name()
	ok := false
	defer func() {
		if !ok {
			_ = os.Remove(tmpName)
		}
	}()
	if err := tmp.Chmod(fileMode); err != nil {
		_ = tmp.Close()
		return err
	}
	if _, err := tmp.Write(data); err != nil {
		_ = tmp.Close()
		return err
	}
	if syncFile {
		if err := tmp.Sync(); err != nil {
			_ = tmp.Close()
			return err
		}
	}
	if err := tmp.Close(); err != nil {
		return err
	}
	if err := os.Rename(tmpName, path); err != nil {
		return err
	}
	ok = true
	return nil
}

func WriteJSON(path string, payload any) error {
	data, err := json.Marshal(sanitizeFinite(payload))
	if err != nil {
		return err
	}
	return writeAtomicFile(path, append(data, '\n'), 0755, 0644, false)
}

func WritePrivateJSON(path string, payload any) error {
	data, err := json.Marshal(sanitizeFinite(payload))
	if err != nil {
		return err
	}
	return writeAtomicFile(path, data, 0700, 0600, true)
}

// WithExclusiveLock runs fn while holding an exclusive flock on path (or
// unlocked if the lock file cannot be opened safely).
func WithExclusiveLock(path string, fn func()) {
	fd := -1
	flags := syscall.O_WRONLY | syscall.O_CREAT | syscall.O_NOFOLLOW | syscall.O_NONBLOCK | syscall.O_CLOEXEC
	var err error
	fd, err = syscall.Open(path, flags|syscall.O_EXCL, 0600)
	if err != nil {
		if err == syscall.EEXIST {
			fd, err = syscall.Open(path, flags, 0600)
		}
	}
	if err != nil {
		fd = -1
	} else {
		var st syscall.Stat_t
		if err := syscall.Fstat(fd, &st); err != nil ||
			(st.Mode&syscall.S_IFMT) != syscall.S_IFREG ||
			st.Nlink == 0 ||
			int(st.Uid) != os.Geteuid() ||
			st.Mode&0022 != 0 {
			syscall.Close(fd)
			fd = -1
		}
	}
	if fd >= 0 {
		if err := syscall.Flock(fd, syscall.LOCK_EX); err != nil {
			syscall.Close(fd)
			fd = -1
		}
	}
	defer func() {
		if fd >= 0 {
			syscall.Close(fd)
		}
	}()
	fn()
}

// walkDirFollowRoot resolves a symlinked root directory before calling
// filepath.WalkDir, preserving the caller's root prefix on visited paths
// (matching Python's Path.rglob on symlinked projects/sessions dirs).
func walkDirFollowRoot(root string, fn fs.WalkDirFunc) error {
	walkRoot, err := filepath.EvalSymlinks(root)
	if err != nil || walkRoot == root {
		return filepath.WalkDir(root, fn)
	}
	return filepath.WalkDir(walkRoot, func(p string, d fs.DirEntry, walkErr error) error {
		rel, relErr := filepath.Rel(walkRoot, p)
		if relErr != nil || rel == "." {
			return fn(root, d, walkErr)
		}
		return fn(filepath.Join(root, rel), d, walkErr)
	})
}

// WithAccountsLock holds a shared flock on the accounts registry lock file
// while reading account logins, matching claude and agy collectors. If the
// accounts directory exists but cannot be locked, it fails closed with an error.
func WithAccountsLock(agentID string, fn func()) error {
	root := filepath.Join(StateHome(), "omarchy", "agents", "accounts")
	info, err := os.Stat(root)
	if err != nil {
		if os.IsNotExist(err) {
			fn()
			return nil
		}
		return err
	}
	if !info.IsDir() {
		fn()
		return nil
	}
	f, err := os.OpenFile(filepath.Join(root, "."+agentID+".lock"), os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	defer f.Close()
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_SH); err != nil {
		return err
	}
	defer syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	fn()
	return nil
}

// ------------------------------------------------------------------ record

func EmptyBucket() map[string]int64 {
	return map[string]int64{
		"inputTokens":              0,
		"outputTokens":             0,
		"cacheReadInputTokens":     0,
		"cacheCreationInputTokens": 0,
	}
}

func EmptyStats() map[string]any {
	dates := RecentDates()
	recent := make([]map[string]any, len(dates))
	for i, d := range dates {
		recent[i] = map[string]any{"date": d, "messageCount": int64(0)}
	}
	return map[string]any{
		"todayPrompts":       int64(0),
		"todaySessions":      int64(0),
		"todayTotalTokens":   int64(0),
		"todayTokensByModel": map[string]int64{},
		"recentDays":         recent,
		"totalPrompts":       int64(0),
		"totalSessions":      int64(0),
		"activeDays":         int64(0),
		"activeDates":        []string{},
		"modelUsage":         map[string]map[string]int64{},
	}
}

func BaseRecord(agentID, name string, overrides map[string]any) map[string]any {
	rec := map[string]any{
		"schemaVersion":   1,
		"id":              agentID,
		"name":            name,
		"updatedAt":       FormatISOUTC(time.Now()),
		"ready":           false,
		"hasLocalStats":   false,
		"hasPromptStats":  true,
		"tierLabel":       "",
		"usageStatusText": "",
		"authHelpText":    "",
		"limits":          []map[string]any{},
		"limitsStale":     false,
		"limitsFetchedAt": int64(0),
	}
	for k, v := range EmptyStats() {
		rec[k] = v
	}
	for k, v := range overrides {
		rec[k] = v
	}
	return rec
}

func sanitizeFinite(v any) any {
	switch x := v.(type) {
	case float64:
		if math.IsNaN(x) || math.IsInf(x, 0) {
			return 0
		}
		return x
	case map[string]any:
		out := make(map[string]any, len(x))
		for k, val := range x {
			out[k] = sanitizeFinite(val)
		}
		return out
	case []any:
		out := make([]any, len(x))
		for i, val := range x {
			out[i] = sanitizeFinite(val)
		}
		return out
	case []map[string]any:
		out := make([]map[string]any, len(x))
		for i, m := range x {
			nm := make(map[string]any, len(m))
			for k, val := range m {
				nm[k] = sanitizeFinite(val)
			}
			out[i] = nm
		}
		return out
	case []float64:
		out := make([]float64, len(x))
		for i, f := range x {
			if math.IsNaN(f) || math.IsInf(f, 0) {
				out[i] = 0
			} else {
				out[i] = f
			}
		}
		return out
	default:
		return v
	}
}

// MarshalRecord serializes a record as compact JSON with finite-number sanitization.
func MarshalRecord(record map[string]any) ([]byte, error) {
	return json.Marshal(sanitizeFinite(record))
}

// Emit prints the compact JSON record to stdout.
func Emit(record map[string]any) {
	data, err := MarshalRecord(record)
	if err != nil {
		Warn("failed to marshal record: " + err.Error())
		return
	}
	os.Stdout.Write(append(data, '\n'))
}

// UsageRow is one counted reply or prompt from a shared store.
type UsageRow struct {
	Day          string
	Session      string
	HasSession   bool
	Provider     string
	Model        string
	InputTokens  int64
	OutputTokens int64
	CacheRead    int64
	CacheWrite   int64
	Prompts      int64
	Cost         float64
}

// Stats accumulates per-day and per-model usage totals.
type Stats struct {
	Today         string
	RecentDates   []string
	Recent        map[string]int64
	TodayPrompts  int64
	TodayTokens   int64
	TodaySessions map[string]struct{}
	TodayByModel  map[string]int64
	TotalPrompts  int64
	Sessions      map[string]struct{}
	ActiveDates   map[string]struct{}
	ModelUsage    map[string]map[string]int64
	SpendDaysList []string
	SpendCosts    map[string]float64
}

func NewStats() *Stats {
	return NewStatsForDate(time.Now())
}

func NewStatsForDate(day time.Time) *Stats {
	todayStr := DateString(day)
	recentDates := make([]string, 7)
	recent := make(map[string]int64, 7)
	for i := 0; i < 7; i++ {
		d := DateString(day.AddDate(0, 0, i-6))
		recentDates[i] = d
		recent[d] = 0
	}
	spendDays := make([]string, SpendDays)
	spendCosts := make(map[string]float64, SpendDays)
	for i := 0; i < SpendDays; i++ {
		d := DateString(day.AddDate(0, 0, i-(SpendDays-1)))
		spendDays[i] = d
		spendCosts[d] = 0
	}
	return &Stats{
		Today:         todayStr,
		RecentDates:   recentDates,
		Recent:        recent,
		TodaySessions: make(map[string]struct{}),
		TodayByModel:  make(map[string]int64),
		Sessions:      make(map[string]struct{}),
		ActiveDates:   make(map[string]struct{}),
		ModelUsage:    make(map[string]map[string]int64),
		SpendDaysList: spendDays,
		SpendCosts:    spendCosts,
	}
}

func (s *Stats) Add(day string, session string, hasSession bool, model string, input, output, cacheRead, cacheWrite, prompts int64, cost float64) {
	total := input + output + cacheRead + cacheWrite
	if total <= 0 && prompts <= 0 {
		return
	}
	if _, ok := s.SpendCosts[day]; ok {
		s.SpendCosts[day] += cost
	}
	s.TotalPrompts += prompts
	if hasSession {
		s.Sessions[session] = struct{}{}
	}
	if day != "" {
		s.ActiveDates[day] = struct{}{}
	}
	if total > 0 {
		bucket, ok := s.ModelUsage[model]
		if !ok {
			bucket = EmptyBucket()
			s.ModelUsage[model] = bucket
		}
		bucket["inputTokens"] += input
		bucket["outputTokens"] += output
		bucket["cacheReadInputTokens"] += cacheRead
		bucket["cacheCreationInputTokens"] += cacheWrite
	}
	if _, ok := s.Recent[day]; ok {
		s.Recent[day] += total
	}
	if day != "" && day == s.Today {
		s.TodayPrompts += prompts
		if hasSession {
			s.TodaySessions[session] = struct{}{}
		}
		s.TodayTokens += total
		if total > 0 {
			s.TodayByModel[model] += total
		}
	}
}

func (s *Stats) AddPrompts(day string, session string, hasSession bool, count int64) {
	s.TotalPrompts += count
	if hasSession {
		s.Sessions[session] = struct{}{}
	}
	if day != "" {
		s.ActiveDates[day] = struct{}{}
		if day == s.Today {
			s.TodayPrompts += count
			if hasSession {
				s.TodaySessions[session] = struct{}{}
			}
		}
	}
}

func (s *Stats) AddRow(row UsageRow, model string) {
	if row.InputTokens+row.OutputTokens+row.CacheRead+row.CacheWrite <= 0 {
		s.AddPrompts(row.Day, row.Session, row.HasSession, row.Prompts)
		return
	}
	s.Add(row.Day, row.Session, row.HasSession, model, row.InputTokens, row.OutputTokens, row.CacheRead, row.CacheWrite, row.Prompts, row.Cost)
}

func round4(v float64) float64 {
	return math.Round(v*10000) / 10000
}

func round6(v float64) float64 {
	return math.Round(v*1000000) / 1000000
}

func (s *Stats) Spend() map[string]any {
	days := make([]float64, len(s.SpendDaysList))
	anyNonZero := false
	sum := 0.0
	for i, d := range s.SpendDaysList {
		c := round4(s.SpendCosts[d])
		days[i] = c
		if c != 0 {
			anyNonZero = true
		}
		sum += c
	}
	if !anyNonZero {
		return nil
	}
	return map[string]any{
		"amount":    round4(sum),
		"cap":       0.0,
		"currency":  "USD",
		"days":      days,
		"estimated": true,
		"through":   s.SpendDaysList[len(s.SpendDaysList)-1],
	}
}

func (s *Stats) Snapshot() map[string]any {
	recent := make([]map[string]any, len(s.RecentDates))
	for i, d := range s.RecentDates {
		recent[i] = map[string]any{"date": d, "messageCount": s.Recent[d]}
	}
	activeDates := make([]string, 0, len(s.ActiveDates))
	for d := range s.ActiveDates {
		activeDates = append(activeDates, d)
	}
	sort.Strings(activeDates)
	return map[string]any{
		"todayPrompts":       s.TodayPrompts,
		"todaySessions":      int64(len(s.TodaySessions)),
		"todayTotalTokens":   s.TodayTokens,
		"todayTokensByModel": s.TodayByModel,
		"recentDays":         recent,
		"totalPrompts":       s.TotalPrompts,
		"totalSessions":      int64(len(s.Sessions)),
		"activeDays":         int64(len(activeDates)),
		"activeDates":        activeDates,
		"modelUsage":         s.ModelUsage,
	}
}

func (s *Stats) SnapshotWithSpend() map[string]any {
	snap := s.Snapshot()
	if sp := s.Spend(); sp != nil {
		snap["spend"] = sp
	}
	return snap
}

func MergeStats(base, extra map[string]any) map[string]any {
	merged := make(map[string]any, len(base))
	for k, v := range base {
		merged[k] = v
	}
	for _, key := range []string{"todayPrompts", "todaySessions", "todayTotalTokens", "totalPrompts", "totalSessions"} {
		merged[key] = Number(base[key]) + Number(extra[key])
	}
	combined := map[string]int64{}
	for k, v := range mapToInt64Map(base["todayTokensByModel"]) {
		combined[k] = v
	}
	for k, v := range mapToInt64Map(extra["todayTokensByModel"]) {
		combined[k] += v
	}
	merged["todayTokensByModel"] = combined

	usage := map[string]map[string]int64{}
	for m, b := range mapToModelUsage(base["modelUsage"]) {
		cp := EmptyBucket()
		for k, v := range b {
			cp[k] = v
		}
		usage[m] = cp
	}
	for m, b := range mapToModelUsage(extra["modelUsage"]) {
		target, ok := usage[m]
		if !ok {
			target = EmptyBucket()
			usage[m] = target
		}
		for k, v := range b {
			target[k] += v
		}
	}
	merged["modelUsage"] = usage

	byDate := map[string]int64{}
	for _, src := range []any{base["recentDays"], extra["recentDays"]} {
		for _, item := range sliceOfMaps(src) {
			d := Str(item["date"])
			if d != "" {
				byDate[d] += Number(item["messageCount"])
			}
		}
	}
	datesList := make([]string, 0, len(byDate))
	for d := range byDate {
		datesList = append(datesList, d)
	}
	sort.Strings(datesList)
	recent := make([]map[string]any, len(datesList))
	for i, d := range datesList {
		recent[i] = map[string]any{"date": d, "messageCount": byDate[d]}
	}
	merged["recentDays"] = recent

	dateSet := map[string]struct{}{}
	for _, d := range stringSlice(base["activeDates"]) {
		dateSet[d] = struct{}{}
	}
	for _, d := range stringSlice(extra["activeDates"]) {
		dateSet[d] = struct{}{}
	}
	activeDates := make([]string, 0, len(dateSet))
	for d := range dateSet {
		activeDates = append(activeDates, d)
	}
	sort.Strings(activeDates)
	merged["activeDates"] = activeDates
	activeDays := int64(len(activeDates))
	if n := Number(base["activeDays"]); n > activeDays {
		activeDays = n
	}
	if n := Number(extra["activeDays"]); n > activeDays {
		activeDays = n
	}
	merged["activeDays"] = activeDays
	return merged
}

func mapToInt64Map(v any) map[string]int64 {
	out := map[string]int64{}
	switch m := v.(type) {
	case map[string]int64:
		for k, val := range m {
			out[k] = val
		}
	case map[string]any:
		for k, val := range m {
			out[k] = Number(val)
		}
	}
	return out
}

func mapToModelUsage(v any) map[string]map[string]int64 {
	out := map[string]map[string]int64{}
	switch m := v.(type) {
	case map[string]map[string]int64:
		for k, b := range m {
			cp := EmptyBucket()
			for fk, fv := range b {
				cp[fk] = fv
			}
			out[k] = cp
		}
	case map[string]any:
		for k, raw := range m {
			if bm, ok := raw.(map[string]any); ok {
				cp := EmptyBucket()
				for fk, fv := range bm {
					cp[fk] = Number(fv)
				}
				out[k] = cp
			}
		}
	}
	return out
}

func sliceOfMaps(v any) []map[string]any {
	switch s := v.(type) {
	case []map[string]any:
		return s
	case []any:
		out := make([]map[string]any, 0, len(s))
		for _, item := range s {
			if m, ok := item.(map[string]any); ok {
				out = append(out, m)
			}
		}
		return out
	default:
		return nil
	}
}

func stringSlice(v any) []string {
	switch s := v.(type) {
	case []string:
		return s
	case []any:
		out := make([]string, 0, len(s))
		for _, item := range s {
			if str, ok := item.(string); ok {
				out = append(out, str)
			}
		}
		return out
	default:
		return nil
	}
}

func hasModelUsage(stats map[string]any) bool {
	switch m := stats["modelUsage"].(type) {
	case map[string]map[string]int64:
		return len(m) > 0
	case map[string]any:
		return len(m) > 0
	default:
		return false
	}
}

// ------------------------------------------------------------------ hashes

func sha1Hex16(s string) string {
	h := sha1.Sum([]byte(s))
	return hex.EncodeToString(h[:])[:16]
}

func sha256Hex16(s string) string {
	h := sha256.Sum256([]byte(s))
	return hex.EncodeToString(h[:])[:16]
}

// ------------------------------------------------------------------ JWT & accounts

func JWTClaims(token any) map[string]any {
	s, ok := token.(string)
	if !ok {
		return map[string]any{}
	}
	parts := strings.Split(s, ".")
	if len(parts) != 3 {
		return map[string]any{}
	}
	raw, err := base64.RawURLEncoding.DecodeString(parts[1])
	if err != nil {
		padded := parts[1] + strings.Repeat("=", (4-len(parts[1])%4)%4)
		raw, err = base64.URLEncoding.DecodeString(padded)
		if err != nil {
			return map[string]any{}
		}
	}
	var claims any
	if err := json.Unmarshal(raw, &claims); err != nil {
		return map[string]any{}
	}
	if m, ok := claims.(map[string]any); ok {
		return m
	}
	return map[string]any{}
}

func TokenLapsed(token string) bool {
	exp := Finite(JWTClaims(token)["exp"])
	return exp > 0 && exp <= float64(time.Now().UnixNano())/1e9
}

func AccountKey(token string) string {
	if sub := Str(JWTClaims(token)["sub"]); sub != "" {
		return sub
	}
	return token
}

func RegisteredAccounts(agentID string) []map[string]any {
	reg := ReadJSON(filepath.Join(StateHome(), "omarchy", "agents", "accounts", agentID+".json"))
	rawList, ok := reg["accounts"].([]any)
	if !ok {
		return nil
	}
	accounts := make([]map[string]any, 0, len(rawList))
	for _, item := range rawList {
		if m, ok := item.(map[string]any); ok && Str(m["id"]) != "" {
			cp := make(map[string]any, len(m)+2)
			for k, v := range m {
				cp[k] = v
			}
			accounts = append(accounts, cp)
		}
	}
	if len(accounts) < 2 {
		return nil
	}
	activeID := Str(reg["active"])
	if activeID == "" {
		activeID = Str(accounts[0]["id"])
	}
	found := false
	for _, a := range accounts {
		if Str(a["id"]) == activeID {
			found = true
			break
		}
	}
	if !found {
		activeID = Str(accounts[0]["id"])
	}
	threshold := 95
	if t, ok := parseThreshold(reg["threshold"]); ok {
		threshold = max(50, min(100, t))
	}
	for _, a := range accounts {
		a["active"] = Str(a["id"]) == activeID
		a["switch"] = map[string]any{"threshold": threshold}
	}
	return accounts
}

func parseThreshold(raw any) (int, bool) {
	switch v := raw.(type) {
	case float64:
		if math.IsNaN(v) || math.IsInf(v, 0) {
			return 0, false
		}
		return int(v), true
	case int:
		return v, true
	case int64:
		return int(v), true
	case string:
		t, err := strconv.Atoi(strings.TrimSpace(v))
		return t, err == nil
	default:
		return 0, false
	}
}

func AccountEntry(account map[string]any, limits map[string]any, plan string, extra map[string]any) map[string]any {
	label := Str(account["label"])
	if label == "" {
		label = Str(account["id"])
	}
	if plan == "" {
		plan = Str(account["plan"])
	}
	limList := sliceOfMaps(limits["limits"])
	if limList == nil {
		limList = []map[string]any{}
	}
	live, _ := limits["live"].(bool)
	retry, _ := limits["retryAdvised"].(bool)
	primary, _ := account["primary"].(bool)
	active, _ := account["active"].(bool)
	entry := map[string]any{
		"id":              account["id"],
		"label":           label,
		"email":           Str(account["email"]),
		"plan":            plan,
		"active":          active,
		"primary":         primary,
		"limits":          limList,
		"stale":           !live && len(limList) > 0,
		"fetchedAt":       Stamp(limits["fetchedAtMs"]),
		"usageStatusText": Str(limits["usageStatusText"]),
		"authHelpText":    Str(limits["authHelpText"]),
		"retryAdvised":    retry,
	}
	for k, v := range extra {
		entry[k] = v
	}
	return entry
}
