package luks

import (
	"cmp"
	"encoding/json"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"time"
)

const efiGlobalGUID = "8be4df61-93ca-11d2-aa0d-00e098032b8c"

var (
	efibootmgrGPTUUIDRe = regexp.MustCompile(`(?i)HD\([0-9]+,GPT,([0-9a-f-]+)`)
	vmlinuzPathRe       = regexp.MustCompile(`^/usr/lib/modules/[^/]+/vmlinuz$`)
	descBuiltFromRe     = regexp.MustCompile(`^Description\s*:.*\(built from linux-omarchy ([^, )]+)[, )]`)
	dependsOnExactRe    = regexp.MustCompile(`^Depends On\s*:.*(?:^|\s)linux-omarchy=([^\s]+)`)
)

// RunSecureBoot runs the omarchy-security-secure-boot CLI and returns the process exit code.
func RunSecureBoot(args []string) int {
	if len(args) > 0 {
		fmt.Fprintln(os.Stderr, "Usage: omarchy-security-secure-boot")
		return 2
	}
	return newSecureBootApp().run()
}

type secureBootApp struct {
	testRoot     string
	bootStore    string
	sysDir       string
	efivarsDir   string
	dmiDir       string
	partuuidDir  string
	procBootID   string
	presentation bool
	xdgStateHome string
	homeDir      string
	pollInterval time.Duration

	runner runner
	stdin  io.Reader
	stdout io.Writer
	stderr io.Writer
}

func newSecureBootApp() *secureBootApp {
	testRoot := ""
	if os.Geteuid() != 0 {
		if v := os.Getenv("OMARCHY_SECURE_BOOT_TEST_ROOT"); v != "" {
			testRoot = strings.TrimRight(v, "/")
		}
	}
	app := newSecureBootAppWithConfig(
		testRoot,
		os.Getenv("OMARCHY_PRESENTATION") != "",
		os.Getenv("XDG_STATE_HOME"),
		os.Getenv("HOME"),
		osRunner{},
	)
	app.stdin = os.Stdin
	app.stdout = os.Stdout
	app.stderr = os.Stderr
	return app
}

func newSecureBootAppWithConfig(testRoot string, presentation bool, xdgStateHome, homeDir string, r runner) *secureBootApp {
	testRoot = strings.TrimRight(testRoot, "/")
	return &secureBootApp{
		testRoot:     testRoot,
		bootStore:    testRoot + "/var/lib/omarchy/boot",
		sysDir:       testRoot + "/sys",
		efivarsDir:   testRoot + "/sys/firmware/efi/efivars",
		dmiDir:       testRoot + "/sys/class/dmi/id",
		partuuidDir:  testRoot + "/dev/disk/by-partuuid",
		procBootID:   testRoot + "/proc/sys/kernel/random/boot_id",
		presentation: presentation,
		xdgStateHome: xdgStateHome,
		homeDir:      homeDir,
		pollInterval: time.Second,
		runner:       r,
		stdin:        strings.NewReader(""),
		stdout:       io.Discard,
		stderr:       io.Discard,
	}
}

// --- Pure parsing & formatting helpers ---

// ParseKeyValueState returns the last value for key in a KEY=VALUE file.
func ParseKeyValueState(raw, key string) string {
	prefix := key + "="
	val := ""
	for line := range strings.Lines(raw) {
		line = strings.TrimRight(line, "\r\n")
		if rest, ok := strings.CutPrefix(line, prefix); ok {
			val = rest
		}
	}
	return val
}

// ParseEFIVarBool decodes the 1-byte boolean payload after the 4-byte EFI variable attribute header.
func ParseEFIVarBool(data []byte) string {
	if len(data) < 5 {
		return ""
	}
	switch data[4] {
	case 0:
		return "0"
	case 1:
		return "1"
	default:
		return ""
	}
}

// VendorBIOSGuidance returns vendor-specific UEFI Setup Mode instructions from DMI vendor strings.
func VendorBIOSGuidance(vendors ...string) string {
	for _, v := range vendors {
		low := strings.ToLower(strings.TrimRight(v, "\r\n"))
		switch {
		case strings.Contains(low, "dell"):
			return strings.Join([]string{
				"Dell: Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys",
				"If your menu has Security > Select Secure Mode, set Audit Mode with Secure Boot Enabled, then Expert Key Management > Custom Mode > Delete all Keys.",
				"Keep Custom Mode enabled and accept any confirmation code on reboot.",
			}, "\n")
		case strings.Contains(low, "lenovo"):
			return "Lenovo: Security > Secure Boot > Reset to Setup Mode (clear all keys, not just PK)"
		case strings.Contains(low, "asus"):
			return "ASUS: Boot > Secure Boot > Key Management > Clear Secure Boot Keys\nIf Secure Boot stays off after enabling, set OS Type to Windows UEFI Mode."
		case strings.Contains(low, "micro-star"), strings.Contains(low, "msi"):
			return "MSI: Settings > Security > Secure Boot > Secure Boot Mode: Custom > Key Management > Delete All Secure Boot Variables"
		case strings.Contains(low, "gigabyte"):
			return "Gigabyte: Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Reset to Setup Mode"
		case strings.Contains(low, "asrock"):
			return "ASRock: Security > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys"
		case strings.Contains(low, "hewlett"), low == "hp", strings.HasPrefix(low, "hp "):
			return "HP: Security > Secure Boot Configuration > Clear Secure Boot Keys"
		case strings.Contains(low, "framework"):
			return strings.Join([]string{
				"Framework: Security > Secure Boot > PK Options > delete only the Platform Key (PK).",
				"Leave Enforce Secure Boot as it is when deleting the PK.",
				"Avoid Erase all Secure Boot Settings. It can hide Secure Boot state from Linux.",
				"If you already erased the keys, turn Enforce Secure Boot off, choose Restore Secure Boot to Factory Settings, then save and boot Omarchy once. Return to firmware to delete the PK and leave Enforce Secure Boot off until Omarchy enrolls its keys. After enrolling and rebooting, turn Enforce Secure Boot back on in UEFI if Secure Boot stays off.",
			}, "\n")
		}
	}
	return "UEFI: Secure Boot > Key Management > Clear all Secure Boot keys (Setup Mode)"
}

