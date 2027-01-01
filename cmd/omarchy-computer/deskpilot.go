package main

import (
	_ "embed"
	"fmt"
	"reflect"
	"slices"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/rx"
)

var toWeb = rx.New(`(?i)^\s*web\b\s*:?\s*(".*")\s*$`)

//go:embed desk.txt
var deskPrompt string

const fewControls = 40 // up to which they are told again with a window's text

var (
	// A goal that asks to save.
	savesGoal = rx.New(`(?i)\bsav(e|ing)\b|\bgem\b|speicher|enregistr|guard(a|e|ar)\b|\bsalv|opslaan|\bspara\b|\blagre\b|zapisz|\u0441\u043e\u0445\u0440\u0430\u043d|\u4fdd\u5b58|\uc800\uc7a5`)
	// A field that waits for Enter, where nothing came of filling it.
	searchField = rx.New(`(?i)\bsearch|\bs\u00f8g|\bs\u00f6k|\bsuche|recherch|\bbusc|\bcerca|\bzoek|\bszuk|\u043f\u043e\u0438\u0441\u043a|\u641c\u7d22|\u691c\u7d22|\uac80\uc0c9`)
)

// Only the person's own screen shows a note.
const pointPrompt = `
When the person asks where something is or how to do it themselves, do not press it. Show them with one more step, point N "name" = "a few words beside it", and then write done:.`

const webToo = `
What the app does not have or do, get from the web with one more step, web "what to find out or get done there", whole in itself. Its answer comes back here.`

// deskPilot gets one thing done in an app, or in several and on the web.
type deskPilot struct {
	pilot
	requests
	window, home string // the address of the one it works in, and of the one it started in
	pid          int
	also         []string // the other windows it may work in
	barred       []string // those of other apps that were open and not given to it
	web          bool     // whether it may go to the web
	title        string
	whole        string // the window whose text the step before read to its end
	inARow       int    // how many times it has only read
	toggled      map[[2]string]bool
}

func workDesktop(a *given) (*outcome, error) {
	m, err := findModel(a.text("url"), a.text("model"))
	if err != nil {
		return nil, err
	}
	w := &deskPilot{pilot: newPilot(m, a.words[0], a.number("max-steps", 40)), requests: requests{onScreen: a.has("foreground")}, toggled: map[[2]string]bool{}, web: a.has("web")}
	if a.has("also") {
		w.also = strings.Split(a.text("also"), ",")
	}
	w.hands, w.person = w, a.person()
	if err := enterDesktop("windows", w.onScreen); err != nil {
		return nil, err
	}
	serving, quiet = true, 30*time.Millisecond
	w.opened()
	if err := w.begin(a.text("window")); err != nil {
		return nil, err
	}
	if err := w.bySight(); err != nil {
		return nil, err
	}
	return w.converse()
}

func (w *deskPilot) parse(line string) *step {
	if goes := toWeb.Find(line); goes != nil && w.web {
		said, err := unquoted(goes[1])
		s := &step{verb: "web", text: &said}
		if err != nil {
			s.err = err.Error()
		}
		return s
	}
	if rest, points := strings.CutPrefix(unremarked(line), "point "); points && w.onScreen {
		s := parseStep("fill " + rest)
		if s != nil {
			s.verb = "point"
		}
		return s
	}
	return parseStep(line)
}
func (w *deskPilot) instead(s *step) *step { return s }
func (w *deskPilot) anotherWay() string    { return "" }
func (w *deskPilot) now() string           { return w.look("window") }

// command runs one of the desktop's commands. Where the agent has no desktop of its own, the person's windows are in reach
// of those that look: these keep to the agent's.
func (w *deskPilot) command(name string, args ...string) (*done, error) {
	if !w.onScreen && slices.Contains([]string{"windows", "controls", "read"}, name) {
		args = append(args, "--own")
	}
	d, err := w.requests.run(name, args)
	if err == nil {
		w.tell(d)
	}
	if name != "windows" {
		w.relist()
	}
	return d, err
}

