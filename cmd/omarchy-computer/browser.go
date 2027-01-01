package main

import (
	"bytes"
	"encoding/base64"
	"encoding/json"
	"fmt"
	"image"
	_ "image/jpeg"
	_ "image/png"
	"io"
	"net/netip"
	"net/url"
	"os"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"

	"omarchy-computer/rx"

	"golang.org/x/text/width"
)

var (
	approval = flag{name: "confirm", help: "ask the person to confirm this action on their desktop"}
	quietly  = flag{name: "no-changes", help: "skip reporting what changed on the page"}
	goal     = []flag{
		{name: "url", value: "address", help: "an OpenAI-compatible address ending in /v1 (default: the running local model)"},
		{name: "model", value: "name", help: "the model to ask for there"},
		{name: "max-steps", value: "n", help: "stop after this many actions (default 60)", low: 1, high: 200},
		{name: "talk", help: "take what the person says meanwhile and after as lines on stdin, and tell each step as a line of JSON"}}
	sides = []string{"to", "before", "after", "above", "below", "left", "right"}
)

var browserVerbs = map[string]*verb{
	"open": {args: "url", flags: []flag{{name: "new-tab", help: "open it in a new tab instead of the current one"}}},
	"controls": {flags: []flag{
		{name: "all", help: "the whole page's controls, not only those in view"},
		{name: "find", value: "text", help: "only controls whose name or value contains this, anywhere on the page"},
		{name: "role", value: "role", help: "only controls with this role, such as button or link"},
		{name: "limit", value: "n", help: "this many at most (default 150)", low: 1, high: 5000}}},
	"press": {args: "number|name", flags: []flag{
		{name: "role", value: "role", help: "only controls with this role"},
		{name: "text", value: "text", help: "fill the field with this text instead (- reads stdin)"},
		{name: "enter", help: "press Enter in the field once the fill is checked"},
		{name: "new-password", help: "fill a sign-up's password field with a new password, saved in the person's keyring"},
		approval, {name: "about", value: "text", help: "with --confirm, what is being bought, shown to the person beside the page's total"}, quietly}},
	"drag": {args: "number|words", one: sides, must: true, flags: []flag{
		{name: "to", value: "place", help: "the list or place to drop it in, by its heading, words or number"},
		{name: "before", value: "item", help: "the item to put it before"},
		{name: "after", value: "item", help: "the item to put it after"},
		{name: "above", value: "thing", help: "the thing to put it above"},
		{name: "below", value: "thing", help: "the thing to put it below"},
		{name: "left", value: "thing", help: "the thing to put it left of"},
		{name: "right", value: "thing", help: "the thing to put it right of"}, approval, quietly}},
	"wallet": {one: []string{"use", "forget"}, flags: []flag{
		{name: "use", value: "link|shop|saved", help: "pay with a one-time card from Link or Shop, connected here, or with the saved card"},
		{name: "forget", help: "take the card out of the keyring"}}},
	"confirm-email": {flags: []flag{{name: "timeout", value: "seconds", help: "how long to wait for the mail (default 120)", low: 0, high: 86400}}},
	"shop": {args: "[query]", flags: []flag{
		{name: "order", value: "n", help: "the number of an offer from the last search to buy", low: 1, high: 50},
		{name: "quantity", value: "n", help: "how many of it (default 1)", low: 1, high: 99}, approval}},
	"do": {args: "goal", flags: append(slices.Clone(goal), flag{name: "start", value: "url", help: "the address to start at (default: the current tab)"})},
	"download": {args: "number|name", flags: []flag{approval, {name: "folder", value: "name", help: "one folder name inside Downloads"},
		{name: "timeout", value: "seconds", help: "how long to wait for completion (default 20)", low: 1, high: 600}}},
	"type":       {args: "text|-", flags: []flag{quietly}},
	"key":        {args: "combo...", flags: []flag{approval, quietly}},
	"scroll":     {args: "notches"},
	"read":       {args: "[url...]", flags: []flag{{name: "limit", value: "chars", help: "this many characters at most (default 20000)", low: 1, high: 1000000}}},
	"screenshot": {flags: []flag{{name: "full", help: "the whole page, not only what is in view"}, {name: "jpeg", help: "a JPEG instead of a PNG"}, {name: "out", value: "file", help: "where to write it"}}},
	"tab":        {args: "number"},
	"close":      {args: "[number]"},
	"dialog":     {args: "accept|dismiss", flags: []flag{{name: "text", value: "text", help: "what to answer a prompt with"}, approval}},
	"back":       {}, "forward": {}, "reload": {}, "tabs": {}, "quit": {},
}

