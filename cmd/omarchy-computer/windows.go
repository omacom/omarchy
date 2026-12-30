package main

import (
	"cmp"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"math"
	"net"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"time"
)

// How the desktop commands were told to work. They keep to the agent's own workspace unless given --foreground.
var (
	foreground  bool // drive what the person sees, or within the agent's own desktop, that desktop
	ownDesktop  bool // this is the agent's own desktop, a Hyprland of its own
	showActions bool // outline what is acted on over the person's apps
)

// window is one as Hyprland tells of it, in desktop coordinates.
type window struct {
	Address    string  `json:"address"`
	Class      string  `json:"class"`
	Title      string  `json:"title"`
	Workspace  string  `json:"workspace"`
	X          int     `json:"x"`
	Y          int     `json:"y"`
	Width      int     `json:"width"`
	Height     int     `json:"height"`
	Focused    bool    `json:"focused"`
	Visible    bool    `json:"visible"`
	Floating   bool    `json:"floating"`
	Pinned     bool    `json:"pinned"`
	Fullscreen bool    `json:"fullscreen"`
	XWayland   bool    `json:"xwayland"`
	Pid        int     `json:"pid"`
	StableID   string  `json:"stable_id"`
	Scale      float64 `json:"scale"`
}

func (w *window) String() string { return cmp.Or(w.Class, w.Address) }

// seen is as much of a window as a result names it by.
type seen struct {
	Address string `json:"address"`
	Class   string `json:"class"`
	Title   string `json:"title"`
}

func (w *window) seen() seen { return seen{w.Address, w.Class, w.Title} }

func candidates(all []*window) (told []object) {
	for _, w := range all {
		told = append(told, object{"address": w.Address, "class": w.Class, "title": w.Title, "workspace": w.Workspace})
	}
	return told
}

type area struct {
	X      int `json:"x"`
	Y      int `json:"y"`
	Width  int `json:"width"`
	Height int `json:"height"`
}

type hyprWorkspace struct {
	ID      any
	Name    string
	Address string
}

// Hyprland 0.57 gives a special workspace a name and an address but no id.
func (w hyprWorkspace) key() string {
	if name := cmp.Or(w.Name, w.Address); name != "" || w.ID == nil {
		return name
	}
	return fmt.Sprint(w.ID)
}

type monitor struct {
	ID               int
	Name             string
	X, Y             int
	Width, Height    int
	Scale            float64
	Transform        int
	Focused          bool
	ActiveWorkspace  hyprWorkspace
	SpecialWorkspace hyprWorkspace
}

// box is a monitor's area in desktop coordinates: its mode in pixels, divided by its scale and turned with it.
func (m *monitor) box() area {
	scale := cmp.Or(m.Scale, 1)
	width, height := math.RoundToEven(float64(m.Width)/scale), math.RoundToEven(float64(m.Height)/scale)
	if m.Transform%2 == 1 {
		width, height = height, width
	}
	return area{m.X, m.Y, int(width), int(height)}
}

// layoutBox is the rectangle around every monitor, which absolute pointer motion is spread across.
func layoutBox(all []*monitor) (area, error) {
	if len(all) == 0 {
		return area{}, fail("Hyprland reports no monitors")
	}
	around := all[0].box()
	for _, m := range all[1:] {
		b := m.box()
		right, bottom := max(around.X+around.Width, b.X+b.Width), max(around.Y+around.Height, b.Y+b.Height)
		around.X, around.Y = min(around.X, b.X), min(around.Y, b.Y)
		around.Width, around.Height = right-around.X, bottom-around.Y
	}
	return around, nil
}

// hyprland asks Hyprland's own socket, which costs no process, and hyprctl where that does not answer.
func hyprland(what string, into any) error {
	path := filepath.Join("/", os.Getenv("XDG_RUNTIME_DIR"), "hypr", os.Getenv("HYPRLAND_INSTANCE_SIGNATURE"), ".socket.sock")
	said, err := func() ([]byte, error) {
		sock, err := net.DialTimeout("unix", path, 5*time.Second) //nolint:gosec // G704: local Hyprland Unix domain socket
		if err != nil {
			return nil, err
		}
		defer sock.Close()
		sock.SetDeadline(time.Now().Add(5 * time.Second))
		if _, err := io.WriteString(sock, "j/"+what); err != nil {
			return nil, err
		}
		return io.ReadAll(sock)
	}()
	if err == nil && json.Unmarshal(said, into) == nil {
		return nil
	}
	text, wrong := output(5*time.Second, "", "hyprctl", "-j", what)
	if wrong != nil {
		return fail("Hyprland is not reachable: %v", first(err, wrong))
	}
	if json.Unmarshal([]byte(text), into) != nil {
		return fail("hyprctl %s did not answer with JSON: %s", what, cut(text, 200))
	}
	return nil
}

