package main

import (
	"cmp"
	"errors"
	"fmt"
	"io"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
)

var (
	reValidKey   = regexp.MustCompile(`^[A-Za-z0-9_-]+$`)
	reValidValue = regexp.MustCompile(`^[A-Za-z0-9#(),._+/% -]*$`)
	reHex6       = regexp.MustCompile(`^[0-9A-Fa-f]{6}$`)
	reHashHex6   = regexp.MustCompile(`^#[0-9A-Fa-f]{6}$`)
	reHashHex8   = regexp.MustCompile(`^#[0-9A-Fa-f]{8}$`)
	reArgbHex    = regexp.MustCompile(`^0x[0-9A-Fa-f]{8}$`)
	reRgbHex     = regexp.MustCompile(`(?i)^rgba?\(([0-9a-f]{6})(?:[0-9a-f]{2})?\)$`)
	reRgbDec     = regexp.MustCompile(`(?i)^rgba?\(\s*([0-9]+)\s*,\s*([0-9]+)\s*,\s*([0-9]+)\s*(?:,\s*[0-9.]+\s*)?\)$`)
)

type kv struct {
	key   string
	value string
}

// parseColorsFile reads a colors.toml into raw key/value pairs, matching
// omarchy-theme-color's quoting and validation rules without line-length limits.
// A theme that isn't set yet has its colors in theme.toml.
func parseColorsFile(path string, stderr io.Writer) ([]kv, map[string]string, error) {
	colors := map[string]string{}
	info, err := os.Stat(path)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil, colors, nil
		}
		return nil, colors, err
	}
	if !info.Mode().IsRegular() {
		return nil, colors, nil
	}
	var data []byte
	if filepath.Base(path) == "theme.toml" {
		cmd := exec.Command("omarchy-theme-unpack", "--colors", path)
		cmd.Stderr = stderr
		data, _ = cmd.Output()
	} else if data, err = os.ReadFile(path); err != nil {
		return nil, colors, err
	}

	var raw []kv
	for rawLine := range strings.Lines(string(data)) {
		line := strings.TrimRight(rawLine, "\r\n")
		key, value, _ := strings.Cut(line, "=")
		key = stripKeyChars(key)
		if key == "" || strings.HasPrefix(key, "#") {
			continue
		}

		if idx := strings.IndexAny(value, "\"'"); idx >= 0 {
			rest := value[idx+1:]
			if end := strings.IndexAny(rest, "\"'"); end >= 0 {
				value = rest[:end]
			} else {
				value = rest
			}
		} else {
			value = strings.TrimSpace(value)
		}

		if !reValidKey.MatchString(key) {
			if stderr != nil {
				fmt.Fprintln(stderr, "omarchy-theme-color: skipping key with unsupported characters")
			}
			continue
		}
		if !reValidValue.MatchString(value) {
			if stderr != nil {
				fmt.Fprintf(stderr, "omarchy-theme-color: skipping %s: unsupported characters in value\n", key)
			}
			continue
		}

		colors[key] = value
		raw = append(raw, kv{key, value})
	}
	return raw, colors, nil
}

func stripKeyChars(s string) string {
	var b strings.Builder
	b.Grow(len(s))
	for i := 0; i < len(s); i++ {
		if c := s[i]; c != '"' && c != '\'' && c != ' ' {
			b.WriteByte(c)
		}
	}
	return b.String()
}

