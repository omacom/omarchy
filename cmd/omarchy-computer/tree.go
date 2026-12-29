package main

import (
	"cmp"
	"math"
	"slices"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/atspi"
)

func setOf(all string) map[string]bool {
	made := map[string]bool{}
	for role := range strings.SplitSeq(all, ", ") {
		made[role] = true
	}
	return made
}

var (
	interactive = setOf("push button, button, toggle button, check box, radio button, switch, menu item, check menu item, radio menu item, " +
		"menu, link, entry, password text, combo box, list item, tree item, page tab, slider, spin button, toolbar button, tool bar button")
	textRoles  = setOf("entry, password text, text, paragraph, document text, terminal, editbar")
	labelRoles = setOf("label, static, heading, caption, status bar, tool tip, notification, title bar, paragraph, text")
	// Chromium gives text and structure a click action of their own; they are still not controls.
	notControls = setOf("document web, document frame, heading, static, label, paragraph, section, panel, filler, image, list, form, table, " +
		"row header, column header, frame, window")
	// What LibreOffice gives a number to, though it says nothing that the states do not.
	unvalued = setOf("button, push button, toggle button, menu, menu item, check menu item, radio menu item")
	// Rows and tabs a control sits in, named in its reference so a list that shifted cannot redirect a press.
	rowRoles    = setOf("list item, table row, tree item, table cell, page tab, dialog, alert")
	lineRoles   = setOf("list item, table row, tree item, table cell")
	optionRoles = setOf("menu item, list item, check menu item, radio menu item, option")
	// What a box for one digit of a code sits in, inside what says it is a code.
	insideSecret = setOf("panel, filler, grouping, section, form")
)

const (
	mostNodes    = 6000
	mostTime     = 6 * time.Second
	mostChildren = 500
	keptText     = 1000 // of each text, as that is as much as any question is read for
)

// item is a node of a window, as it was when the window was looked at.
type item struct {
	*atspi.Node
	path    []int
	up      *item
	below   []*item
	away    bool     // not showing, so what is in it was not read, unless
	telling bool     // it is in a row without a name, which goes by what is in it, scrolled out of view or not
	outside bool     // off the page, though a fixed child can still be in view
	length  int      // of its text, 0 where it has none
	text    string   // the first of it, never of a secret
	unread  bool     // its app did not say what it holds
	value   *float64 // what a slider or the like is set to
	acts    bool     // it has a name and something to do, though its role does not say so
	row     *string  // its name as a row
}

// pane is a window and its frame on the accessibility bus.
type pane struct {
	bus      *atspi.Bus
	window   *window
	app      atspi.Ref
	index    int           // which of the app's frames it is
	began    time.Time     // when it was looked at
	frame    *item         // with all that is in it
	items    []*item       // the same in the order it stands in, without what does not show
	sheets   map[*item]int // how many columns each sheet has
	complete bool          // false once a look stopped at its node, time or child limit, or an app did not say what is in a node
	short    bool          // it was the node or time limit, so any part of the window may be missing

	// How the app's coordinates relate to the window's.
	origin atspi.Rect
	factor float64
	pages  map[*item]float64
}

var theBus *atspi.Bus // which every action of this process shares

func accessibility() (bus *atspi.Bus, woke bool, err error) {
	if theBus == nil {
		if theBus, woke, err = atspi.Dial(); err != nil {
			theBus = nil
			return nil, false, fail("The accessibility bus is not reachable: %v", err)
		}
	}
	return theBus, woke, nil
}

func appOf(bus *atspi.Bus, pid int, wait time.Duration) atspi.Ref {
	for late := time.Now().Add(wait); ; time.Sleep(50 * time.Millisecond) {
		if app := bus.App(pid); !app.None() || time.Now().After(late) {
			return app
		}
	}
}

func silentHint(w *window) string {
	said := "This app publishes no accessibility tree; work from a screenshot."
	name := strings.ToLower(w.Class)
	if slices.ContainsFunc([]string{"chromium", "chrome", "brave", "electron", "slack", "discord", "obsidian"}, func(c string) bool { return strings.Contains(name, c) }) {
		said = "Chromium and Electron apps publish their page only when started with --force-renderer-accessibility; add it to the app's flags " +
			"and restart it, or work from a screenshot."
	} else if w.XWayland {
		said = "XWayland apps rarely publish an accessibility tree; work from a screenshot."
	}
	if w.Workspace == agentWorkspace && !w.Visible {
		said += " Clicking it needs the screen: ask for it with omarchy agent computer borrow."
	}
	return said
}

