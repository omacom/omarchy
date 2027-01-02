package boot

import (
	"bytes"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"sync"
	"testing"
	"time"
)

type fakeRunner struct {
	handler  func(env []string, name string, args ...string) CmdResult
	euid     int
	pageSize int
	now      time.Time
	calls    []string
}

func (f *fakeRunner) Run(name string, args ...string) CmdResult {
	return f.RunWithEnv(nil, name, args...)
}

func (f *fakeRunner) RunWithEnv(env []string, name string, args ...string) CmdResult {
	f.calls = append(f.calls, name+" "+strings.Join(args, " "))
	if f.handler != nil {
		return f.handler(env, name, args...)
	}
	return CmdResult{}
}

func (f *fakeRunner) RunAttached(_ io.Reader, stdout, stderr io.Writer, name string, args ...string) int {
	res := f.Run(name, args...)
	if stdout != nil && res.Stdout != "" {
		_, _ = io.WriteString(stdout, res.Stdout)
	}
	if stderr != nil && res.Stderr != "" {
		_, _ = io.WriteString(stderr, res.Stderr)
	}
	return res.ExitCode
}

func (f *fakeRunner) LookPath(name string) (string, error) { return "/usr/bin/" + name, nil }
func (f *fakeRunner) Geteuid() int                         { return f.euid }
func (f *fakeRunner) Getpagesize() int {
	if f.pageSize == 0 {
		return 4096
	}
	return f.pageSize
}
func (f *fakeRunner) Now() time.Time {
	if f.now.IsZero() {
		return time.Date(2026, 11, 1, 10, 0, 0, 0, time.UTC)
	}
	return f.now
}

func TestDeriveImageVerbatimCmdline(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	src := filepath.Join(store, "images/source")
	os.MkdirAll(src, 0o755)
	os.WriteFile(filepath.Join(src, "vmlinuz"), []byte("k\n"), 0o644)
	os.WriteFile(filepath.Join(src, "initramfs.img"), []byte("i\n"), 0o644)
	os.WriteFile(filepath.Join(src, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=1 resume_offset=1\nCREATED=now\n"), 0o644)

	s := &Syncer{Store: store, Runner: OSRunner{}, Stdout: io.Discard, Stderr: io.Discard}
	derivedCmd := `root=1 resume_offset=2 acpi_osi=!Linux&x|y\z`
	img, err := s.DeriveImage("source", derivedCmd)
	if err != nil {
		t.Fatal(err)
	}
	if got, err := s.imageGet(img, "CMDLINE"); err != nil || got != derivedCmd {
		t.Fatalf("derived CMDLINE = %q (err=%v), want %q", got, err, derivedCmd)
	}
}

func TestCheckESPValidation(t *testing.T) {
	for _, tc := range []struct {
		name      string
		esp, boot string
		refuse    bool
		wantErr   bool
		wantAsk   bool
	}{
		{"split agrees", "/efi", "/boot", false, false, true},
		{"split refused", "/efi", "/boot", true, true, true},
		{"reversed refused", "/boot", "/efi", true, true, true},
		{"custom mount skips helper", "/boot/efi", "/boot/efi", true, false, false},
	} {
		t.Run(tc.name, func(t *testing.T) {
			asked := false
			dev := 10
			r := &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "stat":
						if slices.Contains(args, "-f") {
							return CmdResult{Stdout: "msdos\n"}
						}
						dev++
						return CmdResult{Stdout: string(rune('0'+dev)) + "\n"}
					case "omarchy-boot-partitions":
						asked = true
						if tc.refuse {
							return CmdResult{ExitCode: 1}
						}
						return CmdResult{}
					}
					return CmdResult{}
				},
			}
			s := &Syncer{ESP: tc.esp, Boot: tc.boot, Runner: r, Stdout: io.Discard, Stderr: io.Discard}
			err := s.CheckESP()
			if (err != nil) != tc.wantErr {
				t.Fatalf("err=%v wantErr=%v", err, tc.wantErr)
			}
			if asked != tc.wantAsk {
				t.Fatalf("asked=%v wantAsk=%v", asked, tc.wantAsk)
			}
		})
	}
}

func TestRestoreCommitAndCancel(t *testing.T) {
	setupStore := func(t *testing.T) (*Syncer, string, *bytes.Buffer, *bytes.Buffer) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		commitRoot := filepath.Join(tmp, "commit-root")
		sleepDir := filepath.Join(tmp, "sleep.conf.d")

		os.MkdirAll(filepath.Join(store, "restore"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(store, "images/restored"), 0o755)
		os.MkdirAll(filepath.Join(store, "images/old"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.1"), 0o755)
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/7.1"), 0o755)
		os.MkdirAll(esp, 0o755)

		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.1/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(commitRoot, "usr/lib/modules/7.1/pkgbase"), []byte("linux-omarchy\n"), 0o644)

		for _, img := range []struct{ name, kver string }{{"restored", "7.1"}, {"old", "7.2"}} {
			d := filepath.Join(store, "images", img.name)
			os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
			os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
			os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER="+img.kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		}
		os.Symlink("../images/old", filepath.Join(store, "current/linux-omarchy"))
		os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(store, "restore/journal"), []byte("TX=1\nSTATE=swapped\nSOURCE=8\nSTAGED_UUID=restored-uuid\nIMAGE=restored\nBACKUP=@backup-1\nPREVIOUS_IMAGE=old\n"), 0o644)

		var outBuf, errBuf bytes.Buffer
		s := &Syncer{
			Store: store, ESP: esp, Boot: esp, Top: top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    filepath.Join(tmp, "efivars"),
			SleepConfDir:  sleepDir,
			CommitRoot:    commitRoot,
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        &outBuf,
			Stderr:        &errBuf,
		}
		return s, tmp, &outBuf, &errBuf
	}

	makeRunner := func(liveUUID string) *fakeRunner {
		return &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "btrfs":
					if len(args) >= 3 && args[0] == "subvolume" && args[1] == "show" {
						if strings.HasSuffix(args[2], "/@") {
							return CmdResult{Stdout: "\tUUID: restored-uuid\n"}
						}
						return CmdResult{Stdout: "\tUUID: " + liveUUID + "\n"}
					}
				case "pacman":
					return CmdResult{ExitCode: 0}
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				}
				return CmdResult{}
			},
		}
	}

	// Snapshot boot leaves journal swapped and current untouched.
	s, tmp, outBuf, _ := setupStore(t)
	s.Runner = makeRunner("snapshot-uuid")
	if err := s.CmdRestoreCommit(); err != nil {
		t.Fatal(err)
	}
	if outBuf.String() != "" {
		t.Fatalf("snapshot boot printed %q", outBuf.String())
	}
	if st, err := KVGet(filepath.Join(s.Store, "restore/journal"), "STATE"); err != nil || st != "swapped" {
		t.Fatalf("journal should remain swapped on snapshot boot: got %q err=%v", st, err)
	}
	if s.currentImage("linux-omarchy") != "old" {
		t.Fatal("current image should remain old on snapshot boot")
	}

	// Restored root commits and clears previous/last_signed_* state.
	os.MkdirAll(filepath.Join(s.Store, "previous"), 0o755)
	os.Symlink("../images/old", filepath.Join(s.Store, "previous/linux-omarchy"))
	s.stateSet("last_signed_linux-omarchy", "old")
	s.Runner = makeRunner("restored-uuid")
	if err := s.CmdRestoreCommit(); err != nil {
		t.Fatal(err)
	}
	if strings.TrimSpace(outBuf.String()) != "restored: 8" {
		t.Fatalf("got %q, want restored: 8", outBuf.String())
	}
	if !IsRegularFile(filepath.Join(s.Store, "restore/done-1")) {
		t.Fatal("expected done-1 journal")
	}
	if s.currentImage("linux-omarchy") != "restored" {
		t.Fatal("current image should be restored")
	}
	if FileExists(filepath.Join(s.Store, "previous")) {
		t.Fatal("previous dir should be cleared")
	}
	if v, err := s.stateGet("last_signed_linux-omarchy"); err != nil || v != "" {
		t.Fatalf("last_signed_linux-omarchy should be cleared: got %q err=%v", v, err)
	}

	// Restore cancel lifts hibernation block in @ too.
	s2, _, _, _ := setupStore(t)
	s2.Runner = makeRunner("restored-uuid")
	KVSet(filepath.Join(s2.Store, "restore/journal"), "STATE", "pending")
	hibInAt := filepath.Join(s2.Top, "@/etc/systemd/sleep.conf.d/90-omarchy-restore-pending.conf")
	os.MkdirAll(filepath.Dir(hibInAt), 0o755)
	os.WriteFile(hibInAt, []byte("[Sleep]\n"), 0o644)
	if err := s2.CmdRestoreCancel(); err != nil {
		t.Fatal(err)
	}
	if !IsRegularFile(filepath.Join(s2.Store, "restore/cancelled-1")) {
		t.Fatal("expected cancelled-1 journal")
	}
	if FileExists(hibInAt) {
		t.Fatal("hibernation block in @ was not removed")
	}
	_ = tmp
}

func TestKVErrorsNeverClobberState(t *testing.T) {
	tmp := t.TempDir()
	// Directory at state path causes EISDIR read error (works even as root).
	dirState := filepath.Join(tmp, "state-dir")
	os.MkdirAll(dirState, 0o755)
	if _, err := KVGet(dirState, "phase"); err == nil {
		t.Fatal("KVGet on directory must return error")
	}
	if err := KVSet(dirState, "phase", "active"); err == nil {
		t.Fatal("KVSet on directory must return error")
	}

	// Missing file returns ("", nil) on KVGet and succeeds on KVSet.
	missing := filepath.Join(tmp, "missing-state")
	if v, err := KVGet(missing, "phase"); err != nil || v != "" {
		t.Fatalf("KVGet missing: got (%q, %v)", v, err)
	}
	if err := KVSet(missing, "secure_boot", "enabled"); err != nil {
		t.Fatal(err)
	}
	if err := KVSet(missing, "signing", "required"); err != nil {
		t.Fatal(err)
	}

	// Unreadable file must not be treated as empty or overwritten by KVSet.
	if os.Geteuid() != 0 {
		if err := os.Chmod(missing, 0o000); err != nil {
			t.Fatal(err)
		}
		defer os.Chmod(missing, 0o644)
		if _, err := KVGet(missing, "secure_boot"); err == nil {
			t.Fatal("KVGet on unreadable file must return error")
		}
		if err := KVSet(missing, "other", "1"); err == nil {
			t.Fatal("KVSet on unreadable file must return error")
		}
		os.Chmod(missing, 0o644)
		if v, err := KVGet(missing, "secure_boot"); err != nil || v != "enabled" {
			t.Fatalf("existing key clobbered: got (%q, %v)", v, err)
		}
		if v, err := KVGet(missing, "signing"); err != nil || v != "required" {
			t.Fatalf("existing key clobbered: got (%q, %v)", v, err)
		}
	}
}

func TestKVSetConcurrentSerialization(t *testing.T) {
	tmp := t.TempDir()
	stateFile := filepath.Join(tmp, "state")

	// Simulate concurrent switch and sync writers updating distinct keys on shared state.
	const writers = 16
	var wg sync.WaitGroup
	errs := make(chan error, writers*2)
	for i := range writers {
		wg.Add(2)
		go func(i int) {
			defer wg.Done()
			key := fmt.Sprintf("switch_key_%d", i)
			val := fmt.Sprintf("packages-started-%d", i)
			if err := KVSet(stateFile, key, val); err != nil {
				errs <- err
			}
		}(i)
		go func(i int) {
			defer wg.Done()
			key := fmt.Sprintf("sync_key_%d", i)
			val := fmt.Sprintf("preferred-%d", i)
			if err := KVSet(stateFile, key, val); err != nil {
				errs <- err
			}
		}(i)
	}
	wg.Wait()
	close(errs)
	for err := range errs {
		t.Fatalf("concurrent KVSet error: %v", err)
	}

	for i := range writers {
		swKey := fmt.Sprintf("switch_key_%d", i)
		swWant := fmt.Sprintf("packages-started-%d", i)
		if got, err := KVGet(stateFile, swKey); err != nil || got != swWant {
			t.Fatalf("lost switch key %s: got (%q, %v), want %q", swKey, got, err, swWant)
		}
		syKey := fmt.Sprintf("sync_key_%d", i)
		syWant := fmt.Sprintf("preferred-%d", i)
		if got, err := KVGet(stateFile, syKey); err != nil || got != syWant {
			t.Fatalf("lost sync key %s: got (%q, %v), want %q", syKey, got, err, syWant)
		}
	}
}

func TestNegativeMaxSnapshotsAndLoaderDefaultParser(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/img1"), 0o755)
	os.WriteFile(filepath.Join(store, "images/img1/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/img1/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/img1/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/1/snapshot"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/2/snapshot"), 0o755)
	os.WriteFile(filepath.Join(top, "@/.snapshots/1/omarchy-boot-image"), []byte("img1\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/2/omarchy-boot-image"), []byte("img1\n"), 0o644)
	os.MkdirAll(filepath.Join(esp, "loader"), 0o755)
	os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default\t  omarchy-01234567-img1.efi@snapshot-2\n"), 0o644)

	s := &Syncer{Store: store, Top: top, ESP: esp, Boot: esp, MaxSnapshots: -5, Stdout: io.Discard, Stderr: io.Discard}
	snaps, err := s.bootableSnapshots()
	if err != nil {
		t.Fatal(err)
	}
	if len(snaps) != 0 {
		t.Fatalf("negative MaxSnapshots should select no ordinary snapshots, got %v", snaps)
	}

	// Recovery snapshot during an unfinished switch is still preserved.
	KVSet(filepath.Join(store, "state"), "phase", "promoted")
	KVSet(filepath.Join(store, "state"), "recovery_snapshot", "1")
	snaps, err = s.bootableSnapshots()
	if err != nil {
		t.Fatal(err)
	}
	if len(snaps) != 1 || snaps[0].Num != 1 {
		t.Fatalf("expected recovery snapshot [1], got %+v", snaps)
	}

	// Unified loader default parser handles tabs and extra spaces consistently.
	if got := s.loaderDefault(); got != "omarchy-01234567-img1.efi@snapshot-2" {
		t.Fatalf("loaderDefault() = %q", got)
	}
	if got := s.loaderDefaultFile(); got != "omarchy-01234567-img1.efi" {
		t.Fatalf("loaderDefaultFile() = %q", got)
	}
}

func TestLowSpaceUKIReplacementAndFailurePaths(t *testing.T) {
	setupSync := func(t *testing.T) (*Syncer, string) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		esp := filepath.Join(tmp, "esp")
		top := filepath.Join(tmp, "top")
		efivars := filepath.Join(tmp, "efivars")
		os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(store, "published"), 0o755)
		os.MkdirAll(filepath.Join(esp, "EFI/Linux"), 0o755)
		os.MkdirAll(filepath.Join(esp, "loader"), 0o755)
		os.MkdirAll(efivars, 0o755)
		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)

		s := &Syncer{
			Store:         store,
			ESP:           esp,
			Boot:          esp,
			Top:           top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    efivars,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        &bytes.Buffer{},
			Stderr:        &bytes.Buffer{},
		}
		return s, tmp
	}

	// Protected default, one-shot, and DeferDefault files are never deleted;
	// ordinary stale UKI is reclaimed when space is tight.
	t.Run("protects default, oneshot, and defer-default", func(t *testing.T) {
		s, _ := setupSync(t)
		linuxDir := filepath.Join(s.Boot, "EFI/Linux")
		defaultFile := "omarchy-01234567-default.efi"
		oneshotFile := "omarchy-01234567-oneshot.efi"
		staleFile := "omarchy-01234567-stale.efi"
		big := bytes.Repeat([]byte("x"), 2*1024*1024)
		for _, f := range []string{defaultFile, oneshotFile, staleFile} {
			os.WriteFile(filepath.Join(linuxDir, f), big, 0o644)
			os.WriteFile(filepath.Join(s.Store, "published", f+".key"), []byte("k\n"), 0o644)
		}
		dfFree := int64(1024 * 1024) // 1 MB free, need 2.5 MB
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "df" {
					if !FileExists(filepath.Join(linuxDir, staleFile)) {
						return CmdResult{Stdout: "Avail\n5000000\n"}
					}
					return CmdResult{Stdout: "Avail\n1048576\n"}
				}
				return CmdResult{}
			},
		}
		_ = dfFree
		wanted := map[string]bool{oneshotFile: true}

		// With DeferDefault=true, even staleFile must NOT be removed.
		s.DeferDefault = true
		if err := s.reclaimUKISpace(2*1024*1024, "01234567", wanted, defaultFile); err != nil {
			t.Fatal(err)
		}
		if !FileExists(filepath.Join(linuxDir, staleFile)) {
			t.Fatal("DeferDefault=true deleted stale .efi")
		}

		// With DeferDefault=false, only staleFile is removed; default and oneshot stay.
		s.DeferDefault = false
		if err := s.reclaimUKISpace(2*1024*1024, "01234567", wanted, defaultFile); err != nil {
			t.Fatal(err)
		}
		if FileExists(filepath.Join(linuxDir, staleFile)) || FileExists(filepath.Join(s.Store, "published", staleFile+".key")) {
			t.Fatal("expected stale UKI and its key to be removed")
		}
		if !FileExists(filepath.Join(linuxDir, defaultFile)) || !FileExists(filepath.Join(linuxDir, oneshotFile)) {
			t.Fatal("default or oneshot UKI was wrongly deleted")
		}
	})

	// Failed deletion must return error, keep cache key, and not log removal.
	t.Run("failed deletion propagates error and keeps key", func(t *testing.T) {
		if os.Geteuid() == 0 {
			t.Skip("chmod 0555 does not block root")
		}
		s, _ := setupSync(t)
		linuxDir := filepath.Join(s.Boot, "EFI/Linux")
		staleFile := "omarchy-01234567-stale.efi"
		os.WriteFile(filepath.Join(linuxDir, staleFile), bytes.Repeat([]byte("x"), 2*1024*1024), 0o644)
		keyPath := filepath.Join(s.Store, "published", staleFile+".key")
		os.WriteFile(keyPath, []byte("keep-key\n"), 0o644)
		os.Chmod(linuxDir, 0o555)
		defer os.Chmod(linuxDir, 0o755)

		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "df" {
					return CmdResult{Stdout: "Avail\n1048576\n"}
				}
				return CmdResult{}
			},
		}
		err := s.reclaimUKISpace(2*1024*1024, "01234567", map[string]bool{}, "")
		if err == nil {
			t.Fatal("expected error when removing stale UKI fails")
		}
		if !FileExists(keyPath) {
			t.Fatal("cache key was deleted despite failed UKI removal")
		}
		if strings.Contains(s.Stdout.(*bytes.Buffer).String(), "removed "+staleFile) {
			t.Fatal("falsely logged removal after failed os.Remove")
		}
	})

	// Failed df during reclamation stops immediately and does not delete further files.
	t.Run("failed free-space check stops reclamation", func(t *testing.T) {
		s, _ := setupSync(t)
		linuxDir := filepath.Join(s.Boot, "EFI/Linux")
		stale1 := "omarchy-01234567-a.efi"
		stale2 := "omarchy-01234567-b.efi"
		big := bytes.Repeat([]byte("x"), 2*1024*1024)
		os.WriteFile(filepath.Join(linuxDir, stale1), big, 0o644)
		os.WriteFile(filepath.Join(linuxDir, stale2), big, 0o644)

		dfCalls := 0
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "df" {
					dfCalls++
					if dfCalls == 1 {
						return CmdResult{Stdout: "Avail\n1048576\n"}
					}
					return CmdResult{ExitCode: 1, Err: io.EOF}
				}
				return CmdResult{}
			},
		}
		if err := s.reclaimUKISpace(2*1024*1024, "01234567", map[string]bool{}, ""); err == nil {
			t.Fatal("expected error when df fails after first deletion")
		}
		if !FileExists(filepath.Join(linuxDir, stale2)) {
			t.Fatal("second stale UKI should not have been deleted after df failure")
		}
	})

	// Failed ukify build leaves existing published UKI untouched.
	t.Run("failed build keeps existing published image", func(t *testing.T) {
		s, _ := setupSync(t)
		out := filepath.Join(s.Boot, "EFI/Linux/omarchy-01234567-live.efi")
		os.WriteFile(out, []byte("previous-good-uki"), 0o644)
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "ukify" {
					return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "ukify failed"}
				}
				return CmdResult{Stdout: "Avail\n1073741824\n"}
			},
		}
		profs := []Profile{{ID: "omarchy", Pretty: "Omarchy", Order: 1000000, Cmdline: "root=UUID=1"}}
		if err := s.buildUKI("live", profs, out, "01234567", map[string]bool{}, ""); err == nil {
			t.Fatal("expected buildUKI to fail when ukify fails")
		}
		if got, _ := os.ReadFile(out); string(got) != "previous-good-uki" {
			t.Fatalf("existing UKI was altered: %q", got)
		}
	})
}

