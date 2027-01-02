package main

import (
	"cmp"
	"encoding/json"
	"html"
	"math"
	"net"
	"net/http"
	"net/url"
	"os"
	"regexp"
	"slices"
	"strings"
	"sync"
	"time"
	"unicode/utf8"

	"omarchy-computer/rx"
)

// The person's mail is looked at only to finish what the agent's browser signs them up for: the mail a site sends right
// after their address was filled in there, and of it only the code or the link that confirms the address.

// mailbox is the mail the agent may look in.
type mailbox struct {
	Kind    string `json:"kind,omitempty"`
	Address string `json:"address,omitempty"`
	Name    string `json:"name,omitempty"`
	Host    string `json:"host,omitempty"`
	Port    int    `json:"port,omitempty"`
}

func (m mailbox) chosen() bool { return m.Address != "" }

// Where each keeps its mail, for all that speak IMAP. Proton's stands on this machine, where its Bridge decrypts it.
var servers = map[string]struct {
	host   string
	port   int
	secret string
}{
	"gmail":  {"imap.gmail.com", 993, "an app password, made at myaccount.google.com/apppasswords"},
	"proton": {"127.0.0.1", 1143, "the password that Proton Mail Bridge shows for this address"},
}

const mailLasts = 30 * time.Minute // that a site's mail is waited for after the address was filled in there

const mailFile, waitsFile = "agent-email", "agent-email-waits"

// mailAccount is the mail that was chosen, or none.
func mailAccount() (m mailbox) {
	kept, _ := os.ReadFile(state(mailFile))
	json.Unmarshal(kept, &m)
	return m
}

// mailWaits is when the person's address was filled in at each site, in seconds.
func mailWaits() map[string]float64 {
	kept, _ := os.ReadFile(state(waitsFile))
	waits := map[string]float64{}
	json.Unmarshal(kept, &waits)
	return waits
}

func seconds(at time.Time) float64 { return float64(at.UnixNano()) / 1e9 }

var (
	sitesMu sync.Mutex
	sites   = map[string]string{}
)

// site is what a host's site registered, as example.co.uk of mail.example.co.uk. Each has its own where many share a host,
// as on github.io.
func site(host string) string {
	host = strings.TrimRight(strings.ToLower(host), ".")
	if host == "" || net.ParseIP(host) != nil {
		return host
	}
	sitesMu.Lock()
	if got := sites[host]; got != "" {
		sitesMu.Unlock()
		return got
	}
	sitesMu.Unlock()
	got := host
	if said, _ := output(5*time.Second, "", "psl", "--use-builtin-data", "--print-reg-domain", "--batch", host); said != "" && said != "(null)" {
		got = said
	}
	sitesMu.Lock()
	if kept := sites[host]; kept != "" {
		got = kept
	} else {
		sites[host] = got
	}
	sitesMu.Unlock()
	return got
}

// hushed is an address without what may be a secret in it, as anywhere in a link from a mail.
func hushed(address string) string {
	to := parsed(address)
	said := to.Scheme + "://" + to.Host + "/"
	if strings.Trim(to.Path, "/")+to.RawQuery+to.Fragment != "" {
		said += "\u2026"
	}
	return said
}

// mailFilled remembers of a field the agent's browser filled in that the person's own address was given to a site, and when.
func mailFilled(host, text string, at time.Time) error {
	if address := mailAccount().Address; address == "" || fold(strings.TrimSpace(text)) != fold(address) {
		return nil
	}
	waits := mailWaits()
	for h, was := range waits {
		if seconds(time.Now())-was >= mailLasts.Seconds() {
			delete(waits, h)
		}
	}
	waits[site(host)] = seconds(at)
	return keep(waitsFile, []byte(plain(waits)))
}

// mailExpected is whether a site may just now have sent the person a mail to confirm their address.
var mailExpected = func(host string) bool {
	return mailAccount().chosen() && seconds(time.Now())-mailWaits()[site(host)] < mailLasts.Seconds()
}

// mailUsed is once a site's mail has done what it was waited for.
var mailUsed = func(host string) error {
	waits := mailWaits()
	delete(waits, site(host))
	return keep(waitsFile, []byte(plain(waits)))
}

type letter struct {
	at                  time.Time
	from, subject, text string
}

