package main

import (
	"crypto/rand"
	"encoding/json"
	"math/big"
	"net/url"
	"os/exec"
	"slices"
	"strconv"
	"strings"
	"time"
	"unicode"

	"omarchy-computer/commitment"
	"omarchy-computer/rx"
)

type choice struct {
	Control string `json:"control"`
	Label   string `json:"label"`
	Index   int    `json:"index"`
	Value   string `json:"value"`
}

// choose picks an option of a menu by its text. Of what is no menu it returns nil.
func (t *tab) pick(n int, text string, what control, label string, c *confirmation) (*result, error) {
	type answer struct {
		Choice   *choice
		Changed  bool
		Disabled *string
		Options  []string
	}
	changed := fail("%s changed during confirmation. List its options again", label)
	set := func(expected *choice, how way) (bool, *answer, error) {
		raw, err := ask[json.RawMessage](t, on("choose", n, text, expected == nil, expected), how)
		var a answer
		json.Unmarshal(raw, &a)
		if a.Changed {
			err = changed
		}
		return string(raw) == "true", &a, err
	}
	raw, err := ask[json.RawMessage](t, on("choose", n, text, true))
	if err != nil || string(raw) == "null" {
		return nil, err
	}
	var found answer
	json.Unmarshal(raw, &found)
	options := func(all []string) object {
		each := []object{}
		for _, o := range all {
			each = append(each, object{"option": o})
		}
		return object{"candidates": each}
	}
	if found.Disabled != nil {
		return nil, fail("%s option %s is disabled", label, quoted(*found.Disabled)).with(options(found.Options))
	}
	if found.Choice == nil {
		return nil, notFound("%s has no one option %s: name it as listed", label, quoted(text)).with(options(found.Options))
	}
	if found.Choice.Control != what.Name {
		return nil, fail("%s changed before confirmation. List its options again", label)
	}
	around, err := t.commits(n)
	if err != nil {
		return nil, err
	}
	question := what.Name + "\n"
	if around != nil {
		question += around.Question
	}
	paused, err := c.check(request{label: found.Choice.Label, action: "Choose " + quoted(found.Choice.Label) + " in " + label, question: func() string { return question }})
	if err == nil && paused {
		if now, err := t.commits(n); err != nil || !same(now, around) {
			return nil, first(err, fail("The page around %s changed during confirmation. List its options again", label))
		}
	}
	if err != nil {
		return nil, err
	}
	done, _, err := set(found.Choice, way{acts: true})
	if isDialog(err) {
		return &result{Filled: &what, view: view{Note: "The page opened a dialog when the option was chosen"}}, nil
	}
	if err != nil || !done {
		return nil, first(err, changed)
	}
	now, err := t.shown(n, what) // a page may draw the menu anew once it is set
	return &result{Filled: now}, err
}

