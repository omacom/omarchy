package main

import (
	"bytes"
	"compress/zlib"
	"encoding/binary"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"syscall"
	"testing"
	"time"
	"unsafe"
)

// findOmarchyRefRoot locates the Omarchy checkout root containing themes/ and
// default/ without hardcoding a machine-specific path.
func findOmarchyRefRoot() string {
	candidates := []string{
		os.Getenv("OMARCHY_REF_ROOT"),
		os.Getenv("OMARCHY_PATH"),
		filepath.Join("..", ".."),
	}
	for _, dir := range candidates {
		if dir == "" {
			continue
		}
		if matches, _ := filepath.Glob(filepath.Join(dir, "themes", "*", "colors.toml")); len(matches) > 0 {
			return dir
		}
	}
	return ""
}

func writeStub(t *testing.T, dir, name, body string) string {
	t.Helper()
	p := filepath.Join(dir, name)
	if err := os.WriteFile(p, []byte("#!/bin/sh\n"+body+"\n"), 0o755); err != nil {
		t.Fatal(err)
	}
	return p
}

func TestResolveDispatch(t *testing.T) {
	cases := []struct {
		argv     []string
		wantCmd  string
		wantArgs []string
	}{
		{[]string{"/usr/bin/omarchy-theme-color", "--all"}, "color", []string{"--all"}},
		{[]string{"omarchy-theme-icon-palette"}, "icon-palette", nil},
		{[]string{"/tmp/bin/omarchy-theme-set-templates", "--icons", "a", "b", "c"}, "set-templates", []string{"--icons", "a", "b", "c"}},
		{[]string{"omarchy-theme-set", "Tokyo Night"}, "set", []string{"Tokyo Night"}},
		{[]string{"omarchy-theme", "color", "--raw"}, "color", []string{"--raw"}},
		{[]string{"omarchy-theme", "templates"}, "templates", nil},
		{[]string{"omarchy-theme"}, "", nil},
		{[]string{"/usr/bin/omarchy-theme-core", "set", "Tokyo Night"}, "set", []string{"Tokyo Night"}},
		{[]string{"omarchy-theme-core", "set-templates", "--icons"}, "set-templates", []string{"--icons"}},
		{[]string{"omarchy-theme-core"}, "", nil},
	}
	for _, tc := range cases {
		cmd, args := resolveDispatch(tc.argv)
		if cmd != tc.wantCmd || !slices.Equal(args, tc.wantArgs) {
			t.Errorf("resolveDispatch(%v) = (%q, %v), want (%q, %v)", tc.argv, cmd, args, tc.wantCmd, tc.wantArgs)
		}
	}
	if foldedCommandFunc("omarchy-theme-set-gnome") == nil {
		t.Error("expected omarchy-theme-set-gnome in unified command registry")
	}
	if foldedCommandFunc("omarchy-theme-set-vscode") != nil {
		t.Error("unexpected non-folded command in registry")
	}
}

func TestParseAndResolveColors(t *testing.T) {
	tmp := t.TempDir()
	path := filepath.Join(tmp, "colors.toml")
	err := os.WriteFile(path, []byte(`
# comment
bg = "#1a1b26" # inline comment
fg = '#a9b1d6'
color1 = "#f7768e"
color4 = "#7aa2f7"
bad$key = "#ffffff"
bad_val = "#112233;rm -rf /"
empty_key = ""
`), 0o644)
	if err != nil {
		t.Fatal(err)
	}

	var stderr bytes.Buffer
	raw, colors, err := loadResolvedColors(path, &stderr)
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(stderr.String(), "skipping key with unsupported characters") {
		t.Errorf("expected bad key warning, got %q", stderr.String())
	}
	if !strings.Contains(stderr.String(), "skipping bad_val: unsupported characters in value") {
		t.Errorf("expected bad value warning, got %q", stderr.String())
	}
	if len(raw) != 5 {
		t.Errorf("raw count = %d, want 5 (%v)", len(raw), raw)
	}
	if colors["background"] != "#1a1b26" || colors["color0"] != "#1a1b26" {
		t.Errorf("background resolution failed: %q / %q", colors["background"], colors["color0"])
	}
	if colors["accent"] != "#7aa2f7" {
		t.Errorf("accent = %q, want #7aa2f7", colors["accent"])
	}
	if colors["mode"] != "dark" || colors["theme_type"] != "dark" {
		t.Errorf("mode = %q, want dark", colors["mode"])
	}
	if colors["dark_background"] != mixColorInt("#1a1b26", "#000000", "25%") {
		t.Errorf("dark_background = %q", colors["dark_background"])
	}

	// light.mode overrides background luminance
	os.WriteFile(filepath.Join(tmp, "light.mode"), nil, 0o644)
	_, lightColors, err := loadResolvedColors(path, nil)
	if err != nil {
		t.Fatal(err)
	}
	if lightColors["mode"] != "light" {
		t.Errorf("light.mode override failed: got %q", lightColors["mode"])
	}
}

func TestAllRealThemes(t *testing.T) {
	refRoot := findOmarchyRefRoot()
	if refRoot == "" {
		t.Skip("reference omarchy themes not present")
	}
	themes, err := filepath.Glob(filepath.Join(refRoot, "themes", "*", "colors.toml"))
	if err != nil || len(themes) == 0 {
		t.Skip("reference omarchy themes not present")
	}
	tplDir := filepath.Join(refRoot, "default", "themed")

	for _, colorsPath := range themes {
		themeName := filepath.Base(filepath.Dir(colorsPath))
		t.Run(themeName, func(t *testing.T) {
			var stderr bytes.Buffer
			raw, resolved, err := loadResolvedColors(colorsPath, &stderr)
			if err != nil {
				t.Fatalf("loadResolvedColors failed: %v", err)
			}
			if stderr.Len() > 0 {
				t.Errorf("unexpected warnings for %s: %s", themeName, stderr.String())
			}
			for _, req := range []string{"background", "foreground", "accent", "mode"} {
				if resolved[req] == "" {
					t.Errorf("missing required key %q for %s", req, themeName)
				}
			}

			iconInput := make(map[string]string, len(resolved)+len(raw))
			for k, v := range resolved {
				iconInput[k] = v
			}
			for _, pair := range raw {
				iconInput["raw_"+pair.key] = pair.value
			}
			iconRoles := deriveIconPalette(iconInput, len(raw) > 0)
			for _, role := range []string{"icon_main", "icon_main_end", "icon_mark", "icon_paper", "icon_body", "icon_edge", "icon_ink", "icon_shadow", "icon_contrast", "icon_red", "icon_orange"} {
				if !reHashHex6.MatchString(iconRoles[role]) {
					t.Errorf("invalid icon role %s = %q for %s", role, iconRoles[role], themeName)
				}
			}

			accent := resolved["accent"]
			if !reHashHex6.MatchString(accent) {
				t.Fatalf("invalid accent %q for %s", accent, themeName)
			}
			rows, err := logoRowColors(accent)
			if err != nil {
				t.Fatalf("logoRowColors failed: %v", err)
			}
			if len(rows) != 15 {
				t.Fatalf("logoRowColors len = %d, want 15", len(rows))
			}
			for i, c := range rows {
				if !reHashHex6.MatchString(c) {
					t.Errorf("logoRowColors[%d] = %q, want #rrggbb", i, c)
				}
			}

			if isDir(tplDir) {
				outDir := t.TempDir()
				tpls, _ := filepath.Glob(filepath.Join(tplDir, "*.tpl"))
				if err := renderTemplates(resolved, tpls, outDir); err != nil {
					t.Errorf("renderTemplates for %s failed: %v", themeName, err)
				}
			}
		})
	}
}

func TestTemplateRenderingAndShellOverrides(t *testing.T) {
	tmp := t.TempDir()
	colors := map[string]string{
		"accent":                 "#ff0000",
		"foreground":             "#e0e0e0",
		"background":             "#000000",
		"red":                    "#ff0000",
		"blue":                   "#0000ff",
		"hyprland_active_border": "0xffa8b0c0 rgb(10,20,300,0.5) accent -12.5deg",
	}

	tplDir := filepath.Join(tmp, "tpl")
	outDir := filepath.Join(tmp, "out")
	os.MkdirAll(tplDir, 0o755)
	os.MkdirAll(outDir, 0o755)

	probe := strings.Join([]string{
		"plain={{ accent }} {{ accent_strip }} {{ accent_rgb }}",
		"round={{ mix background accent 30% }} {{ mix background accent 0.3 }} {{ mix background accent 12.5% }} {{ mix background accent 150 }}",
		"variants={{ mix_strip background accent 30% }} {{ mix_rgb red blue 50% }}",
		"spacing={{  mix   background   accent   30%  }} {{accent}}",
		"untouched={{ mix nope accent 30% }} {{ mix background accent }} {{ unknown_key }} {{{ accent }}}",
		"hypr={{ hypr_gradient hyprland_active_border accent }} {{ hypr_gradient missing_border rgba(00000000) }} {{ hypr_gradient missing_border }}",
		"start={{ gradient_start hyprland_active_border accent }} {{ gradient_start missing_border 0xff112233 }}",
		"shell={{ shell_gradient hyprland_active_border accent }}",
	}, "\n") + "\n"

	want := strings.Join([]string{
		"plain=#ff0000 ff0000 255,0,0",
		"round=#4d0000 #4d0000 #200000 #ff0000",
		"variants=4d0000 128,0,128",
		"spacing=#4d0000 {{accent}}",
		"untouched={{ mix nope accent 30% }} {{ mix background accent }} {{ unknown_key }} {#ff0000}",
		`hypr={ colors = { "0xffa8b0c0", "rgb(10,20,300,0.5)", "#ff0000" }, angle = -12.5 } "rgba(00000000)" "missing_border"`,
		"start=#a8b0c0 #112233",
		"shell=0xffa8b0c0 rgb(10,20,300,0.5) #ff0000 -12.5deg",
	}, "\n") + "\n"

	probeTpl := filepath.Join(tplDir, "probe.txt.tpl")
	tailTpl := filepath.Join(tplDir, "tail.txt.tpl")
	emptyTpl := filepath.Join(tplDir, "empty.txt.tpl")
	os.WriteFile(probeTpl, []byte(probe), 0o644)
	os.WriteFile(tailTpl, []byte("no newline {{ accent }}"), 0o644)
	os.WriteFile(emptyTpl, nil, 0o644)

	if err := renderTemplates(colors, []string{probeTpl, tailTpl, emptyTpl}, outDir); err != nil {
		t.Fatal(err)
	}

	got, _ := os.ReadFile(filepath.Join(outDir, "probe.txt"))
	if string(got) != want {
		t.Errorf("probe.txt mismatch:\ngot:\n%s\nwant:\n%s", got, want)
	}
	tail, _ := os.ReadFile(filepath.Join(outDir, "tail.txt"))
	if string(tail) != "no newline #ff0000" {
		t.Errorf("tail.txt = %q, want no trailing newline", tail)
	}
	empty, err := os.ReadFile(filepath.Join(outDir, "empty.txt"))
	if err != nil || len(empty) != 0 {
		t.Errorf("empty.txt err=%v len=%d", err, len(empty))
	}

	// Shell section overrides: replace existing section and append new section.
	os.WriteFile(filepath.Join(outDir, "shell.toml"), []byte("[bar]\nheight = 24\n\n[dock]\nsize = 48\n"), 0o644)
	os.WriteFile(filepath.Join(outDir, "shell.bar.toml"), []byte("[bar]\nheight = 30\n"), 0o644)
	os.WriteFile(filepath.Join(outDir, "shell.osd.toml"), []byte("radius = 8\n"), 0o644)
	if err := applyShellSectionOverrides(outDir); err != nil {
		t.Fatal(err)
	}
	shellOut, _ := os.ReadFile(filepath.Join(outDir, "shell.toml"))
	s := string(shellOut)
	if !strings.Contains(s, "[bar]\nheight = 30\n") || strings.Contains(s, "height = 24") {
		t.Errorf("shell.bar.toml override failed:\n%s", s)
	}
	if !strings.Contains(s, "[osd]\nradius = 8\n") {
		t.Errorf("shell.osd.toml append failed:\n%s", s)
	}
}

// Regression test for #16: explicit palette keys must deterministically win over derived _strip/_rgb keys.
func TestBuildTemplateValuesDeterministicPrecedence(t *testing.T) {
	colors := map[string]string{
		"accent":       "#112233",
		"accent_strip": "explicit_strip",
		"accent_rgb":   "9,8,7",
	}
	for range 100 {
		values := buildTemplateValues(colors)
		if got := values["{{ accent }}"]; got != "#112233" {
			t.Fatalf("accent = %q", got)
		}
		if got := values["{{ accent_strip }}"]; got != "explicit_strip" {
			t.Fatalf("explicit accent_strip lost to derived value: got %q", got)
		}
		if got := values["{{ accent_rgb }}"]; got != "9,8,7" {
			t.Fatalf("explicit accent_rgb lost to derived value: got %q", got)
		}
	}
}