// aimAt looks at a window: all that shows in it, or with everything also what is scrolled out of view.
func aimAt(w *window, everything bool) (*pane, error) {
	bus, woke, err := accessibility()
	if err != nil {
		return nil, err
	}
	wait := 300 * time.Millisecond
	if woke {
		wait = 1500 * time.Millisecond
	}
	t := &pane{bus: bus, window: w, app: appOf(bus, w.Pid, wait)}
	if t.app.None() {
		return nil, notFound("%s is not on the accessibility bus. %s", w, silentHint(w))
	}
	if err := t.findFrame(); err != nil {
		return nil, err
	}
	t.look(everything)
	return t, nil
}

// findFrame finds the app's frame for this window: the only one, the one titled like it, the active one when it is focused,
// or the only showing one when the app has one window. Anything else is a guess.
func (t *pane) findFrame() error {
	all, err := clients()
	if err != nil {
		return err
	}
	siblings := 0
	for _, c := range all {
		if c.Pid == t.window.Pid {
			siblings++
		}
	}
	refs := t.bus.Below([]*atspi.Node{{Ref: t.app, Children: 1}}, mostChildren)[0]
	i, frame, count := pickFrame(t.window, t.bus.Load(refs), siblings)
	if count == 0 {
		return notFound("%s has no window on the accessibility bus. %s", t.window.Class, silentHint(t.window))
	}
	if frame == nil {
		return notFound("%s has %d windows on the accessibility bus and none is clearly %q: focus that window, or work from a screenshot",
			t.window.Class, count, strings.TrimSpace(t.window.Title))
	}
	t.index, t.frame = i, &item{Node: frame}
	return nil
}

func pickFrame(w *window, all []*atspi.Node, siblings int) (at int, frame *atspi.Node, count int) {
	var there, titled, showing, active []int
	for i, n := range all {
		if n == nil {
			continue
		}
		there = append(there, i)
		if strings.TrimSpace(n.Name) == strings.TrimSpace(w.Title) {
			titled = append(titled, i)
		}
		if n.States.Has(atspi.Showing) {
			if showing = append(showing, i); n.States.Has(atspi.Active) {
				active = append(active, i)
			}
		}
	}
	switch {
	case len(there) == 1 && siblings == 1:
		at = there[0]
	case len(titled) == 1:
		at = titled[0]
	case w.Focused && len(active) == 1:
		at = active[0]
	case siblings == 1 && len(showing) == 1:
		at = showing[0]
	default:
		return 0, nil, len(there)
	}
	return at, all[at], len(there)
}

// look reads the window anew.
func (t *pane) look(everything bool) {
	t.began = time.Now()
	t.short = false
	t.complete, t.sheets, t.pages, t.items = true, map[*item]int{}, map[*item]float64{}, nil
	t.measure()
	if fresh := t.bus.Load([]atspi.Ref{t.frame.Ref})[0]; fresh != nil {
		t.frame = &item{Node: fresh}
	} else {
		t.frame = &item{Node: &atspi.Node{Ref: t.frame.Ref}}
	}
	late, seen := time.Now().Add(mostTime), 1
	for level := []*item{t.frame}; len(level) > 0; {
		var refs []atspi.Ref
		var made []*item
		for i, below := range t.children(level, late) {
			for place, ref := range below.refs {
				if !ref.None() {
					refs = append(refs, ref)
					made = append(made, &item{up: level[i], path: append(slices.Clip(level[i].path), below.places[place])})
				}
			}
		}
		if seen+len(refs) > mostNodes {
			t.complete, t.short, refs = false, true, refs[:mostNodes-seen]
		}
		seen += len(refs)
		level = nil
		for i, node := range t.bus.Load(refs) {
			made[i].Node = node
		}
		made = slices.DeleteFunc(made[:len(refs)], func(it *item) bool { return it.Node == nil })
		if !everything {
			t.leaveOut(made)
		}
		for _, it := range made {
			it.telling = it.up.telling || lineRoles[it.up.Role] && !it.up.away && it.up.label() == ""
			if it.up.below = append(it.up.below, it); !it.away || it.telling {
				level = append(level, it)
			}
		}
		if time.Now().After(late) && len(level) > 0 {
			t.complete, t.short = false, true
			break
		}
	}
	var unseen []*item
	var line, hidden func(*item)
	hidden = func(it *item) {
		unseen = append(unseen, it)
		for _, child := range it.below {
			hidden(child)
		}
	}
	line = func(it *item) {
		if !it.outside {
			t.items = append(t.items, it)
		}
		for _, child := range it.below {
			if !child.away {
				line(child)
			} else if child.telling {
				hidden(child)
			}
		}
	}
	line(t.frame)
	t.fill(append(t.items[:len(t.items):len(t.items)], unseen...))
}

