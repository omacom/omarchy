package main

import (
	"crypto/sha256"
	_ "embed"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"slices"
	"strings"
	"time"
)

//go:embed page.js
var pageScript string

// A tab still open from before an update gets the new script.
var pageScriptOf = func() string {
	sum := sha256.Sum256([]byte(pageScript))
	return hex.EncodeToString(sum[:])[:8]
}()

// tab is one of the browser's, through the helper's session for it and an isolated world of the agent's own.
type tab struct {
	*link
	target   target
	session  string
	context  int
	script   int   // the context that has the page script
	scrolled bool  // what is acted on was out of sight, so other controls are in view now
	arrived  *view // the look at a page taken as it arrived, not told yet
}

func (c *link) attach(t target) (*tab, error) {
	raw, err := c.call("omarchy.session", object{"targetId": t.ID}, way{})
	return &tab{link: c, target: t, session: text(fields(raw)["sessionId"])}, err
}

// current is the tab that commands work in. One that navigates may have another where that has closed.
func (c *link) current(navigating bool) (*tab, error) {
	tabs, err := c.pages()
	for deadline := time.Now().Add(3 * time.Second); err == nil && len(tabs) == 0 && time.Now().Before(deadline); tabs, err = c.pages() {
		time.Sleep(50 * time.Millisecond) // a browser just started has not shown its tab yet
	}
	if err != nil {
		return nil, err
	}
	chosen := readState(c.home).Current
	if at := slices.IndexFunc(tabs, func(t target) bool { return t.ID == chosen }); at >= 0 {
		return c.attach(tabs[at])
	}
	if chosen != "" && !navigating {
		// Its numbers would mean another tab's controls, and its page may hold someone's unfinished work.
		return nil, fail("The current tab has closed: omarchy agent browser tabs lists the others, and tab <number> chooses one")
	}
	var use target
	if len(tabs) > 0 && chosen == "" {
		use = tabs[0]
	} else if use, err = c.newTab(false); err != nil { // open after a close gets a tab of its own
		return nil, err
	}
	t, err := c.attach(use)
	if err != nil {
		return nil, err
	}
	return t, t.choose()
}

func (t *tab) choose() error {
	state := readState(t.home)
	if state.Current == t.target.ID {
		return nil
	}
	state.Current = t.target.ID
	return state.save(t.home)
}

func (t *tab) do(method string, params object, how way) (json.RawMessage, error) {
	how.session = t.session
	return t.call(method, params, how)
}

// set is a call whose answer does not matter.
func (t *tab) set(method string, params object) {
	t.post(method, params, t.session, time.Now().Add(2*time.Second))
}

// input sends a press, a key or a navigation, which stops at a dialog it opens, such as a page asking whether to leave.
func (t *tab) input(method string, params object) error {
	_, err := t.do(method, params, way{acts: true})
	return err
}

// last is where the page itself, not a frame in it, last did one of these since a mark, or -1.
func (t *tab) last(mark int, methods ...string) int {
	for i := len(t.events) - 1; i >= mark; i-- {
		if t.its(t.events[i], methods...) {
			return i
		}
	}
	return -1
}

func (t *tab) its(e event, methods ...string) bool {
	return slices.Contains(methods, e.method) && e.session == t.session && (e.FrameID == t.target.ID || e.FrameID == "" && e.Frame.ID == t.target.ID)
}

func (t *tab) moved(mark int, methods ...string) bool { return t.last(mark, methods...) >= 0 }

var leaving = []string{"Page.frameRequestedNavigation", "Page.frameStartedLoading"}

type dialog struct {
	Type          string `json:"type"`
	Message       string `json:"message"`
	DefaultPrompt string `json:"defaultPrompt,omitempty"`
}

// asking is the dialog that the page has open, or nil.
func (t *tab) asking() *dialog {
	t.pump(0, nil)
	raw, err := t.call("omarchy.dialog", object{"sessionId": t.session}, way{})
	var open struct{ Dialog *dialog }
	if err == nil {
		json.Unmarshal(raw, &open)
	}
	return open.Dialog
}

