package main

import (
	"cmp"
	"fmt"
	"os"
	"slices"
	"strconv"
	"strings"
	"time"
	"unicode"
	"unicode/utf8"

	"omarchy-computer/rx"
)

// certainty is how a step went: as one normally goes, with nothing to show for it, or so that the model should look before
// it goes on.
type certainty int

const (
	look certainty = iota
	unseen
	sure
)

// hands is what a pilot works with: how it reads a step, and does it.
type hands interface {
	parse(line string) *step
	do(s *step) (told string, went certainty, err error)
	// instead is the step to take where the model would stop.
	instead(s *step) *step
	// anotherWay is what it may not have thought of, told once before it gives up.
	anotherWay() string
	// now is what there is to work with at this moment, listed afresh.
	now() string
}

// pilot gets one thing done with a language model, a small local one included.
//
// The model writes short steps, one per line, and each runs as soon as its line is complete, while the model writes the
// next. The conversation only ever grows, so a server that caches prompts reads just what is new. What a small model gets
// wrong is checked here rather than asked of it: that a number and a name are the same control, that a check box ends up on
// or off as meant, that a step is not repeated to no effect, and which of several rows is meant.
type pilot struct {
	hands
	model     *model
	goal      string
	most      int
	elsewhere int     // how many steps a part of it took on the web
	entries   entries // what it was shown, as last listed
	steps     []record
	tried     map[string]bool
	unread    bool // whether the page's text changed since the model last saw it
	doubted   bool // whether it has been told that it did nothing
	pressedOn bool // whether it has been told to decide for itself
	urged     bool // whether it has been told to look before it asks
	reads     int  // how many times in a row it has only read
	shown     map[int]bool
	refused   map[string]int // how often each step was not done
	undone    []undone       // steps not done, and not made good since
	reminded  map[string]bool
	acted     int      // how many steps other than reading were done
	checked   int      // how many had been when the result was last held against the goal
	place     string   // the site or app it is done in, or "" for none
	known     []string // the steps that got something like it done there before
	same      bool     // whether that was this very goal, so that they are done at once
	edited    bool     // whether it changed a text that was there, which will be another the next time
	messages  []said
	picture   string // goes with what is told next
	corrected bool   // whether the person said more since the goal
	person    *talk  // who goes on speaking, or nil
}

func newPilot(m *model, goal string, most int) pilot {
	return pilot{model: m, goal: goal, most: most, entries: entries{by: map[int]*control{}}, tried: map[string]bool{}, shown: map[int]bool{},
		refused: map[string]int{}, reminded: map[string]bool{}}
}

type record struct {
	Step    string `json:"step"`
	OK      bool   `json:"ok"`
	ModelMS int64  `json:"model_ms"`
	FirstMS int64  `json:"first_ms"`
	ActMS   int64  `json:"act_ms"`
}

type undone struct {
	line string
	step *step
	then int // how many had been done by then
}

type outcome struct {
	Done   bool     `json:"done"`
	Answer string   `json:"answer"`
	Steps  []record `json:"steps"`

	declined bool // whether the person said no
	asks     bool // whether it waits for what the person says
}

func (p *pilot) say(line string) {
	switch note := strings.TrimSpace(line); {
	case p.person == nil:
		fmt.Fprintln(os.Stderr, line)
	case note != line:
		p.person.tell("note", note)
	default:
		p.person.tell("step", line)
	}
}

// tellable is a step as it is shown while it goes on, without what it writes where that may let one in somewhere.
func (p *pilot) tellable(s *step, line string) string {
	if s.text == nil || !s.is("fill", "enter", "choose", "type") {
		return line
	}
	c, _ := p.find(s)
	if s.verb != "type" && !secretLabel.Found(line) && !credential.Found(line) && !(c != nil && strings.Contains(c.Role, "password")) {
		return line
	}
	if deref(s.name) == "" {
		return s.verb
	}
	return s.verb + " " + quoted(*s.name)
}

// entries are controls by number, in the order they were listed.
type entries struct {
	by    map[int]*control
	order []int
}

func (e *entries) put(c control) {
	if e.by[c.N] == nil {
		e.order = append(e.order, c.N)
	}
	e.by[c.N] = &c
}

func (e *entries) drop(n int) {
	delete(e.by, n)
	e.order = slices.DeleteFunc(e.order, func(o int) bool { return o == n })
}

