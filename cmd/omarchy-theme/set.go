package main

import (
	"cmp"
	"context"
	"crypto/sha256"
	"encoding/base64"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math/rand/v2"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"runtime"
	"slices"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"time"
	"unicode"
	"unsafe"
)

var (
	reHTMLTags = regexp.MustCompile(`<[^>]+>`)
	reVideoExt = regexp.MustCompile(`(?i)\.(mp4|m4v|mov|webm|mkv|avi)$`)
	reMediaExt = regexp.MustCompile(`(?i)\.(jpg|jpeg|png|gif|bmp|webp|mp4|m4v|mov|webm|mkv|avi)$`)
)

var installedThemeDenied = map[string]bool{
	"alacritty.toml": true,
	"foot.ini":       true,
	"ghostty.conf":   true,
	"kitty.conf":     true,
	"vscode.json":    true,
}

var visibleThemeCommands = []string{
	"omarchy-theme-set-icons",
	"omarchy-restart-terminal",
	"omarchy-theme-set-foot",
	"omarchy-theme-set-tmux",
	"omarchy-restart-btop",
	"omarchy-restart-opencode",
	"omarchy-restart-helix",
	"omarchy-theme-set-hunk",
	"omarchy-theme-set-tiny",
	"omarchy-theme-set-cloud",
}

var otherThemeCommands = []string{
	"omarchy-theme-set-cursors",
	"omarchy-theme-set-layout",
	"omarchy-theme-set-gnome",
	"omarchy-theme-set-qt",
	"omarchy-theme-set-pi",
	"omarchy-theme-set-claude",
	"omarchy-theme-set-hermes",
	"omarchy-theme-set-t3code",
	"omarchy-theme-set-herdr-app",
	"omarchy-theme-set-browser",
	"omarchy-theme-set-splash",
	"omarchy-theme-set-vscode",
	"omarchy-theme-set-obsidian",
	"omarchy-theme-set-retroarch",
	"omarchy-theme-set-keyboard",
	"omarchy-theme-set-fcitx5",
}

