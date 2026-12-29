package main

import (
	"os"
	"strings"
	"testing"
)

// The way a goal was reached is told for one like it in the same place, by names and without what is decided anew.
func TestLearnt(t *testing.T) {
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	if err := os.MkdirAll(state(""), 0o700); err != nil {
		t.Fatal(err)
	}
	at := func(address, goal, place string) (*heardPilot, string) {
		m, err := newModel(address, "test", "")
		if err != nil {
			t.Fatal(err)
		}
		h := &heardPilot{pilot: newPilot(m, goal, 10)}
		h.hands = h
		return h, h.recall(place)
	}
	const here = "http://127.0.0.1:1/v1"
	h, told := at(here, "Book the sauna for 14 March", "sauna.example")
	if told != "" {
		t.Errorf("told %q before anything was done", told)
	}
	for _, s := range []string{`read`, `press 3 "Pick a date"`, `press 14 "14"`, `press 9 "OK"`, `press 3 "Close"`} {
		h.steps = append(h.steps, record{Step: s, OK: true})
	}
	h.learn()
	h.goal, h.steps = "Book the sauna for the 3rd of April, please", append(h.steps, record{Step: `press 5 "Gone"`})
	h.learn() // one that lost its way
	h, told = at(here, "Book the sauna for the 3rd of April", "sauna.example")
	if !strings.Contains(told, "\npress \"Pick a date\"\npress \"14\"\nWhere") {
		t.Errorf("told %q", told)
	}
	if !h.follows(parseStep(`press 8 "Pick a date"`)) || h.follows(parseStep(`press 8 "Cancel"`)) {
		t.Error("it does not know what it did before")
	}
	if h.same {
		t.Error("another date passes for the same goal")
	}
	if h, _ = at(here, "Book the sauna for 14 March", "sauna.example"); !h.same {
		t.Error("the same goal does not pass for it")
	}
	// What lets one in is not kept, nor a text that was changed, which would undo what the person wrote since.
	for _, field := range []string{`fill 4 "Authorization" = "Bearer abc"`, `fill 4 "Value" = "sk_live_0123456789abcdefghij"`, `fill 4 "Note" = "milk and bread"`} {
		h, _ = at(here, "Set it up", "secret.example")
		h.edited = strings.Contains(field, "milk")
		h.steps = []record{{Step: `press 1 "New"`, OK: true}, {Step: field, OK: true}, {Step: `press 2 "Save"`, OK: true}}
		h.learn()
		if _, told := at(here, "Set it up", "secret.example"); told != "" {
			t.Errorf("kept %q", told)
		}
	}
	for line, told := range map[string]string{`fill 4 "API token" = "abc"`: `fill "API token"`, `type "hunter2"`: "type", `fill 4 "Country" = "Norway"`: `fill 4 "Country" = "Norway"`} {
		s := parseStep(line)
		if s == nil { // only one that works by pictures types
			s = (&sightPilot{}).parse(line)
		}
		if got := h.tellable(s, line); got != told {
			t.Errorf("%s is told as %s", line, got)
		}
	}
	h.known = []string{`key "ctrl+s"`}
	if !h.follows(parseStep(`key "ctrl+s"`)) || h.follows(parseStep(`key "ctrl+q"`)) {
		t.Error("it does not know a key it pressed before")
	}
	for _, other := range [][3]string{{here, "Book the sauna for 14 March", "other.example"}, {here, "What does membership cost?", "sauna.example"}, {"https://far.example/v1", "Book the sauna for 14 March", "sauna.example"}} {
		if _, told := at(other[0], other[1], other[2]); told != "" {
			t.Errorf("%v was told %q", other, told)
		}
	}
}
