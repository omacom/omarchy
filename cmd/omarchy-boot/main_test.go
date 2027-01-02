package main

import (
	"errors"
	"slices"
	"testing"

	"omarchy-boot/luks"
)

func TestDispatchRouting(t *testing.T) {
	var called string
	var gotArgs []string
	var gotSelf []string

	reset := func() {
		called = ""
		gotArgs = nil
		gotSelf = nil
	}

	h := dispatchHandlers{
		runSync: func(args []string) int {
			called = "sync"
			gotArgs = args
			return 11
		},
		runSwitch: func(args []string, self []string) int {
			called = "switch"
			gotArgs = args
			gotSelf = self
			return 12
		},
		runLuksTPM2: func(args []string) int {
			called = "luks-tpm2"
			gotArgs = args
			return 13
		},
		runSecureBoot: func(args []string) int {
			called = "secure-boot"
			gotArgs = args
			return 14
		},
		executable: func() (string, error) {
			return "/home/dev/omarchy/bin/omarchy-boot-core", nil
		},
	}

	if code := dispatchWith(nil, h); code != 2 {
		t.Fatalf("empty args: got %d, want 2", code)
	}
	if code := dispatchWith([]string{"omarchy-boot-core"}, h); code != 2 {
		t.Fatalf("no subcommand: got %d, want 2", code)
	}
	if code := dispatchWith([]string{"omarchy-boot-core", "unknown"}, h); code != 2 {
		t.Fatalf("unknown subcommand: got %d, want 2", code)
	}

	cases := []struct {
		name     string
		args     []string
		wantCode int
		wantCall string
		wantArgs []string
		wantSelf []string
	}{
		{
			name:     "symlink sync",
			args:     []string{"/usr/bin/omarchy-boot-sync", "cmdline"},
			wantCode: 11, wantCall: "sync", wantArgs: []string{"cmdline"},
		},
		{
			name:     "subcommand sync",
			args:     []string{"omarchy-boot-core", "sync", "cmdline"},
			wantCode: 11, wantCall: "sync", wantArgs: []string{"cmdline"},
		},
		{
			name:     "symlink switch resolves executable",
			args:     []string{"omarchy-boot-switch", "--check"},
			wantCode: 12, wantCall: "switch", wantArgs: []string{"--check"},
			wantSelf: []string{"/home/dev/omarchy/bin/omarchy-boot-core", "switch"},
		},
		{
			name:     "subcommand switch resolves executable",
			args:     []string{"omarchy-boot-core", "switch", "--check"},
			wantCode: 12, wantCall: "switch", wantArgs: []string{"--check"},
			wantSelf: []string{"/home/dev/omarchy/bin/omarchy-boot-core", "switch"},
		},
		{
			name:     "symlink luks-tpm2",
			args:     []string{"/usr/bin/omarchy-luks-tpm2", "--active"},
			wantCode: 13, wantCall: "luks-tpm2", wantArgs: []string{"--active"},
		},
		{
			name:     "subcommand luks-tpm2",
			args:     []string{"omarchy-boot-core", "luks-tpm2", "--active"},
			wantCode: 13, wantCall: "luks-tpm2", wantArgs: []string{"--active"},
		},
		{
			name:     "symlink secure-boot",
			args:     []string{"/usr/bin/omarchy-security-secure-boot"},
			wantCode: 14, wantCall: "secure-boot", wantArgs: []string{},
		},
		{
			name:     "subcommand secure-boot",
			args:     []string{"omarchy-boot-core", "secure-boot"},
			wantCode: 14, wantCall: "secure-boot", wantArgs: []string{},
		},
	}

	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			reset()
			if code := dispatchWith(tc.args, h); code != tc.wantCode {
				t.Fatalf("code = %d, want %d", code, tc.wantCode)
			}
			if called != tc.wantCall || !slices.Equal(gotArgs, tc.wantArgs) {
				t.Fatalf("dispatched (%q, %v), want (%q, %v)", called, gotArgs, tc.wantCall, tc.wantArgs)
			}
			if tc.wantSelf != nil && !slices.Equal(gotSelf, tc.wantSelf) {
				t.Fatalf("selfCmd = %v, want %v", gotSelf, tc.wantSelf)
			}
		})
	}

	// switchSelfCmd falls back to argv0 when os.Executable fails and omits "switch" when exe is omarchy-boot-switch.
	if got := switchSelfCmd("omarchy-boot-core", func() (string, error) { return "", errors.New("boom") }); !slices.Equal(got, []string{"omarchy-boot-core", "switch"}) {
		t.Fatalf("fallback core selfCmd = %v", got)
	}
	if got := switchSelfCmd("/custom/omarchy-boot-switch", func() (string, error) { return "", errors.New("boom") }); !slices.Equal(got, []string{"/custom/omarchy-boot-switch"}) {
		t.Fatalf("fallback symlink selfCmd = %v", got)
	}
	if got := switchSelfCmd("ignored", func() (string, error) { return "/custom/omarchy-boot-switch", nil }); !slices.Equal(got, []string{"/custom/omarchy-boot-switch"}) {
		t.Fatalf("resolved switch binary selfCmd = %v", got)
	}
	// Absolute wrapper argv0 (passed via exec -a from bin/omarchy-boot-switch) is preserved over os.Executable.
	if got := switchSelfCmd("/home/dev/omarchy/bin/omarchy-boot-switch", func() (string, error) { return "/usr/bin/omarchy-boot-core", nil }); !slices.Equal(got, []string{"/home/dev/omarchy/bin/omarchy-boot-switch"}) {
		t.Fatalf("absolute wrapper argv0 selfCmd = %v", got)
	}

	// RunSecureBoot rejects unexpected flags without invoking host sudo/firmware.
	if code := luks.RunSecureBoot([]string{"--bogus"}); code != 2 {
		t.Fatalf("RunSecureBoot(--bogus) = %d, want 2", code)
	}
}
