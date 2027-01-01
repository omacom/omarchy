package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"reflect"
	"slices"
	"strings"
	"unicode"
	"unicode/utf8"

	"golang.org/x/text/cases"
)

// control is one of a page's, as its script describes it.
type control struct {
	N         int      `json:"n"`
	Role      string   `json:"role"`
	Name      string   `json:"name"`
	Value     *string  `json:"value,omitempty"`
	States    []string `json:"states,omitempty"`
	Suggests  bool     `json:"suggests,omitempty"`
	Offscreen bool     `json:"offscreen,omitempty"`
	To        string   `json:"to,omitempty"`
	Trail     []string `json:"trail,omitempty"`
	Stale     bool     `json:"stale,omitempty"`
	Seen      bool     `json:"seen,omitempty"`

	// Of a control in an app.
	path       []int
	cut, boxed bool // its value is only the first of it, and it is a field that also offers choices
}

func (c control) is(state string) bool { return slices.Contains(c.States, state) }

func (c control) value() string {
	if c.Value == nil {
		return ""
	}
	return *c.Value
}

type Page struct {
	Title string `json:"title"`
	URL   string `json:"url"`
}

type Listing struct {
	Controls  []control       `json:"controls"`
	Above     int             `json:"above"`
	Below     int             `json:"below"`
	Truncated bool            `json:"truncated"`
	Puzzle    bool            `json:"puzzle,omitempty"`
	Solved    bool            `json:"solved,omitempty"`
	Drags     json.RawMessage `json:"drags,omitempty"` // null where nothing that can be dragged was found
}

// view is a page as a command tells of it, or the dialog that is in its way.
type view struct {
	*Page
	*Listing
	Text      *string `json:"text,omitempty"`
	Total     int     `json:"total,omitempty"`
	Bare      bool    `json:"bare,omitempty"`
	Navigated bool    `json:"navigated,omitempty"`
	Note      string  `json:"note,omitempty"`
	Dialog    *dialog `json:"dialog,omitempty"`
}

type refusal struct {
	Name string `json:"name"`
	Why  string `json:"why"`
}

type Difference struct {
	On      Page      `json:"page"`
	New     []control `json:"new"`
	Gone    []control `json:"gone"`
	Same    int       `json:"same"`
	Moved   bool      `json:"moved,omitempty"`
	Refused *refusal  `json:"refused,omitempty"`
}

// changes are what an action did to the tab: a new page, a dialog, or other controls.
type changes struct {
	view
	*Difference
	Closed bool `json:"closed,omitempty"`
}

type newTab struct {
	N        int    `json:"n"`
	Title    string `json:"title"`
	URL      string `json:"url"`
	Current  *bool  `json:"current,omitempty"`
	FromPage bool   `json:"from_page,omitempty"`
}

type savedFile struct {
	Path  string `json:"path"`
	Bytes int64  `json:"bytes"`
}

// Lies is where what was dragged came to lie. There is nil where that cannot be told.
type Lies struct {
	Dragged string   `json:"dragged"`
	How     string   `json:"-"` // in JSON the place is under it, as in "before": "Milk"
	Place   string   `json:"-"`
	There   *bool    `json:"there"`
	Order   []string `json:"order"`
	Sorted  bool     `json:"sorted"`
	Already bool     `json:"already,omitempty"`
}

// result is what a command came to. Each fills in what it has to tell.
type result struct {
	view
	*Lies
	Pressed    *control   `json:"pressed,omitempty"`
	Filled     *control   `json:"filled,omitempty"`
	Entered    bool       `json:"entered,omitempty"`
	Typed      int        `json:"typed,omitempty"`
	Keys       []string   `json:"keys,omitempty"`
	Changes    *changes   `json:"changes,omitempty"`
	Opened     []newTab   `json:"opened,omitempty"`
	Asked      string     `json:"asked,omitempty"`
	Closed     any        `json:"closed,omitempty"` // the tab that was, or true of the one an action was in
	Tabs       []newTab   `json:"tabs,omitzero"`
	Quit       string     `json:"quit,omitempty"`
	Answered   string     `json:"answered,omitempty"`
	Message    string     `json:"message,omitempty"`
	Then       *view      `json:"page,omitempty"`
	Path       string     `json:"path,omitempty"`
	Width      int        `json:"width,omitempty"`
	Height     int        `json:"height,omitempty"`
	Downloaded *savedFile `json:"downloaded,omitempty"`
	Confirmed  string     `json:"confirmed,omitempty"`
	From       string     `json:"from,omitempty"`
	Offers     []offer    `json:"offers,omitzero"`
	Placed     *placed    `json:"placed,omitempty"`
	Use        string     `json:"use,omitempty"`
	Card       string     `json:"card,omitempty"`
	Outcome    *outcome   `json:"outcome,omitempty"`
}

// MarshalJSON has the place that something was dragged to under how it was, as in "before": "Milk".
func (r result) MarshalJSON() ([]byte, error) {
	type bare result
	out := plain(bare(r))
	if r.Lies != nil {
		out = strings.TrimSuffix(plain(object{r.How: r.Place}), "}") + "," + out[1:]
	}
	return []byte(out), nil
}

