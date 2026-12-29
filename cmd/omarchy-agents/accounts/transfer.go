package accounts

import (
	"bytes"
	"crypto/rand"
	_ "embed"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"io/fs"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"syscall"
)

//go:embed fallback_backend.py
var fallbackBackendPy string

//go:embed fallback_receiver.py
var fallbackReceiverPy string

const (
	maxTransferStream     = 8 * 1024 * 1024
	maxTransferBundle     = maxTransferStream + 1024*1024
	preservedBackupMarker = "PRESERVED"
)

var transferProviderOrder = []string{"claude", "codex", "grok"}

var transferFiles = map[string][]string{
	"claude": {".credentials.json", ".claude.json"},
	"codex":  {"auth.json"},
	"grok":   {"auth.json", "settings_cache.json"},
}

var (
	transferIDRe    = regexp.MustCompile(`^[a-z0-9]+(?:-[a-z0-9]+)*$`)
	backupFileRe    = regexp.MustCompile(`^\.account-copy-(\d+)-(\d+)-`)
	shlexSafeRe     = regexp.MustCompile(`^[a-zA-Z0-9_@%+=:,./-]+$`)
	interpreterBins = map[string]bool{
		"node": true, "nodejs": true, "bun": true, "bash": true, "sh": true, "python": true, "python3": true,
	}
)

var receiverBootstrap = strings.ReplaceAll(`import io, json, os, pathlib, shutil, subprocess, sys, types
raw = sys.stdin.buffer.read(__MAX_BUNDLE__ + 1)
if len(raw) > __MAX_BUNDLE__:
  sys.exit("Account copy failed: receiver bundle is too large")
try:
  bundle = json.loads(raw)
except (ValueError, UnicodeError):
  sys.exit("Account copy failed: invalid receiver bundle")
if not isinstance(bundle, dict) or bundle.get("version") != 1 or not all(isinstance(bundle.get(k), str) for k in ("backend", "receiver")):
  sys.exit("Account copy failed: invalid receiver bundle")
installed = shutil.which("omarchy-agent-account-transfer")
use_installed = bool(installed)
local_backend = None
if installed and (bundle.get("accounts") or {}).get("namePolicy") == "source":
  probe = subprocess.run([installed, "capabilities"], stdin=subprocess.DEVNULL, capture_output=True)
  try:
    capabilities = json.loads(probe.stdout) if probe.returncode == 0 else {}
  except ValueError:
    capabilities = {}
  use_installed = isinstance(capabilities, dict) and capabilities.get("sourceNames") is True
  if not use_installed:
    root = os.environ.get("OMARCHY_PATH")
    local_backend = pathlib.Path(root) / "bin/omarchy-agent-account-state" if root else None
    if local_backend is None or not local_backend.is_file():
      sys.exit("Account copy failed: destination account backend is unavailable")
if use_installed:
  result = subprocess.run([installed, "import", *sys.argv[1:]], input=json.dumps(bundle.get("accounts")).encode())
  sys.exit(result.returncode)
for name, field in (("_omarchy_account_state", "backend"), ("_omarchy_account_transfer", "receiver")):
  module = types.ModuleType(name)
  module.__file__ = "<omarchy-account-copy>"
  sys.modules[name] = module
  source = local_backend.read_text() if field == "backend" and local_backend else bundle[field]
  exec(compile(source, module.__file__, "exec"), module.__dict__)
sys.stdin = io.TextIOWrapper(io.BytesIO(json.dumps(bundle.get("accounts")).encode()))
sys.exit(module.main(["import", *sys.argv[1:]]))
`, "__MAX_BUNDLE__", strconv.Itoa(maxTransferBundle))

func shlexQuote(s string) string {
	if s == "" {
		return "''"
	}
	if shlexSafeRe.MatchString(s) {
		return s
	}
	return "'" + strings.ReplaceAll(s, "'", `'"'"'`) + "'"
}

func isTransferFileAllowed(provider, name string) bool {
	for _, f := range transferFiles[provider] {
		if f == name {
			return true
		}
	}
	return false
}

func transferFilePath(provider, home, name string) string {
	if provider == "claude" && name == ".claude.json" {
		return claudeAccountFile(home)
	}
	return filepath.Join(home, name)
}

