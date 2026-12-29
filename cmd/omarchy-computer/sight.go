package main

import (
	"bytes"
	"cmp"
	_ "embed"
	"encoding/base64"
	"fmt"
	"image"
	"image/color"
	"image/draw"
	"image/jpeg"
	"os"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/commitment"
	"omarchy-computer/rx"
)

//go:embed sight.txt
var sightPrompt string

var sightStep = rx.New(`(?i)^\s*(click|double|type|scroll)\b\s*:?\s*(?:(\d+)[\s,]+(\d+)\s*)?(.*?)\s*$`)

// longestSide of a picture, in pixels, is what a model reads small text in without it taking long.
const longestSide = 1600

// sightPilot works in a window whose app lists no controls, by pictures of it.
type sightPilot struct {
	*deskPilot
	shot  string
	image size
}

// bySight goes on by pictures where the window lists nothing to work with and the model can see.
func (w *deskPilot) bySight() error {
	if len(w.entries.order) > 0 || !w.model.sees() {
		return nil
	}
	v := &sightPilot{deskPilot: w}
	w.hands = v
	w.place, w.pilot.known, w.same = "", nil, false // a place in a picture is nowhere the next time
	w.messages = []said{{Role: "system", Content: strings.TrimSuffix(sightPrompt, "\n")}, {Role: "user", Content: "goal: " + w.goal}}
	err := v.see()
	w.messages[1].image, w.picture = w.picture, ""
	return err
}

// see takes the picture that goes with what is told next.
func (v *sightPilot) see() error {
	scale := 1.0
	if all, err := windows(); err == nil {
		if on, err := windowNamed(all, v.window); err == nil {
			scale = min(1, longestSide/float64(max(on.Width, on.Height, 1)))
		}
	}
	d, err := v.command("screenshot", "--window", v.window, "--jpeg", "--scale", strconv.FormatFloat(scale, 'f', 4, 64))
	if err != nil {
		return err
	}
	told := d.told.(object)
	v.shot, v.image = told["path"].(string), told["image"].(size)
	picture, err := os.ReadFile(v.shot)
	v.picture = asPicture(picture)
	return err
}

func (v *sightPilot) now() string {
	if err := v.see(); err != nil {
		return err.Error()
	}
	return "the window now"
}

func (v *sightPilot) parse(line string) *step {
	match := sightStep.Find(line)
	if match == nil {
		if s := parseStep(line); s != nil && s.is("done", "ask", "key") {
			return s
		}
		return nil
	}
	s := &step{verb: strings.ToLower(match[1])}
	what, err := unquoted(match[4])
	s.text = &what
	x, _ := strconv.Atoi(match[2])
	y, _ := strconv.Atoi(match[3])
	s.at = [2]int{x, y}
	switch {
	case err != nil:
		s.err = err.Error()
	case s.is("click", "double") && (match[2] == "" || what == "" || max(x, y) > 1000):
		s.err = fmt.Sprintf(`Write %s X Y "what it says", with X and Y from 0 to 1000`, s.verb)
	case s.verb == "type" && match[2] != "": // a text that begins with numbers
		what = strings.TrimSpace(match[2] + line[strings.Index(line, match[2])+len(match[2]):])
	case s.verb == "scroll" && match[2] == "":
		if n, err := strconv.Atoi(what); err != nil || n == 0 || max(n, -n) > 100 {
			s.err = "Write scroll and how far, such as scroll 5"
		}
	}
	return s
}

// asksFirst is whether what a label says, or leaves unsaid, is the person's to decide.
func asksFirst(what string) bool {
	return what == "" || commitment.Bare(what) || commitment.Consequence(what, nil) != ""
}

// around is the part of the picture that a click there would land in.
func (v *sightPilot) around(x, y int) *image.RGBA {
	file, err := os.Open(v.shot)
	if err != nil {
		return nil
	}
	defer file.Close()
	whole, err := jpeg.Decode(file)
	if err != nil {
		return nil
	}
	around := image.Rect(x-120, y-30, x+120, y+30).Intersect(whole.Bounds())
	part := image.NewRGBA(around)
	draw.Draw(part, around, whole, around.Min, draw.Src)
	return part
}

// differ is whether two pictures show something else, and not only a cursor that blinks or a light that changed.
func differ(a, b *image.RGBA) bool {
	if a == nil || b == nil || a.Rect != b.Rect {
		return true
	}
	other := 0
	for i := 0; i < len(a.Pix); i += 4 {
		if d := int(a.Pix[i+1]) - int(b.Pix[i+1]); max(d, -d) > 48 {
			other++
		}
	}
	return other*4*25 > len(a.Pix) // one pixel in 25
}

// reads is what stands where a click would land, as a look at that alone tells it: the click may be aimed beside what it is
// meant for. Nothing where it cannot be told.
func (v *sightPilot) reads(x, y int) string {
	part := v.around(x, y)
	if part == nil {
		return ""
	}
	for i := -7; i <= 7; i++ { // a cross where it lands
		part.Set(x+i, y, color.RGBA{255, 0, 0, 255})
		part.Set(x, y+i, color.RGBA{255, 0, 0, 255})
	}
	var small bytes.Buffer
	jpeg.Encode(&small, part, nil)
	what := ""
	for line, err := range v.model.lines([]said{{"user", "A click lands on the red cross. Which button, field or thing is under it? Answer with its words alone, or with what it shows.", asPicture(small.Bytes())}}) {
		if err != nil {
			return ""
		}
		what += line
	}
	return strings.TrimSpace(what)
}

func asPicture(shot []byte) string {
	return "data:image/jpeg;base64," + base64.StdEncoding.EncodeToString(shot)
}

func (v *sightPilot) do(s *step) (string, certainty, error) {
	var err error
	switch {
	case s.err != "":
		err = fail("%s", s.err)
	case s.is("click", "double"):
		x, y := s.at[0]*v.image.Width/1000, s.at[1]*v.image.Height/1000
		was, read := v.around(x, y), v.reads(x, y)
		if read == "" || asksFirst(read) || asksFirst(s.said()) {
			what := cmp.Or(read, s.said()+"?") // what it says there, for the person to judge by
			v.say("  waiting for your approval on the desktop")
			if _, err = (&confirmation{requested: true}).check(request{label: what}); err != nil {
				break
			}
		}
		if err = v.see(); err != nil {
			break
		}
		if differ(was, v.around(x, y)) { // while the model or the person thought
			err = fail("what is there changed meanwhile: look at the window again")
			break
		}
		args := []string{strconv.Itoa(x), strconv.Itoa(y), "--shot", v.shot}
		if s.verb == "double" {
			args = append(args, "--double")
		}
		_, err = v.act("click-at", args...)
	case s.verb == "type":
		_, err = v.act("type", "--window", v.window, "--", s.said())
	case s.verb == "scroll":
		var all []*window
		var on *window
		if all, err = windows(); err != nil {
			break
		}
		if on, err = windowNamed(all, v.window); err != nil {
			break
		}
		_, err = v.act("scroll", s.said(), strconv.Itoa(on.X+on.Width/2), strconv.Itoa(on.Y+on.Height/2))
	case s.verb == "key":
		for _, combo := range combos(s.said()) {
			if _, err = v.key(combo); err != nil {
				break
			}
		}
	}
	if err != nil && failed(err).declined {
		return "", look, err
	}
	time.Sleep(250 * time.Millisecond) // what an app draws itself says not when it is done
	if seen := v.see(); err == nil {
		err = seen
	}
	return "done, and the window is now as shown", look, err
}