// dispatch runs a dispatcher in the Lua form Hyprland 0.57 takes, or else in the classic form.
func dispatch(lua string, classic ...string) error {
	said, err := output(5*time.Second, "", "hyprctl", "dispatch", lua)
	if err == nil && said == "ok" {
		return nil
	}
	if errors.Is(err, context.DeadlineExceeded) { // it may be done all the same, and a second time would undo it or do it twice
		return fail("Hyprland did not answer in time")
	}
	said, err = output(5*time.Second, "", append([]string{"hyprctl", "dispatch"}, classic...)...)
	if err == nil && said != "ok" {
		err = fail("%s", said)
	}
	if err != nil {
		return fail("Hyprland refused %s: %v", classic[0], err)
	}
	return nil
}

// dispatchAll runs many Lua dispatchers a batch at a time, so a run of keys is not a process per key and a long one still
// fits in one argument. ready is asked before each batch.
func dispatchAll(all []string, chunk int, ready func() error) error {
	for part := range slices.Chunk(all, chunk) {
		if ready != nil {
			if err := ready(); err != nil {
				return err
			}
		}
		said, err := output(30*time.Second, "", "hyprctl", "--batch", "dispatch "+strings.Join(part, " ; dispatch "))
		answers := strings.Fields(said)
		if err != nil || len(answers) != len(part) || slices.ContainsFunc(answers, func(a string) bool { return a != "ok" }) {
			if err != nil && said == "" {
				said = err.Error()
			}
			return fail("Hyprland refused a key: %s", cut(said, 200))
		}
	}
	return nil
}

func monitors() (all []*monitor, err error) {
	err = hyprland("monitors", &all)
	return all, err
}

type hyprClient struct {
	Address, Class, Title string
	Mapped                *bool
	Hidden, Pinned        bool
	Floating, XWayland    bool
	Fullscreen            any
	Pid                   int
	Monitor               int
	StableID              any
	Workspace             hyprWorkspace
	At, Size              [2]int
}

func clients() ([]*hyprClient, error) {
	var all []*hyprClient
	err := hyprland("clients", &all)
	return slices.DeleteFunc(all, func(c *hyprClient) bool { return c.Mapped != nil && !*c.Mapped }), err
}

func activeAddress() (string, error) {
	var active struct{ Address string }
	err := hyprland("activewindow", &active)
	return active.Address, err
}

// windows is every one there is: the focused one first, then those in view.
func windows() ([]*window, error) {
	screens, err := monitors()
	if err != nil {
		return nil, err
	}
	focused, err := activeAddress()
	if err != nil {
		return nil, err
	}
	all, err := clients()
	if err != nil {
		return nil, err
	}
	inView, scales := map[string]bool{}, map[int]float64{}
	for _, m := range screens {
		inView[m.ActiveWorkspace.key()], scales[m.ID] = true, m.Scale
		if special := m.SpecialWorkspace; cmp.Or(special.Name, special.Address) != "" { // none is number 0 without a name
			inView[special.key()] = true
		}
	}
	var found []*window
	for _, c := range all {
		workspace := c.Workspace.Name
		if workspace == "" && c.Workspace.ID != nil {
			workspace = fmt.Sprint(c.Workspace.ID)
		}
		w := &window{Address: c.Address, Class: c.Class, Title: c.Title, Workspace: workspace, X: c.At[0], Y: c.At[1],
			Width: c.Size[0], Height: c.Size[1], Focused: c.Address == focused, Floating: c.Floating, Pinned: c.Pinned,
			Visible:    (inView[c.Workspace.key()] || c.Pinned) && !c.Hidden, // a pinned one shows wherever its monitor is
			Fullscreen: c.Fullscreen != nil && c.Fullscreen != false && c.Fullscreen != 0.0,
			XWayland:   c.XWayland, Pid: c.Pid, Scale: cmp.Or(scales[c.Monitor], 1)}
		if c.StableID != nil {
			w.StableID = fmt.Sprint(c.StableID)
		}
		found = append(found, w)
	}
	last := func(is bool) int {
		if is {
			return 0
		}
		return 1
	}
	slices.SortStableFunc(found, func(a, b *window) int {
		return cmp.Or(last(a.Focused)-last(b.Focused), last(a.Visible)-last(b.Visible), cmp.Compare(a.Workspace, b.Workspace), a.X-b.X, a.Y-b.Y)
	})
	return found, nil
}

// at is the window with this address, or nil.
func at(all []*window, address string) *window {
	if i := slices.IndexFunc(all, func(w *window) bool { return w.Address == address }); i >= 0 {
		return all[i]
	}
	return nil
}

// same is whether two looks saw one window: Hyprland gives a closed window's address to another.
func (w *window) same(as *window) bool {
	return as != nil && w.Address == as.Address && w.Pid == as.Pid && w.StableID == as.StableID
}