func (t *tab) fill(n int, text string, enter bool, c *confirmation) (*result, error) {
	a, err := t.ready(n)
	if err != nil {
		return nil, err
	}
	what, label := a.Control, a.label()
	if a.Hidden {
		return nil, fail("%s is not shown on the page, so it cannot be filled", label)
	}
	if what.is("secret") {
		return nil, fail("%s takes a password or other secret, which is never filled in: ask the person to enter it", label)
	}
	noted := func(note string) (*result, error) { return &result{Filled: &what, view: view{Note: note}}, nil }
	if chosen, err := t.pick(n, text, what, label, c); chosen != nil || err != nil {
		return chosen, err
	}
	if c.requested && !enter {
		if _, err := c.check(request{label: what.Name}); err != nil {
			return nil, err
		}
		if a, err = t.ready(n); err != nil {
			return nil, err
		}
		if what, label = a.Control, a.label(); what.is("secret") {
			return nil, fail("%s now takes a secret", label)
		}
	}
	put, err := ask[*struct{ Takes, Is *string }](t, on("set", n, text), way{acts: true})
	if isDialog(err) {
		return noted("The page opened a dialog when the field was set")
	}
	if err != nil {
		return nil, err
	}
	if put != nil && put.Takes != nil {
		return nil, fail("%s is written as %s, which %s is not", label, *put.Takes, quoted(text))
	}
	if put != nil {
		if reads, err := ask[*string](t, on("value", n)); err != nil || reads != nil && *reads != *put.Is {
			return nil, first(err, fail("%s reads %s after setting it: the page did not keep %s", label, quoted(deref(reads)), quoted(text)))
		}
		return t.entered(n, what, enter, c)
	}
	if slid, err := t.slide(n, text, label); slid || err != nil {
		now, _ := t.shown(n, what)
		return &result{Filled: now}, err
	}
	if !what.is("editable") {
		return nil, fail("%s is not a field that takes text: press it instead", label)
	}
	took, err := ask[bool](t, on("focus", n), way{acts: true})
	if isDialog(err) {
		return noted("The page opened a dialog when the field was focused, so nothing was typed")
	}
	if err != nil {
		return nil, err
	}
	if !took {
		if _, err := t.click(n, c.of(commitment.Bare(what.Name) || commitment.Consequence(what.Name, nil) != ""), nil); err != nil {
			return nil, err
		}
		if took, err := ask[bool](t, on("focused", n)); !took || err != nil {
			return nil, first(err, fail("%s did not take focus, so nothing was typed", label))
		}
	}
	// Looked at again where the keys will go: a page can make a field secret, or move focus, when it is focused.
	for step := range 2 {
		if held, err := ask[bool](t, on("focused", n)); !held || err != nil {
			return nil, first(err, fail("The page moved focus away from %s, so nothing was typed", label))
		}
		if secret, err := t.secretFocused(); secret || err != nil {
			return nil, first(err, fail(secretFocus))
		}
		if step == 0 {
			if err := t.sendKeys([]string{"ctrl+a"}, nil); err != nil {
				return nil, err
			}
		}
	}
	if text != "" {
		err = t.input("Input.insertText", object{"text": text})
	} else {
		err = t.sendKeys([]string{"Delete"}, nil)
	}
	if isDialog(err) || err == nil && t.asking() != nil {
		return noted("The page opened a dialog while the field was filled")
	}
	if err != nil {
		return nil, err
	}
	reads, err := ask[*string](t, on("value", n))
	if err != nil {
		return nil, err
	}
	if reads != nil && !same(bareLines(*reads), bareLines(text)) {
		shown := *reads
		if cut(shown, 200) != shown {
			shown = cut(shown, 200) + "…"
		}
		return nil, fail("%s reads %q after filling it, not the text given", label, shown)
	}
	return t.entered(n, what, enter, c)
}

func deref(text *string) string {
	if text == nil {
		return ""
	}
	return *text
}

var (
	threeLetters = rx.New(`\p{L}{3}`)
	numberMarks  = rx.New(`[^\w.,+-]`)
	noCents      = rx.New(`[.,]0{1,2}$`)
	thousands    = rx.New(`(?<=\d)[,-](?=\d{3}(\D|$))`)
)

// bareLines is what was typed without the spaces and marks a field sets out its numbers with, as in 12 34 56 78.
func bareLines(text string) (lines []string) {
	for line := range strings.SplitSeq(text, "\n") {
		if strings.ContainsFunc(line, unicode.IsDigit) && !threeLetters.Found(line) {
			line = fold(thousands.Replace(noCents.Replace(numberMarks.Replace(line, ""), ""), ""))
		} else {
			line = words(line)
		}
		if line != "" {
			lines = append(lines, line)
		}
	}
	return lines
}

// entered is a field that was filled in, and Enter pressed there if asked, unless the page moved on to another by itself.
func (t *tab) entered(n int, was control, enter bool, c *confirmation) (*result, error) {
	now, err := t.shown(n, was)
	r := &result{Filled: now}
	if err != nil || !enter {
		return r, err
	}
	if held, err := ask[bool](t, on("focused", n)); !held || err != nil {
		r.Note = "Enter was not sent: the field lost focus after the fill"
		return r, err
	}
	r.Entered = true
	return r, t.sendKeys([]string{"Return"}, c)
}

type slider struct{ Now, Least, Most float64 }

