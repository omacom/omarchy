package boot

import (
	"bytes"
	"errors"
	"io"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"testing"
	"time"
)

func TestRestoreStageAndCancelCrashOrdering(t *testing.T) {
	parseKV := func(path string) map[string]string {
		raw, err := os.ReadFile(path)
		if err != nil {
			return nil
		}
		out := map[string]string{}
		for line := range strings.Lines(string(raw)) {
			if k, v, ok := strings.Cut(strings.TrimSuffix(line, "\n"), "="); ok {
				out[k] = v
			}
		}
		return out
	}

	readProfileID := func(path string) string {
		raw, _ := os.ReadFile(path)
		for line := range strings.Lines(string(raw)) {
			if id, ok := strings.CutPrefix(strings.TrimSpace(line), "ID="); ok {
				return id
			}
		}
		return ""
	}

	scanUKIs := func(esp string) map[string]bool {
		out := map[string]bool{}
		matches, _ := filepath.Glob(filepath.Join(esp, "EFI/Linux/*.efi"))
		for _, p := range matches {
			raw, err := os.ReadFile(p)
			if err != nil {
				continue
			}
			base := filepath.Base(p)
			i := 0
			for line := range strings.Lines(string(raw)) {
				if pid := strings.TrimSpace(line); pid != "" {
					if i == 0 {
						out[base] = true
					} else {
						out[base+"@"+pid] = true
					}
					i++
				}
			}
		}
		return out
	}

	type sagaHarness struct {
		*Syncer
		journal            string
		restoreDir         string
		stderr             *bytes.Buffer
		durableJournal     map[string]string
		durableBoot        map[string]bool
		subvols            map[string]string
		oneshot            string
		failUKIAt          int
		ukiBuilds          int
		failBootctlSet     bool
		failBootctlClear   bool
		failBtrfsDelete    bool
		failArchiveDirSync bool
		failSameImageWrite bool
	}

	newHarness := func(t *testing.T, crossKernel bool) *sagaHarness {
		t.Helper()
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		sleepDir := filepath.Join(tmp, "sleep.conf.d")
		efivars := filepath.Join(tmp, "efivars")

		for _, d := range []string{
			filepath.Join(store, "images/live"),
			filepath.Join(store, "current"),
			filepath.Join(store, "restore"),
			filepath.Join(top, "@/etc/systemd/sleep.conf.d"),
			filepath.Join(top, "@/usr/lib/modules/7.2"),
			filepath.Join(esp, "EFI/Linux"),
			sleepDir,
			efivars,
		} {
			os.MkdirAll(d, 0o755)
		}

		mid := filepath.Join(tmp, "machine-id")
		os.WriteFile(mid, []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k-live"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i-live"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
		KVSet(filepath.Join(store, "state"), "phase", "active")
		KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")
		KVSet(filepath.Join(store, "state"), "signing", "off")

		snapImg, snapKver := "live", "7.2"
		if crossKernel {
			snapImg, snapKver = "old", "7.1"
			os.MkdirAll(filepath.Join(store, "images/old"), 0o755)
			os.WriteFile(filepath.Join(store, "images/old/vmlinuz"), []byte("k-old"), 0o644)
			os.WriteFile(filepath.Join(store, "images/old/initramfs.img"), []byte("i-old"), 0o644)
			os.WriteFile(filepath.Join(store, "images/old/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.1\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		}
		os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/usr/lib/modules", snapKver), 0o755)
		os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte(snapImg+"\n"), 0o644)

		h := &sagaHarness{
			journal:     filepath.Join(store, "restore/journal"),
			restoreDir:  filepath.Join(store, "restore"),
			stderr:      &bytes.Buffer{},
			durableBoot: map[string]bool{},
			subvols:     map[string]string{"@": "uuid-root"},
		}

		assertCrashSafe := func(step string) {
			t.Helper()
			if h.oneshot != "" && !h.durableBoot[h.oneshot] {
				t.Fatalf("[%s] LoaderEntryOneShot=%q points to unflushed $BOOT (durable=%v)", step, h.oneshot, h.durableBoot)
			}
			j := h.durableJournal
			if j == nil {
				return
			}
			if st := j["STATE"]; st == "pending" || st == "swapping" {
				if gotUUID, ok := h.subvols[j["STAGED"]]; !ok || gotUUID != j["STAGED_UUID"] {
					t.Fatalf("[%s] STATE=%s durable while staged subvolume %q missing/mismatched (subvols=%v)", step, st, j["STAGED"], h.subvols)
				}
				if j["ONESHOT"] == "" || !h.durableBoot[j["ONESHOT"]] {
					t.Fatalf("[%s] STATE=%s durable with unflushed/empty ONESHOT=%q (durableBoot=%v)", step, st, j["ONESHOT"], h.durableBoot)
				}
				if j["SAME_IMAGE"] == "1" {
					if h.oneshot == "" || !strings.Contains(h.oneshot, "-"+j["IMAGE"]+".efi@omarchy-restore") {
						t.Fatalf("[%s] SAME_IMAGE=1 durable while LoaderEntryOneShot=%q does not boot IMAGE=%q", step, h.oneshot, j["IMAGE"])
					}
				}
			}
		}

		origSyncPath := syncPath
		syncPath = func(p string) error {
			if p == h.restoreDir {
				if h.failArchiveDirSync && !FileExists(h.journal) {
					return errors.New("simulated archive dir fsync failure")
				}
				if h.failSameImageWrite {
					if cur := parseKV(h.journal); cur != nil && cur["SAME_IMAGE"] == "1" {
						h.failSameImageWrite = false
						return errors.New("simulated SAME_IMAGE fsync failure")
					}
				}
			}
			if err := origSyncPath(p); err != nil {
				return err
			}
			if p == h.restoreDir {
				h.durableJournal = parseKV(h.journal)
				assertCrashSafe("syncPath restore")
			}
			return nil
		}
		t.Cleanup(func() { syncPath = origSyncPath })

		h.Syncer = &Syncer{
			Store:         store,
			ESP:           esp,
			Boot:          esp,
			Top:           top,
			MachineIDFile: mid,
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    efivars,
			SleepConfDir:  sleepDir,
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        io.Discard,
			Stderr:        h.stderr,
			Runner: &fakeRunner{
				now: time.Date(2026, 4, 10, 12, 0, 0, 0, time.UTC),
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "btrfs":
						switch {
						case slices.Contains(args, "list"):
							return CmdResult{}
						case slices.Contains(args, "snapshot"):
							dst := args[len(args)-1]
							os.MkdirAll(dst, 0o755)
							h.subvols[filepath.Base(dst)] = "uuid-staged"
							assertCrashSafe("btrfs snapshot")
						case slices.Contains(args, "show"):
							if base := filepath.Base(args[len(args)-1]); h.subvols[base] != "" {
								return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: " + h.subvols[base] + "\n"}
							}
						case slices.Contains(args, "delete"):
							if h.failBtrfsDelete {
								return CmdResult{ExitCode: 1}
							}
							dst := args[len(args)-1]
							_ = os.RemoveAll(dst)
							delete(h.subvols, filepath.Base(dst))
							assertCrashSafe("btrfs delete")
						}
					case "ukify":
						var out string
						var pids []string
						for _, a := range args {
							switch {
							case strings.HasPrefix(a, "--output="):
								out = strings.TrimPrefix(a, "--output=")
							case strings.HasPrefix(a, "--profile=@"):
								if id := readProfileID(strings.TrimPrefix(a, "--profile=@")); id != "" {
									pids = append(pids, id)
								}
							case strings.HasPrefix(a, "--join-profile="):
								if raw, err := os.ReadFile(strings.TrimPrefix(a, "--join-profile=")); err == nil {
									for line := range strings.Lines(string(raw)) {
										if pid := strings.TrimSpace(line); pid != "" {
											pids = append(pids, pid)
										}
									}
								}
							}
						}
						if strings.HasSuffix(out, "/uki.efi") {
							h.ukiBuilds++
							if h.failUKIAt > 0 && h.ukiBuilds == h.failUKIAt {
								return CmdResult{ExitCode: 1, Err: errors.New("ukify failed")}
							}
						}
						if out != "" {
							os.WriteFile(out, []byte(strings.Join(pids, "\n")+"\n"), 0o644)
						}
					case "sync":
						if slices.Contains(args, esp) {
							h.durableBoot = scanUKIs(esp)
							assertCrashSafe("sync $BOOT")
						}
					case "bootctl":
						if len(args) >= 2 && args[0] == "set-oneshot" {
							if args[1] != "" && h.failBootctlSet {
								return CmdResult{ExitCode: 1}
							}
							if args[1] == "" && h.failBootctlClear {
								return CmdResult{ExitCode: 1}
							}
							h.oneshot = args[1]
							writeEFIVar(t, efivars, "LoaderEntryOneShot", args[1])
							assertCrashSafe("bootctl set-oneshot " + args[1])
						}
					case "lsinitcpio":
						return CmdResult{Stdout: "hooks/omarchy-restore\n"}
					case "df":
						return CmdResult{Stdout: "Avail\n1073741824\n"}
					case "pacman":
						return CmdResult{Stdout: "owned\n"}
					}
					return CmdResult{}
				},
			},
		}
		return h
	}

	t.Run("stage and cancel satisfy crash invariants and dual-root hibernation block", func(t *testing.T) {
		for _, cross := range []bool{false, true} {
			h := newHarness(t, cross)
			if err := h.CmdRestoreStage([]string{"5"}); err != nil {
				t.Fatalf("CmdRestoreStage(cross=%v) failed: %v", cross, err)
			}
			for _, p := range []string{
				filepath.Join(h.SleepConfDir, "90-omarchy-restore-pending.conf"),
				filepath.Join(h.Top, "@/etc/systemd/sleep.conf.d", "90-omarchy-restore-pending.conf"),
			} {
				if !IsRegularFile(p) {
					t.Fatalf("missing hibernation block %s", p)
				}
			}
			wantSame := "1"
			if cross {
				wantSame = ""
			}
			if got, _ := KVGet(h.journal, "SAME_IMAGE"); got != wantSame {
				t.Fatalf("SAME_IMAGE(cross=%v) = %q, want %q", cross, got, wantSame)
			}
			if err := h.CmdRestoreCancel(); err != nil {
				t.Fatalf("CmdRestoreCancel(cross=%v) failed: %v", cross, err)
			}
			if !IsRegularFile(filepath.Join(h.restoreDir, "cancelled-20260410120000")) {
				t.Fatalf("expected archived cancelled journal (cross=%v)", cross)
			}
		}
	})

	t.Run("stage failure rolls back journal, staged subvolume, hibernation block, and oneshot", func(t *testing.T) {
		for _, tc := range []struct {
			name    string
			cross   bool
			wantErr string
			setup   func(*sagaHarness)
		}{
			{"mid-sync ukify failure", true, "ukify", func(h *sagaHarness) { h.failUKIAt = 2 }},
			{"bootctl non-zero exit", false, "bootctl set-oneshot", func(h *sagaHarness) { h.failBootctlSet = true }},
			{"SAME_IMAGE write failure after arming", false, "simulated SAME_IMAGE fsync failure", func(h *sagaHarness) { h.failSameImageWrite = true }},
		} {
			t.Run(tc.name, func(t *testing.T) {
				h := newHarness(t, tc.cross)
				tc.setup(h)
				if err := h.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), tc.wantErr) {
					t.Fatalf("CmdRestoreStage err = %v, want substring %q", err, tc.wantErr)
				}
				if h.ukiBuilds == 0 {
					t.Fatal("expected CmdSync to run before rollback")
				}
				if FileExists(h.journal) {
					t.Fatal("restore journal should be removed after rollback")
				}
				if IsDir(filepath.Join(h.Top, "@restore-20260410120000")) {
					t.Fatal("staged subvolume should be deleted after rollback")
				}
				if h.oneshot != "" {
					t.Fatalf("LoaderEntryOneShot = %q after rollback, want cleared", h.oneshot)
				}
				if FileExists(filepath.Join(h.SleepConfDir, "90-omarchy-restore-pending.conf")) ||
					FileExists(filepath.Join(h.Top, "@/etc/systemd/sleep.conf.d", "90-omarchy-restore-pending.conf")) {
					t.Fatal("hibernation block should be removed after rollback")
				}
			})
		}
	})

	t.Run("stage rollback keeps STATE=cancelling for retry when btrfs delete fails", func(t *testing.T) {
		h := newHarness(t, false)
		h.failBootctlSet = true
		h.failBtrfsDelete = true
		if err := h.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), "bootctl set-oneshot") {
			t.Fatalf("CmdRestoreStage err = %v, want bootctl set-oneshot error", err)
		}
		if st, _ := KVGet(h.journal, "STATE"); st != "cancelling" {
			t.Fatalf("STATE after failed rollback delete = %q, want cancelling", st)
		}
		if !strings.Contains(h.stderr.String(), "could not delete staged root") {
			t.Fatalf("expected rollback delete warning on stderr, got %q", h.stderr.String())
		}
		if !IsDir(filepath.Join(h.Top, "@restore-20260410120000")) {
			t.Fatal("staged subvolume should remain tracked until deletion succeeds")
		}

		h.failBtrfsDelete = false
		if err := h.CmdRestoreCancel(); err != nil {
			t.Fatalf("CmdRestoreCancel retry failed: %v", err)
		}
		if !IsRegularFile(filepath.Join(h.restoreDir, "cancelled-20260410120000")) {
			t.Fatal("expected archived cancelled journal after retry")
		}
		if IsDir(filepath.Join(h.Top, "@restore-20260410120000")) {
			t.Fatal("staged subvolume should be deleted after retry")
		}
	})

	t.Run("cancel retries from cancelling on btrfs delete failure, warns on bootctl failure, and surfaces dir fsync error", func(t *testing.T) {
		h := newHarness(t, false)
		if err := h.CmdRestoreStage([]string{"5"}); err != nil {
			t.Fatalf("CmdRestoreStage failed: %v", err)
		}
		h.failBtrfsDelete = true
		h.failBootctlClear = true
		if err := h.CmdRestoreCancel(); err == nil {
			t.Fatal("expected CmdRestoreCancel to fail when btrfs delete exits non-zero")
		}
		if st, _ := KVGet(h.journal, "STATE"); st != "cancelling" {
			t.Fatalf("STATE after failed delete = %q, want cancelling", st)
		}
		if !strings.Contains(h.stderr.String(), "could not clear LoaderEntryOneShot") {
			t.Fatalf("expected bootctl warning on stderr, got %q", h.stderr.String())
		}

		// Retry succeeds after btrfs delete works, but surfaces restore-dir fsync failure.
		h.failBtrfsDelete = false
		h.failBootctlClear = false
		h.failArchiveDirSync = true
		if err := h.CmdRestoreCancel(); err == nil || !strings.Contains(err.Error(), "simulated archive dir fsync failure") {
			t.Fatalf("expected archive dir fsync error, got %v", err)
		}
		if FileExists(filepath.Join(h.SleepConfDir, "90-omarchy-restore-pending.conf")) ||
			FileExists(filepath.Join(h.Top, "@/etc/systemd/sleep.conf.d", "90-omarchy-restore-pending.conf")) {
			t.Fatal("hibernation block should be cleared before archiving cancelled journal")
		}
	})

	t.Run("corrupt journal STATE fails loudly", func(t *testing.T) {
		h := newHarness(t, false)
		os.WriteFile(h.journal, []byte("TX=1\nSTATE=bogus\nSOURCE=5\n"), 0o644)
		for _, fn := range []struct {
			name string
			run  func() error
		}{
			{"CmdSync", func() error { return h.CmdSync() }},
			{"CmdRestoreStage", func() error { return h.CmdRestoreStage([]string{"5"}) }},
			{"CmdRestoreCancel", func() error { return h.CmdRestoreCancel() }},
			{"checkSecureTransitionReady", func() error { return h.checkSecureTransitionReady() }},
		} {
			if err := fn.run(); err == nil || !strings.Contains(err.Error(), "unknown restore journal state") {
				t.Fatalf("%s on corrupt STATE = %v, want unknown restore journal state error", fn.name, err)
			}
		}
	})
}
