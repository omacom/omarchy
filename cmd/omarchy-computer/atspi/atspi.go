// Package atspi reads and works the controls that apps publish on the accessibility bus.
//
// An app answers one question at a time, and a window takes hundreds of them, so they are sent together: a whole level of
// the tree costs one wait.
package atspi

import (
	"errors"
	"slices"
	"strings"
	"time"

	"omarchy-computer/dbus"
)

const (
	root       = "/org/a11y/atspi/accessible/root"
	registry   = "org.a11y.atspi.Registry"
	face       = "org.a11y.atspi."
	accessible = face + "Accessible"
	properties = "org.freedesktop.DBus.Properties"
	thisWindow = 1 // coordinates that start at the window's corner
)

// State is one of the things that may be so of a node, by its number in AT-SPI.
type State uint

const (
	Active     State = 1
	Checked    State = 4
	Defunct    State = 6
	Editable   State = 7
	Enabled    State = 8
	Expanded   State = 10
	Focusable  State = 11
	Focused    State = 12
	Pressed    State = 20
	Selectable State = 22
	Selected   State = 23
	Sensitive  State = 24
	Showing    State = 25
	Visible    State = 30
)

type States uint64

func (s States) Has(one State) bool { return s>>one&1 == 1 }

// Ref is where a node is: the app's connection, and its name for the node.
type Ref struct{ App, Path string }

func (r Ref) None() bool { return r.App == "" || r.Path == "" || r.Path == "/org/a11y/atspi/null" }

// Node is a control, a text or a container, as it was when it was asked.
type Node struct {
	Ref
	Role, Name, Description string
	States                  States
	Faces                   []string // what else it answers to, such as Text or Action
	Children                int
}

func (n *Node) Is(what string) bool { return slices.Contains(n.Faces, face+what) }

type Rect struct{ X, Y, Width, Height int }

type Bus struct{ *dbus.Conn }

// patience is how long an app may go without answering anything at all.
const patience = 1500 * time.Millisecond

// Dial connects to the accessibility bus, and turns on the session's accessibility switch as a screen reader does: Qt apps
// and Firefox publish their controls only while it is on. woke is whether it was off, as those then need a moment.
func Dial() (b *Bus, woke bool, err error) {
	session, err := dbus.Dial("")
	if err != nil {
		return nil, false, err
	}
	defer session.Close()
	const name, path, status = "org.a11y.Bus", "/org/a11y/bus", "org.a11y.Status"
	m, err := session.Call(name, path, properties, "Get", new(dbus.Body).String(status).String("IsEnabled"))
	if err != nil {
		return nil, false, err
	}
	if m.Body.Variant(); !m.Body.Bool() {
		if _, err := session.Call(name, path, properties, "Set", new(dbus.Body).String(status).String("IsEnabled").Variant(true)); err != nil {
			return nil, false, err
		}
		woke = true
	}
	if m, err = session.Call(name, path, name, "GetAddress", nil); err != nil {
		return nil, false, err
	}
	c, err := dbus.Dial(m.Body.String())
	if err != nil {
		return nil, false, err
	}
	return &Bus{c}, woke, nil
}

// question is one thing asked of one node: a property, or what a method returns.
type question struct {
	of           Ref
	face, member string
	property     bool
	body         *dbus.Body
}

func about(of Ref, face, property string) question {
	return question{of: of, face: face, member: property, property: true}
}

func (b *Bus) send(q question) *dbus.Pending {
	if q.property {
		return b.Send(q.of.App, q.of.Path, properties, "Get", new(dbus.Body).String(q.face).String(q.member))
	}
	return b.Send(q.of.App, q.of.Path, q.face, q.member, q.body)
}