func TestRestoreStageAndCommitFailures(t *testing.T) {
	setupStage := func(t *testing.T) (*Syncer, string) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/usr/lib/modules/7.2"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/swap"), 0o755)
		os.MkdirAll(esp, 0o755)

		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte("live\n"), 0o644)
		// Clean swapfile header (SWAPSPACE2 at 4096-10).
		swapBuf := make([]byte, 4096)
		copy(swapBuf[4086:], "SWAPSPACE2")
		os.WriteFile(filepath.Join(top, "@/swap/swapfile"), swapBuf, 0o600)

		os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ resume_offset=100 rw\n"), 0o644)
		os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
		KVSet(filepath.Join(store, "state"), "phase", "active")
		KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")

		s := &Syncer{
			Store:         store,
			ESP:           esp,
			Boot:          esp,
			Top:           top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			SleepConfDir:  filepath.Join(tmp, "sleep.conf.d"),
			CommitRoot:    filepath.Join(tmp, "commit-root"),
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        &bytes.Buffer{},
			Stderr:        &bytes.Buffer{},
		}
		return s, tmp
	}

	t.Run("non-directory and dangling parent symlink at nested subvolume abort staging", func(t *testing.T) {
		for _, tc := range []struct {
			name   string
			child  string
			mutate func(dst string)
		}{
			{
				name:  "regular file at nested subvolume",
				child: "swap",
				mutate: func(dst string) {
					os.WriteFile(filepath.Join(dst, "swap"), []byte("not-a-dir"), 0o644)
				},
			},
			{
				name:  "dangling parent symlink above nested subvolume",
				child: "var/lib/machines",
				mutate: func(dst string) {
					os.MkdirAll(filepath.Join(dst, "var"), 0o755)
					os.Symlink("/nonexistent-target", filepath.Join(dst, "var/lib"))
				},
			},
		} {
			t.Run(tc.name, func(t *testing.T) {
				s, _ := setupStage(t)
				s.Runner = &fakeRunner{
					handler: func(_ []string, name string, args ...string) CmdResult {
						switch name {
						case "lsinitcpio":
							return CmdResult{Stdout: "usr/lib/initcpio/hooks/omarchy-restore\n"}
						case "btrfs":
							if len(args) >= 2 && args[0] == "subvolume" && args[1] == "show" {
								return CmdResult{Stdout: "@\n\tUUID: 11111111-1111-1111-1111-111111111111\n\tSubvolume ID: 256\n"}
							}
							if len(args) >= 2 && args[0] == "subvolume" && args[1] == "list" {
								return CmdResult{Stdout: "ID 256 gen 1 top level 5 path @\nID 257 gen 1 top level 256 path @/" + tc.child + "\n"}
							}
							if len(args) >= 4 && args[0] == "-q" && args[1] == "subvolume" && args[2] == "snapshot" {
								os.MkdirAll(args[4], 0o755)
								tc.mutate(args[4])
							}
						}
						return CmdResult{}
					},
				}
				err := s.CmdRestoreStage([]string{"5"})
				if err == nil || !strings.Contains(err.Error(), "is not empty") {
					t.Fatalf("expected non-empty error for %s, got: %v", tc.name, err)
				}
			})
		}
	})

	t.Run("failed btrfs subvolume discovery aborts staging", func(t *testing.T) {
		s, _ := setupStage(t)
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "lsinitcpio":
					return CmdResult{Stdout: "usr/lib/initcpio/hooks/omarchy-restore\n"}
				case "btrfs":
					if len(args) >= 2 && args[0] == "subvolume" && args[1] == "show" {
						return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "not a btrfs subvolume"}
					}
				}
				return CmdResult{}
			},
		}
		if err := s.CmdRestoreStage([]string{"5"}); err == nil {
			t.Fatal("expected error when btrfs subvolume discovery fails")
		}
		if FileExists(filepath.Join(s.Store, "restore/journal")) {
			t.Fatal("journal must not be written when btrfs discovery fails")
		}
	})

	t.Run("child subvolume with colon or whitespace is rejected", func(t *testing.T) {
		for _, badName := range []string{"@/my:child", "@/my child"} {
			s, _ := setupStage(t)
			s.Runner = &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "lsinitcpio":
						return CmdResult{Stdout: "hooks/omarchy-restore\n"}
					case "btrfs":
						if len(args) >= 2 && args[0] == "subvolume" && args[1] == "show" {
							return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: uuid-root\n"}
						}
						if len(args) >= 2 && args[0] == "subvolume" && args[1] == "list" {
							return CmdResult{Stdout: "ID 257 gen 1 top level 256 path " + badName + "\n"}
						}
					}
					return CmdResult{}
				},
			}
			if err := s.CmdRestoreStage([]string{"5"}); err == nil {
				t.Fatalf("expected error for invalid child subvolume %q", badName)
			}
		}
	})

	t.Run("failed map-swapfile aborts staging and cleans up snapshot", func(t *testing.T) {
		s, _ := setupStage(t)
		deleted := false
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "lsinitcpio":
					return CmdResult{Stdout: "hooks/omarchy-restore\n"}
				case "btrfs":
					if slices.Contains(args, "show") {
						return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: uuid-1\n"}
					}
					if slices.Contains(args, "list") {
						return CmdResult{Stdout: "ID 257 gen 1 top level 256 path @/swap\n"}
					}
					if slices.Contains(args, "snapshot") {
						os.MkdirAll(args[len(args)-1], 0o755)
						return CmdResult{}
					}
					if slices.Contains(args, "delete") {
						deleted = true
						return CmdResult{}
					}
					if slices.Contains(args, "map-swapfile") {
						return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "map-swapfile failed"}
					}
				}
				return CmdResult{}
			},
		}
		if err := s.CmdRestoreStage([]string{"5"}); err == nil {
			t.Fatal("expected error when map-swapfile fails")
		}
		if !deleted {
			t.Fatal("expected staged snapshot to be deleted on map-swapfile failure")
		}
		if FileExists(filepath.Join(s.Store, "restore/journal")) {
			t.Fatal("journal must not be written after map-swapfile failure")
		}
	})

	t.Run("missing subvolume UUID aborts staging and cleans up snapshot", func(t *testing.T) {
		s, _ := setupStage(t)
		deleted := false
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "lsinitcpio":
					return CmdResult{Stdout: "hooks/omarchy-restore\n"}
				case "btrfs":
					if slices.Contains(args, "show") {
						if strings.Contains(args[len(args)-1], "@restore-") {
							return CmdResult{Stdout: "\tSubvolume ID: 300\n"} // missing UUID
						}
						return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: uuid-root\n"}
					}
					if slices.Contains(args, "list") {
						return CmdResult{}
					}
					if slices.Contains(args, "snapshot") {
						os.MkdirAll(args[len(args)-1], 0o755)
						return CmdResult{}
					}
					if slices.Contains(args, "delete") {
						deleted = true
						return CmdResult{}
					}
					if slices.Contains(args, "map-swapfile") {
						return CmdResult{Stdout: "100\n"}
					}
				}
				return CmdResult{}
			},
		}
		if err := s.CmdRestoreStage([]string{"5"}); err == nil {
			t.Fatal("expected error when staged UUID lookup fails")
		}
		if !deleted {
			t.Fatal("expected staged snapshot cleanup on missing UUID")
		}
		if FileExists(filepath.Join(s.Store, "restore/journal")) {
			t.Fatal("journal must not be written without valid UUIDs")
		}
	})

	t.Run("commit rejects empty or failed UUID lookups", func(t *testing.T) {
		s, _ := setupStage(t)
		os.MkdirAll(filepath.Join(s.Store, "restore"), 0o755)
		os.WriteFile(filepath.Join(s.Store, "restore/journal"), []byte("TX=1\nSTATE=swapped\nSOURCE=5\nSTAGED_UUID=\nIMAGE=live\nBACKUP=@backup-1\nPREVIOUS_IMAGE=live\n"), 0o644)
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "btrfs" {
					return CmdResult{ExitCode: 1, Err: io.EOF}
				}
				return CmdResult{}
			},
		}
		if err := s.CmdRestoreCommit(); err == nil {
			t.Fatal("expected commit to fail when STAGED_UUID is empty and btrfs show fails")
		}
		if !IsRegularFile(filepath.Join(s.Store, "restore/journal")) {
			t.Fatal("journal should remain intact on interrupted/failed commit")
		}
	})

	t.Run("commit refuses to prune current links on zero or failed kernel discovery", func(t *testing.T) {
		// Zero kernels in CommitRoot must fail without deleting existing current links.
		s, _ := setupStage(t)
		os.MkdirAll(filepath.Join(s.Store, "restore"), 0o755)
		os.MkdirAll(s.CommitRoot, 0o755)
		os.WriteFile(filepath.Join(s.Store, "restore/journal"), []byte("TX=1\nSTATE=swapped\nSOURCE=5\nSTAGED_UUID=uuid-1\nIMAGE=live\nBACKUP=@backup-1\nPREVIOUS_IMAGE=live\n"), 0o644)
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "btrfs" && slices.Contains(args, "show") {
					return CmdResult{Stdout: "\tUUID: uuid-1\n"}
				}
				return CmdResult{}
			},
		}
		if err := s.CmdRestoreCommit(); err == nil {
			t.Fatal("expected CmdRestoreCommit to fail when CommitRoot has zero kernels")
		}
		if s.currentImage("linux-omarchy") != "live" {
			t.Fatalf("current/linux-omarchy link was disturbed on zero-kernel commit: got %q", s.currentImage("linux-omarchy"))
		}
		if !IsRegularFile(filepath.Join(s.Store, "restore/journal")) {
			t.Fatal("restore journal must remain intact on zero-kernel commit failure")
		}

		// Unreadable pkgbase file must propagate error and preserve current links.
		if os.Geteuid() != 0 {
			s2, _ := setupStage(t)
			os.MkdirAll(filepath.Join(s2.Store, "restore"), 0o755)
			modDir := filepath.Join(s2.CommitRoot, "usr/lib/modules/7.2")
			os.MkdirAll(modDir, 0o755)
			pkgbaseFile := filepath.Join(modDir, "pkgbase")
			os.WriteFile(pkgbaseFile, []byte("linux-omarchy\n"), 0o000)
			defer os.Chmod(pkgbaseFile, 0o644)
			os.WriteFile(filepath.Join(s2.Store, "restore/journal"), []byte("TX=1\nSTATE=swapped\nSOURCE=5\nSTAGED_UUID=uuid-1\nIMAGE=live\nBACKUP=@backup-1\nPREVIOUS_IMAGE=live\n"), 0o644)
			s2.Runner = &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					if name == "btrfs" && slices.Contains(args, "show") {
						return CmdResult{Stdout: "\tUUID: uuid-1\n"}
					}
					return CmdResult{}
				},
			}
			if err := s2.CmdRestoreCommit(); err == nil {
				t.Fatal("expected CmdRestoreCommit to fail when pkgbase is unreadable")
			}
			if s2.currentImage("linux-omarchy") != "live" {
				t.Fatalf("current/linux-omarchy link was disturbed on failed kernel discovery: got %q", s2.currentImage("linux-omarchy"))
			}
		}
	})

	t.Run("staged cmdline rewrite failure aborts staging and cleans up snapshot", func(t *testing.T) {
		if os.Geteuid() == 0 {
			t.Skip("chmod 0555 does not block root writes")
		}
		s, _ := setupStage(t)
		deleted := false
		var readOnlyDir string
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "lsinitcpio":
					return CmdResult{Stdout: "hooks/omarchy-restore\n"}
				case "cp":
					src, dst := args[len(args)-2], args[len(args)-1]
					raw, _ := os.ReadFile(src)
					os.WriteFile(dst, raw, 0o644)
					return CmdResult{}
				case "btrfs":
					if slices.Contains(args, "show") {
						return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: uuid-1\n"}
					}
					if slices.Contains(args, "list") {
						return CmdResult{}
					}
					if slices.Contains(args, "snapshot") {
						stagedPath := args[len(args)-1]
						kDir := filepath.Join(stagedPath, "etc/kernel")
						os.MkdirAll(kDir, 0o755)
						os.WriteFile(filepath.Join(kDir, "cmdline"), []byte("root=UUID=1 resume_offset=100 rw\n"), 0o644)
						os.Chmod(kDir, 0o555)
						readOnlyDir = kDir
						return CmdResult{}
					}
					if slices.Contains(args, "delete") {
						deleted = true
						return CmdResult{}
					}
					if slices.Contains(args, "map-swapfile") {
						return CmdResult{Stdout: "200\n"}
					}
				}
				return CmdResult{}
			},
		}
		defer func() {
			if readOnlyDir != "" {
				os.Chmod(readOnlyDir, 0o755)
			}
		}()
		if err := s.CmdRestoreStage([]string{"5"}); err == nil {
			t.Fatal("expected CmdRestoreStage to fail when rewriting staged cmdline fails")
		}
		if !deleted {
			t.Fatal("expected staged snapshot to be deleted when cmdline rewrite fails")
		}
		if FileExists(filepath.Join(s.Store, "restore/journal")) {
			t.Fatal("journal must not be written when staged cmdline rewrite fails")
		}
	})
}

func TestGCSkipsOnIncompleteRetention(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	os.MkdirAll(filepath.Join(store, "images/keep-me"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/orphan"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	// Replace restore/journal with a directory so KVGet fails with non-ENOENT error.
	os.MkdirAll(filepath.Join(store, "restore/journal"), 0o755)

	var errBuf bytes.Buffer
	s := &Syncer{Store: store, Top: top, Stdout: io.Discard, Stderr: &errBuf}
	s.gcImages()
	if !IsDir(filepath.Join(store, "images/orphan")) {
		t.Fatal("gcImages deleted an image despite incomplete retention set")
	}
	if !strings.Contains(errBuf.String(), "skipping image GC") {
		t.Fatalf("expected GC skip warning, got %q", errBuf.String())
	}
}

func TestVerifyRequiresKernelAndCompleteSecureBootChecks(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	esp := filepath.Join(tmp, "esp")
	top := filepath.Join(tmp, "top")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@"), 0o755)
	os.MkdirAll(esp, 0o755)
	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)

	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		TestMode:      true,
		Runner:        &fakeRunner{},
		Stdout:        &bytes.Buffer{},
		Stderr:        &bytes.Buffer{},
	}
	// Zero kernels in vroot must fail UKI verify.
	if err := s.CmdVerify(); err == nil {
		t.Fatal("UKI CmdVerify must fail when zero kernels are discovered")
	}

	// Secure Boot verifySignedEFI must reject failed `sbverify --list`.
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")
	if !IsRegularFile(caPEM) {
		t.Fatalf("committed Root CA PEM missing at %s", caPEM)
	}
	{
		efi := filepath.Join(tmp, "test.efi")
		os.WriteFile(efi, []byte("efi"), 0o644)
		s.CAPEM = caPEM
		s.CASHA256 = DefaultCASHA256
		s.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "sbverify" && slices.Contains(args, "--list") {
					return CmdResult{ExitCode: 1, Err: io.EOF}
				}
				return CmdResult{}
			},
		}
		ok, err := s.verifySignedEFI(efi)
		if err != nil || ok {
			t.Fatalf("verifySignedEFI should return (false, nil) on failed sbverify --list, got (%v, %v)", ok, err)
		}

		// Secure Boot CmdVerify must fail if reading an existing Type 1 .conf fails.
		if os.Geteuid() != 0 {
			sbTmp := t.TempDir()
			sbStore := filepath.Join(sbTmp, "store")
			sbEsp := filepath.Join(sbTmp, "esp")
			sbTop := filepath.Join(sbTmp, "top")
			os.MkdirAll(filepath.Join(sbStore, "images/live"), 0o755)
			os.MkdirAll(filepath.Join(sbStore, "current"), 0o755)
			os.MkdirAll(filepath.Join(sbTop, "@/usr/lib/modules/7.2"), 0o755)
			os.MkdirAll(filepath.Join(sbEsp, "omarchy-01234567/live"), 0o755)
			os.MkdirAll(filepath.Join(sbEsp, "loader/entries"), 0o755)
			os.WriteFile(filepath.Join(sbTmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
			os.WriteFile(filepath.Join(sbTop, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
			os.WriteFile(filepath.Join(sbStore, "images/live/vmlinuz"), []byte("k"), 0o644)
			os.WriteFile(filepath.Join(sbStore, "images/live/initramfs.img"), []byte("i"), 0o644)
			os.WriteFile(filepath.Join(sbStore, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rw\n"), 0o644)
			os.Symlink("../images/live", filepath.Join(sbStore, "current/linux-omarchy"))
			os.WriteFile(filepath.Join(sbEsp, "omarchy-01234567/live/vmlinuz"), []byte("k"), 0o644)
			os.WriteFile(filepath.Join(sbEsp, "omarchy-01234567/live/initramfs.img"), []byte("i"), 0o644)
			confPath := filepath.Join(sbEsp, "loader/entries/omarchy-01234567-live.conf")
			os.WriteFile(confPath, []byte("title Omarchy\n"), 0o000)
			defer os.Chmod(confPath, 0o644)
			KVSet(filepath.Join(sbStore, "state"), "secure_boot", "enabled")
			sSB := &Syncer{
				Store: sbStore, ESP: sbEsp, Boot: sbEsp, Top: sbTop,
				MachineIDFile:      filepath.Join(sbTmp, "machine-id"),
				CAPEM:              caPEM,
				CASHA256:           DefaultCASHA256,
				EFIArch:            "x64",
				SecureBootSwitches: SecureBootSwitches("x64"),
				DeferDefault:       true,
				TestMode:           true,
				Runner:             &fakeRunner{},
				Stdout:             &bytes.Buffer{},
				Stderr:             &bytes.Buffer{},
			}
			if err := sSB.CmdVerify(); err == nil {
				t.Fatal("Secure Boot CmdVerify must fail when Type 1 .conf cannot be read")
			}
		}
	}
}

func TestMountTopValidation(t *testing.T) {
	tmp := t.TempDir()
	top := filepath.Join(tmp, "top")
	cases := []struct {
		name    string
		findmnt string
		wantErr bool
	}{
		{"valid top level", "btrfs /dev/nvme0n1p2 / rw,subvolid=5,subvol=/\n", false},
		{"wrong device", "btrfs /dev/sda1 / rw,subvolid=5,subvol=/\n", true},
		{"wrong fsroot", "btrfs /dev/nvme0n1p2 /@ rw,subvolid=256,subvol=/@\n", true},
		{"wrong fstype", "ext4 /dev/nvme0n1p2 / rw\n", true},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			r := &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "mountpoint":
						return CmdResult{ExitCode: 0}
					case "findmnt":
						if slices.Contains(args, "SOURCE") {
							return CmdResult{Stdout: "/dev/nvme0n1p2[/@omarchy-boot]\n"}
						}
						return CmdResult{Stdout: tc.findmnt}
					}
					return CmdResult{}
				},
			}
			s := &Syncer{Store: filepath.Join(tmp, "store"), Top: top, Runner: r}
			err := s.MountTop()
			if (err != nil) != tc.wantErr {
				t.Fatalf("MountTop() err=%v, wantErr=%v", err, tc.wantErr)
			}
			if s.mountedTop {
				t.Fatal("reused preexisting mount must not be marked as owned")
			}
		})
	}
}