// relist takes the window's controls as they are kept with their numbers.
func (w *deskPilot) relist() {
	w.entries = entries{by: map[int]*control{}}
	if kept := readListing(w.window); kept != nil {
		for _, l := range kept.Elements {
			c := control{N: l.N, Role: l.Role, Name: l.Name, States: l.States, Trail: l.Trail, path: l.Path, cut: l.Cut, boxed: l.Boxed}
			if l.Value != nil {
				value := worth(l.Value)
				c.Value = &value
			}
			w.entries.put(c)
		}
	}
}

func numbersOf(all []*element) (numbers []int) {
	for _, e := range all {
		numbers = append(numbers, e.N)
	}
	return numbers
}

// look is the current window's controls, listed afresh.
func (w *deskPilot) look(title string) string {
	d, err := w.command("controls", "--window", w.window)
	if err != nil {
		return err.Error()
	}
	w.title = d.list.Window.Title
	lines := append([]string{title + " " + quoted(w.title)}, w.linesOf(numbersOf(d.list.Controls))...)
	for _, note := range []string{d.list.Truncated, d.list.Hint} {
		if note != "" {
			lines = append(lines, note)
		}
	}
	alone := w.byName()
	if key := w.entries.where(func(c *control) bool { return isDigits(c.Name) && alone[c.Name] }); key != nil {
		lines = append(lines, "controls without a number go by name alone: press "+quoted(key[0].Name))
	}
	// How to save where nothing shown does: told there alone, since a small model tries what it reads everywhere.
	writes := w.entries.where(func(c *control) bool { return (c.Role == "text" || c.Role == "document text") && c.is("editable") })
	saves := w.entries.where(func(c *control) bool {
		name := fold(c.Name)
		return strings.Contains(c.Role, "menu") || strings.HasPrefix(name, "save") || strings.HasPrefix(name, "menu") || strings.HasPrefix(name, "file")
	})
	if writes != nil && saves == nil && savesGoal.Found(w.goal) {
		lines = append(lines, "no Save button is shown: to save, write key ctrl+s")
	}
	return strings.Join(lines, "\n")
}

// asks is a new dialog's own words, without which its OK means nothing.
func (w *deskPilot) asks() []string {
	if d, err := w.command("read", "--window", w.window, "--limit", "600"); err == nil && d.text != "" {
		return []string{d.text}
	}
	return nil
}

func (w *deskPilot) begin(name string) error {
	d, err := w.command("windows")
	if err != nil {
		return err
	}
	var chosen *window
	if name != "" {
		if chosen, err = windowNamed(d.windows, name); err != nil {
			return err
		}
	} else if len(d.windows) == 1 || len(d.windows) > 0 && d.windows[0].Focused {
		chosen = d.windows[0]
	}
	if chosen == nil {
		return notFound("No window is open to work in: start the app with omarchy agent computer launch, or give --window")
	}
	w.window, w.home, w.pid = chosen.Address, chosen.Address, chosen.Pid
	w.bar(d.windows)
	onlyPid = w.pid // the person may turn to another app meanwhile, which is not the task's to look at
	listing := w.look("window")
	// A dialog the app has open already is where the work is.
	if over := d.windows[0]; over.Focused && over.Pid == w.pid && over.Address != w.window && over.Floating {
		w.window = over.Address
		listing += "\n\n" + strings.Join(append(append([]string{"over it is a dialog"}, w.asks()...), w.look("window")), "\n")
	}
	prompt := strings.TrimSuffix(deskPrompt, "\n")
	if w.onScreen {
		prompt += pointPrompt
	}
	if w.web {
		prompt += webToo
	}
	if others := w.others(d.windows); others != nil {
		listing += "\n\nalso open, for what the goal needs there: window " + strings.Join(others, ", window ")
	}
	if !w.web && w.also == nil { // how one app was worked says too little of several
		listing += w.recall("app " + chosen.Class)
	}
	w.messages = []said{{Role: "system", Content: prompt}, {Role: "user", Content: "goal: " + w.goal + "\n\n" + listing}}
	return nil
}

// others are the titles of the windows it may work in beside its first app's.
func (w *deskPilot) others(all []*window) (titles []string) {
	for _, o := range all {
		if slices.Contains(w.also, o.Address) {
			titles = append(titles, quoted(o.Title))
		}
	}
	return titles
}

