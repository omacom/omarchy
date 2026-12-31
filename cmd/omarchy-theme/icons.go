package main

import (
	"errors"
	"fmt"
	"io"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"
)

var iconHueKeys = []string{
	"red", "orange", "yellow", "green", "cyan", "blue", "magenta",
	"bright_red", "bright_yellow", "bright_green", "bright_cyan", "bright_blue", "bright_magenta",
}

// deriveIconPalette computes the 11 semantic app-icon color roles from a
// resolved palette (and optional raw_ keys), matching omarchy-theme-icon-palette.
// Returns nil if any required role cannot be resolved to a valid #rrggbb hex.
func deriveIconPalette(input map[string]string, hasRaw bool) map[string]string {
	color := make(map[string]string, len(input))
	for k, v := range input {
		if k == "mode" {
			color[k] = v
		} else {
			color[k] = normalizeColor(v)
		}
	}

	isHex := func(c string) bool { return reHashHex6.MatchString(c) }
	bg, fg := color["background"], color["foreground"]
	if !isHex(bg) || !isHex(fg) || !isHex(color["accent"]) {
		return nil
	}

	channels := func(c string) (float64, float64, float64) {
		r, g, b := parseHexRGB(c)
		return float64(r) / 255.0, float64(g) / 255.0, float64(b) / 255.0
	}
	hlsDeg := func(c string) (h, l, s float64) {
		r, g, b := channels(c)
		h, l, s = rgbToHLS(r, g, b)
		return h * 360.0, l, s
	}
	hue := func(c string) float64 { h, _, _ := hlsDeg(c); return h }
	light := func(c string) float64 { _, l, _ := hlsDeg(c); return l }
	sat := func(c string) float64 { _, _, s := hlsDeg(c); return s }
	gap := func(a, b string) float64 {
		d := math.Abs(hue(a) - hue(b))
		if d > 180 {
			return 360 - d
		}
		return d
	}
	dist := func(a, b string) float64 {
		ar, ag, ab := channels(a)
		br, bgc, bb := channels(b)
		dr, dg, db := ar-br, ag-bgc, ab-bb
		return math.Sqrt(dr*dr + dg*dg + db*db)
	}
	mix := func(a, b string, p float64) string {
		ar, ag, ab := channels(a)
		br, bgc, bb := channels(b)
		r := int((ar*(1-p)+br*p)*255 + 0.5)
		g := int((ag*(1-p)+bgc*p)*255 + 0.5)
		bl := int((ab*(1-p)+bb*p)*255 + 0.5)
		return fmt.Sprintf("#%02x%02x%02x", r, g, bl)
	}
	fromHLS := func(hDeg, l, s float64) string {
		h := math.Mod(hDeg, 360.0) / 360.0
		if h < 0 {
			h += 1.0
		}
		r, g, b := hlsToRGB(h, l, s)
		return fmt.Sprintf("#%02x%02x%02x", int(r*255+0.5), int(g*255+0.5), int(b*255+0.5))
	}
	distinct := func(c, from string, apart float64, fallback string) string {
		if isHex(c) && dist(c, from) > apart {
			return c
		}
		return fallback
	}
	bare := func() bool {
		if hasRaw {
			for _, k := range iconHueKeys {
				if _, ok := color["raw_"+k]; ok {
					return false
				}
			}
			for i := 1; i <= 14; i++ {
				if i == 7 || i == 8 {
					continue
				}
				if _, ok := color[fmt.Sprintf("raw_color%d", i)]; ok {
					return false
				}
			}
			return true
		}
		if isHex(color["red"]) && dist(color["red"], color["foreground"]) > 0.05 {
			return false
		}
		for _, k := range iconHueKeys {
			c := color[k]
			if isHex(c) && sat(c) >= 0.2 && dist(c, color["accent"]) > 0.05 {
				return false
			}
		}
		return true
	}

	var paper, body, shadow, contrast string
	if color["mode"] == "light" {
		paper = bg
		body = distinct(color["lighter_background"], bg, 0.02, mix(bg, fg, 0.06))
		shadow = mix(distinct(color["dark_background"], bg, 0.02, mix(bg, fg, 0.1)), fg, 0.35)
		contrast = fg
	} else {
		paper = distinct(color["bright_foreground"], bg, 0.3, fg)
		body = bg
		shadow = color["darker_background"]
		if !isHex(shadow) || light(shadow) > light(bg)+0.05 {
			shadow = mix(bg, "#000000", 0.5)
		}
		contrast = shadow
	}

	if v, ok := color["icon_paper"]; ok {
		paper = v
	}
	if v, ok := color["icon_body"]; ok {
		body = v
	}
	if v, ok := color["icon_shadow"]; ok {
		shadow = v
	}
	if color["mode"] != "light" {
		contrast = shadow
	}

	edge := color["muted"]
	if !isHex(edge) || dist(edge, body) <= 0.08 || dist(edge, paper) <= 0.15 || dist(edge, fg) <= 0.05 {
		edge = mix(body, fg, 0.25)
	}
	ink := color["dark_foreground"]
	if !isHex(ink) || dist(ink, paper) <= 0.15 {
		ink = mix(paper, body, 0.55)
	}

	mainCol := color["accent"]
	if (sat(mainCol) < 0.2 || dist(mainCol, paper) <= 0.25) && isHex(color["blue"]) {
		mainCol = color["blue"]
	}
	if v, ok := color["icon_main"]; ok {
		mainCol = v
	}

	pick := func(keys []string, lo, hi float64) string {
		for _, k := range keys {
			c := color[k]
			if isHex(c) && sat(c) >= 0.12 && hue(c) >= lo && hue(c) <= hi && gap(c, mainCol) >= 25 {
				return c
			}
		}
		return ""
	}
	vivid := func() string {
		best := ""
		for _, k := range iconHueKeys {
			c := color[k]
			if isHex(c) && sat(c) >= 0.35 && gap(c, mainCol) >= 40 && light(c) >= 0.3 && light(c) <= 0.85 {
				if best == "" || sat(c) > sat(best) {
					best = c
				}
			}
		}
		return best
	}
	drawn := func(h float64) string {
		s := max(sat(mainCol), 0.55)
		l := max(0.5, min(0.65, light(mainCol)))
		return fromHLS(h, l, s)
	}

	mark := pick([]string{"bright_magenta", "magenta"}, 245, 290)
	if mark == "" {
		mark = pick([]string{"yellow", "bright_yellow", "green", "orange"}, 30, 55)
	}
	if mark == "" {
		mark = vivid()
	}
	if mark == "" && bare() && sat(mainCol) >= 0.2 {
		mark = fromHLS(hue(mainCol)+40, light(mainCol), sat(mainCol))
	}
	if mark == "" {
		mark = mix(fg, edge, 0.5)
	}
	if v, ok := color["icon_mark"]; ok {
		mark = v
	}

	red := color["red"]
	if !isHex(red) || (bare() && sat(red) < 0.2) {
		red = drawn(355)
	}
	orange := color["orange"]
	if !isHex(orange) || (bare() && sat(orange) < 0.2) {
		orange = drawn(25)
	}

	roles := map[string]string{
		"icon_main":     mainCol,
		"icon_main_end": mix(mainCol, paper, 0.3),
		"icon_mark":     mark,
		"icon_paper":    paper,
		"icon_body":     body,
		"icon_edge":     edge,
		"icon_ink":      ink,
		"icon_shadow":   shadow,
		"icon_contrast": contrast,
		"icon_red":      red,
		"icon_orange":   orange,
	}

	for k := range roles {
		if v, ok := color[k]; ok {
			roles[k] = v
		}
		if !isHex(roles[k]) {
			return nil
		}
	}
	return roles
}

