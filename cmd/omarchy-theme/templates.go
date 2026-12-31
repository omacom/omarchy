package main

import (
	"bytes"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"strings"
)

var (
	reMixToken      = regexp.MustCompile(`^\{\{[ \t]*mix(_strip|_rgb)?[ \t]+([A-Za-z0-9_]+)[ \t]+([A-Za-z0-9_]+)[ \t]+([0-9]+(?:\.[0-9]+)?%?)[ \t]*\}\}$`)
	reGradientToken = regexp.MustCompile(`^\{\{[ \t]*(hypr_gradient|gradient_start|shell_gradient)[ \t]+([^}]+)\}\}$`)
	reGradientAngle = regexp.MustCompile(`^-?[0-9]+(?:\.[0-9]+)?deg$`)
	reShellSection  = regexp.MustCompile(`^[A-Za-z0-9_-]+$`)
	reTomlHeader    = regexp.MustCompile(`^[ \t]*\[[^]]+\][ \t]*(?:$|#)`)
)

func cmdTemplates(args []string, cio cmdIO) error {
	iconsOnly := false
	backgroundsOnly := len(args) > 0 && args[0] == "--backgrounds"
	nextDir := nextThemeDir()
	colorsFile := filepath.Join(nextDir, "colors.toml")
	iconSetDir := ""

	if len(args) > 0 && args[0] == "--icons" {
		if len(args) < 4 {
			return usageError("Usage: omarchy-theme-set-templates --icons <theme-dir> <out-dir> <set-dir>")
		}
		iconsOnly = true
		colorsFile = filepath.Join(args[1], "colors.toml")
		nextDir = args[2]
		iconSetDir = args[3]
	} else if backgroundsOnly {
		if len(args) != 3 || args[1] == "" || args[2] == "" {
			return usageError("Usage: omarchy-theme-set-templates --backgrounds <theme-dir> <preview-dir>")
		}
		colorsFile = filepath.Join(args[1], "theme.toml")
		if !isRegularFile(colorsFile) {
			colorsFile = filepath.Join(args[1], "colors.toml")
		}
		nextDir = args[2]
	}

	if isRegularFile(colorsFile) {
		raw, colors, err := resolveColorsOrExternal(colorsFile, true, cio)
		if err != nil {
			return err
		}

		if !iconsOnly {
			if err := renderBackgroundTemplates(colors, filepath.Join(nextDir, "backgrounds")); err != nil {
				return err
			}
			if backgroundsOnly {
				return nil
			}
		}

		var templateFiles []string
		if iconsOnly {
			if raw == nil {
				raw, err = rawColorsOrExternal(colorsFile, cio)
				if err != nil {
					return err
				}
			}
			roles, err := deriveIconPaletteOrExternal(colors, raw, cio)
			if err != nil {
				return err
			}
			if len(roles) > 0 {
				for k, v := range roles {
					colors[k] = v
				}
				templateFiles, _ = filepath.Glob(filepath.Join(iconSetDir, "*.svg.tpl"))
			}
		} else {
			userTpls, _ := filepath.Glob(filepath.Join(homeDir(), ".config/omarchy/themed", "*.tpl"))
			builtinTpls, _ := filepath.Glob(filepath.Join(omarchyPath(), "default/themed", "*.tpl"))
			templateFiles = append(userTpls, builtinTpls...)
		}

		if err := renderTemplates(colors, templateFiles, nextDir); err != nil {
			return err
		}
	}

	if !iconsOnly && !backgroundsOnly {
		if err := applyThemeToml(nextDir); err != nil {
			return err
		}
		if err := applyShellSectionOverrides(nextDir); err != nil {
			return err
		}
		return runOrSelf("omarchy-theme-set-glass", []string{nextDir}, cmdSetGlass, cio)
	}
	return nil
}