// ask sends all of these and returns what each was answered, nil for one that was not. Those of an app that has stopped
// answering are given up together, not after a wait each.
func (b *Bus) ask(all []question) []*dbus.Reader {
	told := make([]*dbus.Reader, 0, len(all))
	for part := range slices.Chunk(all, 4000) { // a bus holds only so many for one connection
		sent := make([]*dbus.Pending, len(part))
		for i, q := range part {
			if !q.of.None() { // the bus hangs up on whoever sends to nobody
				sent[i] = b.send(q)
			}
		}
		late := time.Now().Add(patience)
		for i, one := range sent {
			if one == nil {
				told = append(told, nil)
				continue
			}
			m, err := one.Wait(max(time.Until(late), 0))
			if err != nil {
				told = append(told, nil)
				continue
			}
			late = time.Now().Add(patience)
			if part[i].property {
				m.Body.Variant()
			}
			told = append(told, &m.Body)
		}
	}
	return told
}

func readRef(r *dbus.Reader) Ref {
	r.Struct()
	return Ref{r.String(), r.String()}
}

func readRefs(r *dbus.Reader) (all []Ref) {
	r.Each(8, func() { all = append(all, readRef(r)) })
	return all
}

// App is the one that a process publishes, which is none where it publishes nothing.
func (b *Bus) App(pid int) Ref {
	said := b.ask([]question{{of: Ref{registry, root}, face: accessible, member: "GetChildren"}})[0]
	if said == nil {
		return Ref{}
	}
	apps, whose := readRefs(said), []question{}
	for _, app := range apps {
		whose = append(whose, question{of: Ref{"org.freedesktop.DBus", "/org/freedesktop/DBus"}, face: "org.freedesktop.DBus",
			member: "GetConnectionUnixProcessID", body: new(dbus.Body).String(app.App)})
	}
	for i, r := range b.ask(whose) {
		if r != nil && int(r.Uint32()) == pid {
			return apps[i]
		}
	}
	return Ref{}
}

// Toolkit is what an app is made with, such as Qt, GTK or Chromium, and its version.
func (b *Bus) Toolkit(app Ref) (name, version string) {
	said := b.ask([]question{about(Ref{app.App, root}, face+"Application", "ToolkitName"), about(Ref{app.App, root}, face+"Application", "Version")})
	if said[0] != nil {
		name = said[0].String()
	}
	if said[1] != nil {
		version = said[1].String()
	}
	return name, version
}

// Load asks for all of these. One that is gone is nil.
func (b *Bus) Load(all []Ref) []*Node {
	const each = 6
	asked := make([]question, 0, each*len(all))
	for _, r := range all { // each property on its own, as Qt does not give all of them at once
		asked = append(asked, about(r, accessible, "Name"), about(r, accessible, "Description"), about(r, accessible, "ChildCount"),
			question{of: r, face: accessible, member: "GetRole"}, question{of: r, face: accessible, member: "GetInterfaces"},
			question{of: r, face: accessible, member: "GetState"})
	}
	told, nodes := b.ask(asked), make([]*Node, len(all))
	var unnamed []*Node
	for i, ref := range all {
		r := told[i*each : (i+1)*each]
		if r[5] == nil {
			continue
		}
		n := &Node{Ref: ref, States: readStates(r[5])}
		for j, into := range []*string{&n.Name, &n.Description} {
			if r[j] != nil {
				*into = strings.ToValidUTF8(r[j].String(), "\ufffd")
			}
		}
		if r[2] != nil {
			n.Children = int(r[2].Int32())
		}
		if r[4] != nil {
			n.Faces = r[4].Strings()
		}
		if r[3] != nil {
			if role := int(r[3].Uint32()); role < len(roleNames) && role != extended {
				n.Role = roleNames[role]
			} else {
				unnamed = append(unnamed, n)
			}
		}
		if !n.States.Has(Defunct) {
			nodes[i] = n
		}
	}
	asked = nil
	for _, n := range unnamed {
		asked = append(asked, question{of: n.Ref, face: accessible, member: "GetRoleName"})
	}
	for i, r := range b.ask(asked) {
		if r != nil {
			unnamed[i].Role = r.String()
		}
	}
	return nodes
}

