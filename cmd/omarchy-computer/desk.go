package main

import (
	"encoding/json"
	"fmt"
	"io"
	"os"
	"slices"
	"strconv"
	"strings"
	"time"
)

const desktopProgram = "omarchy agent computer"

var (
	onScreen = flag{name: "foreground", help: "drive the person's screen, their windows, keyboard and pointer, instead of your own desktop"}
	inWindow = flag{name: "window", value: "query", help: "a window address, or part of its class or title (default: the focused window on your own desktop, " +
		"or with --foreground the person's)"}
	ownOnly    = flag{name: "own", help: "only observe windows on the agent desktop or agent workspace"}
	unreported = flag{name: "no-changes", help: "skip reporting what changed in the window"}
	ofRole     = flag{name: "role", value: "role", help: "only controls with this role, such as button"}
	asListed   = flag{name: "listed", help: "use only the numbered control from this window's last listing"}
	withButton = flag{name: "button", value: "left|right|middle", help: "the mouse button (default left)"}
	twice      = flag{name: "double", help: "click twice"}
)

var desktopVerbs = map[string]*verb{
	"windows": {flags: []flag{ownOnly, onScreen}},
	"serve":   {flags: []flag{onScreen}},
	"watch":   {flags: []flag{{name: "window", value: "query", help: "follow this window until it leaves the watched desktop or closes"}, onScreen}},
	"do": {args: "goal", flags: append(slices.Clone(goal), inWindow, onScreen,
		flag{name: "also", value: "address,...", help: "other windows the task may work in"},
		flag{name: "web", help: "let the task look things up and get things done on the web too"})},
	"screenshot": {flags: []flag{{name: "window", value: "[query]", help: inWindow.help},
		{name: "monitor", value: "name", help: "the whole of this monitor"},
		{name: "region", value: "X,Y,W,H", help: "a part of the desktop, in its coordinates"},
		{name: "crop", value: "X,Y,W,H", help: "a part of the window, from its corner"},
		{name: "scale", value: "n", help: "image pixels per desktop pixel (default 1)"},
		{name: "jpeg", help: "write a JPEG instead of a PNG"},
		{name: "out", value: "file", help: "where to write it"}, onScreen}},
	"controls": {flags: []flag{inWindow,
		{name: "find", value: "text", help: "only controls whose name or value contains this"},
		{name: "scroll", help: "scroll a unique --find match into view if it is off screen"}, ofRole,
		{name: "limit", value: "n", help: "this many at most (default 150)", low: 1, high: mostNodes},
		{name: "boxes", help: "add each control's center in desktop coordinates"}, ownOnly, onScreen}},
	"press": {args: "number|name", flags: []flag{inWindow, asListed, ofRole,
		{name: "text", value: "text", help: "fill the field with this text instead (- reads stdin)"},
		{name: "enter", help: "press Enter in the field once the fill is checked"}, approval, unreported, onScreen}},
	"point": {args: "[number|name] [note]", flags: []flag{
		{name: "window", value: "query", help: "a window address, or part of its class or title (default: the person's focused window)"}, asListed, ofRole,
		{name: "clear", help: "take the note away"},
		{name: "follow", value: "note", help: "how the shell keeps the note on its control"},
		{name: "foreground", help: "the same without: a note is always on the person's screen"}}},
	"read":     {flags: []flag{inWindow, {name: "limit", value: "chars", help: "this much at most (default 20000)", low: 1, high: 1000000}, ownOnly, onScreen}},
	"click":    {args: "x y", flags: []flag{withButton, twice, onScreen}},
	"click-at": {args: "x y", flags: []flag{{name: "shot", value: "file", help: "the recent window screenshot to measure this point from"}, withButton, twice, onScreen}},
	"move":     {args: "x y", flags: []flag{onScreen}},
	"scroll":   {args: "notches [x] [y]", flags: []flag{{name: "horizontal", help: "scroll sideways"}, {name: "shot", value: "file", help: "the recent window screenshot to measure this point from"}, onScreen}},
	"drag":     {args: "x1 y1 x2 y2", flags: []flag{withButton, {name: "steps", value: "n", help: "in this many moves (default 12)", low: 1, high: 200}, onScreen}},
	"type":     {args: "text", flags: []flag{inWindow, unreported, onScreen}},
	"key":      {args: "combo...", flags: []flag{inWindow, approval, unreported, onScreen}},
	"sequence": {args: "steps", flags: []flag{inWindow, unreported, onScreen}},
	"launch":   {args: "[command...]", last: true, flags: []flag{{name: "app-id", value: "id", help: "launch an installed desktop entry by ID"}, onScreen}},
	"show":     {},
	"hide":     {},
	"stop":     {},
	"borrow":   {args: "reason", flags: []flag{{name: "timeout", value: "seconds", help: "how long to wait (default 300)", low: 1, high: 86400}}},
	"ask": {args: "message", flags: []flag{{name: "wait", help: "return once they have looked at the agent's desktop and left it"},
		{name: "timeout", value: "seconds", help: "how long to wait (default 600)", low: 1, high: 86400}}},
}

