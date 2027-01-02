package main

import (
	"encoding/json"
	"fmt"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"slices"
	"strings"
	"testing"
	"time"

	"omarchy-computer/dbus"
)

// staged stands in for Hyprland, with these windows on it, and returns what it was told to do since.
func staged(t *testing.T, all func() []object) (told func() string) {
	log := filepath.Join(t.TempDir(), "log")
	programs(t, map[string]string{"hyprctl": `printf '%s\n' "$*" >>` + log + "; echo ok", "app": "", "chromium": "",
		"grim": `for out; do :; done; [[ $* == *" -T "* ]] && echo "$*" >>` + log + "; printf '\\x89PNG\\r\\n\\x1a\\n\\0\\0\\0\\rIHDR\\0\\0\\0\\x64\\0\\0\\0\\x64' >$out"})
	hyprlandSays(t, func(what string) string {
		switch what {
		case "clients":
			return plain(all())
		case "activewindow":
			return "{}"
		case "monitors":
			return `[{"name":"one","width":1920,"height":1080,"scale":1,"focused":true,"activeWorkspace":{"id":1,"name":"1"}}]`
		}
		return "{}"
	})
	foreground, ownDesktop = false, false
	return func() string {
		said, _ := os.ReadFile(log)
		os.Remove(log)
		return string(said)
	}
}

func clientOf(address, workspace string, pid int) object {
	return object{"address": address, "class": "app", "title": "Notes", "pid": pid, "stableId": "s1", "at": []int{0, 0}, "size": []int{100, 100},
		"workspace": object{"name": workspace}}
}

func TestLaunchLines(t *testing.T) {
	hidden := `hl.dsp.exec_cmd([=[sh -c 'echo ]]']=], { workspace = "special:agent silent", focus_on_activate = false })`
	if got := execLua([]string{"sh", "-c", "echo ]]"}, true); got != hidden {
		t.Error(got)
	}
	if got := execLua([]string{"foot"}, false); got != "hl.dsp.exec_cmd([[foot]])" {
		t.Error(got)
	}
	t.Setenv("XDG_STATE_HOME", "/state")
	line := privately([]string{"chromium", "https://example.com"})
	if line[0] != "chromium" || !slices.Contains(line, "--disable-backgrounding-occluded-windows") ||
		!slices.Contains(line, "--user-data-dir=/state/omarchy/computer/chromium") || line[len(line)-1] != "https://example.com" {
		t.Error(line)
	}
}

func TestLaunchTakesOnlyTheAgentsWindow(t *testing.T) {
	var told func() string
	looks, opens := 0, []object{}
	told = staged(t, func() []object {
		if looks++; looks < 3 { // before the launch: for a running copy, and for what is there
			return nil
		}
		return opens
	})
	opens = []object{clientOf("0xperson", "1", 0), clientOf("0xagent", agentWorkspace, 0)}
	launched, err := launchApp([]string{"app", "--new"}, "")
	if err != nil || launched["window"].(*window).Address != "0xagent" {
		t.Fatal(launched, err)
	}
	if said := told(); !strings.Contains(said, "env OMARCHY_AGENT_LAUNCH=") || !strings.Contains(said, " app --new") {
		t.Error("not tagged for agent.lua:", said)
	}
	if lastListed() != "0xagent" {
		t.Error("a bare command does not mean the launched window")
	}
	looks, opens = 0, opens[:1]
	launched, err = launch([]string{"app"}, true, 50*time.Millisecond)
	if err != nil || launched["window"] != nil || !strings.Contains(launched["note"].(string), "was left there") {
		t.Error(launched, err)
	}
	_, err = launch([]string{"no-such-program"}, true, time.Millisecond)
	refused(t, err, 1, "command not found")
}

