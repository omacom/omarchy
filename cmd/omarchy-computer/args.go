package main

import (
	"fmt"
	"slices"
	"strconv"
	"strings"
)

// flag is one that a command takes. One with a value says what it is, in brackets where it may be left out, and a number the
// bounds of it.
type flag struct {
	name, value, help string
	low, high         int
}

// verb is a command as it is typed.
type verb struct {
	args  string // the words it takes: one of them in brackets may be left out, and one with dots may be several
	flags []flag
	one   []string // flags of which only one goes
	must  bool     // whether one of those is needed
	last  bool     // whether all from the first word on is words, as of a command to run
}

// given is what a command was given.
type given struct {
	words []string
	set   map[string]string
}

func (g *given) word(n int) string {
	if n < len(g.words) {
		return g.words[n]
	}
	return ""
}

func (g *given) has(name string) bool    { _, ok := g.set[name]; return ok }
func (g *given) text(name string) string { return g.set[name] }

func (g *given) number(name string, otherwise int) int {
	if n, err := strconv.Atoi(g.set[name]); err == nil {
		return n
	}
	return otherwise
}

func bounded(said string, low, high int) error {
	n, err := strconv.Atoi(said)
	if err != nil {
		return usage("%q is not a whole number", said)
	}
	if n < low || n > high {
		return usage("%d is outside %d to %d", n, low, high)
	}
	return nil
}

func (v *verb) usage(program, name string) string {
	said := "Usage: " + program + " " + name
	for word := range strings.FieldsSeq(v.args) {
		if strings.HasPrefix(word, "[") {
			said += " " + word
		} else {
			said += " <" + word + ">"
		}
	}
	for _, f := range v.flags {
		if said += " [--" + f.name; f.value != "" {
			said += " " + f.value
		}
		said += "]"
	}
	return said + " [--json]"
}

func (v *verb) help(program, name string) string {
	said := v.usage(program, name) + "\n"
	for _, f := range append(slices.Clone(v.flags), flag{name: "json", help: "print JSON, for programs"}) {
		said += fmt.Sprintf("\n  %-24s %s", strings.TrimSpace("--"+f.name+" "+f.value), f.help)
	}
	return said
}

// asksHelp ends a command that only says how it is used.
type asksHelp string

func (h asksHelp) Error() string { return string(h) }

// wantsJSON is whether --json is asked of the command itself, and is not among the words it passes on. Of arguments that are
// wrong, any will do.
func wantsJSON(verbs map[string]*verb, name string, args []string) bool {
	if a, err := parse("", verbs, name, args); err == nil {
		return a.has("json")
	}
	return slices.Contains(args, "--json")
}

func parse(program string, verbs map[string]*verb, name string, args []string) (*given, error) {
	v := verbs[name]
	if v == nil {
		return nil, usage("Unknown verb %s", name)
	}
	g := &given{set: map[string]string{}}
	wrong := func(format string, a ...any) error {
		return usage("%s\n%s", fmt.Sprintf(format, a...), v.usage(program, name))
	}
	for i, plainly := 0, false; i < len(args); i++ {
		arg := args[i]
		_, notNumber := strconv.ParseFloat(arg, 64)
		switch {
		case plainly || arg == "-" || !strings.HasPrefix(arg, "-") || notNumber == nil:
			g.words, plainly = append(g.words, arg), plainly || v.last
			continue
		case arg == "--":
			plainly = true
			continue
		case arg == "-h" || arg == "--help":
			return nil, asksHelp(v.help(program, name))
		case arg == "--json":
			g.set["json"] = ""
			continue
		}
		key, value, has := strings.Cut(strings.TrimPrefix(arg, "--"), "=")
		at := slices.IndexFunc(v.flags, func(f flag) bool { return f.name == key })
		if at < 0 || !strings.HasPrefix(arg, "--") {
			return nil, wrong("unrecognized arguments: %s", arg)
		}
		f := v.flags[at]
		if f.value == "" && has {
			return nil, wrong("--%s takes no value", key)
		}
		if f.value != "" && !has {
			if i+1 < len(args) && !strings.HasPrefix(args[i+1], "--") {
				i++
				value = args[i]
			} else if !strings.HasPrefix(f.value, "[") {
				return nil, wrong("--%s needs a value", key)
			}
		}
		if f.high > 0 {
			if err := bounded(value, f.low, f.high); err != nil {
				return nil, wrong("--%s: %v", key, err)
			}
		}
		g.set[key] = value
	}
	least, most := 0, 0
	for word := range strings.FieldsSeq(v.args) {
		if !strings.HasPrefix(word, "[") {
			least++
		}
		if most++; strings.Contains(word, "...") {
			most = 1 << 20
		}
	}
	if len(g.words) < least {
		return nil, wrong("give the %s", strings.ReplaceAll(strings.Join(strings.Fields(v.args)[len(g.words):], " "), "...", ""))
	}
	if len(g.words) > most {
		return nil, wrong("unrecognized arguments: %s", strings.Join(g.words[most:], " "))
	}
	chosen := 0
	for _, name := range v.one {
		if g.has(name) {
			chosen++
		}
	}
	if chosen > 1 || v.must && chosen == 0 {
		return nil, wrong("give one of --%s", strings.Join(v.one, ", --"))
	}
	return g, nil
}
