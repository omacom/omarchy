package boot

import (
	"bytes"
	"cmp"
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"
)

// KernelInfo identifies an installed kernel package and its version directory.
type KernelInfo struct {
	Pkgbase string
	Kver    string
}

// Syncer holds configuration and I/O dependencies for omarchy-boot-sync.
type Syncer struct {
	Store              string
	ESP                string
	Boot               string
	Top                string
	LockPath           string
	LockWait           time.Duration
	UKIConfig          string
	HWIDs              string
	MaxSnapshots       int
	MachineIDFile      string
	CAPEM              string
	CASHA256           string
	EFIArch            string
	SecureBootSwitches []string
	LoaderName         string
	FallbackName       string
	SignedLoader       string
	LiveRootOverride   string
	CmdlineRoot        string
	CmdlineDefaults    string
	EFIVarsDir         string
	SleepConfDir       string
	CommitRoot         string
	TestMode           bool
	MountRoot          string
	MountDev           func(string) (uint64, error)
	DeferDefault       bool
	ModeOverride       string

	caVerified bool
	mountedTop bool
	Runner     Runner
	Stdout     io.Writer
	Stderr     io.Writer
}

// NewSyncerFromEnv constructs a Syncer configured from the process environment.
// It resolves ESP and BOOT partitions unless subcmd is cmdline or preferred.
func NewSyncerFromEnv(r Runner, subcmd string) (*Syncer, error) {
	if r == nil {
		r = OSRunner{}
	}
	esp, bootPart, errMsg, rawStderr := resolvePartitions(r)
	if errMsg != "" {
		if rawStderr != "" {
			fmt.Fprint(os.Stderr, rawStderr)
		}
		if subcmd != "cmdline" && subcmd != "preferred" {
			return nil, errors.New("")
		}
	}

	omarchyPath := envOr("OMARCHY_PATH", "/usr/share/omarchy")
	efiArch := "x64"
	if IsAarch64(r) {
		efiArch = "aa64"
	}
	loaderName := "systemd-boot" + efiArch + ".efi"
	fallbackName := "BOOT" + strings.ToUpper(efiArch) + ".EFI"

	maxSnaps := 6
	if v := os.Getenv("OMARCHY_BOOT_MAX_SNAPSHOTS"); v != "" {
		if n, err := strconv.Atoi(v); err == nil {
			maxSnaps = n
		}
	}
	lockWait := 300 * time.Second
	if v := os.Getenv("OMARCHY_BOOT_LOCK_WAIT"); v != "" {
		if n, err := strconv.Atoi(v); err == nil {
			lockWait = time.Duration(n) * time.Second
		}
	}

	return &Syncer{
		Store:              envOr("OMARCHY_BOOT_STORE", "/var/lib/omarchy/boot"),
		ESP:                esp,
		Boot:               bootPart,
		Top:                envOr("OMARCHY_BOOT_TOP", "/run/omarchy-boot/top"),
		LockPath:           envOr("OMARCHY_BOOT_LOCK", "/run/omarchy-boot.lock"),
		LockWait:           lockWait,
		UKIConfig:          envOr("OMARCHY_BOOT_UKI_CONFIG", "/etc/kernel/uki.conf"),
		HWIDs:              envOr("OMARCHY_BOOT_HWIDS", "/usr/lib/systemd/boot/hwids"),
		MaxSnapshots:       maxSnaps,
		MachineIDFile:      envOr("OMARCHY_BOOT_MACHINE_ID", "/etc/machine-id"),
		CAPEM:              envOr("OMARCHY_BOOT_CA_PEM", filepath.Join(omarchyPath, "default/boot/omarchy-secure-boot-ca.pem")),
		CASHA256:           envOr("OMARCHY_BOOT_CA_SHA256", DefaultCASHA256),
		EFIArch:            efiArch,
		SecureBootSwitches: SecureBootSwitches(efiArch),
		LoaderName:         loaderName,
		FallbackName:       fallbackName,
		SignedLoader:       envOr("OMARCHY_BOOT_SIGNED_LOADER", filepath.Join("/usr/lib/systemd/boot/efi", loaderName+".signed")),
		LiveRootOverride:   os.Getenv("OMARCHY_BOOT_LIVE_ROOT"),
		CmdlineRoot:        envOr("OMARCHY_BOOT_CMDLINE_ROOT", "/"),
		CmdlineDefaults:    envOr("OMARCHY_BOOT_CMDLINE_DEFAULTS", filepath.Join(omarchyPath, "default/boot/cmdline-defaults.conf")),
		EFIVarsDir:         envOr("OMARCHY_BOOT_EFIVARS", "/sys/firmware/efi/efivars"),
		SleepConfDir:       "/etc/systemd/sleep.conf.d",
		CommitRoot:         "/",
		TestMode:           os.Getenv("OMARCHY_BOOT_TEST") == "1",
		DeferDefault:       os.Getenv("OMARCHY_BOOT_DEFER_DEFAULT") == "1",
		Runner:             r,
		Stdout:             os.Stdout,
		Stderr:             os.Stderr,
	}, nil
}

// RunSync is the CLI entrypoint for omarchy-boot-sync.
func RunSync(args []string) int {
	subcmd := ""
	if len(args) > 0 {
		subcmd = args[0]
	}
	s, err := NewSyncerFromEnv(OSRunner{}, subcmd)
	if err != nil {
		if err.Error() != "" {
			fmt.Fprintf(os.Stderr, "omarchy-boot-sync: %s\n", err)
		}
		return 1
	}
	if err := s.Dispatch(args); err != nil {
		if err.Error() != "" {
			fmt.Fprintf(s.Stderr, "omarchy-boot-sync: %s\n", err)
		}
		return 1
	}
	return 0
}

// Dispatch executes the given omarchy-boot-sync subcommand and arguments.
func (s *Syncer) Dispatch(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: omarchy-boot-sync sync | import PKGBASE KVER VMLINUZ INITRAMFS [SIGNED_VMLINUZ] | pin NUMBER | windows | verify | status | restore-stage SNAPSHOT|backup | restore-cancel | restore-commit")
	}
	withLock := func(fn func() error) error {
		lock, err := AcquireLock(s.LockPath, s.LockWait)
		if err != nil {
			return err
		}
		defer lock.Close()
		return fn()
	}

	switch args[0] {
	case "sync":
		return withLock(s.CmdSync)
	case "import":
		return withLock(func() error {
			if err := s.CheckStore(); err != nil {
				return err
			}
			return s.CmdImport(args[1:])
		})
	case "pin":
		return withLock(func() error {
			if err := s.CheckStore(); err != nil {
				return err
			}
			if err := s.MountTop(); err != nil {
				return err
			}
			return s.CmdPin(args[1:])
		})
	case "cmdline":
		cmdline, err := AssembleCmdline(s.CmdlineRoot, s.CmdlineDefaults)
		if err != nil {
			return err
		}
		fmt.Fprintln(s.Stdout, cmdline)
		return nil
	case "prefer":
		return withLock(func() error {
			if err := s.CheckStore(); err != nil {
				return err
			}
			return s.CmdPrefer(args[1:])
		})
	case "windows":
		return withLock(s.CmdWindows)
	case "preferred":
		root := "/"
		if s.TestMode {
			root = s.LiveRoot()
		}
		p, err := s.PreferredKernel(root)
		if err != nil {
			return err
		}
		if p != "" {
			fmt.Fprintln(s.Stdout, p)
		}
		return nil
	case "secure-check":
		return withLock(s.CmdSecureCheck)
	case "secure-enable":
		return withLock(s.CmdSecureEnable)
	case "secure-disable":
		return withLock(s.CmdSecureDisable)
	case "verify":
		return s.CmdVerify()
	case "status":
		return s.CmdStatus()
	case "restore-stage":
		return withLock(func() error { return s.CmdRestoreStage(args[1:]) })
	case "restore-cancel":
		return withLock(s.CmdRestoreCancel)
	case "restore-commit":
		return withLock(s.CmdRestoreCommit)
	default:
		return errors.New("usage: omarchy-boot-sync sync | import PKGBASE KVER VMLINUZ INITRAMFS [SIGNED_VMLINUZ] | pin NUMBER | windows | verify | status | restore-stage SNAPSHOT|backup | restore-cancel | restore-commit")
	}
}

func (s *Syncer) log(format string, args ...any) {
	fmt.Fprintf(s.Stdout, "omarchy-boot-sync: "+format+"\n", args...)
}

func (s *Syncer) warn(format string, args ...any) {
	w := s.Stderr
	if w == nil {
		w = os.Stderr
	}
	fmt.Fprintf(w, "omarchy-boot-sync: warning: "+format+"\n", args...)
}

func (s *Syncer) stateGet(key string) (string, error) {
	return KVGet(filepath.Join(s.Store, "state"), key)
}

func (s *Syncer) stateSet(key, value string) error {
	return KVSet(filepath.Join(s.Store, "state"), key, value)
}

func (s *Syncer) effectiveSecureBoot() (string, error) {
	_ = SecureBootCapabilityMarker
	if s.ModeOverride != "" {
		return s.ModeOverride, nil
	}
	return s.stateGet("secure_boot")
}

func (s *Syncer) namespace() (string, error) {
	raw, err := os.ReadFile(s.MachineIDFile)
	if err != nil {
		return "", err
	}
	id := strings.TrimSpace(string(raw))
	if len(id) > 8 {
		id = id[:8]
	}
	return id, nil
}

// LiveRoot returns the root whose kernels and snapshots are published.
func (s *Syncer) LiveRoot() string {
	if s.LiveRootOverride != "" {
		return s.LiveRootOverride
	}
	return filepath.Join(s.Top, "@")
}

func (s *Syncer) snapshotsDir() string {
	return filepath.Join(s.LiveRoot(), ".snapshots")
}

func (s *Syncer) imageDir(image string) string {
	return filepath.Join(s.Store, "images", image)
}

func (s *Syncer) imageGet(image, key string) (string, error) {
	return KVGet(filepath.Join(s.imageDir(image), "manifest"), key)
}

func (s *Syncer) imageSignedVmlinuz(image string) string {
	dir := s.imageDir(image)
	signed := filepath.Join(dir, "vmlinuz.efi.signed")
	if s.EFIArch == "aa64" && FileNonEmpty(signed) {
		return signed
	}
	return filepath.Join(dir, "vmlinuz")
}

func (s *Syncer) checkValidManifest(image string) (bool, error) {
	if image == "" || image == "." || image == ".." {
		return false, nil
	}
	dir := s.imageDir(image)
	info, err := os.Stat(dir)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return false, nil
		}
		return false, err
	}
	if !info.IsDir() {
		return false, nil
	}
	f, err := os.Open(filepath.Join(dir, "manifest"))
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return false, nil
		}
		return false, err
	}
	st, err := f.Stat()
	_ = f.Close()
	if err != nil {
		return false, err
	}
	return st.Mode().IsRegular(), nil
}

func isMissingOrInvalidPathErr(err error) bool {
	return errors.Is(err, os.ErrNotExist) || errors.Is(err, syscall.ENOTDIR) || errors.Is(err, syscall.ELOOP)
}

// Resolve each link before processing the next .., with absolute targets rooted in the snapshot.
// On a missing component, return the snapshot's absolute target for the mounted fallback.
func resolveInRoot(root, name string) (string, os.FileInfo, error) {
	dir := "/"
	links := 0
	for name != "" {
		var part string
		part, name, _ = strings.Cut(name, "/")
		if part == "" || part == "." || part == ".." {
			dir = filepath.Join(dir, part)
			continue
		}
		path := filepath.Join(root, dir, part)
		info, err := os.Lstat(path)
		if errors.Is(err, os.ErrNotExist) {
			target := filepath.Join(dir, part)
			if name != "" {
				target += "/" + name
			}
			return target, nil, err
		}
		if err != nil {
			return "", nil, err
		}
		if info.Mode()&os.ModeSymlink == 0 {
			if name == "" {
				return path, info, nil
			}
			if !info.IsDir() {
				return "", nil, syscall.ENOTDIR
			}
			dir = filepath.Join(dir, part)
			continue
		}
		links++
		if links > 40 {
			return "", nil, syscall.ELOOP
		}
		target, err := os.Readlink(path)
		if err != nil {
			return "", nil, err
		}
		if filepath.IsAbs(target) {
			dir = "/"
		}
		if name != "" {
			target += "/" + name
		}
		name = target
	}
	path := filepath.Join(root, dir)
	info, err := os.Lstat(path)
	return path, info, err
}