// A label of what is never typed in.
var secretLabel = rx.New(`(?i)pass(word|wd|phrase|code|key)|\bpin\b|secret|\botp\b|one.time|verification code|auth\w* code|card number|security code|\bcvc\b|\bcvv\b`)

var webAddress = func(said string) (string, error) {
	said = strings.TrimSpace(said)
	for _, scheme := range []string{"http://", "https://", "about:", "file://", "data:"} {
		if len(said) >= len(scheme) && strings.EqualFold(said[:len(scheme)], scheme) {
			return said, nil
		}
	}
	if said == "" || strings.Contains(said, " ") {
		return "", usage("%q is not a URL: give one such as example.com or https://example.com/page", said)
	}
	if scheme, _, found := strings.Cut(said, "://"); found {
		return "", usage("%s addresses are not opened: use http or https", scheme)
	}
	// Chromium treats backslashes as path separators in web addresses.
	authority := said
	if i := strings.IndexAny(said, `/\?#`); i >= 0 {
		authority = said[:i]
	}
	// Split before decoding so an escaped delimiter can't change which host we check.
	hostPort := authority[strings.LastIndexByte(authority, '@')+1:]
	host, err := url.PathUnescape((&url.URL{Host: hostPort}).Hostname())
	host = strings.ReplaceAll(width.Fold.String(host), "。", ".")
	if err == nil && loopbackHost(strings.TrimSuffix(host, ".")) {
		return "http://" + said, nil
	}
	return "https://" + said, nil
}

func loopbackHost(host string) bool {
	if strings.EqualFold(host, "localhost") {
		return true
	}
	if strings.Contains(host, ":") {
		ip, err := netip.ParseAddr(host)
		return err == nil && ip == netip.IPv6Loopback()
	}
	// Chromium accepts short IPv4 addresses such as 127.1. The last part fills the remaining bytes.
	parts := strings.Split(host, ".")
	if len(parts) > 4 {
		return false
	}
	var address uint64
	for i, part := range parts {
		bits := 8
		if i == len(parts)-1 {
			bits = 32 - 8*i
		}
		base := 10
		if strings.HasPrefix(part, "0x") || strings.HasPrefix(part, "0X") {
			base, part = 16, part[2:]
		} else if strings.HasPrefix(part, "0") {
			base = 8
		}
		n, err := strconv.ParseUint(part, base, bits)
		if err != nil {
			return false
		}
		address = address<<bits | n
	}
	return address>>24 == 127
}

// caller is who runs commands: a person or an agent one at a time, or a pilot many.
type caller struct {
	tab   string // the one it works in, whose numbers it was shown
	whole int    // as for link, of a pilot's
}

const tabTurned = "Another command changed the browser's current tab, so nothing was done"

// turn has commands take turns: one fills a field by focusing it and typing where focus is, and another must not move that
// focus, or the current tab, in between.
func (by *caller) turn(do func(dir string) error) error {
	dir, err := home()
	if err != nil {
		return err
	}
	lock, err := os.OpenFile(filepath.Join(dir, "command.lock"), os.O_WRONLY|os.O_CREATE|os.O_APPEND, 0o600)
	if err != nil {
		return err
	}
	defer lock.Close()
	if err := syscall.Flock(int(lock.Fd()), syscall.LOCK_EX); err != nil {
		return err
	}
	if by.tab != "" && readState(dir).Current != by.tab {
		return fail(tabTurned)
	}
	return do(dir)
}

// looking works in a pilot's tab for what is no command of its own.
func (by *caller) looking(do func(t *tab) error) error {
	return by.turn(func(string) error { return lookingOn(do) })
}

func lookingOn(do func(t *tab) error) error {
	c, err := connect(false)
	if err != nil {
		return err
	}
	defer c.sock.Close()
	t, err := c.current(false)
	if err != nil {
		return err
	}
	return do(t)
}

