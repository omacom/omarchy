// omarchy-computer is how an agent sees and works this computer: omarchy agent browser and omarchy agent email.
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
	if len(os.Args) == 2 && os.Args[1] == "helper" { // which holds the browser, started by the first command that opens a page
		err := serve()
		saving.Wait()
		if err != nil {
			fmt.Fprintln(os.Stderr, err)
			os.Exit(1)
		}
		return
	}
	if len(os.Args) < 3 || os.Args[1] != "browser" && os.Args[1] != "email" {
		program := "browser"
		if len(os.Args) > 1 && os.Args[1] == "email" {
			program = "email"
		}
		fmt.Fprintln(os.Stderr, "Usage: omarchy agent "+program+" <verb> [args]")
		os.Exit(2)
	}
	name, args := os.Args[2], os.Args[3:]
	asJSON := slices.Contains(args, "--json")
	if os.Args[1] == "email" {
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
		if asJSON && f.details != nil {
			fmt.Fprintln(os.Stderr, plain(f.details))
		} else if !asJSON { // the message says the rest; candidates are what to choose from
			switch all := f.details["candidates"].(type) {
			case []control:
				for _, c := range all {
					fmt.Fprintln(os.Stderr, c.line())
				}
			case []object:
				for _, o := range all {
					fmt.Fprintln(os.Stderr, o["option"])
				}
			}
		}
		os.Exit(f.code)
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