// inspectCurrentLink validates Store/current/<pkgbase>, distinguishing definitely
// broken/dangling links (broken=true, err=nil) from transient read/permission errors
// (err!=nil) so sync never deletes a valid boot image on a read error.
func (s *Syncer) inspectCurrentLink(pkgbase string) (img string, broken bool, err error) {
	if pkgbase == "" {
		return "", true, nil
	}
	link := filepath.Join(s.Store, "current", pkgbase)
	target, err := os.Readlink(link)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return "", true, nil
		}
		return "", false, err
	}
	img = filepath.Base(target)
	if img == "" || img == "." || img == ".." {
		return "", true, nil
	}
	linkSt, err := os.Stat(link)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return "", true, nil
		}
		return "", false, err
	}
	if !linkSt.IsDir() {
		return "", true, nil
	}
	dir := s.imageDir(img)
	dirSt, err := os.Stat(dir)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return "", true, nil
		}
		return "", false, err
	}
	if !dirSt.IsDir() || !os.SameFile(linkSt, dirSt) {
		return "", true, nil
	}
	manifestPath := filepath.Join(dir, "manifest")
	mSt, err := os.Stat(manifestPath)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return "", true, nil
		}
		return "", false, err
	}
	if !mSt.Mode().IsRegular() {
		return "", true, nil
	}
	f, err := os.Open(manifestPath)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return "", true, nil
		}
		return "", false, err
	}
	_ = f.Close()
	return img, false, nil
}

func (s *Syncer) currentImage(pkgbase string) string {
	img, _, _ := s.inspectCurrentLink(pkgbase)
	return img
}

func (s *Syncer) previousImage(pkgbase string) string {
	link := filepath.Join(s.Store, "previous", pkgbase)
	if target, err := os.Readlink(link); err == nil {
		return filepath.Base(target)
	}
	return ""
}

// --- Mounts -------------------------------------------------------------------

func (s *Syncer) CheckStore() error {
	if s.TestMode {
		return nil
	}
	res := s.Runner.Run("findmnt", "-n", "-o", "FSTYPE,FSROOT", "--mountpoint", s.Store)
	if res.Err != nil {
		return fmt.Errorf("the boot store is not mounted at %s", s.Store)
	}
	fields := strings.Fields(res.Stdout)
	if len(fields) < 2 {
		return fmt.Errorf("the boot store is not mounted at %s", s.Store)
	}
	fstype, fsroot := fields[0], fields[1]
	if fstype != "btrfs" || (fsroot != "/@omarchy-boot" && fsroot != "/@omarchy-boot-next") {
		return fmt.Errorf("%s is %s %s, not the @omarchy-boot subvolume", s.Store, fstype, fsroot)
	}
	return nil
}

func (s *Syncer) CheckESP() error {
	if s.TestMode {
		return nil
	}
	espType := strings.TrimSpace(s.Runner.Run("stat", "-f", "-c", "%T", s.ESP).Stdout)
	if espType != "msdos" {
		return fmt.Errorf("the EFI system partition is not mounted at %s", s.ESP)
	}
	bootType := strings.TrimSpace(s.Runner.Run("stat", "-f", "-c", "%T", s.Boot).Stdout)
	if bootType != "msdos" {
		return fmt.Errorf("the boot partition is not mounted at %s", s.Boot)
	}
	if s.Boot != s.ESP {
		bootDev := strings.TrimSpace(s.Runner.Run("stat", "-c", "%d", s.Boot).Stdout)
		espDev := strings.TrimSpace(s.Runner.Run("stat", "-c", "%d", s.ESP).Stdout)
		if bootDev == espDev {
			return fmt.Errorf("%s is the same filesystem as the ESP at %s, not an XBOOTLDR partition beside it", s.Boot, s.ESP)
		}
	}
	if s.Boot != s.ESP || s.ESP == "/efi" || s.ESP == "/boot" {
		if s.Runner.Run("omarchy-boot-partitions", "--expect", s.ESP, s.Boot).ExitCode != 0 {
			return fmt.Errorf("the boot partitions aren't the ones named (%s, %s)", s.ESP, s.Boot)
		}
	}
	return nil
}

func (s *Syncer) MountTop() error {
	if s.TestMode {
		return nil
	}
	res := s.Runner.Run("findmnt", "-n", "-o", "SOURCE", "--mountpoint", s.Store)
	if res.Err != nil || res.ExitCode != 0 {
		return fmt.Errorf("could not resolve btrfs device for %s", s.Store)
	}
	device, _, _ := strings.Cut(strings.TrimSpace(res.Stdout), "[")
	owned, err := ensureTopMount(s.Runner, s.Top, device)
	if err != nil {
		return err
	}
	if owned {
		s.mountedTop = true
	}
	return nil
}

// --- Kernels & Images ---------------------------------------------------------

func (s *Syncer) isModulesDirOwned(root, dir string) bool {
	trimmed := strings.TrimRight(root, "/")
	pacArgs := []string{"--root", root}
	if trimmed != "" {
		pacArgs = append(pacArgs, "--dbpath", trimmed+"/var/lib/pacman")
	}
	pacArgs = append(pacArgs, "-Qo", "--", filepath.Join(dir, "modules.builtin"))
	return s.Runner.Run("pacman", pacArgs...).ExitCode == 0
}

// RootKernels lists installed kernels in root. Those whose modules.builtin is owned
// by a pacman package in root's db win; if none are owned, all are kept.
// incomplete is true if any kernel directory had an empty pkgbase file.
func (s *Syncer) RootKernels(root string) ([]KernelInfo, bool, error) {
	modulesDir := filepath.Join(root, "usr/lib/modules")
	entries, err := os.ReadDir(modulesDir)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil, false, nil
		}
		return nil, false, err
	}

	var all, owned []KernelInfo
	emptyAll, emptyOwned := 0, 0
	for _, entry := range entries {
		if strings.HasPrefix(entry.Name(), ".") {
			continue
		}
		dir := filepath.Join(modulesDir, entry.Name())
		pkgbaseFile := filepath.Join(dir, "pkgbase")
		st, err := os.Stat(pkgbaseFile)
		if err != nil {
			if errors.Is(err, os.ErrNotExist) || errors.Is(err, syscall.ENOTDIR) {
				continue
			}
			return nil, false, err
		}
		if !st.Mode().IsRegular() {
			continue
		}
		isOwned := s.isModulesDirOwned(root, dir)

		raw, err := os.ReadFile(pkgbaseFile)
		if err != nil {
			return nil, false, err
		}
		pkgbase := strings.TrimSpace(string(raw))
		if pkgbase == "" {
			emptyAll++
			if isOwned {
				s.warn("skipping empty pkgbase in %s", pkgbaseFile)
				emptyOwned++
			}
			continue
		}
		kver := entry.Name()
		info := KernelInfo{Pkgbase: pkgbase, Kver: kver}
		all = append(all, info)
		if isOwned {
			owned = append(owned, info)
		}
	}
	chosen := owned
	emptyPkgbase := emptyOwned
	if len(chosen) == 0 {
		chosen = all
		if emptyOwned == 0 {
			emptyPkgbase = emptyAll
			if emptyPkgbase > 0 {
				s.warn("skipping %d empty pkgbase file(s) in %s", emptyPkgbase, modulesDir)
			}
		}
	}
	if len(chosen) == 0 && emptyPkgbase > 0 {
		return nil, true, fmt.Errorf("no valid kernels found in %s (skipped %d empty pkgbase file(s))", modulesDir, emptyPkgbase)
	}
	slices.SortFunc(chosen, func(a, b KernelInfo) int {
		if a.Pkgbase != b.Pkgbase {
			return strings.Compare(a.Pkgbase, b.Pkgbase)
		}
		return strings.Compare(a.Kver, b.Kver)
	})
	return slices.Compact(chosen), emptyPkgbase > 0, nil
}

func (s *Syncer) PreferredKernel(root string) (string, error) {
	preferred, err := s.stateGet("preferred")
	if err != nil {
		return "", err
	}
	if preferred != "" && s.currentImage(preferred) != "" {
		return preferred, nil
	}
	currentDirExists := IsDir(filepath.Join(s.Store, "current"))
	kernels, incomplete, err := s.effectiveKernels(root)
	if err != nil {
		return "", err
	}
	var candidates []string
	for _, k := range kernels {
		if s.currentImage(k.Pkgbase) != "" || !currentDirExists {
			candidates = append(candidates, k.Pkgbase)
		}
	}
	if incomplete && currentDirExists {
		if entries, err := os.ReadDir(filepath.Join(s.Store, "current")); err == nil {
			for _, e := range entries {
				if s.currentImage(e.Name()) != "" && !slices.Contains(candidates, e.Name()) {
					candidates = append(candidates, e.Name())
				}
			}
		}
	}
	for _, k := range candidates {
		if k == "linux-omarchy" {
			return k, nil
		}
	}
	if len(candidates) > 0 {
		return candidates[0], nil
	}
	return "", nil
}

// A stale pin can be cleared. A read failure must leave the restored image alone.
func (s *Syncer) restoredPin(root, pin string) (KernelInfo, error) {
	pkgbase, kver, ok := strings.Cut(pin, " ")
	if !ok || pkgbase == "" || kver == "" {
		return KernelInfo{}, nil
	}
	img, broken, err := s.inspectCurrentLink(pkgbase)
	if err != nil || broken {
		return KernelInfo{}, err
	}
	imgKver, err := s.imageGet(img, "KVER")
	if err != nil || imgKver != kver {
		return KernelInfo{}, err
	}
	modDir := filepath.Join(root, "usr/lib/modules", kver)
	info, err := os.Stat(modDir)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return KernelInfo{}, nil
		}
		return KernelInfo{}, err
	}
	if !info.IsDir() {
		return KernelInfo{}, nil
	}
	if raw, err := os.ReadFile(filepath.Join(modDir, "pkgbase")); err == nil {
		if seen := strings.TrimSpace(string(raw)); seen != "" && seen != pkgbase {
			return KernelInfo{}, nil
		}
	} else if !errors.Is(err, os.ErrNotExist) {
		return KernelInfo{}, err
	}
	return KernelInfo{Pkgbase: pkgbase, Kver: kver}, nil
}

// effectiveKernels returns RootKernels(root) plus any active restored_kernel pin
// committed by CmdRestoreCommit whose image and exact modules tree are present.
func (s *Syncer) effectiveKernels(root string) ([]KernelInfo, bool, error) {
	kernels, incomplete, err := s.RootKernels(root)
	if err != nil {
		return nil, incomplete, err
	}
	pin, err := s.stateGet("restored_kernel")
	if err != nil {
		return nil, incomplete, err
	}
	restored, err := s.restoredPin(root, pin)
	if err != nil {
		return nil, incomplete, err
	}
	if restored.Pkgbase != "" && !slices.ContainsFunc(kernels, func(k KernelInfo) bool { return k.Pkgbase == restored.Pkgbase }) {
		kernels = append(kernels, restored)
	}
	return kernels, incomplete, nil
}

func (s *Syncer) pruneCurrent(root string) error {
	entries, err := os.ReadDir(filepath.Join(s.Store, "current"))
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil
		}
		return err
	}
	var validLinks []string
	for _, e := range entries {
		link := filepath.Join(s.Store, "current", e.Name())
		if !IsSymlink(link) {
			continue
		}
		_, broken, err := s.inspectCurrentLink(e.Name())
		if err != nil {
			return fmt.Errorf("checking current/%s: %w", e.Name(), err)
		}
		if broken {
			_ = os.Remove(link)
			s.warn("removing broken current/%s link", e.Name())
			continue
		}
		validLinks = append(validLinks, e.Name())
	}
	kernels, incomplete, err := s.RootKernels(root)
	if err != nil {
		return err
	}
	if incomplete {
		s.warn("skipping current/ prune because %s has an empty pkgbase file", root)
		return nil
	}
	// Ownership of modules.builtin alone does not put a kernel with a
	// missing pkgbase in the inventory. Keep the pin until both agree.
	pin, err := s.stateGet("restored_kernel")
	if err != nil {
		return err
	}
	if pin != "" {
		restored, err := s.restoredPin(root, pin)
		if err != nil {
			return err
		}
		if restored.Pkgbase == "" || (slices.Contains(kernels, restored) && s.isModulesDirOwned(root, filepath.Join(root, "usr/lib/modules", restored.Kver))) {
			if err := s.stateSet("restored_kernel", ""); err != nil {
				return err
			}
		} else if !slices.ContainsFunc(kernels, func(k KernelInfo) bool { return k.Pkgbase == restored.Pkgbase }) {
			kernels = append(kernels, restored)
		}
	}
	if len(kernels) == 0 {
		return nil
	}
	installed := make(map[string]bool, len(kernels))
	for _, k := range kernels {
		installed[k.Pkgbase] = true
	}
	for _, name := range validLinks {
		if !installed[name] {
			_ = os.Remove(filepath.Join(s.Store, "current", name))
			s.log("%s is no longer installed; its live entry goes", name)
		}
	}
	return nil
}

// ComputeImageHash computes the exact 12-char SHA-256 image ID matching Bash's
// sha256sum pipeline on vmlinuz, initramfs, cmdline, and optional signed vmlinuz.
func ComputeImageHash(vmlinuz, initramfs, cmdline, signedVmlinuz string) (string, error) {
	vSum, err := SHA256File(vmlinuz)
	if err != nil {
		return "", err
	}
	iSum, err := SHA256File(initramfs)
	if err != nil {
		return "", err
	}
	h := sha256.New()
	fmt.Fprintf(h, "%s  -\n", vSum)
	fmt.Fprintf(h, "%s  -\n", iSum)
	h.Write([]byte(cmdline))
	if signedVmlinuz != "" {
		sSum, err := SHA256File(signedVmlinuz)
		if err != nil {
			return "", err
		}
		fmt.Fprintf(h, "%s  -\n", sSum)
	}
	return hex.EncodeToString(h.Sum(nil))[:12], nil
}

