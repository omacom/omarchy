package main

import (
	"bufio"
	"errors"
	"io"
	"net"
	"os"
	"os/signal"
	"path/filepath"
	"slices"
	"strings"
	"syscall"
	"time"

	"omarchy-computer/atspi"
	"omarchy-computer/dbus"
)

// What of Hyprland's own events changes what is told of a window.
var windowEvents = []string{"activewindowv2", "activespecial", "activespecialv2", "changeworkspaceid", "closewindow", "focusedmon",
	"monitoradded", "monitorremoved", "movewindow", "movewindowv2", "openwindow", "windowtitlev2", "workspacev2"}

var accessibilityEvents = map[string]string{
	focusEvent:                                "focus",
	"object:state-changed:checked":            "checked",
	"object:state-changed:selected":           "selected",
	"object:state-changed:expanded":           "expanded",
	"object:state-changed:showing":            "showing",
	"object:property-change:accessible-name":  "name",
	"object:property-change:accessible-value": "value",
	"object:children-changed":                 "children",
	"object:text-changed":                     "text",
	"window:create":                           "dialog",
}

const (
	mostEvents = 48
	burst      = 35 * time.Millisecond // what an action causes comes at once
)

// fact is one thing told of a change: in the order they are told, as lines are read by a model too.
type fact struct {
	key   string
	value any
}

func short(text string) string { return cut(words(text), 160) }

func factsOf(w *window) []fact {
	return []fact{{"window", w.Address}, {"class", short(w.Class)}, {"title", short(w.Title)}, {"focused", w.Focused},
		{"workspace", w.Workspace}, {"visible", w.Visible}}
}

// stirring is an event whose source is not looked at yet.
type stirring struct {
	source atspi.Ref
	kind   string
	pid    int
}

// stream tells what changes in the windows it watches, without reading them after each action.
type stream struct {
	out     io.Writer
	asJSON  bool
	bus     *atspi.Bus
	only    string    // the address of the one window it follows, if one
	watched []*window // as they were last told of
	byPid   map[int][]*window
	pids    map[string]int    // of the apps, by their connection
	apps    map[int]atspi.Ref // which each publishes
	pending []stirring        // each once
	on      map[stirring]bool // whether what changed is now so
	dropped int
}

func (s *stream) tell(event string, facts ...fact) error {
	facts = append([]fact{{"event", event}}, facts...)
	var line strings.Builder
	for i, f := range facts {
		switch {
		case s.asJSON && i == 0:
			line.WriteString("{" + plain(f.key) + ":" + plain(f.value))
		case s.asJSON:
			line.WriteString("," + plain(f.key) + ":" + plain(f.value))
		case i == 0:
			line.WriteString(event)
		case f.key == "window" || f.key == "role":
			line.WriteString(" " + f.value.(string))
		default:
			line.WriteString(" " + f.key + "=" + plain(f.value))
		}
	}
	if s.asJSON {
		line.WriteString("}")
	}
	_, err := io.WriteString(s.out, line.String()+"\n")
	return err
}

var errLeft = errors.New("the window that was followed is gone")

// refresh tells how the windows have changed.
func (s *stream) refresh() error {
	all, err := windows()
	if err != nil {
		return err
	}
	s.byPid = map[int][]*window{}
	var now []*window
	for _, w := range all {
		s.byPid[w.Pid] = append(s.byPid[w.Pid], w)
		on := w.Workspace == agentWorkspace
		if foreground {
			on = w.Visible || ownDesktop && s.only != ""
		}
		if on && (s.only == "" || s.only == w.Address) {
			now = append(now, w)
		}
	}
	was := s.watched
	s.watched = now
	for _, w := range was {
		if at(now, w.Address) == nil {
			if err := s.tell("window-left", fact{"window", w.Address}); err != nil {
				return err
			}
		}
	}
	for _, w := range now {
		facts, before := factsOf(w), at(was, w.Address)
		if before == nil {
			err = s.tell("window", facts...)
		} else {
			known := factsOf(before)
			facts = slices.DeleteFunc(facts, func(f fact) bool { return f.key != "window" && slices.Contains(known, f) })
			if len(facts) > 1 {
				err = s.tell("window-changed", facts...)
			}
		}
		if err != nil {
			return err
		}
	}
	if s.only != "" && len(now) == 0 {
		return errLeft
	}
	return nil
}