// where is those that fit, in their order.
func (e *entries) where(fits func(*control) bool) (found []*control) {
	for _, n := range e.order {
		if c := e.by[n]; fits(c) {
			found = append(found, c)
		}
	}
	return found
}

func (e *entries) named(name string) []*control {
	return e.where(func(c *control) bool { return alike(c.Name, name) })
}

// row is what a control stands in, by its words.
func row(c *control) string {
	for _, part := range slices.Backward(c.Trail) {
		role, label, _ := strings.Cut(part, ":")
		for bit := range strings.SplitSeq(label, "|") {
			if strings.ContainsFunc(bit, func(r rune) bool { return unicode.IsLetter(r) || unicode.IsNumber(r) }) {
				if bit = strings.TrimSpace(bit); bit != c.Name && role != "dialog" && role != "alert" {
					return bit
				}
				break
			}
		}
	}
	return ""
}

func isDigits(name string) bool {
	return name != "" && !strings.ContainsFunc(name, func(r rune) bool { return !unicode.IsDigit(r) })
}

// byName is the names that go without a number beside a keypad. There a small model takes the number of one button for the
// digit on another.
func (p *pilot) byName() map[string]bool {
	keypad, count := false, map[string]int{}
	for _, c := range p.entries.by {
		count[c.Name]++
		keypad = keypad || isDigits(c.Name) && strings.Contains(c.Role, "button")
	}
	alone := map[string]bool{}
	for name, n := range count {
		if keypad && name != "" && n == 1 {
			alone[name] = true
		}
	}
	return alone
}

var switches = []string{"check box", "switch", "toggle button", "radio button", "check menu item", "radio menu item"}

func (c control) isOn() bool { return c.is("checked") || c.is("pressed") }

// line is a control as the model sees it. A check box says off as well as on: a small model does not infer it.
func (p *pilot) line(c *control, twins, byName bool) string {
	said := c.Role + " " + quoted(c.Name)
	if !byName {
		p.shown[c.N] = true
		said = strconv.Itoa(c.N) + " " + said
	}
	if slices.Contains(switches, c.Role) {
		said += map[bool]string{true: " on", false: " off"}[c.isOn()]
	} else if c.value() != "" {
		if said += " = " + quoted(c.value()); c.cut {
			said += " and more"
		}
	} else if c.is("editable") {
		said += ` = ""`
	}
	if in := row(c); in != "" && (twins || c.is("draggable")) {
		said += " in " + quoted(in)
	}
	states := slices.DeleteFunc(slices.Clone(c.States), func(s string) bool {
		return slices.Contains([]string{"editable", "focused", "checked", "pressed"}, s)
	})
	if len(states) > 0 {
		said += " [" + strings.Join(states, " ") + "]"
	}
	return said
}

// linesOf is the controls of these numbers, in the order they are known in.
func (p *pilot) linesOf(wanted []int) (lines []string) {
	type kind struct{ role, name string }
	count, alone := map[kind]int{}, p.byName()
	for _, c := range p.entries.by {
		count[kind{c.Role, c.Name}]++
	}
	for _, c := range p.entries.where(func(c *control) bool { return slices.Contains(wanted, c.N) }) {
		lines = append(lines, p.line(c, count[kind{c.Role, c.Name}] > 1, alone[c.Name]))
	}
	return lines
}

func among[T any](all []T, most int) []T { return all[:min(len(all), most)] }

