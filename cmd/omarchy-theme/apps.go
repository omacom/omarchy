package main

import (
	"bytes"
	"cmp"
	"compress/zlib"
	"context"
	"encoding/binary"
	"errors"
	"fmt"
	"hash/crc32"
	"io"
	"math"
	"math/rand/v2"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"time"
)

const trustedRootPath = "/usr/local/sbin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin"

func execInPath(pathEnv string, env []string, name string, args ...string) *exec.Cmd {
	found, err := lookPathIn(name, pathEnv)
	if err != nil {
		cmd := &exec.Cmd{Path: name, Args: append([]string{name}, args...), Err: err}
		if env != nil {
			cmd.Env = env
		}
		return cmd
	}
	cmd := exec.Command(found, args...)
	if env != nil {
		cmd.Env = env
	}
	return cmd
}

// --- omarchy-theme-set-browser ---

const browserDefaultColor = "#1c2027"

var browserDefaultPolicyDirs = []string{
	"/etc/chromium/policies/managed",
	"/etc/opt/chrome/policies/managed",
	"/etc/opt/edge/policies/managed",
	"/etc/brave/policies/managed",
}

var reBrowserRGB = regexp.MustCompile(`^\s*([0-9]{1,3})\s*,\s*([0-9]{1,3})\s*,\s*([0-9]{1,3})\s*$`)

func parseBrowserThemeHex(raw string) string {
	m := reBrowserRGB.FindStringSubmatch(raw)
	if m == nil {
		return browserDefaultColor
	}
	r, g, b := atoi0(m[1]), atoi0(m[2]), atoi0(m[3])
	if r > 255 || g > 255 || b > 255 {
		return browserDefaultColor
	}
	return fmt.Sprintf("#%02x%02x%02x", r, g, b)
}

func browserFileIsCanonical(path, expectedJSON string) bool {
	if isSymlink(path) || !isRegularFile(path) {
		return false
	}
	data, err := os.ReadFile(path)
	if err != nil || strings.TrimRight(string(data), "\r\n") != expectedJSON {
		return false
	}
	// Call stat(1) so non-root tests can stub ownership checks.
	out, err := exec.Command("stat", "-c", "%U:%G %a", path).Output()
	return err == nil && strings.TrimSpace(string(out)) == "root:root 644"
}

func cmdPresent(name string) bool {
	if _, err := exec.LookPath("omarchy-cmd-present"); err == nil {
		return exec.Command("omarchy-cmd-present", name).Run() == nil
	}
	_, err := exec.LookPath(name)
	return err == nil
}

func cmdSetBrowser(_ []string, cio cmdIO) error {
	themeHex := browserDefaultColor
	if data, err := os.ReadFile(filepath.Join(currentThemeDir(), "chromium.theme")); err == nil {
		themeHex = parseBrowserThemeHex(string(data))
	}

	policyDirs := browserDefaultPolicyDirs
	if envDirs := os.Getenv("OMARCHY_BROWSER_POLICY_DIRS"); envDirs != "" {
		policyDirs = strings.Split(envDirs, "\n")
	}

	expectedJSON := fmt.Sprintf(`{"BrowserThemeColor": "%s", "BrowserColorScheme": "device"}`, themeHex)
	sawAny := false
	allUnchanged := true
	for _, dir := range policyDirs {
		if dir == "" || isSymlink(dir) || !isDir(dir) {
			continue
		}
		sawAny = true
		if !browserFileIsCanonical(filepath.Join(dir, "color.json"), expectedJSON) {
			allUnchanged = false
			break
		}
	}
	if sawAny && allUnchanged {
		return nil
	}

	// Start privileged policy writer while scanning running browsers in parallel.
	policyCmd := exec.Command("omarchy-theme-set-browser-policy", strings.TrimPrefix(themeHex, "#"))
	policyCmd.Stdin = cio.stdin
	policyCmd.Stdout = cio.stdout
	policyCmd.Stderr = cio.stderr
	policyStartErr := policyCmd.Start()
	if policyStartErr != nil && cio.stderr != nil {
		fmt.Fprintln(cio.stderr, policyStartErr)
	}

	runningNames := map[string]bool{}
	var runningArgs strings.Builder
	if out, err := exec.Command("ps", "-eo", "comm=,args=").Output(); err == nil {
		for rawLine := range strings.Lines(string(out)) {
			line := strings.TrimSpace(rawLine)
			if line == "" {
				continue
			}
			comm, args, _ := strings.Cut(line, " ")
			runningNames[comm] = true
			runningArgs.WriteString(strings.TrimSpace(args))
			runningArgs.WriteByte('\n')
		}
	}

	chrome := "google-chrome-stable"
	if !cmdPresent(chrome) {
		chrome = "google-chrome"
	}

	var toRefresh []string
	for _, pair := range [][2]string{
		{"chromium", "chromium"},
		{"chrome", chrome},
		{"msedge", "microsoft-edge-stable"},
		{"brave", "brave"},
	} {
		if runningNames[pair[0]] && cmdPresent(pair[1]) {
			toRefresh = append(toRefresh, pair[1])
		}
	}
	if strings.Contains(runningArgs.String(), "/opt/brave-origin-bin/") && cmdPresent("brave-origin") {
		toRefresh = append(toRefresh, "brave-origin")
	}

	failed := policyStartErr != nil
	if policyStartErr == nil {
		if err := policyCmd.Wait(); err != nil {
			failed = true
		}
	}

	var wg sync.WaitGroup
	for _, bin := range toRefresh {
		wg.Go(func() {
			_ = exec.Command(bin, "--refresh-platform-policy", "--no-startup-window").Run()
		})
	}
	wg.Wait()

	if failed {
		return exitError(1)
	}
	return nil
}

// --- omarchy-theme-set-tmux ---

func tmuxQuote(arg string) string {
	return "'" + strings.ReplaceAll(arg, "'", `'"'"'`) + "'"
}

func tmuxLine(args ...string) string {
	parts := make([]string, len(args))
	for i, a := range args {
		parts[i] = tmuxQuote(a)
	}
	return strings.Join(parts, " ")
}

