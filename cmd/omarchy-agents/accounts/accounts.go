// Package accounts manages the registry, shared homes, seating, limit alerts,
// and SSH transfer for Claude, Codex, Grok, and Gemini subscription accounts.
package accounts

import (
	"bytes"
	"cmp"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
)

// AccountError is a user-facing account operation error.
type AccountError struct {
	Msg string
}

func (e *AccountError) Error() string { return e.Msg }

func accountErr(format string, args ...any) error {
	return &AccountError{Msg: fmt.Sprintf(format, args...)}
}

// providerSpec describes a subscription account provider's layout.
type providerSpec struct {
	Name        string
	HomeEnv     string
	SharedDirs  []string
	SharedFiles []string
	CarriedKeys []string
	Seated      bool
	DesktopApp  string
	LoginFiles  []string
}

var providerOrder = []string{"claude", "codex", "grok", "agy"}

var providers = map[string]providerSpec{
	"claude": {
		Name:        "Claude",
		HomeEnv:     "CLAUDE_CONFIG_DIR",
		SharedDirs:  []string{"projects", "skills", "agents", "commands", "plugins", "hooks", "themes", "output-styles", "file-history", "todos", "plans"},
		SharedFiles: []string{"settings.json", "CLAUDE.md", "history.jsonl", "keybindings.json"},
		CarriedKeys: []string{"mcpServers", "projects", "theme", "hasCompletedOnboarding", "lastOnboardingVersion", "editorMode"},
		Seated:      true,
		DesktopApp:  "Claude",
	},
	"codex": {
		Name:        "Codex",
		HomeEnv:     "CODEX_HOME",
		SharedDirs:  []string{"sessions", "archived_sessions", "prompts", "skills", "rules", "plugins"},
		SharedFiles: []string{"config.toml", "AGENTS.md", "history.jsonl", "hooks.json"},
		DesktopApp:  "Codex",
		LoginFiles:  []string{"auth.json"},
	},
	"grok": {
		Name:        "Grok",
		HomeEnv:     "GROK_HOME",
		SharedDirs:  []string{"sessions", "skills", "agents", "plugins", "installed-plugins", "marketplace-cache", "hooks", "memory", "memory-v2", "rules", "commands", "workflows", "personas", "worktrees"},
		SharedFiles: []string{"config.toml", "AGENTS.md", "settings.json", "lsp.json", "pager.toml", "sandbox.toml", "trusted_folders.toml", "statusline.sh", "worktrees.db"},
		LoginFiles:  []string{"auth.json", "settings_cache.json"},
	},
	"agy": {
		Name:    "Gemini",
		HomeEnv: "HOME",
		Seated:  true,
	},
}

const (
	defaultThreshold = 95
	loginReceipt     = ".omarchy-login.json"
)

var reservedIDs = map[string]bool{
	"next":    true,
	"add":     true,
	"claude":  true,
	"codex":   true,
	"grok":    true,
	"agy":     true,
	"gemini":  true,
	"primary": true,
}

var (
	agyToken        = filepath.Join(".gemini", "antigravity-cli", "antigravity-oauth-token")
	agyTokens       = []string{agyToken, filepath.Join(".gemini", "antigravity-cli", "antigravity-oauth-token-unified")}
	agyKeyringUsers = []string{"antigravity", "antigravity-unified"}
)

var slugNonAlnum = regexp.MustCompile(`[^a-z0-9]+`)

// ------------------------------------------------------------------- paths

// UserHome returns $HOME or the OS user home directory.
func UserHome() string {
	if h := os.Getenv("HOME"); h != "" {
		return h
	}
	h, _ := os.UserHomeDir()
	return h
}

func userHome() string { return UserHome() }

// StateHome returns $XDG_STATE_HOME or ~/.local/state.
func StateHome() string {
	return cmp.Or(os.Getenv("XDG_STATE_HOME"), filepath.Join(UserHome(), ".local", "state"))
}

func stateRoot() string {
	return filepath.Join(StateHome(), "omarchy", "agents")
}

func accountsRoot() string {
	return filepath.Join(stateRoot(), "accounts")
}

func registryPath(provider string) string {
	return filepath.Join(accountsRoot(), provider+".json")
}

func usageRecordPath(provider string) string {
	return filepath.Join(stateRoot(), "usage", provider+".json")
}

func launchModesPath() string {
	return filepath.Join(stateRoot(), "launch-modes.json")
}

func primaryHome(provider string) string {
	if provider == "agy" {
		return userHome()
	}
	return filepath.Join(userHome(), "."+provider)
}

func accountHome(provider string, a *Account) string {
	if a.Home != "" {
		return a.Home
	}
	return primaryHome(provider)
}