// readOn leaves the field being filled in, and scrolls what is around a disabled control to its end, such as the terms it
// accepts, as it may wait for either. Whether there was any of it to do.
func (by *caller) readOn(n int) (did bool) {
	by.looking(func(t *tab) error { return t.js(on("readOn", n), &did, way{acts: true}) })
	return did
}

// suggested is what the browser itself suggests for a field, which is no part of the page.
func (by *caller) suggested(n int) (all []string) {
	by.looking(func(t *tab) error { return t.js(on("offers", n), &all, way{}) })
	return all
}

// onward goes to the end of the page, where it may "load" more, or on in a "list" that is scrolled by itself.
func (by *caller) onward() (went string) {
	by.looking(func(t *tab) error {
		before, err := ask[any](t, on("onward"))
		if before == true {
			went = "list"
		}
		for until := time.Now().Add(1800 * time.Millisecond); err == nil && went == "" && time.Now().Before(until); {
			time.Sleep(100 * time.Millisecond)
			var tall float64
			tall, err = ask[float64](t, "document.documentElement.scrollHeight")
			if was, ok := before.(float64); ok && tall > was {
				went = "load"
			}
		}
		return err
	})
	return went
}

// browser is omarchy agent browser: one command.
func (by *caller) browser(name string, args []string) (r *result, err error) {
	a, err := parse("omarchy agent browser", browserVerbs, name, args)
	if err != nil {
		return nil, err
	}
	asking := &confirmation{requested: a.has("confirm")}
	open := a.word(0)
	switch name {
	case "key":
		for _, combo := range a.words {
			if _, err := key(combo); err != nil { // a bad combo is a usage error before the browser is started
				return nil, err
			}
		}
	case "scroll":
		if err := bounded(strings.TrimPrefix(open, "-"), 1, 100); err != nil {
			return nil, err
		}
	case "tab", "close":
		if len(a.words) > 0 { // an empty one is a mistake, and not the current tab
			if err := bounded(open, 1, 1<<31); err != nil {
				return nil, err
			}
		}
	case "dialog":
		if open != "accept" && open != "dismiss" {
			return nil, usage("%q is not one of accept or dismiss", open)
		}
	case "press":
		switch {
		case a.has("enter") && !a.has("text"):
			return nil, usage("--enter goes with --text")
		case a.has("about") && (!a.has("confirm") || a.has("text") || a.has("new-password")):
			return nil, usage("--about goes with --confirm, on a button that buys")
		case a.has("new-password") && a.has("text"):
			return nil, usage("--new-password makes the text itself: leave out --text and --enter")
		}
	case "open":
		if open, err = webAddress(open); err != nil {
			return nil, err
		}
	case "read":
		if len(a.words) > mostBeside {
			return nil, usage("Give %d addresses at most", mostBeside)
		}
		for i, said := range a.words {
			if a.words[i], err = webAddress(said); err != nil {
				return nil, err
			}
		}
	case "do": // each of its steps takes its own turn
		start := a.text("start")
		if start != "" {
			if start, err = webAddress(start); err != nil {
				return nil, err
			}
		}
		done, err := workWeb(open, start, a.text("url"), a.text("model"), a.number("max-steps", 60), a.person())
		return &result{Outcome: done}, err
	case "wallet":
		if kind := a.text("use"); kind != "" {
			if kind != "saved" && wallets[kind].name == "" {
				return nil, usage("%q is not one of link, shop or saved", kind)
			}
			return payWith(kind)
		}
		if a.has("forget") {
			return forgetCard()
		}
		return askForCard()
	case "shop":
		if (open != "") == a.has("order") {
			return nil, usage("Say what to look for, or give --order the number of an offer")
		}
		if open != "" {
			return searchShops(open, by.whole > 0)
		}
		if r, open, err = buyOffer(a.number("order", 0), a.number("quantity", 1), asking); err != nil || r != nil {
			return r, err
		}
		if open, err = webAddress(open); err != nil {
			return nil, err
		}
	}
	// Before taking turns, so a slow pipe holds up no other command. To a pilot a dash is only a dash.
	if by.whole == 0 && (name == "press" && a.text("text") == "-" || name == "type" && open == "-") {
		all, err := io.ReadAll(os.Stdin)
		if err != nil {
			return nil, err
		}
		// Without the newline that echo ends with, which would otherwise be typed as an Enter.
		said := strings.TrimSuffix(strings.TrimSuffix(string(all), "\n"), "\r")
		if name == "type" {
			open = said
		} else {
			a.set["text"] = said
		}
	}
	if name == "type" && open == "" {
		return nil, usage("Nothing to type")
	}
	err = by.turn(func(dir string) error {
		defer func() { by.tab = readState(dir).Current }()
		if name == "quit" {
			r, err = quit()
			return err
		}
		c, err := connect(name == "open" || name == "shop")
		if err != nil {
			return err
		}
		c.whole = by.whole
		defer c.sock.Close()
		switch name {
		case "open", "shop":
			r, err = c.open(open, a.has("new-tab"))
		case "tabs":
			r, err = c.tabs()
		case "tab", "close":
			r, err = c.turnTo(name, open)
		default:
			var t *tab
			if t, err = c.current(false); err != nil {
				return err
			}
			if name == "dialog" {
				r, err = t.answer(open, a, asking)
				return err
			}
			if err := noDialog(t.asking()); err != nil {
				return err
			}
			if name == "read" && len(a.words) > 0 {
				r, err = t.beside(a.words, a.number("limit", 20000))
				return err
			}
			r, err = t.command(name, open, a, asking)
		}
		return err
	})
	return r, err
}

