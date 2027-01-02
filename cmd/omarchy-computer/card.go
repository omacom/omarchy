package main

import (
	_ "embed"
	"encoding/json"
	"fmt"
	"net/url"
	"os"
	"os/exec"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"
	"unsafe"

	"omarchy-computer/rx"
)

// card is the person's payment card: kept in their keyring, and typed into a checkout only once they approved the purchase.
type card struct {
	Number string `json:"number"`
	Month  string `json:"month"`
	Year   string `json:"year"`
	Code   string `json:"code"`
	Name   string `json:"name"`
}

var cardNames = []string{"application", "omarchy-agent-browser", "kind", "payment-card"}

// savedCard is the one in the keyring, or nil.
var savedCard = func() (*card, error) {
	kept, err := remembered(cardNames)
	if err == nil && kept == "" {
		return nil, nil
	}
	c := &card{}
	if err != nil || json.Unmarshal([]byte(kept), c) != nil || !validNumber(c.Number) {
		return nil, fail("The person's keyring could not be read, so their card could not be used")
	}
	return c, nil
}

func validNumber(number string) bool {
	total := 0
	for i := range number {
		d := int(number[len(number)-1-i] - '0')
		if i%2 == 1 {
			d = d*2/10 + d*2%10
		}
		total += d
	}
	return len(number) >= 12 && len(number) <= 19 && total%10 == 0
}

func isTerminal(f *os.File) bool {
	var is syscall.Termios
	_, _, err := syscall.Syscall(syscall.SYS_IOCTL, f.Fd(), syscall.TCGETS, uintptr(unsafe.Pointer(&is)))
	return err == 0
}

// typed is what the person types on this terminal, which bash puts back as it was however it ends. With -p it does not take
// up a trace that the shell around it exported, which would print what was typed.
func typed(prompt string, hidden bool) (string, error) {
	flags := "-rp"
	if hidden {
		flags = "-rsp"
	}
	read := exec.Command("bash", "-p", "-c", `IFS= read `+flags+` "$1" said; ended=$?; [[ -z $2 ]] || echo >&2; (( ended == 0 )) && printf %s "$said"`, "bash", prompt, map[bool]string{true: "hidden"}[hidden])
	read.Stdin, read.Stderr = os.Stdin, os.Stderr
	said, err := read.Output()
	if err != nil { // Ctrl+D
		return "", fail("Nothing was typed, so nothing was saved")
	}
	return string(said), nil
}

var expiry = rx.New(`^\s*(\d{1,2})\s*/\s*(?:20)?(\d\d)\s*$`)

// askForCard has the person type their card in a terminal, where only they see it.
func askForCard() (*result, error) {
	if !isTerminal(os.Stdin) || !isTerminal(os.Stdout) {
		return nil, fail("The person types their card themselves: ask them to run omarchy agent browser wallet in a terminal")
	}
	number, err := typed("Card number (not shown): ", true)
	if err != nil {
		return nil, err
	}
	number = strings.NewReplacer(" ", "", "-", "", "\t", "").Replace(number)
	if notDigits.MatchString(number) || !validNumber(number) {
		return nil, fail("That is not a card number, so nothing was saved")
	}
	said, err := typed("Expires (MM/YY): ", false)
	if err != nil {
		return nil, err
	}
	month, year := 0, 0
	if parts := expiry.Find(said); parts != nil {
		month, _ = strconv.Atoi(parts[1])
		year, _ = strconv.Atoi(parts[2])
	}
	today := time.Now()
	if month < 1 || month > 12 || (2000+year)*12+month < today.Year()*12+int(today.Month()) {
		return nil, fail("That is not a date to come, so nothing was saved")
	}
	code, err := typed("Security code (not shown): ", true)
	if err != nil {
		return nil, err
	}
	if code = strings.TrimSpace(code); !threeOrFour.MatchString(code) {
		return nil, fail("A security code has three or four digits, so nothing was saved")
	}
	name, err := typed("Name on the card: ", false)
	if err != nil {
		return nil, err
	}
	c := card{number, fmt.Sprintf("%02d", month), fmt.Sprintf("%02d", year), code, words(name)}
	keyring(plain(c), append([]string{"store", "--label=Payment card for your agent"}, cardNames...)...)
	if kept, err := savedCard(); err != nil || kept == nil || *kept != c {
		return nil, fail("The card could not be saved in your keyring")
	}
	return &result{Card: number[len(number)-4:]}, nil
}

