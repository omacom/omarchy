package main

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"time"
)

const keptShots = 20

// shotOptions is what to capture. Without any, it is the agent's window, or in the foreground the focused monitor.
type shotOptions struct {
	window          *string // empty for the one that a command without --window means
	monitor, region string
	crop            *string // a region within the window
	scale           float64 // image pixels for each of the desktop's
	jpeg            bool
	out             string
}

// photographed is the window in a screenshot, as it was then.
type photographed struct {
	Address string `json:"address"`
	Pid     int    `json:"pid"`
	area
	Workspace string `json:"workspace"`
}

// shotMap is kept beside a screenshot, so a point in the image can be clicked on the desktop.
type shotMap struct {
	Box     area         `json:"box"`
	Image   size         `json:"image"`
	Target  photographed `json:"target"`
	Desktop string       `json:"desktop"`
}

type size struct {
	Width  int `json:"width"`
	Height int `json:"height"`
}

func (w *window) box() area { return area{w.X, w.Y, w.Width, w.Height} }

func (w *window) photographed() photographed {
	return photographed{w.Address, w.Pid, w.box(), w.Workspace}
}

func (a area) holds(x, y float64) bool {
	return float64(a.X) <= x && x < float64(a.X+a.Width) && float64(a.Y) <= y && y < float64(a.Y+a.Height)
}

func (a area) within(o area) bool {
	return o.X <= a.X && o.Y <= a.Y && a.X+a.Width <= o.X+o.Width && a.Y+a.Height <= o.Y+o.Height
}

func parseRegion(text string) (area, error) {
	parts := strings.Split(strings.NewReplacer(" ", ",", "x", ",").Replace(text), ",")
	var at [4]float64
	wrong := len(parts) != 4
	for i := 0; i < 4 && !wrong; i++ {
		var err error
		at[i], err = strconv.ParseFloat(parts[i], 64)
		wrong = err != nil
	}
	if wrong {
		return area{}, usage("%q is not a region: write it as X,Y,W,H in desktop coordinates", text)
	}
	if sum := at[0] + at[1] + at[2] + at[3]; math.IsNaN(sum) || math.IsInf(sum, 0) || at[2] <= 0 || at[3] <= 0 {
		return area{}, usage("A region needs finite numbers and a positive width and height")
	}
	whole := func(n float64) int { return int(math.RoundToEven(n)) }
	a := area{whole(at[0]), whole(at[1]), whole(at[2]), whole(at[3])}
	if a.Width < 1 || a.Height < 1 {
		return area{}, usage("A region needs to be at least one pixel wide and tall")
	}
	return a, nil
}

// imageSize is what a PNG or JPEG says of itself first.
func imageSize(path string) (size, error) {
	f, err := os.Open(path)
	if err != nil {
		return size{}, err
	}
	defer f.Close()
	head, err := io.ReadAll(io.LimitReader(f, 64*1024))
	if err != nil {
		return size{}, err
	}
	at := func(i, bytes int) (n int) {
		for _, b := range head[i : i+bytes] {
			n = n<<8 | int(b)
		}
		return n
	}
	if strings.HasPrefix(string(head), "\x89PNG\r\n\x1a\n") && len(head) >= 24 {
		return size{at(16, 4), at(20, 4)}, nil
	}
	for i := 2; i+9 < len(head); { // from one part of a JPEG to the next, until the frame's
		marker := head[i+1]
		switch {
		case head[i] != 0xFF:
			i++
		case marker >= 0xC0 && marker <= 0xCF && marker != 0xC4 && marker != 0xC8 && marker != 0xCC:
			return size{at(i+7, 2), at(i+5, 2)}, nil
		default:
			i += 2 + at(i+2, 2)
		}
	}
	return size{}, fail("Cannot read the size of %s", path)
}

// nextShot is a new file for a screenshot. Only the latest are kept.
func nextShot(suffix string) (string, error) {
	dir, err := runtimeDir()
	if err != nil {
		return "", err
	}
	var shots []string
	entries, _ := os.ReadDir(dir) // by name, and so by age
	for _, e := range entries {
		if shotName.MatchString(e.Name()) {
			shots = append(shots, filepath.Join(dir, e.Name()))
		}
	}
	for _, old := range shots[:max(0, len(shots)-keptShots+1)] {
		os.Remove(old)
		os.Remove(mapOf(old))
	}
	now := time.Now()
	return filepath.Join(dir, fmt.Sprintf("screenshot-%s-%06d.%s", now.Format("20060102-150405"), now.Nanosecond()/1000, suffix)), nil
}

var shotName = regexp.MustCompile(`^screenshot-[\d-]+\.(png|jpg)$`)

func mapOf(shot string) string { return strings.TrimSuffix(shot, filepath.Ext(shot)) + ".map" }