// drawing has the page draw meanwhile. On a hidden workspace it is given no frames, so what slides or fades in, such as a
// shop's cart, would never get there. A film of it, however small, makes it draw them.
func (t *tab) drawing(meanwhile func() error) error {
	if t.asking() == nil { // a page with a dialog open answers nothing
		t.do("Page.startScreencast", object{"format": "jpeg", "quality": 1, "maxWidth": 32, "maxHeight": 32}, way{wait: 2 * time.Second, acts: true})
		defer t.set("Page.stopScreencast", nil)
	}
	return meanwhile()
}

type frameTree struct {
	Frame       struct{ ID, URL string }
	ChildFrames []frameTree
}

func (t *tab) frames(how way) (frameTree, error) {
	if how.session == "" {
		how.session = t.session
	}
	raw, err := t.call("Page.getFrameTree", nil, how)
	var tree struct{ FrameTree frameTree }
	json.Unmarshal(raw, &tree)
	return tree.FrameTree, err
}

// on is a call of the page script, with its arguments as the page reads them.
func on(name string, args ...any) string {
	given := make([]string, len(args))
	for i, arg := range args {
		given[i] = plain(arg)
	}
	return "window.__omarchy." + name + "(" + strings.Join(given, ", ") + ")"
}

type evaluated struct {
	Result struct {
		ObjectID string
		Value    json.RawMessage
	}
	ExceptionDetails *struct {
		Text      string
		Exception struct{ Description string }
	}
}

// js evaluates in the agent's world, whose script it installs first on a page that does not have it yet. The tab's numbers
// carry on from where its last page left off, so no number ever means two controls.
func (t *tab) js(expression string, into any, how way) error {
	base := readState(t.home).Top[t.target.ID]
	for attempt := 1; attempt <= 2; attempt++ {
		if t.context == 0 {
			tree, err := t.frames(way{acts: how.acts})
			if err != nil {
				return err
			}
			raw, err := t.do("Page.createIsolatedWorld", object{"frameId": tree.Frame.ID, "worldName": "omarchy"}, how)
			if err != nil {
				return err
			}
			var made struct{ ExecutionContextID int }
			json.Unmarshal(raw, &made)
			t.context = made.ExecutionContextID
		}
		evaluate := "Promise.resolve(" + expression + ").then(r => ({r, top: window.__omarchy.top()}))"
		if t.script == t.context {
			evaluate = fmt.Sprintf("typeof window.__omarchy?.after === 'function' ? (window.__omarchy.after(%d), %s) : ({scriptMissing: true})", base, evaluate)
		} else {
			evaluate = fmt.Sprintf("window.__omarchyBase = %d; window.__omarchyOf = '%s';\n%s\n;%s", base, pageScriptOf, pageScript, evaluate)
		}
		// One that acts on the page runs its handlers, which may open a dialog: that ends the wait, as for input.
		raw, err := t.do("Runtime.evaluate", object{"expression": evaluate, "contextId": t.context, "returnByValue": true,
			"awaitPromise": true, "userGesture": how.gesture}, how)
		why := ""
		var reply evaluated
		if err != nil {
			why = err.Error()
		} else if json.Unmarshal(raw, &reply); reply.ExceptionDetails != nil {
			if why = reply.ExceptionDetails.Exception.Description; why == "" {
				why = reply.ExceptionDetails.Text
			}
			why, _, _ = strings.Cut(why, "\n")
			err = fail("The page's script failed: %s", why)
		}
		if err != nil {
			if attempt == 1 && !errors.Is(err, errDialog) && strings.Contains(strings.ToLower(why), "context") {
				t.context, t.script = 0, 0 // the page moved on to a new document
				continue
			}
			return err
		}
		var value struct {
			R             json.RawMessage
			Top           int
			ScriptMissing bool
		}
		json.Unmarshal(reply.Result.Value, &value)
		if value.ScriptMissing {
			t.script = 0
			continue
		}
		t.script = t.context
		if value.Top > base {
			state := readState(t.home)
			state.Top[t.target.ID] = value.Top
			if err := state.save(t.home); err != nil {
				return err
			}
		}
		if into == nil || value.R == nil {
			return nil
		}
		return json.Unmarshal(value.R, into)
	}
	return fail("The page kept changing under the command: try again")
}

// ask is what an expression comes to on the page.
func ask[T any](t *tab, expression string, how ...way) (value T, err error) {
	if how == nil {
		how = []way{{}}
	}
	err = t.js(expression, &value, how[0])
	return value, err
}