func cmdSet(args []string, cio cmdIO) error {
	if len(args) != 1 || args[0] == "" {
		return usageError("Usage: omarchy-theme-set <theme-name>")
	}

	rawArg := args[0]
	userThemesPath := filepath.Join(homeDir(), ".config/omarchy/themes")
	omarchyThemesPath := filepath.Join(omarchyPath(), "themes")
	packagedThemesPath := cmp.Or(os.Getenv("OMARCHY_PACKAGED_THEMES_PATH"), "/usr/share/omarchy/themes")

	themeName := reHTMLTags.ReplaceAllString(rawArg, "")
	if !isDir(filepath.Join(omarchyThemesPath, themeName)) && !isDir(filepath.Join(userThemesPath, themeName)) {
		themeName = strings.ReplaceAll(strings.ToLower(themeName), " ", "-")
	}
	if themeName == "" || strings.HasPrefix(themeName, ".") || strings.Contains(themeName, "/") {
		fmt.Fprintf(cio.stdout, "Invalid theme name: %s\n", rawArg)
		return exitError(1)
	}
	if !isDir(filepath.Join(omarchyThemesPath, themeName)) && !isDir(filepath.Join(userThemesPath, themeName)) {
		fmt.Fprintf(cio.stdout, "Theme '%s' does not exist\n", themeName)
		return exitError(1)
	}

	headless := os.Getenv("OMARCHY_THEME_HEADLESS") == "1" || os.Getenv("OMARCHY_THEME_OFFLINE") == "1"
	skipBG := os.Getenv("OMARCHY_THEME_SKIP_BACKGROUND") == "1"

	currentTheme := currentThemeDir()
	currentNamePath := filepath.Join(currentStateDir(), "theme.name")
	nextTheme := nextThemeDir()
	currentBGLink := filepath.Join(currentStateDir(), "background")
	bgStatePath := filepath.Join(homeDir(), ".local/state/omarchy/theme-backgrounds")
	bgCachePath := filepath.Join(homeDir(), ".cache/omarchy/background-transitions")
	themeGenPath := filepath.Join(currentStateDir(), "theme.generation")
	lockPath := filepath.Join(runtimeDir(), "omarchy-theme-set.lock")

	lock, err := acquireFlock(lockPath)
	if err != nil {
		return err
	}
	lockHeld := true
	defer func() {
		if lockHeld {
			releaseFlock(lock)
		}
	}()

	if !headless && !skipBG {
		waitForThemeIntro("pending", "themeIntroBusy")
	}

	previousTheme := readTrimmed(currentNamePath)
	rememberCurrentThemeBackground(previousTheme, currentBGLink, bgStatePath)

	// Setup clean next-theme staging directory and discard it if we abort before swap.
	if err := os.RemoveAll(nextTheme); err != nil {
		return err
	}
	if err := os.MkdirAll(nextTheme, 0o755); err != nil {
		return err
	}
	swapped := false
	defer func() {
		if !swapped {
			_ = os.RemoveAll(nextTheme)
		}
	}()

	// Copy official theme first, then packaged backgrounds (--update=none), then user overlay.
	officialDir := filepath.Join(omarchyThemesPath, themeName)
	if err := copyOptionalDir(officialDir, nextTheme, copyPolicy{skipTopDots: true}); err != nil {
		return err
	}

	packagedBGs := filepath.Join(packagedThemesPath, themeName, "backgrounds")
	if err := copyOptionalDir(packagedBGs, filepath.Join(nextTheme, "backgrounds"), copyPolicy{noClobber: true}); err != nil {
		return err
	}

	userDir := filepath.Join(userThemesPath, themeName)
	fromRepo := themeCameFromARepo(userDir)
	stageUserDir := func(skip ...string) ([]string, []string, error) {
		if fromRepo {
			return stageInstalledTheme(userDir, nextTheme, skip, cio)
		}
		return nil, nil, copyOptionalDir(userDir, nextTheme, copyPolicy{skipTopDots: true, skip: skip})
	}

	// omarchy-theme-unpack writes what it checked to unpacked/, so no theme brings its own.
	ignored, ignoredStills, err := stageUserDir("unpacked")
	if err != nil {
		return err
	}
	if len(ignoredStills) > 0 {
		fmt.Fprintf(cio.stderr, "Not usable as images in %s:\n", userDir)
		for _, item := range ignoredStills {
			fmt.Fprintf(cio.stderr, "  %s\n", item)
		}
		fmt.Fprintln(cio.stderr, "A theme installed from a git repo can bring JPEG, PNG, GIF, BMP and WebP images, up to 16384 pixels a side and 256 MB decoded.")
	}
	if len(ignored) > 0 {
		quoted := make([]string, len(ignored))
		for i, name := range ignored {
			quoted[i] = quoteTerminalPath(name)
		}
		fmt.Fprintf(cio.stderr, "Ignored in %s: %s\n", userDir, strings.Join(quoted, " "))
		fmt.Fprintln(cio.stderr, "A theme installed from a git repo cannot supply Lua, a terminal config, or vscode.json. It can set those looks in theme.toml.")
	}

	if isRegularFile(filepath.Join(nextTheme, "theme.toml")) {
		ownToml := isRegularFile(filepath.Join(userDir, "theme.toml"))
		if err := unpackThemeToml(fromRepo && ownToml, cio); err != nil {
			return err
		}
		// What the user lays over an official theme.toml goes over what it says
		// too, except wallpapers, which are now picked for the mode.
		if !ownToml {
			if _, _, err := stageUserDir("unpacked", "backgrounds"); err != nil {
				return err
			}
		}
	}

	// Generate colors.toml from alacritty.toml if theme is missing colors.toml.
	if !isRegularFile(filepath.Join(nextTheme, "colors.toml")) && isRegularFile(filepath.Join(nextTheme, "alacritty.toml")) {
		if err := runOrSelf("omarchy-theme-colors-from-alacritty", []string{nextTheme}, cmdColorsFromAlacritty, cio); err != nil {
			return err
		}
	}

	// Generate a background from the theme's colors if none exists.
	if len(listBackgrounds(themeName, nextTheme)) == 0 {
		_ = exec.Command("omarchy-theme-bg-generate", nextTheme).Run()
	}

	// Prepare background transition / intro while the outgoing theme still exists.
	bg := bgTransitionParams{
		themeName:         themeName,
		previousTheme:     previousTheme,
		currentTheme:      currentTheme,
		nextTheme:         nextTheme,
		currentBGLink:     currentBGLink,
		bgStatePath:       bgStatePath,
		bgCachePath:       bgCachePath,
		bgTransitionSnaps: true,
	}
	bgHandedOff := false
	defer func() {
		if !bgHandedOff {
			bg.abort()
		}
	}()
	if !headless && !skipBG {
		if cbg, sbg, ok := chooseStagedThemeBackground(themeName, previousTheme, nextTheme, currentTheme, currentBGLink, bgStatePath); ok {
			bg.chosenBG = cbg
			curLink, _ := os.Readlink(currentBGLink)
			if (previousTheme != themeName || curLink != cbg) &&
				!isRegularFile(filepath.Join(homeDir(), ".local/state/omarchy/toggles/background-intros-off")) &&
				hyprctlAnimationsEnabled() {
				out, _ := exec.Command("omarchy-theme-bg-boot-intro", "--resolve-only", sbg).Output()
				bg.themeBGIntro = strings.TrimSpace(string(out))
			}

			if bg.themeBGIntro != "" || oweIntroPlaying() {
				bg.themeBGCover = true
				bg.oldBGSnapshot = snapshotCurrentBackground(currentBGLink, bgCachePath)
				if bg.themeBGIntro != "" {
					bg.introPrepareCmd = exec.Command("owe", "intro-prepare", bg.themeBGIntro)
					if err := bg.introPrepareCmd.Start(); err != nil {
						bg.introPrepareCmd = nil
					}
				}
				shellIPC("shell", "prepareThemeIntro", bg.oldBGSnapshot, devInode(nextTheme), "", "")
			} else if backgroundTransitionUsesSnapshots(currentBGLink, cbg) {
				bg.oldBGSnapshot = snapshotCurrentBackground(currentBGLink, bgCachePath)
				bg.preparedBG = cbg
				bg.preparedBGSnapshot = snapshotBackgroundPath(sbg, "next", bgCachePath)
				if bg.preparedBGSnapshot != "" {
					bg.bgPrepare = startBGPrepare(bg.preparedBGSnapshot)
				}
			} else {
				bg.bgTransitionSnaps = false
			}
		}
	}

	// Generate dynamic config templates.
	if err := runOrSelf("omarchy-theme-set-templates", nil, cmdTemplates, cio); err != nil {
		return err
	}

	if err := keepThemeFonts(nextTheme); err != nil {
		return err
	}

	if bg.themeBGCover {
		waitForThemeIntro("loading", "themeIntroCoverStatus", devInode(nextTheme))
	}

	// Publish the new generation BEFORE swapping the theme directory so any
	// stale detached retint worker sees the new generation immediately.
	// A token that could not be written proves nothing either way, so leave
	// appliedGen empty and let the retints run as if this switch were latest.
	appliedGen := fmt.Sprintf("%d-%d", os.Getpid(), time.Now().UnixNano())
	if err := atomicWriteFile(themeGenPath, []byte(appliedGen+"\n"), 0o644, true); err != nil {
		appliedGen = ""
	}

	// Atomically swap staged theme in as current.
	if err := swapDir(nextTheme, currentTheme); err != nil {
		return err
	}
	swapped = true

	if err := atomicWriteFile(currentNamePath, []byte(themeName+"\n"), 0o644, true); err != nil {
		return err
	}

	bg.colorsPayload = readBase64(filepath.Join(currentTheme, "colors.toml"))
	bg.shellPayload = readBase64(filepath.Join(currentTheme, "shell.toml"))

	bgMissing := skipBG && stagedBackgroundMissing(currentBGLink, currentTheme)
	var themeIntroToken string
	if headless {
		if !skipBG || bgMissing {
			if chosen, ok := chooseThemeBackground(themeName, previousTheme, currentTheme, currentTheme, currentBGLink, bgStatePath); ok {
				if err := atomicSymlink(chosen, currentBGLink); err != nil {
					fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed updating background link: %v\n", err)
				}
			}
		}
		_ = runOrSelf("omarchy-theme-set-icons", nil, cmdSetIcons, cio)
		_ = exec.Command("omarchy-theme-set-cursors").Run()
	} else if skipBG {
		shellIPC("shell", "applyTheme", bg.colorsPayload, bg.shellPayload)
		if bgMissing {
			if chosen, ok := chooseThemeBackground(themeName, previousTheme, currentTheme, currentTheme, currentBGLink, bgStatePath); ok {
				if err := atomicSymlink(chosen, currentBGLink); err != nil {
					fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed updating background link: %v\n", err)
				} else {
					shellIPC("background", "set", chosen)
				}
			}
		}
	} else {
		bgHandedOff = true
		themeIntroToken = setThemeBackground(bg, cio)
	}
	if !headless {
		shellIPC("shell", "reloadConfig")
	}

	// Critical section done; release lock before running app retints.
	releaseFlock(lock)
	lockHeld = false

	if headless {
		return nil
	}

	visible := slices.Clone(visibleThemeCommands)
	if themeIntroToken == "" {
		visible = append(visible, "omarchy-restart-hyprctl")
	}
	failedVisible := runParallelCommands(visible, cio)

	waitAll := isTerminal(cio.stdinFile()) || os.Getenv("OMARCHY_THEME_WAIT") == "1"
	if waitAll {
		applyOtherThemeCommands(false, themeName, appliedGen, themeIntroToken, failedVisible, cio)
	} else {
		logDir := filepath.Join(homeDir(), ".local/state/omarchy")
		_ = os.MkdirAll(logDir, 0o755)
		if err := spawnDetachedRetint(themeName, appliedGen, themeIntroToken, failedVisible); err != nil {
			fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed to launch detached retint worker: %v\n", err)
		}
	}

	// Mirror to herdr machines in a detached session, never holding up the switch.
	spawnHerdrMachines(cio)
	return nil
}