type box interface {
	// recent is the mail since then that may be from a site of that name.
	recent(name string, since time.Time) ([]letter, error)
}

type hey struct{}

func (hey) run(into any, args ...string) error {
	said, err := output(time.Minute, "", append([]string{"hey"}, args...)...)
	if err == nil {
		var told struct{ Data json.RawMessage }
		if err = json.Unmarshal([]byte(said), &told); err == nil && told.Data != nil {
			err = json.Unmarshal(told.Data, into)
		}
	}
	if err != nil {
		return fail("HEY did not answer: sign in with hey auth login")
	}
	return nil
}

// recent looks through the inbox, and at senders who are new: those wait in the Screener, and are read there without being
// let in.
func (h hey) recent(name string, since time.Time) (found []letter, err error) {
	var topics, waiting []struct {
		TopicID   json.Number `json:"topic_id"`
		Subject   string
		UpdatedAt time.Time `json:"updated_at"`
		Name      string
		Email     string `json:"email_address"`
	}
	// Its --from takes only a whole address, which is not known beforehand: who sent what it finds is looked at after.
	if err := h.run(&topics, "search", name, "--date", "last_7_days", "--json"); err != nil {
		return nil, err
	}
	if err := h.run(&waiting, "screener", "list", "--json"); err != nil {
		return nil, err
	}
	subjects := map[int64]string{}
	for _, t := range topics {
		if id, err := t.TopicID.Int64(); err == nil && !t.UpdatedAt.Before(since) {
			subjects[id] = t.Subject
		}
	}
	for _, t := range waiting {
		if id, err := t.TopicID.Int64(); err == nil && strings.Contains(fold(t.Name+" "+t.Email), name) {
			subjects[id] = t.Subject
		}
	}
	var ids []int64
	for id := range subjects {
		ids = append(ids, id)
	}
	slices.Sort(ids)
	slices.Reverse(ids)
	for _, id := range ids[:min(len(ids), 10)] {
		var thread []struct {
			Kind, Body string
			CreatedAt  time.Time `json:"created_at"`
			Creator    struct {
				Email string `json:"email_address"`
			}
		}
		if err := h.run(&thread, "thread", "read", json.Number(plain(id)).String(), "--json"); err != nil {
			return nil, err
		}
		for _, m := range slices.Backward(thread) {
			if m.Kind != "message" {
				continue
			}
			if !m.CreatedAt.Before(since) {
				found = append(found, letter{m.CreatedAt, m.Creator.Email, subjects[id], m.Body})
			}
			break
		}
	}
	return found, nil
}

func mailSecret(m mailbox) []string {
	return []string{"application", "omarchy-agent-email", "user", m.Address, "host", m.Host}
}

// theirMail opens the mail that was chosen.
var theirMail = func() (box, error) {
	m := mailAccount()
	switch {
	case !m.chosen():
		return nil, fail("The agent has no mail to look in: the person sets it with omarchy agent email use hey, gmail, proton or imap")
	case m.Kind == "hey":
		return hey{}, nil
	}
	password, _ := remembered(mailSecret(m))
	if password == "" {
		return nil, fail("The password for the mail is not in the keyring: the person sets it with omarchy agent email use")
	}
	return &imap{host: m.Host, port: m.Port, user: m.Address, password: password}, nil
}

// lines and links of a mail.
type parts struct {
	lines []string
	links []mailLink
}

type mailLink struct{ to, said string }

var (
	marked     = regexp.MustCompile(`(?i)</?(?:html|body|div|p|br|a|b|strong|table|td|span|h\d)\b[^>]*>`)
	markdown   = regexp.MustCompile(`(?m)\*\*|^#+ `)
	links      = regexp.MustCompile(`\[([^\]]+)\]\((https?://[^\s<>)]+)\)|https?://[^\s<>]+`)
	tags       = regexp.MustCompile(`(?s)<!--.*?-->|<[!?][^>]*>|<(/?)([a-zA-Z][^\s/>]*)((?:[^>"']|"[^"]*"|'[^']*')*)>`)
	attributes = regexp.MustCompile(`([^\s=>"'/]+)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+)))?`)
	references = regexp.MustCompile(`&(?:#[0-9A-Za-z]+|[A-Za-z][0-9A-Za-z]*)[;=]?`)
	brokenLine = strings.NewReplacer("\t", "", "\r", "", "\n", "")
	inline     = []string{"a", "b", "strong", "span", "em", "i", "font", "u"}
	unreadable = []string{"style", "script", "title"}
)

