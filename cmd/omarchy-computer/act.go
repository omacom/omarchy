package main

import (
	"errors"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/atspi"
	"omarchy-computer/commitment"
)

var (
	// Pressing these at their center sets them to whatever value sits there.
	positional = setOf("slider, scroll bar, spin button, dial")
	selectable = setOf("list item, table cell, tree item, page tab")
	// What pressing a control means, by the names toolkits have for it, the likeliest first.
	presses = []string{"click", "press", "activate", "toggle", "check", "uncheck", "jump", "open", "select", "expand", "collapse"}
)

// deed is what pressing or filling a control came to.
type deed struct {
	Pressed *element `json:"pressed,omitempty"`
	Filled  *element `json:"filled,omitempty"`
	Via     string   `json:"via"`
	Entered bool     `json:"entered,omitempty"`
	Note    string   `json:"note,omitempty"`
}

// guarded runs a check that may be missing.
func guarded(check func() error) error {
	if check == nil {
		return nil
	}
	return check()
}

// until waits for something to be so, at most that long.
func until(most time.Duration, so func() bool) bool {
	for late := time.Now().Add(most); !so(); time.Sleep(15 * time.Millisecond) {
		if time.Now().After(late) {
			return false
		}
	}
	return true
}

func (p *pane) focused(it *item) bool {
	return p.bus.States([]atspi.Ref{it.Ref})[0].Has(atspi.Focused)
}

// grab gives a control the keyboard focus inside its window, without activating the window or touching the compositor's
// focus. Qt Quick drops keys sent to a hidden window until a control holds focus there.
func (p *pane) grab(it *item) bool {
	if it.Is("Action") {
		if at := slices.Index(p.bus.Actions(it.Ref), "set focus"); at >= 0 && p.bus.Act(it.Ref, at) {
			return true
		}
	}
	return it.Is("Component") && p.bus.Focus(it.Ref)
}

func (p *pane) onScreen(e *element) bool {
	w := p.window
	return e.spot != nil && w.Visible && w.X <= e.Center.X && e.Center.X < w.X+w.Width && w.Y <= e.Center.Y && e.Center.Y < w.Y+w.Height
}

// pressing is a press or a fill that is under way.
type pressing struct {
	*spotted
	before *element
	what   aimedAt
	c      *confirmation
	ready  func() error // what a sequence checks before each thing it does
}

func (a *pressing) enabled() error {
	if a.before.is("disabled") {
		return fail("%q is disabled", a.before.Name)
	}
	return nil
}

func (a *pressing) mark(action string) {
	if a.window.Visible && a.before.spot != nil {
		mark(action, a.before.X, a.before.Y, a.before.Width, a.before.Height)
	}
}

// act presses a control, or with text fills it.
func act(what aimedAt, text *string, enter bool, c *confirmation, ready func() error) (*deed, *window, error) {
	found, err := what.find()
	if err != nil {
		return nil, nil, err
	}
	if err := mayAct(found.window); err != nil {
		return nil, nil, err
	}
	a := &pressing{spotted: found, before: found.describe(found.it), what: what, c: c, ready: ready}
	a.place(a.before)
	if err := a.enabled(); err != nil {
		return nil, nil, err
	}
	if err := guarded(ready); err != nil {
		return nil, nil, err
	}
	editable := a.it.Is("EditableText") || a.before.is("editable")
	if text == nil || c.requested && !enter && (editable || a.it.Role != "combo box") {
		if err := a.approve(); err != nil {
			return nil, a.window, err
		}
	}
	var d *deed
	switch {
	case text == nil:
		d, err = a.press(editable)
	case a.it.private():
		err = fail("Refusing to fill a password or other secret: ask the person to type it themselves")
	case editable:
		d, err = a.fill(*text, enter)
	case a.it.Role != "combo box":
		err = usage("%q is a %s that takes no typing: --text fills editable fields only", a.before.Name, a.it.Role)
	case enter:
		err = usage("--enter submits a text field. Choose a combo box option with --text alone")
	default:
		a.mark("Choosing")
		d, err = a.choose(*text)
	}
	return d, a.window, err
}

