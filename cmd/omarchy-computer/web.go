package main

import (
	"cmp"
	_ "embed"
	"fmt"
	"slices"
	"strconv"
	"strings"
	"time"

	"omarchy-computer/commitment"
	"omarchy-computer/rx"
)

//go:embed web.txt
var webPrompt string

const (
	mostControls = 160
	mostSaid     = 1600 // characters of a page's words told at once
	menuLinks    = 12   // on a page that were on the one before, from which on they are its site's menu and not listed again
	mostOn       = 40   // how often to go on in a page that has more at its end
	manyAlike    = 4    // controls in a row that differ in a number at most, from which on only the first two are told
	everything   = 5000

	// Told only where Shop's command is, since a small model tries what it reads.
	shopPrompt = "\nshop \"product\" searches many shops at once and lists their offers. order 2 x 1 then buys one of offer 2: the person approves it, or " +
		"its filled checkout opens and you go on there."
	// And where to start, beside the empty page, which is where it looks.
	shopFirst = `No website is open yet. To get a product, of any brand, the first step is shop "product", not a web search or a shop's own site. For anything else, write open "address".`
	dragHint  = `Things can be dragged here: drag N "name" to "list or place", or before or after or below "other item", or to "top" or to "2", its place in the ` +
		`list, or to "row, column" of a table or a calendar, or to "folder / one in it". If the goal only tells how something stands now, put it where the page says so`
)

var personWait = 10 * time.Minute // for the person to answer a site's check

var roles = map[string]string{"checkbox": "check box", "radio": "radio button", "combobox": "combo box", "searchbox": "search box"}

// One side of a drag: a control's number, its name, or both.
const side = `(?:\d+(?:\s+[a-z ]*?` + inQuotes + `)?|[a-z ]*?` + inQuotes + `)(?:\s+in\s+` + inQuotes + `)?`

var (
	webStep = rx.New("(?i)^[`]?(open|find|password|buy|back|shop|order|drag|mail)\\b\\s*:?\\s*(.*?)[`]?$")
	// Such a step right behind a remark on its line, as in First the password.password 4 "Password".
	webJoined  = rx.New(`(?is)[.!?\u2026:]\s*((?:open|find)\s+"[^"]*"|(?:password|buy)\s+\d+\s+".*)$`)
	webAims    = rx.New(`^(?:\w+ )?["\d]`)
	dragStep   = rx.New(`(?is)^(` + side + `)\s+(?:to\s+)?(?:the\s+)?(to|into|onto|in|on|before|above|after|below|under|behind|left of|right of)\s+(` + side + `)$`)
	quotedHow  = rx.New(`(?i)(?:\bto\s+)?"(before|above|after|below|under|into)"\s+(?=")`)
	firstQuote = rx.New(`^` + inQuotes)
	ofOffer    = rx.New(`(?i)^(?:offer\s*)?(\d+)(?:\s*[x\u00d7=]\s*"?(\d+)"?)?$`)
	dragHows   = map[string]string{"before": "before", "above": "above", "after": "after", "below": "below", "under": "below", "behind": "after", "left of": "left", "right of": "right"}
	// Told only where there is something to drag, since a small model tries what it reads.
	speaksOfDrags = rx.New(`(?i)\bdrag(?:ging|gable)?\b`)

	// A goal that ends before the address is confirmed.
	stopsShort = rx.New(`(?i)\bstop\b(?!(?:(?!\bbefore\b)[^.!?\n]){0,40}\b(?:once|when|after)\b(?:(?!\b(?:before|but|not)\b)[^.!?\n]){0,40}\b(?:confirmed|verified|activated)\b)` +
		`|\b(?:don.?t|do not|without)\b.{0,30}\b(?:confirm|verif|open|mail)` +
		`|\bnever (?:confirm|verify)\b(?! (?:my |the )?phone(?: number)?\s*(?:[.!?]|$))|\bleav(?:e|ing)\b(?:(?!phone)[^.!?\n]){0,30}\b(?:confirm|verif)(?:(?!phone)[^.!?\n]){0,30}\b(?:to|for) me\b`)
	sentMail  = rx.New(`(?i)` + sentWords)
	entersIt  = rx.New(`(?i)\benter (?:the |your )?(?:verification )?code from your e-?mail\b`)
	sendsCode = rx.New(`(?i)^(?:send|get|request|e-?mail)\b.*\bcode\b`)
	hasMailed = rx.New(`(?i)` + sentWords + `|(?:confirm|verify)\b[^.]{0,30}\be-?mail|\bcode\b[^.]{0,40}\be-?mail`)
	ownName   = rx.New(`(?i)^(?:your |the )?(?:first|last|full|given|family|sur)?[ -]?name\b(?! of)|^what(?: should we call you|(?:.s| is) your name)`)
	notThere  = rx.New(`not (?:shown )?on the page|no longer on the page`)
	mention   = rx.New(`(?:^|\s)@\w`)
	wordsIn   = rx.New(`\w+`)
	digits    = rx.New(`\d+`)
	quotes    = rx.New(inQuotes)
	marks     = rx.New(`[\d\W]`)
	compares  = rx.New(`(?i)^(?:add to )?compare$`)
	// A page that stands in the way to say that agents are not welcome, not one that writes about them.
	unwelcome = rx.New(`(?i)\b(?:unauthori[sz]ed|no) (?:AI )?(?:agents?|bots?)\b|\b(?:AI|automated) (?:agents?|bots?|access)\b[^.]{0,60}\b(?:not (?:allowed|permitted|authori[sz]ed)|prohibited|forbidden|violates?)\b`)

	// What a list to choose from is made of.
	offeredAs = []string{"option", "menuitem", "menuitemcheckbox", "menuitemradio", "treeitem", "link", "button", "control"}
)

const sentWords = `\b(?:check|open|go to) your (?:e-?mail|inbox)|\b(?:sent|e-?mailed)\b[^.]{0,80}\b(?:code|link|e-?mail|to \S+@)`

// unsent is whether a page has yet to send the mail it speaks of.
func unsent(text string, controls []control) bool {
	// Some sites keep the address editable even after they say they sent a code.
	if sentMail.Found(text) || entersIt.Found(text) && !slices.ContainsFunc(controls, func(c control) bool { return sendsCode.Found(c.Name) }) {
		return false
	}
	return slices.ContainsFunc(controls, func(c control) bool { return strings.Contains(c.value(), "@") && c.is("editable") })
}

func bareAddress(url string) string { at, _, _ := strings.Cut(url, "#"); return at }

// folded is the controls that say nothing the one before them did not, by number, with the line that stands for each run: a
// shop's More info beside each product's own link to the same page, and the many pictures of a gallery.
func folded(controls []control, url string) map[int]string {
	left := map[int]string{}
	var last *control
	for i := range controls {
		c := &controls[i]
		if c.To == "" || bareAddress(c.To) == url {
			continue // a button in all but name
		}
		if last == nil || last.To != c.To {
			last = c
		} else if len(c.Name) > len(last.Name) { // the one that says more is the one to press
			left[last.N] = ""
			last = c
		} else {
			left[c.N] = ""
		}
	}
	kind := func(c control) string { return c.Role + " " + digits.Replace(c.Name, "#") }
	var runs [][]control
	var compared []control
	for _, c := range controls {
		if _, gone := left[c.N]; gone {
			continue
		}
		if c.Role == "checkbox" && compares.Found(c.Name) {
			compared = append(compared, c) // beside every product
			continue
		}
		// Bare numbers are the days of a month or the seats of a row, each its own, and links go to different places.
		if n := len(runs) - 1; n >= 0 && c.Role != "link" && kind(runs[n][0]) == kind(c) && len([]rune(marks.Replace(c.Name, ""))) > 3 {
			runs[n] = append(runs[n], c)
		} else {
			runs = append(runs, []control{c})
		}
	}
	for _, run := range append(runs, compared) {
		if len(run) <= manyAlike || slices.ContainsFunc(run[2:], func(c control) bool { return c.is("checked") || c.is("selected") || c.is("focused") }) {
			continue
		}
		for _, c := range run[2:] {
			left[c.N] = ""
		}
		end := run[len(run)-1]
		left[end.N] = fmt.Sprintf("and %d more like it, up to %d %s", len(run)-2, end.N, quoted(end.Name))
	}
	return left
}

