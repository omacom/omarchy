package main

import (
	"encoding/json"
	"fmt"
	"iter"
	"os"
	"path/filepath"
	"slices"
	"strings"

	"omarchy-computer/rx"
)

// way that got something done on a site or in an app before, for the model to follow at once instead of finding it anew.
type worked struct {
	Goal  string   `json:"goal"`
	Steps []string `json:"steps"`
}

const (
	mostKept    = 20 // ways for one site or app
	longestWay  = 15 // steps, as a longer one had much of the looking around in it
	recallsPart = `

Not from the page but from your own notes, this is how you got something like it done here before: "%s"
%s
Where this goal is alike, write all the steps it takes in one reply now, by name, with what this goal says instead of what that one did. Things may have changed: if a step is not done, go on by what you see.`
)

// anywhere is the place of a task that starts on no site.
const anywhere = "web"

// credential is what else is not to be kept: names of what lets one in, and the long run of signs that it often is.
var credential = rx.New(`(?i)authori[sz]ation|\btoken|\bbearer\b|credential|\b(api|access|private).?key|[a-z0-9_]{24,}`)

var asNumbered = rx.New(`^\s*(\w+) \d+ (?=")`)

// byItsName is a step without the number that its control happened to have.
func byItsName(line string) string { return asNumbered.Replace(strings.TrimSpace(line), "$1 ") }

func waysKept() (all map[string][]worked) {
	kept, _ := os.ReadFile(state("agent-computer-ways.json"))
	json.Unmarshal(kept, &all)
	return all
}

// alikeness is how many of the words of the shorter of two goals are in the other, from 0 to 1.
func alikeness(a, b string) float64 {
	of := func(goal string) (words []string) {
		for _, m := range wordsIn.All(fold(goal)) {
			words = append(words, m.Groups[0])
		}
		slices.Sort(words)
		return slices.Compact(words)
	}
	one, other := of(a), of(b)
	both := 0
	for _, word := range one {
		if slices.Contains(other, word) {
			both++
		}
	}
	return float64(both) / float64(max(1, min(len(one), len(other))))
}

// recall is what to tell the model of the way that got the most similar goal done in this place. A server elsewhere is not
// told what was done here before.
func (p *pilot) recall(place string) string {
	p.place = place
	if place == "" || p.model == nil || !p.model.local {
		return ""
	}
	var best worked
	most := 0.6
	for _, way := range waysKept()[place] {
		if by := alikeness(way.Goal, p.goal); by >= most {
			best, most = way, by
		}
	}
	if best.Steps == nil {
		return ""
	}
	p.known, p.same = best.Steps, best.Goal == p.goal
	return fmt.Sprintf(recallsPart, best.Goal, strings.Join(best.Steps, "\n"))
}

// follows is whether a step is the next one of the way known, so that what it leads to is no surprise.
func (p *pilot) follows(s *step) bool {
	if len(p.known) == 0 {
		return false
	}
	then := p.parse(p.known[0])
	if then == nil || then.verb != s.verb {
		return false
	}
	if s.name == nil { // a key, or an address to open
		return then.name == nil && then.said() == s.said()
	}
	return alike(deref(then.name), *s.name)
}

// again is the steps that did this very thing before, for a reply, so that the model is asked only once they are done, or
// where the page no longer goes along.
func (p *pilot) again() iter.Seq2[string, error] {
	return func(yield func(string, error) bool) {
		for _, line := range slices.Clone(p.known) {
			if p.known == nil || !yield(line+"\n", nil) {
				return
			}
		}
	}
}

// learn keeps how the goal was reached, if that went straight there, up to what is decided anew each time.
func (p *pilot) learn() {
	if p.edited || secretLabel.Found(p.goal) || credential.Found(p.goal) {
		return
	}
	var way []string
	for _, s := range p.steps {
		line, then := byItsName(s.Step), p.parse(s.Step)
		if !s.OK || then == nil || slices.Contains(way, line) || then.is("back", "window", "web") || secretLabel.Found(deref(then.name)) || credential.Found(line) {
			return
		}
		if then.is("buy", "order", "mail", "password") || then.is("press", "check") && asksFirst(deref(then.name)) {
			break
		}
		if !then.is("read", "find") {
			way = append(way, line)
		}
	}
	if p.place == "" || len(way) < 2 || len(way) > longestWay {
		return
	}
	path := state("agent-computer-ways.json")
	os.MkdirAll(filepath.Dir(path), 0o755)
	locked(path+".lock", func() error { // one that is not kept is found anew
		all := waysKept()
		if all == nil {
			all = map[string][]worked{}
		}
		kept := slices.DeleteFunc(all[p.place], func(w worked) bool { return w.Goal == p.goal })
		all[p.place] = append(kept[max(0, len(kept)-mostKept+1):], worked{p.goal, way})
		return replaceFile(path, plain(all))
	})
}