// leaveOut marks which of these are away. Firefox and Zen may call what is in a page only visible, in view or not, so there
// its place tells.
func (t *pane) leaveOut(all []*item) {
	var placed []*item
	var refs []atspi.Ref
	for _, it := range all {
		if page := it.page(); page != nil {
			placed, refs = append(placed, it), append(refs, it.Ref, page.Ref)
		} else {
			it.away = !it.States.Has(atspi.Showing)
		}
	}
	for i, boxes := 0, t.bus.Extents(refs); i < len(placed); i++ {
		it := placed[i]
		it.outside = apart(boxes[2*i], boxes[2*i+1]) || apart(boxes[2*i], &t.origin)
		it.away = it.outside && it.secret() // read skips a secret's children by seeing the secret itself
	}
}

// apart is whether nothing of one box is in the other. A box that is not known or is empty is not a place to go by, as what
// it holds may lie outside it.
func apart(a, b *atspi.Rect) bool {
	if a == nil || b == nil || a.Width <= 0 || a.Height <= 0 || b.Width <= 0 || b.Height <= 0 {
		return false
	}
	return a.X >= b.X+b.Width || b.X >= a.X+a.Width || a.Y >= b.Y+b.Height || b.Y >= a.Y+a.Height
}

type children struct {
	refs   []atspi.Ref
	places []int
}

func (t *pane) children(of []*item, late time.Time) []children {
	found, plain, at := make([]children, len(of)), []*atspi.Node{}, []int{}
	for i, it := range of {
		if it.Role == "table" && it.Children >= 1_000_000 { // a spreadsheet, and not a long table of rows
			if cells, columns := t.cells(it, late); cells != nil {
				t.sheets[it] = columns
				found[i] = children{t.bus.Nth(it.Ref, cells), cells}
				continue
			}
		}
		if it.Children > mostChildren {
			t.complete = false
		}
		plain, at = append(plain, it.Node), append(at, i)
	}
	for j, refs := range t.bus.Below(plain, mostChildren) {
		if found[at[j]].refs = refs; refs == nil && plain[j].Children > 0 {
			t.complete = false
		}
		for i := range refs {
			found[at[j]].places = append(found[at[j]].places, i)
		}
	}
	return found
}

// cells is which of a sheet's cells to read, and how many columns it has. A sheet counts every cell it could ever hold, so
// only those in view, and of the empty ones no more than a row and a column past what is filled in.
func (t *pane) cells(sheet *item, late time.Time) ([]int, int) {
	columns, box := t.bus.Columns(sheet.Ref), t.bus.Extents([]atspi.Ref{sheet.Ref})[0]
	if columns < 1 || box == nil {
		return nil, 0
	}
	corners := t.bus.Places(t.bus.At(sheet.Ref, [][2]int{{box.X + 3, box.Y + 3}, {box.X + box.Width - 3, box.Y + box.Height - 3}}))
	if corners[0] < 0 || corners[1] < 0 {
		return nil, 0
	}
	top, left, bottom, right := corners[0]/columns, corners[0]%columns, corners[1]/columns, corners[1]%columns
	if bottom < top || right < left || (bottom-top+1)*(right-left+1) > mostNodes/2 || time.Now().After(late) {
		return nil, 0
	}
	var all []int
	for row := top; row <= bottom; row++ {
		for column := left; column <= right; column++ {
			all = append(all, row*columns+column)
		}
	}
	refs := t.bus.Nth(sheet.Ref, all)
	lastRow, lastColumn, focused := top, left, -1
	for i, length := range t.bus.Lengths(refs) {
		if length > 0 {
			lastRow, lastColumn = max(lastRow, all[i]/columns), max(lastColumn, all[i]%columns)
		}
	}
	for i, states := range t.bus.States(refs) {
		if states.Has(atspi.Focused) {
			focused = all[i]
		}
	}
	return slices.DeleteFunc(all, func(at int) bool {
		return at != focused && (at/columns > lastRow+1 || at%columns > lastColumn+1)
	}), columns
}

