// omarchy-idle owns org.freedesktop.ScreenSaver for the shell's idle service, which
// runs it as a child and reads one JSON line per change in the outstanding inhibits.
// Browsers and players request idle inhibition over this D-Bus name
// (xdg-desktop-portal-gtk forwards the Inhibit portal here too), and QML has no way
// to export a D-Bus object of its own.
//
// Only ScreenSaver is owned. Chromium sends audio, downloads, and WebRTC to
// org.freedesktop.PowerManagement, which stays unowned so background music cannot
// pin the screensaver and lock off.
package main

import (
	"encoding/json"
	"io"
	"math/rand/v2"
	"os"
	"os/signal"
	"slices"
	"strings"
	"syscall"
)

const (
	busName = "org.freedesktop.DBus"
	busPath = "/org/freedesktop/DBus"
	name    = "org.freedesktop.ScreenSaver"

	maxInhibitors = 256
	maxText       = 4096

	// The idle service does not start the helper again after this one.
	exitNoSessionBus = 78

	// Only programs that leave the bus: the last argument is the new owner.
	leavers = "type='signal',sender='org.freedesktop.DBus',path='/org/freedesktop/DBus'," +
		"interface='org.freedesktop.DBus',member='NameOwnerChanged',arg2=''"

	introspection = `<!DOCTYPE node PUBLIC "-//freedesktop//DTD D-BUS Object Introspection 1.0//EN"
 "http://www.freedesktop.org/standards/dbus/1.0/introspect.dtd">
<node>
  <interface name="org.freedesktop.ScreenSaver">
    <method name="Inhibit">
      <arg name="application_name" type="s" direction="in"/>
      <arg name="reason_for_inhibit" type="s" direction="in"/>
      <arg name="cookie" type="u" direction="out"/>
    </method>
    <method name="UnInhibit">
      <arg name="cookie" type="u" direction="in"/>
    </method>
  </interface>
</node>
`
)

// What tools find on their way down to the two paths.
var parents = map[string]string{
	"/":                `<node><node name="org"/><node name="ScreenSaver"/></node>`,
	"/org":             `<node><node name="freedesktop"/></node>`,
	"/org/freedesktop": `<node><node name="ScreenSaver"/></node>`,
}

type inhibitor struct {
	App    string `json:"app"`
	Reason string `json:"reason"`
	owner  string
	cookie uint32
}

type helper struct {
	bus        *bus
	out        io.Writer
	inhibitors []inhibitor
	nextCookie uint32
	ownsName   bool
	shellGone  bool
}

func (h *helper) publish() {
	line, err := json.Marshal(map[string][]inhibitor{"inhibitors": h.inhibitors})
	if err == nil {
		_, err = h.out.Write(append(line, '\n'))
	}
	h.shellGone = err != nil
}

// newCookie is never 0, which xdg-desktop-portal-gtk skips on UnInhibit.
func (h *helper) newCookie() uint32 {
	for {
		cookie := h.nextCookie
		h.nextCookie++
		if cookie != 0 && !slices.ContainsFunc(h.inhibitors, func(i inhibitor) bool { return i.cookie == cookie }) {
			return cookie
		}
	}
}

func (h *helper) release(gone func(inhibitor) bool) {
	before := len(h.inhibitors)
	h.inhibitors = slices.DeleteFunc(h.inhibitors, gone)
	if len(h.inhibitors) != before {
		h.publish()
	}
}

func shorten(text string) string {
	count := 0
	for at := range text {
		if count++; count > maxText {
			// A copy, so that the rest of a long text does not stay in memory.
			return strings.Clone(text[:at])
		}
	}
	return text
}

func (h *helper) inhibit(m message, app, reason string) error {
	if len(h.inhibitors) >= maxInhibitors {
		return h.bus.replyError(m, "org.freedesktop.DBus.Error.LimitsExceeded", "too many outstanding inhibits")
	}
	cookie := h.newCookie()
	h.inhibitors = append(h.inhibitors, inhibitor{shorten(app), shorten(reason), m.texts[fieldSender], cookie})
	h.publish()
	if h.shellGone {
		return h.bus.replyError(m, "org.freedesktop.DBus.Error.Failed", "idle service disconnected")
	}
	return h.bus.reply(m, cookie)
}

