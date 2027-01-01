package main

import (
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"time"

	"omarchy-computer/atspi"
	"omarchy-computer/dbus"
)

// The agent's own desktop is a Hyprland of its own, drawn in a window on the agent's workspace. Its apps get a pointer,
// keyboard focus and clipboard that are not the person's, so every app takes clicks and keys while the person works on, and
// the person sees it all with Super + U and can work in it too.
//
// It runs on a D-Bus session of its own, so its dialogs open in it and not on the person's screen. It keeps the agent's
// input apart from the person's, not its programs: they run as the person, as before. Where it cannot start, such as a
// machine without GPU buffers to share, the agent works on the hidden workspace itself.

// desktopEnv is what tells a program which desktop it is in.
type desktopEnv struct {
	Instance string `json:"HYPRLAND_INSTANCE_SIGNATURE"`
	Display  string `json:"WAYLAND_DISPLAY"`
	Bus      string `json:"DBUS_SESSION_BUS_ADDRESS"`
}

func currentDesktop() desktopEnv {
	return desktopEnv{os.Getenv("HYPRLAND_INSTANCE_SIGNATURE"), os.Getenv("WAYLAND_DISPLAY"), os.Getenv("DBUS_SESSION_BUS_ADDRESS")}
}

// entered is whether this process has moved to the agent's desktop, nil before it tried.
var entered *bool

// enterDesktop readies this process for a verb: from then on it works in the agent's own desktop, which is started if needed,
// or on the person's screen where the verb was given --foreground, or where neither, on the agent's hidden workspace.
func enterDesktop(name string, onScreen bool) error {
	takesScreen := slices.ContainsFunc(desktopVerbs[name].flags, func(f flag) bool { return f.name == "foreground" })
	inside := false
	if !onScreen && takesScreen && os.Getenv("OMARCHY_AGENT_DESKTOP") != "0" {
		if err := moveIn(); err != nil {
			return err
		}
		inside = *entered
	}
	foreground, ownDesktop = onScreen || inside, inside
	showActions = onScreen || !inside && slices.Contains([]string{"press", "click", "click-at", "scroll", "drag", "move"}, name)
	return nil
}

// moveIn is done once: a process stays in the desktop it entered first.
func moveIn() error {
	if entered != nil {
		if _, err := monitors(); err != nil && *entered {
			// The accessibility connection was to that desktop's bus, so this process cannot follow to a new one.
			return fail("The agent's desktop was closed: start serve again for a fresh one")
		}
		return nil
	}
	env, err := runningDesktop(), error(nil)
	if env == nil {
		if env, err = startDesktop(10 * time.Second); err != nil {
			return err
		}
	}
	in := env != nil
	if in {
		os.Setenv("OMARCHY_AGENT_HOST_BUS", dbus.Session()) // where approvals are asked
		os.Setenv("HYPRLAND_INSTANCE_SIGNATURE", env.Instance)
		os.Setenv("WAYLAND_DISPLAY", env.Display)
		os.Setenv("DBUS_SESSION_BUS_ADDRESS", env.Bus)
	}
	entered = &in
	return nil
}

func desktopDir() (string, error) {
	dir, err := runtimeDir()
	if err != nil {
		return "", err
	}
	dir = filepath.Join(dir, "desktop")
	return dir, os.MkdirAll(dir, 0o700)
}

func desktopConfig() string {
	return filepath.Join(os.Getenv("OMARCHY_PATH"), "default/computer/desktop.lua")
}

var hyprctl = func(instance string, args ...string) (string, error) {
	return output(5*time.Second, "", append([]string{"hyprctl", "-i", instance}, args...)...)
}

// draws is whether a Hyprland has an output to draw on.
func draws(instance string) bool {
	var all []*monitor
	said, _ := hyprctl(instance, "-j", "monitors")
	json.Unmarshal([]byte(said), &all)
	return slices.ContainsFunc(all, func(m *monitor) bool { return m.Width > 0 })
}

type instance struct {
	Instance string
	Pid      int
	Socket   string `json:"wl_socket"`
}