func (w *deskPilot) act(name string, args ...string) (*done, error) {
	late := slices.DeleteFunc(w.opened(), func(l lateWindow) bool { return l.Pid != w.pid })
	if len(late) > 0 {
		w.window = late[len(late)-1].Address
		return nil, fail("a window opened meanwhile\n%s", strings.Join(append(w.asks(), w.look("now in window")), "\n"))
	}
	w.whole = ""
	d, err := w.command(name, args...)
	if err != nil && failed(err).details["confirmation_required"] != nil {
		w.say("  waiting for your approval on the desktop")
		d, err = w.command(name, append(args, "--confirm")...)
	}
	return d, err
}

func (w *deskPilot) do(s *step) (told string, went certainty, err error) {
	if s.err != "" {
		return "", look, fail("%s", s.err)
	}
	if s.verb == "read" {
		w.inARow++
	} else {
		w.inARow = 0
	}
	switch s.verb {
	case "read":
		if w.inARow > 2 {
			return "", look, repeated("reading again shows nothing new: take a step with one of the controls, or write done: or ask:")
		}
		if w.inARow == 2 {
			return "you have just read this. " + w.look("The controls to go on with, in window"), look, nil
		}
		d, err := w.command("read", "--window", w.window, "--limit", "4000")
		if err != nil {
			return "", look, err
		}
		if w.whole = w.window; d.read.Truncated != "" {
			w.whole = ""
		}
		told = "text:\n" + d.text
		// Text alone leaves out what the fields hold, and a small model that finds nothing of its work there does it over.
		if len(w.entries.order) <= fewControls {
			told += "\n" + w.look("and its controls, in window")
		}
		return told, look, nil
	case "window":
		told, err = w.turnTo(s.said())
		return told, look, err
	case "web":
		return w.onWeb(s.said())
	case "key":
		return w.keys(s)
	case "point":
		c, err := w.find(s)
		if err != nil {
			return "", look, err
		}
		_, err = w.command("point", "--window", w.window, "--listed", "--", strconv.Itoa(c.N), s.said())
		return "the person sees your note beside it", sure, err
	}
	return w.control(s)
}

var fileAddress = rx.New(`(?i)\bfile:\S*`)

// onWeb gets something done on the web and returns with the answer.
func (w *deskPilot) onWeb(goal string) (string, certainty, error) {
	if goal == "" {
		return "", look, fail(`Say what to find out or get done on the web, as in web "the price of ..."`)
	}
	for _, file := range fileAddress.All(goal) {
		if !strings.Contains(w.goal, file.Groups[0]) {
			return "", look, fail("Files on the person's computer are not on the web")
		}
	}
	goal += "\nThat is all to do on the web. It is a part of this, the rest of which is done elsewhere: " + w.goal
	there := newWebPilot(w.model, goal, w.most-len(w.steps)-w.elsewhere)
	there.person = w.person
	if err := there.begin("about:blank"); err != nil {
		return "", look, err
	}
	there.messages[0].Content += w.person.rule()
	o, err := there.run()
	w.elsewhere += len(there.steps)
	meanwhile := strings.TrimPrefix(there.goal, goal)
	if meanwhile != "" { // what the person said is about all of it
		w.goal, w.corrected = w.goal+meanwhile, true
		meanwhile = "\n" + w.person.mark + " " + strings.TrimSpace(meanwhile)
	}
	if err == nil && o.declined {
		err = declined("%s", o.Answer)
	} else if err == nil && !o.Done {
		err = fail("The web gave no answer: %s", o.Answer)
	}
	if err != nil {
		if f := failed(err); meanwhile != "" && f.code < 128 && !f.declined {
			err = fail("%s%s", f.message, meanwhile)
		}
		return "", look, err
	}
	return "from the web: " + o.Answer + meanwhile + "\n" + w.look("and still in window"), look, nil
}