// done is what a command came to: told is its result as JSON, and text the same in a few short lines, which is what a model
// reads at a glance instead of JSON it pays for in tokens.
type done struct {
	told any
	text string

	on      *window  // the window it acted in
	changes *changed // and what that shows now
	list    *controlList
	read    *windowText
	windows []*window
	note    string
	outcome *outcome
}

// add puts what changed in the window with the result.
func (d *done) add(c *changed) {
	d.changes = c
	if told, is := d.told.(object); is {
		told["changes"] = c
	}
	d.text += "\n" + strings.Join(c.lines(), "\n")
}

// serving is whether standard input carries requests, and not one command's text.
var serving bool

func computer(name string, args []string) (*done, error) {
	c, err := commandOf(name, args)
	if err != nil {
		return nil, err
	}
	a := c.given
	switch name {
	case "serve":
		return nil, serveRequests(a.has("foreground"))
	case "do":
		o, err := workDesktop(a)
		if err != nil {
			return nil, err
		}
		return &done{told: o, text: o.Answer, outcome: o}, nil
	case "point":
		return noteOn(a)
	}
	if err := enterDesktop(name, a.has("foreground")); err != nil {
		return nil, err
	}
	if name == "watch" {
		var only *string
		if a.has("window") {
			only = new(a.text("window"))
		}
		return nil, streamChanges(os.Stdout, only, a.has("json"))
	}
	reports := slices.Contains([]string{"press", "key", "type", "sequence"}, name) && !a.has("json") && !a.has("no-changes")
	var before []*window
	var focused *window
	if reports {
		if before, err = windows(); err != nil {
			return nil, err
		}
		if len(before) > 0 && before[0].Focused {
			focused = before[0]
		}
	}
	if err := report(reports); err != nil {
		return nil, err
	}
	d, err := c.run()
	if d == nil {
		return nil, err
	}
	if !reports {
	} else if came, wrong := whatChanged(d.on, focused, before); wrong != nil {
		why, _, _ := strings.Cut(wrong.Error(), ". ")
		d.add(&changed{Unknown: why})
	} else {
		if name == "type" && d.on != nil && d.on.Workspace == agentWorkspace() && !d.on.Visible && came.New != nil && len(came.New)+len(came.Gone) == 0 {
			came.Note = strings.TrimSpace(came.Note + " If read shows nothing typed either, this app ignores keys while your workspace is hidden: " +
				"fill a field with press <n> --text, or ask for the screen with omarchy agent computer borrow")
		}
		d.add(came)
	}
	if err != nil { // a sequence that stopped part way says what it did, and what came of that
		f := failed(err)
		f.partly = d.text
		return nil, f.with(d.told.(object))
	}
	return d, nil
}

// command is one verb with what it was given, alone or as a step of a sequence.
type command struct {
	*given
	name   string
	combos []combo
	steps  []*command
	on     *window      // the window a sequence keeps to
	guard  func() error // and what checks that it still does
	at     []point
}

type combo struct {
	said, key string
	sym       uint32 // the key itself, however it was written: kp_enter and 0xff0d are Enter too
	mods      []string
}

func (c combo) is(names ...string) bool {
	return slices.ContainsFunc(names, func(name string) bool { return plainKey(name) == c.sym })
}

// activates is whether the key presses what has focus.
func (c combo) activates() bool { return c.enters() || c.is("space", "KP_Space") }

func (c combo) enters() bool { return c.is("Return", "KP_Enter") }

func (c combo) types() bool {
	return !slices.ContainsFunc(c.mods, func(m string) bool { return m == "Control" || m == "Mod1" || m == "Mod4" }) &&
		!c.is(silentKeys...) && !functionKey(c.key)
}

// pastes is whether it would hand what the person last copied, a password perhaps, to the agent.
func (c combo) pastes() bool {
	return c.is("v") && slices.Contains(c.mods, "Control") || c.is("Insert", "KP_Insert") && slices.Contains(c.mods, "Shift") || c.is("XF86Paste")
}

func combosOf(all []string) (made []combo, err error) {
	for _, said := range all {
		mods, key, err := parseCombo(said)
		if err != nil {
			return nil, err
		}
		one := combo{said, key, plainKey(key), mods}
		if one.pastes() {
			return nil, fail("%s pastes the person's clipboard: type the text instead", said)
		}
		made = append(made, one)
	}
	return made, nil
}