// ownInstances is the Hyprlands that are this login's agent desktop: started with desktop.lua by this person's Hyprland.
// Never the person's own, which these verbs would otherwise drive without --foreground. It goes by the command line that
// desktopCommand builds: the two change together.
var ownInstances = func() (ours []instance) {
	var all []instance
	said, _ := output(5*time.Second, "", "hyprctl", "-j", "instances")
	json.Unmarshal([]byte(said), &all)
	host := os.Getenv("HYPRLAND_INSTANCE_SIGNATURE")
	for _, i := range all {
		has := func(file, what string) bool {
			said, _ := os.ReadFile("/proc/" + strconv.Itoa(i.Pid) + "/" + file)
			return slices.Contains(strings.Split(string(said), "\x00"), what)
		}
		// Before it moved to Go, the desktop was started with a file one folder further in, and may still be up after an update.
		before := filepath.Join(filepath.Dir(desktopConfig()), "omarchy_computer/desktop.lua")
		if i.Instance != host && (has("cmdline", desktopConfig()) || has("cmdline", before)) && has("environ", "OMARCHY_AGENT_HOST="+host) {
			ours = append(ours, i)
		}
	}
	return ours
}

// runningDesktop is the desktop if it is up for this login: an instance of ours, at the socket it serves, with an output to
// draw on.
func runningDesktop() *desktopEnv {
	dir, err := desktopDir()
	if err != nil {
		return nil
	}
	var env desktopEnv
	said, _ := os.ReadFile(filepath.Join(dir, "env.json"))
	if json.Unmarshal(said, &env) != nil || env.Instance == "" || env.Display == "" || env.Bus == "" {
		return nil
	}
	if env.Bus == os.Getenv("DBUS_SESSION_BUS_ADDRESS") {
		return nil // the person's bus: their apps' controls, under the desktop's windows
	}
	is := func(i instance) bool { return i.Instance == env.Instance && i.Socket == env.Display }
	if !slices.ContainsFunc(ownInstances(), is) || !draws(env.Instance) {
		return nil
	}
	return &env
}

// startDesktop is nil where the desktop does not come up.
func startDesktop(wait time.Duration) (env *desktopEnv, err error) {
	dir, err := desktopDir()
	if err != nil {
		return nil, err
	}
	err = locked(filepath.Join(dir, "lock"), func() error {
		if env = runningDesktop(); env != nil {
			return nil
		}
		host, unavailable := os.Getenv("HYPRLAND_INSTANCE_SIGNATURE"), filepath.Join(dir, "unavailable")
		if said, err := os.ReadFile(unavailable); err == nil && strings.HasPrefix(string(said), host+"\n") {
			return nil // tried this session already: each try costs seconds
		}
		os.Remove(filepath.Join(dir, "env.json"))
		if _, err := sessionBusConfig(dir); err != nil {
			return err
		}
		before := ownInstances()
		command, err := desktopCommand(dir)
		if err != nil {
			return err
		}
		if err := execute(command, true); err != nil {
			return err
		}
		for late := time.Now().Add(wait); time.Now().Before(late); time.Sleep(250 * time.Millisecond) {
			if env = runningDesktop(); env != nil {
				return nil
			}
		}
		drew := false
		for _, i := range ownInstances() {
			if !slices.ContainsFunc(before, func(b instance) bool { return b.Instance == i.Instance }) {
				drew = drew || draws(i.Instance)
				hyprctl(i.Instance, "dispatch", "hl.dsp.exit()")
			}
		}
		if drew {
			return nil
		}
		// Only a desktop with no output to draw on, as in a VM without GPU buffers to share, is not tried again.
		return os.WriteFile(unavailable, fmt.Appendf(nil, "%s\nThe agent's desktop did not start within %gs: see %s\n", host, wait.Seconds(),
			filepath.Join(dir, "log")), 0o600)
	})
	return env, err
}

func a11yRuntimeDir(dir string) (string, error) {
	rt := filepath.Join(dir, "a11y-runtime")
	return rt, os.MkdirAll(rt, 0o700)
}