func TestProfileSortOrderAndEntries(t *testing.T) {
	// Equal-priority profiles (Order=0) must sort by whole-line ascending to match GNU sort.
	profs := []Profile{
		{ID: "omarchy-restore", Pretty: "Restoring a snapshot", Order: 0, Cmdline: "root=1 omarchy.restore=1"},
		{ID: "backup", Pretty: "Before restore", Title: "Nov 1 10:00", Order: 0, Cmdline: "root=1 subvol=@backup"},
		{ID: "omarchy", Pretty: "Omarchy", Order: 1000000, Cmdline: "root=1"},
		{ID: "snapshot-5", Pretty: "Snapshot 5", Order: 5, Cmdline: "root=1 subvol=@/.snapshots/5/snapshot"},
	}
	sorted := SortProfilesDesc(profs)
	wantIDs := []string{"omarchy", "snapshot-5", "backup", "omarchy-restore"}
	gotIDs := make([]string, len(sorted))
	for i, p := range sorted {
		gotIDs[i] = p.ID
	}
	if !slices.Equal(gotIDs, wantIDs) {
		t.Fatalf("SortProfilesDesc order = %v, want %v", gotIDs, wantIDs)
	}

	// Verify generated entries and UKI cache key for a mixed-profile store.
	t.Setenv("TZ", "UTC")
	tmp := t.TempDir()
	binDir := filepath.Join(tmp, "bin")
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(binDir, 0o755)
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot"), 0o755)
	os.MkdirAll(filepath.Join(top, "@backup-1"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(binDir, "ukify"), []byte("#!/bin/bash\nfor a; do case $a in --output=*) out=${a#--output=};; esac; done\nprintf 'uki\\n' >\"$out\"\n"), 0o755)
	os.WriteFile(filepath.Join(binDir, "pacman"), []byte("#!/bin/bash\nexit 0\n"), 0o755)
	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte("live\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/5/info.xml"), []byte("<snapshot><description>snap</description><date>2026-11-01 10:00:00</date></snapshot>\n"), 0o644)

	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("kernel-bytes\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("initrd-bytes\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\nCREATED=2026-11-01T10:00:00Z\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\nbackup=@backup-1\nbackup_image=live\nbackup_date=Nov 1 10:00\n"), 0o644)
	os.MkdirAll(filepath.Join(store, "restore"), 0o755)
	os.WriteFile(filepath.Join(store, "restore/journal"), []byte("TX=1\nSTATE=pending\nIMAGE=live\n"), 0o644)

	t.Setenv("PATH", binDir+":"+os.Getenv("PATH"))
	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		LockPath:      filepath.Join(tmp, "lock"),
		LockWait:      5 * time.Second,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		UKIConfig:     filepath.Join(tmp, "uki.conf"),
		HWIDs:         filepath.Join(tmp, "hwids"),
		EFIVarsDir:    filepath.Join(tmp, "efivars"),
		MaxSnapshots:  6,
		EFIArch:       "x64",
		TestMode:      true,
		Runner:        OSRunner{},
		Stdout:        io.Discard,
		Stderr:        io.Discard,
	}
	if err := s.CmdSync(); err != nil {
		t.Fatalf("Go CmdSync failed: %v", err)
	}
	eRaw, err := os.ReadFile(filepath.Join(store, "entries"))
	if err != nil {
		t.Fatalf("read entries: %v", err)
	}
	wantEntries := strings.Join([]string{
		"backup\tomarchy-01234567-live.efi@backup\tBefore restore (Nov 1 10:00)",
		"omarchy\tomarchy-01234567-live.efi\tOmarchy",
		"omarchy-restore\tomarchy-01234567-live.efi@omarchy-restore\tRestoring a snapshot",
		"omarchy-restored\tomarchy-01234567-live.efi@omarchy-restored\tOmarchy (restored)",
		"omarchy-tiny\tomarchy-01234567-live.efi@omarchy-tiny\tTiny Omarchy",
		"snapshot-5\tomarchy-01234567-live.efi@snapshot-5\tSnapshot 5 (snap · Nov 1 10:00)",
	}, "\n") + "\n"
	if string(eRaw) != wantEntries {
		t.Fatalf("entries mismatch:\ngot:\n%s\nwant:\n%s", string(eRaw), wantEntries)
	}
	kRaw, err := os.ReadFile(filepath.Join(store, "published/omarchy-01234567-live.efi.key"))
	if err != nil {
		t.Fatalf("read key: %v", err)
	}
	if len(strings.TrimSpace(string(kRaw))) != 64 {
		t.Fatalf("unexpected UKI cache key: %q", strings.TrimSpace(string(kRaw)))
	}
}

func TestRestoreStageJournalSyncFailureCleansUpJournal(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte("live\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	KVSet(filepath.Join(store, "state"), "phase", "active")
	KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")

	deleted := false
	s := &Syncer{
		Store:         store,
		ESP:           esp,
		Boot:          esp,
		Top:           top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		SleepConfDir:  filepath.Join(tmp, "sleep.conf.d"),
		CommitRoot:    filepath.Join(tmp, "commit-root"),
		MaxSnapshots:  6,
		EFIArch:       "x64",
		TestMode:      true,
		Stdout:        &bytes.Buffer{},
		Stderr:        &bytes.Buffer{},
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "lsinitcpio":
					return CmdResult{Stdout: "hooks/omarchy-restore\n"}
				case "btrfs":
					if slices.Contains(args, "show") {
						return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: uuid-1\n"}
					}
					if slices.Contains(args, "list") {
						return CmdResult{}
					}
					if slices.Contains(args, "snapshot") {
						os.MkdirAll(args[len(args)-1], 0o755)
						return CmdResult{}
					}
					if slices.Contains(args, "delete") {
						deleted = true
						return CmdResult{}
					}
				}
				return CmdResult{}
			},
		},
	}

	restoreDir := filepath.Join(store, "restore")
	origSyncPath := syncPath
	syncPath = func(p string) error {
		if p == restoreDir {
			return fmt.Errorf("simulated parent dir fsync failure")
		}
		return origSyncPath(p)
	}
	t.Cleanup(func() { syncPath = origSyncPath })

	if err := s.CmdRestoreStage([]string{"5"}); err == nil {
		t.Fatal("expected CmdRestoreStage to fail when journal parent dir fsync fails")
	}
	if !deleted {
		t.Fatal("expected staged subvolume to be deleted on journal fsync failure")
	}
	if FileExists(filepath.Join(restoreDir, "journal")) {
		t.Fatal("dangling pending journal left behind after post-rename WriteFileAtomic failure")
	}
}

func TestRootKernelsSkipsEmptyPkgbase(t *testing.T) {
	tmp := t.TempDir()
	root := filepath.Join(tmp, "root")
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/7.1-corrupt"), 0o755)
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/7.2-good"), 0o755)
	os.WriteFile(filepath.Join(root, "usr/lib/modules/7.1-corrupt/pkgbase"), []byte("  \n"), 0o644)
	os.WriteFile(filepath.Join(root, "usr/lib/modules/7.2-good/pkgbase"), []byte("linux-omarchy\n"), 0o644)

	var errBuf bytes.Buffer
	s := &Syncer{
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				return CmdResult{ExitCode: 0}
			},
		},
		Stdout: io.Discard,
		Stderr: &errBuf,
	}
	kernels, incomplete, err := s.RootKernels(root)
	if err != nil {
		t.Fatalf("RootKernels failed despite healthy kernel: %v", err)
	}
	if !incomplete {
		t.Fatal("RootKernels must report incomplete=true when an empty pkgbase was skipped")
	}
	if len(kernels) != 1 || kernels[0].Pkgbase != "linux-omarchy" || kernels[0].Kver != "7.2-good" {
		t.Fatalf("unexpected kernels: %+v", kernels)
	}
	if !strings.Contains(errBuf.String(), "skipping empty pkgbase") {
		t.Fatalf("expected warning for empty pkgbase, got %q", errBuf.String())
	}

	// Zero valid kernels remaining must still return an error.
	onlyEmptyRoot := filepath.Join(tmp, "only-empty")
	os.MkdirAll(filepath.Join(onlyEmptyRoot, "usr/lib/modules/7.1-corrupt"), 0o755)
	os.WriteFile(filepath.Join(onlyEmptyRoot, "usr/lib/modules/7.1-corrupt/pkgbase"), []byte(""), 0o644)
	if _, inc, err := s.RootKernels(onlyEmptyRoot); err == nil || !inc {
		t.Fatalf("RootKernels must fail with incomplete=true when all pkgbase files are empty, got inc=%v err=%v", inc, err)
	}
}

func TestCmdSyncAndVerifyHandleEmptyOrMissingPreferredPkgbase(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/lts"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/6.6"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	// Truncated pkgbase for preferred linux-omarchy, healthy pkgbase for linux-lts.
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte(""), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/6.6/pkgbase"), []byte("linux-lts\n"), 0o644)

	for _, img := range []struct{ name, pkgbase, kver string }{
		{"live", "linux-omarchy", "7.2"},
		{"lts", "linux-lts", "6.6"},
	} {
		d := filepath.Join(store, "images", img.name)
		os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE="+img.pkgbase+"\nKVER="+img.kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	}
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.Symlink("../images/lts", filepath.Join(store, "current/linux-lts"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\n"), 0o644)

	var errBuf bytes.Buffer
	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		UKIConfig:     filepath.Join(tmp, "uki.conf"),
		HWIDs:         filepath.Join(tmp, "hwids"),
		EFIVarsDir:    filepath.Join(tmp, "efivars"),
		MaxSnapshots:  6,
		EFIArch:       "x64",
		TestMode:      true,
		Stdout:        io.Discard,
		Stderr:        &errBuf,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				}
				return CmdResult{}
			},
		},
	}

	// CmdSync must skip pruning current/ and preserve current/linux-omarchy and its UKI.
	if err := s.CmdSync(); err != nil {
		t.Fatalf("CmdSync failed with empty pkgbase: %v", err)
	}
	if s.currentImage("linux-omarchy") != "live" {
		t.Fatalf("CmdSync pruned current/linux-omarchy despite empty pkgbase: got %q", s.currentImage("linux-omarchy"))
	}
	liveUKI := filepath.Join(esp, "EFI/Linux/omarchy-01234567-live.efi")
	if !FileNonEmpty(liveUKI) {
		t.Fatalf("CmdSync dropped UKI for current/linux-omarchy (%s)", liveUKI)
	}

	// CmdVerify in UKI mode must fail when an empty pkgbase is present.
	errBuf.Reset()
	if err := s.CmdVerify(); err == nil {
		t.Fatal("UKI CmdVerify must fail when a kernel has an empty pkgbase")
	}
	if !strings.Contains(errBuf.String(), "empty pkgbase") {
		t.Fatalf("expected empty pkgbase message on stderr, got %q", errBuf.String())
	}

	// CmdVerify must also fail when preferred kernel's pkgbase is deleted/missing.
	os.Remove(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"))
	errBuf.Reset()
	if err := s.CmdVerify(); err == nil {
		t.Fatal("UKI CmdVerify must fail when preferred kernel is missing from RootKernels")
	}
	if !strings.Contains(errBuf.String(), "Preferred kernel linux-omarchy is not installed") {
		t.Fatalf("expected missing preferred kernel message, got %q", errBuf.String())
	}

	// Secure Boot CmdVerify must also fail when preferred kernel is missing or has an empty pkgbase.
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsecure_boot=enabled\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz.signed"), []byte("ks"), 0o644)
	s.CAPEM = caPEM
	s.CASHA256 = DefaultCASHA256
	s.DeferDefault = true
	pubDir := filepath.Join(esp, "omarchy-01234567/live")
	os.MkdirAll(pubDir, 0o755)
	os.MkdirAll(filepath.Join(esp, "loader/entries"), 0o755)
	os.WriteFile(filepath.Join(pubDir, "vmlinuz"), []byte("ks"), 0o644)
	os.WriteFile(filepath.Join(pubDir, "initramfs.img"), []byte("i"), 0o644)
	confName := type1ConfName("01234567", "live", "omarchy")
	os.WriteFile(filepath.Join(esp, "loader/entries", confName), []byte("linux   /omarchy-01234567/live/vmlinuz\ninitrd  /omarchy-01234567/live/initramfs.img\noptions root=UUID=1\n"), 0o644)
	s.SecureBootSwitches = nil

	errBuf.Reset()
	if err := s.CmdVerify(); err == nil {
		t.Fatal("Secure Boot CmdVerify must fail when preferred kernel is missing from RootKernels")
	}
	if !strings.Contains(errBuf.String(), "Preferred kernel linux-omarchy is not installed") {
		t.Fatalf("expected SB missing preferred kernel message, got %q", errBuf.String())
	}

	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte(""), 0o644)
	errBuf.Reset()
	if err := s.CmdVerify(); err == nil {
		t.Fatal("Secure Boot CmdVerify must fail when an empty pkgbase is present")
	}
	if !strings.Contains(errBuf.String(), "empty pkgbase") {
		t.Fatalf("expected SB empty pkgbase message, got %q", errBuf.String())
	}
}

func TestCmdSyncSkipsInvalidSnapshotAndBackupCmdline(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/bad"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/1/snapshot"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/2/snapshot"), 0o755)
	os.MkdirAll(filepath.Join(top, "@backup-1"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/1/omarchy-boot-image"), []byte("bad\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/2/omarchy-boot-image"), []byte("live\n"), 0o644)

	for _, img := range []struct{ name, cmd string }{
		{"live", "root=UUID=1 rootflags=subvol=@ rw"},
		{"bad", "root=UUID=1 rootflags=subvolid=256,subvol=@ rw"},
	} {
		d := filepath.Join(store, "images", img.name)
		os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE="+img.cmd+"\n"), 0o644)
	}
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\nbackup=@backup-1\nbackup_image=bad\nbackup_date=Nov 1\n"), 0o644)

	var errBuf bytes.Buffer
	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		UKIConfig:     filepath.Join(tmp, "uki.conf"),
		HWIDs:         filepath.Join(tmp, "hwids"),
		EFIVarsDir:    filepath.Join(tmp, "efivars"),
		MaxSnapshots:  6,
		EFIArch:       "x64",
		TestMode:      true,
		Stdout:        io.Discard,
		Stderr:        &errBuf,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				}
				return CmdResult{}
			},
		},
	}

	if err := s.CmdSync(); err != nil {
		t.Fatalf("CmdSync aborted on bad snapshot/backup cmdline: %v", err)
	}
	entries, err := os.ReadFile(filepath.Join(store, "entries"))
	if err != nil {
		t.Fatal(err)
	}
	if !strings.Contains(string(entries), "omarchy\t") || !strings.Contains(string(entries), "snapshot-2\t") {
		t.Fatalf("healthy live and snapshot-2 entries missing:\n%s", string(entries))
	}
	if strings.Contains(string(entries), "snapshot-1\t") || strings.Contains(string(entries), "backup\t") {
		t.Fatalf("invalid snapshot-1 or backup entry should have been skipped:\n%s", string(entries))
	}
	if !strings.Contains(errBuf.String(), "skipping snapshot 1") || !strings.Contains(errBuf.String(), "skipping backup @backup-1") {
		t.Fatalf("expected warnings for skipped snapshot and backup, got %q", errBuf.String())
	}
}

func TestRestoreStageSecureBootRequiresCoreForWrapper(t *testing.T) {
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")
	if !IsRegularFile(caPEM) {
		t.Fatalf("committed Root CA PEM missing at %s", caPEM)
	}

	setupSBStage := func(t *testing.T, syncContent string, coreRelPath string, coreMode os.FileMode) *Syncer {
		t.Helper()
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		snapRoot := filepath.Join(top, "@/.snapshots/5/snapshot")

		os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
		os.MkdirAll(filepath.Join(snapRoot, "usr/lib/modules/7.2"), 0o755)
		os.MkdirAll(filepath.Join(snapRoot, "usr/bin"), 0o755)
		os.MkdirAll(filepath.Join(snapRoot, "usr/lib/systemd/boot/efi"), 0o755)
		os.MkdirAll(esp, 0o755)

		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte("live\n"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/vmlinuz.signed"), []byte("ks"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
		KVSet(filepath.Join(store, "state"), "phase", "active")
		KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")
		KVSet(filepath.Join(store, "state"), "secure_boot", "enabled")

		os.WriteFile(filepath.Join(snapRoot, "usr/bin/omarchy-boot-sync"), []byte(syncContent), 0o755)
		if coreRelPath != "" {
			cp := filepath.Join(snapRoot, coreRelPath)
			os.MkdirAll(filepath.Dir(cp), 0o755)
			os.WriteFile(cp, []byte("#!/bin/sh\n"), coreMode)
			os.Chmod(cp, coreMode)
		}
		// Intentionally omit sbverify so a snapshot passing the core check stops at sbverify.
		return &Syncer{
			Store:         store,
			ESP:           esp,
			Boot:          esp,
			Top:           top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			CAPEM:         caPEM,
			CASHA256:      DefaultCASHA256,
			LoaderName:    "systemd-bootx64.efi",
			TestMode:      true,
			Stdout:        io.Discard,
			Stderr:        io.Discard,
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					if name == "lsinitcpio" {
						return CmdResult{Stdout: "hooks/omarchy-restore\n"}
					}
					return CmdResult{}
				},
			},
		}
	}

	wrapper := "#!/bin/bash\n# effective_secure_boot: provided by omarchy-boot-core\nexec omarchy-boot-core sync \"$@\"\n"

	// Wrapper without omarchy-boot-core binary is rejected.
	sMissing := setupSBStage(t, wrapper, "", 0)
	if err := sMissing.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), "omarchy-boot-core") {
		t.Fatalf("expected missing omarchy-boot-core error, got %v", err)
	}

	// Wrapper with non-executable omarchy-boot-core is rejected.
	sNonExec := setupSBStage(t, wrapper, "usr/bin/omarchy-boot-core", 0o644)
	if err := sNonExec.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), "omarchy-boot-core") {
		t.Fatalf("expected non-executable omarchy-boot-core error, got %v", err)
	}

	// Wrapper with omarchy-boot-core outside /usr/bin (e.g. /usr/share/omarchy/bin) is rejected
	// because omarchy-boot-confirm.service only resolves /usr/bin on PATH.
	for _, rel := range []string{"usr/share/omarchy/bin/omarchy-boot-core", "bin/omarchy-boot-core"} {
		sOffPath := setupSBStage(t, wrapper, rel, 0o755)
		if err := sOffPath.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), "omarchy-boot-core") {
			t.Fatalf("with %s alone, expected omarchy-boot-core rejection, got %v", rel, err)
		}
	}

	// Wrapper with executable /usr/bin/omarchy-boot-core passes core check (reaches sbverify check).
	sOK := setupSBStage(t, wrapper, "usr/bin/omarchy-boot-core", 0o755)
	if err := sOK.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), "sbverify") {
		t.Fatalf("with executable usr/bin/omarchy-boot-core, expected readiness check to advance past core check to sbverify, got %v", err)
	}

	// Legacy Bash omarchy-boot-sync with effective_secure_boot does not require omarchy-boot-core.
	legacy := "#!/bin/bash\neffective_secure_boot() { :; }\n"
	sLegacy := setupSBStage(t, legacy, "", 0)
	if err := sLegacy.CmdRestoreStage([]string{"5"}); err == nil || !strings.Contains(err.Error(), "sbverify") {
		t.Fatalf("legacy Bash omarchy-boot-sync should pass without omarchy-boot-core, got %v", err)
	}
}

