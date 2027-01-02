package accounts

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"strconv"
	"strings"
	"time"
)

// ------------------------------------------------------------ /proc inspection

func procPIDs() []int {
	entries, err := os.ReadDir("/proc")
	if err != nil {
		return nil
	}
	self := os.Getpid()
	var pids []int
	for _, e := range entries {
		if !e.IsDir() {
			continue
		}
		pid, err := strconv.Atoi(e.Name())
		if err == nil && pid != self {
			pids = append(pids, pid)
		}
	}
	return pids
}

// homeUsers returns PIDs started with the provider's home env pointing at home.
func homeUsers(provider, home string) []int {
	wanted := []byte(providers[provider].HomeEnv + "=")
	resolved := resolvePath(home)
	var users []int
	for _, pid := range procPIDs() {
		raw, err := os.ReadFile(fmt.Sprintf("/proc/%d/environ", pid))
		if err != nil {
			continue
		}
		for _, entry := range bytes.Split(raw, []byte{0}) {
			if bytes.HasPrefix(entry, wanted) && resolvePath(string(entry[len(wanted):])) == resolved {
				users = append(users, pid)
				break
			}
		}
	}
	return users
}

// primaryUsers returns PIDs of the provider CLI running against the primary home.
func primaryUsers(provider string) []int {
	wanted := []byte(providers[provider].HomeEnv + "=")
	ownHome := []byte("HOME=" + userHome())
	var users []int
	for _, pid := range procPIDs() {
		cmdRaw, err := os.ReadFile(fmt.Sprintf("/proc/%d/cmdline", pid))
		if err != nil {
			continue
		}
		envRaw, err := os.ReadFile(fmt.Sprintf("/proc/%d/environ", pid))
		if err != nil {
			continue
		}
		args := bytes.Split(cmdRaw, []byte{0})
		if len(args) > 2 {
			args = args[:2]
		}
		matchesCmd := false
		for _, a := range args {
			if len(a) > 0 && pathStem(string(a)) == provider {
				matchesCmd = true
				break
			}
		}
		if !matchesCmd {
			continue
		}
		entries := bytes.Split(envRaw, []byte{0})
		skip := false
		for _, entry := range entries {
			if !bytes.HasPrefix(entry, wanted) {
				continue
			}
			if provider == "agy" {
				if !bytes.Equal(entry, ownHome) {
					skip = true
					break
				}
			} else if len(entry) > len(wanted) {
				skip = true
				break
			}
		}
		if !skip {
			users = append(users, pid)
		}
	}
	return users
}

func homeInUse(provider, home string) bool {
	return len(homeUsers(provider, home)) > 0
}

// desktopProfileUsers returns Electron PIDs using --user-data-dir pointed at profile.
func desktopProfileUsers(profile string) []int {
	resolved := resolvePath(profile)
	var users []int
	for _, pid := range procPIDs() {
		raw, err := os.ReadFile(fmt.Sprintf("/proc/%d/cmdline", pid))
		if err != nil {
			continue
		}
		var args []string
		for _, a := range bytes.Split(raw, []byte{0}) {
			if len(a) > 0 {
				args = append(args, string(a))
			}
		}
		for i, arg := range args {
			value := ""
			if strings.HasPrefix(arg, "--user-data-dir=") {
				value = arg[len("--user-data-dir="):]
			} else if arg == "--user-data-dir" && i+1 < len(args) {
				value = args[i+1]
			} else if _, after, ok := strings.Cut(arg, " --user-data-dir="); ok {
				value, _, _ = strings.Cut(after, " ")
			}
			if value != "" && resolvePath(value) == resolved {
				users = append(users, pid)
				break
			}
		}
	}
	return users
}

