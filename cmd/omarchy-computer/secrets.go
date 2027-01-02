package main

import (
	"errors"
	"os"
	"time"

	"omarchy-computer/dbus"
)

const secrets = "org.freedesktop.secrets"

// relaySecrets has the person's keyring answer the desktop's apps, which would otherwise be signed out of everything. When
// it is locked, its prompt opens on the person's screen, out of the agent's reach.
func relaySecrets() {
	const daemon, at = "org.freedesktop.DBus", "/org/freedesktop/DBus"
	address := os.Getenv("OMARCHY_AGENT_HOST_BUS")
	if address == "" {
		return
	}
	host, err := dbus.Dial(address)
	if err != nil {
		return
	}
	// Not the connection that serves notifications, whose calls would arrive among these.
	bus, err := dbus.Dial("")
	if err != nil {
		host.Close()
		return
	}
	host.Call(daemon, at, daemon, "AddMatch", new(dbus.Body).String("type='signal',sender='"+secrets+"'"))
	host.Call(daemon, at, daemon, "AddMatch", new(dbus.Body).String("type='signal',sender='"+daemon+"',arg0='"+secrets+"'"))
	owner := "" // whose signals are the keyring's: anyone may send one here
	if m, err := host.Call(daemon, at, daemon, "GetNameOwner", new(dbus.Body).String(secrets)); err == nil {
		owner = m.Body.String()
	}
	calls, err := bus.Serve(secrets)
	if err != nil {
		host.Close()
		bus.Close()
		return
	}
	go func() {
		for m := range host.Got() {
			if m.Sender == owner {
				bus.Tell(m.Path, m.Face, m.Member, m.Whole())
			} else if m.Sender == daemon && m.Member == "NameOwnerChanged" {
				_, before, now := m.Body.String(), m.Body.String(), m.Body.String()
				if owner = now; before != "" { // apps start over when its name goes away
					bus.Call(daemon, at, daemon, "ReleaseName", new(dbus.Body).String(secrets))
					bus.Serve(secrets)
				}
			}
		}
	}()
	go func() {
		defer host.Close()
		for m := range calls {
			asked := host.Send(secrets, m.Path, m.Face, m.Member, m.Whole())
			go func() {
				said, err := asked.Wait(25 * time.Second) // as long as apps wait themselves
				if refused := (*dbus.Refused)(nil); errors.As(err, &refused) {
					bus.Refuse(m, refused.Name, refused.Reason)
				} else if err != nil {
					bus.Refuse(m, daemon+".Error.Failed", err.Error())
				} else {
					bus.Reply(m, said.Whole())
				}
			}()
		}
	}()
}