func TestRestoreStagePreRenameFailurePreservesFailedJournal(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	snapRoot := filepath.Join(top, "@/.snapshots/5/snapshot")
	restoreDir := filepath.Join(store, "restore")

	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(restoreDir, 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(snapRoot, "usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte("live\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	KVSet(filepath.Join(store, "state"), "phase", "active")
	KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")

	journal := filepath.Join(restoreDir, "journal")
	existingJournal := "TX=20250101000000\nSTATE=failed\nSTAGED=@restore-20250101000000\nERROR=previous failure\n"
	os.WriteFile(journal, []byte(existingJournal), 0o644)

	deleted := false
	s := &Syncer{
		Store:         store,
		ESP:           esp,
		Boot:          esp,
		Top:           top,
		SleepConfDir:  filepath.Join(tmp, "sleep.conf.d"),
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		TestMode:      true,
		Stdout:        &bytes.Buffer{},
		Stderr:        &bytes.Buffer{},
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "lsinitcpio":
					return CmdResult{Stdout: "hooks/omarchy-restore\n"}
				case "btrfs":
					if slices.Contains(args, "show") {
						return CmdResult{Stdout: "\tSubvolume ID: 256\n\tUUID: uuid-1\n"}
					}
					if slices.Contains(args, "snapshot") {
						os.MkdirAll(args[len(args)-1], 0o755)
						return CmdResult{}
					}
					if slices.Contains(args, "delete") {
						deleted = true
						return CmdResult{}
					}
				}
				return CmdResult{}
			},
		},
	}

	origRename := renameFile
	renameFile = func(oldpath, newpath string) error {
		if newpath == journal {
			return fmt.Errorf("simulated pre-rename failure")
		}
		return origRename(oldpath, newpath)
	}
	t.Cleanup(func() { renameFile = origRename })

	if err := s.CmdRestoreStage([]string{"5"}); err == nil {
		t.Fatal("expected CmdRestoreStage to fail on pre-rename journal error")
	}
	if !deleted {
		t.Fatal("expected staged subvolume to be deleted on pre-rename failure")
	}
	got, err := os.ReadFile(journal)
	if err != nil {
		t.Fatalf("preexisting STATE=failed journal was deleted on pre-rename error: %v", err)
	}
	if string(got) != existingJournal {
		t.Fatalf("preexisting STATE=failed journal was altered: got %q, want %q", string(got), existingJournal)
	}
}

func TestCmdSyncUnbootableSnapshotsDoNotCrowdOutBootable(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/bad"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	for _, img := range []struct{ name, cmd string }{
		{"live", "root=UUID=1 rootflags=subvol=@ rw"},
		{"bad", "root=UUID=1 rootflags=subvolid=256,subvol=@ rw"},
	} {
		d := filepath.Join(store, "images", img.name)
		os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE="+img.cmd+"\n"), 0o644)
	}
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\n"), 0o644)

	// Snapshots 4 & 3 are newer but unbootable (subvolid=); 2 & 1 are older and bootable.
	for _, snap := range []struct {
		num string
		img string
	}{
		{"4", "bad"},
		{"3", "bad"},
		{"2", "live"},
		{"1", "live"},
	} {
		dir := filepath.Join(top, "@/.snapshots", snap.num)
		os.MkdirAll(filepath.Join(dir, "snapshot"), 0o755)
		os.WriteFile(filepath.Join(dir, "omarchy-boot-image"), []byte(snap.img+"\n"), 0o644)
	}

	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		UKIConfig:     filepath.Join(tmp, "uki.conf"),
		HWIDs:         filepath.Join(tmp, "hwids"),
		EFIVarsDir:    filepath.Join(tmp, "efivars"),
		MaxSnapshots:  2,
		EFIArch:       "x64",
		TestMode:      true,
		Stdout:        io.Discard,
		Stderr:        io.Discard,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				}
				return CmdResult{}
			},
		},
	}

	if err := s.CmdSync(); err != nil {
		t.Fatalf("CmdSync failed: %v", err)
	}
	entries, err := os.ReadFile(filepath.Join(store, "entries"))
	if err != nil {
		t.Fatal(err)
	}
	text := string(entries)
	if !strings.Contains(text, "snapshot-2\t") || !strings.Contains(text, "snapshot-1\t") {
		t.Fatalf("older bootable snapshots 2 and 1 were crowded out by newer unbootable snapshots:\n%s", text)
	}
	if strings.Contains(text, "snapshot-4\t") || strings.Contains(text, "snapshot-3\t") {
		t.Fatalf("unbootable snapshots 4 or 3 should not be published:\n%s", text)
	}
}

func TestRestoreCommitDefersWhenBootedRootNotBtrfsSubvolume(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	commitRoot := filepath.Join(tmp, "overlay-root")
	os.MkdirAll(filepath.Join(store, "restore"), 0o755)
	os.MkdirAll(filepath.Join(top, "@"), 0o755)
	os.MkdirAll(commitRoot, 0o755)

	journal := filepath.Join(store, "restore/journal")
	os.WriteFile(journal, []byte("TX=1\nSTATE=swapped\nSOURCE=5\nSTAGED_UUID=uuid-restored\nIMAGE=live\nBACKUP=@backup-1\nPREVIOUS_IMAGE=live\n"), 0o644)

	var errBuf bytes.Buffer
	s := &Syncer{
		Store:      store,
		Top:        top,
		CommitRoot: commitRoot,
		TestMode:   true,
		Stdout:     io.Discard,
		Stderr:     &errBuf,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "btrfs" && slices.Contains(args, "show") {
					target := args[len(args)-1]
					if target == filepath.Join(top, "@") {
						return CmdResult{Stdout: "\tUUID: uuid-restored\n"}
					}
					// Simulate overlayfs/non-btrfs booted root.
					return CmdResult{ExitCode: 1, Stderr: "ERROR: not a btrfs filesystem\n"}
				}
				return CmdResult{}
			},
		},
	}

	if err := s.CmdRestoreCommit(); err != nil {
		t.Fatalf("CmdRestoreCommit should return nil when booted root is not a btrfs subvolume, got: %v", err)
	}
	if !strings.Contains(errBuf.String(), "this boot isn't the restored root; the restore commits on its next boot") {
		t.Fatalf("expected defer message on stderr, got %q", errBuf.String())
	}
	if !IsRegularFile(journal) {
		t.Fatal("restore journal must remain intact for the next boot")
	}
}

func TestRootKernelsIgnoresUnownedEmptyPkgbase(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	root := filepath.Join(top, "@")
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/7.1-leftover"), 0o755)
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/7.2-owned"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/Linux"), 0o755)
	os.MkdirAll(filepath.Join(esp, "loader"), 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(root, "usr/lib/modules/7.1-leftover/pkgbase"), []byte(""), 0o644)
	os.WriteFile(filepath.Join(root, "usr/lib/modules/7.2-owned/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2-owned\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\n"), 0o644)
	os.WriteFile(filepath.Join(esp, "EFI/Linux/omarchy-01234567-live.efi"), []byte("uki"), 0o644)
	os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default omarchy-01234567-live.efi\n"), 0o644)

	var errBuf bytes.Buffer
	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		TestMode:      true,
		Stdout:        io.Discard,
		Stderr:        &errBuf,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "pacman" {
					target := args[len(args)-1]
					if strings.Contains(target, "7.2-owned") {
						return CmdResult{ExitCode: 0}
					}
					return CmdResult{ExitCode: 1}
				}
				return CmdResult{}
			},
		},
	}

	kernels, incomplete, err := s.RootKernels(root)
	if err != nil {
		t.Fatalf("RootKernels failed: %v", err)
	}
	if incomplete {
		t.Fatal("unowned leftover module tree with empty pkgbase must NOT set incomplete=true")
	}
	if len(kernels) != 1 || kernels[0].Pkgbase != "linux-omarchy" || kernels[0].Kver != "7.2-owned" {
		t.Fatalf("unexpected kernels: %+v", kernels)
	}
	if errBuf.Len() != 0 {
		t.Fatalf("unexpected stderr warning for unowned leftover pkgbase: %q", errBuf.String())
	}
	if err := s.CmdVerify(); err != nil {
		t.Fatalf("CmdVerify failed despite healthy owned kernel: %v (stderr=%q)", err, errBuf.String())
	}
}

func TestBrokenCurrentLinkPrunedAndIgnoredEvenWhenIncomplete(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/lts"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/nomanifest"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/6.6"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	// Empty pkgbase on 7.2 causes incomplete=true; 6.6 is healthy linux-lts.
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte(""), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/6.6/pkgbase"), []byte("linux-lts\n"), 0o644)

	os.WriteFile(filepath.Join(store, "images/lts/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/lts/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/lts/manifest"), []byte("PKGBASE=linux-lts\nKVER=6.6\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)

	// Broken links: dangling target and image dir without manifest.
	os.Symlink("../images/gone", filepath.Join(store, "current/linux-omarchy"))
	os.Symlink("../images/nomanifest", filepath.Join(store, "current/linux-zen"))
	os.Symlink("../images/lts", filepath.Join(store, "current/linux-lts"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\n"), 0o644)

	var errBuf bytes.Buffer
	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		UKIConfig:     filepath.Join(tmp, "uki.conf"),
		HWIDs:         filepath.Join(tmp, "hwids"),
		EFIVarsDir:    filepath.Join(tmp, "efivars"),
		MaxSnapshots:  6,
		EFIArch:       "x64",
		TestMode:      true,
		Stdout:        io.Discard,
		Stderr:        &errBuf,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				}
				return CmdResult{}
			},
		},
	}

	if got := s.currentImage("linux-omarchy"); got != "" {
		t.Fatalf("dangling current/linux-omarchy must return empty image, got %q", got)
	}
	if got := s.currentImage("linux-zen"); got != "" {
		t.Fatalf("manifest-less current/linux-zen must return empty image, got %q", got)
	}
	pref, err := s.PreferredKernel(s.LiveRoot())
	if err != nil {
		t.Fatalf("PreferredKernel failed: %v", err)
	}
	if pref != "linux-lts" {
		t.Fatalf("PreferredKernel must ignore broken links and pick linux-lts, got %q", pref)
	}

	if err := s.CmdSync(); err != nil {
		t.Fatalf("CmdSync failed with broken current/* links and incomplete=true: %v", err)
	}
	if IsSymlink(filepath.Join(store, "current/linux-omarchy")) {
		t.Fatal("dangling current/linux-omarchy link should have been pruned even when incomplete=true")
	}
	if IsSymlink(filepath.Join(store, "current/linux-zen")) {
		t.Fatal("manifest-less current/linux-zen link should have been pruned even when incomplete=true")
	}
	if s.currentImage("linux-lts") != "lts" {
		t.Fatalf("healthy current/linux-lts was disturbed: got %q", s.currentImage("linux-lts"))
	}
	if !FileNonEmpty(filepath.Join(esp, "EFI/Linux/omarchy-01234567-lts.efi")) {
		t.Fatal("healthy linux-lts UKI was not published")
	}
}