func (h *helper) answer(m message) error {
	iface, member, sender := m.texts[fieldInterface], m.texts[fieldMember], m.texts[fieldSender]
	if iface == "org.freedesktop.DBus.Peer" && member == "Ping" {
		return h.bus.reply(m)
	}

	// Chromium, Chrome, Electron, Steam, and xdg-desktop-portal-gtk call the
	// standard path; Firefox, Zen, and VLC call the legacy KDE path.
	if path := m.texts[fieldPath]; path == "/org/freedesktop/ScreenSaver" || path == "/ScreenSaver" {
		switch {
		case iface == "org.freedesktop.DBus.Introspectable" && member == "Introspect":
			return h.bus.reply(m, introspection)
		case iface == "org.freedesktop.DBus.Properties" && member == "GetAll":
			return h.bus.reply(m, noProperties{})
		case iface != name && iface != "":
		case member == "Inhibit":
			if m.texts[fieldSignature] == "ss" && len(m.body) == 2 {
				return h.inhibit(m, m.body[0].(string), m.body[1].(string))
			}
			return h.bus.replyError(m, "org.freedesktop.DBus.Error.InvalidArgs", "Inhibit takes two strings")
		case member == "UnInhibit":
			if m.texts[fieldSignature] == "u" && len(m.body) == 1 {
				err := h.bus.reply(m)
				// Only the caller that took an inhibit can release it.
				h.release(func(i inhibitor) bool { return i.cookie == m.body[0].(uint32) && i.owner == sender })
				return err
			}
			return h.bus.replyError(m, "org.freedesktop.DBus.Error.InvalidArgs", "UnInhibit takes a cookie")
		}
	} else if children := parents[path]; children != "" && member == "Introspect" {
		return h.bus.reply(m, children)
	}
	return h.bus.replyError(m, "org.freedesktop.DBus.Error.UnknownMethod", "no such method")
}

func (h *helper) notice(m message) {
	if m.texts[fieldSender] != busName || len(m.body) == 0 {
		return
	}
	switch m.texts[fieldMember] {
	case "NameOwnerChanged":
		// A caller that leaves the bus without UnInhibit, by crashing or quitting
		// mid-video, releases everything it held. Only the unique name vanishing
		// means it disconnected; dropping a well-known name (like an MPRIS name)
		// leaves it connected and inhibiting, and holds nothing here.
		if len(m.body) == 3 && m.body[2] == "" {
			h.release(func(i inhibitor) bool { return i.owner == m.body[0] })
		}
	case "NameAcquired":
		h.ownsName = h.ownsName || m.body[0] == name
	case "NameLost":
		if m.body[0] == name && h.ownsName {
			h.ownsName = false
			h.release(func(inhibitor) bool { return true })
		}
	}
}

func (h *helper) serve() error {
	h.bus.call("Hello")
	h.bus.call("AddMatch", leavers)
	// 0 waits in line: a replacement shell can start before the old helper has seen
	// its pipe close.
	if err := h.bus.call("RequestName", name, uint32(0)); err != nil {
		return err
	}
	h.publish()
	for !h.shellGone {
		m, err := h.bus.receive()
		if err != nil {
			return err
		}
		switch {
		case m.kind == typeCall && m.texts[fieldSender] != "":
			err = h.answer(m)
		case m.kind == typeSignal:
			h.notice(m)
		case m.kind == typeError && m.texts[fieldSender] == busName && len(m.body) > 0:
			// One of the three calls above, without which nothing works. A reply to
			// a caller that has left meanwhile fails too, and matters to nobody.
			if m.replySerial <= 3 {
				os.Stderr.WriteString("omarchy-idle: " + m.texts[fieldErrorName] + "\n")
				return errMalformed
			}
		}
		if err != nil {
			return err
		}
	}
	return nil
}

func main() {
	// A closed stdout is an answer to the caller, not the end of the helper.
	signal.Ignore(syscall.SIGPIPE)
	conn, err := connectSession()
	if err != nil {
		os.Exit(exitNoSessionBus)
	}

	// The shell holds this pipe open for as long as it runs, so its closing means
	// the shell is gone, however it went.
	go func() {
		io.Copy(io.Discard, os.Stdin)
		os.Exit(0)
	}()

	// A random start keeps a stale cookie from before a restart from matching one
	// handed out since.
	h := helper{bus: conn, out: os.Stdout, inhibitors: []inhibitor{}, nextCookie: 1 + rand.Uint32N(1<<31-1)}
	if h.serve() != nil {
		os.Exit(1)
	}
}
