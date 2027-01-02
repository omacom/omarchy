// Command omarchy-passkeys manages TPM-backed passkeys for Omarchy. When
// invoked as omarchy-passkeysd or with "serve", it runs the system daemon.
package main

import (
	"log/slog"
	"os"
	"path/filepath"
)

var version = "dev"

func main() {
	if filepath.Base(os.Args[0]) == "omarchy-passkeysd" {
		if err := runDaemon(os.Args[1:]); err != nil {
			slog.Error("omarchy-passkeysd stopped", "err", err)
			os.Exit(1)
		}
		return
	}
	os.Exit(runCLI(os.Args[1:], defaultCLIEnv()))
}