// Below is the children of each of these, at most that many of one.
func (b *Bus) Below(all []*Node, most int) [][]Ref {
	var asked []question
	for _, n := range all {
		if n.Children > 0 && n.Children <= 5000 {
			asked = append(asked, question{of: n.Ref, face: accessible, member: "GetChildren"})
		}
	}
	told, found := b.ask(asked), make([][]Ref, len(all))
	for i, n := range all {
		switch {
		case n.Children > 5000: // more than an app should have to list, as a sheet counts each cell it could ever hold
			found[i] = b.Nth(n.Ref, upTo(most))
		case n.Children > 0:
			if told[0] != nil {
				found[i] = readRefs(told[0])
				found[i] = found[i][:min(most, len(found[i]))]
			}
			told = told[1:]
		}
	}
	return found
}

func upTo(n int) []int {
	all := make([]int, n)
	for i := range all {
		all[i] = i
	}
	return all
}

// Nth is these of a node's children, by their places.
func (b *Bus) Nth(of Ref, places []int) []Ref {
	asked := make([]question, len(places))
	for i, at := range places {
		asked[i] = question{of: of, face: accessible, member: "GetChildAtIndex", body: new(dbus.Body).Int32(int32(at))}
	}
	found := make([]Ref, len(places))
	for i, r := range b.ask(asked) {
		if r != nil {
			found[i] = readRef(r)
		}
	}
	return found
}

// Places is where each of these is among its siblings, -1 where that is not known.
func (b *Bus) Places(all []Ref) []int {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = question{of: of, face: accessible, member: "GetIndexInParent"}
	}
	places := make([]int, len(all))
	for i, r := range b.ask(asked) {
		if places[i] = -1; r != nil {
			places[i] = int(r.Int32())
		}
	}
	return places
}

// Lengths is how many characters each of these holds, -1 where it does not say.
func (b *Bus) Lengths(all []Ref) []int {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = about(of, face+"Text", "CharacterCount")
	}
	found := make([]int, len(all))
	for i, r := range b.ask(asked) {
		if found[i] = -1; r != nil {
			found[i] = int(r.Int32())
		}
	}
	return found
}

// Texts is the first of what each of these says, as many characters as lengths has for it.
// It is nil for one that did not answer.
func (b *Bus) Texts(all []Ref, lengths []int) []*string {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = question{of: of, face: face + "Text", member: "GetText", body: new(dbus.Body).Int32(0).Int32(int32(lengths[i]))}
	}
	found := make([]*string, len(all))
	for i, r := range b.ask(asked) {
		if r != nil { // Qt has line breaks of its own, which a model takes for spaces
			text := lines.Replace(strings.ToValidUTF8(r.String(), "\ufffd"))
			found[i] = &text
		}
	}
	return found
}

var lines = strings.NewReplacer("\u2029", "\n", "\u2028", "\n")

// Values is the number each of these is set to, nil where it has none.
func (b *Bus) Values(all []Ref) []*float64 {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = about(of, face+"Value", "CurrentValue")
	}
	found := make([]*float64, len(all))
	for i, r := range b.ask(asked) {
		if r != nil {
			value := r.Double()
			found[i] = &value
		}
	}
	return found
}

// Extents is where each of these is in its window, nil where it does not say.
func (b *Bus) Extents(all []Ref) []*Rect {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = question{of: of, face: face + "Component", member: "GetExtents", body: new(dbus.Body).Uint32(thisWindow)}
	}
	found := make([]*Rect, len(all))
	for i, r := range b.ask(asked) {
		if r != nil {
			r.Struct()
			found[i] = &Rect{int(r.Int32()), int(r.Int32()), int(r.Int32()), int(r.Int32())}
		}
	}
	return found
}