func claudeAccountFile(home string) string {
	if home == primaryHome("claude") {
		return filepath.Join(userHome(), ".claude.json")
	}
	return filepath.Join(home, ".claude.json")
}

func storeHome(provider string, a *Account) string {
	if providers[provider].Seated && a.Primary {
		return filepath.Join(accountsRoot(), provider, ".primary")
	}
	return accountHome(provider, a)
}

func desktopDefaultDir(provider string) string {
	name := providers[provider].DesktopApp
	if name == "" {
		return ""
	}
	cfg := cmp.Or(os.Getenv("XDG_CONFIG_HOME"), filepath.Join(userHome(), ".config"))
	return filepath.Join(cfg, name)
}

func desktopDir(provider string, a *Account) string {
	if providers[provider].DesktopApp == "" {
		return ""
	}
	if a.Desktop != "" {
		return a.Desktop
	}
	if a.Primary {
		return ""
	}
	return filepath.Join(accountsRoot(), provider, ".desktop", a.ID)
}

func newDesktopDir(provider, baseID string, reg *Registry) string {
	root := filepath.Join(accountsRoot(), provider, ".desktop")
	taken := map[string]bool{}
	if reg != nil {
		for _, a := range reg.Accounts {
			if d := desktopDir(provider, a); d != "" {
				taken[d] = true
			}
		}
	}
	candidate := baseID
	for n := 2; ; n++ {
		p := filepath.Join(root, candidate)
		if !pathExists(p) && !taken[p] {
			return p
		}
		candidate = fmt.Sprintf("%s-%d", baseID, n)
	}
}

func removeDesktopProfile(provider, profile string) {
	if profile == "" {
		return
	}
	root := resolvePath(filepath.Join(accountsRoot(), provider, ".desktop"))
	if filepath.Dir(resolvePath(profile)) == root {
		os.RemoveAll(profile)
	}
}

func loginHome(provider string, reg *Registry, a *Account) string {
	if providers[provider].Seated {
		if a.ID == reg.seatedID() {
			return primaryHome(provider)
		}
		return storeHome(provider, a)
	}
	return accountHome(provider, a)
}

// ----------------------------------------------------------------- helpers

func pathExists(p string) bool {
	_, err := os.Stat(p)
	return err == nil
}

func pathLexists(p string) bool {
	_, err := os.Lstat(p)
	return err == nil
}

func isDir(p string) bool {
	info, err := os.Stat(p)
	return err == nil && info.IsDir()
}

// removeIfExists removes path, ignoring only os.ErrNotExist.
func removeIfExists(path string) error {
	if err := os.Remove(path); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	return nil
}

// resolvePath mirrors Python's Path.resolve(strict=False): resolves symlinks as
// far as they exist, leaving any trailing non-existent components clean and absolute.
func resolvePath(p string) string {
	abs, err := filepath.Abs(p)
	if err != nil {
		abs = filepath.Clean(p)
	}
	return resolvePathFollow(abs, 32)
}

func resolvePathFollow(p string, depth int) string {
	if depth <= 0 {
		return filepath.Clean(p)
	}
	if resolved, err := filepath.EvalSymlinks(p); err == nil {
		return resolved
	}
	cur := filepath.Clean(p)
	var tail []string
	for cur != "/" && cur != "." {
		if resolved, err := filepath.EvalSymlinks(cur); err == nil {
			parts := append([]string{resolved}, tail...)
			return filepath.Join(parts...)
		}
		if info, err := os.Lstat(cur); err == nil && info.Mode()&os.ModeSymlink != 0 {
			if target, err := os.Readlink(cur); err == nil {
				if !filepath.IsAbs(target) {
					target = filepath.Join(filepath.Dir(cur), target)
				}
				parts := append([]string{filepath.Clean(target)}, tail...)
				return resolvePathFollow(filepath.Join(parts...), depth-1)
			}
		}
		tail = append([]string{filepath.Base(cur)}, tail...)
		parent := filepath.Dir(cur)
		if parent == cur {
			break
		}
		cur = parent
	}
	return filepath.Clean(p)
}

func slug(label string) string {
	return strings.Trim(slugNonAlnum.ReplaceAllString(strings.ToLower(label), "-"), "-")
}

func labelOf(a *Account) string {
	return cmp.Or(a.Label, a.ID)
}

func pathStem(p string) string {
	base := filepath.Base(p)
	if base == "" || base == "." || base == "/" {
		return ""
	}
	i := strings.LastIndexByte(base, '.')
	if i <= 0 {
		return base
	}
	return base[:i]
}

