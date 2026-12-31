package main

import (
	"strings"
	"testing"
)

func workingWith(controls ...control) *deskPilot {
	w := &deskPilot{pilot: newPilot(nil, "goal", 40), window: "0xf", home: "0xf", title: "T", toggled: map[[2]string]bool{}}
	w.hands = w
	w.entries = entries{by: map[int]*control{}}
	for _, c := range controls {
		w.entries.put(c)
		w.shown[c.N] = true
	}
	return w
}

func holding(c control, value string) control {
	c.Value = &value
	return c
}

// What a small model gets wrong is caught before anything is pressed.
func TestStepsRefused(t *testing.T) {
	in := func(row string) []string { return []string{"list item:" + row} }
	note := control{N: 8, Role: "text", States: []string{"editable"}}
	long := holding(control{N: 9, Role: "text", Name: "Long", States: []string{"editable"}}, strings.Repeat("a", 200))
	long.cut = true
	all := []control{{N: 1, Role: "button", Name: "Save"}, {N: 2, Role: "button", Name: "Quit"}, {N: 3, Role: "check box", Name: "Wi-Fi", States: []string{"checked"}},
		{N: 4, Role: "button", Name: "Remove", Trail: in("Alice")}, {N: 5, Role: "button", Name: "Remove", Trail: in("Bob")},
		{N: 6, Role: "radio button", Name: "Dark", States: []string{"checked"}}, {N: 7, Role: "button", Name: "Off", States: []string{"disabled"}}, holding(note, "milk\nbread"), long}
	for step, why := range map[string]string{
		`press 2 "Save"`:               `"Save" is 1`,
		`press 3 "Wi-Fi"`:              "write check 3",
		`press 4 "Remove"`:             "with its row",
		`press 5 "Remove" in "Alice"`:  "not in",
		`press 1 Save`:                 "in quotes",
		`fill 1 "Save" = "half`:        "closing quote",
		`fill 1 "Save" =`:              "leave it empty",
		`press 11 "Gone"`:              "no control 11",
		`check 1 "Save" on`:            "check is for",
		`check 6 "Dark" off`:           "turn on the one you want",
		`press 7 "Off"`:                "is disabled",
		`key --foreground`:             "such as key Tab",
		`fill 8 "" = "milk bread egg"`: "several lines",
		`fill 9 "Long" = "b"`:          "more than is shown",
		`choose 9 "Long" = "b"`:        "more than is shown",
	} {
		w := workingWith(all...)
		if _, _, err := w.do(w.parse(step)); err == nil || !strings.Contains(err.Error(), why) {
			t.Errorf("%s: got %v, not %q", step, err, why)
		}
	}
	w := workingWith(all...)
	if told, went, err := w.do(w.parse(`check 3 "Wi-Fi" on`)); err != nil || went != sure || !strings.Contains(told, "already on") {
		t.Error("a box that is on already:", told, err)
	}
	mute := control{N: 1, Role: "toggle button", Name: "Mute", Trail: in("Music")}
	w = workingWith(mute)
	w.toggled[[2]string{"Mute", "Music"}] = true
	if _, _, err := w.do(w.parse(`press 1 "Mute"`)); err == nil || !strings.Contains(err.Error(), "undo") {
		t.Error("a toggle was pressed back:", err)
	}
}

// On a keypad a button goes by its name, as a small model takes another's number for a digit.
func TestKeypad(t *testing.T) {
	w := workingWith(control{N: 1, Role: "button", Name: "Clear"}, control{N: 2, Role: "button", Name: "5"}, control{N: 3, Role: "button", Name: "2"},
		control{N: 4, Role: "button", Name: "Row"}, control{N: 5, Role: "button", Name: "Row"})
	if got := strings.Join(w.linesOf(w.entries.order), "; "); got != `button "Clear"; button "5"; button "2"; 4 button "Row"; 5 button "Row"` {
		t.Error(got)
	}
	for step, want := range map[string]int{`press 2 "5"`: 2, `press "2"`: 3} {
		if c, err := w.find(w.parse(step)); err != nil || c.N != want {
			t.Error(step, c, err)
		}
	}
	if _, err := w.find(w.parse("press 5")); err == nil || !strings.Contains(err.Error(), `press "5"`) {
		t.Error("a bare digit was taken for a number:", err)
	}
}