// mixColorInt mixes two hex colors with exact integer rounding, matching
// omarchy-theme-color's mix_color for derived shades.
func mixColorInt(startHex, endHex, amountStr string) string {
	start := strings.TrimPrefix(startHex, "#")
	end := strings.TrimPrefix(endHex, "#")
	if !reHex6.MatchString(start) {
		start = "000000"
	}
	if !reHex6.MatchString(end) {
		end = "000000"
	}

	isPct := strings.HasSuffix(amountStr, "%")
	amount := strings.TrimSuffix(amountStr, "%")
	var scaled int
	switch {
	case isPct:
		if intPart, fracPart, ok := strings.Cut(amount, "."); ok {
			fracPart += "00"
			scaled = atoi0(intPart)*100 + atoi0(fracPart[:2])
		} else {
			scaled = atoi0(amount) * 100
		}
	case strings.Contains(amount, "."):
		intPart, fracPart, _ := strings.Cut(amount, ".")
		fracPart += "0000"
		scaled = atoi0(intPart)*10000 + atoi0(fracPart[:4])
		if scaled > 10000 {
			scaled /= 100
		}
	default:
		scaled = atoi0(amount) * 100
		if scaled == 100 {
			scaled = 10000
		}
	}
	scaled = max(0, min(10000, scaled))

	sr, sg, sb := parseHexRGB(start)
	er, eg, eb := parseHexRGB(end)
	r := (sr*(10000-scaled) + er*scaled + 5000) / 10000
	g := (sg*(10000-scaled) + eg*scaled + 5000) / 10000
	b := (sb*(10000-scaled) + eb*scaled + 5000) / 10000
	return fmt.Sprintf("#%02x%02x%02x", r, g, b)
}

// mixColorFloat mixes two hex colors with float64 rounding, matching awk's
// mix_color in omarchy-theme-set-templates.
func mixColorFloat(startHex, endHex, amountStr string) string {
	start := strings.TrimPrefix(startHex, "#")
	end := strings.TrimPrefix(endHex, "#")
	var amount float64
	if strings.HasSuffix(amountStr, "%") {
		amount, _ = strconv.ParseFloat(strings.TrimSuffix(amountStr, "%"), 64)
		amount /= 100
	} else {
		amount, _ = strconv.ParseFloat(amountStr, 64)
		if amount > 1 {
			amount /= 100
		}
	}
	amount = max(0.0, min(1.0, amount))

	sr, sg, sb := parseHexRGB(start)
	er, eg, eb := parseHexRGB(end)
	r := int(float64(sr)*(1-amount) + float64(er)*amount + 0.5)
	g := int(float64(sg)*(1-amount) + float64(eg)*amount + 0.5)
	b := int(float64(sb)*(1-amount) + float64(eb)*amount + 0.5)
	return fmt.Sprintf("#%02x%02x%02x", r, g, b)
}

func atoi0(s string) int {
	if s == "" {
		return 0
	}
	n, _ := strconv.Atoi(s)
	return n
}

func parseHexRGB(hex6 string) (int, int, int) {
	hex6 = strings.TrimPrefix(hex6, "#")
	if len(hex6) < 6 {
		return 0, 0, 0
	}
	r := hexByte(hex6[0], hex6[1])
	g := hexByte(hex6[2], hex6[3])
	b := hexByte(hex6[4], hex6[5])
	return r, g, b
}

func hexNibble(c byte) int {
	switch {
	case c >= '0' && c <= '9':
		return int(c - '0')
	case c >= 'a' && c <= 'f':
		return int(c-'a') + 10
	case c >= 'A' && c <= 'F':
		return int(c-'A') + 10
	default:
		return 0
	}
}

func hexByte(hi, lo byte) int {
	return hexNibble(hi)*16 + hexNibble(lo)
}

func hexToRGBString(hex string) string {
	r, g, b := parseHexRGB(hex)
	return fmt.Sprintf("%d,%d,%d", r, g, b)
}

// normalizeColor turns #rrggbb, #rrggbbaa, 0xAARRGGBB, rgb(), rgba() into #rrggbb.
// Anything unrecognized is returned as-is.
func normalizeColor(c string) string {
	switch {
	case reHashHex6.MatchString(c):
		return c
	case reHashHex8.MatchString(c):
		return c[:7]
	case reArgbHex.MatchString(c):
		return "#" + c[4:10]
	}
	if m := reRgbHex.FindStringSubmatch(c); m != nil {
		return "#" + m[1]
	}
	if m := reRgbDec.FindStringSubmatch(c); m != nil {
		r := min(atoi0(m[1]), 255)
		g := min(atoi0(m[2]), 255)
		b := min(atoi0(m[3]), 255)
		return fmt.Sprintf("#%02x%02x%02x", r, g, b)
	}
	return c
}