func readCompactJSONObject(path string) (json.RawMessage, int) {
	raw, err := os.ReadFile(path)
	if err != nil {
		return nil, 0
	}
	entries := parseOrderedJSONObject(raw)
	if entries == nil {
		return nil, 0
	}
	var buf bytes.Buffer
	if err := json.Compact(&buf, raw); err != nil {
		return nil, 0
	}
	return json.RawMessage(buf.Bytes()), len(entries)
}

func transferLoginFiles(provider, home string) map[string]json.RawMessage {
	if provider == "claude" {
		ident := mapField(readJSONMap(claudeAccountFile(home)), "oauthAccount")
		cred := mapField(readJSONMap(filepath.Join(home, ".credentials.json")), "claudeAiOauth")
		if len(ident) > 0 && len(cred) > 0 {
			identBytes, err1 := marshalCompact(map[string]any{"oauthAccount": ident})
			credBytes, err2 := marshalCompact(map[string]any{"claudeAiOauth": cred})
			if err1 == nil && err2 == nil {
				return map[string]json.RawMessage{
					".claude.json":      identBytes,
					".credentials.json": credBytes,
				}
			}
		}
		return nil
	}
	files := map[string]json.RawMessage{}
	authLen := 0
	for _, name := range transferFiles[provider] {
		if raw, n := readCompactJSONObject(filepath.Join(home, name)); raw != nil {
			files[name] = raw
			if name == "auth.json" {
				authLen = n
			}
		}
	}
	if authLen == 0 {
		return nil
	}
	return files
}

func savedCredentials(provider, home string) bool {
	name := "auth.json"
	if provider == "claude" {
		name = ".credentials.json"
	}
	return len(readJSONMap(filepath.Join(home, name))) > 0
}

type transferAccountEntry struct {
	ID        string                     `json:"id"`
	Label     string                     `json:"label"`
	Primary   bool                       `json:"primary"`
	AccountID string                     `json:"accountId"`
	Files     map[string]json.RawMessage `json:"files"`
}

type transferProviderPayload struct {
	Active    string                 `json:"active"`
	Switch    string                 `json:"switch"`
	Threshold int                    `json:"threshold"`
	Accounts  []transferAccountEntry `json:"accounts"`
}

type transferPayload struct {
	Version    int                                `json:"version"`
	NamePolicy string                             `json:"namePolicy"`
	Providers  map[string]transferProviderPayload `json:"providers"`
}

func exportAccounts(provs []string) (*transferPayload, error) {
	payload := &transferPayload{
		Version:    1,
		NamePolicy: "source",
		Providers:  map[string]transferProviderPayload{},
	}
	for _, provider := range provs {
		if _, ok := transferFiles[provider]; !ok {
			return nil, accountErr("Unknown subscription provider: %s", provider)
		}
		reg := loadRegistry(provider)
		var entries []transferAccountEntry
		for _, a := range reg.Accounts {
			home := loginHome(provider, reg, a)
			found := identity(provider, home)
			files := transferLoginFiles(provider, home)
			if found.AccountID != "" && len(files) > 0 {
				entries = append(entries, transferAccountEntry{
					ID:        a.ID,
					Label:     a.Label,
					Primary:   a.Primary,
					AccountID: found.AccountID,
					Files:     files,
				})
			}
		}
		if len(entries) > 0 {
			act := entries[0].ID
			for _, e := range entries {
				if e.ID == reg.Active {
					act = reg.Active
					break
				}
			}
			payload.Providers[provider] = transferProviderPayload{
				Active:    act,
				Switch:    "manual",
				Threshold: reg.Threshold,
				Accounts:  entries,
			}
		}
	}
	if len(payload.Providers) == 0 {
		return nil, accountErr("No signed-in subscription accounts to copy")
	}
	return payload, nil
}

func strictJSONInt(v any) (int, bool) {
	num, ok := v.(json.Number)
	if !ok {
		return 0, false
	}
	s := num.String()
	if strings.ContainsAny(s, ".eE") {
		return 0, false
	}
	n, err := strconv.Atoi(s)
	if err != nil {
		return 0, false
	}
	return n, true
}