func TestLaunchOfARunningProgram(t *testing.T) {
	self, _ := os.Executable()
	on := []string{"1"}
	staged(t, func() (all []object) {
		for i, workspace := range on {
			all = append(all, clientOf(fmt.Sprintf("0x%d", i), workspace, os.Getpid()))
		}
		return all
	})
	_, err := launch([]string{self}, true, time.Millisecond)
	refused(t, err, 1, "person's screen")
	on = []string{"1", agentWorkspace}
	_, err = launch([]string{self}, true, time.Millisecond)
	refused(t, err, 1, "agent's workspace")
	on = nil // as an app in the tray
	if w, err := running(self, false); err != nil || w == nil || w.Title != "running without a window" {
		t.Error(w, err)
	}
	if w, _ := running(self, true); w != nil {
		t.Error("a Chromium of the person's is no reason to refuse the agent's own")
	}
}

func TestDesktopEntries(t *testing.T) {
	programs(t, map[string]string{"omarchy-cmd-default-browser": "echo firefox.desktop", "chromium": "", "nvim": "", "foot": "",
		"omarchy-launch-webapp": "", "omarchy-launch-browser": ""})
	data := t.TempDir()
	t.Setenv("XDG_DATA_HOME", data)
	t.Setenv("XDG_DATA_DIRS", data)
	for id, c := range map[string]struct{ entry, want string }{
		"Encoded.desktop":   {`Exec=omarchy-launch-webapp "https://example.com/s?q=a%%20b%%2520"`, "[chromium --app=https://example.com/s?q=a%20b%2520]"},
		"CustomWeb.desktop": {"Exec=omarchy-launch-webapp https://example.com --incognito", "Ask to use the person's screen"},
		"Editor.desktop":    {"Exec=nvim %F\nTerminal=true", "[omarchy-launch-tui --app-id=Editor nvim]"},
		"Quoted.desktop":    {`Exec=foot -e "a \\$b"  'c d'`, "[foot -e a $b c d]"},
		"Codes.desktop":     {"Exec=foot %i", "unsupported field codes"},
		"Browser.desktop":   {"Exec=foot\nCategories=Network;WebBrowser;", "cannot open in a separate agent profile"},
		"Default.desktop":   {"Exec=omarchy-launch-browser", "cannot open in a separate agent profile"},
		"Gone.desktop":      {"Exec=not-installed", "no executable desktop entry"},
		"in-folder.desktop": {"Exec=foot", "[foot]"},
	} {
		path := filepath.Join(data, "applications", strings.Replace(id, "-", "/", 1))
		os.MkdirAll(filepath.Dir(path), 0o700)
		os.WriteFile(path, []byte("[Desktop Entry]\nType=Application\n"+c.entry+"\n[Desktop Action new]\nExec=foot new\n"), 0o600)
		command, err := entryCommand(id, true)
		if got := fmt.Sprint(command, err); !strings.Contains(got, c.want) {
			t.Errorf("%s: %s", id, got)
		}
	}
	// One the person hides stays hidden, though the system has it too, and an ID is no path out of the folder of entries.
	own := t.TempDir()
	t.Setenv("XDG_DATA_HOME", own)
	os.Mkdir(filepath.Join(own, "applications"), 0o700)
	os.WriteFile(filepath.Join(own, "applications", "Quoted.desktop"), []byte("[Desktop Entry]\nHidden=true\n"), 0o600)
	os.WriteFile(filepath.Join(data, "Outside.desktop"), []byte("[Desktop Entry]\nType=Application\nExec=foot\n"), 0o600)
	for _, id := range []string{"Quoted.desktop", "../Outside.desktop"} {
		if found := readEntry(id); found != nil {
			t.Error(id, found)
		}
	}
}

// Hyprland gives a closed window's address to another, which is news again.
func TestOpenedAtAnOldAddress(t *testing.T) {
	var all []object
	staged(t, func() []object { return all })
	s, dialog := &requests{}, clientOf("0xd", "1", 1)
	for i, now := range [][]object{{}, {dialog}, {}, {dialog}} {
		if all = now; len(s.opened()) != i%2 {
			t.Error("at look", i)
		}
	}
}

