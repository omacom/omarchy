package main

import (
	"encoding/json"
	"errors"
	"os/signal"
	"slices"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/commitment"
	"omarchy-computer/rx"
)

// said marks controls as what the agent was told or meant, so one that changes before it is pressed is caught.
func (t *tab) said(controls []control) error {
	items := [][3]any{}
	for _, c := range controls {
		items = append(items, [3]any{c.N, c.Role, c.Name})
	}
	return t.js(on("said", items), nil, way{})
}

func number(said string) (int, bool) {
	n, err := strconv.Atoi(said)
	return n, err == nil && !strings.ContainsAny(said, "+-")
}

// find is the number of the control meant by a number or a name.
func (t *tab) find(said, role string) (int, error) {
	if n, ok := number(said); ok && role == "" {
		// Checked before the change report lists the page, which would number a control the agent has not seen.
		shown, err := t.describe(n)
		if err == nil && shown == nil {
			err = notFound("Control %d is not on the page: list the controls again", n)
		} else if err == nil && !shown.Seen { // numbered by a report's comparison, but never printed: a guess
			err = notFound("Control %d has not been listed: list the controls and press one by the number shown", n)
		}
		return n, err
	}
	found, err := ask[*view](t, on("list", object{"find": said, "role": role, "limit": 100000, "shown": false}))
	if err != nil {
		return 0, err
	}
	// By name only: --find also matches values, and a field holding the words is not the control named so. A name that only
	// contains the words is a guess: "new" is not "Hacker News", so it is listed but never pressed.
	wanted := fold(said)
	for i, kind := range []func(string) bool{
		func(name string) bool { return name == wanted },
		func(name string) bool { return begins(name, wanted) },
		func(name string) bool { return strings.Contains(name, wanted) },
	} {
		var matches []control
		for _, c := range found.Controls {
			if kind(fold(c.Name)) {
				matches = append(matches, c)
			}
		}
		if len(matches) == 0 {
			continue
		}
		// The candidates are printed with their numbers, so they count as shown.
		shown := matches[:min(len(matches), 20)]
		if err := t.said(shown); err != nil {
			return 0, err
		}
		if i == 2 {
			return 0, notFound("No control is named %q, but %d contain it: press one by its number", said, len(matches)).with(object{"candidates": shown})
		}
		if len(matches) > 1 {
			return 0, notFound("%q matches %d controls: press one by its number", said, len(matches)).with(object{"candidates": shown})
		}
		return matches[0].N, nil
	}
	if role != "" {
		role = " with role " + role
	}
	return 0, notFound("No control on the page is named %q%s", said, role)
}

func (t *tab) describe(n int) (*control, error) { return ask[*control](t, on("describe", n)) }

// shown is a control as it is after a step, or as it was where the page drew it anew.
func (t *tab) shown(n int, was control) (*control, error) {
	now, err := t.describe(n)
	if now == nil {
		now = &was
	}
	now.Seen = false
	return now, err
}

type point struct {
	X float64 `json:"x"`
	Y float64 `json:"y"`
}

// aim is where to press a control, or what is in the way.
type aim struct {
	Control                              control
	X, Y                                 float64
	Gone, Hidden, Offscreen, Unpressable bool
	Covered                              *control
	Aside                                *point
	Changed                              *struct{ Was, Now control }
}

func (a aim) label() string { return a.Control.Role + " " + quoted(a.Control.Name) }

func (t *tab) aim(n int, scroll bool) (aim, error) {
	a, err := ask[aim](t, on("aim", n, scroll))
	if err == nil && a.Gone {
		err = notFound("Control %d is no longer on the page: list the controls again", n)
	} else if err == nil && a.Changed != nil {
		was, now := a.Changed.Was, a.Changed.Now
		err = notFound("Control %d now reads %s %s, not %s %s as listed: list the controls again", n, now.Role, quoted(now.Name), was.Role, quoted(was.Name)).
			with(object{"control": now})
	}
	return a, err
}

