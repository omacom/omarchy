// omarchy-theme is the multi-call binary for Omarchy's theme engine.
// It dispatches either by argv[0] symlink name (e.g. omarchy-theme-color,
// omarchy-theme-set) or by subcommand (e.g. omarchy-theme color).
package main

import (
	"cmp"
	"errors"
	"fmt"
	"io"
	"math/rand/v2"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"sync"
	"syscall"
)

type usageError string

func (e usageError) Error() string { return string(e) }

type exitError int

func (e exitError) Error() string { return "" }

// cmdIO carries explicit standard streams through folded command handlers so
// concurrent and detached batches never mutate process-wide os.Stdin/Stdout/Stderr.
type cmdIO struct {
	stdin  io.Reader
	stdout io.Writer
	stderr io.Writer
}

func defaultIO() cmdIO {
	return cmdIO{stdin: os.Stdin, stdout: os.Stdout, stderr: os.Stderr}
}

func (c cmdIO) stdinFile() *os.File {
	f, _ := c.stdin.(*os.File)
	return f
}

func (c cmdIO) withDefaults() cmdIO {
	if c.stdin == nil {
		c.stdin = os.Stdin
	}
	if c.stdout == nil {
		c.stdout = os.Stdout
	}
	if c.stderr == nil {
		c.stderr = os.Stderr
	}
	return c
}

type cmdFunc func(args []string, cio cmdIO) error

// commands is the single registry used for both CLI dispatch and folded
// command lookup during theme switches.
var commands map[string]cmdFunc

func init() {
	commands = map[string]cmdFunc{
		"color":                 cmdColor,
		"icon-palette":          cmdIconPalette,
		"templates":             cmdTemplates,
		"set-templates":         cmdTemplates,
		"set":                   cmdSet,
		"osc":                   cmdOSC,
		"logo-colors":           cmdLogoColors,
		"colors-from-alacritty": cmdColorsFromAlacritty,
		"glass":                 cmdSetGlass,
		"set-glass":             cmdSetGlass,
		"set-icons":             cmdSetIcons,
		"set-browser":           cmdSetBrowser,
		"set-tmux":              cmdSetTmux,
		"set-retroarch":         cmdSetRetroarch,
		"set-tiny":              cmdSetTiny,
		"set-foot":              cmdSetFoot,
		"set-gnome":             cmdSetGnome,
		"set-splash":            cmdSetSplash,
		"set-splash-icon":       cmdSetSplashIcon,
		"set-splash-colors":     cmdSetSplashColors,
		"set-splash-picture":    cmdSetSplashPicture,
		// Internal detached helpers spawned by omarchy-theme-set.
		"_detached-retint":   cmdDetachedRetint,
		"_cleanup-snapshots": cmdCleanupSnapshots,
	}
}

func main() {
	cmd, args := resolveDispatch(os.Args)
	if cmd == "" {
		fmt.Fprintln(os.Stderr, "Usage: omarchy-theme <color|icon-palette|templates|set|osc|logo-colors|colors-from-alacritty|set-glass|set-icons|set-browser|set-tmux|set-retroarch|set-tiny|set-foot|set-gnome|set-splash|set-splash-icon|set-splash-colors|set-splash-picture> [args...]")
		os.Exit(1)
	}

	err := dispatch(cmd, args, defaultIO())
	if err == nil {
		return
	}
	var code exitError
	if errors.As(err, &code) {
		os.Exit(int(code))
	}
	var wrong usageError
	if errors.As(err, &wrong) {
		if wrong != "" {
			fmt.Fprintln(os.Stderr, wrong)
		}
		os.Exit(1)
	}
	if err.Error() != "" {
		fmt.Fprintln(os.Stderr, err)
	}
	os.Exit(1)
}

func resolveDispatch(argv []string) (string, []string) {
	if len(argv) == 0 {
		return "", nil
	}
	base := filepath.Base(argv[0])
	if base != "omarchy-theme-core" {
		if sub, ok := strings.CutPrefix(base, "omarchy-theme-"); ok && sub != "" {
			return sub, argv[1:]
		}
	}
	if len(argv) < 2 {
		return "", nil
	}
	return argv[1], argv[2:]
}