// webPilot works the agent's browser towards a goal, many steps to a reply.
type webPilot struct {
	pilot
	caller
	alerts    []string // what the page said in dialogs with one answer to them, not told yet
	said      []string // the page's lines when last looked at
	url       string
	site      string         // the first it went to, where it started on none
	unwelcome string         // the site that said so
	fetched   bool           // whether the site's mail was looked for
	mailed    string         // the address a mail's link led to, which may hold its token
	unsure    bool           // whether an order may have been placed that nobody confirmed
	dialog    *dialog        // one of the browser's own that waits for an answer
	answer    *string        // what to write in it
	filled    int            // the field filled in last, or 0
	at        string         // the page it is on
	onto      bool           // whether it reads on in a page that has more at its end
	held      map[int]string // what each field was filled in with
	ends      map[string]int // how often a page came with more at its end
	behind    []int          // the tabs that links have opened others from
	drawn     string         // the page's text when last listed
	read      string         // the page's text when last read
	sought    map[string]map[string]bool
	outcomes  map[string][]string // what the page said after each step that was done, by what the step was, whatever its number was
	asked     bool                // whether it has been told so when it gave up
	drags     bool                // whether the page has things to drag
	wentBack  bool
	dragged   string    // the drag just done: done again, two that changed places would change back
	lies      string    // and what came of it
	perhaps   bool      // whether it only listens for a press anywhere, as some that drag do
	partial   bool      // whether the listing left some out
	unlisted  []control // controls that came since
}

func workWeb(goal, start, address, name string, most int, person *talk) (*outcome, error) {
	m, err := findModel(address, name)
	if err != nil {
		return nil, err
	}
	w := newWebPilot(m, goal, most)
	w.person = person
	if err := w.begin(start); err != nil {
		return nil, err
	}
	return w.converse()
}

func newWebPilot(m *model, goal string, most int) *webPilot {
	w := &webPilot{pilot: newPilot(m, goal, most), caller: caller{whole: mostControls}, held: map[int]string{}, ends: map[string]int{},
		sought: map[string]map[string]bool{}, outcomes: map[string][]string{}}
	w.hands = w
	return w
}

func (w *webPilot) parse(line string) *step {
	line = unremarked(line)
	match := webStep.Find(line)
	// A remark can start with a step's word too, as in Password made, now the other one.password 4 "Password".
	if match != nil && !webAims.Found(match[2]) && webJoined.Found(line) {
		match = nil
	}
	if match == nil {
		if s := parseStep(line); s != nil {
			return s
		}
		behind := webJoined.Find(line)
		if behind == nil {
			return nil
		}
		match = webStep.Find(behind[1])
	}
	verb, rest := strings.ToLower(match[1]), strings.TrimSpace(match[2])
	wrong := func(why string) *step { return &step{verb: verb, err: why} }
	switch verb {
	case "buy", "password":
		as := map[string]string{"buy": "fill ", "password": "press "}[verb]
		s := parseStep(as + rest)
		if s == nil {
			s = &step{}
		}
		s.verb = verb
		return s
	case "drag":
		sides := dragStep.Find(quotedHow.Replace(rest, "$1 "))
		if sides == nil {
			return wrong(`Write drag N "name" to "place", or before "other item", or after "other item"`)
		}
		s, err := aimed("press", sides[1])
		place, wrongly := aimed("press", sides[3])
		if err := first(err, wrongly); err != nil {
			return &step{err: err.Error()}
		}
		s.verb, s.how, s.place = verb, cmp.Or(dragHows[strings.ToLower(sides[2])], "to"), place
		return s
	case "mail":
		if rest != "" {
			return nil
		}
	case "order":
		which := ofOffer.Find(rest)
		if which == nil {
			return wrong("Write order N x how many, with the number of an offer")
		}
		return &step{verb: verb, offer: which[1], quantity: cmp.Or(which[2], "1"), text: &rest}
	case "find":
		if one := firstQuote.Find(rest); one != nil {
			rest = one[0] // with where it is behind it, say
		}
	}
	said, err := unquoted(rest)
	if err != nil {
		return &step{err: err.Error()}
	}
	return &step{verb: verb, text: &said}
}

// command is one of the browser's. What an alert says is kept to tell, as there is one answer to it.
func (w *webPilot) command(name string, args ...string) (r *result, err error) {
	for range 5 {
		if r, err = w.browser(name, args); err == nil || name == "dialog" {
			return r, err
		}
		open, _ := failed(err).details["dialog"].(*dialog)
		if open == nil || open.Type != "alert" {
			return nil, err
		}
		// It came between two commands, so this one has not been carried out.
		w.alerts = append(w.alerts, open.Message)
		w.browser("dialog", []string{"dismiss"})
	}
	return r, err
}

// act is a command that a step asks for: what needs the person's approval is put to them, and what stands in the way is said
// in the model's words.
func (w *webPilot) act(name string, args ...string) (*result, error) {
	r, err := w.command(name, args...)
	if err == nil {
		return r, nil
	}
	f := failed(err)
	if f.details["confirmation_required"] == true {
		w.say("  waiting for your approval on the desktop")
		if left, ok := f.details["left"].([]string); ok {
			args = left
		}
		if r, err = w.command(name, append([]string{"--confirm"}, args...)...); err == nil {
			return r, nil
		}
		f = failed(err)
	}
	if f.declined {
		return nil, f
	}
	if open, _ := f.details["dialog"].(*dialog); open != nil && name != "dialog" {
		return nil, fail("%s", w.answered(open))
	}
	if f.details["purchase"] == true {
		if n, ok := number(args[0]); ok && w.entries.by[n] != nil && w.entries.by[n].is("newsletter") {
			return nil, fail(`That only sends an email address to a newsletter: it makes no account and starts no trial. Look for another button for those. If the goal asks for the newsletter, write buy N "name" = "the newsletter"`)
		}
		return nil, fail(`That spends or moves money. If it is the last step of what the goal asks, such as placing the order or approving the transfer, write buy N "name" = "what is bought or paid": the person then approves it. If not, find a way past it`)
	}
	return nil, f
}

// take is controls as the pilot knows them.
func (w *webPilot) take(controls []control) (took []int) {
	for _, c := range controls {
		if c.Name == "" && !c.is("editable") && c.Trail == nil {
			continue
		}
		c.Role = cmp.Or(roles[c.Role], c.Role)
		w.entries.put(c)
		took = append(took, c.N)
	}
	return took
}

func (w *webPilot) text(limit int) string {
	r, err := w.command("read", "--limit", strconv.Itoa(limit))
	if err != nil {
		return ""
	}
	return deref(r.Text)
}

func pageLines(text string) (lines []string) {
	for line := range strings.SplitSeq(text, "\n") {
		if line = words(line); line != "" {
			lines = append(lines, line)
		}
	}
	return lines
}