func (a aim) checked() (aim, error) {
	switch over := a.Covered; {
	case a.Control.is("disabled"):
		return a, fail("%s is disabled", a.label())
	case a.Control.Role == "file":
		return a, fail("%s uploads a file, which is the person's to choose: ask them", a.label())
	case over != nil:
		return a, fail("%s is covered by %s %s: deal with that first, such as a cookie banner or a dialog", a.label(), over.Role, quoted(over.Name)).
			with(object{"covering": *over})
	}
	return a, nil
}

func (t *tab) press(at point) error {
	for _, kind := range []string{"mousePressed", "mouseReleased"} {
		if err := t.mouse(kind, at, "left", 0); err != nil {
			var f *failure
			if errors.As(err, &f) {
				f.pressed = kind == "mouseReleased" // it may have gone through all the same
			}
			return err
		}
	}
	return nil
}

func (t *tab) mouse(kind string, at point, button string, buttons int) error {
	params := object{"type": kind, "x": at.X, "y": at.Y}
	if button != "" {
		params["button"], params["buttons"] = button, buttons
	}
	if kind != "mouseMoved" {
		params["clickCount"] = 1
	}
	return t.input("Input.dispatchMouseEvent", params)
}

// ready brings a control to where it can be pressed.
func (t *tab) ready(n int) (aim, error) {
	// A page is listed once it is written out, which is before its scripts have made its buttons work.
	t.js(on("written", true), nil, way{wait: 5 * time.Second})
	a, err := t.aim(n, false)
	if err != nil {
		return a, err
	}
	pause := func() { t.js("new Promise(r => setTimeout(r, 50))", nil, way{wait: 3 * time.Second}) }
	if a.Offscreen || a.Covered != nil || a.Unpressable {
		t.scrolled = true
		t.js(on("still", n), nil, way{wait: 3 * time.Second})
		if _, err := t.aim(n, true); err != nil {
			return a, err
		}
		pause() // a scroll can bring in a banner that covers the control, and hidden windows cannot wait for a frame
		if a, err = t.aim(n, false); err != nil {
			return a, err
		}
	}
	if a.Covered != nil && a.Aside != nil {
		if t.press(*a.Aside) == nil {
			pause()
		}
		if a, err = t.aim(n, false); err != nil {
			return a, err
		}
	}
	return a.checked()
}

// commits is what a control would do where it stands, and what the page around it says.
type commits struct {
	N, Focused int
	Name, Role string
	Question   string
	Dialog     bool
	Scope      *int
	Action     string
	Values     json.RawMessage
	Text       string
	URL, Title string
}

// asked is what a label answers there, for a button such as OK that does not say what it does.
func (c *commits) asked(label string) string {
	if c != nil && commitment.Answers(label, c.Dialog, c.Question) {
		return c.Question
	}
	return ""
}

func (t *tab) commits(n int) (*commits, error) { return ask[*commits](t, on("commitment", n)) }

// A site's check that nobody but a person is there. Saying so for them would be untrue.
var human = rx.New(`(?i)\b(?:slide|drag)\b[^.]{0,40}\b(?:verify|puzzle|captcha)\b|\b(?:i ?a?m|you(?: a)?re|verify you are) (?:a )?human\b|\bnot a robot\b|\bcaptcha\b`)

func isHumanCheck(name string) bool {
	return human.Found(strings.NewReplacer("'", "", "\u2019", "").Replace(name))
}

const pageChanged = "The page changed the action. List its controls again"