// findWindow is the one --window names: an address, or a class or title, whole or in part. A whole match beats a partial
// one, and more than one match lists the candidates. Without a name it is the agent's own, or the focused one.
func findWindow(name string) (*window, error) {
	all, err := windows()
	if err != nil {
		return nil, err
	}
	if name == "" && !foreground {
		return agentWindow(all)
	}
	if name == "" {
		if len(all) == 0 || !all[0].Focused {
			return nil, notFound("No window is focused")
		}
		return all[0], nil
	}
	return windowNamed(all, name)
}

func windowNamed(all []*window, name string) (*window, error) {
	wanted := strings.ToLower(strings.TrimSpace(strings.TrimPrefix(name, "address:")))
	if strings.HasPrefix(wanted, "0x") {
		for _, w := range all {
			if strings.ToLower(w.Address) == wanted {
				return w, nil
			}
		}
		return nil, notFound("No window has the address %s", wanted)
	}
	var exact, partial []*window
	for _, w := range all {
		class, title := strings.ToLower(w.Class), strings.ToLower(w.Title)
		if class == wanted || title == wanted {
			exact = append(exact, w)
		} else if strings.Contains(class, wanted) || strings.Contains(title, wanted) {
			partial = append(partial, w)
		}
	}
	if len(exact) == 0 {
		exact = partial
	}
	switch len(exact) {
	case 0:
		return nil, notFound("No window's class or title matches %q", name)
	case 1:
		return exact[0], nil
	}
	return nil, notFound("%q matches %d windows; pass one of their addresses", name, len(exact)).with(object{"candidates": candidates(exact)})
}

// agentWindow is the one a command without --window means on the agent's workspace: the only one there, or the one last
// listed where there are several.
func agentWindow(all []*window) (*window, error) {
	ours := slices.DeleteFunc(slices.Clone(all), func(w *window) bool { return w.Workspace != agentWorkspace })
	switch len(ours) {
	case 0:
		return nil, notFound("Nothing is on the agent's workspace: start an app there with omarchy agent computer launch <app>, " +
			"or pass --foreground to work on the person's screen")
	case 1:
		return ours[0], nil
	}
	if w := at(ours, lastListed()); w != nil {
		return w, nil
	}
	return nil, notFound("%d windows are on the agent's workspace; pass one with --window", len(ours)).with(object{"candidates": candidates(ours)})
}

// mayAct refuses to act on the person's windows unless the agent was told to work in the foreground.
func mayAct(w *window) error {
	if foreground || w.Workspace == agentWorkspace {
		return nil
	}
	return fail("%s is on the person's screen, and without --foreground you work only on your own workspace: start your own copy with "+
		"omarchy agent computer launch, or pass --foreground if the person asked you to work on their screen", w)
}

// focus focuses a window and waits until Hyprland says it has, so nothing typed or clicked lands elsewhere.
func focus(w *window) error {
	all, err := windows() // afresh: the person may have put the agent's workspace away since it was looked up
	if err != nil {
		return err
	}
	if now := at(all, w.Address); now != nil {
		w = now
	}
	if w.Workspace == agentWorkspace && !w.Visible {
		return fail("%s is on the agent's hidden workspace, and focusing it would put that workspace on the person's screen: "+
			"press its controls, or give key or type its --window", w)
	}
	active, err := activeAddress()
	if err != nil || active == w.Address {
		return err
	}
	if err := dispatch(`hl.dsp.focus({ window = "address:`+w.Address+`" })`, "focuswindow", "address:"+w.Address); err != nil {
		return err
	}
	for late := time.Now().Add(time.Second); ; time.Sleep(20 * time.Millisecond) {
		if active, err = activeAddress(); err != nil || active == w.Address {
			return err
		}
		if time.Now().After(late) {
			return fail("%s did not take focus", w)
		}
	}
}

// covering is an on-screen window over part of this box, as far as Hyprland's layers tell: a scratchpad window, a pinned
// one, a fullscreen one, or a floating one over a tiled window, or over a floating one that is not raised. raised says the
// window is or will be focused, which lifts a floating one above others.
func covering(w *window, over area, raised bool, among []*window) *window {
	special := func(w *window) bool { return strings.HasPrefix(w.Workspace, "special") }
	for _, o := range among {
		switch {
		case o.Address == w.Address || !o.Visible:
		case o.X >= over.X+over.Width || over.X >= o.X+o.Width || o.Y >= over.Y+over.Height || over.Y >= o.Y+o.Height:
		case special(o) && !special(w):
			return o
		case w.Fullscreen:
			if o.Pinned {
				return o
			}
		case o.Fullscreen || o.Floating && (!w.Floating || !raised || o.Pinned && !w.Pinned):
			return o
		}
	}
	return nil
}