var legacyPaletteAliases = [][2]string{
	{"background", "bg"},
	{"dark_background", "dark_bg"},
	{"darker_background", "darker_bg"},
	{"lighter_background", "lighter_bg"},
	{"foreground", "fg"},
	{"dark_foreground", "dark_fg"},
	{"light_foreground", "light_fg"},
	{"bright_foreground", "bright_fg"},
}

var legacyAnsiToSemantic = [][2]string{
	{"red", "color1"},
	{"green", "color2"},
	{"yellow", "color3"},
	{"blue", "color4"},
	{"magenta", "color5"},
	{"cyan", "color6"},
	{"bright_red", "color9"},
	{"bright_green", "color10"},
	{"bright_yellow", "color11"},
	{"bright_blue", "color12"},
	{"bright_magenta", "color13"},
	{"bright_cyan", "color14"},
}

var semanticToAnsi = [][2]string{
	{"color0", "background"},
	{"color1", "red"},
	{"color2", "green"},
	{"color3", "yellow"},
	{"color4", "blue"},
	{"color5", "magenta"},
	{"color6", "cyan"},
	{"color7", "foreground"},
	{"color8", "muted"},
	{"color9", "bright_red"},
	{"color10", "bright_green"},
	{"color11", "bright_yellow"},
	{"color12", "bright_blue"},
	{"color13", "bright_magenta"},
	{"color14", "bright_cyan"},
	{"color15", "bright_foreground"},
}

// contrastRatio is the WCAG contrast of two #rrggbb colors, from 1 to 21.
func contrastRatio(a, b string) float64 {
	luminance := func(hex string) float64 {
		linear := func(channel int) float64 {
			v := float64(channel) / 255
			if v <= 0.04045 {
				return v / 12.92
			}
			return math.Pow((v+0.055)/1.055, 2.4)
		}
		r, g, b := parseHexRGB(hex)
		return 0.2126*linear(r) + 0.7152*linear(g) + 0.0722*linear(b)
	}
	la, lb := luminance(a), luminance(b)
	return (max(la, lb) + 0.05) / (min(la, lb) + 0.05)
}

// readableOn returns text while it can be told from fill, else the choice that
// stands out most. A theme that sets only one of the two leaves the other to a
// default that can land right next to it, as older Aether exports do.
func readableOn(fill, text string, choices ...string) string {
	if !reHashHex6.MatchString(fill) || !reHashHex6.MatchString(text) {
		return text
	}
	best := contrastRatio(fill, text)
	if best >= 2 {
		return text
	}
	for _, choice := range choices {
		if !reHashHex6.MatchString(choice) {
			continue
		}
		if ratio := contrastRatio(fill, choice); ratio > best {
			best, text = ratio, choice
		}
	}
	return text
}