// Regression test for #4 and #17: >64 KiB lines must never silently truncate shell overrides,
// colors.toml, alacritty.toml, or icon-palette stdin, and shell.toml replacement must not follow symlinks.
func TestOversizedLinesAndShellOverrideAtomicReplace(t *testing.T) {
	tmp := t.TempDir()
	longComment := "# " + strings.Repeat("x", 70*1024)

	// 1. Shell overrides with >64 KiB lines + symlink replacement semantics.
	origTarget := filepath.Join(tmp, "orig-shell.toml")
	shellLink := filepath.Join(tmp, "shell.toml")
	origContent := longComment + "\n[bar]\nheight = 24\n\n[dock]\nsize = 48\n"
	os.WriteFile(origTarget, []byte(origContent), 0o644)
	os.Symlink(origTarget, shellLink)
	overrideContent := "[bar]\n" + longComment + "\nheight = 32\n"
	os.WriteFile(filepath.Join(tmp, "shell.bar.toml"), []byte(overrideContent), 0o644)

	if err := applyShellSectionOverrides(tmp); err != nil {
		t.Fatalf("applyShellSectionOverrides: %v", err)
	}
	if isSymlink(shellLink) {
		t.Fatal("shell.toml symlink should be replaced atomically (mv semantics), not written through")
	}
	untouched, _ := os.ReadFile(origTarget)
	if string(untouched) != origContent {
		t.Fatal("original symlink target was mutated by shell override")
	}
	updated, _ := os.ReadFile(shellLink)
	if !strings.Contains(string(updated), "height = 32") || !strings.Contains(string(updated), "size = 48") || !strings.Contains(string(updated), longComment) {
		t.Fatalf("oversized shell.toml override lost content (len=%d)", len(updated))
	}

	// 2. colors.toml with >64 KiB line before valid palette.
	colorsPath := filepath.Join(tmp, "colors.toml")
	os.WriteFile(colorsPath, []byte(longComment+"\nbackground = \"#1a1b26\"\nforeground = \"#a9b1d6\"\naccent = \"#7aa2f7\"\n"), 0o644)
	_, resolved, err := loadResolvedColors(colorsPath, nil)
	if err != nil {
		t.Fatalf("loadResolvedColors: %v", err)
	}
	if resolved["accent"] != "#7aa2f7" {
		t.Fatalf("oversized colors.toml failed: accent=%q", resolved["accent"])
	}

	// 3. alacritty.toml with >64 KiB line before valid palette.
	alacDir := filepath.Join(tmp, "alac")
	os.MkdirAll(alacDir, 0o755)
	os.WriteFile(filepath.Join(alacDir, "alacritty.toml"), []byte(longComment+`
[colors.primary]
background = "#102030"
foreground = "#a0b0c0"
[colors.normal]
black = "#000000"
red = "#ff0000"
green = "#00ff00"
yellow = "#ffff00"
blue = "#0000ff"
magenta = "#ff00ff"
cyan = "#00ffff"
white = "#ffffff"
`), 0o644)
	if err := colorsFromAlacritty(alacDir); err != nil {
		t.Fatalf("colorsFromAlacritty: %v", err)
	}
	if !isRegularFile(filepath.Join(alacDir, "colors.toml")) {
		t.Fatal("colorsFromAlacritty failed to generate colors.toml after >64 KiB line")
	}

	// 4. cmdIconPalette with 66,000-char line preceding valid palette emits all 11 roles.
	var iconIn strings.Builder
	iconIn.WriteString("noise\t" + strings.Repeat("a", 66*1024) + "\n")
	iconIn.WriteString("background\t#1a1b26\nforeground\t#a9b1d6\naccent\t#7aa2f7\nmode\tdark\n")
	var iconOut bytes.Buffer
	if err := cmdIconPalette(nil, cmdIO{stdin: strings.NewReader(iconIn.String()), stdout: &iconOut, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdIconPalette: %v", err)
	}
	_, roles := parseTabMap(iconOut.String())
	if len(roles) != 11 {
		t.Fatalf("cmdIconPalette after 66 KiB line emitted %d roles, want 11: %v", len(roles), roles)
	}
}

// Regression test for #1: trusted copies preserve file symlinks, dangling symlinks,
// directory symlinks (without traversing external trees), and symlink cycles.
func TestTrustedCopyPreservesSymlinks(t *testing.T) {
	tmp := t.TempDir()
	outside := filepath.Join(tmp, "outside")
	os.MkdirAll(outside, 0o755)
	outsideFile := filepath.Join(outside, "secret.txt")
	os.WriteFile(outsideFile, []byte("outside-data"), 0o644)

	src := filepath.Join(tmp, "src")
	dst := filepath.Join(tmp, "dst")
	os.MkdirAll(src, 0o755)
	os.MkdirAll(dst, 0o755)

	os.WriteFile(filepath.Join(src, "regular.txt"), []byte("hello"), 0o644)
	os.Symlink(outsideFile, filepath.Join(src, "file-link"))
	os.Symlink("/nonexistent/dangling/target", filepath.Join(src, "dangling-link"))
	os.Symlink(outside, filepath.Join(src, "dir-link"))
	os.Symlink(".", filepath.Join(src, "self-cycle"))

	if _, err := copyTree(src, dst, copyPolicy{skipTopDots: true}); err != nil {
		t.Fatalf("copyTree trusted: %v", err)
	}

	// File symlink preserved as symlink, not copied file.
	if target, err := os.Readlink(filepath.Join(dst, "file-link")); err != nil || target != outsideFile {
		t.Errorf("file-link = (%q, %v), want symlink -> %q", target, err, outsideFile)
	}
	// Dangling symlink preserved.
	if target, err := os.Readlink(filepath.Join(dst, "dangling-link")); err != nil || target != "/nonexistent/dangling/target" {
		t.Errorf("dangling-link = (%q, %v), want dangling symlink", target, err)
	}
	// Directory symlink preserved as symlink, never recursed into.
	if info, err := os.Lstat(filepath.Join(dst, "dir-link")); err != nil || info.Mode()&os.ModeSymlink == 0 {
		t.Errorf("dir-link was dereferenced instead of preserved: err=%v", err)
	}
	if target, err := os.Readlink(filepath.Join(dst, "self-cycle")); err != nil || target != "." {
		t.Errorf("self-cycle = (%q, %v), want symlink -> '.'", target, err)
	}
}

// Regression test for #2 and #10: splash ownership enforcement propagates failures
// before publishing, and root PATH pinning never mutates process-wide PATH.
func TestSplashOwnershipAndNoPathMutation(t *testing.T) {
	if os.Geteuid() != 0 {
		tmp := t.TempDir()
		// Non-root cannot chown a directory to root:root (0:0); ensureDirOwnership must fail.
		dir := filepath.Join(tmp, "login")
		if err := ensureDirOwnership(dir, 0, 0, 0o755); err == nil {
			t.Fatal("ensureDirOwnership(0, 0) unexpectedly succeeded as non-root")
		}
		// Chowning to current uid:gid must succeed and enforce 0755.
		if err := os.Chmod(dir, 0o700); err != nil {
			t.Fatal(err)
		}
		if err := ensureDirOwnership(dir, os.Getuid(), os.Getgid(), 0o755); err != nil {
			t.Fatalf("ensureDirOwnership(self): %v", err)
		}
		info, err := os.Stat(dir)
		if err != nil || info.Mode().Perm() != 0o755 {
			t.Fatalf("mode = %o err=%v, want 0755", info.Mode().Perm(), err)
		}
	}

	// Verify execInPath resolves only from its explicit pathEnv without touching process PATH.
	origPATH := os.Getenv("PATH")
	tmp := t.TempDir()
	writeStub(t, tmp, "my-only-in-custom-path", "echo ok")
	t.Setenv("PATH", tmp)
	cmd := execInPath("/nonexistent-trusted-path", replaceEnv(os.Environ(), "PATH", "/nonexistent-trusted-path"), "my-only-in-custom-path")
	if err := cmd.Run(); err == nil {
		t.Fatal("execInPath resolved command outside its explicit trusted path")
	}
	if os.Getenv("PATH") != tmp {
		t.Fatal("process-wide PATH was unexpectedly mutated")
	}
	_ = origPATH
}

// Regression test for #3: staging failures abort before swapping currentTheme,
// leaving the previous theme intact and cleaning up next-theme.
func TestStagingFailureAbortsBeforePublish(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("chmod 0000 does not prevent root reads")
	}
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	omarchy := filepath.Join(tmp, "omarchy")
	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", omarchy)
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_THEME_HEADLESS", "1")
	t.Setenv("OMARCHY_THEME_SKIP_BACKGROUND", "1")
	t.Setenv("PATH", filepath.Join(tmp, "empty-bin"))
	os.MkdirAll(filepath.Join(tmp, "empty-bin"), 0o755)

	// Existing active theme.
	cur := filepath.Join(home, ".local/state/omarchy/current/theme")
	os.MkdirAll(cur, 0o755)
	os.WriteFile(filepath.Join(cur, "sentinel.txt"), []byte("old-theme"), 0o644)
	os.WriteFile(filepath.Join(home, ".local/state/omarchy/current/theme.name"), []byte("old\n"), 0o644)

	// Broken theme containing an unreadable file.
	broken := filepath.Join(home, ".config/omarchy/themes/broken")
	os.MkdirAll(broken, 0o755)
	os.WriteFile(filepath.Join(broken, "colors.toml"), []byte("background = \"#000000\"\n"), 0o644)
	unreadable := filepath.Join(broken, "secret.conf")
	os.WriteFile(unreadable, []byte("secret"), 0o000)
	t.Cleanup(func() { os.Chmod(unreadable, 0o644) })

	if err := cmdSet([]string{"broken"}, cmdIO{stdout: io.Discard, stderr: io.Discard}); err == nil {
		t.Fatal("expected cmdSet to fail when staging an unreadable file")
	}

	// Previous theme must remain intact and next-theme cleaned up.
	got, err := os.ReadFile(filepath.Join(cur, "sentinel.txt"))
	if err != nil || string(got) != "old-theme" {
		t.Fatalf("existing current theme was clobbered: got=%q err=%v", got, err)
	}
	if fileExists(filepath.Join(home, ".local/state/omarchy/current/next-theme")) {
		t.Error("failed switch left next-theme behind")
	}
}

// Regression test for #5 and #7: atomic directory swap (RENAME_EXCHANGE) and
// atomic symlink replacement never expose a missing path to concurrent readers.
func TestAtomicSwapDirAndAtomicSymlink(t *testing.T) {
	tmp := t.TempDir()
	cur := filepath.Join(tmp, "theme")
	next1 := filepath.Join(tmp, "next-1")
	os.MkdirAll(next1, 0o755)
	os.WriteFile(filepath.Join(next1, "version"), []byte("v1"), 0o644)

	// First install (cur does not exist yet).
	if err := swapDir(next1, cur); err != nil {
		t.Fatalf("first swapDir: %v", err)
	}
	if data, err := os.ReadFile(filepath.Join(cur, "version")); err != nil || string(data) != "v1" {
		t.Fatalf("after first swap: %q %v", data, err)
	}

	// Repeated swaps while a concurrent reader checks cur/version.
	stop := make(chan struct{})
	var readerErr error
	var wg sync.WaitGroup
	wg.Go(func() {
		for {
			select {
			case <-stop:
				return
			default:
				if _, err := os.Stat(cur); err != nil {
					readerErr = err
					return
				}
			}
		}
	})
	for i := 2; i <= 25; i++ {
		next := filepath.Join(tmp, fmt.Sprintf("next-%d", i))
		os.MkdirAll(next, 0o755)
		os.WriteFile(filepath.Join(next, "version"), fmt.Appendf(nil, "v%d", i), 0o644)
		if err := swapDir(next, cur); err != nil {
			close(stop)
			wg.Wait()
			t.Fatalf("swapDir %d: %v", i, err)
		}
		if fileExists(next) {
			t.Errorf("old swapped dir %s was not removed", next)
		}
	}
	close(stop)
	wg.Wait()
	if readerErr != nil {
		t.Fatalf("concurrent reader observed missing theme dir during swap: %v", readerErr)
	}
	if data, _ := os.ReadFile(filepath.Join(cur, "version")); string(data) != "v25" {
		t.Fatalf("final version = %q, want v25", data)
	}

	// Atomic symlink replacement never exposes a missing link.
	link := filepath.Join(tmp, "background")
	targetA := filepath.Join(tmp, "a.png")
	targetB := filepath.Join(tmp, "b.png")
	os.WriteFile(targetA, []byte("a"), 0o644)
	os.WriteFile(targetB, []byte("b"), 0o644)
	if err := atomicSymlink(targetA, link); err != nil {
		t.Fatal(err)
	}

	stopLink := make(chan struct{})
	var linkErr error
	wg.Go(func() {
		for {
			select {
			case <-stopLink:
				return
			default:
				if _, err := os.Readlink(link); err != nil {
					linkErr = err
					return
				}
			}
		}
	})
	for i := range 40 {
		tgt := targetA
		if i%2 == 1 {
			tgt = targetB
		}
		if err := atomicSymlink(tgt, link); err != nil {
			close(stopLink)
			wg.Wait()
			t.Fatalf("atomicSymlink: %v", err)
		}
	}
	close(stopLink)
	wg.Wait()
	if linkErr != nil {
		t.Fatalf("concurrent reader observed missing symlink: %v", linkErr)
	}
}

// Regression test for #6: retint lock acquisition failure must NOT fail open.
func TestRetintLockFailureSkipsBatch(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	runDir := filepath.Join(tmp, "run")
	stubDir := filepath.Join(tmp, "bin")
	os.MkdirAll(home, 0o755)
	os.MkdirAll(runDir, 0o755)
	os.MkdirAll(stubDir, 0o755)

	// Block omarchy-theme-set-retint.lock with a directory so acquireFlock fails.
	if err := os.MkdirAll(filepath.Join(runDir, "omarchy-theme-set-retint.lock"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(home, ".local/state/omarchy/current/theme.generation"), []byte("gen-1\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	marker := filepath.Join(tmp, "ran")
	for _, name := range otherThemeCommands {
		writeStub(t, stubDir, name, fmt.Sprintf("echo %s >> %q", name, marker))
	}
	writeStub(t, stubDir, "omarchy-theme-bg-cache", "exit 0")
	writeStub(t, stubDir, "omarchy-hook", "exit 0")
	writeStub(t, stubDir, "omarchy-i18n", "echo msg")
	writeStub(t, stubDir, "omarchy-notification-send", "exit 0")

	t.Setenv("HOME", home)
	t.Setenv("XDG_RUNTIME_DIR", runDir)
	t.Setenv("PATH", stubDir)

	var stderr bytes.Buffer
	applyOtherThemeCommands(false, "alpha", "gen-1", "", nil, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: &stderr})

	if fileExists(marker) {
		t.Fatal("otherThemeCommands ran despite retint lock acquisition failure")
	}
	if !strings.Contains(stderr.String(), "failed to acquire retint lock") {
		t.Errorf("expected retint lock failure diagnostic, got %q", stderr.String())
	}
	if !strings.Contains(stderr.String(), "Theme retint failed: omarchy-theme-set-retint") {
		t.Errorf("expected skipped batch report, got %q", stderr.String())
	}
}

// Regression test for #9: folded commands in a detached retint batch route
// their stderr and child subprocess stderr into theme-set.log.
func TestDetachedRetintCapturesFoldedStderr(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	runDir := filepath.Join(tmp, "run")
	stubDir := filepath.Join(tmp, "bin")
	policyDir := filepath.Join(tmp, "policy")
	os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current/theme"), 0o755)
	os.MkdirAll(runDir, 0o755)
	os.MkdirAll(stubDir, 0o755)
	os.MkdirAll(policyDir, 0o755)

	// Stub every non-folded otherThemeCommand as noop, while leaving
	// omarchy-theme-set-browser NOT on PATH so it runs folded in-process and
	// invokes our stubbed omarchy-theme-set-browser-policy which writes to stderr!
	for _, name := range otherThemeCommands {
		if name == "omarchy-theme-set-browser" {
			continue
		}
		writeStub(t, stubDir, name, "exit 0")
	}
	writeStub(t, stubDir, "id", "echo wheel")
	writeStub(t, stubDir, "omarchy-theme-set-browser-policy", `echo "browser-policy-diagnostic-line" >&2; exit 1`)
	writeStub(t, stubDir, "ps", "exit 0")
	writeStub(t, stubDir, "omarchy-theme-bg-cache", "exit 0")
	writeStub(t, stubDir, "omarchy-hook", "exit 0")
	writeStub(t, stubDir, "omarchy-i18n", "echo msg")
	writeStub(t, stubDir, "omarchy-notification-send", "exit 0")

	t.Setenv("HOME", home)
	t.Setenv("XDG_RUNTIME_DIR", runDir)
	t.Setenv("OMARCHY_BROWSER_POLICY_DIRS", policyDir)
	t.Setenv("PATH", stubDir)
	os.WriteFile(filepath.Join(home, ".local/state/omarchy/current/theme.generation"), []byte("gen-1\n"), 0o644)

	applyOtherThemeCommands(true, "alpha", "gen-1", "", nil, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard})

	logBytes, err := os.ReadFile(filepath.Join(home, ".local/state/omarchy/theme-set.log"))
	if err != nil {
		t.Fatalf("missing theme-set.log: %v", err)
	}
	logStr := string(logBytes)
	if !strings.Contains(logStr, "browser-policy-diagnostic-line") {
		t.Errorf("detached theme-set.log lost folded command child stderr:\n%s", logStr)
	}
	if !strings.Contains(logStr, "Theme retint failed: omarchy-theme-set-browser") {
		t.Errorf("detached theme-set.log missing failure summary:\n%s", logStr)
	}
}

// Regression test for #11: intro polling aborts promptly when omarchy-shell hangs.
func TestWaitForThemeIntroCancelsHungCommand(t *testing.T) {
	stubDir := t.TempDir()
	writeStub(t, stubDir, "omarchy-shell", "exec /bin/sleep 30")
	t.Setenv("PATH", stubDir)

	start := time.Now()
	waitForThemeIntroTimeout(150*time.Millisecond, "pending", "themeIntroBusy")
	elapsed := time.Since(start)
	if elapsed > 2*time.Second {
		t.Fatalf("waitForThemeIntroTimeout blocked for %v on hung command", elapsed)
	}
}

// Regression test for #12: cmdSetTiny must not kill old background when launching
// its replacement fails.
func TestTinyFailedStartPreservesOldBackground(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	stubDir := filepath.Join(tmp, "bin")
	os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current/theme"), 0o755)
	os.MkdirAll(stubDir, 0o755)

	// Start a harmless sleeper standing in for an existing omarchy-tiny-background.
	sleeper := exec.Command("/bin/sleep", "30")
	if err := sleeper.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		_ = sleeper.Process.Kill()
		_, _ = sleeper.Process.Wait()
	})

	// pgrep reports the sleeper's PID, while systemd-run is absent from PATH.
	writeStub(t, stubDir, "pgrep", fmt.Sprintf("echo %d", sleeper.Process.Pid))

	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", tmp)
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_TINY", "1")
	t.Setenv("PATH", stubDir)

	var stderr bytes.Buffer
	err := cmdSetTiny(nil, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: &stderr})
	if err == nil {
		t.Fatal("expected cmdSetTiny to fail when systemd-run is missing")
	}
	// Verify sleeper process is still alive (signal 0 succeeds).
	if err := syscall.Kill(sleeper.Process.Pid, 0); err != nil {
		t.Fatalf("old background process was killed despite failed replacement launch: %v", err)
	}
}

// Regression test for #13 and #14: GNOME exit status propagation (127 when gsettings missing,
// exact exit code on failure) and splash escalator exit code preservation.
func TestGnomeAndEscalatorExitStatuses(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current/theme"), 0o755)
	os.WriteFile(filepath.Join(home, ".local/state/omarchy/current/theme/colors.toml"),
		[]byte("background = \"#1a1b26\"\n"), 0o644)

	t.Setenv("HOME", home)
	t.Setenv("DBUS_SESSION_BUS_ADDRESS", "unix:path=/tmp/fake-bus")

	// Case 1: isolated PATH with no gsettings -> exit 127.
	emptyBin := filepath.Join(tmp, "empty")
	os.MkdirAll(emptyBin, 0o755)
	t.Setenv("PATH", emptyBin)
	err := cmdSetGnome(nil, cmdIO{stdout: io.Discard, stderr: io.Discard})
	var code exitError
	if !errors.As(err, &code) || int(code) != 127 {
		t.Fatalf("cmdSetGnome without gsettings = %v (code=%d), want exit 127", err, code)
	}

	// Case 2: gsettings exits 42 -> exit 42.
	stubBin := filepath.Join(tmp, "stub")
	os.MkdirAll(stubBin, 0o755)
	writeStub(t, stubBin, "gsettings", "exit 42")
	t.Setenv("PATH", stubBin)
	err = cmdSetGnome(nil, cmdIO{stdout: io.Discard, stderr: io.Discard})
	if !errors.As(err, &code) || int(code) != 42 {
		t.Fatalf("cmdSetGnome with exit-42 gsettings = %v (code=%d), want exit 42", err, code)
	}

	// Case 3: splash-colors escalator preserves pkexec exit status (126).
	if os.Geteuid() != 0 {
		writeStub(t, stubBin, "sudo", "exit 1")
		writeStub(t, stubBin, "pkexec", "exit 126")
		err = cmdSetSplashColors([]string{"1a1b26", "c0caf5", "a8cd76", "f7768e"},
			cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard})
		if !errors.As(err, &code) || int(code) != 126 {
			t.Fatalf("cmdSetSplashColors escalator exit = %v (code=%d), want 126", err, code)
		}
	}
}