// approve puts the press to the person if it is one that needs that, and then looks at all around it again: what they
// approved must be what is pressed.
func (a *pressing) approve() error {
	name := a.before.Name
	var around []field
	var err error
	if a.c.requested {
		if around, err = a.fields(a.it); err != nil {
			return err
		}
	}
	said, dialog, asked := "", false, a.c.requested || commitment.Bare(name)
	if asked {
		said, dialog = a.context(a.it)
	}
	question := ""
	if commitment.Answers(name, dialog, said) {
		question = said
	}
	if yes, err := a.c.check(request{label: name, question: func() string { return question }}); !yes || err != nil {
		return err
	}
	now, err := a.what.find()
	if err != nil {
		return err
	}
	if err := mayAct(now.window); err != nil {
		return err
	}
	changed := now.it.Ref != a.it.Ref || now.it.Role != a.it.Role || now.window.Address != a.window.Address || now.window.StableID != a.window.StableID ||
		now.it.label() != name
	if !changed {
		fields, err := now.fields(now.it)
		if err != nil {
			return err
		}
		nowSaid, nowDialog := now.context(now.it)
		changed = !same(fields, around) || nowSaid != said || nowDialog != dialog
	}
	if changed {
		return fail("The target changed during confirmation. List the controls again")
	}
	a.spotted, a.before = now, now.describe(now.it)
	a.place(a.before)
	if err := a.enabled(); err != nil {
		return err
	}
	return guarded(a.ready)
}

// after is the control as it is now, or as it was if acting on it removed it.
func (a *pressing) after() *element {
	if now := a.again(a.it); now != nil {
		e := a.describe(now)
		if a.place(e); e.Name != "" || a.before.Name == "" {
			return e
		}
	}
	gone := *a.before
	gone.States = []string{"gone"}
	return &gone
}

func (a *pressing) press(editable bool) (*deed, error) {
	it := a.it
	if positional[it.Role] {
		return nil, usage("%q is a %s: pressing it would set it to wherever its center is; focus it and use key Left, Right, Up or Down", a.before.Name, it.Role)
	}
	var names []string
	if it.Is("Action") {
		names = a.bus.Actions(it.Ref)
	}
	// An item's "activate" is a double-click, not a selection (GTK's row-activated): select it, or click it as a person would.
	isItem := selectable[it.Role] && !slices.Contains(names, "click") && !slices.Contains(names, "press")
	usable := slices.DeleteFunc(slices.Clone(presses), func(name string) bool {
		// Nor does a field of GTK 4's: its "activate" is Enter.
		return !slices.Contains(names, name) || (isItem || editable) && (name == "activate" || name == "open")
	})
	if len(usable) > 0 && !(isItem && !slices.Contains(usable, "select") && a.onScreen(a.before)) {
		a.mark("Pressing")
		if err := guarded(a.ready); err != nil {
			return nil, err
		}
		acting(firstSign, editable) // of a field that is pressed, the focus may be all there is to see
		if a.bus.Act(it.Ref, slices.Index(names, usable[0])) {
			a.settled()
			return &deed{Pressed: a.after(), Via: "action:" + usable[0]}, nil
		}
	}
	if editable {
		a.mark("Focusing")
		if acting(keySign, true); a.grab(it) { // the focus is all there is to see
			time.Sleep(20 * time.Millisecond)
			return &deed{Pressed: a.after(), Via: "focus"}, nil
		}
	}
	if it.Role == "page tab" {
		if done, err := a.turnTo(); done || err != nil {
			return &deed{Pressed: a.after(), Via: "selection"}, err
		}
	}
	why := "has no press action"
	if isItem {
		why = "is selected by a click"
	}
	acting(firstSign, false)
	if err := a.click(a.before, why); err != nil {
		return nil, err
	}
	a.settled()
	return &deed{Pressed: a.after(), Via: "pointer"}, nil
}