// A dialog is followed though another app's window opens over it, or though it has a closed window's address.
func TestLedTo(t *testing.T) {
	app := &window{Address: "0xa", Pid: 1, Workspace: "1"}
	dialog := &window{Address: "0xd", Pid: 1, Workspace: "1", Floating: true}
	other := &window{Address: "0xe", Pid: 2, Workspace: "1", Focused: true}
	closed := &window{Address: "0xd", Pid: 2, Workspace: "1"}
	previous := &window{Address: "0xd", Pid: 1, Workspace: "1", StableID: "old"}
	replacement := &window{Address: "0xa", Pid: 1, Workspace: "1", StableID: "new"}
	sibling := &window{Address: "0xb", Pid: 1, Workspace: "1", Focused: true}
	own := &window{Address: "0xc", Pid: 1, Workspace: agentWorkspace}
	for _, c := range []struct {
		name        string
		on          *window
		before, all []*window
		want        *window
		moved       bool
	}{
		{"another app opened over it", app, []*window{app}, []*window{other, app, dialog}, dialog, true},
		{"it has a closed window's address", app, []*window{other, app, closed}, []*window{other, app, dialog}, dialog, true},
		{"same process reused an address", app, []*window{app, previous}, []*window{app, dialog}, dialog, true},
		{"it was there before", app, []*window{app, dialog}, []*window{other, app, dialog}, other, true},
		{"focus moved within the app", app, []*window{app, sibling}, []*window{sibling, app, dialog}, sibling, true},
		{"the acted-on window was replaced", app, []*window{other, app}, []*window{other, replacement}, nil, false},
		{"focus moved outside the agent workspace", own, []*window{own}, []*window{other, own}, own, false},
	} {
		if w, moved := ledTo(c.on, c.before[0], c.before, c.all); w != c.want || moved != c.moved {
			t.Errorf("%s: led to %v, moved %v", c.name, w, moved)
		}
	}
}

func TestAskWaitsForALookThatStartsAfterIt(t *testing.T) {
	var shown []bool // at each look, and then as at the last
	programs(t, map[string]string{})
	hyprlandSays(t, func(what string) string {
		on := shown[0]
		shown = shown[min(1, len(shown)-1):]
		return plain([]object{{"name": "one", "specialWorkspace": object{"name": map[bool]string{true: agentWorkspace}[on]}}})
	})
	before := requested
	defer func() { requested = before }()
	asked := ""
	requested = func(title, body, button string, meanwhile func() error) error {
		asked = button
		return meanwhile()
	}
	shown = []bool{true, false, true, false}
	if told, err := askPerson("Sign in", true, 9); err != nil || told["answered"] != true || asked != "Show" {
		t.Error(told, err)
	}
	shown = []bool{true, false} // up before the ask, and then only put away
	if told, err := askPerson("Sign in", true, 1); err != nil || told["answered"] != false || told["seen"] != false {
		t.Error(told, err)
	}
	shown = []bool{false, false, true}
	if told, err := borrow("draw", 9); err != nil || told["borrowed"] != true || asked != "Lend" {
		t.Error(told, err)
	}
	shown, asked = []bool{true}, ""
	if told, err := borrow("draw", 9); err != nil || told["borrowed"] != true || asked != "" {
		t.Error("asked for a screen that is lent already:", told, err)
	}
	shown = []bool{false}
	if told, err := borrow("draw", 1); err != nil || told["borrowed"] != false {
		t.Error(told, err)
	}
}

func TestRegionsAndImageSizes(t *testing.T) {
	if a, err := parseRegion("10,20,300x200"); err != nil || a != (area{10, 20, 300, 200}) {
		t.Error(a, err)
	}
	for _, bad := range []string{"nan,0,10,10", "0,0,inf,10", "0,0,0,10", "0,0,0.2,10", "1,2,3", "a"} {
		_, err := parseRegion(bad)
		refused(t, err, 2, "region")
	}
	path := filepath.Join(t.TempDir(), "image")
	for head, want := range map[string]size{
		"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x02\x80\x00\x00\x01\xe0":                         {640, 480},
		"\xff\xd8\xff\xe0\x00\x04ab\xff\xc0\x00\x11\x08\x01\x68\x03\x20" + strings.Repeat("\x00", 12): {800, 360},
	} {
		os.WriteFile(path, []byte(head), 0o600)
		if got, err := imageSize(path); got != want {
			t.Error(got, err)
		}
	}
}