// bar keeps the task out of the other apps' windows that are open and were not given to it, also once it works in one of those apps.
func (w *deskPilot) bar(all []*window) {
	for _, o := range all {
		if o.Pid != w.pid && !slices.Contains(w.also, o.Address) {
			w.barred = append(w.barred, o.Address)
		}
	}
}

func (w *deskPilot) inReach(all []*window) []*window {
	return slices.DeleteFunc(all, func(o *window) bool {
		return slices.Contains(w.barred, o.Address) || o.Pid != w.pid && !slices.Contains(w.also, o.Address)
	})
}

// turnTo goes to another window, only among the app's own and those the task was given: what else the person has open is not the task's to look at.
func (w *deskPilot) turnTo(title string) (string, error) {
	d, err := w.command("windows")
	if err != nil {
		return "", err
	}
	all := w.inReach(d.windows)
	var found, choices []*window
	for _, fits := range []func(o *window) bool{
		func(o *window) bool { return o.Address == title },
		func(o *window) bool { return alike(o.Title, title) },
		func(o *window) bool { return title != "" && strings.Contains(fold(o.Title+" "+o.Class), fold(title)) },
	} {
		if found = slices.DeleteFunc(slices.Clone(all), func(o *window) bool { return !fits(o) }); len(found) > 0 {
			break
		}
	}
	if len(found) != 1 {
		choices = among(all, 20)
		var named []string
		for _, o := range choices {
			named = append(named, o.Address+" "+quoted(o.Title))
		}
		return "", fail("Choose one window: %s", strings.Join(named, "; "))
	}
	if found[0].Address == w.window {
		return "", fail("That is the window you are in")
	}
	if found[0].Pid != w.pid { // its first app stays in reach as the others are
		if !slices.Contains(w.also, w.home) {
			w.also = append(w.also, w.home)
		}
		w.home, w.pid = found[0].Address, found[0].Pid
		onlyPid = w.pid
	}
	w.window, w.whole = found[0].Address, ""
	return w.look("window"), nil
}

func (w *deskPilot) keys(s *step) (string, certainty, error) {
	all := combos(s.said())
	if len(all) == 0 || slices.ContainsFunc(all, func(c string) bool { return strings.HasPrefix(c, "-") }) {
		return "", look, fail("Write key and the key to press, such as key Tab")
	}
	key := w.state(w.window, "key", s.said())
	if err := w.once(key, "That key"); err != nil {
		return "", look, err
	}
	var told []string
	went := sure
	for _, combo := range all { // one at a time, so that asking about one never sends those before it again
		was := w.entries
		d, err := w.key(combo)
		if err != nil {
			return "", look, err
		}
		said := ""
		if said, went = w.told(d, key, nil, was); !slices.Contains(told, said) {
			told = append(told, said)
		}
		if went == look {
			break
		}
	}
	return strings.Join(told, "\n"), went, nil
}

// key presses one combination, which the person approves unless it is known to do no harm.
func (w *deskPilot) key(combo string) (*done, error) {
	args := []string{combo, "--window", w.window}
	if !slices.Contains(knownKeys, strings.ToLower(combo)) {
		w.say("  waiting for your approval on the desktop")
		args = append(args, "--confirm")
	}
	return w.act("key", args...)
}