func typable(text string) error {
	if strings.ContainsFunc(text, func(r rune) bool { return controlCharacters[r] != 0 }) {
		return usage("Use key for Tab or Return, and press --text to fill a multiline field")
	}
	_, err := checkedText(text)
	return err
}

// input is the text itself, or for a dash what standard input holds.
func input(text string) (string, error) {
	if text != "-" {
		return text, nil
	}
	if serving {
		return "", usage("Give the text itself: standard input carries the requests")
	}
	all, err := io.ReadAll(os.Stdin)
	// The newline that echo ends with would otherwise be typed as an Enter.
	return strings.TrimSuffix(strings.TrimSuffix(string(all), "\n"), "\r"), err
}

// check refuses what is wrong with a command as it was given, before anything is done.
// commandOf is a command whose arguments make sense, before anything is started for it.
func commandOf(name string, args []string) (*command, error) {
	a, err := parse(desktopProgram, desktopVerbs, name, args)
	if err != nil {
		return nil, err
	}
	if a.has("own") && a.has("foreground") {
		return nil, usage("Use either --own or --foreground")
	}
	c := &command{name: name, given: a}
	return c, c.check()
}

func (c *command) check() (err error) {
	if button := c.text("button"); c.has("button") && !slices.Contains([]string{"left", "right", "middle"}, button) {
		return usage("--button is left, right or middle")
	}
	switch c.name {
	case "key":
		c.combos, err = combosOf(c.words)
	case "type":
		if c.words[0], err = input(c.words[0]); err == nil {
			err = typable(c.words[0])
		}
	case "press":
		if c.has("enter") && !c.has("text") {
			return usage("--enter goes with --text")
		}
		if c.has("text") {
			c.set["text"], err = input(c.text("text"))
		}
	case "sequence":
		err = c.parseSteps()
	case "scroll":
		if err := bounded(strings.TrimPrefix(c.words[0], "-"), 1, 100); err != nil {
			return err
		}
		if len(c.words) == 2 {
			return usage("Give both x and y, or neither")
		}
		c.at, err = c.points()
	case "click", "move", "drag":
		c.at, err = c.points()
	case "click-at":
		if !c.has("shot") {
			return usage("Give the screenshot that the point is on with --shot")
		}
		c.at, err = c.points()
	case "launch":
		if c.has("app-id") && len(c.words) > 0 {
			return usage("Give either a desktop entry ID or a command")
		}
		if !c.has("app-id") && len(c.words) == 0 {
			return usage("Give the command to launch, such as omawrite or chromium https://example.com")
		}
	}
	return err
}

func (c *command) parseSteps() error {
	var all []texts
	if json.Unmarshal([]byte(c.words[0]), &all) != nil {
		return usage("Give the sequence as a JSON array of commands, each an array of strings starting with press, type or key")
	}
	if len(all) < 1 || len(all) > 24 {
		return usage("Give one to 24 steps, each an array starting with press, type or key")
	}
	for i, words := range all {
		if len(words) == 0 || !slices.Contains([]string{"press", "type", "key"}, words[0]) {
			return usage("Step %d needs a press, type or key command with its arguments", i+1)
		}
		step := &command{name: words[0]}
		var err error
		if step.given, err = parse(desktopProgram, desktopVerbs, step.name, words[1:]); err == nil {
			if step.has("foreground") || step.has("window") || step.has("json") || step.has("no-changes") || step.text("text") == "-" || step.name == "type" && step.words[0] == "-" {
				return usage("Step %d: pass the window and mode to sequence, and give text directly", i+1)
			}
			err = step.check()
		}
		if err != nil {
			f := failed(err)
			f.message = fmt.Sprintf("Step %d: %s", i+1, f.message)
			return f
		}
		c.steps = append(c.steps, step)
	}
	return nil
}

// points is the coordinates, each of which may be given with a fraction.
func (c *command) points() (all []point, err error) {
	words := c.words
	if c.name == "scroll" {
		words = words[1:]
	}
	var numbers []float64
	for _, word := range words {
		n, err := strconv.ParseFloat(word, 64)
		if err != nil || n != n || n > 1e6 || n < -1e6 {
			return nil, usage("%q is not a number", word)
		}
		numbers = append(numbers, n)
	}
	for pair := range slices.Chunk(numbers, 2) {
		all = append(all, point{pair[0], pair[1]})
	}
	return all, nil
}