// find is the one control a step means, or an error that the model can correct itself by.
func (p *pilot) find(s *step) (*control, error) {
	name := deref(s.name)
	if s.n == nil {
		named := p.entries.named(name)
		if s.is("fill", "enter", "choose") { // a menu's Teams is not the field of that name
			if fields := slices.DeleteFunc(slices.Clone(named), func(c *control) bool { return slices.Contains([]string{"link", "button", "push button"}, c.Role) }); len(fields) > 0 {
				named = fields
			}
		}
		in := ""
		if s.row != nil && *s.row != "" {
			in = " in " + quoted(*s.row)
			named = slices.DeleteFunc(named, func(c *control) bool { return !alike(row(c), *s.row) })
		}
		if len(named) != 1 {
			return nil, fail("%d controls are named %s%s: give the number too", len(named), quoted(name), in)
		}
		return named[0], nil
	}
	n := *s.n
	if s.name == nil && p.byName()[strconv.Itoa(n)] {
		return nil, fail(`Write %s "%d" for the button with that name`, s.verb, n)
	}
	c := p.entries.by[n]
	var likewise []*control
	if name != "" {
		likewise = p.entries.named(name)
	}
	if len(likewise) == 1 && !p.shown[n] {
		c = likewise[0] // a number it made up, often a key's own digit, says nothing against the name
	}
	if c == nil {
		// Never the one left of that name for a number that was another's: it may be another record's.
		now := ""
		if likewise != nil {
			var lines []string
			for _, e := range among(likewise, 8) {
				lines = append(lines, p.line(e, true, false))
			}
			now = ". Now there is " + strings.Join(lines, ", ")
		}
		return nil, fail("There is no control %d any more%s", n, now)
	}
	unnamed := c.Name == "" && name != "" && (alike(c.Role, name) || alike(c.value(), name))
	if s.name != nil && !alike(c.Name, name) && !unnamed {
		hint := ""
		if right := p.entries.named(name); len(right) == 1 {
			hint = fmt.Sprintf(": %s is %d", quoted(name), right[0].N)
		}
		return nil, fail("%d is %s %s, not %s%s", n, c.Role, quoted(c.Name), quoted(name), hint)
	}
	twins := p.entries.where(func(e *control) bool { return e.Role == c.Role && alike(e.Name, c.Name) })
	in := row(c)
	if s.row != nil {
		oneAddress := c.To != "" && !slices.ContainsFunc(twins, func(e *control) bool { return e.To != c.To })
		if in == "" && len(twins) > 1 && !oneAddress {
			return nil, fail("%d does not say which row it is in, so it may not be the one in %s", n, quoted(*s.row))
		}
		start := func(e *control) bool { return begins(fold(row(e)), fold(*s.row)) }
		if in != "" && !alike(in, *s.row) && !(start(c) && len(slices.DeleteFunc(slices.Clone(twins), func(e *control) bool { return !start(e) })) == 1) {
			return nil, fail("%d is in %s, not in %s", n, quoted(in), quoted(*s.row))
		}
		return c, nil
	}
	rows, lines := map[string]bool{}, []string{}
	for _, e := range twins {
		if rows[row(e)] = true; len(lines) < 8 {
			lines = append(lines, fmt.Sprintf("%d in %s", e.N, quoted(row(e))))
		}
	}
	if delete(rows, ""); len(rows) > 1 {
		return nil, fail("%d controls are named %s: %s. Repeat the step with its row, as in %s %d %s in %s",
			len(twins), quoted(c.Name), strings.Join(lines, ", "), s.verb, c.N, quoted(c.Name), quoted(in))
	}
	return c, nil
}

// state is what a step may be repeated in to no effect, with the step.
func (p *pilot) state(parts ...any) string {
	all := []any{parts}
	for _, n := range p.entries.order {
		c := p.entries.by[n]
		all = append(all, []any{n, c.Value, c.States})
	}
	return plain(all)
}

func (p *pilot) once(key, what string) error {
	if !p.tried[key] {
		return nil
	}
	return repeated("%s was already done here. It went through, though the app shows nothing for it: if it was the last thing the goal asks, write done:, or else go on with something else", what)
}

// holds is whether a field has the text already that a step was to put in it.
func (p *pilot) holds(s *step) bool {
	if !s.is("fill", "enter", "choose") || s.said() == "" || s.n == nil {
		return false
	}
	c := p.entries.by[*s.n]
	// A text that was to be submitted too may not have been.
	return c != nil && !c.cut && !(s.verb == "enter" && c.Role != "combo box") && c.value() == s.said()
}

// keeps refuses to replace a text with one that loses its line breaks.
func (p *pilot) keeps(c *control, text string) error {
	if strings.Contains(text, "\n") {
		return nil
	}
	flat := " " + words(text) + " "
	var lines []string
	for line := range strings.SplitSeq(c.value(), "\n") {
		if line = words(line); line != "" {
			lines = append(lines, line)
		}
	}
	for _, line := range lines[:max(0, len(lines)-1)] {
		if strings.Contains(flat, " "+line+" ") && !strings.HasSuffix(flat, " "+line+" ") {
			return fail(`%d has several lines, which this would run together. Write each line break as \n, as in fill %d %s = %s`, c.N, c.N, quoted(c.Name), quoted(cut(c.value(), 200)))
		}
	}
	return nil
}

// Asking whether to try again, which is the model's own call. Whether to do something at all stays the person's.
var (
	ownCall = rx.New(`(?i)(\b(should|shall|can|may) i|\b(want|like) me to)\b[^?]*\b(try (it |this |that )?(again|another way)|start over|redo)\b`)
	risky   = rx.New(`(?i)\b(delet|remov|eras|overwrit|replac|discard|send|sent|submit|pay|buy|order|post|publish|cancel)`)
)