func TestRestoreCommitUnownedRestoredKernelAndStaleOtherPrune(t *testing.T) {
	t.Run("commits when restored kernel modules exist even if pacman -Qo fails", func(t *testing.T) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		commitRoot := filepath.Join(top, "@")

		os.MkdirAll(filepath.Join(store, "restore"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(store, "images/restored"), 0o755)
		os.MkdirAll(filepath.Join(store, "images/old"), 0o755)
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/7.1"), 0o755)
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/6.12.20"), 0o755)
		os.MkdirAll(esp, 0o755)

		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(commitRoot, "usr/lib/modules/7.1/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(commitRoot, "usr/lib/modules/6.12.20/pkgbase"), []byte("linux-lts\n"), 0o644)

		for _, img := range []struct{ name, kver string }{{"restored", "7.1"}, {"old", "7.2"}} {
			d := filepath.Join(store, "images", img.name)
			os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
			os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
			os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER="+img.kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		}
		os.Symlink("../images/old", filepath.Join(store, "current/linux-omarchy"))
		os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(store, "restore/journal"), []byte("TX=1\nSTATE=swapped\nSOURCE=8\nSTAGED_UUID=restored-uuid\nIMAGE=restored\nBACKUP=@backup-1\nPREVIOUS_IMAGE=old\n"), 0o644)

		ownedRestored := false
		var outBuf bytes.Buffer
		s := &Syncer{
			Store: store, ESP: esp, Boot: esp, Top: top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    filepath.Join(tmp, "efivars"),
			SleepConfDir:  filepath.Join(tmp, "sleep.conf.d"),
			CommitRoot:    commitRoot,
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        &outBuf,
			Stderr:        io.Discard,
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "btrfs":
						if slices.Contains(args, "show") {
							return CmdResult{Stdout: "\tUUID: restored-uuid\n"}
						}
					case "pacman":
						// Only 6.12.20 starts out owned in commitRoot.
						target := args[len(args)-1]
						if strings.Contains(target, "6.12.20") || (ownedRestored && strings.Contains(target, "/7.1/")) {
							return CmdResult{ExitCode: 0}
						}
						return CmdResult{ExitCode: 1}
					case "ukify":
						for _, a := range args {
							if out, ok := strings.CutPrefix(a, "--output="); ok {
								os.WriteFile(out, []byte("uki"), 0o644)
							}
						}
					case "df":
						return CmdResult{Stdout: "Avail\n1073741824\n"}
					}
					return CmdResult{}
				},
			},
		}

		os.MkdirAll(filepath.Join(store, "images/lts"), 0o755)
		os.WriteFile(filepath.Join(store, "images/lts/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/lts/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/lts/manifest"), []byte("PKGBASE=linux-lts\nKVER=6.12.20\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		os.Symlink("../images/lts", filepath.Join(store, "current/linux-lts"))
		if os.Geteuid() != 0 {
			manifest := filepath.Join(store, "images/lts/manifest")
			if err := os.Chmod(manifest, 0); err != nil {
				t.Fatal(err)
			}
			if err := s.CmdRestoreCommit(); err == nil || !IsSymlink(filepath.Join(store, "current/linux-lts")) {
				t.Fatalf("unreadable manifest must stop restore without unlinking linux-lts: %v", err)
			}
			if err := os.Chmod(manifest, 0o644); err != nil {
				t.Fatal(err)
			}
		}
		if err := s.CmdRestoreCommit(); err != nil {
			t.Fatalf("CmdRestoreCommit stalled on unowned restored kernel: %v", err)
		}
		if strings.TrimSpace(outBuf.String()) != "restored: 8" {
			t.Fatalf("unexpected stdout: %q", outBuf.String())
		}
		if !IsRegularFile(filepath.Join(store, "restore/done-1")) {
			t.Fatal("expected done-1 journal")
		}
		if s.currentImage("linux-omarchy") != "restored" {
			t.Fatalf("expected current/linux-omarchy -> restored, got %q", s.currentImage("linux-omarchy"))
		}
		if !FileNonEmpty(filepath.Join(esp, "EFI/Linux/omarchy-01234567-restored.efi")) {
			t.Fatal("expected restored linux-omarchy UKI to remain published after CmdSync")
		}
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync after restore failed: %v", err)
		}
		if err := s.CmdVerify(); err != nil {
			t.Fatalf("CmdVerify failed on restored preferred kernel: %v", err)
		}

		// Pacman can still own modules.builtin after pkgbase disappears.
		ownedRestored = true
		if err := os.Remove(filepath.Join(commitRoot, "usr/lib/modules/7.1/pkgbase")); err != nil {
			t.Fatal(err)
		}
		if err := s.CmdSync(); err != nil {
			t.Fatal(err)
		}
		if s.currentImage("linux-omarchy") != "restored" {
			t.Fatal("lost the restored kernel without pkgbase")
		}
		pkgFile := filepath.Join(commitRoot, "usr/lib/modules/7.1/pkgbase")
		if err := os.Mkdir(pkgFile, 0o755); err != nil {
			t.Fatal(err)
		}
		if err := s.pruneCurrent(commitRoot); err == nil {
			t.Error("prune ignored a pkgbase read error")
		}
		if pin, _ := s.stateGet("restored_kernel"); pin != "linux-omarchy 7.1" || s.currentImage("linux-omarchy") != "restored" {
			t.Fatal("pkgbase read error lost the pin or current image")
		}
		if err := os.Remove(pkgFile); err != nil {
			t.Fatal(err)
		}
		ownedRestored = false
		if err := os.WriteFile(pkgFile, []byte("linux-omarchy\n"), 0o644); err != nil {
			t.Fatal(err)
		}

		// Removing the last owned kernel (linux-lts) must NOT clear restored_kernel
		// while linux-omarchy is still unowned, so later installing another kernel
		// (linux-zen) keeps the restored default intact.
		os.RemoveAll(filepath.Join(commitRoot, "usr/lib/modules/6.12.20"))
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync after removing linux-lts failed: %v", err)
		}
		if pin, _ := s.stateGet("restored_kernel"); pin != "linux-omarchy 7.1" {
			t.Fatalf("restored_kernel pin cleared prematurely when no owned kernels remained: got %q", pin)
		}
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/6.12.20-zen"), 0o755)
		os.WriteFile(filepath.Join(commitRoot, "usr/lib/modules/6.12.20-zen/pkgbase"), []byte("linux-zen\n"), 0o644)
		os.MkdirAll(filepath.Join(store, "images/zen"), 0o755)
		os.WriteFile(filepath.Join(store, "images/zen/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/zen/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/zen/manifest"), []byte("PKGBASE=linux-zen\nKVER=6.12.20-zen\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		os.Symlink("../images/zen", filepath.Join(store, "current/linux-zen"))
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync after installing linux-zen failed: %v", err)
		}
		if s.currentImage("linux-omarchy") != "restored" {
			t.Fatalf("restored default linux-omarchy disappeared after installing linux-zen: got %q", s.currentImage("linux-omarchy"))
		}
		if err := s.CmdVerify(); err != nil {
			t.Fatalf("CmdVerify failed after installing linux-zen alongside restored linux-omarchy: %v", err)
		}
	})

	t.Run("removed preferred kernel with leftover kernel-modules-hook pkgbase is pruned", func(t *testing.T) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		liveRoot := filepath.Join(top, "@")

		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(liveRoot, "usr/lib/modules/7.1"), 0o755)
		os.MkdirAll(filepath.Join(liveRoot, "usr/lib/modules/6.12.20"), 0o755)
		os.MkdirAll(esp, 0o755)
		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(liveRoot, "usr/lib/modules/7.1/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(liveRoot, "usr/lib/modules/6.12.20/pkgbase"), []byte("linux-lts\n"), 0o644)

		for _, img := range []struct{ name, pkg, kver string }{
			{"omarchy", "linux-omarchy", "7.1"},
			{"lts", "linux-lts", "6.12.20"},
		} {
			d := filepath.Join(store, "images", img.name)
			os.MkdirAll(d, 0o755)
			os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
			os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
			os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE="+img.pkg+"\nKVER="+img.kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
			os.Symlink("../images/"+img.name, filepath.Join(store, "current", img.pkg))
		}
		os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-lts\n"), 0o644)

		s := &Syncer{
			Store: store, ESP: esp, Boot: esp, Top: top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    filepath.Join(tmp, "efivars"),
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        io.Discard,
			Stderr:        io.Discard,
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "pacman":
						// Only linux-omarchy (7.1) is owned; linux-lts (6.12.20) was removed and left by kernel-modules-hook.
						if strings.Contains(args[len(args)-1], "7.1") {
							return CmdResult{ExitCode: 0}
						}
						return CmdResult{ExitCode: 1}
					case "ukify":
						for _, a := range args {
							if out, ok := strings.CutPrefix(a, "--output="); ok {
								os.WriteFile(out, []byte("uki"), 0o644)
							}
						}
					case "df":
						return CmdResult{Stdout: "Avail\n1073741824\n"}
					}
					return CmdResult{}
				},
			},
		}
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync failed: %v", err)
		}
		if s.currentImage("linux-lts") != "" {
			t.Fatalf("removed linux-lts must be pruned even when unowned modules remain: got %q", s.currentImage("linux-lts"))
		}
		loaderConf, _ := os.ReadFile(filepath.Join(esp, "loader/loader.conf"))
		if !strings.Contains(string(loaderConf), "omarchy-01234567-omarchy.efi") {
			t.Fatalf("loader.conf default should move to linux-omarchy, got %q", string(loaderConf))
		}
	})

	t.Run("owned empty pkgbase falls back to older unowned module tree with incomplete=true", func(t *testing.T) {
		tmp := t.TempDir()
		root := filepath.Join(tmp, "root")
		os.MkdirAll(filepath.Join(root, "usr/lib/modules/6.19.1"), 0o755)
		os.MkdirAll(filepath.Join(root, "usr/lib/modules/6.18.9"), 0o755)
		os.WriteFile(filepath.Join(root, "usr/lib/modules/6.19.1/pkgbase"), []byte("\n"), 0o644)
		os.WriteFile(filepath.Join(root, "usr/lib/modules/6.18.9/pkgbase"), []byte("linux-omarchy\n"), 0o644)

		s := &Syncer{
			Stdout: io.Discard,
			Stderr: io.Discard,
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					if name == "pacman" && strings.Contains(args[len(args)-1], "6.19.1") {
						return CmdResult{ExitCode: 0}
					}
					return CmdResult{ExitCode: 1}
				},
			},
		}
		kernels, incomplete, err := s.RootKernels(root)
		if err != nil {
			t.Fatalf("RootKernels should fall back to older unowned tree instead of erroring: %v", err)
		}
		if !incomplete {
			t.Fatal("expected incomplete=true when only owned tree has empty pkgbase")
		}
		if len(kernels) != 1 || kernels[0].Pkgbase != "linux-omarchy" || kernels[0].Kver != "6.18.9" {
			t.Fatalf("unexpected kernels: %+v", kernels)
		}
	})

	t.Run("prunes stale other current link whose kver dir is absent even when incomplete=true", func(t *testing.T) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		commitRoot := filepath.Join(tmp, "commit-root")

		os.MkdirAll(filepath.Join(store, "restore"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(store, "images/restored"), 0o755)
		os.MkdirAll(filepath.Join(store, "images/lts-new"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.1"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/6.12.20"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/9.9-empty"), 0o755)
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/7.1"), 0o755)
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/6.12.20"), 0o755)
		os.MkdirAll(filepath.Join(commitRoot, "usr/lib/modules/9.9-empty"), 0o755)
		os.MkdirAll(esp, 0o755)

		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		for _, r := range []string{filepath.Join(top, "@"), commitRoot} {
			os.WriteFile(filepath.Join(r, "usr/lib/modules/7.1/pkgbase"), []byte("linux-omarchy\n"), 0o644)
			os.WriteFile(filepath.Join(r, "usr/lib/modules/6.12.20/pkgbase"), []byte("linux-lts\n"), 0o644)
			os.WriteFile(filepath.Join(r, "usr/lib/modules/9.9-empty/pkgbase"), []byte(""), 0o644)
		}

		for _, img := range []struct{ name, pkgbase, kver string }{
			{"restored", "linux-omarchy", "7.1"},
			{"lts-new", "linux-lts", "6.12.30"},
		} {
			d := filepath.Join(store, "images", img.name)
			os.WriteFile(filepath.Join(d, "vmlinuz"), []byte("k"), 0o644)
			os.WriteFile(filepath.Join(d, "initramfs.img"), []byte("i"), 0o644)
			os.WriteFile(filepath.Join(d, "manifest"), []byte("PKGBASE="+img.pkgbase+"\nKVER="+img.kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		}
		os.Symlink("../images/lts-new", filepath.Join(store, "current/linux-lts"))
		os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-lts\n"), 0o644)
		os.WriteFile(filepath.Join(store, "restore/journal"), []byte("TX=1\nSTATE=swapped\nSOURCE=8\nSTAGED_UUID=restored-uuid\nIMAGE=restored\nBACKUP=@backup-1\nPREVIOUS_IMAGE=lts-new\n"), 0o644)

		var outBuf bytes.Buffer
		s := &Syncer{
			Store: store, ESP: esp, Boot: esp, Top: top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    filepath.Join(tmp, "efivars"),
			SleepConfDir:  filepath.Join(tmp, "sleep.conf.d"),
			CommitRoot:    commitRoot,
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        &outBuf,
			Stderr:        io.Discard,
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "btrfs":
						if slices.Contains(args, "show") {
							return CmdResult{Stdout: "\tUUID: restored-uuid\n"}
						}
					case "pacman":
						return CmdResult{ExitCode: 0}
					case "ukify":
						for _, a := range args {
							if out, ok := strings.CutPrefix(a, "--output="); ok {
								os.WriteFile(out, []byte("uki"), 0o644)
							}
						}
					case "df":
						return CmdResult{Stdout: "Avail\n1073741824\n"}
					}
					return CmdResult{}
				},
			},
		}

		if err := s.CmdRestoreCommit(); err != nil {
			t.Fatalf("CmdRestoreCommit failed: %v", err)
		}
		if IsSymlink(filepath.Join(store, "current/linux-lts")) {
			t.Fatal("stale current/linux-lts (6.12.30) must be pruned when only 6.12.20 exists, even with incomplete=true")
		}
		if pref, err := s.stateGet("preferred"); err != nil || pref != "linux-omarchy" {
			t.Fatalf("preferred should switch to restored linux-omarchy, got %q err=%v", pref, err)
		}
		if def := s.loaderDefaultFile(); def != "omarchy-01234567-restored.efi" {
			t.Fatalf("loader default should be restored UKI, got %q", def)
		}
	})
}

func TestBootableSnapshotsSkipsImageMissingInitramfs(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/bad-subvolid"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/missing-initrd"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(esp, 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)

	// Healthy image.
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)

	// Invalid subvolid= image.
	os.WriteFile(filepath.Join(store, "images/bad-subvolid/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/bad-subvolid/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/bad-subvolid/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvolid=256,subvol=@ rw\n"), 0o644)

	// Broken image missing initramfs.img.
	os.WriteFile(filepath.Join(store, "images/missing-initrd/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/missing-initrd/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)

	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\n"), 0o644)

	for _, snap := range []struct{ num, img string }{
		{"3", "bad-subvolid"},
		{"2", "missing-initrd"},
		{"1", "live"},
	} {
		dir := filepath.Join(top, "@/.snapshots", snap.num)
		os.MkdirAll(filepath.Join(dir, "snapshot"), 0o755)
		os.WriteFile(filepath.Join(dir, "omarchy-boot-image"), []byte(snap.img+"\n"), 0o644)
	}

	s := &Syncer{
		Store: store, ESP: esp, Boot: esp, Top: top,
		MachineIDFile: filepath.Join(tmp, "machine-id"),
		UKIConfig:     filepath.Join(tmp, "uki.conf"),
		HWIDs:         filepath.Join(tmp, "hwids"),
		EFIVarsDir:    filepath.Join(tmp, "efivars"),
		MaxSnapshots:  1,
		EFIArch:       "x64",
		TestMode:      true,
		Stdout:        io.Discard,
		Stderr:        io.Discard,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				}
				return CmdResult{}
			},
		},
	}

	if err := s.CmdSync(); err != nil {
		t.Fatalf("CmdSync failed on snapshot missing initramfs.img: %v", err)
	}
	entries, err := os.ReadFile(filepath.Join(store, "entries"))
	if err != nil {
		t.Fatal(err)
	}
	text := string(entries)
	if !strings.Contains(text, "snapshot-1\t") {
		t.Fatalf("healthy snapshot-1 was crowded out by broken snapshot-2:\n%s", text)
	}
	if strings.Contains(text, "snapshot-2\t") || strings.Contains(text, "snapshot-3\t") {
		t.Fatalf("unbootable snapshot-2 or snapshot-3 should not be published:\n%s", text)
	}
}

func TestBootableSnapshotsReadError(t *testing.T) {
	s := &Syncer{TestMode: true, LiveRootOverride: t.TempDir(), Store: t.TempDir(), MaxSnapshots: 1}
	if err := os.WriteFile(s.snapshotsDir(), nil, 0o644); err != nil {
		t.Fatal(err)
	}
	if _, err := s.bootableSnapshots(); err == nil {
		t.Fatal("treated failed snapshot listing as an empty set")
	}
}

func TestRestoredPinKeepsEmptyPkgbase(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	root := filepath.Join(tmp, "root")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/7.2"), 0o755)
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/6.6"), 0o755)

	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("restored_kernel=linux-omarchy 7.2\n"), 0o644)
	// Empty pkgbase on restored kernel; only linux-lts has a package-owned tree.
	os.WriteFile(filepath.Join(root, "usr/lib/modules/7.2/pkgbase"), []byte("  \n"), 0o644)
	os.WriteFile(filepath.Join(root, "usr/lib/modules/6.6/pkgbase"), []byte("linux-lts\n"), 0o644)

	s := &Syncer{
		Store:    store,
		TestMode: true,
		Stdout:   io.Discard,
		Stderr:   io.Discard,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "pacman" && strings.Contains(strings.Join(args, " "), "6.6") {
					return CmdResult{}
				}
				return CmdResult{ExitCode: 1}
			},
		},
	}

	kernels, _, err := s.effectiveKernels(root)
	if err != nil {
		t.Fatalf("effectiveKernels: %v", err)
	}
	if !slices.ContainsFunc(kernels, func(k KernelInfo) bool { return k.Pkgbase == "linux-omarchy" && k.Kver == "7.2" }) {
		t.Fatalf("restored kernel with empty pkgbase was dropped: %+v", kernels)
	}
}

func TestBootableSnapshotsSkipsDirectoryPin(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)

	// Snapshot 1 is valid; snapshot 2 has a directory named omarchy-boot-image.
	os.MkdirAll(filepath.Join(top, "@/.snapshots/1/snapshot"), 0o755)
	os.WriteFile(filepath.Join(top, "@/.snapshots/1/omarchy-boot-image"), []byte("live\n"), 0o644)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/2/snapshot"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/.snapshots/2/omarchy-boot-image"), 0o755)

	s := &Syncer{Store: store, Top: top, MaxSnapshots: 6, TestMode: true, Stdout: io.Discard, Stderr: io.Discard}
	snaps, err := s.bootableSnapshots()
	if err != nil {
		t.Fatalf("bootableSnapshots failed on directory pin: %v", err)
	}
	if len(snaps) != 1 || snaps[0].Num != 1 {
		t.Fatalf("expected only snapshot 1, got %+v", snaps)
	}
	keep, err := s.retentionSet()
	if err != nil {
		t.Fatalf("retentionSet failed on directory pin: %v", err)
	}
	if !keep["live"] || len(keep) != 1 {
		t.Fatalf("expected retentionSet to keep only live, got %+v", keep)
	}
}

func TestRestoreStageRejectsFailedLsinitcpioAndSkipsBrokenCmdlineSymlinks(t *testing.T) {
	setupStage := func(t *testing.T, lsExit int, addLoop bool, swapOffset string) (*Syncer, string) {
		t.Helper()
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		top := filepath.Join(tmp, "top")
		esp := filepath.Join(tmp, "esp")
		os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.2"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/swap"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/usr/lib/modules/7.2"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/etc/cmdline.d"), 0o755)
		os.MkdirAll(esp, 0o755)

		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		swapPage := make([]byte, 4096)
		copy(swapPage[4096-10:], "SWAPSPACE2")
		os.WriteFile(filepath.Join(top, "@/swap/swapfile"), swapPage, 0o600)
		os.WriteFile(filepath.Join(top, "@/.snapshots/5/omarchy-boot-image"), []byte("live\n"), 0o644)
		os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/etc/kernel"), 0o755)
		os.WriteFile(filepath.Join(top, "@/.snapshots/5/snapshot/etc/kernel/resume.conf"), []byte("resume=UUID=2 resume_offset=111\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/.snapshots/5/snapshot/etc/cmdline.d/10-real.conf"), []byte("resume=UUID=2 resume_offset=111\n"), 0o644)
		os.Symlink("/etc/kernel/resume.conf", filepath.Join(top, "@/.snapshots/5/snapshot/etc/cmdline.d/15-abs.conf"))
		os.Symlink("/nonexistent/target.conf", filepath.Join(top, "@/.snapshots/5/snapshot/etc/cmdline.d/20-dangling.conf"))
		os.MkdirAll(filepath.Join(top, "@/.snapshots/5/snapshot/etc/cmdline.d/30-dir.conf"), 0o755)

		os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1 rootflags=subvol=@ resume=UUID=2 resume_offset=111 rw\n"), 0o644)
		os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
		os.WriteFile(filepath.Join(store, "state"), []byte("phase=active\npreferred=linux-omarchy\nsigning=off\n"), 0o644)

		s := &Syncer{
			Store: store, ESP: esp, Boot: esp, Top: top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "uki.conf"),
			HWIDs:         filepath.Join(tmp, "hwids"),
			EFIVarsDir:    filepath.Join(tmp, "efivars"),
			SleepConfDir:  filepath.Join(tmp, "sleep.conf.d"),
			MaxSnapshots:  6,
			EFIArch:       "x64",
			TestMode:      true,
			Stdout:        io.Discard,
			Stderr:        io.Discard,
			Runner: &fakeRunner{
				now: time.Date(2026, 12, 28, 12, 0, 0, 0, time.UTC),
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "cp":
						if len(args) >= 2 {
							raw, _ := os.ReadFile(args[len(args)-2])
							_ = os.WriteFile(args[len(args)-1], raw, 0o644)
						}
						return CmdResult{}
					case "lsinitcpio":
						return CmdResult{Stdout: "hooks/omarchy-restore\n", ExitCode: lsExit}
					case "btrfs":
						if len(args) >= 4 && args[1] == "subvolume" && args[2] == "snapshot" {
							// Copy snapshot dir into staged path for test.
							src, dst := args[3], args[4]
							os.MkdirAll(filepath.Join(dst, "etc/fragments"), 0o755)
							os.Symlink("/etc/fragments", filepath.Join(dst, "etc/cmdline.d"))
							os.MkdirAll(filepath.Join(dst, "etc/kernel"), 0o755)
							raw, _ := os.ReadFile(filepath.Join(src, "etc/cmdline.d/10-real.conf"))
							os.WriteFile(filepath.Join(dst, "etc/fragments/10-real.conf"), raw, 0o644)
							absRaw, _ := os.ReadFile(filepath.Join(src, "etc/kernel/resume.conf"))
							os.WriteFile(filepath.Join(dst, "etc/kernel/resume.conf"), absRaw, 0o644)
							os.Symlink("/etc/kernel/resume.conf", filepath.Join(dst, "etc/fragments/15-abs.conf"))
							os.Symlink("/home/alice/resume.conf", filepath.Join(dst, "etc/fragments/18-external.conf"))
							os.Symlink("/nonexistent/target.conf", filepath.Join(dst, "etc/fragments/20-dangling.conf"))
							if addLoop {
								os.Symlink("25-loop.conf", filepath.Join(dst, "etc/fragments/25-loop.conf"))
							}
							os.MkdirAll(filepath.Join(dst, "etc/fragments/30-dir.conf"), 0o755)
							return CmdResult{}
						}
						if len(args) >= 3 && args[0] == "inspect-internal" && args[1] == "map-swapfile" {
							return CmdResult{Stdout: swapOffset + "\n"}
						}
						if len(args) >= 2 && args[0] == "subvolume" && args[1] == "show" {
							return CmdResult{Stdout: "\tUUID:\t\t11111111-2222-3333-4444-555555555555\n\tSubvolume ID:\t\t256\n"}
						}
						return CmdResult{}
					case "ukify":
						for _, a := range args {
							if out, ok := strings.CutPrefix(a, "--output="); ok {
								os.WriteFile(out, []byte("uki"), 0o644)
							}
						}
						return CmdResult{}
					case "df":
						return CmdResult{Stdout: "Avail\n1073741824\n"}
					}
					return CmdResult{}
				},
			},
		}
		return s, top
	}

	sFail, _ := setupStage(t, 1, false, "222")
	if err := sFail.CmdRestoreStage([]string{"5"}); err == nil {
		t.Fatal("CmdRestoreStage accepted partial lsinitcpio output on non-zero exit")
	}

	sLoop, _ := setupStage(t, 0, true, "222")
	if err := sLoop.CmdRestoreStage([]string{"5"}); err == nil {
		t.Fatal("CmdRestoreStage ignored looping cmdline symlink (ELOOP) when offset changed")
	}

	// Unchanged swap offset must STILL validate fragments and reject ELOOP.
	sLoopUnchanged, _ := setupStage(t, 0, true, "111")
	if err := sLoopUnchanged.CmdRestoreStage([]string{"5"}); err == nil {
		t.Fatal("CmdRestoreStage ignored looping cmdline symlink (ELOOP) when offset was unchanged")
	}

	sOK, top := setupStage(t, 0, false, "222")
	if err := sOK.CmdRestoreStage([]string{"5"}); err != nil {
		t.Fatalf("CmdRestoreStage failed with dangling cmdline symlink/dir: %v", err)
	}
	got, err := os.ReadFile(filepath.Join(top, "@restore-20261228120000/etc/fragments/10-real.conf"))
	if err != nil || !strings.Contains(string(got), "resume_offset=222") {
		t.Fatalf("real cmdline file was not updated: got=%q err=%v", got, err)
	}
	gotAbs, err := os.ReadFile(filepath.Join(top, "@restore-20261228120000/etc/kernel/resume.conf"))
	if err != nil || !strings.Contains(string(gotAbs), "resume_offset=222") {
		t.Fatalf("in-snapshot absolute symlink target was not updated: got=%q err=%v", gotAbs, err)
	}
	// Symlinks whose target lies outside the snapshot remain untouched symlinks.
	for _, name := range []string{"18-external.conf", "20-dangling.conf"} {
		p := filepath.Join(top, "@restore-20261228120000/etc/fragments", name)
		if linfo, err := os.Lstat(p); err != nil || linfo.Mode()&os.ModeSymlink == 0 {
			t.Fatalf("external/dangling symlink %s should remain a symlink: linfo=%v err=%v", name, linfo, err)
		}
	}
}