// fill asks for what these hold: their text and their numbers, but nothing of a secret.
func (t *pane) fill(all []*item) {
	var worded, valued, named []*item
	for _, it := range all {
		hidden := it.private()
		if it.Is("Text") && !hidden {
			worded = append(worded, it)
		}
		if it.Is("Value") && !hidden && !unvalued[it.Role] {
			valued = append(valued, it)
		}
		if it.Is("Action") && !interactive[it.Role] && !notControls[it.Role] && strings.TrimSpace(it.Name) != "" {
			named = append(named, it)
		}
	}
	lengths := t.bus.Lengths(refsOf(worded))
	kept := make([]int, len(lengths))
	for i, n := range lengths {
		worded[i].length, kept[i], worded[i].unread = max(n, 0), min(max(n, 0), keptText), n < 0
	}
	for i, text := range t.bus.Texts(refsOf(worded), kept) {
		if text != nil {
			worded[i].text = *text
		} else {
			worded[i].unread = true
		}
	}
	for i, value := range t.bus.Values(refsOf(valued)) {
		if valued[i].value = value; value == nil {
			valued[i].unread = true
		}
	}
	for i, n := range t.bus.ActionCounts(refsOf(named)) {
		named[i].acts = n > 0
	}
}

func refsOf(all []*item) []atspi.Ref {
	refs := make([]atspi.Ref, len(all))
	for i, it := range all {
		refs[i] = it.Ref
	}
	return refs
}

// again is an item as it is now, or nil once it is gone.
func (t *pane) again(it *item) *item {
	node := t.bus.Load([]atspi.Ref{it.Ref})[0]
	if node == nil {
		return nil
	}
	now := &item{Node: node, path: it.path, up: it.up, below: it.below}
	t.fill([]*item{now})
	return now
}

// whole is all the text an item holds now.
func (t *pane) whole(it *item) string {
	return deref(t.bus.Texts([]atspi.Ref{it.Ref}, []int{max(t.bus.Lengths([]atspi.Ref{it.Ref})[0], 0)})[0])
}

// find is the item with this place in the window as it was looked at.
func (t *pane) find(ref atspi.Ref) *item {
	if i := slices.IndexFunc(t.items, func(it *item) bool { return it.Ref == ref }); i >= 0 {
		return t.items[i]
	}
	return nil
}

func (t *pane) atPath(path []int) *item {
	if i := slices.IndexFunc(t.items, func(it *item) bool { return slices.Equal(it.path, path) }); i >= 0 {
		return t.items[i]
	}
	return nil
}

// page is the web page an item is seen in where its app calls the item visible but not showing. It is nil where the item
// shows, and where the page or anything the item sits in does not.
func (it *item) page() (page *item) {
	if it.States.Has(atspi.Showing) {
		return nil
	}
	for at := it; at.up != nil; at = at.up { // the frame is never asked
		if at.States.Has(atspi.Showing) {
			if page == nil && at.Role == "document web" {
				page = at
			}
		} else if page != nil || !at.States.Has(atspi.Visible) {
			return nil
		}
	}
	return page
}

func (it *item) shows() bool { return it.States.Has(atspi.Showing) || it.page() != nil }

func (it *item) label() string {
	own := cmp.Or(strings.TrimSpace(it.Name), strings.TrimSpace(it.Description))
	if own != "" || it.Role != "text" && it.Role != "entry" || it.up == nil || it.up.Role != "combo box" {
		return own
	}
	// The field of a box that also offers choices: GTK 3 names the list beside it instead.
	for _, part := range append([]*item{it.up}, it.up.below[:min(len(it.up.below), 4)]...) {
		if name := cmp.Or(strings.TrimSpace(part.Name), strings.TrimSpace(part.Description)); part != it && name != "" {
			return name
		}
	}
	return ""
}

func (it *item) secret() bool {
	return it.Role == "password text" || secretLabel.Found(it.label())
}

// inSecret is whether a field is one of a secret's parts, such as a box for one digit of a code.
func (it *item) inSecret() bool {
	for up, n := it.up, 0; up != nil && n < 4 && insideSecret[up.Role]; up, n = up.up, n+1 {
		if up.secret() {
			return true
		}
	}
	return false
}

// private is what is neither shown to a model nor typed by one.
func (it *item) private() bool { return it.secret() || it.inSecret() }

// said is the first of an item's text, as many letters as asked for.
func (it *item) said(most int) string { return strings.TrimSpace(cut(it.text, most)) }

