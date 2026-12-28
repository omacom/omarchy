package main

import (
	"cmp"
	"encoding/json"
	"os"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"unicode"

	"omarchy-computer/atspi"
)

// known is a control as it is kept for the commands that follow, which know it by its number.
type known struct {
	N      int      `json:"n"`
	Path   []int    `json:"path"`
	Trail  []string `json:"trail"`
	Role   string   `json:"role"`
	Name   string   `json:"name"`
	Value  any      `json:"value"`
	States []string `json:"states"`
	Cut    bool     `json:"cut,omitempty"`
	Boxed  bool     `json:"boxed,omitempty"`
}

type listing struct {
	Address  string   `json:"address"`
	Pid      int      `json:"pid"`
	Frame    int      `json:"frame"`
	StableID string   `json:"stable_id"`
	Top      int      `json:"top"` // the highest number given out, as none is ever used twice
	Whole    bool     `json:"whole"`
	Elements []*known `json:"elements"`
}

// alike is whether two are the same kind of control in the same row, which their values do not tell.
func (l *known) alike(o *known) bool {
	return l.Role == o.Role && l.Name == o.Name && slices.Equal(l.Trail, o.Trail)
}

func (l *known) stands(among []*known) bool {
	return slices.ContainsFunc(among, func(o *known) bool { return slices.Equal(l.Path, o.Path) && l.alike(o) && l.Value == o.Value })
}

func (e *element) known() *known {
	return &known{N: e.N, Path: e.it.path, Trail: e.it.trail(), Role: e.Role, Name: e.Name, Value: e.Value, States: e.States, Cut: e.Cut, Boxed: e.Boxed}
}

func readListing(address string) *listing {
	path, err := controlsFile(address)
	if err != nil {
		return nil
	}
	said, err := os.ReadFile(path)
	kept := &listing{}
	if err != nil || json.Unmarshal(said, kept) != nil || kept.Address == "" || slices.Contains(kept.Elements, nil) {
		return nil
	}
	return kept
}

// kept is this window's own listing, if it is still the same app and frame. Otherwise only the numbers given out stay used.
func (p *pane) kept() *listing {
	kept := readListing(p.window.Address)
	switch {
	case kept == nil:
		return &listing{}
	case kept.Pid != p.window.Pid || kept.Frame != p.index || kept.StableID != p.window.StableID:
		return &listing{Top: kept.Top}
	}
	return kept
}

func plainName(name string) string { return strings.TrimSpace(strings.ReplaceAll(name, "\ufffc", "")) }

func hasLetter(text string) bool {
	return strings.ContainsFunc(text, func(r rune) bool { return unicode.IsLetter(r) || unicode.IsNumber(r) })
}

func firstWords(row string) string {
	for part := range strings.SplitSeq(row, "|") {
		if hasLetter(part) {
			return part
		}
	}
	return ""
}

// sameRole knows a button by the name that accessibility gave it before too.
func sameRole(is, asked string) bool {
	return strings.TrimPrefix(is, "push ") == strings.TrimPrefix(asked, "push ")
}

// list is each control that passes the filters, unnumbered.
func (p *pane) list(limit int, find, role string) []*element {
	var found []*element
	wanted := fold(find)
	for _, it := range p.items[1:] {
		if role != "" && !sameRole(it.Role, role) || !it.isControl() {
			continue
		}
		e := p.describe(it)
		if e.Name == "" && e.Value == nil {
			continue
		}
		if value, is := e.Value.(string); is && value != "" && it.inSecret() {
			e.Value = ""
		}
		// The nearest enclosing label that says something the name does not: a cell repeating its button's name is skipped for
		// the row around it.
		shown := ""
		trail := it.trail()
		for i := len(trail) - 1; i >= 0 && e.Row == ""; i-- {
			kind, label, _ := strings.Cut(trail[i], ":")
			if label = plainName(label); label != "" && label != e.Name {
				e.Row = label
				if lineRoles[kind] { // a dialog's or a tab's title would match everything inside it
					shown = firstWords(label)
				}
			}
		}
		if wanted != "" && !slices.ContainsFunc([]string{e.Name, e.worth(), shown}, func(text string) bool { return strings.Contains(fold(text), wanted) }) {
			continue
		}
		// A cell or item that only repeats the name of a control inside it is the same thing listed twice, and a press by that
		// name would be ambiguous: keep the control.
		found = slices.DeleteFunc(found, func(f *element) bool { return it.within(f.it.path) && f.Name == e.Name })
		if found = append(found, e); len(found) > limit { // one spare, in case the next control folds the last one away
			break
		}
	}
	return found[:min(limit, len(found))]
}