// turnTo turns to a tab through its tab list, which does what a click on it does without needing the pointer to land.
func (a *pressing) turnTo() (bool, error) {
	place := a.bus.Places([]atspi.Ref{a.it.Ref})[0]
	if a.it.up == nil || place < 0 || !a.it.up.Is("Selection") {
		return false, nil
	}
	a.mark("Pressing")
	if err := guarded(a.ready); err != nil {
		return false, err
	}
	acting(firstSign, false)
	if !a.bus.Select(a.it.up.Ref, place) || !a.bus.States([]atspi.Ref{a.it.Ref})[0].Has(atspi.Selected) {
		return false, nil
	}
	a.settled()
	return true, nil
}

// click clicks a control's center as a person would, only once its window has focus and nothing covers it.
func (a *pressing) click(e *element, why string) error {
	w := a.window
	if w.Workspace == agentWorkspace {
		// The person may be looking at it, or put it away mid-click: nothing on the agent's workspace is clicked.
		return fail("%q %s, and it is on the agent's workspace, where nothing is clicked", e.Name, why)
	}
	if !a.onScreen(e) {
		return fail("%q %s, and it is not on screen to click", e.Name, why)
	}
	uncovered := func(w *window, among []*window) error {
		if above := covering(w, area{e.Center.X, e.Center.Y, 1, 1}, true, among); above != nil {
			return fail("%q %s, and %s covers it", e.Name, why, above).with(object{"covering": above.seen()})
		}
		return nil
	}
	check := func() error {
		all, err := windows()
		if err != nil {
			return err
		}
		now := at(all, w.Address)
		if now == nil || !now.Visible || !now.Focused || now.Pid != w.Pid || now.StableID != w.StableID || now.Workspace != w.Workspace ||
			now.X != w.X || now.Y != w.Y || now.Width != w.Width || now.Height != w.Height {
			return fail("%s moved, left the screen or lost focus: nothing was clicked", w.Class)
		}
		return first(uncovered(now, all), guarded(a.ready))
	}
	all, err := windows()
	if err := first(err, uncovered(w, all)); err != nil {
		return err
	}
	if err := focus(w); err != nil {
		return err
	}
	if err := check(); err != nil {
		return err
	}
	_, err = pointerClick(point{float64(e.Center.X), float64(e.Center.Y)}, "left", false, check)
	return err
}

func (a *pressing) inSheet() bool {
	return a.it.Role == "table cell" && a.it.up != nil && a.it.up.Role == "table" && a.it.up.Children >= 1_000_000
}

func trimmed(text string) string { return strings.TrimRight(text, " \t\r\n\v\f") }

var digit = regexp.MustCompile(`\d`)

func (a *pressing) fill(text string, enter bool) (*deed, error) {
	a.mark("Filling")
	d := &deed{Via: "accessibility"}
	acting(keySign, false)
	if !a.it.Is("EditableText") || !a.bus.Fill(a.it.Ref, text) {
		d.Via = "keyboard"
		if err := a.typeIn(text); err != nil {
			return nil, err
		}
	}
	d.Filled = a.after()
	if !a.it.Is("Text") {
		d.Note = "The field publishes no text to check the fill by; confirm it with a screenshot"
		if enter {
			d.Note += ", then press Enter yourself."
		} else {
			d.Note += "."
		}
		return d, nil
	}
	if reads := a.whole(a.it); trimmed(reads) != trimmed(text) { // fields may trim trailing spaces or keep a final newline
		shown := reads
		if len([]rune(reads)) > 200 {
			shown = cut(reads, 200) + "…"
		}
		if was := a.before.worth(); a.inSheet() && reads != "" && (strings.HasPrefix(text, "=") || reads != was && (digit.MatchString(text) || fold(reads) == fold(text))) {
			// A sheet shows a formula's result, or a number or date in its own way.
			still := "shows"
			if reads == was {
				still = "still shows"
			}
			d.Note = quoted(a.before.Name) + " " + still + " " + quoted(shown) + " for what was entered"
			return d, nil
		}
		return nil, fail("%s reads %s after filling it, not the text given", quoted(a.before.Name), quoted(shown)).with(object{"filled": d.Filled, "via": d.Via})
	}
	if !enter {
		return d, nil
	}
	return a.enter(d)
}