// rowLabel is a row's name, or where it has none, as is common in tables, the first few labels and texts inside it, however
// deep the cells keep them.
func (it *item) rowLabel() string {
	if it.row != nil {
		return *it.row
	}
	said := it.label()
	if said == "" {
		var parts []string
		seen := 0
		for queue := []*item{it}; len(queue) > 0 && len(parts) < 4 && seen < 40; seen++ {
			for _, child := range queue[0].below[:min(len(queue[0].below), 12)] {
				if child.secret() {
					continue
				}
				if text := cmp.Or(child.label(), child.said(80)); text != "" {
					parts = append(parts, text)
				}
				queue = append(queue, child)
			}
			queue = queue[1:]
		}
		said = strings.Join(parts[:min(len(parts), 4)], "|")
	}
	it.row = &said
	return said
}

// trail names the rows and tabs an item sits in, the outermost first.
func (it *item) trail() []string {
	made := []string{}
	for up := it.up; up != nil && up.up != nil; up = up.up {
		if rowRoles[up.Role] {
			made = append(made, up.Role+":"+up.rowLabel())
		}
	}
	slices.Reverse(made)
	return made
}

func (it *item) within(path []int) bool {
	return len(it.path) >= len(path) && slices.Equal(it.path[:len(path)], path)
}

func (it *item) isControl() bool {
	switch {
	case interactive[it.Role] || it.States.Has(atspi.Editable) && it.Is("Text"):
		return true
	// A web page's table cell carries a default action whether or not anything happens: only a cell that can be selected or
	// focused, as in a file list, is something to press.
	case it.Role == "table cell" && !it.States.Has(atspi.Selectable) && !it.States.Has(atspi.Focusable):
		return false
	}
	return it.acts
}

type spot struct {
	area
	Center struct {
		X int `json:"x"`
		Y int `json:"y"`
	} `json:"center"`
}

// element is a control as an agent is told of it.
type element struct {
	N      int      `json:"n,omitempty"`
	Role   string   `json:"role"`
	Name   string   `json:"name"`
	Value  any      `json:"value,omitzero"`  // a text or a number, and an empty one for a secret
	Cut    bool     `json:"cut,omitempty"`   // the value is only the first of it
	Boxed  bool     `json:"boxed,omitempty"` // a field that also offers choices
	States []string `json:"states,omitempty"`
	Row    string   `json:"row,omitempty"`
	*spot

	it *item
}

func (e *element) is(state string) bool { return slices.Contains(e.States, state) }

// worth is a value in words, which is a text or a number.
func worth(value any) string {
	switch value := value.(type) {
	case string:
		return value
	case float64:
		return strconv.FormatFloat(value, 'f', -1, 64)
	}
	return ""
}

func (e *element) worth() string {
	return worth(e.Value)
}

func (t *pane) describe(it *item) *element {
	e := &element{Role: it.Role, Name: it.label(), it: it}
	switch {
	case it.secret() && (it.Is("Text") || it.Is("Value")):
		e.Value = ""
	case it.Is("Text") && (textRoles[it.Role] || it.States.Has(atspi.Editable)):
		e.Value, e.Cut = it.said(200), it.length > 200
		e.Boxed = (it.Role == "text" || it.Role == "entry") && it.up != nil && it.up.Role == "combo box"
	case it.Role == "combo box":
		if chosen := t.chosen(it); chosen != "" {
			e.Value = chosen
		} else if it.value != nil {
			e.Value = *it.value
		}
	case it.value != nil:
		e.Value = *it.value
	}
	for _, s := range []struct {
		name string
		of   atspi.State
	}{{"focused", atspi.Focused}, {"checked", atspi.Checked}, {"selected", atspi.Selected}, {"expanded", atspi.Expanded},
		{"pressed", atspi.Pressed}, {"editable", atspi.Editable}} {
		if it.States.Has(s.of) {
			e.States = append(e.States, s.name)
		}
	}
	if !it.enabled() {
		e.States = append(e.States, "disabled")
	}
	return e
}

func (it *item) enabled() bool { return it.States.Has(atspi.Enabled) || it.States.Has(atspi.Sensitive) }

func (t *pane) measure() {
	t.origin, t.factor = atspi.Rect{}, 1
	if box := t.bus.Extents([]atspi.Ref{t.frame.Ref})[0]; box != nil {
		t.origin = *box
	}
	// On a scaled monitor some toolkits report device pixels: a whole frame measuring the window times the scale, or
	// (Chromium) only the web page inside a frame that measures the window.
	if t.scaled(t.origin.Width, t.window.Width) {
		t.factor = t.window.Scale
	}
}

