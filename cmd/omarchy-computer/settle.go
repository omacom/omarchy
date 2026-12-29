package main

import (
	"slices"
	"sync"
	"time"

	"omarchy-computer/atspi"
)

const focusEvent = "object:state-changed:focused"

// What shows an action did something, beyond the control it pressed looking pressed or taking focus.
var effects = []string{"object:children-changed", "object:state-changed:showing", "object:state-changed:checked", "object:state-changed:selected",
	"object:state-changed:expanded", "object:state-changed:enabled", "object:state-changed:sensitive", "object:property-change:accessible-name",
	"object:property-change:accessible-value", "object:text-changed", "object:selection-changed", "window:create", "window:destroy", focusEvent}

var (
	quiet = 60 * time.Millisecond // serve shortens it: there, what comes later is still noticed before the next action
	// onlyPid is the app a pilot keeps to: focus going to another app's window is then no result of its action.
	onlyPid int
)

const (
	firstSign  = 600 * time.Millisecond // how long to wait for an action to show anything at all
	keySign    = 300 * time.Millisecond // the same for keys and fills
	windowSign = 300 * time.Millisecond // for a window that an app has said is coming
	silentSign = 250 * time.Millisecond // for an app that let its last action pass without a word: more waiting has not helped there
	longest    = 1500 * time.Millisecond
)

// settling follows what apps say from before an action until its window can be read. It returns soon after the last thing an
// action caused, and waits longer only when nothing has happened yet, as for a dialog that takes a while.
type settling struct {
	lock    sync.Mutex
	last    map[string]time.Time   // when each app last reported an effect
	texts   map[string][]atspi.Ref // what of each app changed its text or name, to say what the app now says
	coming  map[string]time.Time   // when each said that it has one more window, which opens a moment later
	silent  map[string]bool
	focus   bool // moving the focus counts, as that is the action's point
	began   time.Time
	first   time.Duration
	windows []string
	stirred chan struct{}
}

var (
	listener *settling // this process's, once an action has needed it
	settle   *settling // the same while an action is under way whose changes are reported, or nil
)

// report starts listening for what the coming action does, or leaves it be where nothing will be reported.
func report(wanted bool) error {
	if settle = nil; !wanted {
		return nil
	}
	if listener == nil {
		bus, _, err := accessibility()
		if err != nil {
			return err
		}
		if err := bus.Listen(effects...); err != nil {
			return fail("The accessibility bus does not tell what changes: %v", err)
		}
		listener = &settling{silent: map[string]bool{}, stirred: make(chan struct{}, 1)}
		listener.start(firstSign, false)
		go listener.follow(bus)
	}
	settle = listener
	acting(firstSign, false)
	return nil
}

// acting is called as an action goes out: what the app did while it was being prepared does not count.
func acting(first time.Duration, focus bool) {
	if settle != nil {
		settle.start(first, focus)
	}
}

func shownWindows() []string {
	var shown []string
	all, _ := clients()
	for _, c := range all {
		if onlyPid == 0 || c.Pid == onlyPid {
			shown = append(shown, c.Address)
		}
	}
	slices.Sort(shown)
	return shown
}

func (s *settling) start(first time.Duration, focus bool) {
	shown := shownWindows()
	s.lock.Lock()
	defer s.lock.Unlock()
	s.last, s.coming, s.texts = map[string]time.Time{}, map[string]time.Time{}, map[string][]atspi.Ref{}
	s.first, s.focus, s.windows, s.began = first, focus, shown, time.Now()
}

func (s *settling) follow(bus *atspi.Bus) {
	for m := range bus.Got() {
		e, is := atspi.ParseEvent(m)
		if !is {
			continue
		}
		s.lock.Lock()
		if e.Name != focusEvent || s.focus { // a press focuses what it presses, which says nothing of what it did
			s.last[e.Source.App] = time.Now()
			if e.NewWindow() {
				s.coming[e.Source.App] = time.Now()
			}
			if texts := s.texts[e.Source.App]; (e.Member() == "text-changed" || e.Name == "object:property-change:accessible-name") &&
				len(texts) < 40 && !slices.Contains(texts, e.Source) {
				s.texts[e.Source.App] = append(texts, e.Source)
			}
		}
		s.lock.Unlock()
		select {
		case s.stirred <- struct{}{}:
		default:
		}
	}
}

