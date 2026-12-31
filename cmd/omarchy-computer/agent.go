package main

import (
	"os"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"
)

// identity is an agent's name and its mark in Omarchy's icon font (default/fonts/omarchy/README.md), or where that has
// none, in the Nerd Font.
type identity struct{ glyph, name string }

var claude, codex, antigravity = identity{"\ue90e", "Claude"}, identity{"\ue905", "Codex"}, identity{"\ue91c", "Antigravity"}
var openCode, cursor = identity{"\ue902", "OpenCode"}, identity{"\ue90d", "Cursor"}

// The programs that are agents, as shell/plugins/polkit/requester.py knows them.
var agents = map[string]identity{
	"claude": claude, "codex": codex, "agy": antigravity, "opencode": openCode, "cursor-agent": cursor,
	"grok": {"\ue904", "Grok"}, "copilot": {"\uf4b8", "Copilot"}, "hermes": {"\ue90a", "Hermes"}, "kimi": {"\ue91d", "Kimi"},
	"qwen": {"\ue910", "Qwen"}, "devin": {"\ue918", "Devin"}, "muse": {"\ue91f", "Muse"}, "dsh": {"\ue911", "DeepSeek"}, "mcode": {"\ue912", "MiniMax"},
	"omarchy_voice": {"\ue900", "Omi"},
}

var interpreters = []string{"node", "bun", "deno", "python", "python3"}

// agent is which one is at work, so that what it asks of the person carries its own mark and name. This names it and proves
// nothing: any program can call itself claude.
var agent = sync.OnceValue(func() identity {
	parent := os.Getppid()
	for pid, up := parent, 0; pid > 1 && up < 64; up++ {
		proc := "/proc/" + strconv.Itoa(pid) + "/"
		comm, err := os.ReadFile(proc + "comm")
		if err != nil {
			break
		}
		name := strings.TrimSpace(string(comm))
		if slices.Contains(interpreters, name) {
			line, _ := os.ReadFile(proc + "cmdline")
			if argv := strings.Split(string(line), "\x00"); len(argv) > 2 && argv[1] == "-m" {
				name = argv[2]
			} else if len(argv) > 1 {
				name = filepath.Base(argv[1])
			}
		}
		if found, ok := agents[name]; ok {
			return found
		}
		stat, _ := os.ReadFile(proc + "stat")
		_, after, _ := strings.Cut(string(stat[strings.LastIndex(string(stat), ")")+1:]), " ")
		fields := strings.Fields(after)
		if len(fields) < 2 {
			break
		}
		pid, _ = strconv.Atoi(fields[1])
	}
	environ, _ := os.ReadFile("/proc/" + strconv.Itoa(parent) + "/environ")
	for entry := range strings.SplitSeq(string(environ), "\x00") {
		switch {
		case entry == "CLAUDECODE=1", strings.HasPrefix(entry, "AI_AGENT=claude-code"):
			return claude
		case entry == "ANTIGRAVITY_AGENT=1":
			return antigravity
		case entry == "OPENCODE=1":
			return openCode
		case entry == "CURSOR_AGENT=1":
			return cursor
		}
	}
	return identity{"\U000f06a9", "Agent"}
})

func notificationServer() string {
	said, _ := output(10*time.Second, "", "busctl", "--user", "call", "org.freedesktop.DBus", "/org/freedesktop/DBus",
		"org.freedesktop.DBus", "GetNameOwner", "s", "org.freedesktop.Notifications")
	return said
}

// requested puts a request to the person, with a button that shows the agent's workspace, for as long as it takes.
var requested = func(title, body, button string, meanwhile func() error) error {
	server := notificationServer()
	args := []string{"omarchy-notification-send", "-p", "--transient", "-u", "critical", "-g", agent().glyph,
		"--body-text", body, title, "--action", button, "omarchy-agent-computer"}
	if s := sessionID(); s != "" {
		args = append(args, "--desktop", s)
	}
	args = append(args, "show")
	id, err := output(10*time.Second, "", args...)
	if err != nil {
		return fail("Could not notify the person: %v", err)
	}
	// Two requests can have the same title, and a restarted shell reuses ids.
	dismiss := func() {
		if server != "" && server == notificationServer() {
			output(10*time.Second, "", "omarchy-shell", "-q", "notifications", "dismissId", id)
		}
	}
	defer dismiss()
	defer onEnd(dismiss)()
	return meanwhile()
}