// news is the page's words that were not there when last looked at, without those its controls say already.
func (w *webPilot) news(text string) (fresh []string) {
	lines := pageLines(text)
	if lines == nil {
		return nil
	}
	names, known, told := map[string]bool{}, map[string]bool{}, map[string]bool{}
	for _, c := range w.entries.by {
		names[c.Name] = true
	}
	for _, line := range w.said {
		known[line] = true
	}
	anew := len(w.said) > 0
	w.said = lines
	size, of := 0, ""
	for _, line := range lines {
		if anew && told[line] {
			continue
		}
		told[line] = true
		if names[line] {
			of = line
			continue
		}
		if known[line] {
			of = ""
			continue
		}
		if size > mostSaid {
			return append(fresh, "and more: write read for all of it")
		}
		// What stands right behind a control's name is about it, as a price is, and says nothing without it.
		if line = cut(line, 200); of != "" {
			line = of + ": " + line
		}
		fresh, of = append(fresh, line), ""
		size += len([]rune(line))
	}
	return fresh
}

// look is the page as told to the model: as it was when it arrived, where the step that brought it says, or as it is now.
func (w *webPilot) look(title string, page *view) string {
	if page == nil || page.Listing == nil || page.Text == nil {
		r, err := w.command("controls", "--all", "--limit", strconv.Itoa(mostControls))
		if err != nil {
			return err.Error()
		}
		page = &r.view
	}
	before := map[[2]string]bool{}
	if url := bareAddress(page.URL); url != w.url {
		for _, c := range w.entries.by {
			before[[2]string{c.Role, c.Name}] = true
		}
		if w.url, w.said = url, nil; w.place == anywhere && (w.site == "" || w.site == parsed(url).Host) {
			w.site = parsed(url).Host
		} else if parsed(url).Host != w.place {
			w.known, w.place = nil, "" // what was done there is not for another site, nor the other way round
		}
	}
	w.entries = entries{by: map[int]*control{}}
	w.partial = page.Truncated
	w.take(page.Controls)
	menu := w.entries.where(func(c *control) bool {
		return before[[2]string{c.Role, c.Name}] && (c.Role == "link" || c.Role == "button" && c.is("collapsed"))
	})
	if len(menu) < menuLinks {
		menu = nil
	}
	left, told := folded(page.Controls, w.url), []int{}
	for _, n := range w.entries.order {
		stands, isFolded := left[n]
		if !slices.Contains(menu, w.entries.by[n]) && !(isFolded && stands == "") {
			told = append(told, n)
		}
	}
	address := page.URL
	if address == w.mailed {
		address = hushed(address)
	}
	lines := []string{fmt.Sprintf("%s %s %s", cmp.Or(title, "page"), quoted(page.Title), cut(address, 120))}
	for i, line := range w.linesOf(told) {
		lines = append(lines, cmp.Or(left[told[i]], line))
	}
	if menu != nil {
		lines = append(lines, fmt.Sprintf(`and %d links of the page before, which are still here: write find "text" for one`, len(menu)))
	}
	if page.Truncated {
		lines = append(lines, `The page has more controls: write find "text" for one not shown`)
	}
	text := ""
	if text = deref(page.Text); page.Text == nil {
		text = w.text(20000)
	}
	w.drawn = text
	pulled := "" // the words of something there to drag
	if w.perhaps = string(page.Drags) == `""`; !w.perhaps && len(page.Drags) > 0 && page.Drags[0] == '"' {
		pulled, _ = unquoted(string(page.Drags))
	}
	draggable := w.entries.where(func(c *control) bool { return c.is("draggable") })
	w.drags = pulled != "" || draggable != nil || speaksOfDrags.Found(text)
	if w.drags {
		hint := dragHint
		if pulled != "" {
			hint += ", by its words, such as " + quoted(pulled)
		}
		lines = append(lines, hint)
	} else if w.perhaps {
		lines = append(lines, `If something is to be moved here, try: drag "its words" to "place"`)
	}
	// Further down a long page it is a story about agents, or its terms.
	top := text
	if len([]rune(text)) >= 1500 {
		top = cut(text, 600)
	}
	if w.unwelcome = ""; unwelcome.Found(top) {
		w.unwelcome = cmp.Or(parsed(w.url).Hostname(), "This page")
	}
	if fresh := w.news(text); fresh != nil {
		lines = append(append(lines, "it says:"), fresh...)
	}
	if mailAccount().chosen() && hasMailed.Found(text) && !stopsShort.Found(w.goal) && !unsent(text, page.Controls) {
		lines = append(lines, "The code or link it sent by email is found and used with the step mail")
	}
	return strings.Join(lines, "\n")
}

func (w *webPilot) now() string { return w.look("page", nil) }

func (w *webPilot) instead(s *step) *step {
	// A small model takes a page that says to look in the mail for the end.
	if w.fetched || stopsShort.Found(w.goal) || !mailExpected(parsed(w.url).Hostname()) {
		return s
	}
	if text := w.text(20000); !hasMailed.Found(text) || unsent(text, w.every()) {
		return s
	}
	return &step{verb: "mail"}
}

func (w *webPilot) anotherWay() string {
	switch {
	case w.unwelcome != "" || w.url == "about:blank":
		return ""
	case len(w.steps) == 0 && w.text(20000) != w.drawn: // it was listed before it had drawn itself
		return w.look("the page shows more now:", nil)
	case w.asked || slices.ContainsFunc(w.steps, func(s record) bool { return strings.HasPrefix(s.Step, "drag") }):
		return ""
	}
	w.asked = true
	if w.drags {
		return `Things can be dragged here, whatever controls there are: if something is to be moved, write drag "its words" to "place". If that is not it, ask again`
	}
	if !w.perhaps { // said of a page that drags nothing, it only leads a small model astray
		return ""
	}
	w.drags = true
	return `If something is to be moved or put in order, things here may be dragged though the page does not say so: write drag "its words" to "place", or before or after "other item". If that is not it, ask again`
}

func (w *webPilot) begin(start string) error {
	listing := ""
	if start != "" {
		w.command("dialog", "dismiss") // one that an earlier task left holds up the page, and mostly there is none
		r, err := w.act("open", start)
		if err != nil {
			return err
		}
		if open := r.view.Dialog; open != nil {
			// A page that opens a dialog answers nothing until that is out of the way.
			if listing = w.answered(open); w.dialog != nil {
				w.url = bareAddress(start)
			} else {
				listing += "\n\n" + w.look("", nil)
			}
		} else {
			listing = w.look("", &r.view)
		}
	} else {
		listing = w.look("", nil)
	}
	if w.url == "" {
		if start != "" {
			return fail("%s", listing)
		}
		r, err := w.act("open", "about:blank")
		if err != nil {
			return err
		}
		listing = w.look("", &r.view)
	}
	who, prompt, person := mailAccount(), strings.TrimSuffix(webPrompt, "\n"), ""
	if who.chosen() {
		prompt = strings.ReplaceAll(prompt, ", such as a code sent by email,", ",")
		// Who all this is for, so that none is made up where a page asks.
		if !strings.Contains(w.goal, "@") || strings.Contains(fold(w.goal), fold(who.Address)) {
			person = "\nthe person: " + strings.TrimSpace(who.Name+" "+who.Address)
		}
	}
	if shopSearches() {
		if prompt += shopPrompt; w.url == "about:blank" {
			listing = shopFirst
		}
	}
	w.messages = []said{{Role: "system", Content: prompt}, {Role: "user", Content: "goal: " + w.goal + person + "\n\n" + listing + w.recall(cmp.Or(parsed(w.url).Host, anywhere))}}
	return nil
}