// resolveColors applies the full alias/fallback/shade/mode cascade in place.
func resolveColors(c map[string]string, colorsDir string) {
	alias := func(key, fallback string) {
		if c[key] == "" {
			c[key] = c[fallback]
		}
	}

	for _, pair := range legacyPaletteAliases {
		alias(pair[0], pair[1])
	}

	ownSelectionPair := c["selection_background"] != "" && c["selection_foreground"] != ""

	alias("background", "color0")
	alias("foreground", "color7")
	if c["background"] != "" {
		c["color0"] = c["background"]
	}
	if c["foreground"] != "" {
		c["color7"] = c["foreground"]
	}

	for _, pair := range legacyAnsiToSemantic {
		alias(pair[0], pair[1])
	}
	alias("magenta", "purple")
	alias("bright_magenta", "bright_purple")

	if c["light_foreground"] == "" {
		c["light_foreground"] = cmp.Or(c["color7"], c["foreground"])
	}
	if c["bright_foreground"] == "" {
		c["bright_foreground"] = cmp.Or(c["color15"], c["foreground"])
	}
	c["cursor"] = c["bright_foreground"]
	if c["lighter_background"] == "" {
		c["lighter_background"] = cmp.Or(c["color0"], c["background"])
	}
	if c["dark_foreground"] == "" {
		c["dark_foreground"] = cmp.Or(c["color8"], c["foreground"])
	}
	if c["muted"] == "" {
		c["muted"] = cmp.Or(c["color8"], c["dark_foreground"])
	}
	if c["selection"] == "" {
		c["selection"] = cmp.Or(c["selection_background"], c["color8"], c["color0"], c["background"])
	}
	if c["selection_background"] == "" {
		c["selection_background"] = c["selection"]
	}
	if c["selection_foreground"] == "" {
		c["selection_foreground"] = c["bright_foreground"]
	}
	if !ownSelectionPair {
		c["selection_foreground"] = readableOn(c["selection_background"], c["selection_foreground"], c["bright_foreground"], c["foreground"], c["background"])
	}
	if c["orange"] == "" {
		c["orange"] = c["yellow"]
	}
	if c["brown"] == "" {
		c["brown"] = mixColorInt(c["orange"], "#000000", "50%")
	}

	if c["dark_background"] == "" {
		c["dark_background"] = mixColorInt(c["background"], "#000000", "25%")
	}
	if c["darker_background"] == "" {
		c["darker_background"] = mixColorInt(c["background"], "#000000", "50%")
	}
	if c["bright_red"] == "" {
		c["bright_red"] = mixColorInt(c["red"], "#ffffff", "20%")
	}
	if c["bright_yellow"] == "" {
		c["bright_yellow"] = mixColorInt(c["yellow"], "#ffffff", "20%")
	}
	if c["bright_green"] == "" {
		c["bright_green"] = mixColorInt(c["green"], "#ffffff", "20%")
	}
	if c["bright_cyan"] == "" {
		c["bright_cyan"] = mixColorInt(c["cyan"], "#ffffff", "20%")
	}
	if c["bright_blue"] == "" {
		c["bright_blue"] = mixColorInt(c["blue"], "#ffffff", "20%")
	}
	if c["bright_magenta"] == "" {
		c["bright_magenta"] = mixColorInt(c["magenta"], "#ffffff", "20%")
	}
	alias("purple", "magenta")
	alias("bright_purple", "bright_magenta")

	for _, pair := range semanticToAnsi {
		alias(pair[0], pair[1])
	}
	alias("accent", "color4")

	for _, pair := range legacyPaletteAliases {
		if c[pair[0]] != "" {
			c[pair[1]] = c[pair[0]]
		}
	}

	alias("mode", "theme_type")
	if c["mode"] == "" {
		if isRegularFile(filepath.Join(colorsDir, "light.mode")) {
			c["mode"] = "light"
		} else if reHashHex6.MatchString(c["background"]) {
			r, g, b := parseHexRGB(c["background"])
			if r+g+b > 382 {
				c["mode"] = "light"
			} else {
				c["mode"] = "dark"
			}
		} else {
			c["mode"] = "dark"
		}
	}
	c["theme_type"] = c["mode"]
}

func loadResolvedColors(path string, stderr io.Writer) ([]kv, map[string]string, error) {
	raw, colors, err := parseColorsFile(path, stderr)
	if err != nil {
		return nil, colors, err
	}
	resolveColors(colors, filepath.Dir(path))
	return raw, colors, nil
}

// parseTabMap parses tab-delimited key/value lines without line-length limits.
func parseTabMap(s string) ([]kv, map[string]string) {
	out := map[string]string{}
	var pairs []kv
	for rawLine := range strings.Lines(s) {
		line := strings.TrimRight(rawLine, "\r\n")
		k, v, ok := strings.Cut(line, "\t")
		if !ok {
			continue
		}
		out[k] = v
		pairs = append(pairs, kv{k, v})
	}
	return pairs, out
}