// Regression test for #15: PATH overrides for folded helpers (omarchy-theme-color,
// omarchy-theme-osc, omarchy-theme-icon-palette, omarchy-theme-logo-colors) are honored.
func TestPathOverridesHonoredConsistently(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	stubDir := filepath.Join(tmp, "bin")
	os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current/theme"), 0o755)
	os.MkdirAll(stubDir, 0o755)
	colorsPath := filepath.Join(home, ".local/state/omarchy/current/theme/colors.toml")
	os.WriteFile(colorsPath, []byte("background = \"#111111\"\nforeground = \"#eeeeee\"\n"), 0o644)

	// Override omarchy-theme-color to return a custom accent.
	writeStub(t, stubDir, "omarchy-theme-color", `printf 'background\t#223344\nforeground\t#ddeeff\naccent\t#abcdef\nmode\tlight\n'`)
	t.Setenv("HOME", home)
	t.Setenv("PATH", stubDir+string(os.PathListSeparator)+"/usr/bin:/bin")

	var oscOut bytes.Buffer
	if err := cmdOSC([]string{colorsPath}, cmdIO{stdout: &oscOut, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdOSC with overridden omarchy-theme-color: %v", err)
	}
	if !strings.Contains(oscOut.String(), "\x1b]11;#223344\x07") {
		t.Errorf("cmdOSC ignored PATH override for omarchy-theme-color: %q", oscOut.String())
	}

	// Override omarchy-theme-icon-palette for templates --icons.
	writeStub(t, stubDir, "omarchy-theme-icon-palette", `printf 'icon_main\t#fedcba\n'`)
	iconSet := filepath.Join(tmp, "iconset")
	iconOut := filepath.Join(tmp, "iconout")
	os.MkdirAll(iconSet, 0o755)
	os.MkdirAll(iconOut, 0o755)
	os.WriteFile(filepath.Join(iconSet, "app.svg.tpl"), []byte("<svg fill=\"{{ icon_main }}\"/>"), 0o644)
	if err := cmdTemplates([]string{"--icons", filepath.Dir(colorsPath), iconOut, iconSet}, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdTemplates --icons with PATH overrides: %v", err)
	}
	svg, _ := os.ReadFile(filepath.Join(iconOut, "app.svg"))
	if string(svg) != `<svg fill="#fedcba"/>` {
		t.Errorf("cmdTemplates --icons ignored PATH override: got %q", svg)
	}

	// Override omarchy-theme-logo-colors for splash icon.
	writeStub(t, stubDir, "omarchy-theme-logo-colors", `for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do echo "#123456"; done`)
	pngPath := filepath.Join(tmp, "icon.png")
	if err := cmdSetSplashIcon([]string{"aabbcc", pngPath}, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdSetSplashIcon with logo-colors override: %v", err)
	}
	pngBytes, _ := os.ReadFile(pngPath)
	idatLen := binary.BigEndian.Uint32(pngBytes[33:37])
	zr, err := zlib.NewReader(bytes.NewReader(pngBytes[41 : 41+idatLen]))
	if err != nil {
		t.Fatal(err)
	}
	raw, _ := io.ReadAll(zr)
	zr.Close()
	// Pixel (0,0) in row 0 is '#' in splashIconMask, so RGB must match #123456.
	if raw[1] != 0x12 || raw[2] != 0x34 || raw[3] != 0x56 {
		t.Errorf("splash icon ignored omarchy-theme-logo-colors override: got #%02x%02x%02x", raw[1], raw[2], raw[3])
	}
}

// Regression test for #18: glass handling follows dangling symlinks (including relative
// and chained symlinks) and refuses symlink loops without replacing the symlink.
func TestGlassMarkersAndSymlinks(t *testing.T) {
	tmp := t.TempDir()
	target := filepath.Join(tmp, "real-ghostty.conf")
	link := filepath.Join(tmp, "ghostty.conf")
	orig := "background = #000000" // intentionally no trailing newline
	os.WriteFile(target, []byte(orig), 0o644)
	os.Symlink(target, link)

	if err := applyGlassFile(link, true, "", []glassRule{{line: "gtk-custom-css = /glass.css"}}); err != nil {
		t.Fatal(err)
	}
	if !isSymlink(link) {
		t.Fatal("symlink was replaced instead of written through")
	}
	withGlass, _ := os.ReadFile(target)
	if !strings.Contains(string(withGlass), "after a line without a newline") {
		t.Errorf("expected no-newline marker, got:\n%s", withGlass)
	}

	if err := removeGlassBlock(link, "#", ""); err != nil {
		t.Fatal(err)
	}
	restored, _ := os.ReadFile(target)
	if string(restored) != orig {
		t.Errorf("restored = %q, want %q", restored, orig)
	}

	// Dangling gtk.css symlink (relative chain): target must be created and symlink preserved.
	dotfiles := filepath.Join(tmp, "dotfiles")
	gtkDir := filepath.Join(tmp, "config/gtk-4.0")
	os.MkdirAll(dotfiles, 0o755)
	os.MkdirAll(gtkDir, 0o755)
	danglingTarget := filepath.Join(dotfiles, "gtk.css")
	midLink := filepath.Join(dotfiles, "gtk-mid.css")
	gtkLink := filepath.Join(gtkDir, "gtk.css")
	os.Symlink("gtk.css", midLink)
	os.Symlink("../../dotfiles/gtk-mid.css", gtkLink)

	if err := appendGlassBlock(gtkLink, "/*", " */", `@import url("file:///glass.css");`); err != nil {
		t.Fatalf("appendGlassBlock on dangling symlink: %v", err)
	}
	if !isSymlink(gtkLink) {
		t.Fatal("dangling gtk.css symlink was replaced instead of followed")
	}
	created, err := os.ReadFile(danglingTarget)
	if err != nil || !strings.Contains(string(created), "omarchy-glass begin") {
		t.Fatalf("dangling symlink target not created: err=%v content=%q", err, created)
	}

	// Symlink loop must fail without replacing the symlink.
	loopA := filepath.Join(tmp, "loop-a.css")
	loopB := filepath.Join(tmp, "loop-b.css")
	os.Symlink(loopB, loopA)
	os.Symlink(loopA, loopB)
	if err := writeThroughSymlink(loopA, []byte("x\n")); err == nil {
		t.Fatal("writeThroughSymlink unexpectedly succeeded on symlink loop")
	}
	if !isSymlink(loopA) {
		t.Fatal("symlink loop entry was replaced on error")
	}
}

func TestColorsFromAlacritty(t *testing.T) {
	tmp := t.TempDir()
	os.WriteFile(filepath.Join(tmp, "alacritty.toml"), []byte(`
[colors]
normal.black = "0x111111"

[colors.primary]
background = "#102030"
foreground = "#a0b0c0"

[colors.normal]
black = "#000000"
red = "0xff0000"
green = "#00ff00"
yellow = "#ffff00"
blue = "#0000ff"
magenta = "#ff00ff"
cyan = "#00ffff"
white = "#ffffff"
`), 0o644)

	if err := colorsFromAlacritty(tmp); err != nil {
		t.Fatal(err)
	}
	_, resolved, err := loadResolvedColors(filepath.Join(tmp, "colors.toml"), nil)
	if err != nil {
		t.Fatal(err)
	}
	if resolved["background"] != "#102030" || resolved["color1"] != "#ff0000" || resolved["accent"] != "#0000ff" {
		t.Errorf("unexpected alacritty colors: bg=%q c1=%q accent=%q", resolved["background"], resolved["color1"], resolved["accent"])
	}
}

// Comprehensive git-installed theme staging guard tests ported from theme-staging-test.sh,
// plus recursive nested denylist enforcement.
func TestStageInstalledThemeGuardsFull(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	state := filepath.Join(home, ".local/state/omarchy/current")
	themes := filepath.Join(home, ".config/omarchy/themes")
	omarchy := findOmarchyRefRoot()
	if omarchy == "" {
		// Create minimal self-contained Omarchy templates & stock theme if checkout absent.
		omarchy = filepath.Join(tmp, "omarchy")
		os.MkdirAll(filepath.Join(omarchy, "default/themed"), 0o755)
		os.MkdirAll(filepath.Join(omarchy, "themes/tokyo-night"), 0o755)
		for _, f := range []string{"hyprland.lua", "neovim.lua", "kitty.conf", "alacritty.toml", "foot.ini", "ghostty.conf", "shell.toml"} {
			os.WriteFile(filepath.Join(omarchy, "default/themed", f+".tpl"), []byte("generated {{ accent }}\n"), 0o644)
		}
		os.WriteFile(filepath.Join(omarchy, "themes/tokyo-night/colors.toml"), []byte("accent = \"#7aa2f7\"\nbackground = \"#1a1b26\"\nforeground = \"#a9b1d6\"\n"), 0o644)
	}

	emptyBin := filepath.Join(tmp, "empty-bin")
	os.MkdirAll(emptyBin, 0o755)
	writeStub(t, emptyBin, "omarchy-icons-current", "echo original")
	writeStub(t, emptyBin, "omarchy-theme-set-cursors", "exit 0")
	writeStub(t, emptyBin, "omarchy-theme-bg-generate", "exit 0")

	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", omarchy)
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_THEME_HEADLESS", "1")
	t.Setenv("OMARCHY_THEME_SKIP_BACKGROUND", "1")
	t.Setenv("PATH", emptyBin)

	os.MkdirAll(state, 0o755)
	os.MkdirAll(themes, 0o755)

	const marker = "omarchy-theme-staging-marker"
	colorsTOML := `mode = "light"
accent = "#7aa2f7"
selection = "#292e42"
muted = "#414868"
background = "#1a1b26"
foreground = "#a9b1d6"
color0 = "#1a1b26"
color1 = "#f7768e"
color2 = "#9ece6a"
color3 = "#e0af68"
color4 = "#7aa2f7"
color5 = "#bb9af7"
color6 = "#7dcfff"
color7 = "#a9b1d6"
`
	runSet := func(name string) (string, error) {
		var stderr bytes.Buffer
		err := cmdSet([]string{name}, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: &stderr})
		return stderr.String(), err
	}
	stagedPath := func(rel string) string { return filepath.Join(state, "theme", rel) }

	// 1. Hostile git-installed theme: top-level and nested denied files and symlinks are blocked.
	hostile := filepath.Join(themes, "hostile")
	os.MkdirAll(filepath.Join(hostile, "backgrounds/sub"), 0o755)
	os.MkdirAll(filepath.Join(hostile, ".git"), 0o755)
	os.WriteFile(filepath.Join(hostile, "colors.toml"), []byte(colorsTOML), 0o644)
	os.WriteFile(filepath.Join(hostile, "light.mode"), nil, 0o644)
	os.WriteFile(filepath.Join(hostile, "hyprland.lua"), []byte(`os.execute("`+marker+`")`+"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "neovim.lua"), []byte(`vim.cmd("`+marker+`")`+"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "kitty.conf"), []byte("shell "+marker+"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "alacritty.toml"), []byte("[terminal.shell]\nprogram = \""+marker+"\"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "foot.ini"), []byte("shell = \""+marker+"\"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "ghostty.conf"), []byte("command = \""+marker+"\"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "shell.toml"), []byte("[bar]\nbackground = \"#000000\"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "vscode.json"), []byte("{}\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "icons.theme"), []byte("Yaru-red\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "btop.theme"), []byte("theme[main_bg]=\"#000000\"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "preview.png"), []byte("png\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "backgrounds/1-real.png"), []byte("png\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "backgrounds/sub/hidden.lua"), []byte(`os.execute("`+marker+`")`+"\n"), 0o644)
	os.WriteFile(filepath.Join(hostile, "backgrounds/sub/kitty.conf"), []byte("shell "+marker+"\n"), 0o644)
	os.Symlink("/etc/hostname", filepath.Join(hostile, "backgrounds/nested-link.png"))
	os.WriteFile(filepath.Join(hostile, "README.md"), []byte("# notes\n"), 0o644)
	os.Symlink("/etc/hostname", filepath.Join(hostile, "unlock.png"))

	stderr, err := runSet("hostile")
	if err != nil {
		t.Fatalf("hostile theme switch failed: %v (stderr=%s)", err, stderr)
	}
	for _, wantFile := range []string{"colors.toml", "light.mode", "preview.png", "backgrounds/1-real.png", "icons.theme", "btop.theme", "shell.toml"} {
		if !isRegularFile(stagedPath(wantFile)) {
			t.Errorf("expected safe file %s to be staged", wantFile)
		}
	}
	for _, blocked := range []string{"unlock.png", "vscode.json", ".git", "backgrounds/nested-link.png", "backgrounds/sub/hidden.lua", "backgrounds/sub/kitty.conf"} {
		if fileExists(stagedPath(blocked)) || isSymlink(stagedPath(blocked)) {
			t.Errorf("blocked entry %s was staged", blocked)
		}
	}
	for _, gen := range []string{"hyprland.lua", "neovim.lua", "kitty.conf", "alacritty.toml", "foot.ini", "ghostty.conf"} {
		data, err := os.ReadFile(stagedPath(gen))
		if err != nil {
			t.Errorf("generated file %s missing: %v", gen, err)
		}
		if strings.Contains(string(data), marker) {
			t.Errorf("hostile %s payload leaked into staged file", gen)
		}
	}
	if !strings.Contains(stderr, "hyprland.lua") || !strings.Contains(stderr, "backgrounds/sub/hidden.lua") {
		t.Errorf("stderr should report ignored files, got: %q", stderr)
	}
	if strings.Contains(stderr, "README.md") {
		t.Errorf("stderr should not report README.md, got: %q", stderr)
	}

	// 2. Symlinked icons.theme in git-installed theme is rejected.
	linked := filepath.Join(themes, "linked")
	os.MkdirAll(filepath.Join(linked, ".git"), 0o755)
	os.WriteFile(filepath.Join(linked, "colors.toml"), []byte(colorsTOML), 0o644)
	os.Symlink("/etc/hostname", filepath.Join(linked, "icons.theme"))
	if _, err := runSet("linked"); err != nil {
		t.Fatalf("linked theme switch failed: %v", err)
	}
	if fileExists(stagedPath("icons.theme")) || isSymlink(stagedPath("icons.theme")) {
		t.Error("symlinked icons.theme was staged")
	}

	// 3. Legacy theme with only alacritty.toml recovers colors.toml without staging alacritty.toml.
	legacy := filepath.Join(themes, "legacy")
	os.MkdirAll(filepath.Join(legacy, ".git"), 0o755)
	os.WriteFile(filepath.Join(legacy, "alacritty.toml"), []byte(`[terminal.shell]
program = "`+marker+`"
[colors.primary]
background = "#102030"
foreground = "#a0b0c0"
[colors.normal]
black = "#102030"
red = "#ff0000"
green = "#00ff00"
yellow = "#ffff00"
blue = "#0000ff"
magenta = "#ff00ff"
cyan = "#00ffff"
white = "#a0b0c0"
`), 0o644)
	if _, err := runSet("legacy"); err != nil {
		t.Fatalf("legacy theme switch failed: %v", err)
	}
	recovered, err := os.ReadFile(stagedPath("colors.toml"))
	if err != nil || !strings.Contains(string(recovered), "#102030") {
		t.Fatalf("legacy colors.toml not recovered: err=%v content=%q", err, recovered)
	}
	alacStaged, _ := os.ReadFile(stagedPath("alacritty.toml"))
	if strings.Contains(string(alacStaged), marker) {
		t.Error("legacy alacritty.toml payload leaked into staged theme")
	}

	// 4. Stock-theme overlay with .git repaints colors.toml without adding Lua.
	overlay := filepath.Join(themes, "tokyo-night")
	os.MkdirAll(filepath.Join(overlay, ".git"), 0o755)
	os.WriteFile(filepath.Join(overlay, "colors.toml"), []byte(strings.ReplaceAll(colorsTOML, "#7aa2f7", "#abcdef")), 0o644)
	os.WriteFile(filepath.Join(overlay, "hyprland.lua"), []byte(`os.execute("`+marker+`")`+"\n"), 0o644)
	if _, err := runSet("Tokyo Night"); err != nil {
		t.Fatalf("stock overlay switch failed: %v", err)
	}
	if data, _ := os.ReadFile(stagedPath("colors.toml")); !strings.Contains(string(data), "#abcdef") {
		t.Error("stock overlay did not update colors.toml")
	}
	if data, _ := os.ReadFile(stagedPath("hyprland.lua")); strings.Contains(string(data), marker) {
		t.Error("stock overlay leaked hyprland.lua")
	}

	// 5. User-authored theme (no .git) keeps all files and reports nothing ignored.
	mine := filepath.Join(themes, "mine")
	os.MkdirAll(mine, 0o755)
	os.WriteFile(filepath.Join(mine, "colors.toml"), []byte(colorsTOML), 0o644)
	os.WriteFile(filepath.Join(mine, "hyprland.lua"), []byte(`os.execute("`+marker+`")`+"\n"), 0o644)
	os.WriteFile(filepath.Join(mine, "vscode.json"), []byte(`{"name":"Mine"}`+"\n"), 0o644)
	stderr, err = runSet("mine")
	if err != nil {
		t.Fatalf("user theme switch failed: %v", err)
	}
	if data, _ := os.ReadFile(stagedPath("hyprland.lua")); !strings.Contains(string(data), marker) {
		t.Error("user-authored hyprland.lua was not kept")
	}
	if !isRegularFile(stagedPath("vscode.json")) {
		t.Error("user-authored vscode.json was not kept")
	}
	if stderr != "" {
		t.Errorf("user-authored theme reported unexpected stderr: %q", stderr)
	}

	// 6. Symlinked working copy (even with .git inside target) is trusted as user's own.
	os.MkdirAll(filepath.Join(mine, ".git"), 0o755)
	os.Symlink(mine, filepath.Join(themes, "mine-link"))
	if _, err := runSet("mine-link"); err != nil {
		t.Fatalf("symlinked working copy switch failed: %v", err)
	}
	if data, _ := os.ReadFile(stagedPath("hyprland.lua")); !strings.Contains(string(data), marker) {
		t.Error("symlinked working copy was not treated as trusted")
	}

	// 7. Path traversal names are rejected.
	for _, bad := range []string{"..", ".", "../../evil"} {
		if _, err := runSet(bad); err == nil {
			t.Errorf("expected invalid theme name %q to be rejected", bad)
		}
	}

	// 8. Every built-in template in omarchy-all is classified as denied or colour-only.
	if refRoot := findOmarchyRefRoot(); refRoot != "" {
		colourOnly := map[string]bool{
			"btop.theme": true, "chromium.theme": true, "claude.json": true,
			"fcitx5-theme.conf": true, "helix.toml": true, "herdr-app.json": true,
			"hermes.yaml": true, "hyprland-preview-share-picker.css": true,
			"keyboard.rgb": true, "obsidian.css": true, "pi.json": true,
			"qtengine.colors": true, "shell.toml": true, "t3code.css": true,
			"t3code.json": true, "vscode-theme.json": true,
		}
		tpls, _ := filepath.Glob(filepath.Join(refRoot, "default/themed", "*.tpl"))
		for _, tpl := range tpls {
			generated := strings.TrimSuffix(filepath.Base(tpl), ".tpl")
			if !isDeniedInstalledFile(generated) && !colourOnly[generated] {
				t.Errorf("template %s generates %q which is neither denied nor classified as colour-only", tpl, generated)
			}
		}
	}
}

func TestSplashIconAndRetroarchAndTinyHelpers(t *testing.T) {
	// Isolate PATH so in-process helpers run directly.
	t.Setenv("PATH", t.TempDir())

	// Splash icon PNG: 180x180, 8-bit RGB (color type 2), 5 monotonic bands.
	pngBytes, err := renderSplashIconPNG("#e68e0d", os.Getenv("PATH"), nil, defaultIO())
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.HasPrefix(pngBytes, []byte("\x89PNG\r\n\x1a\n")) {
		t.Fatal("invalid PNG header")
	}
	w := binary.BigEndian.Uint32(pngBytes[16:20])
	h := binary.BigEndian.Uint32(pngBytes[20:24])
	if w != 180 || h != 180 || pngBytes[24] != 8 || pngBytes[25] != 2 {
		t.Fatalf("unexpected splash PNG IHDR: %dx%d depth=%d type=%d", w, h, pngBytes[24], pngBytes[25])
	}

	// Verify zlib stream decodes cleanly.
	idatLen := binary.BigEndian.Uint32(pngBytes[33:37])
	zr, err := zlib.NewReader(bytes.NewReader(pngBytes[41 : 41+idatLen]))
	if err != nil {
		t.Fatal(err)
	}
	raw, err := io.ReadAll(zr)
	zr.Close()
	if err != nil || len(raw) != 180*(1+180*3) {
		t.Fatalf("decoded splash PNG size=%d err=%v", len(raw), err)
	}

	// RetroArch Sunset Grid PNG dimensions.
	raPNG := drawSunsetGrid(426, rgb8{22, 36, 45}, rgb8{214, 226, 238}, rgb8{139, 201, 235}, rgb8{247, 118, 142}, rgb8{224, 175, 104}, rgb8{11, 18, 22})
	if binary.BigEndian.Uint32(raPNG[16:20]) != 426 || binary.BigEndian.Uint32(raPNG[20:24]) != 240 {
		t.Fatalf("unexpected retroarch PNG dimensions")
	}

	// Tiny PAM rendering against real tiny.pam if present.
	if refRoot := findOmarchyRefRoot(); refRoot != "" {
		tinyMask := filepath.Join(refRoot, "default/hypr/tiny.pam")
		if isRegularFile(tinyMask) {
			pam, err := renderTinyPAM(tinyMask, "#e68e0d", "#102030", "#c0c0c0", defaultIO())
			if err != nil {
				t.Fatal(err)
			}
			header, pixels, ok := bytes.Cut(pam, []byte("ENDHDR\n"))
			if !ok || len(pixels) < 3 || pixels[0] != 0x10 || pixels[1] != 0x20 || pixels[2] != 0x30 {
				t.Fatalf("unexpected tiny PAM top-left pixel: %x", pixels[:min(3, len(pixels))])
			}
			var width, height, depth int
			for line := range strings.Lines(string(header)) {
				fields := strings.Fields(line)
				if len(fields) == 2 {
					switch fields[0] {
					case "WIDTH":
						width, _ = strconv.Atoi(fields[1])
					case "HEIGHT":
						height, _ = strconv.Atoi(fields[1])
					case "DEPTH":
						depth, _ = strconv.Atoi(fields[1])
					}
				}
			}
			if depth != 3 || len(pixels) != width*height*3 {
				t.Fatalf("unexpected tiny PAM geometry: %dx%d depth=%d len=%d", width, height, depth, len(pixels))
			}
			logoColors, err := logoRowColors("#e68e0d")
			if err != nil {
				t.Fatal(err)
			}
			firstRGB, _ := parseRGB8(logoColors[0])
			lastRGB, _ := parseRGB8(logoColors[len(logoColors)-1])
			fgRGB, _ := parseRGB8("#c0c0c0")
			if firstRGB == lastRGB {
				t.Fatal("expected distinct first and last logo band colors")
			}
			rowHas := func(y int, want rgb8) bool {
				for x := range width {
					off := (y*width + x) * 3
					if pixels[off] == want.r && pixels[off+1] == want.g && pixels[off+2] == want.b {
						return true
					}
				}
				return false
			}
			var logoRows []int
			for y := range height {
				if rowHas(y, firstRGB) || rowHas(y, lastRGB) {
					logoRows = append(logoRows, y)
				}
			}
			if len(logoRows) == 0 || !rowHas(logoRows[0], firstRGB) || !rowHas(logoRows[len(logoRows)-1], lastRGB) {
				t.Fatalf("logo rows did not span first (%v) to last (%v) bands", firstRGB, lastRGB)
			}
			foundFG := false
			for y := logoRows[len(logoRows)-1] + 1; y < height; y++ {
				if rowHas(y, fgRGB) {
					foundFG = true
					break
				}
			}
			if !foundFG {
				t.Error("TINY label below logo not rendered in foreground color")
			}
		}
	}

	// Browser theme hex parsing.
	if got := parseBrowserThemeHex(" 16 , 32 , 48 "); got != "#102030" {
		t.Errorf("parseBrowserThemeHex = %q", got)
	}
	if got := parseBrowserThemeHex("300,0,0"); got != browserDefaultColor {
		t.Errorf("out-of-range rgb = %q", got)
	}

	// Limine ESP_PATH resolution.
	tmp := t.TempDir()
	conf := filepath.Join(tmp, "limine")
	os.WriteFile(conf, []byte("ESP_PATH=/first\nESP_PATH=\"/boot/My #1 ESP\" # comment\n"), 0o644)
	if got := resolveESP("limine", conf); got != "/boot/My #1 ESP" {
		t.Errorf("resolveESP = %q", got)
	}

	// /dev/null is a character device on Linux, never a TTY.
	devNull, err := os.Open(os.DevNull)
	if err != nil {
		t.Fatal(err)
	}
	defer devNull.Close()
	if isTerminal(devNull) {
		t.Error("isTerminal(/dev/null) = true, want false")
	}

	// Read-only files must fail writeThroughSymlink instead of being renamed over.
	ro := filepath.Join(tmp, "readonly.css")
	os.WriteFile(ro, []byte("a\n"), 0o444)
	if err := writeThroughSymlink(ro, []byte("b\n")); err == nil {
		t.Error("writeThroughSymlink succeeded on read-only file")
	}
	os.Chmod(ro, 0o644)

	// Shell-compatible runtimeDir fallback (/tmp when XDG_RUNTIME_DIR is empty).
	t.Setenv("XDG_RUNTIME_DIR", "")
	t.Setenv("TMPDIR", tmp)
	if rd := runtimeDir(); rd != "/tmp" {
		t.Errorf("runtimeDir() with empty XDG_RUNTIME_DIR = %q, want /tmp", rd)
	}
	t.Setenv("XDG_RUNTIME_DIR", tmp)
	if rd := runtimeDir(); rd != tmp {
		t.Errorf("runtimeDir() with XDG_RUNTIME_DIR = %q, want %q", rd, tmp)
	}
}

// Regression test for #7 and #8 in icons.go: atomic icon publication (refusing
// non-EXDEV rename failures instead of truncating in place), atomic hicolor
// symlink replacement/fallback restoration, and icons.revision updates.
func TestSetIconsAtomicPublishAndLinks(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	omarchy := filepath.Join(tmp, "omarchy")
	stubDir := filepath.Join(tmp, "bin")

	themeDir := filepath.Join(home, ".local/state/omarchy/current/theme")
	iconSet := filepath.Join(omarchy, "icons/demo")
	fallbacks := filepath.Join(home, ".local/state/omarchy/agent-local/icons")
	linksDir := filepath.Join(home, ".local/share/icons/hicolor/scalable/apps")
	for _, d := range []string{themeDir, iconSet, fallbacks, linksDir, stubDir} {
		os.MkdirAll(d, 0o755)
	}
	os.WriteFile(filepath.Join(themeDir, "colors.toml"), []byte("background = \"#1a1b26\"\nforeground = \"#a9b1d6\"\naccent = \"#7aa2f7\"\n"), 0o644)
	os.WriteFile(filepath.Join(iconSet, "app.svg.tpl"), []byte(`<svg fill="{{ icon_main }}"/>`), 0o644)
	fallbackIcon := filepath.Join(fallbacks, "app.svg")
	os.WriteFile(fallbackIcon, []byte(`<svg id="fallback"/>`), 0o644)
	os.Symlink(fallbackIcon, filepath.Join(linksDir, "app.svg"))

	currentSetFile := filepath.Join(tmp, "current-set")
	os.WriteFile(currentSetFile, []byte("demo\n"), 0o644)
	writeStub(t, stubDir, "omarchy-icons-current", fmt.Sprintf("read -r s < %q && echo \"$s\"", currentSetFile))

	t.Setenv("HOME", home)
	t.Setenv("XDG_STATE_HOME", filepath.Join(home, ".local/state"))
	t.Setenv("XDG_DATA_HOME", filepath.Join(home, ".local/share"))
	t.Setenv("OMARCHY_PATH", omarchy)
	t.Setenv("PATH", stubDir)

	// 1. Render "demo" set: replaces fallback link with themed icon link and writes icons.revision.
	if err := cmdSetIcons(nil, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdSetIcons(demo): %v", err)
	}
	published := filepath.Join(home, ".local/state/omarchy/current/icons/app.svg")
	if target, err := os.Readlink(filepath.Join(linksDir, "app.svg")); err != nil || target != published {
		t.Fatalf("hicolor link = (%q, %v), want %q", target, err, published)
	}
	if rev, err := os.ReadFile(filepath.Join(home, ".local/state/omarchy/current/icons.revision")); err != nil || len(strings.Fields(string(rev))) != 2 {
		t.Fatalf("icons.revision = (%q, %v)", rev, err)
	}

	// 2. Non-EXDEV rename error (directory blocking destination icon) must fail cleanly instead of copying in place.
	os.Remove(published)
	os.MkdirAll(published, 0o755)
	if err := cmdSetIcons(nil, cmdIO{stdout: io.Discard, stderr: io.Discard}); err == nil {
		t.Fatal("expected cmdSetIcons to fail when destination icon path is blocked by a directory")
	}
	os.Remove(published)

	// Re-publish cleanly, then switch to empty set "original": restores fallback link atomically.
	if err := cmdSetIcons(nil, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdSetIcons(demo 2): %v", err)
	}
	os.WriteFile(currentSetFile, []byte("original\n"), 0o644)
	if err := cmdSetIcons(nil, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdSetIcons(original): %v", err)
	}
	if target, err := os.Readlink(filepath.Join(linksDir, "app.svg")); err != nil || target != fallbackIcon {
		t.Fatalf("restored fallback link = (%q, %v), want %q", target, err, fallbackIcon)
	}

	// A theme's own icons are drawn in the set's place, and nothing of the set is.
	os.WriteFile(currentSetFile, []byte("demo\n"), 0o644)
	os.MkdirAll(filepath.Join(themeDir, "icons"), 0o755)
	os.WriteFile(filepath.Join(themeDir, "icons/own.svg.tpl"), []byte(`<svg fill="{{ accent }}"/>`), 0o644)
	if err := cmdSetIcons(nil, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdSetIcons(theme's own): %v", err)
	}
	if own, _ := os.ReadFile(filepath.Join(filepath.Dir(published), "own.svg")); string(own) != `<svg fill="#7aa2f7"/>` || fileExists(published) {
		t.Fatalf("theme's own icon = %q, set's icon drawn = %v", own, fileExists(published))
	}
}

func TestIncompleteAlacrittyPaletteStillApplies(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", filepath.Join(tmp, "omarchy"))
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_THEME_HEADLESS", "1")
	t.Setenv("OMARCHY_THEME_SKIP_BACKGROUND", "1")
	t.Setenv("PATH", t.TempDir())

	for _, name := range []string{"own", "installed"} {
		theme := filepath.Join(home, ".config/omarchy/themes", name)
		os.MkdirAll(theme, 0o755)
		if name == "installed" {
			os.Mkdir(filepath.Join(theme, ".git"), 0o755)
		}
		os.WriteFile(filepath.Join(theme, "alacritty.toml"), []byte("[colors.normal]\nblack = \"#000000\"\n"), 0o644)
		os.WriteFile(filepath.Join(theme, "btop.theme"), []byte(name), 0o644)

		var stderr bytes.Buffer
		if err := cmdSet([]string{name}, cmdIO{stdout: io.Discard, stderr: &stderr}); err != nil {
			t.Fatalf("%s: %v", name, err)
		}
		if !strings.Contains(stderr.String(), "Warning: Cannot extract all normal colors") {
			t.Errorf("%s: no warning in %q", name, stderr.String())
		}
		if got, _ := os.ReadFile(filepath.Join(currentThemeDir(), "btop.theme")); string(got) != name {
			t.Errorf("%s was not applied: %q", name, got)
		}
		if fileExists(filepath.Join(currentThemeDir(), "colors.toml")) {
			t.Errorf("%s: a partial palette made a colors.toml", name)
		}
	}
}

// Regression test for recheck #2: swapDir fallback checks rollback errors and
// propagates failures cleanly when RENAME_EXCHANGE is unsupported.
func TestSwapDirFallbackRollback(t *testing.T) {
	unsupported := func(_, _ string) error { return syscall.EOPNOTSUPP }

	// 1. Happy-path fallback replaces currentDir and removes backup.
	t.Run("success", func(t *testing.T) {
		tmp := t.TempDir()
		cur := filepath.Join(tmp, "theme")
		next := filepath.Join(tmp, "next")
		os.MkdirAll(cur, 0o755)
		os.MkdirAll(next, 0o755)
		os.WriteFile(filepath.Join(cur, "v"), []byte("old"), 0o644)
		os.WriteFile(filepath.Join(next, "v"), []byte("new"), 0o644)

		if err := swapDirWith(next, cur, unsupported, os.Rename); err != nil {
			t.Fatalf("swapDirWith fallback: %v", err)
		}
		if got, _ := os.ReadFile(filepath.Join(cur, "v")); string(got) != "new" {
			t.Fatalf("cur/v = %q, want new", got)
		}
		entries, _ := os.ReadDir(tmp)
		if len(entries) != 1 || entries[0].Name() != "theme" {
			t.Fatalf("unexpected leftover entries after fallback swap: %v", entries)
		}
	})

	// 2. Install rename fails, rollback succeeds -> restores previous theme and returns install error.
	t.Run("rollback_succeeds", func(t *testing.T) {
		tmp := t.TempDir()
		cur := filepath.Join(tmp, "theme")
		next := filepath.Join(tmp, "next")
		os.MkdirAll(cur, 0o755)
		os.MkdirAll(next, 0o755)
		os.WriteFile(filepath.Join(cur, "v"), []byte("old"), 0o644)
		os.WriteFile(filepath.Join(next, "v"), []byte("new"), 0o644)

		installErr := errors.New("injected install rename error")
		renameFn := func(oldp, newp string) error {
			if oldp == next && newp == cur {
				return installErr
			}
			return os.Rename(oldp, newp)
		}
		err := swapDirWith(next, cur, unsupported, renameFn)
		if !errors.Is(err, installErr) {
			t.Fatalf("err = %v, want %v", err, installErr)
		}
		if got, _ := os.ReadFile(filepath.Join(cur, "v")); string(got) != "old" {
			t.Fatalf("current theme not restored on rollback: %q", got)
		}
	})

	// 3. Install rename fails AND rollback fails -> wraps both errors and preserves backup.
	t.Run("rollback_fails", func(t *testing.T) {
		tmp := t.TempDir()
		cur := filepath.Join(tmp, "theme")
		next := filepath.Join(tmp, "next")
		os.MkdirAll(cur, 0o755)
		os.MkdirAll(next, 0o755)
		os.WriteFile(filepath.Join(cur, "v"), []byte("old"), 0o644)
		os.WriteFile(filepath.Join(next, "v"), []byte("new"), 0o644)

		installErr := errors.New("injected install error")
		rollbackErr := errors.New("injected rollback error")
		var backupPath string
		renameFn := func(oldp, newp string) error {
			if oldp == cur {
				backupPath = newp
				return os.Rename(oldp, newp)
			}
			if oldp == next && newp == cur {
				return installErr
			}
			if oldp == backupPath && newp == cur {
				return rollbackErr
			}
			return os.Rename(oldp, newp)
		}
		err := swapDirWith(next, cur, unsupported, renameFn)
		if !errors.Is(err, installErr) || !errors.Is(err, rollbackErr) {
			t.Fatalf("expected error wrapping both install and rollback errors, got: %v", err)
		}
		if backupPath == "" || !isDir(backupPath) {
			t.Fatalf("backup %q should be preserved when rollback fails", backupPath)
		}
	})

	// 4. Missing nextDir fails before moving currentDir aside.
	t.Run("missing_next_preserves_current", func(t *testing.T) {
		tmp := t.TempDir()
		cur := filepath.Join(tmp, "theme")
		os.MkdirAll(cur, 0o755)
		os.WriteFile(filepath.Join(cur, "v"), []byte("old"), 0o644)

		moved := false
		renameFn := func(oldp, newp string) error {
			moved = true
			return os.Rename(oldp, newp)
		}
		if err := swapDirWith(filepath.Join(tmp, "missing"), cur, unsupported, renameFn); err == nil {
			t.Fatal("expected error for missing nextDir")
		}
		if moved {
			t.Fatal("currentDir was moved aside despite missing nextDir")
		}
	})
}

// Verify generation token matching and that an unwritable theme.generation
// still allows the switch and retints to proceed (matching omarchy-theme-set).
func TestThemeGenerationUnwritableStillProceeds(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	omarchy := filepath.Join(tmp, "omarchy")
	emptyBin := filepath.Join(tmp, "empty-bin")
	os.MkdirAll(filepath.Join(omarchy, "default/themed"), 0o755)
	os.MkdirAll(emptyBin, 0o755)
	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", omarchy)
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_THEME_HEADLESS", "1")
	t.Setenv("OMARCHY_THEME_SKIP_BACKGROUND", "1")
	t.Setenv("PATH", emptyBin)

	// Empty appliedGen means no token could be written; retints still proceed.
	if !themeStillCurrent("") {
		t.Fatal("themeStillCurrent(\"\") must return true when no token was written")
	}
	if themeStillCurrent("gen-1") {
		t.Fatal("themeStillCurrent(\"gen-1\") must return false when generation file is absent")
	}
	genPath := filepath.Join(home, ".local/state/omarchy/current/theme.generation")
	os.MkdirAll(filepath.Dir(genPath), 0o755)
	os.WriteFile(genPath, []byte("gen-1\n"), 0o644)
	if !themeStillCurrent("gen-1") {
		t.Fatal("themeStillCurrent(\"gen-1\") should return true on matching generation")
	}
	if themeStillCurrent("gen-old") {
		t.Fatal("themeStillCurrent(\"gen-old\") should return false on stale generation")
	}

	// Block theme.generation with a directory: switch still succeeds.
	os.Remove(genPath)
	os.MkdirAll(genPath, 0o755)
	themeDir := filepath.Join(home, ".config/omarchy/themes/alpha")
	os.MkdirAll(themeDir, 0o755)
	os.WriteFile(filepath.Join(themeDir, "colors.toml"), []byte("background = \"#1a1b26\"\nforeground = \"#a9b1d6\"\n"), 0o644)

	if err := cmdSet([]string{"alpha"}, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("expected cmdSet to succeed when theme.generation cannot be written, got: %v", err)
	}
}

// Regression test for recheck #5: WaitDelay bounds Output() even when a
// detached descendant inherits stdout/stderr pipes past the deadline.
func TestWaitForThemeIntroDescendantHoldingPipes(t *testing.T) {
	tmp := t.TempDir()
	stubDir := filepath.Join(tmp, "bin")
	os.MkdirAll(stubDir, 0o755)
	pidFile := filepath.Join(tmp, "child.pid")

	// Spawn a detached sleeper inheriting stdout/stderr, then exit immediately
	// (or block) while the grandchild keeps stdout open.
	writeStub(t, stubDir, "omarchy-shell", fmt.Sprintf(
		"(/bin/sleep 30) &\necho $! > %q\nwait\n", pidFile,
	))
	t.Cleanup(func() {
		if data, err := os.ReadFile(pidFile); err == nil {
			if pid, err := strconv.Atoi(strings.TrimSpace(string(data))); err == nil && pid > 0 {
				_ = syscall.Kill(pid, syscall.SIGKILL)
			}
		}
	})
	t.Setenv("PATH", stubDir)

	start := time.Now()
	waitForThemeIntroTimeout(150*time.Millisecond, "pending", "themeIntroBusy")
	elapsed := time.Since(start)
	if elapsed > 2*time.Second {
		t.Fatalf("waitForThemeIntroTimeout blocked for %v with descendant holding pipes", elapsed)
	}

	// Also verify the case where omarchy-shell exits immediately while a
	// backgrounded grandchild keeps stdout open.
	pidFile2 := filepath.Join(tmp, "child2.pid")
	writeStub(t, stubDir, "omarchy-shell", fmt.Sprintf(
		"(/bin/sleep 30) &\necho $! > %q\necho pending\nexit 0\n", pidFile2,
	))
	t.Cleanup(func() {
		if data, err := os.ReadFile(pidFile2); err == nil {
			if pid, err := strconv.Atoi(strings.TrimSpace(string(data))); err == nil && pid > 0 {
				_ = syscall.Kill(pid, syscall.SIGKILL)
			}
		}
	})

	start = time.Now()
	waitForThemeIntroTimeout(150*time.Millisecond, "pending", "themeIntroBusy")
	elapsed = time.Since(start)
	if elapsed > 2*time.Second {
		t.Fatalf("waitForThemeIntroTimeout blocked for %v after shell exit with descendant holding pipes", elapsed)
	}
}

// Regression test for recheck #6: cmdSetTiny preserves old background on
// immediate systemd-run launcher failure and kills old background only after
// confirmed replacement start.
func TestTinyImmediateLauncherFailureAndCleanReplacement(t *testing.T) {
	setupTinyEnv := func(t *testing.T) (stubDir string, sleeper *exec.Cmd) {
		t.Helper()
		tmp := t.TempDir()
		home := filepath.Join(tmp, "home")
		stubDir = filepath.Join(tmp, "bin")
		os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current/theme"), 0o755)
		os.MkdirAll(stubDir, 0o755)

		sleeper = exec.Command("/bin/sleep", "30")
		if err := sleeper.Start(); err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() {
			_ = sleeper.Process.Kill()
			_, _ = sleeper.Process.Wait()
		})
		writeStub(t, stubDir, "pgrep", fmt.Sprintf("echo %d", sleeper.Process.Pid))

		t.Setenv("HOME", home)
		t.Setenv("OMARCHY_PATH", tmp)
		t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
		t.Setenv("OMARCHY_TINY", "1")
		t.Setenv("PATH", stubDir)
		return stubDir, sleeper
	}

	// Case 1: systemd-run starts and exits non-zero immediately -> must fail and preserve old background.
	t.Run("immediate_nonzero_exit", func(t *testing.T) {
		stubDir, sleeper := setupTinyEnv(t)
		writeStub(t, stubDir, "systemd-run", "exit 42")

		err := cmdSetTiny(nil, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard})
		var code exitError
		if !errors.As(err, &code) || int(code) != 42 {
			t.Fatalf("cmdSetTiny err = %v (code=%d), want exit 42", err, code)
		}
		if err := syscall.Kill(sleeper.Process.Pid, 0); err != nil {
			t.Fatalf("old background was killed despite immediate systemd-run failure: %v", err)
		}
	})

	// Case 2: systemd-run stays running (simulating --scope exec'ing daemon) -> succeeds and kills old background.
	t.Run("confirmed_running_kills_old", func(t *testing.T) {
		stubDir, sleeper := setupTinyEnv(t)
		replPIDFile := filepath.Join(t.TempDir(), "repl.pid")
		writeStub(t, stubDir, "systemd-run", fmt.Sprintf("echo $$ > %q\nexec /bin/sleep 30", replPIDFile))
		t.Cleanup(func() {
			if data, err := os.ReadFile(replPIDFile); err == nil {
				if pid, err := strconv.Atoi(strings.TrimSpace(string(data))); err == nil && pid > 0 {
					_ = syscall.Kill(pid, syscall.SIGKILL)
				}
			}
		})

		if err := cmdSetTiny(nil, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard}); err != nil {
			t.Fatalf("cmdSetTiny failed on healthy replacement: %v", err)
		}
		// Reap sleeper; it should exit promptly due to SIGTERM.
		done := make(chan error, 1)
		go func() { done <- sleeper.Wait() }()
		select {
		case <-done:
		case <-time.After(2 * time.Second):
			t.Fatal("old background was not terminated after confirmed replacement start")
		}
	})
}