// keepThemeFonts copies a staged theme's fonts to a folder named after what is
// in them, and says so in shell.toml. Qt keeps a font by its path for as long as
// the shell runs: it would draw this theme's letters with an earlier one's font
// at the same path, and mixes fonts up once a file has gone. So the copies stay
// when the theme goes. A theme's own shell.toml may be a link, which is replaced
// rather than written through.
func keepThemeFonts(dir string) error {
	files, _ := filepath.Glob(filepath.Join(dir, "fonts", "*"))
	if len(files) == 0 {
		return nil
	}
	root := filepath.Join(homeDir(), ".local/state/omarchy/theme-fonts")
	if err := os.MkdirAll(root, 0o755); err != nil {
		return err
	}
	copied, err := os.MkdirTemp(root, "new-")
	if err != nil {
		return err
	}
	defer os.RemoveAll(copied)
	hash := sha256.New()
	for _, file := range files {
		if data, err := os.ReadFile(file); err == nil {
			fmt.Fprintf(hash, "%s\x00%d\x00", filepath.Base(file), len(data))
			hash.Write(data)
			if err := os.WriteFile(filepath.Join(copied, filepath.Base(file)), data, 0o644); err != nil {
				return err
			}
		}
	}
	name := fmt.Sprintf("fonts-%x", hash.Sum(nil)[:6])
	if kept := filepath.Join(root, name); !isDir(kept) {
		if err := os.Rename(copied, kept); err != nil {
			return err
		}
	}
	shell := filepath.Join(dir, "shell.toml")
	data, _ := os.ReadFile(shell)
	return atomicWriteFile(shell, fmt.Appendf(data, "\n\n[fonts]\nfolder = %q\n", name), 0o644, true)
}

// unpackThemeToml turns a staged theme.toml, which is the whole theme, into the
// files it takes the place of.
func unpackThemeToml(fromRepo bool, cio cmdIO) error {
	var args []string
	if fromRepo {
		args = []string{"--untrusted"}
	}
	cmd := exec.Command("omarchy-theme-unpack", args...)
	cmd.Stdout, cmd.Stderr = cio.stdout, cio.stderr
	if err := cmd.Run(); err != nil {
		return commandExitError(err)
	}
	return nil
}

// --- Atomic directory swap ---

const renameExchange = 2

func sysRenameat2() (uintptr, bool) {
	switch runtime.GOARCH {
	case "amd64":
		return 316, true
	case "arm64", "riscv64", "loong64":
		return 276, true
	case "386":
		return 353, true
	case "arm":
		return 382, true
	default:
		return 0, false
	}
}

func renameExchangeDirs(a, b string) error {
	trap, ok := sysRenameat2()
	if !ok {
		return syscall.ENOSYS
	}
	aPtr, err := syscall.BytePtrFromString(a)
	if err != nil {
		return err
	}
	bPtr, err := syscall.BytePtrFromString(b)
	if err != nil {
		return err
	}
	atFDCWD := -100
	_, _, errno := syscall.Syscall6(
		trap,
		uintptr(atFDCWD), uintptr(unsafe.Pointer(aPtr)),
		uintptr(atFDCWD), uintptr(unsafe.Pointer(bPtr)),
		uintptr(renameExchange),
		0,
	)
	if errno != 0 {
		return errno
	}
	return nil
}

// swapDir atomically replaces currentDir with nextDir. When currentDir exists,
// it uses Linux renameat2(RENAME_EXCHANGE) so readers never observe a missing
// directory and the previous theme is preserved if the swap fails.
func swapDir(nextDir, currentDir string) error {
	return swapDirWith(nextDir, currentDir, renameExchangeDirs, os.Rename)
}

func swapDirWith(nextDir, currentDir string, exchangeFn, renameFn func(string, string) error) error {
	_, err := os.Lstat(currentDir)
	if errors.Is(err, os.ErrNotExist) {
		return renameFn(nextDir, currentDir)
	}
	if err != nil {
		return err
	}

	err = exchangeFn(nextDir, currentDir)
	if err == nil {
		_ = os.RemoveAll(nextDir)
		return nil
	}
	if errors.Is(err, syscall.ENOENT) {
		return renameFn(nextDir, currentDir)
	}
	if errors.Is(err, syscall.ENOSYS) || errors.Is(err, syscall.EINVAL) || errors.Is(err, syscall.EOPNOTSUPP) {
		// Fallback for filesystems that do not support RENAME_EXCHANGE: verify
		// nextDir exists, move currentDir aside, and check rollback on failure.
		if _, statErr := os.Lstat(nextDir); statErr != nil {
			return statErr
		}
		backup := fmt.Sprintf("%s.old.%d.%x", currentDir, os.Getpid(), rand.Uint64())
		if err := os.RemoveAll(backup); err != nil {
			return err
		}
		if err := renameFn(currentDir, backup); err != nil {
			return err
		}
		if err := renameFn(nextDir, currentDir); err != nil {
			if rbErr := renameFn(backup, currentDir); rbErr != nil {
				return fmt.Errorf("swap %s -> %s failed (%w); rollback from %s failed (%w)", nextDir, currentDir, err, backup, rbErr)
			}
			return err
		}
		_ = os.RemoveAll(backup)
		return nil
	}
	return err
}

