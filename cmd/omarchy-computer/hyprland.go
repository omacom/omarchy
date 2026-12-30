package main

import (
	"context"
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
	} else if err != nil && strings.TrimSpace(complaint.String()) != "" {
		err = fail("%s", strings.TrimSpace(complaint.String()))
	}
	return strings.TrimSpace(said.String()), err
}

// showing is the monitors that show the agent's workspace.
func showing() map[string]bool {
	all, _ := monitors()
	shown := map[string]bool{}
	for _, m := range all {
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

// launchHidden has Hyprland start a program on the agent's workspace, where its windows may not take focus when they ask for it.
var launchHidden = func(words []string) error { return execute(words, true) }