func sessionBusConfig(dir string) (string, error) {
	rt, err := a11yRuntimeDir(dir)
	if err != nil {
		return "", err
	}
	services := filepath.Join(dir, "dbus-services")
	if err := os.MkdirAll(services, 0o700); err != nil {
		return "", err
	}
	service := fmt.Sprintf("[D-BUS Service]\nName=org.a11y.Bus\nExec=/usr/bin/env XDG_RUNTIME_DIR=%s /usr/lib/at-spi-bus-launcher\n", rt)
	if err := os.WriteFile(filepath.Join(services, "org.a11y.Bus.service"), []byte(service), 0o600); err != nil {
		return "", err
	}
	conf := filepath.Join(dir, "session.conf")
	body := fmt.Sprintf("<!DOCTYPE busconfig PUBLIC \"-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN\"\n \"http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd\">\n<busconfig>\n  <servicedir>%s</servicedir>\n  <include>/usr/share/dbus-1/session.conf</include>\n</busconfig>\n", services)
	return conf, os.WriteFile(conf, []byte(body), 0o600)
}

// desktopCommand starts the desktop with the person's keyboard layout, and tells it where to find this program and the
// person's session bus.
func desktopCommand(dir string) ([]string, error) {
	program, err := os.Executable()
	if err != nil {
		return nil, err
	}
	// It runs in the person's compositor unit, which takes notifications from any process in it until it has started, and
	// throughout if it could not narrow that: the STOPPING=1 Hyprland sends on exit would stop the person's session.
	command := []string{"env", "-u", "NOTIFY_SOCKET", "OMARCHY_AGENT_HOST=" + os.Getenv("HYPRLAND_INSTANCE_SIGNATURE"),
		"OMARCHY_AGENT_HOST_BUS=" + dbus.Session(), "OMARCHY_AGENT_COMPUTER=" + program}
	for _, name := range []string{"kb_layout", "kb_variant", "kb_model", "kb_options"} {
		var option struct{ Str string }
		hyprland("getoption input:"+name, &option) // without one it has the usual layout
		command = append(command, "OMARCHY_AGENT_"+strings.ToUpper(name)+"="+strings.TrimSpace(option.Str))
	}
	return append(command, "dbus-run-session", "--config-file="+filepath.Join(dir, "session.conf"), "--", "sh", "-c", `exec Hyprland -c "$0" >"$1" 2>&1`, desktopConfig(), filepath.Join(dir, "log")), nil
}

// runDesktop is started by desktop.lua inside the desktop once it is up. It hands the desktop's environment to its own bus,
// brings accessibility up there before any app starts, relays notifications to the person, and says the desktop is ready.
func runDesktop() error {
	dir, err := desktopDir()
	if err != nil {
		return err
	}
	a11yRuntime, err := a11yRuntimeDir(dir)
	if err != nil {
		return err
	}
	output(10*time.Second, "", "dbus-update-activation-environment", "WAYLAND_DISPLAY", "DISPLAY", "HYPRLAND_INSTANCE_SIGNATURE", "XDG_CURRENT_DESKTOP")
	// The session's accessibility bus and registry start through systemd when an app asks for them, and this bus has none:
	// start them here.
	begin := func(env []string, command ...string) *os.Process {
		service := exec.Command(command[0], command[1:]...)
		if len(env) > 0 {
			service.Env = append(os.Environ(), env...)
		}
		service.SysProcAttr = &syscall.SysProcAttr{Setsid: true}
		if service.Start() != nil {
			return nil
		}
		go service.Wait()
		return service.Process
	}
	bus, err := dbus.Dial("")
	if err != nil {
		return err
	}
	defer bus.Close()
	begin([]string{"XDG_RUNTIME_DIR=" + a11yRuntime}, "/usr/lib/at-spi-bus-launcher", "--launch-immediately")
	for late := time.Now().Add(5 * time.Second); time.Now().Before(late); time.Sleep(100 * time.Millisecond) {
		m, err := bus.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner", new(dbus.Body).String("org.a11y.Bus"))
		if err == nil && m.Body.Bool() {
			break
		}
	}
	registry := begin(nil, "/usr/lib/at-spi2-registryd")
	// Chromium and Qt publish their controls only if this is on when they start, as dialling turns it.
	if tree, _, err := atspi.Dial(); err == nil {
		tree.Close()
	}
	if registry != nil {
		defer registry.Kill() // which would outlive the desktop's bus
	}
	relayNotifications(bus)
	if err := replaceFile(filepath.Join(dir, "env.json"), plain(currentDesktop())); err != nil {
		return err
	}
	os.Remove(filepath.Join(dir, "unavailable"))
	for range bus.Got() { // until the desktop's bus is gone
	}
	return nil
}