var errMoved = errors.New("the focus moved")

const notEntered = "Enter was not sent: the field does not hold focus in its window. Press the field, then send key Return with its --window"

// enter presses Return in a field that was filled, only while that has the focus.
func (a *pressing) enter(d *deed) (*deed, error) {
	ours := a.window.Workspace == agentWorkspace
	if err := guarded(a.ready); err != nil {
		return nil, err
	}
	switch {
	case !ours:
		if err := focus(a.window); err != nil {
			return nil, err
		}
		if !d.Filled.is("focused") {
			a.bus.Focus(a.it.Ref)
		}
		if err := a.awaitFocus(); err != nil {
			return nil, err
		}
	case !d.Filled.is("focused"):
		if !a.window.Visible {
			a.grab(a.it)
		}
		// What Enter would do is only seen once the field has focus.
		if !until(time.Second, func() bool { return a.focused(a.it) }) {
			d.Note = notEntered
			return d, nil
		}
	}
	recheck, err := confirmActivation(a.window, true, a.c, func() (*window, error) { return findWindow(a.window.Address) }, "")
	if err != nil {
		return nil, err
	}
	still := func() error {
		if ours {
			if err := guarded(a.ready); err != nil {
				return err
			}
			if !a.focused(a.it) {
				return errMoved
			}
			if err := guarded(recheck); err != nil {
				return err
			}
		} else if err := first(a.awaitFocus(), guarded(recheck), guarded(a.ready)); err != nil {
			return err
		}
		acting(firstSign, false)
		return nil
	}
	if ours { // Return is addressed to the agent's window, shown or not
		_, err = sendKeysTo(a.window, []string{"Return"}, "", still)
	} else {
		_, err = sendKeys([]string{"Return"}, "", a.window, still, 0)
	}
	switch {
	case err == nil:
		d.Entered = true
	case errors.Is(err, errMoved):
		d.Note = notEntered
	case !ours:
		return nil, err
	case recheck != nil || a.ready != nil:
		return nil, failed(err).with(object{"filled": d.Filled, "via": d.Via})
	default: // refused before it went out, as for an XWayland window while one has focus
		d.Note = "Enter was not sent: " + err.Error()
	}
	return d, nil
}

// awaitFocus waits for a field to take keyboard focus, so select-all and typing cannot land elsewhere.
func (a *pressing) awaitFocus() error {
	if !until(time.Second, func() bool { return a.focused(a.it) }) {
		return fail("Clicked %q but it did not take keyboard focus, so nothing was typed", a.before.Name)
	}
	return nil
}

