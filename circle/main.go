// Circle keeps a person's machines in touch: who they are, how to reach them, and which
// SSH keys they let in.
package main

import (
	_ "embed"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"strings"
)

//go:embed usage.txt
var usageText string

// usageError is a mistake on the command line. An empty one shows how it's done.
type usageError string

func (e usageError) Error() string { return string(e) }

func usage(name string) string {
	_, text, _ := strings.Cut("\n"+usageText, "\n== "+name+"\n")
	text, _, _ = strings.Cut(text, "\n== ")
	return strings.TrimSpace(text)
}

func main() {
	os.Setenv("LC_ALL", "C") // to understand what ssh says
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "This is the inside of omarchy circle.")
		os.Exit(2)
	}
	name, args := os.Args[1], os.Args[2:]
	if text := usage(name); text != "" && len(args) > 0 && (args[0] == "-h" || args[0] == "--help") {
		fmt.Println(text)
		return
	}
	err := run(name, args)
	var wrong usageError
	if errors.As(err, &wrong) {
		if wrong != "" {
			fmt.Fprintf(os.Stderr, "omarchy-circle-%s: %s\n", name, wrong)
		} else {
			fmt.Fprintln(os.Stderr, usage(name))
		}
		os.Exit(2)
	} else if err != nil {
		if err.Error() != "" {
			fmt.Fprintf(os.Stderr, "omarchy-circle-%s: %v\n", name, err)
		}
		os.Exit(1)
	}
}

func run(name string, args []string) error {
	switch name {
	case "add":
		return add(args)
	case "remove":
		return remove(args)
	case "leave":
		return leave(args)
	case "rename":
		return rename(args)
	case "rekey":
		return rekey(args)
	case "refresh":
		return runRefresh(args)
	case "peers":
		return peers()
	case "status":
		return status(args)
	case "discover":
		return discover()

	// For the parts that aren't in here.
	case "ensure":
		_, err := store.read()
		return err
	case "ssh-config":
		return store.locked(store.writeSSHConfig)
	case "share":
		return share(args)
	}
	return usageError("no such command.")
}

func runRefresh(args []string) error {
	quiet, merge := false, false
	for ; len(args) > 0; args = args[1:] {
		switch {
		case args[0] == "--quiet" || args[0] == "-q":
			quiet = true
		case args[0] == "--merge":
			merge = true
		default:
			return usageError("unknown option '" + args[0] + "'. Try --help.")
		}
	}
	if merge {
		return answerMerge()
	}
	_, err := refresh(quiet, "")
	return err
}

// share tells the other machines something for a plugin, like this one's Syncthing ID. It
// goes with the next refresh.
func share(args []string) error {
	if len(args) != 2 {
		return usageError("give a name and a value.")
	}
	value, _ := json.Marshal(args[1])
	return store.edit(func(c *Circle) {
		c.Self.Shared[args[0]] = value
		c.Self.UpdatedAt = max(now(), c.Self.UpdatedAt+1)
	})
}
