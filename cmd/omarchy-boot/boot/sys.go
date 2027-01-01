// Package boot implements Omarchy's systemd-boot image management (omarchy-boot-sync)
// and Limine-to-systemd-boot migration/installation (omarchy-boot-switch).
package boot

import (
	"bytes"
	"cmp"
	"crypto/sha256"
	"crypto/x509"
	"encoding/hex"
	"encoding/pem"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"runtime"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const (
	// LoaderGUID is systemd-boot's EFI variable vendor GUID.
	LoaderGUID = "4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"

	// DefaultCASHA256 is the pinned SHA-256 fingerprint of the Omarchy Secure Boot Root CA (DER).
	DefaultCASHA256 = "b9b3aef73dd1b80336f2ecd768a96d7697decbc1e22e23c6f9311c069c997307"

	// UKIFormat is bumped when the published UKI layout changes so images get rebuilt.
	UKIFormat = 4

	// SecureBootCapabilityMarker ensures older or newer omarchy-boot-sync restore-stage
	// checks recognize this binary as supporting Secure Boot Type 1 publishing.
	SecureBootCapabilityMarker = "effective_secure_boot"
)

// CmdResult holds the captured result of running an external command.
type CmdResult struct {
	Stdout   string
	Stderr   string
	ExitCode int
	Err      error
}

// Runner abstracts external command execution and host queries so all boot logic
// can be unit-tested without root privileges or real hardware.
type Runner interface {
	Run(name string, args ...string) CmdResult
	RunWithEnv(env []string, name string, args ...string) CmdResult
	RunAttached(stdin io.Reader, stdout, stderr io.Writer, name string, args ...string) int
	LookPath(name string) (string, error)
	Geteuid() int
	Getpagesize() int
	Now() time.Time
}

// OSRunner executes commands against the real operating system.
type OSRunner struct{}

func (OSRunner) Run(name string, args ...string) CmdResult {
	return (OSRunner{}).RunWithEnv(nil, name, args...)
}

func (OSRunner) RunWithEnv(env []string, name string, args ...string) CmdResult {
	cmd := exec.Command(name, args...)
	if len(env) > 0 {
		cmd.Env = append(os.Environ(), env...)
	}
	var outBuf, errBuf bytes.Buffer
	cmd.Stdout = &outBuf
	cmd.Stderr = &errBuf
	err := cmd.Run()
	code := 0
	if err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			if ws, ok := exitErr.Sys().(syscall.WaitStatus); ok && ws.Signaled() {
				code = 128 + int(ws.Signal())
			} else {
				code = exitErr.ExitCode()
			}
		} else {
			code = 127
		}
	}
	return CmdResult{
		Stdout:   outBuf.String(),
		Stderr:   errBuf.String(),
		ExitCode: code,
		Err:      err,
	}
}

func (OSRunner) RunAttached(stdin io.Reader, stdout, stderr io.Writer, name string, args ...string) int {
	cmd := exec.Command(name, args...)
	cmd.Stdin = stdin
	cmd.Stdout = stdout
	cmd.Stderr = stderr
	if err := cmd.Run(); err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			if ws, ok := exitErr.Sys().(syscall.WaitStatus); ok && ws.Signaled() {
				return 128 + int(ws.Signal())
			}
			return exitErr.ExitCode()
		}
		if stderr != nil {
			fmt.Fprintln(stderr, err)
		}
		return 1
	}
	return 0
}

func (OSRunner) LookPath(name string) (string, error) { return exec.LookPath(name) }
func (OSRunner) Geteuid() int                         { return os.Geteuid() }
func (OSRunner) Getpagesize() int                     { return os.Getpagesize() }
func (OSRunner) Now() time.Time                       { return time.Now() }

// envOr returns os.Getenv(key) if non-empty, else fallback.
func envOr(key, fallback string) string {
	return cmp.Or(os.Getenv(key), fallback)
}