func (c *command) run() (*done, error) {
	switch c.name {
	case "windows":
		return listWindows(c.has("own"))
	case "screenshot":
		return c.screenshot()
	case "controls":
		list, err := listControls(c.text("window"), c.number("limit", 150), c.text("find"), c.text("role"), c.has("scroll"), c.has("own"))
		if err != nil {
			return nil, err
		}
		return &done{told: list, text: list.lines(c.has("boxes")), list: list}, nil
	case "read":
		read, err := readWindow(c.text("window"), c.number("limit", 20000), c.has("own"))
		if err != nil {
			return nil, err
		}
		return &done{told: read, text: noted(read.Text, read.Truncated, read.Hint), read: read}, nil
	case "press":
		return c.press()
	case "sequence":
		return c.sequence()
	case "key", "type":
		return c.keys()
	case "click", "click-at", "move", "scroll", "drag":
		return c.pointer()
	}
	return c.desktop()
}

func (c *command) press() (*done, error) {
	what := aimedAt{control: c.words[0], window: c.text("window"), role: c.text("role"), listed: c.has("listed")}
	if c.on != nil {
		what.window = c.on.Address
	}
	var text *string
	if c.has("text") {
		given := c.text("text")
		text = &given
	}
	did, w, err := act(what, text, c.has("enter"), &confirmation{requested: c.has("confirm")}, c.guard)
	if err != nil {
		return nil, err
	}
	deed, on := "pressed", did.Pressed
	if on == nil {
		deed, on = "filled", did.Filled
	}
	said, told := deed+" "+on.line(false, true)+" via "+did.Via, object{deed: on, "via": did.Via}
	if did.Entered {
		said += " and pressed Enter"
		told["entered"] = true
	}
	if did.Note != "" {
		told["note"] = did.Note
	}
	return &done{told: told, text: noted(said, did.Note), on: w, note: did.Note}, nil
}

// sequence runs its steps in one window, and stops at the first that is not done.
func (c *command) sequence() (*done, error) {
	w, err := findWindow(c.text("window"))
	if err != nil {
		return nil, err
	}
	if err := mayAct(w); err != nil {
		return nil, err
	}
	for i, step := range c.steps { // that every key can be typed is known before the first is
		if step.name == "press" {
			continue
		}
		text := ""
		if step.name == "type" {
			text, err = checkedText(step.words[0])
		}
		if err == nil {
			err = canType(w, step.keysSaid(), text)
		}
		if err != nil {
			f := failed(err)
			f.message = fmt.Sprintf("Step %d: %s", i+1, f.message)
			return nil, f
		}
	}
	attempted := false
	guard := func() error {
		now, err := windowAt(w.Address)
		switch {
		case err != nil:
			return err
		case now == nil || now.Pid != w.Pid || now.StableID != w.StableID:
			return fail("The sequence window was replaced")
		case !foreground && now.Workspace != agentWorkspace():
			return fail("The sequence window left the agent's workspace")
		}
		attempted = true
		return nil
	}
	all := &done{on: w}
	steps, lines := []object{}, []string{}
	for i, step := range c.steps {
		attempted = false
		step.on, step.guard = w, guard
		d, err := step.run()
		if err != nil {
			f := failed(err)
			f.message = fmt.Sprintf("Step %d stopped the sequence after %d completed: %s", i+1, i, f.message)
			if i == 0 && !attempted {
				return nil, f
			}
			all.told, all.text = object{"steps": steps}, strings.Join(lines, "\n")
			return all, f
		}
		steps, lines = append(steps, object{"verb": step.name, "result": d.told}), append(lines, d.text)
	}
	all.told, all.text = object{"steps": steps}, strings.Join(lines, "\n")
	return all, nil
}

func (c *command) keysSaid() (all []string) {
	for _, k := range c.combos {
		all = append(all, k.said)
	}
	return all
}

// canType is whether the keyboard has all of these, which for a window on the agent's workspace is only what the layout has.
func canType(w *window, combos []string, text string) (err error) {
	if w != nil && w.Workspace == agentWorkspace() {
		_, err = resolveWindowKeys(combos, text)
	} else if len(combos) > 0 {
		err = resolveKeys(combos)
	}
	return err
}

func focusedWindow() (*window, error) {
	all, err := windows()
	if err != nil || len(all) == 0 || !all[0].Focused {
		return nil, err
	}
	return all[0], nil
}

// typing is keys on their way to a window.
type typing struct {
	*command
	to       *window // which they are addressed to, or nil for whichever has focus
	on       *window // which they act in
	hidden   bool    // it is on the agent's workspace, where windows get keys without the focus
	confirms bool    // some of them press what has focus
}

