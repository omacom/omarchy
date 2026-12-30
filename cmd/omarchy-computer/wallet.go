package main

import (
	"crypto/rand"
	"encoding/json"
	"fmt"
	"net/url"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/rx"
)

// Currencies without the hundredths that others have.
var noHundredths = func() map[string]int {
	digits := map[string]int{}
	for code := range strings.FieldsSeq("BIF CLP DJF GNF ISK JPY KMF KRW PYG RWF UGX VND VUV XAF XOF XPF") {
		digits[code] = 0
	}
	for code := range strings.FieldsSeq("BHD IQD JOD KWD LYD OMR TND") {
		digits[code] = 3
	}
	return digits
}()

var signs = map[string]string{"$": "USD", "US$": "USD", "CA$": "CAD", "C$": "CAD", "A$": "AUD", "AU$": "AUD", "\u20ac": "EUR", "\u00a3": "GBP", "\u20b9": "INR"}

const dollars = "USD|CAD|AUD|NZD|SGD|HKD|MXN|TWD"

// sum is an amount of money with its currency before or after it.
var sum = rx.New(`(?:((?:\b(?:` + dollars + `)\s?)?[A-Z]{0,3}[$\u20ac\u00a3\u20b9])|\b([A-Z]{3})\b)?\s?(?<![\d.,])(\d+(?:[.,\u00a0\u202f\u2019' ]\d{3})*(?:[.,]\d{2})?(?![\d.,]*\d))\s?(\u20ac|\u00a3|\b[A-Z]{3}\b)?`)

// provider is one of the wallets that give a card for one order, which the person approves there.
type provider struct {
	name, program, pack string
	hosts, login        []string
}

var wallets = map[string]provider{
	"link": {"Link", "link-cli", "link-cli-bin", []string{"link.com", "stripe.com"},
		[]string{"auth", "login", "--client-name", "Omarchy agent browser", "--no-financial-insights", "--interval", "3"}},
	"shop": {"Shop", "shop", "shop-cli", []string{"shop.app", "shop.com"}, []string{"account", "login", "--device-name", "Omarchy agent browser"}},
}

func state(name string) string { return under("XDG_STATE_HOME", ".local/state", "omarchy", name) }

// chosenWallet is the kind that the person pays with, or "" for the card in their keyring.
var chosenWallet = func() string {
	kept, _ := os.ReadFile(state("agent-pays-with"))
	if kind := strings.TrimSpace(string(kept)); wallets[kind].name != "" {
		return kind
	}
	return ""
}

// onTerminal runs a program that talks with the person itself.
func onTerminal(args ...string) error {
	program := exec.Command(args[0], args[1:]...)
	program.Stdin, program.Stdout, program.Stderr = os.Stdin, os.Stdout, os.Stderr
	return program.Run()
}

// payWith is with the saved card, or connects a wallet, which the person approves in it.
func payWith(kind string) (*result, error) {
	if kind == "saved" {
		if err := os.Remove(state("agent-pays-with")); err != nil && !os.IsNotExist(err) {
			return nil, err
		}
		return &result{Use: kind}, nil
	}
	w := wallets[kind]
	if !installed(w.program) && (onTerminal("omarchy-pkg-add", w.pack) != nil || !installed(w.program)) {
		return nil, fail("%s needs the %s package, which could not be installed", w.name, w.pack)
	}
	// Its own words, on this terminal: a link and a code for the person to approve.
	if onTerminal(append([]string{w.program}, w.login...)...) != nil {
		return nil, fail("%s was not connected", w.name)
	}
	return &result{Use: kind}, keep("agent-pays-with", []byte(kind+"\n"))
}

// keep writes what is remembered between commands, where only the person can read it.
func keep(name string, what []byte) error {
	if err := os.MkdirAll(filepath.Dir(state(name)), 0o755); err != nil {
		return err
	}
	if err := os.WriteFile(state(name), what, 0o600); err != nil {
		return err
	}
	return os.Chmod(state(name), 0o600)
}

var (
	spacesInSum = rx.New(`[\s\u2019']`)
	wholeSum    = regexp.MustCompile(`^(.*?)(?:[.,](\d{2}))?$`)
	wholeUnits  = regexp.MustCompile(`^(?:\d+|\d{1,3}(?:[.,]\d{3})+)$`)
	notDigits   = regexp.MustCompile(`\D`)
)