// resolvePartitions determines (ESP, BOOT) from OMARCHY_BOOT_ESP/XBOOTLDR or
// omarchy-boot-partitions. On failure, errMsg holds any diagnostic output.
func resolvePartitions(r Runner) (esp, bootPart, errMsg, rawStderr string) {
	if esp = os.Getenv("OMARCHY_BOOT_ESP"); esp != "" {
		return esp, cmp.Or(os.Getenv("OMARCHY_BOOT_XBOOTLDR"), esp), "", ""
	}
	res := r.Run("omarchy-boot-partitions")
	if res.Err != nil {
		msg := strings.TrimSpace(res.Stdout + res.Stderr)
		if msg == "" {
			msg = "omarchy-boot-partitions failed"
		}
		return "", "", msg, res.Stderr
	}
	line := strings.TrimSpace(res.Stdout)
	if e, b, ok := strings.Cut(line, "\t"); ok {
		return e, b, "", ""
	}
	return line, line, "", ""
}

// --- KEY=value state files ----------------------------------------------------

// KVGet reads the last value for key in a KEY=value file.
// Returns ("", nil) when the file does not exist or the key is absent;
// any other read error is returned to the caller.
func KVGet(file, key string) (string, error) {
	raw, err := os.ReadFile(file)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return "", nil
		}
		return "", err
	}
	prefix := key + "="
	val := ""
	for line := range strings.Lines(string(raw)) {
		line = strings.TrimSuffix(line, "\n")
		if strings.HasPrefix(line, prefix) {
			val = strings.TrimPrefix(line, prefix)
		}
	}
	return val, nil
}

// KVSet atomically updates key=value in a KEY=value file (mode 0644, fsynced).
// A short per-file flock (<file>.lock) serializes concurrent read-modify-write
// callers (such as switch and sync sharing state). Only os.ErrNotExist is
// treated as an absent file; any other read error aborts without overwriting
// existing state.
func KVSet(file, key, value string) error {
	if err := os.MkdirAll(filepath.Dir(file), 0o755); err != nil {
		return err
	}
	lock, err := AcquireLock(file+".lock", 30*time.Second)
	if err != nil {
		return err
	}
	defer lock.Close()

	prefix := key + "="
	var buf bytes.Buffer
	raw, err := os.ReadFile(file)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if err == nil {
		for line := range strings.Lines(string(raw)) {
			trimmed := strings.TrimSuffix(line, "\n")
			if !strings.HasPrefix(trimmed, prefix) {
				buf.WriteString(trimmed)
				buf.WriteByte('\n')
			}
		}
	}
	fmt.Fprintf(&buf, "%s=%s\n", key, value)
	return WriteFileAtomic(file, buf.Bytes(), 0o644)
}

// WriteFileAtomic writes data to a sibling temp file, fsyncs it, renames over path,
// and fsyncs the parent directory.
func WriteFileAtomic(path string, data []byte, mode os.FileMode) error {
	dir := filepath.Dir(path)
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return err
	}
	tmp, err := os.CreateTemp(dir, filepath.Base(path)+".new.*")
	if err != nil {
		return err
	}
	tmpName := tmp.Name()
	success := false
	defer func() {
		if !success {
			os.Remove(tmpName)
		}
	}()
	if _, err := tmp.Write(data); err != nil {
		tmp.Close()
		return err
	}
	if err := tmp.Chmod(mode); err != nil {
		tmp.Close()
		return err
	}
	if err := tmp.Sync(); err != nil {
		tmp.Close()
		return err
	}
	if err := tmp.Close(); err != nil {
		return err
	}
	if err := renameFile(tmpName, path); err != nil {
		return err
	}
	success = true
	return syncPath(dir)
}

// renameFile is os.Rename, swappable in tests to simulate pre-rename failures.
var renameFile = os.Rename

// WriteFileAtomicIfChanged writes data atomically only if path doesn't already
// have identical contents. Returns true if the file was written.
func WriteFileAtomicIfChanged(path string, data []byte, mode os.FileMode) (bool, error) {
	old, err := os.ReadFile(path)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return false, err
	}
	if err == nil && bytes.Equal(old, data) {
		return false, nil
	}
	return true, WriteFileAtomic(path, data, mode)
}

// syncPath fsyncs a file or directory and returns any error.
var syncPath = syncPathOS

func syncPathOS(path string) error {
	f, err := os.Open(path)
	if err != nil {
		return err
	}
	syncErr := f.Sync()
	closeErr := f.Close()
	if syncErr != nil {
		return syncErr
	}
	return closeErr
}

// syncTree fsyncs every file and directory under root, matching find -exec sync.
func syncTree(root string) error {
	return filepath.WalkDir(root, func(p string, d os.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if d.Type()&os.ModeSymlink != 0 {
			return nil
		}
		return syncPath(p)
	})
}

