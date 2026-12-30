package accounts

import (
	"encoding/base64"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
)

// Identity holds display-safe account metadata extracted from CLI login files.
// Tokens never enter this struct or the registry JSON.
type Identity struct {
	AccountID string
	OrgID     string
	Email     string
	Org       string
	Plan      string
}

// same reports whether two identities are one subscription. A claude.ai user
// can belong to several organizations, each with its own limits and billing.
// Registries and profiles from before the organization was recorded name none,
// so those match on the user alone and no saved login is orphaned.
func (id Identity) same(other Identity) bool {
	return id.AccountID == other.AccountID &&
		(id.OrgID == "" || other.OrgID == "" || id.OrgID == other.OrgID)
}

// Account is one entry in a provider's registry.
type Account struct {
	ID        string `json:"id"`
	Label     string `json:"label"`
	Home      string `json:"home"`
	Primary   bool   `json:"primary"`
	AccountID string `json:"accountId"`
	OrgID     string `json:"orgId,omitempty"`
	Email     string `json:"email"`
	Org       string `json:"org"`
	Plan      string `json:"plan"`
	Desktop   string `json:"desktop,omitempty"`
	Login     string `json:"login,omitempty"`
}

// A partial profile can omit the organization while still naming the same user.
func (a *Account) withSavedOrg(id Identity) Identity {
	if id.AccountID == a.AccountID && id.OrgID == "" {
		id.OrgID = a.OrgID
	}
	return id
}

func (a *Account) applyIdentity(id Identity) {
	id = a.withSavedOrg(id)
	a.AccountID = id.AccountID
	a.OrgID = id.OrgID
	a.Email = id.Email
	a.Org = id.Org
	a.Plan = id.Plan
}

func (a *Account) identity() Identity {
	return Identity{AccountID: a.AccountID, OrgID: a.OrgID, Email: a.Email, Org: a.Org, Plan: a.Plan}
}

func (a *Account) clone() *Account {
	c := *a
	return &c
}

// Registry is the persisted per-provider account registry JSON.
// Seated is non-nil iff the provider is seated (claude, agy), so json.Marshal
// includes "seated" (even when empty) for seated providers and omits it otherwise.
type Registry struct {
	Active    string     `json:"active"`
	Threshold int        `json:"threshold"`
	Alert     string     `json:"alert"`
	Held      string     `json:"held"`
	Accounts  []*Account `json:"accounts"`
	Seated    *string    `json:"seated,omitempty"`
}

func (r *Registry) seatedID() string {
	if r.Seated == nil {
		return ""
	}
	return *r.Seated
}

func (r *Registry) setSeated(id string) {
	r.Seated = &id
}

// --------------------------------------------------------------- identity

var maxTierRe = regexp.MustCompile(`(?i)max_(\d+x)`)

func planLabel(tier, subscription string) string {
	if m := maxTierRe.FindStringSubmatch(tier); len(m) == 2 {
		return "Max " + m[1]
	}
	if subscription != "" {
		return strings.ToUpper(subscription[:1]) + subscription[1:]
	}
	return ""
}

// JWTClaims decodes the payload of a 3-part JWT without verifying the signature.
func JWTClaims(token string) map[string]any {
	parts := strings.Split(token, ".")
	if len(parts) != 3 {
		return map[string]any{}
	}
	raw, err := base64.RawURLEncoding.DecodeString(strings.TrimRight(parts[1], "="))
	if err != nil {
		return map[string]any{}
	}
	var claims map[string]any
	if err := json.Unmarshal(raw, &claims); err != nil || claims == nil {
		return map[string]any{}
	}
	return claims
}

func jwtClaims(token string) map[string]any { return JWTClaims(token) }

func strField(m map[string]any, key string) string {
	if m == nil {
		return ""
	}
	v, ok := m[key]
	if !ok || v == nil {
		return ""
	}
	if s, ok := v.(string); ok {
		return s
	}
	return fmt.Sprint(v)
}

func mapField(m map[string]any, key string) map[string]any {
	if m == nil {
		return nil
	}
	sub, _ := m[key].(map[string]any)
	return sub
}

// ClaudeProfile reads the same account file that switching a login updates.
func ClaudeProfile(home string) map[string]any {
	return mapField(readJSONMap(claudeAccountFile(home)), "oauthAccount")
}

// identity extracts display-safe identity from the CLI's login files in home.
func identity(provider, home string) Identity {
	switch provider {
	case "claude":
		acc := ClaudeProfile(home)
		login := mapField(readJSONMap(filepath.Join(home, ".credentials.json")), "claudeAiOauth")
		return Identity{
			AccountID: strField(acc, "accountUuid"),
			OrgID:     strField(acc, "organizationUuid"),
			Email:     strField(acc, "emailAddress"),
			Org:       strField(acc, "organizationName"),
			Plan:      planLabel(strField(login, "rateLimitTier"), strField(login, "subscriptionType")),
		}
	case "grok":
		return grokIdentity(home)
	case "agy":
		return agyIdentity(home)
	default: // codex
		auth := readJSONMap(filepath.Join(home, "auth.json"))
		tokens := mapField(auth, "tokens")
		claims := jwtClaims(strField(tokens, "id_token"))
		openai := mapField(claims, "https://api.openai.com/auth")
		plan := strField(openai, "chatgpt_plan_type")
		if plan != "" {
			plan = strings.ToUpper(plan[:1]) + plan[1:]
		}
		accountID := strField(tokens, "account_id")
		if accountID == "" {
			accountID = strField(openai, "chatgpt_account_id")
		}
		return Identity{
			AccountID: accountID,
			Email:     strField(claims, "email"),
			Plan:      plan,
		}
	}
}

