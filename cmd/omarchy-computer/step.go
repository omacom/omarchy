package main

import (
	"encoding/json"
	"fmt"
	"slices"
	"strconv"
	"strings"
	"unicode/utf8"

	"omarchy-computer/rx"
)

// step is one line of a model's reply as something to do.
type step struct {
	verb      string
	n         *int // the number of the control, where one is given
	name, row *string
	text      *string
	on        bool
	err       string // why it is not whole
	// Of a drag: where to, and what is there. Of an order: which offer, and how many of it.
	how             string
	place           *step
	offer, quantity string
	at              [2]int // of a click in a picture
}

func (s *step) said() string { return deref(s.text) }

func (s *step) is(verbs ...string) bool { return slices.Contains(verbs, s.verb) }

const inQuotes = `"(?:[^"\\]|\\.)*"`

var (
	stepLine = rx.New("(?i)^(?:[-*\u2022]\\s+|\\d+[.)]\\s+)?[`]?(press|check|fill|enter|choose|key|read|window|done|ask)\\b\\s*:?\\s*(.*?)[`]?$")
	// A step right behind a remark on its line, as in I'll save it.press 3 "Save": some servers join the two.
	joinedStep = rx.New(`(?s)[.!?\u2026]\s*((?:press|check|fill|enter|choose)\s+\d+\s+".*|(?:read|key\s+\S+|window\s+"[^"]*")\s*|(?:done|ask):.*)$`)
	stepTarget = rx.New(`(?s)^(?:(\d+)\s*)?(?:[a-z][a-z ]*?\s+(?="))?(` + inQuotes + `)?(?:\s*in\s+(` + inQuotes + `))?\s*(.*)$`)
	// A control's whole line copied where its name goes, as in fill 2 "2 text "" = "hello".
	copiedLine = rx.New(`(?s)^(\d+)\s+"(?:\1\s+)?[a-z][a-z ]*?\s+(` + inQuotes + `)"?\s*(.*)$`)
	// The row written after the rest of the step, as in check 7 "Mute" on in "Browser".
	rowLast   = rx.New(`(?is)^(on|off|=\s*` + inQuotes + `)\s+in\s+(` + inQuotes + `)$`)
	allQuoted = rx.New(`(?s)^` + inQuotes + `$`)
	plusSigns = rx.New(`\s*\+\s*`)
	keyWord   = rx.New(`(?i)^keys?\s+`)
	functions = rx.New(`^f\d\d?$`)
)

// unquoted is what stands in quotes, or the text itself.
func unquoted(said string) (string, error) {
	said = strings.TrimSpace(said)
	if !strings.HasPrefix(said, `"`) {
		return said, nil
	}
	if !allQuoted.Found(said) {
		return "", fail(`The text has no closing quote on its line: write a line break in it as \n`)
	}
	var read string
	if json.Unmarshal([]byte(strings.ReplaceAll(said, "\t", `\t`)), &read) != nil {
		read = said[1 : len(said)-1]
	}
	return read, nil
}

func alike(a, b string) bool {
	plain := func(said string) string { return strings.TrimRight(fold(words(said)), ".\u2026") }
	return plain(a) == plain(b)
}

// unremarked is the line without a remark that a step is joined to.
func unremarked(line string) string {
	line = strings.TrimSpace(line)
	if !stepLine.Found(line) {
		if behind := joinedStep.All(line); behind != nil && strings.Count(behind[0].Before, `"`)%2 == 0 {
			return strings.TrimSpace(behind[0].Groups[1])
		}
	}
	return line
}

// parseStep is one line of the model's reply as a step, with an error when it is not whole, or nil when it is no step.
func parseStep(line string) *step {
	s, err := readStep(line)
	if err != nil {
		return &step{err: err.Error()}
	}
	return s
}