// AtomicSymlink atomically replaces dst with a symlink pointing to target.
func AtomicSymlink(target, dst string) error {
	dir := filepath.Dir(dst)
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return err
	}
	tmp := filepath.Join(dir, "."+filepath.Base(dst)+".new")
	_ = os.Remove(tmp)
	if err := os.Symlink(target, tmp); err != nil {
		return err
	}
	if err := os.Rename(tmp, dst); err != nil {
		_ = os.Remove(tmp)
		return err
	}
	return syncPath(dir)
}

// globVisible matches pattern like filepath.Glob but excludes hidden dotfiles
// (entries whose basename begins with '.'), matching Bash's default globbing.
func globVisible(pattern string) ([]string, error) {
	matches, err := filepath.Glob(pattern)
	if err != nil {
		return nil, err
	}
	out := matches[:0]
	for _, m := range matches {
		if strings.HasPrefix(filepath.Base(m), ".") {
			continue
		}
		out = append(out, m)
	}
	return out, nil
}

// sameDevice reports whether two device paths refer to the same block device.
func sameDevice(a, b string) bool {
	if a == "" || b == "" {
		return false
	}
	if a == b {
		return true
	}
	ra, ea := filepath.EvalSymlinks(a)
	rb, eb := filepath.EvalSymlinks(b)
	return ea == nil && eb == nil && ra == rb
}

// validateTopMount verifies that top is already mounted as the btrfs top-level
// subvolume (FSROOT=/, subvolid=5) of expectedDevice.
func validateTopMount(r Runner, top, expectedDevice string) error {
	res := r.Run("findmnt", "-n", "-o", "FSTYPE,SOURCE,FSROOT,OPTIONS", "--mountpoint", top)
	if res.Err != nil || res.ExitCode != 0 {
		return fmt.Errorf("could not verify existing mount at %s", top)
	}
	lines := strings.Split(strings.TrimSpace(res.Stdout), "\n")
	if len(lines) != 1 || strings.TrimSpace(lines[0]) == "" {
		return fmt.Errorf("unexpected mount table for %s", top)
	}
	fields := strings.Fields(lines[0])
	if len(fields) < 3 {
		return fmt.Errorf("could not parse mount info for %s: %q", top, lines[0])
	}
	fstype := fields[0]
	actualDev, _, _ := strings.Cut(fields[1], "[")
	fsroot := fields[2]
	if fstype != "btrfs" {
		return fmt.Errorf("%s is mounted as %s, expected btrfs top level of %s", top, fstype, expectedDevice)
	}
	if !sameDevice(actualDev, expectedDevice) {
		return fmt.Errorf("%s is mounted from %s, expected %s", top, actualDev, expectedDevice)
	}
	if fsroot != "/" {
		return fmt.Errorf("%s is mounted at subvolume %s, expected btrfs top level (/)", top, fsroot)
	}
	if len(fields) >= 4 {
		for _, opt := range strings.Split(fields[3], ",") {
			if id, ok := strings.CutPrefix(opt, "subvolid="); ok && id != "5" {
				return fmt.Errorf("%s is mounted with subvolid=%s, expected subvolid=5", top, id)
			}
		}
	}
	return nil
}

// ensureTopMount ensures top is mounted as the btrfs top level (subvolid=5) of
// expectedDevice. Returns owned=true if this call created the mount, false if it
// reused a validated pre-existing mount.
func ensureTopMount(r Runner, top, expectedDevice string) (owned bool, err error) {
	if expectedDevice == "" {
		return false, errors.New("could not determine btrfs device for top-level mount")
	}
	if r.Run("mountpoint", "-q", top).ExitCode == 0 {
		if err := validateTopMount(r, top, expectedDevice); err != nil {
			return false, err
		}
		return false, nil
	}
	if err := os.MkdirAll(top, 0o755); err != nil {
		return false, err
	}
	if res := r.Run("mount", "-t", "btrfs", "-o", "subvolid=5", expectedDevice, top); res.Err != nil {
		return false, fmt.Errorf("could not mount the btrfs top level of %s", expectedDevice)
	}
	return true, nil
}

