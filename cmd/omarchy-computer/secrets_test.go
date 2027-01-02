package main

import (
	"errors"
	"testing"
	"time"

	"omarchy-computer/dbus"
)

// The desktop's apps reach the person's keyring as if it were on their own bus: what they ask, are told and are refused
// arrives whole, and so do its signals. One that is started again goes away for them too, as it knows none of their sessions.
func TestRelayedSecrets(t *testing.T) {
	person, desktop := privateBus(t), privateBus(t)
	dial := func(address string) *dbus.Conn {
		c, err := dbus.Dial(address)
		if err != nil {
			t.Fatal(err)
		}
		t.Cleanup(c.Close)
		return c
	}
	const daemon, face, path = "org.freedesktop.DBus", "org.freedesktop.Secret.Prompt", "/org/freedesktop/secrets/prompt/p1"
	keyring := dial(person)
	calls, err := keyring.Serve(secrets)
	if err != nil {
		t.Fatal(err)
	}
	go func() {
		for m := range calls {
			if m.Member == "Prompt" {
				keyring.Tell(m.Path, m.Face, "Completed", m.Whole())
				keyring.Reply(m, m.Whole())
			} else {
				keyring.Refuse(m, "org.freedesktop.Secret.Error.IsLocked", "It is locked")
			}
		}
	}()
	t.Setenv("OMARCHY_AGENT_HOST_BUS", person)
	t.Setenv("DBUS_SESSION_BUS_ADDRESS", desktop)
	relaySecrets()

	app := dial(desktop)
	for _, of := range []string{secrets, daemon} {
		if _, err := app.Listen(of, map[string]string{secrets: face, daemon: daemon}[of]); err != nil {
			t.Fatal(err)
		}
	}
	next := func(member string) *dbus.Message {
		for late := time.After(5 * time.Second); ; {
			select {
			case m := <-app.Got():
				if m.Member == member {
					return m
				}
			case <-late:
				t.Fatal("the app was not told of", member)
			}
		}
	}
	whole := func(m *dbus.Message) {
		t.Helper()
		if all := m.Body.Strings(); len(all) != 2 || all[1] != "b" {
			t.Error(all)
		}
		if kind, value, number := m.Body.Variant(), m.Body.String(), m.Body.Int32(); kind != "s" || value != "plain" || number != -7 {
			t.Error(kind, value, number)
		}
	}
	said, err := app.Call(secrets, path, face, "Prompt", new(dbus.Body).Strings("a", "b").Variant("plain").Int32(-7))
	if err != nil {
		t.Fatal(err)
	}
	whole(said)
	whole(next("Completed"))
	var refused *dbus.Refused
	if _, err := app.Call(secrets, path, "", "Unlock", nil); !errors.As(err, &refused) || *refused != (dbus.Refused{Name: "org.freedesktop.Secret.Error.IsLocked", Reason: "It is locked"}) {
		t.Error(err)
	}

	keyring.Call(daemon, "/org/freedesktop/DBus", daemon, "ReleaseName", new(dbus.Body).String(secrets))
	keyring.Serve(secrets)
	for _, gone := range []bool{true, false} {
		m := next("NameOwnerChanged")
		if name, _, now := m.Body.String(), m.Body.String(), m.Body.String(); name != secrets || (now == "") != gone {
			t.Error(name, now)
		}
	}
	if _, err := app.Call(secrets, path, face, "Prompt", nil); err != nil {
		t.Error(err)
	}
}