func (c *command) keys() (*done, error) {
	t := &typing{command: c, to: c.on}
	var err error
	if t.to == nil && (c.has("window") || !foreground) {
		if t.to, err = findWindow(c.text("window")); err != nil {
			return nil, err
		}
	}
	if t.to != nil {
		if err := mayAct(t.to); err != nil {
			return nil, err
		}
	}
	if t.on = t.to; t.on == nil {
		if t.on, err = focusedWindow(); err != nil {
			return nil, err
		}
	}
	t.hidden = t.to != nil && t.to.Workspace == agentWorkspace()
	t.confirms = len(c.combos) > 0 && (c.has("confirm") || slices.ContainsFunc(c.combos, combo.activates))
	if t.confirms {
		if err := canType(t.to, c.keysSaid(), ""); err != nil {
			return nil, err
		}
	}
	if t.hidden && !t.to.Focused { // the agent's own windows get keys addressed to them, so the person keeps their focus
		if err := guarded(c.guard); err != nil {
			return nil, err
		}
		if err := focusForKeys(t.to, c.name == "type"); err != nil {
			return nil, err
		}
	}
	told := object{}
	said := ""
	if c.name == "type" {
		if err := noSecret(t.on); err != nil {
			return nil, err
		}
		if told, err = t.send(nil, c.words[0], nil); err != nil {
			return nil, err
		}
		said = fmt.Sprintf("typed %v characters", told["typed"])
	} else {
		if err := t.press(); err != nil {
			return nil, err
		}
		told["keys"] = c.keysSaid()
		said = "sent " + strings.Join(c.keysSaid(), " ")
	}
	return &done{told: told, text: said, on: t.on}, nil
}

func noSecret(w *window) error {
	if w != nil {
		if secret := focusedSecret(w); secret != "" {
			return fail("%q holds focus and takes a password or other secret: ask the person to type it themselves", secret)
		}
	}
	return nil
}

func (t *typing) send(combos []string, text string, recheck func() error) (object, error) {
	if err := guarded(t.guard); err != nil {
		return nil, err
	}
	acting(keySign, true)
	var ready func() error
	every := 0
	if t.guard != nil || recheck != nil {
		ready = func() error { return first(guarded(recheck), guarded(t.guard), t.stillFocused()) }
	}
	if t.guard != nil {
		every = 32
	}
	if t.hidden {
		return sendKeysTo(t.to, combos, text, ready)
	}
	to := t.to
	if t.confirms {
		to = nil
	}
	return sendKeys(combos, text, to, ready, every)
}

// stillFocused is that a sequence's window has the focus its keys go by.
func (t *typing) stillFocused() error {
	if t.guard == nil || t.hidden {
		return nil
	}
	active, err := activeAddress()
	if err == nil && active != t.to.Address {
		err = fail("Focus left the sequence window")
	}
	return err
}

// press sends the combos, looking before each that may type into a secret field or press something at what it would do.
func (t *typing) press() error {
	types := slices.ContainsFunc(t.combos, combo.types)
	if !t.confirms && t.guard == nil && (!types || len(t.combos) == 1 && t.to == nil && !ownDesktop) {
		if types {
			if err := noSecret(t.on); err != nil {
				return err
			}
		}
		_, err := t.send(t.keysSaid(), "", nil)
		return err
	}
	if t.confirms || t.guard != nil {
		if t.to != nil && !t.hidden {
			if err := guarded(t.guard); err != nil {
				return err
			}
			if err := focus(t.to); err != nil {
				return err
			}
		}
	} else if !t.hidden {
		if err := resolveKeys(t.keysSaid()); err != nil {
			return err
		}
		if t.to != nil {
			if err := focus(t.to); err != nil {
				return err
			}
			t.to = nil
		}
	}
	// current is the window the next key goes to.
	current := func() (*window, error) {
		if t.hidden {
			return findWindow(t.to.Address)
		}
		w, err := focusedWindow()
		if err == nil && t.guard != nil && (w == nil || w.Address != t.to.Address) {
			err = fail("Focus left the sequence window")
		}
		return w, err
	}
	c := &confirmation{requested: t.has("confirm")}
	for i, k := range t.combos {
		if i > 0 && (k.types() || k.activates() || c.requested) {
			time.Sleep(150 * time.Millisecond) // lets the app report the focus that the key before set
		}
		w, err := current()
		if err != nil {
			return err
		}
		if k.types() {
			if err := noSecret(w); err != nil {
				return err
			}
		}
		var recheck func() error
		if k.activates() || c.requested {
			shortcut := ""
			if !k.activates() {
				shortcut = k.said
			}
			if recheck, err = confirmActivation(w, k.enters(), c, current, shortcut); err != nil {
				return err
			}
			if recheck == nil { // it needs no yes, but only in the window that was looked at
				recheck = func() error {
					if now, err := current(); err != nil || now == nil || w == nil || now.Address != w.Address {
						return first(err, unless(now == nil && w == nil, fail("The focus moved to another window, so nothing was sent")))
					}
					return nil
				}
			}
		}
		if _, err := t.send([]string{k.said}, "", recheck); err != nil {
			return err
		}
	}
	return nil
}