// AcquireLock acquires an exclusive flock on lockPath, waiting up to timeout.
// Caller must close the returned file (via defer) to release the lock.
func AcquireLock(lockPath string, timeout time.Duration) (*os.File, error) {
	if err := os.MkdirAll(filepath.Dir(lockPath), 0o755); err != nil {
		return nil, err
	}
	f, err := os.OpenFile(lockPath, os.O_CREATE|os.O_WRONLY, 0o644)
	if err != nil {
		return nil, err
	}
	deadline := time.Now().Add(timeout)
	for {
		err = syscall.Flock(int(f.Fd()), syscall.LOCK_EX|syscall.LOCK_NB)
		if err == nil {
			return f, nil
		}
		if errors.Is(err, syscall.EINTR) {
			continue
		}
		if !errors.Is(err, syscall.EWOULDBLOCK) {
			f.Close()
			return nil, err
		}
		if time.Now().After(deadline) {
			f.Close()
			return nil, errors.New("another boot image update is still running")
		}
		time.Sleep(25 * time.Millisecond)
	}
}

// ReadEFIVarString reads a UTF-16LE systemd-boot EFI variable (skipping the 4-byte
// attributes header and stripping NUL bytes).
func ReadEFIVarString(efivarsDir, name string) string {
	path := filepath.Join(efivarsDir, name+"-"+LoaderGUID)
	raw, err := os.ReadFile(path)
	if err != nil || len(raw) <= 4 {
		return ""
	}
	return string(bytes.ReplaceAll(raw[4:], []byte{0}, nil))
}

// SHA256File returns the lowercase hex SHA-256 digest of a file.
func SHA256File(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer f.Close()
	h := sha256.New()
	if _, err := io.Copy(h, f); err != nil {
		return "", err
	}
	return hex.EncodeToString(h.Sum(nil)), nil
}

// CopyFile copies src to dst with mode, fsyncing dst and its parent dir.
func CopyFile(src, dst string, mode os.FileMode) error {
	in, err := os.Open(src)
	if err != nil {
		return err
	}
	defer in.Close()
	if err := os.MkdirAll(filepath.Dir(dst), 0o755); err != nil {
		return err
	}
	tmp := dst + ".new"
	out, err := os.OpenFile(tmp, os.O_CREATE|os.O_WRONLY|os.O_TRUNC, mode)
	if err != nil {
		return err
	}
	ok := false
	defer func() {
		if !ok {
			os.Remove(tmp)
		}
	}()
	if _, err := io.Copy(out, in); err != nil {
		out.Close()
		return err
	}
	if err := out.Chmod(mode); err != nil {
		out.Close()
		return err
	}
	if err := out.Sync(); err != nil {
		out.Close()
		return err
	}
	if err := out.Close(); err != nil {
		return err
	}
	if err := os.Rename(tmp, dst); err != nil {
		return err
	}
	ok = true
	return syncPath(filepath.Dir(dst))
}

// CopyDir recursively copies a directory tree preserving permissions and symlinks.
func CopyDir(src, dst string) error {
	info, err := os.Lstat(src)
	if err != nil {
		return err
	}
	if info.Mode()&os.ModeSymlink != 0 {
		target, err := os.Readlink(src)
		if err != nil {
			return err
		}
		return os.Symlink(target, dst)
	}
	if !info.IsDir() {
		raw, err := os.ReadFile(src)
		if err != nil {
			return err
		}
		if err := os.MkdirAll(filepath.Dir(dst), 0o755); err != nil {
			return err
		}
		return os.WriteFile(dst, raw, info.Mode().Perm())
	}
	if err := os.MkdirAll(dst, info.Mode().Perm()); err != nil {
		return err
	}
	entries, err := os.ReadDir(src)
	if err != nil {
		return err
	}
	for _, e := range entries {
		if err := CopyDir(filepath.Join(src, e.Name()), filepath.Join(dst, e.Name())); err != nil {
			return err
		}
	}
	return nil
}

// FilesEqual reports whether two regular files have identical contents.
func FilesEqual(a, b string) bool {
	ia, err := os.Stat(a)
	if err != nil || !ia.Mode().IsRegular() {
		return false
	}
	ib, err := os.Stat(b)
	if err != nil || !ib.Mode().IsRegular() || ia.Size() != ib.Size() {
		return false
	}
	ra, err := os.ReadFile(a)
	if err != nil {
		return false
	}
	rb, err := os.ReadFile(b)
	if err != nil {
		return false
	}
	return bytes.Equal(ra, rb)
}