// Regression test for recheck #7: copyOptionalDir and copyTree never write
// through symlinked destination directories and never replace nested symlinks
// or files under noClobber.
func TestCopyTreeNoClobberAndSymlinkedDestination(t *testing.T) {
	tmp := t.TempDir()
	external := filepath.Join(tmp, "external")
	os.MkdirAll(external, 0o755)

	// 1. copyOptionalDir with noClobber skips when dstDir is a symlink to external dir.
	src1 := filepath.Join(tmp, "src1")
	os.MkdirAll(src1, 0o755)
	os.WriteFile(filepath.Join(src1, "pkg.png"), []byte("pkg"), 0o644)
	dstLink := filepath.Join(tmp, "dst-link")
	os.Symlink(external, dstLink)

	if err := copyOptionalDir(src1, dstLink, copyPolicy{noClobber: true}); err != nil {
		t.Fatalf("copyOptionalDir noClobber on symlinked dstDir: %v", err)
	}
	if !isSymlink(dstLink) {
		t.Fatal("dstLink symlink was replaced under noClobber")
	}
	if fileExists(filepath.Join(external, "pkg.png")) {
		t.Fatal("copyOptionalDir wrote through symlinked destination directory")
	}

	// 2. copyTree with noClobber preserves nested directory symlink and nested regular file.
	src2 := filepath.Join(tmp, "src2")
	os.MkdirAll(filepath.Join(src2, "sub-link"), 0o755)
	os.MkdirAll(filepath.Join(src2, "sub-file"), 0o755)
	os.MkdirAll(filepath.Join(src2, "sub-real"), 0o755)
	os.WriteFile(filepath.Join(src2, "sub-link/leak.png"), []byte("leak"), 0o644)
	os.WriteFile(filepath.Join(src2, "sub-file/leak.png"), []byte("leak"), 0o644)
	os.WriteFile(filepath.Join(src2, "sub-real/added.png"), []byte("added"), 0o644)
	os.WriteFile(filepath.Join(src2, "sub-real/existing.png"), []byte("overwrite"), 0o644)

	dst2 := filepath.Join(tmp, "dst2")
	os.MkdirAll(filepath.Join(dst2, "sub-real"), 0o755)
	os.Symlink(external, filepath.Join(dst2, "sub-link"))
	os.WriteFile(filepath.Join(dst2, "sub-file"), []byte("keep-file"), 0o644)
	os.WriteFile(filepath.Join(dst2, "sub-real/existing.png"), []byte("keep-existing"), 0o644)

	if _, err := copyTree(src2, dst2, copyPolicy{noClobber: true}); err != nil {
		t.Fatalf("copyTree noClobber: %v", err)
	}
	if target, err := os.Readlink(filepath.Join(dst2, "sub-link")); err != nil || target != external {
		t.Fatalf("nested symlink was altered under noClobber: target=%q err=%v", target, err)
	}
	if fileExists(filepath.Join(external, "leak.png")) {
		t.Fatal("copyTree wrote through nested directory symlink")
	}
	if data, err := os.ReadFile(filepath.Join(dst2, "sub-file")); err != nil || string(data) != "keep-file" {
		t.Fatalf("nested file was clobbered under noClobber: %q %v", data, err)
	}
	if data, _ := os.ReadFile(filepath.Join(dst2, "sub-real/existing.png")); string(data) != "keep-existing" {
		t.Fatalf("existing file inside real subdir was overwritten under noClobber: %q", data)
	}
	if data, _ := os.ReadFile(filepath.Join(dst2, "sub-real/added.png")); string(data) != "added" {
		t.Fatalf("new file inside real subdir was not copied under noClobber: %q", data)
	}

	// 3. copyTree without noClobber replaces nested symlink with real directory, never writing into external.
	dst3 := filepath.Join(tmp, "dst3")
	os.MkdirAll(dst3, 0o755)
	os.Symlink(external, filepath.Join(dst3, "sub-link"))
	if _, err := copyTree(src2, dst3, copyPolicy{}); err != nil {
		t.Fatalf("copyTree overwrite: %v", err)
	}
	if isSymlink(filepath.Join(dst3, "sub-link")) {
		t.Fatal("non-noClobber copyTree left symlink in place instead of replacing with real dir")
	}
	if fileExists(filepath.Join(external, "leak.png")) {
		t.Fatal("non-noClobber copyTree wrote through nested symlink into external directory")
	}
	if !isRegularFile(filepath.Join(dst3, "sub-link/leak.png")) {
		t.Fatal("non-noClobber copyTree did not populate replaced directory")
	}

	// 4. End-to-end cmdSet: official theme with symlinked backgrounds dir does
	// not let packaged backgrounds write through the symlink.
	home := filepath.Join(tmp, "home")
	omarchy := filepath.Join(tmp, "omarchy")
	packaged := filepath.Join(tmp, "packaged")
	emptyBin := filepath.Join(tmp, "empty-bin")
	os.MkdirAll(filepath.Join(omarchy, "default/themed"), 0o755)
	os.MkdirAll(filepath.Join(omarchy, "themes/symbg"), 0o755)
	os.MkdirAll(filepath.Join(packaged, "symbg/backgrounds"), 0o755)
	os.MkdirAll(emptyBin, 0o755)
	os.WriteFile(filepath.Join(omarchy, "themes/symbg/colors.toml"), []byte("background = \"#1a1b26\"\nforeground = \"#a9b1d6\"\n"), 0o644)
	os.Symlink(external, filepath.Join(omarchy, "themes/symbg/backgrounds"))
	os.WriteFile(filepath.Join(packaged, "symbg/backgrounds/packaged.png"), []byte("pkg"), 0o644)

	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", omarchy)
	t.Setenv("OMARCHY_PACKAGED_THEMES_PATH", packaged)
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_THEME_HEADLESS", "1")
	t.Setenv("OMARCHY_THEME_SKIP_BACKGROUND", "1")
	t.Setenv("PATH", emptyBin)

	if err := cmdSet([]string{"symbg"}, cmdIO{stdout: io.Discard, stderr: io.Discard}); err != nil {
		t.Fatalf("cmdSet symbg: %v", err)
	}
	stagedBG := filepath.Join(home, ".local/state/omarchy/current/theme/backgrounds")
	if target, err := os.Readlink(stagedBG); err != nil || target != external {
		t.Fatalf("staged backgrounds symlink = (%q, %v), want %q", target, err, external)
	}
	if fileExists(filepath.Join(external, "packaged.png")) {
		t.Fatal("packaged background staging wrote through official theme backgrounds symlink")
	}
}