func readStep(line string) (*step, error) {
	match := stepLine.Find(unremarked(line))
	if match == nil {
		return nil, nil
	}
	verb, rest := strings.ToLower(match[1]), strings.TrimSpace(match[2])
	switch verb {
	case "read": // or the links to read, by number and name
		return &step{verb: verb, text: &rest}, nil
	case "done", "ask", "key", "window":
		if (verb == "done" || verb == "ask") && !allQuoted.Found(rest) {
			return &step{verb: verb, text: &rest}, nil // a sentence that begins with a name in quotes
		}
		said, err := unquoted(rest)
		return &step{verb: verb, text: &said}, err
	case "press":
		if keys := keyWord.Replace(rest, ""); areKeys(keys) {
			return &step{verb: "key", text: &keys}, nil
		}
	}
	if copied := copiedLine.Find(rest); copied != nil {
		if whole, err := aimed(verb, rest); err == nil && whole.err == "" {
			return whole, nil
		}
		rest = strings.Join(copied[1:], " ")
	}
	return aimed(verb, rest)
}

// combos are the keys to press, whether ctrl+s is written so or as Ctrl S or Ctrl + S.
func combos(text string) (all []string) {
	held := ""
	for word := range strings.FieldsSeq(plusSigns.Replace(text, "+")) {
		held += word
		if modifiers[strings.ToLower(word)] != 0 {
			held += "+"
		} else {
			all, held = append(all, held), ""
		}
	}
	if held != "" {
		all = append(all, strings.TrimRight(held, "+"))
	}
	return all
}

// Keys that move about or act on what is focused, which is checked. Any other may be a shortcut to anything: the person is
// asked first.
var knownKeys = strings.Fields("tab shift+tab escape esc left right up down home end page_up page_down return enter space ctrl+a ctrl+f")

// moves is whether such a key gets nothing done by itself.
func moves(combo string) bool {
	combo = strings.ToLower(combo)
	return slices.Contains(knownKeys, combo) && combo != "enter" && combo != "space"
}

// areKeys is whether what follows press is keys, as in press ctrl+s, rather than a control, which has a number or quotes.
func areKeys(text string) bool {
	if strings.Contains(text, `"`) {
		return false
	}
	all := combos(text)
	for _, combo := range all {
		mods := strings.Split(strings.ToLower(combo), "+")
		key := mods[len(mods)-1]
		mods = mods[:len(mods)-1]
		if slices.ContainsFunc(mods, func(m string) bool { return modifiers[m] == 0 }) ||
			!slices.Contains(knownKeys, key) && !(len(mods) > 0 && utf8.RuneCountInString(key) == 1) && !functions.Found(key) {
			return false
		}
	}
	return len(all) > 0
}

// aimed is a step on a control.
func aimed(verb, rest string) (*step, error) {
	s := &step{verb: verb}
	match := stepTarget.Find(rest)
	number, name, row, tail := match[1], match[2], match[3], match[4]
	if last := rowLast.Find(tail); row == "" && last != nil {
		tail, row = last[1], last[2]
	}
	if n, err := strconv.Atoi(number); err == nil {
		s.n = &n
	}
	for _, part := range []struct {
		said string
		into **string
	}{{name, &s.name}, {row, &s.row}} {
		if part.said != "" {
			said, err := unquoted(part.said)
			if err != nil {
				return nil, err
			}
			*part.into = &said
		}
	}
	switch {
	case verb == "check":
		wanted := strings.ToLower(strings.TrimSpace(strings.TrimLeft(tail, "=: ")))
		if wanted != "" && wanted != "on" && wanted != "off" {
			s.err = "End check with on or off"
			return s, nil
		}
		s.on = wanted != "off"
	case s.is("fill", "enter", "choose"):
		said, given := strings.CutPrefix(tail, "=")
		if !given {
			s.err = fmt.Sprintf(`Write %s N "name" = "text"`, verb)
			return s, nil
		}
		if strings.TrimSpace(said) == "" { // half a step, which would empty the field
			s.err = fmt.Sprintf(`Write %s N "name" = "text", or = "" to leave it empty`, verb)
			return s, nil
		}
		text, err := unquoted(said)
		if err != nil {
			return nil, err
		}
		s.text = &text
	case tail != "":
		s.err = fmt.Sprintf(`Write %s N "name", with the name in quotes`, verb)
		return s, nil
	}
	if s.n == nil && deref(s.name) == "" {
		s.err = "Name the control by its number and name"
	}
	return s, nil
}