func TestResolveInRootFollowsLinksBeforeParent(t *testing.T) {
	root := t.TempDir()
	os.MkdirAll(filepath.Join(root, "etc/kernel/subdir"), 0o755)
	os.Symlink("/etc/kernel/subdir", filepath.Join(root, "etc/alias"))
	os.Symlink("alias/../resume.conf", filepath.Join(root, "etc/cmdline"))
	want := filepath.Join(root, "etc/kernel/resume.conf")
	os.WriteFile(want, nil, 0o644)
	if got, _, err := resolveInRoot(root, "etc/cmdline"); err != nil || got != want {
		t.Fatalf("resolved cmdline to %q, want %q: %v", got, want, err)
	}
}

func TestUKICmdVerifyChecksLoaderDefault(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	top := filepath.Join(tmp, "top")
	esp := filepath.Join(tmp, "esp")
	root := filepath.Join(top, "@")
	os.MkdirAll(filepath.Join(root, "usr/lib/modules/7.4.0-1-omarchy"), 0o755)
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/Linux"), 0o755)
	os.MkdirAll(filepath.Join(esp, "loader"), 0o755)

	os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
	os.WriteFile(filepath.Join(root, "usr/lib/modules/7.4.0-1-omarchy/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("k"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("i"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.4.0-1-omarchy\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(store, "state"), []byte("preferred=linux-omarchy\nsigning=off\n"), 0o644)
	os.WriteFile(filepath.Join(esp, "EFI/Linux/omarchy-01234567-live.efi"), []byte("uki"), 0o644)

	loaderConf := filepath.Join(esp, "loader/loader.conf")
	newSyncer := func(deferDefault bool) (*Syncer, *bytes.Buffer) {
		var errBuf bytes.Buffer
		return &Syncer{
			Store: store, ESP: esp, Boot: esp, Top: top,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			TestMode:      true,
			DeferDefault:  deferDefault,
			Stdout:        io.Discard,
			Stderr:        &errBuf,
			Runner:        &fakeRunner{handler: func(_ []string, _ string, _ ...string) CmdResult { return CmdResult{} }},
		}, &errBuf
	}

	// Missing loader.conf fails verify unless default switching is deferred.
	s, errBuf := newSyncer(false)
	if err := s.CmdVerify(); err == nil || !strings.Contains(errBuf.String(), "does not cleanly default to omarchy-01234567-live.efi") {
		t.Fatalf("expected missing loader.conf failure, err=%v stderr=%q", err, errBuf.String())
	}
	sDeferred, errBuf := newSyncer(true)
	if err := sDeferred.CmdVerify(); err != nil {
		t.Fatalf("deferred verify should skip loader.conf default check: err=%v stderr=%q", err, errBuf.String())
	}

	// Stale default fails verify.
	os.WriteFile(loaderConf, []byte("default omarchy-01234567-old.efi\n"), 0o644)
	s, errBuf = newSyncer(false)
	if err := s.CmdVerify(); err == nil || !strings.Contains(errBuf.String(), "does not cleanly default to omarchy-01234567-live.efi") {
		t.Fatalf("expected stale default failure, err=%v stderr=%q", err, errBuf.String())
	}

	// Duplicate default lines (including tab-separated) fail verify.
	for _, content := range []string{
		"default omarchy-01234567-old.efi\ndefault omarchy-01234567-live.efi\n",
		"default omarchy-01234567-live.efi\ndefault\tomarchy-01234567-old.efi\n",
		"default omarchy-01234567-live.efi\n# comment\rdefault auto-windows\n",
	} {
		os.WriteFile(loaderConf, []byte(content), 0o644)
		s, errBuf = newSyncer(false)
		if err := s.CmdVerify(); err == nil || !strings.Contains(errBuf.String(), "does not cleanly default to omarchy-01234567-live.efi") {
			t.Fatalf("expected duplicate default failure for %q, err=%v stderr=%q", content, err, errBuf.String())
		}
	}

	// Unsupported separators (NBSP or embedded CR) must not satisfy verify.
	for _, bad := range []string{
		"default\u00a0omarchy-01234567-live.efi\n",
		"default\romarchy-01234567-live.efi\n",
	} {
		os.WriteFile(loaderConf, []byte(bad), 0o644)
		s, errBuf = newSyncer(false)
		if err := s.CmdVerify(); err == nil || !strings.Contains(errBuf.String(), "does not cleanly default to omarchy-01234567-live.efi") {
			t.Fatalf("expected unsupported separator %q to fail verify: err=%v stderr=%q", bad, err, errBuf.String())
		}
	}

	// Clean single default passes verify, and setLoaderDefault replaces tab-separated/indented entries cleanly.
	os.WriteFile(loaderConf, []byte("timeout 0\r\tdefault\tomarchy-01234567-old.efi\n"), 0o644)
	s, errBuf = newSyncer(false)
	if err := s.setLoaderDefault("omarchy-01234567-live.efi"); err != nil {
		t.Fatalf("setLoaderDefault failed: %v", err)
	}
	if err := s.CmdVerify(); err != nil {
		t.Fatalf("expected setLoaderDefault to replace tab-separated default and pass verify: err=%v stderr=%q", err, errBuf.String())
	}

	t.Run("persistent snapshot default", func(t *testing.T) {
		s.EFIVarsDir = tmp
		const snapshot = "omarchy-01234567-live.efi@omarchy-snapshot-12"
		if err := s.writeEntries([]string{"omarchy-snapshot-12\t" + snapshot + "\tSnapshot 12"}); err != nil {
			t.Fatal(err)
		}
		writeEFIVar(t, tmp, "LoaderEntryOneShot", snapshot)
		if err := s.CmdVerify(); err != nil {
			t.Fatalf("one-shot snapshot blocked verify: %v", err)
		}
		writeEFIVar(t, tmp, "LoaderEntryLastBooted", snapshot)
		writeEFIVar(t, tmp, "LoaderEntryDefault", "*-live.efi")
		if err := s.CmdVerify(); err != nil {
			t.Fatalf("live-only pattern blocked verify: %v", err)
		}
		for _, selected := range []string{snapshot, "@saved", "omarchy-*.efi@omarchy-snapshot-12"} {
			errBuf.Reset()
			writeEFIVar(t, tmp, "LoaderEntryDefault", selected)
			if err := s.CmdVerify(); err == nil || !strings.Contains(errBuf.String(), snapshot) {
				t.Fatalf("persistent default %s passed verify: err=%v stderr=%q", selected, err, errBuf.String())
			}
		}
	})

	t.Run("verify respects the boot lock", func(t *testing.T) {
		s.LockPath = filepath.Join(tmp, "lock")
		lock, err := AcquireLock(s.LockPath, 0)
		if err != nil {
			t.Fatal(err)
		}
		defer lock.Close()
		if err := s.Dispatch([]string{"verify"}); err == nil || !strings.Contains(err.Error(), "another boot image update") {
			t.Fatalf("verify ignored the boot lock: %v", err)
		}
	})
}

func TestSyncAuditFixes(t *testing.T) {
	t.Run("NewSyncerFromEnv surfaces partition error when stderr is empty", func(t *testing.T) {
		t.Setenv("OMARCHY_BOOT_ESP", "")
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "omarchy-boot-partitions" {
					return CmdResult{ExitCode: 127, Err: errors.New("executable file not found")}
				}
				return CmdResult{}
			},
		}
		_, err := NewSyncerFromEnv(r, "sync")
		if err == nil || err.Error() == "" {
			t.Fatalf("expected non-empty error when omarchy-boot-partitions fails without stderr, got %v", err)
		}
	})

	t.Run("buildUKI includes ukify stderr in error", func(t *testing.T) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		imgDir := filepath.Join(store, "images/linux-omarchy-abc")
		os.MkdirAll(imgDir, 0o755)
		os.WriteFile(filepath.Join(imgDir, "vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(imgDir, "initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(imgDir, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.4.0\nCMDLINE=root=/dev/root\n"), 0o644)
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				case "ukify":
					return CmdResult{ExitCode: 1, Stderr: "stub /usr/lib/systemd/boot/efi/linuxx64.efi.stub not found\n", Err: errors.New("exit 1")}
				}
				return CmdResult{}
			},
		}
		s := &Syncer{Store: store, Boot: filepath.Join(tmp, "esp"), UKIConfig: filepath.Join(tmp, "none"), Runner: r, Stdout: io.Discard, Stderr: io.Discard}
		err := s.buildUKI("linux-omarchy-abc", []Profile{{ID: "omarchy", Pretty: "Omarchy", Order: 1, Cmdline: "root=/dev/root"}}, filepath.Join(tmp, "esp/EFI/Linux/out.efi"), "01234567", nil, "")
		if err == nil || !strings.Contains(err.Error(), "linuxx64.efi.stub not found") {
			t.Fatalf("expected ukify stderr in error, got %v", err)
		}
	})

	t.Run("UKI-mode sync removes orphaned staging temp files but preserves admin backups", func(t *testing.T) {
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		esp := filepath.Join(tmp, "esp")
		live := filepath.Join(tmp, "live")
		os.MkdirAll(filepath.Join(store, "images/linux-omarchy-abc"), 0o755)
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(esp, "loader/entries"), 0o755)
		os.MkdirAll(filepath.Join(live, "usr/lib/modules/7.4.0"), 0o755)
		os.WriteFile(filepath.Join(live, "usr/lib/modules/7.4.0/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(store, "images/linux-omarchy-abc/vmlinuz"), []byte("k"), 0o644)
		os.WriteFile(filepath.Join(store, "images/linux-omarchy-abc/initramfs.img"), []byte("i"), 0o644)
		os.WriteFile(filepath.Join(store, "images/linux-omarchy-abc/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.4.0\nCMDLINE=root=/dev/root\n"), 0o644)
		os.Symlink("../images/linux-omarchy-abc", filepath.Join(store, "current/linux-omarchy"))
		os.WriteFile(filepath.Join(tmp, "machine-id"), []byte("0123456789abcdef\n"), 0o644)
		orphanAtomic := filepath.Join(esp, "loader/entries/omarchy-01234567-old.conf.new.123456")
		orphanLegacy := filepath.Join(esp, "loader/entries/omarchy-01234567-old.conf.new")
		adminBak := filepath.Join(esp, "loader/entries/omarchy-01234567-old.conf.bak")
		adminDisabled := filepath.Join(esp, "loader/entries/omarchy-01234567-old.conf.disabled")
		adminTimestamped := filepath.Join(esp, "loader/entries/omarchy-01234567-old.conf.20261230120000")
		adminNewBak := filepath.Join(esp, "loader/entries/omarchy-01234567-old.conf.new.bak")
		for _, p := range []string{orphanAtomic, orphanLegacy, adminBak, adminDisabled, adminTimestamped, adminNewBak} {
			os.WriteFile(p, []byte("entry"), 0o644)
		}
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "df":
					return CmdResult{Stdout: "Avail\n1073741824\n"}
				case "ukify":
					for _, a := range args {
						if out, ok := strings.CutPrefix(a, "--output="); ok {
							os.WriteFile(out, []byte("uki"), 0o644)
						}
					}
					return CmdResult{}
				case "pacman":
					return CmdResult{ExitCode: 0}
				}
				return CmdResult{}
			},
		}
		s := &Syncer{
			Store: store, ESP: esp, Boot: esp, LiveRootOverride: live,
			MachineIDFile: filepath.Join(tmp, "machine-id"),
			UKIConfig:     filepath.Join(tmp, "none"),
			HWIDs:         filepath.Join(tmp, "none"),
			EFIVarsDir:    filepath.Join(tmp, "none"),
			TestMode:      true,
			Runner:        r,
			Stdout:        io.Discard,
			Stderr:        io.Discard,
		}
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync failed: %v", err)
		}
		if FileExists(orphanAtomic) {
			t.Fatal("UKI-mode CmdSync left orphaned atomic Type 1 temp file behind")
		}
		if FileExists(orphanLegacy) {
			t.Fatal("UKI-mode CmdSync left orphaned legacy .conf.new file behind")
		}
		if !FileExists(adminBak) {
			t.Fatal("UKI-mode CmdSync deleted administrator .conf.bak file")
		}
		if !FileExists(adminDisabled) {
			t.Fatal("UKI-mode CmdSync deleted administrator .conf.disabled file")
		}
		if !FileExists(adminTimestamped) {
			t.Fatal("UKI-mode CmdSync deleted timestamped administrator backup file")
		}
		if !FileExists(adminNewBak) {
			t.Fatal("UKI-mode CmdSync deleted administrator .conf.new.bak file")
		}
	})
}

