package main

import (
	"fmt"
	"os"
	"path/filepath"
	"strings"

	"omarchy-agents/accounts"
	"omarchy-agents/usage"
)

func main() {
	os.Exit(run(os.Args))
}

func run(argv []string) int {
	if len(argv) == 0 {
		printHelp()
		return 1
	}
	base := filepath.Base(argv[0])
	args := argv[1:]

	switch base {
	case "omarchy-agent-usage-update":
		return usage.RunUpdate(args, accounts.RunState)
	case "omarchy-agent-account-state":
		return accounts.RunState(args)
	case "omarchy-agent-account-transfer":
		return accounts.RunTransfer(args)
	}

	if strings.HasPrefix(base, "omarchy-agent-usage-") {
		agent := strings.TrimPrefix(base, "omarchy-agent-usage-")
		return usage.RunCollect(agent, args)
	}

	if len(args) == 0 {
		printHelp()
		return 1
	}

	switch args[0] {
	case "-h", "--help", "help":
		printHelp()
		return 0
	case "usage":
		return runUsageSubcommand(args[1:])
	case "account":
		return runAccountSubcommand(args[1:])
	default:
		fmt.Fprintf(os.Stderr, "omarchy-agents: unknown command %q\n", args[0])
		printHelp()
		return 1
	}
}

func runUsageSubcommand(args []string) int {
	if len(args) == 0 {
		fmt.Fprintln(os.Stderr, "Usage: omarchy-agents usage <update|collect> [args...]")
		return 1
	}
	switch args[0] {
	case "update":
		return usage.RunUpdate(args[1:], accounts.RunState)
	case "collect":
		if len(args) < 2 {
			fmt.Fprintln(os.Stderr, "Usage: omarchy-agents usage collect <agent> [--refresh] [--force] [--limits-only]")
			return 1
		}
		return usage.RunCollect(args[1], args[2:])
	case "list":
		for _, name := range usage.AgentNames {
			fmt.Println(name)
		}
		return 0
	default:
		fmt.Fprintf(os.Stderr, "omarchy-agents usage: unknown subcommand %q\n", args[0])
		return 1
	}
}

func runAccountSubcommand(args []string) int {
	if len(args) == 0 {
		fmt.Fprintln(os.Stderr, "Usage: omarchy-agents account <state|transfer> [args...]")
		return 1
	}
	switch args[0] {
	case "state":
		return accounts.RunState(args[1:])
	case "transfer":
		return accounts.RunTransfer(args[1:])
	default:
		fmt.Fprintf(os.Stderr, "omarchy-agents account: unknown subcommand %q\n", args[0])
		return 1
	}
}

func printHelp() {
	fmt.Fprintln(os.Stderr, `Usage:
  omarchy-agents usage update [--refresh] [--force] [--limits-only] [--except <agent>] [agent...]
  omarchy-agents usage collect <agent> [--refresh] [--force] [--limits-only]
  omarchy-agents usage list
  omarchy-agents account state <command> [args...]
  omarchy-agents account transfer <command> [args...]

Symlink entrypoints:
  omarchy-agent-usage-update
  omarchy-agent-usage-<agent>
  omarchy-agent-account-state
  omarchy-agent-account-transfer`)
}
