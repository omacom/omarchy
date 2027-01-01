package main

import (
	"bufio"
	"encoding/json"
	"fmt"
	"io"
	"net"
	"path/filepath"
	"slices"
	"strings"
	"sync"
	"testing"
	"time"
)

// fakeBrowser speaks the pipe as a browser does, with the calls it was sent as "session method".
type fakeBrowser struct {
	sync.Mutex
	in     *bufio.Reader
	out    io.WriteCloser
	log    []string
	params map[string]json.RawMessage // of the last, by the same
}

func (f *fakeBrowser) say(format string, args ...any) { fmt.Fprintf(f.out, format+"\x00", args...) }

const floodSize = 20000

func (f *fakeBrowser) run() {
	defer f.out.Close()
	refuseFrames := false
	for attached := 0; ; {
		raw, err := f.in.ReadBytes(0)
		if err != nil {
			return
		}
		var m message
		json.Unmarshal(raw[:len(raw)-1], &m)
		f.Lock()
		f.log = append(f.log, m.SessionID+" "+m.Method)
		f.params[m.SessionID+" "+m.Method] = m.Params
		f.Unlock()
		result := "{}"
		page := func(session, target, kind string) {
			f.say(`{"method":"Target.attachedToTarget","params":{"sessionId":%q,"waitingForDebugger":true,"targetInfo":{"targetId":%q,"type":%q}}}`, session, target, kind)
		}
		switch m.Method {
		case "Target.getTargets":
			result = `{"targetInfos":[{"targetId":"T1","type":"page","title":"Fake","url":"about:blank"}]}`
		case "Target.createTarget":
			result = `{"targetId":"T1"}`
		case "Target.attachToTarget":
			attached++
			result = fmt.Sprintf(`{"sessionId":"S%d"}`, attached)
		case "RefuseFrames":
			refuseFrames = true
		case "Page.getFrameTree":
			if refuseFrames {
				f.say(`{"id":%d,"error":{"message":"tab unavailable"}}`, *m.ID)
				continue
			}
		case "Page.enable":
			f.say(`{"method":"Page.javascriptDialogOpening","sessionId":%q,"params":{"type":"confirm","message":"Sure?"}}`, m.SessionID)
		case "Target.setAutoAttach":
			page("A2", "T2", "page")
		case "Worker":
			page("W1", "TW", "worker")
		case "Open":
			page("A3", "T3", "page")
		case "Ask":
			f.say(`{"method":"Page.fileChooserOpened","sessionId":"S1","params":{}}`)
		case "Close":
			f.say(`{"method":"Target.detachedFromTarget","params":{"sessionId":"S1"}}`)
			continue
		case "Flood":
			for range floodSize {
				f.say(`{"method":"Page.frameStartedLoading","params":{"frameId":"F","pad":"%s"}}`, strings.Repeat("x", 1024))
			}
		case "Browser.close":
			return
		}
		f.say(`{"id":%d,"result":%s}`, *m.ID, result)
	}
}

func (f *fakeBrowser) got(what string) bool {
	f.Lock()
	defer f.Unlock()
	return slices.Contains(f.log, what)
}

