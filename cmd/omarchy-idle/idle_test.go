package main

import (
	"bufio"
	"bytes"
	"errors"
	"reflect"
	"slices"
	"strings"
	"testing"
)

func TestSocketPaths(t *testing.T) {
	cases := map[string][]string{
		"":                                    nil,
		"tcp:host=localhost,port=1":           nil,
		"unix:path=/run/user/1000/bus":        {"/run/user/1000/bus"},
		"unix:abstract=/tmp/dbus-1,guid=12":   {"@/tmp/dbus-1"},
		"unix:path=/a%20b;unix:guid=1,path=c": {"/a b", "c"},
		"unix:path=%zz;unixexec:path=/bin/sh": nil,
	}
	for address, want := range cases {
		if got := socketPaths(address); !slices.Equal(got, want) {
			t.Errorf("socketPaths(%q) = %q, want %q", address, got, want)
		}
	}
}

func TestSessionAddress(t *testing.T) {
	t.Setenv("DBUS_SESSION_BUS_ADDRESS", "")
	if _, err := connectSession(); err == nil {
		t.Error("an empty address is no session bus")
	}
}

// pipe is a connection whose other end is two buffers.
type pipe struct{ fromBus, sent bytes.Buffer }

func (p *pipe) Read(data []byte) (int, error)  { return p.fromBus.Read(data) }
func (p *pipe) Write(data []byte) (int, error) { return p.sent.Write(data) }

func received(t *testing.T, data []byte) []message {
	t.Helper()
	b := bus{in: bufio.NewReader(bytes.NewReader(data))}
	var all []message
	for {
		m, err := b.receive()
		if err != nil {
			return all
		}
		all = append(all, m)
	}
}

func TestMessagesSurviveTheWire(t *testing.T) {
	sent := message{kind: typeCall, serial: 7, replySerial: 9, body: []any{"å", uint32(5), "", "abc"}}
	sent.texts[fieldPath], sent.texts[fieldMember], sent.texts[fieldSender] = "/ScreenSaver", "Inhibit", ":1.5"
	got := received(t, slices.Concat(sent.encode(), sent.encode()))
	sent.texts[fieldSignature] = "suss"
	if len(got) != 2 || !reflect.DeepEqual(got[0], sent) || !reflect.DeepEqual(got[1], sent) {
		t.Errorf("got %+v, want twice %+v", got, sent)
	}
}

func TestBigEndianMessage(t *testing.T) {
	data := []byte("B\x01\x00\x01\x00\x00\x00\x04\x00\x00\x00\x02\x00\x00\x00\x07\x08\x01g\x00\x01u\x00\x00\x00\x00\x00\x2a")
	got := received(t, data)
	if len(got) != 1 || got[0].serial != 2 || !reflect.DeepEqual(got[0].body, []any{uint32(42)}) {
		t.Errorf("got %+v", got)
	}
}

func TestBrokenMessages(t *testing.T) {
	whole := message{kind: typeCall, serial: 1, body: []any{"text", uint32(1)}}
	whole.texts[fieldMember] = "Inhibit"
	data := whole.encode()
	for at := range data {
		for _, value := range []byte{0, 1, 0x7f, 0xff} {
			broken := slices.Clone(data)
			broken[at] = value
			received(t, broken) // must not panic
		}
		received(t, data[:at])
	}
}

func TestLogin(t *testing.T) {
	p := &pipe{}
	p.fromBus.WriteString("OK 1234\r\n")
	if _, err := login(p); err != nil || !strings.HasSuffix(p.sent.String(), "\r\nBEGIN\r\n") {
		t.Errorf("login sent %q, %v", p.sent.String(), err)
	}
	p = &pipe{}
	p.fromBus.WriteString("REJECTED ANONYMOUS\r\n")
	if _, err := login(p); err == nil {
		t.Error("a refused login is an error")
	}
}

type shell struct {
	lines []string
	gone  bool
}

func (s *shell) Write(line []byte) (int, error) {
	if s.gone {
		return 0, errors.New("broken pipe")
	}
	s.lines = append(s.lines, string(line))
	return len(line), nil
}

func newHelper() (*helper, *shell, *pipe) {
	s, p := &shell{}, &pipe{}
	return &helper{bus: &bus{conn: p}, out: s, inhibitors: []inhibitor{}, nextCookie: 1}, s, p
}

func (h *helper) take(t *testing.T, p *pipe, sender, member string, body ...any) message {
	t.Helper()
	call := message{kind: typeCall, serial: 3, body: body}
	call.texts[fieldPath], call.texts[fieldInterface] = "/ScreenSaver", name
	call.texts[fieldMember], call.texts[fieldSender] = member, sender
	p.sent.Reset()
	if err := h.answer(received(t, call.encode())[0]); err != nil {
		t.Fatal(err)
	}
	return received(t, p.sent.Bytes())[0]
}