// deriveIconPaletteOrExternal computes icon roles in-process when
// omarchy-theme-icon-palette resolves to this binary, or invokes an external
// PATH override otherwise.
func deriveIconPaletteOrExternal(colors map[string]string, raw []kv, cio cmdIO) (map[string]string, error) {
	extPath, useSelf := resolveSelfOrExternal("omarchy-theme-icon-palette", os.Getenv("PATH"))
	if useSelf {
		iconInput := make(map[string]string, len(colors)+len(raw))
		for k, v := range colors {
			iconInput[k] = v
		}
		for _, pair := range raw {
			iconInput["raw_"+pair.key] = pair.value
		}
		return deriveIconPalette(iconInput, len(raw) > 0), nil
	}

	var stdinBuf strings.Builder
	for k, v := range colors {
		fmt.Fprintf(&stdinBuf, "%s\t%s\n", k, v)
	}
	for _, pair := range raw {
		fmt.Fprintf(&stdinBuf, "raw_%s\t%s\n", pair.key, pair.value)
	}
	cmd := exec.Command(extPath)
	cmd.Stdin = strings.NewReader(stdinBuf.String())
	cmd.Stderr = cio.stderr
	out, err := cmd.Output()
	if err != nil {
		return nil, commandExitError(err)
	}
	_, roles := parseTabMap(string(out))
	return roles, nil
}

