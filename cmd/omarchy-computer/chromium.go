package main

import (
	"bytes"
	"errors"
	"io"
	"io/fs"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"
)

// The browsers that can be driven, by the desktop entry that makes each the person's default.
var browsers = []struct{ entry, program string }{
	{"chromium.desktop", "chromium"}, {"google-chrome.desktop", "google-chrome-stable"}, {"brave-browser.desktop", "brave"},
	{"brave-origin.desktop", "brave-origin"}, {"microsoft-edge.desktop", "microsoft-edge-stable"},
}

// A hidden Chromium otherwise stops its pages, and only an instance of its own lands on the agent's workspace.
// The keyring answers on the person's bus, not on an agent desktop's own bus, and a page waits for it before it loads.
var chromiumFlags = []string{"--force-renderer-accessibility", "--disable-renderer-backgrounding",
	"--disable-backgrounding-occluded-windows", "--disable-background-timer-throttling", "--no-first-run",
	"--password-store=basic"}

// under is a path in the directory a variable names, or where it does not, in one of the person's home.
func under(variable, home string, path ...string) string {
	base := os.Getenv(variable)
	if base == "" {
		base = filepath.Join(os.Getenv("HOME"), home)
	}
	return filepath.Join(append([]string{base}, path...)...)
}

// home is the directory of the pipe and the socket, which only this user can open.
func home() (string, error) {
	base := hostRuntimeDir()
	dir := filepath.Join(base, "omarchy-browser")
	if s := sessionID(); s != "" {
		dir = filepath.Join(dir, s)
	}
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return "", err
	}
	at, err := os.Lstat(dir)
	if err != nil {
		return "", err
	}
	if !at.IsDir() || at.Sys().(*syscall.Stat_t).Uid != uint32(os.Getuid()) {
		return "", fail("%s is not a directory of this user's", dir)
	}
	return dir, os.Chmod(dir, 0o700)
}

func profileKey(program string) string {
	if program == "chromium" {
		return "browser"
	}
	return "browser-" + program
}

// profile is the base profile for a browser: none can read the sign-ins another encrypted.
func profile(program string) string {
	return under("XDG_STATE_HOME", ".local/state", "omarchy", profileKey(program))
}

// sessionProfile is the profile this agent session uses: its own copy when running under an agent session, or the
// shared base profile for a person.
func sessionProfile(program string) string {
	if s := sessionID(); s != "" {
		return under("XDG_STATE_HOME", ".local/state", "omarchy", "browser-sessions", s, profileKey(program))
	}
	return profile(program)
}

func skipSeedEntry(name string) bool {
	return name == "Local State" || name == "Sessions" || name == "Crashpad" ||
		strings.HasPrefix(name, "Singleton") || strings.HasSuffix(name, "Cache")
}

// seedSessionProfile starts this agent session's browser profile from the person's signed-in agent profile (using
// reflinks where the filesystem supports them), skipping Local State and caches so parallel browsers never hang on
// their first page.
func seedSessionProfile(program string) error {
	if sessionID() == "" {
		return nil
	}
	src, dst := profile(program), sessionProfile(program)
	if exists(dst) || !exists(src) {
		return nil
	}
	if err := os.MkdirAll(filepath.Dir(dst), 0o700); err != nil {
		return err
	}
	part := dst + ".part." + strconv.Itoa(os.Getpid())
	os.RemoveAll(part)
	cpPath, _ := exec.LookPath("cp")
	err := filepath.WalkDir(src, func(path string, d fs.DirEntry, err error) error {
		if err != nil {
			return nil
		}
		rel, err := filepath.Rel(src, path)
		if err != nil {
			return err
		}
		if rel != "." && skipSeedEntry(d.Name()) {
			if d.IsDir() {
				return filepath.SkipDir
			}
			return nil
		}
		target := filepath.Join(part, rel)
		if d.IsDir() {
			return os.MkdirAll(target, 0o700)
		}
		if d.Type()&fs.ModeSymlink != 0 {
			if link, err := os.Readlink(path); err == nil {
				_ = os.Symlink(link, target)
			}
			return nil
		}
		if !d.Type().IsRegular() {
			return nil
		}
		if cpPath != "" {
			if exec.Command(cpPath, "--reflink=auto", "--preserve=mode", path, target).Run() == nil {
				return nil
			}
		}
		in, err := os.Open(path)
		if err != nil {
			return nil
		}
		defer in.Close()
		out, err := os.OpenFile(target, os.O_WRONLY|os.O_CREATE|os.O_TRUNC, 0o600)
		if err != nil {
			return err
		}
		_, cpErr := io.Copy(out, in)
		return errors.Join(cpErr, out.Close())
	})
	if err != nil {
		os.RemoveAll(part)
		return err
	}
	if err := os.Rename(part, dst); err != nil {
		os.RemoveAll(part)
		if exists(dst) {
			return nil
		}
		return err
	}
	return nil
}