func (t *tab) click(n int, c *confirmation, ready func() error) (control, error) {
	a, err := t.ready(n)
	if err != nil {
		return a.Control, err
	}
	if isHumanCheck(a.Control.Name) {
		return a.Control, fail("%s is the site's check that a person is there, which only the person can answer: ask them to", a.label()).with(object{"person": true})
	}
	unasked := func() error {
		if commitment.Chooses(a.Control.Name, a.Control.Role) {
			return nil
		}
		var unread error // not knowing what a dialog asks is no reason to say yes to it
		_, err := c.check(request{label: a.Control.Name, question: func() string {
			at, err := t.commits(n)
			unread = err
			return at.asked(a.Control.Name)
		}})
		return first(unread, err)
	}
	var before *commits
	if c.requested {
		if before, err = t.commits(n); err != nil {
			return a.Control, err
		}
		if before == nil || before.Name != a.Control.Name {
			return a.Control, fail(pageChanged)
		}
		_, err = c.check(request{label: before.Name, question: func() string { return before.asked(before.Name) }, order: &order{}})
		if err == nil {
			a, err = t.ready(n)
		}
	} else {
		err = unasked()
	}
	if err != nil {
		return a.Control, err
	}
	if ready != nil {
		if err := ready(); err != nil {
			return a.Control, err
		}
		if a, err = t.aim(n, false); err == nil {
			a, err = a.checked()
		}
		if err == nil && !c.requested {
			err = unasked()
		}
		if err != nil {
			return a.Control, err
		}
	}
	if c.requested {
		if now, err := t.commits(n); err != nil || !same(now, before) {
			return a.Control, first(err, fail("The page changed the action during confirmation. List its controls again"))
		}
	}
	return a.Control, t.clickAt(a, nil)
}

func (t *tab) clickAt(a aim, stopped stopSignals) error {
	if a.Hidden || a.Offscreen {
		leads, err := ask[*struct {
			To    string
			Apart any
		}](t, on("leads", a.Control.N))
		if err != nil {
			return err
		}
		if leads == nil {
			return fail("%s is not shown on the page, so it cannot be pressed", a.label())
		}
		if err := stopped.check(); err != nil {
			return err
		}
		// A link of a closed menu goes where it says all the same, in a tab of its own if it says that.
		if apart := text(leads.Apart); apart != "" {
			err = t.js("void window.open("+plain(leads.To)+", '_blank', "+plain(apart)+")", nil, way{acts: true, gesture: true})
		} else {
			_, err = t.do("Page.navigate", object{"url": leads.To}, way{acts: true, wait: 30 * time.Second})
		}
		if isDialog(err) {
			err = nil
		}
		return err
	}
	if a.Unpressable {
		return fail("%s does not take a press at its middle, which would land on what holds it instead", a.label())
	}
	if check, err := ask[bool](t, on("checksPerson", a.X, a.Y)); check || err != nil {
		return first(err, personOnly())
	}
	if err := stopped.check(); err != nil {
		return err
	}
	// No move first: a hidden window draws no frames, and a move waits for one.
	err := t.press(point{a.X, a.Y})
	if isDialog(err) {
		return nil // the report says so
	}
	if err != nil {
		if gone, _ := t.gone(); gone { // the press closed the tab before its release, as a popup closing on mousedown does
			return nil
		}
	}
	return err
}

// A shop's countdown, as in Order within 2 hrs 13 mins, which moves on while the person decides.
var countdown = rx.New(`(?i)\b(?:within|left|remaining|ends? in|expires? in|in the next|held for)\b`)
var clock = rx.New(`(?i)\b\d+\s*(?:h|hrs?|hours?|m|mins?|minutes?|s|secs?|seconds?)\b|\b\d{1,2}(?::\d\d){1,2}\b`)

// What a checkout says of a card until it is filled in.
var onCard = rx.New(`(?i)\b(?:card|cvc|cvv|security code|expir\w*|required|enter|incomplete|invalid)\b`)

// What a new line must not add to an order: something to pay, or terms.
var terms = rx.New(`(?i)[$\u20ac\u00a3\u00a5\u20b9]\s?\d|\d\s?(?:[\u20ac\u00a3]|(?:kr|USD|EUR|GBP|DKK|SEK|NOK|CHF|PLN)\b)|\b(?:renew\w*|recurring|subscri\w+|membership|trial|billed|charged|` +
	`(?:per|a|each|every|/) ?(?:week|month|quarter|year)|weekly|monthly|yearly|annual\w*|non-?refundable|final sale|no (?:returns|refunds)|cancel\w*)\b|/ ?(?:mo|yr)\b`)

