package luks

import (
	"fmt"
	"io"
	"os"
	"os/user"
	"path/filepath"
	"slices"
	"strings"
	"syscall"
)

const luksTPM2Usage = "Usage: omarchy-luks-tpm2 [--active|--disabling|enroll [--stage-for <user>]|disable [--clear-staged-for <user>]]"

// RunLuksTPM2 runs the omarchy-luks-tpm2 CLI with the given arguments (excluding argv[0])
// and returns the process exit code.
func RunLuksTPM2(args []string) int {
	return newTPM2App().run(args)
}

type tpm2App struct {
	testRoot            string
	euid                int
	selfDir             string
	stateDir            string
	stateFile           string
	pendingFile         string
	lockFile            string
	passwordlessState   string
	passwordlessDropin  string
	mkinitcpioConf      string
	mkinitcpioDropinDir string
	tpmTokenPlugin      string

	runner     runner
	stdin      io.Reader
	stdinIsTTY bool
	stdout     io.Writer
	stderr     io.Writer
	signalCh   chan os.Signal
}

func newTPM2App() *tpm2App {
	euid := os.Geteuid()
	testRoot := ""
	if euid != 0 {
		if v := os.Getenv("OMARCHY_LUKS_TPM2_TEST_ROOT"); v != "" {
			testRoot = strings.TrimRight(v, "/")
		}
	}

	selfDir := ""
	if exe, err := os.Executable(); err == nil {
		if realExe, err := filepath.EvalSymlinks(exe); err == nil {
			exe = realExe
		}
		selfDir = filepath.Dir(exe)
	}

	stdinIsTTY := false
	if fi, err := os.Stdin.Stat(); err == nil && fi.Mode()&os.ModeCharDevice != 0 {
		stdinIsTTY = true
	}

	app := newTPM2AppWithConfig(testRoot, euid, selfDir, os.Getenv("OMARCHY_TPM2_TOKEN_PLUGIN"), osRunner{})
	app.stdin = os.Stdin
	app.stdinIsTTY = stdinIsTTY
	app.stdout = os.Stdout
	app.stderr = os.Stderr
	return app
}

func newTPM2AppWithConfig(testRoot string, euid int, selfDir, tokenPluginEnv string, r runner) *tpm2App {
	testRoot = strings.TrimRight(testRoot, "/")
	plugin := "/usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"
	if testRoot != "" {
		if tokenPluginEnv != "" {
			plugin = tokenPluginEnv
		} else {
			plugin = testRoot + plugin
		}
	}

	stateDir := testRoot + "/var/lib/omarchy"
	return &tpm2App{
		testRoot:            testRoot,
		euid:                euid,
		selfDir:             selfDir,
		stateDir:            stateDir,
		stateFile:           stateDir + "/tpm2",
		pendingFile:         stateDir + "/tpm2.pending",
		lockFile:            testRoot + "/run/lock/omarchy-luks-tpm2.lock",
		passwordlessState:   stateDir + "/passwordless-login",
		passwordlessDropin:  testRoot + "/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf",
		mkinitcpioConf:      testRoot + "/etc/mkinitcpio.conf",
		mkinitcpioDropinDir: testRoot + "/etc/mkinitcpio.conf.d",
		tpmTokenPlugin:      plugin,
		runner:              r,
		stdin:               strings.NewReader(""),
		stdout:              io.Discard,
		stderr:              io.Discard,
	}
}

func (a *tpm2App) useRootPath() bool { return a.testRoot == "" }

func (a *tpm2App) usage() int {
	fmt.Fprintln(a.stderr, luksTPM2Usage)
	return 2
}

func (a *tpm2App) requireRoot(cmd string) bool {
	if a.testRoot == "" && a.euid != 0 {
		fmt.Fprintf(a.stderr, "omarchy-luks-tpm2: %s requires root.\n", cmd)
		return false
	}
	return true
}

func (a *tpm2App) run(args []string) int {
	if len(args) == 0 {
		return a.usage()
	}

	switch args[0] {
	case "-h", "--help":
		return a.usage()
	case "--active":
		if len(args) != 1 {
			return a.usage()
		}
		if _, ok := a.readState(); ok {
			return 0
		}
		return 1
	case "--disabling":
		if len(args) != 1 {
			return a.usage()
		}
		if a.disableInProgress() {
			return 0
		}
		return 1
	case "enroll":
		if !a.requireRoot("enroll") {
			return 1
		}
		stageUser := ""
		if len(args) == 3 && args[1] == "--stage-for" && args[2] != "" {
			stageUser = args[2]
		} else if len(args) != 1 {
			return a.usage()
		}
		return a.withLock(func() int { return a.enrollCore("passphrase", stageUser) })
	case "disable":
		if !a.requireRoot("disable") {
			return 1
		}
		clearUser := ""
		if len(args) == 3 && args[1] == "--clear-staged-for" && args[2] != "" {
			clearUser = args[2]
		} else if len(args) != 1 {
			return a.usage()
		}
		return a.withLock(func() int { return a.disableCore(clearUser) })
	case "__add_keyfile":
		if len(args) != 2 {
			return a.usage()
		}
		if !a.requireRoot("__add_keyfile") {
			return 1
		}
		return a.withLock(func() int { return a.addKeyfile(args[1]) })
	}

	internal := map[string]func() int{
		"__verify":         a.verifyTPM2,
		"__rekey":          func() int { return a.enrollCore("tpm2", "") },
		"__settle":         a.settleTPM2,
		"__reconcile":      a.reconcile,
		"__preflight":      a.preflight,
		"__rotate":         a.rotate,
		"__add_passphrase": a.addPassphrase,
	}
	fn, ok := internal[args[0]]
	if !ok || len(args) != 1 {
		return a.usage()
	}
	if !a.requireRoot(args[0]) {
		return 1
	}
	return a.withLock(fn)
}

func (a *tpm2App) withLock(fn func() int) int {
	if err := os.MkdirAll(filepath.Dir(a.lockFile), 0o755); err != nil {
		return 1
	}
	f, err := os.OpenFile(a.lockFile, os.O_CREATE|os.O_WRONLY, 0o644)
	if err != nil {
		return 1
	}
	defer f.Close()
	if err := syscall.Flock(int(f.Fd()), syscall.LOCK_EX); err != nil {
		return 1
	}
	defer syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	return fn()
}

func (a *tpm2App) hasTPM2Device() bool {
	for _, pattern := range []string{
		a.testRoot + "/sys/class/tpmrm/tpmrm*",
		a.testRoot + "/dev/tpmrm*",
	} {
		matches, _ := filepath.Glob(pattern)
		for _, m := range matches {
			if pathExists(m) {
				return true
			}
		}
	}
	return false
}

func (a *tpm2App) passwordlessLoginActive() bool {
	return isRegularNonSymlink(a.passwordlessState) && isRegularFile(a.passwordlessDropin)
}