// resolveColorsOrExternal returns the resolved palette for colorsFile, running
// in-process when omarchy-theme-color resolves to this binary and honoring PATH
// overrides otherwise.
func resolveColorsOrExternal(colorsFile string, passFileFlag bool, cio cmdIO) ([]kv, map[string]string, error) {
	extPath, useSelf := resolveSelfOrExternal("omarchy-theme-color", os.Getenv("PATH"))
	if useSelf {
		return loadResolvedColors(colorsFile, cio.stderr)
	}
	var args []string
	if passFileFlag {
		args = []string{"--file", colorsFile, "--all"}
	} else {
		args = []string{"--all"}
	}
	cmd := exec.Command(extPath, args...)
	cmd.Stderr = cio.stderr
	out, err := cmd.Output()
	if err != nil {
		return nil, map[string]string{}, commandExitError(err)
	}
	_, colors := parseTabMap(string(out))
	return nil, colors, nil
}

// rawColorsOrExternal returns raw key/value pairs from omarchy-theme-color --raw,
// honoring PATH overrides when present.
func rawColorsOrExternal(colorsFile string, cio cmdIO) ([]kv, error) {
	extPath, useSelf := resolveSelfOrExternal("omarchy-theme-color", os.Getenv("PATH"))
	if useSelf {
		raw, _, err := parseColorsFile(colorsFile, cio.stderr)
		return raw, err
	}
	cmd := exec.Command(extPath, "--file", colorsFile, "--raw")
	cmd.Stderr = cio.stderr
	out, err := cmd.Output()
	if err != nil {
		return nil, commandExitError(err)
	}
	raw, _ := parseTabMap(string(out))
	return raw, nil
}

// colorValueOrExternal returns a single resolved color key, honoring PATH
// overrides for omarchy-theme-color when present.
func colorValueOrExternal(colorsFile string, passFileFlag bool, key string, cio cmdIO) (string, error) {
	extPath, useSelf := resolveSelfOrExternal("omarchy-theme-color", os.Getenv("PATH"))
	if useSelf {
		_, colors, err := loadResolvedColors(colorsFile, cio.stderr)
		if err != nil {
			return "", err
		}
		return colors[key], nil
	}
	var args []string
	if passFileFlag {
		args = []string{"--file", colorsFile, key}
	} else {
		args = []string{key}
	}
	cmd := exec.Command(extPath, args...)
	cmd.Stderr = cio.stderr
	out, err := cmd.Output()
	if err != nil {
		return "", commandExitError(err)
	}
	return strings.TrimSpace(string(out)), nil
}

func cmdColor(args []string, cio cmdIO) error {
	colorsFile := filepath.Join(currentThemeDir(), "colors.toml")
	output := ""
	queryKey := ""
	queryFallback := ""
	usage := "Usage: omarchy-theme-color [--file <colors.toml>] (--all | --raw | <key> [fallback])"

	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "--file":
			if i+1 >= len(args) {
				return usageError(usage)
			}
			colorsFile = args[i+1]
			i++
		case "--all":
			output = "all"
		case "--raw":
			output = "raw"
		case "-h", "--help":
			fmt.Fprintln(cio.stdout, usage)
			return nil
		default:
			if queryKey == "" {
				queryKey = args[i]
			} else if queryFallback == "" {
				queryFallback = args[i]
			} else {
				return usageError(usage)
			}
		}
	}

	if (output == "" && queryKey == "") || (output != "" && queryKey != "") {
		return usageError(usage)
	}

	raw, colors, err := parseColorsFile(colorsFile, cio.stderr)
	if err != nil {
		return err
	}
	if output == "raw" {
		for _, pair := range raw {
			fmt.Fprintf(cio.stdout, "%s\t%s\n", pair.key, pair.value)
		}
		return nil
	}

	resolveColors(colors, filepath.Dir(colorsFile))

	if output == "all" {
		keys := make([]string, 0, len(colors))
		for k := range colors {
			keys = append(keys, k)
		}
		slices.Sort(keys)
		for _, k := range keys {
			fmt.Fprintf(cio.stdout, "%s\t%s\n", k, colors[k])
		}
		return nil
	}

	val := colors[queryKey]
	if val == "" && queryFallback != "" {
		val = cmp.Or(colors[queryFallback], queryFallback)
	}
	if val == "" {
		return exitError(1)
	}
	fmt.Fprintln(cio.stdout, val)
	return nil
}

