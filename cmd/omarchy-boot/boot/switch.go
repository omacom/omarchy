package boot

import (
	"bytes"
	"cmp"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"time"
)

// Switcher holds configuration and dependencies for omarchy-boot-switch.
type Switcher struct {
	Store             string
	ESP               string
	Boot              string
	PartitionsError   string
	EFIArch           string
	LoaderSource      string
	LoaderPath        string
	Fallback          string
	LoaderLabel       string
	BootDefaults      string
	Top               string
	LockPath          string
	LockWait          time.Duration
	MachineIDFile     string
	BootIDFile        string
	PacmanHooksDir    string
	MkinitcpioConf    string
	MkinitcpioConfDir string
	SnapshotsDir      string
	RootDir           string
	SysFirmwareEFI    string
	DMISysVendor      string
	ProcCmdline       string
	EFIVarsDir        string
	ProvisioningKey   string
	SystemdPackage    string
	SelfCmd           []string

	Runner Runner
	Stdin  io.Reader
	Stdout io.Writer
	Stderr io.Writer
}

// NewSwitcherFromEnv creates a Switcher from the process environment.
func NewSwitcherFromEnv(r Runner, selfCmd []string) *Switcher {
	if r == nil {
		r = OSRunner{}
	}
	esp, bootPart, partErr, _ := resolvePartitions(r)

	efiArch := "x64"
	if IsAarch64(r) {
		efiArch = "aa64"
	}
	fallback := "EFI/BOOT/BOOT" + strings.ToUpper(efiArch) + ".EFI"
	if bootPart != esp {
		fallback = ""
	}
	omarchyPath := envOr("OMARCHY_PATH", "/usr/share/omarchy")
	lockWait := 300 * time.Second
	if v := os.Getenv("OMARCHY_BOOT_LOCK_WAIT"); v != "" {
		if n, err := strconv.Atoi(v); err == nil {
			lockWait = time.Duration(n) * time.Second
		}
	}

	return &Switcher{
		Store:             envOr("OMARCHY_BOOT_STORE", "/var/lib/omarchy/boot"),
		ESP:               esp,
		Boot:              bootPart,
		PartitionsError:   partErr,
		EFIArch:           efiArch,
		LoaderSource:      "/usr/lib/systemd/boot/efi/systemd-boot" + efiArch + ".efi",
		LoaderPath:        `\EFI\systemd\systemd-boot` + efiArch + ".efi",
		Fallback:          fallback,
		LoaderLabel:       "Omarchy Boot",
		BootDefaults:      filepath.Join(omarchyPath, "default/boot"),
		Top:               envOr("OMARCHY_BOOT_TOP", "/run/omarchy-boot/top"),
		LockPath:          envOr("OMARCHY_BOOT_SWITCH_LOCK", "/run/omarchy-boot-switch.lock"),
		LockWait:          lockWait,
		MachineIDFile:     envOr("OMARCHY_BOOT_MACHINE_ID", "/etc/machine-id"),
		BootIDFile:        envOr("OMARCHY_BOOT_ID_FILE", "/proc/sys/kernel/random/boot_id"),
		PacmanHooksDir:    envOr("OMARCHY_BOOT_PACMAN_HOOKS", "/etc/pacman.d/hooks"),
		MkinitcpioConf:    envOr("OMARCHY_MKINITCPIO_CONF", "/etc/mkinitcpio.conf"),
		MkinitcpioConfDir: envOr("OMARCHY_MKINITCPIO_CONF_DIR", "/etc/mkinitcpio.conf.d"),
		SnapshotsDir:      "/.snapshots",
		RootDir:           "/",
		SysFirmwareEFI:    "/sys/firmware/efi",
		DMISysVendor:      "/sys/class/dmi/id/sys_vendor",
		ProcCmdline:       "/proc/cmdline",
		EFIVarsDir:        envOr("OMARCHY_BOOT_EFIVARS", "/sys/firmware/efi/efivars"),
		ProvisioningKey:   envOr("OMARCHY_PROVISIONING_KEY", "/etc/omarchy/provisioning.key"),
		SystemdPackage:    os.Getenv("OMARCHY_BOOT_SYSTEMD_PACKAGE"),
		SelfCmd:           selfCmd,
		Runner:            r,
		Stdin:             os.Stdin,
		Stdout:            os.Stdout,
		Stderr:            os.Stderr,
	}
}

// RunSwitch is the CLI entrypoint for omarchy-boot-switch.
// selfCmd specifies how to re-invoke this command via sudo (e.g., [argv0] or [argv0, "switch"]).
func RunSwitch(args []string, selfCmd []string) int {
	if len(selfCmd) == 0 {
		selfCmd = []string{os.Args[0]}
	}
	sw := NewSwitcherFromEnv(OSRunner{}, selfCmd)
	return sw.Dispatch(args)
}

func (w *Switcher) rootPath(rel string) string {
	return filepath.Join(w.RootDir, rel)
}

func (w *Switcher) mkinitcpioConf() string {
	if w.MkinitcpioConf != "" {
		return w.MkinitcpioConf
	}
	return w.rootPath("etc/mkinitcpio.conf")
}

func (w *Switcher) mkinitcpioConfDir() string {
	if w.MkinitcpioConfDir != "" {
		return w.MkinitcpioConfDir
	}
	return w.rootPath("etc/mkinitcpio.conf.d")
}

func (w *Switcher) checkMkinitcpioHooks() []string {
	conf := w.mkinitcpioConf()
	confDir := w.mkinitcpioConfDir()
	baseline, err := os.ReadFile(filepath.Join(confDir, "00-omarchy-hooks.conf"))
	if err != nil || !strings.Contains(string(baseline), "omarchy-restore") {
		return []string{"This Omarchy version's initramfs hooks aren't installed yet. Run omarchy update first."}
	}

	res := w.Runner.Run("omarchy-boot-mkinitcpio-hooks", conf, confDir)
	if res.Err != nil || res.ExitCode != 0 {
		w.forwardStderr(res)
		return []string{fmt.Sprintf("Could not read effective mkinitcpio HOOKS from %s and %s/*.conf.", conf, confDir)}
	}

	pacnewHint := ""
	if IsRegularFile(filepath.Join(confDir, "omarchy_hooks.conf.pacnew")) {
		pacnewHint = fmt.Sprintf(" Replace or merge %s/omarchy_hooks.conf with %s/omarchy_hooks.conf.pacnew.", confDir, confDir)
	}

	hooks := strings.Fields(res.Stdout)
	if slices.Contains(hooks, "btrfs-overlayfs") {
		return []string{"Effective mkinitcpio HOOKS still include btrfs-overlayfs, which switching to systemd-boot removes with limine-mkinitcpio-hook." + pacnewHint}
	}
	if !slices.Contains(hooks, "omarchy-restore") || !slices.Contains(hooks, "omarchy-snapshot-overlay") {
		return []string{"Effective mkinitcpio HOOKS are missing omarchy-snapshot-overlay or omarchy-restore." + pacnewHint}
	}
	return nil
}

func (w *Switcher) die(format string, args ...any) error {
	msg := fmt.Sprintf(format, args...)
	fmt.Fprintf(w.Stderr, "\x1b[31m%s\x1b[0m\n", msg)
	return errors.New("")
}

func (w *Switcher) say(format string, args ...any) {
	fmt.Fprintf(w.Stdout, format+"\n", args...)
}

func (w *Switcher) forwardStderr(res CmdResult) {
	if res.Stderr == "" {
		return
	}
	_, _ = io.WriteString(w.Stderr, res.Stderr)
	if !strings.HasSuffix(res.Stderr, "\n") {
		_, _ = io.WriteString(w.Stderr, "\n")
	}
}

func (w *Switcher) runChecked(name string, args ...string) error {
	res := w.Runner.Run(name, args...)
	if res.Err != nil || res.ExitCode != 0 {
		w.forwardStderr(res)
		if res.Err != nil {
			return res.Err
		}
		return fmt.Errorf("%s failed (exit %d)", name, res.ExitCode)
	}
	return nil
}

func filePermOrDefault(path string, def os.FileMode) os.FileMode {
	if st, err := os.Stat(path); err == nil {
		return st.Mode().Perm()
	}
	return def
}

func (w *Switcher) stateGet(key string) (string, error) {
	return KVGet(filepath.Join(w.Store, "state"), key)
}

func (w *Switcher) stateSet(key, value string) error {
	return KVSet(filepath.Join(w.Store, "state"), key, value)
}

func (w *Switcher) phase() (string, error) { return w.stateGet("phase") }

func (w *Switcher) withSwitchLock(fn func() error) error {
	if w.LockPath == "" {
		return fn()
	}
	wait := w.LockWait
	if wait <= 0 {
		wait = 300 * time.Second
	}
	lock, err := AcquireLock(w.LockPath, wait)
	if err != nil {
		return err
	}
	defer lock.Close()
	return fn()
}

func (w *Switcher) bootID() (string, error) {
	raw, err := os.ReadFile(w.BootIDFile)
	if err != nil {
		return "", fmt.Errorf("omarchy-boot-switch: could not read boot ID from %s: %w", w.BootIDFile, err)
	}
	bid := strings.TrimSpace(string(raw))
	if bid == "" {
		return "", fmt.Errorf("omarchy-boot-switch: boot ID in %s is empty", w.BootIDFile)
	}
	return bid, nil
}

func (w *Switcher) notice(key, arg string) {
	bid, _ := w.bootID()
	_ = w.stateSet("notice_id", strconv.FormatInt(w.Runner.Now().Unix(), 10))
	_ = w.stateSet("notice_boot", bid)
	_ = w.stateSet("notice_key", key)
	_ = w.stateSet("notice_arg", arg)
}

func (w *Switcher) asRoot(cmdArgs ...string) int {
	if w.Runner.Geteuid() == 0 {
		return w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, cmdArgs[0], cmdArgs[1:]...)
	}
	return w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "sudo", cmdArgs...)
}

func (w *Switcher) selfWith(extra ...string) []string {
	out := make([]string, 0, len(w.SelfCmd)+len(extra))
	out = append(out, w.SelfCmd...)
	out = append(out, extra...)
	return out
}

// --- EFI / BootOrder pure helpers ---------------------------------------------

var bootEntryFieldRe = regexp.MustCompile(`^Boot([0-9A-Fa-f]{4})(\*?)$`)

type bootEntryInfo struct {
	active bool
	desc   string
}

var bootPartitionRe = regexp.MustCompile(`(?i)HD\([0-9]+,GPT,([0-9a-f-]+)[,)]`)

func (entry bootEntryInfo) partition() string {
	if m := bootPartitionRe.FindStringSubmatch(entry.desc); m != nil {
		return strings.ToLower(m[1])
	}
	return ""
}