// typeIn fills a field through the keyboard, for one that takes no text directly.
func (a *pressing) typeIn(text string) error {
	if strings.ContainsAny(text, "\n\r\t") {
		return usage("This field needs accessibility editing for line breaks or tabs")
	}
	name, w := a.before.Name, a.window
	// A Chromium field often has Text and Component but no EditableText. Its accessible can focus it without guessing where
	// Chromium drew the input or asking the pointer to move.
	focused := false
	if w.Visible && w.Workspace != agentWorkspace {
		if err := guarded(a.ready); err != nil {
			return err
		}
		if err := focus(w); err != nil {
			return err
		}
		focused = a.focused(a.it) || a.grab(a.it) && until(time.Second, func() bool { return a.focused(a.it) })
	}
	if !focused {
		now := a.after()
		if now.Name != name || now.Role != a.it.Role || now.is("disabled") || now.is("gone") || now.spot == nil != (a.before.spot == nil) || now.spot != nil && now.Center != a.before.Center {
			return fail("%q changed before it could be focused. List the controls again", name)
		}
		if err := a.click(now, "takes no text directly"); err != nil {
			return err
		}
		if err := a.awaitFocus(); err != nil {
			return err
		}
	}
	here := func() error {
		if err := guarded(a.ready); err != nil {
			return err
		}
		active, err := activeAddress()
		if err == nil && active != w.Address {
			err = fail("%q no longer accepts typing, so typing stopped", name)
		}
		return err
	}
	ready := func() error {
		now := a.again(a.it)
		if now == nil || !now.States.Has(atspi.Focused) || !now.States.Has(atspi.Editable) || !now.States.Has(atspi.Enabled) ||
			now.Role != a.it.Role || now.label() != name || now.private() {
			return fail("%q no longer accepts typing, so typing stopped", name)
		}
		return here()
	}
	reads := func() bool { return trimmed(a.whole(a.it)) == trimmed(text) }
	if a.inSheet() {
		// ctrl+a is the whole sheet here. Typing replaces the cell, Delete drops an ending the app suggested, and only Return
		// puts it in. Both go to the cell's own editor, which has focus while it is typed in and holds the text.
		var err error
		if text == "" {
			_, err = sendKeys([]string{"Delete"}, "", w, ready, 0)
		} else if _, err = sendKeys(nil, text, w, ready, 0); err == nil {
			time.Sleep(50 * time.Millisecond)
			_, err = sendKeys([]string{"Delete", "Return"}, "", w, func() error {
				if !a.editing(text) {
					return fail("%q is no longer being typed in, so its text was not entered. Look at the window before going on", name)
				}
				return here()
			}, 0)
		}
		until(400*time.Millisecond, reads)
		return err
	}
	combos := []string{"ctrl+a"}
	if text == "" {
		combos = append(combos, "BackSpace")
	}
	_, err := sendKeys(combos, text, w, ready, 32)
	if err == nil && a.it.Is("Text") {
		until(300*time.Millisecond, reads)
	}
	return err
}

// editing is whether what has focus in the window is an editor that holds this text, and maybe an ending the app suggests.
func (a *pressing) editing(text string) bool {
	start := fold(words(text))
	return until(150*time.Millisecond, func() bool {
		a.look(false)
		return slices.ContainsFunc(a.items, func(it *item) bool {
			return it.States.Has(atspi.Focused) && it.Role != "table" && it.Role != "table cell" && strings.HasPrefix(fold(words(a.whole(it))), start)
		})
	})
}