// ParseWindowsPartUUIDs extracts lowercase GPT partition UUIDs from efibootmgr output for Windows bootmgfw.efi entries.
func ParseWindowsPartUUIDs(efibootmgrOut string) []string {
	var uuids []string
	for line := range strings.Lines(efibootmgrOut) {
		if !strings.Contains(strings.ToLower(line), "bootmgfw.efi") {
			continue
		}
		for _, m := range efibootmgrGPTUUIDRe.FindAllStringSubmatch(line, -1) {
			if len(m) >= 2 {
				uuids = append(uuids, strings.ToLower(m[1]))
			}
		}
	}
	return uuids
}

// BootChainReady reports whether omarchy-boot-secure status output confirms CA, loader, and kernel all pass.
func BootChainReady(statusOut string) bool {
	return strings.Contains(statusOut, "PASS  omarchy CA in db") &&
		strings.Contains(statusOut, "PASS  ESP loader") &&
		strings.Contains(statusOut, "PASS  ESP kernel")
}

// FormatSecureBootStatus formats omarchy-boot-secure status lines as a 2-column grid (when all pass)
// or a failing-check list with summary count.
func FormatSecureBootStatus(statusOut string) string {
	var passes, fails []string
	for line := range strings.Lines(statusOut) {
		line = strings.TrimRight(line, "\r\n")
		if strings.HasPrefix(line, "PASS  ") {
			label := line[6:]
			if len(label) > 22 {
				label = label[:22]
			}
			passes = append(passes, strings.TrimRight(label, " \t"))
		} else if rest, ok := strings.CutPrefix(line, "FAIL"); ok && strings.HasPrefix(rest, "  ") {
			fails = append(fails, rest)
		}
	}

	var b strings.Builder
	if len(fails) == 0 {
		half := (len(passes) + 1) / 2
		for i := range half {
			fmt.Fprintf(&b, "  \033[32m✓\033[0m %-24s", passes[i])
			if i+half < len(passes) {
				fmt.Fprintf(&b, "  \033[32m✓\033[0m %s", passes[i+half])
			}
			b.WriteByte('\n')
		}
	} else {
		for _, line := range fails {
			fmt.Fprintf(&b, "  \033[31m✗\033[0m%s\n", line)
		}
		fmt.Fprintf(&b, "\n%d of %d checks passed. Full details: sudo omarchy boot secure status\n", len(passes), len(passes)+len(fails))
	}
	return b.String()
}

// ParsePacmanSignedKernelVer extracts the linux-omarchy version that linux-omarchy-efi-signed was built for.
func ParsePacmanSignedKernelVer(pacmanInfo string) string {
	for line := range strings.Lines(pacmanInfo) {
		if m := descBuiltFromRe.FindStringSubmatch(line); len(m) >= 2 {
			return m[1]
		}
	}
	for line := range strings.Lines(pacmanInfo) {
		if m := dependsOnExactRe.FindStringSubmatch(line); len(m) >= 2 {
			return m[1]
		}
	}
	return ""
}

// --- Command helpers ---

func (a *secureBootApp) runSilent(name string, args ...string) int {
	return a.runner.run(cmdSpec{name: name, args: args}).code
}

func (a *secureBootApp) runCapture(name string, args ...string) cmdResult {
	return a.runner.run(cmdSpec{name: name, args: args, captureStdout: true})
}

func (a *secureBootApp) runIO(name string, args ...string) int {
	return a.runner.run(cmdSpec{
		name:   name,
		args:   args,
		stdin:  a.stdin,
		stdout: a.stdout,
		stderr: a.stderr,
	}).code
}

func (a *secureBootApp) mustRunIO(name string, args ...string) error {
	if code := a.runIO(name, args...); code != 0 {
		return exitError{code}
	}
	return nil
}

// --- App methods ---

func (a *secureBootApp) stateGet(key string) string {
	raw, err := os.ReadFile(filepath.Join(a.bootStore, "state"))
	if err != nil {
		return ""
	}
	return ParseKeyValueState(string(raw), key)
}

func (a *secureBootApp) efivarPath(name string) string {
	return filepath.Join(a.efivarsDir, name+"-"+efiGlobalGUID)
}

func (a *secureBootApp) efivarBool(name string) string {
	data, err := os.ReadFile(a.efivarPath(name))
	if err != nil {
		return ""
	}
	return ParseEFIVarBool(data)
}

func (a *secureBootApp) dmiVendors() []string {
	var vendors []string
	for _, f := range []string{"sys_vendor", "board_vendor"} {
		if raw, err := os.ReadFile(filepath.Join(a.dmiDir, f)); err == nil {
			vendors = append(vendors, string(raw))
		}
	}
	return vendors
}

func (a *secureBootApp) isAsus() bool {
	for _, v := range a.dmiVendors() {
		if strings.Contains(strings.ToLower(v), "asus") {
			return true
		}
	}
	return false
}

func (a *secureBootApp) hasWindows() bool {
	res := a.runCapture("efibootmgr")
	for _, uuid := range ParseWindowsPartUUIDs(res.stdout) {
		if pathExists(filepath.Join(a.partuuidDir, uuid)) {
			return true
		}
	}
	return a.runSilent("sudo", "test",
		"-f", a.testRoot+"/efi/EFI/Microsoft/Boot/bootmgfw.efi",
		"-o",
		"-f", a.testRoot+"/boot/EFI/Microsoft/Boot/bootmgfw.efi",
	) == 0
}