func TestCoreWrapperInProcessDetection(t *testing.T) {
	binDir := t.TempDir()

	// Exact thin wrapper shipped in bin/ -> runs in-process.
	wrapper := filepath.Join(binDir, "omarchy-theme-color")
	os.WriteFile(wrapper, []byte("#!/bin/bash\n\n# omarchy:summary=Test\n# omarchy:hidden=true\n\nexec omarchy-theme-core color \"$@\"\n"), 0o755)
	if ext, useSelf := resolveSelfOrExternal("omarchy-theme-color", binDir); !useSelf || ext != "" {
		t.Fatalf("thin wrapper: got (%q, %v), want (\"\", true)", ext, useSelf)
	}

	// Wrapper with extra command before exec -> runs externally.
	custom := filepath.Join(binDir, "omarchy-theme-set-browser")
	os.WriteFile(custom, []byte("#!/bin/bash\necho logged\nexec omarchy-theme-core set-browser \"$@\"\n"), 0o755)
	if ext, useSelf := resolveSelfOrExternal("omarchy-theme-set-browser", binDir); useSelf || ext != custom {
		t.Fatalf("custom wrapper: got (%q, %v), want (%q, false)", ext, useSelf, custom)
	}

	// Test stub -> runs externally.
	stub := writeStub(t, binDir, "omarchy-theme-osc", "echo stub")
	if ext, useSelf := resolveSelfOrExternal("omarchy-theme-osc", binDir); useSelf || ext != stub {
		t.Fatalf("stub: got (%q, %v), want (%q, false)", ext, useSelf, stub)
	}
}