// Work only in the staged copy, never through a link to the author's tree.
func renderBackgroundTemplates(colors map[string]string, dir string) error {
	if isSymlink(dir) {
		return nil
	}
	entries, err := os.ReadDir(dir)
	if errors.Is(err, os.ErrNotExist) {
		return nil
	}
	if err != nil {
		return err
	}
	var templates []string
	for _, entry := range entries {
		name := entry.Name()
		if entry.Type().IsRegular() && strings.HasSuffix(name, ".svg.tpl") && !strings.HasPrefix(name, ".") {
			templates = append(templates, filepath.Join(dir, name))
		}
	}
	if len(templates) == 0 {
		return nil
	}
	if err := renderTemplates(colors, templates, dir); err != nil {
		return err
	}
	for _, tpl := range templates {
		if err := os.Remove(tpl); err != nil {
			return err
		}
	}
	return nil
}

type templatePair struct {
	src string
	dst string
}

func renderTemplates(colors map[string]string, templateFiles []string, outDir string) error {
	rendered := map[string]bool{}
	var pairs []templatePair
	for _, tpl := range templateFiles {
		name := strings.TrimSuffix(filepath.Base(tpl), ".tpl")
		if rendered[name] {
			continue
		}
		dst := filepath.Join(outDir, name)
		// A shipped file wins, including a dangling output symlink.
		if _, err := os.Lstat(dst); err == nil {
			continue
		} else if !errors.Is(err, os.ErrNotExist) {
			return err
		}
		rendered[name] = true
		pairs = append(pairs, templatePair{src: tpl, dst: dst})
	}
	if len(pairs) == 0 {
		return nil
	}

	values := buildTemplateValues(colors)
	return runParallelEach(pairs, func(pair templatePair) error {
		return renderOneTemplate(pair.src, pair.dst, colors, values)
	})
}

// buildTemplateValues builds the token substitution table with deterministic
// precedence: derived _strip and _rgb tokens are populated first, then explicit
// palette keys overwrite them so explicit keys always win.
func buildTemplateValues(colors map[string]string) map[string]string {
	values := make(map[string]string, len(colors)*3)
	for k, v := range colors {
		values["{{ "+k+"_strip }}"] = strings.TrimPrefix(v, "#")
		if reHashHex6.MatchString(v) {
			values["{{ "+k+"_rgb }}"] = hexToRGBString(v)
		}
	}
	for k, v := range colors {
		values["{{ "+k+" }}"] = v
	}
	return values
}

func renderOneTemplate(src, dst string, colors, values map[string]string) error {
	data, err := os.ReadFile(src)
	if err != nil {
		return err
	}
	if len(data) == 0 {
		return os.WriteFile(dst, nil, 0o644)
	}

	// Render line-by-line preserving exact line terminators (including missing
	// trailing newline), matching awk's RT behavior.
	var out strings.Builder
	out.Grow(len(data) + len(data)/8)
	for rawLine := range strings.Lines(string(data)) {
		line, hasNL := strings.CutSuffix(rawLine, "\n")
		out.WriteString(renderTemplateLine(line, colors, values))
		if hasNL {
			out.WriteByte('\n')
		}
	}
	return os.WriteFile(dst, []byte(out.String()), 0o644)
}

func renderTemplateLine(line string, colors, values map[string]string) string {
	if !strings.Contains(line, "{{") {
		return line
	}
	var out strings.Builder
	out.Grow(len(line))
	for {
		open := strings.Index(line, "{{")
		if open < 0 {
			out.WriteString(line)
			return out.String()
		}
		span := strings.Index(line[open+2:], "}}")
		if span < 0 {
			out.WriteString(line)
			return out.String()
		}
		token := line[open : open+2+span+2]
		if val, ok := evalTemplateToken(token, colors, values); ok {
			out.WriteString(line[:open])
			out.WriteString(val)
			line = line[open+len(token):]
		} else {
			// Advance past a single '{' so nested {{{ key }}} still resolves {{ key }}.
			out.WriteString(line[:open+1])
			line = line[open+1:]
		}
	}
}

