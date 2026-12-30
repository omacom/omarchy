package main

import (
	"encoding/json"
	"errors"
	"math"
	"time"

	"omarchy-computer/rx"
)

// What is dropped there is thrown away.
var discards = rx.New(`(?i)^(?:trash|bin|recycle bin|wastebasket|rubbish|papirkurv|papperskorg|papierkorb|corbeille|papelera|cestino|prullenbak)\b`)

// A button in all but name.
var slides = rx.New(`(?i)^(?:slide|swipe|drag|pull) (?:right )?to (.+)`)

// taken is what the page took hold of, and where it is to go.
type taken struct {
	Error, What    string
	Count          int
	Which          []control
	Item, Place    string
	How            string
	Label, Dragged string
	There          *bool
	Later          bool
	covered        string
}

type landed struct {
	There *bool
	Order []string
	At    []int
	Says  *string
}

func (l landed) there() bool { return l.There != nil && *l.There }

func (l landed) lies(took taken, was landed) *Lies {
	order := l.Order
	if order == nil {
		order = []string{}
	}
	return &Lies{Dragged: took.Item, How: took.How, Place: took.Place, There: l.There, Order: order, Sorted: !same(l.Order, was.Order)}
}

func (t *tab) landed() (landed, error) { return ask[landed](t, on("landed"), way{acts: true}) }

// named is a side of a drag as the page script takes it: a control's number, or words. A number in quotes is words, such
// as the day of a month.
func named(said string) any {
	if n, ok := number(said); ok {
		return n
	}
	if len(said) > 2 && said[0] == '"' && said[len(said)-1] == '"' {
		if _, ok := number(said[1 : len(said)-1]); ok {
			return said[1 : len(said)-1]
		}
	}
	return said
}

// drag brings a card or a line of a list to a place, or before or after another, by the pointer as a person does. Pages
// differ in what they make of where it is let go, so where it came to lie is looked at, and it is put right.
func (t *tab) drag(what, place, how string, c *confirmation) (*Lies, error) {
	if _, ok := named(what).(int); ok {
		if _, err := t.find(what, ""); err != nil {
			return nil, err
		}
	}
	if _, ok := named(place).(int); ok {
		if _, err := t.find(place, ""); err != nil {
			var f *failure
			if !errors.As(err, &f) || f.code != 3 || how != "to" {
				return nil, err
			}
			place = `"` + place + `"` // no control's, so its place in the list
		}
	}
	t.js(on("written", true), nil, way{wait: 5 * time.Second})
	var took taken
	for began := time.Now(); ; t.pump(150*time.Millisecond, nil) { // a page may draw its things only a while after it opened
		var err error
		if took, err = ask[taken](t, on("take", named(what), named(place), how, time.Since(began) > 800*time.Millisecond)); err != nil {
			return nil, err
		}
		if took.Error != "none" || time.Since(began) > 2*time.Second {
			break
		}
	}
	switch {
	case took.Error == "same":
		return nil, fail("That is the thing itself: say where to drag it")
	case took.Error == "apart":
		return nil, fail("%s is in another part of the page than %s, so it is not what is dragged there: say what is, by its words", plain(named(what)), plain(named(place)))
	case took.Error != "" && took.Count > 0:
		return nil, notFound("%d on the page are called %s: give the number", took.Count, quoted(took.What)).with(object{"candidates": took.Which})
	case took.Error != "":
		return nil, notFound("Nothing on the page is called %s", quoted(took.What))
	case isHumanCheck(took.Dragged) || isHumanCheck(took.Label) || isHumanCheck(took.Place):
		return nil, fail("%s is the site's check that a person is there, which only the person can answer: ask them to", quoted(took.Dragged)).with(object{"person": true})
	}
	how = took.How
	before, err := t.landed()
	if err != nil {
		return nil, err
	}
	if took.There != nil && *took.There {
		lies := before.lies(took, before)
		lies.Already = true
		return lies, nil
	}
	asking := request{action: "Drag " + took.Item + " " + hows[how] + " " + took.Place}
	if to := slides.Find(took.Dragged); to != nil {
		asking = request{label: to[1], action: took.Dragged}
	} else if how == "to" {
		asking = request{label: took.Place, action: "Drag " + took.Item + " to " + took.Place}
		if discards.Found(took.Place) {
			asking.label = "Delete"
		}
	}
	approved, err := c.check(asking)
	if err != nil {
		return nil, err
	}
	asks, err := ask[int](t, on("asks"))
	if err != nil {
		return nil, err
	}
	var now landed
	err = t.drawing(func() (err error) {
		now, err = t.carried(&took, before, asks, approved)
		return err
	})
	if err != nil {
		return nil, err
	}
	return now.lies(took, before), nil
}

