package main

import (
	"bytes"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"syscall"
)

type glassRule struct {
	pattern *regexp.Regexp // nil means always add
	line    string
}

var reFootBlur = regexp.MustCompile(`^[ \t]*blur[ \t]*=`)

func cmdSetGlass(args []string, _ cmdIO) error {
	themeDir := currentThemeDir()
	if len(args) > 0 && args[0] != "" {
		themeDir = args[0]
	}

	glassy := isRegularFile(filepath.Join(xdgStateHome(), "omarchy/toggles/hypr/window-glassy.lua"))
	var failed bool

	if glassy {
		if err := applyGlassFile(filepath.Join(themeDir, "foot.ini"), true, "[colors-dark]", []glassRule{
			{pattern: reFootBlur, line: "blur=yes"},
		}); err != nil {
			failed = true
		}
		if err := applyGlassFile(filepath.Join(themeDir, "ghostty.conf"), true, "", []glassRule{
			{line: "gtk-custom-css = " + filepath.Join(omarchyPath(), "default/gtk/glass.css")},
		}); err != nil {
			failed = true
		}
		for _, name := range []string{"alacritty.toml", "kitty.conf", "btop.theme"} {
			if err := applyGlassFile(filepath.Join(themeDir, name), true, "", nil); err != nil {
				failed = true
			}
		}
	} else {
		for _, name := range []string{"foot.ini", "ghostty.conf", "alacritty.toml", "kitty.conf", "btop.theme"} {
			if err := removeGlassBlock(filepath.Join(themeDir, name), "#", ""); err != nil {
				failed = true
			}
		}
	}

	// GTK css follows the mode alone; theme switches pass a themeDir arg and leave it alone.
	if len(args) == 0 {
		gtkCSS := filepath.Join(xdgConfigHome(), "gtk-4.0/gtk.css")
		if err := removeGlassBlock(gtkCSS, "/*", " */"); err != nil {
			failed = true
		} else if glassy {
			if err := os.MkdirAll(filepath.Dir(gtkCSS), 0o755); err != nil {
				failed = true
			} else if err := appendGlassBlock(gtkCSS, "/*", " */",
				fmt.Sprintf(`@import url("file://%s");`, filepath.Join(omarchyPath(), "default/gtk/glass.css"))); err != nil {
				failed = true
			}
		}
	}

	if failed {
		return exitError(1)
	}
	return nil
}

// resolveWriteTarget resolves path through any symlink chain, including
// dangling symlinks whose final target does not exist yet, while propagating
// non-ENOENT errors (such as symlink loops or permission failures) so callers
// never replace a symlink when resolution fails.
func resolveWriteTarget(path string) (string, error) {
	resolved, err := filepath.EvalSymlinks(path)
	if err == nil {
		return resolved, nil
	}
	if !errors.Is(err, os.ErrNotExist) {
		return "", err
	}

	cur := path
	for range 40 {
		info, lerr := os.Lstat(cur)
		if errors.Is(lerr, os.ErrNotExist) {
			if parent, perr := filepath.EvalSymlinks(filepath.Dir(cur)); perr == nil {
				return filepath.Join(parent, filepath.Base(cur)), nil
			}
			return cur, nil
		}
		if lerr != nil {
			return "", lerr
		}
		if info.Mode()&os.ModeSymlink == 0 {
			return cur, nil
		}
		linkTarget, rerr := os.Readlink(cur)
		if rerr != nil {
			return "", rerr
		}
		if !filepath.IsAbs(linkTarget) {
			linkTarget = filepath.Join(filepath.Dir(cur), linkTarget)
		}
		cur = filepath.Clean(linkTarget)
	}
	return "", syscall.ELOOP
}

// writeThroughSymlink updates the target of a symlink (or regular file) in place,
// preserving any symlink chain (including dangling symlinks) as shell redirection
// and `sed --follow-symlinks -i` do.
func writeThroughSymlink(path string, data []byte) error {
	target, err := resolveWriteTarget(path)
	if err != nil {
		return err
	}
	mode := os.FileMode(0o644)
	if info, err := os.Stat(target); err == nil {
		mode = info.Mode().Perm()
		// Honor read-only file permissions instead of silently replacing via rename.
		f, err := os.OpenFile(target, os.O_WRONLY, 0)
		if err != nil {
			return err
		}
		f.Close()
	}
	return atomicWriteFile(target, data, mode, true)
}