func desktopDefaultInUse(provider string) bool {
	dir := desktopDefaultDir(provider)
	if dir == "" {
		return false
	}
	lock := filepath.Join(dir, "SingletonLock")
	info, err := os.Lstat(lock)
	if err != nil || info.Mode()&os.ModeSymlink == 0 {
		return false
	}
	target, err := os.Readlink(lock)
	if err != nil {
		return false
	}
	idx := strings.LastIndexByte(target, '-')
	if idx < 0 {
		return false
	}
	pid, err := strconv.Atoi(target[idx+1:])
	if err != nil {
		return false
	}
	return pathExists(fmt.Sprintf("/proc/%d", pid))
}

func desktopInUse(provider string, a *Account) bool {
	if providers[provider].DesktopApp == "" {
		return false
	}
	if profile := desktopDir(provider, a); profile != "" {
		return pathExists(profile) && len(desktopProfileUsers(profile)) > 0
	}
	return desktopDefaultInUse(provider)
}

func antigravityDesktopRunning() bool {
	ownHome := []byte("HOME=" + userHome())
	for _, pid := range procPIDs() {
		cmdRaw, err := os.ReadFile(fmt.Sprintf("/proc/%d/cmdline", pid))
		if err != nil {
			continue
		}
		args := bytes.Split(cmdRaw, []byte{0})
		if len(args) == 0 || len(args[0]) == 0 || pathStem(string(args[0])) != "antigravity" {
			continue
		}
		envRaw, err := os.ReadFile(fmt.Sprintf("/proc/%d/environ", pid))
		if err != nil {
			continue
		}
		for _, entry := range bytes.Split(envRaw, []byte{0}) {
			if bytes.Equal(entry, ownHome) {
				return true
			}
		}
	}
	return false
}

func agyInUse() bool {
	return len(primaryUsers("agy")) > 0 || antigravityDesktopRunning()
}

func refuseInUse(provider, home string, a *Account) error {
	if homeInUse(provider, home) || desktopInUse(provider, a) {
		return accountErr("A running %s session uses %s. Quit it first, then remove the account.", providers[provider].Name, labelOf(a))
	}
	return nil
}

// ----------------------------------------------------------------- agy keyring

func runSecretTool(stdin string, args ...string) (string, string, int, error) {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, "secret-tool", args...)
	if stdin != "" {
		cmd.Stdin = strings.NewReader(stdin)
	}
	var stdout, stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr
	err := cmd.Run()
	if err == nil {
		return stdout.String(), stderr.String(), 0, nil
	}
	var exitErr *exec.ExitError
	if errors.As(err, &exitErr) && ctx.Err() == nil {
		return stdout.String(), stderr.String(), exitErr.ExitCode(), nil
	}
	return stdout.String(), stderr.String(), -1, err
}

func agyKeyringLookup(username string) (string, bool, error) {
	stdout, stderr, code, err := runSecretTool("", "lookup", "service", "gemini", "username", username)
	if err != nil {
		return "", false, accountErr("Couldn't check the keyring for Gemini's sign-in.")
	}
	if code == 0 {
		return strings.TrimSpace(stdout), true, nil
	}
	if strings.TrimSpace(stderr) != "" {
		return "", false, accountErr("Couldn't check the keyring for Gemini's sign-in.")
	}
	return "", false, nil
}

func agyKeyringHas(username string) (bool, error) {
	_, ok, err := agyKeyringLookup(username)
	return ok, err
}

func agyRead(home string) (string, error) {
	if home == primaryHome("agy") {
		var found []string
		for _, u := range agyKeyringUsers {
			text, ok, err := agyKeyringLookup(u)
			if err != nil {
				return "", err
			}
			if ok && text != "" {
				found = append(found, text)
			}
		}
		if len(found) > 0 {
			return agyPick(found)
		}
	}
	var found []string
	for _, name := range agyTokens {
		if raw, err := os.ReadFile(filepath.Join(home, name)); err == nil {
			if text := strings.TrimSpace(string(raw)); text != "" {
				found = append(found, text)
			}
		}
	}
	if len(found) == 0 {
		return "", nil
	}
	return agyPick(found)
}

