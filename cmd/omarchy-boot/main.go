// Command omarchy-boot is the multi-call binary for Omarchy's boot and security
// tooling: omarchy-boot-sync, omarchy-boot-switch, omarchy-luks-tpm2, and
// omarchy-security-secure-boot.
package main

import (
	"fmt"
	"os"
	"path/filepath"

	"omarchy-boot/boot"
	"omarchy-boot/luks"
)

func main() {
	os.Exit(dispatch(os.Args))
}

type dispatchHandlers struct {
	runSync       func([]string) int
	runSwitch     func([]string, []string) int
	runLuksTPM2   func([]string) int
	runSecureBoot func([]string) int
	executable    func() (string, error)
}

var defaultHandlers = dispatchHandlers{
	runSync:       boot.RunSync,
	runSwitch:     boot.RunSwitch,
	runLuksTPM2:   luks.RunLuksTPM2,
	runSecureBoot: luks.RunSecureBoot,
	executable:    os.Executable,
}

func switchSelfCmd(argv0 string, executable func() (string, error)) []string {
	if filepath.IsAbs(argv0) && filepath.Base(argv0) == "omarchy-boot-switch" {
		return []string{argv0}
	}
	exe := argv0
	if executable != nil {
		if resolved, err := executable(); err == nil && resolved != "" {
			exe = resolved
		}
	}
	if filepath.Base(exe) == "omarchy-boot-switch" {
		return []string{exe}
	}
	return []string{exe, "switch"}
}

func dispatch(args []string) int {
	return dispatchWith(args, defaultHandlers)
}

func dispatchWith(args []string, h dispatchHandlers) int {
	if len(args) == 0 {
		return usage()
	}
	switch filepath.Base(args[0]) {
	case "omarchy-boot-sync":
		return h.runSync(args[1:])
	case "omarchy-boot-switch":
		return h.runSwitch(args[1:], switchSelfCmd(args[0], h.executable))
	case "omarchy-luks-tpm2":
		return h.runLuksTPM2(args[1:])
	case "omarchy-security-secure-boot":
		return h.runSecureBoot(args[1:])
	}

	if len(args) < 2 {
		return usage()
	}
	switch args[1] {
	case "sync":
		return h.runSync(args[2:])
	case "switch":
		return h.runSwitch(args[2:], switchSelfCmd(args[0], h.executable))
	case "luks-tpm2":
		return h.runLuksTPM2(args[2:])
	case "secure-boot":
		return h.runSecureBoot(args[2:])
	default:
		return usage()
	}
}

func usage() int {
	fmt.Fprintln(os.Stderr, "Usage: omarchy-boot-core sync | switch | luks-tpm2 | secure-boot [args...]")
	return 2
}
