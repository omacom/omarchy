package main

import (
	"fmt"
	"slices"
	"strings"
	"testing"

	"omarchy-computer/atspi"
	"omarchy-computer/dbus"
)

// part makes a node of a window. what may be states, the text it holds, and what is in it.
func part(role, name string, what ...any) *item {
	it := &item{Node: &atspi.Node{Role: role, Name: name, States: 1<<atspi.Showing | 1<<atspi.Enabled}}
	for _, w := range what {
		switch w := w.(type) {
		case atspi.State:
			it.States |= 1 << w
		case string:
			it.text, it.length = cut(w, keptText), len([]rune(w))
			it.Faces = append(it.Faces, "org.a11y.atspi.Text")
		case *item:
			it.below = append(it.below, w)
		}
	}
	it.Children = len(it.below)
	return it
}

// paneOf is a window with these in it, as if it was just looked at.
func paneOf(parts ...*item) *pane {
	p := &pane{window: &window{Address: "0xf", Class: "fake", Title: "Fake", Pid: 1, StableID: "s"}, complete: true}
	var add func(it, up *item, path []int)
	add = func(it, up *item, path []int) {
		it.up, it.path, it.Ref = up, path, atspi.Ref{App: ":1", Path: fmt.Sprint("/", path)}
		p.items = append(p.items, it)
		for i, child := range it.below {
			add(child, it, append(slices.Clip(path), i))
		}
	}
	p.frame = &item{Node: &atspi.Node{Role: "frame", Name: "Fake"}, below: parts}
	add(p.frame, nil, []int{})
	return p
}

func toldOf(all []*element) string {
	var lines []string
	for _, e := range all {
		line := e.Role + " " + e.Name
		if e.Value != nil {
			line += "=" + e.worth()
		}
		if e.Row != "" {
			line += " in " + e.Row
		}
		lines = append(lines, line)
	}
	return strings.Join(lines, "; ")
}

// published is a window whose app answers for these parts on a bus, where each part in boxes is there.
func published(t *testing.T, boxes map[*item]atspi.Rect, parts ...*item) *pane {
	address := privateBus(t)
	var ends [2]*dbus.Conn
	for i := range ends {
		c, err := dbus.Dial(address)
		if err != nil {
			t.Fatal(err)
		}
		t.Cleanup(c.Close)
		ends[i] = c
	}
	const name = "test.app" // as long as each path, so that a reference to a part always takes 32 bytes
	calls, err := ends[0].Serve(name)
	if err != nil {
		t.Fatal(err)
	}
	p, at := paneOf(parts...), map[string]*item{}
	for i, it := range p.items {
		it.Ref = atspi.Ref{App: name, Path: fmt.Sprintf("/item%03d", i)}
		at[it.Path] = it
	}
	p.bus, p.window.Scale = &atspi.Bus{Conn: ends[1]}, 1
	go func() {
		for m := range calls {
			it, said := at[m.Path], new(dbus.Body)
			member := m.Member
			if member == "Get" {
				_, member = m.Body.String(), m.Body.String()
			}
			switch member {
			case "Name":
				said.Variant(it.Name)
			case "ChildCount":
				said.Uint32(1 | 'i'<<8).Int32(int32(len(it.below))) // a variant
			case "GetRole":
				said.Uint32(70) // one that goes by its name
			case "GetRoleName":
				said.String(it.Role)
			case "GetInterfaces":
				said.Strings(it.Faces...)
			case "GetState":
				said.Uint32(8).Uint32(uint32(it.States)).Uint32(uint32(it.States >> 32))
			case "GetChildren":
				said.Uint32(uint32(32*len(it.below) - 3)).Uint32(0)
				for _, child := range it.below {
					said.String(name).String(child.Path)
				}
			case "GetExtents":
				box := boxes[it]
				said.Int32(int32(box.X)).Int32(int32(box.Y)).Int32(int32(box.Width)).Int32(int32(box.Height))
			default:
				ends[0].Refuse(m, "org.freedesktop.DBus.Error.UnknownMethod", member)
				continue
			}
			ends[0].Reply(m, said)
		}
	}()
	return p
}