func (c *command) pointer() (*done, error) {
	at := c.at
	button := c.text("button")
	if button == "" {
		button = "left"
	}
	var guard func() error
	if c.has("shot") {
		if len(at) == 0 {
			return nil, usage("Give the x and y in the screenshot")
		}
		x, y, of, err := imagePoint(c.text("shot"), at[0].X, at[0].Y)
		if err != nil {
			return nil, err
		}
		at[0] = point{x, y}
		guard = func() error { return guardImagePoint(of, x, y) }
	}
	steps := c.number("steps", 12)
	if !foreground {
		passes := at
		if c.name == "drag" { // every point a drag passes, since what it carries is offered to each window under it
			passes = append(at[:1:1], dragPath(at[0], at[1], steps)...)
		}
		if err := lent(passes); err != nil {
			return nil, err
		}
		still := guard
		guard = func() error {
			if name, err := shownOn(); err != nil || name == "" {
				return first(err, takenBack())
			}
			return guarded(still)
		}
	}
	var told object
	var err error
	said := ""
	switch c.name {
	case "move":
		told, err = pointerMove(at[0], guard)
		said = "moved " + at[0].String()
	case "scroll":
		notches, _ := strconv.Atoi(c.words[0])
		var over *point
		if said = "scrolled " + c.words[0]; c.has("horizontal") {
			said += " horizontally"
		}
		if len(at) > 0 {
			over = &at[0]
			said += " at " + over.String()
		}
		told, err = pointerScroll(notches, over, c.has("horizontal"), guard)
	case "drag":
		told, err = pointerDrag(at[0], at[1], button, steps, guard)
		said = "dragged " + at[0].String() + " to " + at[1].String()
	default:
		told, err = pointerClick(at[0], button, c.has("double"), guard)
		if said = "clicked " + at[0].String(); button != "left" {
			said += " " + button
		}
		if c.has("double") {
			said += " twice"
		}
	}
	if err != nil {
		return nil, err
	}
	return &done{told: told, text: said}, nil
}

func (p point) String() string { return fmt.Sprintf("%g,%g", p.X, p.Y) }

// lent refuses the pointer without --foreground unless the person has lent the screen, and then keeps it to the agent's
// windows.
func lent(points []point) error {
	if name, err := shownOn(); err != nil {
		return err
	} else if name == "" {
		return fail("The pointer is the person's, and nothing on your hidden workspace is clicked: press controls instead, or when only the pointer " +
			"will do, ask for the screen with omarchy agent computer borrow. Pass --foreground only if the person asked you to work on their screen")
	}
	if len(points) == 0 {
		return usage("Give the x and y to scroll at, on one of your windows")
	}
	all, err := windows()
	if err != nil {
		return err
	}
	for _, p := range points {
		ours, over := false, false
		for _, w := range all {
			if w.Visible && float64(w.X) <= p.X && p.X < float64(w.X+w.Width) && float64(w.Y) <= p.Y && p.Y < float64(w.Y+w.Height) {
				ws := agentWorkspace()
				ours = ours || w.Workspace == ws
				over = over || w.Workspace != ws && w.Pinned // drawn over the agent's workspace
			}
		}
		if !ours || over {
			return fail("%s is not on one of your windows, and the pointer goes only there: the rest of the screen is the person's", p)
		}
	}
	return nil
}

func (c *command) screenshot() (*done, error) {
	o := shotOptions{monitor: c.text("monitor"), region: c.text("region"), scale: 1, jpeg: c.has("jpeg"), out: c.text("out")}
	for name, into := range map[string]**string{"window": &o.window, "crop": &o.crop} {
		if c.has(name) {
			given := c.text(name)
			*into = &given
		}
	}
	if c.has("scale") {
		var err error
		if o.scale, err = strconv.ParseFloat(c.text("scale"), 64); err != nil {
			return nil, usage("%q is not a number", c.text("scale"))
		}
	}
	told, err := screenshot(o)
	if err != nil {
		return nil, err
	}
	image := told["image"].(size)
	said := fmt.Sprintf("%s %dx%d showing %vx%v at %v,%v (scale %v)", told["path"], image.Width, image.Height, told["width"], told["height"],
		told["x"], told["y"], told["scale"])
	if told["click_at"] != nil {
		said += fmt.Sprintf("\nClick an image point with `omarchy agent computer click-at X Y --shot %s`", quoted(told["path"].(string)))
	}
	return noting(told, said), nil
}