func evalTemplateToken(token string, colors, values map[string]string) (string, bool) {
	if val, ok := values[token]; ok {
		return val, true
	}
	if m := reMixToken.FindStringSubmatch(token); m != nil {
		variant, startKey, endKey, amount := m[1], m[2], m[3], m[4]
		start, end := colors[startKey], colors[endKey]
		if !reHashHex6.MatchString(start) || !reHashHex6.MatchString(end) {
			return "", false
		}
		mixed := mixColorFloat(start, end, amount)
		switch variant {
		case "":
			return mixed, true
		case "_strip":
			return mixed[1:], true
		case "_rgb":
			return hexToRGBString(mixed), true
		}
		return "", false
	}
	if m := reGradientToken.FindStringSubmatch(token); m != nil {
		fn := m[1]
		rest := strings.TrimSpace(m[2])
		key, fallback := splitFirstField(rest)
		switch fn {
		case "hypr_gradient":
			return hyprGradientValue(colors, key, fallback), true
		case "gradient_start":
			return gradientStartValue(colors, key, fallback), true
		case "shell_gradient":
			return shellGradientValue(colors, key, fallback), true
		}
	}
	return "", false
}

func splitFirstField(s string) (string, string) {
	s = strings.TrimSpace(s)
	idx := strings.IndexAny(s, " \t")
	if idx < 0 {
		return s, ""
	}
	return s[:idx], strings.TrimSpace(s[idx+1:])
}

func resolveThemeRef(colors map[string]string, ref, fallback string) string {
	if ref != "" && colors[ref] != "" {
		return colors[ref]
	}
	if fallback != "" && colors[fallback] != "" {
		return colors[fallback]
	}
	if fallback != "" {
		return fallback
	}
	return ref
}

func resolveGradientColor(colors map[string]string, part string) string {
	part = strings.TrimSpace(part)
	if part != "" && colors[part] != "" {
		return colors[part]
	}
	return part
}

func parseGradient(colors map[string]string, spec string) ([]string, string) {
	var gradColors []string
	angle := ""
	for _, part := range strings.Fields(spec) {
		if reGradientAngle.MatchString(part) {
			angle = strings.TrimSuffix(part, "deg")
		} else {
			gradColors = append(gradColors, resolveGradientColor(colors, part))
		}
	}
	return gradColors, angle
}

func colorToShellHex(colors map[string]string, raw string) string {
	c := resolveGradientColor(colors, raw)
	return normalizeColor(c)
}

func hyprGradientValue(colors map[string]string, key, fallback string) string {
	spec := resolveThemeRef(colors, key, fallback)
	gradColors, angle := parseGradient(colors, spec)
	switch len(gradColors) {
	case 0:
		return `"` + spec + `"`
	case 1:
		return `"` + gradColors[0] + `"`
	default:
		var b strings.Builder
		b.WriteString("{ colors = {")
		for i, c := range gradColors {
			if i > 0 {
				b.WriteByte(',')
			}
			fmt.Fprintf(&b, " %q", c)
		}
		b.WriteString(" }")
		if angle != "" {
			fmt.Fprintf(&b, ", angle = %s", angle)
		}
		b.WriteString(" }")
		return b.String()
	}
}

func gradientStartValue(colors map[string]string, key, fallback string) string {
	spec := resolveThemeRef(colors, key, fallback)
	gradColors, _ := parseGradient(colors, spec)
	if len(gradColors) == 0 {
		return colorToShellHex(colors, spec)
	}
	return colorToShellHex(colors, gradColors[0])
}

func shellGradientValue(colors map[string]string, key, fallback string) string {
	spec := resolveThemeRef(colors, key, fallback)
	gradColors, angle := parseGradient(colors, spec)
	if len(gradColors) == 0 {
		return spec
	}
	val := strings.Join(gradColors, " ")
	if angle != "" {
		val += " " + angle + "deg"
	}
	return val
}

// --- What theme.toml sets (unpacked/settings/ -> the generated files) ---

// applyThemeToml puts what theme.toml sets last, where it wins over what the
// templates set. TOML takes no section twice, so there it goes into the section
// it belongs in.
func applyThemeToml(dir string) error {
	settings, _ := filepath.Glob(filepath.Join(dir, "unpacked/settings/*"))
	for _, path := range settings {
		add, err := os.ReadFile(path)
		if err != nil {
			return err
		}
		dst := filepath.Join(dir, filepath.Base(path))
		base, err := os.ReadFile(dst)
		if err != nil && !errors.Is(err, os.ErrNotExist) {
			return err
		}
		merged := string(base) + "\n" + string(add)
		if strings.HasSuffix(path, ".toml") {
			merged = mergeToml(string(base), string(add))
		}
		if err := atomicWriteFile(dst, []byte(strings.TrimRight(merged, "\n")+"\n"), 0o644, true); err != nil {
			return err
		}
	}
	return nil
}

