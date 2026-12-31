package main

import (
	"crypto/rand"
	"encoding/hex"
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

// hostDesktop records the person's desktop environment when this process enters a nested agent desktop.
var hostDesktop desktopEnv

// desktopKeepSeconds is how long a desktop waits after its agent process exits (default 30 min, surviving short
// harness restarts such as T3 Code's 2-minute idle cycle).
func desktopKeepSeconds() float64 {
	if v, err := strconv.ParseFloat(os.Getenv("OMARCHY_AGENT_KEEP"), 64); err == nil && v > 0 {
		return v
	}
	return 1800
}

func desktopIdleSeconds() float64 {
	if v, err := strconv.ParseFloat(os.Getenv("OMARCHY_AGENT_IDLE"), 64); err == nil && v > 0 {
		return v
	}
	return 600
}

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
		dir, _ := desktopDir()
		ended := dir != "" && exists(filepath.Join(dir, "env.json")) // closed by itself; stop removes env.json
		if env, err = startDesktop(10 * time.Second); err != nil {
			return err
		}
		if env != nil && ended {
			fmt.Fprintln(os.Stderr, "Your earlier desktop has closed, with the apps on it. This is a new, empty one.")
		}
	}
	in := env != nil
	if in {
		hostDesktop = currentDesktop()
		os.Setenv("OMARCHY_AGENT_RUNTIME", hostRuntimeDir())
		os.Setenv("OMARCHY_AGENT_HOST_BUS", dbus.Session()) // where approvals are asked
		os.Setenv("HYPRLAND_INSTANCE_SIGNATURE", env.Instance)
		os.Setenv("WAYLAND_DISPLAY", env.Display)
		os.Setenv("DBUS_SESSION_BUS_ADDRESS", env.Bus)
		if dir, err := desktopDir(); err == nil {
			claimDesktop(dir)
		}
	}
	entered = &in
	return nil
}

// withAgentDesktop temporarily points this process's environment at the agent's nested desktop (starting it if needed),
// runs fn(own), and restores the caller's environment afterward. Used by the browser helper so Chromium runs inside the
// agent's desktop when one is available.
func withAgentDesktop(fn func(own bool) error) error {
	if os.Getenv("OMARCHY_AGENT_DESKTOP") == "0" || os.Getenv("HYPRLAND_INSTANCE_SIGNATURE") == "" {
		return fn(false)
	}
	saved := currentDesktop()
	savedHostBus, hadHostBus := os.LookupEnv("OMARCHY_AGENT_HOST_BUS")
	savedRuntime, hadRuntime := os.LookupEnv("OMARCHY_AGENT_RUNTIME")
	env := runningDesktop()
	if env == nil {
		var err error
		if env, err = startDesktop(10 * time.Second); err != nil {
			return err
		}
	}
	if env == nil {
		return fn(false)
	}
	os.Setenv("OMARCHY_AGENT_RUNTIME", hostRuntimeDir())
	os.Setenv("OMARCHY_AGENT_HOST_BUS", dbus.Session())
	os.Setenv("HYPRLAND_INSTANCE_SIGNATURE", env.Instance)
	os.Setenv("WAYLAND_DISPLAY", env.Display)
	os.Setenv("DBUS_SESSION_BUS_ADDRESS", env.Bus)
	if dir, err := desktopDir(); err == nil {
		claimDesktop(dir)
	}
	defer func() {
		os.Setenv("HYPRLAND_INSTANCE_SIGNATURE", saved.Instance)
		os.Setenv("WAYLAND_DISPLAY", saved.Display)
		os.Setenv("DBUS_SESSION_BUS_ADDRESS", saved.Bus)
		if hadHostBus {
			os.Setenv("OMARCHY_AGENT_HOST_BUS", savedHostBus)
		} else {
			os.Unsetenv("OMARCHY_AGENT_HOST_BUS")
		}
		if hadRuntime {
			os.Setenv("OMARCHY_AGENT_RUNTIME", savedRuntime)
		} else {
			os.Unsetenv("OMARCHY_AGENT_RUNTIME")
		}
	}()
	return fn(true)
}