// tell runs an expression whose failure does not matter.
func (t *tab) tell(expression string, wait time.Duration) {
	t.js(expression, nil, way{wait: wait, acts: true})
}

func (t *tab) page() (Page, error) { return ask[Page](t, on("page")) }

// gone is whether the tab itself is.
func (t *tab) gone() (bool, error) {
	all, err := t.pages()
	return !slices.ContainsFunc(all, func(p target) bool { return p.ID == t.target.ID }), err
}

// secretFocused is whether what is typed now would go to a secret field, or may.
func (t *tab) secretFocused() (bool, error) {
	secret, err := ask[bool](t, on("secretFocused"))
	if secret || err != nil {
		return secret, err
	}
	// A closed shadow root hides where keys go: the page shows only its host as focused, so one is not typed into.
	raw, err := t.do("Runtime.evaluate", object{"contextId": t.context, "expression": on("active")}, way{})
	var found evaluated
	if json.Unmarshal(raw, &found); err != nil || found.Result.ObjectID == "" {
		return false, err
	}
	defer t.do("Runtime.releaseObject", object{"objectId": found.Result.ObjectID}, way{})
	raw, err = t.do("DOM.describeNode", object{"objectId": found.Result.ObjectID, "depth": 1, "pierce": true}, way{})
	var node struct {
		Node struct {
			ShadowRoots []struct{ ShadowRootType string }
		}
	}
	json.Unmarshal(raw, &node)
	return slices.ContainsFunc(node.Node.ShadowRoots, func(r struct{ ShadowRootType string }) bool { return r.ShadowRootType == "closed" }), err
}

// pulled is the words of something in a list that can probably be dragged, "" if only the whole page listens for it, or
// nil: on most pages nothing shows it, but that the list listens for being pressed and held. It is only a hint.
func (t *tab) pulled() json.RawMessage {
	none := json.RawMessage("null")
	raw, err := t.do("Runtime.evaluate", object{"expression": "document"}, way{})
	var page evaluated
	if json.Unmarshal(raw, &page); err != nil || page.Result.ObjectID == "" {
		return none
	}
	release := func(id string) { t.do("Runtime.releaseObject", object{"objectId": id}, way{}) }
	defer release(page.Result.ObjectID)
	raw, err = t.do("DOMDebugger.getEventListeners", object{"objectId": page.Result.ObjectID, "depth": -1, "pierce": true}, way{})
	var heard struct {
		Listeners []struct {
			Type          string
			BackendNodeID int
		}
	}
	if json.Unmarshal(raw, &heard); err != nil {
		return none
	}
	kinds, order := map[int]map[string]bool{}, []int{}
	for _, l := range heard.Listeners {
		if kinds[l.BackendNodeID] == nil {
			kinds[l.BackendNodeID] = map[string]bool{}
			order = append(order, l.BackendNodeID)
		}
		kinds[l.BackendNodeID][l.Type] = true
	}
	holders, pressed := []object{}, false
	for _, node := range order {
		of := kinds[node]
		pressed = pressed || of["mousedown"] || of["pointerdown"]
		// Some listen for everything, on behalf of whatever is in them.
		if node == 0 || len(of) >= 25 || !(of["mousedown"] || of["pointerdown"] || of["touchstart"] || of["dragstart"]) || len(holders) == 40 {
			continue
		}
		raw, err := t.do("DOM.resolveNode", object{"backendNodeId": node, "executionContextId": t.context}, way{})
		if err != nil {
			return none
		}
		var resolved struct{ Object struct{ ObjectID string } }
		json.Unmarshal(raw, &resolved)
		defer release(resolved.Object.ObjectID)
		holders = append(holders, object{"objectId": resolved.Object.ObjectID})
	}
	if len(holders) == 0 && !pressed {
		return none
	}
	raw, err = t.do("Runtime.callFunctionOn", object{"functionDeclaration": "(...holders) => window.__omarchy.pulled(...holders)",
		"executionContextId": t.context, "arguments": holders, "returnByValue": true}, way{})
	var found evaluated
	if json.Unmarshal(raw, &found); err != nil || found.Result.Value == nil {
		return none
	}
	return found.Result.Value
}

