// Package commitment tells whether pressing something may do what cannot be taken back.
package commitment

import (
	"regexp"
	"slices"
	"strings"
	"sync"
	"unicode"

	"golang.org/x/text/cases"
	"golang.org/x/text/unicode/norm"

	"omarchy-computer/rx"
)

const (
	Erases = "This may permanently erase data, including the only copy."
	Sends  = "This may send or publish content to other people."
	Spends = "This may spend money or place a binding order."
)

type rule struct {
	pattern rx.Pattern
	loss    string
}

type phrases struct{ text, loss string }

var (
	shortcut  = regexp.MustCompile(`\s*[(\[][^()\[\]]*[)\]]\s*$`)
	sentences = regexp.MustCompile(`[.?!\n。？！؟]+`)
	asking    = regexp.MustCompile(`[^.?!\n。？！؟]+[?？؟]`)
	aim       = regexp.MustCompile(` (?:to|for) `)
)

func isWord(r rune) bool {
	return r == '_' || unicode.IsLetter(r) || unicode.IsNumber(r)
}

// words is text as plain lowercase words, without accents, invisible characters, a toolkit's mnemonic marks or a shortcut
// in brackets at the end.
func words(text string) string {
	if cut := shortcut.ReplaceAllString(text, ""); cut != "" {
		text = cut
	}
	folded := []rune(cases.Fold().String(norm.NFKD.String(text)))
	folded = slices.DeleteFunc(folded, func(r rune) bool { return unicode.In(r, unicode.Mn, unicode.Cf) })
	var plain []rune
	for i, r := range folded {
		// An apostrophe holds a word together (don't), and _ or & before a letter only marks its shortcut key.
		if strings.ContainsRune("'’`", r) || (r == '_' || r == '&') && i+1 < len(folded) && isWord(folded[i+1]) {
			continue
		}
		plain = append(plain, r)
	}
	return strings.Join(strings.FieldsFunc(string(plain), func(r rune) bool { return !isWord(r) }), " ")
}

func set(text string) map[string]bool {
	all := map[string]bool{}
	for _, phrase := range strings.FieldsFunc(text, func(r rune) bool { return r == '|' || r == '\n' }) {
		all[words(phrase)] = true
	}
	return all
}

// either is a pattern of all the phrases, the longest first.
func either(text string) string {
	var all []string
	for phrase := range set(text) {
		all = append(all, phrase)
	}
	slices.SortFunc(all, func(a, b string) int {
		if len(a) != len(b) {
			return len(b) - len(a)
		}
		return strings.Compare(a, b)
	})
	return strings.Join(all, "|")
}

var (
	bares    = sync.OnceValue(func() map[string]bool { return set(yes) })
	ordinary = sync.OnceValue(func() map[string]bool { return set(ordinaryYes) })
	joined   = sync.OnceValue(func() []rule { return rules(unspaced, func(some string) string { return some }) })
	spaced   = sync.OnceValue(func() []rule {
		return rules(elsewhere, func(some string) string { return `^(?:` + some + `)(?!\w)|(?<!\w)(?:` + some + `)$` })
	})
	anywhere = sync.OnceValue(func() []rule {
		return rules(elsewhere, func(some string) string { return `(?<!\w)(?:` + some + `)(?!\w)` })
	})
	unsaved = sync.OnceValue(func() rx.Pattern {
		var some []string
		for phrase := range set(elsewhere[0].text) {
			if negated.Found(phrase) {
				some = append(some, phrase)
			}
		}
		return rx.New(`(?<!\w)(?:` + strings.Join(some, "|") + `)(?!\w)`)
	})
)

func rules(all []phrases, as func(string) string) (made []rule) {
	for _, p := range all {
		made = append(made, rule{rx.New(as(either(p.text))), p.loss})
	}
	return made
}

// Chooses is whether a press on it only chooses how to pay, as the switch between paying by the month and by the year does.
func Chooses(label, role string) bool {
	return slices.Contains([]string{"checkbox", "radio", "switch", "menuitemradio", "option", "tab"}, role) && paysHow.Starts(words(label))
}

// Adds is whether it puts something in a shop's cart, which buys nothing yet.
func Adds(label string) bool { return addsToCart.Starts(words(label)) }

// Bare is whether a label only says yes, so what it does is in the question beside it.
func Bare(label string) bool { return bares()[words(label)] }

// Answers is whether a label answers the text around it, which is a dialog's or only what stands nearby. An ordinary word
// such as Replace answers what stands nearby only if that asks a question about it.
func Answers(label string, dialog bool, text string) bool {
	return Bare(label) && (dialog || !ordinary()[words(label)] || putTo(label, text))
}

func putTo(label, text string) bool {
	first := strings.Fields(words(label))[0]
	for _, asked := range asking.FindAllString(text, -1) {
		said := words(asked)
		if slices.Contains(strings.Fields(said), first) || loss(statement(said)) != "" {
			return true
		}
	}
	return false
}

// statement is what is asked, without the asking.
func statement(said string) string { return yesFirst.Replace(askedFirst.Replace(said, ""), "") }

// Consequence is what a press on this label may do that cannot be taken back, or nothing. question reads the text of the
// dialog the label sits in, and is asked only when the label says nothing by itself.
func Consequence(label string, question func() string) string {
	said := words(label)
	if !bares()[said] {
		return loss(statement(said))
	}
	if question == nil {
		return ""
	}
	return Asked(question())
}

func loss(said string) string {
	said = unsavedOnes.Replace(said, "")
	what := aim.Split(said, 2)[0] // Send message to Help Desk is no page of help
	for _, r := range english {
		// Send options is a menu, while Send message history sends it.
		if r.pattern.Starts(said) && (r.loss == Erases || !information.Found(what) || r.loss == Sends && len(strings.Fields(what)) > 2) {
			return r.loss
		}
	}
	for _, r := range joined() {
		if undone(r.pattern, said) && (r.loss == Erases || !unspacedInformation.Found(said)) {
			return r.loss
		}
	}
	if negated.Found(said) {
		if unsaved().Found(said) {
			return Erases
		}
		return ""
	}
	if len(strings.Fields(said)) <= 8 { // a longer text that ends in such a verb is a sentence about it
		return first(spaced(), said)
	}
	return ""
}

// undone is whether it is said anywhere as something still to do.
func undone(p rx.Pattern, said string) bool {
	for _, m := range p.All(said) {
		if !doneBefore.Found(m.Before) && !doneAfter.Found(m.After) {
			return true
		}
	}
	return false
}

func first(all []rule, said string) string {
	for _, r := range all {
		if r.pattern.Found(said) {
			return r.loss
		}
	}
	return ""
}

// Asked is what saying yes to a question may do that cannot be taken back, or nothing.
func Asked(question string) string {
	for _, sentence := range sentences.Split(question, -1) {
		if said := words(sentence); said != "" {
			if lost := loss(statement(said)); lost != "" {
				return lost
			}
		}
	}
	whole := words(question)
	for _, all := range [][]rule{questions, joined(), anywhere()} {
		if lost := first(all, whole); lost != "" {
			return lost
		}
	}
	return ""
}