func dispatch(cmd string, args []string, cio cmdIO) error {
	fn, ok := commands[cmd]
	if !ok {
		return usageError("omarchy-theme: unknown command '" + cmd + "'")
	}
	return fn(args, cio.withDefaults())
}

func foldedCommandFunc(name string) cmdFunc {
	if sub, ok := strings.CutPrefix(name, "omarchy-theme-"); ok {
		return commands[sub]
	}
	return nil
}

// Environment and path helpers read live env so unit tests can override HOME/XDG/OMARCHY_PATH.

func homeDir() string     { return os.Getenv("HOME") }
func omarchyPath() string { return os.Getenv("OMARCHY_PATH") }

func xdgStateHome() string {
	return cmp.Or(os.Getenv("XDG_STATE_HOME"), filepath.Join(homeDir(), ".local/state"))
}

func xdgConfigHome() string {
	return cmp.Or(os.Getenv("XDG_CONFIG_HOME"), filepath.Join(homeDir(), ".config"))
}

func xdgDataHome() string {
	return cmp.Or(os.Getenv("XDG_DATA_HOME"), filepath.Join(homeDir(), ".local/share"))
}

// runtimeDir returns XDG_RUNTIME_DIR when set, falling back to /tmp so lock
// paths match cooperating shell scripts (${XDG_RUNTIME_DIR:-/tmp}/...).
func runtimeDir() string {
	return cmp.Or(os.Getenv("XDG_RUNTIME_DIR"), "/tmp")
}

func currentStateDir() string {
	return filepath.Join(homeDir(), ".local/state/omarchy/current")
}

func currentThemeDir() string {
	return filepath.Join(currentStateDir(), "theme")
}

func nextThemeDir() string {
	return filepath.Join(currentStateDir(), "next-theme")
}

func isRegularFile(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.Mode().IsRegular()
}

func isDir(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.IsDir()
}

func isSymlink(path string) bool {
	info, err := os.Lstat(path)
	return err == nil && info.Mode()&os.ModeSymlink != 0
}

func fileExists(path string) bool {
	_, err := os.Stat(path)
	return err == nil
}

// acquireFlock opens path and acquires an exclusive advisory flock, retrying on EINTR.
func acquireFlock(path string) (*os.File, error) {
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		return nil, err
	}
	f, err := os.OpenFile(path, os.O_CREATE|os.O_WRONLY, 0o644)
	if err != nil {
		return nil, err
	}
	for {
		err = syscall.Flock(int(f.Fd()), syscall.LOCK_EX)
		if err != syscall.EINTR {
			break
		}
	}
	if err != nil {
		f.Close()
		return nil, err
	}
	return f, nil
}

func releaseFlock(f *os.File) {
	if f == nil {
		return
	}
	syscall.Flock(int(f.Fd()), syscall.LOCK_UN)
	f.Close()
}

// lookPathIn locates an executable named file in an explicit colon-separated
// PATH without mutating process-wide os.Getenv("PATH").
func lookPathIn(file, pathEnv string) (string, error) {
	if strings.Contains(file, "/") {
		if isExecutableFile(file) {
			return file, nil
		}
		return "", &exec.Error{Name: file, Err: exec.ErrNotFound}
	}
	for dir := range strings.SplitSeq(pathEnv, string(os.PathListSeparator)) {
		if dir == "" {
			dir = "."
		}
		candidate := filepath.Join(dir, file)
		if isExecutableFile(candidate) {
			return candidate, nil
		}
	}
	return "", &exec.Error{Name: file, Err: exec.ErrNotFound}
}

func isExecutableFile(path string) bool {
	info, err := os.Stat(path)
	return err == nil && !info.IsDir() && info.Mode()&0o111 != 0
}