// answered is a browser dialog in the model's words. One that only tells something is put away.
func (w *webPilot) answered(open *dialog) string {
	if open.Type != "alert" {
		w.dialog = open
		return "the browser asks: " + quoted(open.Message) + "\n" + w.ways()
	}
	w.dialog = nil
	said := "the page said: " + quoted(open.Message)
	if r, err := w.command("dialog", "dismiss"); err == nil && r.Then != nil && r.Then.Dialog != nil {
		said += "\n" + w.answered(r.Then.Dialog)
	}
	return said
}

func (w *webPilot) ways() string {
	if w.dialog.Type == "prompt" {
		return `Write fill "Answer" = "..." and then press "OK", or press "Cancel"`
	}
	return `Write press "OK" or press "Cancel"`
}

const nothingShown = "it went through, and nothing visible changed"

func (w *webPilot) entry(s *step) *control {
	if s.n == nil {
		return nil
	}
	return w.entries.by[*s.n]
}

func (w *webPilot) do(s *step) (told string, went certainty, err error) {
	thing := w.entry(s)
	name, role, trail := deref(s.name), "", []string(nil)
	if thing != nil {
		name, role, trail = cmp.Or(thing.Name, name), thing.Role, thing.Trail
	}
	same := plain([]any{s.verb, name, role, trail, s.text, w.url})
	were := w.outcomes[same]
	if n := len(were); s.is("press", "fill", "enter", "choose") && n > 1 && were[n-1] == were[n-2] {
		how := ""
		if w.drags && s.verb == "press" {
			how = `. If it is to be moved, write drag "its words" to "place"`
		}
		return "", look, repeated("That was done several times now, and each time the page came to say the same: it does not get further. Try something else, such as enter in place of fill, another control, or read%s", how)
	}
	if told, went, err = w.doSo(s); err != nil {
		return told, went, err
	}
	if thing == nil {
		if named := w.entries.named(deref(s.name)); named != nil {
			thing = named[0]
		}
	}
	if !s.is("drag", "read", "find") {
		w.dragged = ""
	}
	if s.verb == "press" && thing != nil && strings.HasPrefix(told, nothingShown) && (thing.is("draggable") || w.perhaps && thing.Role == "control") {
		is := "may be"
		if thing.is("draggable") {
			is = "is"
		}
		told += fmt.Sprintf(`. It %s there to be dragged: write drag %s to "place", such as a list, or to "trash" to be rid of it, which may show only once it is held`, is, quoted(thing.Name))
	}
	now := strconv.Itoa(len(were)) // the first time it is not looked at
	if were != nil {
		now = w.outcome()
	}
	w.outcomes[same] = append(were, now)
	if !w.drags && w.entries.where(func(c *control) bool { return c.is("draggable") }) != nil { // drawn only since it was listed
		w.drags = true
		told = strings.TrimSpace(told + "\n" + dragHint)
	}
	return told, went, nil
}

// every is all the page's controls as they are now, or nil where it does not say, as between two pages.
func (w *webPilot) every() []control {
	r, err := w.command("controls", "--all", "--limit", strconv.Itoa(everything))
	if err != nil {
		return nil
	}
	return r.Controls
}

func (w *webPilot) outcome() string {
	said := []any{w.text(20000)}
	for _, c := range w.every() {
		said = append(said, []any{c.Name, c.Value, c.States})
	}
	return plain(said)
}

func (w *webPilot) doSo(s *step) (told string, went certainty, err error) {
	if w.unwelcome != "" && !s.is("open", "back", "shop", "read") {
		return "", look, declined("%s says it does not allow AI agents, so nothing more was done there. The person can go on there themselves", w.unwelcome)
	}
	told, went, err = w.tryStep(s)
	if err == nil && (s.is("read", "key") || s.verb == "press" && strings.HasPrefix(told, nothingShown)) && w.puzzled() {
		err = personOnly()
	}
	if err == nil {
		pressed := 0
		if s.n != nil {
			pressed = *s.n
		} else if named := w.entries.named(deref(s.name)); s.name != nil && named != nil {
			pressed = named[0].N
		}
		if lost := w.emptied(pressed); lost != "" {
			told, went = told+lost, look
		}
		if s.verb == "fill" && s.said() != "" {
			w.filled, w.at = pressed, w.url
			w.held[pressed] = s.said()
		}
	} else if f := failed(err); s.n == nil && notThere.Found(f.message) && w.caughtUp(true, s.name) {
		told, went, err = w.tryStep(s) // the one it knows by that name is put away, and another may be in its place
	}
	if err != nil {
		if failed(err).details["person"] != true && !w.puzzled() {
			return told, went, err
		}
		if err := w.handed(); err != nil {
			return told, went, err
		}
		return w.look("the person answered the check, now on page", nil), look, nil
	}
	if w.alerts != nil {
		var said []string
		for _, one := range w.alerts {
			said = append(said, "the page said: "+quoted(one))
		}
		told, w.alerts = strings.Join(append(said, told), "\n"), nil
	}
	return told, went, nil
}

func (w *webPilot) puzzled() bool {
	r, err := w.command("controls")
	return err == nil && r.Listing != nil && r.Puzzle
}

func (w *webPilot) currentTab() int {
	if r, err := w.command("tabs"); err == nil {
		for _, t := range r.Tabs {
			if *t.Current {
				return t.N
			}
		}
	}
	return 0
}

// handed has the person answer the site's check that one is there, and returns once it is out of the way.
func (w *webPilot) handed() error {
	w.say("  waiting for you to answer the site's check that a person is there")
	if n := w.currentTab(); n > 0 { // in front of whatever else is open there, such as an extension's greeting
		w.command("tab", strconv.Itoa(n))
	}
	site := cmp.Or(parsed(w.url).Hostname(), "The site")
	return requested(agent().name+" needs you", site+" wants to know a person is there. Answer its check, and the task goes on by itself.", "Show", func() error {
		passed, laid, before := 0, false, w.outcome()
		for deadline := time.Now().Add(personWait); time.Now().Before(deadline); {
			time.Sleep(time.Second)
			now, err := w.command("controls", "--all", "--limit", strconv.Itoa(everything))
			if err != nil || now.Listing == nil {
				continue // between two pages
			}
			laid = laid || now.Puzzle
			checks, unticked := 0, now.Puzzle
			for _, c := range now.Controls {
				if isHumanCheck(c.Name) {
					checks++
					unticked = unticked || !c.is("checked")
				}
			}
			// Ticked, it often stands a moment longer while the site makes up its mind.
			switch {
			case unticked:
				passed = 0
			case checks > 0:
				passed++
			default:
				passed += 3
			}
			if passed >= 6 {
				// A puzzle left alone for a minute or two goes away by itself.
				if laid && !now.Solved && bareAddress(now.URL) == w.url && w.outcome() == before {
					return declined("%s asks for a puzzle to be solved by a person, and it closed without an answer. It was not finished: ask again when the person is there to answer it", site)
				}
				return nil
			}
		}
		return fail("The person did not answer the site's check in time: write ask:")
	})
}