// covered is a window over this box now, on the screen.
func covered(w *window, box area) (*window, error) {
	all, err := windows()
	if err != nil {
		return nil, err
	}
	return covering(w, box, w.Focused, all), nil
}

func screenshot(o shotOptions) (object, error) {
	given := 0
	for _, is := range []bool{o.window != nil, o.monitor != "", o.region != ""} {
		if is {
			given++
		}
	}
	if given > 1 {
		return nil, usage("Pass at most one of --window, --monitor and --region")
	}
	if o.crop != nil && (o.monitor != "" || o.region != "") {
		return nil, usage("--crop is a region within a window")
	}
	if (o.monitor != "" || o.region != "") && !foreground && !ownDesktop {
		return nil, usage("--monitor and --region show the person's screen, which takes --foreground")
	}
	if !(o.scale > 0 && o.scale <= 4) {
		return nil, usage("--scale must be a number above 0 and at most 4")
	}
	if o.window == nil && (o.crop != nil || given == 0 && !foreground) {
		o.window = new(string)
	}
	args, suffix := []string{"grim", "-t", "png", "-s", strconv.FormatFloat(o.scale, 'g', 6, 64)}, "png"
	if o.jpeg {
		args, suffix = append(args, "-q", "85"), "jpg"
		args[2] = "jpeg"
	}
	path, err := o.out, error(nil)
	if path == "" {
		path, err = nextShot(suffix)
	} else if rest, is := strings.CutPrefix(path, "~/"); is {
		path = filepath.Join(os.Getenv("HOME"), rest)
	}
	if err != nil {
		return nil, err
	}
	grim := func(what ...string) error {
		_, err := output(10*time.Second, "", append(append(args[:len(args):len(args)], what...), path)...)
		if errors.Is(err, context.DeadlineExceeded) {
			return fail("grim did not return: the display is probably asleep")
		}
		if err != nil {
			return fail("grim failed: %v", err)
		}
		return nil
	}
	grimBox := func(b area) error { return grim("-g", fmt.Sprintf("%d,%d %dx%d", b.X, b.Y, b.Width, b.Height)) }

	told := object{"path": path}
	var box area
	var target *window
	switch {
	case o.window != nil:
		if target, err = findWindow(*o.window); err != nil {
			return nil, err
		}
		box, err = shootWindow(target, o, path, told, grim, grimBox)
	case o.region != "":
		if box, err = parseRegion(o.region); err == nil {
			err = grimBox(box)
		}
	default:
		var m *monitor
		if m, err = monitorToShoot(o.monitor); err != nil {
			return nil, err
		}
		told["monitor"], box = m.Name, m.box()
		err = grim("-o", m.Name)
	}
	if err != nil {
		return nil, err
	}
	image, err := imageSize(path)
	if err != nil {
		return nil, err
	}
	told["x"], told["y"], told["width"], told["height"], told["image"] = box.X, box.Y, box.Width, box.Height, image
	told["scale"] = o.scale
	if box.Width > 0 {
		told["scale"], _ = strconv.ParseFloat(strconv.FormatFloat(float64(image.Width)/float64(box.Width), 'f', 4, 64), 64)
	}
	if target != nil && o.out == "" && target.Visible && told["note"] == nil {
		saved := shotMap{box, image, target.photographed(), os.Getenv("HYPRLAND_INSTANCE_SIGNATURE")}
		if err := replaceFile(mapOf(path), plain(saved)); err != nil {
			return nil, err
		}
		told["click_at"] = true
	}
	return told, nil
}

func monitorToShoot(name string) (*monitor, error) {
	all, err := monitors()
	if err != nil {
		return nil, err
	}
	names := []string{}
	for _, m := range all {
		if name == m.Name || name == "" && m.Focused {
			return m, nil
		}
		names = append(names, m.Name)
	}
	if name != "" {
		return nil, notFound("No monitor is called %s", name).with(object{"candidates": names})
	}
	if len(all) == 0 {
		return nil, notFound("There is no monitor to capture").with(object{"candidates": names})
	}
	return all[0], nil
}