// amount is an order's total as minor units and a currency, from the one line that states it.
func amount(line string) (int, string, error) {
	var found [][]string
	for _, m := range sum.All(line) {
		if m.Groups[1]+m.Groups[2]+m.Groups[4] != "" {
			found = append(found, m.Groups)
		}
	}
	if len(found) == 1 {
		sign, before, digits, after := found[0][1], found[0][2], found[0][3], found[0][4]
		code := before
		if sign != "" {
			if code = signs[sign]; len(sign) >= 3 && slices.Contains(strings.Split(dollars, "|"), sign[:3]) {
				code = sign[:3]
			}
			if len(after) == 3 && after[0] < 0x80 { // $48.38 CAD
				code = after
			}
		} else if after != "" {
			if code = signs[after]; code == "" {
				code = after
			}
		}
		parts := wholeSum.FindStringSubmatch(spacesInSum.Replace(digits, ""))
		if _, odd := noHundredths[code]; code != "" && wholeUnits.MatchString(parts[1]) && !odd && code != "HUF" {
			whole, err := strconv.Atoi(notDigits.ReplaceAllString(parts[1], ""))
			cents, _ := strconv.Atoi(parts[2])
			if err == nil && whole < 1e12 {
				return whole*100 + cents, code, nil
			}
		}
	}
	return 0, "", fail("The page does not state one clear total, so no one-time card could be asked for: ask the person to pay there")
}

// wallet is a request in one for a card.
type wallet struct {
	provider
	kind, id, url string
}

func newWallet(kind string) *wallet { return &wallet{provider: wallets[kind], kind: kind} }

var plainID = rx.New(`^[\w-]+$`)

func (w *wallet) run(wait time.Duration, given string, args ...string) (object, error) {
	said, failed := output(wait, given, append(append([]string{w.program}, args...), "--format", "json")...)
	var answer any
	if json.Unmarshal([]byte(said), &answer) != nil {
		return nil, fail("%s did not answer, so nothing was bought", w.name)
	}
	told, _ := answer.(object)
	if all, ok := answer.([]any); ok { // one result, or for a request, the one of that id
		for _, one := range all {
			if t, ok := one.(object); ok && told == nil && (w.id == "" || t["id"] == w.id) {
				told = t
			}
		}
	}
	if told == nil {
		return nil, fail("%s gave no answer that could be read, so nothing was bought", w.name)
	}
	why := told["error"]
	if (why == nil || why == "" || why == false) && failed != nil {
		if why = told["message"]; why == nil {
			why = ""
		}
	}
	if failed != nil || why != nil && why != "" && why != false {
		if deeper, ok := why.(object); ok {
			why = deeper["message"]
		}
		reason := text(why)
		if reason == "" {
			reason = "no reason given"
		}
		return nil, fail("%s refused: %s", w.name, cut(reason, 300))
	}
	for _, key := range []string{"result", "data", "spend_request", "structuredContent"} {
		if deeper, ok := told[key].(object); ok {
			told = deeper
		}
	}
	return told, nil
}

func unique() string {
	b := make([]byte, 16)
	rand.Read(b)
	b[6], b[8] = b[6]&0x0f|0x40, b[8]&0x3f|0x80
	return fmt.Sprintf("%x-%x-%x-%x-%x", b[:4], b[4:6], b[6:8], b[8:10], b[10:])
}