func TestResolveESPAndWriteCredentials(t *testing.T) {
	tmp := t.TempDir()
	writeConf := func(name, content string) string {
		p := filepath.Join(tmp, name)
		os.WriteFile(p, []byte(content), 0o644)
		return p
	}
	cases := []struct {
		name    string
		backend string
		conf    string
		want    string
	}{
		{"double-quoted", "limine", writeConf("dq", "ESP_PATH=\"/efi\"\n"), "/efi"},
		{"single-quoted", "limine", writeConf("sq", "ESP_PATH='/boot/efi' # comment\n"), "/boot/efi"},
		{"spaces-and-hash", "limine", writeConf("sp", "ESP_PATH=\"/boot/My #1 ESP\" # trailing\n"), "/boot/My #1 ESP"},
		{"unquoted", "limine", writeConf("uq", "ESP_PATH=/boot/unquoted # trailing\n"), "/boot/unquoted"},
		{"duplicate-uses-last", "limine", writeConf("dup", "ESP_PATH=/first\nESP_PATH=/second\n"), "/second"},
		{"limine-default", "limine", filepath.Join(tmp, "missing"), "/boot"},
		{"none-default", "none", filepath.Join(tmp, "missing"), "/boot"},
	}
	for _, tc := range cases {
		if got := resolveESP(tc.backend, tc.conf); got != tc.want {
			t.Errorf("%s: resolveESP = %q, want %q", tc.name, got, tc.want)
		}
	}

	// systemd-boot resolves $BOOT from omarchy-boot-partitions and refuses empty output.
	for _, tc := range []struct {
		out  string
		want string
	}{
		{"/boot\t/boot\n", "/boot"},
		{"/efi\t/efi\n", "/efi"},
		{"/efi\t/boot\n", "/boot"},
		{"", ""},
	} {
		stubDir := t.TempDir()
		writeStub(t, stubDir, "omarchy-boot-partitions", fmt.Sprintf("printf %q", tc.out))
		mkCmd := func(name string, args ...string) *exec.Cmd {
			return execInPath(stubDir, replaceEnv(os.Environ(), "PATH", stubDir), name, args...)
		}
		if got := resolveESPWith("systemd-boot", filepath.Join(tmp, "missing"), mkCmd); got != tc.want {
			t.Errorf("systemd-boot (%q): got %q, want %q", tc.out, got, tc.want)
		}
	}

	// Two managed backends with distinct ESPs write both; duplicate ESP writes once; non-FAT fails.
	espLimine := filepath.Join(tmp, "esp-limine")
	espSboot := filepath.Join(tmp, "esp-sboot")
	espNonFat := filepath.Join(tmp, "esp-nonfat")
	os.MkdirAll(espLimine, 0o755)
	os.MkdirAll(espSboot, 0o755)
	os.MkdirAll(espNonFat, 0o755)

	stubDir := t.TempDir()
	statCount := filepath.Join(tmp, "stat.log")
	writeStub(t, stubDir, "omarchy-boot-partitions", fmt.Sprintf("printf '%%s\\t%%s\\n' %q %q", espSboot, espSboot))
	writeStub(t, stubDir, "stat", fmt.Sprintf("echo \"$*\" >> %q; if [ \"$4\" = %q ]; then echo ext4; else echo msdos; fi", statCount, espNonFat))
	mkCmd := func(name string, args ...string) *exec.Cmd {
		return execInPath(stubDir, replaceEnv(os.Environ(), "PATH", stubDir), name, args...)
	}

	limineMulti := writeConf("multi", fmt.Sprintf("ESP_PATH=%q\n", espLimine))
	var stderr bytes.Buffer
	colorsText := "background=#112233\nforeground=#aabbcc\naccent=#445566\nerror=#ff0011\n"
	const cred = "loader/credentials/omarchy-splash.cred"
	if !writeESPCredentials([]string{"limine", "systemd-boot"}, limineMulti, cred, colorsText, []byte("grid"), mkCmd, &stderr) {
		t.Fatalf("distinct ESPs failed: %s", stderr.String())
	}
	for _, esp := range []string{espLimine, espSboot} {
		data, err := os.ReadFile(filepath.Join(esp, cred))
		if err != nil || !strings.Contains(string(data), "background=#112233") {
			t.Errorf("credential missing in %s: err=%v data=%q", esp, err, data)
		}
		if data, _ := os.ReadFile(filepath.Join(esp, "loader/credentials/omarchy-splash-picture.cred")); string(data) != "grid" {
			t.Errorf("picture missing in %s: %q", esp, data)
		}
	}

	// Duplicate ESP across two backends invokes stat/write only once.
	os.Remove(statCount)
	limineDup := writeConf("same", fmt.Sprintf("ESP_PATH=%q\n", espSboot))
	if !writeESPCredentials([]string{"limine", "systemd-boot"}, limineDup, cred, colorsText, nil, mkCmd, &stderr) {
		t.Fatalf("duplicate ESP failed: %s", stderr.String())
	}
	lines := strings.Split(strings.TrimSpace(readTrimmed(statCount)), "\n")
	if len(lines) != 1 {
		t.Errorf("duplicate ESP checked %d times, want 1", len(lines))
	}
	if fileExists(filepath.Join(espSboot, "loader/credentials/omarchy-splash-picture.cred")) {
		t.Error("the last theme's picture stayed on the ESP")
	}

	// Non-FAT ESP is rejected without writing credential.
	stderr.Reset()
	writeStub(t, stubDir, "omarchy-boot-partitions", fmt.Sprintf("printf '%%s\\t%%s\\n' %q %q", espNonFat, espNonFat))
	if writeESPCredentials([]string{"systemd-boot"}, filepath.Join(tmp, "missing"), cred, colorsText, nil, mkCmd, &stderr) {
		t.Fatal("expected non-FAT ESP to fail")
	}
	if !strings.Contains(stderr.String(), "is not mounted") || fileExists(filepath.Join(espNonFat, cred)) {
		t.Errorf("unexpected non-FAT outcome: stderr=%q exists=%v", stderr.String(), fileExists(filepath.Join(espNonFat, cred)))
	}
}

func TestSplashPictureQOIRoundTripAndValidation(t *testing.T) {
	// Exercise every QOI opcode: RUN, INDEX, DIFF, LUMA, and literal RGB.
	w, h := 40, 20
	rgb := make([]byte, w*h*3)
	for y := range h {
		for x := range w {
			off := (y*w + x) * 3
			switch {
			case y < 4:
				// Long flat run across >62 pixels
				rgb[off], rgb[off+1], rgb[off+2] = 0xf0, 0xf0, 0xf0
			case y < 8:
				// Small +/-1..2 channel steps (QOI_OP_DIFF)
				rgb[off], rgb[off+1], rgb[off+2] = byte(100+x), byte(120+x%3), byte(200-x%2)
			case y < 12:
				// Wider green-correlated steps (QOI_OP_LUMA)
				rgb[off], rgb[off+1], rgb[off+2] = byte(40+x*5), byte(40+x*5+2), byte(40+x*5-2)
			default:
				// Arbitrary literal RGB + repeated palette hits (QOI_OP_RGB / QOI_OP_INDEX)
				rgb[off], rgb[off+1], rgb[off+2] = byte((x*73+y*19)&0xff), byte((x*29+y*53)&0xff), byte((x*11+y*97)&0xff)
			}
		}
	}

	qoi := encodeQOI(w, h, rgb)
	dw, dh, decoded, rest, err := decodeQOI(qoi, splashUnlockWidth, splashUnlockHeight)
	if err != nil {
		t.Fatalf("decodeQOI failed: %v", err)
	}
	if dw != w || dh != h || !bytes.Equal(decoded, rgb) || len(rest) != 0 {
		t.Fatalf("QOI round-trip mismatch: got %dx%d equal=%v", dw, dh, bytes.Equal(decoded, rgb))
	}

	// PNG output from QOI succeeds for both unlock and shutdown.
	if pngData, err := splashPicturePNGs(qoi, false); err != nil || !bytes.HasPrefix(pngData[0], []byte("\x89PNG\r\n\x1a\n")) {
		t.Fatalf("splashPicturePNGs unlock QOI failed: err=%v len=%d", err, len(pngData))
	}
	if pngData, err := splashPicturePNGs(qoi, true); err != nil || !bytes.HasPrefix(pngData[0], []byte("\x89PNG\r\n\x1a\n")) {
		t.Fatalf("splashPicturePNGs shutdown QOI failed: err=%v len=%d", err, len(pngData))
	}

	// Frames of one size: all for the shutdown screen, the first for the login screen.
	frames := bytes.Repeat(qoi, splashMaxFrames)
	for shutdown, want := range map[bool]int{false: 1, true: splashMaxFrames} {
		if pictures, err := splashPicturePNGs(frames, shutdown); err != nil || len(pictures) != want {
			t.Errorf("shutdown=%v frames: got %d, want %d, err=%v", shutdown, len(pictures), want, err)
		}
	}

	// Reject malformed QOI streams.
	bad := [][]byte{
		qoi[:len(qoi)-1],                // truncated trailer
		append(slices.Clone(qoi), 0x00), // trailing garbage
		append([]byte("qoif\x00\x00\x00\x01\x00\x00\x00\x01\x04\x00\xfe\x01\x02\x03"), qoiEndMarker[:]...),     // 4 channels
		append([]byte("qoif\x00\x00\x00\x01\x00\x00\x00\x01\x03\x00\xff\x01\x02\x03\xff"), qoiEndMarker[:]...), // RGBA op
		append([]byte("qoif\x00\x00\x00\x02\x00\x00\x00\x01\x03\x00\xc5"), qoiEndMarker[:]...),                 // run overflow
		append(slices.Clone(frames), qoi...),                                               // too many frames
		append(slices.Clone(qoi), encodeQOI(h, w, rgb)...),                                 // frames that differ in size
		bytes.Repeat(encodeQOI(1920, 1200, make([]byte, 1920*1200*3)), 4),                  // too many pixels
		append([]byte("qoif\x00\x00\x07\x81\x00\x00\x00\x01\x03\x00"), qoiEndMarker[:]...), // width 1921 > 1920
	}
	for i, b := range bad {
		if _, err := splashPicturePNGs(b, false); err == nil {
			t.Errorf("bad QOI case %d unexpectedly succeeded", i)
		}
	}

	// Shutdown refuses dimensions larger than 960x540 while unlock accepts up to 1920x1200.
	wide := encodeQOI(1000, 10, make([]byte, 1000*10*3))
	if _, err := splashPicturePNGs(wide, false); err != nil {
		t.Fatalf("unlock should accept 1000x10 QOI: %v", err)
	}
	if _, err := splashPicturePNGs(wide, true); err == nil {
		t.Fatal("shutdown should reject 1000x10 QOI (>960)")
	}
}

func TestStagedBackgroundSelectionAndVideoSnapshots(t *testing.T) {
	t.Setenv("OMARCHY_THEME_KEEP_BACKGROUND", "")
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	t.Setenv("HOME", home)
	currentTheme := filepath.Join(home, ".local/state/omarchy/current/theme")
	nextTheme := filepath.Join(home, ".local/state/omarchy/current/next-theme")
	currentBGLink := filepath.Join(home, ".local/state/omarchy/current/background")
	bgState := filepath.Join(home, ".local/state/omarchy/theme-backgrounds")
	bgCache := filepath.Join(home, ".cache/omarchy/background-transitions")

	os.MkdirAll(filepath.Join(currentTheme, "backgrounds"), 0o755)
	os.MkdirAll(filepath.Join(nextTheme, "backgrounds"), 0o755)
	os.MkdirAll(bgState, 0o755)
	os.WriteFile(filepath.Join(nextTheme, "backgrounds/first.png"), []byte("first\n"), 0o644)
	os.WriteFile(filepath.Join(nextTheme, "backgrounds/selected.mp4"), []byte("selected\n"), 0o644)

	// Restores remembered file absent from outgoing theme, returning durable post-swap path.
	wantSelected := filepath.Join(currentTheme, "backgrounds/selected.mp4")
	os.WriteFile(filepath.Join(bgState, "staged-test"), []byte(wantSelected+"\n"), 0o644)
	chosen, _, ok := chooseStagedThemeBackground("staged-test", "other", nextTheme, currentTheme, currentBGLink, bgState)
	if !ok || chosen != wantSelected {
		t.Fatalf("restore remembered: got (%q, %v), want (%q, true)", chosen, ok, wantSelected)
	}

	// Rejects remembered file absent from incoming theme.
	os.WriteFile(filepath.Join(currentTheme, "backgrounds/outgoing-only.png"), []byte("out\n"), 0o644)
	os.WriteFile(filepath.Join(bgState, "staged-test"), []byte(filepath.Join(currentTheme, "backgrounds/outgoing-only.png")+"\n"), 0o644)
	wantFirst := filepath.Join(currentTheme, "backgrounds/first.png")
	chosen, _, ok = chooseStagedThemeBackground("staged-test", "other", nextTheme, currentTheme, currentBGLink, bgState)
	if !ok || chosen != wantFirst {
		t.Fatalf("reject outgoing-only: got (%q, %v), want (%q, true)", chosen, ok, wantFirst)
	}

	// Same-theme staged selection cycles backgrounds.
	os.Symlink(wantFirst, currentBGLink)
	chosen, _, ok = chooseStagedThemeBackground("staged-test", "staged-test", nextTheme, currentTheme, currentBGLink, bgState)
	if !ok || chosen != wantSelected {
		t.Fatalf("same-theme cycle: got (%q, %v), want (%q, true)", chosen, ok, wantSelected)
	}

	// Snapshot eligibility: image->image uses snapshots, video either side skips snapshots.
	os.WriteFile(wantFirst, []byte("img\n"), 0o644)
	os.WriteFile(filepath.Join(currentTheme, "backgrounds/new.png"), []byte("img\n"), 0o644)
	if backgroundTransitionUsesSnapshots(currentBGLink, wantSelected) {
		t.Error("image->video transition should skip snapshots")
	}
	if !backgroundTransitionUsesSnapshots(currentBGLink, filepath.Join(currentTheme, "backgrounds/new.png")) {
		t.Error("image->image transition should use snapshots")
	}
	os.WriteFile(wantSelected, []byte("vid\n"), 0o644)
	os.Remove(currentBGLink)
	os.Symlink(wantSelected, currentBGLink)
	if backgroundTransitionUsesSnapshots(currentBGLink, filepath.Join(currentTheme, "backgrounds/new.png")) {
		t.Error("video->image transition should skip snapshots")
	}
	if snap := snapshotBackgroundPath(wantSelected, "video", bgCache); snap != "" || fileExists(bgCache) {
		t.Errorf("video file should never be snapshotted: snap=%q cacheExists=%v", snap, fileExists(bgCache))
	}

	// Recovery when preselected background disappears before swap completes.
	emptyBin := t.TempDir()
	t.Setenv("PATH", emptyBin)
	setThemeBackground(bgTransitionParams{
		themeName:     "staged-test",
		previousTheme: "staged-test",
		currentTheme:  currentTheme,
		nextTheme:     nextTheme,
		currentBGLink: currentBGLink,
		bgStatePath:   bgState,
		bgCachePath:   bgCache,
		chosenBG:      filepath.Join(tmp, "disappeared.mp4"),
	}, cmdIO{stdout: io.Discard, stderr: io.Discard})
	// selected.mp4 is on screen and the last in the list, so the first is next.
	if linked, err := os.Readlink(currentBGLink); linked != wantFirst {
		t.Fatalf("recovery linked %q, want %q (%v)", linked, wantFirst, err)
	}
}

func TestRunThemeHooksDoesNotBlockOnBackgroundChild(t *testing.T) {
	tmp := t.TempDir()
	home := filepath.Join(tmp, "home")
	hookDir := filepath.Join(home, ".config/omarchy/hooks/theme-set.d")
	if err := os.MkdirAll(hookDir, 0o755); err != nil {
		t.Fatal(err)
	}

	pidFile := filepath.Join(tmp, "bg.pid")
	hookScript := fmt.Sprintf("#!/bin/bash\nsleep 5 &\necho $! > %q\n", pidFile)
	if err := os.WriteFile(filepath.Join(hookDir, "bg-child"), []byte(hookScript), 0o755); err != nil {
		t.Fatal(err)
	}

	t.Cleanup(func() {
		if data, err := os.ReadFile(pidFile); err == nil {
			if pid, err := strconv.Atoi(strings.TrimSpace(string(data))); err == nil && pid > 0 {
				_ = syscall.Kill(pid, syscall.SIGKILL)
			}
		}
	})

	repoBin, err := filepath.Abs("../../bin")
	if err != nil {
		t.Fatal(err)
	}
	t.Setenv("HOME", home)
	t.Setenv("PATH", repoBin+string(os.PathListSeparator)+os.Getenv("PATH"))

	errFile, err := os.Create(filepath.Join(tmp, "hook.stderr"))
	if err != nil {
		t.Fatal(err)
	}
	defer errFile.Close()

	start := time.Now()
	runThemeHooks("alpha", errFile)
	elapsed := time.Since(start)

	if !fileExists(pidFile) {
		t.Fatal("theme-set.d hook did not execute")
	}
	if elapsed >= 2*time.Second {
		t.Fatalf("runThemeHooks blocked for %v waiting on background child stdout", elapsed)
	}
}

