package main

import (
	"bufio"
	"encoding/json"
	"errors"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"
)

// errDialog ends the wait for an answer: the page opened a dialog, and answers nothing until that is closed.
var errDialog = errors.New("the page opened a dialog")

// event is what the browser says of its own accord, with those of its parameters that anything here looks at.
type event struct {
	method, session string
	told
}

type told struct {
	Type, Message, FrameID, RequestID string
	Frame                             struct{ ID string }
	Request                           struct{ URL string }
	Data                              json.RawMessage
	GUID, State, FilePath             string
	ReceivedBytes                     float64
	OmarchySelected                   bool
	OmarchyDownloadError              string
}

// link is a connection to the helper that holds the browser.
type link struct {
	home    string
	sock    net.Conn
	in      *bufio.Reader
	partial []byte
	events  []event
	n       int64
	// How many of a page's controls a caller wants with its words as it arrives, in one look: each one waits for whatever the
	// page's own scripts are busy with, which on a shop is most of the time. None for a command, which lists what is in view.
	whole int
}

func dial(dir string) (net.Conn, error) { return net.Dial("unix", filepath.Join(dir, "socket")) }

// connect reaches the helper, which with start is started where it does not run.
func connect(start bool) (*link, error) {
	dir, err := home()
	if err != nil {
		return nil, err
	}
	sock, err := dial(dir)
	if err == nil {
		return &link{home: dir, sock: sock, in: bufio.NewReaderSize(sock, 1<<16)}, nil
	}
	if !start {
		return nil, fail("The agent's browser is not running: open a page with omarchy agent browser open <url>")
	}
	if sock, err = startHelper(dir); err != nil {
		return nil, err
	}
	c := &link{home: dir, sock: sock, in: bufio.NewReaderSize(sock, 1<<16)}
	// A first start on a fresh machine takes a while to answer.
	_, err = c.call("Target.getTargets", nil, way{wait: time.Minute})
	return c, err
}

func startHelper(dir string) (net.Conn, error) {
	log, err := os.OpenFile(filepath.Join(dir, "log"), os.O_WRONLY|os.O_CREATE|os.O_APPEND, 0o600)
	if err != nil {
		return nil, err
	}
	defer log.Close()
	var helper *exec.Cmd
	// Apart from the agent, whose cgroup can end before its next message: the browser closes with its helper.
	if group := ownGroup(); os.Getenv("OMARCHY_TEST_BRIDGE") == "" && len(group) > 0 {
		helper = exec.Command(group[0], append(group[1:], "/proc/self/exe", "helper")...)
	} else {
		helper = exec.Command("/proc/self/exe", "helper")
	}
	helper.Stdout, helper.Stderr, helper.Dir = log, log, "/"
	helper.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
	if err := helper.Start(); err != nil {
		return nil, err
	}
	ended := make(chan error, 1)
	go func() { ended <- helper.Wait() }()
	for deadline := time.Now().Add(30 * time.Second); time.Now().Before(deadline); time.Sleep(20 * time.Millisecond) {
		if sock, err := dial(dir); err == nil {
			return sock, nil
		}
		select {
		case err := <-ended:
			if err != nil { // without one, another helper holds the lock and is starting the browser
				said, _ := os.ReadFile(filepath.Join(dir, "log"))
				lines := strings.Split(strings.TrimSpace(string(said)), "\n")
				return nil, fail("The agent's browser did not start: %s", lines[len(lines)-1])
			}
		default:
		}
	}
	return nil, fail("The agent's browser did not start within 30s")
}

// next is the message that comes next, or nil where none came in time.
func (c *link) next(deadline time.Time) (*message, error) {
	c.sock.SetReadDeadline(deadline)
	part, err := c.in.ReadBytes('\n')
	c.partial = append(c.partial, part...)
	if errors.Is(err, os.ErrDeadlineExceeded) {
		return nil, nil
	}
	if err != nil {
		return nil, fail("The agent's browser closed")
	}
	m := &message{}
	err = json.Unmarshal(c.partial, m)
	c.partial = nil
	if err == nil && m.ID == nil {
		e := event{method: m.Method, session: m.SessionID}
		json.Unmarshal(m.Params, &e.told)
		c.events = append(c.events, e)
	}
	return m, err
}

// way is how a call is made: for whom, how long to wait, and whether it acts on the page, which may open a dialog that ends
// the wait.
type way struct {
	session       string
	wait          time.Duration
	acts, gesture bool
}