// carried takes it there up to three times, slower each time. What the person approved is done once, at the slowest: a page
// that shows nothing for it may have taken it all the same, such as a payment.
func (t *tab) carried(took *taken, before landed, asks int, approved bool) (now landed, err error) {
	yes, tries := true, []time.Duration{0, 300 * time.Millisecond, 600 * time.Millisecond}
	if approved {
		tries = tries[2:]
	}
	for _, slow := range tries {
		if there, err := t.carry(slow, took); err != nil || !there {
			return now, err // a dialog opened, or the page went on to another: the report says so
		}
		if copied, err := ask[bool](t, on("copied")); copied || err != nil {
			if now, err = first2(t.landed())(err); err == nil {
				now.There = &yes
			}
			return now, err
		}
		stirred, err := ask[bool](t, on("stirred"))
		if err != nil {
			return now, err
		}
		// It may still slide into place, or be drawn anew. On a page that did nothing when it was picked up, there is little to
		// wait for. What is dropped on a place need not come to lie in it: the page may only say so.
		longest := 900 * time.Millisecond
		if !stirred {
			longest = 300 * time.Millisecond
		}
		var last *landed
		for began := time.Now(); ; t.pump(60*time.Millisecond, nil) {
			if now, err = t.landed(); err != nil {
				return now, err
			}
			if now.there() || time.Since(began) > longest || took.How == "to" && !same(now, before) && last != nil && same(now, *last) {
				break
			}
			was := now
			last = &was
		}
		asking, err := ask[int](t, on("asks"))
		if err != nil || now.there() || took.How == "to" && !same(now, before) || asking > asks {
			return now, err
		}
	}
	if took.covered != "" {
		return now, fail("%s is covered by %s, so nothing could be dropped there: deal with that first, such as a cookie banner or an advertisement", quoted(took.Place), quoted(took.covered))
	}
	if same(now, before) {
		or := ""
		if took.How == "to" {
			or = ". Or " + quoted(took.Place) + " is what is dragged, to " + quoted(took.Item)
		}
		return now, fail("%s did not move: the page may have no dragging there, or another way to do it, such as a menu or the keyboard%s", quoted(took.Item), or)
	}
	return now, nil
}

func first2[T any](value T, err error) func(error) (T, error) {
	return func(before error) (T, error) { return value, first(before, err) }
}

// hand is the pointer while it holds something.
type hand struct {
	*tab
	mark int
	at   point
	held json.RawMessage // what the browser itself would carry
}

// move goes somewhere with what is held. What the browser itself would carry is handed over here, so that nothing is
// dragged on the person's desktop.
func (h *hand) move(to point) error {
	h.at = to
	if h.held == nil {
		if err := h.mouse("mouseMoved", to, "left", 1); err != nil {
			return err
		}
		for _, e := range h.events[h.mark:] {
			if e.method == "Input.dragIntercepted" && e.session == h.session {
				h.held = e.Data
				if err := h.over("dragEnter"); err != nil {
					return err
				}
			}
		}
	}
	if h.held == nil {
		return nil
	}
	return h.over("dragOver")
}

func (h *hand) over(kind string) error {
	return h.input("Input.dispatchDragEvent", object{"type": kind, "x": h.at.X, "y": h.at.Y, "data": h.held})
}

func (h *hand) glide(to point, steps int) error {
	from := h.at
	for n := 1; n <= steps; n++ {
		part := float64(n) / float64(steps)
		if err := h.move(point{from.X + (to.X-from.X)*part, from.Y + (to.Y-from.Y)*part}); err != nil {
			return err
		}
	}
	return nil
}

// carry picks the thing up, takes it there and lets go. Whether the page is still there and answering.
func (t *tab) carry(slow time.Duration, took *taken) (there bool, err error) {
	h := &hand{tab: t, mark: len(t.events)}
	type grip struct {
		X, Y    *float64
		Native  bool
		Covered string
	}
	var held grip
	for began := time.Now(); ; t.pump(100*time.Millisecond, nil) { // what was carried before may still slide back
		if held, err = ask[grip](t, on("grip"), way{acts: true}); err != nil {
			return false, ignoreDialog(err)
		}
		if held.X != nil || slow == 0 || time.Since(began) > 1200*time.Millisecond {
			break
		}
	}
	if held.X == nil && held.Covered != "" {
		return false, fail("It is covered by %s: deal with that first, such as a cookie banner or a dialog", quoted(held.Covered))
	}
	if held.X == nil {
		return false, fail("It is not shown on the page, so it cannot be dragged")
	}
	start := point{*held.X, *held.Y}
	h.at = start
	if _, err := t.do("Input.setInterceptDrags", object{"enabled": true}, way{}); err != nil {
		return false, err
	}
	down := false
	defer func() {
		if down && t.asking() == nil {
			t.do("Input.dispatchMouseEvent", object{"type": "mouseReleased", "x": h.at.X, "y": h.at.Y, "button": "left", "clickCount": 1}, way{acts: true, wait: 2 * time.Second})
		}
		t.do("Input.setInterceptDrags", object{"enabled": false}, way{wait: 2 * time.Second})
	}()
	order, err := t.landed()
	if err == nil {
		err = t.mouse("mouseMoved", start, "", 0)
	}
	if err == nil {
		err = t.mouse("mousePressed", start, "left", 1)
	}
	if err != nil {
		return false, ignoreDialog(err)
	}
	down = true
	err = h.bring(start, order.Order, slow, held.Native, took)
	if err == nil {
		if h.held != nil {
			err = h.over("drop")
		}
		if err == nil {
			err = t.mouse("mouseReleased", h.at, "left", 0)
		}
		down = err != nil
	}
	if err != nil {
		return false, ignoreDialog(err)
	}
	return !t.moved(h.mark, leaving...) && t.asking() == nil, nil
}