// relayNotifications shows the desktop's notifications on the person's screen, marked as the agent's, without their
// buttons: pressed there, they would act on the person's session. Where the person's bus is out of reach there is none.
func relayNotifications(bus *dbus.Conn) {
	address := os.Getenv("OMARCHY_AGENT_HOST_BUS")
	if address == "" {
		return
	}
	host, err := dbus.Dial(address)
	if err != nil {
		return
	}
	calls, err := bus.Serve(notifications)
	if err != nil {
		host.Close()
		return
	}
	const path = "/org/freedesktop/Notifications"
	var lock sync.Mutex
	sent := map[uint32]string{} // by which server: only these may be replaced or closed, as the person's own are not the agent's to touch
	ours := func(id uint32, over bool) bool {
		lock.Lock()
		by, is := sent[id]
		if over {
			delete(sent, id)
		}
		lock.Unlock()
		if !is {
			return false
		}
		// A server that was started again gives the same numbers out anew.
		now, err := host.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "GetNameOwner", new(dbus.Body).String(notifications))
		return err == nil && now.Body.String() == by
	}
	// pass has the person's server do it, and tells the app what that said, while the next call is taken up.
	pass := func(m *dbus.Message, member string, body *dbus.Body) {
		asked := host.Send(notifications, path, notifications, member, body)
		go func() {
			said, err := asked.Wait(5 * time.Second)
			switch {
			case err != nil:
				bus.Refuse(m, "org.freedesktop.DBus.Error.Failed", err.Error())
			case member == "Notify":
				id := said.Body.Uint32()
				lock.Lock()
				sent[id] = said.Sender
				lock.Unlock()
				bus.Reply(m, new(dbus.Body).Uint32(id))
			default:
				bus.Reply(m, nil)
			}
		}()
	}
	go func() {
		defer host.Close()
		for m := range calls {
			switch m.Member {
			case "Notify":
				app, replaces, icon, title, text := m.Body.String(), m.Body.Uint32(), m.Body.String(), m.Body.String(), m.Body.String()
				m.Body.Strings() // the buttons
				if app == "" {
					app = "App"
				}
				if !ours(replaces, false) {
					replaces = 0
				}
				kept := keptHints(&m.Body)
				pass(m, "Notify", new(dbus.Body).String(app+" (agent)").Uint32(replaces).String(icon).String(title+" (agent)").String(text).Strings().
					Hints(kept...).Int32(m.Body.Int32()))
			case "CloseNotification":
				if id := m.Body.Uint32(); ours(id, true) {
					pass(m, "CloseNotification", new(dbus.Body).Uint32(id))
				} else {
					bus.Reply(m, nil)
				}
			case "GetCapabilities":
				bus.Reply(m, new(dbus.Body).Strings("body"))
			case "GetServerInformation":
				bus.Reply(m, new(dbus.Body).String("omarchy agent desktop").String("Omarchy").String("1").String("1.2"))
			default:
				bus.Refuse(m, "org.freedesktop.DBus.Error.UnknownMethod", "No such method")
			}
		}
	}()
}

// keptHints is how urgent a notification is, and whether it stays out of the person's history: nothing else is passed on.
func keptHints(from *dbus.Reader) (kept []dbus.Hint) {
	from.Each(8, func() {
		name, kind, value := from.String(), from.Variant(), uint32(0)
		switch kind {
		case "y":
			value = uint32(from.Byte())
		case "b", "u", "i":
			value = from.Uint32()
		default:
			from.Skip(kind)
			return
		}
		switch name {
		case "urgency":
			kept = append(kept, dbus.Hint{Name: name, Value: byte(value)})
		case "transient":
			kept = append(kept, dbus.Hint{Name: name, Value: value != 0})
		}
	})
	return kept
}