// plain is a value as JSON, with every letter as it is.
func plain(value any) string {
	var out bytes.Buffer
	encoder := json.NewEncoder(&out)
	encoder.SetEscapeHTML(false)
	if err := encoder.Encode(value); err != nil {
		panic(err) // only what this program made itself is encoded
	}
	return strings.TrimSuffix(out.String(), "\n")
}

func quoted(text string) string { return plain(text) }

func quotedAll(all []string) string {
	said := make([]string, len(all))
	for i, one := range all {
		said[i] = quoted(one)
	}
	return strings.Join(said, ", ")
}

func same(a, b any) bool { return reflect.DeepEqual(a, b) }

func fold(text string) string { return cases.Fold().String(text) }

func words(text string) string { return strings.Join(strings.Fields(text), " ") }

func cut(text string, most int) string {
	if letters := []rune(text); len(letters) > most {
		return string(letters[:most])
	}
	return text
}

// begins is whether a label starts with words and a word ends there: "Save" begins "Save as…", "new" does not "News".
func begins(label, words string) bool {
	rest, ok := strings.CutPrefix(label, words)
	next, _ := utf8.DecodeRuneInString(rest)
	return ok && (rest == "" || !unicode.IsLetter(next) && !unicode.IsNumber(next))
}

func (c control) line() string {
	said := fmt.Sprintf("%d %s %s", c.N, c.Role, quoted(c.Name))
	if c.Value != nil {
		said += " = " + quoted(*c.Value)
	}
	if len(c.States) > 0 {
		said += " [" + strings.Join(c.States, " ") + "]"
	}
	return said
}

func (p Page) line() string { return "page " + quoted(p.Title) + " " + p.URL }

func (d *dialog) lines() []string {
	return []string{"the page opened a " + d.Type + " dialog: " + quoted(d.Message), "answer it with omarchy agent browser dialog accept or dismiss"}
}

func (v *view) lines() []string {
	if v.Dialog != nil {
		return v.Dialog.lines()
	}
	lines := []string{v.line()}
	for _, c := range v.Controls {
		if said := c.line(); c.Offscreen {
			lines = append(lines, said+" [offscreen]")
		} else {
			lines = append(lines, said)
		}
	}
	if len(v.Controls) == 0 {
		if v.Above == 0 && v.Below == 0 {
			lines = append(lines, "no controls in view")
		} else {
			lines = append(lines, "no controls in view here")
		}
	}
	if v.Puzzle {
		lines = append(lines, "the page waits for its check that a person is there: ask the person to answer it")
	}
	var more []string
	if v.Below > 0 {
		more = append(more, fmt.Sprintf("%d more below", v.Below))
	}
	if v.Above > 0 {
		more = append(more, fmt.Sprintf("%d above", v.Above))
	}
	if more != nil {
		lines = append(lines, strings.Join(more, ", ")+": scroll, or controls --find or --all")
	}
	if v.Truncated {
		lines = append(lines, "Stopped at the limit: pass --limit for more, or narrow with --find")
	}
	if v.Note != "" {
		lines = append(lines, v.Note)
	}
	return lines
}

const tabClosed = "the tab closed: omarchy agent browser tabs lists the others, and tab <number> chooses one"

func (c *changes) lines() []string {
	switch {
	case c.Closed:
		return []string{tabClosed}
	case c.Dialog != nil:
		return c.Dialog.lines()
	case c.Navigated:
		return append([]string{"now:"}, c.view.lines()...)
	}
	page := "now " + quoted(c.On.Title)
	if c.Moved {
		page = c.On.line()
	}
	var lines []string
	if c.Refused != nil {
		lines = append(lines, "not sent: "+quoted(c.Refused.Name)+" says "+quoted(c.Refused.Why))
	}
	if len(c.New) == 0 && len(c.Difference.Gone) == 0 {
		return append(lines, page+": no controls changed in view (text is not compared: omarchy agent browser read)")
	}
	var counts []string
	if len(c.New) > 0 {
		counts = append(counts, fmt.Sprintf("%d new or changed", len(c.New)))
	}
	if len(c.Difference.Gone) > 0 {
		counts = append(counts, fmt.Sprintf("%d gone from view", len(c.Difference.Gone)))
	}
	lines = append(lines, page+": "+strings.Join(append(counts, fmt.Sprintf("%d as before", c.Same)), ", "))
	for _, e := range c.New[:min(len(c.New), mostNew)] {
		lines = append(lines, e.line())
	}
	if more := len(c.New) - mostNew; more > 0 {
		lines = append(lines, fmt.Sprintf("%d more: omarchy agent browser controls", more))
	}
	return lines
}

var hows = map[string]string{"to": "in", "before": "before", "after": "after", "above": "above", "below": "below", "left": "left of", "right": "right of"}