func (w *webPilot) tryStep(s *step) (string, certainty, error) {
	if s.verb == "enter" && s.err != "" && s.text == nil && (s.n != nil || deref(s.name) != "") {
		// Enter in a field it has just filled in, which needs no telling again what it holds.
		held, err := w.find(s)
		if err != nil {
			return "", look, err
		}
		if held.value() != "" {
			whole := *s
			whole.err, whole.text = "", held.Value
			s = &whole
		}
	}
	no := func(err error) (string, certainty, error) { return "", look, err }
	if s.err != "" {
		return no(fail("%s", s.err))
	}
	if w.reads++; s.verb != "read" || w.links(s.said()) != nil {
		w.reads, w.onto = 0, false
	}
	if w.reads > 1 && (w.onto || !w.changed()) {
		return w.furtherOn()
	}
	if s.verb == "window" {
		return no(fail("This is a web page: work on it, or write open with an address"))
	}
	if s.verb != "find" {
		clear(w.sought)
	}
	if w.dialog != nil {
		return w.answerDialog(s)
	}
	onPage := func(title string, r *result, err error) (string, certainty, error) {
		if err != nil {
			return no(err)
		}
		return w.look(title, &r.view), look, nil
	}
	switch s.verb {
	case "read":
		if links := w.links(s.said()); links != nil {
			return w.beside(links)
		}
		r, err := w.act("read", "--limit", "8000")
		if err != nil {
			return no(err)
		}
		w.read = deref(r.Text)
		w.fresh(0)
		lines := []string{"text:", w.read}
		if came := w.linesOf(w.take(w.unlisted)); came != nil { // what the page has drawn since it was listed
			lines = append(append(lines, "and these controls are new:"), among(came, 60)...)
		}
		return strings.Join(lines, "\n"), look, nil
	case "back":
		r, err := w.act("back")
		if n := len(w.behind); err != nil && n > 0 { // the first page of a tab that a link opened: what is before it is in the other one
			from := w.behind[n-1]
			w.behind = w.behind[:n-1]
			r, err = w.act("tab", strconv.Itoa(from))
			return onPage("back in the first tab, on page", r, err)
		}
		told, went, err := onPage("now on page", r, err)
		if err == nil && !w.wentBack { // said only here, since small models do worse at everything else with it among the steps
			w.wentBack = true
			told += "\n\nTo compare several pages, write read N N N with the numbers of their links: it shows the text of them all at once"
		}
		return told, went, err
	case "open":
		address := strings.TrimSpace(s.said())
		if strings.HasPrefix(fold(address), "file:") && !strings.Contains(w.goal, address) {
			return no(fail("That is a file on the person's computer, which they did not ask for: open web pages only"))
		}
		r, err := w.act("open", "--", s.said())
		return onPage("now on page", r, err)
	case "mail":
		return w.mail()
	case "find":
		return w.search(s)
	case "shop":
		r, err := w.act("shop", "--", s.said())
		if err != nil {
			return no(err)
		}
		told := listed(r.Offers)
		if len(r.Offers) > 0 {
			told += "\nwrite order N x 1 to take one of offer N to its checkout"
		}
		return told, look, nil
	case "order", "buy":
		if w.unsure {
			return no(fail("An order before this one may have been placed: order nothing more, and write ask: with that"))
		}
	case "key":
		all := combos(s.said())
		if len(all) == 0 {
			return no(fail("Write key and the key to press, such as key Tab"))
		}
		key := w.state("key", s.said())
		r, err := w.act("key", append([]string{"--"}, all...)...)
		return w.told(r, err, nil, key)
	case "drag":
		return w.drag(s)
	}
	if s.verb == "order" {
		w.say("  ordering through Shop, which may ask for your approval on the desktop")
		r, err := w.act("shop", "--order", s.offer, "--quantity", s.quantity, "--confirm")
		if err != nil {
			w.unsure = failed(err).details["unsure"] == true
			return no(err)
		}
		if r.Placed != nil {
			return r.render("shop"), look, nil
		}
		return onPage("its checkout opened, now on page", r, nil)
	}
	return w.control(s)
}

// links are those that a read names, by number or else by name.
func (w *webPilot) links(said string) (all []step) {
	for _, m := range digits.All(quotes.Replace(said, " ")) {
		n, _ := number(m.Groups[0])
		all = append(all, step{verb: "read", n: &n})
	}
	for _, m := range quotes.All(said) {
		if name, err := unquoted(m.Groups[0]); err == nil && (len(all) == 0 || all[0].n == nil) {
			all = append(all, step{verb: "read", name: &name})
		}
	}
	return all
}

// beside reads the pages that links lead to, all at once and without leaving this one.
func (w *webPilot) beside(links []step) (string, certainty, error) {
	args := []string{"--limit", "12000", "--"}
	for _, s := range links {
		c, err := w.find(&s)
		if err != nil {
			return "", look, err
		}
		if !strings.HasPrefix(c.To, "http") || commitment.Bare(c.Name) || commitment.Consequence(c.Name, nil) != "" {
			return "", look, fail("%d %s is not a link to a page to read: press it instead", c.N, quoted(c.Name))
		}
		if !slices.Contains(args, c.To) {
			args = append(args, c.To)
		}
	}
	r, err := w.act("read", args...)
	if err != nil {
		return "", look, err
	}
	w.model.weighs = len(args) > 4
	return deref(r.Text) + "\n\nyou are still on the page you were on", look, nil
}

// furtherOn is what a page that was read to its end has beyond that.
func (w *webPilot) furtherOn() (string, certainty, error) {
	const all = 200000
	was := w.text(all)
	kind := w.onward()
	now := was
	if kind != "" {
		now = w.text(all)
	}
	if now == was {
		return "", look, repeated("reading again shows nothing new: take a step with one of the controls, or write done: or ask:")
	}
	more := strings.TrimPrefix(now, commonStart(was, now))
	if kind == "list" { // which holds only what is in view, so a screen of it at a time would take a step each
		more = strings.Join(cameIn(strings.Split(was, "\n"), strings.Split(now, "\n")), "\n")
		for last := now; len(more) < 6000 && w.onward() == "list"; last = now {
			if now = w.text(all); now == last {
				break
			}
			more += "\n" + strings.Join(cameIn(strings.Split(last, "\n"), strings.Split(now, "\n")), "\n")
		}
	}
	w.reads, w.onto = 1, true
	return "the page goes on, and has more now:\n" + cut(more, 8000), look, nil
}

func commonStart(a, b string) string {
	x, y := []rune(a), []rune(b)
	n := 0
	for n < min(len(x), len(y)) && x[n] == y[n] {
		n++
	}
	return string(x[:n])
}

// cameIn is the lines that came as a list was scrolled, where some of it still shows what it did, and what is around it
// stays: all but the longest runs that are in both, in their order.
func cameIn(was, now []string) (fresh []string) {
	at := map[string][]int{}
	for i, line := range was {
		at[line] = append(at[line], i)
	}
	var between func(a0, a1, b0, b1 int)
	between = func(a0, a1, b0, b1 int) {
		from, to, size := a0, b0, 0
		runs := map[int]int{} // how long a run ends at each line of was
		for j := b0; j < b1; j++ {
			longer := map[int]int{}
			for _, i := range at[now[j]] {
				if i < a0 || i >= a1 {
					continue
				}
				longer[i] = runs[i-1] + 1
				if longer[i] > size {
					size = longer[i]
					from, to = i-size+1, j-size+1
				}
			}
			runs = longer
		}
		if size == 0 {
			fresh = append(fresh, now[b0:b1]...)
			return
		}
		between(a0, from, b0, to)
		between(from+size, a1, to+size, b1)
	}
	between(0, len(was), 0, len(now))
	return fresh
}