// mergeToml puts the lines of add at the top of the sections they belong to in
// base, in place of any base has for the same keys.
func mergeToml(base, add string) string {
	isHeader := func(line string) bool { return strings.HasPrefix(strings.TrimSpace(line), "[") }
	keyOf := func(line string) string {
		key, _, _ := strings.Cut(line, "=")
		return strings.Trim(key, " \t\"")
	}

	var sections []string
	lines := map[string]string{}
	set := map[[2]string]bool{}
	section := ""
	for line := range strings.Lines(add) {
		if isHeader(line) {
			section = strings.TrimSpace(line)
			sections = append(sections, section)
		} else if key := keyOf(line); key != "" && strings.TrimSpace(line) != "" {
			set[[2]string{section, key}] = true
			lines[section] += strings.TrimRight(line, "\n") + "\n"
		}
	}

	var out strings.Builder
	section = ""
	for line := range strings.Lines(base) {
		if !set[[2]string{section, keyOf(line)}] {
			out.WriteString(strings.TrimRight(line, "\n") + "\n")
		}
		if isHeader(line) {
			header, _, _ := strings.Cut(line, "#")
			section = strings.TrimSpace(header)
			out.WriteString(lines[section])
			delete(lines, section)
		}
	}
	for _, section := range sections {
		if lines[section] != "" {
			out.WriteString("\n" + section + "\n" + lines[section])
			delete(lines, section)
		}
	}
	return out.String()
}

// --- Shell section overrides (shell.<section>.toml -> shell.toml) ---

func applyShellSectionOverrides(dir string) error {
	overrides, _ := filepath.Glob(filepath.Join(dir, "shell.*.toml"))
	for _, override := range overrides {
		if err := applyShellSectionOverride(dir, override); err != nil {
			return err
		}
	}
	return nil
}

func applyShellSectionOverride(dir, overridePath string) error {
	shellPath := filepath.Join(dir, "shell.toml")
	if !isRegularFile(shellPath) || !isRegularFile(overridePath) {
		return nil
	}
	base := filepath.Base(overridePath)
	section := strings.TrimSuffix(strings.TrimPrefix(base, "shell."), ".toml")
	if !reShellSection.MatchString(section) {
		return nil
	}

	sectionHeaderRe := regexp.MustCompile(`^[ \t]*\[` + regexp.QuoteMeta(section) + `\][ \t]*(?:$|#)`)

	// Read override body without its own [section] header line.
	overrideBytes, err := os.ReadFile(overridePath)
	if err != nil {
		return err
	}
	var bodyLines []string
	for rawLine := range strings.Lines(string(overrideBytes)) {
		line := strings.TrimRight(rawLine, "\r\n")
		if reTomlHeader.MatchString(line) && sectionHeaderRe.MatchString(line) {
			continue
		}
		bodyLines = append(bodyLines, line)
	}

	shellBytes, err := os.ReadFile(shellPath)
	if err != nil {
		return err
	}

	var out bytes.Buffer
	inSection := false
	emitted := false
	lineCount := 0

	emitOverride := func() {
		if emitted {
			return
		}
		out.WriteString("[" + section + "]\n")
		for _, bl := range bodyLines {
			out.WriteString(bl + "\n")
		}
		emitted = true
	}

	for rawLine := range strings.Lines(string(shellBytes)) {
		lineCount++
		line := strings.TrimRight(rawLine, "\r\n")
		if reTomlHeader.MatchString(line) {
			if inSection {
				emitOverride()
				inSection = false
			}
			if sectionHeaderRe.MatchString(line) {
				inSection = true
				continue
			}
		}
		if !inSection {
			out.WriteString(line + "\n")
		}
	}
	if inSection || !emitted {
		if lineCount > 0 {
			out.WriteByte('\n')
		}
		emitOverride()
	}

	return atomicWriteFile(shellPath, out.Bytes(), 0o644, true)
}