func (s *Syncer) copyReflink(src, dst string) error {
	res := s.Runner.Run("cp", "--reflink=auto", src, dst)
	if res.Err != nil {
		return fmt.Errorf("cp --reflink=auto %s %s: %w (%s)", src, dst, res.Err, strings.TrimSpace(res.Stderr))
	}
	return nil
}

// publishImage atomically creates and fsyncs an image directory under Store/images
// if it does not already exist.
func (s *Syncer) publishImage(image, vmlinuz, initramfs, signedVmlinuz string, manifest []byte) error {
	dir := s.imageDir(image)
	if IsDir(dir) {
		return nil
	}
	newDir := dir + ".new"
	if err := os.RemoveAll(newDir); err != nil {
		return err
	}
	if err := os.MkdirAll(newDir, 0o755); err != nil {
		return err
	}
	ok := false
	defer func() {
		if !ok {
			_ = os.RemoveAll(newDir)
		}
	}()
	if err := s.copyReflink(vmlinuz, filepath.Join(newDir, "vmlinuz")); err != nil {
		return err
	}
	if err := s.copyReflink(initramfs, filepath.Join(newDir, "initramfs.img")); err != nil {
		return err
	}
	if signedVmlinuz != "" {
		if err := s.copyReflink(signedVmlinuz, filepath.Join(newDir, "vmlinuz.efi.signed")); err != nil {
			return err
		}
	}
	if err := os.WriteFile(filepath.Join(newDir, "manifest"), manifest, 0o644); err != nil {
		return err
	}
	if err := syncTree(newDir); err != nil {
		return err
	}
	if err := os.Rename(newDir, dir); err != nil {
		return err
	}
	ok = true
	return syncPath(filepath.Dir(dir))
}

func (s *Syncer) CmdImport(args []string) error {
	if len(args) != 4 && len(args) != 5 {
		return errors.New("usage: import PKGBASE KVER VMLINUZ INITRAMFS [SIGNED_VMLINUZ]")
	}
	pkgbase, kver, vmlinuz, initramfs := args[0], args[1], args[2], args[3]
	signedVmlinuz := ""
	if len(args) == 5 {
		signedVmlinuz = args[4]
	}
	if !FileNonEmpty(vmlinuz) || !FileNonEmpty(initramfs) {
		return fmt.Errorf("import: missing kernel or initramfs for %s", pkgbase)
	}
	if signedVmlinuz != "" && !FileNonEmpty(signedVmlinuz) {
		return fmt.Errorf("import: missing signed kernel for %s (%s)", pkgbase, signedVmlinuz)
	}
	cmdline, err := AssembleCmdline(s.CmdlineRoot, s.CmdlineDefaults)
	if err != nil {
		return fmt.Errorf("import: reading kernel cmdline: %w", err)
	}
	if !strings.Contains(cmdline, "root=") {
		return errors.New("import: /etc/kernel/cmdline names no root=")
	}
	hash, err := ComputeImageHash(vmlinuz, initramfs, cmdline, signedVmlinuz)
	if err != nil {
		return err
	}
	image := pkgbase + "-" + hash
	manifest := fmt.Sprintf("PKGBASE=%s\nKVER=%s\nCMDLINE=%s\nCREATED=%s\n",
		pkgbase, kver, cmdline, s.Runner.Now().UTC().Format(time.RFC3339))
	if err := s.publishImage(image, vmlinuz, initramfs, signedVmlinuz, []byte(manifest)); err != nil {
		return err
	}
	if err := AtomicSymlink("../images/"+image, filepath.Join(s.Store, "current", pkgbase)); err != nil {
		return err
	}
	s.log("boot image for %s %s is %s", pkgbase, kver, image)
	return nil
}

// DeriveImage creates a new stored image sharing source's kernel and initramfs
// with a new command line (e.g., updated swapfile resume_offset on restore).
func (s *Syncer) DeriveImage(source, cmdline string) (string, error) {
	srcDir := s.imageDir(source)
	signedSrc := ""
	if p := filepath.Join(srcDir, "vmlinuz.efi.signed"); FileNonEmpty(p) {
		signedSrc = p
	}
	vmlinuz := filepath.Join(srcDir, "vmlinuz")
	initramfs := filepath.Join(srcDir, "initramfs.img")
	hash, err := ComputeImageHash(vmlinuz, initramfs, cmdline, signedSrc)
	if err != nil {
		return "", err
	}
	pkgbase, err := s.imageGet(source, "PKGBASE")
	if err != nil {
		return "", err
	}
	if pkgbase == "" {
		return "", fmt.Errorf("source image %s manifest has no PKGBASE", source)
	}
	rawManifest, err := os.ReadFile(filepath.Join(srcDir, "manifest"))
	if err != nil {
		return "", err
	}
	var mbuf bytes.Buffer
	for line := range strings.Lines(string(rawManifest)) {
		trimmed := strings.TrimSuffix(line, "\n")
		if !strings.HasPrefix(trimmed, "CMDLINE=") {
			mbuf.WriteString(trimmed)
			mbuf.WriteByte('\n')
		}
	}
	fmt.Fprintf(&mbuf, "CMDLINE=%s\n", cmdline)

	image := pkgbase + "-" + hash
	if err := s.publishImage(image, vmlinuz, initramfs, signedSrc, mbuf.Bytes()); err != nil {
		return "", err
	}
	return image, nil
}

// --- Snapshots ----------------------------------------------------------------

var digitsRe = regexp.MustCompile(`^[0-9]+$`)

func (s *Syncer) CmdPin(args []string) error {
	if len(args) != 1 || !digitsRe.MatchString(args[0]) {
		return errors.New("usage: pin NUMBER")
	}
	num := args[0]
	dir := filepath.Join(s.snapshotsDir(), num)
	if !IsDir(filepath.Join(dir, "snapshot")) {
		return fmt.Errorf("pin: snapshot %s does not exist", num)
	}

	var candidates []string
	pref, err := s.PreferredKernel(s.LiveRoot())
	if err != nil {
		return err
	}
	if pref != "" {
		candidates = append(candidates, pref)
	}
	if entries, err := os.ReadDir(filepath.Join(s.Store, "current")); err == nil {
		for _, e := range entries {
			candidates = append(candidates, e.Name())
		}
	}
	for _, pkgbase := range candidates {
		image := s.currentImage(pkgbase)
		if image == "" {
			continue
		}
		kver, err := s.imageGet(image, "KVER")
		if err != nil {
			return err
		}
		if kver != "" && IsDir(filepath.Join(dir, "snapshot/usr/lib/modules", kver)) {
			if err := WriteFileAtomic(filepath.Join(dir, "omarchy-boot-image"), []byte(image+"\n"), 0o644); err != nil {
				return err
			}
			s.log("pinned snapshot %s to %s", num, image)
			return nil
		}
	}
	return fmt.Errorf("pin: no stored boot image matches a kernel in snapshot %s", num)
}

func xmlInfoField(path, tag string) string {
	raw, err := os.ReadFile(path)
	if err != nil {
		return ""
	}
	openTag := "<" + tag + ">"
	closeTag := "</" + tag + ">"
	for line := range strings.Lines(string(raw)) {
		_, after, ok := strings.Cut(line, openTag)
		if !ok {
			continue
		}
		val, _, ok := strings.Cut(after, closeTag)
		if ok {
			return val
		}
	}
	return ""
}

func snapshotDetails(infoPath string) string {
	desc := xmlInfoField(infoPath, "description")
	if desc == "" {
		desc = "no description"
	}
	rawDate := xmlInfoField(infoPath, "date")
	formattedDate := rawDate
	if t, err := time.ParseInLocation("2006-01-02 15:04:05", rawDate, time.UTC); err == nil {
		formattedDate = t.Local().Format("Jan 2 15:04")
	}
	return desc + " · " + formattedDate
}

type bootableSnapshot struct {
	Num     int
	Image   string
	Cmdline string
}

func readSnapshotPin(path string) (string, error) {
	info, err := os.Stat(path)
	if err == nil && info.Mode().IsRegular() {
		var raw []byte
		raw, err = os.ReadFile(path)
		if err == nil {
			return strings.TrimSpace(string(raw)), nil
		}
	}
	if isMissingOrInvalidPathErr(err) {
		return "", nil
	}
	return "", err
}

func (s *Syncer) snapshotCmdline(num int) (img, snapCmd string, ok bool, err error) {
	dir := filepath.Join(s.snapshotsDir(), strconv.Itoa(num))
	pinPath := filepath.Join(dir, "omarchy-boot-image")
	snapPath := filepath.Join(dir, "snapshot")
	if info, statErr := os.Stat(snapPath); statErr != nil {
		if isMissingOrInvalidPathErr(statErr) {
			return "", "", false, nil
		}
		return "", "", false, statErr
	} else if !info.IsDir() {
		return "", "", false, nil
	}
	img, err = readSnapshotPin(pinPath)
	if err != nil {
		return "", "", false, err
	}
	if img == "" {
		return "", "", false, nil
	}
	imgDir := s.imageDir(img)
	if info, statErr := os.Stat(imgDir); statErr != nil {
		if isMissingOrInvalidPathErr(statErr) {
			return "", "", false, nil
		}
		return "", "", false, statErr
	} else if !info.IsDir() {
		return "", "", false, nil
	}
	hasVmlinuz, err := statFileNonEmpty(filepath.Join(imgDir, "vmlinuz"))
	if err != nil {
		return "", "", false, err
	}
	hasInitramfs, err := statFileNonEmpty(filepath.Join(imgDir, "initramfs.img"))
	if err != nil {
		return "", "", false, err
	}
	hasManifest, err := s.checkValidManifest(img)
	if err != nil {
		return "", "", false, err
	}
	if !hasVmlinuz || !hasInitramfs || !hasManifest {
		s.warn("skipping snapshot %d: image %s is missing vmlinuz, initramfs.img, or manifest", num, img)
		return "", "", false, nil
	}
	imgCmd, err := s.imageGet(img, "CMDLINE")
	if err != nil {
		return "", "", false, err
	}
	snapCmd, cmdErr := CmdlineWithSubvol(
		CmdlineWithout(imgCmd, "resume")+" noresume",
		fmt.Sprintf("@/.snapshots/%d/snapshot", num),
	)
	if cmdErr != nil {
		s.warn("skipping snapshot %d: %v", num, cmdErr)
		return "", "", false, nil
	}
	return img, snapCmd, true, nil
}

func (s *Syncer) bootableSnapshots() ([]bootableSnapshot, error) {
	snapsDir := s.snapshotsDir()
	dirEntries, err := os.ReadDir(snapsDir)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return nil, err
	}
	var candidates []int
	for _, e := range dirEntries {
		if !e.IsDir() || !digitsRe.MatchString(e.Name()) {
			continue
		}
		if n, err := strconv.Atoi(e.Name()); err == nil {
			candidates = append(candidates, n)
		}
	}
	slices.SortFunc(candidates, func(a, b int) int { return cmp.Compare(b, a) })

	var selected []bootableSnapshot
	if s.MaxSnapshots > 0 {
		for _, n := range candidates {
			img, snapCmd, ok, err := s.snapshotCmdline(n)
			if err != nil {
				return nil, err
			}
			if !ok {
				continue
			}
			selected = append(selected, bootableSnapshot{Num: n, Image: img, Cmdline: snapCmd})
			if len(selected) >= s.MaxSnapshots {
				break
			}
		}
	}

	// Keep an unfinished switch's recovery snapshot published past MAX_SNAPSHOTS.
	recStr, err := s.stateGet("recovery_snapshot")
	if err != nil {
		return nil, err
	}
	phase, err := s.stateGet("phase")
	if err != nil {
		return nil, err
	}
	if phase != "active" && digitsRe.MatchString(recStr) {
		if n, err := strconv.Atoi(recStr); err == nil {
			already := slices.ContainsFunc(selected, func(bs bootableSnapshot) bool { return bs.Num == n })
			if !already {
				img, snapCmd, ok, err := s.snapshotCmdline(n)
				if err != nil {
					return nil, err
				}
				if ok {
					selected = append(selected, bootableSnapshot{Num: n, Image: img, Cmdline: snapCmd})
				}
			}
		}
	}
	slices.SortFunc(selected, func(a, b bootableSnapshot) int { return cmp.Compare(b.Num, a.Num) })
	return selected, nil
}

// --- Sync ---------------------------------------------------------------------

func (s *Syncer) loaderDefault() string {
	raw, err := os.ReadFile(filepath.Join(s.ESP, "loader/loader.conf"))
	if err != nil {
		return ""
	}
	def := ""
	for line := range strings.Lines(string(raw)) {
		fields := strings.Fields(line)
		if len(fields) >= 2 && fields[0] == "default" {
			def = fields[1]
		}
	}
	return def
}

func (s *Syncer) loaderDefaultFile() string {
	file, _, _ := strings.Cut(s.loaderDefault(), "@")
	return file
}

