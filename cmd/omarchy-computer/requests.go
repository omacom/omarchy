package main

import (
	"bufio"
	"encoding/json"
	"errors"
	"io"
	"os"
	"slices"
	"strings"
	"time"
)

// How many commands run in one process: a JSON request per line in, a JSON answer per line out.
//
//	{"id": 1, "verb": "press", "args": ["12", "--window", "0x5581"]}
//	{"id": 1, "ok": true, "text": "pressed 12 ...", "result": {...}}
//
// The accessibility bus and its listener are set up once, so a command costs what it does and not what it takes to start.
// Every command keeps the checks it has on the command line.

const longestRequest = 1 << 20

var served = strings.Fields("windows controls press read type key sequence click click-at move scroll drag screenshot launch")

// requests is commands that follow each other, all on the person's screen or all on the agent's own desktop.
type requests struct {
	onScreen bool
	known    map[string]bool // the windows a command has told of, or that were there at the start
}

func (s *requests) run(name string, args []string) (*done, error) {
	args, err := s.allowed(name, args)
	if err != nil {
		return nil, err
	}
	return computer(name, args)
}

// allowed is a request's arguments as the command takes them, or what is wrong with it.
func (s *requests) allowed(name string, args []string) ([]string, error) {
	verbs := served
	if s.onScreen { // a note is on the person's screen
		verbs = append(slices.Clone(verbs), "point")
	}
	if !slices.Contains(verbs, name) {
		return nil, usage("serve takes %s", strings.Join(verbs, ", "))
	}
	c, err := commandOf(name, args)
	help := asksHelp("")
	switch {
	case errors.As(err, &help):
		return nil, usage("serve has no help: see omarchy agent computer --help")
	case err != nil:
		return nil, err
	case c.has("follow"):
		return nil, usage("serve does not take --follow")
	case s.onScreen:
		return append([]string{"--foreground"}, args...), nil
	case c.has("foreground"):
		return nil, usage("Start serve with --foreground to work on the person's screen")
	}
	return args, nil
}

// texts is a list of nothing but texts: a null among them would otherwise read as an empty one, and empty a field.
type texts []string

func (t *texts) UnmarshalJSON(said []byte) error {
	var all []*string
	if err := json.Unmarshal(said, &all); err != nil {
		return err
	}
	*t = nil
	for _, one := range all {
		if one == nil {
			return errors.New("null is no text")
		}
		*t = append(*t, *one)
	}
	return nil
}

type lateWindow struct {
	seen
	Pid int `json:"pid"`
}

// opened is the windows that came since the last answer, such as a dialog that opened after its report.
func (s *requests) opened() (late []lateWindow) {
	all, err := clients()
	if err != nil {
		return nil
	}
	now := map[string]bool{} // without those that closed, whose addresses Hyprland gives to others
	for _, c := range all {
		if s.known != nil && !s.known[c.Address] {
			late = append(late, lateWindow{seen{c.Address, c.Class, c.Title}, c.Pid})
		}
		now[c.Address] = true
	}
	s.known = now
	return late
}

// tell remembers the windows a result told of. Any other that opened meanwhile is still news.
func (s *requests) tell(d *done) {
	result := plain(d.told)
	all, _ := clients()
	for _, c := range all {
		if s.known != nil && strings.Contains(result, c.Address) {
			s.known[c.Address] = true
		}
	}
}

// answer is what a request came to.
func (s *requests) answer(name string, args []string) object {
	made, late := object{}, []lateWindow(nil)
	args, err := s.allowed(name, args)
	if err == nil {
		err = enterDesktop("windows", s.onScreen) // so that what is there now is seen in the desktop it works in
	}
	var d *done
	if err == nil {
		late = s.opened()
		d, err = computer(name, args)
	}
	if err != nil {
		f := failed(err)
		made = object{"ok": false, "code": f.code, "error": f.message, "details": object{}}
		if f.details != nil {
			made["details"] = f.details
		}
	} else {
		made = object{"ok": true, "text": d.text, "result": d.told}
		s.tell(d)
	}
	if late != nil {
		made["opened"] = late
	}
	return made
}

func serveRequests(onScreen bool) error {
	serving, quiet = true, 30*time.Millisecond // a window that opens later is told of with the next answer
	s := &requests{onScreen: onScreen}
	return s.serve(os.Stdin, os.Stdout)
}

func (s *requests) serve(input io.Reader, output io.Writer) error {
	out := json.NewEncoder(output)
	out.SetEscapeHTML(false)
	if err := out.Encode(object{"ready": true, "foreground": s.onScreen}); err != nil {
		return nil // whoever asked is gone
	}
	in := bufio.NewReaderSize(input, longestRequest+1) // room for the newline or to detect EOF at the limit
	for {
		line, err := in.ReadSlice('\n')
		long := err == bufio.ErrBufferFull
		for err == bufio.ErrBufferFull {
			_, err = in.ReadSlice('\n')
		}
		if text := strings.TrimSpace(string(line)); long || text != "" && (err == nil || err == io.EOF) {
			var request struct {
				ID   any
				Verb string
				Args texts
			}
			made := object{"ok": false, "code": 2, "details": object{},
				"error": `Send one JSON object per line of at most a megabyte, such as {"id":1,"verb":"windows"}, with args a list of strings`}
			if !long && json.Unmarshal([]byte(text), &request) == nil {
				made = s.answer(request.Verb, request.Args)
			}
			made["id"] = request.ID
			if out.Encode(made) != nil {
				return nil
			}
		}
		if err != nil {
			return nil
		}
	}
}