func (a *secureBootApp) caEnrolled() bool {
	return strings.Contains(a.runCapture("sudo", "omarchy-boot-secure", "status").stdout, "PASS  omarchy CA in db")
}

func (a *secureBootApp) hasPK() bool {
	return pathExists(a.efivarPath("PK"))
}

func (a *secureBootApp) firmwareWritable() bool {
	setupMissingOrAudit := !pathExists(a.efivarPath("SetupMode")) ||
		(a.efivarBool("SetupMode") == "0" && a.efivarBool("AuditMode") == "1")
	return setupMissingOrAudit && a.efivarBool("SecureBoot") == "0" && !a.hasPK()
}

func (a *secureBootApp) hasSbctlKeys() bool {
	keysDir := ""
	conf := a.testRoot + "/etc/sbctl/sbctl.conf"
	if isRegularFile(conf) {
		res := a.runCapture("sudo", "sbctl", "--disable-landlock", "--json", "--config", conf, "setup", "--print-config")
		if res.code == 0 {
			var cfg struct {
				Keydir string `json:"keydir"`
			}
			if json.Unmarshal([]byte(res.stdout), &cfg) == nil && cfg.Keydir != "" {
				keysDir = cfg.Keydir
				if a.testRoot != "" && !strings.HasPrefix(keysDir, a.testRoot) {
					keysDir = a.testRoot + keysDir
				}
			}
		}
	} else if a.runSilent("sudo", "test", "-d", a.testRoot+"/usr/share/secureboot") == 0 {
		keysDir = a.testRoot + "/usr/share/secureboot/keys"
	}
	keysDir = cmp.Or(keysDir, a.testRoot+"/var/lib/sbctl/keys")
	return a.runSilent("sudo", "test", "-f", keysDir+"/PK/PK.key", "-a", "-f", keysDir+"/KEK/KEK.key") == 0
}

func (a *secureBootApp) isAwaitingFirmwareRestart() bool {
	if a.efivarBool("SetupMode") != "1" {
		return false
	}
	info, err := os.Stat(a.efivarPath("PK"))
	return err == nil && info.Size() > 4
}

func (a *secureBootApp) currentBootID() string {
	raw, err := os.ReadFile(a.procBootID)
	if err != nil {
		return ""
	}
	return strings.TrimRight(string(raw), "\r\n")
}

func (a *secureBootApp) isPendingReboot() bool {
	if a.isAwaitingFirmwareRestart() {
		return true
	}
	current := a.currentBootID()
	if current == "" {
		return false
	}
	stored := strings.TrimRight(a.runCapture("sudo", "cat", filepath.Join(a.bootStore, ".secure-boot-pending-reboot")).stdout, "\r\n")
	return stored == current
}

func (a *secureBootApp) isAarch64() bool {
	return a.runSilent("omarchy-hw-aarch64") == 0
}

func (a *secureBootApp) hpOmnibookNeedsFirmwareReboot() bool {
	return a.efivarBool("SecureBoot") == "0" &&
		a.runSilent("omarchy-hw-match-device-tree", "hp,omnibook-ultra-kg0xxx") == 0
}

func (a *secureBootApp) queueResume() error {
	return a.mustRunIO("omarchy-provision-next-boot", "add", "omarchy-setup-security-secure-boot-resume")
}

func (a *secureBootApp) restartAndResume(action string) error {
	if err := a.queueResume(); err != nil {
		return err
	}
	return a.mustRunIO("omarchy-system", action)
}

func (a *secureBootApp) clearOrBlank() error {
	if a.presentation {
		return a.mustRunIO("omarchy-show-logo")
	}
	fmt.Fprintln(a.stdout)
	return nil
}

func (a *secureBootApp) authenticate() error {
	if a.runSilent("sudo", "-n", "true") != 0 {
		fmt.Fprint(a.stdout, "\033[1mSecure Boot\033[0m\nChecking firmware keys and boot files needs administrator rights.\n\n")
		if err := a.mustRunIO("sudo", "-v"); err != nil {
			return err
		}
		return a.clearOrBlank()
	}
	return nil
}

func (a *secureBootApp) closeOnPresentation() error {
	if a.presentation {
		return exitError{130}
	}
	return exitError{0}
}

func (a *secureBootApp) confirm(prompt string) (bool, error) {
	code := a.runIO("gum", "confirm", prompt)
	if code == 130 {
		return false, exitError{130}
	}
	return code == 0, nil
}

func (a *secureBootApp) choose(args ...string) (string, error) {
	res := a.runner.run(cmdSpec{
		name:          "gum",
		args:          append([]string{"choose"}, args...),
		stdin:         a.stdin,
		stderr:        a.stderr,
		captureStdout: true,
	})
	if res.code != 0 {
		return "", exitError{res.code}
	}
	return strings.TrimRight(res.stdout, "\r\n"), nil
}

func (a *secureBootApp) warnBitlocker() error {
	if err := a.mustRunIO("gum", "style",
		"--border", "normal", "--border-foreground", "3", "--padding", "0 2", "--width", "80",
		"Windows detected — suspend BitLocker before changing Secure Boot keys",
		"",
		"1. Save your 48-digit BitLocker recovery key.",
		"2. In an elevated Windows PowerShell, run:",
		"   manage-bde -protectors -disable C: -RebootCount 0",
	); err != nil {
		return err
	}
	fmt.Fprintln(a.stdout)
	return nil
}

func (a *secureBootApp) requireBitlockerReady(hasWin bool) error {
	if !hasWin {
		return nil
	}
	if err := a.warnBitlocker(); err != nil {
		return err
	}
	ok, err := a.confirm("BitLocker is suspended (or not used)?")
	if err != nil {
		return err
	}
	if !ok {
		return exitError{0}
	}
	fmt.Fprintln(a.stdout)
	return nil
}