func TestScreenshotPoints(t *testing.T) {
	w := clientOf("0xa", "1", 7)
	told := staged(t, func() []object { return []object{w} })
	foreground = true
	defer func() { foreground = false }()
	name := "app"
	shot, err := screenshot(shotOptions{window: &name, scale: 1})
	if err != nil || shot["click_at"] != true || !strings.Contains(told(), "-T s1") {
		t.Fatal(shot, err)
	}
	path := shot["path"].(string)
	x, y, of, err := imagePoint(path, 10, 20)
	if err != nil || x != 10.5 || y != 20.5 || guardImagePoint(of, x, y) != nil {
		t.Error(x, y, err)
	}
	_, _, _, err = imagePoint(path, 100, 0)
	refused(t, err, 2, "inside the screenshot")
	_, _, _, err = imagePoint("/etc/passwd", 0, 0)
	refused(t, err, 2, "recent window screenshot")
	w["at"] = []int{5, 0}
	refused(t, guardImagePoint(of, x, y), 1, "moved, closed, or changed size")
	t.Setenv("HYPRLAND_INSTANCE_SIGNATURE", "other")
	_, _, _, err = imagePoint(path, 0, 0)
	refused(t, err, 3, "another desktop")
}

// Without --foreground a bare screenshot is of the agent's window, and never of the person's monitor.
func TestBareScreenshot(t *testing.T) {
	staged(t, func() []object { return []object{clientOf("0xagent", agentWorkspace, 1), clientOf("0xperson", "1", 2)} })
	if shot, err := screenshot(shotOptions{scale: 1}); err != nil || shot["window"].(seen).Address != "0xagent" || shot["monitor"] != nil {
		t.Error(shot, err)
	}
	foreground = true
	defer func() { foreground = false }()
	if shot, err := screenshot(shotOptions{scale: 1}); err != nil || shot["monitor"] != "one" {
		t.Error(shot, err)
	}
}

func TestVisiblePart(t *testing.T) {
	button, pane := area{10, 24, 80, 20}, area{0, 30, 200, 100}
	if got := visiblePart(button, []area{{0, 0, 200, 200}, pane}); got != (area{10, 30, 80, 14}) {
		t.Error("not cut off where its pane is:", got)
	}
	button.Y = 5
	if got := visiblePart(button, []area{pane}); got.holds(50, 15) {
		t.Error("still seen once scrolled out of its pane:", got)
	}
}

type hiddenTarget struct{ looks chan bool }

func (h hiddenTarget) alive() bool { return true }
func (h hiddenTarget) seen() (*shownPart, bool, error) {
	h.looks <- true
	return nil, true, nil
}

// On another workspace nothing is looked for until Hyprland tells of a change, and the note is not given up meanwhile.
func TestNoteOnAnotherWorkspace(t *testing.T) {
	runtime := t.TempDir()
	t.Setenv("XDG_RUNTIME_DIR", runtime)
	t.Setenv("HYPRLAND_INSTANCE_SIGNATURE", "x")
	os.MkdirAll(filepath.Join(runtime, "hypr/x"), 0o700)
	listening, err := net.Listen("unix", filepath.Join(runtime, "hypr/x/.socket2.sock"))
	if err != nil {
		t.Fatal(err)
	}
	defer listening.Close()
	target, ended := hiddenTarget{make(chan bool, 100)}, make(chan error)
	var out strings.Builder
	go func() {
		ended <- followUntilGone(&out, 200*time.Millisecond, func() (noteTarget, error) { return target, nil })
	}()
	events, _ := listening.Accept()
	time.Sleep(400 * time.Millisecond)
	if n := len(target.looks); n > 2 {
		t.Error("looked", n, "times")
	}
	before := len(target.looks)
	fmt.Fprintln(events, "workspace>>2")
	for late := time.Now().Add(5 * time.Second); len(target.looks) == before; time.Sleep(10 * time.Millisecond) {
		if time.Now().After(late) {
			t.Fatal("did not look after a change")
		}
	}
	events.Close()
	if err := <-ended; err != nil || out.String() != "null\n" {
		t.Error(err, out.String())
	}
}