// A report holds what the model cannot know, and nothing that reads as news and is none.
func TestTold(t *testing.T) {
	row := func(n int, name, in string, states ...string) control {
		c := control{N: n, Role: "button", Name: name, States: states}
		if in != "" {
			c.Trail = []string{"list item:" + in}
		}
		return c
	}
	save, alice, bob := row(1, "Save", ""), row(4, "Remove", "Alice"), row(5, "Remove", "Bob")
	cell := func(n int, name, value string) control {
		return holding(control{N: n, Role: "table cell", Name: name, States: []string{"editable"}}, value)
	}
	for _, c := range []struct {
		what     string
		was, now []control
		fresh    []int
		gone     int
		changes  changed
		want     string
		went     certainty
	}{
		{"nothing", []control{save}, []control{save}, nil, 0, changed{}, "it went through, and nothing visible changed", unseen},
		{"what lost the focus", []control{save, row(2, "Quit", "", "focused")}, []control{row(1, "Save", "", "focused"), row(2, "Quit", "")}, []int{1, 2}, 0, changed{},
			"it went through, and nothing visible changed", unseen},
		{"one put back just like it was", []control{save, alice, bob}, []control{save, row(8, "Remove", "Alice"), bob, row(9, "Retry", "")}, []int{8, 9}, 1, changed{}, `9 button "Retry"`, sure},
		{"one that stands for another record", []control{save, alice, bob}, []control{save, row(8, "Remove", "Carol")}, []int{8}, 2, changed{},
			"8 button \"Remove\"\ngone: \"Remove\" in \"Alice\", \"Remove\" in \"Bob\"", sure},
		{"a sheet's next empty row", []control{save, cell(3, "B5", "70")}, []control{save, cell(3, "B5", "80"), cell(4, "B6", "")}, []int{3, 4}, 0, changed{}, `3 table cell "B5" = "80"`, sure},
		{"a new title", []control{save}, []control{save}, nil, 0, changed{Window: seen{Title: "Archive"}}, `the window is now "Archive"`, sure},
		{"a mark for unsaved changes", []control{save}, []control{save}, nil, 0, changed{Window: seen{Title: "* T"}}, "it went through, and nothing visible changed", unseen},
		{"what the app says", []control{save}, []control{save}, nil, 0, changed{Says: []string{"3 left"}}, `now says: "3 left"`, sure},
	} {
		w := workingWith(c.was...)
		was := w.entries
		w.entries = workingWith(c.now...).entries
		if c.changes.Window.Title == "" {
			c.changes.Window.Title = "T"
		}
		for _, n := range c.fresh {
			c.changes.New = append(c.changes.New, &element{N: n})
		}
		c.changes.Gone = make([]goneOne, c.gone)
		if told, went := w.told(&done{changes: &c.changes}, "key", was.by[1], was); told != c.want || went != c.went {
			t.Errorf("%s: got %q %d, not %q %d", c.what, told, went, c.want, c.went)
		}
	}
}

// Of a second app, a task works in the window it was given and what that opens, and not in the others that were open.
func TestInReach(t *testing.T) {
	of := func(address string, pid int) *window {
		o := &window{Address: address}
		o.Pid = pid
		return o
	}
	w := workingWith()
	w.pid, w.also = 1, []string{"0x2"}
	open := func() []*window { return []*window{of("0xf", 1), of("0xe", 1), of("0x2", 2), of("0x3", 2)} }
	w.bar(open())
	reach := func(all []*window) (addresses string) {
		for _, o := range w.inReach(all) {
			addresses += o.Address + " "
		}
		return addresses
	}
	if got := reach(open()); got != "0xf 0xe 0x2 " {
		t.Errorf("from its first app it reaches %s", got)
	}
	w.pid, w.also = 2, append(w.also, "0xf")
	if got := reach(append(open(), of("0x4", 2))); got != "0xf 0x2 0x4 " {
		t.Errorf("from the second it reaches %s", got)
	}
}