func (a *secureBootApp) handleDisable() error {
	if a.efivarBool("SecureBoot") == "1" {
		if err := a.clearOrBlank(); err != nil {
			return err
		}
		fmt.Fprint(a.stdout, "\033[1mTurn off Secure Boot in UEFI first\033[0m\n\n")
		if a.hasWindows() {
			fmt.Fprintln(a.stdout, "  1. Suspend BitLocker in Windows: manage-bde -protectors -disable C: -RebootCount 0")
			fmt.Fprintln(a.stdout, "  2. Set Secure Boot to Disabled in UEFI settings.")
			fmt.Fprintln(a.stdout, "  3. Boot Omarchy. This setup reopens to finish.")
		} else {
			fmt.Fprintln(a.stdout, "  1. Set Secure Boot to Disabled in UEFI settings.")
			fmt.Fprintln(a.stdout, "  2. Boot Omarchy. This setup reopens to finish.")
		}
		fmt.Fprintln(a.stdout)
		if ok, err := a.confirm("Reboot into UEFI settings now?"); err != nil {
			return err
		} else if ok {
			return a.restartAndResume("firmware")
		}
		return nil
	}

	fmt.Fprintln(a.stdout)
	win := a.hasWindows()
	if win {
		if err := a.warnBitlocker(); err != nil {
			return err
		}
	}
	ok, err := a.confirm("Turn off Omarchy Secure Boot?")
	if err != nil {
		return err
	}
	if ok {
		if err := a.mustRunIO("sudo", "omarchy-boot-secure", "disable", "--yes"); err != nil {
			return err
		}
		fmt.Fprint(a.stdout, "\n\033[1;32mSecure Boot is off\033[0m\n")
		if win {
			fmt.Fprintln(a.stdout, "If you restore factory keys in UEFI, boot Windows and run: manage-bde -protectors -enable C:")
		}
	} else if !win {
		return a.closeOnPresentation()
	}
	return nil
}

func (a *secureBootApp) handleConfigured() error {
	statusRes := a.runner.run(cmdSpec{
		name:          "sudo",
		args:          []string{"omarchy-boot-secure", "status"},
		combineOutput: true,
	})
	statusOut := strings.TrimRight(statusRes.stdout, "\n")
	if statusRes.code != 0 && !strings.Contains(statusOut, "PASS  ") && !strings.Contains(statusOut, "FAIL  ") {
		fmt.Fprintln(a.stderr, statusOut)
		return exitError{statusRes.code}
	}

	sb := a.efivarBool("SecureBoot")
	var choice string
	var err error
	switch {
	case statusRes.code == 0:
		if a.isAarch64() {
			fmt.Fprint(a.stdout, "\033[1;32mSecure Boot is active\033[0m\nBootloader and kernel signatures are verified.\n\n")
		} else {
			fmt.Fprint(a.stdout, "\033[1;32mSecure Boot is active\033[0m\nReady for Easy Anti-Cheat and Fortnite.\n\n")
		}
		fmt.Fprint(a.stdout, FormatSecureBootStatus(statusOut))
		fmt.Fprintln(a.stdout)
		choice, err = a.choose("--header", "", "Done", "Turn off Secure Boot")
	case sb == "0" && a.hasPK() && BootChainReady(statusOut) && a.isPendingReboot() && !a.hpOmnibookNeedsFirmwareReboot():
		fmt.Fprint(a.stdout, "\033[1;33mReboot to activate Secure Boot\033[0m\nKeys are enrolled and boot entries are ready.\n")
		if a.isAsus() {
			fmt.Fprintln(a.stdout, "On ASUS boards, if Secure Boot stays off after reboot, set OS Type to Windows UEFI Mode.")
		}
		fmt.Fprintln(a.stdout)
		if ok, cerr := a.confirm("Reboot now?"); cerr != nil {
			return cerr
		} else if ok {
			return a.restartAndResume("reboot")
		}
		return nil
	case sb == "0" && a.hasPK() && BootChainReady(statusOut):
		fmt.Fprint(a.stdout, "\033[1;33mKeys are enrolled — turn Secure Boot on in UEFI settings\033[0m\n")
		if a.isAsus() {
			fmt.Fprintln(a.stdout, "On ASUS boards, set OS Type to Windows UEFI Mode.")
		} else {
			fmt.Fprintln(a.stdout, "Open UEFI settings and set Secure Boot to Enabled.")
		}
		fmt.Fprintln(a.stdout)
		fmt.Fprint(a.stdout, FormatSecureBootStatus(statusOut))
		fmt.Fprintln(a.stdout)
		choice, err = a.choose("--header", "", "Reboot into UEFI settings", "Turn off Secure Boot", "Done")
	case a.isAarch64() && a.hpOmnibookNeedsFirmwareReboot() && a.efivarBool("SetupMode") == "1":
		fmt.Fprint(a.stdout, "\033[1;33mSecure Boot needs attention\033[0m\nHP OmniBook firmware can clear keys once on the first boot after resetting to Setup Mode. Re-enroll keys to finish setup.\n\n")
		fmt.Fprint(a.stdout, FormatSecureBootStatus(statusOut))
		fmt.Fprintln(a.stdout)
		choice, err = a.choose("--header", "", "Re-enroll Secure Boot keys", "Turn off Secure Boot", "Done")
	case !a.hasPK() && (a.efivarBool("SetupMode") == "1" || a.firmwareWritable()):
		fmt.Fprint(a.stdout, "\033[1;33mSecure Boot keys are missing\033[0m\nOmarchy is still configured to use Secure Boot.\n\n")
		fmt.Fprint(a.stdout, FormatSecureBootStatus(statusOut))
		fmt.Fprintln(a.stdout)
		choice, err = a.choose("--header", "", "Re-enroll Secure Boot keys", "Turn off Secure Boot", "Done")
	default:
		fmt.Fprint(a.stdout, "\033[1;33mSecure Boot needs attention\033[0m\nFix the failing checks below before playing.\n\n")
		fmt.Fprint(a.stdout, FormatSecureBootStatus(statusOut))
		fmt.Fprintln(a.stdout)
		choice, err = a.choose("--header", "", "Done", "Turn off Secure Boot")
	}
	if err != nil {
		return err
	}

	switch choice {
	case "Re-enroll Secure Boot keys":
		fmt.Fprintln(a.stdout)
		return a.handleSetup()
	case "Reboot into UEFI settings":
		win := a.hasWindows()
		fmt.Fprintln(a.stdout)
		if err := a.requireBitlockerReady(win); err != nil {
			return err
		}
		return a.restartAndResume("firmware")
	case "Turn off Secure Boot":
		return a.handleDisable()
	case "Done":
		return a.closeOnPresentation()
	}
	return nil
}