func procStartTime(pid int) string {
	stat, err := os.ReadFile("/proc/" + strconv.Itoa(pid) + "/stat")
	if err != nil {
		return ""
	}
	closeIdx := strings.LastIndexByte(string(stat), ')')
	if closeIdx < 0 || closeIdx+2 >= len(stat) {
		return ""
	}
	fields := strings.Fields(string(stat[closeIdx+2:]))
	// Field 22 (1-based) in /proc/<pid>/stat is index 19 after ") ".
	if len(fields) <= 19 {
		return ""
	}
	return fields[19]
}

// claimDesktop notes which agent process owns this desktop and touches used so the supervisor keeps it open while active.
func claimDesktop(dir string) {
	if _, pid := detectSessionAgent(); pid > 0 {
		if born := procStartTime(pid); born != "" {
			_ = replaceFile(filepath.Join(dir, "agent"), fmt.Sprintf("%d %s\n", pid, born))
		}
	}
	touchFile(filepath.Join(dir, "used"))
}

// touchDesktopUsed refreshes the desktop's activity timestamp when a browser command uses it without entering it.
func touchDesktopUsed() {
	dir, err := desktopDir()
	if err != nil || !exists(filepath.Join(dir, "up")) {
		return
	}
	claimDesktop(dir)
}

func touchFile(path string) {
	now := time.Now()
	if err := os.Chtimes(path, now, now); err != nil {
		if f, err := os.OpenFile(path, os.O_CREATE|os.O_WRONLY, 0o600); err == nil {
			f.Close()
		}
	}
}

func agentProcessAlive(dir string) bool {
	said, err := os.ReadFile(filepath.Join(dir, "agent"))
	if err != nil {
		return false
	}
	fields := strings.Fields(string(said))
	if len(fields) < 2 {
		return false
	}
	pid, err := strconv.Atoi(fields[0])
	if err != nil || pid <= 0 {
		return false
	}
	return procStartTime(pid) == fields[1]
}

// makeRoom caps the number of idle desktops waiting for exited agents: older ones have their used timestamp cleared so
// their supervisors close them promptly.
func makeRoom(currentDir string, waiting int) {
	base := filepath.Join(hostRuntimeDir(), "omarchy-computer")
	matches, _ := filepath.Glob(filepath.Join(base, "*", "desktop", "up"))
	type idleDesktop struct {
		used  string
		mtime time.Time
	}
	var left []idleDesktop
	for _, up := range matches {
		dir := filepath.Dir(up)
		if dir == currentDir || agentProcessAlive(dir) {
			continue
		}
		used := filepath.Join(dir, "used")
		info, err := os.Stat(used)
		if err != nil {
			continue
		}
		left = append(left, idleDesktop{used: used, mtime: info.ModTime()})
	}
	slices.SortFunc(left, func(a, b idleDesktop) int {
		if a.mtime.After(b.mtime) {
			return -1
		}
		if b.mtime.After(a.mtime) {
			return 1
		}
		return 0
	})
	epoch := time.Unix(0, 0)
	for i := waiting; i < len(left); i++ {
		_ = os.Chtimes(left[i].used, epoch, epoch)
	}
}