// control is a step on one of the controls.
func (w *deskPilot) control(s *step) (string, certainty, error) {
	c, err := w.find(s)
	if err != nil {
		return "", look, err
	}
	n, verb, on := c.N, s.verb, c.isOn()
	switch {
	case c.is("disabled"):
		return "", look, fail("%d %s is disabled", n, quoted(c.Name))
	case verb == "enter" && (c.Role == "spin button" || c.Role == "slider"):
		verb = "fill" // a number is set, and there is nothing to submit
	case verb == "check" && !slices.Contains(switches, c.Role):
		return "", look, fail("%d is a %s: check is for check boxes, switches and radio buttons", n, c.Role)
	case verb == "check" && on == s.on:
		return fmt.Sprintf("%d is already %s", n, onOff[on]), sure, nil
	case verb == "check" && !s.on && strings.HasPrefix(c.Role, "radio"):
		return "", look, fail("%d is a radio button: turn on the one you want instead", n)
	case verb == "press" && (c.Role == "check box" || c.Role == "switch"):
		return "", look, fail("%d is a %s and is %s: write check %d %s on, or off", n, c.Role, onOff[on], n, quoted(c.Name))
	case verb == "press" && c.Role == "toggle button":
		this := [2]string{c.Name, row(c)} // its app may number it anew
		if w.toggled[this] {
			return "", look, repeated("%d was pressed already and is %s now, and pressing it again would undo that: go on, or write check %d %s on, or off",
				n, onOff[on], n, quoted(c.Name))
		}
		w.toggled[this] = true
	}
	fills := s.is("fill", "enter", "choose")
	if s.is("fill", "enter") && c.Role == "combo box" {
		// One that is typed in has its field inside it, or beside its list in one box. The same name elsewhere is another field.
		inside := w.entries.where(func(e *control) bool {
			in := e.path[:max(len(e.path)-1, 0)]
			return e.boxed && e.is("editable") && len(c.path) > 0 && (slices.Equal(in, c.path) || slices.Equal(in, c.path[:len(c.path)-1]))
		})
		if len(inside) == 1 {
			c, n = inside[0], inside[0].N
		}
	}
	if verb == "enter" && c.Role == "combo box" && !c.is("editable") {
		verb = "choose" // a list has nothing to submit either
	}
	args := []string{strconv.Itoa(n), "--window", w.window, "--listed"}
	if fills {
		if c.cut && w.whole != w.window {
			return "", look, fail("%d holds more than is shown, and this would replace all of it. Read it first, then write all of it with the change. "+
				"If read does not show it to its end, ask: the person has to do this", n)
		}
		if err := w.keeps(c, s.said()); err != nil {
			return "", look, err
		}
		if args = append(args, "--text="+s.said()); verb == "enter" {
			args = append(args, "--enter")
		}
	}
	key := w.state(w.window, verb, n, s.said())
	if !isDigits(c.Name) || len([]rune(c.Name)) > 1 { // a keypad's 1 is pressed twice for 11, whether or not the app says so
		if err := w.once(key, "That step"); err != nil {
			return "", look, err
		}
	}
	was := w.entries
	d, err := w.act("press", args...)
	if err != nil {
		return "", look, err
	}
	said, went := w.told(d, key, c, was)
	now := w.entries.by[n]
	switch {
	case went == look:
	case verb == "check" && now == nil:
		return fmt.Sprintf("%s\n%d is gone, so see what it became", said, n), look, nil
	case verb == "check" && now.isOn() != s.on:
		return fmt.Sprintf("%s\n%d is still %s", said, n, onOff[!s.on]), look, nil
	case verb == "press" && (c.Role == "list item" || c.Role == "tree item") && now != nil && now.is("selected"):
		return fmt.Sprintf("%s\n%d is selected. To open it, write key Return", said, n), look, nil
	case verb == "fill" && s.said() != "" && !strings.Contains(said, "\n") && searchField.Found(c.Name):
		return fmt.Sprintf("%s\nnothing was searched for yet. To do that, write enter %d %s = %s", said, n, quoted(c.Name), quoted(s.said())), look, nil
	case (verb == "fill" || verb == "choose") && went == unseen:
		return said, sure, nil // the tool read the value back
	}
	return said, went, nil
}

// sameBut is whether two controls are alike but for the focus, which every press changes.
func sameBut(a, b *control) bool {
	without := func(c *control) []string {
		states := slices.DeleteFunc(slices.Clone(c.States), func(s string) bool { return s == "focused" })
		slices.Sort(states)
		return states
	}
	return a != nil && b != nil && a.Role == b.Role && a.Name == b.Name && reflect.DeepEqual(a.Value, b.Value) && slices.Equal(without(a), without(b))
}