// renumber gives each control the number it had in the window's kept listing, and new ones numbers never used before in it,
// so a number a caller remembers never comes to mean a different control. A control keeps its number by being at the same
// place in the tree, or by being the only one of its kind in both whole listings; two alike that moved, or one seen only in
// a partial listing, get new numbers.
func renumber(found []*element, kept *listing, whole bool) {
	old, now := slices.Clone(kept.Elements), make([]*known, len(found))
	top := kept.Top
	for _, l := range old {
		top = max(top, l.N)
	}
	for i, e := range found {
		now[i] = e.known()
	}
	take := func(i, at int) {
		found[i].N = old[at].N
		old = slices.Delete(old, at, at+1)
	}
	for i, l := range now {
		if at := slices.IndexFunc(old, func(o *known) bool { return o.alike(l) && slices.Equal(o.Path, l.Path) }); at >= 0 && !twinMoved(old[at], l.Value, kept.Elements, now) {
			take(i, at)
		}
	}
	// A control that moved inherits a number only when it is the one control of its kind on both sides, counted over whole
	// listings: a filtered or cut-short one cannot show that it has no twin.
	count := func(l *known, among []*known) (n int) {
		for _, o := range among {
			if o.alike(l) {
				n++
			}
		}
		return n
	}
	for i, l := range now {
		if found[i].N == 0 && whole && kept.Whole && count(l, now) == 1 && count(l, kept.Elements) == 1 {
			if at := slices.IndexFunc(old, l.alike); at >= 0 {
				take(i, at)
			}
		}
		if found[i].N == 0 {
			top++
			found[i].N = top
		}
	}
}

// twinMoved is whether a control listed with one value now holds the one a twin of the same kind held, which is not still in
// its own place holding it: then the twin more likely moved here than this was edited.
func twinMoved(was *known, value any, all, now []*known) bool {
	return value != was.Value && value != nil && value != "" && slices.ContainsFunc(all, func(o *known) bool {
		return o.alike(was) && o.Value == value && !o.stands(now)
	})
}

// keep numbers these and keeps them, for the window and as what a bare number refers to. A partial listing is merged into
// what was kept, since it says nothing about the controls it left out. It returns what was kept before.
func (p *pane) keep(found []*element, whole bool) (*listing, error) {
	dir, err := runtimeDir()
	if err != nil {
		return nil, err
	}
	// Two commands at once must not hand out the same number.
	lock, err := os.OpenFile(filepath.Join(dir, ".controls."+p.window.Address+".lock"), os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return nil, err
	}
	defer lock.Close()
	if err := syscall.Flock(int(lock.Fd()), syscall.LOCK_EX); err != nil {
		return nil, err
	}
	kept := p.kept()
	renumber(found, kept, whole)
	now := &listing{Address: p.window.Address, Pid: p.window.Pid, Frame: p.index, StableID: p.window.StableID, Top: kept.Top, Whole: whole, Elements: []*known{}}
	for _, e := range found {
		now.Elements = append(now.Elements, e.known())
	}
	if !whole {
		// What this listing left out stays, but not an old number at a place that a control shown now holds.
		for _, old := range kept.Elements {
			if !slices.ContainsFunc(now.Elements, func(l *known) bool { return l.N == old.N || slices.Equal(l.Path, old.Path) }) {
				now.Elements = append(now.Elements, old)
			}
		}
		slices.SortStableFunc(now.Elements, func(a, b *known) int { return slices.Compare(a.Path, b.Path) })
	}
	for _, l := range now.Elements {
		now.Top = max(now.Top, l.N)
	}
	for _, address := range []string{p.window.Address, ""} {
		path, err := controlsFile(address)
		if err != nil {
			return nil, err
		}
		part := path + "." + strconv.Itoa(os.Getpid())
		if err := os.WriteFile(part, encoded(now), 0o600); err != nil {
			return nil, err
		}
		if err := os.Rename(part, path); err != nil { // a press reading it never sees half of one
			return nil, err
		}
	}
	return kept, nil
}