// Words before a link that do not say what it is for.
var leadIn = rx.New(`^(?i:(?:(?:please|click|tap|open|visit|go|use|follow|the|this|here|link|button|url|on|to|at)\W*)*)$`)

// linkIn is the address in a link, read as browsers do: the &region= of an address is no &reg, the space around it does not
// count, and nor does a line break within it.
func linkIn(href string) string {
	href = references.ReplaceAllStringFunc(href, func(name string) string {
		is := html.UnescapeString(name)
		if name[1] == '#' || utf8.RuneCountInString(is) == 1 || strings.HasSuffix(name, ";") && !strings.HasSuffix(is, ";") {
			return is
		}
		return name
	})
	return brokenLine.Replace(strings.Trim(href, " \t\r\n\f"))
}

func partsOf(text string) (p parts) {
	if !marked.MatchString(text) {
		text = markdown.ReplaceAllString(text, "")
		p.lines = strings.Split(text, "\n")
		after := 0
		for _, at := range links.FindAllStringSubmatchIndex(text, -1) {
			whole := text[at[0]:at[1]]
			to, said := strings.TrimRight(whole, ".,;:!?)'\""), ""
			if at[2] >= 0 {
				said, to = text[at[2]:at[3]], text[at[4]:at[5]]
			} else {
				// A bare address is said what it is for by its own line, or else by the paragraph before it.
				said = strings.TrimRight(text[after:at[0]], " <(")
				before := ""
				if cut := strings.LastIndex(said, "\n"); cut >= 0 {
					before, said = said[:cut], said[cut+1:]
				}
				if leadIn.Found(strings.TrimLeft(said, " \t\r")) {
					paragraphs := strings.Split(strings.TrimRight(before, " \t\r\n"), "\n\n")
					said = paragraphs[len(paragraphs)-1]
				}
			}
			p.links = append(p.links, mailLink{to, said + " " + to})
			after = at[1]
		}
		return p
	}
	p.lines = []string{""}
	hidden, linked, last := "", false, 0
	write := func(data string) {
		if hidden != "" {
			return
		}
		data = html.UnescapeString(data)
		p.lines[len(p.lines)-1] += data
		if linked {
			p.links[len(p.links)-1].said += data
		}
	}
	for _, at := range tags.FindAllStringSubmatchIndex(text, -1) {
		write(text[last:at[0]])
		if last = at[1]; at[4] < 0 {
			continue
		}
		ends, name := at[3] > at[2], strings.ToLower(text[at[4]:at[5]])
		if hidden != "" { // until its own end, whatever stands in it
			if ends && name == hidden {
				hidden = ""
			}
			continue
		}
		if !ends && slices.Contains(unreadable, name) {
			hidden = name
		} else if name == "a" {
			if linked = !ends; linked {
				to := ""
				for _, said := range attributes.FindAllStringSubmatch(text[at[6]:at[7]], -1) {
					if strings.EqualFold(said[1], "href") {
						to = said[2] + said[3] + said[4]
						break
					}
				}
				p.links = append(p.links, mailLink{to: linkIn(to)})
			}
		} else if !slices.Contains(inline, name) {
			p.lines = append(p.lines, "")
		}
	}
	write(text[last:])
	return p
}

// The word code, where it is not a place's or a voucher's.
var codeWord = func() string {
	unless := ""
	for w := range strings.FieldsSeq("zip post postal area country promo coupon discount gift") {
		unless += `(?<!\b` + w + `[ -])`
	}
	return `(?i:` + unless + `\bcode\b)`
}()