func cmdIconPalette(_ []string, cio cmdIO) error {
	data, err := io.ReadAll(cio.stdin)
	if err != nil {
		return err
	}
	input := map[string]string{}
	hasRaw := false
	for rawLine := range strings.Lines(string(data)) {
		line := strings.TrimRight(rawLine, "\r\n")
		k, v, ok := strings.Cut(line, "\t")
		if !ok {
			continue
		}
		input[k] = v
		if strings.HasPrefix(k, "raw_") {
			hasRaw = true
		}
	}
	roles := deriveIconPalette(input, hasRaw)
	if len(roles) == 0 {
		return nil
	}
	keys := make([]string, 0, len(roles))
	for k := range roles {
		keys = append(keys, k)
	}
	slices.Sort(keys)
	for _, k := range keys {
		fmt.Fprintf(cio.stdout, "%s\t%s\n", k, roles[k])
	}
	return nil
}

// iconSetDirs lists where a set's icons are, a user's laid over the built-in ones.
func iconSetDirs(name string) []string {
	return []string{filepath.Join(omarchyPath(), "icons", name), filepath.Join(homeDir(), ".config/omarchy/icons", name)}
}

// cmdSetIcons draws the current icon set, or the theme's icons, in the
// current theme's colors and links it into the user's hicolor icon directory.
func cmdSetIcons(_ []string, cio cmdIO) error {
	current := currentStateDir()
	themeDir := filepath.Join(current, "theme")
	iconsDir := filepath.Join(current, "icons")
	modelFallbacks := filepath.Join(xdgStateHome(), "omarchy/agent-local/icons")
	linksDir := filepath.Join(xdgDataHome(), "icons/hicolor/scalable/apps")

	lock, err := acquireFlock(filepath.Join(current, ".icons.lock"))
	if err != nil {
		return err
	}
	defer releaseFlock(lock)

	curCmd := exec.Command("omarchy-icons-current", "--id")
	curCmd.Stderr = cio.stderr
	out, err := curCmd.Output()
	if err != nil {
		return commandExitError(err)
	}
	sources := iconSetDirs(strings.TrimSpace(string(out)))

	scratch, err := os.MkdirTemp(current, ".icons.*")
	if err != nil {
		return err
	}
	defer os.RemoveAll(scratch)

	scratchSet := filepath.Join(scratch, "set")
	scratchOut := filepath.Join(scratch, "out")
	if err := os.MkdirAll(scratchSet, 0o755); err != nil {
		return err
	}
	if err := os.MkdirAll(scratchOut, 0o755); err != nil {
		return err
	}

	// The set a theme names, with its own icons over it, is drawn instead of the picked set.
	var themed []string
	if named, err := os.ReadFile(filepath.Join(themeDir, "unpacked/icons")); err == nil {
		name := strings.ReplaceAll(strings.ToLower(strings.TrimSpace(string(named))), " ", "-")
		if dirs := iconSetDirs(name); name == "original" || slices.ContainsFunc(dirs, isDir) {
			themed = dirs
		}
	}
	if own := filepath.Join(themeDir, "icons"); isDir(own) {
		themed = append(themed, own)
	}
	if len(themed) > 0 {
		sources = themed
	}

	selected := map[string]string{}
	for _, dir := range sources {
		entries, err := os.ReadDir(dir)
		if err != nil {
			if errors.Is(err, os.ErrNotExist) {
				continue
			}
			return err
		}
		isGitRepo := fileExists(filepath.Join(dir, ".git")) || packCameFromARepo(dir)
		for _, ent := range entries {
			name := ent.Name()
			if !strings.HasSuffix(name, ".svg") && !strings.HasSuffix(name, ".svg.tpl") {
				continue
			}
			full := filepath.Join(dir, name)
			if !isRegularFile(full) {
				continue
			}
			if isGitRepo && isSymlink(full) {
				continue
			}
			key := strings.TrimSuffix(name, ".tpl")
			selected[key] = full
		}
	}

	for _, src := range selected {
		dstDir := scratchSet
		if strings.HasSuffix(src, ".svg") {
			dstDir = scratchOut
		}
		if err := copyFile(src, filepath.Join(dstDir, filepath.Base(src))); err != nil {
			return err
		}
	}

	if err := runOrSelf("omarchy-theme-set-templates", []string{"--icons", themeDir, scratchOut, scratchSet}, cmdTemplates, cio); err != nil {
		return err
	}

	if err := os.MkdirAll(iconsDir, 0o755); err != nil {
		return err
	}
	if err := os.MkdirAll(linksDir, 0o755); err != nil {
		return err
	}

	rendered, _ := filepath.Glob(filepath.Join(scratchOut, "*.svg"))
	drawn := make(map[string]bool, len(rendered))
	linksChanged := false

	for _, icon := range rendered {
		name := filepath.Base(icon)
		dest := filepath.Join(iconsDir, name)
		if err := os.Rename(icon, dest); err != nil {
			if !errors.Is(err, syscall.EXDEV) {
				return err
			}
			if err := copyFile(icon, dest); err != nil {
				return err
			}
			_ = os.Remove(icon)
		}
		drawn[name] = true

		link := filepath.Join(linksDir, name)
		replace := !fileExists(link)
		if !replace && isSymlink(link) {
			if target, err := os.Readlink(link); err == nil && target == filepath.Join(modelFallbacks, name) {
				replace = true
			}
		}
		if replace {
			if err := atomicSymlink(dest, link); err != nil {
				return err
			}
			linksChanged = true
		}
	}

	existing, _ := filepath.Glob(filepath.Join(iconsDir, "*.svg"))
	for _, icon := range existing {
		name := filepath.Base(icon)
		if drawn[name] {
			continue
		}
		if err := os.Remove(icon); err != nil && !errors.Is(err, os.ErrNotExist) {
			return err
		}
		link := filepath.Join(linksDir, name)
		if isSymlink(link) {
			if target, err := os.Readlink(link); err == nil && target == icon {
				fallback := filepath.Join(modelFallbacks, name)
				if isRegularFile(fallback) {
					if err := atomicSymlink(fallback, link); err != nil {
						return err
					}
				} else if err := os.Remove(link); err != nil && !errors.Is(err, os.ErrNotExist) {
					return err
				}
				linksChanged = true
			}
		}
	}

	drawRev := fmt.Sprintf("%d", time.Now().UnixMicro())
	linksRev := "0"
	revPath := filepath.Join(current, "icons.revision")
	if raw, err := os.ReadFile(revPath); err == nil {
		fields := strings.Fields(string(raw))
		if len(fields) >= 2 {
			if _, err := strconv.ParseUint(fields[1], 10, 64); err == nil {
				linksRev = fields[1]
			}
		}
	}
	if linksChanged {
		linksRev = drawRev
	}
	return atomicWriteFile(revPath, fmt.Appendf(nil, "%s\t%s\n", drawRev, linksRev), 0o644, true)
}