func TestDesktopOfThisLogin(t *testing.T) {
	t.Setenv("OMARCHY_PATH", "/omarchy")
	begin := func(host, config string) int {
		p := exec.Command("sh", "-c", "read _; exit", config)
		p.Env = append(os.Environ(), "OMARCHY_AGENT_HOST="+host)
		in, _ := p.StdinPipe()
		if err := p.Start(); err != nil {
			t.Fatal(err)
		}
		t.Cleanup(func() { in.Close(); p.Wait() })
		return p.Process.Pid
	}
	mine, theirs := begin("person", desktopConfig()), begin("another", desktopConfig())
	python := begin("person", "/omarchy/default/computer/omarchy_computer/desktop.lua")
	listed := plain([]object{{"instance": "person", "pid": mine}, {"instance": "nested", "pid": mine, "wl_socket": "wayland-2"},
		{"instance": "from-python", "pid": python}, {"instance": "other-login", "pid": theirs}, {"instance": "plain", "pid": os.Getpid()}, {"instance": "odd"}})
	programs(t, map[string]string{"hyprctl": `[[ $* == *instances ]] && echo '` + listed + `' || echo '[{"width":1280}]'`})
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	t.Setenv("HYPRLAND_INSTANCE_SIGNATURE", "person")
	t.Setenv("DBUS_SESSION_BUS_ADDRESS", "unix:path=/person")
	if got := ownInstances(); len(got) != 2 || got[0].Instance != "nested" || got[1].Instance != "from-python" {
		t.Error(got)
	}
	// The saved state never names the person's own Hyprland, socket or bus.
	dir, err := desktopDir()
	if err != nil {
		t.Fatal(err)
	}
	for env, up := range map[desktopEnv]bool{
		{"nested", "wayland-2", "unix:path=/x"}:      true,
		{"person", "wayland-2", "unix:path=/x"}:      false,
		{"nested", "wayland-1", "unix:path=/x"}:      false,
		{"nested", "wayland-2", "unix:path=/person"}: false,
		{"nested", "", ""}:                           false,
	} {
		os.WriteFile(filepath.Join(dir, "env.json"), []byte(plain(env)), 0o600)
		if got := runningDesktop(); (got != nil) != up {
			t.Error(env, got)
		}
	}
	// What a verb starts itself saves its settings where the desktop's apps do.
	for _, name := range []string{"OMARCHY_AGENT_HOST_BUS", "WAYLAND_DISPLAY", "DCONF_PROFILE"} {
		t.Setenv(name, "")
	}
	os.WriteFile(filepath.Join(dir, "env.json"), []byte(plain(desktopEnv{"nested", "wayland-2", "unix:path=/x"})), 0o600)
	defer func() { entered = nil }()
	if err := moveIn(); err != nil || !*entered || os.Getenv("DCONF_PROFILE") != "/omarchy/default/computer/desktop.dconf" {
		t.Error(err, os.Getenv("DCONF_PROFILE"))
	}
}