func (a *secureBootApp) enableSecureBoot() error {
	res := a.runner.run(cmdSpec{
		name:          "sudo",
		args:          []string{"omarchy-boot-secure", "enable", "--yes"},
		stdin:         a.stdin,
		stdout:        a.stdout,
		captureStderr: true,
	})
	rc := res.code
	if rc != 0 && a.isAwaitingFirmwareRestart() && BootChainReady(a.runCapture("sudo", "omarchy-boot-secure", "status").stdout) {
		for line := range strings.Lines(res.stderr) {
			if !strings.Contains(line, "still in Setup Mode") {
				fmt.Fprint(a.stderr, line)
			}
		}
		rc = 0
	} else {
		fmt.Fprint(a.stderr, res.stderr)
	}
	if rc != 0 {
		return exitError{rc}
	}
	return nil
}

func (a *secureBootApp) needsSudoForHWCheck() bool {
	if !a.isAarch64() {
		return false
	}
	iommuDir := filepath.Join(a.sysDir, "kernel", "iommu_groups")
	if entries, err := os.ReadDir(iommuDir); err == nil {
		for _, entry := range entries {
			if info, err := os.Stat(filepath.Join(iommuDir, entry.Name())); err == nil && info.IsDir() {
				return false
			}
		}
	}
	iort := filepath.Join(a.sysDir, "firmware", "acpi", "tables", "IORT")
	if !pathExists(iort) {
		return false
	}
	f, err := os.Open(iort)
	if err == nil {
		f.Close()
		return false
	}
	return true
}

func (a *secureBootApp) aarch64InstalledKernelVer() string {
	res := a.runCapture("pacman", "-Q", "linux-omarchy")
	if res.code != 0 {
		return ""
	}
	for line := range strings.Lines(res.stdout) {
		if fields := strings.Fields(line); len(fields) >= 2 {
			return fields[1]
		}
		break
	}
	return ""
}

func (a *secureBootApp) aarch64InstalledVmlinuzPath() string {
	res := a.runCapture("pacman", "-Ql", "linux-omarchy")
	if res.code != 0 {
		return ""
	}
	for line := range strings.Lines(res.stdout) {
		if fields := strings.Fields(line); len(fields) >= 2 && vmlinuzPathRe.MatchString(fields[1]) {
			return fields[1]
		}
	}
	return ""
}

func (a *secureBootApp) aarch64SignedPkgKernelVer(flag string) string {
	res := a.runner.run(cmdSpec{
		name:          "pacman",
		args:          []string{flag, "linux-omarchy-efi-signed"},
		extraEnv:      []string{"LC_ALL=C"},
		captureStdout: true,
	})
	if res.code != 0 {
		return ""
	}
	return ParsePacmanSignedKernelVer(res.stdout)
}

func (a *secureBootApp) aarch64SignedKernelInstalledMatches(installedVer string) bool {
	if installedVer == "" || a.runSilent("pacman", "-Q", "linux-omarchy-efi-signed") != 0 {
		return false
	}
	vmlinuzPath := a.aarch64InstalledVmlinuzPath()
	if vmlinuzPath == "" || !isNonEmptyFile(a.testRoot+vmlinuzPath+".efi.signed") {
		return false
	}
	return a.aarch64SignedPkgKernelVer("-Qi") == installedVer
}

func (a *secureBootApp) preSwitchPreflight() error {
	var hwRes cmdResult
	if a.needsSudoForHWCheck() {
		if err := a.authenticate(); err != nil {
			return err
		}
		hwRes = a.runner.run(cmdSpec{
			name:          "sudo",
			args:          []string{"omarchy-boot-secure", "--check-hardware"},
			combineOutput: true,
		})
	} else {
		hwRes = a.runner.run(cmdSpec{
			name:          "omarchy-boot-secure",
			args:          []string{"--check-hardware"},
			combineOutput: true,
		})
	}

	if hwRes.code == 2 {
		fmt.Fprintln(a.stderr, "Update omarchy-boot-secure before enabling Secure Boot (run omarchy update).")
		return exitError{1}
	}

	aarch64Problem := ""
	if a.isAarch64() {
		installedVer := a.aarch64InstalledKernelVer()
		if installedVer == "" {
			aarch64Problem = "Installed linux-omarchy kernel not found; ARM64 Secure Boot requires linux-omarchy and a matching linux-omarchy-efi-signed package."
		} else if !a.aarch64SignedKernelInstalledMatches(installedVer) {
			repoBuilt := a.aarch64SignedPkgKernelVer("-Si")
			if repoBuilt == "" {
				aarch64Problem = fmt.Sprintf("Signed ARM64 kernel package (linux-omarchy-efi-signed) for linux-omarchy %s is not available in your configured package repositories.", installedVer)
			} else if repoBuilt != installedVer {
				aarch64Problem = fmt.Sprintf("Signed ARM64 kernel package (linux-omarchy-efi-signed) in your configured repositories is built for linux-omarchy %s, not installed linux-omarchy %s. Run omarchy update or wait for the matching signed kernel.", repoBuilt, installedVer)
			}
		}
	}

	if hwRes.code != 0 || aarch64Problem != "" {
		if hwRes.code != 0 {
			fmt.Fprintln(a.stderr, strings.TrimRight(hwRes.stdout, "\n"))
			if aarch64Problem != "" {
				fmt.Fprintf(a.stderr, "  - %s\n", aarch64Problem)
			}
		} else {
			fmt.Fprintln(a.stderr, "Omarchy Secure Boot cannot be enabled on this machine:")
			fmt.Fprintf(a.stderr, "  - %s\n", aarch64Problem)
		}
		return exitError{1}
	}
	return nil
}

