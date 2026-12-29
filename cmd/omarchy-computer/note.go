package main

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"os"
	"os/exec"
	"reflect"
	"slices"
	"time"

	"omarchy-computer/atspi"
)

// A note points at a control on the person's screen with a few words, and stays until cleared. The shell draws it, and runs
// followNote for as long as it is up, which says where the control is now. A note goes when its window or the shell does, and
// is not drawn while its control is scrolled away, covered or on another workspace, so it never points at something else.

const (
	longestNote = 200
	noteGone    = 30 * time.Second       // after which a control that was removed is not waited for any more
	noteEvery   = 150 * time.Millisecond // an app tells of a control that moved by scrolling in no event, so it is asked
)

func tellNote(words ...string) (string, error) {
	said, err := output(5*time.Second, "", append([]string{"omarchy-shell", "agent-note"}, words...)...)
	var ended *exec.ExitError
	var complaint *failure
	switch {
	case err == nil:
		return said, nil
	case errors.As(err, &complaint):
		return "", fail("The Omarchy shell could not do that: %s", cut(complaint.message, 200))
	case errors.As(err, &ended) && !errors.Is(err, context.DeadlineExceeded):
		return "", fail("The Omarchy shell could not do that: %v", ended)
	}
	return "", fail("The Omarchy shell did not answer, so no note was changed")
}

func clearNotes() (object, error) {
	said, err := tellNote("clear")
	if err != nil {
		return nil, err
	}
	return object{"cleared": said == "cleared"}, nil
}

func pointNote(control aimedAt, note string) (object, error) {
	note = words(note)
	if note == "" {
		return nil, usage("Give a few words to show beside the control")
	}
	if n := len([]rune(note)); n > longestNote {
		return nil, usage("A note is at most %d characters, and this one has %d", longestNote, n)
	}
	foreground = true // a note is always on the person's screen
	found, err := control.find()
	if err != nil {
		return nil, err
	}
	pointed := found.describe(found.it)
	if found.place(pointed); pointed.spot == nil {
		return nil, fail("%q does not say where it is, so nothing can point at it", pointed.Name)
	}
	f := follow(found.pane, found.it)
	seen, _, err := f.seen()
	if err != nil {
		return nil, err
	}
	said, err := tellNote("show", plain(object{"note": note, "follow": f.ref}))
	if err != nil {
		return nil, err
	}
	if said != "ok" {
		return nil, fail("The Omarchy shell refused the note")
	}
	told := object{"pointed": pointed, "note_text": note, "shown": seen != nil}
	if seen == nil {
		told["note"] = "It is scrolled away, covered or on another workspace now: the note shows once the control does"
	}
	return told, nil
}

// noteReference is what the shell hands back, to find the control again.
type noteReference struct {
	Window   string   `json:"window"`
	StableID string   `json:"stable_id"`
	Path     []int    `json:"path"`
	Role     string   `json:"role"`
	Name     string   `json:"name"`
	Rows     []string `json:"rows"` // what tells it from others of its name
}

// followed is a control that a note is on.
type followed struct {
	*pane
	it  *item
	ref noteReference
}

func follow(p *pane, it *item) *followed {
	f := &followed{pane: p, it: it}
	f.freshen()
	f.ref = noteReference{p.window.Address, p.window.StableID, it.path, it.Role, it.label(), f.rows()}
	return f
}

// followAgain is the control a reference was made for, or nil when something else is in its place.
func followAgain(ref noteReference) (*followed, error) {
	w, err := findWindow(ref.Window)
	if err != nil || w.StableID != ref.StableID {
		return nil, err
	}
	bus, _, err := accessibility()
	if err != nil {
		return nil, err
	}
	// Only the way to the control is read, as this may be asked each second.
	p := &pane{bus: bus, window: w, app: appOf(bus, w.Pid, 300*time.Millisecond), pages: map[*item]float64{}}
	if p.app.None() {
		return nil, notFound("%s is not on the accessibility bus. %s", w, silentHint(w))
	}
	if err := p.findFrame(); err != nil {
		return nil, err
	}
	p.measure()
	it := p.frame
	for _, place := range ref.Path {
		node := bus.Load(bus.Nth(it.Ref, []int{place}))[0]
		if node == nil {
			return nil, nil
		}
		it = &item{Node: node, up: it, path: append(slices.Clip(it.path), place)}
	}
	if f := follow(p, it); reflect.DeepEqual(f.ref, ref) {
		return f, nil
	}
	return nil, nil
}

// above is what the control sits in, the innermost first, without the window's own frame.
func (f *followed) above() (all []*item) {
	for up := f.it.up; up != nil && up.up != nil; up = up.up {
		all = append(all, up)
	}
	return all
}

// freshen reads the control and what it sits in anew: a list reuses its rows for other items as it scrolls. It is false
// where one of them is gone.
func (f *followed) freshen() bool {
	chain := append([]*item{f.it}, f.above()...)
	for i, node := range f.bus.Load(refsOf(chain)) {
		if node == nil {
			return false
		}
		chain[i].Node, chain[i].row = node, nil
	}
	for _, up := range chain[1:] {
		if up.Role == "combo box" && up == f.it.up {
			f.reread(up, 4) // which name a field without a name of its own
		} else if rowRoles[up.Role] && up.label() == "" {
			f.reread(up, 40)
		}
	}
	return true
}

func (f *followed) rows() []string {
	rows := []string{}
	for _, up := range f.above() {
		if rowRoles[up.Role] {
			rows = append(rows, up.rowLabel())
		}
	}
	return rows
}