// Firefox may call what is in the page of the open tab visible, not showing: what is in view of it counts, and nothing of a
// tab behind it or further down the page.
func TestPageCalledOnlyVisible(t *testing.T) {
	visible := func(it *item) *item {
		it.States = it.States&^(1<<atspi.Showing) | 1<<atspi.Visible
		return it
	}
	unseen := part("link", "Unseen")
	unseen.States = 1 << atspi.Enabled
	heading, link, below, floated := visible(part("heading", "News")), visible(part("link", "Read")), visible(part("link", "Read")), visible(part("link", "Floated"))
	all, empty := visible(part("section", "", heading, link, below, unseen)), visible(part("section", "", floated))
	fixed := visible(part("section", "Below", part("link", "Fixed")))
	page := part("document web", "Open", all, empty, fixed)
	tab := part("scroll pane", "", page)
	p := published(t, map[*item]atspi.Rect{page: {Y: 100, Width: 800, Height: 500}, all: {Y: 100, Width: 800, Height: 3000}, heading: {Y: 120, Width: 800, Height: 20},
		link: {Y: 150, Width: 80, Height: 20}, below: {Y: 2000, Width: 80, Height: 20}, floated: {Y: 200, Width: 80, Height: 20},
		fixed: {Y: 2000, Width: 800, Height: 100}, fixed.below[0]: {Y: 250, Width: 80, Height: 20}}, tab,
		visible(part("scroll pane", "", part("document web", "Behind", part("link", "Read")))), visible(part("push button", "Toolbar")))
	names := func() string {
		var said []string
		for _, it := range p.items {
			if it.Name != "" {
				said = append(said, it.Name)
			}
		}
		return strings.Join(said, ", ")
	}
	p.look(false)
	if got := names(); got != "Fake, Open, News, Read, Floated, Fixed" {
		t.Error("in view:", got)
	}
	read := p.find(link.Ref)
	if read == nil || !read.shows() {
		t.Fatal("the link in view does not show")
	}
	if visible(read.up.up.up); read.shows() { // it sits in its section, the page and the tab
		t.Error("the link still shows once its tab is behind another")
	}
	if p.look(true); len(p.list(9, "Read", "")) != 3 {
		t.Error("with what is out of view:", names())
	}
}

// An app's frame stands for a window only where nothing else could.
func TestPickFrame(t *testing.T) {
	frame := func(name string, states ...atspi.State) *atspi.Node {
		n := &atspi.Node{Name: name, States: 1 << atspi.Showing}
		for _, s := range states {
			n.States |= 1 << s
		}
		return n
	}
	for _, c := range []struct {
		all      []*atspi.Node
		siblings int
		focused  bool
		want     int
	}{
		{[]*atspi.Node{frame("Main")}, 1, false, 0},
		{[]*atspi.Node{frame("One"), frame("Two")}, 2, false, 1},
		{[]*atspi.Node{frame("One", atspi.Active), frame("Renamed")}, 2, true, 0},
		{[]*atspi.Node{frame("Main")}, 2, false, -1}, // it could be the other window's
		{[]*atspi.Node{frame("One"), frame("Other")}, 2, false, -1},
	} {
		at, found, _ := pickFrame(&window{Title: "Two", Focused: c.focused}, c.all, c.siblings)
		if found == nil {
			at = -1
		}
		if at != c.want {
			t.Errorf("%d of %d windows: got %d, not %d", len(c.all), c.siblings, at, c.want)
		}
	}
}