func (t *pane) scaled(measured, logical int) bool {
	scale := t.window.Scale
	return scale > 1.05 && logical > 0 && math.Abs(float64(measured)/float64(logical)-scale) <= 0.03*scale
}

// pageFactor is what the web page an item sits in is scaled by, beyond the window. Iframes inherit the outermost page's,
// and that page is scaled when it measures its container, or the frame, times the monitor's scale.
func (t *pane) pageFactor(it *item) float64 {
	var page *item
	for up := it; up != nil && up.up != nil; up = up.up {
		if up.Role == "document web" || up.Role == "document frame" {
			page = up
		}
	}
	if page == nil || t.window.Scale <= 1.05 {
		return 1
	}
	if known, has := t.pages[page]; has {
		return known
	}
	boxes := t.bus.Extents([]atspi.Ref{page.Ref, page.up.Ref})
	t.pages[page] = 1
	if boxes[0] != nil && (t.scaled(boxes[0].Width, t.origin.Width) || boxes[1] != nil && t.scaled(boxes[0].Width, boxes[1].Width)) {
		t.pages[page] = t.window.Scale
	}
	return t.pages[page]
}

// place adds to each of these where it is on the desktop.
func (t *pane) place(all ...*element) {
	refs := make([]atspi.Ref, len(all))
	for i, e := range all {
		refs[i] = e.it.Ref
	}
	for i, box := range t.bus.Extents(refs) {
		if box == nil || box.Width <= 0 || box.Height <= 0 {
			continue
		}
		f := t.factor * t.pageFactor(all[i].it)
		scaled := func(n int) int { return int(math.RoundToEven(float64(n) / f)) }
		s := &spot{area: area{t.window.X + scaled(box.X-t.origin.X), t.window.Y + scaled(box.Y-t.origin.Y), max(1, scaled(box.Width)), max(1, scaled(box.Height))}}
		s.Center.X, s.Center.Y = s.X+s.Width/2, s.Y+s.Height/2
		all[i].spot = s
	}
}

// option is one of a combo box's, and where it is in the list that holds it.
type option struct {
	*item
	list  atspi.Ref
	index int
	lists bool // whether that list has a selection of its own
}

// options is what a combo box offers: the box, its popup or list, the options. A closed one does not show them.
func (t *pane) options(box *item, strict bool) (found []option, err error) {
	level, seen := []*atspi.Node{box.Node}, 0
	for range 3 {
		var below []*atspi.Node
		for i, refs := range t.bus.Below(level, mostChildren) {
			parent := level[i]
			limit := min(len(refs), 1500-seen)
			if strict && parent.Children > limit {
				return nil, notFound("The combo box has too many options to identify one by name")
			}
			seen += limit
			for at, node := range t.bus.Load(refs[:limit]) {
				switch {
				case node == nil:
				case optionRoles[node.Role]:
					found = append(found, option{&item{Node: node}, parent.Ref, at, parent.Is("Selection")})
				default:
					below = append(below, node)
				}
			}
		}
		level = below
	}
	return found, nil
}

// chosen is what a closed combo box shows: its own text, or else the name of the option marked selected. GTK names the box
// after its choice already, and Chromium's text is only a placeholder for the popup inside it.
func (t *pane) chosen(box *item) string {
	if shown := strings.TrimSpace(strings.ReplaceAll(box.said(200), "\ufffc", "")); shown != "" {
		return shown
	}
	if t.holdsChoice(box) {
		if ref := t.bus.Chosen(box.Ref); !ref.None() {
			if node := t.bus.Load([]atspi.Ref{ref})[0]; node != nil {
				return (&item{Node: node}).label()
			}
		}
		return ""
	}
	all, _ := t.options(box, false)
	for _, o := range all {
		if name := o.label(); name != "" && o.States.Has(atspi.Selected) {
			return name
		}
	}
	return ""
}

// holdsChoice is whether the box itself holds the choice, as in GTK 3: there an option marked selected in its menu is only
// the highlighted one, and selecting it changes nothing in the app.
func (t *pane) holdsChoice(box *item) bool {
	if !box.Is("Selection") {
		return false
	}
	name, version := t.bus.Toolkit(t.app)
	return name == "gtk" && strings.HasPrefix(version, "3.")
}