func ignoreDialog(err error) error {
	if isDialog(err) {
		return nil
	}
	return err
}

// bring takes what is held to where it is to be let go.
func (h *hand) bring(start point, order []string, slow time.Duration, native bool, took *taken) error {
	wait := func(d time.Duration) { h.pump(d, nil) }
	wait(max(slow, 160*time.Millisecond)) // some wait to see that it is held
	for _, step := range []float64{3, 7, 12} {
		if err := h.move(point{start.X + step/2, start.Y + step}); err != nil {
			return err
		}
	}
	for until := time.Now().Add(600 * time.Millisecond); native && h.held == nil && time.Now().Before(until); { // a busy page takes a while to let the browser have it
		wait(30 * time.Millisecond)
		if err := h.move(h.at); err != nil {
			return err
		}
	}
	wait(30*time.Millisecond + slow/3)
	if took.Later {
		if err := h.seek(start, took); err != nil {
			return err
		}
	}
	var goal struct {
		X, Y     *float64
		Scrolled bool
		Covered  string
	}
	var now landed
	for try := range 3 {
		// What it passes makes room, so where that goes now is no longer where to let go. Unless that did not do. Nor where it
		// took its place among them already, only the wrong one.
		if try > 0 && slow == 0 && !goal.Scrolled && same(now.Order, order) {
			break
		}
		goal.X, goal.Y, goal.Scrolled, goal.Covered = nil, nil, false, ""
		if err := h.js(on("spot"), &goal, way{acts: true}); err != nil {
			return err
		}
		took.covered = goal.Covered
		if goal.X == nil || math.Abs(*goal.X-h.at.X)+math.Abs(*goal.Y-h.at.Y) < 3 {
			break
		}
		steps := 8
		if slow > 0 {
			steps = 16
		}
		if err := h.glide(point{*goal.X, *goal.Y}, steps); err != nil {
			return err
		}
		wait(40*time.Millisecond + slow/3)
		var err error
		if now, err = h.landed(); err != nil {
			return err
		}
		if now.there() {
			break
		}
		if !same(now.Order, order) {
			wait(150 * time.Millisecond) // they slide to their new places
		}
	}
	// Let go where the page shows it in its place. Some have it change places with what is under it at every move.
	for _, nudge := range []float64{1, 0, 1} {
		if now, err := h.landed(); err != nil || now.there() {
			return err
		}
		y := h.at.Y
		if goal.Y != nil {
			y = *goal.Y
		}
		if err := h.move(point{h.at.X, y + nudge}); err != nil {
			return err
		}
	}
	return nil
}

// seek waits, with it held, for a place that shows only then.
func (h *hand) seek(start point, took *taken) error {
	for began := time.Now(); ; h.pump(100*time.Millisecond, nil) {
		sought, err := ask[struct {
			Found bool
			Shows []string
			X, Y  *float64
		}](h.tab, on("seek"), way{acts: true})
		if err != nil {
			return err
		}
		if sought.Found {
			took.Later = false
			return nil
		}
		longest := time.Second
		if sought.X != nil {
			longest = 2500 * time.Millisecond
		}
		if time.Since(began) > longest {
			if err := h.move(start); err != nil {
				return err
			}
			if h.held != nil {
				h.over("dragCancel")
				h.held = nil
			}
			also := ""
			if len(sought.Shows) > 0 {
				also = ". While " + quoted(took.Item) + " is held it also shows: " + quotedAll(sought.Shows)
			}
			return notFound("Nothing on the page is called %s%s", quoted(took.Place), also)
		}
		if sought.X != nil {
			err = h.glide(point{*sought.X, *sought.Y}, 4)
		} else {
			err = h.move(point{h.at.X + 1, h.at.Y + 1})
		}
		if err != nil {
			return err
		}
	}
}