func isSameExecutable(path string) bool {
	exe, err := os.Executable()
	if err != nil {
		return false
	}
	exeInfo, err := os.Stat(exe)
	if err != nil {
		return false
	}
	cmdInfo, err := os.Stat(path)
	if err != nil {
		return false
	}
	return os.SameFile(exeInfo, cmdInfo)
}

// isCoreWrapper reports whether path is one of the thin bin/omarchy-theme-*
// wrapper scripts that only execs omarchy-theme-core for the same subcommand.
func isCoreWrapper(path, name string) bool {
	sub, ok := strings.CutPrefix(name, "omarchy-theme-")
	if !ok || sub == "" {
		return false
	}
	info, err := os.Stat(path)
	if err != nil || !info.Mode().IsRegular() || info.Size() > 4096 {
		return false
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return false
	}
	want := `exec omarchy-theme-core ` + sub + ` "$@"`
	execLine := ""
	for line := range strings.Lines(string(data)) {
		trimmed := strings.TrimSpace(line)
		if trimmed == "" || strings.HasPrefix(trimmed, "#") {
			continue
		}
		if execLine != "" {
			return false
		}
		execLine = trimmed
	}
	return execLine == want
}

// resolveSelfOrExternal reports whether name on pathEnv should run in-process
// (when it resolves to this binary, one of its thin bin/ wrappers, or is absent
// when invoked standalone) or as an external override at extPath.
func resolveSelfOrExternal(name, pathEnv string) (extPath string, useSelf bool) {
	found, err := lookPathIn(name, pathEnv)
	if err != nil {
		if errors.Is(err, exec.ErrNotFound) {
			return "", true
		}
		return "", false
	}
	if isSameExecutable(found) || isCoreWrapper(found, name) {
		return "", true
	}
	return found, false
}

// replaceEnv returns a copy of environ with key=val replaced or appended.
func replaceEnv(environ []string, key, val string) []string {
	prefix := key + "="
	out := make([]string, 0, len(environ)+1)
	replaced := false
	for _, entry := range environ {
		if strings.HasPrefix(entry, prefix) {
			if !replaced {
				out = append(out, prefix+val)
				replaced = true
			}
			continue
		}
		out = append(out, entry)
	}
	if !replaced {
		out = append(out, prefix+val)
	}
	return out
}

// commandExitError translates a child process error into an exitError preserving
// its exit status (or 127/126 for exec lookup/permission errors).
func commandExitError(err error) error {
	if err == nil {
		return nil
	}
	var exitErr *exec.ExitError
	if errors.As(err, &exitErr) {
		code := exitErr.ExitCode()
		if code < 0 {
			if ws, ok := exitErr.Sys().(syscall.WaitStatus); ok && ws.Signaled() {
				code = 128 + int(ws.Signal())
			} else {
				code = 1
			}
		}
		return exitError(code)
	}
	if errors.Is(err, exec.ErrNotFound) {
		return exitError(127)
	}
	if errors.Is(err, os.ErrPermission) {
		return exitError(126)
	}
	return err
}

// runOrSelf invokes fn in-process when name resolves to this binary on PATH,
// otherwise runs the external command preserving I/O and exit status.
func runOrSelf(name string, args []string, fn cmdFunc, cio cmdIO) error {
	return runOrSelfIn(name, os.Getenv("PATH"), nil, args, fn, cio)
}

func runOrSelfIn(name, pathEnv string, env []string, args []string, fn cmdFunc, cio cmdIO) error {
	cio = cio.withDefaults()
	extPath, useSelf := resolveSelfOrExternal(name, pathEnv)
	if useSelf {
		return fn(args, cio)
	}
	if extPath == "" {
		extPath = name
	}
	cmd := exec.Command(extPath, args...)
	if env != nil {
		cmd.Env = env
	}
	cmd.Stdin = cio.stdin
	cmd.Stdout = cio.stdout
	cmd.Stderr = cio.stderr
	if err := cmd.Run(); err != nil {
		var exitErr *exec.ExitError
		if !errors.As(err, &exitErr) && cio.stderr != nil {
			fmt.Fprintln(cio.stderr, err)
		}
		return commandExitError(err)
	}
	return nil
}