func agyPick(found []string) (string, error) {
	keys := map[string]bool{}
	for _, text := range found {
		id := agyAccount(text).AccountID
		if id == "" {
			id = agyRefreshToken(text)
		}
		keys[id] = true
	}
	if len(keys) > 1 {
		return "", accountErr("agy holds two different Gemini sign-ins. Run `agy login` to sign in once, then try again.")
	}
	best := found[0]
	bestHasRT := agyRefreshToken(best) != ""
	bestExp := agyExpiry(best)
	for _, text := range found[1:] {
		hasRT := agyRefreshToken(text) != ""
		exp := agyExpiry(text)
		if (hasRT && !bestHasRT) || (hasRT == bestHasRT && exp > bestExp) {
			best = text
			bestHasRT = hasRT
			bestExp = exp
		}
	}
	return best, nil
}

func agyExpiry(raw string) float64 {
	var data map[string]any
	if err := decodeJSONStrict([]byte(raw), &data); err != nil || data == nil {
		return 0
	}
	holder := data
	if tok, ok := data["token"].(map[string]any); ok {
		holder = tok
	}
	val, ok := holder["expiry"]
	if !ok || val == nil {
		return 0
	}
	switch v := val.(type) {
	case json.Number:
		f, err := v.Float64()
		if err != nil || math.IsNaN(f) || math.IsInf(f, 0) {
			return 0
		}
		if f > 1e12 {
			return f / 1000
		}
		return f
	case string:
		if t, ok := parseISO8601(v); ok {
			return float64(t.UnixNano()) / 1e9
		}
	}
	return 0
}

func agyRefreshToken(raw string) string {
	var data map[string]any
	if err := json.Unmarshal([]byte(raw), &data); err != nil || data == nil {
		return ""
	}
	holder := data
	if tok, ok := data["token"].(map[string]any); ok {
		holder = tok
	}
	if s, ok := holder["refresh_token"].(string); ok {
		return s
	}
	return ""
}

func agyWrite(home, raw string) error {
	if home == primaryHome("agy") {
		var kept []string
		for _, u := range agyKeyringUsers {
			ok, err := agyKeyringHas(u)
			if err != nil {
				return err
			}
			if ok {
				kept = append(kept, u)
			}
		}
		targets := kept
		if len(targets) == 0 {
			targets = agyKeyringUsers
		}
		for _, username := range targets {
			_, _, storeCode, storeErr := runSecretTool(raw, "store", "--label=Antigravity CLI OAuth", "service", "gemini", "username", username)
			readOut, _, readCode, readErr := runSecretTool("", "lookup", "service", "gemini", "username", username)
			if storeErr != nil || storeCode != 0 || readErr != nil || readCode != 0 || strings.TrimSpace(readOut) != strings.TrimSpace(raw) {
				return accountErr("Couldn't store the Gemini sign-in in the keyring.")
			}
		}
	}
	tokenDir := filepath.Dir(filepath.Join(home, agyToken))
	if err := os.MkdirAll(tokenDir, 0o700); err != nil {
		return err
	}
	var targets []string
	for _, name := range agyTokens {
		if pathExists(filepath.Join(home, name)) {
			targets = append(targets, name)
		}
	}
	if len(targets) == 0 {
		targets = []string{agyToken}
	}
	for _, name := range targets {
		if err := writePrivate(filepath.Join(home, name), []byte(raw)); err != nil {
			return err
		}
	}
	return nil
}

func agyClear(home string) error {
	if home == primaryHome("agy") {
		var kept []string
		for _, u := range agyKeyringUsers {
			ok, err := agyKeyringHas(u)
			if err != nil {
				return err
			}
			if ok {
				kept = append(kept, u)
			}
		}
		for _, username := range kept {
			_, _, _, _ = runSecretTool("", "clear", "service", "gemini", "username", username)
			still, err := agyKeyringHas(username)
			if err != nil {
				return err
			}
			if still {
				return accountErr("Couldn't clear Gemini's sign-in from the keyring.")
			}
		}
	}
	for _, name := range agyTokens {
		if err := removeIfExists(filepath.Join(home, name)); err != nil {
			return err
		}
	}
	return nil
}

