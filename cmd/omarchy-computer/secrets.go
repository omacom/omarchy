package main

import (
	"cmp"
	"errors"
	"os"
	"strings"
	"sync"
	"time"

	"omarchy-computer/dbus"
)

const secrets = "org.freedesktop.secrets"

// relaySecrets has the person's keyring answer the desktop's apps, which would otherwise wait for one that never comes: the
// desktop's bus starts a keyring of its own, which finds the person's running and leaves it at that. A second one would not
// do either, as each writes the file whole and so loses what the other saved. The apps run as the person and could ask the
// person's bus themselves, so this gives them nothing new. When the keyring is locked, its prompt opens on the person's
// screen, out of the agent's reach.
//
// Each app has a connection of its own there, as the keyring keeps sessions and prompts by connection, and ends them with it.
func relaySecrets() {
	address := os.Getenv("OMARCHY_AGENT_HOST_BUS")
	if address == "" {
		return
	}
	reach, err := dbus.Dial(address)
	if err != nil {
		return
	}
	reach.Close()
	// Not the connection that serves notifications, whose calls would arrive among these.
	bus, err := dbus.Dial("")
	if err != nil {
		return
	}
	const daemon = "org.freedesktop.DBus"
	if _, err := bus.Listen(daemon, daemon); err != nil {
		bus.Close()
		return
	}
	calls, err := bus.Serve(secrets)
	if err != nil {
		bus.Close()
		return
	}
	owner := func(on *dbus.Conn, name string) string {
		m, err := on.Call(daemon, "/org/freedesktop/DBus", daemon, "GetNameOwner", new(dbus.Body).String(name))
		if err != nil {
			return ""
		}
		return m.Body.String()
	}
	var lock sync.Mutex
	apps := map[string]*dbus.Conn{}
	leave := func(app string, conn *dbus.Conn) { // whichever it has, without one
		lock.Lock()
		defer lock.Unlock()
		if has := apps[app]; has != nil && (conn == nil || has == conn) {
			has.Close()
			delete(apps, app)
		}
	}
	connect := func(app string) (*dbus.Conn, error) {
		lock.Lock()
		host := apps[app]
		lock.Unlock()
		if host != nil {
			return host, nil
		}
		host, err := dbus.Dial(address)
		if err != nil {
			return nil, err
		}
		if _, err := host.Call(daemon, "/org/freedesktop/DBus", daemon, "AddMatch", new(dbus.Body).String("type='signal',sender='"+secrets+"'")); err != nil {
			host.Close()
			return nil, err
		}
		lock.Lock()
		apps[app] = host
		lock.Unlock()
		go func() {
			for m := range host.Got() {
				if (strings.HasPrefix(m.Face, "org.freedesktop.Secret.") || m.Face == daemon+".Properties") && m.Sender == owner(host, secrets) {
					bus.Tell(app, m.Path, m.Face, m.Member, m.Whole())
				}
			}
			leave(app, host)
		}()
		if owner(bus, app) == "" { // it left before there was a connection to end
			leave(app, host)
			return nil, errors.New("the app is gone")
		}
		return host, nil
	}
	go func() {
		for m := range bus.Got() {
			if m.Member == "NameOwnerChanged" {
				if name, _, now := m.Body.String(), m.Body.String(), m.Body.String(); now == "" {
					leave(name, nil)
				}
			}
		}
	}()
	go func() {
		refuse := func(m *dbus.Message, err error) {
			name, refused := "Failed", (*dbus.Refused)(nil)
			switch {
			case errors.As(err, &refused):
				bus.Refuse(m, cmp.Or(refused.Name, daemon+".Error.Failed"), refused.Reason)
				return
			case errors.Is(err, dbus.ErrLate):
				name = "NoReply"
			}
			bus.Refuse(m, daemon+".Error."+name, err.Error())
		}
		for m := range calls {
			host, err := connect(m.Sender)
			if err != nil {
				refuse(m, err)
				continue
			}
			asked := host.Send(secrets, m.Path, m.Face, m.Member, m.Whole())
			go func() {
				said, err := asked.Wait(25 * time.Second) // as long as apps wait themselves
				if err != nil {
					refuse(m, err)
					return
				}
				bus.Reply(m, said.Whole())
			}()
		}
		lock.Lock()
		defer lock.Unlock()
		for _, host := range apps {
			host.Close()
		}
	}()
}