// reread reads what is in an item anew, about as much as a row is named by.
func (p *pane) reread(top *item, most int) {
	all := []*item{top}
	top.below = nil
	for level := all; len(level) > 0 && len(all) < most; {
		nodes := make([]*atspi.Node, len(level))
		for i, it := range level {
			nodes[i] = it.Node
		}
		var made []*item
		var refs []atspi.Ref
		for i, below := range p.bus.Below(nodes, 12) {
			for _, ref := range below {
				made, refs = append(made, &item{up: level[i]}), append(refs, ref)
			}
		}
		level = nil
		for i, node := range p.bus.Load(refs) {
			if node != nil {
				made[i].Node = node
				made[i].up.below = append(made[i].up.below, made[i])
				level = append(level, made[i])
			}
		}
		all = append(all, level...)
	}
	p.fill(all[1:])
}

// shownPart is what can be seen of a control, on its monitor.
type shownPart struct {
	Monitor string `json:"monitor"`
	area
}

// seen is nil while the control cannot be seen, and away is whether that is as its window is on another workspace.
func (f *followed) seen() (part *shownPart, away bool, err error) {
	all, err := windows()
	if err != nil {
		return nil, false, err
	}
	w := at(all, f.window.Address)
	if w == nil {
		return nil, false, fail("The window closed")
	}
	if !w.Visible {
		return nil, true, nil
	}
	resized := w.Width != f.window.Width || w.Height != f.window.Height || w.Scale != f.window.Scale
	if f.window = w; resized {
		clear(f.pages)
		f.measure()
	}
	if !f.freshen() || !f.it.shows() || f.it.label() != f.ref.Name || !slices.Equal(f.rows(), f.ref.Rows) {
		return nil, false, nil
	}
	control, around := &element{it: f.it}, []*element{}
	for _, up := range f.above() {
		around = append(around, &element{it: up})
	}
	if f.place(append(around, control)...); control.spot == nil {
		return nil, false, nil
	}
	boxes := []area{w.box()}
	for _, e := range around {
		if e.spot == nil {
			continue
		}
		// A fixed control can show even when its web container is entirely outside the window.
		if e.it.page() != nil {
			if part := visiblePart(e.area, boxes[:1]); part.Width <= 0 || part.Height <= 0 {
				continue
			}
		}
		boxes = append(boxes, e.area)
	}
	shown := visiblePart(control.area, boxes)
	x, y := control.Center.X, control.Center.Y
	if !shown.holds(float64(x), float64(y)) || covering(w, area{x, y, 1, 1}, w.Focused, all) != nil {
		return nil, false, nil
	}
	screens, err := monitors()
	for _, m := range screens {
		if box := m.box(); box.holds(float64(x), float64(y)) {
			shown.X, shown.Y = shown.X-box.X, shown.Y-box.Y
			return &shownPart{m.Name, shown}, false, nil
		}
	}
	return nil, false, err
}

// visiblePart is a box without what those around it cut off, which some apps still call showing once it is scrolled away.
func visiblePart(box area, around []area) area {
	left, top, right, bottom := box.X, box.Y, box.X+box.Width, box.Y+box.Height
	for _, a := range around {
		left, top = max(left, a.X), max(top, a.Y)
		right, bottom = min(right, a.X+a.Width), min(bottom, a.Y+a.Height)
	}
	return area{left, top, right - left, bottom - top}
}

// noteTarget is a control being followed, as followNote needs it.
type noteTarget interface {
	alive() bool
	seen() (part *shownPart, away bool, err error)
}

func (f *followed) alive() bool { return f.bus.Load([]atspi.Ref{f.it.Ref})[0] != nil }

// followNote prints where the control is, a line whenever that changes, until its window closes or the shell stops this.
func followNote(reference string, out io.Writer) error {
	var ref noteReference
	if err := json.Unmarshal([]byte(reference), &ref); err != nil {
		return usage("That is not a note to follow: %v", err)
	}
	foreground = true
	return followUntilGone(out, noteGone, func() (noteTarget, error) {
		f, err := followAgain(ref)
		if f == nil {
			return nil, err
		}
		return f, err
	})
}

func followUntilGone(out io.Writer, gone time.Duration, find func() (noteTarget, error)) error {
	parent, said := os.Getppid(), "nothing yet"
	target, err := find()
	if err != nil {
		return err
	}
	seen := time.Now()
	looked := seen
	var events net.Conn
	defer func() {
		if events != nil {
			events.Close()
		}
	}()
	for os.Getppid() == parent && time.Since(seen) < gone {
		if target != nil && !target.alive() {
			target = nil
		}
		if target == nil && time.Since(looked) >= time.Second { // the app may have drawn it anew, in the same place
			if target, err = find(); err != nil {
				return err
			}
			looked = time.Now()
		}
		var part *shownPart
		away := false
		if target != nil {
			seen = time.Now()
			if part, away, err = target.seen(); err != nil {
				return err
			}
		}
		if now := plain(part); now != said {
			if _, err := fmt.Fprintln(out, now); err != nil {
				return err
			}
			said = now
		}
		switch {
		case !away:
			if events != nil {
				events.Close()
				events = nil
			}
			time.Sleep(noteEvery)
		case events == nil: // on another workspace: nothing to look for until Hyprland tells of a change, from here on
			if events, err = eventSocket(); err != nil {
				return err
			}
		default:
			events.SetReadDeadline(time.Now().Add(time.Minute))
			if _, err := events.Read(make([]byte, 65536)); err != nil && !errors.Is(err, os.ErrDeadlineExceeded) {
				return nil
			}
			seen = time.Now() // it was not looked for meanwhile, so it is not gone for that long
		}
	}
	return nil
}
