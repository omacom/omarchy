package main

import (
	"bytes"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"
)

// heardPilot does each press at once, and has the person speak where a step says so.
type heardPilot struct {
	pilot
	did   []string
	speak map[string]string
}

// answersEnds answers each end with what the person says next, and then with nothing more.
type answersEnds struct {
	bytes.Buffer
	says *io.PipeWriter
	next []string
}

func (e *answersEnds) Write(line []byte) (int, error) {
	if bytes.HasPrefix(line, []byte(`{"end"`)) {
		if len(e.next) == 0 {
			e.says.Close()
		} else {
			go io.WriteString(e.says, e.next[0]+"\n")
			e.next = e.next[1:]
		}
	}
	return e.Buffer.Write(line)
}

func (h *heardPilot) parse(line string) *step { return parseStep(line) }
func (h *heardPilot) instead(s *step) *step   { return s }
func (h *heardPilot) anotherWay() string      { return "" }
func (h *heardPilot) now() string             { return "listed afresh" }
func (h *heardPilot) do(s *step) (string, certainty, error) {
	h.did = append(h.did, *s.name)
	if *s.name == "Delete" {
		return "", sure, declined("They said no")
	}
	if words := h.speak[*s.name]; words != "" {
		h.person.heard <- words
	}
	if *s.name == "Held" {
		if err := h.person.hold(); err != nil {
			return "", look, err
		}
	}
	return "done", sure, nil
}

// What the person says goes before the steps already written, and takes a finished task up again. What was
// done in several steps is held against the goal once, by a reader who only has the record of it.
func TestTalk(t *testing.T) {
	var asked []string
	replies := []string{"press 1 \"Small\"\npress 2 \"Order\"\n", "press 3 \"Large\"\ndone: ordered a large one\n", "VERDICT: wrong: it is medium", "done: it is large\n", "press 4 \"Two\"\ndone: two now\n"}
	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if !strings.HasSuffix(r.URL.Path, "/chat/completions") {
			http.NotFound(w, r)
			return
		}
		body, _ := io.ReadAll(r.Body)
		asked = append(asked, string(body))
		io.WriteString(w, "data: "+plain(object{"choices": []object{{"delta": object{"content": replies[len(asked)-1]}, "finish_reason": "stop"}}})+"\n\ndata: [DONE]\n\n")
	}))
	defer server.Close()
	m, err := newModel(server.URL+"/v1", "test", "")
	if err != nil {
		t.Fatal(err)
	}
	in, says := io.Pipe()
	told := &answersEnds{says: says, next: []string{"make it two"}}
	h := &heardPilot{pilot: newPilot(m, "order one", 10), speak: map[string]string{"Small": "no, a large one"}}
	h.hands, h.person = h, talking(in, told)
	h.messages = []said{{Role: "system", Content: "work"}, {Role: "user", Content: "goal"}}
	if _, err := h.converse(); err != nil {
		t.Fatal(err)
	}
	if got := strings.Join(h.did, ","); got != "Small,Large,Two" {
		t.Errorf("did %s", got)
	}
	mark := h.person.mark
	if !strings.Contains(asked[1], mark+" no, a large one") || !strings.Contains(asked[0], "begins with "+mark) {
		t.Errorf("the model was not told that they spoke: %s", asked[1])
	}
	if !strings.Contains(asked[2], "closing words: ordered a large one") || !strings.Contains(asked[3], "not what was asked: it is medium") {
		t.Errorf("the model was not told what a second look found: %s", asked[3])
	}
	if !strings.Contains(asked[4], mark+" make it two\\n\\nlisted afresh") {
		t.Errorf("the model was not taken up again: %s", asked[4])
	}
	if !strings.Contains(told.String(), `{"end":{"answer":"two now","done":true}}`) {
		t.Errorf("told %s", told.String())
	}
}