func TestListing(t *testing.T) {

	for _, c := range []struct {
		what       string
		parts      []*item
		find, role string
		want       string
	}{
		{"a cell that repeats its button is that button, and the row around it is named",
			[]*item{part("table", "", part("table row", "Invoice 7", part("table cell", "Delete", part("push button", "Delete"))))}, "", "", "push button Delete in Invoice 7"},
		{"so is an item", []*item{part("list", "", part("list item", "Delete 1", part("push button", "Delete 1")), part("list item", "Keep"))}, "", "",
			"push button Delete 1; list item Keep"},
		{"unless items are asked for", []*item{part("list", "", part("list item", "Delete 1", part("push button", "Delete 1")), part("list item", "Keep"))}, "", "list item",
			"list item Delete 1; list item Keep"},
		{"a row is found by its words", []*item{part("table row", "Copper 44", part("push button", "Approve")), part("table row", "Copper 48", part("push button", "Approve"))},
			"copper 48", "", "push button Approve in Copper 48"},
		{"a button goes by its older name too", []*item{part("button", "Save"), part("link", "Help")}, "", "push button", "button Save"},
		{"a dialog's title is no row", []*item{part("dialog", "Delete file?", part("push button", "Cancel"), part("push button", "Delete"))}, "delete", "",
			"push button Delete in Delete file?"},
		{"a row without a name goes by the text in it, however deep",
			[]*item{part("table row", "", part("table cell", ""), part("table cell", "", part("static", "Alice")), part("push button", "Remove"))}, "", "",
			"push button Remove in Remove|Alice"},
		{"a box for one digit of a code shows none of it", []*item{part("panel", "Verification code", part("entry", "Digit 1", "7", atspi.Editable)),
			part("panel", "Address", part("entry", "City", "Oslo", atspi.Editable))}, "", "", "entry Digit 1=; entry City=Oslo"},
		{"a field goes by the name of the list beside it", []*item{part("combo box", "", "x", part("text", "", "", atspi.Editable), part("combo box", "Find what", "y"))}, "", "text",
			"text Find what="},
	} {
		if got := toldOf(paneOf(c.parts...).list(10, c.find, c.role)); got != c.want {
			t.Errorf("%s: got %q, not %q", c.what, got, c.want)
		}
	}
	long := paneOf(part("text", "Long", strings.Repeat("a", 201), atspi.Editable)).list(10, "", "")[0]
	if len(long.worth()) != 200 || !long.Cut {
		t.Error("a long text does not say that it goes on")
	}
}

func TestSecrets(t *testing.T) {
	for _, name := range []string{"Password", "Passkey", "One-time code", "PIN", "Card number", "Verification code"} {
		if !part("entry", name).secret() {
			t.Error(name, "is no secret")
		}
	}
	for _, name := range []string{"Search", "Spinning", "Passenger name", "Pinned notes"} {
		if part("entry", name).secret() {
			t.Error(name, "is a secret")
		}
	}
	if !part("password text", "Anything").secret() {
		t.Error("a password field is no secret")
	}
}

// A name presses what it clearly means, and nothing else.
func TestNamed(t *testing.T) {
	news := func() *pane {
		return paneOf(part("push button", "Hacker News"), part("push button", "Newsletter"), part("push button", "Save as…"), part("push button", "Approve"),
			part("push button", "Approve"), part("list item", "Delete 1", part("push button", "Delete 1")))
	}
	for name, want := range map[string]string{"Save": "Save as…", "Delete 1": "Delete 1", "new": "", "Approve": "", "Sa": ""} {
		it, among := news().named(name, "")
		if (it == nil) != (want == "") || it != nil && (it.Name != want || it.Role != "push button") || it == nil && len(among) == 0 {
			t.Errorf("%s: got %v among %d", name, it, len(among))
		}
	}
	part := news()
	part.complete = false // an unseen twin may exist
	if it, _ := part.named("Newsletter", ""); it != nil {
		t.Error("a name was taken from an incomplete look")
	}
}

// A number never comes to mean another control.
func TestRenumber(t *testing.T) {
	type c = known
	button := func(n int, name string, trail string, path ...int) *c {
		k := &c{N: n, Role: "push button", Name: name, Trail: []string{}, Path: path}
		if trail != "" {
			k.Trail = []string{"list item:" + trail}
		}
		return k
	}
	note := func(n int, value any, path ...int) *c {
		return &c{N: n, Role: "text", Name: "Note", Trail: []string{}, Path: path, Value: value}
	}
	add, notes := []*c{button(2, "Add", "", 0, 1), button(8, "Add", "", 5, 1)}, []*c{note(4, "alpha", 3), note(5, "beta", 6)}
	for _, one := range []struct {
		what  string
		was   []*c
		top   int
		whole bool
		now   []*c
		want  []int
	}{
		{"a row that moved keeps its number, and a new one gets one never used", []*c{button(1, "Add", "", 0), button(2, "Remove", "A", 1), button(3, "Remove", "B", 2)}, 9, true,
			[]*c{button(0, "Add", "", 0), button(0, "Remove", "B", 1), button(0, "Remove", "C", 2)}, []int{1, 3, 10}},
		{"one that moved in part of a listing may be its twin", []*c{note(4, nil, 3)}, 4, false, []*c{note(0, nil, 6)}, []int{5}},
		{"of two alike, the one left keeps its own number", add, 8, true, []*c{button(0, "Add", "", 5, 1)}, []int{8}},
		{"and one elsewhere gets neither's", add, 8, true, []*c{button(0, "Add", "", 4, 1)}, []int{9}},
		{"nor does a newcomer the number of the one that went", add, 8, true, []*c{button(0, "Add", "", 5, 1), button(0, "Add", "", 7, 1)}, []int{8, 9}},
		{"a twin that moved into its place is not it, edited", notes, 5, false, []*c{note(0, "beta", 3)}, []int{6}},
		{"typing keeps the number", notes, 5, false, []*c{note(0, "alphabet", 3)}, []int{4}},
		{"also of the twin's value, while the twin stays put", notes, 5, false, []*c{note(0, "beta", 3), note(0, "beta", 6)}, []int{4, 5}},
	} {
		var found []*element
		p := paneOf()
		for _, k := range one.now {
			it := part(k.Role, k.Name)
			it.path, it.up = k.Path, p.frame
			if len(k.Trail) > 0 {
				it.up = part("list item", strings.TrimPrefix(k.Trail[0], "list item:"))
				it.up.up = p.frame
			}
			found = append(found, &element{Role: k.Role, Name: k.Name, Value: k.Value, it: it})
		}
		renumber(found, &listing{Top: one.top, Whole: one.whole, Elements: one.was}, one.whole)
		var got []int
		for _, e := range found {
			got = append(got, e.N)
		}
		if !slices.Equal(got, one.want) {
			t.Errorf("%s: got %v, not %v", one.what, got, one.want)
		}
	}
}