func noDialog(d *dialog) error {
	if d == nil {
		return nil
	}
	return fail("The page has a %s dialog open: %s. Answer it with omarchy agent browser dialog accept or dismiss", d.Type, quoted(d.Message)).with(object{"dialog": d})
}

func quit() (*result, error) {
	c, err := connect(false)
	if err != nil {
		return &result{Quit: "not running"}, nil
	}
	defer c.sock.Close()
	if _, err := c.call("Browser.close", nil, way{wait: 5 * time.Second}); err == nil {
		// Until the helper hangs up, so a command right after starts a new browser. After a page from the network, Chromium takes
		// seconds to save and exit, and is let finish so a sign-in it holds is kept.
		c.pump(30*time.Second, nil)
	}
	if exists(filepath.Join(c.home, "socket")) {
		return nil, fail("The agent's browser did not close")
	}
	return &result{Quit: "closed"}, nil
}

func shownView(v *view, err error) (*result, error) {
	if err != nil {
		return nil, err
	}
	return &result{view: *v}, nil
}

func (c *link) open(address string, apart bool) (*result, error) {
	var t *tab
	var err error
	if apart {
		var made target
		if made, err = c.newTab(false); err == nil {
			if t, err = c.attach(made); err == nil {
				err = t.choose()
			}
		}
	} else if t, err = c.current(true); err == nil {
		if t.target.URL == "" || t.target.URL == "about:blank" {
			t.frames(way{}) // sent on before it has answered once, the page Chrome starts with now and then never answers again
		}
		err = noDialog(t.asking())
	}
	if err != nil {
		return nil, err
	}
	return t.open(address)
}

func (t *tab) open(address string) (*result, error) {
	mark := len(t.events)
	raw, err := t.do("Page.navigate", object{"url": address}, way{acts: true, wait: 30 * time.Second})
	if isDialog(err) {
		return &result{view: view{Dialog: t.asking()}}, nil
	}
	if err != nil {
		return nil, err
	}
	went := fields(raw)
	if why := text(went["errorText"]); why != "" {
		return nil, fail("%s did not open: %s", address, why)
	}
	return shownView(t.loaded(t.waitLoaded(mark, text(went["loaderId"]) != "")))
}

func (c *link) tabs() (*result, error) {
	all, err := c.pages()
	chosen, found := readState(c.home).Current, []newTab{}
	for i, p := range all {
		is := p.ID == chosen || chosen == "" && i == 0
		found = append(found, newTab{N: p.n, Title: p.Title, URL: p.URL, Current: &is})
	}
	return &result{Tabs: found}, err
}