func (a *secureBootApp) aarch64InstallSignedKernel(installedVer string) error {
	if installedVer == "" {
		fmt.Fprintln(a.stderr, "Installed linux-omarchy kernel not found.")
		return exitError{1}
	}
	var err error
	if a.runSilent("pacman", "-Q", "linux-omarchy-efi-signed") == 0 {
		err = a.mustRunIO("sudo", "pacman", "-S", "--noconfirm", "--", "linux-omarchy-efi-signed")
	} else {
		err = a.mustRunIO("omarchy-pkg-add", "linux-omarchy-efi-signed")
	}
	if err != nil {
		return err
	}
	if !a.aarch64SignedKernelInstalledMatches(installedVer) {
		fmt.Fprintf(a.stderr, "Installed linux-omarchy-efi-signed does not match linux-omarchy %s.\n", installedVer)
		return exitError{1}
	}
	return nil
}

func (a *secureBootApp) handleSetup() error {
	if a.isAarch64() {
		installedVer := a.aarch64InstalledKernelVer()
		if installedVer == "" || !a.aarch64SignedKernelInstalledMatches(installedVer) {
			if err := a.preSwitchPreflight(); err != nil {
				return err
			}
			fmt.Fprint(a.stdout, "\033[1mInstall signed ARM64 kernel\033[0m\n")
			fmt.Fprintf(a.stdout, "Secure Boot on ARM64 requires the matching linux-omarchy-efi-signed package for linux-omarchy %s.\n\n", installedVer)
			if ok, err := a.confirm("Install linux-omarchy-efi-signed now?"); err != nil {
				return err
			} else if !ok {
				return a.closeOnPresentation()
			}
			fmt.Fprintln(a.stdout)
			if err := a.aarch64InstallSignedKernel(installedVer); err != nil {
				return err
			}
			fmt.Fprintln(a.stdout)
		}
		vmlinuzPath := a.aarch64InstalledVmlinuzPath()
		signedSrc := a.testRoot + vmlinuzPath + ".efi.signed"
		signedDst := filepath.Join(a.bootStore, "current", "linux-omarchy", "vmlinuz.efi.signed")
		if vmlinuzPath != "" && isNonEmptyFile(signedSrc) && a.runSilent("sudo", "cmp", "-s", signedSrc, signedDst) != 0 {
			if err := a.preSwitchPreflight(); err != nil {
				return err
			}
			if err := a.mustRunIO("sudo", "omarchy-boot-rebuild", "linux-omarchy"); err != nil {
				return err
			}
			fmt.Fprintln(a.stdout)
		}
	}

	if a.runIO("sudo", "omarchy-boot-secure", "--check") != 0 {
		return exitError{1}
	}

	win := a.hasWindows()
	setupMode := a.efivarBool("SetupMode")
	readyReason := ""
	enrolledNewPK := false

	switch {
	case setupMode == "1":
		readyReason = "UEFI Setup Mode is active."
		enrolledNewPK = true
	case a.firmwareWritable():
		readyReason = "Omarchy can enroll its keys in Audit Mode."
		enrolledNewPK = true
	case (setupMode == "0" || a.hasPK()) && a.caEnrolled():
		readyReason = "Omarchy's Root CA is already enrolled in firmware."
	case setupMode == "0" && a.hasSbctlKeys():
		readyReason = "Existing sbctl keys found — Omarchy appends its Root CA without replacing your keys."
	}

	if readyReason == "" {
		fmt.Fprint(a.stdout, "\033[1mEnter UEFI Setup Mode\033[0m\nFollow the firmware steps below so Omarchy can enroll its Root CA.\n\n")
		if err := a.requireBitlockerReady(win); err != nil {
			return err
		}
		if err := a.mustRunIO("gum", "style", "--border", "normal", "--padding", "0 2", "--width", "80", VendorBIOSGuidance(a.dmiVendors()...)); err != nil {
			return err
		}
		fmt.Fprint(a.stdout, "\nKeep TPM 2.0 and IOMMU enabled. Restore factory keys only if the steps above call for it.\n")
		fmt.Fprint(a.stdout, "After saving and rebooting, this setup reopens to continue.\n\n")
		if ok, err := a.confirm("Reboot into UEFI settings now?"); err != nil {
			return err
		} else if ok {
			return a.restartAndResume("firmware")
		}
		return nil
	}

	fmt.Fprintf(a.stdout, "\033[1mReady to enable Secure Boot\033[0m\n%s\n\n", readyReason)
	if err := a.requireBitlockerReady(win); err != nil {
		return err
	}
	fmt.Fprintln(a.stdout, "  • Enrolls Omarchy's Root CA alongside Microsoft keys (reversible anytime).")
	fmt.Fprintln(a.stdout, "  • Switches boot entries to signed kernel and systemd-boot binaries.")
	fmt.Fprintln(a.stdout, "  • Hibernation and pre-Secure-Boot snapshots are unavailable while active.")
	fmt.Fprintln(a.stdout)
	if ok, err := a.confirm("Enable Secure Boot now?"); err != nil {
		return err
	} else if !ok {
		return a.closeOnPresentation()
	}

	fmt.Fprintln(a.stdout)
	if err := a.enableSecureBoot(); err != nil {
		return err
	}
	fmt.Fprint(a.stdout, "\n\033[1;32mSecure Boot is configured\033[0m\n")

	rebootAction, rebootPrompt := "reboot", "Reboot now?"
	switch {
	case a.hpOmnibookNeedsFirmwareReboot():
		fmt.Fprintln(a.stdout, "Reboot into UEFI settings and set Secure Boot to Enabled.")
		fmt.Fprintln(a.stdout, "If UEFI still shows Platform Key as Not Enrolled on the first boot after clearing keys, exit without saving and re-enroll once more.")
		fmt.Fprintln(a.stdout, "This setup reopens afterwards to verify.")
		rebootAction, rebootPrompt = "firmware", "Reboot into UEFI settings now?"
	case !enrolledNewPK && a.efivarBool("SecureBoot") == "0":
		fmt.Fprintln(a.stdout, "Reboot into UEFI settings and set Secure Boot to Enabled. This setup reopens afterwards to verify.")
		if a.isAsus() {
			fmt.Fprintln(a.stdout, "On ASUS boards, set OS Type to Windows UEFI Mode.")
		}
		rebootAction, rebootPrompt = "firmware", "Reboot into UEFI settings now?"
	default:
		fmt.Fprintln(a.stdout, "Reboot to activate Secure Boot. This setup reopens afterwards to verify.")
		if a.isAsus() {
			fmt.Fprintln(a.stdout, "On ASUS boards, if Secure Boot stays off after reboot, set OS Type to Windows UEFI Mode.")
		}
	}
	if win {
		fmt.Fprintln(a.stdout, "Once Secure Boot is active, boot Windows directly and run: manage-bde -protectors -enable C:")
	}
	fmt.Fprintln(a.stdout)
	if ok, err := a.confirm(rebootPrompt); err != nil {
		return err
	} else if ok {
		return a.restartAndResume(rebootAction)
	}
	return nil
}