// formatOSC formats OSC terminal color escape sequences from an already-resolved palette.
func formatOSC(colors map[string]string) string {
	var b strings.Builder
	emit := func(code int, key string) {
		if v := colors[key]; v != "" {
			fmt.Fprintf(&b, "\x1b]%d;%s\x07", code, v)
		}
	}
	emit(10, "foreground")
	emit(11, "background")
	emit(12, "cursor")
	emit(17, "selection_background")
	emit(19, "selection_foreground")
	for i := range 16 {
		if v := colors[fmt.Sprintf("color%d", i)]; v != "" {
			fmt.Fprintf(&b, "\x1b]4;%d;%s\x07", i, v)
		}
	}
	return b.String()
}

// oscOrExternal returns OSC sequences for colorsPath, honoring PATH overrides
// for omarchy-theme-osc and otherwise formatting directly from the already-resolved
// palette so callers never re-read colors.toml across theme generations.
func oscOrExternal(colorsPath string, resolved map[string]string, cio cmdIO) (string, error) {
	extPath, useSelf := resolveSelfOrExternal("omarchy-theme-osc", os.Getenv("PATH"))
	if useSelf {
		if !isRegularFile(colorsPath) {
			return "", nil
		}
		return formatOSC(resolved), nil
	}
	cmd := exec.Command(extPath, colorsPath)
	cmd.Stderr = cio.stderr
	out, err := cmd.Output()
	if err != nil {
		return "", commandExitError(err)
	}
	return string(out), nil
}

func cmdOSC(args []string, cio cmdIO) error {
	theme := filepath.Join(currentThemeDir(), "colors.toml")
	if len(args) > 0 && args[0] != "" {
		theme = args[0]
	}
	if !isRegularFile(theme) {
		return nil
	}
	_, colors, err := resolveColorsOrExternal(theme, true, cio)
	if err != nil {
		return err
	}
	_, err = io.WriteString(cio.stdout, formatOSC(colors))
	return err
}

// --- HLS math shared by icon palette and logo shading ---

// rgbToHLS matches Python's colorsys.rgb_to_hls (H in [0, 1), L in [0, 1], S in [0, 1]).
func rgbToHLS(r, g, b float64) (h, l, s float64) {
	maxc := max(r, g, b)
	minc := min(r, g, b)
	l = (minc + maxc) / 2.0
	if minc == maxc {
		return 0, l, 0
	}
	d := maxc - minc
	if l <= 0.5 {
		s = d / (maxc + minc)
	} else {
		s = d / (2.0 - maxc - minc)
	}
	switch {
	case r == maxc:
		h = (g - b) / d
	case g == maxc:
		h = 2.0 + (b-r)/d
	default:
		h = 4.0 + (r-g)/d
	}
	h /= 6.0
	if h < 0 {
		h += 1.0
	}
	return h, l, s
}

func hueToRGB(m1, m2, hue float64) float64 {
	hue = math.Mod(hue, 1.0)
	if hue < 0 {
		hue += 1.0
	}
	switch {
	case hue < 1.0/6.0:
		return m1 + (m2-m1)*hue*6.0
	case hue < 0.5:
		return m2
	case hue < 2.0/3.0:
		return m1 + (m2-m1)*(2.0/3.0-hue)*6.0
	default:
		return m1
	}
}

