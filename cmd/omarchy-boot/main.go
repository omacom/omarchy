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

func dispatch(args []string) int {
	if len(args) == 0 {
		return usage()
	}
	switch filepath.Base(args[0]) {
	case "omarchy-boot-sync":
		return boot.RunSync(args[1:])
	case "omarchy-boot-switch":
		return boot.RunSwitch(args[1:], []string{args[0]})
	case "omarchy-luks-tpm2":
		return luks.RunLuksTPM2(args[1:])
	case "omarchy-security-secure-boot":
		return luks.RunSecureBoot(args[1:])
	}

	if len(args) < 2 {
		return usage()
	}
	switch args[1] {
	case "sync":
		return boot.RunSync(args[2:])
	case "switch":
		return boot.RunSwitch(args[2:], []string{args[0], "switch"})
	case "luks-tpm2":
		return luks.RunLuksTPM2(args[2:])
	case "secure-boot":
		return luks.RunSecureBoot(args[2:])
	default:
		return usage()
	}
}

func usage() int {
	fmt.Fprintln(os.Stderr, "Usage: omarchy-boot-core sync | switch | luks-tpm2 | secure-boot [args...]")
	return 2
}