// processStart returns the start-time field from /proc/<pid>/stat, or "" if unavailable.
func processStart(pid int) string {
	if pid <= 0 {
		return ""
	}
	raw, err := os.ReadFile(fmt.Sprintf("/proc/%d/stat", pid))
	if err != nil {
		return ""
	}
	text := string(raw)
	idx := strings.LastIndexByte(text, ')')
	if idx < 0 {
		return ""
	}
	fields := strings.Fields(text[idx+1:])
	if len(fields) <= 19 {
		return ""
	}
	return fields[19]
}

// WriteAtomicFile atomically writes data to path via a sibling temp file,
// creating parent directories with dirMode when dirMode != 0.
func WriteAtomicFile(path, tempPrefix string, data []byte, dirMode, fileMode os.FileMode, syncFile bool) error {
	dir := filepath.Dir(path)
	if dirMode != 0 {
		if err := os.MkdirAll(dir, dirMode); err != nil {
			return err
		}
	}
	f, err := os.CreateTemp(dir, tempPrefix+"*")
	if err != nil {
		return err
	}
	tmp := f.Name()
	ok := false
	defer func() {
		if !ok {
			_ = os.Remove(tmp)
		}
	}()
	if err := f.Chmod(fileMode); err != nil {
		_ = f.Close()
		return err
	}
	if _, err := f.Write(data); err != nil {
		_ = f.Close()
		return err
	}
	if syncFile {
		if err := f.Sync(); err != nil {
			_ = f.Close()
			return err
		}
	}
	if err := f.Close(); err != nil {
		return err
	}
	if err := os.Rename(tmp, path); err != nil {
		return err
	}
	ok = true
	return nil
}

func writeAtomicFile(path, tempPrefix string, data []byte) error {
	return WriteAtomicFile(path, tempPrefix, data, 0, 0o600, false)
}

// writePrivate atomically writes data with mode 0600, following symlinks so a
// dotfiles symlink stays a symlink and its target is replaced.
func writePrivate(path string, data []byte) error {
	target := resolvePath(path)
	return writeAtomicFile(target, filepath.Base(target)+".", data)
}

func marshalIndented(v any, trailingNewline bool) ([]byte, error) {
	var buf bytes.Buffer
	enc := json.NewEncoder(&buf)
	enc.SetEscapeHTML(false)
	enc.SetIndent("", "  ")
	if err := enc.Encode(v); err != nil {
		return nil, err
	}
	b := buf.Bytes()
	if !trailingNewline && len(b) > 0 && b[len(b)-1] == '\n' {
		b = b[:len(b)-1]
	}
	return b, nil
}

func marshalCompact(v any) ([]byte, error) {
	var buf bytes.Buffer
	enc := json.NewEncoder(&buf)
	enc.SetEscapeHTML(false)
	if err := enc.Encode(v); err != nil {
		return nil, err
	}
	return bytes.TrimSuffix(buf.Bytes(), []byte("\n")), nil
}

func decodeJSONStrict(raw []byte, dst any) error {
	dec := json.NewDecoder(bytes.NewReader(raw))
	dec.UseNumber()
	if err := dec.Decode(dst); err != nil {
		return err
	}
	var extra any
	if err := dec.Decode(&extra); err != io.EOF {
		if err == nil {
			return errors.New("trailing data after JSON value")
		}
		return err
	}
	return nil
}

func readJSONMap(path string) map[string]any {
	raw, err := os.ReadFile(path)
	if err != nil {
		return nil
	}
	var m map[string]any
	if err := decodeJSONStrict(raw, &m); err != nil {
		return nil
	}
	return m
}

func readRawJSONMap(path string) (map[string]json.RawMessage, error) {
	raw, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	var m map[string]json.RawMessage
	if err := json.Unmarshal(raw, &m); err != nil {
		return nil, err
	}
	if m == nil {
		return nil, errors.New("not a JSON object")
	}
	return m, nil
}

// ------------------------------------------------------------ launch modes

func launchModeKey(provider string, reg *Registry, a *Account) string {
	id := "main"
	if len(reg.Accounts) > 1 {
		id = a.ID
	}
	return provider + "/" + id
}

type orderedEntry struct {
	key string
	val json.RawMessage
}

func parseOrderedJSONObject(raw []byte) []orderedEntry {
	dec := json.NewDecoder(bytes.NewReader(raw))
	tok, err := dec.Token()
	if err != nil || tok != json.Delim('{') {
		return nil
	}
	entries := []orderedEntry{}
	indexByKey := map[string]int{}
	for dec.More() {
		kTok, err := dec.Token()
		if err != nil {
			return nil
		}
		key, ok := kTok.(string)
		if !ok {
			return nil
		}
		var val json.RawMessage
		if err := dec.Decode(&val); err != nil {
			return nil
		}
		if idx, exists := indexByKey[key]; exists {
			entries[idx].val = val
		} else {
			indexByKey[key] = len(entries)
			entries = append(entries, orderedEntry{key: key, val: val})
		}
	}
	endTok, err := dec.Token()
	if err != nil || endTok != json.Delim('}') {
		return nil
	}
	if _, err := dec.Token(); err != io.EOF {
		return nil
	}
	return entries
}