// --- Unified staging traversal and git-installed theme guards ---

type copyPolicy struct {
	skipTopDots    bool      // skip dot-entries at depth 0
	skipNestedDots bool      // skip dot-entries at depth > 0
	noClobber      bool      // do not overwrite existing destination entries
	rejectSymlinks bool      // skip symlinks at every depth (git-installed themes)
	denyInstalled  bool      // skip Lua, terminal configs, and vscode.json recursively
	skip           []string  // names to skip at depth 0
	stills         *[]string // collect backgrounds/ stills instead of copying them directly
}

func themeCameFromARepo(source string) bool {
	return !isSymlink(source) && isDir(filepath.Join(source, ".git"))
}

func isDeniedInstalledFile(name string) bool {
	return strings.HasSuffix(name, ".lua") || installedThemeDenied[name]
}

func isThemeDocFile(name string) bool {
	low := strings.ToLower(name)
	return strings.HasPrefix(low, "readme") ||
		strings.HasPrefix(low, "license") ||
		strings.HasPrefix(low, "changelog") ||
		strings.HasSuffix(low, ".md") ||
		strings.HasSuffix(low, ".txt")
}

// ensureDestDir ensures path is a real directory (never following a symlink).
// Under noClobber, an existing symlink or non-directory returns ok=false so
// callers leave it untouched.
func ensureDestDir(path string, noClobber, createParents bool) (bool, error) {
	info, err := os.Lstat(path)
	if err == nil {
		if info.Mode()&os.ModeSymlink == 0 && info.IsDir() {
			return true, nil
		}
		if noClobber {
			return false, nil
		}
		if err := os.Remove(path); err != nil {
			return false, err
		}
		return true, os.Mkdir(path, 0o755)
	}
	if !errors.Is(err, os.ErrNotExist) {
		return false, err
	}
	if createParents {
		return true, os.MkdirAll(path, 0o755)
	}
	return true, os.Mkdir(path, 0o755)
}

// copyOptionalDir copies srcDir into dstDir when srcDir exists as a directory,
// distinguishing an absent optional source from real filesystem errors.
func copyOptionalDir(srcDir, dstDir string, policy copyPolicy) error {
	info, err := os.Stat(srcDir)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil
		}
		return err
	}
	if !info.IsDir() {
		return nil
	}
	ok, err := ensureDestDir(dstDir, policy.noClobber, true)
	if err != nil || !ok {
		return err
	}
	_, err = copyTree(srcDir, dstDir, policy)
	return err
}

// copyTree copies srcDir into dstDir according to policy:
//   - Trusted policy preserves symlinks via Lstat/Readlink/Symlink (never
//     dereferencing files or recursing through directory symlinks).
//   - Installed-theme policy rejects symlinks and enforces the code/terminal
//     denylist recursively at every depth, returning non-doc ignored paths.
//   - Never writes through symlinked destination directories; under noClobber,
//     existing destination symlinks and files are left untouched.
func copyTree(srcDir, dstDir string, policy copyPolicy) ([]string, error) {
	dstInfo, err := os.Lstat(dstDir)
	if err != nil {
		return nil, err
	}
	if dstInfo.Mode()&os.ModeSymlink != 0 || !dstInfo.IsDir() {
		if policy.noClobber {
			return nil, nil
		}
		return nil, fmt.Errorf("destination %s is not a real directory", dstDir)
	}

	var ignored []string

	var walk func(src, dst, rel string, depth int) error
	walk = func(src, dst, rel string, depth int) error {
		entries, err := os.ReadDir(src)
		if err != nil {
			return err
		}
		for _, ent := range entries {
			name := ent.Name()
			if (depth == 0 && policy.skipTopDots) || (depth > 0 && policy.skipNestedDots) {
				if strings.HasPrefix(name, ".") {
					continue
				}
			}
			if depth == 0 && slices.Contains(policy.skip, name) {
				continue
			}

			srcPath := filepath.Join(src, name)
			dstPath := filepath.Join(dst, name)
			relPath := name
			if rel != "" {
				relPath = rel + "/" + name
			}

			info, err := os.Lstat(srcPath)
			if err != nil {
				return err
			}

			isLink := info.Mode()&os.ModeSymlink != 0
			if policy.rejectSymlinks && isLink {
				if !isThemeDocFile(name) {
					ignored = append(ignored, relPath)
				}
				continue
			}
			if policy.denyInstalled && !info.IsDir() && isDeniedInstalledFile(name) {
				if !isThemeDocFile(name) {
					ignored = append(ignored, relPath)
				}
				continue
			}

			if isLink {
				if policy.noClobber {
					if _, err := os.Lstat(dstPath); err == nil {
						continue
					} else if !errors.Is(err, os.ErrNotExist) {
						return err
					}
				}
				target, err := os.Readlink(srcPath)
				if err != nil {
					return err
				}
				if err := atomicSymlink(target, dstPath); err != nil {
					return err
				}
				continue
			}

			if info.IsDir() {
				ok, err := ensureDestDir(dstPath, policy.noClobber, false)
				if err != nil {
					return err
				}
				if !ok {
					continue
				}
				if err := walk(srcPath, dstPath, relPath, depth+1); err != nil {
					return err
				}
				continue
			}

			if info.Mode().IsRegular() {
				if policy.stills != nil && (strings.HasPrefix(relPath, "backgrounds/") || strings.HasPrefix(relPath, "splash/")) && !reVideoExt.MatchString(name) {
					// The shell would decode this one, so only its cleaned copy is staged.
					if err := os.Remove(dstPath); err != nil && !errors.Is(err, os.ErrNotExist) {
						return err
					}
					*policy.stills = append(*policy.stills, relPath)
					continue
				}
				if policy.noClobber {
					if _, err := os.Lstat(dstPath); err == nil {
						continue
					} else if !errors.Is(err, os.ErrNotExist) {
						return err
					}
				}
				if err := copyFile(srcPath, dstPath); err != nil {
					return err
				}
			}
		}
		return nil
	}

	if err := walk(srcDir, dstDir, "", 0); err != nil {
		return nil, err
	}
	return ignored, nil
}