var (
	speaksOfCode = rx.New(codeWord)
	bareCode     = rx.New(`^(?:[A-Z0-9]{3}[- ][A-Z0-9]{3}|\d{4,8}|(?=[A-Z0-9]*\d)[A-Z0-9]{5,8})$`)
	// What it says the code is: right behind that, or on the next line, where a year is one only if it stands there alone.
	toldCode    = rx.New(`(?m)` + codeWord + `(?:\s+(?:is|to\s+\w+(?:\s+\w+){0,5}))? *[:\-]?(?: *|\s*(?=\S+$)|\s*(?!(?:19|20)\d\d\b))((?=[A-Z0-9-]*\d)[A-Z0-9]{3}-[A-Z0-9]{3}|\d{4,8})\b`)
	titledCode  = rx.New(`\b\d{6}\b|\b[A-Z0-9]{3}-[A-Z0-9]{3}\b`)
	placeOrYear = rx.New(`^(?:\d{5}|(?:19|20)\d\d)$`)
	confirms    = rx.New(`(?i)\b(?:confirm|verif(?:y|ication)|activat|validat|complete (?:your )?(?:sign|registration)|finish (?:signing|setting)|bekr\u00e6ft|best\u00e4tig|confirme|bevestig)`)
	getsGoing   = rx.New(`(?i)\b(?:get started|sign[- ]?up|continue)\b`) // said of a link to the site itself, where the mail is about confirming
	// What must not be answered in the person's name, whoever asked for it.
	otherMail = rx.New(`(?i)\b(?:reset|forgot|change)\w*\b.{0,30}\bpassword|password reset|new (?:sign|log)[- ]?in|(?:sign|log)[- ]?in(?:,? (?:enter|use|with)(?: (?:the|this|your))?(?: verification)?)? (?:code|link)|(?:code|link) (?:to|for) (?:sign|log)(?:ging|ing)?[- ]?in|two[- ]?factor|\b2fa\b|suspicious`)
	moneyMail = rx.New(`(?i)\b(?:payment|transfer|purchase)`)
	unlike    = rx.New(`(?i)\b(?:not|didn.t|wasn.t|never)\b`)
	ofLink    = rx.New(`\blink\b`)
)

// sentencesOf is a line cut after what ends a sentence.
func sentencesOf(line string) (all []string) {
	start := 0
	for i := 1; i < len(line); i++ {
		if line[i] == ' ' && strings.IndexByte(".!?", line[i-1]) >= 0 {
			all, start = append(all, line[start:i]), i+1
		}
	}
	return append(all, line[min(start, len(line)):])
}

// mailed is the code or the link by which a site's mail confirms an address.
type mailed struct {
	Code    string `json:"code,omitempty"`
	Link    string `json:"link,omitempty"`
	From    string `json:"from,omitempty"`
	Subject string `json:"subject,omitempty"`
}

// confirming is what of a mail confirms the address to a site, or nil if it is about something else, or not theirs.
func confirming(host string, l letter) *mailed {
	own, theirs := site(host), site(l.from[strings.LastIndex(l.from, "@")+1:])
	name := func(site string) string { return strings.Split(site, ".")[0] }
	// Some write from their name under another ending, whose links are followed only to the site itself.
	if theirs != own && name(theirs) != name(own) || otherMail.Found(l.subject) || moneyMail.Found(l.subject) {
		return nil
	}
	p := partsOf(l.text)
	var lines []string
	for _, line := range p.lines {
		if line = words(line); line != "" {
			lines = append(lines, line)
		}
	}
	asks := -1
	for i, line := range lines {
		if bareCode.Found(line) || toldCode.Found(line) || confirms.Found(line) {
			asks = i
		}
	}
	if asks < 0 {
		asks = len(lines)
	}
	for at, line := range lines {
		for _, said := range sentencesOf(line) {
			// Below what the mail asks for stand its footers, which count only where they speak of the code or the link.
			var what []rx.Match
			if at <= asks || speaksOfCode.Found(said) || ofLink.Found(said) {
				what = otherMail.All(said)
			}
			if what == nil && (speaksOfCode.Found(said) || confirms.Found(said)) {
				what = moneyMail.All(said)
			}
			// Not where it is said of what else to do, as in If you did not ask, reset your password. A warning behind it changes nothing.
			if what != nil && !unlike.Found(what[0].Before+what[0].Groups[0]) {
				return nil
			}
		}
	}
	whole := l.subject + "\n" + strings.Join(lines, "\n")
	if theirs == own && speaksOfCode.Found(whole) {
		if code := codeIn(whole, l.subject, lines); code != "" {
			return &mailed{Code: code}
		}
	}
	for _, sure := range []bool{true, false} { // and only where none says that it confirms, one that is said to go on
		for _, link := range p.links {
			to := parsed(link.to)
			if strings.Trim(to.Path, "/")+to.RawQuery+to.Fragment == "" { // a site's front page confirms nothing
				continue
			}
			here := site(to.Hostname()) == own
			if !sure {
				if allowedMailLink(to, own) && here && getsGoing.Found(link.said) && confirms.Found(l.subject) {
					return &mailed{Link: link.to}
				}
				continue
			}
			says := link.said + " "
			if here {
				says += to.Path
			}
			// Many send every link by way of a service that counts it: only where the sender's address is the site's own.
			if allowedMailLink(to, own) && (here || theirs == own) && confirms.Found(says) {
				return &mailed{Link: link.to}
			}
		}
	}
	return nil
}