func forgetCard() (*result, error) {
	keyring("", append([]string{"clear"}, cardNames...)...)
	if kept, err := savedCard(); kept != nil || err != nil {
		return nil, first(err, fail("The card is still in the keyring"))
	}
	return &result{}, nil
}

// The card fields a document shows, kept for filling where they are empty and for hiding what they hold.
//
//go:embed card.js
var fieldsScript string

const (
	// Its characters are drawn as dots, so a screenshot shows none of them.
	maskScript = `(window.__omarchyCard || []).forEach(el => { el.__omarchySecret = true; el.style.setProperty("-webkit-text-security", "disc", "important") })`
	// Only what was filled in is put back, as it was.
	clearScript = `(window.__omarchyCard || []).forEach(el => { if (el.__omarchyWas === undefined) return
  if (el.tagName === "SELECT") el.selectedIndex = el.__omarchyWas; else el.value = el.__omarchyWas
  delete el.__omarchyWas; el.dispatchEvent(new Event("input", { bubbles: true })); el.dispatchEvent(new Event("change", { bubbles: true })) })`
	// Typed in the same breath as the field is seen to have focus, so the page cannot move focus in between.
	typeScript = `(() => { const el = window.__omarchyCard?.[%d]; if (!el?.isConnected) return false
  el.__omarchyWas ??= el.value
  el.__omarchySecret = true; el.style.setProperty("-webkit-text-security", "disc", "important")
  el.focus(); el.select?.(); let a = document.activeElement; while (a?.shadowRoot?.activeElement) a = a.shadowRoot.activeElement
  return a === el && document.execCommand("insertText", false, %s) })()`
	chooseScript = `(() => { const el = window.__omarchyCard?.[%d], wanted = %s
  const at = [...(el?.options || [])].findIndex(o => !o.disabled && wanted.some(w => o.value.trim() === w || o.text.trim() === w || o.text.trim().startsWith(w + " ")))
  if (at < 0) return false
  el.__omarchyWas ??= el.selectedIndex; el.selectedIndex = at; el.dispatchEvent(new Event("input", { bubbles: true })); el.dispatchEvent(new Event("change", { bubbles: true })); return true })()`
	holdsScript = `(() => { const v = window.__omarchyCard?.[%d]?.value ?? ""; return %s.includes(v.replace(/\D/g, "")) })()`
)

type cardField struct {
	I                   int
	Kind                string
	Form                int
	Select, Empty, Long bool
}

// place is one document of the tab, its own or a frame's, where card fields may stand: many a shop has its payment
// company's.
type place struct {
	tab                 *tab
	session, frame, url string
	context             int
	fields              []cardField
}

func (p *place) js(expression string, into any) error {
	raw, err := p.tab.call("Runtime.evaluate", object{"expression": expression, "contextId": p.context, "returnByValue": true}, way{session: p.session, wait: 10 * time.Second})
	if err != nil {
		return err
	}
	var reply evaluated
	if json.Unmarshal(raw, &reply); reply.ExceptionDetails != nil {
		return fail("The page's card fields could not be read")
	}
	if into == nil || reply.Result.Value == nil {
		return nil
	}
	return json.Unmarshal(reply.Result.Value, into)
}

func (p *place) address() *url.URL { return parsed(p.url) }

func parsed(address string) *url.URL {
	if at, err := url.Parse(address); err == nil {
		return at
	}
	return &url.URL{}
}

// same is whether another is that place still, asking for the same.
func (p *place) same(o *place) bool {
	kinds := func(p *place) (all []string) {
		for _, f := range p.fields {
			all = append(all, f.Kind)
		}
		return all
	}
	return p.frame == o.frame && p.url == o.url && slices.Equal(kinds(p), kinds(o))
}

func (f frameTree) each(do func(id, url string)) {
	do(f.Frame.ID, f.Frame.URL)
	for _, child := range f.ChildFrames {
		child.each(do)
	}
}