// One that does not come up is asked to exit, and only one that had no output to draw on is not tried again in that login.
func TestDesktopThatDoesNotStart(t *testing.T) {
	told := staged(t, func() []object { return nil })
	ownBefore, ctlBefore := ownInstances, hyprctl
	defer func() { ownInstances, hyprctl = ownBefore, ctlBefore }()
	looks, width, exits := 0, 1280, 0
	ownInstances = func() []instance {
		if looks++; looks == 1 {
			return nil
		}
		return []instance{{Instance: "stuck"}}
	}
	hyprctl = func(instance string, args ...string) (string, error) {
		if args[0] == "dispatch" {
			exits++
		}
		return fmt.Sprintf(`[{"width":%d}]`, width), nil
	}
	start := func() bool {
		looks = 0
		if env, err := startDesktop(time.Millisecond); env != nil || err != nil {
			t.Error(env, err)
		}
		return strings.Contains(told(), "special:agent silent")
	}
	if !start() || !start() || exits != 2 {
		t.Error("one that drew is to be tried again, and each asked to exit", exits)
	}
	if width = 0; !start() || start() || exits != 3 {
		t.Error("one that drew nothing is to be tried once", exits)
	}
	ownInstances = func() []instance { return []instance{{Instance: "older"}} }
	dir, _ := desktopDir()
	os.WriteFile(filepath.Join(dir, "unavailable"), []byte("last login\n"), 0o600)
	if !start() || exits != 3 {
		t.Error("a new login is to try again, and to leave alone what ran before", exits)
	}
}

func TestDesktopCannotStopThePersonsSession(t *testing.T) {
	staged(t, func() []object { return nil })
	command, err := desktopCommand("/dir")
	i := slices.Index(command, "dbus-run-session")
	if err != nil || i < 0 {
		t.Fatal(command, err)
	}
	t.Setenv("NOTIFY_SOCKET", "/run/user/1000/systemd/notify")
	t.Setenv("PATH", "/usr/bin")
	said, _ := output(time.Second, "", append(command[:i:i], "sh", "-c", `echo "${NOTIFY_SOCKET-unset}"`)...)
	if said != "unset" {
		t.Error(said)
	}
}

// On the person's database, the dconf-service of the desktop's bus would undo whatever the person changed since it started.
func TestDesktopSavesSettingsOfItsOwn(t *testing.T) {
	staged(t, func() []object { return nil })
	root, err := filepath.Abs("../..")
	if err != nil {
		t.Fatal(err)
	}
	t.Setenv("OMARCHY_PATH", root)
	command, err := desktopCommand("/dir")
	i := slices.Index(command, "--")
	if err != nil || i < 0 {
		t.Fatal(command, err)
	}
	config := t.TempDir()
	for name, value := range map[string]string{"PATH": "/usr/bin", "XDG_CONFIG_HOME": config, "XDG_RUNTIME_DIR": t.TempDir(),
		"GIO_USE_VFS": "local", "DCONF_PROFILE": "", "GSETTINGS_BACKEND": ""} {
		if t.Setenv(name, value); value == "" {
			os.Unsetenv(name)
		}
	}
	for _, name := range []string{"dbus-run-session", "gsettings", "dconf"} {
		if _, err := exec.LookPath(name); err != nil {
			t.Skip(name + " is not installed")
		}
	}
	run := func(script string, bus ...string) string {
		said, err := output(20*time.Second, "", append(slices.Clone(bus), "sh", "-ec", script, "org.gnome.desktop.interface")...)
		if err != nil {
			t.Fatal(said, err)
		}
		return said
	}
	run(`gsettings set "$0" color-scheme prefer-light`, "dbus-run-session", "--")
	theirs := filepath.Join(config, "dconf/user")
	before, err := os.ReadFile(theirs)
	if err != nil {
		t.Fatal(err)
	}
	seen := run(`gsettings get "$0" color-scheme; gsettings set "$0" cursor-size 30; gsettings get "$0" cursor-size; gsettings reset "$0" enable-animations`, command[:i+1]...)
	if seen != "'prefer-light'\n30" {
		t.Error("the desktop reads", seen)
	}
	if after, err := os.ReadFile(theirs); err != nil {
		t.Error(err)
	} else if string(after) != string(before) {
		t.Error("a setting saved on the desktop rewrote the person's database")
	}
}

// privateBus is a bus for this test alone.
func privateBus(t *testing.T) string {
	if _, err := exec.LookPath("dbus-daemon"); err != nil {
		t.Skip("dbus-daemon is not installed")
	}
	address := "unix:path=" + filepath.Join(t.TempDir(), "bus")
	daemon := exec.Command("dbus-daemon", "--session", "--nofork", "--address="+address)
	if err := daemon.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { daemon.Process.Kill(); daemon.Wait() })
	for range 100 {
		if c, err := dbus.Dial(address); err == nil {
			c.Close()
			return address
		}
		time.Sleep(20 * time.Millisecond)
	}
	t.Fatal("dbus-daemon did not start")
	return ""
}