func codeIn(whole, subject string, lines []string) string {
	if said := toldCode.Find(whole); said != nil {
		return said[1]
	}
	// Alone on a line, near where a code is spoken of, or else no postal code or year.
	elsewhere := ""
	for i, line := range lines {
		if !bareCode.Found(line) {
			continue
		}
		if speaksOfCode.Found(strings.Join(lines[max(0, i-3):min(len(lines), i+2)], "\n")) {
			return line
		}
		if elsewhere == "" && !placeOrYear.Found(line) {
			elsewhere = line
		}
	}
	if elsewhere == "" {
		if titled := titledCode.Find(subject); titled != nil {
			return titled[0]
		}
	}
	return elsewhere
}

func allowedMailLink(to *url.URL, own string) bool {
	// Chromium normalizes this spelling. Only accept it when leadsTo returns the link without dialing it.
	if own == "127.0.0.1" && to != nil && to.Scheme == "http" && to.Hostname() == "127.0.0.1." {
		return true
	}
	return isSecureWebURL(to) && (strings.EqualFold(to.Scheme, "https") || isLocalHost(own))
}

// leadsTo is where a link leads on the site itself, by way of a service that counts it, or "". The site's own address is
// not opened.
func leadsTo(link, own string) string {
	client := &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}
	for range 6 {
		to, err := url.Parse(link)
		if err != nil || !allowedMailLink(to, own) {
			return ""
		}
		if site(to.Hostname()) == own {
			return link
		}
		answer, err := client.Get(link)
		if err != nil {
			return ""
		}
		answer.Body.Close()
		on, err := answer.Location()
		if err != nil {
			return ""
		}
		link = on.String()
	}
	return ""
}

// waitMail waits for the confirmation a site sent since the person's address was filled in there.
var waitMail = func(host string, wait time.Duration) (*mailed, error) {
	own := site(host)
	from, unread := theirMail() // before what is expected, which goes when the person changes to another mail
	asked, ok := mailWaits()[own]
	if !ok || seconds(time.Now())-asked > mailLasts.Seconds() {
		address := mailAccount().Address
		if address == "" {
			address = "the address"
		}
		return nil, fail("Nothing is expected from %s: the agent's browser has not filled in %s there just now", own, address)
	}
	if unread != nil {
		return nil, unread
	}
	whole, part := math.Modf(asked - 2)
	since, other := time.Unix(int64(whole), int64(part*1e9)), false
	for until := time.Now().Add(wait); ; {
		found, err := from.recent(strings.Split(own, ".")[0], since)
		if err != nil {
			return nil, err
		}
		slices.SortStableFunc(found, func(a, b letter) int { return b.at.Compare(a.at) })
		lost := ""
		for _, l := range found {
			got := confirming(host, l)
			if got != nil && got.Link != "" {
				if got.Link = leadsTo(got.Link, own); got.Link == "" {
					lost = l.from
					continue
				}
			}
			if got != nil {
				got.From, got.Subject = l.from, l.subject
				return got, nil
			}
			other = other || site(l.from[strings.LastIndex(l.from, "@")+1:]) == own
		}
		if lost != "" {
			return nil, fail("The link in the mail from %s does not lead to %s, so it was not opened: ask the person to look", lost, own)
		}
		left := time.Until(until)
		if left <= 0 {
			also := ". It may be in the spam folder"
			if other {
				also = ". It did send something else, which the person can look at"
			}
			return nil, fail("No mail from %s with a code or a link to confirm came within %.0f s%s", own, wait.Seconds(), also)
		}
		time.Sleep(min(3*time.Second, left))
	}
}

