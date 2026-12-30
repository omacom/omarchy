package main

import (
	"bufio"
	"encoding/json"
	"errors"
	"os"
	"os/exec"
	"path/filepath"
	"sync"
	"testing"
	"time"
)

// With OMARCHY_TEST_BRIDGE, this test program does what test/lib/agent_browser.py asks of it, a line of JSON for each, and
// asks back what a person or their mail would answer. So the tests that drive a real browser reach the same code as the
// commands do.
func TestMain(m *testing.M) {
	if os.Getenv("OMARCHY_TEST_BRIDGE") == "" {
		os.Exit(m.Run())
	}
	if chromium := os.Getenv("CHROMIUM"); chromium != "" { // of its own, without a desktop
		launchHidden = func(words []string) error {
			words[4] = chromium
			words = append(words[:len(words)-1], "--headless=new", "--no-sandbox", "about:blank")
			return exec.Command(words[0], words[1:]...).Start()
		}
	}
	if len(os.Args) == 2 && os.Args[1] == "helper" {
		hold := filepath.Join(os.Getenv("XDG_RUNTIME_DIR"), "hold-downloads")
		linked = func(from, to string) error { // as long as a test has one held
			for ; exists(hold); time.Sleep(20 * time.Millisecond) {
				os.WriteFile(filepath.Join(filepath.Dir(hold), "holding"), nil, 0o600)
			}
			return os.Link(from, to)
		}
		if err := serve(); err != nil {
			panic(err)
		}
		return
	}
	newBridge().serve()
}

type asked struct {
	ID         int
	Op         string
	Args       []string
	Goal, Text string
	Start, URL string
	Pilot      int
	Most       int
	Hooks      []string
	Answer     json.RawMessage
}

type bridge struct {
	mu      sync.Mutex
	out     *json.Encoder
	pilots  []*webPilot
	pending map[int]chan json.RawMessage
	asks    int
}

func newBridge() *bridge {
	return &bridge{out: json.NewEncoder(os.Stdout), pending: map[int]chan json.RawMessage{}}
}

func (b *bridge) send(what object) {
	b.mu.Lock()
	defer b.mu.Unlock()
	if err := b.out.Encode(what); err != nil {
		panic(err)
	}
}

// ask has the test answer.
func (b *bridge) ask(name string, args ...any) json.RawMessage {
	b.mu.Lock()
	b.asks++
	id, answer := b.asks, make(chan json.RawMessage, 1)
	b.pending[id] = answer
	b.mu.Unlock()
	b.send(object{"ask": name, "id": id, "args": args})
	return <-answer
}

func (b *bridge) hook(name string) {
	switch name {
	case "confirm":
		confirmed = func(label, loss string, o *order, w *wallet) (bool, error) {
			said := object{"label": label, "loss": loss}
			if o != nil {
				shown := object{"site": o.Site, "shop": o.Shop, "total": o.Total, "about": o.about}
				if o.summary != "" {
					shown["summary"] = o.summary
				}
				if o.card != "" {
					shown["card"], shown["hosts"] = o.card, o.hosts
				}
				said["order"] = shown
			}
			if w != nil {
				said["wallet"] = object{"url": w.url}
			}
			var yes bool
			json.Unmarshal(b.ask("confirm", said), &yes)
			if yes && w != nil {
				in, err := w.approved()
				return in != nil && *in, err
			}
			return yes, nil
		}
	case "card":
		savedCard = func() (c *card, err error) {
			return c, json.Unmarshal(b.ask("card"), &c)
		}
	case "wallet":
		chosenWallet = func() (kind string) {
			json.Unmarshal(b.ask("wallet"), &kind)
			return kind
		}
	case "mail":
		theirMail = func() (box, error) { return bridgedMail{b}, nil }
	case "waited":
		waitMail = func(string, time.Duration) (m *mailed, err error) {
			return m, json.Unmarshal(b.ask("waited"), &m)
		}
	case "used":
		mailUsed = func(host string) error { b.ask("used", host); return nil }
	case "address":
		webAddress = func(said string) (address string, err error) {
			return address, json.Unmarshal(b.ask("address", said), &address)
		}
	case "person":
		requested = func(title, body, button string, meanwhile func() error) error {
			b.ask("person", title, body, button)
			defer b.ask("dismissed")
			return meanwhile()
		}
	}
}

type bridgedMail struct{ *bridge }

func (b bridgedMail) recent(name string, since time.Time) (found []letter, err error) {
	var all []struct {
		At                  float64
		From, Subject, Text string
	}
	json.Unmarshal(b.ask("mail", name, seconds(since)), &all)
	for _, l := range all {
		found = append(found, letter{time.UnixMilli(int64(l.At * 1000)), l.From, l.Subject, l.Text})
	}
	return found, nil
}