// What is kept of a window: numbers stay retired when its frame changed, and a listing of part of it leaves the rest.
func TestKeep(t *testing.T) {
	t.Setenv("OMARCHY_COMPUTER_LISTINGS", t.TempDir())
	entry := func(value string) *element {
		p := paneOf(part("entry", "Note", value, atspi.Editable), part("entry", "Other", atspi.Editable))
		return p.list(1, "", "")[0]
	}
	p := paneOf()
	if _, err := p.keep([]*element{entry("alpha")}, true); err != nil {
		t.Fatal(err)
	}
	other := paneOf(part("push button", "Zero"), part("push button", "One")).list(2, "one", "")
	if _, err := p.keep(other, false); err != nil {
		t.Fatal(err)
	}
	kept := readListing("0xf")
	if len(kept.Elements) != 2 || kept.Elements[0].Name != "Note" || kept.Elements[1].N != 2 || readListing("").Address != "0xf" {
		t.Error(plain(kept))
	}
	p.index = 1
	if kept := p.kept(); kept.Top != 2 || kept.Elements != nil {
		t.Error("the numbers of another frame are still in use:", plain(kept))
	}
}

// An OK means what the dialog around it asks, and text that someone can edit is not the app's question.
func TestContext(t *testing.T) {
	ok := part("push button", "OK")
	p := paneOf(part("label", "Inbox"), part("dialog", "Remove", part("label", "Delete this file?"), part("entry", "Note", "mine", atspi.Editable), ok))
	if said, dialog := p.context(ok); !dialog || said != "Remove\nDelete this file?" {
		t.Errorf("%q", said)
	}
	send := part("push button", "Send")
	if said, dialog := paneOf(part("panel", "", part("label", "To Alice"), send)).context(send); dialog || !strings.Contains(said, "To Alice") {
		t.Errorf("%q", said)
	}
}

func TestChanged(t *testing.T) {
	button := func(n int, name string, states ...string) *known {
		return &known{N: n, Role: "button", Name: name, States: states}
	}
	c := &changed{}
	c.compare([]*element{{N: 2, Role: "button", Name: "B"}, {N: 1, Role: "button", Name: "A", States: []string{"checked"}}, {N: 4, Role: "button", Name: "D"}},
		&listing{Elements: []*known{button(1, "A"), button(2, "B"), button(3, "C")}}, true)
	if toldOf(c.New) != "button A; button D" || len(c.Gone) != 1 || c.Gone[0].Name != "C" || c.Same != 1 || !c.Reordered {
		t.Error(plain(c))
	}
}

// Before an approval is acted on, what stands around the control is compared: a field that did not answer cannot be.
func TestUnreadField(t *testing.T) {
	amount, send := part("entry", "Amount", "", atspi.Editable), part("push button", "Send")
	p := paneOf(part("form", "", amount, send))
	if _, err := p.fields(send); err != nil {
		t.Error(err)
	}
	if amount.unread = true; !strings.Contains(fmt.Sprint(second(p.fields(send))), "Amount") {
		t.Error("an unread field was taken for an empty one")
	}
}

func second[T any](_ T, err error) error { return err }