func cmdSetTmux(_ []string, cio cmdIO) error {
	sessOut, err := exec.Command("tmux", "list-sessions", "-F", "#{session_id}").Output()
	if err != nil {
		return nil
	}
	var sessions []string
	for line := range strings.Lines(string(sessOut)) {
		if s := strings.TrimSpace(line); s != "" {
			sessions = append(sessions, s)
		}
	}
	if len(sessions) == 0 {
		return nil
	}

	colorsToml := filepath.Join(currentThemeDir(), "colors.toml")
	_, colors, _ := resolveColorsOrExternal(colorsToml, true, cmdIO{stderr: nil})

	var paneTTYs []string
	if out, err := exec.Command("tmux", "list-panes", "-a", "-F", "#{pane_tty}").Output(); err == nil {
		seen := map[string]bool{}
		for line := range strings.Lines(string(out)) {
			tty := strings.TrimSpace(line)
			if strings.HasPrefix(tty, "/dev/pts/") && !seen[tty] {
				seen[tty] = true
				paneTTYs = append(paneTTYs, tty)
			}
		}
		slices.Sort(paneTTYs)
	}

	var cmds []string
	queueEnv := func(key, value string) {
		cmds = append(cmds, tmuxLine("set-environment", "-g", key, value))
		for _, s := range sessions {
			cmds = append(cmds, tmuxLine("set-environment", "-t", s, key, value))
		}
	}

	colorfgbg := "15;0"
	if colors["mode"] == "light" {
		colorfgbg = "0;15"
	}
	queueEnv("COLORFGBG", colorfgbg)

	if isRegularFile(colorsToml) && colors["foreground"] != "" && colors["background"] != "" {
		style := fmt.Sprintf("fg=%s,bg=%s", colors["foreground"], colors["background"])
		cmds = append(cmds, tmuxLine("set-option", "-g", "window-style", style))
		cmds = append(cmds, tmuxLine("set-option", "-g", "window-active-style", style))
		if colors["cursor"] != "" {
			cmds = append(cmds, tmuxLine("set-option", "-g", "cursor-colour", colors["cursor"]))
		}
	}

	if isRegularFile(colorsToml) && len(paneTTYs) > 0 {
		if osc, err := oscOrExternal(colorsToml, colors, cio); err == nil && osc != "" {
			oscBytes := []byte(osc)
			for _, tty := range paneTTYs {
				_ = os.WriteFile(tty, oscBytes, 0)
			}
		}
	}

	if len(paneTTYs) > 0 {
		if out, err := exec.Command("ps", "-eo", "tty=,tpgid=").Output(); err == nil {
			ttyTPGID := map[string]int{}
			for line := range strings.Lines(string(out)) {
				fields := strings.Fields(line)
				if len(fields) < 2 {
					continue
				}
				tty, pgrpStr := fields[0], fields[1]
				if _, exists := ttyTPGID[tty]; exists {
					continue
				}
				if pgrp, err := strconv.Atoi(pgrpStr); err == nil && pgrp > 0 {
					ttyTPGID[tty] = pgrp
				}
			}
			for _, tty := range paneTTYs {
				if pgrp := ttyTPGID[strings.TrimPrefix(tty, "/dev/")]; pgrp > 0 {
					_ = syscall.Kill(-pgrp, syscall.SIGWINCH)
				}
			}
		}
	}

	if out, err := exec.Command("tmux", "list-clients", "-F", "#{client_name}").Output(); err == nil {
		for line := range strings.Lines(string(out)) {
			if client := strings.TrimSpace(line); client != "" {
				cmds = append(cmds, tmuxLine("refresh-client", "-t", client))
			}
		}
	}

	if len(cmds) > 0 {
		cmd := exec.Command("tmux", "source-file", "-")
		cmd.Stdin = strings.NewReader(strings.Join(cmds, "\n") + "\n")
		_ = cmd.Run()
	}
	return nil
}

// --- omarchy-theme-set-retroarch ---

type rgb8 struct{ r, g, b uint8 }

func mixRGB8(a, b rgb8, t float64) rgb8 {
	return rgb8{
		r: uint8(math.RoundToEven(float64(a.r)*(1-t) + float64(b.r)*t)),
		g: uint8(math.RoundToEven(float64(a.g)*(1-t) + float64(b.g)*t)),
		b: uint8(math.RoundToEven(float64(a.b)*(1-t) + float64(b.b)*t)),
	}
}

var retroarchBayer = [4][4]float64{
	{0, 8, 2, 10},
	{12, 4, 14, 6},
	{3, 11, 1, 9},
	{15, 7, 13, 5},
}

func parseRGB8(val string) (rgb8, bool) {
	norm := normalizeColor(val)
	if !reHashHex6.MatchString(norm) {
		return rgb8{}, false
	}
	r, g, b := parseHexRGB(norm)
	return rgb8{uint8(r), uint8(g), uint8(b)}, true
}

func drawSunsetGrid(w int, bg, fg, acc, red, yel, dark rgb8) []byte {
	const h = 240
	const hz = 178

	pixels := make([]rgb8, w*h)
	for i := range pixels {
		pixels[i] = bg
	}
	setPx := func(x, y int, c rgb8) {
		if x >= 0 && x < w && y >= 0 && y < h {
			pixels[y*w+x] = c
		}
	}
	drawLine := func(x0, y0, x1, y1 int, c rgb8) {
		dx, dy := x1-x0, y1-y0
		n := max(absInt(dx), absInt(dy), 1)
		for i := 0; i <= n; i++ {
			x := int(math.RoundToEven(float64(x0) + float64(dx)*float64(i)/float64(n)))
			y := int(math.RoundToEven(float64(y0) + float64(dy)*float64(i)/float64(n)))
			setPx(x, y, c)
		}
	}

	sky := [4]rgb8{dark, bg, mixRGB8(bg, yel, 0.3), mixRGB8(bg, mixRGB8(yel, red, 0.4), 0.62)}
	for y := range hz {
		v := math.Pow(float64(y)/float64(hz), 2.2) * float64(len(sky)-1)
		i := min(int(v), len(sky)-2)
		frac := (v - float64(i)) * 16.0
		row := y * w
		for x := range w {
			if frac > retroarchBayer[y%4][x%4]+0.5 {
				pixels[row+x] = sky[i+1]
			} else {
				pixels[row+x] = sky[i]
			}
		}
	}

	starMix := [3]float64{0.25, 0.4, 0.7}
	rng := rand.New(rand.NewPCG(1, 1))
	for range w / 5 {
		setPx(rng.IntN(w), rng.IntN(125), mixRGB8(bg, fg, starMix[rng.IntN(3)]))
	}

	cx, r := w-78, 42
	sunTop := mixRGB8(acc, fg, 0.45)
	for y := hz - r; y < hz; y++ {
		d := hz - y
		if d < 28 && d%6 < 1+(28-d)/9 {
			continue
		}
		hw := int(math.Sqrt(float64(r*r - d*d)))
		col := mixRGB8(red, sunTop, float64(d)/float64(r))
		for x := cx - hw; x <= cx+hw; x++ {
			setPx(x, y, col)
		}
	}

	for y := hz; y < h; y++ {
		row := y * w
		for x := range w {
			pixels[row+x] = dark
		}
	}
	gridCol := mixRGB8(dark, acc, 0.38)
	for k := -18; k <= 18; k++ {
		drawLine(w/2+k*9, hz, w/2+k*64, h-1, gridCol)
	}
	for i := 1; ; i++ {
		y := hz + int(math.RoundToEven(1.1*float64(i*i)))
		if y >= h {
			break
		}
		col := mixRGB8(dark, acc, min(0.75, 0.3+float64(i)*0.06))
		row := y * w
		for x := range w {
			pixels[row+x] = col
		}
	}
	hzCol := mixRGB8(acc, fg, 0.3)
	for x := range w {
		pixels[hz*w+x] = hzCol
	}

	raw := make([]byte, 0, h*(1+w*4))
	for y := range h {
		raw = append(raw, 0)
		row := pixels[y*w : (y+1)*w]
		for _, c := range row {
			raw = append(raw, c.r, c.g, c.b, 255)
		}
	}
	return encodeRawPNG(w, h, 6, raw, zlib.DefaultCompression)
}

func absInt(x int) int {
	if x < 0 {
		return -x
	}
	return x
}

func pngChunk(tag string, data []byte) []byte {
	out := make([]byte, 4+4+len(data)+4)
	binary.BigEndian.PutUint32(out[0:4], uint32(len(data)))
	copy(out[4:8], tag)
	copy(out[8:8+len(data)], data)
	crc := crc32.ChecksumIEEE(out[4 : 8+len(data)])
	binary.BigEndian.PutUint32(out[8+len(data):], crc)
	return out
}

func encodeRawPNG(w, h int, colorType byte, raw []byte, level int) []byte {
	var ihdr [13]byte
	binary.BigEndian.PutUint32(ihdr[0:4], uint32(w))
	binary.BigEndian.PutUint32(ihdr[4:8], uint32(h))
	ihdr[8] = 8 // bit depth
	ihdr[9] = colorType

	var idat bytes.Buffer
	zw, _ := zlib.NewWriterLevel(&idat, level)
	zw.Write(raw)
	zw.Close()

	var out bytes.Buffer
	out.WriteString("\x89PNG\r\n\x1a\n")
	out.Write(pngChunk("IHDR", ihdr[:]))
	out.Write(pngChunk("IDAT", idat.Bytes()))
	out.Write(pngChunk("IEND", nil))
	return out.Bytes()
}