// quoteTerminalPath wraps a theme-chosen path so control codes cannot reach
// the terminal. Plain printable paths get single quotes, matching bash ${var@Q}.
func quoteTerminalPath(s string) string {
	for _, r := range s {
		if r == '\'' || !unicode.IsPrint(r) {
			return strconv.Quote(s)
		}
	}
	return "'" + s + "'"
}

// stageInstalledStills stages a cleaned copy of each wallpaper under its own
// name, since intros and the remembered choice go by that. An original is never
// staged, so whatever goes wrong here can only leave a wallpaper out.
func stageInstalledStills(source, dest string, stills []string) []string {
	if len(stills) == 0 {
		return nil
	}

	reasons := make([]string, len(stills))
	workers := min(4, len(stills))
	jobs := make(chan int, len(stills))
	for i := range stills {
		jobs <- i
	}
	close(jobs)

	var wg sync.WaitGroup
	wg.Add(workers)
	for range workers {
		go func() {
			defer wg.Done()
			for i := range jobs {
				rel := stills[i]
				cmd := exec.Command("omarchy-theme-bg-clean", filepath.Join(source, rel), filepath.Join(dest, rel))
				out, err := cmd.CombinedOutput()
				if err != nil {
					reason := strings.TrimSpace(string(out))
					if line, _, ok := strings.Cut(reason, "\n"); ok {
						reason = line
					}
					reasons[i] = reason
				}
			}
		}()
	}
	wg.Wait()

	var ignored []string
	for i, rel := range stills {
		if !isRegularFile(filepath.Join(dest, rel)) && !isThemeDocFile(filepath.Base(rel)) {
			reason := reasons[i]
			if reason == "" {
				reason = "it was not checked"
			}
			ignored = append(ignored, fmt.Sprintf("%s: %s", quoteTerminalPath(rel), reason))
		}
	}
	return ignored
}

func stageInstalledTheme(source, dest string, skip []string, cio cmdIO) ([]string, []string, error) {
	var stills []string
	ignored, err := copyTree(source, dest, copyPolicy{
		skipTopDots:    true,
		skipNestedDots: true,
		skip:           skip,
		rejectSymlinks: true,
		denyInstalled:  true,
		stills:         &stills,
	})
	if err != nil {
		return nil, nil, err
	}

	// Recover colors.toml from alacritty.toml without staging alacritty.toml itself.
	colorsDst := filepath.Join(dest, "colors.toml")
	alacrittySrc := filepath.Join(source, "alacritty.toml")
	if !isRegularFile(colorsDst) && isRegularFile(alacrittySrc) && !isSymlink(alacrittySrc) {
		scratch, err := os.MkdirTemp("", "omarchy-alacritty-*")
		if err != nil {
			return nil, nil, err
		}
		defer os.RemoveAll(scratch)
		if err := copyFile(alacrittySrc, filepath.Join(scratch, "alacritty.toml")); err != nil {
			return nil, nil, err
		}
		if err := runOrSelf("omarchy-theme-colors-from-alacritty", []string{scratch}, cmdColorsFromAlacritty, cio); err != nil {
			return nil, nil, err
		}
		generated := filepath.Join(scratch, "colors.toml")
		if isRegularFile(generated) {
			if err := copyFile(generated, colorsDst); err != nil {
				return nil, nil, err
			}
		}
	}

	ignoredStills := stageInstalledStills(source, dest, stills)
	return ignored, ignoredStills, nil
}

// stagedBackgroundMissing reports when currentBGLink points into the staged
// theme's backgrounds folder and that file was dropped during staging.
func stagedBackgroundMissing(currentBGLink, currentTheme string) bool {
	target, err := os.Readlink(currentBGLink)
	if err != nil {
		return false
	}
	bgDir := filepath.Join(currentTheme, "backgrounds") + string(filepath.Separator)
	return strings.HasPrefix(target, bgDir) && !isRegularFile(currentBGLink)
}

// --- Background memory, selection, snapshots, and shell IPC ---

func themeBackgroundStateFile(bgStatePath, theme string) (string, bool) {
	if theme == "" || strings.Contains(theme, "/") || theme == "." || theme == ".." {
		return "", false
	}
	return filepath.Join(bgStatePath, theme), true
}

func rememberCurrentThemeBackground(prevTheme, currentBGLink, bgStatePath string) {
	stateFile, ok := themeBackgroundStateFile(bgStatePath, prevTheme)
	if !ok {
		return
	}
	resolved, err := filepath.EvalSymlinks(currentBGLink)
	if err != nil || !isRegularFile(resolved) {
		return
	}
	if err := os.MkdirAll(bgStatePath, 0o755); err != nil {
		return
	}
	_ = atomicWriteFile(stateFile, []byte(resolved+"\n"), 0o644, true)
}

func listBackgrounds(themeName, themePath string) []string {
	dirs := []string{
		filepath.Join(homeDir(), ".config/omarchy/backgrounds", themeName),
		filepath.Join(themePath, "backgrounds"),
	}
	var out []string
	for _, dir := range dirs {
		entries, err := os.ReadDir(dir)
		if err != nil {
			continue
		}
		for _, ent := range entries {
			name := ent.Name()
			if !reMediaExt.MatchString(name) {
				continue
			}
			full := filepath.Join(dir, name)
			if isRegularFile(full) {
				out = append(out, full)
			}
		}
	}
	slices.Sort(out)
	return out
}

func chooseThemeBackground(themeName, prevTheme, themePath, currentThemePath, currentBGLink, bgStatePath string) (string, bool) {
	backgrounds := listBackgrounds(themeName, themePath)
	if len(backgrounds) == 0 {
		return "", false
	}
	currentThemeBGs := filepath.Join(currentThemePath, "backgrounds")

	if prevTheme == themeName {
		cur, _ := os.Readlink(currentBGLink)
		if themePath != currentThemePath && filepath.Dir(cur) == currentThemeBGs {
			cur = filepath.Join(themePath, "backgrounds", filepath.Base(cur))
		}
		// Setting the same theme moves on to its next wallpaper. A switch between
		// light and dark keeps the one on screen, if the other mode has it.
		if os.Getenv("OMARCHY_THEME_KEEP_BACKGROUND") == "1" && isRegularFile(cur) {
			return cur, true
		}
		if idx := slices.Index(backgrounds, cur); idx >= 0 {
			return backgrounds[(idx+1)%len(backgrounds)], true
		}
		return backgrounds[0], true
	}

	if stateFile, ok := themeBackgroundStateFile(bgStatePath, themeName); ok {
		rem := readTrimmed(stateFile)
		if rem != "" {
			if themePath != currentThemePath && filepath.Dir(rem) == currentThemeBGs {
				rem = filepath.Join(themePath, "backgrounds", filepath.Base(rem))
			}
			if isRegularFile(rem) {
				return rem, true
			}
		}
	}
	return backgrounds[0], true
}