func (a *tpm2App) rootLuksDevice() (string, error) {
	res := a.runner.run(cmdSpec{
		name:          "findmnt",
		args:          []string{"-no", "SOURCE", "/"},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	rootSource := strings.TrimSpace(res.stdout)
	if res.code != 0 || rootSource == "" {
		return "", fmt.Errorf("failed to resolve root mount source")
	}
	rootSource, _, _ = strings.Cut(rootSource, "[")

	lsblkRes := a.runner.run(cmdSpec{
		name:          "lsblk",
		args:          []string{"-nsrpo", "NAME,TYPE,FSTYPE", rootSource},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	if lsblkRes.code != 0 {
		return "", fmt.Errorf("lsblk failed")
	}
	dev, ok := ParseLsblkAncestry(lsblkRes.stdout)
	if !ok {
		return "", fmt.Errorf("crypt device without crypto_LUKS backing")
	}
	if dev == "" {
		return "", nil
	}
	rlRes := a.runner.run(cmdSpec{
		name:          "readlink",
		args:          []string{"-f", dev},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	if rlRes.code != 0 {
		return "", fmt.Errorf("readlink failed")
	}
	return strings.TrimSpace(rlRes.stdout), nil
}

func (a *tpm2App) resolveMkinitcpioHooks() string {
	var files []string
	if isRegularFile(a.mkinitcpioConf) {
		files = append(files, a.mkinitcpioConf)
	}
	if entries, err := os.ReadDir(a.mkinitcpioDropinDir); err == nil {
		for _, entry := range entries {
			name := entry.Name()
			if strings.HasPrefix(name, ".") || !strings.HasSuffix(name, ".conf") {
				continue
			}
			f := filepath.Join(a.mkinitcpioDropinDir, name)
			if isRegularFile(f) {
				files = append(files, f)
			}
		}
	}
	if len(files) == 0 {
		return ""
	}
	args := []string{
		"-c",
		`HOOKS=(); for cfg in "$@"; do source "$cfg" 2>/dev/null || true; done; printf "%s\n" "${HOOKS[*]:-}"`,
		"_",
	}
	args = append(args, files...)
	res := a.runner.run(cmdSpec{
		name:          "bash",
		args:          args,
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	return strings.TrimSpace(res.stdout)
}

func (a *tpm2App) supportsOmarchySplashEncrypt() bool {
	return SupportsOmarchySplashEncrypt(a.resolveMkinitcpioHooks())
}

// platformManagesLuksSlots returns true when the platform's boot package owns LUKS key slots
// (e.g. Apple Silicon) or platform resolution fails closed.
func (a *tpm2App) platformManagesLuksSlots() bool {
	var dispatcher string
	if a.testRoot != "" {
		p, err := a.runner.lookPath("omarchy-lifecycle-dispatch", false)
		if err != nil || p == "" {
			return false
		}
		dispatcher = p
	} else {
		candidate := filepath.Join(a.selfDir, "omarchy-lifecycle-dispatch")
		if _, err := a.runner.lookPath(candidate, true); err == nil {
			dispatcher = candidate
		} else if p, err := a.runner.lookPath("omarchy-lifecycle-dispatch", true); err == nil && p != "" {
			dispatcher = p
		} else {
			return true
		}
	}

	res := a.runner.run(cmdSpec{
		name:          dispatcher,
		args:          []string{"--resolve", "luks-slots"},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	return (res.code != 0 && res.code != 3) || strings.TrimSpace(res.stdout) != ""
}

func (a *tpm2App) tpm2PinEnrollMode() string {
	res := a.runner.run(cmdSpec{
		name:          "systemd-cryptenroll",
		args:          []string{"--help"},
		useRootPath:   a.useRootPath(),
		combineOutput: true,
	})
	if strings.Contains(res.stdout, "--tpm2-with-pin=BOOL|direct") {
		return "direct"
	}
	return "yes"
}

func (a *tpm2App) luksVersion(dev string) (string, error) {
	res := a.runner.run(cmdSpec{
		name:          "cryptsetup",
		args:          []string{"luksDump", dev},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	if res.code != 0 {
		return "", fmt.Errorf("cryptsetup luksDump failed")
	}
	return ParseLUKSVersion(res.stdout), nil
}

func (a *tpm2App) luksUUID(dev string) string {
	res := a.runner.run(cmdSpec{
		name:          "lsblk",
		args:          []string{"-dno", "UUID", dev},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	if res.code != 0 {
		return ""
	}
	return strings.TrimSpace(res.stdout)
}

func (a *tpm2App) luksMetadata(dev string) (*LUKSMetadata, error) {
	res := a.runner.run(cmdSpec{
		name:          "cryptsetup",
		args:          []string{"luksDump", "--dump-json-metadata", dev},
		useRootPath:   a.useRootPath(),
		captureStdout: true,
	})
	if res.code != 0 || strings.TrimSpace(res.stdout) == "" {
		return nil, fmt.Errorf("cryptsetup luksDump --dump-json-metadata failed")
	}
	return ParseLUKSMetadata(res.stdout)
}

func (a *tpm2App) luksMarkTokenSlot(dev, tokenType, slot string) error {
	payload := fmt.Sprintf(`{"type":%q,"keyslots":[%q]}`+"\n", tokenType, slot)
	res := a.runner.run(cmdSpec{
		name:        "cryptsetup",
		args:        []string{"token", "import", dev},
		stdin:       strings.NewReader(payload),
		useRootPath: a.useRootPath(),
	})
	if res.code != 0 {
		return fmt.Errorf("cryptsetup token import failed")
	}
	return nil
}

func (a *tpm2App) luksPruneOmarchyTokens(dev string) {
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return
	}
	for _, tid := range meta.OrphanOmarchyTokenIDs() {
		a.runner.run(cmdSpec{
			name:        "cryptsetup",
			args:        []string{"token", "remove", "--token-id", tid, dev},
			useRootPath: a.useRootPath(),
		})
	}
}

func (a *tpm2App) wipeSlot(dev, slot string) bool {
	return a.runner.run(cmdSpec{
		name:        "systemd-cryptenroll",
		args:        []string{"--wipe-slot=" + slot, dev},
		useRootPath: a.useRootPath(),
	}).code == 0
}

func (a *tpm2App) readState() (TPM2State, bool) {
	if !isRegularNonSymlink(a.stateFile) {
		return TPM2State{}, false
	}
	raw, err := os.ReadFile(a.stateFile)
	if err != nil {
		return TPM2State{}, false
	}
	return ParseTPM2State(string(raw))
}

func (a *tpm2App) writeState(uuid, slot, disableSlot string) error {
	st := TPM2State{UUID: uuid, Slot: slot, DisableSlot: disableSlot}
	return writeAtomicFile(a.stateFile, 0o644, []byte(st.Format()))
}

func (a *tpm2App) disableInProgress() bool {
	st, ok := a.readState()
	return ok && st.DisableSlot != ""
}

func (a *tpm2App) writePending(p PendingEnrollment) error {
	return writeAtomicFile(a.pendingFile, 0o644, []byte(p.Format()))
}

func newTPM2PinTokens(meta *LUKSMetadata, existingPinSlots []string) []TPM2PinToken {
	var out []TPM2PinToken
	for _, pt := range meta.TPM2PinTokens() {
		if pt.Slot != "" && !slices.Contains(existingPinSlots, pt.Slot) {
			out = append(out, pt)
		}
	}
	return out
}

func newTPM2PinSlots(meta *LUKSMetadata, existingPinSlots []string) []string {
	var extra []string
	for _, pt := range newTPM2PinTokens(meta, existingPinSlots) {
		extra = appendUnique(extra, pt.Slot)
	}
	return extra
}

func newBareSlots(meta *LUKSMetadata, preBareSlots []string) []string {
	var extra []string
	for _, s := range meta.PassphraseSlots() {
		if !slices.Contains(preBareSlots, s) {
			extra = appendUnique(extra, s)
		}
	}
	return extra
}

func (a *tpm2App) pendingUnmarkedSlots(uuid string, meta *LUKSMetadata) ([]string, error) {
	if !isRegularNonSymlink(a.pendingFile) {
		return nil, nil
	}
	raw, err := os.ReadFile(a.pendingFile)
	if err != nil {
		return nil, nil
	}
	p := ParsePendingEnrollment(string(raw))
	if p.DeviceUUID == "" || p.DeviceUUID != uuid {
		return nil, nil
	}

	extra := newTPM2PinSlots(meta, p.PrePinSlots)
	if len(extra) > 1 {
		fmt.Fprintf(a.stderr, "Multiple unmarked TPM2 PIN slots (%s) found after an interrupted enrollment; cannot determine ownership safely.\n", strings.Join(extra, " "))
		return nil, fmt.Errorf("ambiguous pending TPM2 PIN slots")
	}
	return extra, nil
}

func (a *tpm2App) pendingUnmarkedRecoverySlots(uuid string, meta *LUKSMetadata) ([]string, error) {
	if !isRegularNonSymlink(a.pendingFile) {
		return nil, nil
	}
	raw, err := os.ReadFile(a.pendingFile)
	if err != nil {
		return nil, nil
	}
	p := ParsePendingEnrollment(string(raw))
	if p.DeviceUUID == "" || p.DeviceUUID != uuid || !p.RecoveryInProgress {
		return nil, nil
	}

	extra := newBareSlots(meta, p.PreBareSlots)
	if len(extra) == 0 {
		return nil, nil
	}
	if len(extra) > 1 {
		fmt.Fprintf(a.stderr, "Multiple unmarked bare keyslots (%s) found after an interrupted recovery key enrollment; cannot determine ownership safely.\n", strings.Join(extra, " "))
		return nil, fmt.Errorf("ambiguous pending recovery keyslots")
	}
	if p.RecoverySlot == "" || extra[0] != p.RecoverySlot {
		fmt.Fprintf(a.stderr, "Unmarked bare keyslot %s found after an interrupted recovery key enrollment without a recorded RECOVERY_SLOT; inspect keyslots before retrying.\n", extra[0])
		return nil, fmt.Errorf("unverified pending recovery keyslot")
	}
	return extra, nil
}

func (a *tpm2App) readTwoSecrets() (string, string) {
	if a.stdinIsTTY {
		return "", ""
	}
	return ReadTwoSecrets(a.stdin)
}

func (a *tpm2App) lookupUserHome(username string) (string, error) {
	if username == "" || strings.HasPrefix(username, "-") || strings.ContainsAny(username, ":\n\r\x00/") {
		return "", fmt.Errorf("invalid target user")
	}
	res := a.runner.run(cmdSpec{
		name:          "getent",
		args:          []string{"passwd", "--", username},
		captureStdout: true,
		useRootPath:   a.useRootPath(),
	})
	var home string
	if res.code == 0 {
		line := strings.TrimSpace(res.stdout)
		if nl := strings.IndexByte(line, '\n'); nl >= 0 {
			line = line[:nl]
		}
		fields := strings.Split(line, ":")
		if len(fields) >= 6 && fields[0] == username {
			home = fields[5]
		}
	} else if res.code == 127 {
		if u, err := user.Lookup(username); err == nil {
			home = u.HomeDir
		}
	}
	if home == "" || !filepath.IsAbs(home) || !isDirNonSymlink(home) {
		return "", fmt.Errorf("invalid target user home")
	}
	return home, nil
}

func (a *tpm2App) stageRecoveryKeyForUser(username, rk string) error {
	if a.testRoot != "" {
		dir := filepath.Join(a.testRoot, "home", username, ".local", "state", "omarchy")
		dst := filepath.Join(dir, "disk-recovery-key")
		return writeAtomicFile(dst, 0o600, []byte(rk+"\n"))
	}

	homeDir, err := a.lookupUserHome(username)
	if err != nil {
		return err
	}
	dir := filepath.Join(homeDir, ".local", "state", "omarchy")
	// Drop privileges to the target user so symlinks inside $HOME cannot redirect root writes.
	script := `
set -eu
umask 077
dir=$1
dst="$dir/disk-recovery-key"
mkdir -p "$dir"
[ ! -L "$dst" ] || rm -f -- "$dst"
tmp=$(mktemp "$dst.XXXXXX")
trap 'rm -f -- "${tmp:-}"' EXIT
chmod 0600 "$tmp"
cat >"$tmp"
sync "$tmp" 2>/dev/null || true
mv -f "$tmp" "$dst"
sync -f "$dir"
`
	if a.runner.run(cmdSpec{
		name:        "runuser",
		args:        []string{"-u", username, "--", "sh", "-c", script, "_", dir},
		stdin:       strings.NewReader(rk + "\n"),
		useRootPath: a.useRootPath(),
	}).code != 0 {
		return fmt.Errorf("runuser staging failed")
	}
	return nil
}

func (a *tpm2App) clearStagedRecoveryKeyForUser(username string) error {
	if a.testRoot != "" {
		dst := filepath.Join(a.testRoot, "home", username, ".local", "state", "omarchy", "disk-recovery-key")
		if isRegularNonSymlink(dst) {
			if err := os.Remove(dst); err != nil {
				return err
			}
			return syncDir(filepath.Dir(dst))
		}
		return nil
	}

	homeDir, err := a.lookupUserHome(username)
	if err != nil {
		return err
	}
	script := `
cd "$1" || exit 1
dst=.local/state/omarchy/disk-recovery-key
if [ -f "$dst" ] && [ ! -L "$dst" ]; then
  rm -f -- "$dst" && sync -f "${dst%/*}"
fi
`
	if a.runner.run(cmdSpec{
		name:        "runuser",
		args:        []string{"-u", username, "--", "sh", "-c", script, "_", homeDir},
		useRootPath: a.useRootPath(),
	}).code != 0 {
		return fmt.Errorf("runuser clear staged key failed")
	}
	return nil
}

func (a *tpm2App) testPassphrase(dev, secret, keySlot string) int {
	args := []string{"open", "--test-passphrase", "--token-type", "passphrase-only"}
	if keySlot != "" {
		args = append(args, "--key-slot", keySlot)
	}
	args = append(args, "--key-file", "-", dev)
	return a.runner.run(cmdSpec{
		name:        "cryptsetup",
		args:        args,
		stdin:       strings.NewReader(secret),
		useRootPath: a.useRootPath(),
	}).code
}

func (a *tpm2App) testTPM2Token(dev, tokenID, pin string) int {
	return a.runner.run(cmdSpec{
		name:        "cryptsetup",
		args:        []string{"open", "--test-passphrase", "--token-only", "--token-id=" + tokenID, dev},
		stdin:       strings.NewReader(pin),
		useRootPath: a.useRootPath(),
	}).code
}

func makeCredDir() (string, error) {
	dir, err := os.MkdirTemp("", "omarchy-luks-*")
	if err != nil {
		return "", err
	}
	if err := os.Chmod(dir, 0o700); err != nil {
		os.RemoveAll(dir)
		return "", err
	}
	return dir, nil
}

func writeSecretFile(path, secret string) error {
	return os.WriteFile(path, []byte(secret), 0o600)
}

// enrollTx owns an enrollment transaction exclusively on the calling goroutine.
// Signals only set a cancellation flag via watcher; cleanup runs deterministically
// once any active cryptsetup/cryptenroll command returns.
type enrollTx struct {
	app                *tpm2App
	dev                string
	unlockMode         string
	stageUser          string
	watcher            *termWatcher
	credDir            string
	preBareSlots       []string
	existingPinSlots   []string
	ownedBefore        []string
	recoveryAddStarted bool
	recoveryKey        string
	createdRecovery    bool
	newRecoverySlot    string
	stagedRK           bool
	pendingWritten     bool
	enrollStarted      bool
	newSlot            string
	rollbackArmed      bool
}

func (tx *enrollTx) checkInterrupted() int {
	return tx.watcher.exitCode()
}

func (tx *enrollTx) failCode() int {
	if sigRC := tx.checkInterrupted(); sigRC != 0 {
		return sigRC
	}
	return 1
}

func (tx *enrollTx) removeCredDir() {
	if tx.credDir != "" {
		os.RemoveAll(tx.credDir)
		tx.credDir = ""
	}
}

func (tx *enrollTx) disarm() {
	tx.rollbackArmed = false
}

func (tx *enrollTx) cleanup(rc int) {
	tx.removeCredDir()
	if !tx.rollbackArmed || rc == 0 {
		return
	}

	keepPending := false

	var metaRB *LUKSMetadata
	if tx.enrollStarted {
		var err error
		metaRB, err = tx.app.luksMetadata(tx.dev)
		if err != nil {
			keepPending = true
		}
	}
	if tx.newSlot == "" && tx.enrollStarted && metaRB != nil {
		extra := newTPM2PinSlots(metaRB, tx.existingPinSlots)
		switch len(extra) {
		case 0:
		case 1:
			tx.newSlot = extra[0]
		default:
			fmt.Fprintf(tx.app.stderr, "Multiple new TPM2 PIN slots (%s) found during rollback; retaining pending journal.\n", strings.Join(extra, " "))
			keepPending = true
		}
	}
	if tx.newSlot != "" {
		priorAlive := tx.unlockMode != "tpm2"
		if tx.unlockMode == "tpm2" && metaRB != nil {
			for _, s := range tx.ownedBefore {
				if s != tx.newSlot && metaRB.HasKeyslot(s) {
					priorAlive = true
					break
				}
			}
		}
		if priorAlive {
			if !tx.app.wipeSlot(tx.dev, tx.newSlot) {
				keepPending = true
			}
		} else {
			// systemd-cryptenroll already auto-wiped the prior matching-PCR TPM2 slot;
			// ensure newSlot carries the omarchy-tpm2 marker so early-boot unlock still works,
			// and keep tpm2.pending so __settle can clean up.
			if metaRB != nil && !slices.Contains(metaRB.OmarchyTPM2Slots(), tx.newSlot) {
				_ = tx.app.luksMarkTokenSlot(tx.dev, omarchyTPM2TokenType, tx.newSlot)
			}
			keepPending = true
		}
	}

	if tx.newRecoverySlot == "" && tx.recoveryAddStarted {
		metaRB, err := tx.app.luksMetadata(tx.dev)
		if err != nil {
			keepPending = true
		} else {
			extraBare := newBareSlots(metaRB, tx.preBareSlots)
			switch len(extraBare) {
			case 0:
			case 1:
				if tx.recoveryKey != "" && tx.app.testPassphrase(tx.dev, tx.recoveryKey, extraBare[0]) == 0 {
					tx.newRecoverySlot = extraBare[0]
				} else {
					fmt.Fprintf(tx.app.stderr, "New bare keyslot %s does not match the generated recovery key; refusing to wipe it during rollback.\n", extraBare[0])
					keepPending = true
				}
			default:
				fmt.Fprintf(tx.app.stderr, "Multiple new bare keyslots (%s) found during rollback; cannot determine recovery slot ownership safely.\n", strings.Join(extraBare, " "))
				keepPending = true
			}
		}
	}
	rkCleaned := true
	if tx.newRecoverySlot != "" && !tx.app.wipeSlot(tx.dev, tx.newRecoverySlot) {
		rkCleaned = false
		keepPending = true
	}

	if tx.stagedRK && rkCleaned {
		if err := tx.app.clearStagedRecoveryKeyForUser(tx.stageUser); err != nil {
			keepPending = true
		}
	}

	tx.recoveryKey = ""
	tx.app.luksPruneOmarchyTokens(tx.dev)
	if tx.pendingWritten && !keepPending {
		os.Remove(tx.app.pendingFile)
	}
}

func (a *tpm2App) enrollCore(unlockMode, stageUser string) (rc int) {
	if a.disableInProgress() {
		fmt.Fprintln(a.stderr, "Finish disabling TPM2 disk unlock before enrolling another key.")
		return 1
	}
	if !a.hasTPM2Device() {
		return 1
	}
	if unlockMode == "passphrase" &&
		(a.passwordlessLoginActive() || !a.supportsOmarchySplashEncrypt() || a.platformManagesLuksSlots()) {
		return 1
	}

	unlockSecret, newPin := a.readTwoSecrets()
	if newPin == "" {
		newPin = unlockSecret
	}
	if unlockSecret == "" || newPin == "" {
		return 1
	}

	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 1
	}
	if ver, err := a.luksVersion(dev); err != nil || ver != "2" {
		return 1
	}
	uuid := a.luksUUID(dev)
	if uuid == "" {
		return 1
	}
	metaBefore, err := a.luksMetadata(dev)
	if err != nil || metaBefore.SeveralPeople() {
		return 1
	}

	watcher := watchTermSignals(a.signalCh)
	defer watcher.stop()

	if unlockMode == "passphrase" {
		if vrc := a.testPassphrase(dev, unlockSecret, ""); vrc == 2 {
			if sigRC := watcher.exitCode(); sigRC != 0 {
				return sigRC
			}
			return 2
		} else if vrc != 0 {
			if sigRC := watcher.exitCode(); sigRC != 0 {
				return sigRC
			}
			return 1
		}
	}
	if sigRC := watcher.exitCode(); sigRC != 0 {
		return sigRC
	}

	var existingPinSlots []string
	for _, pt := range metaBefore.TPM2PinTokens() {
		existingPinSlots = appendUnique(existingPinSlots, pt.Slot)
	}
	ownedBefore := appendUnique(nil, metaBefore.OmarchyTPM2Slots()...)
	pendingSlots, err := a.pendingUnmarkedSlots(uuid, metaBefore)
	if err != nil {
		return 1
	}
	ownedBefore = appendUnique(ownedBefore, pendingSlots...)
	pendingRecovery, err := a.pendingUnmarkedRecoverySlots(uuid, metaBefore)
	if err != nil {
		return 1
	}
	if len(pendingRecovery) == 1 {
		// Clean up a single leftover unmarked recovery keyslot from an interrupted
		// enrollment only when at least one other passphrase slot remains intact
		// and cryptsetup definitely confirms the caller's passphrase does not unlock it.
		if unlockMode == "passphrase" {
			rcTest := a.testPassphrase(dev, unlockSecret, pendingRecovery[0])
			if sigRC := watcher.exitCode(); sigRC != 0 {
				return sigRC
			}
			if rcTest == 0 {
				fmt.Fprintf(a.stderr, "Refusing to wipe keyslot %s because it unlocks with the provided passphrase.\n", pendingRecovery[0])
				return 1
			}
			if rcTest != 2 {
				fmt.Fprintf(a.stderr, "Refusing to wipe keyslot %s because passphrase check did not confirm a mismatch (exit %d).\n", pendingRecovery[0], rcTest)
				return 1
			}
		}
		if sigRC := watcher.exitCode(); sigRC != 0 {
			return sigRC
		}
		if len(metaBefore.PassphraseSlots()) <= 1 || !a.wipeSlot(dev, pendingRecovery[0]) {
			if sigRC := watcher.exitCode(); sigRC != 0 {
				return sigRC
			}
			return 1
		}
		if sigRC := watcher.exitCode(); sigRC != 0 {
			return sigRC
		}
		metaBefore, err = a.luksMetadata(dev)
		if err != nil {
			return 1
		}
	}
	existingRecoverySlots := metaBefore.RecoverySlots()

	tx := &enrollTx{
		app:              a,
		dev:              dev,
		unlockMode:       unlockMode,
		stageUser:        stageUser,
		watcher:          watcher,
		existingPinSlots: existingPinSlots,
		ownedBefore:      ownedBefore,
		rollbackArmed:    true,
	}
	defer func() { tx.cleanup(rc) }()

	cDir, err := makeCredDir()
	if err != nil {
		return 1
	}
	tx.credDir = cDir

	if unlockMode == "tpm2" {
		if err := writeSecretFile(filepath.Join(cDir, "cryptenroll.tpm2-pin"), unlockSecret); err != nil {
			return 1
		}
	} else {
		if err := writeSecretFile(filepath.Join(cDir, "cryptenroll.passphrase"), unlockSecret); err != nil {
			return 1
		}
	}
	if err := writeSecretFile(filepath.Join(cDir, "cryptenroll.new-tpm2-pin"), newPin); err != nil {
		return 1
	}
	unlockSecret = ""

	if sigRC := tx.checkInterrupted(); sigRC != 0 {
		return sigRC
	}

	// Step 1: Ensure a 24-character recovery key slot exists before touching Keyslot 0.
	if len(existingRecoverySlots) == 0 {
		if unlockMode != "passphrase" {
			return 1
		}
		if stageUser == "" {
			fmt.Fprintln(a.stderr, "Creating a recovery key requires --stage-for <user> so the key can be delivered.")
			return 1
		}
		tx.createdRecovery = true
		tx.preBareSlots = metaBefore.PassphraseSlots()
		generatedRK, err := GenerateRecoveryKey()
		if err != nil {
			return 1
		}
		rkPath := filepath.Join(cDir, "recovery.key")
		if err := writeSecretFile(rkPath, generatedRK); err != nil {
			return 1
		}
		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
		// Persist the pending journal BEFORE adding the recovery keyslot so
		// ambiguous ownership or early rollback failure never leaves an
		// untracked recovery slot.
		if err := a.writePending(PendingEnrollment{
			DeviceUUID:         uuid,
			PrePinSlots:        existingPinSlots,
			PreBareSlots:       tx.preBareSlots,
			RecoveryInProgress: true,
		}); err != nil {
			return 1
		}
		tx.pendingWritten = true
		tx.recoveryKey = generatedRK
		tx.recoveryAddStarted = true
		addRes := a.runner.run(cmdSpec{
			name: "cryptsetup",
			args: []string{
				"luksAddKey", "--pbkdf", "argon2id", "--iter-time", "500",
				"--key-file", filepath.Join(cDir, "cryptenroll.passphrase"),
				dev, rkPath,
			},
			useRootPath: a.useRootPath(),
		})
		os.Remove(rkPath)
		if addRes.code != 0 {
			return tx.failCode()
		}

		metaRK, err := a.luksMetadata(dev)
		if err != nil {
			return tx.failCode()
		}
		addedBareSlots := newBareSlots(metaRK, tx.preBareSlots)
		if len(addedBareSlots) != 1 {
			if len(addedBareSlots) > 1 {
				fmt.Fprintf(a.stderr, "Multiple new bare keyslots (%s) found during recovery key enrollment; cannot determine ownership safely.\n", strings.Join(addedBareSlots, " "))
			}
			return 1
		}
		tx.newRecoverySlot = addedBareSlots[0]
		// Record the exact recovery keyslot in the pending journal so a retry after
		// a failed rollback never guesses ownership of an unmarked bare keyslot.
		if err := a.writePending(PendingEnrollment{
			DeviceUUID:         uuid,
			PrePinSlots:        existingPinSlots,
			PreBareSlots:       tx.preBareSlots,
			RecoveryInProgress: true,
			RecoverySlot:       tx.newRecoverySlot,
		}); err != nil {
			return 1
		}

		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
		if err := a.stageRecoveryKeyForUser(stageUser, generatedRK); err != nil {
			return 1
		}
		tx.stagedRK = true

		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
		if err := a.luksMarkTokenSlot(dev, omarchyRecoveryTokenType, tx.newRecoverySlot); err != nil {
			return tx.failCode()
		}
		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
	}

	// Step 2: Enroll TPM2+PIN slot with empty PCRs (hardware-bound, no BIOS-update lockouts).
	if !tx.pendingWritten {
		if err := a.writePending(PendingEnrollment{
			DeviceUUID:  uuid,
			PrePinSlots: existingPinSlots,
		}); err != nil {
			return 1
		}
		tx.pendingWritten = true
	}
	tx.enrollStarted = true

	if sigRC := tx.checkInterrupted(); sigRC != 0 {
		return sigRC
	}

	enrollArgs := []string{
		"--tpm2-device=auto",
		"--tpm2-pcrs=",
		"--tpm2-with-pin=" + a.tpm2PinEnrollMode(),
	}
	if unlockMode == "tpm2" {
		enrollArgs = append(enrollArgs, "--unlock-tpm2-device=auto")
	}
	enrollArgs = append(enrollArgs, dev)
	if a.runner.run(cmdSpec{
		name:        "systemd-cryptenroll",
		args:        enrollArgs,
		extraEnv:    []string{"CREDENTIALS_DIRECTORY=" + cDir},
		useRootPath: a.useRootPath(),
	}).code != 0 {
		return tx.failCode()
	}

	metaAfter, err := a.luksMetadata(dev)
	if err != nil {
		return tx.failCode()
	}
	addedPinTokens := newTPM2PinTokens(metaAfter, existingPinSlots)
	addedPinSlots := newTPM2PinSlots(metaAfter, existingPinSlots)
	if len(addedPinSlots) != 1 || len(addedPinTokens) != 1 || addedPinTokens[0].TokenID == "" {
		if len(addedPinSlots) > 1 || len(addedPinTokens) > 1 {
			fmt.Fprintf(a.stderr, "Multiple new TPM2 PIN slots (%s) found during enrollment; cannot determine ownership safely.\n", strings.Join(addedPinSlots, " "))
		}
		return 1
	}
	foundSlot := addedPinTokens[0].Slot
	newTid := addedPinTokens[0].TokenID
	tx.newSlot = foundSlot

	if sigRC := tx.checkInterrupted(); sigRC != 0 {
		return sigRC
	}
	// Early boot picks one marked token. Keep it on the old token until verification
	// unless cryptenroll already removed that token and this is the only one left.
	deferMarker := metaAfter.OmarchyTPM2TokenID() != ""
	if !deferMarker {
		if err := a.luksMarkTokenSlot(dev, omarchyTPM2TokenType, foundSlot); err != nil {
			return tx.failCode()
		}
		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
	}

	// Step 3: Live-verify the new TPM2 token unlocks the drive BEFORE retiring old slots.
	if a.testTPM2Token(dev, newTid, newPin) != 0 {
		return tx.failCode()
	}
	// If interrupted during or right after PIN verification, rollback is still safe.
	if sigRC := tx.checkInterrupted(); sigRC != 0 {
		return sigRC
	}
	newPin = ""
	tx.removeCredDir()
	if deferMarker {
		if err := a.luksMarkTokenSlot(dev, omarchyTPM2TokenType, foundSlot); err != nil {
			return tx.failCode()
		}
		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
	}

	// Disarm rollback before retiring previous slots.
	tx.disarm()

	retireFailed := false
	for _, s := range ownedBefore {
		if s == foundSlot || !metaAfter.HasKeyslot(s) {
			continue
		}
		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
		if !a.wipeSlot(dev, s) {
			retireFailed = true
		}
		if sigRC := tx.checkInterrupted(); sigRC != 0 {
			return sigRC
		}
	}
	a.luksPruneOmarchyTokens(dev)

	// On initial enrollment, wipe bare passphrase slots once TPM2 + recovery key delivery are confirmed.
	if unlockMode == "passphrase" {
		if tx.createdRecovery && !tx.stagedRK {
			return 1
		}
		metaFinal, err := a.luksMetadata(dev)
		if err != nil || metaFinal.OmarchyTPM2TokenID() == "" || len(metaFinal.RecoverySlots()) == 0 {
			return 1
		}
		for _, s := range metaFinal.PassphraseSlots() {
			if sigRC := tx.checkInterrupted(); sigRC != 0 {
				return sigRC
			}
			if !a.wipeSlot(dev, s) {
				return 1
			}
			if sigRC := tx.checkInterrupted(); sigRC != 0 {
				return sigRC
			}
		}
	}

	if err := a.writeState(uuid, foundSlot, ""); err != nil {
		return 1
	}
	if !retireFailed {
		os.Remove(a.pendingFile)
		return 0
	}
	return 1
}

func (a *tpm2App) disableCore(clearUser string) int {
	st, ok := a.readState()
	if !ok {
		return 1
	}
	pin, _ := a.readTwoSecrets()
	if pin == "" {
		return 2
	}

	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 1
	}
	if ver, err := a.luksVersion(dev); err != nil || ver != "2" {
		return 1
	}
	uuid := a.luksUUID(dev)
	if uuid != st.UUID {
		return 1
	}
	metaBefore, err := a.luksMetadata(dev)
	if err != nil {
		return 1
	}

	ownedTPMSlots := appendUnique(nil, metaBefore.OmarchyTPM2Slots()...)
	pendingSlots, err := a.pendingUnmarkedSlots(uuid, metaBefore)
	if err != nil {
		return 1
	}
	ownedTPMSlots = appendUnique(ownedTPMSlots, pendingSlots...)
	omarchyRecoverySlots := appendUnique(nil, metaBefore.OmarchyRecoverySlots()...)
	pendingRecovery, err := a.pendingUnmarkedRecoverySlots(uuid, metaBefore)
	if err != nil {
		return 1
	}
	passSlot := st.DisableSlot
	if passSlot != "" && slices.Contains(pendingRecovery, passSlot) &&
		metaBefore.HasKeyslot(passSlot) && slices.Contains(metaBefore.PassphraseSlots(), passSlot) &&
		a.testPassphrase(dev, pin, passSlot) == 0 {
		pendingRecovery = slices.DeleteFunc(pendingRecovery, func(s string) bool { return s == passSlot })
	}
	if len(pendingRecovery) != 0 {
		fmt.Fprintf(a.stderr, "Cannot confirm ownership of unmarked recovery keyslot %s. Inspect the keyslots before disabling TPM2.\n", pendingRecovery[0])
		return 1
	}

	if passSlot != "" && metaBefore.HasKeyslot(passSlot) {
		if !slices.Contains(metaBefore.PassphraseSlots(), passSlot) {
			return 1
		}
		if a.testPassphrase(dev, pin, passSlot) != 0 {
			return 2
		}
	} else {
		if len(ownedTPMSlots) > 1 {
			fmt.Fprintln(a.stderr, "Run omarchy-drive-password to settle the TPM2 key slots before disabling disk unlock.")
			return 1
		}
		tpmTid := metaBefore.OmarchyTPM2TokenID()
		if tpmTid == "" {
			return 1
		}
		if a.testTPM2Token(dev, tpmTid, pin) != 0 {
			return 2
		}

		if passSlot == "" {
			passSlot = metaBefore.FirstFreeKeyslot()
			if passSlot == "" {
				return 1
			}
			// Record the destination before adding the slot so a retry never guesses its identity.
			if err := a.writeState(uuid, st.Slot, passSlot); err != nil {
				return 1
			}
		}
		if err := syncDir(a.stateDir); err != nil {
			return 1
		}

		credDir, err := makeCredDir()
		if err != nil {
			return 1
		}
		watcher := watchTermSignals(a.signalCh)
		defer watcher.stop()
		defer os.RemoveAll(credDir)

		passFile := filepath.Join(credDir, "passphrase")
		if err := writeSecretFile(passFile, pin); err != nil {
			return 1
		}
		if sigRC := watcher.exitCode(); sigRC != 0 {
			return sigRC
		}
		addRes := a.runner.run(cmdSpec{
			name: "cryptsetup",
			args: []string{
				"luksAddKey", "--pbkdf", "argon2id", "--new-key-slot", passSlot,
				"--token-only", "--token-id=" + tpmTid, dev, passFile,
			},
			stdin:       strings.NewReader(pin),
			useRootPath: a.useRootPath(),
		})
		os.RemoveAll(credDir)
		if addRes.code != 0 {
			if sigRC := watcher.exitCode(); sigRC != 0 {
				return sigRC
			}
			return 1
		}
		if sigRC := watcher.exitCode(); sigRC != 0 {
			return sigRC
		}
		if a.testPassphrase(dev, pin, passSlot) != 0 {
			a.wipeSlot(dev, passSlot)
			return 1
		}
	}
	pin = ""

	retireFailed := false
	for _, s := range append(slices.Clone(ownedTPMSlots), omarchyRecoverySlots...) {
		if s != "" && s != passSlot && !a.wipeSlot(dev, s) {
			retireFailed = true
		}
	}
	a.luksPruneOmarchyTokens(dev)
	if retireFailed {
		return 1
	}

	if clearUser != "" {
		if err := a.clearStagedRecoveryKeyForUser(clearUser); err != nil {
			return 1
		}
	}
	os.Remove(a.pendingFile)
	if err := os.Remove(a.stateFile); err != nil && !os.IsNotExist(err) {
		return 1
	}
	return 0
}

func (a *tpm2App) verifyTPM2() int {
	if a.disableInProgress() {
		fmt.Fprintln(a.stderr, "Run omarchy security tpm to finish disabling TPM2 disk unlock.")
		return 1
	}
	secret, _ := a.readTwoSecrets()
	if secret == "" {
		return 2
	}
	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 1
	}
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return 1
	}
	tid := meta.OmarchyTPM2TokenID()
	if tid == "" {
		return 1
	}
	rc := a.testTPM2Token(dev, tid, secret)
	secret = ""
	if rc == 0 {
		return 0
	}
	return 2
}

func (a *tpm2App) settleTPM2() int {
	if a.disableInProgress() {
		return 1
	}
	secret, _ := a.readTwoSecrets()
	if secret == "" {
		return 2
	}
	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 1
	}
	uuid := a.luksUUID(dev)
	if uuid == "" {
		return 1
	}
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return 1
	}

	markedSlots := appendUnique(nil, meta.OmarchyTPM2Slots()...)
	managedSlots := slices.Clone(markedSlots)
	pendingSlots, err := a.pendingUnmarkedSlots(uuid, meta)
	if err != nil {
		return 1
	}
	pendingRecovery, err := a.pendingUnmarkedRecoverySlots(uuid, meta)
	if err != nil {
		return 1
	}
	managedSlots = appendUnique(managedSlots, pendingSlots...)
	if len(managedSlots) == 0 {
		return 1
	}

	keptSlot := ""
	for _, pt := range meta.TPM2PinTokens() {
		if pt.TokenID != "" && pt.Slot != "" && slices.Contains(managedSlots, pt.Slot) &&
			a.testTPM2Token(dev, pt.TokenID, secret) == 0 {
			keptSlot = pt.Slot
		}
	}
	secret = ""
	if keptSlot == "" {
		return 2
	}

	if !slices.Contains(markedSlots, keptSlot) {
		if err := a.luksMarkTokenSlot(dev, omarchyTPM2TokenType, keptSlot); err != nil {
			return 1
		}
	}
	for _, s := range managedSlots {
		if s != keptSlot && !a.wipeSlot(dev, s) {
			return 1
		}
	}
	a.luksPruneOmarchyTokens(dev)
	if len(pendingRecovery) == 0 {
		os.Remove(a.pendingFile)
	}
	if err := a.writeState(uuid, keptSlot, ""); err != nil {
		return 1
	}
	return 0
}

func (a *tpm2App) reconcile() int {
	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 0
	}
	if ver, err := a.luksVersion(dev); err != nil || ver != "2" {
		return 0
	}
	uuid := a.luksUUID(dev)
	if uuid == "" {
		return 0
	}
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return 0
	}

	tpmTid := meta.OmarchyTPM2TokenID()
	tpmSlots := appendUnique(nil, meta.OmarchyTPM2Slots()...)
	bareSlots := meta.PassphraseSlots()

	st, hadState := a.readState()
	if hadState {
		if st.DisableSlot != "" || isRegularFile(a.pendingFile) {
			return 0
		}
		if len(tpmSlots) == 0 && len(bareSlots) > 0 {
			os.Remove(a.stateFile)
			return 0
		}
	}

	if tpmTid != "" {
		liveSlot := meta.TokenFirstKeyslot(tpmTid)
		if !hadState && isRegularFile(a.pendingFile) {
			if len(bareSlots) > 0 || len(tpmSlots) != 1 || liveSlot == "" {
				return 0
			}
			pendingOut, err := a.pendingUnmarkedSlots(uuid, meta)
			if err != nil || len(pendingOut) > 1 || (len(pendingOut) == 1 && pendingOut[0] != liveSlot) {
				return 0
			}
			if err := a.writeState(uuid, liveSlot, ""); err != nil {
				return 1
			}
			os.Remove(a.pendingFile)
			return 0
		}
		if !hadState && len(bareSlots) > 0 && !a.passwordlessLoginActive() {
			return 0
		}
		if liveSlot != "" && (st.UUID != uuid || st.Slot != liveSlot) {
			if err := a.writeState(uuid, liveSlot, ""); err != nil {
				return 1
			}
		}
	}
	return 0
}

func (a *tpm2App) preflight() int {
	if a.reconcile() != 0 {
		return 1
	}

	if st, ok := a.readState(); ok {
		omarchyRK, otherRK := 0, 0
		if dev, err := a.rootLuksDevice(); err == nil && dev != "" {
			if ver, err := a.luksVersion(dev); err == nil && ver == "2" {
				if meta, err := a.luksMetadata(dev); err == nil {
					if len(meta.OmarchyRecoverySlots()) > 0 {
						omarchyRK = 1
					}
					if len(meta.OtherRecoverySlots()) > 0 {
						otherRK = 1
					}
				}
			}
		}
		disabling := 0
		if st.DisableSlot != "" {
			disabling = 1
		}
		fmt.Fprintf(a.stdout, "MODE=disable\nDISABLING=%d\nOMARCHY_RECOVERY=%d\nOTHER_RECOVERY=%d\n",
			disabling, omarchyRK, otherRK)
		return 0
	}

	if !a.hasTPM2Device() {
		fmt.Fprintln(a.stderr, "No TPM 2.0 device found. Check that TPM 2.0 is enabled in UEFI.")
		return 1
	}
	dev, err := a.rootLuksDevice()
	if err != nil {
		fmt.Fprintln(a.stderr, "Could not determine the root drive encryption state.")
		return 1
	}
	if dev == "" {
		fmt.Fprintln(a.stderr, "Root drive is not encrypted. TPM2 unlock requires LUKS encryption.")
		return 1
	}
	if a.passwordlessLoginActive() {
		fmt.Fprintln(a.stderr, "Passwordless login is on. Turn it off before locking the disk.")
		return 1
	}
	if a.platformManagesLuksSlots() {
		fmt.Fprintln(a.stderr, "TPM2 disk unlock is not supported on this platform.")
		return 1
	}
	if !a.supportsOmarchySplashEncrypt() {
		fmt.Fprintln(a.stderr, "TPM2 disk unlock requires the omarchy-splash boot hook.")
		return 1
	}
	if !isRegularFile(a.tpmTokenPlugin) {
		fmt.Fprintln(a.stderr, "TPM2 cryptsetup plugin is not installed.")
		return 1
	}
	if ver, err := a.luksVersion(dev); err != nil || ver != "2" {
		fmt.Fprintln(a.stderr, "Your root drive uses LUKS1. TPM2 disk unlock requires LUKS2.")
		return 1
	}
	uuid := a.luksUUID(dev)
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return 1
	}
	if meta.SeveralPeople() {
		fmt.Fprintln(a.stderr, "Disk Lock works for one person, and more than one uses this computer.")
		return 1
	}
	fmt.Fprintf(a.stdout, "MODE=enable\nUUID=%s\nBARE_SLOTS=%s\n", uuid, strings.Join(meta.PassphraseSlots(), ","))
	return 0
}

func (a *tpm2App) rotate() int {
	if a.disableInProgress() {
		return 1
	}
	secret, _ := a.readTwoSecrets()

	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 0
	}
	if ver, err := a.luksVersion(dev); err != nil || ver != "2" {
		return 0
	}
	uuid := a.luksUUID(dev)
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return 0
	}

	stale := appendUnique(nil, meta.OmarchyTPM2Slots()...)
	pendingOut, err := a.pendingUnmarkedSlots(uuid, meta)
	if err != nil {
		return 1
	}
	stale = appendUnique(stale, pendingOut...)
	_, stateActive := a.readState()
	if !stateActive && len(stale) == 0 {
		if len(meta.OrphanOmarchyTokenIDs()) > 0 {
			a.luksPruneOmarchyTokens(dev)
		}
		if isRegularNonSymlink(a.pendingFile) {
			if raw, err := os.ReadFile(a.pendingFile); err == nil {
				p := ParsePendingEnrollment(string(raw))
				if p.DeviceUUID == uuid && (!p.RecoveryInProgress || len(meta.PassphraseSlots()) <= 1 || len(newBareSlots(meta, p.PreBareSlots)) == 0) {
					_ = os.Remove(a.pendingFile)
				}
			}
		}
		return 0
	}
	pendingRecovery, err := a.pendingUnmarkedRecoverySlots(uuid, meta)
	if err != nil {
		return 1
	}
	if len(pendingRecovery) == 1 && len(meta.PassphraseSlots()) > 1 {
		// Never wipe a pending recovery slot if the new passphrase unlocks it
		// (LUKS can reuse a freed slot number after a password change), or if we
		// cannot verify the new passphrase unlocks another slot.
		if secret != "" && a.testPassphrase(dev, secret, pendingRecovery[0]) == 2 && a.testPassphrase(dev, secret, "") == 0 {
			stale = appendUnique(stale, pendingRecovery...)
		}
	}

	if len(stale) > 0 {
		if len(meta.PassphraseSlots()) == 0 {
			return 1
		}
		if stateActive {
			if secret == "" || a.testPassphrase(dev, secret, "") != 0 {
				return 1
			}
		}
	}
	secret = ""

	for _, s := range stale {
		if !a.wipeSlot(dev, s) {
			return 1
		}
	}
	a.luksPruneOmarchyTokens(dev)
	os.Remove(a.pendingFile)
	os.Remove(a.stateFile)
	return 0
}

func (a *tpm2App) addPassphrase() int {
	if a.disableInProgress() {
		return 1
	}
	pin, newPw := a.readTwoSecrets()
	if pin == "" || newPw == "" {
		return 1
	}
	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 1
	}
	credDir, err := makeCredDir()
	if err != nil {
		return 1
	}
	watcher := watchTermSignals(a.signalCh)
	defer watcher.stop()
	defer os.RemoveAll(credDir)

	if err := writeSecretFile(filepath.Join(credDir, "cryptenroll.tpm2-pin"), pin); err != nil {
		return 1
	}
	if err := writeSecretFile(filepath.Join(credDir, "cryptenroll.new-passphrase"), newPw); err != nil {
		return 1
	}
	pin, newPw = "", ""
	if sigRC := watcher.exitCode(); sigRC != 0 {
		return sigRC
	}

	res := a.runner.run(cmdSpec{
		name:        "systemd-cryptenroll",
		args:        []string{"--password", "--unlock-tpm2-device=auto", dev},
		extraEnv:    []string{"CREDENTIALS_DIRECTORY=" + credDir},
		useRootPath: a.useRootPath(),
	})
	os.RemoveAll(credDir)
	if sigRC := watcher.exitCode(); sigRC != 0 {
		return sigRC
	}
	return res.code
}

func (a *tpm2App) addKeyfile(keyfile string) int {
	if a.disableInProgress() {
		return 1
	}
	pin, _ := a.readTwoSecrets()
	if pin == "" || !isRegularNonSymlink(keyfile) {
		return 1
	}
	dev, err := a.rootLuksDevice()
	if err != nil || dev == "" {
		return 1
	}
	meta, err := a.luksMetadata(dev)
	if err != nil {
		return 1
	}
	tid := meta.OmarchyTPM2TokenID()
	if tid == "" {
		return 1
	}
	return a.runner.run(cmdSpec{
		name:        "cryptsetup",
		args:        []string{"luksAddKey", "--iter-time", "10", "--token-only", "--token-id=" + tid, dev, keyfile},
		stdin:       strings.NewReader(pin),
		useRootPath: a.useRootPath(),
	}).code
}