// controlList is what the controls command tells.
type controlList struct {
	Window    seen       `json:"window"`
	Controls  []*element `json:"controls"`
	Find      string     `json:"find,omitempty"`
	Truncated string     `json:"truncated,omitempty"`
	Hint      string     `json:"hint,omitempty"`
}

func listControls(name string, limit int, find, role string, scroll, own bool) (*controlList, error) {
	if scroll && (find == "" || limit < 2) {
		return nil, usage("--scroll needs --find and a limit of at least 2 to check the match is unique")
	}
	w, err := findWindow(name)
	if err != nil {
		return nil, err
	}
	if own || scroll {
		if err := mayAct(w); err != nil {
			return nil, err
		}
	}
	if scroll {
		if err := scrollTo(w, find, role); err != nil {
			return nil, err
		}
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil, err
	}
	found := p.list(limit, find, role)
	p.place(found...)
	if _, err := p.keep(found, find == "" && role == "" && len(found) < limit && p.complete); err != nil {
		return nil, err
	}
	told := &controlList{Window: w.seen(), Controls: append([]*element{}, found...), Find: find}
	if len(found) >= limit {
		told.Truncated = "Stopped at " + strconv.Itoa(limit) + "; pass --limit for more"
	} else if !p.complete {
		told.Truncated = "The window is too large to list whole; these are the controls found first"
	}
	if len(found) == 0 {
		if told.Hint = silentHint(w); find != "" || role != "" {
			told.Hint = `No control matches "` + cmp.Or(find, role) + `"`
		}
	}
	return told, nil
}

// scrollTo brings the one control that matches into view.
func scrollTo(w *window, find, role string) error {
	p, err := aimAt(w, true)
	if err != nil {
		return err
	}
	matches := p.list(2, find, role)
	if !p.complete || len(matches) > 1 {
		return notFound("The search did not identify one control to scroll to: narrow --find or add --role")
	}
	if len(matches) == 0 {
		return nil
	}
	e := matches[0]
	if p.place(e); e.it.States.Has(atspi.Showing) && p.onScreen(e) {
		return nil
	}
	if !e.it.Is("Component") || !p.bus.ScrollTo(e.it.Ref) {
		return fail("This app does not let accessibility scroll to that control")
	}
	return nil
}

func windowCommand(verb, address string, more ...string) string {
	line := []string{"omarchy", "agent", "computer", verb}
	if address != "" {
		line = append(line, "--window", address)
	}
	if foreground && !ownDesktop { // in the agent's desktop, --foreground would leave it for the person's screen
		line = append(line, "--foreground")
	}
	return shell(append(line, more...))
}

// spotted is a control in a window that was looked at for it.
type spotted struct {
	*pane
	it *item
}

// byNumber is control n of the last listing shown, or with a window's address, of that window's own listing, and then nil
// where that has none.
func byNumber(n int, only string) (*spotted, error) {
	kept := readListing(only)
	at := -1
	if kept != nil {
		at = slices.IndexFunc(kept.Elements, func(l *known) bool { return l.N == n })
	}
	if only != "" && (at < 0 || kept.Address != only) {
		return nil, nil
	}
	if kept == nil {
		return nil, notFound("No controls are numbered yet. Run `%s` first.", windowCommand("controls", ""))
	}
	if at < 0 {
		return nil, notFound("Control %d is absent from the last list. Run `%s`, then use a number from that list.", n, windowCommand("controls", kept.Address))
	}
	was := kept.Elements[at]
	w, err := windowAt(kept.Address)
	if err != nil {
		return nil, err
	}
	if w == nil {
		return nil, notFound("The window those controls belonged to has closed")
	}
	if kept.StableID != "" && w.StableID != kept.StableID {
		return nil, notFound("The window those controls belonged to was replaced. Run `%s` again.", windowCommand("controls", kept.Address))
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil, err
	}
	if it := p.atPath(was.Path); it != nil && p.index == kept.Frame && w.Pid == kept.Pid {
		if now := p.describe(it).known(); now.alike(was) && !twinMoved(was, now.Value, kept.Elements, p.standing(kept.Elements)) {
			return &spotted{p, it}, nil
		}
	}
	return nil, notFound("Control %d has changed since it was listed. Run `%s` again.", n, windowCommand("controls", kept.Address))
}