// outsideWindows returns GUI windows this agent started straight from its shell onto the host's hidden workspace rather
// than via `omarchy agent computer launch`: invisible to the person, but not on the agent's nested desktop.
func outsideWindows() []object {
	if !ownDesktop || hostDesktop.Instance == "" {
		return nil
	}
	said, err := hyprctl(hostDesktop.Instance, "-j", "clients")
	if err != nil {
		return nil
	}
	var found []struct {
		Address   string `json:"address"`
		Class     string `json:"class"`
		Title     string `json:"title"`
		Pid       int    `json:"pid"`
		Workspace struct {
			Name string `json:"name"`
		} `json:"workspace"`
	}
	if json.Unmarshal([]byte(said), &found) != nil {
		return nil
	}
	ws := agentWorkspace()
	var outside []object
	for _, w := range found {
		if w.Workspace.Name == ws && w.Class != "aquamarine" && w.Class != "omarchy-browser" {
			outside = append(outside, object{"address": w.Address, "class": w.Class, "title": w.Title, "pid": w.Pid})
		}
	}
	return outside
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

// ownInstances is the Hyprlands that are this login's (and this session's) agent desktop: started with desktop.lua by
// this person's Hyprland. Never the person's own, which these verbs would otherwise drive without --foreground. It goes
// by the command line that desktopCommand builds: the two change together.
var ownInstances = func() (ours []instance) {
	var all []instance
	said, _ := output(5*time.Second, "", "hyprctl", "-j", "instances")
	json.Unmarshal([]byte(said), &all)
	host := os.Getenv("HYPRLAND_INSTANCE_SIGNATURE")
	sess := sessionID()
	for _, i := range all {
		envBytes, _ := os.ReadFile("/proc/" + strconv.Itoa(i.Pid) + "/environ")
		cmdBytes, _ := os.ReadFile("/proc/" + strconv.Itoa(i.Pid) + "/cmdline")
		envEntries := strings.Split(string(envBytes), "\x00")
		cmdEntries := strings.Split(string(cmdBytes), "\x00")
		hasCmd := func(what string) bool { return slices.Contains(cmdEntries, what) }
		hasEnv := func(what string) bool { return slices.Contains(envEntries, what) }
		// Match session: a named agent session matches only its own desktop; an empty session matches unlabeled or
		// empty-session desktops so pre-existing desktops keep working.
		sessionMatches := false
		if sess != "" {
			sessionMatches = hasEnv("OMARCHY_AGENT_SESSION=" + sess)
		} else {
			sessionMatches = true
			for _, e := range envEntries {
				if val, ok := strings.CutPrefix(e, "OMARCHY_AGENT_SESSION="); ok && val != "" {
					sessionMatches = false
					break
				}
			}
		}
		// Before it moved to Go, the desktop was started with a file one folder further in, and may still be up after an update.
		before := filepath.Join(filepath.Dir(desktopConfig()), "omarchy_computer/desktop.lua")
		if i.Instance != host && (hasCmd(desktopConfig()) || hasCmd(before)) && hasEnv("OMARCHY_AGENT_HOST="+host) && sessionMatches {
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
		before := ownInstances()
		claimDesktop(dir)
		makeRoom(dir, 3)
		command, err := supervisedDesktopCommand(dir)
		if err != nil {
			return err
		}
		if err := execute(command, true); err != nil {
			return err
		}
		seenUp := false
		for late := time.Now().Add(wait); time.Now().Before(late); time.Sleep(250 * time.Millisecond) {
			if env = runningDesktop(); env != nil {
				return nil
			}
			up := exists(filepath.Join(dir, "up"))
			if seenUp && !up {
				break // supervisor exited already and cleaned up
			}
			seenUp = seenUp || up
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

func randomRunID() string {
	var b [8]byte
	_, _ = rand.Read(b[:])
	return hex.EncodeToString(b[:])
}

// desktopCommand starts the desktop with the person's keyboard layout, and tells it where to find this program and the
// person's session bus.
func desktopCommand(dir string) ([]string, error) {
	return desktopCommandWithID(dir, randomRunID())
}

func desktopCommandWithID(dir, runID string) ([]string, error) {
	program, err := os.Executable()
	if err != nil {
		return nil, err
	}
	// It runs in the person's compositor unit, which takes notifications from any process in it until it has started, and
	// throughout if it could not narrow that: the STOPPING=1 Hyprland sends on exit would stop the person's session.
	command := []string{"env", "-u", "NOTIFY_SOCKET",
		"OMARCHY_AGENT_HOST=" + os.Getenv("HYPRLAND_INSTANCE_SIGNATURE"),
		"OMARCHY_AGENT_HOST_BUS=" + dbus.Session(),
		"OMARCHY_AGENT_COMPUTER=" + program,
		"OMARCHY_AGENT_RUNTIME=" + hostRuntimeDir(),
		"OMARCHY_AGENT_SESSION=" + sessionID(),
		"OMARCHY_AGENT_IDLE=" + os.Getenv("OMARCHY_AGENT_IDLE"),
		"OMARCHY_AGENT_ID=" + runID,
	}
	for _, name := range []string{"kb_layout", "kb_variant", "kb_model", "kb_options"} {
		var option struct{ Str string }
		hyprland("getoption input:"+name, &option) // without one it has the usual layout
		command = append(command, "OMARCHY_AGENT_"+strings.ToUpper(name)+"="+strings.TrimSpace(option.Str))
	}
	return append(command, "dbus-run-session", "--", "sh", "-c", `exec Hyprland -c "$0" >"$1" 2>&1`, desktopConfig(), filepath.Join(dir, "log")), nil
}

// supervisedDesktopCommand wraps desktopCommand in a per-agent systemd scope (with memory/CPU bounds and
// OOMPolicy=continue so a single runaway child dies alone) and our own Go supervisor process.
func supervisedDesktopCommand(dir string) ([]string, error) {
	program, err := os.Executable()
	if err != nil {
		return nil, err
	}
	runID := randomRunID()
	inner, err := desktopCommandWithID(dir, runID)
	if err != nil {
		return nil, err
	}
	label := sessionID()
	if label == "" {
		label = "person"
	}
	group := ownGroup(
		"--unit=omarchy-agent-"+label+"-"+runID[:6],
		"-p", "MemoryMax=25%",
		"-p", "MemorySwapMax=1G",
		"-p", "OOMPolicy=continue",
		"-p", "CPUWeight=20",
	)
	keep := strconv.FormatFloat(desktopKeepSeconds(), 'f', 0, 64)
	cmd := append(group, program, "supervise", dir, runID, keep, "--")
	return append(cmd, inner...), nil
}

// closeDesktopDir asks the running nested Hyprland in dir to close cleanly by removing its outputs, triggering
// desktop.lua's portal shutdown and exit.
func closeDesktopDir(dir string) {
	var env desktopEnv
	said, err := os.ReadFile(filepath.Join(dir, "env.json"))
	if err != nil || json.Unmarshal(said, &env) != nil || env.Instance == "" {
		return
	}
	out, err := hyprctl(env.Instance, "-j", "monitors")
	if err != nil {
		return
	}
	var all []*monitor
	if json.Unmarshal([]byte(out), &all) != nil {
		return
	}
	for _, m := range all {
		if m.Name != "" {
			_, _ = hyprctl(env.Instance, "output", "remove", m.Name)
		}
	}
}

// stopDesktop closes this session's nested desktop and waits until it has exited.
func stopDesktop() error {
	dir, err := desktopDir()
	if err != nil {
		return err
	}
	closeDesktopDir(dir)
	for late := time.Now().Add(8 * time.Second); time.Now().Before(late); time.Sleep(50 * time.Millisecond) {
		if runningDesktop() == nil && !exists(filepath.Join(dir, "up")) {
			break
		}
	}
	os.Remove(filepath.Join(dir, "env.json"))
	return nil
}

// runSupervise hosts a nested desktop process, suppresses coredumps inside it, closes it once its agent has exited and
// the keep window has elapsed, and reaps any leftover processes carrying OMARCHY_AGENT_ID=<runID>.
func runSupervise(args []string) error {
	sep := slices.Index(args, "--")
	if sep < 3 || sep+1 >= len(args) {
		return usage("supervise <dir> <id> <keep-seconds> -- <command...>")
	}
	dir, runID := args[0], args[1]
	keepSec, err := strconv.ParseFloat(args[2], 64)
	if err != nil || keepSec <= 0 {
		keepSec = 1800
	}
	childArgs := args[sep+1:]

	// A core limit of 1 byte tells the kernel not to write coredumps for apps crashing inside an agent desktop.
	_ = syscall.Setrlimit(syscall.RLIMIT_CORE, &syscall.Rlimit{Cur: 1, Max: 1})

	upFile := filepath.Join(dir, "up")
	_ = replaceFile(upFile, runID+"\n")
	defer func() {
		reapTaggedProcesses(runID)
		os.Remove(upFile)
	}()

	cmd := exec.Command(childArgs[0], childArgs[1:]...)
	if err := cmd.Start(); err != nil {
		return err
	}
	done := make(chan error, 1)
	go func() { done <- cmd.Wait() }()

	poll := 10 * time.Second
	if keepSec < 40 {
		poll = time.Second
	}
	ticker := time.NewTicker(poll)
	defer ticker.Stop()

	asked := 0
	keep := time.Duration(keepSec * float64(time.Second))
	for {
		select {
		case <-done:
			return nil
		case <-ticker.C:
			if agentProcessAlive(dir) {
				continue
			}
			info, err := os.Stat(filepath.Join(dir, "used"))
			if err != nil || time.Since(info.ModTime()) < keep {
				continue
			}
			if asked > 0 {
				_ = cmd.Process.Kill()
			} else {
				closeDesktopDir(dir)
			}
			asked++
		}
	}
}

// reapTaggedProcesses ends any process still carrying OMARCHY_AGENT_ID=<runID> after its desktop exits.
func reapTaggedProcesses(runID string) {
	needle := "OMARCHY_AGENT_ID=" + runID
	self := os.Getpid()
	find := func() (pids []int) {
		entries, _ := os.ReadDir("/proc")
		for _, entry := range entries {
			pid, err := strconv.Atoi(entry.Name())
			if err != nil || pid == self {
				continue
			}
			at, err := os.Stat("/proc/" + entry.Name())
			if err != nil || at.Sys().(*syscall.Stat_t).Uid != uint32(os.Getuid()) {
				continue
			}
			raw, err := os.ReadFile("/proc/" + entry.Name() + "/environ")
			if err != nil {
				continue
			}
			if slices.Contains(strings.Split(string(raw), "\x00"), needle) {
				pids = append(pids, pid)
			}
		}
		return pids
	}
	for _, sig := range []syscall.Signal{syscall.SIGTERM, syscall.SIGKILL} {
		pids := find()
		if len(pids) == 0 {
			return
		}
		for _, pid := range pids {
			_ = syscall.Kill(pid, sig)
		}
		time.Sleep(300 * time.Millisecond)
	}
}

// runDesktop is started by desktop.lua inside the desktop once it is up. It hands the desktop's environment to its own bus,
// brings accessibility up there before any app starts, relays notifications to the person, and says the desktop is ready.
func runDesktop() error {
	output(10*time.Second, "", "dbus-update-activation-environment", "WAYLAND_DISPLAY", "DISPLAY", "HYPRLAND_INSTANCE_SIGNATURE", "XDG_CURRENT_DESKTOP")
	// The session's accessibility bus and registry start through systemd when an app asks for them, and this bus has none:
	// start them here.
	begin := func(command ...string) *os.Process {
		service := exec.Command(command[0], command[1:]...)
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
	begin("/usr/lib/at-spi-bus-launcher", "--launch-immediately")
	for late := time.Now().Add(5 * time.Second); time.Now().Before(late); time.Sleep(100 * time.Millisecond) {
		m, err := bus.Call("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner", new(dbus.Body).String("org.a11y.Bus"))
		if err == nil && m.Body.Bool() {
			break
		}
	}
	registry := begin("/usr/lib/at-spi2-registryd")
	// Chromium and Qt publish their controls only if this is on when they start, as dialling turns it.
	if tree, _, err := atspi.Dial(); err == nil {
		tree.Close()
	}
	if registry != nil {
		defer registry.Kill() // which would outlive the desktop's bus
	}
	relayNotifications(bus)
	dir, err := desktopDir()
	if err != nil {
		return err
	}
	if err := replaceFile(filepath.Join(dir, "env.json"), plain(currentDesktop())); err != nil {
		return err
	}
	// gliff over ssh picks the Hyprland instance whose folder changed last; keep the person's newest.
	if host := os.Getenv("OMARCHY_AGENT_HOST"); host != "" {
		now := time.Now()
		_ = os.Chtimes(filepath.Join(hostRuntimeDir(), "hypr", host), now, now)
	}
	os.Remove(filepath.Join(dir, "unavailable"))
	touchFile(filepath.Join(dir, "used"))
	idle := time.Duration(desktopIdleSeconds() * float64(time.Second))
	interval := min(30*time.Second, max(time.Second, idle/2))
	stopIdle := make(chan struct{})
	defer close(stopIdle)
	go func() {
		ticker := time.NewTicker(interval)
		defer ticker.Stop()
		for {
			select {
			case <-stopIdle:
				return
			case <-ticker.C:
				info, err := os.Stat(filepath.Join(dir, "used"))
				if err != nil || time.Since(info.ModTime()) <= idle {
					continue
				}
				all, err := windows()
				if err == nil && len(all) == 0 {
					closeDesktopDir(dir)
					return
				}
			}
		}
	}()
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