// places is where the tab shows card fields still to be filled, or with filled, any.
func (t *tab) places(filled bool) (found []*place, err error) {
	others, err := t.targets(object{"type": "iframe"})
	if err != nil {
		return nil, err
	}
	seen := map[string]bool{}
	for sessions := []string{t.session}; len(sessions) > 0; {
		session := sessions[len(sessions)-1]
		sessions = sessions[:len(sessions)-1]
		// A frame of another site is a target of its own, whose id is its frame's: this tab's are those with an owner in it.
		for _, other := range others {
			if seen[other.ID] {
				continue
			}
			if _, err := t.call("DOM.getFrameOwner", object{"frameId": other.ID}, way{session: session, wait: 5 * time.Second}); err != nil {
				continue
			}
			seen[other.ID] = true
			if raw, err := t.call("omarchy.session", object{"targetId": other.ID}, way{}); err == nil { // or it went away meanwhile
				sessions = append(sessions, text(fields(raw)["sessionId"]))
			}
		}
		tree, err := t.frames(way{session: session, wait: 5 * time.Second})
		if err != nil {
			if session == t.session {
				return nil, err
			}
			continue
		}
		tree.each(func(id, address string) {
			if seen[id] && session == t.session {
				return
			}
			p := &place{tab: t, session: session, frame: id, url: address}
			raw, err := t.call("Page.createIsolatedWorld", object{"frameId": id, "worldName": "omarchy"}, way{session: session, wait: 10 * time.Second})
			if err != nil {
				return // a frame that went away, or takes no script
			}
			var made struct{ ExecutionContextID int }
			json.Unmarshal(raw, &made)
			p.context = made.ExecutionContextID
			if p.js(fieldsScript, &p.fields) != nil {
				return
			}
			p.fields = slices.DeleteFunc(p.fields, func(f cardField) bool { return !filled && !f.Empty })
			if len(p.fields) > 0 {
				found = append(found, p)
			}
		})
	}
	return found, nil
}

func (p *place) asks(kinds ...string) bool {
	return slices.ContainsFunc(p.fields, func(f cardField) bool { return slices.Contains(kinds, f.Kind) })
}

// mask draws as dots what the page's card fields hold, also in one the page put in place of the field that was filled.
func (t *tab) mask() error {
	found, err := t.places(true)
	if slices.ContainsFunc(found, func(p *place) bool { return p.asks("number", "code") }) { // a year alone is any form's
		for _, p := range found {
			if err := p.js(maskScript, nil); err != nil {
				return err
			}
		}
	}
	return err
}

// payment is a purchase's card fields, found before the person is asked and filled after.
type payment struct {
	tab     *tab
	card    *card
	wallet  *wallet
	places  []*place
	stopped stopSignals
}

func (t *tab) payment() (*payment, error) {
	pay := &payment{tab: t}
	var err error
	if pay.places, err = t.places(false); err != nil {
		return nil, err
	}
	number := slices.ContainsFunc(pay.places, func(p *place) bool { return p.asks("number") })
	if !number { // a card on file may want its code
		pay.places = slices.DeleteFunc(pay.places, func(p *place) bool { return !p.asks("code") })
	}
	if len(pay.places) == 0 {
		return pay, nil
	}
	kinds := map[string]bool{}
	for _, p := range pay.places {
		for _, f := range p.fields {
			if kinds[f.Kind] {
				return nil, fail("The page asks for a card's %s in more than one place: ask the person to fill it in", f.Kind)
			}
			kinds[f.Kind] = true
		}
	}
	for _, p := range pay.places {
		if slices.ContainsFunc(p.fields, func(f cardField) bool { return f.Form != p.fields[0].Form }) { // such as one on file and a new one
			return nil, fail("The page has more than one form for a card: ask the person to fill it in")
		}
	}
	top, err := t.frames(way{})
	if err != nil {
		return nil, err
	}
	for _, p := range pay.places {
		if p.address().Host == "" {
			what := "frame"
			if p.frame == top.Frame.ID {
				what = "page"
			}
			return nil, fail("The page takes the card in a %s that does not say whose it is, so it gets none: ask the person to pay there", what)
		}
	}
	// The page around a payment company's frame says what is paid, and to whom.
	here, err := t.where()
	if err != nil {
		return nil, err
	}
	addresses := []*url.URL{here}
	for _, p := range pay.places {
		addresses = append(addresses, p.address())
	}
	for _, at := range addresses {
		if !isSecureWebURL(at) {
			return nil, fail("The page takes a card without https, so it gets none")
		}
	}
	if !number {
		return nil, fail("The page asks for the security code of a card the site has on file: ask the person to fill it in")
	}
	if kind := chosenWallet(); kind != "" {
		// Shopify's own checkouts take Shop Pay itself, which Shop asks agents to use there.
		if kind == "shop" && slices.ContainsFunc(addresses[1:], isShopifyHost) {
			return nil, fail("This shop takes Shop Pay itself: press its Shop Pay button instead, and have the person sign in to Shop there once")
		}
		pay.wallet = newWallet(kind)
		return pay, nil
	}
	if pay.card, err = savedCard(); err == nil && pay.card == nil {
		err = fail("The page asks for a card and the person has saved none. They can connect Link or Shop, save a card with omarchy agent browser wallet in a terminal, or fill it in here themselves")
	}
	return pay, err
}