// standing is what is at the places of these now.
func (p *pane) standing(all []*known) (now []*known) {
	for _, l := range all {
		if it := p.atPath(l.Path); it != nil {
			now = append(now, p.describe(it).known())
		}
	}
	return now
}

func windowAt(address string) (*window, error) {
	all, err := windows()
	return at(all, address), err
}

// byName is the one control a name clearly means: an exact name, or the only one whose name begins with the words given,
// three letters or more. Anything looser is a guess, so it lists the candidates instead. absent is where a whole search
// found nothing like it.
func byName(name, window, role string) (found *spotted, absent bool, err error) {
	w, err := findWindow(window)
	if err != nil {
		return nil, false, err
	}
	p, err := aimAt(w, false)
	if err != nil {
		return nil, false, err
	}
	it, among := p.named(name, role)
	if it != nil {
		return &spotted{p, it}, false, nil
	}
	var more []string
	if role != "" {
		more = []string{"--role=" + role}
	}
	if len(among) == 0 {
		if !p.complete {
			return nil, false, notFound("No control named %q in the part of %s that could be searched; it is too large to search whole, so work from a screenshot", name, w.Class)
		}
		return nil, true, notFound("No control in %s is named %q. Run `%s` to find its current label.", w.Class, name, windowCommand("controls", w.Address, more...))
	}
	told := make([]*element, min(len(among), 20))
	for i := range told {
		told[i] = p.describe(among[i])
	}
	p.place(told...)
	command := windowCommand("controls", w.Address, append([]string{"--find=" + name}, more...)...)
	if !p.complete {
		return nil, false, notFound("%s is too large to be sure %q is the only match: run `%s` and press its number.", w.Class, name, command).
			with(object{"candidates": told})
	}
	return nil, false, notFound("%q is ambiguous (%d matches). Run `%s`, choose the intended row, then press its number.", name, len(among), command).with(object{"candidates": told})
}

func (p *pane) named(name, role string) (*item, []*item) {
	type match struct {
		it    *item
		label string
	}
	wanted, tiers := fold(name), [3][]match{} // exact, begins so, has it in it
	for _, it := range p.items[1:] {
		label := fold(it.label())
		if label == "" || role != "" && !sameRole(it.Role, role) || !it.isControl() || !strings.Contains(label, wanted) {
			continue
		}
		tier := 2
		if label == wanted {
			tier = 0
		} else if begins(label, wanted) {
			tier = 1
		}
		for i := range tiers { // a cell repeating its control's name is that control, as in a listing
			tiers[i] = slices.DeleteFunc(tiers[i], func(m match) bool { return it.within(m.it.path) && m.label == label })
		}
		tiers[tier] = append(tiers[tier], match{it, label})
	}
	exact, prefix := tiers[0], tiers[1]
	if p.complete && len(exact) == 1 {
		return exact[0].it, nil
	}
	if p.complete && len(exact) == 0 && len(prefix) == 1 && len([]rune(wanted)) >= 3 {
		return prefix[0].it, nil
	}
	if len(exact) == 0 {
		exact = append(prefix, tiers[2]...)
	}
	among := make([]*item, len(exact))
	for i, m := range exact {
		among[i] = m.it
	}
	return nil, among
}

// aimedAt is what a press is given to press.
type aimedAt struct {
	control, window, role string
	listed                bool // only a number of that window's last listing
}

func (a aimedAt) find() (*spotted, error) {
	n, err := strconv.Atoi(a.control)
	digits := err == nil && strings.Trim(a.control, "0123456789") == ""
	switch {
	case a.listed:
		if !digits || a.window == "" || a.role != "" {
			return nil, usage("--listed needs a control number and --window")
		}
		w, err := findWindow(a.window)
		if err != nil {
			return nil, err
		}
		found, err := byNumber(n, w.Address)
		if found == nil && err == nil {
			err = notFound("Control %d is absent from the last list. Run `%s` again.", n, windowCommand("controls", w.Address))
		}
		return found, err
	case digits && a.window == "" && a.role == "":
		return byNumber(n, "")
	case digits && a.role == "":
		return a.byDigits(n)
	}
	found, _, err := byName(a.control, a.window, a.role)
	return found, err
}