func (s *Syncer) setLoaderDefault(entry string) error {
	if s.DeferDefault {
		return WriteFileAtomic(filepath.Join(s.Store, "pending-default"), []byte(entry+"\n"), 0o644)
	}
	return s.setLoaderDirective("default ", "default "+entry)
}

func (s *Syncer) writeEntries(entries []string) error {
	sorted := slices.Clone(entries)
	slices.Sort(sorted)
	var data []byte
	if len(sorted) > 0 {
		data = []byte(strings.Join(sorted, "\n") + "\n")
	}
	return WriteFileAtomic(filepath.Join(s.Store, "entries"), data, 0o644)
}

func (s *Syncer) entryID(pid string) string {
	raw, err := os.ReadFile(filepath.Join(s.Store, "entries"))
	if err != nil {
		return ""
	}
	for line := range strings.Lines(string(raw)) {
		fields := strings.Split(strings.TrimRight(line, "\r\n"), "\t")
		if len(fields) >= 2 && fields[0] == pid {
			return fields[1]
		}
	}
	return ""
}

// reconcileRestoreOneshot updates the restore journal's ONESHOT target and
// re-arms the maintenance boot entry if the entry ID changed across a sync.
func (s *Syncer) reconcileRestoreOneshot(journal, oneshot string, isRestoreOneshot func(string) bool) error {
	if id := s.entryID("omarchy-restored"); id != "" {
		cur, err := KVGet(journal, "ONESHOT")
		if err != nil {
			return err
		}
		if id != cur {
			if err := KVSet(journal, "ONESHOT", id); err != nil {
				return err
			}
		}
	}
	jState, err := KVGet(journal, "STATE")
	if err != nil {
		return err
	}
	if id := s.entryID("omarchy-restore"); jState == "pending" && id != "" &&
		isRestoreOneshot(oneshot) && oneshot != id {
		if s.Runner.Run("bootctl", "set-oneshot", id).ExitCode != 0 {
			fmt.Fprintf(s.Stderr, "omarchy-boot-sync: could not arm the restore's maintenance boot (%s)\n", id)
		}
	}
	return nil
}

func (s *Syncer) CmdSync() error {
	if err := s.CheckStore(); err != nil {
		return err
	}
	if err := s.CheckESP(); err != nil {
		return err
	}
	if err := s.MountTop(); err != nil {
		return err
	}
	for _, d := range []string{
		filepath.Join(s.Store, "tmp"),
		filepath.Join(s.Store, "published"),
		filepath.Join(s.Boot, "EFI/Linux"),
	} {
		if err := os.MkdirAll(d, 0o755); err != nil {
			return err
		}
	}
	if staleBuilds, err := filepath.Glob(filepath.Join(s.Store, "tmp/build.*")); err == nil {
		for _, p := range staleBuilds {
			_ = os.RemoveAll(p)
		}
	}
	_ = os.Remove(filepath.Join(s.Store, "splash.bmp"))

	ns, err := s.namespace()
	if err != nil {
		return err
	}
	if err := s.pruneCurrent(s.LiveRoot()); err != nil {
		return err
	}
	preferred, err := s.PreferredKernel(s.LiveRoot())
	if err != nil {
		return err
	}

	profiles := map[string][]Profile{}
	order := 999999
	liveKernels, incomplete, err := s.effectiveKernels(s.LiveRoot())
	if err != nil {
		return err
	}
	if incomplete {
		seen := make(map[string]bool, len(liveKernels))
		for _, k := range liveKernels {
			seen[k.Pkgbase] = true
		}
		if entries, err := os.ReadDir(filepath.Join(s.Store, "current")); err == nil {
			for _, e := range entries {
				if seen[e.Name()] || !IsSymlink(filepath.Join(s.Store, "current", e.Name())) {
					continue
				}
				img := s.currentImage(e.Name())
				if img == "" {
					continue
				}
				kver, err := s.imageGet(img, "KVER")
				if err != nil {
					continue
				}
				liveKernels = append(liveKernels, KernelInfo{Pkgbase: e.Name(), Kver: kver})
				seen[e.Name()] = true
			}
		}
	}
	publishedPkgbase := make(map[string]bool, len(liveKernels))
	for _, k := range liveKernels {
		if publishedPkgbase[k.Pkgbase] {
			continue
		}
		publishedPkgbase[k.Pkgbase] = true
		img := s.currentImage(k.Pkgbase)
		if img == "" {
			s.log("no boot image stored for %s %s; run omarchy-boot-rebuild", k.Pkgbase, k.Kver)
			continue
		}
		pretty := "Omarchy"
		thisOrder := order
		if k.Pkgbase == preferred {
			thisOrder = 1000000
		} else {
			pretty = fmt.Sprintf("Omarchy (%s)", k.Pkgbase)
		}
		imgCmd, err := s.imageGet(img, "CMDLINE")
		if err != nil {
			return err
		}
		profiles[img] = append(profiles[img], Profile{
			ID:      "omarchy",
			Pretty:  pretty,
			Order:   thisOrder,
			Cmdline: imgCmd,
		})
		order--
	}

	// Tiny Omarchy profile on the preferred kernel's current image.
	if img := s.currentImage(preferred); img != "" {
		imgCmd, err := s.imageGet(img, "CMDLINE")
		if err != nil {
			return err
		}
		tinyCmd := CmdlineWithout(imgCmd, "resume") + " noresume omarchy.tiny"
		profiles[img] = append(profiles[img], Profile{
			ID:      "omarchy-tiny",
			Pretty:  "Tiny Omarchy",
			Order:   500000,
			Cmdline: strings.TrimSpace(tinyCmd),
		})
	}

	// Pending restore entries.
	journal := filepath.Join(s.Store, "restore/journal")
	restoring := false
	if IsRegularFile(journal) {
		jState, err := KVGet(journal, "STATE")
		if err != nil {
			return err
		}
		if jState == "pending" || jState == "swapping" || jState == "swapped" {
			tx, err := KVGet(journal, "TX")
			if err != nil {
				return err
			}
			restored, err := KVGet(journal, "IMAGE")
			if err != nil {
				return err
			}
			liveImage := s.currentImage(preferred)
			if liveImage != "" && restored != "" && IsDir(s.imageDir(restored)) {
				liveCmd, err := s.imageGet(liveImage, "CMDLINE")
				if err != nil {
					return err
				}
				restoredCmd, err := s.imageGet(restored, "CMDLINE")
				if err != nil {
					return err
				}
				profiles[liveImage] = append(profiles[liveImage], Profile{
					ID:      "omarchy-restore",
					Pretty:  "Restoring a snapshot",
					Order:   0,
					Cmdline: liveCmd + " noresume omarchy.restore=" + tx,
				})
				profiles[restored] = append(profiles[restored], Profile{
					ID:      "omarchy-restored",
					Pretty:  "Omarchy (restored)",
					Order:   0,
					Cmdline: restoredCmd,
				})
				restoring = true
			}
		}
	}

	// Snapshots, newest first.
	snaps, err := s.bootableSnapshots()
	if err != nil {
		return err
	}
	for _, snap := range snaps {
		dir := filepath.Join(s.snapshotsDir(), strconv.Itoa(snap.Num))
		profiles[snap.Image] = append(profiles[snap.Image], Profile{
			ID:      fmt.Sprintf("snapshot-%d", snap.Num),
			Pretty:  fmt.Sprintf("Snapshot %d", snap.Num),
			Title:   snapshotDetails(filepath.Join(dir, "info.xml")),
			Order:   snap.Num,
			Cmdline: snap.Cmdline,
		})
	}

	// Backup root from a previous restore.
	backup, err := s.stateGet("backup")
	if err != nil {
		return err
	}
	backupImage, err := s.stateGet("backup_image")
	if err != nil {
		return err
	}
	if backup != "" && IsDir(filepath.Join(s.Top, backup)) && backupImage != "" && IsDir(s.imageDir(backupImage)) {
		bImgCmd, err := s.imageGet(backupImage, "CMDLINE")
		if err != nil {
			return err
		}
		bCmd, err := CmdlineWithSubvol(
			CmdlineWithout(bImgCmd, "resume")+" noresume",
			backup,
		)
		if err != nil {
			s.warn("skipping backup %s: %v", backup, err)
		} else {
			bDate, err := s.stateGet("backup_date")
			if err != nil {
				return err
			}
			profiles[backupImage] = append(profiles[backupImage], Profile{
				ID:      "backup",
				Pretty:  "Before restore",
				Title:   bDate,
				Order:   0,
				Cmdline: bCmd,
			})
		}
	}

	sbMode, err := s.effectiveSecureBoot()
	if err != nil {
		return err
	}
	if sbMode == "enabled" {
		return s.renderSecureBootEntries(ns, preferred, restoring, profiles)
	}

	oneshot := ReadEFIVarString(s.EFIVarsDir, "LoaderEntryOneShot")
	oneshotFile, _, _ := strings.Cut(oneshot, "@")
	curDefaultFile := s.loaderDefaultFile()
	live := s.currentImage(preferred)
	liveFile := ""
	if live != "" {
		liveFile = fmt.Sprintf("omarchy-%s-%s.efi", ns, live)
	}

	wanted := map[string]bool{}
	for img := range profiles {
		wanted[fmt.Sprintf("omarchy-%s-%s.efi", ns, img)] = true
	}
	if oneshotFile != "" {
		wanted[oneshotFile] = true
	}

	// Publish preferred live image first so loader.conf moves onto it before
	// secondary kernels reclaim space on tight ESPs.
	var images []string
	if live != "" && len(profiles[live]) > 0 {
		images = append(images, live)
	}
	otherImages := make([]string, 0, len(profiles))
	for img := range profiles {
		if img != live {
			otherImages = append(otherImages, img)
		}
	}
	slices.Sort(otherImages)
	images = append(images, otherImages...)

	ukiInputs, err := UKIInputs(s.UKIConfig, s.HWIDs, s.EFIArch)
	if err != nil {
		return err
	}
	signing, err := s.stateGet("signing")
	if err != nil {
		return err
	}
	var entries []string

	for _, img := range images {
		sorted := SortProfilesDesc(profiles[img])
		file := fmt.Sprintf("omarchy-%s-%s.efi", ns, img)
		manifestRaw, err := os.ReadFile(filepath.Join(s.imageDir(img), "manifest"))
		if err != nil {
			return err
		}
		key := UKICacheKey(signing, manifestRaw, sorted, ukiInputs)
		efiPath := filepath.Join(s.Boot, "EFI/Linux", file)
		keyPath := filepath.Join(s.Store, "published", file+".key")
		existingKey, _ := os.ReadFile(keyPath)
		if !FileNonEmpty(efiPath) || strings.TrimSpace(string(existingKey)) != key {
			if err := s.buildUKI(img, sorted, efiPath, ns, wanted, curDefaultFile); err != nil {
				return err
			}
			if err := WriteFileAtomic(keyPath, []byte(key+"\n"), 0o644); err != nil {
				return err
			}
			s.log("wrote %s", file)
		}
		if liveFile != "" && file == liveFile && !s.DeferDefault {
			if err := s.setLoaderDefault(liveFile); err != nil {
				return err
			}
			curDefaultFile = s.loaderDefaultFile()
		}

		for i, p := range sorted {
			if p.ID == "" {
				continue
			}
			id := file
			if i > 0 {
				id = file + "@" + p.ID
			}
			label := p.Pretty
			if p.Title != "" {
				label += " (" + p.Title + ")"
			}
			entries = append(entries, fmt.Sprintf("%s\t%s\t%s", p.ID, id, label))
		}
	}

	if err := s.writeEntries(entries); err != nil {
		return err
	}

	if restoring {
		if err := s.reconcileRestoreOneshot(journal, oneshot, func(v string) bool {
			return strings.HasSuffix(v, "@omarchy-restore")
		}); err != nil {
			return err
		}
	}

	if liveFile != "" {
		if err := s.setLoaderDefault(liveFile); err != nil {
			return err
		}
		curDefaultFile = s.loaderDefaultFile()
	}

	linuxDir := filepath.Join(s.Boot, "EFI/Linux")
	for _, pat := range []string{fmt.Sprintf("omarchy-%s-*.efi", ns), fmt.Sprintf("omarchy-%s-*.efi.new", ns)} {
		matches, _ := filepath.Glob(filepath.Join(linuxDir, pat))
		for _, f := range matches {
			base := filepath.Base(f)
			if !wanted[base] && base != curDefaultFile {
				if s.DeferDefault && !strings.HasSuffix(f, ".new") {
					continue
				}
				if err := os.Remove(f); err == nil {
					_ = os.Remove(filepath.Join(s.Store, "published", base+".key"))
					s.log("removed %s", base)
				}
			}
		}
	}

	if !s.DeferDefault {
		wantedConf, wantedImg := map[string]bool{}, map[string]bool{}
		if oneshot != "" {
			wantedConf[oneshot] = true
			if strings.HasPrefix(oneshot, fmt.Sprintf("omarchy-%s-", ns)) && strings.HasSuffix(oneshot, ".conf") {
				if keepDir := type1ConfImageDir(ns, filepath.Join(s.Boot, "loader/entries", oneshot)); keepDir != "" {
					wantedImg[keepDir] = true
				}
			}
		}
		s.cleanupType1Artifacts(ns, wantedConf, wantedImg,
			[]string{fmt.Sprintf("omarchy-%s-*.conf", ns), fmt.Sprintf("omarchy-%s-*.conf.new", ns)},
			false, true)
	}

	s.gcImages()
	return nil
}