// ask is for a card for this order. It holds the total and no more, and exists only once the person approved it.
func (w *wallet) ask(o *order) error {
	cents, currency, err := amount(o.Total)
	if err != nil {
		return err
	}
	address := "https://" + o.Site
	why := cut(fmt.Sprintf("%s, from %s, %s in %s. I asked my agent to buy this for me in its own browser, and to pay with a card for this one order.",
		o.about, o.Shop, o.Total, currency), 500)
	var told object
	link := "continue_url"
	if w.kind == "link" {
		link = "approval_url"
		told, err = w.run(40*time.Second, "", "spend-request", "create", "--merchant-name", o.Shop, "--merchant-url", address, "--context", why,
			"--amount", strconv.Itoa(cents), "--currency", strings.ToLower(currency), "--total", fmt.Sprintf("type:total,display_text:Total,amount:%d", cents), "--request-approval")
	} else {
		told, err = w.run(40*time.Second, plain(object{
			"spend_request": object{"business": object{"name": o.Shop, "url": address}, "currency": currency, "approval_limit": cents,
				"totals": []object{{"type": "total", "amount": cents}}, "context": object{"intent": why}},
			"meta": object{"idempotency-key": unique()}}), "spend-request", "create", "--arguments", "-")
	}
	if err != nil {
		return err
	}
	if w.id = text(told["id"]); !plainID.Found(w.id) {
		return fail("%s opened no request, so nothing was bought", w.name)
	}
	// Without a link the request still waits in the person's app.
	if to, err := url.Parse(text(told[link])); err == nil && to.Scheme == "https" && slices.ContainsFunc(w.hosts, func(h string) bool {
		return to.Hostname() == h || strings.HasSuffix(to.Hostname(), "."+h)
	}) {
		w.url = to.String()
	}
	return nil
}

func (w *wallet) lookedAt() string {
	if w.kind == "link" {
		return "retrieve"
	}
	return "get"
}

// approved is whether the person approved it, or nil while they have not answered.
func (w *wallet) approved() (*bool, error) {
	told, err := w.run(40*time.Second, "", "spend-request", w.lookedAt(), w.id)
	if err != nil {
		return nil, err
	}
	if told["id"] != w.id {
		return nil, fail("%s answered for another request, so nothing was bought", w.name)
	}
	status := text(told["status"])
	if slices.Contains([]string{"created", "pending", "pending_approval", "requires_action", "submitted"}, status) {
		return nil, nil
	}
	yes := status == "approved"
	return &yes, nil
}

func (w *wallet) cancel() { w.run(15*time.Second, "", "spend-request", "cancel", w.id) } // or it runs out by itself

var threeOrFour, two = regexp.MustCompile(`^\d{3,4}$`), regexp.MustCompile(`^\d\d$`)

// card is the card itself, through a private file that is gone at once. Asked for once: a wallet may issue it only once.
func (w *wallet) card() (*card, error) {
	folder, err := os.MkdirTemp(os.Getenv("XDG_RUNTIME_DIR"), "omarchy-card-")
	if err != nil {
		return nil, err
	}
	defer os.RemoveAll(folder)
	path := filepath.Join(folder, "card.json")
	if _, err := w.run(90*time.Second, "", "spend-request", w.lookedAt(), w.id, "--include", "card", "--output-file", path); err != nil {
		return nil, err
	}
	kept, _ := os.ReadFile(path)
	in := json.NewDecoder(strings.NewReader(string(kept)))
	in.UseNumber()
	var told object
	if in.Decode(&told) != nil {
		return nil, fail("%s approved the order but gave no card, so nothing was bought", w.name)
	}
	parts := map[string]string{}
	var gather func(object)
	gather = func(part object) {
		for key, value := range part {
			if deeper, ok := value.(object); ok {
				if key != "billing_address" && key != "display" {
					gather(deeper)
				}
			} else if value != nil {
				parts[strings.ToLower(key)] = fmt.Sprint(value)
			}
		}
	}
	gather(told)
	pick := func(names ...string) string {
		for _, name := range names {
			if parts[name] != "" {
				return parts[name]
			}
		}
		return ""
	}
	c := &card{Number: notDigits.ReplaceAllString(pick("number", "pan", "card_number"), ""), Code: pick("cvc", "cvv", "security_code", "verification_value"),
		Month: pick("exp_month", "expiry_month", "expiration_month", "month"), Year: pick("exp_year", "expiry_year", "expiration_year", "year"),
		Name: pick("name", "cardholder_name", "holder_name")}
	if len(c.Month) == 1 {
		c.Month = "0" + c.Month
	}
	c.Year = c.Year[max(0, len(c.Year)-2):]
	if len(c.Number) < 12 || !threeOrFour.MatchString(c.Code) || !two.MatchString(c.Month) || !two.MatchString(c.Year) {
		return nil, fail("%s gave a card that could not be read, so nothing was bought", w.name)
	}
	return c, nil
}
