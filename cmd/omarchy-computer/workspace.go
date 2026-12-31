package main

import (
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"syscall"
	"time"
)

// The names that distributions and desktop entries have for the browsers, besides the programs in chromium.go.
var chromiumNames = []string{"chromium-browser", "google-chrome", "brave-browser"}

func isChromium(program string) bool {
	name := filepath.Base(program)
	return slices.Contains(chromiumNames, name) ||
		slices.ContainsFunc(browsers, func(b struct{ entry, program string }) bool { return b.program == name })
}

// shownOn is the monitor that shows the agent's workspace, if one does.
func shownOn() (string, error) {
	all, err := monitors()
	ws := agentWorkspace()
	for _, m := range all {
		if m.SpecialWorkspace.Name == ws {
			return m.Name, nil
		}
	}
	return "", err
}

func toggleDesktop(show bool, done, already string) (object, error) {
	on, err := shownOn()
	if err != nil {
		return nil, err
	}
	if (on != "") == show {
		return object{"agent_workspace": already}, nil
	}
	name := strings.TrimPrefix(agentWorkspace(), "special:")
	if err := dispatch(`hl.dsp.workspace.toggle_special("`+name+`")`, "togglespecialworkspace", name); err != nil {
		return nil, err
	}
	return object{"agent_workspace": done}, nil
}

func showDesktop() (object, error) { return toggleDesktop(true, "shown", "already shown") }
func hideDesktop() (object, error) { return toggleDesktop(false, "hidden", "already hidden") }

// privately has a Chromium keep to a profile of the agent's.
func privately(command []string) []string {
	if !isChromium(command[0]) {
		return command
	}
	profile := "--user-data-dir=" + under("XDG_STATE_HOME", ".local/state", "omarchy/computer/chromium", sessionID())
	return slices.Concat(command[:1], chromiumFlags, []string{profile}, command[1:])
}

// desktopEntry is an installed app as the launcher knows it.
type desktopEntry struct {
	command           []string
	browser, terminal bool
}

// readEntry is the app of this ID, or nil where there is none that can run. As GLib finds it: a dash may stand for a
// folder, and the person's own come before the system's.
func readEntry(id string) *desktopEntry {
	if strings.Contains(id, "/") {
		return nil
	}
	dirs := filepath.SplitList(os.Getenv("XDG_DATA_DIRS"))
	if len(dirs) == 0 {
		dirs = []string{"/usr/local/share", "/usr/share"}
	}
	for _, dir := range append([]string{under("XDG_DATA_HOME", ".local/share")}, dirs...) {
		for dashes := 0; dashes <= strings.Count(id, "-"); dashes++ {
			said, err := os.ReadFile(filepath.Join(dir, "applications", strings.Replace(id, "-", "/", dashes)))
			if err != nil {
				continue
			}
			keys, group := map[string]string{}, ""
			for line := range strings.Lines(string(said)) {
				if line = strings.TrimSpace(line); strings.HasPrefix(line, "[") {
					group = line
				} else if key, value, is := strings.Cut(line, "="); is && group == "[Desktop Entry]" {
					keys[strings.TrimSpace(key)] = entryEscapes.Replace(strings.TrimSpace(value))
				}
			}
			if keys["Hidden"] == "true" { // by the person, perhaps, whose entry says nothing else
				return nil
			}
			command := shellWords(keys["Exec"])
			if keys["Type"] != "Application" || command == nil || !installed(command[0]) || keys["TryExec"] != "" && !installed(keys["TryExec"]) {
				continue
			}
			return &desktopEntry{command: command, terminal: keys["Terminal"] == "true",
				browser: slices.Contains(strings.Split(keys["Categories"], ";"), "WebBrowser") ||
					slices.Contains(strings.Split(keys["MimeType"], ";"), "x-scheme-handler/https")}
		}
	}
	return nil
}

var entryEscapes = strings.NewReplacer(`\\`, `\`, `\s`, " ", `\n`, "\n", `\t`, "\t", `\r`, "\r")

// shellWords is a line as a shell splits it, or nil where it is empty or a quote is left open.
func shellWords(line string) (words []string) {
	var word []rune // nil between words
	quote, escaped, comment := rune(0), false, false
	for _, c := range line {
		switch {
		case comment:
			comment = c != '\n'
		case escaped:
			if escaped = false; quote == '"' && !strings.ContainsRune("$`\"\\\n", c) {
				word = append(word, '\\')
			}
			if c != '\n' {
				word = append(word, c)
			}
		case c == '\\' && quote != '\'':
			escaped = true
		case quote != 0 && c == quote:
			quote = 0
		case quote != 0:
			word = append(word, c)
		case c == '\'' || c == '"':
			if quote = c; word == nil {
				word = []rune{}
			}
		case strings.ContainsRune(" \t\n", c):
			if word != nil {
				words, word = append(words, string(word)), nil
			}
		case c == '#' && word == nil:
			comment = true
		default:
			word = append(word, c)
		}
	}
	if quote != 0 || escaped {
		return nil
	}
	if word != nil {
		words = append(words, string(word))
	}
	return words
}