func (a *secureBootApp) switchToSystemdBoot(bootPhase string) error {
	if err := a.preSwitchPreflight(); err != nil {
		return err
	}

	fmt.Fprint(a.stdout, "\033[1mStep 1 of 3 — Prepare the boot loader\033[0m\n")
	fmt.Fprintln(a.stdout, "Secure Boot needs systemd-boot in place of Limine. This change can't be undone.")
	fmt.Fprintln(a.stdout)
	fmt.Fprintln(a.stdout, "  • Snapshots taken before the switch finishes are deleted.")
	fmt.Fprintln(a.stdout, "  • Other systems in the boot menu may leave it (the check below names them).")
	fmt.Fprintln(a.stdout, "    Make sure your computer's own boot menu can start them first.")
	fmt.Fprintln(a.stdout, "  • Your UEFI settings must let you clear the Secure Boot keys. Some laptops,")
	fmt.Fprintln(a.stdout, "    like many Razer Blades, can't, and can't use Secure Boot yet.")
	fmt.Fprintln(a.stdout, "  • Two reboots finish it. If the first doesn't come up, a reset brings back Limine.")
	fmt.Fprintln(a.stdout)

	if a.runIO("omarchy-boot-switch", "--check") != 0 {
		return exitError{1}
	}
	fmt.Fprintln(a.stdout)
	if ok, err := a.confirm("Make this change? It can't be undone."); err != nil {
		return err
	} else if !ok {
		if bootPhase == "trial-failed" {
			return nil
		}
		return a.closeOnPresentation()
	}

	if a.isAarch64() {
		installedVer := a.aarch64InstalledKernelVer()
		if installedVer == "" || !a.aarch64SignedKernelInstalledMatches(installedVer) {
			fmt.Fprintln(a.stdout)
			fmt.Fprintf(a.stdout, "Installing matching signed ARM64 kernel (linux-omarchy-efi-signed for linux-omarchy %s)...\n", installedVer)
			if err := a.aarch64InstallSignedKernel(installedVer); err != nil {
				return err
			}
			fmt.Fprintln(a.stdout)
		}
	}

	if err := a.mustRunIO("omarchy-boot-switch", "--yes"); err != nil {
		return err
	}
	fmt.Fprintln(a.stdout, "This setup reopens after the reboot to continue.")
	fmt.Fprintln(a.stdout)
	if ok, err := a.confirm("Reboot now?"); err != nil {
		return err
	} else if ok {
		return a.mustRunIO("omarchy-system", "reboot")
	}
	return nil
}

func (a *secureBootApp) bootConfirmPending() bool {
	if strings.TrimSpace(a.runCapture("systemctl", "show", "-p", "ActiveState", "--value", "omarchy-boot-confirm.service").stdout) == "activating" {
		return true
	}
	return strings.TrimSpace(a.runCapture("systemctl", "list-jobs", "--no-legend", "omarchy-boot-confirm.service").stdout) != ""
}

func (a *secureBootApp) offerReboot() error {
	if err := a.queueResume(); err != nil {
		return err
	}
	fmt.Fprintln(a.stdout, "This setup reopens afterwards.")
	fmt.Fprintln(a.stdout)
	if ok, err := a.confirm("Reboot now?"); err != nil {
		return err
	} else if ok {
		if err := a.mustRunIO("omarchy-system", "reboot"); err != nil {
			return err
		}
	}
	return exitError{0}
}

func (a *secureBootApp) run() int {
	for {
		restart, err := a.runOnce()
		if err != nil {
			return exitCodeFromErr(err)
		}
		if !restart {
			return 0
		}
	}
}

