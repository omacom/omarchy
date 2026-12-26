package main

import (
	"os"
	"path/filepath"
	"testing"
)

func TestDispatchRouting(t *testing.T) {
	if code := dispatch(nil); code != 2 {
		t.Fatalf("empty args: got %d, want 2", code)
	}
	if code := dispatch([]string{"omarchy-boot"}); code != 2 {
		t.Fatalf("no subcommand: got %d, want 2", code)
	}
	if code := dispatch([]string{"omarchy-boot", "unknown"}); code != 2 {
		t.Fatalf("unknown subcommand: got %d, want 2", code)
	}

	// Verify symlink dispatch and subcommand dispatch reach boot.RunSync (cmdline subcommand).
	tmp := t.TempDir()
	os.MkdirAll(filepath.Join(tmp, "etc/kernel"), 0o755)
	os.WriteFile(filepath.Join(tmp, "etc/kernel/cmdline"), []byte("root=UUID=abc rw\n"), 0o644)
	t.Setenv("OMARCHY_BOOT_ESP", tmp)
	t.Setenv("OMARCHY_BOOT_CMDLINE_ROOT", tmp)
	t.Setenv("OMARCHY_BOOT_CMDLINE_DEFAULTS", "/dev/null")

	if code := dispatch([]string{"/usr/bin/omarchy-boot-sync", "cmdline"}); code != 0 {
		t.Fatalf("symlink omarchy-boot-sync cmdline: got %d, want 0", code)
	}
	if code := dispatch([]string{"omarchy-boot", "sync", "cmdline"}); code != 0 {
		t.Fatalf("subcommand sync cmdline: got %d, want 0", code)
	}
	// Verify switch usage returns 2 via both symlink and subcommand.
	if code := dispatch([]string{"/usr/bin/omarchy-boot-switch", "--bogus"}); code != 2 {
		t.Fatalf("symlink omarchy-boot-switch --bogus: got %d, want 2", code)
	}
	if code := dispatch([]string{"omarchy-boot", "switch", "--bogus"}); code != 2 {
		t.Fatalf("subcommand switch --bogus: got %d, want 2", code)
	}
	// Verify luks-tpm2 and secure-boot dispatch via both symlink and subcommand.
	if code := dispatch([]string{"/usr/bin/omarchy-luks-tpm2", "--bogus"}); code == 0 {
		t.Fatalf("symlink omarchy-luks-tpm2 --bogus unexpectedly succeeded")
	}
	if code := dispatch([]string{"omarchy-boot", "luks-tpm2", "--bogus"}); code == 0 {
		t.Fatalf("subcommand luks-tpm2 --bogus unexpectedly succeeded")
	}
	if code := dispatch([]string{"/usr/bin/omarchy-security-secure-boot", "--bogus"}); code == 0 {
		t.Fatalf("symlink omarchy-security-secure-boot --bogus unexpectedly succeeded")
	}
	if code := dispatch([]string{"omarchy-boot", "secure-boot", "--bogus"}); code == 0 {
		t.Fatalf("subcommand secure-boot --bogus unexpectedly succeeded")
	}
}