func left(who string) message {
	m := message{kind: typeSignal, body: []any{who, who, ""}}
	m.texts[fieldSender], m.texts[fieldMember] = busName, "NameOwnerChanged"
	return m
}

func TestInhibits(t *testing.T) {
	h, s, p := newHelper()
	first := h.take(t, p, ":1.1", "Inhibit", "firefox", "video").body[0].(uint32)
	second := h.take(t, p, ":1.2", "Inhibit", "<mpv>", strings.Repeat("ø", maxText+1)).body[0].(uint32)
	if first == 0 || first == second {
		t.Errorf("cookies %d and %d", first, second)
	}
	if s.lines[0] != `{"inhibitors":[{"app":"firefox","reason":"video"}]}`+"\n" {
		t.Errorf("published %q", s.lines[0])
	}
	if got := h.inhibitors[1].Reason; got != strings.Repeat("ø", maxText) {
		t.Errorf("a long reason is cut to %d bytes", len(got))
	}

	h.take(t, p, ":1.2", "UnInhibit", first)
	if len(h.inhibitors) != 2 {
		t.Error("another program released an inhibit")
	}
	h.notice(left("org.mpris.MediaPlayer2.firefox"))
	h.notice(left(":1.2"))
	h.take(t, p, ":1.1", "UnInhibit", first)
	if len(h.inhibitors) != 0 || s.lines[len(s.lines)-1] != `{"inhibitors":[]}`+"\n" {
		t.Errorf("left over: %+v, published %q", h.inhibitors, s.lines)
	}
}

func TestAnswersBeforeItPublishes(t *testing.T) {
	h, _, p := newHelper()
	cookie := h.take(t, p, ":1.1", "Inhibit", "a", "").body[0]
	h.out = writer(func(line []byte) {
		if p.sent.Len() == 0 {
			t.Error("the caller waits for the shell to read")
		}
	})
	h.take(t, p, ":1.1", "UnInhibit", cookie)
}

type writer func([]byte)

func (w writer) Write(line []byte) (int, error) { w(line); return len(line), nil }

func TestStandardCalls(t *testing.T) {
	h, _, p := newHelper()
	ask := func(path, iface, member string, body ...any) []byte {
		call := message{kind: typeCall, serial: 3, body: body}
		call.texts[fieldPath], call.texts[fieldInterface] = path, "org.freedesktop.DBus."+iface
		call.texts[fieldMember], call.texts[fieldSender] = member, ":1.1"
		p.sent.Reset()
		if err := h.answer(received(t, call.encode())[0]); err != nil {
			t.Fatal(err)
		}
		return p.sent.Bytes()
	}
	for path := range parents {
		if got := ask(path, "Introspectable", "Introspect"); !bytes.Contains(got, []byte("<node name=")) {
			t.Errorf("%s has no children: %q", path, got)
		}
	}
	if got := ask("/ScreenSaver", "Properties", "GetAll", name); !bytes.Contains(got, []byte("a{sv}")) || !bytes.HasSuffix(got, make([]byte, 8)) {
		t.Errorf("GetAll: %q", got)
	}
}

func TestCookieAfterTheLastOne(t *testing.T) {
	h, _, p := newHelper()
	h.nextCookie = 1<<32 - 1
	h.take(t, p, ":1.1", "Inhibit", "a", "")
	if got := h.take(t, p, ":1.1", "Inhibit", "b", "").body[0]; got != uint32(1) {
		t.Errorf("got %v, want 1", got)
	}
}

func TestRefusals(t *testing.T) {
	h, s, p := newHelper()
	for range maxInhibitors {
		h.take(t, p, ":1.1", "Inhibit", "a", "")
	}
	cases := []struct {
		member, want string
		body         []any
	}{
		{"Inhibit", "org.freedesktop.DBus.Error.LimitsExceeded", []any{"a", ""}},
		{"Inhibit", "org.freedesktop.DBus.Error.InvalidArgs", []any{"a"}},
		{"UnInhibit", "org.freedesktop.DBus.Error.InvalidArgs", []any{"a"}},
		{"Lock", "org.freedesktop.DBus.Error.UnknownMethod", nil},
	}
	for _, c := range cases {
		if got := h.take(t, p, ":1.1", c.member, c.body...).texts[fieldErrorName]; got != c.want {
			t.Errorf("%s %v: got %q, want %q", c.member, c.body, got, c.want)
		}
	}

	h.notice(left(":1.1"))
	s.gone = true
	if got := h.take(t, p, ":1.1", "Inhibit", "a", ""); got.body[0] != "idle service disconnected" || !h.shellGone {
		t.Errorf("got %+v once the shell is gone", got)
	}
}