const (
	mostText     = 120_000
	mostFailures = 4
	mostRefused  = 3 // of one step, whatever goes well in between
)

func (p *pilot) result(done bool, format string, args ...any) *outcome {
	if p.steps == nil {
		p.steps = []record{}
	}
	return &outcome{Done: done, Answer: fmt.Sprintf(format, args...), Steps: p.steps}
}

func (p *pilot) run() (*outcome, error) {
	failures, broke, took := 0, false, 0 // took: how many steps the last reply had
	for {
		done := len(p.steps)
		p.model.think = failures > 0 || broke || p.unsure(done-took)
		again := p.same
		t, err := p.turn()
		if err != nil {
			// A server now and then trips over its own model's words. Once more, unless a step of that reply was taken.
			if broke || len(p.steps) != done || failed(err).code >= 128 {
				return nil, err
			}
			broke = true
			continue
		}
		broke, took = false, len(p.steps)-done
		if t.end != nil {
			p.messages = append(p.messages, said{Role: "assistant", Content: t.reply})
			if t.end.Done && len(p.undone) == 0 && !p.corrected {
				p.learn()
			}
			return t.end, nil
		}
		if failures++; !t.failed {
			failures = 0
		}
		if failures >= mostFailures {
			return p.result(false, "Stopped after %d steps in a row failed. Last: %s", failures, t.results[len(t.results)-1]), nil
		}
		if again && !t.failed && p.known != nil && len(p.known) == 0 {
			t.results = append(t.results, "These steps are done now: take none of them again. If the goal is met, write done:")
		}
		if len(p.steps)+p.elsewhere >= p.most {
			return p.result(false, "Stopped at %d steps before it was done", p.most), nil
		}
		if p.picture != "" { // only the newest is looked at
			for i := range p.messages {
				p.messages[i].image = ""
			}
		}
		p.messages = append(p.messages, said{Role: "assistant", Content: t.reply}, said{"user", strings.Join(t.results, "\n"), p.picture})
		p.picture = ""
		size := 0
		for _, m := range p.messages {
			size += utf8.RuneCountInString(m.Content)
		}
		if size > mostText {
			return p.result(false, "Stopped: the task showed more than the model can keep in mind"), nil
		}
	}
}

var numbered = rx.New(`^\W*(\w+) \d+`)

// unsure is whether what comes next is worth a thought, where the next step seldom is: when the last reply came back to a
// step for the third time, as a model does that has lost its way and would go round and round. The same step several times in
// a row, such as a button that adds one, is no coming back.
func (p *pilot) unsure(since int) bool {
	count, last, lost := map[string]int{}, "", ""
	for n, s := range p.steps {
		what := numbered.Replace(s.Step, "$1") // a control's number changes as an app draws itself anew
		if n > 0 && what == last {
			continue
		}
		count[what]++
		if last = what; n >= since && what != "read" {
			lost += what + "\n"
		}
	}
	for what := range strings.Lines(lost) {
		if count[strings.TrimSuffix(what, "\n")] > 2 {
			return true
		}
	}
	return false
}

// turn is one reply: what the model said up to where it was stopped, and what came of it.
type turn struct {
	reply   string
	results []string
	end     *outcome // of the task, if it was reached
	failed  bool     // whether its last step was not done
}

func (p *pilot) lines() []string {
	var all []string
	for _, u := range p.undone {
		all = append(all, u.line)
	}
	return all
}