func isShopifyHost(at *url.URL) bool {
	if at == nil {
		return false
	}
	host := strings.TrimSuffix(strings.ToLower(at.Hostname()), ".")
	return host == "shopifycs.com" || strings.HasSuffix(host, ".shopifycs.com") ||
		host == "shopifyinc.com" || strings.HasSuffix(host, ".shopifyinc.com") ||
		strings.HasSuffix(host, ".shopify.com")
}

func (p *payment) pays() bool { return p.card != nil || p.wallet != nil }

// show adds what the person is told of it to the order.
func (p *payment) show(o *order) {
	if !p.pays() {
		return
	}
	if p.card != nil {
		o.card = p.card.Number[len(p.card.Number)-4:]
	}
	for _, at := range p.places {
		o.hosts = append(o.hosts, at.address().Host)
	}
	slices.Sort(o.hosts)
	o.hosts = slices.Compact(o.hosts)
}

func (p *payment) fill() error {
	if !p.pays() {
		return nil
	}
	now, err := p.tab.places(false)
	if err != nil {
		return err
	}
	for _, was := range p.places {
		if len(now) != len(p.places) || !slices.ContainsFunc(now, was.same) {
			return fail("The page changed its card fields during confirmation, so no card was filled in")
		}
	}
	p.places = now // which one is which may have moved
	if p.wallet != nil {
		if p.card, err = p.wallet.card(); err != nil {
			return err
		}
	}
	for _, at := range p.places {
		for _, f := range at.fields {
			if err := p.stopped.check(); err != nil {
				return err
			}
			if err := p.put(at, f); err != nil {
				return err
			}
		}
	}
	return nil
}

// undo is after an approval that came to nothing: it leaves no card on the page, and none to be charged.
func (p *payment) undo() {
	if p.card != nil {
		for _, at := range p.places {
			at.js(clearScript, nil)
		}
	}
	if p.wallet != nil {
		p.wallet.cancel()
	}
}

func (p *payment) put(at *place, f cardField) error {
	c, full := p.card, "20"+p.card.Year
	var texts []string
	switch f.Kind {
	case "number":
		texts = []string{c.Number}
	case "code":
		texts = []string{c.Code}
	case "name":
		texts = []string{c.Name}
	case "month":
		texts = []string{c.Month, strings.TrimPrefix(c.Month, "0")}
	case "year":
		if texts = []string{c.Year, full}; f.Long || f.Select {
			texts = []string{full, c.Year}
		}
	case "expiry":
		if texts = []string{c.Month + "/" + c.Year}; f.Long {
			texts = []string{c.Month + "/" + full}
		}
	}
	took := false
	refused := fail("The page did not take the card's %s, so nothing was bought: ask the person to pay there", f.Kind)
	if f.Select {
		err := at.js(fmt.Sprintf(chooseScript, f.I, plain(texts)), &took)
		return first(err, unless(took, refused))
	}
	if texts[0] == "" {
		return nil
	}
	if err := at.js(fmt.Sprintf(typeScript, f.I, plain(texts[0])), &took); err != nil || !took {
		return first(err, refused)
	}
	if f.Kind == "name" {
		return nil
	}
	accepted := []string{notDigits.ReplaceAllString(texts[0], "")}
	if f.Kind == "expiry" {
		accepted = append(accepted, c.Month+full, c.Month+c.Year)
	}
	for deadline := time.Now().Add(time.Second); ; p.tab.pump(50*time.Millisecond, nil) {
		holds := false
		if err := at.js(fmt.Sprintf(holdsScript, f.I, plain(accepted)), &holds); err != nil || holds {
			return err
		}
		if time.Now().After(deadline) {
			return refused
		}
	}
}