// shootWindow captures a window, or a part of it, and returns which part of the desktop that is.
func shootWindow(w *window, o shotOptions, path string, told object, grim func(...string) error, grimBox func(area) error) (area, error) {
	box, source := w.box(), "window"
	var above *window
	screen := func() (err error) {
		if above, err = covered(w, box); err == nil {
			source, err = "screen", grimBox(box)
		}
		if err != nil {
			return err
		}
		if now, err := windowAt(w.Address); err != nil || now == nil || !now.Visible || now.box() != w.box() { // then it is of something else
			os.Remove(path)
			return first(err, fail("%s moved or left the screen while it was captured", w.Class))
		}
		return nil
	}
	var notes []string
	if o.crop != nil {
		part, err := parseRegion(*o.crop)
		if err != nil {
			return box, err
		}
		if !part.within(area{0, 0, w.Width, w.Height}) {
			return box, usage("--crop must fit inside the window")
		}
		if !w.Visible {
			return box, fail("Show the window before capturing a region of it")
		}
		box = area{w.X + part.X, w.Y + part.Y, part.Width, part.Height}
		if err := screen(); err != nil {
			return box, err
		}
	} else if w.StableID == "" || grim("-T", w.StableID) != nil {
		if !w.Visible {
			return box, fail("Cannot capture %s: it is not on screen and grim cannot capture it alone", w.Address)
		}
		if err := screen(); err != nil {
			return box, err
		}
	} else {
		image, err := imageSize(path)
		if err != nil {
			return box, err
		}
		// Some apps draw a shadow around their window, which a window capture includes: then the image is not the window's box,
		// and the screen, when it is showing, is the honest picture. grim gives a window at the requested scale, or in buffer
		// pixels on a scaled monitor.
		fits := func(scale float64) bool {
			return math.Abs(float64(image.Width)-float64(box.Width)*scale) <= 1.5 && math.Abs(float64(image.Height)-float64(box.Height)*scale) <= 1.5
		}
		if !fits(o.scale) && !fits(o.scale*w.Scale) {
			if !w.Visible {
				notes = append(notes, "The image includes the window's shadow, so it maps to desktop coordinates only roughly.")
			} else if err := screen(); err != nil {
				return box, err
			}
		}
	}
	if source == "screen" {
		if above == nil { // it may have come up meanwhile
			var err error
			if above, err = covered(w, box); err != nil {
				return box, err
			}
		}
		if above != nil {
			told["covered_by"] = above.seen()
			notes = append(notes, fmt.Sprintf("Part of this is %s, which covers the window on screen.", above))
		}
	}
	told["window"], told["source"] = w.seen(), source
	if !w.Visible && w.Workspace != agentWorkspace() {
		// A window on a hidden workspace is not redrawn, so grim gets the last frame it drew; the agent's own are.
		notes = append([]string{"The window is not on screen: this is how it last looked, which may be out of date."}, notes...)
	}
	if notes != nil {
		told["note"] = strings.Join(notes, " ")
	}
	return box, nil
}

var hexAddress = regexp.MustCompile(`^0x[\da-fA-F]+$`)

// imagePoint is where a point of a recent window screenshot is on the desktop, and the window it was taken of.
func imagePoint(path string, x, y float64) (atX, atY float64, of *photographed, err error) {
	dir, err := runtimeDir()
	if err != nil {
		return 0, 0, nil, err
	}
	if at, err := os.Lstat(path); err != nil || !at.Mode().IsRegular() || filepath.Dir(path) != dir || !shotName.MatchString(filepath.Base(path)) {
		return 0, 0, nil, usage("Use the path of a recent window screenshot returned by omarchy agent computer screenshot")
	}
	var m shotMap
	said, err := os.ReadFile(mapOf(path))
	if err == nil {
		err = json.Unmarshal(said, &m)
	}
	image, wrong := imageSize(path)
	if first(err, wrong) != nil || min(m.Box.Width, m.Box.Height, m.Image.Width, m.Image.Height) < 1 || m.Image != image ||
		!m.Box.within(m.Target.area) || !hexAddress.MatchString(m.Target.Address) {
		return 0, 0, nil, notFound("That screenshot has no reliable window coordinates. Take a new window screenshot")
	}
	if m.Desktop != os.Getenv("HYPRLAND_INSTANCE_SIGNATURE") {
		return 0, 0, nil, notFound("That screenshot belongs to another desktop")
	}
	if !(x >= 0 && x <= float64(image.Width-1) && y >= 0 && y <= float64(image.Height-1)) {
		return 0, 0, nil, usage("Give a point inside the screenshot, measured from its top left")
	}
	atX = float64(m.Box.X) + (x+0.5)*float64(m.Box.Width)/float64(image.Width)
	atY = float64(m.Box.Y) + (y+0.5)*float64(m.Box.Height)/float64(image.Height)
	return atX, atY, &m.Target, nil
}

// guardImagePoint refuses a click where the window is no longer as it was photographed.
func guardImagePoint(was *photographed, x, y float64) error {
	w, err := findWindow(was.Address)
	if err != nil {
		return err
	}
	if err := mayAct(w); err != nil {
		return err
	}
	if !w.Visible || w.photographed() != *was || !w.box().holds(x, y) {
		return fail("The photographed window moved, closed, or changed size. Take a new screenshot")
	}
	above, err := covered(w, area{int(math.Floor(x)), int(math.Floor(y)), 1, 1})
	if err == nil && above != nil {
		err = fail("A different window now covers that point")
	}
	return err
}