// entryCommand is what starts an installed app, for the agent alone where private.
func entryCommand(id string, private bool) ([]string, error) {
	if !private {
		return []string{"gtk-launch", "--", id}, nil
	}
	entry := readEntry(id)
	if entry == nil {
		return nil, fail("This app has no executable desktop entry")
	}
	var command []string
	for _, arg := range entry.command {
		if command != nil && slices.Contains([]string{"%f", "%F", "%u", "%U"}, arg) {
			continue
		}
		if command != nil && strings.Contains(strings.ReplaceAll(arg, "%%", ""), "%") {
			return nil, fail("This desktop entry uses unsupported field codes. Ask to use the person's screen")
		}
		command = append(command, strings.ReplaceAll(arg, "%%", "%"))
	}
	switch program := filepath.Base(command[0]); {
	case program == "omarchy-launch-webapp":
		if len(command) != 2 || !strings.HasPrefix(command[1], "https://") && !strings.HasPrefix(command[1], "http://") {
			return nil, fail("This web app needs a single HTTP or HTTPS address. Ask to use the person's screen")
		}
		browser, err := binary()
		if err != nil {
			return nil, fail("No Chrome, Chromium, Brave or Edge is installed for this web app")
		}
		return []string{browser, "--app=" + command[1]}, nil
	case program == "omarchy-launch-browser":
		chosen, err := output(2*time.Second, "", "omarchy-cmd-default-browser")
		if err != nil {
			return nil, fail("Could not determine the default browser")
		}
		if len(command) == 1 && chosen != "" {
			if preferred := readEntry(chosen); preferred != nil && isChromium(preferred.command[0]) {
				return preferred.command[:1], nil
			}
		}
		return nil, fail("The default browser cannot open in a separate agent profile. Ask to use the person's screen")
	case isChromium(program):
		if len(command) > 1 {
			return nil, fail("This browser entry has custom arguments. Ask to use the person's screen")
		}
	case entry.browser:
		return nil, fail("This browser cannot open in a separate agent profile. Ask to use the person's screen")
	case entry.terminal:
		return append([]string{"omarchy-launch-tui", "--app-id=" + strings.TrimSuffix(id, ".desktop")}, command...), nil
	}
	return command, nil
}

// execLua is Hyprland's exec_cmd for a command, as a Lua long string so no quoting in it needs escaping. Hidden, its
// windows open on the agent's workspace and may not take focus when they ask for it.
func execLua(command []string, hidden bool) string {
	line, level, rules := shell(command), "", ""
	for strings.Contains(line, "]"+level+"]") {
		level += "="
	}
	if hidden {
		rules = `, { workspace = "` + agentWorkspace() + ` silent", focus_on_activate = false, render_unfocused = true }`
	}
	return "hl.dsp.exec_cmd([" + level + "[" + line + "]" + level + "]" + rules + ")"
}

func execute(command []string, hidden bool) error {
	classic := shell(command)
	if hidden {
		classic = "[workspace " + agentWorkspace() + " silent] " + classic
	}
	return dispatch(execLua(command, hidden), "exec", classic)
}

// Many unrelated scripts run on one of these.
var scripted = []string{"python", "python3", "bash", "sh", "zsh", "fish", "node", "perl", "ruby", "lua"}