// hlsToRGB matches Python's colorsys.hls_to_rgb.
func hlsToRGB(h, l, s float64) (r, g, b float64) {
	if s == 0 {
		return l, l, l
	}
	var m2 float64
	if l <= 0.5 {
		m2 = l * (1.0 + s)
	} else {
		m2 = l + s - l*s
	}
	m1 := 2.0*l - m2
	return hueToRGB(m1, m2, h+1.0/3.0), hueToRGB(m1, m2, h), hueToRGB(m1, m2, h-1.0/3.0)
}

var logoBandForRow = [15]int{0, 0, 0, 0, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 4}

// logoRowColors returns the 15 #rrggbb colors for the Omarchy logo rows,
// matching omarchy-theme-logo-colors and Logo.qml.
func logoRowColors(accentHex string) ([]string, error) {
	hex6 := strings.ToLower(strings.TrimPrefix(accentHex, "#"))
	if !reHex6.MatchString(hex6) {
		return nil, fmt.Errorf("Usage: omarchy-theme-logo-colors <accent as six hex digits>")
	}
	r, g, b := parseHexRGB(hex6)
	h, l, s := rgbToHLS(float64(r)/255.0, float64(g)/255.0, float64(b)/255.0)
	mid := max(0.45, min(0.72, l))
	lightnesses := [5]float64{
		min(0.92, mid+(1.0-mid)*0.62),
		min(0.84, mid+(1.0-mid)*0.30),
		mid,
		max(0.28, mid*0.66),
		max(0.18, mid*0.38),
	}
	saturations := [5]float64{s, s, s, s * 0.65, s * 0.50}

	var bands [5]string
	for i := range 5 {
		rr, gg, bb := hlsToRGB(h, lightnesses[i], saturations[i])
		bands[i] = fmt.Sprintf("#%02x%02x%02x",
			int(math.RoundToEven(rr*255)),
			int(math.RoundToEven(gg*255)),
			int(math.RoundToEven(bb*255)),
		)
	}
	rows := make([]string, 15)
	for i, band := range logoBandForRow {
		rows[i] = bands[band]
	}
	return rows, nil
}

// logoRowColorsOrExternal honors PATH overrides for omarchy-theme-logo-colors
// and runs in-process when PATH resolves to this binary.
func logoRowColorsOrExternal(accentHex, pathEnv string, env []string, cio cmdIO) ([]string, error) {
	extPath, useSelf := resolveSelfOrExternal("omarchy-theme-logo-colors", pathEnv)
	if useSelf {
		return logoRowColors(accentHex)
	}
	cmd := exec.Command(extPath, accentHex)
	if env != nil {
		cmd.Env = env
	}
	cmd.Stderr = cio.stderr
	out, err := cmd.Output()
	if err != nil {
		return nil, commandExitError(err)
	}
	rows := strings.Fields(string(out))
	if len(rows) < 15 {
		return nil, fmt.Errorf("omarchy-theme-logo-colors returned %d rows, expected 15", len(rows))
	}
	return rows, nil
}

func cmdLogoColors(args []string, cio cmdIO) error {
	if len(args) != 1 {
		return usageError("Usage: omarchy-theme-logo-colors <accent as six hex digits>")
	}
	rows, err := logoRowColors(args[0])
	if err != nil {
		return usageError(err.Error())
	}
	fmt.Fprintln(cio.stdout, strings.Join(rows, "\n"))
	return nil
}

// --- omarchy-theme-colors-from-alacritty ---

var (
	reAlacrittySection = regexp.MustCompile(`^\[([^]]*)\][ \t]*(?:#.*)?$`)
	reAlacrittyQuoted  = regexp.MustCompile(`^["'](0[xX]|#)?([0-9a-fA-F]{6})(?:["'](?:[ \t]*#.*)?)?$`)
	reAlacrittyBare    = regexp.MustCompile(`^(?:0[xX])?([0-9a-fA-F]{6})(?:[ \t]*#.*)?$`)
)