func TestRelay(t *testing.T) {
	dir := t.TempDir()
	fromRelay, toBrowser := io.Pipe()
	fromBrowser, out := io.Pipe()
	browser := &fakeBrowser{in: bufio.NewReader(fromRelay), out: out, params: map[string]json.RawMessage{}}
	go browser.run()
	server, err := net.Listen("unix", filepath.Join(dir, "socket"))
	if err != nil {
		t.Fatal(err)
	}
	events, hyprland := net.Pipe()
	ended := make(chan bool)
	go func() {
		newRelay(toBrowser).run(fromBrowser, server, events)
		close(ended)
	}()
	command := func() *link {
		sock, err := dial(dir)
		if err != nil {
			t.Fatal(err)
		}
		return &link{home: dir, sock: sock, in: bufio.NewReader(sock)}
	}
	one, two := command(), command()
	call := func(c *link, method string, params object, session string) object {
		t.Helper()
		raw, err := c.call(method, params, way{session: session})
		if err != nil {
			t.Fatal(method, err)
		}
		return fields(raw)
	}
	until := func(what string, ready func() bool) {
		t.Helper()
		for end := time.Now().Add(5 * time.Second); !ready(); time.Sleep(5 * time.Millisecond) {
			if time.Now().After(end) {
				t.Fatal(what)
			}
		}
	}

	// Two commands asking for a tab's session share one, attached once.
	for _, c := range []*link{one, two} {
		if got := call(c, "omarchy.session", object{"targetId": "T1"}, "")["sessionId"]; got != "S1" {
			t.Fatal(got)
		}
	}
	// A new tab is handed out once it has answered: Chromium now and then loses one that is sent on before.
	if _, err := one.newTab(false); err != nil || !browser.got("S1 Page.getFrameTree") {
		t.Errorf("a new tab was not waited for: %v", err)
	}
	closed := func() bool {
		browser.Lock()
		defer browser.Unlock()
		params := browser.params[" Target.closeTarget"]
		delete(browser.params, " Target.closeTarget")
		return fields(params)["targetId"] == "T1"
	}
	two.home = filepath.Join(dir, "missing")
	if _, err := two.newTab(true); err == nil || !closed() {
		t.Errorf("a tab whose number could not be saved should be closed: %v", err)
	}
	two.home = dir
	call(one, "RefuseFrames", nil, "")
	if _, err := one.newTab(true); err == nil || !closed() {
		t.Errorf("a tab that failed its first call should be closed: %v", err)
	}
	// A page the browser opens is held until it holds its file choosers and is kept awake, then let go, and keeps that session.
	call(two, "Open", nil, "")
	call(two, "Worker", nil, "")
	until("a page that a page opened was left paused", func() bool { return browser.got("A3 Runtime.runIfWaitingForDebugger") })
	until("a worker was left paused", func() bool { return browser.got("W1 Runtime.runIfWaitingForDebugger") })
	var held []string
	for _, sent := range browser.log {
		if method, its := strings.CutPrefix(sent, "A2 "); its {
			held = append(held, method)
		}
	}
	if want := []string{"Page.enable", "Page.setInterceptFileChooserDialog", "Emulation.setFocusEmulationEnabled", "Runtime.runIfWaitingForDebugger"}; !slices.Equal(held, want) {
		t.Error(held)
	}
	if got := call(one, "omarchy.session", object{"targetId": "T2"}, "")["sessionId"]; got != "A2" {
		t.Error(got)
	}

	// While the person has the agent's workspace open, file choosers are theirs. Once it is put away, held again, and so where
	// its monitor is unplugged, or Hyprland says no more.
	holds := func(want bool) {
		t.Helper()
		until("file choosers", func() bool {
			call(two, "Echo", nil, "")
			browser.Lock()
			defer browser.Unlock()
			for _, session := range []string{"S1", "A2"} {
				if fields(browser.params[session+" Page.setInterceptFileChooserDialog"])["enabled"] != want {
					return false
				}
			}
			return true
		})
	}
	const opened = "activespecial>>special:agent,DP-1\n"
	for _, away := range []string{"activespecial>>,DP-1\n", "monitorremoved>>DP-1\n", ""} {
		io.WriteString(hyprland, "workspace>>1\n"+opened)
		holds(false)
		if away == "" {
			hyprland.Close()
		} else {
			io.WriteString(hyprland, away)
		}
		holds(true)
	}

	// A dialog the page opened is remembered for whoever asks next, and its ask for a file until a command looks.
	until("no dialog", func() bool { return call(one, "omarchy.dialog", object{"sessionId": "S1"}, "")["dialog"] != nil })
	call(one, "Ask", nil, "")
	for _, c := range []struct {
		session string
		want    bool
	}{{"A2", false}, {"S1", true}, {"S1", false}} {
		if got := call(two, "omarchy.asked", object{"sessionId": c.session}, "")["asked"]; got != c.want {
			t.Errorf("%s asked for a file: %v", c.session, got)
		}
	}

	// A command that stops reading holds up no other.
	call(one, "Flood", nil, "")
	// Two has the entire flood queued. Time a new command so the clock doesn't include decoding 20 MB of events.
	began := time.Now()
	fresh := command()
	if call(fresh, "Echo", nil, ""); time.Since(began) > 2*time.Second {
		t.Errorf("a command waited %v behind one that is not reading", time.Since(began))
	}
	fresh.sock.Close()
	before := len(two.events)
	call(two, "Echo", nil, "")
	if got := len(two.events) - before; got != floodSize {
		t.Errorf("the slow reader got %d of %d events", got, floodSize)
	}

	// A call that makes no sense is the browser's to refuse.
	call(two, "Target.attachToTarget", object{"targetId": 42}, "")

	// What is asked of a tab that closes is not waited for.
	began = time.Now()
	if _, err := one.call("Close", nil, way{session: "S1"}); err == nil || time.Since(began) > 2*time.Second {
		t.Errorf("a closed tab: %v after %v", err, time.Since(began))
	}

	one.call("Browser.close", nil, way{wait: 2 * time.Second})
	select {
	case <-ended:
	case <-time.After(5 * time.Second):
		t.Error("the relay should end with the browser")
	}
}