func decodeObjectBytes(raw json.RawMessage) (map[string]json.RawMessage, bool) {
	trimmed := bytes.TrimSpace(raw)
	if len(trimmed) == 0 || trimmed[0] != '{' {
		return nil, false
	}
	var m map[string]json.RawMessage
	if err := json.Unmarshal(trimmed, &m); err != nil || m == nil {
		return nil, false
	}
	return m, true
}

func decodeArrayField(m map[string]json.RawMessage, key string) ([]json.RawMessage, bool) {
	raw, ok := m[key]
	if !ok {
		return nil, false
	}
	trimmed := bytes.TrimSpace(raw)
	if len(trimmed) == 0 || trimmed[0] != '[' {
		return nil, false
	}
	var list []json.RawMessage
	if err := json.Unmarshal(trimmed, &list); err != nil {
		return nil, false
	}
	return list, true
}

func decodeAnyField(m map[string]json.RawMessage, key string) any {
	raw, ok := m[key]
	if !ok {
		return nil
	}
	var v any
	if err := decodeJSONStrict(raw, &v); err != nil {
		return nil
	}
	return v
}

func parseAndValidateTransfer(raw []byte) (map[string]transferProviderPayload, error) {
	var topRaw json.RawMessage
	if err := decodeJSONStrict(raw, &topRaw); err != nil {
		return nil, err
	}
	payload, ok := decodeObjectBytes(topRaw)
	if !ok {
		return nil, accountErr("Unsupported account transfer stream")
	}
	ver, ok := strictJSONInt(decodeAnyField(payload, "version"))
	if !ok || ver != 1 {
		return nil, accountErr("Unsupported account transfer stream")
	}
	rawProviders, ok := decodeObjectBytes(payload["providers"])
	if !ok {
		return nil, accountErr("Unsupported account transfer stream")
	}
	parsed := map[string]transferProviderPayload{}
	for provider, rv := range rawProviders {
		if _, ok := transferFiles[provider]; !ok {
			return nil, accountErr("Invalid account transfer provider")
		}
		regMap, ok := decodeObjectBytes(rv)
		if !ok {
			return nil, accountErr("Invalid account transfer provider")
		}
		rawAccs, ok := decodeArrayField(regMap, "accounts")
		if !ok || len(rawAccs) == 0 {
			return nil, accountErr("Invalid account transfer provider")
		}
		act, ok := decodeAnyField(regMap, "active").(string)
		if !ok {
			return nil, accountErr("Invalid account transfer preferences")
		}
		thresh, ok := strictJSONInt(decodeAnyField(regMap, "threshold"))
		if !ok || thresh < 50 || thresh > 100 {
			return nil, accountErr("Invalid account transfer preferences")
		}

		ids := map[string]bool{}
		identities := map[string]bool{}
		entries := make([]transferAccountEntry, 0, len(rawAccs))
		for _, item := range rawAccs {
			em, ok := decodeObjectBytes(item)
			if !ok {
				return nil, accountErr("Invalid account transfer identity")
			}
			id, ok1 := decodeAnyField(em, "id").(string)
			label, ok2 := decodeAnyField(em, "label").(string)
			accountID, ok3 := decodeAnyField(em, "accountId").(string)
			if !ok1 || !ok2 || !ok3 || id == "" || label == "" || accountID == "" {
				return nil, accountErr("Invalid account transfer identity")
			}
			if !transferIDRe.MatchString(id) || id == "next" || id == "add" || id == "primary" || id == provider {
				return nil, accountErr("Invalid account transfer ID")
			}
			primary, ok := decodeAnyField(em, "primary").(bool)
			if !ok || ids[id] {
				return nil, accountErr("Invalid account transfer account")
			}
			if identities[accountID] {
				return nil, accountErr("Duplicate account transfer identity")
			}
			identities[accountID] = true
			ids[id] = true

			rawFiles, ok := decodeObjectBytes(em["files"])
			if !ok || len(rawFiles) == 0 {
				return nil, accountErr("Invalid account transfer files")
			}
			files := map[string]json.RawMessage{}
			fileObjs := map[string]map[string]json.RawMessage{}
			for fname, fraw := range rawFiles {
				if !isTransferFileAllowed(provider, fname) {
					return nil, accountErr("Invalid account transfer files")
				}
				fobj, ok := decodeObjectBytes(fraw)
				if !ok {
					return nil, accountErr("Invalid account transfer files")
				}
				var compact bytes.Buffer
				if err := json.Compact(&compact, fraw); err != nil {
					return nil, accountErr("Invalid account transfer files")
				}
				files[fname] = json.RawMessage(compact.Bytes())
				fileObjs[fname] = fobj
			}
			if provider == "claude" {
				cj, hasCJ := fileObjs[".claude.json"]
				cr, hasCR := fileObjs[".credentials.json"]
				if len(files) != 2 || !hasCJ || !hasCR || len(cj) != 1 || len(cr) != 1 {
					return nil, accountErr("Invalid Claude account transfer fields")
				}
				if _, ok := decodeObjectBytes(cj["oauthAccount"]); !ok {
					return nil, accountErr("Invalid Claude account transfer fields")
				}
				if _, ok := decodeObjectBytes(cr["claudeAiOauth"]); !ok {
					return nil, accountErr("Invalid Claude account transfer fields")
				}
			}
			entries = append(entries, transferAccountEntry{
				ID:        id,
				Label:     label,
				Primary:   primary,
				AccountID: accountID,
				Files:     files,
			})
		}
		if !ids[act] {
			return nil, accountErr("Invalid active account in transfer")
		}
		parsed[provider] = transferProviderPayload{
			Active:    act,
			Threshold: thresh,
			Accounts:  entries,
		}
	}
	return parsed, nil
}