// statFileNonEmpty distinguishes missing/empty files (false, nil) from I/O or
// permission errors (false, err).
func statFileNonEmpty(path string) (bool, error) {
	info, err := os.Stat(path)
	if err != nil {
		if isMissingOrInvalidPathErr(err) {
			return false, nil
		}
		return false, err
	}
	return info.Size() > 0, nil
}

// FileNonEmpty reports whether path exists and has size > 0.
func FileNonEmpty(path string) bool {
	ok, err := statFileNonEmpty(path)
	return err == nil && ok
}

// FileExists reports whether path exists (following symlinks).
func FileExists(path string) bool {
	_, err := os.Stat(path)
	return err == nil
}

// IsRegularFile reports whether path exists and is a regular file (following symlinks).
func IsRegularFile(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.Mode().IsRegular()
}

// IsDir reports whether path exists and is a directory (following symlinks).
func IsDir(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.IsDir()
}

// IsSymlink reports whether path is a symbolic link.
func IsSymlink(path string) bool {
	info, err := os.Lstat(path)
	return err == nil && info.Mode()&os.ModeSymlink != 0
}

// FileContainsPattern reports whether a file's raw bytes match re.
func FileContainsPattern(path string, re *regexp.Regexp) bool {
	raw, err := os.ReadFile(path)
	if err != nil {
		return false
	}
	return re.Match(raw)
}

// AvailBytes queries available bytes on dir via `df --output=avail -B1 <dir>` so
// tests stubbing df in PATH work identically to production.
func AvailBytes(r Runner, dir string) (int64, error) {
	res := r.Run("df", "--output=avail", "-B1", dir)
	if res.Err != nil {
		return 0, res.Err
	}
	lines := strings.Split(strings.TrimSpace(res.Stdout), "\n")
	if len(lines) == 0 {
		return 0, errors.New("df returned no output")
	}
	val, err := strconv.ParseInt(strings.TrimSpace(lines[len(lines)-1]), 10, 64)
	if err != nil {
		return 0, err
	}
	return val, nil
}

// VerifyCACertPEM validates that caPEM parses as an X.509 certificate whose DER
// bytes match the pinned 64-char lowercase hex SHA-256 digest.
var hex64Re = regexp.MustCompile(`^[0-9a-f]{64}$`)

func VerifyCACertPEM(caPEM, expectedSHA256 string) bool {
	if !hex64Re.MatchString(expectedSHA256) {
		return false
	}
	raw, err := os.ReadFile(caPEM)
	if err != nil {
		return false
	}
	block, _ := pem.Decode(raw)
	if block == nil {
		return false
	}
	cert, err := x509.ParseCertificate(block.Bytes)
	if err != nil {
		return false
	}
	sum := sha256.Sum256(cert.Raw)
	return hex.EncodeToString(sum[:]) == expectedSHA256
}

// CmdPresent checks whether cmd is available via omarchy-cmd-present.
func CmdPresent(r Runner, cmd string) bool {
	return r.Run("omarchy-cmd-present", cmd).ExitCode == 0
}

// IsAarch64 reports whether the machine is aarch64 via omarchy-hw-aarch64.
// Falls back to runtime.GOARCH only if omarchy-hw-aarch64 is not on PATH so
// an aarch64 host can never silently publish x64 boot artefacts.
func IsAarch64(r Runner) bool {
	res := r.Run("omarchy-hw-aarch64")
	if errors.Is(res.Err, exec.ErrNotFound) {
		return runtime.GOARCH == "arm64"
	}
	return res.ExitCode == 0
}

// SwapHoldsHibernationImage checks whether <top>/@/swap/swapfile holds a hibernation
// image rather than a clean SWAPSPACE2 header at pageSize-10. Missing swapfiles
// return (false, nil); open/read errors return an error so callers never skip
// the hibernation guard on an unreadable swapfile.
func SwapHoldsHibernationImage(swapfile string, pageSize int) (bool, error) {
	f, err := os.Open(swapfile)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return false, nil
		}
		return false, err
	}
	defer f.Close()
	if pageSize < 10 {
		return false, fmt.Errorf("invalid page size %d", pageSize)
	}
	buf := make([]byte, 10)
	n, err := f.ReadAt(buf, int64(pageSize-10))
	if err != nil && !errors.Is(err, io.EOF) {
		return false, err
	}
	magic := string(bytes.ReplaceAll(buf[:n], []byte{0}, nil))
	return magic != "SWAPSPACE2", nil
}