func (a *secureBootApp) runOnce() (restart bool, err error) {
	if a.bootConfirmPending() {
		fmt.Fprintln(a.stdout, "Finishing the boot loader switch. Don't restart until it's done...")
		for a.bootConfirmPending() {
			time.Sleep(a.pollInterval)
		}
		fmt.Fprintln(a.stdout)
	}

	bootPhase := a.stateGet("phase")
	switch bootPhase {
	case "trial":
		fmt.Fprint(a.stdout, "\033[1mBootloader switch in progress\033[0m\n\n")
		fmt.Fprintln(a.stdout, "Reboot to start the systemd-boot trial.")
		return false, a.offerReboot()
	case "trial-failed":
		fmt.Fprint(a.stdout, "\033[1mThe switch to systemd-boot did not take\033[0m\n\n")
		if a.stateGet("notice_key") == "firmwareKeptLimine" {
			fmt.Fprintln(a.stdout, "This machine's firmware ignored the new boot order, so Omarchy stays on Limine.")
			fmt.Fprintln(a.stdout, `In UEFI settings, keep both entries active and move "Omarchy Boot" above Limine.`)
			fmt.Fprintln(a.stdout, "The one-time boot menu won't save the order. To stay on Limine, run omarchy-boot-switch revert.")
			fmt.Fprintln(a.stdout, "If Omarchy Boot is missing, revert and retry. When the trial asks for a second reboot,")
			fmt.Fprintln(a.stdout, "enter UEFI setup on that reboot and change the order there.")
			fmt.Fprintln(a.stdout)
			if ok, err := a.confirm("Reboot into UEFI settings now?"); err != nil {
				return false, err
			} else if ok {
				return false, a.restartAndResume("firmware")
			}
			return false, exitError{1}
		}
		fmt.Fprintln(a.stdout, "The systemd-boot trial didn't come up. This boot came from Limine, which keeps working.")
		fmt.Fprintln(a.stdout, "Try again below, or run omarchy-boot-switch revert to clean up.")
		fmt.Fprintln(a.stdout)
	case "promoted":
		bootID := a.currentBootID()
		if a.stateGet("trial_boot_id") == bootID {
			fmt.Fprint(a.stdout, "\033[1mOmarchy started with systemd-boot\033[0m\n\n")
			fmt.Fprintln(a.stdout, "Reboot once more to finish the switch. Limine stays as the fallback until then.")
			return false, a.offerReboot()
		}

		finishNotice := ""
		if a.stateGet("notice_boot") == bootID {
			finishNotice = a.stateGet("notice_key")
		}

		fmt.Fprint(a.stdout, "\033[1mFinishing the switch to systemd-boot failed\033[0m\n\n")
		switch finishNotice {
		case "finishInterrupted":
			fmt.Fprintln(a.stdout, "This boot came from Limine, which the switch had begun removing.")
			fmt.Fprintln(a.stdout, "systemd-boot is first again: reboot to finish.")
			return false, a.offerReboot()
		case "finishNoPackage":
			fmt.Fprintln(a.stdout, "The omarchy-boot-systemd package wasn't in the boot store.")
		case "finishInvalidHooks":
			fmt.Fprintln(a.stdout, "The mkinitcpio hook configuration blocked the switch. See journalctl -u omarchy-boot-confirm for what to fix.")
		case "finishInstallFailed":
			fmt.Fprintln(a.stdout, "Installing omarchy-boot-systemd failed. See journalctl -u omarchy-boot-confirm.")
			if pathExists(a.testRoot + "/var/lib/pacman/db.lck") {
				fmt.Fprintln(a.stdout, "pacman's lock is in the way, as a finish cut short by a power loss leaves it.")
				fmt.Fprintln(a.stdout, "If no package manager is running, remove it first: sudo rm /var/lib/pacman/db.lck")
			}
		case "finishNoRecoveryEntry":
			fmt.Fprintf(a.stdout, "The recovery snapshot %s has no boot entry.\n", a.stateGet("notice_arg"))
		default:
			fmt.Fprintln(a.stdout, "This boot didn't finish it. See journalctl -u omarchy-boot-confirm.")
		}
		fmt.Fprintln(a.stdout, "systemd-boot keeps starting this machine. There is no need to reboot.")
		fmt.Fprintln(a.stdout)
		if ok, cerr := a.confirm("Try finishing again now?"); cerr != nil {
			return false, cerr
		} else if ok {
			if err := a.mustRunIO("sudo", "omarchy-boot-switch", "--apply"); err != nil {
				return false, err
			}
			_ = a.runIO("sudo", "systemctl", "restart", "omarchy-boot-confirm.service")
			return true, nil
		}
		if err := a.queueResume(); err != nil {
			return false, err
		}
		return false, exitError{1}
	}

	if strings.TrimSpace(a.runCapture("omarchy-boot-backend").stdout) != "systemd-boot" {
		return false, a.switchToSystemdBoot(bootPhase)
	}

	if err := a.authenticate(); err != nil {
		return false, err
	}

	if a.stateGet("phase") == "active" {
		stateBase := cmp.Or(a.xdgStateHome, filepath.Join(a.homeDir, ".local", "state"))
		noticeSeen := filepath.Join(stateBase, "omarchy", "boot-switch-seen")
		if a.stateGet("notice_key") == "switched" && !pathExists(noticeSeen) {
			fmt.Fprint(a.stdout, "\033[1mOmarchy now boots with systemd-boot\033[0m\n")
			fmt.Fprint(a.stdout, "Snapshots are in the boot menu (hold Space while starting) and under System > Snapshots.\n\n")
			if err := os.MkdirAll(filepath.Dir(noticeSeen), 0o755); err != nil {
				return false, exitError{1}
			}
			f, err := os.OpenFile(noticeSeen, os.O_CREATE|os.O_WRONLY, 0o644)
			if err != nil {
				return false, exitError{1}
			}
			f.Close()
		}
	}

	if a.stateGet("secure_boot") == "enabled" {
		return false, a.handleConfigured()
	}
	return false, a.handleSetup()
}