func (s *settling) lastOf(app string) (last, coming time.Time) {
	s.lock.Lock()
	defer s.lock.Unlock()
	return s.last[app], s.coming[app]
}

// wait is until an app has gone quiet after an effect, or a window came or went.
func (s *settling) wait(app string) {
	first, opened := s.first, time.Time{}
	if s.silent[app] {
		first = min(first, silentSign)
	}
	for {
		last, coming := s.lastOf(app)
		if opened.IsZero() && !slices.Equal(shownWindows(), s.windows) {
			opened = time.Now()
		}
		if opened.After(last) {
			last = opened
		}
		until := s.began.Add(first)
		if !last.IsZero() {
			until = last.Add(quiet)
		}
		if late := coming.Add(windowSign); !coming.IsZero() && opened.IsZero() && until.Before(late) {
			until = late
		}
		if end := s.began.Add(longest); until.After(end) {
			until = end
		}
		left := time.Until(until)
		if left <= 0 {
			s.silent[app] = last.IsZero()
			return
		}
		select { // Hyprland says a window opened on another channel, so look at that at least this often
		case <-s.stirred:
		case <-time.After(min(left, 30*time.Millisecond)):
		}
	}
}

// settled lets an action show in the control it was sent to.
func (p *pane) settled() {
	if settle != nil {
		settle.wait(p.app.App)
	} else {
		time.Sleep(50 * time.Millisecond)
	}
}

// nowSays is the labels whose text the action changed, as they read now: a status line, a total. Never a field's text.
func (p *pane) nowSays() (said []string) {
	settle.lock.Lock()
	changed := settle.texts[p.app.App]
	settle.lock.Unlock()
	for _, ref := range changed {
		it := p.find(ref)
		if it == nil || !labelRoles[it.Role] && it.Role != "table cell" || it.States.Has(atspi.Editable) || it.hidden() {
			continue
		}
		text := it.said(200)
		if text == "" {
			text = it.label()
		}
		// A cell that holds more than text has a placeholder for each part, and those speak for themselves.
		if text != "" && !slices.Contains(said, text) && !(it.Role == "table cell" && slices.Contains([]rune(text), '\ufffc')) {
			said = append(said, text)
		}
	}
	return said[:min(len(said), 8)]
}

// hidden is whether an item is a secret or in something that is.
func (it *item) hidden() bool {
	for up := it; up != nil; up = up.up {
		if up.secret() {
			return true
		}
	}
	return false
}

type goneOne struct {
	Role string `json:"role"`
	Name string `json:"name"`
}

// changed is what the acted-on window shows once an action has settled, against its kept listing.
type changed struct {
	Window    seen       `json:"window"`
	Closed    bool       `json:"closed,omitempty"`
	Unknown   string     `json:"unknown,omitempty"`
	Says      []string   `json:"says,omitempty"`
	Moved     bool       `json:"moved,omitempty"`   // it is another window than was acted on
	Controls  []*element `json:"controls,omitzero"` // all of them, for a window not listed before
	New       []*element `json:"new,omitzero"`      // or changed
	Gone      []goneOne  `json:"gone,omitzero"`
	Same      int        `json:"same"`
	Reordered bool       `json:"reordered,omitempty"`
	Note      string     `json:"note,omitempty"`
}

