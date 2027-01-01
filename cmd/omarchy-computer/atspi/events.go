package atspi

import (
	"strings"

	"omarchy-computer/dbus"
)

// Event is something an app says has changed, such as object:state-changed:focused.
type Event struct {
	Source Ref
	Name   string
	On     int32 // whether what changed is now so
}

// Member is the second word of an event's name, such as state-changed.
func (e Event) Member() string {
	_, rest, _ := strings.Cut(e.Name, ":")
	member, _, _ := strings.Cut(rest, ":")
	return member
}

// Listen has apps tell of these, by the names AT-SPI has for them. They arrive on Got.
func (b *Bus) Listen(events ...string) error {
	for _, event := range events {
		class, rest, _ := strings.Cut(event, ":")
		member, detail, _ := strings.Cut(rest, ":")
		rule := "type='signal',interface='" + face + "Event." + camel(class) + "',member='" + camel(member) + "'"
		if detail != "" {
			rule += ",arg0='" + detail + "'"
		}
		if _, err := b.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "AddMatch", new(dbus.Body).String(rule)); err != nil {
			return err
		}
		if _, err := b.Call(registry, "/org/a11y/atspi/registry", registry, "RegisterEvent", new(dbus.Body).String(event).Strings().String("")); err != nil {
			return err
		}
	}
	return nil
}

// ParseEvent is what a signal on this bus tells, if it is one of these.
func ParseEvent(m *dbus.Message) (Event, bool) {
	class, is := strings.CutPrefix(m.Face, face+"Event.")
	if !is {
		return Event{}, false
	}
	name := dashed(class) + ":" + dashed(m.Member)
	if detail := m.Body.String(); detail != "" {
		name += ":" + detail
	}
	return Event{Source: Ref{m.Sender, m.Path}, Name: name, On: m.Body.Int32()}, true
}

func camel(name string) (made string) {
	for part := range strings.SplitSeq(name, "-") {
		made += strings.ToUpper(part[:1]) + part[1:]
	}
	return made
}

func dashed(name string) (made string) {
	for i, letter := range name {
		if i > 0 && letter >= 'A' && letter <= 'Z' {
			made += "-"
		}
		made += strings.ToLower(string(letter))
	}
	return made
}

// NewWindow is whether an app says that it has one more window.
func (e *Event) NewWindow() bool {
	return e.Source.Path == root && strings.HasPrefix(e.Name, "object:children-changed:add")
}