func (s *Syncer) retentionSet() (map[string]bool, error) {
	keep := map[string]bool{}
	addLinks := func(dir string) error {
		entries, err := os.ReadDir(dir)
		if err != nil {
			if errors.Is(err, os.ErrNotExist) {
				return nil
			}
			return err
		}
		for _, e := range entries {
			if e.Type()&os.ModeSymlink == 0 {
				continue
			}
			target, err := os.Readlink(filepath.Join(dir, e.Name()))
			if err != nil {
				return err
			}
			keep[filepath.Base(target)] = true
		}
		return nil
	}
	if err := addLinks(filepath.Join(s.Store, "current")); err != nil {
		return nil, err
	}
	sb, err := s.stateGet("secure_boot")
	if err != nil {
		return nil, err
	}
	if sb == "enabled" {
		if err := addLinks(filepath.Join(s.Store, "previous")); err != nil {
			return nil, err
		}
	}
	snapsDir := s.snapshotsDir()
	snapEntries, err := os.ReadDir(snapsDir)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return nil, err
	}
	for _, e := range snapEntries {
		if !e.IsDir() {
			continue
		}
		pinPath := filepath.Join(snapsDir, e.Name(), "omarchy-boot-image")
		img, err := readSnapshotPin(pinPath)
		if err != nil {
			return nil, err
		}
		if img != "" {
			keep[img] = true
		}
	}
	b, err := s.stateGet("backup_image")
	if err != nil {
		return nil, err
	}
	if b != "" {
		keep[b] = true
	}
	journal := filepath.Join(s.Store, "restore/journal")
	for _, k := range []string{"IMAGE", "PREVIOUS_IMAGE"} {
		img, err := KVGet(journal, k)
		if err != nil {
			return nil, err
		}
		if img != "" {
			keep[img] = true
		}
	}
	return keep, nil
}

func (s *Syncer) gcImages() {
	keep, err := s.retentionSet()
	if err != nil {
		fmt.Fprintf(s.Stderr, "omarchy-boot-sync: skipping image GC: %v\n", err)
		return
	}
	imgDirs, err := os.ReadDir(filepath.Join(s.Store, "images"))
	if err != nil {
		return
	}
	for _, e := range imgDirs {
		if !e.IsDir() || keep[e.Name()] {
			continue
		}
		_ = os.RemoveAll(filepath.Join(s.Store, "images", e.Name()))
		s.log("dropped unused boot image %s", e.Name())
	}
}

// --- Windows, Prefer, Verify, Status ------------------------------------------

func (s *Syncer) CmdWindows() error {
	conf := filepath.Join(s.ESP, "loader/loader.conf")
	phase, err := s.stateGet("phase")
	if err != nil {
		return err
	}
	if phase != "active" || !IsRegularFile(conf) {
		return nil
	}
	if err := s.CheckESP(); err != nil {
		return err
	}
	hasWindows := IsRegularFile(filepath.Join(s.ESP, "EFI/Microsoft/Boot/bootmgfw.efi"))
	raw, err := os.ReadFile(conf)
	if err != nil {
		return err
	}
	updated := EditLoaderConfForWindows(string(raw), hasWindows)
	if updated == string(raw) {
		return nil
	}
	return WriteFileAtomic(conf, []byte(updated), 0o644)
}

func (s *Syncer) CmdPrefer(args []string) error {
	if len(args) != 1 {
		return errors.New("usage: prefer PKGBASE")
	}
	pkgbase := args[0]
	if !IsSymlink(filepath.Join(s.Store, "current", pkgbase)) {
		return fmt.Errorf("no boot image is stored for %s", pkgbase)
	}
	sb, err := s.stateGet("secure_boot")
	if err != nil {
		return err
	}
	if sb == "enabled" {
		img := s.currentImage(pkgbase)
		ok, err := s.verifySignedEFI(s.imageSignedVmlinuz(img))
		if err != nil {
			return err
		}
		if !ok {
			return fmt.Errorf("cannot prefer unsigned kernel %s (%s) while Secure Boot is enabled", pkgbase, img)
		}
	}
	if err := s.stateSet("preferred", pkgbase); err != nil {
		return err
	}
	return s.CmdSync()
}

func (s *Syncer) CmdVerify() error {
	if err := s.CheckStore(); err != nil {
		return err
	}
	if err := s.CheckESP(); err != nil {
		return err
	}
	vroot := "/"
	if s.TestMode {
		vroot = s.LiveRoot()
	}
	ns, err := s.namespace()
	if err != nil {
		return err
	}
	failed := false
	failMsg := func(format string, args ...any) {
		fmt.Fprintf(s.Stderr, format+"\n", args...)
		failed = true
	}

	sbMode, err := s.effectiveSecureBoot()
	if err != nil {
		return err
	}
	if sbMode == "enabled" {
		preferred, err := s.PreferredKernel(vroot)
		if err != nil {
			return err
		}
		if preferred == "" {
			fmt.Fprintf(s.Stderr, "No installed kernels found in %s\n", vroot)
			return errors.New("")
		}
		live := s.currentImage(preferred)
		if live == "" {
			fmt.Fprintf(s.Stderr, "No boot image for %s\n", preferred)
			return errors.New("")
		}
		srcDir := s.imageDir(live)
		installedKver := ""
		sbKernels, incomplete, err := s.effectiveKernels(vroot)
		if err != nil {
			return err
		}
		if incomplete {
			failMsg("Incomplete kernel metadata in %s (empty pkgbase file)", vroot)
		}
		for _, k := range sbKernels {
			if k.Pkgbase == preferred {
				installedKver = k.Kver
				break
			}
		}
		liveKver, err := s.imageGet(live, "KVER")
		if err != nil {
			return err
		}
		if installedKver == "" {
			failMsg("Preferred kernel %s is not installed in %s", preferred, vroot)
		} else if liveKver != installedKver {
			failMsg("The boot image for %s is %s, but %s is installed", preferred, liveKver, installedKver)
		}
		confName := type1ConfName(ns, live, "omarchy")
		confPath := filepath.Join(s.Boot, "loader/entries", confName)
		pubVmlinuz := filepath.Join(s.Boot, "omarchy-"+ns, live, "vmlinuz")
		pubInitrd := filepath.Join(s.Boot, "omarchy-"+ns, live, "initramfs.img")
		for _, f := range []string{pubVmlinuz, pubInitrd, confPath} {
			if !FileNonEmpty(f) {
				failMsg("%s is missing", f)
			}
		}
		if !FilesEqual(s.imageSignedVmlinuz(live), pubVmlinuz) {
			failMsg("Published vmlinuz differs from stored image %s", live)
		}
		if !FilesEqual(filepath.Join(srcDir, "initramfs.img"), pubInitrd) {
			failMsg("Published initramfs differs from stored image %s", live)
		}
		ok, err := s.verifySignedEFI(pubVmlinuz)
		if err != nil {
			return err
		}
		if !ok {
			failMsg("Published vmlinuz is not signed by %s", s.CAPEM)
		}
		raw, err := os.ReadFile(confPath)
		if err != nil {
			failMsg("Could not read %s: %v", confPath, err)
		} else {
			wantLinux := fmt.Sprintf("linux   /omarchy-%s/%s/vmlinuz", ns, live)
			wantInitrd := fmt.Sprintf("initrd  /omarchy-%s/%s/initramfs.img", ns, live)
			hasLinux, hasInitrd := false, false
			var kernelOpts []string
			sawSep := false
			for line := range strings.Lines(string(raw)) {
				trimmed := strings.TrimRight(line, "\r\n")
				if trimmed == wantLinux {
					hasLinux = true
				}
				if trimmed == wantInitrd {
					hasInitrd = true
				}
				if !sawSep {
					fields := strings.Fields(trimmed)
					if len(fields) > 0 && fields[0] == "options" {
						for _, tok := range fields[1:] {
							if tok == "--" {
								sawSep = true
								break
							}
							kernelOpts = append(kernelOpts, tok)
						}
					}
				}
			}
			if !hasLinux {
				failMsg("%s has wrong linux path", confPath)
			}
			if !hasInitrd {
				failMsg("%s has wrong initrd path", confPath)
			}
			for _, sw := range s.SecureBootSwitches {
				if !slices.Contains(kernelOpts, sw) {
					failMsg("%s options line missing %s", confPath, sw)
				}
			}
		}
		if !s.DeferDefault {
			espLoader := filepath.Join(s.ESP, "EFI/systemd", s.LoaderName)
			if !FilesEqual(s.SignedLoader, espLoader) {
				failMsg("Published %s differs from %s", s.LoaderName, s.SignedLoader)
			}
			ok, err := s.verifySignedEFI(espLoader)
			if err != nil {
				return err
			}
			if !ok {
				failMsg("Published %s is not cleanly signed by %s", s.LoaderName, s.CAPEM)
			}
			fb := filepath.Join(s.ESP, "EFI/BOOT", s.FallbackName)
			if IsRegularFile(fb) && s.fallbackOurs(fb) && !FilesEqual(s.SignedLoader, fb) {
				failMsg("Published %s differs from %s", s.FallbackName, s.SignedLoader)
			}
			loaderConf := filepath.Join(s.ESP, "loader/loader.conf")
			if !hasCleanSingleDirective(loaderConf, "editor ", "editor no") {
				failMsg("%s does not cleanly set editor no", loaderConf)
			}
			if !hasCleanSingleDirective(loaderConf, "default ", "default "+confName) {
				failMsg("%s does not cleanly default to %s", loaderConf, confName)
			}
		}
		if failed {
			return errors.New("")
		}
		return nil
	}

	kernels, incomplete, err := s.effectiveKernels(vroot)
	if err != nil {
		return err
	}
	if incomplete {
		failMsg("Incomplete kernel metadata in %s (empty pkgbase file)", vroot)
	}
	if len(kernels) == 0 {
		failMsg("No installed kernels found in %s", vroot)
	}
	if pref, err := s.PreferredKernel(vroot); err != nil {
		return err
	} else if pref != "" && !slices.ContainsFunc(kernels, func(k KernelInfo) bool { return k.Pkgbase == pref }) {
		failMsg("Preferred kernel %s is not installed in %s", pref, vroot)
	}
	for _, k := range kernels {
		img := s.currentImage(k.Pkgbase)
		if img == "" {
			failMsg("No boot image for %s %s", k.Pkgbase, k.Kver)
		} else {
			imgKver, err := s.imageGet(img, "KVER")
			if err != nil {
				return err
			}
			if imgKver != k.Kver {
				failMsg("The boot image for %s is %s, but %s is installed", k.Pkgbase, imgKver, k.Kver)
			} else {
				file := filepath.Join(s.Boot, "EFI/Linux", fmt.Sprintf("omarchy-%s-%s.efi", ns, img))
				if !FileNonEmpty(file) {
					failMsg("%s is missing", file)
				}
			}
		}
	}
	if failed {
		return errors.New("")
	}
	return nil
}

func hasCleanSingleDirective(confPath, prefix, exact string) bool {
	raw, err := os.ReadFile(confPath)
	if err != nil {
		return false
	}
	count := 0
	matched := false
	for line := range strings.Lines(string(raw)) {
		trimmed := strings.TrimRight(line, "\r\n")
		if strings.HasPrefix(trimmed, prefix) {
			count++
			if trimmed == exact {
				matched = true
			}
		}
	}
	return count == 1 && matched
}

func (s *Syncer) CmdStatus() error {
	if err := s.CheckStore(); err != nil {
		return err
	}
	sbVal, err := s.stateGet("secure_boot")
	if err != nil {
		return err
	}
	sb := "off"
	if sbVal == "enabled" {
		sb = "enabled"
	}
	backend, err := s.stateGet("backend")
	if err != nil {
		return err
	}
	phase, err := s.stateGet("phase")
	if err != nil {
		return err
	}
	signing, err := s.stateGet("signing")
	if err != nil {
		return err
	}
	pref, err := s.PreferredKernel("/")
	if err != nil {
		return err
	}
	fmt.Fprintf(s.Stdout, "backend: %s\n", backend)
	fmt.Fprintf(s.Stdout, "phase: %s\n", phase)
	fmt.Fprintf(s.Stdout, "signing: %s\n", signing)
	fmt.Fprintf(s.Stdout, "secure_boot: %s\n", sb)
	fmt.Fprintf(s.Stdout, "preferred kernel: %s\n", pref)
	fmt.Fprintln(s.Stdout, "images:")
	if imgDirs, err := os.ReadDir(filepath.Join(s.Store, "images")); err == nil {
		for _, e := range imgDirs {
			if e.IsDir() {
				kver, _ := s.imageGet(e.Name(), "KVER")
				fmt.Fprintf(s.Stdout, "  %s  %s\n", e.Name(), kver)
			}
		}
	}
	fmt.Fprintln(s.Stdout, "entries:")
	if raw, err := os.ReadFile(filepath.Join(s.Store, "entries")); err == nil {
		for line := range strings.Lines(string(raw)) {
			fmt.Fprintf(s.Stdout, "  %s", line)
		}
	}
	journal := filepath.Join(s.Store, "restore/journal")
	if IsRegularFile(journal) {
		jState, err := KVGet(journal, "STATE")
		if err != nil {
			return err
		}
		jSource, err := KVGet(journal, "SOURCE")
		if err != nil {
			return err
		}
		fmt.Fprintf(s.Stdout, "restore: %s (snapshot %s)\n", jState, jSource)
	}
	return nil
}