func isValidFallbackEntry(info bootEntryInfo, current bool, esp string, partAttached func(string) bool) bool {
	if !info.active {
		return false
	}
	raw := strings.TrimSpace(info.desc)
	if raw == "" {
		return false
	}
	labelRaw, devPathRaw, hasTab := strings.Cut(raw, "\t")
	if !hasTab {
		for _, marker := range []string{"PciRoot(", "HD(", "VenHw(", "Fv(", "MemoryMapped(", "BBS("} {
			if idx := strings.Index(raw, marker); idx > 0 {
				labelRaw = raw[:idx]
				devPathRaw = raw[idx:]
				break
			}
		}
	}
	label := strings.ToLower(strings.TrimSpace(labelRaw))
	devPath := strings.ToLower(strings.TrimSpace(devPathRaw))
	if label == "" {
		return false
	}
	for _, blocked := range []string{
		"windows",
		"systemd-boot",
		"omarchy boot",
		"pxe",
		"ipv4",
		"ipv6",
		"http",
		"network",
		"ethernet",
		"cdrom",
		"cd/dvd",
		"dvd",
		"floppy",
		"uefi shell",
		"efi shell",
		"internal shell",
		"setup",
	} {
		if strings.Contains(label, blocked) {
			return false
		}
	}
	for _, blockedPath := range []string{
		`\efi\microsoft\`,
		"/efi/microsoft/",
		"bootmgfw.efi",
		`\efi\systemd\`,
		"/efi/systemd/",
		"mac(",
		"ipv4(",
		"ipv6(",
		"uri(",
		"cdrom(",
	} {
		if strings.Contains(devPath, blockedPath) || strings.Contains(label, blockedPath) {
			return false
		}
	}
	liminePath := strings.Contains(devPath, `\efi\limine\`) || strings.Contains(devPath, "/efi/limine/")
	if strings.Contains(label, "usb") || strings.Contains(devPath, "usb(") {
		part := info.partition()
		sameESP := esp != "" && part == esp
		liveSeparateLimineESP := current && liminePath && part != "" && partAttached != nil && partAttached(part)
		// Neither a Limine label nor BootCurrent alone rules out a disconnected USB disk;
		// require the trial ESP or an active BootCurrent Limine entry on an attached partition.
		if !sameESP && !liveSeparateLimineESP {
			return false
		}
		if !current && !strings.Contains(label, "limine") && !liminePath {
			return false
		}
	}
	if strings.Contains(label, "linux boot manager") && !liminePath {
		return false
	}
	return true
}

// ParseBootCurrent extracts the BootCurrent value from efibootmgr output.
func ParseBootCurrent(efibootmgrOut string) string {
	for line := range strings.Lines(efibootmgrOut) {
		line = strings.TrimRight(line, "\r\n")
		if rest, ok := strings.CutPrefix(line, "BootCurrent: "); ok {
			return strings.TrimSpace(rest)
		}
	}
	return ""
}

// ParseBootOrder extracts the BootOrder value from efibootmgr output.
func ParseBootOrder(efibootmgrOut string) string {
	for line := range strings.Lines(efibootmgrOut) {
		line = strings.TrimRight(line, "\r\n")
		if rest, ok := strings.CutPrefix(line, "BootOrder: "); ok {
			return strings.TrimSpace(rest)
		}
	}
	return ""
}

// FilterBootOrder drops entries absent from the firmware's efibootmgr table and
// deduplicates case-insensitively. Enforces required entry and requireFallback
// (an active non-Windows, non-systemd-boot bootloader entry).
func FilterBootOrder(table, want, required string, requireFallback bool) (string, error) {
	return filterBootOrder(table, want, required, requireFallback, nil)
}

func filterBootOrder(table, want, required string, requireFallback bool, partAttached func(string) bool) (string, error) {
	entries := map[string]bootEntryInfo{}
	for line := range strings.Lines(table) {
		trimmed := strings.TrimRight(line, "\r\n")
		fields := strings.Fields(trimmed)
		if len(fields) == 0 {
			continue
		}
		if m := bootEntryFieldRe.FindStringSubmatch(fields[0]); m != nil {
			rest := strings.TrimLeft(strings.TrimPrefix(strings.TrimLeft(trimmed, " \t"), fields[0]), " ")
			entries[strings.ToUpper(m[1])] = bootEntryInfo{
				active: m[2] == "*",
				desc:   rest,
			}
		}
	}
	seen := map[string]bool{}
	var out []string
	for _, item := range strings.Split(want, ",") {
		k := strings.ToUpper(strings.TrimSpace(item))
		if k != "" {
			if _, ok := entries[k]; ok && !seen[k] {
				seen[k] = true
				out = append(out, strings.TrimSpace(item))
			}
		}
	}
	reqUpper := strings.ToUpper(strings.TrimSpace(required))
	if reqUpper != "" && !seen[reqUpper] {
		return "", fmt.Errorf("omarchy-boot-switch: Boot%s is not listed by firmware", required)
	}
	if requireFallback {
		bootCurrent := strings.ToUpper(ParseBootCurrent(table))
		esp := entries[reqUpper].partition()
		hasFallback := false
		for _, item := range out {
			k := strings.ToUpper(item)
			if k != reqUpper && isValidFallbackEntry(entries[k], k == bootCurrent, esp, partAttached) {
				hasFallback = true
				break
			}
		}
		if !hasFallback {
			return "", errors.New("omarchy-boot-switch: No active fallback entry remains in the boot order. Refusing to arm the trial.")
		}
	}
	return strings.Join(out, ","), nil
}

// BootOrderWithout removes remove (case-insensitively) and empty elements from a
// comma-separated BootOrder string.
func BootOrderWithout(order, remove string) string {
	remUpper := strings.ToUpper(remove)
	var out []string
	for _, item := range strings.Split(order, ",") {
		item = strings.TrimSpace(item)
		if item != "" && strings.ToUpper(item) != remUpper {
			out = append(out, item)
		}
	}
	return strings.Join(out, ",")
}

// FindBootEntry scans `efibootmgr -v` output for the first BootXXXX entry matching
// both partuuid and loaderPath case-insensitively.
func FindBootEntry(efibootmgrVerbose, partuuid, loaderPath string) string {
	if partuuid == "" {
		return ""
	}
	wantUUID := strings.ToLower(partuuid)
	wantPath := strings.ToLower(loaderPath)
	for line := range strings.Lines(efibootmgrVerbose) {
		fields := strings.Fields(line)
		if len(fields) == 0 {
			continue
		}
		m := bootEntryFieldRe.FindStringSubmatch(fields[0])
		if m == nil {
			continue
		}
		lower := strings.ToLower(line)
		if strings.Contains(lower, wantUUID) && strings.Contains(lower, wantPath) {
			return m[1]
		}
	}
	return ""
}

// ESPSpaceNeeded returns the free bytes required on the ESP for the switch.
func ESPSpaceNeeded(kernels int, ukiSize int64) int64 {
	if kernels < 2 {
		kernels = 2
	}
	return int64(kernels+1)*ukiSize + 32*1024*1024
}

var snapshotBootRe = regexp.MustCompile(`(^| )rootflags=([^ ]*,)?subvol=/?@/[.]snapshots/[0-9]+/snapshot( |,|$)`)

// IsSnapshotBoot reports whether /proc/cmdline indicates a booted snapper snapshot.
func IsSnapshotBoot(procCmdline string) bool {
	return snapshotBootRe.MatchString(procCmdline)
}

func (w *Switcher) bootCurrent() (string, error) {
	res := w.Runner.Run("efibootmgr")
	if res.Err != nil {
		return "", res.Err
	}
	return ParseBootCurrent(res.Stdout), nil
}

func (w *Switcher) bootOrder() (string, error) {
	res := w.Runner.Run("efibootmgr")
	if res.Err != nil {
		return "", res.Err
	}
	return ParseBootOrder(res.Stdout), nil
}

func (w *Switcher) setBootOrder(want, required string, requireFallback bool) error {
	if want == "" && required == "" {
		return nil
	}
	res := w.Runner.Run("efibootmgr", "-v")
	if res.Err != nil {
		return res.Err
	}
	order, err := filterBootOrder(res.Stdout, want, required, requireFallback, func(part string) bool {
		_, statErr := os.Stat(w.rootPath(filepath.Join("dev/disk/by-partuuid", part)))
		return statErr == nil
	})
	if err != nil {
		return err
	}
	if order != "" {
		if setRes := w.Runner.Run("efibootmgr", "--quiet", "--bootorder", order); setRes.Err != nil {
			return setRes.Err
		}
	}
	return nil
}

func (w *Switcher) espPartUUID() (string, error) {
	src := strings.TrimSpace(w.Runner.Run("findmnt", "-n", "-o", "SOURCE", "--mountpoint", w.ESP).Stdout)
	if src == "" {
		return "", errors.New("could not resolve ESP mount source")
	}
	res := w.Runner.Run("lsblk", "-no", "PARTUUID", src)
	if res.Err != nil {
		return "", res.Err
	}
	partuuid := strings.TrimSpace(res.Stdout)
	if partuuid == "" {
		return "", errors.New("empty ESP PARTUUID")
	}
	return partuuid, nil
}

func (w *Switcher) bootEntryFor(path string) string {
	partuuid, err := w.espPartUUID()
	if err != nil || partuuid == "" {
		return ""
	}
	res := w.Runner.Run("efibootmgr", "-v")
	if res.Err != nil {
		return ""
	}
	return FindBootEntry(res.Stdout, partuuid, path)
}

func (w *Switcher) efivarfsReadable() bool {
	entries, err := os.ReadDir(w.EFIVarsDir)
	return err == nil && len(entries) > 0
}

func (w *Switcher) startedBySystemdBoot() bool {
	return strings.HasPrefix(ReadEFIVarString(w.EFIVarsDir, "LoaderInfo"), "systemd-boot")
}

var uuidLikeRe = regexp.MustCompile(`^[0-9a-fA-F-]+$`)

func (w *Switcher) startedOurLoader() bool {
	partuuid, err := w.espPartUUID()
	if err != nil || !uuidLikeRe.MatchString(partuuid) {
		return false
	}
	loaderPartUUID := ReadEFIVarString(w.EFIVarsDir, "LoaderDevicePartUUID")
	image := ReadEFIVarString(w.EFIVarsDir, "LoaderImageIdentifier")
	if strings.Contains(image, "/") {
		return false
	}
	image = strings.ReplaceAll(strings.TrimPrefix(image, `\`), `\`, "/")
	expected := strings.ReplaceAll(strings.TrimPrefix(w.LoaderPath, `\`), `\`, "/")
	return strings.EqualFold(loaderPartUUID, partuuid) && strings.EqualFold(image, expected)
}

// --- Preflight ----------------------------------------------------------------

func (w *Switcher) snapshotBoot() bool {
	raw, err := os.ReadFile(w.ProcCmdline)
	if err != nil {
		return false
	}
	return IsSnapshotBoot(string(raw))
}

func (w *Switcher) preferredLimineKernel() string {
	matches, _ := globVisible(filepath.Join(w.rootPath("usr/lib/modules"), "*/pkgbase"))
	var first string
	for _, f := range matches {
		if !IsRegularFile(f) {
			continue
		}
		raw, err := os.ReadFile(f)
		if err != nil {
			continue
		}
		k := strings.TrimSpace(string(raw))
		if k == "linux-omarchy" {
			return k
		}
		if first == "" && k != "" {
			first = k
		}
	}
	return first
}

func (w *Switcher) MachineFits() []string {
	var problems []string
	if w.Runner.Run("omarchy-hw-aarch64-apple").ExitCode == 0 {
		problems = append(problems, "Apple Silicon boots through m1n1 and its own platform package, not Limine.")
	} else if w.Runner.Run("omarchy-hw-x86").ExitCode != 0 && !IsAarch64(w.Runner) {
		problems = append(problems, "Only x86 and aarch64 machines move to systemd-boot.")
	}
	if !IsDir(w.SysFirmwareEFI) {
		problems = append(problems, "This machine boots in BIOS mode; systemd-boot needs UEFI.")
	}
	vendorRaw, _ := os.ReadFile(w.DMISysVendor)
	if strings.Contains(strings.ToLower(string(vendorRaw)), "apple") || w.Runner.Run("omarchy-pkg-present", "linux-t2").ExitCode == 0 {
		problems = append(problems, "Intel Macs keep Limine: their firmware needs testing with systemd-boot first.")
	}
	if phase, err := w.phase(); err != nil {
		problems = append(problems, fmt.Sprintf("Could not read switch state: %v", err))
	} else if phase == "promoted" || phase == "active" {
		problems = append(problems, "This machine already boots systemd-boot.")
	}
	if !CmdPresent(w.Runner, "limine-entry-tool") {
		problems = append(problems, "This machine doesn't boot Limine through limine-entry-tool, which the switch starts from.")
	}
	rootMount := strings.Fields(w.Runner.Run("findmnt", "-n", "-o", "FSTYPE,FSROOT", "--mountpoint", "/").Stdout)
	fstype := ""
	if len(rootMount) >= 1 {
		fstype = rootMount[0]
	}
	if fstype != "btrfs" && !w.snapshotBoot() {
		problems = append(problems, "The root filesystem isn't the btrfs @ subvolume Omarchy installs.")
	}
	return problems
}

var limineEntryRe = regexp.MustCompile(`^/\+?([^/].*)$`)

func (w *Switcher) Preflight(skipMachineFits, skipCmdline bool) (problems, notes []string) {
	if !skipMachineFits {
		problems = append(problems, w.MachineFits()...)
	}
	if w.PartitionsError != "" {
		problems = append(problems, w.PartitionsError)
		return problems, notes
	}

	rootFields := strings.Fields(w.Runner.Run("findmnt", "-n", "-o", "FSTYPE,FSROOT", "--mountpoint", "/").Stdout)
	fstype, fsroot := "", ""
	if len(rootFields) >= 2 {
		fstype, fsroot = rootFields[0], rootFields[1]
	}
	if w.snapshotBoot() {
		problems = append(problems, "This boot is a snapshot. Start the live system to switch.")
	} else if fstype == "btrfs" && fsroot != "/@" {
		problems = append(problems, "The root filesystem isn't the btrfs @ subvolume Omarchy installs.")
	}

	espMount := strings.TrimRight(w.Runner.Run("findmnt", "-n", "-o", "FSTYPE,SOURCE", "--mountpoint", w.ESP).Stdout, "\n")
	espFstype, espSource := "", ""
	if espMount != "" && !strings.Contains(espMount, "\n") {
		f := strings.Fields(espMount)
		if len(f) >= 1 {
			espFstype = f[0]
		}
		if len(f) >= 2 {
			espSource = f[1]
		}
	}
	if espFstype != "vfat" {
		problems = append(problems, fmt.Sprintf("The EFI system partition isn't mounted at %s.", w.ESP))
	} else {
		espSource, _, _ = strings.Cut(espSource, "[")
		espPttype := ""
		if espSource != "" {
			res := w.Runner.Run("lsblk", "-dno", "PTTYPE", espSource)
			if res.Err == nil {
				espPttype = strings.TrimSpace(res.Stdout)
			}
		}
		if espPttype != "gpt" {
			if espPttype == "dos" {
				espPttype = "MBR/dos"
			}
			srcName := cmp.Or(espSource, w.ESP)
			ptName := cmp.Or(espPttype, "unknown")
			problems = append(problems, fmt.Sprintf("The EFI system partition (%s) isn't on a GPT disk (found %s); systemd-boot requires GPT. Stay on Limine or convert the disk to GPT first.", srcName, ptName))
		}
	}

	if w.Boot != w.ESP {
		problems = append(problems, fmt.Sprintf("An XBOOTLDR partition is mounted at %s; the switch moves only machines that boot from one ESP.", w.Boot))
	}
	if !IsRegularFile(w.rootPath("etc/snapper/configs/root")) {
		problems = append(problems, "Snapper isn't set up, so there would be no snapshots to boot.")
	}
	if !IsRegularFile(w.LoaderSource) {
		problems = append(problems, fmt.Sprintf("systemd-boot isn't installed (%s).", w.LoaderSource))
	}
	if FileExists(w.ProvisioningKey) {
		problems = append(problems, "Finish setting up the machine's owner first.")
	}
	if FileExists(w.rootPath("var/lib/pacman/db.lck")) {
		problems = append(problems, "A package transaction is running.")
	}
	problems = append(problems, w.checkMkinitcpioHooks()...)

	var ukiSize int64
	if efiFiles, err := globVisible(filepath.Join(w.ESP, "EFI/Linux/*.efi")); err == nil {
		for _, f := range efiFiles {
			if info, err := os.Stat(f); err == nil && info.Mode().IsRegular() && info.Size() > ukiSize {
				ukiSize = info.Size()
			}
		}
	}
	if ukiSize == 0 {
		ukiSize = 80 * 1024 * 1024
	}
	uniqKernels := map[string]bool{}
	if pkgFiles, err := globVisible(filepath.Join(w.rootPath("usr/lib/modules"), "*/pkgbase")); err == nil {
		for _, f := range pkgFiles {
			if raw, err := os.ReadFile(f); err == nil {
				if k := strings.TrimSpace(string(raw)); k != "" {
					uniqKernels[k] = true
				}
			}
		}
	}
	need := ESPSpaceNeeded(len(uniqKernels), ukiSize)
	if free, err := AvailBytes(w.Runner, w.ESP); err != nil || free <= need {
		problems = append(problems, fmt.Sprintf("The EFI system partition needs %d MB free; it has %d MB.", need/(1024*1024), free/(1024*1024)))
	}
	if rootFree, err := AvailBytes(w.Runner, "/"); err != nil || rootFree <= 2*1024*1024*1024 {
		problems = append(problems, "The root filesystem needs 2 GB free for boot images.")
	}

	if limineRaw, err := os.ReadFile(filepath.Join(w.ESP, "limine.conf")); err == nil {
		for line := range strings.Lines(string(limineRaw)) {
			m := limineEntryRe.FindStringSubmatch(strings.TrimRight(line, "\r\n"))
			if m == nil {
				continue
			}
			entry := m[1]
			if entry == "" || entry == "Omarchy" || entry == "Snapshots" || entry == "EFI fallback" {
				continue
			}
			if strings.Contains(entry, "Windows") && IsRegularFile(filepath.Join(w.ESP, "EFI/Microsoft/Boot/bootmgfw.efi")) {
				notes = append(notes, "Windows stays in the boot menu.")
			} else {
				notes = append(notes, fmt.Sprintf("\"%s\" won't be in systemd-boot's menu; start it from the firmware's boot menu instead.", entry))
			}
		}
	}

	if !skipCmdline {
		problems = append(problems, w.checkCmdline()...)
	}
	return problems, notes
}

func (w *Switcher) checkCmdline() []string {
	var problems []string
	kernel := w.preferredLimineKernel()
	effective := normalizeSpaces(w.Runner.Run("limine-entry-tool", "--get-cmdline", kernel).Stdout)
	if effective == "" || !strings.Contains(effective, "root=") {
		problems = append(problems, fmt.Sprintf("Limine reports no command line for %s.", kernel))
		return problems
	}
	procRaw, err := os.ReadFile(w.ProcCmdline)
	if err != nil {
		problems = append(problems, fmt.Sprintf("Could not read %s to verify the running kernel command line: %v", w.ProcCmdline, err))
	} else if !strings.HasPrefix(DedupeWords(string(procRaw)), DedupeWords(effective)) {
		problems = append(problems, "This boot didn't start with Limine's current command line; reboot into Omarchy normally first.")
	}

	var allVals []string
	var unsupported []string
	collect := func(file string) {
		vals, err := CmdlineValues(file)
		if err != nil {
			problems = append(problems, fmt.Sprintf("Could not read %s: %v", file, err))
			return
		}
		for _, v := range vals {
			if rest, ok := strings.CutPrefix(v, "UNSUPPORTED: "); ok {
				unsupported = append(unsupported, "  "+rest)
			} else {
				allVals = append(allVals, v)
			}
		}
	}
	collect(w.rootPath("etc/default/limine"))
	for _, pat := range []string{
		w.rootPath("usr/share/limine-entry-tool.d/*.conf"),
		w.rootPath("etc/limine-entry-tool.conf"),
		w.rootPath("etc/limine-entry-tool.d/*.conf"),
	} {
		matches, _ := globVisible(pat)
		for _, f := range matches {
			if IsRegularFile(f) {
				collect(f)
			}
		}
	}
	if len(unsupported) > 0 {
		problems = append(problems, "Limine's config sets the command line in a way the switch can't carry over:\n"+strings.Join(unsupported, "\n"))
		return problems
	}
	out := normalizeSpaces(strings.Join(allVals, " "))
	if !CmdlineEquivalent(out, effective) {
		problems = append(problems, fmt.Sprintf("Limine's command line doesn't match its config files:\n  Limine: %s\n  config: %s", effective, out))
	}
	if _, _, err := w.planCmdlineDropins(); err != nil {
		problems = append(problems, err.Error())
	}
	return problems
}

// --- Staging ------------------------------------------------------------------

func (w *Switcher) rootDevice() string {
	src := strings.TrimSpace(w.Runner.Run("findmnt", "-n", "-o", "SOURCE", "--mountpoint", "/").Stdout)
	dev, _, _ := strings.Cut(src, "[")
	return dev
}

func (w *Switcher) createStore() (mountedTop bool, mountedStore bool, err error) {
	device := w.rootDevice()
	if w.Runner.Run("mountpoint", "-q", w.Store).ExitCode != 0 {
		ownedTop, err := ensureTopMount(w.Runner, w.Top, device)
		if err != nil {
			return false, false, err
		}
		mountedTop = ownedTop
		if !IsDir(filepath.Join(w.Top, "@omarchy-boot")) {
			if res := w.Runner.Run("btrfs", "-q", "subvolume", "create", filepath.Join(w.Top, "@omarchy-boot")); res.Err != nil {
				return mountedTop, false, res.Err
			}
		}
	}

	fstabPath := w.rootPath("etc/fstab")
	fstabPerm := filePermOrDefault(fstabPath, 0o644)
	fstabRaw, err := os.ReadFile(fstabPath)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return mountedTop, false, err
	}
	hasStoreEntry := false
	rootLine := ""
	for line := range strings.Lines(string(fstabRaw)) {
		fields := strings.Fields(line)
		if len(fields) >= 2 && fields[1] == "/var/lib/omarchy/boot" {
			hasStoreEntry = true
		}
		if rootLine == "" && len(fields) >= 4 && !strings.HasPrefix(fields[0], "#") && fields[1] == "/" && fields[2] == "btrfs" {
			rootLine = strings.TrimRight(line, "\r\n")
		}
	}
	if !hasStoreEntry {
		if rootLine == "" {
			return mountedTop, false, w.die("/etc/fstab has no btrfs root line to copy the store's mount from.")
		}
		entry := StoreFstabEntry(rootLine)
		f, err := os.OpenFile(fstabPath, os.O_APPEND|os.O_WRONLY, fstabPerm)
		if err != nil {
			return mountedTop, false, err
		}
		_, werr := fmt.Fprintf(f, "# Omarchy boot images (omarchy-boot-switch)\n%s\n", entry)
		cerr := f.Close()
		if werr != nil {
			return mountedTop, false, werr
		}
		if cerr != nil {
			return mountedTop, false, cerr
		}
		_ = w.Runner.Run("systemctl", "daemon-reload")
	}

	if err := os.MkdirAll(w.Store, 0o755); err != nil {
		return mountedTop, false, err
	}
	if w.Runner.Run("mountpoint", "-q", w.Store).ExitCode != 0 {
		if res := w.Runner.Run("mount", w.Store); res.Err != nil {
			return mountedTop, false, res.Err
		}
		mountedStore = true
	}
	_ = os.Chmod(w.Store, 0o755)
	if err := os.MkdirAll(filepath.Join(w.Store, "keys"), 0o700); err != nil {
		return mountedTop, mountedStore, err
	}
	if err := os.MkdirAll(filepath.Join(w.Store, "backup"), 0o755); err != nil {
		return mountedTop, mountedStore, err
	}
	_ = os.Chmod(filepath.Join(w.Store, "keys"), 0o700)
	return mountedTop, mountedStore, nil
}

func copyPreservingSymlink(src, dst string) error {
	info, err := os.Lstat(src)
	if err != nil {
		return err
	}
	if info.Mode()&os.ModeSymlink != 0 {
		target, err := os.Readlink(src)
		if err != nil {
			return err
		}
		return AtomicSymlink(target, dst)
	}
	if !info.Mode().IsRegular() {
		return fmt.Errorf("%s is not a regular file or symlink", src)
	}
	return CopyFile(src, dst, info.Mode().Perm()&0o644)
}

// The Bash and Go writers join absolute paths with spaces. Only the next
// directory prefix distinguishes a separator from a space in a filename.
func parseCreatedCmdline(raw string) ([]string, error) {
	if raw == "" {
		return nil, nil
	}
	const prefix = "/etc/cmdline.d/"
	names, ok := strings.CutPrefix(raw, prefix)
	if !ok {
		return nil, errors.New("invalid prefix")
	}
	dropins := strings.Split(names, " "+prefix)
	for _, name := range dropins {
		if filepath.Base(name) != name || !strings.HasSuffix(name, ".conf") {
			return nil, fmt.Errorf("invalid entry %q", name)
		}
	}
	return dropins, nil
}

type cmdlineDropin struct {
	path string
	data []byte
	perm os.FileMode
	skip bool
}

func (w *Switcher) planCmdlineDropins() ([]cmdlineDropin, []string, error) {
	rawPrevCreated, err := w.stateGet("created_cmdline")
	if err != nil {
		return nil, nil, err
	}
	prevCreated, err := parseCreatedCmdline(rawPrevCreated)
	if err != nil {
		return nil, nil, fmt.Errorf("invalid created_cmdline in switch state: %w", err)
	}
	var created []string
	for _, name := range prevCreated {
		path := "/etc/cmdline.d/" + name
		if !slices.Contains(created, path) {
			created = append(created, path)
		}
	}

	var writes []cmdlineDropin
	writeIdx := make(map[string]int)
	for _, pat := range []string{
		w.rootPath("usr/share/limine-entry-tool.d/*.conf"),
		w.rootPath("etc/limine-entry-tool.conf"),
		w.rootPath("etc/limine-entry-tool.d/*.conf"),
	} {
		matches, _ := globVisible(pat)
		for _, f := range matches {
			if !IsRegularFile(f) {
				continue
			}
			rawVals, err := CmdlineValues(f)
			if err != nil {
				return nil, nil, err
			}
			vals := normalizeSpaces(strings.Join(rawVals, " "))
			if vals == "" {
				continue
			}
			name := filepath.Base(f)
			if name == "omarchy-defaults.conf" {
				continue
			}
			wr := cmdlineDropin{
				path: "/etc/cmdline.d/" + name,
				data: []byte(vals + "\n"),
				perm: 0o644,
			}
			if idx, ok := writeIdx[name]; ok {
				writes[idx] = wr
			} else {
				writeIdx[name] = len(writes)
				writes = append(writes, wr)
			}
		}
	}

	// A later Limine file can replace an earlier one with the same name.
	// Compare only the final contents with the destination.
	for i := range writes {
		wr := &writes[i]
		dst := w.rootPath(wr.path)
		info, err := os.Lstat(dst)
		if err != nil {
			if errors.Is(err, os.ErrNotExist) {
				continue
			}
			return nil, nil, fmt.Errorf("could not inspect %s: %w", dst, err)
		}
		if !info.Mode().IsRegular() {
			return nil, nil, fmt.Errorf("Can't convert %s: %s already exists and is not a regular file.", filepath.Base(wr.path), dst)
		}
		if slices.Contains(created, wr.path) {
			wr.perm = (info.Mode().Perm() & 0o644) | 0o600
			continue
		}
		existing, err := os.ReadFile(dst)
		if err != nil {
			return nil, nil, fmt.Errorf("could not read %s: %w", dst, err)
		}
		if !bytes.Equal(existing, wr.data) {
			return nil, nil, fmt.Errorf("Can't convert %s: %s already exists with different kernel parameters. Merge or remove it before switching.", filepath.Base(wr.path), dst)
		}
		wr.skip = true
	}

	return writes, created, nil
}

func (w *Switcher) convertCmdline() error {
	backupCmd := filepath.Join(w.Store, "backup/kernel-cmdline")
	etcCmd := w.rootPath("etc/kernel/cmdline")
	cmdPerm := os.FileMode(0o644)
	if st, err := os.Stat(etcCmd); err == nil {
		cmdPerm = (st.Mode().Perm() & 0o644) | 0o600
	} else if !errors.Is(err, os.ErrNotExist) {
		return fmt.Errorf("could not inspect %s: %w", etcCmd, err)
	}
	hasBackupCmd := false
	if info, err := os.Lstat(backupCmd); err == nil {
		if !info.Mode().IsRegular() && info.Mode()&os.ModeSymlink == 0 {
			return fmt.Errorf("invalid cmdline backup at %s: not a regular file or symlink", backupCmd)
		}
		hasBackupCmd = true
	} else if !errors.Is(err, os.ErrNotExist) {
		return fmt.Errorf("could not inspect %s: %w", backupCmd, err)
	}

	baseList, err := CmdlineValues(w.rootPath("etc/default/limine"))
	if err != nil {
		return err
	}
	baseVals := normalizeSpaces(strings.Join(baseList, " "))

	writes, created, err := w.planCmdlineDropins()
	if err != nil {
		return err
	}
	if !hasBackupCmd && (IsRegularFile(etcCmd) || IsSymlink(etcCmd)) {
		if err := copyPreservingSymlink(etcCmd, backupCmd); err != nil {
			return err
		}
	}
	if err := WriteFileAtomic(etcCmd, []byte(baseVals+"\n"), cmdPerm); err != nil {
		return err
	}
	if err := os.MkdirAll(w.rootPath("etc/cmdline.d"), 0o755); err != nil {
		return err
	}
	stateWritten := false
	for _, wr := range writes {
		if wr.skip {
			continue
		}
		if _, err := WriteFileAtomicIfChanged(w.rootPath(wr.path), wr.data, wr.perm); err != nil {
			return err
		}
		if !slices.Contains(created, wr.path) {
			created = append(created, wr.path)
			if err := w.stateSet("created_cmdline", strings.Join(created, " ")); err != nil {
				return err
			}
			stateWritten = true
		}
	}
	if !stateWritten {
		if err := w.stateSet("created_cmdline", strings.Join(created, " ")); err != nil {
			return err
		}
	}

	syncRes := w.Runner.Run("omarchy-boot-sync", "cmdline")
	if syncRes.Err != nil || syncRes.ExitCode != 0 {
		w.forwardStderr(syncRes)
		return w.die("Could not read the converted kernel command line.")
	}
	limineRes := w.Runner.Run("limine-entry-tool", "--get-cmdline", w.preferredLimineKernel())
	if limineRes.Err != nil || limineRes.ExitCode != 0 {
		w.forwardStderr(limineRes)
		return w.die("Could not read Limine's kernel command line.")
	}
	assembled := strings.TrimSpace(syncRes.Stdout)
	effective := normalizeSpaces(limineRes.Stdout)
	if !CmdlineEquivalent(assembled, effective) {
		return w.die("The converted command line doesn't match Limine's:\n  Limine:    %s\n  converted: %s\nNothing that boots has changed; run omarchy-boot-switch revert to clean up.", effective, assembled)
	}
	if cleaned := CmdlineBaseWithoutManagedDuplicates(baseVals, assembled); cleaned != baseVals {
		if err := WriteFileAtomic(etcCmd, []byte(cleaned+"\n"), cmdPerm); err != nil {
			return err
		}
	}
	return nil
}

func (w *Switcher) stagePackage() error {
	pkgDir := filepath.Join(w.Store, "packages")
	if w.SystemdPackage != "" {
		if err := CopyFile(w.SystemdPackage, filepath.Join(pkgDir, filepath.Base(w.SystemdPackage)), 0o644); err != nil {
			return err
		}
	} else {
		if err := os.MkdirAll(pkgDir, 0o755); err != nil {
			return err
		}
		if err := w.runChecked("pacman", "-Sw", "--noconfirm", "--cachedir", pkgDir, "omarchy-boot-systemd"); err != nil {
			return err
		}
	}
	if rc := w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "omarchy-pkg-add", "systemd-ukify"); rc != 0 {
		return fmt.Errorf("omarchy-pkg-add systemd-ukify exited %d", rc)
	}
	return nil
}

var splashColorRe = regexp.MustCompile(`^(background|foreground|accent|error)=#[0-9a-f]{6}$`)

// putCredential writes non-empty data atomically to $BOOT/loader/credentials/<name>,
// syncing the file and parent directory best-effort.
func (w *Switcher) putCredential(name string, data []byte) error {
	if len(data) == 0 {
		return errors.New("empty credential")
	}
	folder := filepath.Join(w.Boot, "loader/credentials")
	if err := os.MkdirAll(folder, 0o755); err != nil {
		return err
	}
	tmp, err := os.CreateTemp(folder, "."+name+".*")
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
	if _, err := tmp.Write(data); err != nil {
		_ = tmp.Close()
		return err
	}
	if err := tmp.Chmod(0o644); err != nil {
		_ = tmp.Close()
		return err
	}
	_ = tmp.Sync()
	if err := tmp.Close(); err != nil {
		return err
	}
	if err := renameFile(tmpName, filepath.Join(folder, name)); err != nil {
		return err
	}
	ok = true
	_ = syncPath(folder)
	return nil
}

func (w *Switcher) installLoader() error {
	if err := CopyFile(w.LoaderSource, filepath.Join(w.ESP, "EFI/systemd/systemd-boot"+w.EFIArch+".efi"), 0o644); err != nil {
		return err
	}
	loaderConf := filepath.Join(w.ESP, "loader/loader.conf")
	if raw, err := os.ReadFile(loaderConf); err != nil || !strings.Contains(string(raw), "omarchy-boot-switch") {
		if err := CopyFile(filepath.Join(w.BootDefaults, "loader.conf"), loaderConf, 0o644); err != nil {
			return err
		}
	}

	// Carry the saved boot splash colors and picture beside the boot images, where
	// systemd-stub reads credentials, so switching onto a different ESP than
	// Limine used keeps the theme's boot splash. Best-effort so a cosmetic copy
	// never aborts installing the boot loader, and the next theme change retries.
	loginDir := w.rootPath("var/lib/omarchy/login")
	colorsPath := filepath.Join(loginDir, "colors")
	picturePath := filepath.Join(loginDir, "unlock-picture")
	retry := false
	colorsExists := IsRegularFile(colorsPath)
	if colorsExists {
		raw, err := os.ReadFile(colorsPath)
		if err != nil {
			retry = true
		} else {
			var lines []string
			for line := range strings.Lines(string(raw)) {
				trimmed := strings.TrimRight(line, "\r\n")
				if splashColorRe.MatchString(trimmed) {
					lines = append(lines, trimmed)
				}
			}
			if len(lines) == 0 || w.putCredential("omarchy-splash.cred", []byte(strings.Join(lines, "\n")+"\n")) != nil {
				retry = true
			}
		}
	}
	if IsRegularFile(picturePath) {
		raw, err := os.ReadFile(picturePath)
		if err != nil || w.putCredential("omarchy-splash-picture.cred", raw) != nil {
			retry = true
		}
	} else {
		if err := os.Remove(filepath.Join(w.Boot, "loader/credentials/omarchy-splash-picture.cred")); err != nil && !errors.Is(err, os.ErrNotExist) {
			retry = true
		}
	}
	if retry && colorsExists {
		if f, err := os.OpenFile(colorsPath, os.O_WRONLY|os.O_APPEND, 0o644); err == nil {
			_, _ = f.WriteString("# The boot splash did not take these.\n")
			_ = f.Close()
		}
	}

	installD := w.rootPath("etc/kernel/install.d")
	if err := os.MkdirAll(installD, 0o755); err != nil {
		return err
	}
	for _, plugin := range []string{"50-mkinitcpio.install", "90-uki-copy.install"} {
		p := filepath.Join(installD, plugin)
		if _, err := os.Lstat(p); errors.Is(err, os.ErrNotExist) {
			if err := os.Symlink("/dev/null", p); err != nil {
				return err
			}
		}
	}
	return nil
}

// BackupESP saves any pre-existing systemd-boot files on ESP once before our switch writes.
func (w *Switcher) BackupESP() error {
	backedUp, err := w.stateGet("esp_backed_up")
	if err != nil {
		return err
	}
	if backedUp != "" {
		return nil
	}
	backupDir := filepath.Join(w.Store, "backup/esp")
	if err := os.RemoveAll(backupDir); err != nil {
		return err
	}
	if err := os.MkdirAll(backupDir, 0o755); err != nil {
		return err
	}
	if IsDir(filepath.Join(w.ESP, "EFI/systemd")) {
		if err := CopyDir(filepath.Join(w.ESP, "EFI/systemd"), filepath.Join(backupDir, "systemd")); err != nil {
			return err
		}
	}
	if IsRegularFile(filepath.Join(w.ESP, "loader/loader.conf")) {
		if err := CopyDir(filepath.Join(w.ESP, "loader/loader.conf"), filepath.Join(backupDir, "loader.conf")); err != nil {
			return err
		}
	}
	if err := syncTree(backupDir); err != nil {
		return err
	}
	if err := syncPath(filepath.Join(w.Store, "backup")); err != nil {
		return err
	}
	return w.stateSet("esp_backed_up", "1")
}

// RestoreESP removes this switch's files from ESP and restores any backed-up installation.
func (w *Switcher) RestoreESP() error {
	backedUp, err := w.stateGet("esp_backed_up")
	if err != nil {
		return err
	}
	if backedUp == "" {
		return nil
	}
	if err := os.RemoveAll(filepath.Join(w.ESP, "EFI/systemd")); err != nil {
		return err
	}
	if err := os.Remove(filepath.Join(w.ESP, "loader/loader.conf")); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	raw, err := os.ReadFile(w.MachineIDFile)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if err == nil {
		id := strings.TrimSpace(string(raw))
		if len(id) > 8 {
			id = id[:8]
		}
		if id != "" {
			if matches, err := filepath.Glob(filepath.Join(w.ESP, "EFI/Linux", fmt.Sprintf("omarchy-%s-*.efi", id))); err == nil {
				for _, m := range matches {
					if err := os.Remove(m); err != nil && !errors.Is(err, os.ErrNotExist) {
						return err
					}
				}
			}
		}
	}
	backupDir := filepath.Join(w.Store, "backup/esp")
	if IsDir(filepath.Join(backupDir, "systemd")) {
		if err := CopyDir(filepath.Join(backupDir, "systemd"), filepath.Join(w.ESP, "EFI/systemd")); err != nil {
			return err
		}
		if err := syncTree(filepath.Join(w.ESP, "EFI/systemd")); err != nil {
			return err
		}
	}
	if IsRegularFile(filepath.Join(backupDir, "loader.conf")) {
		if err := CopyFile(filepath.Join(backupDir, "loader.conf"), filepath.Join(w.ESP, "loader/loader.conf"), 0o644); err != nil {
			return err
		}
	}
	return nil
}

// LoaderEntry returns the NVRAM boot number for systemd-boot, creating it if absent.
func (w *Switcher) LoaderEntry() (string, error) {
	num := w.bootEntryFor(w.LoaderPath)
	if num == "" {
		espDev := strings.TrimSpace(w.Runner.Run("findmnt", "-n", "-o", "SOURCE", "--mountpoint", w.ESP).Stdout)
		pkname := strings.TrimSpace(w.Runner.Run("lsblk", "-no", "PKNAME", espDev).Stdout)
		part := strings.TrimSpace(w.Runner.Run("lsblk", "-no", "PARTN", espDev).Stdout)
		disk := "/dev/" + pkname
		res := w.Runner.Run("efibootmgr", "--quiet", "--create-only", "--disk", disk, "--part", part, "--label", w.LoaderLabel, "--loader", w.LoaderPath)
		if res.Err != nil {
			return "", res.Err
		}
		num = w.bootEntryFor(w.LoaderPath)
		if num != "" {
			if err := w.stateSet("loader_entry_created", "1"); err != nil {
				return "", err
			}
		}
	}
	if num == "" {
		return "", errors.New("firmware did not retain boot entry")
	}
	return num, nil
}

// RegisterTrial registers systemd-boot for a single trial boot via BootNext while
// preserving Limine first in BootOrder with the trial entry appended at the end.
func (w *Switcher) RegisterTrial() error {
	num, err := w.LoaderEntry()
	if err != nil {
		return w.die("The firmware refused a new boot entry, or didn't keep it. Nothing that boots has changed; run omarchy-boot-switch revert to clean up.")
	}
	if err := w.stateSet("loader_entry", num); err != nil {
		return err
	}
	order, err := w.stateGet("boot_order")
	if err != nil {
		return err
	}
	if order == "" {
		return errors.New("omarchy-boot-switch: No saved BootOrder available. Refusing to arm the trial.")
	}
	live, err := w.bootOrder()
	if err != nil {
		return err
	}
	combined := order
	if live != "" {
		combined += "," + live
	}
	filtered := BootOrderWithout(combined, num)
	want := num
	if filtered != "" {
		want = filtered + "," + num
	}
	if err := w.setBootOrder(want, num, true); err != nil {
		return err
	}
	if res := w.Runner.Run("efibootmgr", "--quiet", "--bootnext", num); res.Err != nil {
		return res.Err
	}
	return nil
}

func (w *Switcher) stage() error {
	current, err := w.bootCurrent()
	if err != nil {
		return fmt.Errorf("could not read firmware BootCurrent: %w", err)
	}
	if _, _, err := w.createStore(); err != nil {
		return err
	}
	if err := w.stateSet("backend", "limine"); err != nil {
		return err
	}
	savedOrder, err := w.stateGet("boot_order")
	if err != nil {
		return err
	}
	if savedOrder == "" {
		order, err := w.bootOrder()
		if err != nil {
			return fmt.Errorf("could not read firmware BootOrder: %w", err)
		}
		if order == "" {
			return errors.New("firmware reported an empty BootOrder; refusing to arm the trial")
		}
		if err := w.stateSet("boot_order", order); err != nil {
			return err
		}
	}
	limineEntry, err := w.stateGet("limine_entry")
	if err != nil {
		return err
	}
	if limineEntry == "" {
		if err := w.stateSet("limine_entry", current); err != nil {
			return err
		}
	}
	curSigning, err := w.stateGet("signing")
	if err != nil {
		return err
	}
	signing := "off"
	if curSigning == "required" {
		signing = "required"
	}
	if err := w.stateSet("signing", signing); err != nil {
		return err
	}

	w.say("Fetching packages")
	if err := w.stagePackage(); err != nil {
		return err
	}
	w.say("Moving the kernel command line out of Limine's config")
	if err := w.convertCmdline(); err != nil {
		return err
	}
	if err := w.stateSet("phase", "staged"); err != nil {
		return err
	}

	w.say("Building boot images")
	if err := w.BackupESP(); err != nil {
		return err
	}
	if err := w.installLoader(); err != nil {
		return err
	}
	if err := CopyFile(filepath.Join(w.BootDefaults, "pacman/95-omarchy-boot-trial.hook"),
		filepath.Join(w.PacmanHooksDir, "95-omarchy-boot-trial.hook"), 0o644); err != nil {
		return err
	}
	if w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "omarchy-boot-rebuild") != 0 {
		return w.die("Building the boot images failed. Nothing that boots has changed; fix the error above and run omarchy-boot-switch again, or revert.")
	}
	if res := w.Runner.Run("omarchy-boot-sync", "verify"); res.Err != nil || res.ExitCode != 0 {
		w.forwardStderr(res)
		return w.die("The boot images don't match the installed kernels.")
	}

	if res := w.Runner.Run("systemctl", "enable", "omarchy-boot-confirm.service"); res.Err != nil {
		return res.Err
	}
	_ = w.Runner.Run("systemctl", "--global", "enable", "omarchy-boot-notify.service")

	if err := w.RegisterTrial(); err != nil {
		return err
	}
	if err := w.stateSet("phase", "trial"); err != nil {
		return err
	}
	if err := w.stateSet("trial_started", strconv.FormatInt(w.Runner.Now().Unix(), 10)); err != nil {
		return err
	}
	return nil
}

// --- Confirm & Finalize -------------------------------------------------------

func (w *Switcher) liveRoot() bool {
	return strings.TrimSpace(w.Runner.Run("findmnt", "-n", "-o", "FSROOT", "--mountpoint", "/").Stdout) == "/@"
}

func (w *Switcher) loaderFirst(entry string) error {
	order, err := w.bootOrder()
	if err != nil {
		return err
	}
	want := entry
	if order != "" {
		want = entry + "," + order
	}
	return w.setBootOrder(want, entry, false)
}

func (w *Switcher) schedulePrebuiltRebuild() {
	if !FileExists(filepath.Join(w.Store, "prebuilt-initramfs")) {
		return
	}
	if !w.liveRoot() {
		return
	}
	if FileExists(w.ProvisioningKey) {
		return
	}
	_ = w.Runner.Run("systemd-run", "--quiet", "--no-block", "--collect",
		"--unit=omarchy-boot-prebuilt-rebuild",
		"--description=Rebuild pre-built initramfs for this machine",
		"--property=Nice=10",
		"--on-active=30s",
		"/usr/bin/omarchy-boot-rebuild", "--prebuilt")
}

// Confirm advances the switch state machine at boot (trial -> promoted -> active)
// or commits pending snapshot restores once active.
func (w *Switcher) Confirm() error {
	if !IsRegularFile(filepath.Join(w.Store, "state")) {
		return nil
	}
	loaderEntry, err := w.stateGet("loader_entry")
	if err != nil {
		return err
	}
	phase, err := w.phase()
	if err != nil {
		return err
	}

	switch phase {
	case "trial":
		if !w.efivarfsReadable() {
			return fmt.Errorf("EFI variables unavailable in %s", w.EFIVarsDir)
		}
		if !w.startedBySystemdBoot() {
			if err := w.stateSet("phase", "trial-failed"); err != nil {
				return err
			}
			w.notice("trialFailed", "")
			return nil
		}
		current, err := w.bootCurrent()
		if err != nil {
			return err
		}
		verifyOK := false
		if loaderEntry != "" && current != "" &&
			(current == loaderEntry || w.startedOurLoader()) &&
			w.liveRoot() {
			verifyRes := w.Runner.Run("omarchy-boot-sync", "verify")
			verifyOK = verifyRes.Err == nil && verifyRes.ExitCode == 0
			if !verifyOK {
				w.forwardStderr(verifyRes)
			}
		}
		if verifyOK {
			bid, err := w.bootID()
			if err != nil {
				return err
			}
			if err := w.loaderFirst(loaderEntry); err != nil {
				return err
			}
			if err := w.stateSet("trial_boot_id", bid); err != nil {
				return err
			}
			if err := w.stateSet("phase", "promoted"); err != nil {
				return err
			}
			w.notice("trialUp", "")
		}
	case "promoted":
		trialBootID, err := w.stateGet("trial_boot_id")
		if err != nil {
			return err
		}
		systemdBoot := w.startedBySystemdBoot()
		if trialBootID != "" {
			currentBootID, err := w.bootID()
			if err != nil && systemdBoot {
				return err
			}
			if trialBootID == currentBootID {
				return nil
			}
		}
		if !w.efivarfsReadable() {
			return fmt.Errorf("EFI variables unavailable in %s", w.EFIVarsDir)
		}
		finalStep, err := w.stateGet("final_step")
		if err != nil {
			return err
		}
		if !systemdBoot {
			if finalStep != "" {
				if err := w.loaderFirst(loaderEntry); err != nil {
					return err
				}
				w.notice("finishInterrupted", "")
			} else {
				savedOrder, err := w.stateGet("boot_order")
				if err != nil {
					return err
				}
				if err := w.setBootOrder(savedOrder, "", false); err != nil {
					return err
				}
				if err := w.stateSet("phase", "trial-failed"); err != nil {
					return err
				}
				w.notice("firmwareKeptLimine", "")
			}
			return nil
		}
		current, err := w.bootCurrent()
		if err != nil {
			return err
		}
		if trialBootID != "" {
			if loaderEntry != "" && current != "" &&
				(current == loaderEntry || w.startedOurLoader()) &&
				w.liveRoot() {
				return w.Finalize()
			}
		} else if loaderEntry != "" && current == loaderEntry && w.liveRoot() {
			return w.Finalize()
		}
	case "active":
		commitRes := w.Runner.Run("omarchy-boot-sync", "restore-commit")
		w.forwardStderr(commitRes)
		res := strings.TrimSpace(commitRes.Stdout)
		if rest, ok := strings.CutPrefix(res, "restored:"); ok {
			w.notice("restored", strings.TrimPrefix(rest, " "))
		} else if rest, ok := strings.CutPrefix(res, "failed:"); ok {
			w.notice("restoreFailed", strings.TrimPrefix(rest, " "))
		}
		w.schedulePrebuiltRebuild()
	}
	return nil
}

func (w *Switcher) cachedPackage() string {
	matches, _ := filepath.Glob(filepath.Join(w.Store, "packages/omarchy-boot-systemd-*.pkg.tar.*"))
	var best string
	var bestTime time.Time
	for _, m := range matches {
		if strings.HasSuffix(m, ".sig") {
			continue
		}
		info, err := os.Stat(m)
		if err != nil {
			continue
		}
		mt := info.ModTime()
		if best == "" || mt.After(bestTime) || (mt.Equal(bestTime) && m < best) {
			best = m
			bestTime = mt
		}
	}
	return best
}

func (w *Switcher) dropUnbootableSnapshots() {
	entries, err := os.ReadDir(w.SnapshotsDir)
	if err != nil {
		return
	}
	var numbers []string
	for _, e := range entries {
		if !e.IsDir() || !digitsRe.MatchString(e.Name()) {
			continue
		}
		dir := filepath.Join(w.SnapshotsDir, e.Name())
		if IsDir(filepath.Join(dir, "snapshot")) && !IsRegularFile(filepath.Join(dir, "omarchy-boot-image")) {
			numbers = append(numbers, e.Name())
		}
	}
	if len(numbers) == 0 {
		return
	}
	args := append([]string{"-c", "root", "delete"}, numbers...)
	if w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "snapper", args...) != 0 {
		fmt.Fprintf(w.Stderr, "Could not delete the snapshots from before the switch: %s\n", strings.Join(numbers, " "))
	}
}