func removeGlassBlock(file, open, closeMark string) error {
	if !isRegularFile(file) {
		return nil
	}
	data, err := os.ReadFile(file)
	if err != nil {
		return err
	}
	beginPrefix := open + " omarchy-glass begin"
	if !bytes.Contains(data, []byte(beginPrefix)) {
		return nil
	}
	addedNLMarker := open + " omarchy-glass begin after a line without a newline" + closeMark
	endExact := open + " omarchy-glass end" + closeMark

	// Keep each line until a matching end proves the block is complete.
	// An edited marker must never take the rest of the user's file with it.
	start := -1
	var addedNewline []byte
	var out bytes.Buffer
	out.Grow(len(data))

	for rawLine := range bytes.Lines(data) {
		line := string(bytes.TrimRight(rawLine, "\r\n"))
		switch line {
		case beginPrefix + closeMark, addedNLMarker:
			start = out.Len()
			addedNewline = nil
			if line == addedNLMarker {
				// With LF markers a preceding CR belongs to the user's file.
				addedNewline = rawLine[len(line):]
			}
		case endExact:
			if start >= 0 {
				out.Truncate(start)
				start = -1
				continue
			}
		}
		if start < 0 {
			addedNewline = nil
		}
		out.Write(rawLine)
	}

	if out.Len() == len(data) {
		return nil
	}
	result := out.Bytes()
	if start < 0 {
		result = bytes.TrimSuffix(result, addedNewline)
	}
	return writeThroughSymlink(file, result)
}

func appendGlassBlock(file, open, closeMark, lines string) error {
	data, err := os.ReadFile(file)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	var out bytes.Buffer
	out.Write(data)
	if len(data) > 0 && data[len(data)-1] != '\n' {
		fmt.Fprintf(&out, "\n%s omarchy-glass begin after a line without a newline%s\n%s\n%s omarchy-glass end%s\n",
			open, closeMark, lines, open, closeMark)
	} else {
		fmt.Fprintf(&out, "%s omarchy-glass begin%s\n%s\n%s omarchy-glass end%s\n",
			open, closeMark, lines, open, closeMark)
	}
	return writeThroughSymlink(file, out.Bytes())
}

func applyGlassFile(file string, glassy bool, section string, rules []glassRule) error {
	if !isRegularFile(file) {
		return nil
	}
	if err := removeGlassBlock(file, "#", ""); err != nil {
		return err
	}
	if !glassy || len(rules) == 0 {
		return nil
	}
	data, err := os.ReadFile(file)
	if err != nil {
		return err
	}

	fileStr := string(data)
	var addLines []string
	for _, r := range rules {
		if r.pattern == nil || !matchAnyLine(fileStr, r.pattern) {
			addLines = append(addLines, r.line)
		}
	}
	if len(addLines) == 0 {
		return nil
	}
	joined := strings.Join(addLines, "\n")

	if section != "" {
		headerRe := regexp.MustCompile(`^` + regexp.QuoteMeta(section) + `[ \t]*(#.*)?$`)
		var out strings.Builder
		out.Grow(len(data) + len(joined) + 64)
		inserted := false
		for rawLine := range strings.Lines(fileStr) {
			line, hasNL := strings.CutSuffix(rawLine, "\n")
			out.WriteString(rawLine)
			if !inserted && headerRe.MatchString(line) {
				if !hasNL {
					out.WriteByte('\n')
				}
				fmt.Fprintf(&out, "# omarchy-glass begin\n%s\n# omarchy-glass end\n", joined)
				inserted = true
			}
		}
		if inserted {
			return writeThroughSymlink(file, []byte(out.String()))
		}
		joined = section + "\n" + joined
	}

	return appendGlassBlock(file, "#", "", joined)
}

func matchAnyLine(s string, re *regexp.Regexp) bool {
	for line := range strings.Lines(s) {
		if re.MatchString(strings.TrimRight(line, "\r\n")) {
			return true
		}
	}
	return false
}