func (w *webPilot) answerDialog(s *step) (string, certainty, error) {
	button := fold(deref(s.name))
	if s.verb != "press" || button != "ok" && button != "cancel" {
		if w.dialog.Type == "prompt" && s.verb == "fill" {
			w.answer = s.text
			return "", look, nil
		}
		return "", look, fail("the browser asks first: %s. %s", quoted(w.dialog.Message), w.ways())
	}
	args := []string{"dismiss"}
	if button == "ok" {
		if args[0] = "accept"; w.answer != nil {
			args = append(args, "--text="+*w.answer)
		}
	}
	w.answer = nil
	r, err := w.act("dialog", args...)
	if err != nil {
		return "", look, err
	}
	w.dialog = nil
	if r.Then != nil && r.Then.Dialog != nil {
		return w.answered(r.Then.Dialog), look, nil
	}
	return w.look("answered, now on page", r.Then), look, nil
}

func (w *webPilot) mail() (string, certainty, error) {
	if stopsShort.Found(w.goal) {
		return "", look, fail("The goal says to stop before confirming the address. Leave the mail to the person")
	}
	if unsent(w.text(20000), w.every()) {
		return "", look, fail("The form still asks for the email address. Finish the form before checking mail")
	}
	w.say("  waiting for the site's mail")
	w.fetched = true
	r, err := w.act("confirm-email")
	if err != nil {
		return "", look, err
	}
	if r.Confirmed == "code" {
		return w.look("the code from the mail is filled in, now on page", nil), look, nil
	}
	now, err := w.act("controls")
	if err != nil {
		return "", look, err
	}
	w.mailed = now.URL
	return w.look("the link in the mail opened, now on page", &r.view), look, nil
}

// search is the controls anywhere on the page whose name holds a text.
func (w *webPilot) search(s *step) (string, certainty, error) {
	wanted := s.said()
	for {
		// Asked for once more, it is another one that is wanted, further on.
		seen, again := w.sought[wanted]
		id := func(c control) string { return c.Name + "\n" + strings.Join(c.Trail, "\n") }
		var found []control
		for {
			r, err := w.act("controls", "--all", "--limit", "40", "--find="+wanted)
			if err != nil {
				return "", look, err
			}
			found = slices.DeleteFunc(r.Controls, func(c control) bool { return seen[id(c)] })
			if len(found) > 0 || !again || !w.further() {
				break
			}
		}
		if len(found) > 0 {
			if !again {
				seen = map[string]bool{}
				w.sought[wanted] = seen
			}
			for _, c := range found {
				seen[id(c)] = true
			}
			return strings.Join(w.linesOf(w.take(found)), "\n"), look, nil
		}
		if again {
			return "", look, repeated("The page has no more with %s than what you were shown", quoted(wanted))
		}
		if !w.further() {
			break
		}
	}
	told := []string{"no control on the page holds " + quoted(wanted)}
	lines := pageLines(w.text(20000))
	for i, line := range lines {
		if !strings.Contains(fold(line), fold(wanted)) || len(told) > 8 {
			continue
		}
		if len([]rune(line)) <= 60 { // a row laid out without a table has each of its cells on a line
			line = strings.Join(lines[max(0, i-1):min(len(lines), i+2)], " / ")
		}
		told = append(told, "but it says: "+quoted(cut(line, 200)))
	}
	if w.drags && len(told) > 1 {
		told = append(told, "To drag what is no control, give its words alone, as the page has them")
	} else if w.drags {
		told = append(told, `A place to drag to may show only once something is held: try drag "its words" to `+quoted(wanted))
	}
	return strings.Join(told, "\n"), look, nil
}

// control is a step on one of the page's.
func (w *webPilot) control(s *step) (string, certainty, error) {
	no := func(err error) (string, certainty, error) { return "", look, err }
	c, err := w.find(s)
	if err != nil {
		return no(err)
	}
	n := c.N
	id, verb := strconv.Itoa(n), s.verb
	if c.is("disabled") && verb != "buy" { // which may wait for the card that buy fills in
		if c, err = w.enabled(s, c); err != nil {
			return no(err)
		}
	}
	name := quoted(c.Name)
	menu := c.Role == "combo box" && !c.is("editable")
	switch {
	case verb == "check":
		return w.check(s, c)
	case verb == "press" && c.Role == "listbox":
		return no(fail(`%d is a list, which a press on takes nothing in: write choose %d %s = "one of its lines"`, n, n, name))
	case verb == "password":
		if _, err := w.act("press", id, "--new-password", "--no-changes"); err != nil {
			return no(err)
		}
		w.fresh(n)
		return id + " holds a new password, saved for the person", sure, nil
	}
	if s.is("fill", "enter") {
		if err := w.madeUp(c, s.said()); err != nil {
			return no(err)
		}
	}
	if s.is("fill", "choose") || verb == "enter" && menu {
		return w.fill(s, c, menu)
	}
	if verb == "buy" && !commitment.Adds(c.Name) {
		w.say("  waiting for your approval on the desktop")
		key := w.state(w.url, verb, n, s.said())
		r, err := w.act("press", id, "--confirm", "--about="+s.said())
		return w.told(r, err, c, key)
	}
	key := w.state(w.url, verb, n, s.said())
	if err := w.once(key, "That step"); err != nil {
		return no(err)
	}
	args := []string{id}
	if verb == "enter" {
		args = append(args, "--text="+s.said(), "--enter")
	}
	r, err := w.act("press", args...)
	return w.told(r, err, c, key)
}

// enabled is a control that was disabled as it is now: often it is only until the fields before it are filled in.
func (w *webPilot) enabled(s *step, c *control) (*control, error) {
	n := c.N
	now := func() {
		if fresh := w.fresh(n); fresh != nil {
			c = fresh
		}
	}
	if now(); c.is("disabled") && w.readOn(n) {
		for until := time.Now().Add(1500 * time.Millisecond); c.is("disabled") && time.Now().Before(until); now() { // as a site that is asked whether a name is taken
			time.Sleep(100 * time.Millisecond)
		}
	}
	if c.is("disabled") {
		why := []string{fmt.Sprintf("%d %s is disabled", n, quoted(c.Name))}
		if news := w.news(w.text(20000)); news != nil {
			why = append(append(why, "and the page now says:"), among(news, 8)...)
		}
		return nil, fail("%s", strings.Join(why, "\n"))
	}
	if name := deref(s.name); name != "" && !alike(c.Name, name) {
		return nil, fail("%d now reads %s", n, quoted(c.Name))
	}
	return c, nil
}

var onOff = map[bool]string{true: "on", false: "off"}

func (w *webPilot) check(s *step, c *control) (string, certainty, error) {
	n := c.N
	if !slices.Contains([]string{"check box", "switch", "radio button"}, c.Role) {
		return "", look, fail("%d is a %s: check is for check boxes, switches and radio buttons", n, c.Role)
	}
	if c.is("checked") == s.on {
		return fmt.Sprintf("%d is already %s", n, onOff[s.on]), sure, nil
	}
	if _, err := w.act("press", strconv.Itoa(n), "--no-changes"); err != nil {
		return "", look, err
	}
	set := func(c *control) bool { return (c != nil && c.is("checked")) == s.on }
	now := w.fresh(n)
	if !set(now) && w.caughtUp(true, nil) && w.entries.by[n] == nil { // the page drew it anew
		now = nil
		if again := w.entries.where(func(e *control) bool { return e.Role == c.Role && e.Name == c.Name && row(e) == row(c) }); again != nil {
			now, n = again[0], again[0].N
		}
	}
	if !set(now) {
		return fmt.Sprintf("%d is still %s", n, onOff[!s.on]), look, nil
	}
	// Choosing one often swaps what stands beside it, such as the button of the plan chosen.
	came := w.linesOf(w.take(w.unlisted))
	told := strings.Join(append([]string{fmt.Sprintf("%d is %s", n, onOff[s.on])}, came...), "\n")
	if came != nil {
		return told, look, nil
	}
	return told, sure, nil
}