// said is where what was dragged lies now.
func (l *Lies) said() string {
	what, place := quoted(l.Dragged), hows[l.How]+" "+quoted(l.Place)
	there := l.There != nil && *l.There
	said := what + " was dragged, but is not " + place
	switch {
	case l.Already:
		said = what + " is already " + place
	case there:
		said = what + " is now " + place
	case l.How == "to":
		said = what + " was dropped there"
	}
	count := func(name string) (n int) {
		for _, one := range l.Order {
			if one == name {
				n++
			}
		}
		return n
	}
	if l.How == "to" && l.Sorted && count(l.Dragged) == 1 && count(l.Place) == 1 {
		switch slices.Index(l.Order, l.Dragged) - slices.Index(l.Order, l.Place) {
		case -1:
			said = what + " is now right before " + quoted(l.Place)
		case 1:
			said = what + " is now right after " + quoted(l.Place)
		}
	}
	if (there || l.How != "to" || l.Sorted) && len(l.Order) > 1 && len(l.Order) <= 20 {
		var all []string
		for n, one := range l.Order {
			all = append(all, fmt.Sprintf("%d. %s", n+1, one))
		}
		said += ". The order there: " + strings.Join(all, ", ")
	}
	return said
}

// render is a result in a few short lines, which a model reads at a glance, instead of JSON it pays for in tokens.
func (r *result) render(verb string) string {
	var lines []string
	say := func(format string, args ...any) { lines = append(lines, fmt.Sprintf(format, args...)) }
	switch {
	case r.Outcome != nil:
		return r.Outcome.Answer
	case verb == "shop" && r.Placed != nil:
		p := r.Placed
		return "order placed: " + p.What + " for " + p.Total + " at " + p.Shop + ", order " + p.Order
	case verb == "shop" && r.Page == nil && r.Dialog == nil:
		return listed(r.Offers)
	case r.Confirmed == "code":
		return "filled in the code that " + r.From + " sent"
	case verb == "wallet" && r.Use == "saved":
		return "pays with the saved card"
	case verb == "wallet" && r.Use != "":
		return "pays with a one-time card from " + wallets[r.Use].name + ", for each order you approve there"
	case verb == "wallet" && r.Card != "":
		return "saved the card ending " + r.Card + ": it is typed in only where you approve a purchase"
	case verb == "wallet":
		return "no card is saved"
	case verb == "quit" && r.Quit == "closed":
		return "browser closed"
	case verb == "quit":
		return "browser was not running"
	case r.Downloaded != nil:
		return fmt.Sprintf("downloaded %s (%d bytes)", quoted(r.Downloaded.Path), r.Downloaded.Bytes)
	case verb == "read":
		said := r.line() + "\n" + *r.Text
		if more := r.Total - utf16Length(*r.Text); more > 0 {
			said += fmt.Sprintf("\n… %d more characters: pass --limit", more)
		}
		return said
	case verb == "screenshot":
		return fmt.Sprintf("%s %dx%d\n%s", r.Path, r.Width, r.Height, r.line())
	case verb == "tabs" && len(r.Tabs) == 0:
		return "no tabs"
	case verb == "tabs":
		for _, t := range r.Tabs {
			if said := fmt.Sprintf("%d %s %s", t.N, quoted(t.Title), t.URL); *t.Current {
				say("%s [current]", said)
			} else {
				say("%s", said)
			}
		}
		return strings.Join(lines, "\n")
	case verb == "close":
		p := r.Closed.(Page)
		return "closed " + quoted(p.Title) + " " + p.URL
	case verb == "dialog":
		if done := "dismissed"; r.Answered == "accept" {
			say("dialog accepted: %s", quoted(r.Message))
		} else {
			say("dialog %s: %s", done, quoted(r.Message))
		}
		if r.Then != nil {
			lines = append(lines, r.Then.lines()...)
		}
		return strings.Join(lines, "\n")
	case r.Pressed != nil:
		say("pressed %s", r.Pressed.line())
	case r.Filled != nil:
		if say("filled %s", r.Filled.line()); r.Entered {
			lines[0] += " and pressed Enter"
		}
		if r.Note != "" {
			say("%s", r.Note)
		}
	case r.Typed > 0:
		say("typed %d characters", r.Typed)
	case r.Lies != nil:
		say("%s", r.Lies.said())
	case r.Keys != nil:
		say("sent %s", strings.Join(r.Keys, " "))
	default:
		return strings.Join(r.view.lines(), "\n")
	}
	switch {
	case r.Changes != nil:
		lines = append(lines, r.Changes.lines()...)
	case r.Closed != nil:
		say(tabClosed)
	case r.Dialog != nil:
		lines = append(lines, r.Dialog.lines()...)
	}
	for _, t := range r.Opened {
		say("opened tab %d: %s %s (omarchy agent browser tab %d goes there)", t.N, quoted(t.Title), t.URL, t.N)
	}
	if r.Asked != "" {
		say("%s", r.Asked)
	}
	return strings.Join(lines, "\n")
}

// utf16Length is how a page counts letters.
func utf16Length(text string) (n int) {
	for _, r := range text {
		n += max(1, len(string(r))/4*2)
	}
	return n
}