// list is the tab's controls as shown to the agent.
func (t *tab) list(options object) (*view, error) {
	v, err := ask[*view](t, on("list", options))
	if err == nil && t.whole > 0 && string(v.Drags) == "null" {
		v.Drags = t.pulled()
	}
	return v, err
}

// loaded is the tab after a load, or the dialog that blocked its scripts.
func (t *tab) loaded(note string) (*view, error) {
	if open := t.asking(); open != nil {
		return &view{Dialog: open}, nil
	}
	v, err := t.arrived, error(nil)
	t.arrived = nil
	if v == nil && t.whole > 0 {
		v, err = ask[*view](t, on("look", t.whole))
	} else if v == nil {
		return t.noted(note)
	}
	if err != nil {
		return nil, err
	}
	if string(v.Drags) == "null" {
		v.Drags = t.pulled()
	}
	v.Note = note
	return v, nil
}

func (t *tab) noted(note string) (*view, error) {
	v, err := t.list(object{})
	if err == nil {
		v.Note = note
	}
	return v, err
}

// settle waits for the page to go a while without changing.
func (t *tab) settle(quiet, longest int, wait time.Duration) {
	t.tell(on("settle", quiet, longest), wait)
}

// waitLoaded waits for the tab's page to be there to work with, or a dialog. That is once it is written out and shows
// controls, not once its last picture, advertisement and tracker is in, which on a shop takes seconds more.
func (t *tab) waitLoaded(mark int, started bool) string {
	const longest = 20 * time.Second
	asked := time.Now()
	t.context = 0
	for loading := true; loading; {
		if time.Since(asked) > longest {
			return fmt.Sprintf("The page was still loading after %gs: what is listed may change", longest.Seconds())
		}
		if t.asking() != nil {
			return ""
		}
		if t.moved(mark, "Page.frameNavigated") {
			// One that draws itself later has next to nothing yet, and is waited for to the end.
			look := "{ controls: window.__omarchy.list({shown: false}).controls }"
			if t.whole > 0 {
				look = on("look", t.whole)
			}
			there, err := ask[*view](t, "window.__omarchy.written().then(there => there && window.__omarchy.settle(80, 250)).then(there => there ? ("+look+") : null)",
				way{wait: 10 * time.Second, acts: true})
			if errors.Is(err, errDialog) {
				return ""
			}
			if err == nil && there != nil && len(there.Controls) >= 5 && !there.Bare {
				if t.whole > 0 {
					t.arrived = there
				}
				return ""
			}
		}
		// The page before it stops too, just before this one starts, and so does each frame inside either.
		begun := t.last(mark, "Page.frameStartedLoading")
		if t.moved(max(begun, mark), "Page.frameStoppedLoading") && (begun >= 0 || time.Since(asked) > time.Second) {
			break
		}
		if !started {
			state, err := ask[string](t, "document.readyState", way{wait: time.Second, acts: true})
			if errors.Is(err, errDialog) {
				return ""
			}
			loading = state != "complete"
		}
		if loading && t.pump(100*time.Millisecond, func(e event) bool {
			return t.its(e, "Page.frameNavigated", "Page.frameStoppedLoading") || e.dialogOf(t.session)
		}) != nil {
			return ""
		}
	}
	if t.asking() == nil {
		t.settle(150, 1500, 5*time.Second)
	}
	return ""
}

// opened are the tabs opened since before, and whether by this one. They are never made current, which only tab does.
func (t *tab) opened(before map[string]bool, waited bool) ([]newTab, error) {
	found := func() ([]target, error) {
		all, err := t.pages()
		return slices.DeleteFunc(all, func(p target) bool { return before[p.ID] }), err
	}
	all, err := found()
	blank := func(p target) bool { return p.URL == "" || p.URL == "about:blank" }
	if err == nil && (len(all) == 0 && !waited || slices.ContainsFunc(all, blank)) {
		t.pump(100*time.Millisecond, nil) // Chromium can expose the tab before it commits its first URL
		all, err = found()
	}
	var told []newTab
	for _, p := range all {
		told = append(told, newTab{N: p.n, Title: p.Title, URL: p.URL, FromPage: p.OpenerID == t.target.ID})
	}
	return told, err
}

func isDialog(err error) bool { return errors.Is(err, errDialog) }