func grokIdentity(home string) Identity {
	var login map[string]any
	for _, e := range readOrderedJSONObject(filepath.Join(home, "auth.json")) {
		var m map[string]any
		if decodeJSONStrict(e.val, &m) == nil && m != nil {
			login = m
			break
		}
	}
	var settings map[string]any
	if cache := readJSONMap(filepath.Join(home, "settings_cache.json")); cache != nil {
		if payloadStr := strField(cache, "payload"); payloadStr != "" {
			var parsed map[string]any
			if decodeJSONStrict([]byte(payloadStr), &parsed) == nil {
				settings = mapField(parsed, "settings")
			}
		}
	}
	return Identity{
		AccountID: strField(login, "user_id"),
		Email:     strField(login, "email"),
		Plan:      strField(settings, "subscription_tier_display"),
	}
}

func agyIdentity(home string) Identity {
	raw, err := agyRead(home)
	if err != nil {
		return agyAccount("")
	}
	return agyAccount(raw)
}

func agyAccount(raw string) Identity {
	var data map[string]any
	if raw != "" {
		_ = json.Unmarshal([]byte(raw), &data)
	}
	claims := jwtClaims(strField(data, "id_token"))
	email := strField(data, "id_token_email")
	if email == "" {
		email = strField(claims, "email")
	}
	tier := strField(data, "user_tier")
	if tier == "" {
		tier = strField(data, "tier_display_name")
	}
	tier = strings.TrimPrefix(tier, "Google AI ")
	accountID := strings.ToLower(email)
	if accountID == "" {
		accountID = strField(claims, "sub")
	}
	return Identity{
		AccountID: accountID,
		Email:     email,
		Plan:      tier,
	}
}

// ---------------------------------------------------------------- registry

func emptyRegistry(provider string) *Registry {
	reg := &Registry{
		Active:    "main",
		Threshold: defaultThreshold,
		Accounts:  []*Account{},
	}
	if providers[provider].Seated {
		reg.setSeated("")
	}
	return reg
}

func primaryEntry(provider string) *Account {
	a := &Account{ID: "main", Label: "Main", Home: "", Primary: true}
	a.applyIdentity(identity(provider, primaryHome(provider)))
	return a
}

func parseIntLoose(v any, fallback int) int {
	switch x := v.(type) {
	case json.Number:
		if n, err := x.Int64(); err == nil {
			return int(n)
		}
		if f, err := x.Float64(); err == nil {
			return int(f)
		}
	case float64:
		return int(x)
	case int:
		return x
	case string:
		if n, err := strconv.Atoi(strings.TrimSpace(x)); err == nil {
			return n
		}
	}
	return fallback
}

func normalizeRegistry(provider string, data map[string]any) *Registry {
	reg := emptyRegistry(provider)
	if data != nil {
		if s, ok := data["active"].(string); ok {
			reg.Active = s
		}
		if s, ok := data["alert"].(string); ok {
			reg.Alert = s
		}
		if s, ok := data["held"].(string); ok {
			reg.Held = s
		}
		if reg.Seated != nil {
			if s, ok := data["seated"].(string); ok {
				reg.setSeated(s)
			}
		}
		if v, ok := data["threshold"]; ok {
			reg.Threshold = parseIntLoose(v, defaultThreshold)
		}
		if rawList, ok := data["accounts"].([]any); ok {
			for _, item := range rawList {
				m, ok := item.(map[string]any)
				if !ok {
					continue
				}
				id := strField(m, "id")
				if id == "" {
					continue
				}
				primary, _ := m["primary"].(bool)
				reg.Accounts = append(reg.Accounts, &Account{
					ID:        id,
					Label:     strField(m, "label"),
					Home:      strField(m, "home"),
					Primary:   primary,
					AccountID: strField(m, "accountId"),
					OrgID:     strField(m, "orgId"),
					Email:     strField(m, "email"),
					Org:       strField(m, "org"),
					Plan:      strField(m, "plan"),
					Desktop:   strField(m, "desktop"),
					Login:     strField(m, "login"),
				})
			}
		}
	}
	hasPrimary := false
	for _, a := range reg.Accounts {
		if a.Primary {
			hasPrimary = true
			break
		}
	}
	if !hasPrimary {
		reg.Accounts = append([]*Account{primaryEntry(provider)}, reg.Accounts...)
	}
	reg.Threshold = max(50, min(100, reg.Threshold))
	if findAccount(reg, reg.Active) == nil {
		reg.Active = reg.Accounts[0].ID
	}
	if reg.Seated != nil {
		foundSeated := false
		for _, a := range reg.Accounts {
			if a.ID == *reg.Seated {
				foundSeated = true
				break
			}
		}
		if !foundSeated {
			for _, a := range reg.Accounts {
				if a.Primary {
					reg.setSeated(a.ID)
					break
				}
			}
		}
	}
	return reg
}