// choose sets a combo box to one of its options.
func (a *pressing) choose(text string) (*deed, error) {
	wanted, box := fold(strings.TrimSpace(text)), a.before.Name
	if wanted == "" {
		return nil, usage("Give the name of an option to choose")
	}
	all, err := a.options(a.it, true)
	if err != nil {
		return nil, err
	}
	if len(all) == 0 {
		return nil, notFound("Open %q first to see the options this app provides", box)
	}
	var exact, similar, matches []option
	for _, o := range all {
		if name := fold(o.label()); name == wanted {
			exact = append(exact, o)
		} else if strings.Contains(name, wanted) {
			similar = append(similar, o)
		}
	}
	if len(exact) > 0 {
		similar = exact
	}
	for _, o := range similar {
		if o.enabled() {
			matches = append(matches, o)
		}
	}
	if len(exact) > 0 && len(matches) == 0 {
		return nil, fail("Option %q in %q is disabled", exact[0].label(), box)
	}
	if len(matches) != 1 {
		if len(matches) == 0 {
			matches = all
		}
		var told []object
		for _, o := range matches[:min(len(matches), 20)] {
			if name := o.label(); name != "" {
				told = append(told, object{"option": name})
			}
		}
		return nil, notFound("%q has no one enabled option %q: use its full name or open the combo box", box, text).with(object{"candidates": told})
	}
	o, holder := matches[0], a.holdsChoice(a.it)
	name := o.label()
	filled := *a.before
	filled.Value = name
	d := &deed{Filled: &filled, Via: "selection"}
	// The box counts rows, which are its menu's items one for one unless the menu has menus in it.
	rows := holder && !slices.ContainsFunc(all, func(other option) bool { return other.list != o.list || other.Children > 0 })
	if rows && a.bus.IsSelected(a.it.Ref, o.index) || !holder && o.States.Has(atspi.Selected) {
		return d, nil
	}
	if err := a.approveOption(o, name); err != nil {
		return nil, err
	}
	names := []string{}
	if o.Is("Action") {
		names = a.bus.Actions(o.Ref)
	}
	var ways []func() bool
	if rows {
		ways = append(ways, func() bool { return a.bus.Select(a.it.Ref, o.index) })
	} else if at := slices.Index(names, "click"); holder && at >= 0 {
		ways = append(ways, func() bool { return a.bus.Act(o.Ref, at) })
	} else if o.lists {
		ways = append(ways, func() bool { return a.bus.Select(o.list, o.index) })
	}
	if at := slices.Index(names, "select"); at >= 0 {
		ways = append(ways, func() bool { return a.bus.Act(o.Ref, at) })
	}
	if len(ways) == 0 {
		return nil, fail("%q does not let accessibility select %q: open the combo box and press its option", box, name)
	}
	chosen := func() bool {
		now := a.again(a.it)
		return now != nil && a.chosen(now) == name || !holder && a.bus.States([]atspi.Ref{o.Ref})[0].Has(atspi.Selected)
	}
	for _, way := range ways {
		if err := guarded(a.ready); err != nil {
			return nil, err
		}
		acting(firstSign, false)
		accepted, wait := way(), 150*time.Millisecond
		if accepted {
			wait = 500 * time.Millisecond
		}
		if until(wait, chosen) {
			return d, nil
		}
		if accepted {
			break // the app took the choice, so it is not sent again
		}
	}
	return nil, fail("%q did not report %q selected", box, name)
}

func (a *pressing) approveOption(o option, name string) error {
	said, _ := a.context(a.it)
	var around []field
	var err error
	if a.c.requested {
		if around, err = a.fields(a.it); err != nil {
			return err
		}
	}
	if yes, err := a.c.check(request{label: name, question: func() string { return a.before.Name + "\n" + said }}); !yes || err != nil {
		return err
	}
	w, err := windowAt(a.window.Address)
	if err != nil {
		return err
	}
	if w == nil || w.Pid != a.window.Pid {
		return fail("The window closed during confirmation")
	}
	if err := mayAct(w); err != nil {
		return err
	}
	now := a.bus.Load([]atspi.Ref{o.Ref})[0]
	if now == nil || !(&item{Node: now}).enabled() || (&item{Node: now}).label() != name || a.bus.Nth(o.list, []int{o.index})[0] != o.Ref {
		return fail("The option changed during confirmation. List its options again")
	}
	a.look(false)
	box := a.find(a.it.Ref)
	if box == nil {
		return fail("The window around it changed during confirmation. List the controls again")
	}
	fields, err := a.fields(box)
	if err != nil {
		return err
	}
	if again, _ := a.context(box); again != said || !same(fields, around) {
		return fail("The window around it changed during confirmation. List the controls again")
	}
	a.it = box
	return nil
}

// focusedSecret is the name of the password or other secret field that holds focus in a window, if one does.
func focusedSecret(w *window) string {
	if w.Pid == 0 {
		return ""
	}
	p, err := aimAt(w, false)
	if err != nil {
		return ""
	}
	for _, it := range p.items[1:] {
		if it.States.Has(atspi.Focused) {
			if !it.private() {
				return ""
			}
			if name := it.label(); name != "" {
				return name
			}
			return it.Role
		}
	}
	return ""
}