// byDigits is a number with --window: control n of that window's last listing, or a control named so, as on a keypad. Where
// both are there and differ, it is ambiguous rather than a guess.
func (a aimedAt) byDigits(n int) (*spotted, error) {
	w, err := findWindow(a.window)
	if err != nil {
		return nil, err
	}
	ref, err := byNumber(n, w.Address)
	if err != nil {
		return nil, err
	}
	named, absent, err := byName(a.control, a.window, "")
	if err != nil && (ref == nil || !absent) {
		return nil, err // only a whole search that found no such name lets the listing decide
	}
	if ref == nil {
		return named, nil
	}
	if named != nil && named.it.Ref != ref.it.Ref {
		both := []*element{ref.describe(ref.it), named.describe(named.it)}
		return nil, notFound("%q is both control %d of the last listing and a control named %q: use `%s` for the name, or run `%s` then use `%s` with a number "+
			"from that list, adding back any --text or --enter.", a.control, n, a.control, windowCommand("press", w.Address, a.control, "--role", named.it.Role),
			windowCommand("controls", w.Address), windowCommand("press", "", "NUMBER")).with(object{"candidates": both})
	}
	return ref, nil
}

var (
	approvalScopes = setOf("form, dialog, alert")
	dialogs        = setOf("dialog, alert, alert dialog, file chooser")
)

// context is what the dialog around a control says, or a small window's own text, which is a dialog in all but name. Text
// the person or the agent can edit is not the app's question. dialog is whether it is a real one.
func (p *pane) context(control *item) (said string, dialog bool) {
	scope := []int{}
	for _, it := range p.items {
		if dialogs[it.Role] && control.within(it.path) {
			scope, dialog = it.path, true
		}
	}
	title := ""
	if !dialog && p.window.Floating {
		title = p.window.Title
	}
	type line struct {
		path []int
		text string
	}
	lines := []line{{nil, title}}
	for _, it := range p.items {
		if !it.within(scope) || it.secret() || len(it.path) == 0 && !dialog || len(it.path) != len(scope) && it.isControl() || it.States.Has(atspi.Editable) {
			continue
		}
		lines = append(lines, line{it.path, it.label()}, line{it.path, strings.ReplaceAll(it.said(keptText), "\ufffc", " ")})
	}
	// Without a dialog, the widest part of the window around the control that says little enough to be a question.
	for depth := len(scope); depth < len(control.path); depth++ {
		var parts []string
		for _, l := range lines {
			if l.text != "" && slices.Equal(l.path[:min(depth, len(l.path))], control.path[:depth]) && !slices.Contains(parts, l.text) {
				parts = append(parts, l.text)
			}
		}
		if said = strings.Join(parts, "\n"); dialog || len([]rune(said)) <= 500 {
			return said, dialog
		}
	}
	return title, false
}

// field is one that a form or dialog holds, as it stood when the person was asked.
type field struct {
	path        []int
	role, label string
	value       any
}

// fields is every one in the form or dialog around a control, or in the window, so that what the person approved can be
// told from what is there afterwards.
func (p *pane) fields(control *item) ([]field, error) {
	if !p.complete {
		return nil, fail("Could not verify the fields around the approved control")
	}
	scope := []int{}
	for _, it := range p.items {
		if approvalScopes[it.Role] && control.within(it.path) {
			scope = it.path
		}
	}
	found := []field{{path: scope}}
	var private [][]int
	for _, it := range p.items {
		if !it.within(scope) || slices.ContainsFunc(private, it.within) {
			continue
		}
		var value any
		switch {
		case it.secret():
			private = append(private, it.path)
			continue
		case it.unread && (it.Role == "entry" || it.Is("EditableText") || it.Is("Value")):
			return nil, fail("Could not read %q beside the approved control", it.label())
		case it.Role == "combo box":
			value = p.chosen(it)
		case it.Role == "check box" || it.Role == "radio button" || it.Role == "toggle button":
			value = it.States.Has(atspi.Checked)
		case it.Is("Text") && (it.Role == "entry" || it.Is("EditableText")):
			if value = it.text; it.length > keptText {
				value = p.whole(it)
			}
		case it.value != nil:
			value = *it.value
		default:
			continue
		}
		found = append(found, field{it.path, it.Role, it.label(), value})
	}
	return found, nil
}
