package main

import (
	"errors"
	"testing"
	"time"

	"omarchy-computer/dbus"
)

// The desktop's apps reach the person's keyring as if it were on their own bus: what they ask and are told arrives whole, its
// signals reach the app they are for, and the connection an app has there, which its sessions hang on, ends with the app.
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
	const service, prompt, path = "org.freedesktop.Secret.Service", "org.freedesktop.Secret.Prompt", "/org/freedesktop/secrets/prompt/p1"
	keyring := dial(person)
	calls, err := keyring.Serve(secrets)
	if err != nil {
		t.Fatal(err)
	}
	from := make(chan string, 20)
	go func() {
		for m := range calls {
			from <- m.Sender
			switch m.Path + " " + m.Face + " " + m.Member {
			case "/org/freedesktop/secrets " + service + " Echo":
				keyring.Reply(m, m.Whole())
			case path + " " + prompt + " Prompt":
				keyring.Reply(m, nil)
				keyring.Tell(m.Sender, path, prompt, "Completed", new(dbus.Body).Variant(true))
			default:
				keyring.Refuse(m, "org.freedesktop.Secret.Error.IsLocked", "It is locked")
			}
		}
	}()
	t.Setenv("OMARCHY_AGENT_HOST_BUS", person)
	t.Setenv("DBUS_SESSION_BUS_ADDRESS", desktop)
	relaySecrets()

	one, two := dial(desktop), dial(desktop)
	said, err := one.Call(secrets, "/org/freedesktop/secrets", service, "Echo",
		new(dbus.Body).Strings("a", "b").Hints(dbus.Hint{Name: "Locked", Value: true}).Variant("plain").Int32(-7))
	if err != nil {
		t.Fatal(err)
	}
	if all := said.Body.Strings(); len(all) != 2 || all[1] != "b" {
		t.Error(all)
	}
	said.Body.Skip("a{sv}")
	if kind, value, number := said.Body.Variant(), said.Body.String(), said.Body.Int32(); kind != "s" || value != "plain" || number != -7 {
		t.Error(kind, value, number)
	}
	var refused *dbus.Refused
	if _, err := one.Call(secrets, "/other", "", "Unlock", nil); !errors.As(err, &refused) || *refused != (dbus.Refused{Name: "org.freedesktop.Secret.Error.IsLocked", Reason: "It is locked"}) {
		t.Error(err)
	}
	if _, err := two.Call(secrets, path, prompt, "Prompt", nil); err != nil {
		t.Fatal(err)
	}
	for late := time.After(5 * time.Second); ; {
		select {
		case m := <-two.Got():
			if m.Member != "Completed" {
				continue // the bus tells each program its name
			}
			if m.Path != path || m.Face != prompt || m.Body.Variant() != "b" || !m.Body.Bool() {
				t.Error("the signal arrived as", m.Path, m.Face)
			}
		case <-late:
			t.Fatal("the app was not told that its prompt was answered")
		}
		break
	}
	first, again, other := <-from, <-from, <-from
	if first != again || first == other {
		t.Error("the apps' connections there are", first, again, other)
	}
	one.Close()
	there := func(name string) bool {
		_, err := keyring.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "GetNameOwner", new(dbus.Body).String(name))
		return err == nil
	}
	for late := time.Now().Add(5 * time.Second); there(first); time.Sleep(10 * time.Millisecond) {
		if time.Now().After(late) {
			t.Fatal("the app's connection outlived it")
		}
	}
	if !there(other) {
		t.Error("another app's connection ended with it")
	}
}