var limineBinaryRe = regexp.MustCompile(`[Ll]imine`)
var requiredByNoneRe = regexp.MustCompile(`^Required By *: None$`)

// Finalize completes the migration after the second systemd-boot boot: installs
// omarchy-boot-systemd, creates and publishes a recovery snapshot, and removes Limine.
func (w *Switcher) Finalize() error {
	step, err := w.stateGet("final_step")
	if err != nil {
		return err
	}

	if step == "" || step == "packages-started" {
		pkg := w.cachedPackage()
		if pkg == "" {
			w.notice("finishNoPackage", "")
			return errors.New("no cached omarchy-boot-systemd package")
		}
		if hookProblems := w.checkMkinitcpioHooks(); len(hookProblems) > 0 {
			for _, p := range hookProblems {
				fmt.Fprintln(w.Stderr, p)
			}
			w.notice("finishInvalidHooks", "")
			return errors.New("invalid mkinitcpio hooks")
		}
		if err := w.stateSet("final_step", "packages-started"); err != nil {
			return err
		}
		if w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "pacman", "-U", "--noconfirm", "--ask=4", pkg) != 0 {
			w.notice("finishInstallFailed", "")
			return errors.New("pacman -U failed")
		}
		if w.Runner.Run("omarchy-pkg-present", "limine").ExitCode == 0 {
			qi := w.Runner.RunWithEnv([]string{"LC_ALL=C"}, "pacman", "-Qi", "limine")
			for line := range strings.Lines(qi.Stdout) {
				if requiredByNoneRe.MatchString(strings.TrimRight(line, "\r\n")) {
					_ = w.Runner.Run("pacman", "-R", "--noconfirm", "limine")
					break
				}
			}
		}
		for _, hook := range []string{"95-omarchy-boot-trial.hook", "99-omarchy-limine.hook"} {
			if err := os.Remove(filepath.Join(w.PacmanHooksDir, hook)); err != nil && !errors.Is(err, os.ErrNotExist) {
				return err
			}
		}
		if err := w.stateSet("backend", "systemd-boot"); err != nil {
			return err
		}
		if err := w.stateSet("final_step", "packages"); err != nil {
			return err
		}
		step = "packages"
	}

	if step == "packages" {
		number, err := w.stateGet("recovery_snapshot")
		if err != nil {
			return err
		}
		if digitsRe.MatchString(number) && IsDir(filepath.Join(w.SnapshotsDir, number, "snapshot")) {
			pinImage := ""
			if raw, err := os.ReadFile(filepath.Join(w.SnapshotsDir, number, "omarchy-boot-image")); err == nil {
				pinImage = strings.TrimSpace(string(raw))
			}
			if pinImage == "" || !IsDir(filepath.Join(w.Store, "images", pinImage)) {
				if res := w.Runner.Run("omarchy-boot-sync", "pin", number); res.Err != nil || res.ExitCode != 0 {
					w.forwardStderr(res)
					number = ""
				}
			}
		} else {
			number = ""
		}
		if number == "" {
			res := w.Runner.Run("snapper", "-c", "root", "create", "-c", "number", "-p", "-d", "Switched to systemd-boot")
			if res.Err != nil || res.ExitCode != 0 {
				w.forwardStderr(res)
				if res.Err != nil {
					return res.Err
				}
				return errors.New("snapper create failed")
			}
			number = strings.TrimSpace(res.Stdout)
			if err := w.stateSet("recovery_snapshot", number); err != nil {
				return err
			}
			if !IsRegularFile(filepath.Join(w.SnapshotsDir, number, "omarchy-boot-image")) {
				if err := w.runChecked("omarchy-boot-sync", "pin", number); err != nil {
					return err
				}
			}
		}
		if rc := w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "omarchy-boot-sync", "sync"); rc != 0 {
			return fmt.Errorf("omarchy-boot-sync sync exited %d", rc)
		}
		entriesRaw, err := os.ReadFile(filepath.Join(w.Store, "entries"))
		if err != nil {
			return err
		}
		prefix := "snapshot-" + number + "\t"
		found := false
		for line := range strings.Lines(string(entriesRaw)) {
			if strings.HasPrefix(line, prefix) {
				found = true
				break
			}
		}
		if !found {
			w.notice("finishNoRecoveryEntry", number)
			return fmt.Errorf("recovery snapshot %s not in published entries", number)
		}
		if err := w.stateSet("final_step", "snapshot"); err != nil {
			return err
		}
		step = "snapshot"
	}

	if step == "snapshot" {
		w.dropUnbootableSnapshots()
		for _, p := range []string{"EFI/limine", "limine.conf", "limine.conf.old", "limine.conf.bak", "limine_history"} {
			_ = os.RemoveAll(filepath.Join(w.ESP, p))
		}
		if midRaw, err := os.ReadFile(w.MachineIDFile); err == nil {
			mid := strings.TrimSpace(string(midRaw))
			if mid != "" {
				_ = os.RemoveAll(filepath.Join(w.ESP, mid, "limine_history"))
				_ = os.Remove(filepath.Join(w.ESP, mid))
				if matches, err := filepath.Glob(filepath.Join(w.ESP, "EFI/Linux", mid+"_*.efi")); err == nil {
					for _, m := range matches {
						_ = os.Remove(m)
					}
				}
			}
		}
		if matches, err := filepath.Glob(filepath.Join(w.ESP, "EFI/Linux/omarchy_*.efi")); err == nil {
			for _, m := range matches {
				_ = os.Remove(m)
			}
		}
		if w.Fallback != "" {
			fb := filepath.Join(w.ESP, w.Fallback)
			if IsRegularFile(fb) && FileContainsPattern(fb, limineBinaryRe) {
				if err := CopyFile(w.LoaderSource, fb, 0o644); err != nil {
					return err
				}
			}
		}
		if limineEntry := w.bootEntryFor(`\EFI\limine\`); limineEntry != "" {
			if res := w.Runner.Run("efibootmgr", "--quiet", "--delete-bootnum", "--bootnum", limineEntry); res.Err != nil {
				return res.Err
			}
		}
		if err := w.stateSet("final_step", "esp"); err != nil {
			return err
		}
	}

	if err := w.stateSet("phase", "active"); err != nil {
		return err
	}
	if err := w.stateSet("finished", strconv.FormatInt(w.Runner.Now().Unix(), 10)); err != nil {
		return err
	}
	w.notice("switched", "")
	return nil
}

// --- Fresh install ------------------------------------------------------------

func (w *Switcher) adoptCmdline() error {
	etcCmd := w.rootPath("etc/kernel/cmdline")
	if !FileNonEmpty(etcCmd) && IsRegularFile(w.rootPath("etc/default/limine")) {
		vals, err := CmdlineValues(w.rootPath("etc/default/limine"))
		if err != nil {
			return err
		}
		for _, v := range vals {
			if strings.HasPrefix(v, "UNSUPPORTED: ") {
				return w.die("Can't read the kernel command line in /etc/default/limine.")
			}
		}
		if err := os.MkdirAll(filepath.Dir(etcCmd), 0o755); err != nil {
			return err
		}
		if err := os.WriteFile(etcCmd, []byte(normalizeSpaces(strings.Join(vals, " "))+"\n"), 0o644); err != nil {
			return err
		}
	}
	if !FileNonEmpty(etcCmd) {
		return w.die("/etc/kernel/cmdline is missing: write the root's kernel command line there first.")
	}

	cmdlineDir := w.rootPath("etc/cmdline.d")
	if err := os.MkdirAll(cmdlineDir, 0o755); err != nil {
		return err
	}
	matches, _ := globVisible(w.rootPath("etc/limine-entry-tool.d/*.conf"))
	for _, f := range matches {
		if !IsRegularFile(f) {
			continue
		}
		stem := strings.TrimSuffix(filepath.Base(f), ".conf")
		vals, err := CmdlineValues(f)
		if err != nil {
			return err
		}
		for _, v := range vals {
			if strings.HasPrefix(v, "UNSUPPORTED: ") {
				return w.die("Can't read the kernel parameters in %s.", f)
			}
		}
		joined := normalizeSpaces(strings.Join(vals, " "))
		dst := filepath.Join(cmdlineDir, stem+".conf")
		if joined != "" && stem != "omarchy-defaults" && !IsRegularFile(dst) {
			if err := os.WriteFile(dst, []byte(joined+"\n"), 0o644); err != nil {
				return err
			}
		}
		_ = os.Remove(f)
	}
	return nil
}

// InstallFresh configures systemd-boot directly to active for fresh installs and factory resets.
func (w *Switcher) InstallFresh(args []string) error {
	register := true
	fallback := true
	prefer := ""
	var rebuildArgs []string

	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "--no-efi-register":
			register = false
		case "--no-fallback":
			fallback = false
		case "--prefer":
			if i+1 >= len(args) || args[i+1] == "" {
				return w.die("--prefer needs a kernel package")
			}
			i++
			prefer = args[i]
		case "--initramfs":
			if i+1 >= len(args) {
				return w.die("--initramfs needs PKGBASE=FILE")
			}
			i++
			k, v, ok := strings.Cut(args[i], "=")
			if !ok || k == "" || v == "" {
				return w.die("--initramfs needs PKGBASE=FILE")
			}
			rebuildArgs = append(rebuildArgs, "--initramfs", args[i])
		default:
			return w.die("Usage: omarchy-boot-switch install [--no-efi-register] [--no-fallback] [--prefer PKGBASE] [--initramfs PKGBASE=FILE]")
		}
	}

	espFstypeOut := strings.TrimSpace(w.Runner.Run("findmnt", "-n", "-o", "FSTYPE", "--mountpoint", w.ESP).Stdout)
	espLines := strings.Split(espFstypeOut, "\n")
	if len(espLines) == 0 || strings.TrimSpace(espLines[len(espLines)-1]) != "vfat" {
		return w.die("The ESP isn't mounted at %s.", w.ESP)
	}
	if w.Boot != w.ESP || w.ESP == "/efi" || w.ESP == "/boot" {
		if w.Runner.Run("omarchy-boot-partitions", "--expect", w.ESP, w.Boot).ExitCode != 0 {
			return w.die("The boot partitions aren't the ones named (%s, %s).", w.ESP, w.Boot)
		}
	}
	if strings.TrimSpace(w.Runner.Run("stat", "-f", "-c", "%T", "/").Stdout) != "btrfs" {
		return w.die("systemd-boot's boot images need the root on btrfs.")
	}
	if !IsRegularFile(w.LoaderSource) {
		return w.die("systemd-boot isn't installed (%s is missing).", w.LoaderSource)
	}
	if strings.TrimSpace(w.Runner.Run("omarchy-boot-backend").Stdout) != "systemd-boot" {
		return w.die("Install omarchy-boot-systemd first.")
	}

	var mountedTop, mountedStore bool
	// Ensure chroot mounts are cleaned up even on error (omarchy-boot-rebuild ->
	// omarchy-boot-sync mounts Top even when createStore did not).
	defer func() {
		if w.Runner.Run("systemd-detect-virt", "--chroot", "-q").ExitCode == 0 {
			if mountedTop || w.Runner.Run("mountpoint", "-q", w.Top).ExitCode == 0 {
				_ = w.Runner.Run("umount", w.Top)
			}
			if mountedStore {
				_ = w.Runner.Run("umount", w.Store)
			}
		}
	}()

	prevLiveRoot, hadLiveRoot := os.LookupEnv("OMARCHY_BOOT_LIVE_ROOT")
	_ = os.Setenv("OMARCHY_BOOT_LIVE_ROOT", "/")
	defer func() {
		if hadLiveRoot {
			_ = os.Setenv("OMARCHY_BOOT_LIVE_ROOT", prevLiveRoot)
		} else {
			_ = os.Unsetenv("OMARCHY_BOOT_LIVE_ROOT")
		}
	}()
	var err error
	mountedTop, mountedStore, err = w.createStore()
	if err != nil {
		return err
	}
	if err := w.stateSet("backend", "systemd-boot"); err != nil {
		return err
	}
	curSigning, err := w.stateGet("signing")
	if err != nil {
		return err
	}
	signing := "off"
	if curSigning == "required" {
		signing = "required"
	}
	if err := w.stateSet("signing", signing); err != nil {
		return err
	}
	if err := w.adoptCmdline(); err != nil {
		return err
	}
	if prefer != "" {
		if err := w.stateSet("preferred", prefer); err != nil {
			return err
		}
	}

	backedUp, err := w.stateGet("esp_backed_up")
	if err != nil {
		return err
	}
	if backedUp == "" && (IsRegularFile(filepath.Join(w.ESP, "loader/loader.conf")) || IsDir(filepath.Join(w.ESP, "EFI/systemd"))) {
		if err := w.BackupESP(); err != nil {
			return err
		}
		w.say("Kept the systemd-boot already on %s in %s/backup/esp.", w.ESP, w.Store)
	}
	if err := w.installLoader(); err != nil {
		return err
	}
	if w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "omarchy-boot-rebuild", rebuildArgs...) != 0 {
		return w.die("Building the boot images failed.")
	}
	if res := w.Runner.Run("omarchy-boot-sync", "verify"); res.Err != nil || res.ExitCode != 0 {
		w.forwardStderr(res)
		return w.die("The boot images don't match the installed kernels.")
	}
	if fallback && w.Fallback != "" && !FileExists(filepath.Join(w.ESP, "EFI/Microsoft")) {
		fb := filepath.Join(w.ESP, w.Fallback)
		if !IsRegularFile(fb) || FileContainsPattern(fb, fallbackOursRe) {
			if err := CopyFile(w.LoaderSource, fb, 0o644); err != nil {
				return err
			}
		}
	}

	_ = w.Runner.Run("systemctl", "enable", "omarchy-boot-confirm.service")
	_ = w.Runner.Run("systemctl", "--global", "enable", "omarchy-boot-notify.service")

	if register {
		num, err := w.LoaderEntry()
		if err != nil {
			return w.die("The firmware refused a boot entry for systemd-boot.")
		}
		if err := w.loaderFirst(num); err != nil {
			return err
		}
		if err := w.stateSet("loader_entry", num); err != nil {
			return err
		}
	}
	if err := w.stateSet("phase", "active"); err != nil {
		return err
	}
	if err := w.stateSet("installed", strconv.FormatInt(w.Runner.Now().Unix(), 10)); err != nil {
		return err
	}
	_ = w.Runner.Run("omarchy-boot-sync", "windows")
	return nil
}

// --- Revert & Status ----------------------------------------------------------

// Revert undoes a staged, trial, or promoted switch before finalization begins.
// Restoration steps are treated as a transaction: the @omarchy-boot store and its
// backups are only removed once all essential restoration steps have succeeded.
func (w *Switcher) Revert() error {
	if !IsRegularFile(filepath.Join(w.Store, "state")) {
		return w.die("No switch to revert.")
	}
	phase, err := w.phase()
	if err != nil {
		return err
	}
	if phase == "active" {
		return w.die("The switch is finished and Limine is gone. It can't be reverted.")
	}
	finalStep, err := w.stateGet("final_step")
	if err != nil {
		return err
	}
	if finalStep != "" {
		return w.die("The switch is finishing and Limine is already being removed. Reboot to let it finish, or run omarchy-boot-switch confirm.")
	}
	backupCmd := filepath.Join(w.Store, "backup/kernel-cmdline")
	hasBackupCmd := false
	if info, err := os.Lstat(backupCmd); err == nil {
		if !info.Mode().IsRegular() && info.Mode()&os.ModeSymlink == 0 {
			return fmt.Errorf("invalid /etc/kernel/cmdline backup at %s (keeping %s backups): not a regular file or symlink", backupCmd, w.Store)
		}
		hasBackupCmd = true
	} else if !errors.Is(err, os.ErrNotExist) {
		return fmt.Errorf("could not inspect /etc/kernel/cmdline backup (keeping %s backups): %w", w.Store, err)
	}

	entry, err := w.stateGet("loader_entry")
	if err != nil {
		return err
	}
	order, err := w.stateGet("boot_order")
	if err != nil {
		return err
	}
	entryCreated, err := w.stateGet("loader_entry_created")
	if err != nil {
		return err
	}
	createdCmdline, err := w.stateGet("created_cmdline")
	if err != nil {
		return err
	}
	dropins, err := parseCreatedCmdline(createdCmdline)
	if err != nil {
		return w.die("Invalid created_cmdline in switch state. Switch state was kept.")
	}

	created := ""
	if entry != "" && entryCreated != "" {
		created = entry
		order = BootOrderWithout(order, created)
	}
	if entry != "" && order != "" {
		if err := w.setBootOrder(order, "", false); err != nil {
			return w.die("Could not restore the firmware boot order. Switch state was kept.")
		}
	}
	_ = w.Runner.Run("efibootmgr", "--quiet", "--delete-bootnext")
	if created != "" {
		_ = w.Runner.Run("efibootmgr", "--quiet", "--delete-bootnum", "--bootnum", created)
	}

	if err := w.RestoreESP(); err != nil {
		return err
	}
	if err := os.Remove(filepath.Join(w.PacmanHooksDir, "95-omarchy-boot-trial.hook")); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	for _, plugin := range []string{"50-mkinitcpio.install", "90-uki-copy.install"} {
		p := filepath.Join(w.rootPath("etc/kernel/install.d"), plugin)
		if target, err := os.Readlink(p); err == nil && target == "/dev/null" {
			if err := os.Remove(p); err != nil && !errors.Is(err, os.ErrNotExist) {
				return err
			}
		}
	}
	for _, name := range dropins {
		if err := os.Remove(w.rootPath("etc/cmdline.d/" + name)); err != nil && !errors.Is(err, os.ErrNotExist) {
			return err
		}
	}
	if hasBackupCmd {
		if err := copyPreservingSymlink(backupCmd, w.rootPath("etc/kernel/cmdline")); err != nil {
			return fmt.Errorf("could not restore /etc/kernel/cmdline (keeping %s backups): %w", w.Store, err)
		}
	}
	_ = w.Runner.Run("systemctl", "disable", "omarchy-boot-confirm.service")

	fstabPath := w.rootPath("etc/fstab")
	fstabPerm := filePermOrDefault(fstabPath, 0o644)
	raw, err := os.ReadFile(fstabPath)
	if err != nil {
		if !errors.Is(err, os.ErrNotExist) {
			return fmt.Errorf("could not read %s (keeping @omarchy-boot): %w", fstabPath, err)
		}
	} else {
		var buf bytes.Buffer
		for line := range strings.Lines(string(raw)) {
			trimmed := strings.TrimRight(line, "\r\n")
			if trimmed == "# Omarchy boot images (omarchy-boot-switch)" {
				continue
			}
			fields := strings.Fields(trimmed)
			if len(fields) >= 2 && fields[1] == "/var/lib/omarchy/boot" {
				continue
			}
			buf.WriteString(line)
		}
		if _, err := WriteFileAtomicIfChanged(fstabPath, buf.Bytes(), fstabPerm); err != nil {
			return fmt.Errorf("could not update %s (keeping @omarchy-boot): %w", fstabPath, err)
		}
	}
	if res := w.Runner.Run("systemctl", "daemon-reload"); res.Err != nil || res.ExitCode != 0 {
		return fmt.Errorf("systemctl daemon-reload failed (keeping @omarchy-boot): %v", res.Err)
	}
	if w.Runner.Run("mountpoint", "-q", w.Store).ExitCode == 0 {
		if res := w.Runner.Run("umount", w.Store); res.Err != nil || res.ExitCode != 0 {
			return fmt.Errorf("could not unmount %s (keeping @omarchy-boot): %v", w.Store, res.Err)
		}
	}

	ownedTop, err := ensureTopMount(w.Runner, w.Top, w.rootDevice())
	if err != nil {
		return err
	}
	if ownedTop {
		defer func() { _ = w.Runner.Run("umount", w.Top) }()
	}

	if IsDir(filepath.Join(w.Top, "@omarchy-boot")) {
		if res := w.Runner.Run("btrfs", "-q", "subvolume", "delete", filepath.Join(w.Top, "@omarchy-boot")); res.Err != nil {
			return res.Err
		}
	}
	w.say("Omarchy boots with Limine again.")
	return nil
}

func (w *Switcher) Status() {
	backend := strings.TrimSpace(w.Runner.Run("omarchy-boot-backend").Stdout)
	fmt.Fprintf(w.Stdout, "Boot loader: %s\n", backend)
	if !IsRegularFile(filepath.Join(w.Store, "state")) {
		return
	}
	p, err := w.phase()
	if err != nil {
		fmt.Fprintf(w.Stderr, "Could not read switch state: %v\n", err)
		return
	}
	fmt.Fprintf(w.Stdout, "Switch: %s\n", p)
	if step, err := w.stateGet("final_step"); err == nil && step != "" && p != "active" {
		fmt.Fprintf(w.Stdout, "Finishing step: %s\n", step)
	}
}

func (w *Switcher) runPreflight() bool {
	problems, notes := w.Preflight(false, false)
	for _, n := range notes {
		w.say("  • %s", n)
	}
	if len(problems) > 0 {
		w.say("\x1b[33mThis machine can't move to systemd-boot yet:\x1b[0m")
		for _, p := range problems {
			w.say("  • %s", p)
		}
		return false
	}
	return true
}

func (w *Switcher) queueReport() error {
	var res CmdResult
	if sudoUser := os.Getenv("SUDO_USER"); sudoUser != "" {
		res = w.Runner.Run("runuser", "-u", sudoUser, "--", "omarchy-provision-next-boot", "add", "omarchy-setup-security-secure-boot-resume")
	} else {
		res = w.Runner.Run("omarchy-provision-next-boot", "add", "omarchy-setup-security-secure-boot-resume")
	}
	if res.Err != nil || res.ExitCode != 0 {
		msg := strings.TrimSpace(res.Stderr)
		if msg == "" {
			msg = strings.TrimSpace(res.Stdout)
		}
		if msg == "" {
			return errors.New("could not queue post-reboot Secure Boot report")
		}
		return fmt.Errorf("could not queue post-reboot Secure Boot report: %s", msg)
	}
	return nil
}

// Dispatch runs the omarchy-boot-switch CLI subcommand and returns the exit code.
func (w *Switcher) Dispatch(args []string) int {
	cmd := ""
	if len(args) > 0 {
		cmd = args[0]
	}

	switch cmd {
	case "confirm", "revert", "install", "--apply":
		if w.PartitionsError != "" {
			_ = w.die("%s", w.PartitionsError)
			return 1
		}
	}

	switch cmd {
	case "--available":
		if len(w.MachineFits()) == 0 {
			return 0
		}
		return 1
	case "--check":
		if w.Runner.Geteuid() != 0 {
			return w.asRoot(w.selfWith("--check")...)
		}
		if w.runPreflight() {
			w.say("This machine can move to systemd-boot.")
			return 0
		}
		return 1
	case "--apply":
		if w.Runner.Geteuid() != 0 {
			_ = w.die("--apply runs as root")
			return 1
		}
		if err := w.withSwitchLock(func() error {
			phase, err := w.phase()
			if err != nil {
				return err
			}
			switch phase {
			case "promoted":
				if w.cachedPackage() == "" {
					return w.stagePackage()
				}
				return nil
			case "staged", "trial", "trial-failed", "":
				if !w.runPreflight() {
					return errors.New("")
				}
				return w.stage()
			default:
				return w.die("Nothing to stage: the switch is %s.", phase)
			}
		}); err != nil {
			if err.Error() != "" {
				_ = w.die("%s", err)
			}
			return 1
		}
		return 0
	case "confirm":
		if w.Runner.Geteuid() != 0 {
			_ = w.die("confirm runs as root")
			return 1
		}
		if err := w.withSwitchLock(w.Confirm); err != nil {
			if err.Error() != "" {
				fmt.Fprintln(w.Stderr, err)
			}
			return 1
		}
		return 0
	case "revert":
		if w.Runner.Geteuid() != 0 {
			return w.asRoot(w.selfWith("revert")...)
		}
		if err := w.withSwitchLock(w.Revert); err != nil {
			if err.Error() != "" {
				_ = w.die("%s", err)
			}
			return 1
		}
		return 0
	case "install":
		if w.Runner.Geteuid() != 0 {
			_ = w.die("install runs as root")
			return 1
		}
		if err := w.withSwitchLock(func() error { return w.InstallFresh(args[1:]) }); err != nil {
			if err.Error() != "" {
				_ = w.die("%s", err)
			}
			return 1
		}
		return 0
	case "status":
		w.Status()
		return 0
	case "", "--yes":
		phase, err := w.phase()
		if err != nil {
			_ = w.die("%s", err)
			return 1
		}
		if phase == "promoted" {
			if rc := w.asRoot(w.selfWith("--apply")...); rc != 0 {
				return rc
			}
			if err := w.queueReport(); err != nil {
				_ = w.die("%s", err)
				return 1
			}
			w.say("systemd-boot finishes taking over at the next boot.")
			return 0
		}
		if strings.TrimSpace(w.Runner.Run("omarchy-boot-backend").Stdout) == "systemd-boot" {
			w.say("This machine already boots systemd-boot.")
			return 0
		}
		if cmd != "--yes" {
			fmt.Fprint(w.Stdout, `Omarchy moves to systemd-boot, the boot loader a Secure Boot machine needs.
Snapshots work as before: pick one from the boot menu (hold Space while the
machine starts) or from System > Snapshots, and restore it from there.

The switch is careful about it: systemd-boot starts once on trial while Limine
stays the fallback, and Limine is only removed after a second boot proves the
firmware starts systemd-boot on its own. Snapshots taken before the switch can
no longer be booted, so they are deleted once it finishes.

`)
			if rc := w.asRoot(w.selfWith("--check")...); rc != 0 {
				return rc
			}
			if w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "gum", "confirm", "Switch to systemd-boot?") != 0 {
				return 0
			}
		}
		if rc := w.asRoot(w.selfWith("--apply")...); rc != 0 {
			return rc
		}
		w.say("\nsystemd-boot is ready for its trial boot. Reboot to start it; if it doesn't come up, a reset brings back Limine.")
		if err := w.queueReport(); err != nil {
			_ = w.die("%s", err)
			return 1
		}
		if cmd != "--yes" && w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "gum", "confirm", "Reboot now?") == 0 {
			_ = w.Runner.RunAttached(w.Stdin, w.Stdout, w.Stderr, "omarchy-system", "reboot")
		}
		return 0
	default:
		fmt.Fprintln(w.Stderr, "Usage: omarchy-boot-switch [--available] [--check] [--yes] | status | revert | install [--no-efi-register] [--no-fallback] [--prefer PKGBASE] [--initramfs PKGBASE=FILE]")
		return 2
	}
}