// madeUp refuses a name for the person that nothing says.
func (w *webPilot) madeUp(c *control, said string) error {
	who := mailAccount()
	if !who.chosen() || !ownName.Found(c.Name) {
		return nil
	}
	known, made := map[string]bool{}, []string{}
	for _, m := range wordsIn.All(fold(w.goal + " " + who.Name + " " + who.Address + " " + w.text(20000))) {
		known[m.Groups[0]] = true
	}
	for _, m := range wordsIn.All(fold(said)) {
		if !known[m.Groups[0]] {
			made = append(made, m.Groups[0])
		}
	}
	if len(made) == 0 {
		return nil
	}
	return fail("%s is made up: nothing here says %s. Fill in the name the goal gives, or write ask:", quoted(said), quoted(strings.Join(made, " ")))
}

// fill puts a text in a field, or chooses it where the field has a list.
func (w *webPilot) fill(s *step, c *control, menu bool) (string, certainty, error) {
	n, id, text := c.N, strconv.Itoa(c.N), s.said()
	no := func(err error) (string, certainty, error) { return "", look, err }
	if err := w.keeps(c, text); err != nil {
		return no(err)
	}
	r, err := w.act("press", id, "--text="+text, "--no-changes")
	if err != nil {
		switch {
		case failed(err).declined:
			return no(err)
		case (c.Role == "gridcell" || c.Role == "control") && text != "":
			told, err := w.edit(c, text)
			return told, look, err
		case menu:
			told, err := w.pick(n, text)
			return told, sure, err
		}
		return no(err)
	}
	if r.Note != "" {
		return no(fail("%s", r.Note))
	}
	wait := time.Duration(0)
	if c.Role == "combo box" && c.is("editable") || s.verb == "choose" {
		wait = 800 * time.Millisecond
	} else if c.Suggests {
		wait = 900 * time.Millisecond
	}
	came := w.came(n, wait)
	// A field that offers what fits what is typed there takes only one of those.
	if s.verb == "choose" && c.is("editable") {
		if fits := fitting(came, text); len(fits) == 1 {
			if _, err := w.act("press", strconv.Itoa(fits[0].N), "--no-changes"); err != nil {
				return no(err)
			}
			w.fresh(n)
			return id + " = " + quoted(fits[0].Name), sure, nil
		}
	}
	told := id + " = " + quoted(text)
	if came != nil {
		var numbers []int
		for _, e := range came {
			numbers = append(numbers, e.N)
		}
		return strings.Join(append([]string{told}, among(w.linesOf(numbers), 40)...), "\n"), look, nil
	}
	if s.verb == "fill" && c.is("editable") {
		if all := w.suggested(n); len(all) > 0 {
			return told + "\nthe browser suggests for it, in case only one of these is taken: " + quotedAll(all), look, nil
		}
		if mention.Found(text) {
			return told + "\nA person is only mentioned once picked: fill it with a text that ends in @ and the start of the name, then press the one it offers", look, nil
		}
	}
	return told, sure, nil
}

// fitting is those of a list named so, or else that begin so.
func fitting(all []*control, text string) (fits []*control) {
	for _, c := range all {
		if slices.Contains(offeredAs, c.Role) && alike(c.Name, text) {
			fits = append(fits, c)
		}
	}
	for _, c := range all {
		if fits == nil && slices.Contains(offeredAs, c.Role) && begins(fold(c.Name), fold(text)) {
			return slices.DeleteFunc(slices.Clone(all), func(c *control) bool { return !slices.Contains(offeredAs, c.Role) || !begins(fold(c.Name), fold(text)) })
		}
	}
	return fits
}

// edit writes in what is only words until it is pressed, such as a cell of a table or a title.
func (w *webPilot) edit(c *control, text string) (string, error) {
	for _, step := range [][]string{{"press", strconv.Itoa(c.N), "--no-changes"}, {"key", "Return"}} {
		if step[0] == "key" && c.Role != "gridcell" {
			break
		}
		if _, err := w.act(step[0], step[1:]...); err != nil {
			return "", err
		}
		w.came(c.N, 0)
		all := w.every()
		if at := slices.IndexFunc(all, func(e control) bool { return e.is("focused") && e.is("editable") }); at >= 0 {
			w.take(all[at : at+1])
			if _, err := w.act("press", strconv.Itoa(all[at].N), "--text="+text, "--enter"); err != nil {
				return "", err
			}
			w.caughtUp(true, nil)
			return quoted(c.Name) + " is now " + quoted(text), nil
		}
	}
	return "", fail("%d %s did not open to write in: press it and look at what it opens", c.N, quoted(c.Name))
}

// pick chooses from a list that the page draws itself, which is there only once its box is pressed.
func (w *webPilot) pick(n int, text string) (string, error) {
	options := w.entries.where(func(c *control) bool { return c.Role == "option" })
	if now := w.fresh(n); now == nil || !now.is("expanded") || options == nil {
		if _, err := w.act("press", strconv.Itoa(n), "--no-changes"); err != nil {
			return "", err
		}
		options = slices.DeleteFunc(w.came(n, 800*time.Millisecond), func(c *control) bool { return !slices.Contains(offeredAs, c.Role) })
	}
	named := fitting(options, text)
	if len(named) != 1 {
		if len(options) == 0 {
			return "", fail("%d has no list to choose from: look at what it opened", n)
		}
		var lines []string
		for _, c := range among(options, 30) {
			lines = append(lines, w.line(c, true, false))
		}
		return "", fail("%d is open, and offers %s. Press one of them", n, strings.Join(lines, ", "))
	}
	if _, err := w.act("press", strconv.Itoa(named[0].N), "--no-changes"); err != nil {
		return "", err
	}
	w.fresh(n)
	return fmt.Sprintf("%d = %s", n, quoted(named[0].Name)), nil
}

func (w *webPilot) find(s *step) (*control, error) {
	c, err := w.pilot.find(s)
	if err != nil && (w.caughtUp(s.n == nil, s.name) || deref(s.row) != "") {
		return w.pilot.find(s)
	}
	return c, err
}

// drag brings one thing to another. Neither has to be a control: a list has only its heading, and many a line only its words.
func (w *webPilot) drag(s *step) (string, certainty, error) {
	no := func(err error) (string, certainty, error) { return "", look, err }
	sideOf := func(s *step) (string, error) {
		s = &step{verb: "drag", n: s.n, name: s.name, row: s.row}
		c, err := w.find(s)
		if err == nil {
			return strconv.Itoa(c.N), nil
		}
		if s.name == nil || deref(s.row) != "" || len(w.entries.named(*s.name)) > 1 {
			return "", err
		}
		if isDigits(*s.name) {
			return `"` + *s.name + `"`, nil
		}
		return *s.name, nil
	}
	what, err := sideOf(s)
	if err != nil {
		return no(err)
	}
	place, err := sideOf(s.place)
	if err != nil {
		return no(err)
	}
	same := plain([]string{what, place, s.how, w.url})
	if w.dragged == same {
		return no(repeated("That was just done, and is not done again: %s. If that is what the goal asks, write done:", w.lies))
	}
	w.dragged = ""
	r, err := w.act("drag", "--"+s.how+"="+place, "--", what)
	if err != nil {
		if which, _ := failed(err).details["candidates"].([]control); len(which) > 0 {
			return no(fail("%s", strings.Join(append([]string{err.Error() + ", from first to last on the page"}, w.linesOf(w.take(which))...), "\n")))
		}
		return no(err)
	}
	lies, there := r.Lies.said(), r.There != nil && *r.There
	if there {
		w.dragged, w.lies = same, lies
	}
	if r.Already {
		if s.how == "below" || s.how == "after" {
			return lies + "\nTo put it in under that one, as a part of it, write into in place of " + s.how, look, nil
		}
		return lies, sure, nil
	}
	opened, changes := len(r.Opened) > 0, r.Changes
	told, _, err := w.told(r, nil, nil, w.state("drag", what, place))
	if err != nil {
		return no(err)
	}
	w.caughtUp(true, nil)
	if strings.HasPrefix(told, "it went through") {
		told = lies
	} else {
		if opened || changes != nil && (changes.Dialog != nil || changes.Navigated || changes.Difference != nil && changes.Moved) {
			there = false
		}
		told = lies + "\n" + told
	}
	if there {
		return told, sure, nil
	}
	return told, look, nil
}