// ----------------------------------------------------------------- seating

type lockSpec struct {
	path  string
	stale time.Duration
}

func claudeLocks(homes []string) []lockSpec {
	seen := map[string]bool{}
	var locks []lockSpec
	for _, home := range homes {
		if seen[home] {
			continue
		}
		seen[home] = true
		locks = append(locks,
			lockSpec{filepath.Join(home, ".oauth_refresh.lock"), 60 * time.Second},
			lockSpec{resolvePath(home) + ".lock", 60 * time.Second},
		)
	}
	locks = append(locks, lockSpec{claudeAccountFile(primaryHome("claude")) + ".lock", 10 * time.Second})
	return locks
}

func acquireLockDirs(locks []lockSpec, wait time.Duration) (func(), error) {
	deadline := time.Now().Add(wait)
	var held []string
	release := func() {
		for i := len(held) - 1; i >= 0; i-- {
			_ = os.Remove(held[i])
		}
		held = nil
	}
	for _, lock := range locks {
		for {
			err := os.Mkdir(lock.path, 0o755)
			if err == nil {
				held = append(held, lock.path)
				break
			}
			if !errors.Is(err, os.ErrExist) {
				release()
				return nil, err
			}
			info, serr := os.Lstat(lock.path)
			if errors.Is(serr, os.ErrNotExist) {
				continue
			}
			if serr == nil && time.Since(info.ModTime()) > lock.stale {
				if rerr := os.Remove(lock.path); rerr == nil || errors.Is(rerr, os.ErrNotExist) {
					continue
				}
			}
			if time.Now().After(deadline) {
				release()
				return nil, accountErr("A Claude session is renewing its sign-in. Try again in a moment.")
			}
			time.Sleep(min(200*time.Millisecond, max(time.Millisecond, time.Until(deadline))))
		}
	}
	return release, nil
}

func withSeatLocks(provider string, homes []string, fn func() error) error {
	if provider != "claude" {
		return fn()
	}
	release, err := acquireLockDirs(claudeLocks(homes), 15*time.Second)
	if err != nil {
		return err
	}
	defer release()
	return fn()
}

// accountConfig reads a Claude account file while refusing corrupt JSON.
func accountConfig(path string) (map[string]json.RawMessage, error) {
	if !pathExists(path) {
		return map[string]json.RawMessage{}, nil
	}
	m, err := readRawJSONMap(path)
	if err != nil {
		return nil, accountErr("%s can't be read, so no login was moved.", path)
	}
	return m, nil
}

func putLogin(home, credentials string, profile json.RawMessage) error {
	path := claudeAccountFile(home)
	cfg, err := accountConfig(path)
	if err != nil {
		return err
	}
	if len(profile) == 0 || bytes.Equal(bytes.TrimSpace(profile), []byte("null")) {
		delete(cfg, "oauthAccount")
	} else {
		cfg["oauthAccount"] = profile
	}
	if err := writePrivate(filepath.Join(home, ".credentials.json"), []byte(credentials)); err != nil {
		return err
	}
	encoded, err := marshalIndented(cfg, false)
	if err != nil {
		return err
	}
	return writePrivate(path, encoded)
}

type seatedLogin struct {
	agyRaw     string
	claudeCred string
	claudeProf json.RawMessage
}

func claudeOAuthFromBytes(raw []byte) map[string]any {
	var m map[string]any
	if err := decodeJSONStrict(raw, &m); err != nil || m == nil {
		return nil
	}
	oauth, _ := m["claudeAiOauth"].(map[string]any)
	return oauth
}

func takeLogin(provider, home string) (*seatedLogin, error) {
	if provider == "agy" {
		raw, err := agyRead(home)
		if err != nil || raw == "" {
			return nil, err
		}
		return &seatedLogin{agyRaw: raw}, nil
	}
	cred, err := os.ReadFile(filepath.Join(home, ".credentials.json"))
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil, nil
		}
		return nil, err
	}
	if len(claudeOAuthFromBytes(cred)) == 0 {
		return nil, nil
	}
	cfg, err := accountConfig(claudeAccountFile(home))
	if err != nil {
		return nil, err
	}
	return &seatedLogin{claudeCred: string(cred), claudeProf: cfg["oauthAccount"]}, nil
}