func (c *link) turnTo(name, said string) (*result, error) {
	all, err := c.pages()
	if err != nil {
		return nil, err
	}
	var chosen target
	if said != "" {
		n, _ := number(said)
		at := slices.IndexFunc(all, func(p target) bool { return p.n == n })
		if at < 0 {
			return nil, notFound("There is no tab %s: omarchy agent browser tabs lists them", said)
		}
		chosen = all[at]
	}
	if name == "tab" {
		t, err := c.attach(chosen)
		if err == nil {
			err = t.choose()
		}
		if err == nil {
			_, err = t.do("Page.bringToFront", nil, way{})
		}
		if err != nil {
			return nil, err
		}
		return shownView(t.loaded(""))
	}
	if said == "" {
		t, err := c.current(false)
		if err != nil {
			return nil, err
		}
		chosen = t.target
	}
	if _, err := c.call("Target.closeTarget", object{"targetId": chosen.ID}, way{}); err != nil {
		return nil, err
	}
	// The browser answers before the tab is gone, and tabs right after must not list it.
	for deadline := time.Now().Add(5 * time.Second); ; c.pump(50*time.Millisecond, nil) {
		all, err := c.targets()
		if err != nil {
			return nil, err
		}
		if !slices.ContainsFunc(all, func(p target) bool { return p.ID == chosen.ID }) {
			return &result{Closed: Page{chosen.Title, chosen.URL}}, nil
		}
		if time.Now().After(deadline) {
			return nil, fail("Tab %s was asked to close but is still open: the page may be busy", quoted(chosen.Title))
		}
	}
}

// answer closes the page's dialog one way or the other.
func (t *tab) answer(how string, a *given, asking *confirmation) (*result, error) {
	open := t.asking()
	if open == nil {
		return nil, notFound("No dialog is open on the page")
	}
	params := object{"accept": how == "accept"}
	if how == "accept" {
		message := open.Message
		if message == "" {
			message = "Accept browser dialog"
		}
		// The dialog's own button is a bare OK: the message is the question it answers.
		paused, err := asking.check(request{label: "OK", action: message, question: func() string { return message }})
		if err == nil && paused && !same(t.asking(), open) {
			err = fail("The browser dialog changed during confirmation")
		}
		if err != nil {
			return nil, err
		}
	}
	if a.has("text") {
		if how == "accept" && open.Type == "prompt" && secretLabel.Found(open.Message) {
			return nil, fail("The page's prompt asks for a password or other secret, which is never typed in: %s. Dismiss it, or ask the person to answer it", quoted(open.Message))
		}
		params["promptText"] = a.text("text")
	}
	mark := len(t.events)
	if _, err := t.do("Page.handleJavaScriptDialog", params, way{}); err != nil {
		return nil, err
	}
	r := &result{Answered: how, Message: open.Message}
	t.pump(200*time.Millisecond, nil)
	// Accepting a page's question about leaving lets the navigation it held go on: wait it out.
	if slices.ContainsFunc(t.events[mark:], func(e event) bool { return e.session == t.session && slices.Contains(leaving, e.method) }) {
		var err error
		r.Then, err = t.loaded(t.waitLoaded(mark, true))
		return r, err
	}
	if next := t.asking(); next != nil {
		r.Then = &view{Dialog: next}
	}
	return r, nil
}

func (t *tab) command(name, first string, a *given, asking *confirmation) (*result, error) {
	switch name {
	case "controls":
		return shownView(t.list(object{"all": a.has("all"), "find": a.text("find"), "role": a.text("role"), "limit": a.number("limit", 150)}))
	case "read":
		return shownView(ask[*view](t, on("text", a.number("limit", 20000))))
	case "download":
		return t.download(first, a.text("folder"), time.Duration(a.number("timeout", 20))*time.Second, asking)
	case "confirm-email":
		return t.confirmed(time.Duration(a.number("timeout", 120)) * time.Second)
	case "press", "type", "key", "drag":
		return t.act(name, first, a, asking)
	case "scroll":
		return t.scroll(first)
	case "screenshot":
		return t.screenshot(a)
	}
	return t.travel(name)
}

func (t *tab) confirmed(wait time.Duration) (*result, error) {
	found, host, err := t.confirmEmail(wait)
	if err != nil {
		return nil, err
	}
	if found.Code != "" {
		return &result{Confirmed: "code", From: found.From}, nil
	}
	r, err := t.open(found.Link)
	if err != nil {
		return nil, fail("%s", strings.ReplaceAll(err.Error(), found.Link, "the link in the mail"))
	}
	if err := noDialog(r.view.Dialog); err != nil { // it was not left yet
		return nil, err
	}
	if there := parsed(r.URL).Hostname(); there != "" && site(there) != site(host) {
		return nil, fail("The link in the mail led on to %s, so the address may not be confirmed: look at the page", there)
	}
	r.URL, r.Confirmed = hushed(r.URL), "link"
	return r, mailUsed(host) // only now, so that one that did not open can be tried again
}