func TestRenderSecureBootPreviousKernelModulesAndRebuilds(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	esp := filepath.Join(tmp, "esp")
	top := filepath.Join(tmp, "top")
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(esp, "loader/entries"), 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/systemd"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules"), 0o755)
	mid := filepath.Join(tmp, "machine-id")
	os.WriteFile(mid, []byte("0123456789abcdef0123456789abcdef\n"), 0o644)
	signedLoader := filepath.Join(tmp, "systemd-bootx64.efi.signed")
	os.WriteFile(signedLoader, []byte("SIGNED-LOADER"), 0o644)
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")

	s := &Syncer{
		Store:              store,
		ESP:                esp,
		Boot:               esp,
		Top:                top,
		MachineIDFile:      mid,
		CAPEM:              caPEM,
		CASHA256:           DefaultCASHA256,
		SignedLoader:       signedLoader,
		LoaderName:         "systemd-bootx64.efi",
		FallbackName:       "BOOTX64.EFI",
		EFIArch:            "x64",
		SecureBootSwitches: SecureBootSwitches("x64"),
		TestMode:           true,
		Stdout:             io.Discard,
		Stderr:             io.Discard,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "omarchy-cmd-present", "sbverify", "sync":
					return CmdResult{}
				case "df":
					return CmdResult{Stdout: "Avail\n536870912\n"}
				case "pacman":
					if len(args) >= 2 && args[0] == "-Qo" {
						if FileExists(filepath.Join(filepath.Dir(args[1]), ".owned")) {
							return CmdResult{Stdout: "owned\n"}
						}
						return CmdResult{ExitCode: 1, Err: io.EOF}
					}
				}
				return CmdResult{}
			},
		},
	}
	KVSet(filepath.Join(store, "state"), "secure_boot", "enabled")
	KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")

	addImage := func(name, kver string) {
		dir := filepath.Join(store, "images", name)
		os.MkdirAll(dir, 0o755)
		os.WriteFile(filepath.Join(dir, "vmlinuz"), []byte("SIGNED-"+name), 0o644)
		os.WriteFile(filepath.Join(dir, "initramfs.img"), []byte("initrd-"+name), 0o644)
		os.WriteFile(filepath.Join(dir, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER="+kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	}
	installMod := func(kver string) {
		dir := filepath.Join(top, "@/usr/lib/modules", kver)
		os.MkdirAll(filepath.Join(dir, "kernel/fs/btrfs"), 0o755)
		os.WriteFile(filepath.Join(dir, "kernel/fs/btrfs/btrfs.ko.zst"), []byte("mod"), 0o644)
		os.WriteFile(filepath.Join(dir, "pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(dir, "modules.builtin"), []byte("kernel/fs/fat/vfat.ko\n"), 0o644)
		os.WriteFile(filepath.Join(dir, "modules.dep"), []byte("kernel/fs/btrfs/btrfs.ko.zst:\n"), 0o644)
		os.WriteFile(filepath.Join(dir, "modules.dep.bin"), []byte("bin"), 0o644)
		os.WriteFile(filepath.Join(dir, ".owned"), []byte(""), 0o644)
	}

	// Start on kernel 7.2.
	addImage("img72", "7.2")
	installMod("7.2")
	os.Symlink("../images/img72", filepath.Join(store, "current/linux-omarchy"))
	if err := s.CmdSync(); err != nil {
		t.Fatalf("initial sync failed: %v", err)
	}

	// Upgrade to 7.3 (7.2 modules kept unowned); then rebuild 7.3 while 7.2 is stashed in
	// .omarchy-previous; then upgrade to 7.4 leaving only a headers-only build dir for 7.3.
	os.Remove(filepath.Join(top, "@/usr/lib/modules/7.2/.owned"))
	steps := []struct {
		img   string
		kver  string
		setup func()
	}{
		{"img73a", "7.3", func() {}},
		{"img73b", "7.3", func() {
			stash := filepath.Join(top, "@/usr/lib/modules/.omarchy-previous")
			os.MkdirAll(stash, 0o755)
			if err := os.Rename(filepath.Join(top, "@/usr/lib/modules/7.2"), filepath.Join(stash, "7.2")); err != nil {
				t.Fatal(err)
			}
		}},
		{"img74", "7.4", func() {
			os.RemoveAll(filepath.Join(top, "@/usr/lib/modules/7.3"))
			os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.3/build"), 0o755)
		}},
	}
	prevConf := filepath.Join(esp, "loader/entries/omarchy-01234567-img72-previous.conf")
	for _, st := range steps {
		st.setup()
		addImage(st.img, st.kver)
		installMod(st.kver)
		AtomicSymlink("../images/"+st.img, filepath.Join(store, "current/linux-omarchy"))
		if err := s.CmdSync(); err != nil {
			t.Fatalf("sync for %s failed: %v", st.img, err)
		}
		raw, err := os.ReadFile(prevConf)
		if err != nil || !strings.Contains(string(raw), "version 7.2\n") {
			t.Fatalf("%s lost previous kernel 7.2 fallback: err=%v content=%q", st.img, err, string(raw))
		}
	}

	// Modules already moved to .old/ before updating Omarchy still keep Omarchy (previous),
	// even if an incomplete .omarchy-previous/<kver> stub already exists.
	stashed := filepath.Join(top, "@/usr/lib/modules/.omarchy-previous/7.2")
	oldModDir := filepath.Join(top, "@/usr/lib/modules/.old/7.2")
	os.MkdirAll(filepath.Dir(oldModDir), 0o755)
	if err := os.Rename(stashed, oldModDir); err != nil {
		t.Fatal(err)
	}
	os.MkdirAll(stashed, 0o755)
	os.WriteFile(filepath.Join(stashed, "modules.builtin"), []byte("stale\n"), 0o644)
	if err := s.CmdSync(); err != nil {
		t.Fatalf("sync with .old 7.2 modules failed: %v", err)
	}
	if !FileExists(prevConf) {
		t.Fatalf("previous entry %s must survive recovery from .old/", prevConf)
	}

	// The tmpfiles timer can empty .old before the next boot.
	os.RemoveAll(oldModDir)
	if !FileExists(filepath.Join(stashed, "modules.builtin")) {
		t.Fatal("tmpfiles cleanup left the published 7.2 fallback without modules")
	}

	// An incomplete modules dir (modules.builtin without kernel/ and modules.dep)
	// must not keep Omarchy (previous) published.
	os.RemoveAll(filepath.Join(stashed, "kernel"))
	os.Remove(filepath.Join(stashed, "modules.dep"))
	if err := s.CmdSync(); err != nil {
		t.Fatalf("sync with incomplete 7.2 modules failed: %v", err)
	}
	if FileExists(prevConf) {
		t.Fatalf("previous entry %s must be removed when kernel/ and modules.dep are missing", prevConf)
	}
	if IsSymlink(filepath.Join(store, "previous/linux-omarchy")) {
		t.Fatal("Store/previous/linux-omarchy pin must be removed when modules are incomplete")
	}
}

func TestRenderSecureBootDoesNotPruneLiveOnSecondVerifyFailure(t *testing.T) {
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	esp := filepath.Join(tmp, "esp")
	top := filepath.Join(tmp, "top")
	os.MkdirAll(filepath.Join(store, "current"), 0o755)
	os.MkdirAll(filepath.Join(esp, "loader/entries"), 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/systemd"), 0o755)
	os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.3"), 0o755)
	mid := filepath.Join(tmp, "machine-id")
	os.WriteFile(mid, []byte("0123456789abcdef0123456789abcdef\n"), 0o644)
	signedLoader := filepath.Join(tmp, "systemd-bootx64.efi.signed")
	os.WriteFile(signedLoader, []byte("SIGNED-LOADER"), 0o644)
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")

	dir := filepath.Join(store, "images/live")
	os.MkdirAll(dir, 0o755)
	os.WriteFile(filepath.Join(dir, "vmlinuz"), []byte("SIGNED-LIVE"), 0o644)
	os.WriteFile(filepath.Join(dir, "initramfs.img"), []byte("initrd-live"), 0o644)
	os.WriteFile(filepath.Join(dir, "manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.3\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
	os.Symlink("../images/live", filepath.Join(store, "current/linux-omarchy"))
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.3/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.3/modules.builtin"), []byte("kernel/fs/fat/vfat.ko\n"), 0o644)

	liveVerifyCalls := 0
	s := &Syncer{
		Store:              store,
		ESP:                esp,
		Boot:               esp,
		Top:                top,
		MachineIDFile:      mid,
		CAPEM:              caPEM,
		CASHA256:           DefaultCASHA256,
		SignedLoader:       signedLoader,
		LoaderName:         "systemd-bootx64.efi",
		FallbackName:       "BOOTX64.EFI",
		EFIArch:            "x64",
		SecureBootSwitches: SecureBootSwitches("x64"),
		TestMode:           true,
		Stdout:             io.Discard,
		Stderr:             io.Discard,
		Runner: &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "omarchy-cmd-present", "sync":
					return CmdResult{}
				case "df":
					return CmdResult{Stdout: "Avail\n536870912\n"}
				case "pacman":
					return CmdResult{Stdout: "owned\n"}
				case "sbverify":
					target := args[len(args)-1]
					if strings.HasSuffix(target, "/images/live/vmlinuz") && len(args) >= 1 && args[0] == "--cert" {
						liveVerifyCalls++
						if liveVerifyCalls > 1 {
							return CmdResult{ExitCode: 1, Err: io.EOF}
						}
					}
					return CmdResult{}
				}
				return CmdResult{}
			},
		},
	}
	KVSet(filepath.Join(store, "state"), "secure_boot", "enabled")
	KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")

	if err := s.CmdSync(); err != nil {
		t.Fatalf("CmdSync failed: %v", err)
	}
	liveConf := filepath.Join(esp, "loader/entries/omarchy-01234567-live.conf")
	if !FileExists(liveConf) {
		t.Fatalf("live Type 1 entry %s was skipped/pruned on redundant second sbverify", liveConf)
	}
	if !FileExists(filepath.Join(esp, "omarchy-01234567/live/vmlinuz")) {
		t.Fatal("live vmlinuz was pruned from ESP")
	}
	if liveVerifyCalls != 1 {
		t.Fatalf("expected live vmlinuz to be verified once, got %d calls", liveVerifyCalls)
	}
}

func TestSyncReconcilesRestoreJournal(t *testing.T) {
	setup := func(t *testing.T, secureBoot bool) (*Syncer, string, string, *string, *string, *bool) {
		t.Helper()
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		esp := filepath.Join(tmp, "esp")
		top := filepath.Join(tmp, "top")
		efivars := filepath.Join(tmp, "efivars")
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(store, "restore"), 0o755)
		os.MkdirAll(filepath.Join(esp, "loader/entries"), 0o755)
		os.MkdirAll(filepath.Join(esp, "EFI/systemd"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/7.4-omarchy"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules/6.12-lts"), 0o755)
		os.MkdirAll(efivars, 0o755)

		mid := filepath.Join(tmp, "machine-id")
		os.WriteFile(mid, []byte("0123456789abcdef0123456789abcdef\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/7.4-omarchy/pkgbase"), []byte("linux-omarchy\n"), 0o644)
		os.WriteFile(filepath.Join(top, "@/usr/lib/modules/6.12-lts/pkgbase"), []byte("linux-lts\n"), 0o644)

		addImg := func(name, pkgbase, kver string) {
			dir := filepath.Join(store, "images", name)
			os.MkdirAll(dir, 0o755)
			os.WriteFile(filepath.Join(dir, "vmlinuz"), []byte("SIGNED-"+name), 0o644)
			os.WriteFile(filepath.Join(dir, "initramfs.img"), []byte("initrd-"+name), 0o644)
			os.WriteFile(filepath.Join(dir, "manifest"), []byte("PKGBASE="+pkgbase+"\nKVER="+kver+"\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n"), 0o644)
		}
		addImg("imgA", "linux-omarchy", "7.4-omarchy")
		addImg("imgB", "linux-lts", "6.12-lts")
		os.Symlink("../images/imgA", filepath.Join(store, "current/linux-omarchy"))
		os.Symlink("../images/imgB", filepath.Join(store, "current/linux-lts"))

		KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")
		if secureBoot {
			KVSet(filepath.Join(store, "state"), "secure_boot", "enabled")
		} else {
			KVSet(filepath.Join(store, "state"), "signing", "off")
		}

		journal := filepath.Join(store, "restore/journal")
		signedLoader := filepath.Join(tmp, "systemd-bootx64.efi.signed")
		os.WriteFile(signedLoader, []byte("SIGNED-LOADER"), 0o644)

		var lastOneshot, sameAtRearm string
		failBootctl := false

		s := &Syncer{
			Store:              store,
			ESP:                esp,
			Boot:               esp,
			Top:                top,
			MachineIDFile:      mid,
			EFIVarsDir:         efivars,
			CAPEM:              filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem"),
			CASHA256:           DefaultCASHA256,
			SignedLoader:       signedLoader,
			LoaderName:         "systemd-bootx64.efi",
			FallbackName:       "BOOTX64.EFI",
			EFIArch:            "x64",
			SecureBootSwitches: SecureBootSwitches("x64"),
			TestMode:           true,
			Stdout:             io.Discard,
			Stderr:             io.Discard,
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "ukify":
						for _, a := range args {
							if out, ok := strings.CutPrefix(a, "--output="); ok {
								os.WriteFile(out, []byte("uki\n"), 0o644)
							}
						}
					case "bootctl":
						if len(args) >= 2 && args[0] == "set-oneshot" {
							lastOneshot = args[1]
							sameAtRearm, _ = KVGet(journal, "SAME_IMAGE")
							if failBootctl {
								return CmdResult{ExitCode: 1, Err: io.EOF}
							}
						}
					case "df":
						return CmdResult{Stdout: "Avail\n536870912\n"}
					case "pacman":
						return CmdResult{Stdout: "owned\n"}
					}
					return CmdResult{}
				},
			},
		}
		return s, journal, efivars, &lastOneshot, &sameAtRearm, &failBootctl
	}

	t.Run("UKI mode reconciles SAME_IMAGE and PREVIOUS_IMAGE in both directions", func(t *testing.T) {
		s, journal, efivars, lastOneshot, sameAtRearm, failBootctl := setup(t, false)
		os.WriteFile(journal, []byte("TX=1\nSTATE=pending\nSOURCE=5\nIMAGE=imgA\nPREVIOUS_IMAGE=imgA\nSAME_IMAGE=1\nONESHOT=omarchy-01234567-imgA.efi@omarchy-restored\n"), 0o644)
		writeEFIVar(t, efivars, "LoaderEntryOneShot", "omarchy-01234567-imgA.efi@omarchy-restore")

		// Switch preferred live kernel to imgB (different from pending IMAGE=imgA).
		KVSet(filepath.Join(s.Store, "state"), "preferred", "linux-lts")
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync (same->diff) failed: %v", err)
		}
		if *sameAtRearm != "" {
			t.Fatalf("SAME_IMAGE must be cleared before bootctl set-oneshot, saw %q", *sameAtRearm)
		}
		if *lastOneshot != "omarchy-01234567-imgB.efi@omarchy-restore" {
			t.Fatalf("bootctl set-oneshot = %q, want imgB restore entry", *lastOneshot)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "" {
			t.Fatalf("SAME_IMAGE = %q after live changed, want empty", got)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgB" {
			t.Fatalf("PREVIOUS_IMAGE = %q after live changed, want imgB", got)
		}
		if got, _ := KVGet(journal, "ONESHOT"); got != "omarchy-01234567-imgA.efi@omarchy-restored" && got != "omarchy-01234567-imgA.efi" {
			t.Fatalf("ONESHOT = %q, want imgA restored entry", got)
		}

		// Switch preferred back to imgA while bootctl set-oneshot fails:
		// SAME_IMAGE must stay cleared because LoaderEntryOneShot still points at imgB.
		writeEFIVar(t, efivars, "LoaderEntryOneShot", "omarchy-01234567-imgB.efi@omarchy-restore")
		KVSet(filepath.Join(s.Store, "state"), "preferred", "linux-omarchy")
		*failBootctl = true
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync (diff->same with bootctl error) failed: %v", err)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "" {
			t.Fatalf("SAME_IMAGE = %q after failed re-arm, must stay empty", got)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgA" {
			t.Fatalf("PREVIOUS_IMAGE = %q after switching back, want imgA", got)
		}

		// Retry with bootctl succeeding: SAME_IMAGE becomes 1 only after re-arm succeeds.
		*failBootctl = false
		*lastOneshot = ""
		*sameAtRearm = "unset"
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync (diff->same) failed: %v", err)
		}
		if *sameAtRearm != "" {
			t.Fatalf("SAME_IMAGE must not be set to 1 before bootctl set-oneshot, saw %q", *sameAtRearm)
		}
		if *lastOneshot != "omarchy-01234567-imgA.efi@omarchy-restore" {
			t.Fatalf("bootctl set-oneshot = %q, want imgA restore entry", *lastOneshot)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "1" {
			t.Fatalf("SAME_IMAGE = %q after switching back to imgA, want 1", got)
		}
		if got, _ := KVGet(journal, "ONESHOT"); got != "omarchy-01234567-imgA.efi@omarchy-restored" {
			t.Fatalf("ONESHOT = %q after switching back to imgA, want imgA@omarchy-restored", got)
		}

		// STATE=swapped must never overwrite PREVIOUS_IMAGE or SAME_IMAGE.
		os.WriteFile(journal, []byte("TX=1\nSTATE=swapped\nSOURCE=5\nIMAGE=imgA\nPREVIOUS_IMAGE=imgB\n"), 0o644)
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync (swapped) failed: %v", err)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgB" {
			t.Fatalf("STATE=swapped overwrote PREVIOUS_IMAGE to %q, want imgB", got)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "" {
			t.Fatalf("STATE=swapped changed SAME_IMAGE to %q, want empty", got)
		}
	})

	t.Run("Secure Boot Type 1 mode reconciles SAME_IMAGE and PREVIOUS_IMAGE in both directions", func(t *testing.T) {
		s, journal, efivars, lastOneshot, sameAtRearm, _ := setup(t, true)
		os.WriteFile(journal, []byte("TX=1\nSTATE=pending\nSOURCE=5\nIMAGE=imgA\nPREVIOUS_IMAGE=imgA\nSAME_IMAGE=1\nONESHOT=omarchy-01234567-imgA-omarchy-restored.conf\n"), 0o644)
		writeEFIVar(t, efivars, "LoaderEntryOneShot", "omarchy-01234567-imgA-omarchy-restore.conf")

		// Switch preferred live kernel to imgB.
		KVSet(filepath.Join(s.Store, "state"), "preferred", "linux-lts")
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync SB (same->diff) failed: %v", err)
		}
		if *sameAtRearm != "" {
			t.Fatalf("SB SAME_IMAGE must be cleared before bootctl set-oneshot, saw %q", *sameAtRearm)
		}
		if *lastOneshot != "omarchy-01234567-imgB-omarchy-restore.conf" {
			t.Fatalf("SB bootctl set-oneshot = %q, want imgB Type 1 restore entry", *lastOneshot)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "" {
			t.Fatalf("SB SAME_IMAGE = %q after live changed, want empty", got)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgB" {
			t.Fatalf("SB PREVIOUS_IMAGE = %q after live changed, want imgB", got)
		}
		if got, _ := KVGet(journal, "ONESHOT"); got != "omarchy-01234567-imgA-omarchy-restored.conf" {
			t.Fatalf("SB ONESHOT = %q, want imgA Type 1 restored entry", got)
		}

		// Switch preferred back to imgA.
		writeEFIVar(t, efivars, "LoaderEntryOneShot", "omarchy-01234567-imgB-omarchy-restore.conf")
		KVSet(filepath.Join(s.Store, "state"), "preferred", "linux-omarchy")
		*lastOneshot = ""
		*sameAtRearm = "unset"
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync SB (diff->same) failed: %v", err)
		}
		if *sameAtRearm != "" {
			t.Fatalf("SB SAME_IMAGE must not be set to 1 before bootctl set-oneshot, saw %q", *sameAtRearm)
		}
		if *lastOneshot != "omarchy-01234567-imgA-omarchy-restore.conf" {
			t.Fatalf("SB bootctl set-oneshot = %q, want imgA Type 1 restore entry", *lastOneshot)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "1" {
			t.Fatalf("SB SAME_IMAGE = %q after switching back, want 1", got)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgA" {
			t.Fatalf("SB PREVIOUS_IMAGE = %q after switching back, want imgA", got)
		}
	})

	t.Run("diff to same with missing LoaderEntryOneShot keeps SAME_IMAGE cleared", func(t *testing.T) {
		s, journal, _, _, _, _ := setup(t, false)
		os.WriteFile(journal, []byte("TX=1\nSTATE=pending\nSOURCE=5\nIMAGE=imgA\nPREVIOUS_IMAGE=imgB\n"), 0o644)
		// EFIVarsDir has no LoaderEntryOneShot (e.g. unmounted efivarfs or chroot).
		KVSet(filepath.Join(s.Store, "state"), "preferred", "linux-omarchy")
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync failed: %v", err)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "" {
			t.Fatalf("SAME_IMAGE = %q with unreadable LoaderEntryOneShot, must stay empty", got)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgA" {
			t.Fatalf("PREVIOUS_IMAGE = %q, want imgA", got)
		}
	})

	t.Run("diff to same with matching LoaderEntryOneShot already armed sets SAME_IMAGE=1", func(t *testing.T) {
		s, journal, efivars, lastOneshot, _, _ := setup(t, false)
		os.WriteFile(journal, []byte("TX=1\nSTATE=pending\nSOURCE=5\nIMAGE=imgA\nPREVIOUS_IMAGE=imgB\n"), 0o644)
		writeEFIVar(t, efivars, "LoaderEntryOneShot", "omarchy-01234567-imgA.efi@omarchy-restore")
		KVSet(filepath.Join(s.Store, "state"), "preferred", "linux-omarchy")
		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync failed: %v", err)
		}
		if *lastOneshot != "" {
			t.Fatalf("unexpected bootctl set-oneshot %q when already armed", *lastOneshot)
		}
		if got, _ := KVGet(journal, "SAME_IMAGE"); got != "1" {
			t.Fatalf("SAME_IMAGE = %q when matching oneshot already armed, want 1", got)
		}
		if got, _ := KVGet(journal, "PREVIOUS_IMAGE"); got != "imgA" {
			t.Fatalf("PREVIOUS_IMAGE = %q, want imgA", got)
		}
	})
}

