// Package rx is regular expressions with what Go's own leave out: lookaround, and a \b and \w that know letters beyond ASCII.
// In a set, \d goes before \W: regexp2 forgets what follows a \W there.
package rx

import (
	"strings"
	"sync"
	"unicode/utf8"

	"github.com/dlclark/regexp2"
)

// joiners are letters to regexp2, so that a word with one at its end would be another. One that is as long, and none, stands in.
var joiners = strings.NewReplacer("\u200c", "\u200b", "\u200d", "\u200b")

type Pattern struct{ compiled func() *regexp2.Regexp }

// Match is one match: its groups, the whole of it first, and the text around it.
type Match struct {
	Groups        []string
	Before, After string
}

// New is compiled when it is first needed: a command that asks nothing of it pays nothing for it.
func New(text string) Pattern {
	return Pattern{sync.OnceValue(func() *regexp2.Regexp { return regexp2.MustCompile(text, regexp2.None) })}
}

// The errors left out here are of a timeout, and none is set.

func (p Pattern) Found(text string) bool {
	ok, _ := p.compiled().MatchString(joiners.Replace(text))
	return ok
}

// Starts is whether the match found first is at the start.
func (p Pattern) Starts(text string) bool {
	m, _ := p.compiled().FindStringMatch(joiners.Replace(text))
	return m != nil && m.Index == 0
}

// Find is the groups of the first match, or nil.
func (p Pattern) Find(text string) []string {
	if m, _ := p.compiled().FindStringMatch(joiners.Replace(text)); m != nil {
		return groups(m)
	}
	return nil
}

func (p Pattern) All(text string) (all []Match) {
	at, runes := 0, 0 // the same place in bytes and in letters
	to := func(n int) int {
		for ; runes < n; runes++ {
			_, size := utf8.DecodeRuneInString(text[at:])
			at += size
		}
		return at
	}
	for m, _ := p.compiled().FindStringMatch(joiners.Replace(text)); m != nil; m, _ = p.compiled().FindNextMatch(m) {
		before := text[:to(m.Index)]
		all = append(all, Match{groups(m), before, text[to(m.Index+m.Length):]})
	}
	return all
}

func (p Pattern) Replace(text, with string) string {
	left, _ := p.compiled().Replace(joiners.Replace(text), with, -1, -1)
	return left
}

func groups(m *regexp2.Match) (all []string) {
	for _, g := range m.Groups() {
		all = append(all, g.String())
	}
	return all
}
