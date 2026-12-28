package main

import (
	"context"
	"encoding/json"
	"os/exec"
	"regexp"
	"strings"
	"time"
)

// The agent's own hidden workspace; nothing here ever brings it on screen.
const agentWorkspace = "special:agent"

// output is what a program says, or its complaint as the error. One that takes too long is ended.
func output(wait time.Duration, input string, args ...string) (string, error) {
	ctx, cancel := context.WithTimeout(context.Background(), wait)
	defer cancel()
	cmd := exec.CommandContext(ctx, args[0], args[1:]...)
	cmd.WaitDelay = time.Second
	cmd.Stdin = strings.NewReader(input)
	var said, complaint strings.Builder
	cmd.Stdout, cmd.Stderr = &said, &complaint
	err := cmd.Run()
	if err != nil && ctx.Err() != nil {
		err = ctx.Err()
	}
	if err != nil && strings.TrimSpace(complaint.String()) != "" {
		err = fail("%s", strings.TrimSpace(complaint.String()))
	}
	return strings.TrimSpace(said.String()), err
}

// showing is the monitors that show the agent's workspace.
func showing() map[string]bool {
	var monitors []struct {
		Name             string
		SpecialWorkspace struct{ Name string }
	}
	said, _ := output(5*time.Second, "", "hyprctl", "-j", "monitors")
	json.Unmarshal([]byte(said), &monitors)
	shown := map[string]bool{}
	for _, m := range monitors {
		if m.SpecialWorkspace.Name == agentWorkspace {
			shown[m.Name] = true
		}
	}
	return shown
}

var plainWord = regexp.MustCompile(`^[\w@%+=:,./-]+$`)

// shell is the words as one line that a shell reads back as they are.
func shell(words []string) string {
	quoted := make([]string, len(words))
	for i, word := range words {
		if quoted[i] = word; !plainWord.MatchString(word) {
			quoted[i] = "'" + strings.ReplaceAll(word, "'", `'"'"'`) + "'"
		}
	}
	return strings.Join(quoted, " ")
}

// launchHidden has Hyprland start a program on the agent's workspace, where its windows may not take focus when they ask
// for it. The command is a Lua long string, so no quoting in it needs escaping. Hyprland before 0.57 takes only the
// classic form.
var launchHidden = func(words []string) error {
	line, level := shell(words), ""
	for strings.Contains(line, "]"+level+"]") {
		level += "="
	}
	lua := "hl.dsp.exec_cmd([" + level + "[" + line + "]" + level + `], { workspace = "` + agentWorkspace + ` silent", focus_on_activate = false })`
	if said, err := output(5*time.Second, "", "hyprctl", "dispatch", lua); err == nil && said == "ok" {
		return nil
	}
	said, err := output(5*time.Second, "", "hyprctl", "dispatch", "exec", "[workspace "+agentWorkspace+" silent] "+line)
	if err == nil && said != "ok" {
		err = fail("%s", said)
	}
	if err != nil {
		return fail("Hyprland did not start the browser: %v", err)
	}
	return nil
}