// slide brings a slider the page draws itself to a number by its keys, which is how one is set without a mouse.
func (t *tab) slide(n int, text, label string) (bool, error) {
	stands := func() (*slider, error) {
		at, err := ask[*slider](t, on("slider", n))
		if err == nil && at == nil {
			err = errNoSlider
		}
		return at, err
	}
	at, err := stands()
	if err != nil {
		if err == errNoSlider {
			err = nil
		}
		return false, err
	}
	goal, err := strconv.ParseFloat(strings.TrimSpace(text), 64)
	if err != nil || !(goal >= at.Least && goal <= at.Most) {
		return false, fail("%s takes a number from %g to %g", label, at.Least, at.Most)
	}
	if took, err := ask[bool](t, on("focus", n), way{acts: true}); !took || err != nil {
		return false, first(err, fail("%s did not take focus, so it was not set", label))
	}
	if at, err = stands(); err != nil { // taking focus may move it
		return false, err
	}
	for range 200 {
		if at.Now == goal {
			return true, nil
		}
		if held, err := ask[bool](t, on("focused", n)); !held || err != nil {
			return false, first(err, fail("The page moved focus away from %s, which stands at %g", label, at.Now))
		}
		way := "Left"
		if at.Now < goal {
			way = "Right"
		}
		if err := t.sendKeys([]string{way}, nil); err != nil {
			return false, err
		}
		was := at.Now
		if at, err = stands(); err != nil {
			return false, err
		}
		if at.Now == was || (at.Now-goal)*(was-goal) < 0 {
			break
		}
	}
	return at.Now == goal, first(unless(at.Now == goal, fail("%s stands at %g: it does not come to %g by its keys", label, at.Now, goal)))
}

var errNoSlider = fail("no slider")

func unless(fine bool, err error) error {
	if fine {
		return nil
	}
	return err
}

func keyring(input string, args ...string) (string, error) {
	return output(20*time.Second, input, append([]string{"secret-tool"}, args...)...)
}

// remembered is what the keyring holds under these names, or "" where it answers that it holds nothing.
func remembered(names []string) (string, error) {
	kept, err := keyring("", append([]string{"lookup"}, names...)...)
	if _, merelyMissing := err.(*exec.ExitError); merelyMissing {
		err = nil
	}
	return kept, err
}

const unsavedPassword = "The new password could not be saved in the person's keyring, so it was not used"

// newPassword is the one made for a site before, or a new one, which is in the person's keyring before it is used.
func newPassword(host string, longest int) (string, error) {
	names := []string{"application", "omarchy-agent-browser", "host", host}
	kept, err := remembered(names)
	if err != nil { // a new one could replace the password of an account that exists
		return "", fail("The person's keyring could not be read, so no password was made")
	}
	if kept != "" {
		return kept, nil
	}
	more := 16
	if longest > 0 {
		more = min(16, longest-4)
	}
	if more < 4 {
		return "", fail("The site takes a password of %d characters at most, which is too short to be safe", longest)
	}
	kinds := []string{"abcdefghijklmnopqrstuvwxyz", "ABCDEFGHIJKLMNOPQRSTUVWXYZ", "0123456789"}
	letters := []byte{'-'}
	for _, kind := range kinds {
		letters = append(letters, kind[below(len(kind))])
	}
	for all := strings.Join(kinds, ""); more > 0; more-- {
		letters = append(letters, all[below(len(all))])
	}
	for i := len(letters) - 1; i > 0; i-- {
		j := below(i + 1)
		letters[i], letters[j] = letters[j], letters[i]
	}
	made := string(letters)
	if _, err := keyring(made, append([]string{"store", "--label=Password for " + host + ", made by your agent"}, names...)...); err != nil {
		return "", fail(unsavedPassword)
	}
	if kept, _ := remembered(names); kept != made {
		return "", fail(unsavedPassword)
	}
	return made, nil
}

func below(n int) int {
	i, err := rand.Int(rand.Reader, big.NewInt(int64(n)))
	if err != nil {
		panic(err)
	}
	return int(i.Int64())
}

var localHosts = []string{"localhost", "127.0.0.1", "::1"}

func isLocalHost(host string) bool {
	lower := strings.ToLower(host)
	return lower == "localhost." || slices.Contains(localHosts, lower)
}

func isSecureWebURL(at *url.URL) bool {
	if at == nil || at.Hostname() == "" {
		return false
	}
	scheme := strings.ToLower(at.Scheme)
	return scheme == "https" || (scheme == "http" && isLocalHost(at.Hostname()))
}

// where is the address the page is at.
func (t *tab) where() (*url.URL, error) {
	p, err := t.page()
	if err != nil {
		return nil, err
	}
	at, err := url.Parse(p.URL)
	if err != nil {
		at = &url.URL{}
	}
	return at, nil
}