// further is whether the page came with more at its end. It is not asked again of one that did not, or that goes on for
// long: what a page loads takes a second or so each time, and may go on without end.
func (w *webPilot) further() bool {
	if w.ends[w.url] < mostOn {
		w.ends[w.url] += map[string]int{"list": 1, "load": 8, "": mostOn}[w.onward()]
	}
	return w.ends[w.url] < mostOn
}

// emptied is a field filled in before that lost what it was given once it was left, as one does that wants a choice made.
func (w *webPilot) emptied(n int) string {
	was := w.filled
	w.filled = 0
	if was == 0 || was == n {
		return ""
	}
	controls := w.every()
	now := func(k int) *control {
		if at := slices.IndexFunc(controls, func(c control) bool { return c.N == k }); at >= 0 {
			return &controls[at]
		}
		return nil
	}
	shows := func(text string) bool { return strings.Contains(fold(w.text(20000)), fold(text)) }
	if now(was) == nil {
		// A value that turns into a field when pressed often drops what is typed there unless Enter is.
		text := w.held[was]
		if (n == 0 || n < was) && w.at == w.url && text != "" && !shows(text) &&
			!slices.ContainsFunc(controls, func(c control) bool { return c.value() == text }) {
			return "\nThe field with " + quoted(text) + " is gone, and the page does not show that text: open it again and write enter in place of fill"
		}
		return ""
	}
	empty := func(k int) bool { c := now(k); return c != nil && c.Value != nil && *c.Value == "" && c.is("editable") }
	// One that took an address or a tag shows it beside the field, which is then empty for the next.
	if !empty(was) || shows(w.held[was]) {
		return ""
	}
	var lost []string
	for _, k := range w.entries.order {
		if text := w.held[k]; text != "" && k != n && empty(k) && !shows(text) {
			lost = append(lost, fmt.Sprintf("%d %s", k, quoted(w.entries.by[k].Name)))
		}
	}
	if len(lost) > 1 {
		return "\n" + strings.Join(lost, ", ") + " are empty again: fill each and press what it offers, or write enter in place of fill"
	}
	return "\n" + strings.Join(lost, ", ") + " is empty again: fill it and press what it offers, or write enter in place of fill"
}

// caughtUp takes the page as it is now, which may have drawn more since it was listed, or the same anew. Whether it had. A
// number stays known when it is gone, so that a step which gives it is told so.
func (w *webPilot) caughtUp(forget bool, name *string) bool {
	now := w.every()
	gone := false
	if forget && now != nil {
		for _, n := range slices.Clone(w.entries.order) {
			if !slices.ContainsFunc(now, func(c control) bool { return c.N == n }) {
				w.entries.drop(n)
				gone = true
			}
		}
	}
	w.freshen(now)
	took := w.take(w.unlisted) != nil
	if w.partial && deref(name) != "" { // of a page too long to be told whole, only what is looked for
		took = w.take(slices.DeleteFunc(now, func(c control) bool { return !alike(c.Name, *name) })) != nil || took
	}
	return took || gone
}

// came is the controls that came with what was put in a field, such as what it offers for it. Those take a moment.
func (w *webPilot) came(n int, wait time.Duration) (all []*control) {
	for until := time.Now().Add(wait); ; time.Sleep(80 * time.Millisecond) {
		if w.fresh(n); w.unlisted != nil || !time.Now().Before(until) {
			for _, k := range w.take(w.unlisted) {
				all = append(all, w.entries.by[k])
			}
			return all
		}
	}
}

// changed is whether the page comes to say something else than when last read, as one does that is still at it.
func (w *webPilot) changed() bool {
	for until := time.Now().Add(2 * time.Second); time.Now().Before(until); time.Sleep(150 * time.Millisecond) {
		if w.text(8000) != w.read {
			return true
		}
	}
	return false
}

// fresh is a control as it reads now, or was when it is gone.
func (w *webPilot) fresh(n int) *control {
	w.freshen(w.every())
	return w.entries.by[n]
}

func (w *webPilot) freshen(controls []control) {
	var known, others []control
	for _, c := range controls {
		if w.entries.by[c.N] != nil {
			known = append(known, c)
		} else if c.Name != "" || c.Trail != nil || c.is("editable") {
			others = append(others, c)
		}
	}
	w.take(known)
	if w.unlisted = others; w.partial {
		w.unlisted = nil
	}
}

// told is what a press did to the page, and whether the model should look before it goes on.
func (w *webPilot) told(r *result, err error, acted *control, key string) (string, certainty, error) {
	if err != nil {
		return "", look, err
	}
	// Not one the browser opened on its own, as an extension does to greet the person.
	for _, t := range slices.Backward(r.Opened) {
		if t.FromPage {
			w.behind = append(w.behind, max(w.currentTab(), 1))
			if _, err := w.act("tab", strconv.Itoa(t.N)); err != nil {
				return "", look, err
			}
			return w.look("a new tab opened, now on page", nil), look, nil
		}
	}
	c := r.Changes
	switch {
	case r.Asked != "":
		return r.Asked, look, nil
	case c == nil:
		c = &changes{}
	case c.Dialog != nil:
		return w.answered(c.Dialog), look, nil
	case c.Closed:
		return tabClosed, look, nil
	case c.Navigated || c.Difference != nil && c.Moved:
		return w.look("now on page", &c.view), look, nil
	}
	d := c.Difference
	if d == nil {
		d = &Difference{}
	}
	came := slices.DeleteFunc(w.take(d.New), func(n int) bool { return acted != nil && n == acted.N })
	lines := among(w.linesOf(came), 60)
	present, left := w.every(), []string{}
	for _, e := range d.Gone {
		if was := w.entries.by[e.N]; was != nil && present != nil && !(acted != nil && e.N == acted.N) && !slices.ContainsFunc(present, func(c control) bool { return c.N == e.N }) {
			left = append(left, quoted(was.Name))
			w.entries.drop(e.N)
		}
	}
	if len(left) > 0 {
		lines = append(lines, "gone: "+strings.Join(among(left, 12), ", "))
	}
	for _, text := range among(w.news(w.text(20000)), 15) {
		lines = append(lines, "now says: "+quoted(text))
	}
	if d.Refused != nil {
		lines = append([]string{"not sent: " + quoted(d.Refused.Name) + " says " + quoted(d.Refused.Why)}, lines...)
	}
	w.tried[key] = len(lines) == 0
	w.unread = w.unread || len(lines) > 0
	switch {
	case d.Refused != nil:
		return "", look, fail("%s", strings.Join(lines, "\n"))
	case len(lines) == 0:
		return nothingShown, unseen, nil
	}
	return strings.Join(lines, "\n"), look, nil
}