func cmdSetRetroarch(_ []string, cio cmdIO) error {
	raDir := filepath.Join(homeDir(), ".config/retroarch")
	if !isDir(raDir) {
		return nil
	}

	_, colors, _ := resolveColorsOrExternal(filepath.Join(currentThemeDir(), "colors.toml"), false, cio)
	palette := map[string]rgb8{}
	for k, v := range colors {
		if c, ok := parseRGB8(v); ok {
			palette[k] = c
		}
	}
	bg, hasBG := palette["background"]
	fg, hasFG := palette["foreground"]
	if !hasBG || !hasFG {
		return nil
	}

	getCol := func(key string, fallback rgb8) rgb8 {
		if c, ok := palette[key]; ok {
			return c
		}
		return fallback
	}
	acc := getCol("accent", fg)
	muted := getCol("muted", mixRGB8(bg, fg, 0.3))
	red := getCol("red", acc)
	yel := getCol("yellow", acc)
	dark := mixRGB8(bg, rgb8{0, 0, 0}, 0.5)

	outDir := filepath.Join(raDir, "omarchy")
	if err := os.MkdirAll(outDir, 0o755); err != nil {
		return err
	}

	type raSize struct {
		key string
		w   int
	}
	sizes := []raSize{
		{"rgui_wallpaper", 320},
		{"rgui_wallpaper_16_9", 426},
		{"rgui_wallpaper_16_10", 384},
		{"rgui_wallpaper_21_9", 560},
	}

	if err := runParallelEach(sizes, func(s raSize) error {
		data := drawSunsetGrid(s.w, bg, fg, acc, red, yel, dark)
		path := filepath.Join(outDir, fmt.Sprintf("sunset-grid-%dx240.png", s.w))
		return atomicWriteFile(path, data, 0o644, true)
	}); err != nil {
		return err
	}

	preset := []struct {
		key   string
		alpha string
		col   rgb8
	}{
		{"rgui_entry_normal_color", "FF", mixRGB8(fg, bg, 0.22)},
		{"rgui_entry_hover_color", "FF", fg},
		{"rgui_title_color", "FF", mixRGB8(acc, fg, 0.3)},
		{"rgui_bg_dark_color", "E6", bg},
		{"rgui_bg_light_color", "E6", mixRGB8(bg, muted, 0.14)},
		{"rgui_border_dark_color", "FF", muted},
		{"rgui_border_light_color", "FF", acc},
		{"rgui_shadow_color", "FF", dark},
		{"rgui_particle_color", "C0", fg},
	}

	var cfg strings.Builder
	cfg.WriteString("# Generated by omarchy-theme-set-retroarch on every theme switch. Edits are overwritten.\n")
	for _, p := range preset {
		fmt.Fprintf(&cfg, "%s = \"0x%s%02x%02x%02x\"\n", p.key, p.alpha, p.col.r, p.col.g, p.col.b)
	}
	for _, s := range sizes {
		fmt.Fprintf(&cfg, "%s = \"sunset-grid-%dx240.png\"\n", s.key, s.w)
	}
	return atomicWriteFile(filepath.Join(outDir, "rgui-theme.cfg"), []byte(cfg.String()), 0o644, true)
}

// --- omarchy-theme-set-tiny ---

func renderTinyPAM(maskPath, accent, background, foreground string, cio cmdIO) ([]byte, error) {
	raw, err := os.ReadFile(maskPath)
	if err != nil {
		return nil, err
	}
	hdrBytes, mask, ok := bytes.Cut(raw, []byte("ENDHDR\n"))
	if !ok {
		return nil, fmt.Errorf("%s is not an 8-bit grayscale PAM", maskPath)
	}
	fields := map[string]string{}
	lines := strings.Split(string(hdrBytes), "\n")
	for _, line := range lines[1:] {
		if k, v, ok := strings.Cut(strings.TrimSpace(line), " "); ok {
			fields[k] = strings.TrimSpace(v)
		}
	}
	width, errW := strconv.Atoi(fields["WIDTH"])
	height, errH := strconv.Atoi(fields["HEIGHT"])
	if errW != nil || errH != nil || fields["DEPTH"] != "1" || fields["MAXVAL"] != "255" || len(mask) < width*height {
		return nil, fmt.Errorf("%s is not an 8-bit grayscale PAM", maskPath)
	}

	top, bottom := -1, height
	for y := range height {
		lit := false
		row := mask[y*width : (y+1)*width]
		for _, v := range row {
			if v != 0 {
				lit = true
				break
			}
		}
		if top < 0 {
			if lit {
				top = y
			}
		} else if !lit {
			bottom = y
			break
		}
	}
	if top < 0 {
		return nil, fmt.Errorf("%s has no lit rows", maskPath)
	}

	rowColors, err := logoRowColorsOrExternal(accent, os.Getenv("PATH"), nil, cio)
	if err != nil {
		return nil, err
	}
	br, bgc, bb := parseHexRGB(background)
	fr, fg, fb := parseHexRGB(foreground)

	var out bytes.Buffer
	fmt.Fprintf(&out, "P7\nWIDTH %d\nHEIGHT %d\nDEPTH 3\nMAXVAL 255\nTUPLTYPE RGB\nENDHDR\n", width, height)
	out.Grow(width * height * 3)

	var blend [256][3]byte
	for y := range height {
		cr, cg, cb := fr, fg, fb
		if y >= top && y < bottom {
			idx := (y - top) * len(rowColors) / (bottom - top)
			cr, cg, cb = parseHexRGB(rowColors[idx])
		}
		for a := range 256 {
			blend[a][0] = byte(math.RoundToEven(float64(br) + float64(cr-br)*float64(a)/255.0))
			blend[a][1] = byte(math.RoundToEven(float64(bgc) + float64(cg-bgc)*float64(a)/255.0))
			blend[a][2] = byte(math.RoundToEven(float64(bb) + float64(cb-bb)*float64(a)/255.0))
		}
		for _, a := range mask[y*width : (y+1)*width] {
			out.Write(blend[a][:])
		}
	}
	return out.Bytes(), nil
}

func cmdSetTiny(_ []string, cio cmdIO) error {
	if os.Getenv("OMARCHY_TINY") != "1" {
		return nil
	}
	cloudRuntime := cmp.Or(os.Getenv("XDG_RUNTIME_DIR"), "/run/user/"+strconv.Itoa(os.Getuid()))
	if os.Getenv("OMARCHY_CLOUD") == "1" || fileExists(filepath.Join(cloudRuntime, "omarchy-cloud")) {
		return nil
	}
	lock, err := acquireFlock(filepath.Join(runtimeDir(), "omarchy-theme-set-tiny.lock"))
	if err != nil {
		return err
	}
	defer releaseFlock(lock)

	mask := filepath.Join(omarchyPath(), "default/hypr/tiny.pam")
	image := filepath.Join(homeDir(), ".cache/omarchy/tiny-background.pam")

	colorsFile := filepath.Join(currentThemeDir(), "colors.toml")
	var accent, background, foreground string
	if _, useSelf := resolveSelfOrExternal("omarchy-theme-color", os.Getenv("PATH")); useSelf {
		_, colors, _ := loadResolvedColors(colorsFile, nil)
		accent, background, foreground = colors["accent"], colors["background"], colors["foreground"]
	} else {
		accent, _ = colorValueOrExternal(colorsFile, false, "accent", cio)
		background, _ = colorValueOrExternal(colorsFile, false, "background", cio)
		foreground, _ = colorValueOrExternal(colorsFile, false, "foreground", cio)
	}

	if accent == "" || background == "" || foreground == "" {
		fmt.Fprintln(cio.stderr, "omarchy-theme-set-tiny: missing palette colors")
		image = mask
	} else if rendered, err := renderTinyPAM(mask, accent, background, foreground, cio); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set-tiny: %v\n", err)
		image = mask
	} else {
		if err := os.MkdirAll(filepath.Dir(image), 0o755); err != nil {
			fmt.Fprintf(cio.stderr, "omarchy-theme-set-tiny: %v\n", err)
			image = mask
		} else if err := atomicWriteFile(image, rendered, 0o644, true); err != nil {
			fmt.Fprintf(cio.stderr, "omarchy-theme-set-tiny: failed writing %s: %v\n", image, err)
			image = mask
		}
	}

	var oldPIDs []int
	if out, err := exec.Command("pgrep", "-f", `^(\S*/)?omarchy-tiny-background `).Output(); err == nil {
		for _, f := range strings.Fields(string(out)) {
			if pid, err := strconv.Atoi(f); err == nil {
				oldPIDs = append(oldPIDs, pid)
			}
		}
	}

	devNull, err := os.OpenFile(os.DevNull, os.O_RDWR, 0)
	if err != nil {
		return err
	}
	cmd := exec.Command("systemd-run", "--user", "--scope", "--slice=app-graphical.slice",
		"--collect", "--quiet", "--same-dir", "--", "omarchy-tiny-background", image)
	cmd.Stdin = devNull
	cmd.Stdout = devNull
	cmd.Stderr = devNull
	cmd.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
	startErr := cmd.Start()
	devNull.Close()
	if startErr != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set-tiny: failed to launch replacement background: %v\n", startErr)
		return commandExitError(startErr)
	}
	defer func() { _ = cmd.Process.Release() }()

	// Verify the launcher/replacement did not fail immediately before killing
	// previous backgrounds, while keeping the 200ms overlap when replacing one.
	if err := waitTinyLaunch(cmd.Process.Pid, 200*time.Millisecond, len(oldPIDs) > 0); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set-tiny: replacement background failed to start: %v\n", err)
		return err
	}

	for _, pid := range oldPIDs {
		_ = syscall.Kill(pid, syscall.SIGTERM)
	}
	return nil
}