// running is a window of this program, the agent's before the person's, or an app that is up without one, as in the tray.
func running(program string, agentOnly bool) (*window, error) {
	name, real := filepath.Base(program), ""
	if path, err := exec.LookPath(program); err == nil {
		real, _ = filepath.EvalSymlinks(path)
	}
	runs := func(pid string) bool {
		exe, err := os.Readlink("/proc/" + pid + "/exe")
		exe = strings.TrimSuffix(exe, " (deleted)") // a program upgraded under a running copy
		return err == nil && (exe == real || filepath.Base(exe) == name)
	}
	all, err := windows()
	if err != nil {
		return nil, err
	}
	var other *window
	ws := agentWorkspace()
	for _, w := range all {
		// omarchy agent browser's Chromium has a profile of its own, so a launch never opens in it.
		if w.Class == "omarchy-browser" || !runs(strconv.Itoa(w.Pid)) {
			continue
		}
		if w.Workspace == ws {
			return w, nil
		}
		if other == nil {
			other = w
		}
	}
	if agentOnly {
		return nil, nil
	}
	if other != nil || slices.Contains(scripted, name) {
		return other, nil
	}
	entries, _ := os.ReadDir("/proc")
	for _, entry := range entries {
		if _, err := strconv.Atoi(entry.Name()); err != nil || !runs(entry.Name()) {
			continue
		}
		if at, err := os.Stat("/proc/" + entry.Name()); err == nil && at.Sys().(*syscall.Stat_t).Uid == uint32(os.Getuid()) {
			return &window{Class: name, Title: "running without a window"}, nil
		}
	}
	return nil, nil
}