// stops is what comes of the model saying that it is done or asking for something: the end, or what to tell it instead.
func (p *pilot) stops(s *step, now turn) (told string, end *outcome) {
	read := !slices.ContainsFunc(p.steps, func(t record) bool { return !strings.HasPrefix(t.Step, "read") })
	if s.verb == "done" {
		missing := slices.DeleteFunc(p.lines(), func(line string) bool { return p.reminded[line] })
		var still []string
		for _, u := range p.undone {
			if u.then == p.acted {
				still = append(still, u.line)
			}
		}
		switch {
		case p.acted == 0 && !p.doubted && !strings.ContainsAny(p.goal, "?\uff1f\u061f"):
			p.doubted = true
			return "You have done nothing yet. If the goal asks for something to be done or opened, do it now. If it is so already, write done: again", nil
		case len(missing) > 0:
			for _, line := range missing {
				p.reminded[line] = true
			}
			return "Not done yet: " + strings.Join(among(missing, 4), "; ") + " did not go through. Do it now in a way that works. If something you did since took its place, write done: again. If it cannot be done, write ask: with what is missing", nil
		case still != nil: // told so, it did nothing more: that is a claim, not a result
			return "", p.result(false, "Not finished: %s did not go through. The model said: %s", strings.Join(among(still, 4), "; "), s.said())
		}
		if p.acted-p.checked >= 2 { // what took a step or two is seldom wrong, and sooner told
			p.checked = p.acted
			if wrong := p.secondLook(s.said(), now); wrong != "" {
				p.say("  a second look: " + wrong)
				return "A second look at this says it is not what was asked: " + wrong + "\nIt may be mistaken. Look again: if it is so, put that right. If not, write done: again", nil
			}
		}
		answer := cmp.Or(s.said(), "Done")
		if len(p.undone) > 0 {
			answer += " (did not go through: " + strings.Join(among(p.lines(), 4), "; ") + ")"
		}
		return "", p.result(true, "%s", answer)
	}
	if !p.urged && read {
		p.urged = true
		return "If a tab, menu or button here may lead to it, press that now. If only the person can say, ask again", nil
	}
	if !p.pressedOn && ownCall.Found(s.said()) && !risky.Found(s.said()) {
		p.pressedOn = true
		return "That is yours to decide: if the goal calls for it, do it, and put right what you did wrong. If only the person can say, ask again", nil
	}
	if way := p.anotherWay(); way != "" {
		return way, nil
	}
	o := p.result(false, "%s", cmp.Or(s.said(), "The model needs you"))
	o.asks = true
	return "", o
}

const checkPrompt = `Another agent was given a task and says it is done. You check its work. Below is the goal, then what it was shown in order: numbered controls, what each step did, and what was there after. Then its closing words, which may be mistaken.
`

const checkFor = `Compare what the goal asks with what was done: which one, how many, which date, place or order, and what not to do. Little is often said after a form is sent: that alone is no fault. Do not ask for more than the goal says. Answer with one line, VERDICT: right or VERDICT: wrong: <what is not met>`

// secondLook is what a fresh reader of the task finds wrong with it, or "". The one that did it only sees what it meant to do.
func (p *pilot) secondLook(claim string, now turn) (wrong string) {
	var seen []string
	size := 0
	for _, m := range slices.Backward(append(slices.Clone(p.messages[1:]), said{Role: "assistant", Content: now.reply}, said{Role: "user", Content: strings.Join(now.results, "\n")})) {
		if size += min(len(m.Content), 9000); size > 60000 {
			break
		}
		seen = append(seen, cut(m.Content, 9000))
	}
	slices.Reverse(seen)
	ask := checkPrompt + "\ngoal: " + p.goal + "\n\n" + strings.Join(seen, "\n---\n") + "\n\nThe agent's closing words: " + claim + "\n\n" + checkFor
	for line, err := range p.model.lines([]said{{"user", ask, p.messages[len(p.messages)-1].image}}) {
		if err != nil {
			return "" // a check that cannot be made holds nothing up
		}
		if _, verdict, found := strings.Cut(line, "VERDICT:"); found {
			_, wrong, _ = strings.Cut(verdict, "wrong:")
		}
	}
	return strings.TrimSpace(wrong)
}

