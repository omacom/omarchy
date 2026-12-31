package main

import (
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
)

// sessionVars maps each supported coding agent's process comm name to the environment variable holding its session ID.
var sessionVars = map[string]string{
	"claude":   "CLAUDE_CODE_SESSION_ID",
	"codex":    "CODEX_THREAD_ID",
	"opencode": "OPENCODE_SESSION_ID",
	"pi":       "PI_SESSION_ID",
}

// sessionOrder fixes the lookup order when scanning inherited environment variables after a parent agent has detached.
var sessionOrder = []string{"claude", "codex", "opencode", "pi"}

// detectSessionAgent returns the nearest coding agent ancestor's name and PID, since one agent started by another
// inherits the outer agent's session variable too.
func detectSessionAgent() (string, int) {
	pid := os.Getppid()
	for hops := 0; pid > 1 && hops < 64; hops++ {
		proc := "/proc/" + strconv.Itoa(pid) + "/"
		comm, err := os.ReadFile(proc + "comm")
		if err != nil {
			break
		}
		name := strings.TrimSpace(string(comm))
		if _, ok := sessionVars[name]; ok {
			return name, pid
		}
		stat, err := os.ReadFile(proc + "stat")
		if err != nil {
			break
		}
		closeIdx := strings.LastIndexByte(string(stat), ')')
		if closeIdx < 0 || closeIdx+2 >= len(stat) {
			break
		}
		fields := strings.Fields(string(stat[closeIdx+2:]))
		if len(fields) < 2 {
			break
		}
		next, err := strconv.Atoi(fields[1])
		if err != nil || next <= 1 {
			break
		}
		pid = next
	}
	return "", 0
}

// sanitizeSession keeps only ASCII alphanumerics and dashes, capped at 28 bytes (room for a Claude subagent suffix).
func sanitizeSession(raw string) string {
	var b strings.Builder
	for _, r := range raw {
		if (r >= 'a' && r <= 'z') || (r >= 'A' && r <= 'Z') || (r >= '0' && r <= '9') || r == '-' {
			b.WriteRune(r)
			if b.Len() >= 28 {
				break
			}
		}
	}
	return strings.Trim(b.String(), "-")
}

// sessionID identifies which agent desktop and browser this command belongs to, or "" for a person at a terminal.
func sessionID() string {
	if named, ok := os.LookupEnv("OMARCHY_AGENT_SESSION"); ok {
		return sanitizeSession(named)
	}
	name, pid := detectSessionAgent()
	if name == "" {
		for _, candidate := range sessionOrder {
			if os.Getenv(sessionVars[candidate]) != "" {
				name = candidate
				break
			}
		}
	}
	if name == "" {
		return ""
	}
	id := os.Getenv(sessionVars[name])
	if id == "" && pid > 0 {
		id = strconv.Itoa(pid)
	}
	if id == "" {
		return ""
	}
	raw := name + "-" + id
	if len(raw) > 20 {
		raw = raw[:20]
	}
	return sanitizeSession(raw)
}

// agentWorkspace is the calling agent's own hidden workspace on the host compositor.
func agentWorkspace() string {
	if s := sessionID(); s != "" {
		return "special:agent-" + s
	}
	return "special:agent"
}

// hostRuntimeDir is the person's XDG_RUNTIME_DIR, preserved across nested agent desktops.
func hostRuntimeDir() string {
	if dir := os.Getenv("OMARCHY_AGENT_RUNTIME"); dir != "" {
		return dir
	}
	if dir := os.Getenv("XDG_RUNTIME_DIR"); dir != "" {
		return dir
	}
	return "/tmp/omarchy-" + strconv.Itoa(os.Getuid())
}

// ownGroup returns the systemd-run prefix that places a long-lived child (a nested desktop or browser helper) in a
// systemd user scope of its own, so ending an agent's cgroup does not kill it. Empty where no user manager is running.
func ownGroup(extra ...string) []string {
	if !exists(filepath.Join(hostRuntimeDir(), "systemd", "private")) {
		return nil
	}
	if _, err := exec.LookPath("systemd-run"); err != nil {
		return nil
	}
	cmd := []string{"systemd-run", "--user", "--scope", "--quiet", "--collect", "--expand-environment=no", "--slice=app-omarchyagents.slice"}
	cmd = append(cmd, extra...)
	return append(cmd, "--")
}

// stripDesktopFlag removes a leading or option-position `--desktop <name>` (or `--desktop=<name>`) before `--` and
// returns the remaining arguments and the chosen desktop name.
func stripDesktopFlag(args []string) ([]string, string, bool, error) {
	var out []string
	var desktop string
	var set bool
	for i := 0; i < len(args); i++ {
		arg := args[i]
		if arg == "--" {
			out = append(out, args[i:]...)
			break
		}
		if arg == "--desktop" {
			if i+1 >= len(args) {
				return nil, "", false, usage("--desktop needs a name")
			}
			desktop = args[i+1]
			set = true
			i++
			continue
		}
		if strings.HasPrefix(arg, "--desktop=") {
			desktop = strings.TrimPrefix(arg, "--desktop=")
			set = true
			continue
		}
		out = append(out, arg)
	}
	return out, desktop, set, nil
}