func putSeated(provider, home string, login *seatedLogin) error {
	if login == nil {
		return accountErr("Missing %s login credentials", providers[provider].Name)
	}
	if provider == "agy" {
		return agyWrite(home, login.agyRaw)
	}
	return putLogin(home, login.claudeCred, login.claudeProf)
}

func claudeOAuth(home string) map[string]any {
	m := readJSONMap(filepath.Join(home, ".credentials.json"))
	if m == nil {
		return nil
	}
	oauth, _ := m["claudeAiOauth"].(map[string]any)
	return oauth
}

// loginKey returns a canonical comparable string representing the home's login
// ("" when empty).
func loginKey(provider, home string) (string, error) {
	if provider == "agy" {
		raw, err := agyRead(home)
		if err != nil {
			return "", err
		}
		return agyRefreshToken(raw), nil
	}
	oauth := claudeOAuth(home)
	if len(oauth) == 0 {
		return "", nil
	}
	b, err := json.Marshal(oauth) // Go's json.Marshal sorts map keys canonically.
	if err != nil {
		return "", nil
	}
	return string(b), nil
}

func hasLogin(provider, home string) (bool, error) {
	key, err := loginKey(provider, home)
	return key != "", err
}

func dropCopy(provider, home string) error {
	if provider == "agy" {
		for _, name := range agyTokens {
			if err := removeIfExists(filepath.Join(home, name)); err != nil {
				return err
			}
		}
		return nil
	}
	return removeIfExists(filepath.Join(home, ".credentials.json"))
}

func seatBlockers(provider, source string) []int {
	if provider != "agy" {
		return homeUsers(provider, source)
	}
	if source == primaryHome(provider) {
		return nil
	}
	return homeUsers(provider, source)
}

func prepareStore(provider string, a *Account) (string, error) {
	home := storeHome(provider, a)
	fresh := !pathExists(home)
	if err := linkShared(provider, home); err != nil {
		return "", err
	}
	if fresh {
		if err := carrySettings(provider, home); err != nil {
			return "", err
		}
	}
	return home, nil
}

// seat moves target's login into the primary home under the provider's locks.
func seat(provider string, reg *Registry, target *Account) ([]int, error) {
	if !providers[provider].Seated || reg.seatedID() == target.ID {
		return nil, nil
	}
	source := storeHome(provider, target)
	primary := primaryHome(provider)
	users := seatBlockers(provider, source)
	if len(users) > 0 {
		return users, nil
	}
	ok, err := hasLogin(provider, source)
	if err != nil || !ok {
		return nil, err
	}
	current := findAccount(reg, reg.seatedID())
	park, err := prepareStore(provider, current)
	if err != nil {
		return nil, err
	}
	var blockers []int
	err = withSeatLocks(provider, []string{primary, source, park}, func() error {
		if users := seatBlockers(provider, source); len(users) > 0 {
			blockers = users
			return nil
		}
		login, err := takeLogin(provider, source)
		if err != nil || login == nil {
			return err
		}
		seated, err := takeLogin(provider, primary)
		if err != nil {
			return err
		}
		if seated != nil {
			if err := putSeated(provider, park, seated); err != nil {
				return err
			}
		}
		if err := putSeated(provider, primary, login); err != nil {
			if seated != nil {
				_ = putSeated(provider, primary, seated)
			}
			return err
		}
		if users := seatBlockers(provider, source); len(users) > 0 {
			if seated != nil {
				_ = putSeated(provider, primary, seated)
			}
			blockers = users
			return nil
		}
		reg.setSeated(target.ID)
		if err := saveRegistry(provider, reg); err != nil {
			return err
		}
		return dropCopy(provider, source)
	})
	return blockers, err
}