func writeTransferJSON(path string, data any) error {
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		return err
	}
	prefix := fmt.Sprintf(".account-copy-%d-%s-", os.Getpid(), processStart(os.Getpid()))
	encoded, err := marshalCompact(data)
	if err != nil {
		return err
	}
	return writeAtomicFile(path, prefix, encoded)
}

func cleanupTransfers(parent string) {
	matches, err := fs.Glob(os.DirFS(parent), ".account-copy-*")
	if err != nil {
		return
	}
	for _, name := range matches {
		path := filepath.Join(parent, name)
		info, err := os.Lstat(path)
		if err != nil || info.Mode()&os.ModeSymlink != 0 {
			continue
		}
		if info.IsDir() {
			if pathLexists(filepath.Join(path, preservedBackupMarker)) {
				continue
			}
			owner := readJSONMap(filepath.Join(path, "owner.json"))
			pid := parseIntLoose(owner["pid"], 0)
			started := strField(owner, "started")
			if pid != 0 && started != "" && processStart(pid) != started {
				_ = os.RemoveAll(path)
			}
		} else if m := backupFileRe.FindStringSubmatch(filepath.Base(path)); len(m) == 3 {
			if pid, err := strconv.Atoi(m[1]); err == nil && processStart(pid) != m[2] {
				_ = os.Remove(path)
			}
		}
	}
}

func transferHomeInUse(provider, home string) bool {
	if homeInUse(provider, home) {
		return true
	}
	if home != primaryHome(provider) {
		return false
	}
	homeKey := []byte(providers[provider].HomeEnv + "=")
	pinnedKey := []byte("OMARCHY_AGENT_" + strings.ToUpper(provider) + "_HOME=")
	resolvedHome := resolvePath(home)

	for _, pid := range procPIDs() {
		procDir := fmt.Sprintf("/proc/%d", pid)
		envRaw, err := os.ReadFile(filepath.Join(procDir, "environ"))
		if err != nil {
			continue
		}
		commRaw, err := os.ReadFile(filepath.Join(procDir, "comm"))
		if err != nil {
			continue
		}
		cmdRaw, err := os.ReadFile(filepath.Join(procDir, "cmdline"))
		if err != nil {
			continue
		}
		envEntries := bytes.Split(envRaw, []byte{0})
		pinned := false
		configured := ""
		selectedPin := ""
		procHome := ""
		for _, entry := range envEntries {
			if bytes.HasPrefix(entry, pinnedKey) {
				pinned = true
				if selectedPin == "" {
					selectedPin = string(entry[len(pinnedKey):])
				}
			}
			if configured == "" && bytes.HasPrefix(entry, homeKey) {
				configured = string(entry[len(homeKey):])
			}
			if procHome == "" && bytes.HasPrefix(entry, []byte("HOME=")) {
				procHome = string(entry[5:])
			}
		}

		command := strings.TrimSpace(string(commRaw))
		argv := bytes.Split(cmdRaw, []byte{0})
		var names []string
		for i := 0; i < len(argv) && i < 2; i++ {
			if len(argv[i]) > 0 {
				names = append(names, filepath.Base(string(argv[i])))
			}
		}
		native := command == provider
		if !native {
			for _, name := range names {
				if name == provider || (strings.HasPrefix(name, provider+"-") && !strings.Contains(name, "sandbox")) {
					native = true
					break
				}
			}
		}
		interpreter := len(names) > 0 && (interpreterBins[names[0]] || strings.HasPrefix(names[0], "python3."))
		script := false
		if interpreter && len(argv) > 1 && len(argv[1]) > 0 {
			for _, part := range strings.Split(filepath.Clean(string(argv[1])), string(filepath.Separator)) {
				if part == provider {
					script = true
					break
				}
			}
		}
		if !pinned && !native && !script {
			continue
		}
		selected := configured
		if selected == "" {
			selected = selectedPin
		}
		if selected == "" {
			selected = filepath.Join(procHome, "."+provider)
		}
		if resolvePath(selected) == resolvedHome {
			return true
		}
	}
	return false
}