// noting is a result with the note it may hold.
func noting(told object, said string) *done {
	note, _ := told["note"].(string)
	return &done{told: told, text: noted(said, note), note: note}
}

// desktop is the commands about the agent's own desktop and what runs there.
func (c *command) desktop() (*done, error) {
	switch c.name {
	case "launch":
		told, err := launchApp(c.words, c.text("app-id"))
		if err != nil {
			return nil, err
		}
		said := fmt.Sprintf("launched %s", told["launched"])
		if w, _ := told["window"].(*window); w != nil {
			said += "\n" + w.line()
		}
		return noting(told, said), nil
	case "borrow":
		told, err := borrow(c.words[0], c.number("timeout", 300))
		if err != nil {
			return nil, err
		}
		if told["borrowed"] == true {
			return noting(told, "your workspace is on the person's screen: click, drag, scroll and move now reach your windows.\n"+
				"Give it back with omarchy agent computer hide as soon as you are done"), nil
		}
		return noting(told, "the person has not lent the screen: carry on without the pointer, or tell them what you could not do"), nil
	case "ask":
		told, err := askPerson(c.words[0], c.has("wait"), c.number("timeout", 600))
		if err != nil {
			return nil, err
		}
		said := fmt.Sprintf("asked: %s", told["asked"])
		switch {
		case told["answered"] == true:
			said += "\nthe person looked at the agent workspace and left it"
		case told["seen"] == true:
			said += "\nno answer yet: they looked but have not left the agent workspace"
		case told["answered"] == false:
			said += "\nno answer yet"
		}
		return noting(told, said), nil
	case "stop":
		if err := stopDesktop(); err != nil {
			return nil, err
		}
		return noting(object{"desktop": "closed"}, "your desktop is closed, with everything on it"), nil
	}
	bring := showDesktop
	if c.name == "hide" {
		bring = hideDesktop
	}
	told, err := bring()
	if err != nil {
		return nil, err
	}
	return noting(told, fmt.Sprintf("agent workspace %s", told["agent_workspace"])), nil
}

// noteOn points at a control for the person, or takes that away.
func noteOn(a *given) (*done, error) {
	if a.has("follow") {
		return nil, followNote(a.text("follow"), os.Stdout)
	}
	if a.has("clear") != (len(a.words) == 0) || len(a.words) == 1 {
		return nil, usage("Give a control and a note, or --clear alone")
	}
	if a.has("clear") {
		told, err := clearNotes()
		if err != nil {
			return nil, err
		}
		if told["cleared"] == true {
			return noting(told, "the note is gone"), nil
		}
		return noting(told, "there was no note"), nil
	}
	told, err := pointNote(aimedAt{control: a.words[0], window: a.text("window"), role: a.text("role"), listed: a.has("listed")}, a.words[1])
	if err != nil {
		return nil, err
	}
	return noting(told, fmt.Sprintf("pointing at %s: %s", told["pointed"].(*element).line(false, true), told["note_text"])), nil
}

func listWindows(own bool) (*done, error) {
	all, err := windows()
	if err != nil {
		return nil, err
	}
	if own && !ownDesktop {
		ws := agentWorkspace()
		all = slices.DeleteFunc(all, func(w *window) bool { return w.Workspace != ws })
	}
	screens, err := monitors()
	if err != nil {
		return nil, err
	}
	var lines []string
	told := []object{}
	for _, m := range screens {
		b := m.box()
		line := fmt.Sprintf("monitor %s %dx%d at %d,%d scale %g workspace %s", m.Name, b.Width, b.Height, b.X, b.Y, m.Scale, m.ActiveWorkspace.Name)
		if m.Focused {
			line += " [focused]"
		}
		lines = append(lines, line)
		told = append(told, object{"name": m.Name, "x": b.X, "y": b.Y, "width": b.Width, "height": b.Height, "scale": m.Scale, "focused": m.Focused,
			"workspace": m.ActiveWorkspace.Name})
	}
	for _, w := range all {
		lines = append(lines, w.line())
	}
	outside := outsideWindows()
	for _, w := range outside {
		lines = append(lines, fmt.Sprintf("not on your desktop: %s %s, process %v, which you started from your shell. "+
			"The person does not see it either. To work in it, end it and start it with omarchy agent computer launch",
			w["class"], quoted(fmt.Sprint(w["title"])), w["pid"]))
	}
	var cursor struct{ X, Y *int }
	if hyprland("cursorpos", &cursor); cursor.X != nil && cursor.Y != nil {
		lines = append(lines, fmt.Sprintf("cursor %d,%d", *cursor.X, *cursor.Y))
	}
	result := object{"monitors": told, "windows": append([]*window{}, all...), "cursor": object{"x": cursor.X, "y": cursor.Y}}
	if len(outside) > 0 {
		result["outside"] = outside
	}
	return &done{told: result, text: strings.Join(lines, "\n"), windows: all}, nil
}