// activation is what Enter or Space would press: the focused control, or the button that sends the form it is in.
type activation struct {
	name           string
	focused, path  []int
	role, question string
	fields         []field
}

func activationTarget(w *window, enter, check bool) (*activation, error) {
	if w.Pid == 0 {
		return nil, nil
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil, nil //nolint:nilerr // an app that publishes nothing has nothing to say of it
	}
	i := slices.IndexFunc(p.items[1:], func(it *item) bool { return it.States.Has(atspi.Focused) })
	if p.short && enter && (i < 0 || p.items[1+i].States.Has(atspi.Editable)) {
		return nil, fail("This window is too large to see what Enter would press: press the button itself")
	}
	if i < 0 {
		return nil, nil
	}
	it := p.items[1+i]
	made := &activation{name: it.label(), focused: it.path, path: it.path, role: it.Role}
	if it.secret() {
		made.name = it.Role
	}
	asks := func(it *item) string {
		if said, dialog := p.context(it); commitment.Answers(it.label(), dialog, said) {
			return said
		}
		return ""
	}
	if enter && it.States.Has(atspi.Editable) {
		var form *item
		for up := it.up; up != nil && form == nil; up = up.up {
			if approvalScopes[up.Role] {
				form = up
			}
		}
		// With no form around it, as in many a chat window, a Send button right beside the field says what Enter does.
		near := it.path[:max(len(it.path)-2, min(len(it.path)-1, 1))]
		if form != nil {
			near = form.path
		}
		for _, button := range p.items {
			if !button.within(near) || button.Role != "button" && button.Role != "push button" {
				continue
			}
			loss := commitment.Consequence(button.label(), func() string {
				if form == nil {
					return ""
				}
				return asks(button)
			})
			if form != nil && loss != "" || loss == commitment.Sends {
				it, made.name, made.path, made.role = button, button.label(), button.path, button.Role
				break
			}
		}
	}
	if commitment.Bare(made.name) {
		made.question = asks(it)
	}
	if check {
		if made.fields, err = p.fields(it); err != nil {
			return nil, err
		}
	}
	return made, nil
}

// confirmActivation puts what a key would press to the person if that needs it, and then returns what looks at it again
// just before the key goes. shortcut is the keys as they are typed, where they are no Enter or Space.
func confirmActivation(w *window, enter bool, c *confirmation, current func() (*window, error), shortcut string) (func() error, error) {
	var target *activation
	var err error
	if w != nil {
		if target, err = activationTarget(w, enter, c.requested); err != nil {
			return nil, err
		}
	}
	r := request{label: "Press Space"}
	switch {
	case shortcut != "":
		r.label = "Press " + shortcut
	case target != nil:
		r.label = target.name
	case enter:
		r.label = "Press Enter"
	}
	if target != nil {
		r.question = func() string { return target.question }
		if enter && !slices.Equal(target.focused, target.path) {
			r.action = `Press Enter near "` + r.label + `"`
		}
	}
	if yes, err := c.check(r); !yes || err != nil {
		return nil, err
	}
	recheck := func() error {
		now, err := current()
		if err != nil {
			return err
		}
		if now != nil {
			if err := mayAct(now); err != nil {
				return err
			}
			if w != nil && now.Address == w.Address && now.Pid == w.Pid {
				if latest, err := activationTarget(now, enter, true); err == nil && same(latest, target) {
					return nil
				}
			}
		}
		return fail("The focused control changed during confirmation")
	}
	return recheck, recheck()
}