// notice keeps an event of a watched app until the burst it is part of is over. The text it carries is left out, as that
// can hold a changed password: only what it came from, and what kind it is.
func (s *stream) notice(m *dbus.Message) bool {
	e, is := atspi.ParseEvent(m)
	if !is || e.Name == focusEvent && e.On == 0 {
		return false
	}
	pid, known := s.pids[e.Source.App]
	if !known {
		if m, err := s.bus.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "GetConnectionUnixProcessID",
			new(dbus.Body).String(e.Source.App)); err == nil {
			pid = int(m.Body.Uint32())
		}
		s.pids[e.Source.App] = pid
	}
	if !slices.ContainsFunc(s.byPid[pid], func(w *window) bool { return at(s.watched, w.Address) != nil }) {
		return false
	}
	one := stirring{e.Source, e.Name, pid}
	if _, has := s.on[one]; !has {
		if len(s.pending) == mostEvents {
			s.dropped++
			return true
		}
		s.pending = append(s.pending, one)
	}
	s.on[one] = e.On != 0
	return true
}

// item is an event's source with all it sits in up to its frame, or nil where it, or what it is in, is a secret.
func (s *stream) item(source, app atspi.Ref) *item {
	refs := []atspi.Ref{source}
	for {
		m, err := s.bus.Call(refs[len(refs)-1].App, refs[len(refs)-1].Path, "org.freedesktop.DBus.Properties", "Get",
			new(dbus.Body).String("org.a11y.atspi.Accessible").String("Parent"))
		if err != nil || len(refs) == 64 {
			return nil
		}
		m.Body.Variant()
		m.Body.Struct()
		up := atspi.Ref{App: m.Body.String(), Path: m.Body.String()}
		if up == app {
			break
		}
		if up.None() || slices.Contains(refs, up) {
			return nil
		}
		refs = append(refs, up)
	}
	chain := make([]*item, len(refs))
	for i, node := range s.bus.Load(refs) {
		if node == nil || node.Role == "" {
			return nil
		}
		if chain[i] = (&item{Node: node}); i > 0 {
			chain[i-1].up = chain[i]
		}
	}
	if len(chain) > 1 && chain[1].Role == "combo box" {
		(&pane{bus: s.bus}).reread(chain[1], 4) // which name a field without a name of its own
	}
	if slices.ContainsFunc(chain, (*item).secret) {
		return nil
	}
	return chain[0]
}

// windowOf is the watched window that this is in.
func (s *stream) windowOf(it *item, app atspi.Ref, pid int) *window {
	frame := it
	for frame.up != nil {
		frame = frame.up
	}
	frames := s.bus.Load(s.bus.Below([]*atspi.Node{{Ref: app, Children: 1}}, mostChildren)[0])
	for _, w := range s.byPid[pid] {
		if at(s.watched, w.Address) == nil {
			continue
		}
		var others []string
		for _, o := range s.byPid[pid] {
			if o != w {
				others = append(others, o.Title)
			}
		}
		if _, matched, _ := pickFrame(w, frames, others); matched != nil && matched.Ref == frame.Ref {
			return w
		}
	}
	return nil
}

func (s *stream) flush() error {
	told, pending := map[[5]any]bool{}, s.pending
	s.pending = nil
	for _, one := range pending {
		on := s.on[one]
		delete(s.on, one)
		app, known := s.apps[one.pid]
		if !known || app.App != one.source.App { // a process may publish anew
			app = s.bus.App(one.pid)
			s.apps[one.pid] = app
		}
		event := accessibilityEvents[one.kind]
		if event == "" {
			event = accessibilityEvents[one.kind[:strings.LastIndex(one.kind, ":")]]
		}
		it := s.item(one.source, app)
		if event == "" || it == nil {
			continue
		}
		w := s.windowOf(it, app, one.pid)
		if w == nil {
			continue
		}
		name := short(it.label())
		facts, same := []fact{{"window", w.Address}, {"role", it.Role}, {"name", name}}, [5]any{event, w.Address, it.Role, name}
		if strings.HasPrefix(one.kind, "object:state-changed:") {
			facts, same[4] = append(facts, fact{"on", on}), on
		}
		if !told[same] {
			told[same] = true
			if err := s.tell(event, facts...); err != nil {
				return err
			}
		}
	}
	if s.dropped > 0 {
		dropped := s.dropped
		s.dropped = 0
		return s.tell("overflow", fact{"dropped", dropped})
	}
	return nil
}