func (t *tab) act(name, said string, a *given, asking *confirmation) (r *result, err error) {
	all, err := t.pages()
	if err != nil {
		return nil, err
	}
	before := map[string]bool{}
	for _, p := range all {
		before[p.ID] = true
	}
	n := 0
	if name == "press" {
		if n, err = t.find(said, a.text("role")); err != nil {
			return nil, err
		}
	}
	var w *watch
	if !a.has("json") && !a.has("no-changes") {
		if w, err = t.watch(); err != nil {
			return nil, err
		}
	}
	switch {
	case name == "press" && a.has("new-password"):
		r, err = t.fillNewPassword(n)
	case name == "press" && !a.has("text"):
		var ready func() error
		if w != nil && asking.requested { // what the page did while the person decided is not what the press did
			ready = func() error { w.restart(); return nil }
		}
		var what control
		if a.text("about") != "" {
			what, err = t.buy(n, asking, ready, a.text("about"))
		} else {
			what, err = t.click(n, asking, ready)
		}
		r = &result{Pressed: &what}
	case name == "press":
		r, err = t.fillIn(n, a.text("text"), a.has("enter"), asking)
	case name == "drag":
		at := slices.IndexFunc(sides, a.has)
		var lies *Lies
		lies, err = t.drag(said, a.text(sides[at]), sides[at], asking)
		if r = (&result{Lies: lies}); err == nil && w == nil { // it may still slide into place, where it cannot be taken up again
			t.settle(150, 800, 3*time.Second)
		}
	case name == "type":
		secret := false
		if secret, err = t.secretFocused(); err == nil && secret { // looked at after the report's snapshot, which a page can answer by moving focus
			err = fail(secretFocus)
		}
		if err == nil {
			err = ignoreDialog(t.input("Input.insertText", object{"text": said}))
		}
		r = &result{Typed: len([]rune(said))}
	default:
		asking.guarded = true
		err = t.sendKeys(a.words, asking)
		r = &result{Keys: a.words}
	}
	if err != nil {
		if w != nil {
			w.close()
		}
		return nil, err
	}
	if w != nil {
		if r.Changes, err = w.report(); err != nil {
			return nil, err
		}
	}
	return r, t.also(r, before, name == "press" && a.has("text") && !a.has("enter"))
}

// fillIn fills a field, and remembers it where that gave a site the person's address.
func (t *tab) fillIn(n int, said string, enter bool, asking *confirmation) (*result, error) {
	at, host := time.Now(), ""
	if mailAccount().chosen() {
		if signs, err := ask[bool](t, on("signsIn", n)); err != nil {
			return nil, err
		} else if !signs {
			here, err := t.where()
			if err != nil {
				return nil, err
			}
			host = here.Hostname()
		}
	}
	r, err := t.fill(n, said, enter, asking)
	if err == nil && host != "" {
		err = mailFilled(host, said, at)
	}
	return r, err
}

func (t *tab) download(said, folder string, wait time.Duration, asking *confirmation) (*result, error) {
	n, err := t.find(said, "")
	if err != nil {
		return nil, err
	}
	defer t.call("omarchy.releaseDownloadDirectory", nil, way{wait: 2 * time.Second})
	mark := 0
	what, err := t.click(n, asking, func() error {
		tree, err := t.frames(way{})
		if err != nil {
			return err
		}
		params := object{"folder": nil, "frame": tree.Frame.ID}
		if folder != "" {
			params["folder"] = folder
		}
		_, err = t.call("omarchy.downloadDirectory", params, way{})
		mark = len(t.events)
		return err
	})
	if err != nil {
		return nil, err
	}
	guid := ""
	for deadline := time.Now().Add(wait); ; {
		if mark == len(t.events) {
			m, err := t.next(deadline)
			if err != nil {
				return nil, err
			}
			if m == nil {
				break
			}
			continue
		}
		e := t.events[mark]
		mark++
		if e.dialogOf(t.session) {
			return nil, fail("The page opened a dialog before the download finished").with(object{"dialog": t.asking()})
		}
		if !e.OmarchySelected {
			continue
		}
		if e.method == "Browser.downloadWillBegin" {
			guid = e.GUID
		}
		if e.method != "Browser.downloadProgress" || e.GUID != guid {
			continue
		}
		switch {
		case e.State == "canceled":
			return nil, fail("The browser canceled the download from %s", quoted(what.Name))
		case e.State != "completed":
		case e.OmarchyDownloadError != "":
			return nil, fail("The browser completed the download but could not name it: %s", e.OmarchyDownloadError)
		case e.FilePath == "":
			return nil, fail("The browser completed the download without reporting its saved path")
		default:
			return &result{Downloaded: &savedFile{e.FilePath, int64(e.ReceivedBytes)}}, nil
		}
	}
	if guid != "" {
		return nil, fail("The download started and was still running after %gs", wait.Seconds())
	}
	return nil, fail("No download started from %s within %gs", quoted(what.Name), wait.Seconds())
}