// post sends a call. A page with a dialog open answers none, so what needs no answer is not waited for.
func (c *link) post(method string, params object, session string, deadline time.Time) (int64, error) {
	if params == nil {
		params = object{}
	}
	c.n++
	id := c.n
	c.sock.SetWriteDeadline(deadline)
	if _, err := c.sock.Write(append(encoded(message{ID: &id, Method: method, Params: encoded(params), SessionID: session}), '\n')); err != nil {
		return id, fail("The agent's browser closed")
	}
	return id, nil
}

func (c *link) call(method string, params object, how way) (json.RawMessage, error) {
	if how.wait == 0 {
		how.wait = 15 * time.Second
	}
	deadline := time.Now().Add(how.wait)
	id, err := c.post(method, params, how.session, deadline)
	if err != nil {
		return nil, err
	}
	for {
		m, err := c.next(deadline)
		if err != nil {
			return nil, err
		}
		if m == nil {
			return nil, fail("The browser did not answer %s within %gs", method, how.wait.Seconds())
		}
		if m.ID == nil && how.acts && c.events[len(c.events)-1].dialogOf(how.session) {
			return nil, errDialog
		}
		if m.ID == nil || *m.ID != id {
			continue
		}
		if m.Error != nil {
			why := text(fields(m.Error)["message"])
			if why == "" {
				why = string(m.Error)
			}
			return nil, fail("The browser refused %s: %s", method, why)
		}
		return m.Result, nil
	}
}

// pump takes in the events that arrive in a while, or up to the first that until is waiting for.
func (c *link) pump(wait time.Duration, until func(event) bool) error {
	for deadline := time.Now().Add(wait); ; {
		m, err := c.next(deadline)
		if m == nil || err != nil {
			return err
		}
		if m.ID == nil && until != nil && until(c.events[len(c.events)-1]) {
			return nil
		}
	}
}

func (e event) dialogOf(session string) bool {
	return e.method == "Page.javascriptDialogOpening" && e.session == session
}

// tabState is what is remembered of the tabs between commands, for as long as the browser runs.
type tabState struct {
	Order   []string       `json:"order"`
	Current string         `json:"current"`
	Top     map[string]int `json:"top"` // the last number each gave a control
}

func readState(dir string) (s tabState) {
	kept, _ := os.ReadFile(filepath.Join(dir, "tabs.json"))
	json.Unmarshal(kept, &s)
	if s.Top == nil {
		s.Top = map[string]int{}
	}
	return s
}

func (s tabState) save(dir string) error {
	partial := filepath.Join(dir, ".tabs."+strconv.Itoa(os.Getpid()))
	if err := os.WriteFile(partial, encoded(s), 0o600); err != nil {
		return err
	}
	return os.Rename(partial, filepath.Join(dir, "tabs.json"))
}

// target is an open tab, with the number it keeps until the browser closes.
type target struct {
	ID       string `json:"targetId"`
	Type     string
	Title    string
	URL      string
	OpenerID string
	n        int
}

func (c *link) targets(filter ...object) ([]target, error) {
	params := object{}
	if filter != nil {
		params["filter"] = filter
	}
	raw, err := c.call("Target.getTargets", params, way{})
	var found struct{ TargetInfos []target }
	json.Unmarshal(raw, &found)
	return found.TargetInfos, err
}

// pages are the open tabs. No number is used again, so one remembered from before a tab closed never means another.
func (c *link) pages() ([]target, error) {
	found, err := c.targets()
	if err != nil {
		return nil, err
	}
	found = slices.DeleteFunc(found, func(t target) bool {
		return t.Type != "page" || strings.HasPrefix(t.URL, "devtools://") || strings.HasPrefix(t.URL, "chrome-extension://")
	})
	state := readState(c.home)
	known := len(state.Order)
	for i, t := range found {
		at := slices.Index(state.Order, t.ID)
		if at < 0 {
			at = len(state.Order)
			state.Order = append(state.Order, t.ID)
		}
		found[i].n = at + 1
	}
	if len(state.Order) > known {
		err = state.save(c.home)
	}
	slices.SortFunc(found, func(a, b target) int { return a.n - b.n })
	return found, err
}

func (c *link) newTab(behind bool) (target, error) {
	raw, err := c.call("Target.createTarget", object{"url": "about:blank", "background": behind}, way{})
	if err != nil {
		return target{}, err
	}
	all, err := c.pages()
	created := text(fields(raw)["targetId"])
	if at := slices.IndexFunc(all, func(t target) bool { return t.ID == created }); at >= 0 {
		return all[at], err
	}
	return target{}, errors.Join(err, fail("The browser opened no tab"))
}