// eventSocket is Hyprland's own account of what happens.
func eventSocket() (net.Conn, error) {
	runtime, instance := os.Getenv("XDG_RUNTIME_DIR"), os.Getenv("HYPRLAND_INSTANCE_SIGNATURE")
	if runtime == "" || instance == "" {
		return nil, fail("The Hyprland event socket needs a running Hyprland session")
	}
	events, err := net.Dial("unix", filepath.Join(runtime, "hypr", instance, ".socket2.sock"))
	if err != nil {
		return nil, fail("Cannot connect to Hyprland events: %v", err)
	}
	return events, nil
}

// readerGone is closed when nobody reads this any more, where it is a pipe or the like.
func readerGone(out io.Writer) <-chan struct{} {
	gone := make(chan struct{})
	f, is := out.(*os.File)
	if !is {
		return gone
	}
	poll, err := syscall.EpollCreate1(syscall.EPOLL_CLOEXEC)
	if err != nil {
		return gone
	}
	// It always tells of an end that hung up, so nothing else is asked for. A file cannot, and is refused.
	if syscall.EpollCtl(poll, syscall.EPOLL_CTL_ADD, int(f.Fd()), &syscall.EpollEvent{}) != nil {
		syscall.Close(poll)
		return gone
	}
	go func() {
		defer syscall.Close(poll)
		for {
			if n, err := syscall.EpollWait(poll, make([]syscall.EpollEvent, 1), -1); n > 0 {
				close(gone)
				return
			} else if err != nil && err != syscall.EINTR {
				return
			}
		}
	}()
	return gone
}

// streamChanges tells of every change in the windows an agent may see, or in one, a line each, until it is stopped or that
// window is gone.
func streamChanges(out io.Writer, windowName *string, asJSON bool) error {
	signal.Ignore(syscall.SIGPIPE) // a reader that is gone ends this as it should
	events, err := eventSocket()
	if err != nil {
		return err
	}
	defer events.Close()
	bus, _, err := accessibility()
	if err != nil {
		return err
	}
	for name := range accessibilityEvents {
		if err := bus.Listen(name); err != nil {
			return fail("The accessibility bus refused %s events", name)
		}
	}
	s := &stream{out: out, asJSON: asJSON, bus: bus, pids: map[string]int{}, apps: map[int]atspi.Ref{}, on: map[stirring]bool{}}
	if windowName != nil {
		w, err := findWindow(*windowName)
		if err != nil {
			return err
		}
		if err := mayAct(w); err != nil {
			return err
		}
		s.only = w.Address
	}
	if err = s.refresh(); errors.Is(err, errLeft) {
		return fail("The chosen window is not on the watched desktop")
	}
	if err == nil {
		err = s.tell("ready")
	}
	if err == nil {
		err = s.run(events)
	}
	if errors.Is(err, errLeft) || errors.Is(err, syscall.EPIPE) {
		return nil
	}
	return err
}

func (s *stream) run(events io.Reader) error {
	moved, ended := make(chan struct{}, 1), make(chan struct{})
	go func() {
		defer close(ended)
		for lines := bufio.NewScanner(events); lines.Scan(); {
			if event, _, _ := strings.Cut(lines.Text(), ">>"); slices.Contains(windowEvents, event) {
				select {
				case moved <- struct{}{}:
				default:
				}
			}
		}
	}()
	gone, dirty := readerGone(s.out), false
	var due <-chan time.Time
	for {
		stirred := false
		select {
		case <-gone:
			return nil
		case <-ended:
			return fail("The Hyprland event stream closed")
		case <-moved:
			dirty, stirred = true, true
		case m, open := <-s.bus.Got():
			if !open {
				return fail("The accessibility bus closed the connection")
			}
			stirred = s.notice(m)
		case <-due:
			if due = nil; dirty {
				dirty = false
				if err := s.refresh(); err != nil {
					return err
				}
			}
			if err := s.flush(); err != nil {
				return err
			}
		}
		if stirred && due == nil {
			due = time.After(burst)
		}
	}
}