func readOrderedJSONObject(path string) []orderedEntry {
	raw, err := os.ReadFile(path)
	if err != nil {
		return nil
	}
	return parseOrderedJSONObject(raw)
}

func marshalOrderedObject(entries []orderedEntry) ([]byte, error) {
	if len(entries) == 0 {
		return []byte("{}\n"), nil
	}
	var buf bytes.Buffer
	buf.WriteString("{\n")
	for i, e := range entries {
		keyJSON, err := json.Marshal(e.key)
		if err != nil {
			return nil, err
		}
		var valBuf bytes.Buffer
		if err := json.Indent(&valBuf, e.val, "  ", "  "); err != nil {
			valBuf.Write(e.val)
		}
		buf.WriteString("  ")
		buf.Write(keyJSON)
		buf.WriteString(": ")
		buf.Write(valBuf.Bytes())
		if i+1 < len(entries) {
			buf.WriteByte(',')
		}
		buf.WriteByte('\n')
	}
	buf.WriteString("}\n")
	return buf.Bytes(), nil
}

func moveLaunchModes(moves map[string]string) {
	_ = updateLaunchModes(moves, nil)
}

// All providers and the panel share one file. Its inode changes on every
// write, so take a separate lock after any provider lock.
func updateLaunchModes(moves map[string]string, updates []orderedEntry) error {
	lock, err := lockAccountFile("launch-modes")
	if err != nil {
		return err
	}
	defer lock.Close()

	path := launchModesPath()
	raw, err := os.ReadFile(path)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	entries := parseOrderedJSONObject(raw)
	if err == nil && entries == nil {
		return errors.New("invalid launch modes")
	}
	var kept []orderedEntry
	for _, e := range entries {
		if newKey, ok := moves[e.key]; ok && e.key != newKey {
			updates = append(updates, orderedEntry{key: newKey, val: e.val})
		} else {
			kept = append(kept, e)
		}
	}
	if len(updates) == 0 {
		return nil
	}
	for _, t := range updates {
		if t.key == "" {
			continue
		}
		replaced := false
		for i := range kept {
			if kept[i].key == t.key {
				kept[i].val = t.val
				replaced = true
				break
			}
		}
		if !replaced {
			kept = append(kept, t)
		}
	}
	encoded, err := marshalOrderedObject(kept)
	if err != nil {
		return err
	}
	return writeAtomicFile(path, filepath.Base(path)+".", encoded)
}

func updateLaunchModeKey(oldKey, newKey string) {
	moveLaunchModes(map[string]string{oldKey: newKey})
}

func expandLaunchModeKey(provider string, first *Account) {
	if first.ID != "main" {
		updateLaunchModeKey(provider+"/main", provider+"/"+first.ID)
	}
}

// ----------------------------------------------------------------- i18n & notify

// tr translates via omarchy-i18n, falling back to english with %1..%N substitution.
func tr(lookup, english string, args ...any) string {
	fields := strings.Fields(lookup)
	key := ""
	if len(fields) >= 2 {
		key = fields[1]
	}
	values := make([]string, len(args))
	for i, a := range args {
		values[i] = fmt.Sprint(a)
	}
	text := ""
	if key != "" {
		cmdArgs := append([]string{key}, values...)
		if out, err := exec.Command("omarchy-i18n", cmdArgs...).Output(); err == nil {
			text = string(out)
		}
	}
	if text == "" || text == key {
		text = english
		for i := len(values); i >= 1; i-- {
			text = strings.ReplaceAll(text, "%"+strconv.Itoa(i), values[i-1])
		}
	}
	return text
}

func notify(provider, title, body string, action []string) {
	cmdArgs := []string{"--app-name", "Omarchy Agents", "-g", "󰚩"}
	if out, err := exec.Command("omarchy-agent-logo", provider).Output(); err == nil {
		if logo := strings.TrimSpace(string(out)); logo != "" {
			cmdArgs = append(cmdArgs, "--image", logo)
		}
	}
	cmdArgs = append(cmdArgs, title, body)
	if len(action) > 0 {
		cmdArgs = append(cmdArgs, "--exec")
		cmdArgs = append(cmdArgs, action...)
	}
	_ = exec.Command("omarchy-notification-send", cmdArgs...).Run()
}

func validProvider(p string) bool {
	return slices.Contains(providerOrder, p)
}

func providerArg(args []string) (string, error) {
	if len(args) == 0 || !validProvider(args[0]) {
		return "", accountErr("Name a provider: claude, codex, grok, or agy")
	}
	return args[0], nil
}