func chooseStagedThemeBackground(themeName, prevTheme, nextThemePath, currentThemePath, currentBGLink, bgStatePath string) (chosen, staged string, ok bool) {
	bg, ok := chooseThemeBackground(themeName, prevTheme, nextThemePath, currentThemePath, currentBGLink, bgStatePath)
	if !ok {
		return "", "", false
	}
	staged = bg
	chosen = bg
	if filepath.Dir(bg) == filepath.Join(nextThemePath, "backgrounds") {
		chosen = filepath.Join(currentThemePath, "backgrounds", filepath.Base(bg))
	}
	return chosen, staged, true
}

func backgroundTransitionUsesSnapshots(currentBGLink, nextBG string) bool {
	cur, _ := filepath.EvalSymlinks(currentBGLink)
	return !reVideoExt.MatchString(cur) && !reVideoExt.MatchString(nextBG)
}

func snapshotBackgroundPath(bg, name, cacheDir string) string {
	if !isRegularFile(bg) || reVideoExt.MatchString(bg) {
		return ""
	}
	if err := os.MkdirAll(cacheDir, 0o755); err != nil {
		return ""
	}
	ext := strings.TrimPrefix(filepath.Ext(bg), ".")
	snap := filepath.Join(cacheDir, fmt.Sprintf("%s-%d.%s", name, os.Getpid(), ext))
	_ = os.Remove(snap)
	if err := os.Link(bg, snap); err != nil {
		if err := copyFile(bg, snap); err != nil {
			return ""
		}
	}
	return snap
}

func snapshotCurrentBackground(currentBGLink, cacheDir string) string {
	_ = os.MkdirAll(cacheDir, 0o755)
	snap := filepath.Join(cacheDir, fmt.Sprintf("previous-%d.ppm", os.Getpid()))
	payload, _ := json.Marshal(struct {
		Cmd  string `json:"cmd"`
		Path string `json:"path"`
	}{"snapshot", snap})
	if exec.Command("owe", "render", string(payload)).Run() == nil {
		return snap
	}
	cur, _ := filepath.EvalSymlinks(currentBGLink)
	return snapshotBackgroundPath(cur, "previous", cacheDir)
}

func shellIPC(args ...string) bool {
	return shellIPCContext(context.Background(), args...)
}

func shellIPCContext(ctx context.Context, args ...string) bool {
	ctx, cancel := context.WithTimeout(ctx, 2*time.Second)
	defer cancel()
	cmd := exec.CommandContext(ctx, "omarchy-shell", args...)
	cmd.WaitDelay = 500 * time.Millisecond
	return cmd.Run() == nil
}

func waitForThemeIntro(pending string, args ...string) {
	waitForThemeIntroTimeout(3*time.Second, pending, args...)
}

// waitForThemeIntroTimeout polls omarchy-shell under a single deadline-bound
// context with WaitDelay so an unresponsive shell call or descendant holding
// stdout/stderr open cannot hang while holding the theme lock.
func waitForThemeIntroTimeout(timeout time.Duration, pending string, args ...string) {
	ctx, cancel := context.WithTimeout(context.Background(), timeout)
	defer cancel()
	callArgs := append([]string{"shell"}, args...)
	for ctx.Err() == nil {
		cmd := exec.CommandContext(ctx, "omarchy-shell", callArgs...)
		cmd.WaitDelay = 500 * time.Millisecond
		out, err := cmd.Output()
		if err != nil || strings.TrimSpace(string(out)) != pending {
			return
		}
		select {
		case <-ctx.Done():
			return
		case <-time.After(20 * time.Millisecond):
		}
	}
}

func hyprctlAnimationsEnabled() bool {
	out, err := exec.Command("hyprctl", "-j", "getoption", "animations:enabled").Output()
	if err != nil {
		return false
	}
	var resp struct {
		Bool bool `json:"bool"`
	}
	return json.Unmarshal(out, &resp) == nil && resp.Bool
}

func oweIntroPlaying() bool {
	out, err := exec.Command("owe", "status").Output()
	if err != nil {
		return false
	}
	var resp struct {
		Intro bool `json:"intro"`
	}
	return json.Unmarshal(out, &resp) == nil && resp.Intro
}

func devInode(path string) string {
	var st syscall.Stat_t
	if err := syscall.Stat(path, &st); err != nil {
		return ""
	}
	return fmt.Sprintf("%d:%d", st.Dev, st.Ino)
}

type bgPrepareTask struct {
	cancel context.CancelFunc
	wg     sync.WaitGroup
}

func startBGPrepare(path string) *bgPrepareTask {
	ctx, cancel := context.WithCancel(context.Background())
	t := &bgPrepareTask{cancel: cancel}
	t.wg.Go(func() {
		shellIPCContext(ctx, "background", "prepare", path)
	})
	return t
}

func (t *bgPrepareTask) wait() {
	if t == nil {
		return
	}
	t.wg.Wait()
	t.cancel()
}

func (t *bgPrepareTask) cancelAndWait() {
	if t == nil {
		return
	}
	t.cancel()
	t.wg.Wait()
}

func abortIntroPrepare(cmd **exec.Cmd) {
	if *cmd == nil {
		return
	}
	c := *cmd
	*cmd = nil
	if c.Process != nil {
		_ = c.Process.Kill()
	}
	_ = c.Wait()
}

type bgTransitionParams struct {
	themeName          string
	previousTheme      string
	currentTheme       string
	nextTheme          string
	currentBGLink      string
	bgStatePath        string
	bgCachePath        string
	chosenBG           string
	oldBGSnapshot      string
	preparedBG         string
	preparedBGSnapshot string
	bgPrepare          *bgPrepareTask
	bgTransitionSnaps  bool
	themeBGIntro       string
	themeBGCover       bool
	introPrepareCmd    *exec.Cmd
	colorsPayload      string
	shellPayload       string
}