// The desktop's notifications go to the person's server marked as the agent's, without buttons, and replace or close only
// its own, never the person's.
func TestRelayedNotifications(t *testing.T) {
	person, desktop := privateBus(t), privateBus(t)
	dial := func(address string) *dbus.Conn {
		c, err := dbus.Dial(address)
		if err != nil {
			t.Fatal(err)
		}
		t.Cleanup(c.Close)
		return c
	}
	got := make(chan string, 20)
	serve := func() *dbus.Conn {
		server := dial(person)
		calls, err := server.Serve(notifications)
		if err != nil {
			t.Fatal(err)
		}
		go func() {
			id := uint32(41) // which is the person's own
			for m := range calls {
				if m.Member == "CloseNotification" {
					got <- fmt.Sprint("close ", m.Body.Uint32())
					server.Reply(m, nil)
					continue
				}
				app, replaces := m.Body.String(), m.Body.Uint32()
				_, title, _ := m.Body.String(), m.Body.String(), m.Body.String()
				got <- fmt.Sprint(app, " ", replaces, " ", title, " ", m.Body.Strings(), keptHints(&m.Body))
				id++
				server.Reply(m, new(dbus.Body).Uint32(id))
			}
		}()
		return server
	}
	server := serve()
	t.Setenv("OMARCHY_AGENT_HOST_BUS", person)
	relayNotifications(dial(desktop))
	app := dial(desktop)
	call := func(member string, body *dbus.Body) uint32 {
		m, err := app.Call(notifications, "/org/freedesktop/Notifications", notifications, member, body)
		if err != nil {
			t.Fatal(err)
		}
		return m.Body.Uint32()
	}
	notify := func(replaces uint32, title string) uint32 {
		return call("Notify", new(dbus.Body).String("Writer").Uint32(replaces).String("").String(title).String("body").Strings("open", "Open").
			Hints(dbus.Hint{Name: "x-thing", Value: "dropped"}, dbus.Hint{Name: "urgency", Value: byte(2)}, dbus.Hint{Name: "transient", Value: true}).Int32(-1))
	}
	own := notify(0, "one")
	notify(own, "two")
	for _, id := range []uint32{own, own, 41} { // the second: closed already, so the id may be the person's now
		call("CloseNotification", new(dbus.Body).Uint32(id))
	}
	notify(41, "three")
	last := notify(0, "four")
	server.Close()
	server = serve() // started again, it counts from the start
	notify(last, "five")
	close(got)
	var all []string
	for one := range got {
		all = append(all, one)
	}
	hints := "[] [{urgency 2} {transient true}]"
	want := []string{"Writer (agent) 0 one (agent) " + hints, "Writer (agent) 42 two (agent) " + hints, "close 42", "Writer (agent) 0 three (agent) " + hints,
		"Writer (agent) 0 four (agent) " + hints, "Writer (agent) 0 five (agent) " + hints}
	if !reflect.DeepEqual(all, want) {
		t.Errorf("got %q", all)
	}
}

func TestStreamLines(t *testing.T) {
	var out strings.Builder
	s := &stream{out: &out}
	w := &window{Address: "0x1", Class: "app", Title: "A  <b>\nc", Workspace: "1", Visible: true}
	s.tell("window", factsOf(w)...)
	s.asJSON = true
	s.tell("checked", fact{"window", "0x1"}, fact{"role", "check box"}, fact{"name", "Wrap"}, fact{"on", false})
	want := `window 0x1 class="app" title="A <b> c" focused=false workspace="1" visible=true` + "\n" +
		`{"event":"checked","window":"0x1","role":"check box","name":"Wrap","on":false}` + "\n"
	if out.String() != want || !json.Valid([]byte(strings.Split(out.String(), "\n")[1])) {
		t.Error(out.String())
	}
}