// Each in a few short lines.

func (w *window) line() string {
	said := fmt.Sprintf("%s %s %s %dx%d at %d,%d workspace %s", w.Address, w.Class, quoted(w.Title), w.Width, w.Height, w.X, w.Y, w.Workspace)
	var states []string
	for _, s := range []struct {
		name string
		is   bool
	}{{"focused", w.Focused}, {"floating", w.Floating}, {"fullscreen", w.Fullscreen}, {"pinned", w.Pinned}, {"hidden", !w.Visible}} {
		if s.is {
			states = append(states, s.name)
		}
	}
	if len(states) > 0 {
		said += " [" + strings.Join(states, " ") + "]"
	}
	return said
}

func (s seen) line() string { return s.Class + " " + quoted(s.Title) }

func (e *element) line(boxes, row bool) string {
	said := e.Role + " " + quoted(e.Name)
	if e.N > 0 {
		said = strconv.Itoa(e.N) + " " + said
	}
	if e.Value != nil {
		if said += " = " + quoted(e.worth()); e.Cut {
			said += " and more"
		}
	}
	if in := firstWords(e.Row); row && in != "" {
		said += " in " + quoted(in)
	}
	if len(e.States) > 0 {
		said += " [" + strings.Join(e.States, " ") + "]"
	}
	if boxes && e.spot != nil {
		said += fmt.Sprintf(" @%d,%d", e.Center.X, e.Center.Y)
	}
	return said
}

func noted(said string, notes ...string) string {
	for _, note := range notes {
		if note != "" {
			said += "\n" + note
		}
	}
	return said
}

func (l *controlList) lines(boxes bool) string {
	// A row only tells apart controls that share a name, such as a Delete on every line, or says why --find matched.
	type kind struct{ role, name string }
	count := map[kind]int{}
	for _, e := range l.Controls {
		count[kind{e.Role, e.Name}]++
	}
	said := l.Window.line()
	for _, e := range l.Controls {
		said += "\n" + e.line(boxes, l.Find != "" || count[kind{e.Role, e.Name}] > 1)
	}
	return noted(said, l.Truncated, l.Hint)
}

func (c *changed) lines() (lines []string) {
	few := func(all []*element, most int) {
		for _, e := range among(all, most) {
			lines = append(lines, e.line(false, true))
		}
		if len(all) > most {
			lines = append(lines, fmt.Sprintf("%d more: omarchy agent computer controls", len(all)-most))
		}
	}
	head := "now " + c.Window.line()
	switch {
	case c.Unknown != "":
		return []string{"after: " + c.Unknown}
	case c.Closed:
		return []string{c.Window.line() + " closed"}
	case c.Controls != nil:
		if c.Moved {
			head += " (another window)"
		}
		lines = append(lines, head+":")
		few(c.Controls, 60)
	case len(c.New)+len(c.Gone) == 0 && c.Reordered:
		lines = append(lines, head+":")
	case len(c.New)+len(c.Gone) == 0:
		lines = append(lines, head+": no controls changed (text is not compared: omarchy agent computer read)")
	default:
		var counts []string
		if len(c.New) > 0 {
			counts = append(counts, fmt.Sprintf("%d new or changed", len(c.New)))
		}
		if len(c.Gone) > 0 {
			counts = append(counts, fmt.Sprintf("%d gone", len(c.Gone)))
		}
		lines = append(lines, head+": "+strings.Join(append(counts, fmt.Sprintf("%d as before", c.Same)), ", "))
		few(c.New, 40)
	}
	if c.Note != "" {
		lines = append(lines, c.Note)
	}
	if len(c.Gone) > 0 {
		var names []string
		for _, g := range among(c.Gone, 8) {
			names = append(names, g.Role+" "+quoted(g.Name))
		}
		line := "gone: " + strings.Join(names, ", ")
		if len(c.Gone) > 8 {
			line += fmt.Sprintf(" and %d more", len(c.Gone)-8)
		}
		lines = append(lines, line)
	}
	if c.Reordered {
		lines = append(lines, "the controls are in a new order: omarchy agent computer controls")
	}
	if len(c.Says) > 0 {
		said := make([]string, len(c.Says))
		for i, text := range c.Says {
			said[i] = quoted(text)
		}
		lines = append(lines, "now says: "+strings.Join(said, "; "))
	}
	return lines
}