func (p *bgTransitionParams) abort() {
	p.bgPrepare.cancelAndWait()
	abortIntroPrepare(&p.introPrepareCmd)
	if p.oldBGSnapshot != "" {
		_ = os.Remove(p.oldBGSnapshot)
	}
	if p.preparedBGSnapshot != "" {
		_ = os.Remove(p.preparedBGSnapshot)
	}
}

func setThemeBackground(p bgTransitionParams, cio cmdIO) string {
	chosen := p.chosenBG
	if chosen == "" || !isRegularFile(chosen) {
		bg, ok := chooseThemeBackground(p.themeName, p.previousTheme, p.currentTheme, p.currentTheme, p.currentBGLink, p.bgStatePath)
		if !ok {
			p.abort()
			msg := i18n("theme.noBackground")
			_ = exec.Command("omarchy-notification-send", "-u", "low", msg).Run()
			shellIPC("shell", "applyTheme", p.colorsPayload, p.shellPayload)
			return ""
		}
		chosen = bg
	}

	if p.themeBGCover {
		introPrepared := "false"
		if cmd := p.introPrepareCmd; cmd != nil {
			p.introPrepareCmd = nil
			if cmd.Wait() == nil {
				introPrepared = "true"
			}
		}
		themeID := devInode(p.currentTheme)
		if shellIPC("shell", "prepareThemeIntro", p.oldBGSnapshot, themeID, p.colorsPayload, p.shellPayload) {
			if err := atomicSymlink(chosen, p.currentBGLink); err != nil {
				fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed updating background link: %v\n", err)
			}
			introPath := p.themeBGIntro
			if after, ok := strings.CutPrefix(introPath, p.nextTheme+"/"); ok {
				introPath = p.currentTheme + "/" + after
			}
			if shellIPC("shell", "playThemeIntro", themeID, chosen, introPath, introPrepared) {
				return themeID
			}
			shellIPC("shell", "finishThemeIntro", themeID)
		}
	}

	newSnapshot := ""
	if p.preparedBGSnapshot != "" && p.preparedBG == chosen {
		p.bgPrepare.wait()
		newSnapshot = p.preparedBGSnapshot
	} else {
		p.bgPrepare.cancelAndWait()
		if p.preparedBGSnapshot != "" {
			_ = os.Remove(p.preparedBGSnapshot)
		}
		if p.bgTransitionSnaps {
			newSnapshot = snapshotBackgroundPath(chosen, "next", p.bgCachePath)
		}
	}

	fromPath, toPath := p.oldBGSnapshot, chosen
	hasOld := isRegularFile(p.oldBGSnapshot)
	hasNew := isRegularFile(newSnapshot)
	var cleanupPaths []string
	if hasOld {
		cleanupPaths = append(cleanupPaths, p.oldBGSnapshot)
	}
	if hasNew {
		toPath = newSnapshot
		if !hasOld {
			fromPath = ""
		}
		cleanupPaths = append(cleanupPaths, newSnapshot)
	}

	if !shellIPC("background", "themeTransition", fromPath, toPath, chosen, p.colorsPayload, p.shellPayload) {
		shellIPC("shell", "applyTheme", p.colorsPayload, p.shellPayload)
	}

	if len(cleanupPaths) > 0 {
		if err := spawnSelfDetached(append([]string{"_cleanup-snapshots"}, cleanupPaths...)...); err != nil {
			fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed to launch snapshot cleanup: %v\n", err)
		}
	}
	if err := atomicSymlink(chosen, p.currentBGLink); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed updating background link: %v\n", err)
	}
	return ""
}

func spawnSelfDetached(args ...string) error {
	exe, err := os.Executable()
	if err != nil {
		return err
	}
	devNull, err := os.OpenFile(os.DevNull, os.O_RDWR, 0)
	if err != nil {
		return err
	}
	defer devNull.Close()

	cmd := exec.Command(exe, args...)
	cmd.Stdin = devNull
	cmd.Stdout = devNull
	cmd.Stderr = devNull
	cmd.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
	if err := cmd.Start(); err != nil {
		return err
	}
	return cmd.Process.Release()
}

func cmdCleanupSnapshots(args []string, _ cmdIO) error {
	time.Sleep(3 * time.Second)
	for _, p := range args {
		_ = os.Remove(p)
	}
	return nil
}

// --- Parallel retints, detached batching, generation guard ---

func runParallelCommands(commandsList []string, cio cmdIO) []string {
	cio = cio.withDefaults()
	stdinFile := cio.stdinFile()
	results := make([]bool, len(commandsList))
	lockedOut := &lockedWriter{w: cio.stdout}
	lockedErr := &lockedWriter{w: cio.stderr}

	var wg sync.WaitGroup
	for i, name := range commandsList {
		wg.Go(func() {
			if fn := foldedCommandFunc(name); fn != nil {
				extPath, useSelf := resolveSelfOrExternal(name, os.Getenv("PATH"))
				if useSelf {
					var stdin io.Reader
					if stdinFile != nil {
						stdin = stdinFile
					} else {
						stdin = strings.NewReader("")
					}
					err := fn(nil, cmdIO{
						stdin:  stdin,
						stdout: lockedOut,
						stderr: lockedErr,
					})
					if err == nil {
						results[i] = true
					} else if err.Error() != "" {
						fmt.Fprintln(lockedErr, err)
					}
					return
				}
				name = extPath
			}
			cmd := exec.Command(name)
			if stdinFile != nil {
				cmd.Stdin = stdinFile
			}
			cmd.Stdout = lockedOut
			cmd.Stderr = lockedErr
			if err := cmd.Run(); err == nil {
				results[i] = true
			} else {
				var exitErr *exec.ExitError
				if !errors.As(err, &exitErr) {
					fmt.Fprintln(lockedErr, err)
				}
			}
		})
	}
	wg.Wait()

	var failed []string
	for i, ok := range results {
		if !ok {
			failed = append(failed, commandsList[i])
		}
	}
	return failed
}

func themeStillCurrent(appliedGen string) bool {
	if appliedGen == "" {
		return true
	}
	return readTrimmed(filepath.Join(currentStateDir(), "theme.generation")) == appliedGen
}