// forgetPassword leaves none of the mail that was looked in until now.
func forgetPassword(old mailbox) {
	if old.Host != "" {
		keyring("", append([]string{"clear"}, mailSecret(old)...)...)
	}
}

// useMail lets the agent look in the person's mail, once it was seen to work.
func useMail(m mailbox) error {
	if m.Kind == "hey" {
		if !installed("hey") {
			return fail("HEY needs its command: install it with omarchy pkg add hey-cli")
		}
		var status struct{ Authenticated bool }
		if ((hey{}).run(&status, "auth", "status", "--json") != nil || !status.Authenticated) && onTerminal("hey", "auth", "login") != nil {
			return fail("HEY was not connected")
		}
		if _, err := (hey{}).recent("omarchy", time.Now()); err != nil {
			return err
		}
		m.Host, m.Port = "", 0
	} else {
		known, hint := servers[m.Kind], ""
		if known.host != "" {
			m.Host, hint = known.host, " ("+known.secret+")"
		}
		if m.Host == "" {
			return usage("imap takes --host too, such as imap.example.com")
		}
		m.Port = cmp.Or(m.Port, known.port, 993)
		if !isTerminal(os.Stdin) {
			return fail("The person types the password at a terminal: omarchy agent email use %s", m.Kind)
		}
		password, err := typed("Password for "+m.Address+" at "+m.Host+hint+": ", true)
		if err != nil {
			return err
		}
		if password = strings.TrimSpace(strings.ReplaceAll(password, "\u00a0", " ")); m.Kind == "gmail" {
			password = strings.ReplaceAll(password, " ", "")
		}
		s, err := (&imap{host: m.Host, port: m.Port, user: m.Address, password: password}).open()
		if err != nil {
			return err
		}
		s.leave()
		if _, err := keyring(password, append([]string{"store", "--label=Mail of " + m.Address + ", for your agent"}, mailSecret(m)...)...); err != nil {
			return fail("The password could not be saved in the keyring")
		}
	}
	old := mailAccount()
	if old.Address != m.Address || old.Host != m.Host { // only now that the new one is kept
		forgetPassword(old)
	}
	if old != m {
		os.Remove(state(waitsFile))
	}
	return keep(mailFile, []byte(plain(m)))
}

var emailVerbs = map[string]*verb{
	"status": {},
	"use": {args: "hey|gmail|proton|imap|none", flags: []flag{{name: "address", value: "you@example.com"}, {name: "name", value: "Your Name"},
		{name: "host", value: "server"}, {name: "port", value: "n", low: 1, high: 65535}}},
	"wait": {args: "site", flags: []flag{{name: "timeout", value: "seconds", low: 0, high: 86400}}},
}

// email is omarchy agent email.
func email(name string, args []string) (any, string, error) {
	a, err := parse("omarchy agent email", emailVerbs, name, args)
	if err != nil {
		return nil, "", err
	}
	switch name {
	case "wait":
		host := parsed(a.word(0)).Hostname()
		if host == "" {
			host = a.word(0)
		}
		found, err := waitMail(host, time.Duration(a.number("timeout", 120))*time.Second)
		if err != nil {
			return nil, "", err
		}
		if found.Code != "" {
			return found, "code: " + found.Code, nil
		}
		return found, "link: " + found.Link, nil
	case "use":
		m := mailbox{a.word(0), a.text("address"), a.text("name"), a.text("host"), a.number("port", 0)}
		switch {
		case !slices.Contains([]string{"hey", "gmail", "proton", "imap", "none"}, m.Kind):
			return nil, "", usage("%q is not one of hey, gmail, proton, imap or none", m.Kind)
		case m.Kind == "none":
			forgetPassword(mailAccount())
			os.Remove(state(mailFile))
			os.Remove(state(waitsFile))
		case !strings.Contains(m.Address, "@"):
			return nil, "", usage("Give the address to sign up with: --address you@example.com")
		default:
			if err := useMail(m); err != nil {
				return nil, "", err
			}
		}
	}
	m := mailAccount()
	if !m.chosen() {
		return object{}, "the agent has no mail to look in", nil
	}
	as := ""
	if m.Name != "" {
		as = "as " + m.Name + " "
	}
	return m, "signs up " + as + "with " + m.Address + ", and looks for confirmations in " + m.Kind, nil
}