func uniqueLabel(reg *Registry, label string) string {
	candidate := label
	for suffix := 2; ; suffix++ {
		taken := false
		for _, a := range reg.Accounts {
			if a.Label == candidate {
				taken = true
				break
			}
		}
		if !taken {
			return candidate
		}
		candidate = fmt.Sprintf("%s %d", label, suffix)
	}
}

func randomHex16() string {
	var b [16]byte
	_, _ = rand.Read(b[:])
	return hex.EncodeToString(b[:])
}

type copiedPair struct {
	entry   transferAccountEntry
	account *Account
}

func matchSourceNames(provider string, reg *Registry, copied []copiedPair) {
	act := activeAccount(reg)
	var seated *Account
	if reg.Seated != nil {
		seated = findAccount(reg, *reg.Seated)
	}
	copiedSet := map[*Account]bool{}
	sourceIDs := map[string]bool{}
	sourceLabels := map[string]bool{}
	for _, p := range copied {
		copiedSet[p.account] = true
		sourceIDs[p.entry.ID] = true
		sourceLabels[p.entry.Label] = true
	}
	for _, a := range reg.Accounts {
		if d := desktopDir(provider, a); d != "" {
			a.Desktop = d
		}
	}
	for _, p := range copied {
		p.account.ID = "copy-name-" + randomHex16()
		p.account.Label = p.entry.Label
	}
	for _, a := range reg.Accounts {
		if copiedSet[a] {
			continue
		}
		if sourceLabels[a.Label] {
			a.Label = uniqueLabel(reg, a.Label)
		}
		if sourceIDs[a.ID] {
			base := slug(a.Label)
			if base == "" {
				base = "account"
			}
			candidate := base
			for suffix := 2; ; suffix++ {
				clash := sourceIDs[candidate] || reservedIDs[candidate]
				if !clash {
					for _, other := range reg.Accounts {
						if other != a && other.ID == candidate {
							clash = true
							break
						}
					}
				}
				if !clash {
					break
				}
				candidate = fmt.Sprintf("%s-%d", base, suffix)
			}
			a.ID = candidate
		}
	}
	for _, p := range copied {
		p.account.ID = p.entry.ID
	}
	reg.Active = act.ID
	if seated != nil {
		reg.setSeated(seated.ID)
	}
}

type backupEntry struct {
	path     string
	original string // "" if path didn't exist before import
	dir      string // backup directory containing original ("" when original == "")
}