func applyOtherThemeCommands(detached bool, themeName, appliedGen, introToken string, failed []string, cio cmdIO) {
	cio = cio.withDefaults()
	if introToken != "" {
		waitForThemeIntro("pending", "themeIntroStatus", introToken)
	}

	logPath := filepath.Join(homeDir(), ".local/state/omarchy/theme-set.log")
	openAppendLog := func() (*os.File, io.Writer) {
		if !detached {
			return nil, cio.stderr
		}
		_ = os.MkdirAll(filepath.Dir(logPath), 0o755)
		f, err := os.OpenFile(logPath, os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o644)
		if err != nil {
			return nil, cio.stderr
		}
		return f, f
	}

	// Warm background thumbnails detached.
	if devNull, err := os.OpenFile(os.DevNull, os.O_RDWR, 0); err == nil {
		bgCache := exec.Command("omarchy-theme-bg-cache")
		bgCache.Stdin = devNull
		bgCache.Stdout = devNull
		bgCache.Stderr = devNull
		startErr := bgCache.Start()
		devNull.Close()
		if startErr == nil {
			_ = bgCache.Process.Release()
		} else if !errors.Is(startErr, exec.ErrNotFound) {
			lf, w := openAppendLog()
			fmt.Fprintf(w, "omarchy-theme-set: failed to start omarchy-theme-bg-cache: %v\n", startErr)
			if lf != nil {
				lf.Close()
			}
		}
	}

	retintLock, lockErr := acquireFlock(filepath.Join(runtimeDir(), "omarchy-theme-set-retint.lock"))
	if lockErr != nil {
		lf, errWriter := openAppendLog()
		fmt.Fprintf(errWriter, "omarchy-theme-set: failed to acquire retint lock (%v); skipping deferred retints\n", lockErr)
		if themeStillCurrent(appliedGen) {
			skipped := append(slices.Clone(failed), "omarchy-theme-set-retint")
			joined := strings.Join(skipped, " ")
			fmt.Fprintf(errWriter, "Theme retint failed: %s\n", joined)
			if detached {
				title := i18n("theme.notAppliedEverywhere")
				body := i18n("theme.commandsFailed", joined, logPath)
				_ = exec.Command("omarchy-notification-send", title, body).Run()
			}
		}
		if lf != nil {
			lf.Close()
		}
		return
	}

	current := themeStillCurrent(appliedGen)
	batchIO := cio
	var logFile *os.File

	if detached {
		_ = os.MkdirAll(filepath.Dir(logPath), 0o755)
		if current {
			_ = os.WriteFile(logPath, nil, 0o644)
		}
		if f, err := os.OpenFile(logPath, os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o644); err == nil {
			logFile = f
			batchIO.stderr = f
		}
		batchIO.stdout = io.Discard
		if devNull, err := os.Open(os.DevNull); err == nil {
			batchIO.stdin = devNull
			defer devNull.Close()
		}
	}
	if logFile != nil {
		defer logFile.Close()
	}

	if current {
		moreFailed := runParallelCommands(otherThemeCommands, batchIO)
		failed = append(failed, moreFailed...)
	}
	releaseFlock(retintLock)
	runThemeHooks(themeName, batchIO.stderr)

	if themeStillCurrent(appliedGen) && len(failed) > 0 {
		joined := strings.Join(failed, " ")
		fmt.Fprintf(batchIO.stderr, "Theme retint failed: %s\n", joined)
		if detached {
			title := i18n("theme.notAppliedEverywhere")
			body := i18n("theme.commandsFailed", joined, logPath)
			_ = exec.Command("omarchy-notification-send", title, body).Run()
		}
	}
}

func runThemeHooks(themeName string, stderr io.Writer) {
	// Call user hook after releasing the retint lock so hooks can switch themes without deadlocking.
	// Leave Stdout nil (os.DevNull) rather than io.Discard so os/exec does not create an OS pipe
	// that would block hook.Run() if a hook spawns a background process without closing stdout.
	hook := exec.Command("omarchy-hook", "theme-set", themeName)
	hook.Stderr = stderr
	_ = hook.Run()
}

func spawnDetachedRetint(themeName, appliedGen, introToken string, failedVisible []string) error {
	return spawnSelfDetached(append([]string{"_detached-retint", themeName, appliedGen, introToken}, failedVisible...)...)
}

func cmdDetachedRetint(args []string, cio cmdIO) error {
	if len(args) < 3 {
		return nil
	}
	applyOtherThemeCommands(true, args[0], args[1], args[2], args[3:], cio)
	return nil
}

func spawnHerdrMachines(cio cmdIO) {
	if _, err := exec.LookPath("omarchy-theme-set-herdr-machines"); err != nil {
		return
	}
	logPath := filepath.Join(homeDir(), ".local/state/omarchy/theme-set-herdr-machines.log")
	if err := os.MkdirAll(filepath.Dir(logPath), 0o755); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed preparing herdr log dir: %v\n", err)
		return
	}
	logFile, err := os.OpenFile(logPath, os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o644)
	if err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed opening herdr log: %v\n", err)
		return
	}
	defer logFile.Close()
	devNull, err := os.Open(os.DevNull)
	if err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed opening %s: %v\n", os.DevNull, err)
		return
	}
	defer devNull.Close()

	cmd := exec.Command("omarchy-theme-set-herdr-machines")
	cmd.Stdin = devNull
	cmd.Stdout = logFile
	cmd.Stderr = logFile
	cmd.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
	if err := cmd.Start(); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set: failed launching omarchy-theme-set-herdr-machines: %v\n", err)
		return
	}
	_ = cmd.Process.Release()
}

func i18n(args ...string) string {
	out, err := exec.Command("omarchy-i18n", args...).Output()
	if err != nil {
		return ""
	}
	return strings.TrimRight(string(out), "\r\n")
}

func readTrimmed(path string) string {
	data, err := os.ReadFile(path)
	if err != nil {
		return ""
	}
	return strings.TrimSpace(string(data))
}

func readBase64(path string) string {
	data, err := os.ReadFile(path)
	if err != nil {
		return ""
	}
	return base64.StdEncoding.EncodeToString(data)
}

func isTerminal(f *os.File) bool {
	if f == nil {
		return false
	}
	var termios syscall.Termios
	_, _, errno := syscall.Syscall(syscall.SYS_IOCTL, f.Fd(), syscall.TCGETS, uintptr(unsafe.Pointer(&termios)))
	return errno == 0
}