// settle repairs a move cut short that left the primary's login duplicated in a store.
func settle(provider string, reg *Registry) error {
	if !providers[provider].Seated {
		return nil
	}
	primary := primaryHome(provider)
	key, err := loginKey(provider, primary)
	if err != nil || key == "" {
		return err
	}
	var holder *Account
	for _, a := range reg.Accounts {
		k, err := loginKey(provider, storeHome(provider, a))
		if err != nil {
			return err
		}
		if k == key {
			holder = a
			break
		}
	}
	if holder == nil {
		return nil
	}
	store := storeHome(provider, holder)
	if provider == "claude" {
		storeCfg, err := accountConfig(claudeAccountFile(store))
		if err != nil {
			return err
		}
		profileRaw := storeCfg["oauthAccount"]
		var profileObj map[string]any
		if len(profileRaw) > 0 && json.Unmarshal(profileRaw, &profileObj) == nil && profileObj != nil {
			path := claudeAccountFile(primary)
			cfg, err := accountConfig(path)
			if err != nil {
				return err
			}
			var curObj map[string]any
			if curRaw := cfg["oauthAccount"]; len(curRaw) > 0 {
				_ = json.Unmarshal(curRaw, &curObj)
			}
			if !reflect.DeepEqual(curObj["accountUuid"], profileObj["accountUuid"]) ||
				!reflect.DeepEqual(curObj["organizationUuid"], profileObj["organizationUuid"]) {
				err := withSeatLocks("claude", nil, func() error {
					cfg, err := accountConfig(path)
					if err != nil {
						return err
					}
					cfg["oauthAccount"] = profileRaw
					encoded, err := marshalIndented(cfg, false)
					if err != nil {
						return err
					}
					return writePrivate(path, encoded)
				})
				if err != nil {
					return err
				}
			}
		}
	}
	if reg.seatedID() != holder.ID {
		reg.setSeated(holder.ID)
		if err := saveRegistry(provider, reg); err != nil {
			return err
		}
	}
	if !homeInUse(provider, store) {
		if err := dropCopy(provider, store); err != nil {
			return err
		}
	}
	return nil
}

type followResult struct {
	Seated  bool   `json:"seated"`
	Moved   bool   `json:"moved"`
	Holders []int  `json:"holders"`
	Running string `json:"running,omitempty"`
	Staying *bool  `json:"staying,omitempty"`
}

func follow(provider string, reg *Registry, target *Account) (followResult, error) {
	if !providers[provider].Seated {
		return followResult{Holders: []int{}}, nil
	}
	before := reg.seatedID()
	holders, err := seat(provider, reg, target)
	if err != nil {
		return followResult{}, err
	}
	if holders == nil {
		holders = []int{}
	}
	seatedID := reg.seatedID()
	seatedAcc := findAccount(reg, seatedID)
	running := ""
	if seatedAcc != nil {
		running = labelOf(seatedAcc)
	}
	staying := provider == "agy" && seatedID != before && agyInUse()
	return followResult{
		Seated:  seatedID == target.ID,
		Moved:   seatedID != before,
		Holders: holders,
		Running: running,
		Staying: &staying,
	}, nil
}

func catchUp(provider string, reg *Registry) error {
	if !providers[provider].Seated {
		return nil
	}
	if err := settle(provider, reg); err != nil {
		return err
	}
	target := activeAccount(reg)
	if reg.seatedID() == target.ID {
		return nil
	}
	previous := findAccount(reg, reg.seatedID())
	res, err := follow(provider, reg, target)
	if err != nil {
		var accErr *AccountError
		if errors.As(err, &accErr) {
			return nil
		}
		return err
	}
	if !res.Moved {
		return nil
	}
	prevLabel := ""
	if previous != nil {
		prevLabel = labelOf(previous)
	}
	notify(
		provider,
		tr("omarchy-i18n agents.sessionsUse", "%1 sessions now use %2", providers[provider].Name, labelOf(target)),
		tr("omarchy-i18n agents.runningCaughtUp", "Running sessions on %1 moved over too.", prevLabel),
		nil,
	)
	return nil
}