// errIncompletePalette is an alacritty.toml without all eight normal colors. The
// theme still applies, only without a colors.toml.
var errIncompletePalette = errors.New("Cannot extract all normal colors")

func colorsFromAlacritty(themeDir string) error {
	colorsOut := filepath.Join(themeDir, "colors.toml")
	alacrittyFile := filepath.Join(themeDir, "alacritty.toml")
	if isRegularFile(colorsOut) || !isRegularFile(alacrittyFile) {
		return nil
	}

	data, err := os.ReadFile(alacrittyFile)
	if err != nil {
		return err
	}

	direct := map[string]string{}
	dotted := map[string]string{}
	section := ""

	for rawLine := range strings.Lines(string(data)) {
		line := strings.TrimRight(rawLine, "\r\n")
		trimmed := strings.TrimLeft(line, " \t")
		if strings.HasPrefix(trimmed, "[") {
			if m := reAlacrittySection.FindStringSubmatch(trimmed); m != nil {
				section = m[1]
			} else {
				section = ""
			}
			continue
		}
		if section == "" {
			continue
		}
		key, val, ok := strings.Cut(line, "=")
		if !ok {
			continue
		}
		key = strings.Trim(key, " \t")
		if key == "" || strings.HasPrefix(key, "#") {
			continue
		}
		val = strings.Trim(val, " \t")
		var hex string
		if m := reAlacrittyQuoted.FindStringSubmatch(val); m != nil {
			hex = strings.ToLower(m[2])
		} else if m := reAlacrittyBare.FindStringSubmatch(val); m != nil {
			hex = strings.ToLower(m[1])
		} else {
			continue
		}
		path := section + "." + key
		if section == "colors" && strings.Contains(key, ".") {
			if _, exists := dotted[path]; !exists {
				dotted[path] = "#" + hex
			}
		} else {
			if _, exists := direct[path]; !exists {
				direct[path] = "#" + hex
			}
		}
	}

	parsed := map[string]string{}
	for k, v := range dotted {
		parsed[k] = v
	}
	for k, v := range direct {
		parsed[k] = v
	}

	names := [8]string{"black", "red", "green", "yellow", "blue", "magenta", "cyan", "white"}
	var ansi [16]string
	for i, name := range names {
		ansi[i] = parsed["colors.normal."+name]
		if ansi[i] == "" {
			return fmt.Errorf("%w from %s", errIncompletePalette, alacrittyFile)
		}
	}
	for i, name := range names {
		ansi[i+8] = cmp.Or(parsed["colors.bright."+name], ansi[i])
	}

	bg := cmp.Or(parsed["colors.primary.background"], ansi[0])
	fg := cmp.Or(parsed["colors.primary.foreground"], ansi[7])
	ansi[0] = bg
	ansi[7] = fg
	sel := cmp.Or(parsed["colors.selection.background"], fg)
	accent := ansi[4]

	if err := os.MkdirAll(themeDir, 0o755); err != nil {
		return err
	}
	var out strings.Builder
	fmt.Fprintf(&out, "accent = %q\nselection = %q\n\nbackground = %q\nforeground = %q\n\n", accent, sel, bg, fg)
	for i, c := range ansi {
		fmt.Fprintf(&out, "color%d = %q\n", i, c)
	}
	return atomicWriteFile(colorsOut, []byte(out.String()), 0o644, true)
}

func cmdColorsFromAlacritty(args []string, cio cmdIO) error {
	if len(args) == 0 || args[0] == "" {
		return usageError("Usage: omarchy-theme-colors-from-alacritty <theme-dir>")
	}
	err := colorsFromAlacritty(args[0])
	if errors.Is(err, errIncompletePalette) {
		fmt.Fprintf(cio.stderr, "Warning: %v, skipping generation\n", err)
		return nil
	}
	return err
}