// turn runs each line of a reply as it arrives.
func (p *pilot) turn() (t turn, err error) {
	ran, doubt, remarked, unseenPage, asked := 0, false, false, false, time.Now()
	p.unread = false
	lines := p.model.lines(p.messages)
	if p.same {
		lines, p.same = p.again(), false
	}
	for line, err := range lines {
		if err != nil {
			return t, err
		}
		if p.model.cut && !strings.HasSuffix(line, "\n") {
			break
		}
		if words := p.person.meanwhile(); words != "" { // before anything else is done
			p.goal, p.corrected = p.goal+"\n"+words, true
			t.reply, t.results = cmp.Or(t.reply, " "), append(t.results, p.person.mark+" "+words)
			return t, nil
		}
		if p.person.gone() {
			return t, fail("Stopped, since nobody is there anymore")
		}
		given := line
		t.reply += line
		if line = strings.TrimSpace(line); line == "" || strings.HasPrefix(line, "```") {
			continue
		}
		line = unremarked(line)
		s := p.parse(line)
		if s == nil {
			if ran > 0 {
				break
			}
			remarked = true // some say what they are about to do first
			continue
		}
		thought := time.Since(asked).Milliseconds()
		if s.is("done", "ask") {
			if other := p.instead(s); other != s {
				s, line = other, other.verb
			}
		}
		if s.verb == "done" && ran > 0 && (doubt || p.unread) {
			break // it has not seen what its steps did, and that was not simply what a step does
		}
		if s.is("done", "ask") {
			told, end := p.stops(s, t)
			if t.end = end; end == nil {
				t.results = append(t.results, told)
			}
			return t, nil
		}
		// Past a new page or dialog only the way known goes on unseen, and only while it is that.
		known := p.follows(s)
		if unseenPage && !known {
			t.reply = strings.TrimSuffix(t.reply, given)
			break
		}
		if known {
			p.known = p.known[1:]
		}
		if s.is("fill") {
			if c, err := p.find(s); err == nil && c.value() != "" && alikeness(c.value(), s.said()) > 0.5 {
				p.edited = true
			}
		}
		p.say(p.tellable(s, line))
		began := time.Now()
		told, went, err := p.do(s)
		if err != nil {
			f := failed(err)
			if f.code >= 128 {
				return t, err
			}
			if f.declined {
				t.end = p.result(false, "%s", f.message)
				t.end.declined = true
				return t, nil
			}
			t.failed, told, went = true, "not done: "+f.message, look
			p.say("  " + told)
			p.refused[line]++
			if !f.repeated && !s.is("read", "window") && !p.holds(s) {
				if s.verb == "" {
					s.verb = strings.ToLower(strings.Trim(strings.Fields(line)[0], "`"))
				}
				p.undone = slices.DeleteFunc(p.undone, func(u undone) bool { return u.line == line })
				p.undone = append(p.undone, undone{line, s, p.acted})
			}
		} else if !s.is("read", "window") && !(s.n != nil && strings.HasPrefix(told, fmt.Sprintf("%d is already ", *s.n))) &&
			!(s.verb == "key" && !slices.ContainsFunc(combos(s.said()), func(combo string) bool { return !moves(combo) })) {
			if !s.is("open", "back", "find") { // going somewhere gets nothing done yet
				p.acted++
			}
			if s.is("fill", "choose", "check", "drag") {
				clear(p.tried) // a button pressed before has something new to save
			}
			p.undone = slices.DeleteFunc(p.undone, func(u undone) bool { return s.makesGood(u.step) })
		}
		ran++
		doubt = doubt || went != sure
		did := record{Step: line, OK: !t.failed, ModelMS: thought, ActMS: time.Since(began).Milliseconds()}
		if ran == 1 {
			did.FirstMS = p.model.firstMS
		}
		p.steps = append(p.steps, did)
		// What says nothing of the step itself is told with it. One that showed no effect always is, or a small model doubts that
		// it was done at all.
		names := s.n != nil && strings.HasPrefix(told, strconv.Itoa(*s.n)+" ")
		if went == unseen || ran > 1 && !names {
			t.results = append(t.results, line+"\n"+told)
		} else {
			t.results = append(t.results, told)
		}
		if p.refused[line] >= mostRefused && s.verb != "read" {
			t.end = p.result(false, "Stopped: %s was tried %d times. %s", line, mostRefused, told)
			return t, nil
		}
		if t.failed || went == look && (!known || len(p.known) == 0) || len(p.steps)+p.elsewhere >= p.most {
			return t, nil
		}
		unseenPage = unseenPage || went == look
		asked = time.Now()
	}
	if t.results == nil {
		t.failed, t.reply = true, cmp.Or(t.reply, " ")
		t.results = []string{"Reply with the next step, or done: if the goal is met"}
		if remarked {
			t.results[0] = `Nothing was done, since that was no step. Reply only with steps, one per line, such as press 3 "Save"`
		}
	}
	return t, nil
}

// makesGood is whether a step that was done is what one that was not had meant to do.
func (s *step) makesGood(failed *step) bool {
	empty := func(text *string) bool { return deref(text) == "" }
	switch {
	case !empty(failed.name) && !empty(s.name):
		return alike(*s.name, *failed.name) && (empty(failed.row) || empty(s.row) || alike(*s.row, *failed.row))
	case failed.n != nil && s.n != nil:
		return *s.n == *failed.n
	case s.verb != failed.verb:
		return false
	case s.verb == "key":
		return slices.EqualFunc(combos(s.said()), combos(failed.said()), strings.EqualFold)
	}
	return empty(failed.name) && failed.n == nil
}