func importProvider(provider string, incoming transferProviderPayload, replace bool) ([]string, error) {
	recoverProvider(provider)

	var backups []backupEntry
	backedUp := map[string]bool{}
	var backupDirs []string
	var created []string
	createdSet := map[string]bool{}

	type importResult struct {
		action  string
		account *Account
	}
	var results []importResult
	var copied []copiedPair

	err := withLock(provider, false, func(reg *Registry) (retErr error) {
		committed := false
		defer func() {
			if committed {
				return
			}
			for _, home := range created {
				_ = os.RemoveAll(home)
			}
			preservedSet := map[string]bool{}
			var preserved []string
			var rollbackErrs []error
			for _, b := range backups {
				if b.original == "" {
					if err := removeIfExists(b.path); err != nil {
						rollbackErrs = append(rollbackErrs, fmt.Errorf("remove %s: %w", b.path, err))
					}
					continue
				}
				if err := os.Rename(b.original, b.path); err != nil {
					if b.dir != "" && !preservedSet[b.dir] {
						preservedSet[b.dir] = true
						preserved = append(preserved, b.dir)
						if err := os.WriteFile(filepath.Join(b.dir, preservedBackupMarker), []byte("rollback failed\n"), 0o600); err != nil {
							rollbackErrs = append(rollbackErrs, fmt.Errorf("mark preserved backup %s: %w", b.dir, err))
						}
						if err := removeIfExists(filepath.Join(b.dir, "owner.json")); err != nil {
							rollbackErrs = append(rollbackErrs, fmt.Errorf("detach owner of preserved backup %s: %w", b.dir, err))
						}
					}
					rollbackErrs = append(rollbackErrs, fmt.Errorf("restore %s from %s: %w", b.path, b.original, err))
				}
			}
			for _, folder := range backupDirs {
				if !preservedSet[folder] {
					_ = os.RemoveAll(folder)
				}
			}
			if len(rollbackErrs) > 0 {
				var rbErr error
				if len(preserved) > 0 {
					rbErr = fmt.Errorf("rollback failed; preserved backup(s) at %s: %w", strings.Join(preserved, ", "), errors.Join(rollbackErrs...))
				} else {
					rbErr = fmt.Errorf("rollback failed: %w", errors.Join(rollbackErrs...))
				}
				retErr = errors.Join(retErr, rbErr)
			}
		}()

		if err := settle(provider, reg); err != nil {
			return err
		}
		type modePair struct {
			account *Account
			key     string
		}
		modeKeys := make([]modePair, 0, len(reg.Accounts))
		for _, a := range reg.Accounts {
			modeKeys = append(modeKeys, modePair{a, launchModeKey(provider, reg, a)})
		}
		for _, a := range reg.Accounts {
			lh := loginHome(provider, reg, a)
			for _, name := range transferFiles[provider] {
				cleanupTransfers(filepath.Dir(transferFilePath(provider, lh, name)))
			}
		}
		wasEmpty := true
		for _, a := range reg.Accounts {
			lh := loginHome(provider, reg, a)
			if identity(provider, lh).AccountID != "" && len(transferLoginFiles(provider, lh)) > 0 {
				wasEmpty = false
				break
			}
		}

		for _, entry := range incoming.Accounts {
			var existing *Account
			for _, a := range reg.Accounts {
				if identity(provider, loginHome(provider, reg, a)).AccountID == entry.AccountID {
					existing = a
					break
				}
			}
			if existing != nil && len(transferLoginFiles(provider, loginHome(provider, reg, existing))) > 0 && !replace {
				copied = append(copied, copiedPair{entry, existing})
				results = append(results, importResult{"kept", existing})
				continue
			}
			var primary *Account
			for _, a := range reg.Accounts {
				if a.Primary {
					primary = a
					break
				}
			}
			if existing == nil && entry.Primary && primary != nil && !savedCredentials(provider, loginHome(provider, reg, primary)) {
				existing = primary
			}
			var account *Account
			var home string
			if existing != nil {
				home = loginHome(provider, reg, existing)
				if !pathExists(home) {
					if _, err := prepareStore(provider, existing); err != nil {
						return err
					}
				}
				if transferHomeInUse(provider, home) {
					return accountErr("Quit the running %s sessions for %s before replacing its login", providers[provider].Name, existing.Label)
				}
				account = existing
				if wasEmpty && account.Primary {
					account.Label = entry.Label
				}
			} else {
				label := entry.Label
				accountID := uniqueID(provider, reg, label, nil)
				home = filepath.Join(accountsRoot(), provider, accountID)
				if err := os.MkdirAll(home, 0o700); err != nil {
					return err
				}
				created = append(created, home)
				createdSet[home] = true
				if err := linkShared(provider, home); err != nil {
					return err
				}
				if err := carrySettings(provider, home); err != nil {
					return err
				}
				account = &Account{ID: accountID, Label: label, Home: home, Primary: false}
				if providers[provider].DesktopApp != "" {
					account.Desktop = newDesktopDir(provider, accountID, reg)
				}
				reg.Accounts = append(reg.Accounts, account)
				receiptEntry := account.clone()
				receiptEntry.AccountID = entry.AccountID
				if err := writeReceipt(home, &loginReceiptData{
					Label:   label,
					Owner:   os.Getpid(),
					Started: processStart(os.Getpid()),
					Entry:   receiptEntry,
				}); err != nil {
					return err
				}
			}

			for name, data := range entry.Files {
				path := transferFilePath(provider, home, name)
				if !backedUp[path] && !createdSet[home] {
					backedUp[path] = true
					if pathExists(path) {
						folder, err := os.MkdirTemp(filepath.Dir(path), ".account-copy-backup-*")
						if err != nil {
							return err
						}
						backupDirs = append(backupDirs, folder)
						if err := writeTransferJSON(filepath.Join(folder, "owner.json"), map[string]any{
							"pid":     os.Getpid(),
							"started": processStart(os.Getpid()),
						}); err != nil {
							return err
						}
						backup := filepath.Join(folder, "original")
						if err := copyFileWithMode(path, backup); err != nil {
							return err
						}
						if err := os.Chmod(backup, 0o600); err != nil {
							return err
						}
						backups = append(backups, backupEntry{path: path, original: backup, dir: folder})
					} else {
						backups = append(backups, backupEntry{path: path})
					}
				}
				var toWrite any = data
				if provider == "claude" {
					current, err := readRawJSONMap(path)
					if err != nil {
						current = map[string]json.RawMessage{}
					}
					var incomingFields map[string]json.RawMessage
					if err := json.Unmarshal(data, &incomingFields); err != nil {
						return err
					}
					for k, v := range incomingFields {
						current[k] = v
					}
					toWrite = current
				}
				if err := writeTransferJSON(path, toWrite); err != nil {
					return err
				}
			}

			found := identity(provider, home)
			if found.AccountID != entry.AccountID || len(transferLoginFiles(provider, home)) == 0 {
				return accountErr("Transferred credentials do not match their account identity")
			}
			if !account.Primary && home != primaryHome(provider) {
				if err := linkShared(provider, home); err != nil {
					return err
				}
				if err := carrySettings(provider, home); err != nil {
					return err
				}
			}
			account.applyIdentity(found)
			copied = append(copied, copiedPair{entry, account})
			results = append(results, importResult{"copied", account})
		}

		matchSourceNames(provider, reg, copied)
		mapped := map[string]string{}
		for _, p := range copied {
			mapped[p.entry.ID] = p.account.ID
		}
		if wasEmpty {
			if id, ok := mapped[incoming.Active]; ok {
				reg.Active = id
			}
			reg.Threshold = max(50, min(100, incoming.Threshold))
		}
		reg.Alert = ""
		if err := saveRegistry(provider, reg); err != nil {
			return err
		}
		committed = true
		if len(modeKeys) > 0 {
			moves := map[string]string{}
			for _, mk := range modeKeys {
				moves[mk.key] = launchModeKey(provider, reg, mk.account)
			}
			moveLaunchModes(moves)
		}
		return nil
	})
	if err != nil {
		return nil, err
	}
	for _, home := range created {
		_ = os.Remove(filepath.Join(home, loginReceipt))
	}
	for _, folder := range backupDirs {
		_ = os.RemoveAll(folder)
	}
	lines := make([]string, 0, len(results))
	provName := providers[provider].Name
	for _, r := range results {
		if r.action == "kept" {
			lines = append(lines, fmt.Sprintf("%s: kept %s (already present)", provName, r.account.Label))
		} else {
			lines = append(lines, fmt.Sprintf("%s: copied %s (%s)", provName, r.account.Label, r.account.Email))
		}
	}
	return lines, nil
}