// waitTinyLaunch observes a newly started systemd-run child for grace so
// immediate launcher or daemon startup failures are detected before old
// backgrounds are terminated.
func waitTinyLaunch(pid int, grace time.Duration, keepOverlap bool) error {
	deadline := time.Now().Add(grace)
	for {
		var ws syscall.WaitStatus
		wpid, err := syscall.Wait4(pid, &ws, syscall.WNOHANG, nil)
		if errors.Is(err, syscall.EINTR) {
			continue
		}
		if err != nil {
			return err
		}
		if wpid == pid {
			if ws.Exited() && ws.ExitStatus() == 0 {
				if keepOverlap {
					if rem := time.Until(deadline); rem > 0 {
						time.Sleep(rem)
					}
				}
				return nil
			}
			if ws.Signaled() {
				return exitError(128 + int(ws.Signal()))
			}
			if code := ws.ExitStatus(); code > 0 {
				return exitError(code)
			}
			return exitError(1)
		}
		rem := time.Until(deadline)
		if rem <= 0 {
			return nil
		}
		time.Sleep(min(10*time.Millisecond, rem))
	}
}

// --- omarchy-theme-set-foot ---

var reFootNumber = regexp.MustCompile(`^[-+]?([0-9]+(\.[0-9]*)?|\.[0-9]+)([eE][-+]?[0-9]+)?$`)

// footIniValue returns the last value of key in section, ignoring comments and
// trailing whitespace. Lines before any header belong to [main], as in foot.
// An alpha must be a number from 0 through 1; a malformed or out-of-range one
// reads as unset so the user's foot.ini can take over.
func footIniValue(data []byte, section, key string) string {
	current := "main"
	found := ""
	for line := range strings.Lines(string(data)) {
		line = strings.TrimRight(line, "\r\n")
		if i := strings.IndexByte(line, '#'); i >= 0 {
			line = line[:i]
		}
		line = strings.TrimRight(line, " \t")
		trimmed := strings.TrimLeft(line, " \t")
		if strings.HasPrefix(trimmed, "[") {
			if rest := trimmed[1:]; strings.HasSuffix(rest, "]") {
				current = rest[:len(rest)-1]
			} else {
				current = ""
			}
			continue
		}
		if current != section || !strings.HasPrefix(trimmed, key) {
			continue
		}
		rest := strings.TrimLeft(trimmed[len(key):], " \t")
		if !strings.HasPrefix(rest, "=") {
			continue
		}
		found = strings.TrimLeft(rest[1:], " \t")
	}
	if found == "" {
		return ""
	}
	if key == "alpha" {
		if !reFootNumber.MatchString(found) {
			return ""
		}
		if v, err := strconv.ParseFloat(found, 64); err != nil || v < 0 || v > 1 {
			return ""
		}
	}
	return found
}

// footBackgroundAlpha resolves the opacity for the palette foot starts in,
// defaulting to dark. The theme's alpha wins over the user's for that palette;
// an alpha under the inactive palette never reaches running terminals.
func footBackgroundAlpha(themeIni, userIni []byte) float64 {
	palette := footIniValue(userIni, "main", "initial-color-theme")
	if palette == "" {
		palette = footIniValue(themeIni, "main", "initial-color-theme")
	}
	if palette != "light" {
		palette = "dark"
	}

	alpha := footIniValue(themeIni, "colors-"+palette, "alpha")
	if alpha == "" {
		alpha = footIniValue(userIni, "colors-"+palette, "alpha")
	}
	if alpha == "" {
		return 1
	}
	v, err := strconv.ParseFloat(alpha, 64)
	if err != nil {
		return 1
	}
	return v
}

func cmdSetFoot(_ []string, cio cmdIO) error {
	colorsToml := filepath.Join(currentThemeDir(), "colors.toml")
	footIni := filepath.Join(currentThemeDir(), "foot.ini")
	userFootIni := filepath.Join(xdgConfigHome(), "foot", "foot.ini")
	if !isRegularFile(colorsToml) {
		return nil
	}

	pidOut, err := exec.Command("pgrep", "-x", "foot").Output()
	if err != nil {
		return nil
	}
	footPIDs := strings.Fields(string(pidOut))
	if len(footPIDs) == 0 {
		return nil
	}

	// Resolve palette once and pass to formatOSC unless omarchy-theme-osc is overridden on PATH.
	_, colors, _ := resolveColorsOrExternal(colorsToml, true, cmdIO{stderr: nil})
	footOSC, err := oscOrExternal(colorsToml, colors, cio)
	if err != nil || footOSC == "" {
		return nil
	}

	themeFootIni, _ := os.ReadFile(footIni)
	userFootIniData, _ := os.ReadFile(userFootIni)
	alpha := footBackgroundAlpha(themeFootIni, userFootIniData)
	bg := colors["background"]
	if _, useSelf := resolveSelfOrExternal("omarchy-theme-color", os.Getenv("PATH")); !useSelf && bg == "" {
		bg, _ = colorValueOrExternal(colorsToml, true, "background", cmdIO{stderr: nil})
	}
	if bg != "" {
		percent := int(alpha*100.0 + 0.5)
		footOSC += fmt.Sprintf("\x1b]11;[%d]%s\x07", percent, bg)
	}

	oscBytes := []byte(footOSC)
	seenTTYs := map[string]bool{}
	writeTTY := func(tty string) {
		if !strings.HasPrefix(tty, "/dev/pts/") || seenTTYs[tty] {
			return
		}
		seenTTYs[tty] = true
		_ = os.WriteFile(tty, oscBytes, 0)
	}

	for _, pid := range footPIDs {
		found := false
		if entries, err := os.ReadDir(fmt.Sprintf("/proc/%s/fdinfo", pid)); err == nil {
			for _, ent := range entries {
				data, err := os.ReadFile(fmt.Sprintf("/proc/%s/fdinfo/%s", pid, ent.Name()))
				if err != nil {
					continue
				}
				for line := range strings.Lines(string(data)) {
					if val, ok := strings.CutPrefix(line, "tty-index:"); ok {
						val = strings.TrimSpace(val)
						if _, err := strconv.Atoi(val); err == nil {
							writeTTY("/dev/pts/" + val)
							found = true
						}
					}
				}
			}
		}
		if found {
			continue
		}

		var childPIDs []string
		childrenPath := fmt.Sprintf("/proc/%s/task/%s/children", pid, pid)
		if data, err := os.ReadFile(childrenPath); err == nil {
			childPIDs = strings.Fields(string(data))
		} else if out, err := exec.Command("pgrep", "-P", pid).Output(); err == nil {
			childPIDs = strings.Fields(string(out))
		}
		for _, cpid := range childPIDs {
			for _, fd := range []string{"1", "0", "2"} {
				if tty, err := os.Readlink(fmt.Sprintf("/proc/%s/fd/%s", cpid, fd)); err == nil && strings.HasPrefix(tty, "/dev/pts/") {
					writeTTY(tty)
					break
				}
			}
		}
	}
	return nil
}

