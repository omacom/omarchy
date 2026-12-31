// omarchy-computer is how an agent sees and works this computer: omarchy agent computer, omarchy agent browser and omarchy agent
// email.
package main

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"slices"
	"strings"
)

func main() {
	program := ""
	if len(os.Args) > 1 {
		program = os.Args[1]
	}
	// These run by themselves: what holds the browser, started by the first command that opens a page, what keeps the
	// agent's own desktop, started inside it, and the supervisor that keeps a desktop alive across short agent restarts.
	if program == "supervise" {
		err := runSupervise(os.Args[2:])
		if err != nil {
			fmt.Fprintln(os.Stderr, err)
			os.Exit(1)
		}
		return
	}
	if by := map[string]func() error{"helper": serve, "desktop": runDesktop}[program]; by != nil {
		err := by()
		saving.Wait()
		if err != nil {
			fmt.Fprintln(os.Stderr, err)
			os.Exit(1)
		}
		return
	}
	if len(os.Args) < 3 || !slices.Contains([]string{"computer", "browser", "email"}, program) {
		if program != "email" && program != "browser" {
			program = "computer"
		}
		fmt.Fprintln(os.Stderr, "Usage: omarchy agent "+program+" <verb> [args]")
		os.Exit(2)
	}
	rest := os.Args[2:]
	if program == "computer" || program == "browser" {
		var desktop string
		var set bool
		var err error
		rest, desktop, set, err = stripDesktopFlag(rest)
		if err != nil {
			finish(nil, "", err, false)
		}
		if set {
			os.Setenv("OMARCHY_AGENT_SESSION", desktop)
		}
	}
	if len(rest) == 0 {
		fmt.Fprintln(os.Stderr, "Usage: omarchy agent "+program+" <verb> [args]")
		os.Exit(2)
	}
	name, args := rest[0], rest[1:]
	asJSON := wantsJSON(map[string]map[string]*verb{"computer": desktopVerbs, "browser": browserVerbs, "email": emailVerbs}[program], name, args)
	if program == "computer" {
		d, err := computer(name, args)
		if err == nil && d == nil { // it told all as it went
			return
		}
		if err != nil {
			d = &done{}
		}
		finish(d.told, d.text, err, asJSON)
		if d.outcome != nil && !d.outcome.Done {
			os.Exit(1)
		}
		return
	}
	if program == "email" {
		told, said, err := email(name, args)
		if help := asksHelp(""); err != nil && asJSON && !errors.As(err, &help) {
			fmt.Println(plain(object{"error": err.Error()}))
			os.Exit(failed(err).code)
		}
		finish(told, said, err, asJSON)
		return
	}
	r, err := (&caller{}).browser(name, args)
	if err != nil {
		finish(nil, "", err, asJSON)
	}
	switch {
	case r.Outcome != nil:
		finish(r.Outcome, r.render(name), nil, asJSON)
		if !r.Outcome.Done {
			os.Exit(1)
		}
	case r.Answered != "":
		finish(object{"dialog": r.Answered, "message": r.Message, "page": r.Then}, r.render(name), nil, asJSON)
	default:
		finish(r, r.render(name), nil, asJSON)
	}
}

// finish tells what a command came to: short lines on stdout, or JSON, or a reason on stderr and its exit status. 0 is done,
// 1 failed, 2 bad arguments, and 3 where nothing matched, or several things did.
func finish(told any, said string, err error, asJSON bool) {
	if help := asksHelp(""); errors.As(err, &help) {
		fmt.Println(string(help))
		os.Exit(0)
	}
	if err != nil {
		f := failed(err)
		fmt.Fprintln(os.Stderr, f.message)
		if f.partly != "" && !asJSON {
			fmt.Fprintln(os.Stderr, f.partly)
		}
		if asJSON && f.details != nil {
			fmt.Fprintln(os.Stderr, plain(f.details))
		} else if !asJSON { // the message says the rest; candidates are what to choose from
			switch all := f.details["candidates"].(type) {
			case []control:
				for _, c := range all {
					fmt.Fprintln(os.Stderr, c.line())
				}
			case []*element:
				for _, e := range all {
					fmt.Fprintln(os.Stderr, "  "+e.line(false, true))
				}
			case []object: // options, or windows
				for _, o := range all {
					if o["address"] != nil {
						fmt.Fprintf(os.Stderr, "  %s %s %s\n", o["address"], o["class"], quoted(o["title"].(string)))
					} else {
						fmt.Fprintln(os.Stderr, o["option"])
					}
				}
			}
		}
		os.Exit(f.code)
	}
	if conversing {
		return
	}
	if !asJSON {
		fmt.Println(said)
	} else if out := []byte(plain(told)); isTerminal(os.Stdout) {
		var laid strings.Builder
		encoder := json.NewEncoder(&laid)
		encoder.SetEscapeHTML(false)
		encoder.SetIndent("", "  ")
		encoder.Encode(json.RawMessage(out))
		fmt.Print(laid.String())
	} else {
		fmt.Println(string(out))
	}
}