// locked does something while no other process holds this lock.
func locked(path string, then func() error) error {
	lock, err := os.OpenFile(path, os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	defer lock.Close()
	for err = syscall.EINTR; errors.Is(err, syscall.EINTR); {
		err = syscall.Flock(int(lock.Fd()), syscall.LOCK_EX)
	}
	if err != nil {
		return err
	}
	return then()
}

const launchWait = 15 * time.Second

// launchApp starts a command, or an installed app by its ID, and tells which window it opened: on the person's screen, in
// the agent's own desktop, or on the agent's hidden workspace.
func launchApp(command []string, appID string) (told object, err error) {
	private := !foreground || ownDesktop
	if appID != "" {
		if len(command) > 0 {
			return nil, usage("Give either a desktop entry ID or a command")
		}
		if command, err = entryCommand(appID, private); err != nil {
			return nil, err
		}
	}
	if len(command) > 0 && command[0] == "--" {
		command = command[1:]
	}
	if len(command) == 0 {
		return nil, usage("Give the command to launch, such as omawrite or chromium https://example.com")
	}
	if private {
		command = privately(command)
	}
	dir, err := runtimeDir()
	if err != nil {
		return nil, err
	}
	// One at a time per agent session, so each takes the first new window as its own without blocking other agents.
	err = locked(filepath.Join(dir, "launch.lock"), func() (err error) {
		told, err = launch(command, !foreground, launchWait)
		return err
	})
	return told, err
}

// launchStart runs a command in the caller's working directory while recording stderr and exit status so an app that
// fails immediately reports why instead of timing out after launchWait.
const launchStart = `cd "$1" 2>/dev/null; said=$2; shift 2; "$@" 2>"$said"; echo $? >"$said.ended"`

func launch(command []string, hidden bool, wait time.Duration) (object, error) {
	if !installed(command[0]) {
		return nil, fail("Cannot launch %s: command not found", command[0])
	}
	ws := agentWorkspace()
	if hidden {
		w, err := running(command[0], isChromium(command[0]))
		if err != nil {
			return nil, err
		}
		if w != nil && w.Workspace == ws {
			return nil, fail("%s is already running on the agent's workspace, in %s '%s': work in that window", command[0], w.Class, w.Title)
		}
		if w != nil {
			return nil, fail("%s is already running, in %s '%s', and a hidden launch would open in that copy on the person's screen: "+
				"work in that window, or ask the person", command[0], w.Class, w.Title)
		}
	}
	before, err := windows()
	if err != nil {
		return nil, err
	}
	cwd, _ := os.Getwd()
	var saidLog, endedFile string
	if dir, err := desktopDir(); err == nil {
		saidLog = filepath.Join(dir, "launch.log")
		endedFile = saidLog + ".ended"
		os.Remove(endedFile)
	}
	start := command
	if saidLog != "" {
		start = append([]string{"sh", "-c", launchStart, "launch", cwd, saidLog}, command...)
	}
	// Every process the launch starts inherits the tag, so the agent.lua window rule sends a window from a program it
	// hands over to (libreoffice to soffice.bin) to the agent's workspace too, for the minute the tag's time allows.
	tagged := start
	if hidden {
		tagged = append([]string{"env", fmt.Sprintf("OMARCHY_AGENT_LAUNCH=%d", time.Now().Unix())}, start...)
	}
	if err := execute(tagged, hidden); err != nil {
		return nil, err
	}
	told, elsewhere := object{"launched": shell(command), "window": nil}, false
	for late := time.Now().Add(wait); time.Now().Before(late); time.Sleep(200 * time.Millisecond) {
		all, err := windows()
		if err != nil {
			return nil, err
		}
		elsewhere = false
		for _, w := range all {
			switch {
			case at(before, w.Address) != nil:
			case hidden && w.Workspace != ws: // it may be the person's own
				elsewhere = true
			default:
				if told["window"] = w; hidden {
					err = makeCurrent(w)
				}
				return told, err
			}
		}
		if endedFile != "" {
			if raw, err := os.ReadFile(endedFile); err == nil {
				status := strings.TrimSpace(string(raw))
				if status != "" && status != "0" {
					out, _ := os.ReadFile(saidLog)
					lines := strings.Split(strings.TrimSpace(string(out)), "\n")
					if len(lines) > 8 {
						lines = lines[len(lines)-8:]
					}
					return nil, fail("%s ended with status %s before it opened a window:\n%s", command[0], status, strings.Join(lines, "\n"))
				}
			}
		}
	}
	told["note"] = fmt.Sprintf("No new window appeared within %gs: it may still be starting. Check omarchy agent computer windows", wait.Seconds())
	if elsewhere {
		told["note"] = fmt.Sprintf("No new window appeared on the agent's workspace within %gs. An app that was already running "+
			"may have opened it on the person's screen instead; it was left there. Check omarchy agent computer windows", wait.Seconds())
	}
	return told, nil
}

// makeCurrent has commands without --window, and bare numbers, mean the launched window, which has nothing listed yet.
func makeCurrent(w *window) error {
	path, err := controlsFile("")
	if err != nil {
		return err
	}
	return replaceFile(path, plain(object{"address": w.Address, "pid": w.Pid, "elements": []any{}}))
}

// replaceFile writes a file that nobody sees half written.
func replaceFile(path, text string) error {
	part := filepath.Join(filepath.Dir(path), fmt.Sprintf(".%s.%d", filepath.Base(path), os.Getpid()))
	if err := os.WriteFile(part, []byte(text), 0o600); err != nil {
		return err
	}
	return os.Rename(part, path)
}

// borrow asks the person to lend the screen, and returns once they have put the agent's workspace up: the pointer then
// reaches the agent's windows, until they or the agent hide it again.
func borrow(reason string, timeout int) (object, error) {
	if strings.TrimSpace(reason) == "" {
		return nil, usage("Say what you need the screen for")
	}
	on, err := shownOn()
	if err == nil && on == "" {
		body := reason + ". Your pointer will move while it works: Super + U takes the screen back."
		// Taken away either way: once lent, a click on the agent's window would land on it; once given up on, its Lend button
		// would put the workspace up for a request nobody is waiting on.
		err = requested(agent().name+" needs your screen", body, "Lend", func() (err error) {
			late := time.Now().Add(time.Duration(timeout) * time.Second)
			for on, err = shownOn(); err == nil && on == "" && time.Now().Before(late); on, err = shownOn() {
				time.Sleep(300 * time.Millisecond)
			}
			return err
		})
	}
	if err != nil {
		return nil, err
	}
	return object{"borrowed": on != "", "reason": reason}, nil
}

// askPerson tells the person the agent needs them, with a button that shows the agent's workspace. With wait, it returns
// once they have shown it and hidden it again, or at the timeout.
func askPerson(message string, wait bool, timeout int) (object, error) {
	if strings.TrimSpace(message) == "" {
		return nil, usage("Say what you need from the person")
	}
	title, told := agent().name+" needs you", object{"asked": message}
	if !wait {
		args := []string{"omarchy-notification-send", "-p", "-u", "critical", "-g", agent().glyph,
			"--body-text", message, title, "--action", "Show", "omarchy-agent-computer"}
		if s := sessionID(); s != "" {
			args = append(args, "--desktop", s)
		}
		args = append(args, "show")
		if _, err := output(10*time.Second, "", args...); err != nil {
			return nil, fail("Could not notify the person: %v", err)
		}
		return told, nil
	}
	err := requested(title, message, "Show", func() error {
		// Only a showing that starts after the ask counts, then its hiding: a workspace already up that the person puts away
		// may not have been looked at for this.
		hidden, seen := false, false
		for late := time.Now().Add(time.Duration(timeout) * time.Second); time.Now().Before(late); time.Sleep(500 * time.Millisecond) {
			on, err := shownOn()
			switch {
			case err != nil:
				return err
			case on != "":
				seen = hidden
			case seen:
				told["answered"] = true
				return nil
			default:
				hidden = true
			}
		}
		told["answered"], told["seen"] = false, seen
		return nil
	})
	if err != nil {
		return nil, err
	}
	return told, nil
}