// --- omarchy-theme-set-gnome ---

func cmdSetGnome(_ []string, cio cmdIO) error {
	if os.Getenv("DBUS_SESSION_BUS_ADDRESS") == "" {
		return nil
	}
	colorsFile := filepath.Join(currentThemeDir(), "colors.toml")
	mode, _ := colorValueOrExternal(colorsFile, true, "mode", cio)
	dconfOut, _ := exec.Command("dconf", "dump", "/org/gnome/desktop/interface/").Output()
	currentDconf := "\n" + string(dconfOut) + "\n"

	var lastErr error
	setIfChanged := func(key, val string) {
		if strings.Contains(currentDconf, fmt.Sprintf("\n%s='%s'\n", key, val)) {
			return
		}
		cmd := exec.Command("gsettings", "set", "org.gnome.desktop.interface", key, val)
		cmd.Stderr = cio.stderr
		if err := cmd.Run(); err != nil {
			var exitErr *exec.ExitError
			if !errors.As(err, &exitErr) && cio.stderr != nil {
				fmt.Fprintln(cio.stderr, err)
			}
			lastErr = commandExitError(err)
		}
	}

	if mode == "light" {
		setIfChanged("color-scheme", "prefer-light")
		setIfChanged("gtk-theme", "Adwaita")
	} else {
		setIfChanged("color-scheme", "prefer-dark")
		setIfChanged("gtk-theme", "Adwaita-dark")
	}
	setIfChanged("icon-theme", "Adwaita")
	return lastErr
}

// --- omarchy-theme-set-splash, -splash-icon, -splash-colors ---

var reLowerHex6 = regexp.MustCompile(`^[0-9a-f]{6}$`)

func cmdSetSplash(_ []string, cio cmdIO) error {
	systemCopy := cmp.Or(os.Getenv("OMARCHY_SPLASH_COLORS_PATH"), "/var/lib/omarchy/login/colors")
	shutdownIcon := filepath.Join(filepath.Dir(systemCopy), "shutdown.png")

	if os.Geteuid() != 0 {
		out, err := exec.Command("id", "-Gn").Output()
		if err != nil || !slices.Contains(strings.Fields(string(out)), "wheel") {
			return nil
		}
	}

	_, palette, _ := resolveColorsOrExternal(filepath.Join(currentThemeDir(), "colors.toml"), false, cio)
	pickHex := func(fallback string, keys ...string) string {
		for _, k := range keys {
			v := strings.ToLower(strings.TrimPrefix(palette[k], "#"))
			if reLowerHex6.MatchString(v) {
				return v
			}
		}
		return fallback
	}

	bg := pickHex("1a1b26", "splash_background", "background")
	fg := pickHex("c0caf5", "splash_foreground", "foreground")
	accent := pickHex("a8cd76", "splash_accent", "accent")
	errCol := pickHex("f7768e", "splash_error", "red")

	// The theme's own pictures for the unlock and shutdown screens, or the last
	// theme's taken away. A new unlock picture marks the colors as not yet on the
	// ESP, so the writer below runs and copies it there.
	var pictureErr error
	for _, screen := range []string{"unlock", "shutdown"} {
		setPicture := func(args ...string) error {
			return cmdSetSplashPicture(append([]string{screen}, args...), cmdIO{stdin: strings.NewReader(""), stderr: cio.stderr})
		}
		shownOn := "black"
		if screen == "unlock" {
			shownOn = "#" + bg
		}
		image := filepath.Join(currentThemeDir(), "splash", screen+".png")
		// Root decodes no theme's image, so its own themes show none.
		if os.Geteuid() != 0 && isRegularFile(image) {
			err := setPicture(image, shownOn)
			if err == nil {
				continue
			}
			fmt.Fprintf(cio.stderr, "omarchy-theme-set-splash: cannot show %s: %v\n", image, err)
			pictureErr = err
		}
		last := filepath.Join(filepath.Dir(systemCopy), screen+"-picture")
		if isRegularFile(last) || isRegularFile(last+".png") {
			if err := setPicture(); err != nil {
				fmt.Fprintf(cio.stderr, "omarchy-theme-set-splash: cannot take the last %s picture away: %v\n", screen, err)
				pictureErr = err
			}
		}
	}

	expected := fmt.Sprintf("background=#%s\nforeground=#%s\naccent=#%s\nerror=#%s", bg, fg, accent, errCol)
	if isRegularFile(systemCopy) && isRegularFile(shutdownIcon) {
		if data, err := os.ReadFile(systemCopy); err == nil && strings.TrimRight(string(data), "\n") == expected {
			return pictureErr
		}
	}

	return cmp.Or(runOrSelf("omarchy-theme-set-splash-colors", []string{bg, fg, accent, errCol}, cmdSetSplashColors, cio), pictureErr)
}

// A splash picture is either:
//   - a pixel-art grid (up to 320x200, 16 RGB colors): big-endian uint16 width
//     and height, 16 RGB colors, and a byte a pixel (backward-compatible with
//     omarchy-splashd 0.1.3), enlarged in whole pixel steps; or
//   - an opaque RGB QOI image (magic "qoif", up to 1920x1200 for unlock and
//     960x540 for shutdown, at most 512 KiB), drawn smoothly at high resolution.
//
// More of the same size right after it are its next frames, which play while the
// drive unlocks or the machine shuts down. omarchy-splashd reads both.
const (
	splashPixelWidth     = 320
	splashPixelHeight    = 200
	splashPixelColors    = 16
	splashPixelHeader    = 4 + splashPixelColors*3
	splashUnlockWidth    = 1920
	splashUnlockHeight   = 1200
	splashShutdownWidth  = 960
	splashShutdownHeight = 540
	splashMaxBytes       = 512 * 1024
	splashMaxFrames      = 16
	splashMaxPixels      = 8 * 1024 * 1024 // in all frames
)

var qoiEndMarker = [8]byte{0, 0, 0, 0, 0, 0, 0, 1}

// cmdSetSplashPicture decodes a theme's image as the user, and hands root only
// a validated pixel-art grid or RGB QOI payload on stdin, to check and write as
// a PNG of its own making. No PNG is decoded as root, and no path crosses over.
// An empty payload takes the picture away.
func cmdSetSplashPicture(args []string, cio cmdIO) error {
	const packagedPath = "/usr/bin/omarchy-theme-set-splash-picture"
	const systemDir = "/var/lib/omarchy/login"

	root := os.Geteuid() == 0
	if (len(args) != 1 && (root || len(args) != 3)) || (args[0] != "unlock" && args[0] != "shutdown") {
		return usageError("Usage: omarchy-theme-set-splash-picture <unlock|shutdown> [<image> <background>]")
	}

	shutdown := args[0] == "shutdown"

	if !root {
		var payload []byte
		if len(args) == 3 {
			var err error
			if payload, err = splashPictureEncode(args[1], args[2], shutdown); err != nil {
				return err
			}
		}
		cmd := exec.Command("sudo", packagedPath, args[0])
		cmd.Stdin = bytes.NewReader(payload)
		cmd.Stderr = cio.stderr
		return cmd.Run()
	}

	payload, err := io.ReadAll(io.LimitReader(cio.stdin, splashMaxBytes+1))
	if err != nil {
		return err
	}
	if len(payload) > splashMaxBytes {
		return errors.New("not a picture")
	}
	// The picture, and for the shutdown screen its next frames.
	pictures := make([][]byte, splashMaxFrames)
	if len(payload) > 0 {
		drawn, err := splashPicturePNGs(payload, shutdown)
		if err != nil {
			return err
		}
		copy(pictures, drawn)
	}
	if err := ensureDirOwnership(systemDir, 0, 0, 0o755); err != nil {
		return err
	}
	dest := filepath.Join(systemDir, args[0]+"-picture")
	if !shutdown {
		// omarchy-theme-set-splash-colors copies the payload to the ESP. Until it has,
		// the colors say so, and the next theme change tries again.
		const pending = "# The boot splash may not have the unlock picture yet.\n"
		colors := filepath.Join(systemDir, "colors")
		data, err := os.ReadFile(colors)
		if err != nil && !errors.Is(err, os.ErrNotExist) {
			return err
		}
		if err == nil && !bytes.Contains(data, []byte(pending)) {
			if err := atomicWriteFile(colors, append(data, pending...), 0o644, true); err != nil {
				return err
			}
		}
		if err := writeOrRemove(dest, payload); err != nil {
			return err
		}
	}
	for i, picture := range pictures {
		if err := writeOrRemove(splashFramePath(dest+".png", i), picture); err != nil {
			return err
		}
	}
	return nil
}