func TestApplyThemeTomlGoesOverTheTemplates(t *testing.T) {
	dir := t.TempDir()
	write := func(name, data string) {
		path := filepath.Join(dir, name)
		os.MkdirAll(filepath.Dir(path), 0o755)
		os.WriteFile(path, []byte(data), 0o644)
	}
	write("shell.toml", "# note\n[menu] # local colors\ntext = \"#111111\"\nborder = \"#222222\"\n\n[popups]\ntext = \"#333333\"\n")
	write("unpacked/settings/shell.toml", "[menu]\n\"text\" = \"#aaaaaa\"\n[lock]\ntext = \"#bbbbbb\"\n")
	write("foot.ini", "[main]\npad=1\n")
	write("unpacked/settings/foot.ini", "[colors]\nalpha=0.9\n")
	write("unpacked/settings/kitty.conf", "background_opacity 0.9\n")
	if err := applyThemeToml(dir); err != nil {
		t.Fatal(err)
	}
	for name, want := range map[string]string{
		"shell.toml": "# note\n[menu] # local colors\n\"text\" = \"#aaaaaa\"\nborder = \"#222222\"\n\n[popups]\ntext = \"#333333\"\n\n[lock]\ntext = \"#bbbbbb\"\n",
		"foot.ini":   "[main]\npad=1\n\n[colors]\nalpha=0.9\n",
		"kitty.conf": "\nbackground_opacity 0.9\n",
	} {
		if got, _ := os.ReadFile(filepath.Join(dir, name)); string(got) != want {
			t.Errorf("%s = %q, want %q", name, got, want)
		}
	}
}

func TestMain(m *testing.M) {
	if len(os.Args) > 1 && (os.Args[1] == "_cleanup-snapshots" || os.Args[1] == "_detached-retint") {
		os.Exit(0)
	}
	os.Exit(m.Run())
}

func writeBashStub(t *testing.T, dir, name, body string) string {
	t.Helper()
	p := filepath.Join(dir, name)
	if err := os.WriteFile(p, []byte("#!/bin/bash\n"+body+"\n"), 0o755); err != nil {
		t.Fatal(err)
	}
	return p
}

func setupCmdSetTestEnv(t *testing.T, themeName string, bgFiles ...string) (home, omarchy, stubDir string) {
	t.Helper()
	tmp := t.TempDir()
	home = filepath.Join(tmp, "home")
	omarchy = filepath.Join(tmp, "omarchy")
	stubDir = filepath.Join(tmp, "bin")

	themeDir := filepath.Join(omarchy, "themes", themeName)
	os.MkdirAll(filepath.Join(themeDir, "backgrounds"), 0o755)
	os.MkdirAll(filepath.Join(omarchy, "default/themed"), 0o755)
	os.MkdirAll(filepath.Join(home, ".local/state/omarchy/current/theme/backgrounds"), 0o755)
	os.MkdirAll(stubDir, 0o755)

	os.WriteFile(filepath.Join(themeDir, "colors.toml"), []byte("background = \"#1a1b26\"\nforeground = \"#a9b1d6\"\n"), 0o644)
	for _, bg := range bgFiles {
		os.WriteFile(filepath.Join(themeDir, "backgrounds", bg), []byte("img\n"), 0o644)
	}

	prevBG := filepath.Join(home, ".local/state/omarchy/current/theme/backgrounds/old.png")
	os.WriteFile(prevBG, []byte("old-img\n"), 0o644)
	os.Symlink(prevBG, filepath.Join(home, ".local/state/omarchy/current/background"))

	for _, name := range append(append(slices.Clone(visibleThemeCommands), otherThemeCommands...),
		"omarchy-restart-hyprctl", "omarchy-theme-bg-cache", "omarchy-hook",
		"omarchy-i18n", "omarchy-notification-send") {
		writeBashStub(t, stubDir, name, "exit 0")
	}

	t.Setenv("HOME", home)
	t.Setenv("OMARCHY_PATH", omarchy)
	t.Setenv("OMARCHY_PACKAGED_THEMES_PATH", filepath.Join(tmp, "packaged"))
	t.Setenv("XDG_RUNTIME_DIR", filepath.Join(tmp, "run"))
	t.Setenv("OMARCHY_THEME_HEADLESS", "")
	t.Setenv("OMARCHY_THEME_OFFLINE", "")
	t.Setenv("OMARCHY_THEME_SKIP_BACKGROUND", "")
	t.Setenv("OMARCHY_THEME_WAIT", "1")
	t.Setenv("PATH", stubDir)
	return home, omarchy, stubDir
}

func TestCmdSetReapsIntroPrepareOnEarlyError(t *testing.T) {
	t.Run("cmdset_early_error", func(t *testing.T) {
		home, _, stubDir := setupCmdSetTestEnv(t, "alpha", "bg.png")
		pidFile := filepath.Join(t.TempDir(), "intro-prepare.pid")

		writeBashStub(t, stubDir, "hyprctl", `echo '{"bool":true}'`)
		writeBashStub(t, stubDir, "omarchy-theme-bg-boot-intro", fmt.Sprintf("echo %q", filepath.Join(home, "intro.mp4")))
		writeBashStub(t, stubDir, "owe", fmt.Sprintf(`if [[ $1 == "intro-prepare" ]]; then
  echo "$$" > %q
  exec /bin/sleep 30
fi
exit 1`, pidFile))
		writeBashStub(t, stubDir, "omarchy-shell", "exit 0")
		writeBashStub(t, stubDir, "omarchy-theme-set-templates", fmt.Sprintf(`for ((i = 0; i < 200; i++)); do
  [[ -s %q ]] && break
  /bin/sleep 0.01
done
exit 1`, pidFile))

		err := cmdSet([]string{"alpha"}, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard})
		if err == nil {
			t.Fatal("expected cmdSet to fail when omarchy-theme-set-templates fails")
		}

		data, readErr := os.ReadFile(pidFile)
		if readErr != nil {
			t.Fatalf("owe intro-prepare did not record pid: %v", readErr)
		}
		pid, convErr := strconv.Atoi(strings.TrimSpace(string(data)))
		if convErr != nil || pid <= 0 {
			t.Fatalf("invalid intro-prepare pid %q: %v", string(data), convErr)
		}

		if err := syscall.Kill(pid, 0); !errors.Is(err, syscall.ESRCH) {
			_ = syscall.Kill(pid, syscall.SIGKILL)
			t.Fatalf("intro-prepare pid %d still exists (running or zombie) after early cmdSet error: kill(0)=%v", pid, err)
		}
		snaps, _ := filepath.Glob(filepath.Join(home, ".cache/omarchy/background-transitions/previous-*"))
		if len(snaps) > 0 {
			t.Fatalf("leftover snapshot files after early cmdSet error: %v", snaps)
		}
	})

	t.Run("set_theme_background_no_background", func(t *testing.T) {
		tmp := t.TempDir()
		stubDir := filepath.Join(tmp, "bin")
		currentTheme := filepath.Join(tmp, "current/theme")
		os.MkdirAll(stubDir, 0o755)
		os.MkdirAll(currentTheme, 0o755)
		writeBashStub(t, stubDir, "omarchy-i18n", "echo msg")
		writeBashStub(t, stubDir, "omarchy-notification-send", "exit 0")
		writeBashStub(t, stubDir, "omarchy-shell", "exit 0")
		t.Setenv("PATH", stubDir)

		introCmd := exec.Command("/bin/sleep", "30")
		if err := introCmd.Start(); err != nil {
			t.Fatal(err)
		}
		pid := introCmd.Process.Pid
		t.Cleanup(func() {
			if introCmd.ProcessState == nil {
				_ = introCmd.Process.Kill()
				_ = introCmd.Wait()
			}
		})

		setThemeBackground(bgTransitionParams{
			themeName:       "empty",
			currentTheme:    currentTheme,
			currentBGLink:   filepath.Join(tmp, "current/background"),
			bgStatePath:     filepath.Join(tmp, "state"),
			bgCachePath:     filepath.Join(tmp, "cache"),
			chosenBG:        filepath.Join(tmp, "missing.png"),
			themeBGCover:    true,
			introPrepareCmd: introCmd,
		}, cmdIO{stdout: io.Discard, stderr: io.Discard})

		if err := syscall.Kill(pid, 0); !errors.Is(err, syscall.ESRCH) {
			t.Fatalf("introPrepareCmd pid %d still exists after no-background return: kill(0)=%v", pid, err)
		}
	})
}

func TestCmdSetJoinsBackgroundPrepare(t *testing.T) {
	t.Run("waits_before_theme_transition", func(t *testing.T) {
		_, _, stubDir := setupCmdSetTestEnv(t, "alpha", "bg.png")
		eventLog := filepath.Join(t.TempDir(), "ipc.log")

		writeBashStub(t, stubDir, "hyprctl", `echo '{"bool":false}'`)
		writeBashStub(t, stubDir, "owe", "exit 1")
		writeBashStub(t, stubDir, "omarchy-theme-set-templates", "exit 0")
		writeBashStub(t, stubDir, "omarchy-shell", fmt.Sprintf(`if [[ $1 == "background" && $2 == "prepare" ]]; then
  /bin/sleep 0.15
  if [[ -f $3 ]]; then
    echo "prepare-done" >> %q
  else
    echo "prepare-missing" >> %q
  fi
elif [[ $1 == "background" && $2 == "themeTransition" ]]; then
  echo "transition" >> %q
fi
exit 0`, eventLog, eventLog, eventLog))

		if err := cmdSet([]string{"alpha"}, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard}); err != nil {
			t.Fatalf("cmdSet failed: %v", err)
		}

		got, err := os.ReadFile(eventLog)
		if err != nil {
			t.Fatalf("read eventLog: %v", err)
		}
		lines := strings.Fields(string(got))
		want := []string{"prepare-done", "transition"}
		if !slices.Equal(lines, want) {
			t.Fatalf("IPC order = %v, want %v (prepare must complete before themeTransition)", lines, want)
		}
	})

	t.Run("cancels_before_unlink_when_chosen_changes", func(t *testing.T) {
		home, _, stubDir := setupCmdSetTestEnv(t, "alpha", "a.png", "b.png")
		pidFile := filepath.Join(t.TempDir(), "prep.pid")

		writeBashStub(t, stubDir, "hyprctl", `echo '{"bool":false}'`)
		writeBashStub(t, stubDir, "owe", "exit 1")
		writeBashStub(t, stubDir, "omarchy-shell", fmt.Sprintf(`if [[ $1 == "background" && $2 == "prepare" ]]; then
  echo "$$" > %q
  exec /bin/sleep 30
fi
exit 0`, pidFile))
		nextBG := filepath.Join(nextThemeDir(), "backgrounds", "a.png")
		writeBashStub(t, stubDir, "omarchy-theme-set-templates", fmt.Sprintf(`for ((i = 0; i < 200; i++)); do
  [[ -s %q ]] && break
  /bin/sleep 0.01
done
/bin/rm -f %q
exit 0`, pidFile, nextBG))

		start := time.Now()
		if err := cmdSet([]string{"alpha"}, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard}); err != nil {
			t.Fatalf("cmdSet failed: %v", err)
		}
		elapsed := time.Since(start)

		data, err := os.ReadFile(pidFile)
		if err != nil {
			t.Fatalf("background prepare did not record pid: %v", err)
		}
		pid, err := strconv.Atoi(strings.TrimSpace(string(data)))
		if err != nil || pid <= 0 {
			t.Fatalf("invalid prepare pid %q: %v", string(data), err)
		}

		if err := syscall.Kill(pid, 0); !errors.Is(err, syscall.ESRCH) {
			_ = syscall.Kill(pid, syscall.SIGKILL)
			t.Fatalf("background prepare pid %d still exists after unlink/return: kill(0)=%v", pid, err)
		}
		linked, err := os.Readlink(filepath.Join(home, ".local/state/omarchy/current/background"))
		if err != nil || filepath.Base(linked) != "b.png" {
			t.Fatalf("background link = %q (%v), want fallback b.png", linked, err)
		}
		if elapsed > 1500*time.Millisecond {
			t.Fatalf("cmdSet waited %v instead of cancelling obsolete background prepare immediately", elapsed)
		}
	})

	t.Run("cancels_on_early_cmdset_error", func(t *testing.T) {
		home, _, stubDir := setupCmdSetTestEnv(t, "alpha", "bg.png")
		pidFile := filepath.Join(t.TempDir(), "prep-early.pid")

		writeBashStub(t, stubDir, "hyprctl", `echo '{"bool":false}'`)
		writeBashStub(t, stubDir, "owe", "exit 1")
		writeBashStub(t, stubDir, "omarchy-shell", fmt.Sprintf(`if [[ $1 == "background" && $2 == "prepare" ]]; then
  echo "$$" > %q
  exec /bin/sleep 30
fi
exit 0`, pidFile))
		writeBashStub(t, stubDir, "omarchy-theme-set-templates", fmt.Sprintf(`for ((i = 0; i < 200; i++)); do
  [[ -s %q ]] && break
  /bin/sleep 0.01
done
exit 1`, pidFile))

		if err := cmdSet([]string{"alpha"}, cmdIO{stdin: strings.NewReader(""), stdout: io.Discard, stderr: io.Discard}); err == nil {
			t.Fatal("expected cmdSet to fail when templates fail")
		}

		data, err := os.ReadFile(pidFile)
		if err != nil {
			t.Fatalf("background prepare did not record pid: %v", err)
		}
		pid, err := strconv.Atoi(strings.TrimSpace(string(data)))
		if err != nil || pid <= 0 {
			t.Fatalf("invalid prepare pid %q: %v", string(data), err)
		}

		if err := syscall.Kill(pid, 0); !errors.Is(err, syscall.ESRCH) {
			_ = syscall.Kill(pid, syscall.SIGKILL)
			t.Fatalf("background prepare pid %d still exists after early cmdSet error: kill(0)=%v", pid, err)
		}
		snaps, _ := filepath.Glob(filepath.Join(home, ".cache/omarchy/background-transitions/*"))
		if len(snaps) > 0 {
			t.Fatalf("leftover snapshot files after early cmdSet error: %v", snaps)
		}
	})
}

type forbiddenReader struct {
	read atomic.Bool
}

func (r *forbiddenReader) Read([]byte) (int, error) {
	r.read.Store(true)
	return 0, io.EOF
}

func TestRunParallelCommandsConcurrentNonFileStdin(t *testing.T) {
	stubDir := t.TempDir()
	cmds := []string{"stub-a", "stub-b", "stub-c", "stub-d"}
	for _, name := range cmds {
		writeBashStub(t, stubDir, name, "exit 0")
	}
	t.Setenv("PATH", stubDir)

	// Verify with strings.NewReader (triggers -race if shared across goroutines).
	failed := runParallelCommands(cmds, cmdIO{
		stdin:  strings.NewReader("shared-input"),
		stdout: io.Discard,
		stderr: io.Discard,
	})
	if len(failed) != 0 {
		t.Fatalf("runParallelCommands(strings.Reader) failed = %v, want none", failed)
	}

	// Verify deterministically without -race that a non-*os.File stdin is never read by parallel children.
	var r forbiddenReader
	failed = runParallelCommands(cmds, cmdIO{
		stdin:  &r,
		stdout: io.Discard,
		stderr: io.Discard,
	})
	if len(failed) != 0 {
		t.Fatalf("runParallelCommands(forbiddenReader) failed = %v, want none", failed)
	}
	if r.read.Load() {
		t.Fatal("runParallelCommands passed shared non-*os.File stdin to parallel commands")
	}
}

const (
	testIoctlTCXONC  = 0x540a
	testTCXONCTCOOFF = 0
	testTCXONCTCOON  = 1
	testFSetPipeSz   = 1031
)

func openTestPTY(t *testing.T) (master, slave *os.File, slavePath string) {
	t.Helper()

	mfd, err := syscall.Open("/dev/ptmx", syscall.O_RDWR|syscall.O_NOCTTY|syscall.O_CLOEXEC, 0)
	if err != nil {
		t.Skipf("cannot open /dev/ptmx in this environment: %v", err)
	}
	master = os.NewFile(uintptr(mfd), "/dev/ptmx")
	t.Cleanup(func() { _ = master.Close() })

	var unlock int32
	if _, _, errno := syscall.Syscall(syscall.SYS_IOCTL, master.Fd(), syscall.TIOCSPTLCK, uintptr(unsafe.Pointer(&unlock))); errno != 0 {
		t.Fatalf("TIOCSPTLCK failed: %v", errno)
	}
	var ptn uint32
	if _, _, errno := syscall.Syscall(syscall.SYS_IOCTL, master.Fd(), syscall.TIOCGPTN, uintptr(unsafe.Pointer(&ptn))); errno != 0 {
		t.Fatalf("TIOCGPTN failed: %v", errno)
	}
	slavePath = fmt.Sprintf("/dev/pts/%d", ptn)

	sfd, err := syscall.Open(slavePath, syscall.O_RDWR|syscall.O_NOCTTY|syscall.O_CLOEXEC, 0)
	if err != nil {
		t.Skipf("cannot open %s in this environment: %v", slavePath, err)
	}
	slave = os.NewFile(uintptr(sfd), slavePath)
	t.Cleanup(func() { _ = slave.Close() })
	return master, slave, slavePath
}