func (b *bridge) serve() {
	in := bufio.NewReader(os.Stdin)
	for {
		line, err := in.ReadBytes('\n')
		if err != nil {
			return
		}
		var a asked
		if err := json.Unmarshal(line, &a); err != nil {
			panic(err)
		}
		if a.Op == "answer" {
			b.mu.Lock()
			b.pending[a.ID] <- a.Answer
			delete(b.pending, a.ID)
			b.mu.Unlock()
			continue
		}
		go func() {
			told, err := b.do(a)
			reply := object{"id": a.ID, "result": told}
			if err != nil {
				f := failed(err)
				reply = object{"id": a.ID, "error": f.message, "code": f.code, "details": f.details, "repeated": f.repeated, "declined": f.declined}
			}
			b.send(reply)
		}()
	}
}

func (s *step) shown() object {
	if s == nil {
		return nil
	}
	return object{"verb": s.verb, "n": s.n, "name": s.name, "row": s.row, "text": s.text, "on": s.on, "error": s.err, "how": s.how, "place": s.place.shown(),
		"offer": s.offer, "quantity": s.quantity}
}

func (b *bridge) do(a asked) (any, error) {
	if a.Most == 0 {
		a.Most = 60
	}
	var w *webPilot
	if a.Pilot > 0 {
		b.mu.Lock()
		w = b.pilots[a.Pilot-1]
		b.mu.Unlock()
	}
	switch a.Op {
	case "hooks":
		for _, name := range a.Hooks {
			b.hook(name)
		}
		return nil, nil
	case "wait":
		personWait = time.Duration(a.Most) * time.Second
		return nil, nil
	case "run":
		r, err := (&caller{}).browser(a.Args[0], a.Args[1:])
		if err != nil {
			return nil, err
		}
		if r.Outcome != nil {
			return object{"result": r.Outcome, "text": r.render(a.Args[0])}, nil
		}
		return object{"result": r, "answered": r.Answered, "text": r.render(a.Args[0])}, nil
	case "computer":
		d, err := computer(a.Args[0], a.Args[1:])
		if err != nil {
			return nil, err
		}
		return object{"result": d.told, "text": d.text}, nil
	case "js":
		var value json.RawMessage
		return &value, lookingOn(func(t *tab) (err error) {
			for _, expression := range a.Args {
				if err = t.js(expression, &value, way{acts: true}); err != nil {
					break
				}
			}
			return err
		})
	case "typed", "payment": // how many fields for a card the page has, or whether one would be filled in
		n := 0
		return &n, lookingOn(func(t *tab) error {
			if a.Op == "payment" {
				_, err := t.payment()
				return err
			}
			all, err := t.places(false)
			for _, p := range all {
				n += len(p.fields)
			}
			return err
		})
	case "page-script": // another one, as after an update
		pageScriptOf = a.Text
		return nil, nil
	case "path":
		return nil, os.Setenv("PATH", a.Text)
	case "account":
		return nil, keep("agent-email", []byte(plain(mailbox{Kind: a.Args[0], Address: a.Args[1], Name: a.Args[2]})))
	case "instead":
		was := mailExpected
		defer func() { mailExpected = was }()
		mailExpected = func(string) bool { return true }
		return w.instead(&step{verb: "ask", text: &a.Text}).verb, nil
	case "asking":
		var open *dialog
		err := lookingOn(func(t *tab) error { open = t.asking(); return nil })
		return open, err
	case "parse":
		return (&webPilot{}).parse(a.Text).shown(), nil
	case "model": // what WebPilot takes to use the one that is asked for
		m, err := findModel(a.Args[0], a.Args[1])
		if err != nil {
			return nil, err
		}
		return object{"url": m.at.String(), "model": m.name, "key": m.key}, nil
	case "pilot":
		var m *model
		if a.URL != "" {
			var err error
			if m, err = newModel(a.URL, a.Args[0], a.Args[1]); err != nil {
				return nil, err
			}
		}
		b.mu.Lock()
		defer b.mu.Unlock()
		b.pilots = append(b.pilots, newWebPilot(m, a.Goal, a.Most))
		return len(b.pilots), nil
	case "begin":
		return nil, w.begin(a.Start)
	case "go":
		return w.run()
	case "step":
		s := w.parse(a.Text)
		if s == nil {
			return nil, errors.New("not a step: " + a.Text)
		}
		told, went, err := w.do(s)
		return []any{told, []any{false, nil, true}[went]}, err
	case "listing":
		return w.look(a.Text, nil), nil
	case "caught-up": // with what the page has drawn since it was listed
		w.fresh(0)
		w.take(w.unlisted)
		return nil, nil
	case "state":
		all := []control{}
		for _, n := range w.entries.order {
			all = append(all, *w.entries.by[n])
		}
		return object{"messages": append([]said{}, w.messages...), "entries": all, "steps": append([]record{}, w.steps...), "url": w.url, "dialog": w.dialog, "drags": w.drags, "tab": w.tab, "unsure": w.unsure}, nil
	}
	return nil, errors.New("no such thing: " + a.Op)
}