// splashFramePath names a picture's frame: unlock.png, unlock-2.png, unlock-3.png.
func splashFramePath(path string, index int) string {
	if index == 0 {
		return path
	}
	return fmt.Sprintf("%s-%d.png", strings.TrimSuffix(path, ".png"), index+1)
}

// writeOrRemove replaces the file at path, or removes it when there is no data.
func writeOrRemove(path string, data []byte) error {
	if len(data) > 0 {
		return atomicWriteFile(path, data, 0o644, false)
	}
	if err := os.Remove(path); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	return nil
}

func decodePNGToPPM(source *os.File, background string, maxW, maxH, maxColors int) (int, int, []byte, error) {
	if _, err := source.Seek(0, io.SeekStart); err != nil {
		return 0, 0, nil, err
	}
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	args := []string{
		"-limit", "width", "8KP", "-limit", "height", "8KP",
		"png:-[0]", "-strip",
		"-background", background, "-alpha", "remove",
		"-resize", fmt.Sprintf("%dx%d>", maxW, maxH),
	}
	if maxColors > 0 {
		args = append(args, "-colors", strconv.Itoa(maxColors))
	}
	args = append(args, "-depth", "8", "ppm:-")
	cmd := exec.CommandContext(ctx, "magick", args...)
	cmd.Stdin = source
	out, err := cmd.Output()
	if err != nil {
		return 0, 0, nil, fmt.Errorf("not a picture: %w", err)
	}

	// P6, the size, the highest value, and then three bytes a pixel.
	parts := bytes.SplitN(out, []byte("\n"), 4)
	var width, height int
	if len(parts) == 4 && string(parts[0]) == "P6" {
		fmt.Sscan(string(parts[1]), &width, &height)
	}
	if width < 1 || height < 1 || len(parts) < 4 || len(parts[3]) != width*height*3 {
		return 0, 0, nil, errors.New("not a picture")
	}
	return width, height, parts[3], nil
}

func encodePixelGrid(width, height int, rgb []byte) ([]byte, bool) {
	if width < 1 || width > splashPixelWidth || height < 1 || height > splashPixelHeight || len(rgb) != width*height*3 {
		return nil, false
	}
	grid := make([]byte, splashPixelHeader, splashPixelHeader+width*height)
	binary.BigEndian.PutUint16(grid, uint16(width))
	binary.BigEndian.PutUint16(grid[2:], uint16(height))
	palette := make(map[[3]byte]byte, splashPixelColors)
	for pixel := range slices.Chunk(rgb, 3) {
		color := [3]byte(pixel)
		index, seen := palette[color]
		if !seen {
			if len(palette) == splashPixelColors {
				return nil, false
			}
			index = byte(len(palette))
			palette[color] = index
			copy(grid[4+int(index)*3:], pixel)
		}
		grid = append(grid, index)
	}
	return grid, true
}

func encodeQOI(width, height int, rgb []byte) []byte {
	out := make([]byte, 14, 14+len(rgb)/4+8)
	copy(out, "qoif")
	binary.BigEndian.PutUint32(out[4:], uint32(width))
	binary.BigEndian.PutUint32(out[8:], uint32(height))
	out[12] = 3 // opaque RGB
	out[13] = 0 // sRGB

	var index [64][4]byte
	var pr, pg, pb byte
	run := 0
	total := len(rgb)
	for i := 0; i < total; i += 3 {
		r, g, b := rgb[i], rgb[i+1], rgb[i+2]
		if r == pr && g == pg && b == pb {
			run++
			if run == 62 || i+3 == total {
				out = append(out, byte(0xc0|(run-1)))
				run = 0
			}
			continue
		}
		if run > 0 {
			out = append(out, byte(0xc0|(run-1)))
			run = 0
		}
		hash := (int(r)*3 + int(g)*5 + int(b)*7 + 255*11) & 63
		px := [4]byte{r, g, b, 255}
		if index[hash] == px {
			out = append(out, byte(hash))
		} else {
			index[hash] = px
			vr := int8(r - pr)
			vg := int8(g - pg)
			vb := int8(b - pb)
			vgr := int8(vr - vg)
			vgb := int8(vb - vg)
			if vr >= -2 && vr <= 1 && vg >= -2 && vg <= 1 && vb >= -2 && vb <= 1 {
				out = append(out, byte(0x40|((int(vr)+2)<<4)|((int(vg)+2)<<2)|(int(vb)+2)))
			} else if vg >= -32 && vg <= 31 && vgr >= -8 && vgr <= 7 && vgb >= -8 && vgb <= 7 {
				out = append(out, byte(0x80|(int(vg)+32)), byte(((int(vgr)+8)<<4)|(int(vgb)+8)))
			} else {
				out = append(out, 0xfe, r, g, b)
			}
		}
		pr, pg, pb = r, g, b
	}
	return append(out, qoiEndMarker[:]...)
}

// decodeQOI decodes the image at the start of data, and returns what comes after it.
func decodeQOI(data []byte, maxW, maxH int) (int, int, []byte, []byte, error) {
	bad := errors.New("not a picture")
	if len(data) < 14+len(qoiEndMarker) || !bytes.Equal(data[:4], []byte("qoif")) {
		return 0, 0, nil, nil, bad
	}
	w32 := binary.BigEndian.Uint32(data[4:8])
	h32 := binary.BigEndian.Uint32(data[8:12])
	channels, colorspace := data[12], data[13]
	if w32 < 1 || w32 > uint32(maxW) || h32 < 1 || h32 > uint32(maxH) || channels != 3 || colorspace > 1 {
		return 0, 0, nil, nil, bad
	}
	width, height := int(w32), int(h32)
	end := len(data) - len(qoiEndMarker)

	count := width * height
	rgb := make([]byte, count*3)
	var index [64][4]byte
	var r, g, b byte
	a := byte(255)
	pos, px := 14, 0

	for px < count {
		if pos >= end {
			return 0, 0, nil, nil, bad
		}
		b1 := data[pos]
		pos++
		switch {
		case b1 == 0xfe:
			if end-pos < 3 {
				return 0, 0, nil, nil, bad
			}
			r, g, b = data[pos], data[pos+1], data[pos+2]
			pos += 3
		case b1 == 0xff:
			return 0, 0, nil, nil, bad
		case b1&0xc0 == 0x00:
			c := index[b1]
			r, g, b, a = c[0], c[1], c[2], c[3]
		case b1&0xc0 == 0x40:
			r += byte(((b1 >> 4) & 3) - 2)
			g += byte(((b1 >> 2) & 3) - 2)
			b += byte((b1 & 3) - 2)
		case b1&0xc0 == 0x80:
			if pos >= end {
				return 0, 0, nil, nil, bad
			}
			b2 := data[pos]
			pos++
			vg := int(b1&0x3f) - 32
			r += byte(vg - 8 + int((b2>>4)&0x0f))
			g += byte(vg)
			b += byte(vg - 8 + int(b2&0x0f))
		default:
			run := int(b1&0x3f) + 1
			if run > count-px {
				return 0, 0, nil, nil, bad
			}
			for range run {
				off := px * 3
				rgb[off], rgb[off+1], rgb[off+2] = r, g, b
				px++
			}
			continue
		}
		hash := (int(r)*3 + int(g)*5 + int(b)*7 + int(a)*11) & 63
		index[hash] = [4]byte{r, g, b, a}
		off := px * 3
		rgb[off], rgb[off+1], rgb[off+2] = r, g, b
		px++
	}
	rest, ended := bytes.CutPrefix(data[pos:], qoiEndMarker[:])
	if !ended {
		return 0, 0, nil, nil, bad
	}
	return width, height, rgb, rest, nil
}