// focusForKeys makes sure that a hidden Qt window on the agent's workspace has a control with focus before keys go to it.
// Qt Quick has none while the window was never activated, and then drops them.
func focusForKeys(w *window, typing bool) error {
	bus, woke, err := accessibility()
	if err != nil || w.Pid == 0 {
		return nil //nolint:nilerr // best-effort Qt focus; unavailable accessibility bus is non-fatal
	}
	wait := time.Duration(0)
	if woke {
		wait = 1500 * time.Millisecond
	}
	if app := appOf(bus, w.Pid, wait); app.None() {
		return nil
	} else if name, _ := bus.Toolkit(app); name != "Qt" {
		return nil
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil //nolint:nilerr // best-effort Qt focus; app without accessibility tree is non-fatal
	}
	var editable []*item
	for _, it := range p.items[1:] {
		if it.States.Has(atspi.Focused) {
			return nil
		}
		if it.States.Has(atspi.Focusable) && it.States.Has(atspi.Enabled) && (it.States.Has(atspi.Editable) || it.Is("EditableText")) {
			editable = append(editable, it)
		}
	}
	switch {
	case !p.complete || len(editable) == 0:
	case len(editable) == 1:
		if it := editable[0]; it.secret() || p.grab(it) && until(300*time.Millisecond, func() bool { return p.focused(it) }) {
			return nil
		}
		if typing {
			return fail("Could not focus the editable field in %s. Press one first, or fill it with press --text", w.Class)
		}
	case typing:
		return fail("%s has %d editable fields and none is focused on the hidden agent workspace: press one first, or fill it with press --text",
			w.Class, len(editable))
	}
	return nil
}

// windowText is what the read command tells.
type windowText struct {
	Window    seen   `json:"window"`
	Text      string `json:"text"`
	Truncated string `json:"truncated,omitempty"`
	Hint      string `json:"hint,omitempty"`
}

func readWindow(name string, limit int, own bool) (*windowText, error) {
	w, err := findWindow(name)
	if err != nil {
		return nil, err
	}
	if own {
		if err := mayAct(w); err != nil {
			return nil, err
		}
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil, err
	}
	told := &windowText{Window: w.seen()}
	var lines []string
	var hidden [][]int
	var row *item // the sheet the last cell was in, and its row there
	rowAt, total := 0, 0
	for _, it := range p.items {
		if slices.ContainsFunc(hidden, it.within) {
			continue
		}
		if it.secret() {
			hidden = append(hidden, it.path) // nor anything inside it
			continue
		}
		var text string
		switch {
		case it.length > keptText && limit-total > keptText:
			text = deref(p.bus.Texts([]atspi.Ref{it.Ref}, []int{min(it.length, limit-total)})[0])
		case it.length > 0:
			text = cut(it.text, limit-total)
		case labelRoles[it.Role] || it.Role == "list item" && it.Children == 0:
			text = cut(strings.TrimSpace(it.Name), limit-total) // Qt Quick and some GTK labels carry their text only as the name
		}
		// A container's text repeats its children's, which appear as U+FFFC placeholders; keep the leaves.
		if text = plainName(text); text == "" || len(lines) > 0 && text == lines[len(lines)-1] {
			continue
		}
		columns := 0
		if it.up != nil {
			columns = p.sheets[it.up]
		}
		if columns > 0 { // a sheet's rows a line each, or nothing says which cells go together
			text = it.label() + ": " + text
			at := it.path[len(it.path)-1] / columns
			if row == it.up && rowAt == at {
				lines[len(lines)-1] += " | " + text
			} else {
				lines = append(lines, text)
			}
			row, rowAt = it.up, at
		} else {
			lines, row = append(lines, text), nil
		}
		if total += len([]rune(text)) + 1; total >= limit {
			break
		}
	}
	told.Text = strings.Join(lines, "\n")
	if total >= limit {
		told.Truncated = "Stopped at " + strconv.Itoa(limit) + " characters; pass --limit for more"
	} else if !p.complete {
		told.Truncated = "The window is too large to read whole; this is the text found first"
	}
	if len(lines) == 0 {
		told.Hint = "This window publishes no text to read; work from a screenshot."
	}
	return told, nil
}