func loadRegistry(provider string) *Registry {
	return normalizeRegistry(provider, readJSONMap(registryPath(provider)))
}

// saveRegistryFunc allows unit tests to simulate save failures cleanly.
var saveRegistryFunc = saveRegistryImpl

func saveRegistry(provider string, reg *Registry) error {
	return saveRegistryFunc(provider, reg)
}

func saveRegistryImpl(provider string, reg *Registry) error {
	if providers[provider].Seated {
		for _, a := range reg.Accounts {
			a.Login = loginHome(provider, reg, a)
		}
	}
	path := registryPath(provider)
	dir := filepath.Dir(path)
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return err
	}
	if err := os.Chmod(dir, 0o700); err != nil {
		return err
	}
	encoded, err := marshalIndented(reg, true)
	if err != nil {
		return err
	}
	return writeAtomicFile(path, filepath.Base(path)+".", encoded)
}

// withLock runs fn under an exclusive per-provider flock. When saveOnExit is
// true, the registry is saved if fn returns nil.
func withLock(provider string, saveOnExit bool, fn func(*Registry) error) error {
	root := accountsRoot()
	if err := os.MkdirAll(root, 0o700); err != nil {
		return err
	}
	lockFile, err := os.OpenFile(filepath.Join(root, "."+provider+".lock"), os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	defer lockFile.Close()
	for {
		err = syscall.Flock(int(lockFile.Fd()), syscall.LOCK_EX)
		if !errors.Is(err, syscall.EINTR) {
			break
		}
	}
	if err != nil {
		return err
	}
	defer syscall.Flock(int(lockFile.Fd()), syscall.LOCK_UN)

	reg := loadRegistry(provider)
	if err := fn(reg); err != nil {
		return err
	}
	if saveOnExit {
		return saveRegistry(provider, reg)
	}
	return nil
}

func findAccount(reg *Registry, id string) *Account {
	for _, a := range reg.Accounts {
		if a.ID == id {
			return a
		}
	}
	if id == "primary" {
		for _, a := range reg.Accounts {
			if a.Primary {
				return a
			}
		}
	}
	return nil
}

func activeAccount(reg *Registry) *Account {
	if a := findAccount(reg, reg.Active); a != nil {
		return a
	}
	return reg.Accounts[0]
}

// ------------------------------------------------------------------- homes

func linkShared(provider, home string) error {
	spec := providers[provider]
	primary := primaryHome(provider)
	if err := os.MkdirAll(home, 0o700); err != nil {
		return err
	}
	if err := os.Chmod(home, 0o700); err != nil {
		return err
	}
	for _, name := range spec.SharedDirs {
		shared := filepath.Join(primary, name)
		if info, err := os.Lstat(shared); err == nil && info.Mode()&os.ModeSymlink != 0 {
			stat, serr := os.Stat(shared)
			if serr == nil {
				if stat.IsDir() {
					continue
				}
				// Symlink to a non-directory fails mkdir below.
			} else if errors.Is(serr, os.ErrNotExist) {
				// Dangling symlink (not a loop) is left alone.
				continue
			} else {
				return serr
			}
		}
		if err := os.MkdirAll(shared, 0o755); err != nil {
			return err
		}
	}
	sharedAll := append(append([]string{}, spec.SharedDirs...), spec.SharedFiles...)
	for _, name := range sharedAll {
		target := filepath.Join(home, name)
		if pathLexists(target) {
			continue
		}
		if err := os.Symlink(filepath.Join(primary, name), target); err != nil {
			return err
		}
	}
	return nil
}

func carrySettings(provider, home string) error {
	keys := providers[provider].CarriedKeys
	if len(keys) == 0 {
		return nil
	}
	source, _ := readRawJSONMap(claudeAccountFile(primaryHome(provider)))
	path := claudeAccountFile(home)
	data, _ := readRawJSONMap(path)
	if data == nil {
		data = map[string]json.RawMessage{}
	}
	for _, key := range keys {
		if val, ok := source[key]; ok {
			if _, exists := data[key]; !exists {
				data[key] = val
			}
		}
	}
	encoded, err := marshalIndented(data, false)
	if err != nil {
		return err
	}
	return writeAtomicFile(path, filepath.Base(path)+".", encoded)
}

type loginReceiptData struct {
	Label   string   `json:"label"`
	Owner   int      `json:"owner"`
	Started string   `json:"started"`
	Entry   *Account `json:"entry,omitempty"`
}

func writeReceipt(home string, receipt *loginReceiptData) error {
	encoded, err := marshalCompact(receipt)
	if err != nil {
		return err
	}
	return writeAtomicFile(filepath.Join(home, loginReceipt), loginReceipt, encoded)
}

func readReceipt(home string) *loginReceiptData {
	raw, err := os.ReadFile(filepath.Join(home, loginReceipt))
	if err != nil {
		return nil
	}
	var r loginReceiptData
	if err := json.Unmarshal(raw, &r); err != nil {
		return nil
	}
	return &r
}

func beginLogin(provider, label string, owner int) (string, error) {
	pending := filepath.Join(accountsRoot(), provider, ".pending")
	if err := os.MkdirAll(pending, 0o700); err != nil {
		return "", err
	}
	if err := os.Chmod(filepath.Dir(pending), 0o700); err != nil {
		return "", err
	}
	home, err := os.MkdirTemp(pending, "login-*")
	if err != nil {
		return "", err
	}
	if err := linkShared(provider, home); err != nil {
		os.RemoveAll(home)
		return "", err
	}
	started := ""
	if owner != 0 {
		started = processStart(owner)
	}
	if err := writeReceipt(home, &loginReceiptData{Label: label, Owner: owner, Started: started}); err != nil {
		os.RemoveAll(home)
		return "", err
	}
	return home, nil
}

func uniqueID(provider string, reg *Registry, label string, keep *Account) string {
	base := slug(label)
	if base == "" {
		base = "account"
	}
	takenDesktops := map[string]bool{}
	for _, a := range reg.Accounts {
		if a != keep {
			if d := desktopDir(provider, a); d != "" {
				takenDesktops[d] = true
			}
		}
	}
	accountID := base
	for n := 2; ; n++ {
		taken := findAccount(reg, accountID)
		if !reservedIDs[accountID] && (taken == nil || taken == keep) {
			desktopPath := filepath.Join(accountsRoot(), provider, ".desktop", accountID)
			if keep != nil || (!pathExists(filepath.Join(accountsRoot(), provider, accountID)) && !pathExists(desktopPath) && !takenDesktops[desktopPath]) {
				return accountID
			}
		}
		accountID = fmt.Sprintf("%s-%d", base, n)
	}
}

func registerAccount(provider, label, pendingPath string) (*Account, error) {
	pending := resolvePath(pendingPath)
	expectedParent := resolvePath(filepath.Join(accountsRoot(), provider, ".pending"))
	if filepath.Dir(pending) != expectedParent {
		return nil, accountErr("%s is not a pending %s login", pending, providers[provider].Name)
	}
	found := identity(provider, pending)
	hasCred := true
	if providers[provider].Seated {
		var err error
		hasCred, err = hasLogin(provider, pending)
		if err != nil {
			return nil, err
		}
	}
	if found.AccountID == "" || !hasCred {
		os.RemoveAll(pending)
		return nil, accountErr("%s", tr("omarchy-i18n agents.loginUnfinished", "The login didn't finish, so no account was added."))
	}

	var created *Account
	err := withLock(provider, false, func(reg *Registry) error {
		if err := settle(provider, reg); err != nil {
			return err
		}
		for _, a := range reg.Accounts {
			a.applyIdentity(identity(provider, loginHome(provider, reg, a)))
		}
		for _, a := range reg.Accounts {
			if a.identity().same(found) {
				os.RemoveAll(pending)
				if found.Email != "" {
					if provider == "agy" {
						return accountErr("%s", tr("omarchy-i18n agents.sameAccountEmailBrowser", "That's %1 (%2). Try again, and sign in as the other account in the browser window.", a.Label, found.Email))
					}
					return accountErr("%s", tr("omarchy-i18n agents.sameAccountEmail", "That's %1 (%2). Try again, and sign in as the other account in the private window.", a.Label, found.Email))
				}
				if provider == "agy" {
					return accountErr("%s", tr("omarchy-i18n agents.sameAccountBrowser", "That's %1 (already added). Try again, and sign in as the other account in the browser window.", a.Label))
				}
				return accountErr("%s", tr("omarchy-i18n agents.sameAccount", "That's %1 (already added). Try again, and sign in as the other account in the private window.", a.Label))
			}
		}

		lbl := strings.TrimSpace(label)
		if lbl == "" {
			if found.Email != "" {
				lbl, _, _ = strings.Cut(found.Email, "@")
			}
			if lbl == "" {
				lbl = "Account"
			}
		}
		accountID := uniqueID(provider, reg, lbl, nil)

		if err := carrySettings(provider, pending); err != nil {
			return err
		}
		home := filepath.Join(accountsRoot(), provider, accountID)
		entry := &Account{ID: accountID, Label: lbl, Home: home, Primary: false}
		if providers[provider].DesktopApp != "" {
			entry.Desktop = newDesktopDir(provider, accountID, reg)
		}
		entry.applyIdentity(found)
		receipt := readReceipt(pending)
		if receipt == nil {
			receipt = &loginReceiptData{}
		}
		receipt.Entry = entry
		if err := writeReceipt(pending, receipt); err != nil {
			return err
		}
		if err := os.Rename(pending, home); err != nil {
			return err
		}
		reg.Accounts = append(reg.Accounts, entry)
		if err := saveRegistry(provider, reg); err != nil {
			reg.Accounts = reg.Accounts[:len(reg.Accounts)-1]
			_ = os.Rename(home, pending)
			return err
		}
		if len(reg.Accounts) == 2 {
			expandLaunchModeKey(provider, reg.Accounts[0])
		}
		_ = os.Remove(filepath.Join(home, loginReceipt))
		created = entry
		return nil
	})
	return created, err
}

func recoverHome(provider, home string) (*Account, error) {
	root := filepath.Join(accountsRoot(), provider)
	receipt := readReceipt(home)
	if receipt == nil {
		return nil, nil
	}
	if receipt.Owner != 0 && receipt.Started != "" && processStart(receipt.Owner) == receipt.Started {
		return nil, nil
	}
	if homeInUse(provider, home) {
		return nil, nil
	}
	if identity(provider, home).AccountID == "" {
		return nil, nil
	}
	if providers[provider].Seated {
		ok, err := hasLogin(provider, home)
		if err != nil || !ok {
			return nil, err
		}
	}
	if filepath.Dir(home) == filepath.Join(root, ".pending") {
		entry, err := registerAccount(provider, receipt.Label, home)
		if err != nil {
			var accErr *AccountError
			if errors.As(err, &accErr) && !pathExists(home) {
				return nil, nil
			}
			return nil, err
		}
		return entry, nil
	}

	var recovered *Account
	err := withLock(provider, false, func(reg *Registry) error {
		receipt := readReceipt(home)
		found := identity(provider, home)
		if !isDir(home) || receipt == nil || found.AccountID == "" {
			return nil
		}
		if homeInUse(provider, home) {
			return nil
		}
		for _, a := range reg.Accounts {
			if accountHome(provider, a) == home {
				_ = os.Remove(filepath.Join(home, loginReceipt))
				return nil
			}
		}
		entry := receipt.Entry
		if entry == nil || entry.Home != home || entry.ID != filepath.Base(home) {
			return nil
		}
		for _, a := range reg.Accounts {
			if a.withSavedOrg(identity(provider, loginHome(provider, reg, a))).same(found) {
				_ = os.RemoveAll(home)
				return nil
			}
		}
		if findAccount(reg, entry.ID) != nil {
			entry.ID = uniqueID(provider, reg, entry.Label, nil)
		}
		entry.applyIdentity(found)
		reg.Accounts = append(reg.Accounts, entry)
		if err := saveRegistry(provider, reg); err != nil {
			return err
		}
		if len(reg.Accounts) == 2 {
			expandLaunchModeKey(provider, reg.Accounts[0])
		}
		_ = os.Remove(filepath.Join(home, loginReceipt))
		recovered = entry
		return nil
	})
	return recovered, err
}

func recoverProvider(provider string) []*Account {
	recovered := []*Account{}
	root := filepath.Join(accountsRoot(), provider)
	var candidates []string
	if pending, err := filepath.Glob(filepath.Join(root, ".pending", "login-*")); err == nil {
		sort.Strings(pending)
		candidates = append(candidates, pending...)
	}
	if entries, err := os.ReadDir(root); err == nil {
		var dirs []string
		for _, e := range entries {
			if e.IsDir() && !strings.HasPrefix(e.Name(), ".") {
				dirs = append(dirs, filepath.Join(root, e.Name()))
			}
		}
		sort.Strings(dirs)
		candidates = append(candidates, dirs...)
	}
	for _, home := range candidates {
		entry, err := recoverHome(provider, home)
		if err != nil {
			fmt.Fprintf(os.Stderr, "Could not recover %s account %s: %v\n", provider, filepath.Base(home), err)
			continue
		}
		if entry != nil {
			recovered = append(recovered, entry)
		}
	}
	return recovered
}

func renameAccount(provider, target, label string) (*Account, error) {
	label = strings.TrimSpace(label)
	if label == "" {
		return nil, accountErr("Give the account a name")
	}
	var renamed *Account
	var oldID, newID string
	var multi bool
	err := withLock(provider, true, func(reg *Registry) error {
		a := findAccount(reg, target)
		if a == nil {
			return accountErr("No %s account named %s", providers[provider].Name, target)
		}
		oldID = a.ID
		newID = uniqueID(provider, reg, label, a)
		if !a.Primary && a.Home == "" {
			a.Home = accountHome(provider, a)
		}
		if a.Desktop == "" {
			if profile := desktopDir(provider, a); profile != "" {
				a.Desktop = profile
			}
		}
		if reg.Active == oldID {
			reg.Active = newID
		}
		if reg.Held == oldID {
			reg.Held = newID
		}
		if reg.Seated != nil && *reg.Seated == oldID {
			reg.setSeated(newID)
		}
		reg.Alert = ""
		a.ID = newID
		a.Label = label
		renamed = a.clone()
		multi = len(reg.Accounts) > 1
		return nil
	})
	if err != nil {
		return nil, err
	}
	if oldID != newID && multi {
		updateLaunchModeKey(provider+"/"+oldID, provider+"/"+newID)
	}
	return renamed, nil
}

func refreshProvider(provider string) error {
	recoverProvider(provider)
	return withLock(provider, true, func(reg *Registry) error {
		if err := settle(provider, reg); err != nil {
			return err
		}
		for _, a := range reg.Accounts {
			a.applyIdentity(identity(provider, loginHome(provider, reg, a)))
		}
		return nil
	})
}

func useAccount(provider, target string) (*Account, *Account, followResult, error) {
	var prev, acc *Account
	var followed followResult
	err := withLock(provider, true, func(reg *Registry) error {
		if err := settle(provider, reg); err != nil {
			return err
		}
		prev = activeAccount(reg).clone()
		if target == "next" {
			idx := 0
			for i, a := range reg.Accounts {
				if a.ID == prev.ID {
					idx = i
					break
				}
			}
			target = reg.Accounts[(idx+1)%len(reg.Accounts)].ID
		}
		a := findAccount(reg, target)
		if a == nil {
			return accountErr("No %s account named %s", providers[provider].Name, target)
		}
		reg.Active = a.ID
		reg.Alert = ""
		reg.Held = a.ID
		var err error
		followed, err = follow(provider, reg, a)
		if err != nil {
			return err
		}
		if provider == "agy" && !followed.Seated {
			if len(followed.Holders) > 0 {
				return accountErr("A running Gemini session was started as %s. Quit it first, then switch.", labelOf(a))
			}
			return accountErr("%s isn't signed in. Sign it in again first.", labelOf(a))
		}
		if providers[provider].Seated {
			if !followed.Seated {
				if _, err := prepareStore(provider, a); err != nil {
					return err
				}
			}
		} else if !a.Primary {
			if err := linkShared(provider, accountHome(provider, a)); err != nil {
				return err
			}
		}
		acc = a.clone()
		return nil
	})
	return prev, acc, followed, err
}

// recordedIdentity is who the registry says an account is, with the
// organization its saved profile names when the registry predates organizations.
func recordedIdentity(provider string, reg *Registry, a *Account) Identity {
	recorded := a.identity()
	if provider == "claude" && recorded.OrgID == "" {
		if saved := identity(provider, loginHome(provider, reg, a)); saved.AccountID == recorded.AccountID {
			recorded.OrgID = saved.OrgID
		}
	}
	return recorded
}

func reloginAccount(provider, target, pendingPath string) (*Account, error) {
	pending := resolvePath(pendingPath)
	expectedParent := resolvePath(filepath.Join(accountsRoot(), provider, ".pending"))
	if !providers[provider].Seated || filepath.Dir(pending) != expectedParent {
		return nil, accountErr("%s is not a pending %s login", pending, providers[provider].Name)
	}
	defer os.RemoveAll(pending)

	found := identity(provider, pending)
	hasCred, err := hasLogin(provider, pending)
	if err != nil {
		return nil, err
	}
	if found.AccountID == "" || !hasCred {
		return nil, accountErr("%s", tr("omarchy-i18n agents.signInFailed", "The %1 sign-in didn't finish.", providers[provider].Name))
	}

	var updated *Account
	err = withLock(provider, true, func(reg *Registry) error {
		if err := settle(provider, reg); err != nil {
			return err
		}
		a := findAccount(reg, target)
		if a == nil {
			return accountErr("No %s account named %s", providers[provider].Name, target)
		}
		// A login naming no organization can't show it is this account's when
		// this account's is known.
		recorded := recordedIdentity(provider, reg, a)
		if a.AccountID != "" && (!recorded.same(found) || (recorded.OrgID != "" && found.OrgID == "")) {
			who := found.Email
			if who == "" {
				who = found.AccountID
			}
			return accountErr("%s", tr("omarchy-i18n agents.wrongAccount", "That's %1, not %2. Try again, and sign in as %2.", who, labelOf(a)))
		}
		for _, other := range reg.Accounts {
			if other == a {
				continue
			}
			if taken := recordedIdentity(provider, reg, other); taken.OrgID != "" && taken.same(found) {
				return accountErr("%s", tr("omarchy-i18n agents.wrongAccount", "That's %1, not %2. Try again, and sign in as %2.", labelOf(other), labelOf(a)))
			}
		}
		home := loginHome(provider, reg, a)
		if home != primaryHome(provider) {
			if _, err := prepareStore(provider, a); err != nil {
				return err
			}
		}
		err := withSeatLocks(provider, []string{home}, func() error {
			login, err := takeLogin(provider, pending)
			if err != nil {
				return err
			}
			if login == nil {
				return accountErr("%s", tr("omarchy-i18n agents.signInFailed", "The %1 sign-in didn't finish.", providers[provider].Name))
			}
			return putSeated(provider, home, login)
		})
		if err != nil {
			return err
		}
		a.applyIdentity(identity(provider, home))
		updated = a.clone()
		return nil
	})
	return updated, err
}

func removeHome(provider, home string) error {
	if filepath.Dir(resolvePath(home)) == resolvePath(filepath.Join(accountsRoot(), provider)) {
		return os.RemoveAll(home)
	}
	return nil
}

func forgetLogin(provider, home string) error {
	switch provider {
	case "agy":
		if home == primaryHome(provider) && agyInUse() {
			return accountErr("A running Gemini session uses this sign-in. Quit it first, then remove the account.")
		}
		return agyClear(home)
	case "claude":
		return withSeatLocks("claude", []string{home}, func() error {
			path := claudeAccountFile(home)
			cfg, err := accountConfig(path)
			if err != nil {
				return err
			}
			if err := removeIfExists(filepath.Join(home, ".credentials.json")); err != nil {
				return err
			}
			if _, ok := cfg["oauthAccount"]; ok {
				delete(cfg, "oauthAccount")
				encoded, err := marshalIndented(cfg, false)
				if err != nil {
					return err
				}
				return writePrivate(path, encoded)
			}
			return nil
		})
	default:
		for _, name := range providers[provider].LoginFiles {
			if err := removeIfExists(filepath.Join(home, name)); err != nil {
				return err
			}
		}
		return nil
	}
}

func copyFileWithMode(src, dst string) error {
	info, err := os.Stat(src)
	if err != nil {
		return err
	}
	in, err := os.Open(src)
	if err != nil {
		return err
	}
	defer in.Close()
	out, err := os.OpenFile(dst, os.O_CREATE|os.O_WRONLY|os.O_TRUNC, info.Mode().Perm())
	if err != nil {
		return err
	}
	if _, err := io.Copy(out, in); err != nil {
		out.Close()
		os.Remove(dst)
		return err
	}
	if err := out.Close(); err != nil {
		os.Remove(dst)
		return err
	}
	_ = os.Chtimes(dst, info.ModTime(), info.ModTime())
	return nil
}

func promoteAccount(provider string, reg *Registry, old, successor *Account) ([]string, error) {
	own := accountHome(provider, successor)
	if err := refuseInUse(provider, own, successor); err != nil {
		return nil, err
	}
	if desktopInUse(provider, old) {
		return nil, accountErr("A running %s session uses %s. Quit it first, then remove the account.", providers[provider].Name, labelOf(old))
	}
	var gone []string
	if providers[provider].Seated {
		parked := storeHome(provider, old)
		if err := refuseInUse(provider, parked, old); err != nil {
			return nil, err
		}
		gone = []string{parked, own}
	} else {
		primary := primaryHome(provider)
		if err := refuseInUse(provider, primary, old); err != nil {
			return nil, err
		}
		if len(primaryUsers(provider)) > 0 {
			return nil, accountErr("A running %s session uses %s. Quit it first, then remove the account.", providers[provider].Name, labelOf(old))
		}
		for _, name := range providers[provider].LoginFiles {
			target := resolvePath(filepath.Join(primary, name))
			src := filepath.Join(own, name)
			if pathExists(src) {
				staged := filepath.Join(filepath.Dir(target), "."+filepath.Base(target)+".omarchy")
				if err := copyFileWithMode(src, staged); err != nil {
					return nil, err
				}
				if err := os.Rename(staged, target); err != nil {
					os.Remove(staged)
					return nil, err
				}
			} else {
				if err := removeIfExists(target); err != nil {
					return nil, err
				}
			}
		}
		gone = []string{own}
	}
	if providers[provider].DesktopApp != "" {
		if d := desktopDir(provider, successor); d != "" {
			successor.Desktop = d
		} else {
			successor.Desktop = newDesktopDir(provider, successor.ID, reg)
		}
	}
	successor.Home = ""
	successor.Primary = true
	return gone, nil
}

type removedAccount struct {
	*Account
	Last bool `json:"last"`
}

func removeAccount(provider, target string) (*removedAccount, error) {
	var result *removedAccount
	err := withLock(provider, false, func(reg *Registry) error {
		if err := settle(provider, reg); err != nil {
			return err
		}
		a := findAccount(reg, target)
		if a == nil {
			return accountErr("No %s account named %s", providers[provider].Name, target)
		}
		others := make([]*Account, 0, len(reg.Accounts))
		for _, other := range reg.Accounts {
			if other.ID != a.ID {
				others = append(others, other)
			}
		}
		if provider == "agy" && len(others) > 0 && agyInUse() {
			return accountErr("A running Gemini session may still use %s. Quit every agy first, then remove it.", labelOf(a))
		}
		if desktopInUse(provider, a) {
			return accountErr("A running %s session uses %s. Quit it first, then remove the account.", providers[provider].Name, labelOf(a))
		}
		if len(others) == 0 {
			home := primaryHome(provider)
			oldDesktop := desktopDir(provider, a)
			if err := forgetLogin(provider, home); err != nil {
				return err
			}
			a.applyIdentity(identity(provider, home))
			if providers[provider].DesktopApp != "" && oldDesktop == "" {
				if defDir := desktopDefaultDir(provider); defDir != "" && pathExists(defDir) {
					a.Desktop = newDesktopDir(provider, a.ID, reg)
				}
			}
			reg.Alert = ""
			reg.Held = ""
			if err := saveRegistry(provider, reg); err != nil {
				return err
			}
			removeDesktopProfile(provider, oldDesktop)
			updateLaunchModeKey(provider+"/main", "")
			result = &removedAccount{Account: a.clone(), Last: true}
			return nil
		}

		var successor *Account
		if providers[provider].Seated {
			for _, o := range others {
				if o.ID == reg.seatedID() {
					successor = o
					break
				}
			}
		}
		if successor == nil {
			for _, o := range others {
				if o.Primary {
					successor = o
					break
				}
			}
		}
		if successor == nil {
			successor = others[0]
		}
		if a.Primary && desktopInUse(provider, successor) {
			return accountErr("A running %s session uses %s. Quit it first, then remove the account.", providers[provider].Name, labelOf(successor))
		}
		if providers[provider].Seated && reg.seatedID() == a.ID {
			holders, err := seat(provider, reg, successor)
			if err != nil {
				return err
			}
			if reg.seatedID() == a.ID {
				if len(holders) > 0 {
					return accountErr("A running %s session uses %s, so sessions can't move to it. Quit it first, then remove %s.", providers[provider].Name, labelOf(successor), labelOf(a))
				}
				return accountErr("%s isn't signed in, so sessions can't move to it. Sign it in again first, then remove %s.", labelOf(successor), labelOf(a))
			}
		}

		oldDesktop := desktopDir(provider, a)
		var gone []string
		if a.Primary {
			var err error
			gone, err = promoteAccount(provider, reg, a, successor)
			if err != nil {
				return err
			}
		} else {
			home := accountHome(provider, a)
			if err := refuseInUse(provider, home, a); err != nil {
				return err
			}
			gone = []string{home}
		}
		reg.Accounts = others
		if reg.Active == a.ID {
			reg.Active = successor.ID
		}
		reg.Alert = ""
		if reg.Held == a.ID {
			reg.Held = ""
		}
		if err := saveRegistry(provider, reg); err != nil {
			return err
		}
		updateLaunchModeKey(provider+"/"+a.ID, "")
		if len(others) == 1 && successor.ID != "main" {
			updateLaunchModeKey(provider+"/"+successor.ID, provider+"/main")
		}
		removeDesktopProfile(provider, oldDesktop)
		var removeErrs []error
		for _, home := range gone {
			if err := removeHome(provider, home); err != nil {
				removeErrs = append(removeErrs, err)
			}
		}
		if len(removeErrs) > 0 {
			return errors.Join(removeErrs...)
		}
		result = &removedAccount{Account: a.clone(), Last: false}
		return nil
	})
	return result, err
}

func setThreshold(provider, raw string) error {
	return withLock(provider, true, func(reg *Registry) error {
		n, err := strconv.Atoi(strings.TrimSpace(raw))
		if err != nil || n < 50 || n > 100 {
			return accountErr("The threshold is a percentage between 50 and 100")
		}
		reg.Threshold = n
		reg.Alert = ""
		return nil
	})
}

// ------------------------------------------------------------ summary & desktop

type summaryAccount struct {
	ID       string `json:"id"`
	Label    string `json:"label"`
	Email    string `json:"email"`
	Org      string `json:"org"`
	Plan     string `json:"plan"`
	Primary  bool   `json:"primary"`
	Home     string `json:"home"`
	Active   bool   `json:"active"`
	SignedIn bool   `json:"signedIn"`
}

type providerSummary struct {
	Provider  string           `json:"provider"`
	Name      string           `json:"name"`
	Active    string           `json:"active"`
	Threshold int              `json:"threshold"`
	Accounts  []summaryAccount `json:"accounts"`
}

func buildSummary(provider string, reg *Registry) providerSummary {
	out := make([]summaryAccount, 0, len(reg.Accounts))
	for _, a := range reg.Accounts {
		lh := loginHome(provider, reg, a)
		a.applyIdentity(identity(provider, lh))
		out = append(out, summaryAccount{
			ID:       a.ID,
			Label:    a.Label,
			Email:    a.Email,
			Org:      a.Org,
			Plan:     a.Plan,
			Primary:  a.Primary,
			Home:     lh,
			Active:   a.ID == reg.Active,
			SignedIn: a.AccountID != "",
		})
	}
	return providerSummary{
		Provider:  provider,
		Name:      providers[provider].Name,
		Active:    reg.Active,
		Threshold: reg.Threshold,
		Accounts:  out,
	}
}

type desktopInfoResult struct {
	ID         string `json:"id"`
	Label      string `json:"label"`
	Email      string `json:"email"`
	Primary    bool   `json:"primary"`
	Home       string `json:"home"`
	DesktopDir string `json:"desktopDir"`
	LaunchKey  string `json:"launchKey"`
}

func desktopInfo(provider, target string) (desktopInfoResult, error) {
	reg := loadRegistry(provider)
	var a *Account
	if target != "" {
		a = findAccount(reg, target)
	} else {
		a = activeAccount(reg)
	}
	if a == nil {
		return desktopInfoResult{}, accountErr("No %s account named %s", providers[provider].Name, target)
	}
	if a.Email == "" {
		a.applyIdentity(identity(provider, loginHome(provider, reg, a)))
	}
	home := ""
	if !a.Primary {
		home = accountHome(provider, a)
	}
	return desktopInfoResult{
		ID:         a.ID,
		Label:      labelOf(a),
		Email:      a.Email,
		Primary:    a.Primary,
		Home:       home,
		DesktopDir: desktopDir(provider, a),
		LaunchKey:  launchModeKey(provider, reg, a),
	}, nil
}