// standing is what a control commits to and what the page says of the order, to compare from before the person's approval
// to after.
type standing struct {
	at    *commits
	order order
	lines []string // without the time a countdown has left
}

func (t *tab) standing(n int) (s standing, err error) {
	if s.at, err = t.commits(n); err == nil && s.at == nil {
		err = fail(pageChanged)
	}
	if err != nil {
		return s, err
	}
	if s.order, err = ask[order](t, on("order")); err != nil {
		return s, err
	}
	s.lines, err = ask[[]string](t, on("lines"))
	for i, line := range s.lines {
		if countdown.Found(line) {
			s.lines[i] = clock.Replace(line, "")
		}
	}
	return s, err
}

// sameAs is whether an order still stands as the person approved it. A line that is new since, such as a chat's greeting,
// is no change to it unless it tells of money or terms, but one that is gone may be the product or the address, and one
// that moved may be the address of something else. With filled, the card was filled in meanwhile.
func (s standing) sameAs(before standing, filled bool) bool {
	was, now := *before.at, *s.at
	was.Text, was.Question, now.Text, now.Question = "", "", "", ""
	if !same(was, now) || !same(before.order, s.order) {
		return false
	}
	count := map[string]int{}
	for _, line := range before.lines {
		count[line]++
	}
	for _, line := range s.lines {
		if count[line]--; count[line] < 0 && terms.Found(line) {
			return false
		}
	}
	rest := s.lines
	for _, line := range before.lines { // each after the one before it
		if filled && onCard.Found(line) {
			continue
		}
		at := slices.Index(rest, line)
		if at < 0 {
			return false
		}
		rest = rest[at+1:]
	}
	return true
}

// buy presses the button that spends money, once the person approved the order as the page shows it. Where the page asks
// for a card, theirs is filled in first, on that same approval.
func (t *tab) buy(n int, c *confirmation, ready func() error, about string) (control, error) {
	pay, err := t.payment()
	if err != nil {
		return control{}, err
	}
	if !pay.pays() {
		if _, err := t.ready(n); err != nil {
			return control{}, err
		}
	}
	approved, err := t.standing(n)
	if err != nil {
		return control{}, err
	}
	order := approved.order
	pay.show(&order)
	if _, err := c.check(request{label: approved.at.Name, question: func() string { return approved.at.asked(approved.at.Name) },
		order: &order, about: about, wallet: pay.wallet}); err != nil {
		return control{}, err
	}
	// An interruption before the press must undo the fill. Once the press starts, let it finish.
	pay.stopped = listenForStop()
	defer signal.Stop(pay.stopped)
	what, err := t.pay(n, pay, approved, ready)
	var f *failure
	if err != nil && !(errors.As(err, &f) && f.pressed) {
		pay.undo()
		if stop := pay.stopped.check(); stop != nil {
			return what, stop
		}
	}
	return what, err
}

func (t *tab) pay(n int, pay *payment, approved standing, ready func() error) (what control, err error) {
	unchanged := func(filled bool) error {
		now, err := t.standing(n)
		if err == nil && !now.sameAs(approved, filled) {
			err = fail("The page changed the action, its total or the order, so nothing was pressed. List its controls again")
		}
		return err
	}
	if err := unchanged(false); err != nil {
		return what, err
	}
	if err := pay.fill(); err != nil {
		return what, err
	}
	// A shop often turns its button on only once the card is complete.
	for deadline := time.Now().Add(3 * time.Second); pay.pays() && time.Now().Before(deadline); t.pump(100*time.Millisecond, nil) {
		if a, err := t.aim(n, true); err != nil || !a.Control.is("disabled") {
			break
		}
	}
	if ready != nil {
		if err := ready(); err != nil {
			return what, err
		}
	}
	a, err := t.ready(n)
	if err == nil {
		err = unchanged(pay.pays())
	}
	if err != nil {
		return a.Control, err
	}
	return a.Control, t.clickAt(a, pay.stopped)
}