func splashPictureEncode(path, background string, shutdown bool) ([]byte, error) {
	var frames []*os.File
	for i := range splashMaxFrames {
		frame, err := os.Open(splashFramePath(path, i))
		if i > 0 && errors.Is(err, os.ErrNotExist) {
			break
		}
		if err != nil {
			return nil, err
		}
		defer frame.Close()
		frames = append(frames, frame)
	}

	// The frames at a size, or nil when they take too much together.
	encode := func(maxW, maxH, maxColors int) (payload []byte, width, height int, err error) {
		for i, frame := range frames {
			w, h, rgb, err := decodePNGToPPM(frame, background, maxW, maxH, maxColors)
			if err != nil {
				return nil, 0, 0, err
			}
			if i == 0 {
				width, height = w, h
			} else if w != width || h != height {
				return nil, 0, 0, errors.New("its frames differ in size")
			}
			// Keep small <=320x200 <=16-color pixel art in the legacy grid format so
			// retro themes stay backward-compatible and scale in crisp integer steps.
			encoded, ok := encodePixelGrid(w, h, rgb)
			if !ok {
				encoded = encodeQOI(w, h, rgb)
			}
			payload = append(payload, encoded...)
		}
		if len(payload) > splashMaxBytes || len(frames)*width*height > splashMaxPixels {
			payload = nil
		}
		return payload, width, height, nil
	}

	maxW, maxH := splashUnlockWidth, splashUnlockHeight
	if shutdown {
		maxW, maxH = splashShutdownWidth, splashShutdownHeight
	}
	payload, w, h, err := encode(maxW, maxH, 0)

	// Noisy high-resolution images that exceed the 512 KiB budget are stepped
	// down until they fit, falling back to 16 colors at 320x200 or less.
	for _, pct := range []int{75, 50, 35} {
		if err != nil || payload != nil {
			break
		}
		payload, _, _, err = encode(max(1, w*pct/100), max(1, h*pct/100), 0)
	}
	for _, pct := range []int{100, 75, 50} {
		if err != nil || payload != nil {
			break
		}
		payload, _, _, err = encode(splashPixelWidth*pct/100, splashPixelHeight*pct/100, splashPixelColors)
	}
	if err == nil && payload == nil {
		err = errors.New("its frames take more than 512 KiB")
	}
	return payload, err
}

// decodeSplashFrame checks the pixel-art grid or RGB QOI image at the start of a
// payload, and returns its pixels and what comes after it.
func decodeSplashFrame(payload []byte, shutdown bool) (width, height int, rgb, rest []byte, err error) {
	if bytes.HasPrefix(payload, []byte("qoif")) {
		if shutdown {
			return decodeQOI(payload, splashShutdownWidth, splashShutdownHeight)
		}
		return decodeQOI(payload, splashUnlockWidth, splashUnlockHeight)
	}

	bad := errors.New("not a picture")
	if len(payload) <= splashPixelHeader {
		return 0, 0, nil, nil, bad
	}
	width, height = int(binary.BigEndian.Uint16(payload)), int(binary.BigEndian.Uint16(payload[2:]))
	palette, pixels := payload[4:splashPixelHeader], payload[splashPixelHeader:]
	if width < 1 || width > splashPixelWidth || height < 1 || height > splashPixelHeight || len(pixels) < width*height {
		return 0, 0, nil, nil, bad
	}
	pixels, rest = pixels[:width*height], pixels[width*height:]
	if slices.Max(pixels) >= splashPixelColors {
		return 0, 0, nil, nil, bad
	}
	for _, index := range pixels {
		rgb = append(rgb, palette[int(index)*3:int(index)*3+3]...)
	}
	return width, height, rgb, rest, nil
}

// splashPicturePNGs checks every frame of a payload and draws them as PNGs, for
// the unlock screen only the first, as the login screen shows no other. Pixel
// art (up to 320x200) for the shutdown screen is enlarged in whole steps, as
// Plymouth shows it at its own size (or twice that on a dense display, where 540
// lines still fit 1080). High-res pictures and unlock pictures keep their own
// pixel dimensions.
func splashPicturePNGs(payload []byte, shutdown bool) ([][]byte, error) {
	var pictures [][]byte
	var firstW, firstH int
	for frame := 0; frame == 0 || len(payload) > 0; frame++ {
		width, height, rgb, rest, err := decodeSplashFrame(payload, shutdown)
		if err != nil {
			return nil, err
		}
		if frame == 0 {
			firstW, firstH = width, height
		}
		if width != firstW || height != firstH || frame == splashMaxFrames || (frame+1)*width*height > splashMaxPixels {
			return nil, errors.New("not a picture")
		}
		payload = rest
		if frame > 0 && !shutdown {
			continue
		}

		step := 1
		if shutdown && width <= splashPixelWidth && height <= splashPixelHeight {
			step = min(splashShutdownWidth/width, splashShutdownHeight/height)
		}
		raw := make([]byte, 0, height*step*(1+width*step*3))
		for line := range slices.Chunk(rgb, width*3) {
			row := make([]byte, 1, 1+width*step*3)
			for pixel := range slices.Chunk(line, 3) {
				for range step {
					row = append(row, pixel...)
				}
			}
			for range step {
				raw = append(raw, row...)
			}
		}
		pictures = append(pictures, encodeRawPNG(width*step, height*step, 2, raw, zlib.BestCompression))
	}
	return pictures, nil
}

var splashIconMask = [15]string{
	"###############",
	"#......#......#",
	"#.######...##.#",
	"#.#.........#.#",
	"#.#.........#.#",
	"#.#.........#.#",
	"#.#.........#.#",
	"###.........#.#",
	"#.#.........#.#",
	"#.#.........#.#",
	"#.#.........#.#",
	"#.#.........#.#",
	"#.###########.#",
	"#......#......#",
	"########.######",
}

func renderSplashIconPNG(accentHex string, pathEnv string, env []string, cio cmdIO) ([]byte, error) {
	rowColors, err := logoRowColorsOrExternal(accentHex, pathEnv, env, cio)
	if err != nil {
		return nil, err
	}
	const block = 12
	const size = 15 * block
	raw := make([]byte, 0, size*(1+size*3))
	for rowIdx, pattern := range splashIconMask {
		r, g, b := parseHexRGB(rowColors[rowIdx])
		scanline := make([]byte, 1+size*3)
		pos := 1
		for i := range len(pattern) {
			if pattern[i] == '#' {
				for range block {
					scanline[pos] = byte(r)
					scanline[pos+1] = byte(g)
					scanline[pos+2] = byte(b)
					pos += 3
				}
			} else {
				pos += block * 3
			}
		}
		for range block {
			raw = append(raw, scanline...)
		}
	}
	return encodeRawPNG(size, size, 2, raw, zlib.BestCompression), nil
}