func TestRenderSecureBootType1SpaceReclamationAndPartialCleanup(t *testing.T) {
	const ns = "01234567"
	const mb = int64(1024 * 1024)
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")

	setupSB := func(t *testing.T, dfFunc func(esp string) int64) (*Syncer, string, string, string) {
		t.Helper()
		tmp := t.TempDir()
		store := filepath.Join(tmp, "store")
		esp := filepath.Join(tmp, "esp")
		top := filepath.Join(tmp, "top")
		efivars := filepath.Join(tmp, "efivars")
		os.MkdirAll(filepath.Join(store, "current"), 0o755)
		os.MkdirAll(filepath.Join(store, "previous"), 0o755)
		os.MkdirAll(filepath.Join(esp, "loader/entries"), 0o755)
		os.MkdirAll(filepath.Join(esp, "EFI/systemd"), 0o755)
		os.MkdirAll(filepath.Join(esp, "EFI/BOOT"), 0o755)
		os.MkdirAll(filepath.Join(top, "@/usr/lib/modules"), 0o755)
		os.MkdirAll(efivars, 0o755)

		mid := filepath.Join(tmp, "machine-id")
		os.WriteFile(mid, []byte("0123456789abcdef0123456789abcdef\n"), 0o644)
		signedLoader := filepath.Join(tmp, "systemd-bootx64.efi.signed")
		os.WriteFile(signedLoader, []byte("SIGNED-LOADER"), 0o644)
		// Pre-install identical loader so syncSignedLoader is a no-op unless changed.
		os.WriteFile(filepath.Join(esp, "EFI/systemd/systemd-bootx64.efi"), []byte("SIGNED-LOADER"), 0o644)
		os.WriteFile(filepath.Join(esp, "EFI/BOOT/BOOTX64.EFI"), []byte("SIGNED-LOADER"), 0o644)

		s := &Syncer{
			Store:              store,
			ESP:                esp,
			Boot:               esp,
			Top:                top,
			MachineIDFile:      mid,
			EFIVarsDir:         efivars,
			CAPEM:              caPEM,
			CASHA256:           DefaultCASHA256,
			SignedLoader:       signedLoader,
			LoaderName:         "systemd-bootx64.efi",
			FallbackName:       "BOOTX64.EFI",
			EFIArch:            "x64",
			SecureBootSwitches: SecureBootSwitches("x64"),
			MaxSnapshots:       5,
			TestMode:           true,
			Stdout:             &bytes.Buffer{},
			Stderr:             &bytes.Buffer{},
			Runner: &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "omarchy-cmd-present", "sync", "sbverify":
						return CmdResult{}
					case "pacman":
						return CmdResult{Stdout: "owned\n"}
					case "df":
						return CmdResult{Stdout: fmt.Sprintf("Avail\n%d\n", dfFunc(esp))}
					}
					return CmdResult{}
				},
			},
		}
		KVSet(filepath.Join(store, "state"), "secure_boot", "enabled")
		KVSet(filepath.Join(store, "state"), "preferred", "linux-omarchy")
		return s, store, esp, top
	}

	writeImage := func(store, img, pkgbase, kver string, vmlSize, initrdSize int64) {
		dir := filepath.Join(store, "images", img)
		os.MkdirAll(dir, 0o755)
		os.WriteFile(filepath.Join(dir, "vmlinuz"), bytes.Repeat([]byte("K"), int(vmlSize)), 0o644)
		os.WriteFile(filepath.Join(dir, "initramfs.img"), bytes.Repeat([]byte("I"), int(initrdSize)), 0o644)
		os.WriteFile(filepath.Join(dir, "manifest"),
			[]byte(fmt.Sprintf("PKGBASE=%s\nKVER=%s\nCMDLINE=root=UUID=1 rootflags=subvol=@ rw\n", pkgbase, kver)), 0o644)
	}

	writeModules := func(top, kver, pkgbase string) {
		modDir := filepath.Join(top, "@/usr/lib/modules", kver)
		os.MkdirAll(filepath.Join(modDir, "kernel/fs"), 0o755)
		os.WriteFile(filepath.Join(modDir, "pkgbase"), []byte(pkgbase+"\n"), 0o644)
		os.WriteFile(filepath.Join(modDir, "modules.builtin"), []byte("kernel/fs/fat/vfat.ko\n"), 0o644)
		os.WriteFile(filepath.Join(modDir, "modules.dep"), []byte("kernel/fs/ext4.ko:\n"), 0o644)
		os.WriteFile(filepath.Join(modDir, "modules.dep.bin"), []byte("bin\n"), 0o644)
		os.WriteFile(filepath.Join(modDir, "kernel/fs/ext4.ko"), []byte("ko\n"), 0o644)
	}

	espBytes := func(esp string) int64 {
		var total int64
		_ = filepath.Walk(filepath.Join(esp, "omarchy-"+ns), func(_ string, info os.FileInfo, err error) error {
			if err == nil && info.Mode().IsRegular() {
				total += info.Size()
			}
			return nil
		})
		return total
	}

	plantType1 := func(esp, img string, vml, initrd []byte, confNames ...string) {
		dir := filepath.Join(esp, "omarchy-"+ns, img)
		os.MkdirAll(dir, 0o755)
		os.WriteFile(filepath.Join(dir, "vmlinuz"), vml, 0o644)
		os.WriteFile(filepath.Join(dir, "initramfs.img"), initrd, 0o644)
		for _, cn := range confNames {
			content := fmt.Sprintf("title   Test\nversion 7.2\nlinux   /omarchy-%s/%s/vmlinuz\ninitrd  /omarchy-%s/%s/initramfs.img\noptions root=UUID=1\n", ns, img, ns, img)
			os.WriteFile(filepath.Join(esp, "loader/entries", cn), []byte(content), 0o644)
		}
	}

	t.Run("reclaims superseded dirs and stale entries on tight ESP", func(t *testing.T) {
		// Capacity gives 10 MiB free initially with stale1 (10 MiB) on disk.
		// New live needs 4 + 4 + 8 = 16 MiB; reclaiming stale1 frees 10 MiB -> 20 MiB free.
		var espCap int64
		s, store, esp, top := setupSB(t, func(e string) int64 {
			return espCap - espBytes(e)
		})

		writeModules(top, "7.4", "linux-omarchy")
		writeModules(top, "7.3", "linux-omarchy")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 4*mb, 4*mb)
		writeImage(store, "linux-omarchy-prev", "linux-omarchy", "7.3", 2*mb, 2*mb)
		writeImage(store, "linux-omarchy-snap", "linux-omarchy", "7.3", 2*mb, 2*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))
		KVSet(filepath.Join(store, "state"), "last_signed_linux-omarchy", "linux-omarchy-prev")

		// Snapshot 1 pinned to linux-omarchy-snap.
		snapDir := filepath.Join(top, "@/.snapshots/1")
		os.MkdirAll(filepath.Join(snapDir, "snapshot"), 0o755)
		os.WriteFile(filepath.Join(snapDir, "info.xml"), []byte("<snapshot><date>2026-12-30 10:00:00</date><description>before</description></snapshot>"), 0o644)
		os.WriteFile(filepath.Join(snapDir, "omarchy-boot-image"), []byte("linux-omarchy-snap\n"), 0o644)

		// Already published on ESP: prev (current default), snap, and superseded stale1 (10 MiB).
		plantType1(esp, "linux-omarchy-prev", bytes.Repeat([]byte("K"), int(2*mb)), bytes.Repeat([]byte("I"), int(2*mb)),
			"omarchy-"+ns+"-linux-omarchy-prev.conf")
		plantType1(esp, "linux-omarchy-snap", bytes.Repeat([]byte("K"), int(2*mb)), bytes.Repeat([]byte("I"), int(2*mb)),
			"omarchy-"+ns+"-linux-omarchy-snap-snapshot-1.conf")
		plantType1(esp, "linux-omarchy-stale1", bytes.Repeat([]byte("S"), int(5*mb)), bytes.Repeat([]byte("S"), int(5*mb)),
			"omarchy-"+ns+"-linux-omarchy-stale1.conf",
			"omarchy-"+ns+"-linux-omarchy-stale1-snapshot-9.conf")
		adminBak := filepath.Join(esp, "loader/entries/omarchy-"+ns+"-linux-omarchy-stale1.conf.bak")
		os.WriteFile(adminBak, []byte("linux /omarchy-"+ns+"/linux-omarchy-stale1/vmlinuz\n"), 0o644)
		os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default omarchy-"+ns+"-linux-omarchy-prev.conf\n"), 0o644)

		espCap = espBytes(esp) + 10*mb

		if err := s.CmdSync(); err != nil {
			t.Fatalf("CmdSync should reclaim superseded Type 1 dir and succeed, got: %v", err)
		}
		if FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-stale1")) {
			t.Fatal("superseded Type 1 directory linux-omarchy-stale1 was not reclaimed")
		}
		if FileExists(filepath.Join(esp, "loader/entries/omarchy-"+ns+"-linux-omarchy-stale1.conf")) ||
			FileExists(filepath.Join(esp, "loader/entries/omarchy-"+ns+"-linux-omarchy-stale1-snapshot-9.conf")) {
			t.Fatal("stale .conf entries for reclaimed dir were not removed")
		}
		if !FileExists(adminBak) {
			t.Fatal("admin .conf.bak file was wrongly removed")
		}
		for _, want := range []string{
			"omarchy-" + ns + "/linux-omarchy-new/vmlinuz",
			"omarchy-" + ns + "/linux-omarchy-new/initramfs.img",
			"loader/entries/omarchy-" + ns + "-linux-omarchy-new.conf",
			"omarchy-" + ns + "/linux-omarchy-prev/vmlinuz",
			"loader/entries/omarchy-" + ns + "-linux-omarchy-prev-previous.conf",
			"omarchy-" + ns + "/linux-omarchy-snap/vmlinuz",
			"loader/entries/omarchy-" + ns + "-linux-omarchy-snap-snapshot-1.conf",
		} {
			if !FileExists(filepath.Join(esp, want)) {
				t.Fatalf("expected %s to exist after sync", want)
			}
		}
		if got := s.loaderDefault(); got != "omarchy-"+ns+"-linux-omarchy-new.conf" {
			t.Fatalf("loader.conf default = %q, want omarchy-%s-linux-omarchy-new.conf", got, ns)
		}
	})

	t.Run("true ENOSPC leaves zero partial files and keeps existing live entry", func(t *testing.T) {
		var espCap int64
		s, store, esp, top := setupSB(t, func(e string) int64 {
			return espCap - espBytes(e)
		})

		writeModules(top, "7.4", "linux-omarchy")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 4*mb, 6*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))

		// Existing active default live entry (protected, zero reclaimable dirs).
		plantType1(esp, "linux-omarchy-old", bytes.Repeat([]byte("O"), int(2*mb)), bytes.Repeat([]byte("O"), int(2*mb)),
			"omarchy-"+ns+"-linux-omarchy-old.conf")
		os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default omarchy-"+ns+"-linux-omarchy-old.conf\n"), 0o644)

		// 14 MiB free: > 4+8 (12 MiB) for vmlinuz alone, but <= 4+6+8 (18 MiB) for both.
		espCap = espBytes(esp) + 14*mb

		err := s.CmdSync()
		if err == nil {
			t.Fatal("expected ENOSPC error on truly full ESP")
		}
		if FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-new")) {
			t.Fatal("orphaned partial directory/vmlinuz left behind on ENOSPC")
		}
		if !FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-old/vmlinuz")) ||
			!FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-old/initramfs.img")) ||
			!FileExists(filepath.Join(esp, "loader/entries/omarchy-"+ns+"-linux-omarchy-old.conf")) {
			t.Fatal("existing live entry was damaged on ENOSPC")
		}
		if got := s.loaderDefault(); got != "omarchy-"+ns+"-linux-omarchy-old.conf" {
			t.Fatalf("loader.conf default changed on failure: %q", got)
		}
	})

	t.Run("mid-publish initramfs failure cleans up newly created dir without touching existing dirs", func(t *testing.T) {
		s, store, esp, top := setupSB(t, func(e string) int64 {
			// Drop free space once vmlinuz has been written into the newly created dir.
			if FileExists(filepath.Join(e, "omarchy-"+ns+"/linux-omarchy-new/vmlinuz")) {
				return 2 * mb
			}
			return 40 * mb
		})

		writeModules(top, "7.4", "linux-omarchy")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 2*mb, 4*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))

		plantType1(esp, "linux-omarchy-old", bytes.Repeat([]byte("O"), int(2*mb)), bytes.Repeat([]byte("O"), int(2*mb)),
			"omarchy-"+ns+"-linux-omarchy-old.conf")
		os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default omarchy-"+ns+"-linux-omarchy-old.conf\n"), 0o644)

		if err := s.CmdSync(); err == nil {
			t.Fatal("expected error when initramfs.img fails mid-publish")
		}
		if FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-new")) {
			t.Fatal("newly created dir and partial vmlinuz were not cleaned up after initramfs.img failure")
		}
		if !FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-old/vmlinuz")) {
			t.Fatal("existing published dir was damaged")
		}
	})

	t.Run("never reclaims active default dir before replacement live entry is published", func(t *testing.T) {
		var espCap int64
		s, store, esp, top := setupSB(t, func(e string) int64 {
			return espCap - espBytes(e)
		})

		writeModules(top, "7.4", "linux-omarchy")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 4*mb, 4*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))

		// Active default dir is 20 MiB and NOT in profiles/previous/oneshot.
		// Deleting it would free enough space (10 + 20 > 16), so it MUST stay protected.
		plantType1(esp, "linux-omarchy-olddef", bytes.Repeat([]byte("D"), int(10*mb)), bytes.Repeat([]byte("D"), int(10*mb)),
			"omarchy-"+ns+"-linux-omarchy-olddef.conf")
		os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default omarchy-"+ns+"-linux-omarchy-olddef.conf\n"), 0o644)

		espCap = espBytes(esp) + 10*mb

		if err := s.CmdSync(); err == nil {
			t.Fatal("expected error instead of reclaiming active default dir before live replacement")
		}
		if !FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-olddef/vmlinuz")) ||
			!FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-olddef/initramfs.img")) ||
			!FileExists(filepath.Join(esp, "loader/entries/omarchy-"+ns+"-linux-omarchy-olddef.conf")) {
			t.Fatal("active default dir or its entry was wrongly reclaimed before replacement was published")
		}
		if FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-new")) {
			t.Fatal("partial new live dir left behind")
		}
	})

	t.Run("publishes live and advances loader.conf before secondary image reclaims old default", func(t *testing.T) {
		var espCap int64
		s, store, esp, top := setupSB(t, func(e string) int64 {
			return espCap - espBytes(e)
		})

		writeModules(top, "7.4", "linux-omarchy")
		writeModules(top, "6.12", "linux-lts")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 2*mb, 2*mb)
		// Alphabetically sorts before linux-omarchy-new!
		writeImage(store, "linux-lts-sec", "linux-lts", "6.12", 2*mb, 2*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))
		os.Symlink("../images/linux-lts-sec", filepath.Join(store, "current/linux-lts"))

		// Old default (20 MiB) is no longer wanted once live replaces it.
		plantType1(esp, "linux-omarchy-olddef", bytes.Repeat([]byte("D"), int(10*mb)), bytes.Repeat([]byte("D"), int(10*mb)),
			"omarchy-"+ns+"-linux-omarchy-olddef.conf")
		os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default omarchy-"+ns+"-linux-omarchy-olddef.conf\n"), 0o644)

		// 14 MiB free initially: enough for live (2+2+8 = 12 MiB), leaving 10 MiB (<= 12 MiB)
		// for linux-lts-sec until olddef (20 MiB) is reclaimed after loader.conf moves to live.
		espCap = espBytes(esp) + 14*mb

		if err := s.CmdSync(); err != nil {
			t.Fatalf("expected live to publish first and secondary to reclaim old default, got: %v", err)
		}
		if FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-olddef")) {
			t.Fatal("old default dir should have been reclaimed after live became default")
		}
		if !FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-new/initramfs.img")) ||
			!FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-lts-sec/initramfs.img")) {
			t.Fatal("both live and secondary images must be published")
		}
		if got := s.loaderDefault(); got != "omarchy-"+ns+"-linux-omarchy-new.conf" {
			t.Fatalf("loader.conf default = %q, want omarchy-%s-linux-omarchy-new.conf", got, ns)
		}
	})

	t.Run("DeferDefault protects superseded dirs during staging", func(t *testing.T) {
		var espCap int64
		s, store, esp, top := setupSB(t, func(e string) int64 {
			return espCap - espBytes(e)
		})
		s.DeferDefault = true

		writeModules(top, "7.4", "linux-omarchy")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 4*mb, 4*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))

		plantType1(esp, "linux-omarchy-stale1", bytes.Repeat([]byte("S"), int(10*mb)), bytes.Repeat([]byte("S"), int(10*mb)),
			"omarchy-"+ns+"-linux-omarchy-stale1.conf")
		espCap = espBytes(esp) + 10*mb

		if err := s.CmdSync(); err == nil {
			t.Fatal("expected DeferDefault sync to fail rather than reclaim superseded dir")
		}
		if !FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-stale1/vmlinuz")) {
			t.Fatal("DeferDefault=true deleted superseded Type 1 dir")
		}
	})

	t.Run("failed conf removal aborts reclamation without deleting image dir", func(t *testing.T) {
		if os.Geteuid() == 0 {
			t.Skip("chmod 0555 does not block root")
		}
		var espCap int64
		s, store, esp, top := setupSB(t, func(e string) int64 {
			return espCap - espBytes(e)
		})

		writeModules(top, "7.4", "linux-omarchy")
		writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 4*mb, 4*mb)
		os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))

		plantType1(esp, "linux-omarchy-stale1", bytes.Repeat([]byte("S"), int(10*mb)), bytes.Repeat([]byte("S"), int(10*mb)),
			"omarchy-"+ns+"-linux-omarchy-stale1.conf")
		espCap = espBytes(esp) + 10*mb

		entriesDir := filepath.Join(esp, "loader/entries")
		os.Chmod(entriesDir, 0o555)
		defer os.Chmod(entriesDir, 0o755)

		err := s.CmdSync()
		if err == nil || !strings.Contains(err.Error(), "could not remove") {
			t.Fatalf("expected conf removal error, got: %v", err)
		}
		if !FileExists(filepath.Join(esp, "omarchy-"+ns+"/linux-omarchy-stale1/vmlinuz")) {
			t.Fatal("superseded dir was deleted even though its referencing .conf could not be removed")
		}
	})

	t.Run("never reclaims LoaderEntryDefault or @saved dir on tight ESP", func(t *testing.T) {
		cases := []struct {
			name       string
			loaderDef  string
			efiDef     string
			lastBooted string
			protected  string
		}{
			{
				name:      "LoaderEntryDefault",
				loaderDef: "omarchy-" + ns + "-linux-omarchy-other.conf",
				efiDef:    "omarchy-" + ns + "-linux-omarchy-efidef.conf",
				protected: "linux-omarchy-efidef",
			},
			{
				name:       "loader.conf @saved",
				loaderDef:  "@saved",
				lastBooted: "omarchy-" + ns + "-linux-omarchy-saved.conf",
				protected:  "linux-omarchy-saved",
			},
			{
				name:       "LoaderEntryDefault @saved",
				loaderDef:  "omarchy-" + ns + "-linux-omarchy-other.conf",
				efiDef:     "@saved",
				lastBooted: "omarchy-" + ns + "-linux-omarchy-saved.conf",
				protected:  "linux-omarchy-saved",
			},
		}
		for _, tc := range cases {
			t.Run(tc.name, func(t *testing.T) {
				var espCap int64
				s, store, esp, top := setupSB(t, func(e string) int64 {
					return espCap - espBytes(e)
				})
				writeModules(top, "7.4", "linux-omarchy")
				writeImage(store, "linux-omarchy-new", "linux-omarchy", "7.4", 4*mb, 4*mb)
				os.Symlink("../images/linux-omarchy-new", filepath.Join(store, "current/linux-omarchy"))

				protConf := "omarchy-" + ns + "-" + tc.protected + ".conf"
				plantType1(esp, tc.protected, bytes.Repeat([]byte("P"), int(10*mb)), bytes.Repeat([]byte("P"), int(10*mb)), protConf)
				os.WriteFile(filepath.Join(esp, "loader/loader.conf"), []byte("default "+tc.loaderDef+"\n"), 0o644)
				if tc.efiDef != "" {
					writeEFIVar(t, s.EFIVarsDir, "LoaderEntryDefault", tc.efiDef)
				}
				if tc.lastBooted != "" {
					writeEFIVar(t, s.EFIVarsDir, "LoaderEntryLastBooted", tc.lastBooted)
				}

				// 10 MiB free + 20 MiB protected dir would satisfy 16 MiB need if wrongly reclaimed.
				espCap = espBytes(esp) + 10*mb

				if err := s.CmdSync(); err == nil {
					t.Fatalf("expected sync to fail instead of reclaiming %s", tc.protected)
				}
				if !FileExists(filepath.Join(esp, "omarchy-"+ns, tc.protected, "vmlinuz")) ||
					!FileExists(filepath.Join(esp, "loader/entries", protConf)) {
					t.Fatalf("protected %s entry or directory was wrongly reclaimed", tc.protected)
				}
			})
		}
	})
}