func installed(program string) bool {
	_, err := exec.LookPath(program)
	return err == nil
}

func exists(path string) bool {
	_, err := os.Stat(path)
	return err == nil
}

// adopt keeps the sign-ins of when every browser had the one profile, which was Chromium's wherever that is installed. It
// is copied, as nothing in it says whose it is: a Chromium that is installed again finds its own as it was.
func adopt(program string) error {
	all := []string{"chromium", "google-chrome-stable", "brave"}
	first := slices.IndexFunc(all, installed)
	if first < 0 || all[first] != program || !exists(profile("chromium")) || exists(profile(program)) {
		return nil
	}
	part := profile(program) + ".part"
	if exec.Command("cp", "-aT", "--reflink=auto", profile("chromium"), part).Run() != nil {
		return fail("The sign-ins of the agent's browser could not be copied to %s: is the disk full?", part)
	}
	return os.Rename(part, profile(program))
}

// binary is the person's default browser, or where it cannot be driven, as with Firefox, the first installed that can.
func binary() (string, error) {
	preferred, _ := output(5*time.Second, "", "omarchy-cmd-default-browser")
	for _, b := range browsers {
		if b.entry == preferred && installed(b.program) {
			return b.program, nil
		}
	}
	for _, b := range browsers {
		if installed(b.program) {
			return b.program, nil
		}
	}
	return "", fail("No Chrome, Chromium, Brave or Edge is installed for the agent's browser")
}

var featuresFlag = regexp.MustCompile(`(?m)^--disable-features=(\S+)`)

// disabledFeatures is the File System Access pickers, joined to the features the browser's flags file disables: Chromium
// keeps only the last --disable-features, and ours comes after the file's. Without the pickers, a page asks for a file
// through a file field, whose chooser is held.
func disabledFeatures(program string) string {
	if strings.HasPrefix(program, "google-chrome") {
		program = "chrome"
	}
	flags, _ := os.ReadFile(under("XDG_CONFIG_HOME", ".config", program+"-flags.conf"))
	ours := "FileSystemAccessLocal"
	if all := featuresFlag.FindAllSubmatch(flags, -1); all != nil {
		ours = string(all[len(all)-1][1]) + "," + ours
	}
	return ours
}

// commandLine is the browser's, with its DevTools pipe on fds 3 and 4 opened from the FIFOs in dir.
func commandLine(program, dir string) []string {
	line := []string{"sh", "-c", `d=$0; exec "$@" 3<"$d/in" 4>"$d/out"`, dir, program, "--remote-debugging-pipe",
		"--user-data-dir=" + sessionProfile(program), "--class=omarchy-browser", "--disable-features=" + disabledFeatures(program)}
	return append(append(line, chromiumFlags...), "about:blank")
}

func alive(pid int) bool {
	if errors.Is(syscall.Kill(pid, 0), syscall.ESRCH) {
		return false
	}
	stat, err := os.ReadFile("/proc/" + strconv.Itoa(pid) + "/stat")
	return err == nil && !bytes.HasPrefix(stat[bytes.LastIndex(stat, []byte(") "))+1:], []byte(" Z"))
}

// orphans are browsers of the agent's profiles still running with no helper, which no command could reach. A new browser
// on the same profile would only hand its launch to one of them.
func orphans() (found []int) {
	entries, _ := os.ReadDir("/proc")
	for _, entry := range entries {
		pid, err := strconv.Atoi(entry.Name())
		if err != nil {
			continue
		}
		at, err := os.Stat("/proc/" + entry.Name())
		if err != nil || at.Sys().(*syscall.Stat_t).Uid != uint32(os.Getuid()) {
			continue
		}
		line, _ := os.ReadFile("/proc/" + entry.Name() + "/cmdline")
		args := strings.Split(string(line), "\x00")
		ours := slices.ContainsFunc(browsers, func(b struct{ entry, program string }) bool {
			return slices.Contains(args, "--user-data-dir="+sessionProfile(b.program))
		})
		helper := slices.ContainsFunc(args, func(arg string) bool { return strings.HasPrefix(arg, "--type=") })
		if ours && !helper && slices.Contains(args, "--remote-debugging-pipe") {
			found = append(found, pid)
		}
	}
	return found
}

func endOrphans(wait time.Duration) {
	pids := orphans()
	for _, pid := range pids {
		syscall.Kill(pid, syscall.SIGTERM)
	}
	for deadline := time.Now().Add(wait); len(pids) > 0 && time.Now().Before(deadline); time.Sleep(50 * time.Millisecond) {
		pids = slices.DeleteFunc(pids, func(pid int) bool { return !alive(pid) })
	}
	for _, pid := range pids {
		syscall.Kill(pid, syscall.SIGKILL)
	}
}