// fillNewPassword fills a sign-up's password field with a password nobody is shown.
func (t *tab) fillNewPassword(n int) (*result, error) {
	a, err := t.ready(n)
	if err != nil {
		return nil, err
	}
	at, err := t.where()
	if err != nil {
		return nil, err
	}
	if !isSecureWebURL(at) {
		return nil, fail("A new password is only made for a page over https")
	}
	if takes, err := ask[bool](t, on("takesNewPassword", n)); a.Hidden || !takes || err != nil {
		return nil, first(err, fail("%s does not ask for a new password: the person has to fill it in", a.label()))
	}
	longest, err := ask[int](t, on("longest", n))
	if err != nil {
		return nil, err
	}
	made, err := newPassword(at.Host, longest)
	if err != nil {
		return nil, err
	}
	if took, err := ask[bool](t, on("focus", n), way{acts: true}); !took || err != nil {
		return nil, first(err, fail("%s did not take focus, so nothing was typed", a.label()))
	}
	if err := t.sendKeys([]string{"ctrl+a"}, nil); err != nil {
		return nil, err
	}
	moved := fail("The page moved focus away from %s, so nothing was typed", a.label())
	now, err := t.where()
	if err != nil || now.Hostname() != at.Hostname() {
		return nil, first(err, moved)
	}
	// In one breath, so that the page cannot move focus in between.
	put, err := ask[bool](t, on("focused", n)+" && "+on("takesNewPassword", n)+" && "+on("putSecret", n, made), way{acts: true})
	if !put || err != nil {
		return nil, first(err, moved)
	}
	if holds, err := ask[bool](t, on("holds", n, made)); !holds || err != nil {
		return nil, first(err, fail("%s did not take the password as it is saved: ask the person to choose one", a.label()))
	}
	filled, err := t.shown(n, a.Control)
	return &result{Filled: filled, view: view{Note: "A new password, saved in the person's keyring for " + at.Hostname()}}, err
}

var notLetters = rx.New(`[^A-Za-z0-9]`)

// confirmEmail takes the code a site mailed to its page, or gives the link it mailed. Neither is shown to who asked.
func (t *tab) confirmEmail(wait time.Duration) (*mailed, string, error) {
	at, err := t.where()
	if err != nil {
		return nil, "", err
	}
	host := at.Hostname()
	found, err := waitMail(host, wait)
	if err != nil || found.Link != "" {
		return found, host, err
	}
	fields, err := ask[[]int](t, on("codeFields"))
	if err != nil || len(fields) == 0 {
		return nil, host, first(err, fail("The code came, but the page has no field for one: go to where it asks for it"))
	}
	longest, err := ask[int](t, on("longest", fields[0]))
	if err != nil {
		return nil, host, err
	}
	code := found.Code
	if len(fields) > 1 || longest > 0 && longest < len(code) {
		code = notLetters.Replace(code, "")
	}
	parts := []string{code}
	if len(fields) > 1 {
		parts = strings.Split(code, "")
	}
	if len(parts) != len(fields) {
		return nil, host, fail("The page takes a code of %d letters, and the one that came has %d", len(fields), len(code))
	}
	mark := len(t.events)
	for i, n := range fields {
		// Some open a box only once the one before it is filled, and go on to it by themselves.
		for until := time.Now().Add(time.Second); ; t.pump(50*time.Millisecond, nil) {
			now, err := t.where()
			if err != nil || site(now.Hostname()) != site(host) || time.Now().After(until) {
				return nil, host, first(err, fail("The page changed while the code was filled in"))
			}
			filled, err := ask[bool](t, on("opens", n)+" && "+on("putSecret", n, parts[i]), way{acts: true})
			if err != nil {
				return nil, host, err
			}
			if filled {
				break
			}
		}
	}
	// Many go on by themselves once it is whole.
	went := func() bool { return t.moved(mark, leaving...) }
	for until := time.Now().Add(1200 * time.Millisecond); time.Now().Before(until) && !went(); {
		t.pump(50*time.Millisecond, nil)
	}
	if went() {
		t.waitLoaded(mark, true)
	} else {
		t.settle(200, 2000, 5*time.Second)
	}
	return found, host, mailUsed(host)
}