func cmdSetSplashIcon(args []string, cio cmdIO) error {
	if len(args) != 2 {
		return usageError("Usage: omarchy-theme-set-splash-icon <accent> <output>")
	}
	accentHex := strings.ToLower(strings.TrimPrefix(args[0], "#"))
	if !reLowerHex6.MatchString(accentHex) {
		return fmt.Errorf("omarchy-theme-set-splash-icon: expected six hex digits, got '%s'", args[0])
	}
	pathEnv := os.Getenv("PATH")
	var env []string
	if os.Geteuid() == 0 {
		pathEnv = trustedRootPath
		env = replaceEnv(os.Environ(), "PATH", trustedRootPath)
	}
	pngData, err := renderSplashIconPNG(accentHex, pathEnv, env, cio)
	if err != nil {
		return err
	}
	return os.WriteFile(args[1], pngData, 0o644)
}

// ensureDirOwnership creates dir if missing, enforces uid:gid ownership and
// mode, and propagates any failure before files are published into dir.
func ensureDirOwnership(dir string, uid, gid int, mode os.FileMode) error {
	if err := os.MkdirAll(dir, mode); err != nil {
		return err
	}
	if err := os.Chown(dir, uid, gid); err != nil {
		return err
	}
	return os.Chmod(dir, mode)
}

func cmdSetSplashColors(args []string, cio cmdIO) error {
	if len(args) != 4 {
		return usageError("Usage: omarchy-theme-set-splash-colors <background> <foreground> <accent> <error>")
	}
	for _, c := range args {
		if !reLowerHex6.MatchString(c) {
			return fmt.Errorf("omarchy-theme-set-splash-colors: expected six lowercase hex digits, got '%s'", c)
		}
	}

	const packagedPath = "/usr/bin/omarchy-theme-set-splash-colors"
	const systemDir = "/var/lib/omarchy/login"
	const credential = "loader/credentials/omarchy-splash.cred"

	if os.Geteuid() != 0 {
		useSudo := isTerminal(cio.stdinFile())
		if !useSudo {
			sudoCheckArgs := append([]string{"-n", "-l", "-l", packagedPath}, args...)
			if out, err := exec.Command("sudo", sudoCheckArgs...).Output(); err == nil && strings.Contains(string(out), "!authenticate") {
				useSudo = true
			}
		}
		escalator := "pkexec"
		if useSudo {
			escalator = "sudo"
		}
		execArgs := append([]string{packagedPath}, args...)
		cmd := exec.Command(escalator, execArgs...)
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

	// Never mutate process-wide os.Setenv("PATH", ...): resolve every child
	// command explicitly against trustedRootPath and pass it via Cmd.Env.
	rootEnv := replaceEnv(os.Environ(), "PATH", trustedRootPath)
	rootCmd := func(name string, cmdArgs ...string) *exec.Cmd {
		return execInPath(trustedRootPath, rootEnv, name, cmdArgs...)
	}

	colorsText := fmt.Sprintf("background=#%s\nforeground=#%s\naccent=#%s\nerror=#%s\n", args[0], args[1], args[2], args[3])
	failed := false

	// Write ESP credentials for managed boot backends.
	var backends []string
	if out, err := rootCmd("omarchy-boot-backend", "--managed").Output(); err == nil {
		for line := range strings.Lines(string(out)) {
			if b := strings.TrimSpace(line); b != "" {
				backends = append(backends, b)
			}
		}
	}
	if len(backends) == 0 {
		backends = []string{"none"}
	}
	const limineConf = "/etc/default/limine"
	// The unlock screen's picture, which omarchy-theme-set-splash-picture checked
	// and left here, or none. One that can't be read stops here, with the ESP and
	// the saved colors as they were.
	picture, err := os.ReadFile(filepath.Join(systemDir, "unlock-picture"))
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return fmt.Errorf("omarchy-theme-set-splash-colors: %w", err)
	}
	if !writeESPCredentials(backends, limineConf, credential, colorsText, picture, rootCmd, cio.stderr) {
		failed = true
	}

	// Enforce root:root 0755 ownership before publishing login files.
	if err := ensureDirOwnership(systemDir, 0, 0, 0o755); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set-splash-colors: cannot prepare %s: %v\n", systemDir, err)
		return exitError(1)
	}

	// Publish shutdown icon atomically beside login colors.
	shutdownDest := filepath.Join(systemDir, "shutdown.png")
	if err := publishShutdownIcon(args[2], shutdownDest, trustedRootPath, rootEnv, cio); err != nil {
		fmt.Fprintf(cio.stderr, "omarchy-theme-set-splash-colors: cannot write %s\n", shutdownDest)
		failed = true
	}

	if failed {
		colorsText += "# The boot splash or shutdown copy did not take these colors.\n"
	}
	if err := atomicWriteFile(filepath.Join(systemDir, "colors"), []byte(colorsText), 0o644, true); err != nil {
		failed = true
	}
	if failed {
		return exitError(1)
	}
	return nil
}

func publishShutdownIcon(accent, dest, pathEnv string, env []string, cio cmdIO) error {
	return atomicPublishFile(dest, 0o644, true, func(tmp *os.File) error {
		tmpName := tmp.Name()
		if err := tmp.Close(); err != nil {
			return err
		}
		return runOrSelfIn("omarchy-theme-set-splash-icon", pathEnv, env, []string{accent, tmpName}, cmdSetSplashIcon, cio)
	})
}

var (
	reLimineDQ   = regexp.MustCompile(`^ESP_PATH="([^"]*)"`)
	reLimineSQ   = regexp.MustCompile(`^ESP_PATH='([^']*)'`)
	reLimineBare = regexp.MustCompile(`^ESP_PATH=([^"'#\s]*)`)
)

func writeESPCredentials(backends []string, limineConf, credential, colorsText string, picture []byte, mkCmd func(string, ...string) *exec.Cmd, stderr io.Writer) bool {
	ok := true
	seenESPs := map[string]bool{}
	for _, backend := range backends {
		esp := resolveESPWith(backend, limineConf, mkCmd)
		if esp == "" {
			fmt.Fprintln(stderr, "omarchy-theme-set-splash-colors: which partition holds the boot images can't be told (omarchy-boot-partitions)")
			ok = false
			continue
		}
		if seenESPs[esp] {
			continue
		}
		seenESPs[esp] = true
		out, _ := mkCmd("stat", "-f", "-c", "%T", esp).Output()
		if strings.TrimSpace(string(out)) == "msdos" {
			dest := filepath.Join(esp, credential)
			if err := os.MkdirAll(filepath.Dir(dest), 0o755); err != nil || atomicWriteFile(dest, []byte(colorsText), 0o644, false) != nil {
				fmt.Fprintf(stderr, "omarchy-theme-set-splash-colors: cannot write %s\n", dest)
				ok = false
			}
			dest = strings.TrimSuffix(dest, ".cred") + "-picture.cred"
			if err := writeOrRemove(dest, picture); err != nil {
				fmt.Fprintf(stderr, "omarchy-theme-set-splash-colors: cannot write %s\n", dest)
				ok = false
			}
		} else if backend == "systemd-boot" || isRegularFile(limineConf) {
			fmt.Fprintf(stderr, "omarchy-theme-set-splash-colors: the ESP at %s is not mounted\n", esp)
			ok = false
		}
	}
	return ok
}

func resolveESP(backend, limineConf string) string {
	return resolveESPWith(backend, limineConf, exec.Command)
}

func resolveESPWith(backend, limineConf string, mkCmd func(string, ...string) *exec.Cmd) string {
	if backend == "systemd-boot" {
		out, err := mkCmd("omarchy-boot-partitions").Output()
		if err != nil {
			return ""
		}
		_, boot, _ := strings.Cut(strings.TrimSpace(string(out)), "\t")
		return boot
	}
	esp := "/boot"
	if data, err := os.ReadFile(limineConf); err == nil {
		var configured string
		for line := range strings.Lines(string(data)) {
			line = strings.TrimRight(line, "\r\n")
			if m := reLimineDQ.FindStringSubmatch(line); m != nil {
				configured = m[1]
			} else if m := reLimineSQ.FindStringSubmatch(line); m != nil {
				configured = m[1]
			} else if m := reLimineBare.FindStringSubmatch(line); m != nil {
				configured = m[1]
			}
		}
		if configured != "" {
			esp = configured
		}
	}
	return esp
}