// A task they said no to, or that gave up, ends and does not wait for what they say next. One that asks does.
func TestGivenUp(t *testing.T) {
	reply := ""
	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		io.WriteString(w, "data: "+plain(object{"choices": []object{{"delta": object{"content": reply}, "finish_reason": "stop"}}})+"\n\ndata: [DONE]\n\n")
	}))
	defer server.Close()
	m, err := newModel(server.URL+"/v1", "test", "")
	if err != nil {
		t.Fatal(err)
	}
	for _, c := range []struct {
		reply, end string
		waits      bool
	}{
		{"press 1 \"Delete\"\n", "They said no", false},
		{"press 1 \"One\"\npress 2 \"Two\"\npress 3 \"Three\"\n", "Stopped at 2 steps", false},
		{"ask: Which one?\n", "Which one?", true},
	} {
		reply = c.reply
		in, says := io.Pipe()
		told := &answersEnds{says: says}
		h := &heardPilot{pilot: newPilot(m, "delete it", 2)}
		h.hands, h.person = h, talking(in, told)
		h.messages = []said{{Role: "system", Content: "work"}, {Role: "user", Content: "goal"}}
		o, err := h.converse()
		says.Close()
		if waited := strings.Contains(told.String(), `"end"`); waited != c.waits || waited != (err == nil) {
			t.Errorf("%q: ended with %v, and told %s", c.reply, err, told.String())
		} else if got := told.String(); err != nil && !strings.Contains(err.Error(), c.end) || err == nil && (o.Answer != c.end || !strings.Contains(got, c.end)) {
			t.Errorf("%q: ended with %v and %v", c.reply, o, err)
		}
	}
}

// A step held because they spoke is not asked for again where they want it left.
func TestHeld(t *testing.T) {
	asked, replies := 0, []string{"press 1 \"Held\"\n", "press 1 \"Held\"\n", "done: left as it is\n", "done: left as it is\n"}
	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		reply := replies[min(asked, len(replies)-1)]
		asked++
		io.WriteString(w, "data: "+plain(object{"choices": []object{{"delta": object{"content": reply}, "finish_reason": "stop"}}})+"\n\ndata: [DONE]\n\n")
	}))
	defer server.Close()
	m, err := newModel(server.URL+"/v1", "test", "")
	if err != nil {
		t.Fatal(err)
	}
	in, says := io.Pipe()
	h := &heardPilot{pilot: newPilot(m, "press it", 10), speak: map[string]string{"Held": "leave it as it is"}}
	h.hands, h.person = h, talking(in, &answersEnds{says: says})
	h.messages = []said{{Role: "system", Content: "work"}, {Role: "user", Content: "goal"}}
	if o, err := h.converse(); err != nil || o.Answer != "left as it is" || len(h.did) != 1 {
		t.Errorf("tried %v, and ended with %v and %v", h.did, o, err)
	}
}

// Once whoever began a task is gone, it does nothing more.
func TestGone(t *testing.T) {
	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		io.WriteString(w, "data: "+plain(object{"choices": []object{{"delta": object{"content": "press 1 \"One\"\npress 2 \"Two\"\n"}, "finish_reason": "stop"}}})+"\n\ndata: [DONE]\n\n")
	}))
	defer server.Close()
	m, err := newModel(server.URL+"/v1", "test", "")
	if err != nil {
		t.Fatal(err)
	}
	h := &heardPilot{pilot: newPilot(m, "press both", 10)}
	h.hands, h.person = h, talking(strings.NewReader(""), io.Discard)
	h.messages = []said{{Role: "system", Content: "work"}, {Role: "user", Content: "goal"}}
	for !h.person.spoke() {
		time.Sleep(time.Millisecond)
	}
	if _, err := h.converse(); err == nil || h.did != nil {
		t.Errorf("did %v, and ended with %v", h.did, err)
	}
	in, says := io.Pipe()
	defer says.Close()
	if p := talking(in, io.Discard); p.spoke() || p.gone() {
		t.Error("it is taken for gone while it is only quiet")
	} else if p.heard <- "no, the other"; !p.spoke() || p.gone() {
		t.Error("what was said is not noticed")
	}
}