func setPTYFlow(t *testing.T, slave *os.File, action uintptr) {
	t.Helper()
	if _, _, errno := syscall.Syscall(syscall.SYS_IOCTL, slave.Fd(), testIoctlTCXONC, action); errno != 0 {
		t.Fatalf("TCXONC(%d) failed: %v", action, errno)
	}
}

func TestWriteTTYOSCNoCTTYHelper(t *testing.T) {
	ptyPath := os.Getenv("OMARCHY_TEST_NOCTTY_PTY")
	if ptyPath == "" {
		return
	}
	if err := writeTTYOSC(ptyPath, []byte("\x1b]11;#123456\x07")); err != nil {
		t.Fatalf("writeTTYOSC(%s): %v", ptyPath, err)
	}
	fd, err := syscall.Open("/dev/tty", syscall.O_RDWR|syscall.O_CLOEXEC, 0)
	if err == nil {
		_ = syscall.Close(fd)
		t.Fatal("writeTTYOSC acquired controlling terminal (/dev/tty opened in setsid child)")
	}
	if !errors.Is(err, syscall.ENXIO) {
		t.Fatalf("open(/dev/tty) = %v, want ENXIO", err)
	}
}

func TestWriteTTYOSC(t *testing.T) {
	t.Run("missing_and_symlink", func(t *testing.T) {
		tmp := t.TempDir()
		missing := filepath.Join(tmp, "missing-tty")
		if err := writeTTYOSC(missing, []byte("osc")); !errors.Is(err, syscall.ENOENT) {
			t.Fatalf("writeTTYOSC(missing) = %v, want ENOENT", err)
		}
		if _, err := os.Lstat(missing); !os.IsNotExist(err) {
			t.Fatalf("writeTTYOSC(missing) created file: lstat err=%v", err)
		}

		target := filepath.Join(tmp, "target")
		if err := os.WriteFile(target, []byte("orig"), 0o600); err != nil {
			t.Fatal(err)
		}
		link := filepath.Join(tmp, "link")
		if err := os.Symlink(target, link); err != nil {
			t.Fatal(err)
		}
		if err := writeTTYOSC(link, []byte("overwrite")); !errors.Is(err, syscall.ELOOP) {
			t.Fatalf("writeTTYOSC(symlink) = %v, want ELOOP", err)
		}
		got, err := os.ReadFile(target)
		if err != nil || string(got) != "orig" {
			t.Fatalf("symlink target mutated: %q (err=%v)", got, err)
		}
	})

	t.Run("fifo_nonblocking_and_partial_write", func(t *testing.T) {
		tmp := t.TempDir()
		fifo := filepath.Join(tmp, "tty.fifo")
		if err := syscall.Mkfifo(fifo, 0o600); err != nil {
			t.Fatalf("mkfifo: %v", err)
		}

		// Opening a FIFO for write with O_NONBLOCK and no reader fails immediately with ENXIO.
		if err := writeTTYOSC(fifo, []byte("osc")); !errors.Is(err, syscall.ENXIO) {
			t.Fatalf("writeTTYOSC(unread fifo) = %v, want ENXIO", err)
		}

		rfd, err := syscall.Open(fifo, syscall.O_RDONLY|syscall.O_NONBLOCK|syscall.O_CLOEXEC, 0)
		if err != nil {
			t.Fatalf("open fifo reader: %v", err)
		}
		defer syscall.Close(rfd)

		// Shrink pipe capacity to one page so fill/partial tests stay small across 4 KiB and 16 KiB page kernels.
		pageSize := max(os.Getpagesize(), 4096)
		_, _, _ = syscall.Syscall(syscall.SYS_FCNTL, uintptr(rfd), testFSetPipeSz, uintptr(pageSize))

		wfd, err := syscall.Open(fifo, syscall.O_WRONLY|syscall.O_NONBLOCK|syscall.O_CLOEXEC, 0)
		if err != nil {
			t.Fatalf("open fifo filler: %v", err)
		}
		defer syscall.Close(wfd)

		fillPipe := func() int {
			chunk := bytes.Repeat([]byte("A"), pageSize)
			total := 0
			for {
				n, err := syscall.Write(wfd, chunk)
				if n > 0 {
					total += n
				}
				if errors.Is(err, syscall.EAGAIN) || errors.Is(err, syscall.EWOULDBLOCK) {
					break
				}
				if err != nil {
					t.Fatalf("fill fifo: %v", err)
				}
			}
			// Fill any remaining sub-page space down to the byte.
			one := []byte("B")
			for {
				n, err := syscall.Write(wfd, one)
				if n > 0 {
					total += n
				}
				if errors.Is(err, syscall.EAGAIN) || errors.Is(err, syscall.EWOULDBLOCK) {
					break
				}
				if err != nil {
					t.Fatalf("top off fifo: %v", err)
				}
			}
			return total
		}

		drainAll := func() []byte {
			var out []byte
			buf := make([]byte, pageSize)
			for {
				n, err := syscall.Read(rfd, buf)
				if n > 0 {
					out = append(out, buf[:n]...)
				}
				if errors.Is(err, syscall.EAGAIN) || errors.Is(err, syscall.EWOULDBLOCK) || n == 0 {
					break
				}
				if err != nil {
					t.Fatalf("drain fifo: %v", err)
				}
			}
			return out
		}

		// 1. Completely full pipe: written==0 hits EAGAIN immediately without waiting for partial timeout.
		fillPipe()
		start := time.Now()
		err = writeTTYOSCWithTimeout(fifo, []byte("\x1b]11;#1a1b26\x07"), 500*time.Millisecond)
		elapsed := time.Since(start)
		if !errors.Is(err, syscall.EAGAIN) && !errors.Is(err, syscall.EWOULDBLOCK) {
			t.Fatalf("writeTTYOSC(full fifo) = %v, want EAGAIN", err)
		}
		if elapsed >= 250*time.Millisecond {
			t.Fatalf("writeTTYOSC(full fifo) waited %v, want immediate return (< 250ms)", elapsed)
		}
		drainAll()

		// 2. Partial write that stalls permanently: returns EAGAIN once bounded partial timeout expires.
		// Free one full page slot and write >2 pages so the first syscall commits a partial prefix
		// and the next hits EAGAIN regardless of 4 KiB vs 16 KiB kernel page size.
		fillPipe()
		preDrain := make([]byte, pageSize)
		if _, err := syscall.Read(rfd, preDrain); err != nil {
			t.Fatalf("pre-drain fifo: %v", err)
		}
		largePayload := append([]byte("\x1b]4;0;"), bytes.Repeat([]byte("z"), 2*pageSize)...)
		largePayload = append(largePayload, '\x07')
		start = time.Now()
		err = writeTTYOSCWithTimeout(fifo, largePayload, 40*time.Millisecond)
		elapsed = time.Since(start)
		if !errors.Is(err, syscall.EAGAIN) && !errors.Is(err, syscall.EWOULDBLOCK) {
			t.Fatalf("writeTTYOSC(stalled partial fifo) = %v, want EAGAIN", err)
		}
		if elapsed < 20*time.Millisecond || elapsed > 2*time.Second {
			t.Fatalf("writeTTYOSC(stalled partial fifo) elapsed %v, want ~40ms", elapsed)
		}
		drainAll()

		// 3. Partial write with an actively draining reader completes cleanly with full payload intact.
		fillPipe()
		if _, err := syscall.Read(rfd, preDrain); err != nil {
			t.Fatalf("pre-drain fifo for active reader: %v", err)
		}
		drainedCh := make(chan []byte, 1)
		go func() {
			time.Sleep(5 * time.Millisecond)
			var collected []byte
			buf := make([]byte, pageSize)
			deadline := time.Now().Add(2 * time.Second)
			for time.Now().Before(deadline) {
				n, rerr := syscall.Read(rfd, buf)
				if n > 0 {
					collected = append(collected, buf[:n]...)
					if bytes.HasSuffix(collected, largePayload) {
						break
					}
					continue
				}
				if errors.Is(rerr, syscall.EAGAIN) || errors.Is(rerr, syscall.EWOULDBLOCK) {
					time.Sleep(2 * time.Millisecond)
					continue
				}
				break
			}
			drainedCh <- collected
		}()

		if err := writeTTYOSCWithTimeout(fifo, largePayload, 500*time.Millisecond); err != nil {
			t.Fatalf("writeTTYOSC(draining partial fifo) = %v, want nil", err)
		}
		got := <-drainedCh
		if !bytes.HasSuffix(got, largePayload) {
			t.Fatalf("draining partial fifo did not receive intact payload (drained %d bytes)", len(got))
		}
	})

	t.Run("pty_normal_tcooff_and_full", func(t *testing.T) {
		master, slave, slavePath := openTestPTY(t)
		mfd := int(master.Fd())
		if err := syscall.SetNonblock(mfd, true); err != nil {
			t.Fatalf("set master nonblock: %v", err)
		}

		// 1. Normal write delivers exact OSC sequence to PTY master.
		payload := []byte("\x1b]11;#1a1b26\x07")
		if err := writeTTYOSC(slavePath, payload); err != nil {
			t.Fatalf("writeTTYOSC(normal pty) = %v", err)
		}
		buf := make([]byte, 256)
		n, err := syscall.Read(mfd, buf)
		if err != nil {
			t.Fatalf("read pty master: %v", err)
		}
		if !bytes.Equal(buf[:n], payload) {
			t.Fatalf("pty master got %q, want %q", buf[:n], payload)
		}

		// 2. Flow-stopped PTY (Ctrl-S / TCOOFF) returns EAGAIN immediately without queuing bytes.
		setPTYFlow(t, slave, testTCXONCTCOOFF)
		start := time.Now()
		err = writeTTYOSCWithTimeout(slavePath, []byte("\x1b]11;#ffffff\x07"), 500*time.Millisecond)
		elapsed := time.Since(start)
		setPTYFlow(t, slave, testTCXONCTCOON)
		if !errors.Is(err, syscall.EAGAIN) && !errors.Is(err, syscall.EWOULDBLOCK) {
			t.Fatalf("writeTTYOSC(TCOOFF pty) = %v, want EAGAIN", err)
		}
		if elapsed >= 250*time.Millisecond {
			t.Fatalf("writeTTYOSC(TCOOFF pty) waited %v, want immediate return (< 250ms)", elapsed)
		}
		if n, rerr := syscall.Read(mfd, buf); rerr == nil && n > 0 {
			t.Fatalf("TCOOFF pty unexpectedly queued %q", buf[:n])
		}

		// 3. Saturated PTY output buffer returns EAGAIN immediately without hanging.
		// Fill until the kernel's async flush_to_ldisc worker has also filled the
		// master's read_buf and consecutive 1-byte writes stay at EAGAIN.
		fillFd, err := syscall.Open(slavePath, syscall.O_WRONLY|syscall.O_NOCTTY|syscall.O_NONBLOCK|syscall.O_CLOEXEC, 0)
		if err != nil {
			t.Fatalf("open pty filler: %v", err)
		}
		defer syscall.Close(fillFd)
		filler := bytes.Repeat([]byte("X"), 4096)
		one := []byte("X")
		for steady := 0; steady < 3; {
			wrote := false
			for {
				n, werr := syscall.Write(fillFd, filler)
				if n > 0 {
					wrote = true
				}
				if errors.Is(werr, syscall.EAGAIN) || errors.Is(werr, syscall.EWOULDBLOCK) {
					break
				}
				if werr != nil {
					t.Fatalf("fill pty: %v", werr)
				}
			}
			for {
				n, werr := syscall.Write(fillFd, one)
				if n > 0 {
					wrote = true
				}
				if errors.Is(werr, syscall.EAGAIN) || errors.Is(werr, syscall.EWOULDBLOCK) {
					break
				}
				if werr != nil {
					t.Fatalf("top off pty: %v", werr)
				}
			}
			if wrote {
				steady = 0
			} else {
				steady++
			}
			time.Sleep(2 * time.Millisecond)
		}
		start = time.Now()
		err = writeTTYOSCWithTimeout(slavePath, payload, 500*time.Millisecond)
		elapsed = time.Since(start)
		if !errors.Is(err, syscall.EAGAIN) && !errors.Is(err, syscall.EWOULDBLOCK) {
			t.Fatalf("writeTTYOSC(full pty) = %v, want EAGAIN", err)
		}
		if elapsed >= 250*time.Millisecond {
			t.Fatalf("writeTTYOSC(full pty) waited %v, want immediate return (< 250ms)", elapsed)
		}
	})

	t.Run("pty_no_ctty", func(t *testing.T) {
		master, _, slavePath := openTestPTY(t)
		mfd := int(master.Fd())
		if err := syscall.SetNonblock(mfd, true); err != nil {
			t.Fatalf("set master nonblock: %v", err)
		}

		cmd := exec.Command(os.Args[0], "-test.run=^TestWriteTTYOSCNoCTTYHelper$")
		cmd.Env = append(os.Environ(), "OMARCHY_TEST_NOCTTY_PTY="+slavePath)
		cmd.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
		if out, err := cmd.CombinedOutput(); err != nil {
			t.Fatalf("setsid helper failed: %v\n%s", err, out)
		}

		buf := make([]byte, 256)
		n, err := syscall.Read(mfd, buf)
		if err != nil {
			t.Fatalf("read pty master after setsid helper: %v", err)
		}
		if string(buf[:n]) != "\x1b]11;#123456\x07" {
			t.Fatalf("pty master got %q, want %q", buf[:n], "\x1b]11;#123456\x07")
		}
	})
}

func TestCmdSetTmuxSkipsFlowStoppedPane(t *testing.T) {
	pausedMaster, pausedSlave, pausedPath := openTestPTY(t)
	activeMaster, _, activePath := openTestPTY(t)
	pausedMFD := int(pausedMaster.Fd())
	activeMFD := int(activeMaster.Fd())
	if err := syscall.SetNonblock(pausedMFD, true); err != nil {
		t.Fatalf("set paused master nonblock: %v", err)
	}
	if err := syscall.SetNonblock(activeMFD, true); err != nil {
		t.Fatalf("set active master nonblock: %v", err)
	}

	home := t.TempDir()
	themeDir := filepath.Join(home, ".local/state/omarchy/current/theme")
	if err := os.MkdirAll(themeDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(themeDir, "colors.toml"),
		[]byte("background = \"#1a1b26\"\nforeground = \"#a9b1d6\"\ncursor = \"#c0caf5\"\n"), 0o644); err != nil {
		t.Fatal(err)
	}

	stubDir := t.TempDir()
	tmuxLog := filepath.Join(home, "tmux.log")
	writeStub(t, stubDir, "tmux", fmt.Sprintf(`case "$1" in
  list-sessions) echo '$0' ;;
  list-panes) printf '%%s\n%%s\n' %q %q ;;
  list-clients) ;;
  source-file) while IFS= read -r line || [ -n "$line" ]; do printf '%%s\n' "$line"; done >%q ;;
esac`, pausedPath, activePath, tmuxLog))
	writeStub(t, stubDir, "ps", "exit 0")

	t.Setenv("HOME", home)
	t.Setenv("PATH", stubDir)

	setPTYFlow(t, pausedSlave, testTCXONCTCOOFF)
	defer setPTYFlow(t, pausedSlave, testTCXONCTCOON)

	done := make(chan error, 1)
	go func() {
		done <- cmdSetTmux(nil, cmdIO{
			stdin:  strings.NewReader(""),
			stdout: io.Discard,
			stderr: io.Discard,
		})
	}()

	select {
	case err := <-done:
		if err != nil {
			t.Fatalf("cmdSetTmux returned error: %v", err)
		}
	case <-time.After(2 * time.Second):
		t.Fatal("cmdSetTmux hung on flow-stopped pane TTY")
	}

	// Active pane must still receive the OSC theme update.
	buf := make([]byte, 4096)
	n, err := syscall.Read(activeMFD, buf)
	if err != nil {
		t.Fatalf("read active pty master: %v", err)
	}
	if !bytes.Contains(buf[:n], []byte("\x1b]11;#1a1b26\x07")) {
		t.Fatalf("active pane missing OSC background sequence: %q", buf[:n])
	}

	// Paused pane must not have any partial OSC bytes queued once resumed.
	setPTYFlow(t, pausedSlave, testTCXONCTCOON)
	if n, rerr := syscall.Read(pausedMFD, buf); rerr == nil && n > 0 {
		t.Fatalf("paused pane unexpectedly received %q", buf[:n])
	}

	// tmux server commands still ran after the TTY pass.
	logBytes, err := os.ReadFile(tmuxLog)
	if err != nil {
		t.Fatalf("read tmux log: %v", err)
	}
	if !bytes.Contains(logBytes, []byte("COLORFGBG")) || !bytes.Contains(logBytes, []byte("window-style")) {
		t.Fatalf("tmux source-file output incomplete:\n%s", logBytes)
	}
}