type metrics struct {
	CSSLayoutViewport struct{ ClientWidth, ClientHeight float64 }
	CSSContentSize    struct{ Width, Height float64 }
}

func (t *tab) metrics() (m metrics, err error) {
	raw, err := t.do("Page.getLayoutMetrics", nil, way{})
	json.Unmarshal(raw, &m)
	return m, err
}

func (t *tab) scroll(said string) (*result, error) {
	notches, _ := number(strings.TrimPrefix(said, "-"))
	if strings.HasPrefix(said, "-") {
		notches = -notches
	}
	m, err := t.metrics()
	if err != nil {
		return nil, err
	}
	_, err = t.do("Input.dispatchMouseEvent", object{"type": "mouseWheel", "x": m.CSSLayoutViewport.ClientWidth / 2,
		"y": m.CSSLayoutViewport.ClientHeight / 2, "deltaX": 0, "deltaY": notches * 120}, way{})
	if err != nil {
		return nil, err
	}
	t.settle(100, 1000, 5*time.Second)
	return shownView(t.loaded(""))
}

func (t *tab) travel(name string) (*result, error) {
	mark, err := len(t.events), error(nil)
	if name == "reload" {
		err = t.input("Page.reload", nil)
	} else {
		raw, asked := t.do("Page.getNavigationHistory", nil, way{})
		if asked != nil {
			return nil, asked
		}
		var history struct {
			CurrentIndex int
			Entries      []struct{ ID int }
		}
		json.Unmarshal(raw, &history)
		at := history.CurrentIndex + 1
		if name == "back" {
			at -= 2
		}
		if at < 0 || at >= len(history.Entries) {
			return nil, fail("There is no page to go %s to", name)
		}
		err = t.input("Page.navigateToHistoryEntry", object{"entryId": history.Entries[at].ID})
	}
	if isDialog(err) {
		return &result{view: view{Dialog: t.asking()}}, nil
	}
	if err != nil {
		return nil, err
	}
	return shownView(t.loaded(t.waitLoaded(mark, true)))
}

func (t *tab) screenshot(a *given) (*result, error) {
	if err := t.mask(); err != nil {
		return nil, err
	}
	kind := "png"
	params := object{"format": "png"}
	if a.has("jpeg") {
		kind, params = "jpg", object{"format": "jpeg", "quality": 80}
	}
	if a.has("full") {
		m, err := t.metrics()
		if err != nil {
			return nil, err
		}
		size := m.CSSContentSize
		params["captureBeyondViewport"] = true
		params["clip"] = object{"x": 0, "y": 0, "width": size.Width, "height": min(size.Height, 16384), "scale": 1}
	}
	raw, err := t.do("Page.captureScreenshot", params, way{wait: 30 * time.Second})
	if err != nil {
		return nil, err
	}
	shot, err := base64.StdEncoding.DecodeString(text(fields(raw)["data"]))
	if err != nil {
		return nil, err
	}
	out := a.text("out")
	if out == "" {
		out = filepath.Join(t.home, "shot."+kind)
	}
	if err := os.WriteFile(out, shot, 0o644); err != nil {
		return nil, err
	}
	size, _, err := image.DecodeConfig(bytes.NewReader(shot))
	if err != nil {
		return nil, fmt.Errorf("cannot read the size of %s: %w", out, err)
	}
	page, err := t.page()
	return &result{Path: out, Width: size.Width, Height: size.Height, view: view{Page: &page}}, err
}