// At is what a node has at each of these points of its window.
func (b *Bus) At(of Ref, points [][2]int) []Ref {
	asked := make([]question, len(points))
	for i, p := range points {
		asked[i] = question{of: of, face: face + "Component", member: "GetAccessibleAtPoint",
			body: new(dbus.Body).Int32(int32(p[0])).Int32(int32(p[1])).Uint32(thisWindow)}
	}
	found := make([]Ref, len(points))
	for i, r := range b.ask(asked) {
		if r != nil {
			found[i] = readRef(r)
		}
	}
	return found
}

// Columns is how wide a table is.
func (b *Bus) Columns(of Ref) int {
	if r := b.ask([]question{about(of, face+"Table", "NColumns")})[0]; r != nil {
		return int(r.Int32())
	}
	return 0
}

// States is what is so of each of these now.
func (b *Bus) States(all []Ref) []States {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = question{of: of, face: accessible, member: "GetState"}
	}
	found := make([]States, len(all))
	for i, r := range b.ask(asked) {
		if r != nil {
			found[i] = readStates(r)
		}
	}
	return found
}

func readStates(r *dbus.Reader) (all States) {
	bit := 0
	r.Each(4, func() { all |= States(r.Uint32()) << bit; bit += 32 })
	return all
}

// ActionCounts is how many things may be done to each of these.
func (b *Bus) ActionCounts(all []Ref) []int {
	asked := make([]question, len(all))
	for i, of := range all {
		asked[i] = about(of, face+"Action", "NActions")
	}
	found := make([]int, len(all))
	for i, r := range b.ask(asked) {
		if r != nil {
			found[i] = int(r.Int32())
		}
	}
	return found
}

// Actions is the names of what may be done to a node, in small letters.
func (b *Bus) Actions(of Ref) []string {
	asked := make([]question, min(max(b.ActionCounts([]Ref{of})[0], 0), 100))
	for i := range asked {
		asked[i] = question{of: of, face: face + "Action", member: "GetName", body: new(dbus.Body).Int32(int32(i))}
	}
	names := make([]string, len(asked))
	for i, r := range b.ask(asked) {
		if r != nil {
			names[i] = strings.ToLower(r.String())
		}
	}
	return names
}

// do is something that the app answers yes or no to. One that does not answer in time counts as done: a press that opens
// a dialog may be answered only once that is closed, and pressing it again would do it twice.
func (b *Bus) do(of Ref, what, member string, body *dbus.Body) bool {
	m, err := b.send(question{of: of, face: face + what, member: member, body: body}).Wait(patience)
	if err != nil {
		return errors.Is(err, dbus.ErrLate)
	}
	return m.Body.Bool()
}

func (b *Bus) Act(of Ref, action int) bool {
	return b.do(of, "Action", "DoAction", new(dbus.Body).Int32(int32(action)))
}

func (b *Bus) Fill(of Ref, text string) bool {
	return b.do(of, "EditableText", "SetTextContents", new(dbus.Body).String(text))
}

func (b *Bus) Focus(of Ref) bool { return b.do(of, "Component", "GrabFocus", nil) }

func (b *Bus) ScrollTo(of Ref) bool {
	const anywhere = 6
	return b.do(of, "Component", "ScrollTo", new(dbus.Body).Uint32(anywhere))
}

func (b *Bus) Select(of Ref, child int) bool {
	return b.do(of, "Selection", "SelectChild", new(dbus.Body).Int32(int32(child)))
}

func (b *Bus) IsSelected(of Ref, child int) bool {
	r := b.ask([]question{{of: of, face: face + "Selection", member: "IsChildSelected", body: new(dbus.Body).Int32(int32(child))}})[0]
	return r != nil && r.Bool()
}

// Chosen is the first child that is selected.
func (b *Bus) Chosen(of Ref) Ref {
	if r := b.ask([]question{{of: of, face: face + "Selection", member: "GetSelectedChild", body: new(dbus.Body).Int32(0)}})[0]; r != nil {
		return readRef(r)
	}
	return Ref{}
}