// atomicPublishFile creates a sibling temporary file beside path, lets writeFn
// populate it, applies mode, and atomically renames it over path. On any error
// the temporary file is removed so destination files are never truncated.
func atomicPublishFile(path string, mode os.FileMode, requireMode bool, writeFn func(*os.File) error) (retErr error) {
	tmp, err := os.CreateTemp(filepath.Dir(path), "."+filepath.Base(path)+".*")
	if err != nil {
		return err
	}
	tmpName := tmp.Name()
	defer func() {
		if retErr != nil {
			os.Remove(tmpName)
		}
	}()
	if err := writeFn(tmp); err != nil {
		_ = tmp.Close()
		return err
	}
	if err := tmp.Close(); err != nil && !errors.Is(err, os.ErrClosed) {
		return err
	}
	if err := os.Chmod(tmpName, mode); err != nil && requireMode {
		return err
	}
	return os.Rename(tmpName, path)
}

// atomicWriteFile writes data to path via a sibling temp file and rename.
func atomicWriteFile(path string, data []byte, mode os.FileMode, requireMode bool) error {
	return atomicPublishFile(path, mode, requireMode, func(tmp *os.File) error {
		_, err := tmp.Write(data)
		return err
	})
}

// atomicSymlink atomically creates or replaces symlink link -> target using a
// sibling temporary symlink and rename, eliminating any missing-link window.
func atomicSymlink(target, link string) error {
	dir := filepath.Dir(link)
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return err
	}
	base := filepath.Base(link)
	for i := range 64 {
		tmp := filepath.Join(dir, fmt.Sprintf(".%s.link.%d.%x", base, os.Getpid(), rand.Uint64()+uint64(i)))
		err := os.Symlink(target, tmp)
		if errors.Is(err, os.ErrExist) {
			continue
		}
		if err != nil {
			return err
		}
		if err := os.Rename(tmp, link); err != nil {
			os.Remove(tmp)
			return err
		}
		return nil
	}
	return fmt.Errorf("atomicSymlink: failed to allocate temp link for %s", link)
}

// copyFile copies src to dst atomically via a sibling temporary file so failed
// copies never leave truncated destinations or write through destination symlinks.
// On Linux filesystems that support FICLONE (such as Btrfs/XFS), it clones the
// file copy-on-write and falls back to io.Copy on any clone failure.
func copyFile(src, dst string) error {
	return copyFileWithClone(src, dst, cloneFile)
}

func copyFileWithClone(src, dst string, cloneFn func(dst, src *os.File) error) error {
	in, err := os.Open(src)
	if err != nil {
		return err
	}
	defer in.Close()

	info, err := in.Stat()
	if err != nil {
		return err
	}
	return atomicPublishFile(dst, info.Mode().Perm(), true, func(out *os.File) error {
		if info.Size() == 0 {
			return nil
		}
		if cloneFn != nil {
			if err := cloneFn(out, in); err == nil {
				return nil
			}
			if _, err := in.Seek(0, io.SeekStart); err != nil {
				return err
			}
			if err := out.Truncate(0); err != nil {
				return err
			}
			if _, err := out.Seek(0, io.SeekStart); err != nil {
				return err
			}
		}
		_, err := io.Copy(out, in)
		return err
	})
}

// runParallelEach runs fn concurrently for every item and returns the first error.
func runParallelEach[T any](items []T, fn func(T) error) error {
	var (
		wg       sync.WaitGroup
		firstErr error
		errMu    sync.Mutex
	)
	for _, item := range items {
		wg.Go(func() {
			if err := fn(item); err != nil {
				errMu.Lock()
				if firstErr == nil {
					firstErr = err
				}
				errMu.Unlock()
			}
		})
	}
	wg.Wait()
	return firstErr
}

type lockedWriter struct {
	mu sync.Mutex
	w  io.Writer
}

func (l *lockedWriter) Write(p []byte) (int, error) {
	if l.w == nil {
		return len(p), nil
	}
	l.mu.Lock()
	defer l.mu.Unlock()
	return l.w.Write(p)
}