// --- Snapshot Restore ---------------------------------------------------------

func (s *Syncer) subvolField(path, field string) (string, error) {
	res := s.Runner.Run("btrfs", "subvolume", "show", path)
	if res.Err != nil || res.ExitCode != 0 {
		msg := strings.TrimSpace(res.Stderr)
		if msg == "" && res.Err != nil {
			msg = res.Err.Error()
		}
		if msg == "" {
			msg = fmt.Sprintf("exit %d", res.ExitCode)
		}
		return "", fmt.Errorf("btrfs subvolume show %s failed: %s", path, msg)
	}
	prefix := field + ":"
	for line := range strings.Lines(res.Stdout) {
		trimmed := strings.TrimSpace(line)
		if rest, ok := strings.CutPrefix(trimmed, prefix); ok {
			val := strings.TrimSpace(rest)
			if val != "" {
				return val, nil
			}
		}
	}
	return "", fmt.Errorf("btrfs subvolume show %s: missing %s", path, field)
}

func (s *Syncer) subvolUUID(path string) (string, error) { return s.subvolField(path, "UUID") }
func (s *Syncer) subvolID(path string) (string, error)   { return s.subvolField(path, "Subvolume ID") }

func (s *Syncer) rootChildren() ([]string, error) {
	rootID, err := s.subvolID(filepath.Join(s.Top, "@"))
	if err != nil {
		return nil, err
	}
	res := s.Runner.Run("btrfs", "subvolume", "list", s.Top)
	if res.Err != nil || res.ExitCode != 0 {
		msg := strings.TrimSpace(res.Stderr)
		if msg == "" && res.Err != nil {
			msg = res.Err.Error()
		}
		if msg == "" {
			msg = fmt.Sprintf("exit %d", res.ExitCode)
		}
		return nil, fmt.Errorf("btrfs subvolume list %s failed: %s", s.Top, msg)
	}
	var children []string
	for line := range strings.Lines(res.Stdout) {
		fields := strings.Fields(line)
		if len(fields) >= 9 && fields[6] == rootID {
			if _, path, ok := strings.Cut(strings.TrimRight(line, "\r\n"), " path "); ok {
				child := strings.TrimPrefix(path, "@/")
				if child == "" || strings.HasPrefix(child, "/") || strings.ContainsAny(child, ": \t\r\n\v\f") {
					return nil, fmt.Errorf("nested subvolume %q cannot be represented in restore journal", child)
				}
				children = append(children, child)
			}
		}
	}
	slices.Sort(children)
	return children, nil
}

var resumeOffsetRe = regexp.MustCompile(`resume_offset=[0-9]+`)

func (s *Syncer) CmdRestoreStage(args []string) error {
	if len(args) != 1 {
		return errors.New("usage: restore-stage SNAPSHOT|backup")
	}
	if err := s.CheckStore(); err != nil {
		return err
	}
	if err := s.MountTop(); err != nil {
		return err
	}
	source := args[0]
	journal := filepath.Join(s.Store, "restore/journal")

	phase, err := s.stateGet("phase")
	if err != nil {
		return err
	}
	if phase != "active" {
		return errors.New("snapshots are restored this way only once the switch to systemd-boot is finished")
	}
	if IsRegularFile(journal) {
		jState, err := KVGet(journal, "STATE")
		if err != nil {
			return err
		}
		if jState == "pending" || jState == "swapping" || jState == "swapped" {
			jSource, err := KVGet(journal, "SOURCE")
			if err != nil {
				return err
			}
			return fmt.Errorf("a restore of snapshot %s is already waiting for a reboot; cancel it first", jSource)
		}
	}

	var sourcePath, image string
	if source == "backup" {
		backup, err := s.stateGet("backup")
		if err != nil {
			return err
		}
		sourcePath = filepath.Join(s.Top, backup)
		image, err = s.stateGet("backup_image")
		if err != nil {
			return err
		}
		if backup == "" || !IsDir(sourcePath) {
			return errors.New("there is no previous root to go back to")
		}
	} else {
		if !digitsRe.MatchString(source) {
			return fmt.Errorf("not a snapshot number: %s", source)
		}
		sourcePath = filepath.Join(s.snapshotsDir(), source, "snapshot")
		if !IsDir(sourcePath) {
			return fmt.Errorf("snapshot %s does not exist", source)
		}
		pinPath := filepath.Join(s.snapshotsDir(), source, "omarchy-boot-image")
		if !IsRegularFile(pinPath) {
			return fmt.Errorf("snapshot %s was taken before this machine switched to systemd-boot and cannot be restored", source)
		}
		raw, err := os.ReadFile(pinPath)
		if err != nil {
			return err
		}
		image = strings.TrimSpace(string(raw))
	}

	if image == "" || !IsDir(s.imageDir(image)) {
		return fmt.Errorf("the boot image of %s is gone", source)
	}
	kver, err := s.imageGet(image, "KVER")
	if err != nil {
		return err
	}
	if !IsDir(filepath.Join(sourcePath, "usr/lib/modules", kver)) {
		return fmt.Errorf("%s does not carry the kernel modules of its boot image (%s)", source, kver)
	}

	hibernated, err := SwapHoldsHibernationImage(filepath.Join(s.Top, "@/swap/swapfile"), s.Runner.Getpagesize())
	if err != nil {
		return fmt.Errorf("could not inspect swapfile for hibernation image: %w", err)
	}
	if hibernated {
		return errors.New("the swapfile holds a hibernation image; boot Omarchy normally to resume it before restoring")
	}

	pref, err := s.PreferredKernel(s.LiveRoot())
	if err != nil {
		return err
	}
	live := s.currentImage(pref)
	hasRestoreHook := false
	if live != "" {
		res := s.Runner.Run("lsinitcpio", filepath.Join(s.imageDir(live), "initramfs.img"))
		if res.Err == nil && res.ExitCode == 0 {
			for line := range strings.Lines(res.Stdout) {
				if strings.HasSuffix(strings.TrimRight(line, "\r\n"), "hooks/omarchy-restore") {
					hasRestoreHook = true
					break
				}
			}
		}
	}
	if !hasRestoreHook {
		return errors.New("the boot image cannot apply restores yet; run omarchy-boot-rebuild first")
	}

	sb, err := s.stateGet("secure_boot")
	if err != nil {
		return err
	}
	if sb == "enabled" {
		targetSync := ""
		needsCore := false
		for _, candidate := range []string{
			filepath.Join(sourcePath, "usr/bin/omarchy-boot-sync"),
			filepath.Join(sourcePath, "usr/share/omarchy/bin/omarchy-boot-sync"),
		} {
			if raw, err := os.ReadFile(candidate); err == nil {
				isELF := bytes.HasPrefix(raw, []byte("\x7fELF"))
				hasMarker := bytes.Contains(raw, []byte(SecureBootCapabilityMarker))
				hasCoreRef := bytes.Contains(raw, []byte("omarchy-boot-core"))
				if hasMarker || hasCoreRef {
					targetSync = candidate
					needsCore = !isELF && hasCoreRef
				}
				break
			}
		}
		if targetSync == "" {
			return fmt.Errorf("%s predates Secure Boot support; disable Secure Boot before restoring it", source)
		}
		if needsCore {
			corePath := filepath.Join(sourcePath, "usr/bin/omarchy-boot-core")
			if info, err := os.Stat(corePath); err != nil || info.IsDir() || info.Mode()&0o111 == 0 {
				return fmt.Errorf("%s lacks an executable omarchy-boot-core binary; disable Secure Boot before restoring it", source)
			}
		}
		sbvInfo, err := os.Stat(filepath.Join(sourcePath, "usr/bin/sbverify"))
		if err != nil || sbvInfo.IsDir() || sbvInfo.Mode()&0o111 == 0 {
			return fmt.Errorf("%s lacks sbsigntools (sbverify); disable Secure Boot before restoring it", source)
		}
		ok, err := s.verifySignedEFI(filepath.Join(sourcePath, "usr/lib/systemd/boot/efi", s.LoaderName+".signed"))
		if err != nil {
			return err
		}
		if !ok {
			return fmt.Errorf("%s lacks a trusted signed systemd-boot loader; disable Secure Boot before restoring it", source)
		}
		ok, err = s.verifySignedEFI(s.imageSignedVmlinuz(image))
		if err != nil {
			return err
		}
		if !ok {
			return fmt.Errorf("%s uses an unsigned kernel (%s) and cannot be restored while Secure Boot is enabled", source, image)
		}
		ok, err = s.verifySignedEFI(s.imageSignedVmlinuz(live))
		if err != nil {
			return err
		}
		if !ok {
			return fmt.Errorf("the live boot image (%s) is unsigned and cannot stage a restore while Secure Boot is enabled", live)
		}
	}

	tx := s.Runner.Now().Format("20060102150405")
	staged := "@restore-" + tx
	childList, err := s.rootChildren()
	if err != nil {
		return err
	}
	children := strings.Join(childList, ":")

	stagedPath := filepath.Join(s.Top, staged)
	if res := s.Runner.Run("btrfs", "-q", "subvolume", "snapshot", sourcePath, stagedPath); res.Err != nil || res.ExitCode != 0 {
		return fmt.Errorf("could not snapshot %s to %s: %v", sourcePath, stagedPath, res.Err)
	}
	journalWritten := false
	defer func() {
		if !journalWritten {
			_ = s.Runner.Run("btrfs", "-q", "subvolume", "delete", stagedPath)
		}
	}()

	for _, child := range childList {
		cur := stagedPath
		parts := strings.Split(filepath.Clean(child), string(filepath.Separator))
		for i, part := range parts {
			cur = filepath.Join(cur, part)
			info, err := os.Lstat(cur)
			if os.IsNotExist(err) {
				break
			}
			if err != nil {
				return err
			}
			if !info.IsDir() {
				return fmt.Errorf("%s in %s is not empty; it cannot take the live %s subvolume", child, source, child)
			}
			if i == len(parts)-1 {
				entries, err := os.ReadDir(cur)
				if err != nil {
					return err
				}
				if len(entries) > 0 {
					return fmt.Errorf("%s in %s is not empty; it cannot take the live %s subvolume", child, source, child)
				}
			}
		}
	}

	cmdline, err := s.imageGet(image, "CMDLINE")
	if err != nil {
		return err
	}
	newOffset := ""
	swapfile := filepath.Join(s.Top, "@/swap/swapfile")
	if strings.Contains(cmdline, "resume_offset=") && IsRegularFile(swapfile) {
		mapRes := s.Runner.Run("btrfs", "inspect-internal", "map-swapfile", "-r", swapfile)
		if mapRes.Err != nil || mapRes.ExitCode != 0 {
			msg := strings.TrimSpace(mapRes.Stderr)
			if msg == "" && mapRes.Err != nil {
				msg = mapRes.Err.Error()
			}
			return fmt.Errorf("could not read swapfile resume_offset for %s: %s", swapfile, msg)
		}
		offset := strings.TrimSpace(mapRes.Stdout)
		if !digitsRe.MatchString(offset) {
			return fmt.Errorf("invalid swapfile resume_offset %q for %s", offset, swapfile)
		}
		if !strings.Contains(" "+cmdline+" ", " resume_offset="+offset+" ") {
			newCmd := resumeOffsetRe.ReplaceAllString(cmdline, "resume_offset="+offset)
			derived, err := s.DeriveImage(image, newCmd)
			if err != nil {
				return err
			}
			image = derived
			newOffset = offset
		}
	}
	if err := s.validateAndUpdateStagedCmdline(stagedPath, children, newOffset); err != nil {
		return err
	}

	stagedUUID, err := s.subvolUUID(stagedPath)
	if err != nil || stagedUUID == "" {
		return fmt.Errorf("could not determine UUID of staged root %s: %w", stagedPath, err)
	}
	rootUUID, err := s.subvolUUID(filepath.Join(s.Top, "@"))
	if err != nil || rootUUID == "" {
		return fmt.Errorf("could not determine UUID of live root @: %w", err)
	}

	var jbuf strings.Builder
	fmt.Fprintf(&jbuf, "TX=%s\n", tx)
	fmt.Fprintf(&jbuf, "STATE=pending\n")
	fmt.Fprintf(&jbuf, "SOURCE=%s\n", source)
	fmt.Fprintf(&jbuf, "STAGED=%s\n", staged)
	fmt.Fprintf(&jbuf, "STAGED_UUID=%s\n", stagedUUID)
	fmt.Fprintf(&jbuf, "ROOT_UUID=%s\n", rootUUID)
	fmt.Fprintf(&jbuf, "BACKUP=@backup-%s\n", tx)
	fmt.Fprintf(&jbuf, "CHILDREN=%s\n", children)
	fmt.Fprintf(&jbuf, "IMAGE=%s\n", image)
	fmt.Fprintf(&jbuf, "PREVIOUS_IMAGE=%s\n", live)
	if image == live {
		jbuf.WriteString("SAME_IMAGE=1\n")
	}
	if err := WriteFileAtomic(journal, []byte(jbuf.String()), 0o644); err != nil {
		if curTX, txErr := KVGet(journal, "TX"); txErr == nil && curTX == tx {
			_ = os.Remove(journal)
		}
		return err
	}
	journalWritten = true

	if err := os.MkdirAll(s.SleepConfDir, 0o755); err != nil {
		return err
	}
	sleepConf := "[Sleep]\nAllowHibernation=no\nAllowHybridSleep=no\nAllowSuspendThenHibernate=no\n"
	if err := os.WriteFile(filepath.Join(s.SleepConfDir, "90-omarchy-restore-pending.conf"), []byte(sleepConf), 0o644); err != nil {
		return err
	}

	if err := s.CmdSync(); err != nil {
		return err
	}

	maintenance := s.entryID("omarchy-restore")
	restored := s.entryID("omarchy-restored")
	if maintenance == "" || restored == "" {
		return errors.New("the restore entries were not published")
	}
	if err := KVSet(journal, "ONESHOT", restored); err != nil {
		return err
	}
	if res := s.Runner.Run("bootctl", "set-oneshot", maintenance); res.Err != nil {
		return fmt.Errorf("bootctl set-oneshot %s failed: %w", maintenance, res.Err)
	}
	s.log("snapshot %s is staged; it becomes the system on the next reboot", source)
	return nil
}