// ledTo is the window that shows what an action came to, out of all there are after it, and whether that is another than was
// acted on: one that took the focus, or a dialog of the app's that opened without it, as when another app's window took the
// focus at the same time. It is nil if the window acted on is gone.
func ledTo(on, focusedBefore *window, before, all []*window) (w *window, moved bool) {
	var now *window
	if len(all) > 0 && all[0].Focused {
		now = all[0]
	}
	if on != nil {
		if w = at(all, on.Address); !on.same(w) {
			w = nil
		}
	}
	// Moved is where focus is on a window that is neither the one acted on nor the one focused before.
	moved = now != nil && (w == nil || now != w) && !now.same(focusedBefore) && (onlyPid == 0 || now.Pid == onlyPid)
	// The person keeps working while the agent does on its own workspace, so where their focus went says nothing there.
	own := on != nil && on.Workspace == agentWorkspace
	if moved = moved && !own; moved && (on == nil || now.Pid == on.Pid) {
		return now, true
	}
	if on != nil && before != nil {
		opened := slices.IndexFunc(all, func(w *window) bool {
			return w.Pid == on.Pid && w.Floating && !w.same(at(before, w.Address)) && (!own || w.Workspace == agentWorkspace)
		})
		if opened >= 0 {
			return all[opened], true
		}
	}
	if moved {
		return now, true
	}
	return w, false
}

// whatChanged is what an action came to. When it led to another window, such as a dialog, that is listed whole instead, and only
// then: a window that closed while focus stayed put is reported closed, never swapped for whatever else has focus.
func whatChanged(on, focusedBefore *window, before []*window) (*changed, error) {
	app := ""
	if on != nil {
		if bus, _, err := accessibility(); err == nil {
			app = bus.App(on.Pid).App
		}
	}
	settle.wait(app)
	all, err := windows()
	if err != nil {
		return nil, err
	}
	w, moved := ledTo(on, focusedBefore, before, all)
	if w == nil && on != nil {
		return &changed{Window: on.seen(), Closed: true}, nil
	}
	if w == nil {
		return nil, notFound("No window to report on")
	}
	limit := 150
	if was := readListing(w.Address); was != nil {
		limit = min(mostNodes, max(limit, len(was.Elements)+50))
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil, err
	}
	var found []*element
	var last []*known
	for late := time.Now().Add(1500 * time.Millisecond); ; p.look(false) {
		found = p.list(limit, "", "")
		if last, _ := settle.lastOf(p.app.App); last.Before(p.began) {
			break // it had settled, and reported no change while it was read
		}
		shape := make([]*known, len(found))
		for i, e := range found {
			shape[i] = e.known()
		}
		if same(shape, last) || time.Now().After(late) {
			break
		}
		last = shape
		time.Sleep(60 * time.Millisecond)
	}
	whole := len(found) < limit && p.complete
	kept, err := p.keep(found, whole)
	if err != nil {
		return nil, err
	}
	told := &changed{Window: w.seen(), Moved: moved, Says: p.nowSays()}
	if moved || len(kept.Elements) == 0 {
		if told.Controls = append([]*element{}, found...); !whole {
			told.Note = "The window is too large to list whole: these are the controls found first"
		}
		return told, nil
	}
	told.compare(found, kept, whole)
	return told, nil
}

func (c *changed) compare(found []*element, kept *listing, whole bool) {
	c.New, c.Gone = []*element{}, []goneOne{}
	was := map[int]*known{}
	for _, l := range kept.Elements {
		was[l.N] = l
	}
	var nowAt, wasAt []int
	for _, e := range found {
		if l := was[e.N]; l != nil {
			if nowAt = append(nowAt, e.N); l.Value == e.Value && slices.Equal(l.States, e.States) {
				c.Same++
				continue
			}
		}
		c.New = append(c.New, e)
	}
	for _, l := range kept.Elements {
		if slices.Contains(nowAt, l.N) {
			wasAt = append(wasAt, l.N)
		} else if whole { // controls not seen are gone only if the whole window was seen
			c.Gone = append(c.Gone, goneOne{l.Role, l.Name})
		}
	}
	// A list put in another order has the same controls in it, which would otherwise read as nothing having changed.
	if c.Reordered = !slices.Equal(nowAt, wasAt); !whole {
		c.Note = "The window is too large to compare whole: only controls seen are reported"
	}
}