// told is what an action changed, in the words of the listing, and whether it went as a step normally goes.
func (w *deskPilot) told(d *done, key string, acted *control, was entries) (string, certainty) {
	c := d.changes
	switch {
	case c.Closed:
		if w.home != w.window {
			from := w.window
			if w.window = w.home; w.reachable() {
				return quoted(c.Window.Title) + " closed\n" + w.look("window"), look
			}
			w.window = from
		}
		return quoted(c.Window.Title) + " closed", look
	case c.Unknown != "":
		return noted("sent, but the window could not be read: "+c.Unknown, d.note), look
	}
	before := w.title
	w.title = c.Window.Title
	if c.Moved {
		w.window = c.Window.Address
		asked := w.asks()
		return strings.Join(append(append([]string{"now in window " + quoted(w.title)}, asked...), w.linesOf(numbersOf(c.Controls))...), "\n"), look
	}
	if c.Controls != nil {
		return strings.Join(append([]string{quoted(w.title)}, w.linesOf(numbersOf(c.Controls))...), "\n"), unseen
	}
	acts := func(c *control) bool { return acted != nil && c.N == acted.N }
	var fresh, news, lost, left []*control
	for _, e := range c.New {
		now := w.entries.by[e.N]
		// A press takes the focus from another control, which is no news of that one.
		if now != nil && !(acts(now) && sameBut(now, acted)) && !(acted != nil && sameBut(now, was.by[e.N])) {
			fresh = append(fresh, now)
		}
	}
	// Often all that tells a folder or page was opened. A mark for unsaved changes is no news.
	unmarked := func(title string) string { return strings.Trim(title, "*\u2022\u25cf ") }
	titled := before != "" && unmarked(w.title) != unmarked(before)
	effect := len(c.Gone)+len(fresh)+len(c.Says) > 0 || c.Reordered || titled
	w.unread = w.unread || len(c.Says) > 0 || titled
	w.tried[key] = !effect
	// A model reads a report anew at every step, slowly on a small machine, so it holds only what the model cannot know: not
	// that what it pressed went away, nor a control that took the place of one just like it in the same row.
	if len(c.Gone) > 0 {
		lost = was.where(func(c *control) bool { return w.entries.by[c.N] == nil })
	}
	for _, e := range fresh {
		if at := slices.IndexFunc(lost, func(o *control) bool { return row(o) == row(e) && sameBut(o, e) }); at >= 0 {
			lost = slices.Delete(slices.Clone(lost), at, at+1)
		} else {
			news = append(news, e)
		}
	}
	left = slices.DeleteFunc(slices.Clone(lost), acts)
	if len(news)+len(left)+len(c.Says) == 0 {
		news, left = fresh, lost
	}
	w.unread = w.unread || len(left) > 0 || slices.ContainsFunc(news, func(c *control) bool { return !acts(c) })
	// A sheet shows one more empty row as it fills, which a model takes for the next free one.
	if filled := slices.DeleteFunc(slices.Clone(news), func(c *control) bool { return c.Role == "table cell" && c.value() == "" && !acts(c) }); len(filled) > 0 {
		news = filled
	}
	var lines, names []string
	if titled {
		lines = append(lines, "the window is now "+quoted(w.title))
	}
	var numbers []int
	for _, e := range news {
		numbers = append(numbers, e.N)
	}
	lines = append(lines, among(w.linesOf(numbers), 60)...)
	for _, e := range among(left, 12) {
		name := quoted(e.Name)
		if in := row(e); in != "" {
			name += " in " + quoted(in)
		}
		names = append(names, name)
	}
	if len(left) > 0 {
		gone := "gone: " + strings.Join(names, ", ")
		if len(left) > 12 {
			gone += " and more"
		}
		lines = append(lines, gone)
	}
	for _, text := range c.Says {
		lines = append(lines, "now says: "+quoted(text))
	}
	if c.Reordered {
		lines = append(append(lines, "in a new order now:"), among(w.linesOf(w.entries.order), 60)...)
	}
	if note := d.note; note != "" {
		lines = append(lines, note)
	}
	switch {
	case d.note != "" || c.Reordered || len(fresh) > 12:
		return strings.Join(lines, "\n"), look
	case effect:
		return strings.Join(lines, "\n"), sure
	}
	return "it went through, and nothing visible changed", unseen
}

func (w *deskPilot) reachable() bool {
	_, err := w.command("controls", "--window", w.window, "--limit", "2")
	return err == nil
}