func (s *Syncer) dropHibernationBlock() {
	_ = os.Remove(filepath.Join(s.SleepConfDir, "90-omarchy-restore-pending.conf"))
	_ = os.Remove(filepath.Join(s.Top, "@/etc/systemd/sleep.conf.d/90-omarchy-restore-pending.conf"))
}

func isEphemeralPath(p string) bool {
	clean := filepath.Clean(p)
	for _, prefix := range []string{"/tmp", "/run", "/proc", "/sys", "/dev"} {
		if clean == prefix || strings.HasPrefix(clean, prefix+"/") {
			return true
		}
	}
	return false
}

func statMountDev(path string) (uint64, error) {
	info, err := os.Lstat(path)
	if err != nil {
		return 0, err
	}
	st, ok := info.Sys().(*syscall.Stat_t)
	if !ok {
		return 0, errors.New("could not read filesystem device ID")
	}
	return uint64(st.Dev), nil
}

func unescapeFstabField(s string) string {
	r := strings.NewReplacer(`\040`, " ", `\011`, "\t", `\012`, "\n", `\134`, `\`)
	return r.Replace(s)
}

// persistentMountDevs returns the live st_dev IDs of mounts that will survive
// reboot into stagedPath: child btrfs subvolumes moved over by restore plus
// active non-noauto entries in stagedPath/etc/fstab (excluding / and ephemeral
// paths). Session-only mounts like removable drives under /mnt are excluded.
func (s *Syncer) persistentMountDevs(stagedPath, children string) map[uint64]bool {
	mountRoot := s.MountRoot
	if mountRoot == "" {
		mountRoot = "/"
	}
	devOf := s.MountDev
	if devOf == nil {
		devOf = statMountDev
	}
	rootDev, err := devOf(mountRoot)
	if err != nil {
		return nil
	}
	var mounts []string
	for child := range strings.SplitSeq(children, ":") {
		child = strings.Trim(child, "/")
		if child != "" {
			mounts = append(mounts, "/"+child)
		}
	}
	if fstabPath, info, err := resolveInRoot(stagedPath, "etc/fstab"); err == nil && info.Mode().IsRegular() {
		if raw, err := os.ReadFile(fstabPath); err == nil {
			for line := range strings.Lines(string(raw)) {
				line = strings.TrimSpace(line)
				if line == "" || strings.HasPrefix(line, "#") {
					continue
				}
				fields := strings.Fields(line)
				if len(fields) < 4 {
					continue
				}
				mp, fstype, opts := unescapeFstabField(fields[1]), fields[2], fields[3]
				if !filepath.IsAbs(mp) || filepath.Clean(mp) == "/" || fstype == "swap" || mp == "none" || isEphemeralPath(mp) {
					continue
				}
				optList := strings.Split(opts, ",")
				if slices.Contains(optList, "noauto") || slices.Contains(optList, "x-systemd.automount") {
					continue
				}
				mounts = append(mounts, filepath.Clean(mp))
			}
		}
	}
	devs := map[uint64]bool{}
	for _, mp := range mounts {
		if dev, err := devOf(filepath.Join(mountRoot, mp)); err == nil && dev != rootDev {
			devs[dev] = true
		}
	}
	return devs
}

// readRegularNoBlock opens path without following symlinks and without blocking
// on FIFOs/devices, verifies the opened fd is a regular file (and still on one
// of persistentDevs when checkDev is true), and reads a bounded payload.
func readRegularNoBlock(path string, persistentDevs map[uint64]bool, checkDev bool) ([]byte, bool, error) {
	const maxFragmentBytes = 1 << 20
	fd, err := syscall.Open(path, syscall.O_RDONLY|syscall.O_NOFOLLOW|syscall.O_NONBLOCK|syscall.O_CLOEXEC, 0)
	if err != nil {
		if errors.Is(err, syscall.ELOOP) || errors.Is(err, syscall.ENOENT) || errors.Is(err, syscall.ENXIO) {
			return nil, false, nil
		}
		return nil, false, err
	}
	f := os.NewFile(uintptr(fd), path)
	defer f.Close()
	info, err := f.Stat()
	if err != nil {
		return nil, false, err
	}
	if !info.Mode().IsRegular() {
		return nil, false, nil
	}
	if checkDev {
		st, ok := info.Sys().(*syscall.Stat_t)
		if !ok || !persistentDevs[uint64(st.Dev)] {
			return nil, false, nil
		}
	}
	raw, err := io.ReadAll(io.LimitReader(f, maxFragmentBytes+1))
	if err != nil {
		return nil, false, err
	}
	if len(raw) > maxFragmentBytes {
		return nil, false, fmt.Errorf("cmdline fragment exceeds %d bytes", maxFragmentBytes)
	}
	return raw, true, nil
}

// resolvePersistentLiveTarget resolves an absolute link target against the
// running system root and reports whether its final target resides on one of
// persistentDevs rather than on the live @ root, an ephemeral mount, or a
// session-only removable volume. Any ENOENT, ENOTDIR, or symlink encountered
// while not on a persistent mount is ignored so live-only root state can never
// leak into or block a snapshot restore.
func (s *Syncer) resolvePersistentLiveTarget(absTarget string, persistentDevs map[uint64]bool) (string, os.FileInfo, bool, error) {
	const maxHops = 40
	if len(persistentDevs) == 0 {
		return "", nil, false, nil
	}
	mountRoot := s.MountRoot
	if mountRoot == "" {
		mountRoot = "/"
	}
	devOf := s.MountDev
	if devOf == nil {
		devOf = statMountDev
	}

	built := "/"
	crossedPersistent := false
	hops := 0
	for absTarget != "" {
		part, rest, more := strings.Cut(absTarget, "/")
		absTarget = rest
		if part == "" || part == "." {
			continue
		}
		next := filepath.Join(built, part)
		if mountRoot == "/" && isEphemeralPath(next) {
			return "", nil, false, nil
		}
		full := filepath.Join(mountRoot, next)
		info, err := os.Lstat(full)
		if err != nil {
			if !crossedPersistent || errors.Is(err, os.ErrNotExist) {
				return "", nil, false, nil
			}
			return "", nil, false, err
		}
		if info.Mode()&os.ModeSymlink != 0 {
			if !crossedPersistent {
				return "", nil, false, nil
			}
			hops++
			if hops > maxHops {
				return "", nil, false, syscall.ELOOP
			}
			target, err := os.Readlink(full)
			if err != nil {
				return "", nil, false, err
			}
			if filepath.IsAbs(target) {
				built = "/"
				crossedPersistent = false
			}
			// Resolve links before applying any following .. to the directory.
			absTarget = target
			if more {
				absTarget += "/" + rest
			}
			continue
		}
		dev, err := devOf(full)
		if err != nil {
			if !crossedPersistent {
				return "", nil, false, nil
			}
			return "", nil, false, err
		}
		crossedPersistent = persistentDevs[dev]
		if !more {
			return full, info, crossedPersistent, nil
		}
		if !info.IsDir() {
			if crossedPersistent {
				return "", nil, false, syscall.ENOTDIR
			}
			return "", nil, false, nil
		}
		built = next
	}
	return "", nil, false, nil
}

// validateAndUpdateStagedCmdline validates all cmdline fragments in stagedPath
// (rejecting ELOOP/ENOTDIR before arming restore, matching AssembleCmdline) and,
// when newOffset != "", updates resume_offset in place inside stagedPath.
func (s *Syncer) validateAndUpdateStagedCmdline(stagedPath, children, newOffset string) error {
	var relFiles []string
	cmdlineDir, _, err := resolveInRoot(stagedPath, "etc/cmdline.d")
	if err == nil {
		entries, err := os.ReadDir(cmdlineDir)
		if err != nil {
			return fmt.Errorf("could not read %s: %w", cmdlineDir, err)
		}
		for _, e := range entries {
			if !strings.HasPrefix(e.Name(), ".") && strings.HasSuffix(e.Name(), ".conf") {
				relFiles = append(relFiles, filepath.Join("etc/cmdline.d", e.Name()))
			}
		}
	} else if !errors.Is(err, os.ErrNotExist) {
		return err
	}
	relFiles = append(relFiles, "etc/kernel/cmdline")
	seenTargets := map[string]bool{}
	for _, rel := range relFiles {
		targetPath, info, statErr := resolveInRoot(stagedPath, rel)
		if statErr != nil {
			if !errors.Is(statErr, os.ErrNotExist) {
				return fmt.Errorf("could not stat staged cmdline %s: %w", filepath.Join(stagedPath, rel), statErr)
			}
			// If rel is a symlink whose resolved target points into a separately
			// mounted persistent subvolume/fstab mount (e.g. /home), validate it
			// and — when rewriting resume_offset — replace only the staged link
			// with a copy without editing the mounted target.
			// Ignore live-only @ root files and session-only removable mounts.
			parentDir, _, pErr := resolveInRoot(stagedPath, filepath.Dir(rel))
			if pErr != nil {
				if errors.Is(pErr, os.ErrNotExist) {
					continue
				}
				return fmt.Errorf("could not stat staged cmdline %s: %w", filepath.Join(stagedPath, rel), pErr)
			}
			stagedLink := filepath.Join(parentDir, filepath.Base(rel))
			linfo, lerr := os.Lstat(stagedLink)
			if lerr != nil || linfo.Mode()&os.ModeSymlink == 0 || !filepath.IsAbs(targetPath) {
				continue
			}
			// Only for a link that leaves the snapshot: an offline network mount can block the lookup.
			persistentDevs := s.persistentMountDevs(stagedPath, children)
			livePath, liveInfo, persists, pCheckErr := s.resolvePersistentLiveTarget(targetPath, persistentDevs)
			if pCheckErr != nil {
				return fmt.Errorf("could not stat staged cmdline %s: %w", stagedLink, pCheckErr)
			}
			if !persists || newOffset == "" || !liveInfo.Mode().IsRegular() {
				continue
			}
			raw, ok, err := readRegularNoBlock(livePath, persistentDevs, s.MountDev == nil)
			if err != nil {
				return fmt.Errorf("could not read staged cmdline %s: %w", stagedLink, err)
			}
			if !ok {
				continue
			}
			replaced := resumeOffsetRe.ReplaceAllString(string(raw), "resume_offset="+newOffset)
			if replaced != string(raw) {
				mode := os.FileMode(0o600)
				if rel != "etc/kernel/cmdline" {
					// omarchy-boot-cmdline get reads drop-ins unprivileged. Their comments
					// are the only part /proc/cmdline does not already show.
					replaced, mode = stripCommentLines(replaced), 0o644
				}
				if err := WriteFileAtomic(stagedLink, []byte(replaced), mode); err != nil {
					return fmt.Errorf("could not update staged cmdline %s: %w", stagedLink, err)
				}
			}
			continue
		}
		if newOffset == "" || !info.Mode().IsRegular() || seenTargets[targetPath] {
			continue
		}
		seenTargets[targetPath] = true
		raw, err := os.ReadFile(targetPath)
		if err != nil {
			return fmt.Errorf("could not read staged cmdline %s: %w", targetPath, err)
		}
		replaced := resumeOffsetRe.ReplaceAllString(string(raw), "resume_offset="+newOffset)
		if _, err := WriteFileAtomicIfChanged(targetPath, []byte(replaced), info.Mode().Perm()); err != nil {
			return fmt.Errorf("could not update staged cmdline %s: %w", targetPath, err)
		}
	}
	return nil
}

func (s *Syncer) CmdRestoreCancel() error {
	if err := s.CheckStore(); err != nil {
		return err
	}
	if err := s.MountTop(); err != nil {
		return err
	}
	journal := filepath.Join(s.Store, "restore/journal")
	if !IsRegularFile(journal) {
		return errors.New("no restore is waiting")
	}
	jState, err := KVGet(journal, "STATE")
	if err != nil {
		return err
	}
	if jState != "pending" {
		return errors.New("the restore is past the point where it can be cancelled")
	}
	staged, err := KVGet(journal, "STAGED")
	if err != nil {
		return err
	}
	if staged != "" && IsDir(filepath.Join(s.Top, staged)) {
		if res := s.Runner.Run("btrfs", "-q", "subvolume", "delete", filepath.Join(s.Top, staged)); res.Err != nil {
			return res.Err
		}
	}
	tx, err := KVGet(journal, "TX")
	if err != nil {
		return err
	}
	if err := os.Rename(journal, filepath.Join(s.Store, "restore", "cancelled-"+tx)); err != nil {
		return err
	}
	s.dropHibernationBlock()
	_ = s.Runner.Run("bootctl", "set-oneshot", "")
	if err := s.CmdSync(); err != nil {
		return err
	}
	s.log("restore cancelled")
	return nil
}

func (s *Syncer) syncToStderr() error {
	origOut := s.Stdout
	s.Stdout = s.Stderr
	defer func() { s.Stdout = origOut }()
	return s.CmdSync()
}

func (s *Syncer) CmdRestoreCommit() error {
	if err := s.CheckStore(); err != nil {
		return err
	}
	if err := s.MountTop(); err != nil {
		return err
	}
	journal := filepath.Join(s.Store, "restore/journal")
	if !IsRegularFile(journal) {
		return nil
	}
	state, err := KVGet(journal, "STATE")
	if err != nil {
		return err
	}
	tx, err := KVGet(journal, "TX")
	if err != nil {
		return err
	}

	if state == "failed" {
		staged, err := KVGet(journal, "STAGED")
		if err != nil {
			return err
		}
		if staged != "" && IsDir(filepath.Join(s.Top, staged)) {
			_ = s.Runner.Run("btrfs", "-q", "subvolume", "delete", filepath.Join(s.Top, staged))
		}
		failedPath := filepath.Join(s.Store, "restore", "failed-"+tx)
		if err := os.Rename(journal, failedPath); err != nil {
			return err
		}
		s.dropHibernationBlock()
		if err := s.syncToStderr(); err != nil {
			return err
		}
		errMsg, err := KVGet(failedPath, "ERROR")
		if err != nil {
			return err
		}
		fmt.Fprintf(s.Stdout, "failed: %s\n", errMsg)
		return nil
	}
	if state != "swapped" {
		return nil
	}
	stagedUUID, err := KVGet(journal, "STAGED_UUID")
	if err != nil {
		return err
	}
	if stagedUUID == "" {
		return errors.New("restore journal has no STAGED_UUID; leaving the restore journal for inspection")
	}
	atUUID, err := s.subvolUUID(filepath.Join(s.Top, "@"))
	if err != nil || atUUID != stagedUUID {
		return errors.New("@ is not the staged root; leaving the restore journal for inspection")
	}
	commitUUID, err := s.subvolUUID(s.CommitRoot)
	if err != nil || commitUUID != stagedUUID {
		fmt.Fprintln(s.Stderr, "omarchy-boot-sync: this boot isn't the restored root; the restore commits on its next boot")
		return nil
	}

	image, err := KVGet(journal, "IMAGE")
	if err != nil {
		return err
	}
	backup, err := KVGet(journal, "BACKUP")
	if err != nil {
		return err
	}
	prevImage, err := KVGet(journal, "PREVIOUS_IMAGE")
	if err != nil {
		return err
	}
	oldBackup, err := s.stateGet("backup")
	if err != nil {
		return err
	}

	pkgbase, err := s.imageGet(image, "PKGBASE")
	if err != nil {
		return err
	}
	restoredKver, err := s.imageGet(image, "KVER")
	if err != nil {
		return err
	}
	if pkgbase == "" || restoredKver == "" || !IsDir(filepath.Join(s.CommitRoot, "usr/lib/modules", restoredKver)) {
		return fmt.Errorf("restored kernel %s %s not found in %s; refusing to update current boot images", pkgbase, restoredKver, s.CommitRoot)
	}

	kernels, incomplete, err := s.RootKernels(s.CommitRoot)
	if err != nil {
		return fmt.Errorf("could not discover installed kernels in %s: %w", s.CommitRoot, err)
	}

	installedSet := make(map[string]bool, len(kernels))
	for _, k := range kernels {
		installedSet[k.Pkgbase+" "+k.Kver] = true
	}
	if err := AtomicSymlink("../images/"+image, filepath.Join(s.Store, "current", pkgbase)); err != nil {
		return err
	}
	if !installedSet[pkgbase+" "+restoredKver] || !s.isModulesDirOwned(s.CommitRoot, filepath.Join(s.CommitRoot, "usr/lib/modules", restoredKver)) {
		if err := s.stateSet("restored_kernel", pkgbase+" "+restoredKver); err != nil {
			return err
		}
	} else {
		if err := s.stateSet("restored_kernel", ""); err != nil {
			return err
		}
	}
	entries, err := os.ReadDir(filepath.Join(s.Store, "current"))
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	for _, e := range entries {
		if e.Name() == pkgbase {
			continue
		}
		link := filepath.Join(s.Store, "current", e.Name())
		if !IsSymlink(link) {
			continue
		}
		imgName := s.currentImage(e.Name())
		if imgName == "" {
			_ = os.Remove(link)
			continue
		}
		imgKver, err := s.imageGet(imgName, "KVER")
		if err != nil {
			return err
		}
		if imgKver == "" || !IsDir(filepath.Join(s.CommitRoot, "usr/lib/modules", imgKver)) {
			_ = os.Remove(link)
			continue
		}
		if !incomplete && len(kernels) > 0 && !installedSet[e.Name()+" "+imgKver] {
			_ = os.Remove(link)
		}
	}
	pref, err := s.stateGet("preferred")
	if err != nil {
		return err
	}
	if s.currentImage(pref) == "" {
		if err := s.stateSet("preferred", pkgbase); err != nil {
			return err
		}
	}

	_ = os.Remove(filepath.Join(s.SleepConfDir, "90-omarchy-restore-pending.conf"))
	if err := s.stateSet("backup", backup); err != nil {
		return err
	}
	if err := s.stateSet("backup_image", prevImage); err != nil {
		return err
	}
	if err := s.stateSet("backup_date", s.Runner.Now().Format("Jan 2 15:04")); err != nil {
		return err
	}
	_ = os.RemoveAll(filepath.Join(s.Store, "previous"))
	rawState, err := os.ReadFile(filepath.Join(s.Store, "state"))
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if err == nil {
		var keysToClear []string
		for line := range strings.Lines(string(rawState)) {
			k, _, ok := strings.Cut(strings.TrimSuffix(line, "\n"), "=")
			if ok && strings.HasPrefix(k, "last_signed_") {
				keysToClear = append(keysToClear, k)
			}
		}
		for _, k := range keysToClear {
			if err := s.stateSet(k, ""); err != nil {
				return err
			}
		}
	}

	if err := s.syncToStderr(); err != nil {
		return err
	}
	if err := KVSet(journal, "STATE", "done"); err != nil {
		return err
	}
	donePath := filepath.Join(s.Store, "restore", "done-"+tx)
	if err := os.Rename(journal, donePath); err != nil {
		return err
	}

	if oldBackup != "" && oldBackup != backup && IsDir(filepath.Join(s.Top, oldBackup)) {
		fsroots := s.Runner.Run("findmnt", "-n", "-o", "FSROOT").Stdout
		mounted := false
		for line := range strings.Lines(fsroots) {
			if strings.TrimSpace(line) == "/"+oldBackup {
				mounted = true
				break
			}
		}
		if !mounted {
			if s.Runner.Run("btrfs", "-q", "subvolume", "delete", filepath.Join(s.Top, oldBackup)).ExitCode != 0 {
				s.log("could not delete the older backup %s", oldBackup)
			}
		}
	}

	if err := s.syncToStderr(); err != nil {
		return err
	}
	doneSource, err := KVGet(donePath, "SOURCE")
	if err != nil {
		return err
	}
	fmt.Fprintf(s.Stdout, "restored: %s\n", doneSource)
	return nil
}

// --- Secure Boot mode transitions ---------------------------------------------

func (s *Syncer) checkSecureTransitionReady() error {
	if err := s.CheckStore(); err != nil {
		return err
	}
	if err := s.CheckESP(); err != nil {
		return err
	}
	if err := s.MountTop(); err != nil {
		return err
	}
	phase, err := s.stateGet("phase")
	if err != nil {
		return err
	}
	if phase != "active" {
		return errors.New("systemd-boot phase is not active")
	}
	journal := filepath.Join(s.Store, "restore/journal")
	if IsRegularFile(journal) {
		jState, err := KVGet(journal, "STATE")
		if err != nil {
			return err
		}
		if jState == "pending" || jState == "swapping" || jState == "swapped" {
			return errors.New("a snapshot restore is pending; finish or cancel it before changing Secure Boot mode")
		}
	}
	return nil
}

func (s *Syncer) CmdSecureCheck() error {
	if err := s.checkSecureTransitionReady(); err != nil {
		return err
	}
	ns, err := s.namespace()
	if err != nil {
		return err
	}
	oneshot := ReadEFIVarString(s.EFIVarsDir, "LoaderEntryOneShot")
	if strings.HasPrefix(oneshot, "omarchy-"+ns+"-") && strings.Contains(oneshot, ".efi") {
		return fmt.Errorf("a one-shot UKI boot entry (%s) is armed; reboot or run: sudo bootctl set-oneshot ''", oneshot)
	}
	preferred, err := s.PreferredKernel(s.LiveRoot())
	if err != nil {
		return err
	}
	live := s.currentImage(preferred)
	if live == "" || !IsDir(s.imageDir(live)) {
		return fmt.Errorf("no stored boot image for %s; run omarchy-boot-rebuild first", preferred)
	}
	ok, err := s.verifySignedEFI(s.imageSignedVmlinuz(live))
	if err != nil {
		return err
	}
	if !ok {
		return fmt.Errorf("stored boot image %s is not signed by %s", live, s.CAPEM)
	}
	ok, err = s.verifySignedEFI(s.SignedLoader)
	if err != nil {
		return err
	}
	if !ok {
		return fmt.Errorf("signed loader %s is missing or untrusted", s.SignedLoader)
	}
	return nil
}

func (s *Syncer) withModeOverride(deferDefault bool, mode string, fn func() error) error {
	origDefer, origMode := s.DeferDefault, s.ModeOverride
	s.DeferDefault, s.ModeOverride = deferDefault, mode
	defer func() {
		s.DeferDefault, s.ModeOverride = origDefer, origMode
	}()
	return fn()
}

func (s *Syncer) CmdSecureEnable() error {
	if err := s.CmdSecureCheck(); err != nil {
		return err
	}
	if err := s.withModeOverride(true, "enabled", func() error {
		if err := s.CmdSync(); err != nil {
			return err
		}
		return s.CmdVerify()
	}); err != nil {
		return err
	}
	_ = os.Remove(filepath.Join(s.Store, "pending-default"))
	if err := s.syncSignedLoader(); err != nil {
		return err
	}
	if err := s.stateSet("secure_boot", "enabled"); err != nil {
		return err
	}
	if err := s.CmdSync(); err != nil {
		return err
	}
	return s.CmdVerify()
}

func (s *Syncer) CmdSecureDisable() error {
	if err := s.checkSecureTransitionReady(); err != nil {
		return err
	}
	ns, err := s.namespace()
	if err != nil {
		return err
	}
	oneshot := ReadEFIVarString(s.EFIVarsDir, "LoaderEntryOneShot")

	if err := s.withModeOverride(true, "off", func() error {
		if err := s.CmdSync(); err != nil {
			return err
		}
		return s.CmdVerify()
	}); err != nil {
		return err
	}
	_ = os.Remove(filepath.Join(s.Store, "pending-default"))

	if err := s.stateSet("secure_boot", "off"); err != nil {
		return err
	}
	if err := s.CmdSync(); err != nil {
		return err
	}
	if err := s.CmdVerify(); err != nil {
		return err
	}
	_ = os.RemoveAll(filepath.Join(s.Store, "previous"))

	wantedConf, wantedImg := map[string]bool{}, map[string]bool{}
	if oneshot != "" {
		wantedConf[oneshot] = true
		if strings.HasPrefix(oneshot, fmt.Sprintf("omarchy-%s-", ns)) && strings.HasSuffix(oneshot, ".conf") {
			if keepDir := type1ConfImageDir(ns, filepath.Join(s.Boot, "loader/entries", oneshot)); keepDir != "" {
				wantedImg[keepDir] = true
			}
		}
	}
	s.cleanupType1Artifacts(ns, wantedConf, wantedImg,
		[]string{fmt.Sprintf("omarchy-%s-*.conf", ns), fmt.Sprintf("omarchy-%s-*.conf.*", ns)},
		true, true)
	s.gcImages()
	return nil
}