func readPythonScriptOrFallback(path, fallback string) string {
	if path != "" {
		if raw, err := os.ReadFile(path); err == nil && bytes.HasPrefix(raw, []byte("#!/usr/bin/python")) {
			return string(raw)
		}
	}
	return fallback
}

// RunTransfer implements the omarchy-agent-account-transfer CLI.
func RunTransfer(args []string) int {
	if err := dispatchTransfer(args); err != nil {
		fmt.Fprintf(os.Stderr, "Account copy failed: %v\n", err)
		return 1
	}
	return 0
}

func dispatchTransfer(args []string) error {
	if len(args) == 1 && args[0] == "capabilities" {
		return printJSON(map[string]any{"streamVersion": 1, "sourceNames": true})
	}
	if len(args) >= 1 && args[0] == "receiver-command" && (len(args) == 1 || (len(args) == 2 && args[1] == "--replace")) {
		command := "/usr/bin/python3 -I -c " + shlexQuote(receiverBootstrap)
		if len(args) == 2 && args[1] == "--replace" {
			command += " --replace"
		}
		command = ". /etc/profile.d/omarchy.sh 2>/dev/null; exec " + command
		fmt.Println("/bin/bash --noprofile --norc -p -c " + shlexQuote(command))
		return nil
	}
	if len(args) >= 1 && (args[0] == "export" || args[0] == "bundle") {
		provs := args[1:]
		if len(provs) == 0 {
			provs = transferProviderOrder
		}
		payload, err := exportAccounts(provs)
		if err != nil {
			return err
		}
		streamBytes, err := marshalCompact(payload)
		if err != nil {
			return err
		}
		if len(streamBytes) > maxTransferStream {
			return accountErr("Account transfer stream is too large")
		}
		if args[0] == "export" {
			fmt.Println(string(streamBytes))
			return nil
		}
		omarchyPath := os.Getenv("OMARCHY_PATH")
		backendPath := ""
		receiverPath := ""
		if omarchyPath != "" {
			backendPath = filepath.Join(omarchyPath, "bin", "omarchy-agent-account-state")
			receiverPath = filepath.Join(omarchyPath, "bin", "omarchy-agent-account-transfer")
		}
		bundle := map[string]any{
			"version":  1,
			"backend":  readPythonScriptOrFallback(backendPath, fallbackBackendPy),
			"receiver": readPythonScriptOrFallback(receiverPath, fallbackReceiverPy),
			"accounts": payload,
		}
		bundleBytes, err := marshalCompact(bundle)
		if err != nil {
			return err
		}
		if len(bundleBytes) > maxTransferBundle {
			return accountErr("Account transfer stream is too large")
		}
		fmt.Println(string(bundleBytes))
		return nil
	}
	if len(args) >= 1 && args[0] == "import" && (len(args) == 1 || (len(args) == 2 && args[1] == "--replace")) {
		replace := len(args) == 2 && args[1] == "--replace"
		raw, err := io.ReadAll(io.LimitReader(os.Stdin, maxTransferStream+1))
		if err != nil {
			return err
		}
		if len(raw) > maxTransferStream {
			return accountErr("Account transfer stream is too large")
		}
		parsed, err := parseAndValidateTransfer(raw)
		if err != nil {
			return err
		}
		var imported []string
		defer func() {
			if len(imported) == 0 {
				return
			}
			cmdArgs := append([]string{"--force", "--limits-only"}, imported...)
			cmd := exec.Command("omarchy-agent-usage-update", cmdArgs...)
			cmd.Stdin = nil
			cmd.Stdout = nil
			cmd.Stderr = nil
			cmd.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
			if err := cmd.Start(); err != nil {
				fmt.Fprintf(os.Stderr, "Accounts copied, but usage refresh could not start: %v\n", err)
			}
		}()
		// Deterministic provider order when importing multiple providers.
		for _, provider := range transferProviderOrder {
			incoming, ok := parsed[provider]
			if !ok {
				continue
			}
			lines, err := importProvider(provider, incoming, replace)
			if err != nil {
				return err
			}
			for _, line := range lines {
				fmt.Println(line)
			}
			imported = append(imported, provider)
		}
		return nil
	}
	return accountErr("Usage: omarchy-agent-account-transfer <capabilities|export|bundle|receiver-command|import> [--replace] [claude|codex|grok...]")
}
