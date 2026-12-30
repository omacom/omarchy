package boot

import (
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"runtime"
	"slices"
	"strings"
	"sync"
	"sync/atomic"
	"testing"
	"time"
)

func setupBuildUKITest(t *testing.T) (*Syncer, string) {
	t.Helper()
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/Linux"), 0o755)
	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("kernel"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("initrd"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1\n"), 0o644)

	s := &Syncer{
		Store:     store,
		ESP:       esp,
		Boot:      esp,
		UKIConfig: filepath.Join(tmp, "uki.conf"),
		HWIDs:     filepath.Join(tmp, "hwids"),
		EFIArch:   "x64",
		TestMode:  true,
		Stdout:    &bytes.Buffer{},
		Stderr:    &bytes.Buffer{},
	}
	return s, filepath.Join(esp, "EFI/Linux/omarchy-01234567-live.efi")
}

func TestBuildUKIParallelProfileStubs(t *testing.T) {
	s, out := setupBuildUKITest(t)

	profs := []Profile{
		{ID: "omarchy", Pretty: "Omarchy", Order: 1000000, Cmdline: "root=UUID=1"},
		{ID: "", Pretty: "Skipped", Order: 999, Cmdline: "root=UUID=skip"},
		{ID: "snapshot-6", Pretty: "Snapshot 6", Title: "t6", Order: 6, Cmdline: "root=UUID=1 subvol=6"},
		{ID: "snapshot-5", Pretty: "Snapshot 5", Title: "t5", Order: 5, Cmdline: "root=UUID=1 subvol=5"},
		{ID: "snapshot-4", Pretty: "Snapshot 4", Title: "t4", Order: 4, Cmdline: "root=UUID=1 subvol=4"},
		{ID: "snapshot-3", Pretty: "Snapshot 3", Title: "t3", Order: 3, Cmdline: "root=UUID=1 subvol=3"},
		{ID: "snapshot-2", Pretty: "Snapshot 2", Title: "t2", Order: 2, Cmdline: "root=UUID=1 subvol=2"},
		{ID: "snapshot-1", Pretty: "Snapshot 1", Title: "t1", Order: 1, Cmdline: "root=UUID=1 subvol=1"},
	}

	var (
		inFlight      atomic.Int32
		maxConcurrent atomic.Int32
		mu            sync.Mutex
		seenOutputs   = map[string]int{}
		seenProfiles  = map[string]int{}
		seenOSRels    = map[string]int{}
		seenCmdlines  = map[string]int{}
		joinOrder     []string
		joinContents  []string
		stubErrs      []string
	)

	s.Runner = &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "df" {
				return CmdResult{Stdout: "Avail\n1073741824\n"}
			}
			if name != "ukify" {
				return CmdResult{}
			}
			isFinal := slices.ContainsFunc(args, func(a string) bool {
				return strings.HasPrefix(a, "--linux=")
			})
			var outPath, profPath, osrelPath, cmdPath string
			for _, a := range args {
				switch {
				case strings.HasPrefix(a, "--output="):
					outPath = strings.TrimPrefix(a, "--output=")
				case strings.HasPrefix(a, "--profile=@"):
					profPath = strings.TrimPrefix(a, "--profile=@")
				case strings.HasPrefix(a, "--os-release=@"):
					osrelPath = strings.TrimPrefix(a, "--os-release=@")
				case strings.HasPrefix(a, "--cmdline=@"):
					cmdPath = strings.TrimPrefix(a, "--cmdline=@")
				}
			}

			if !isFinal {
				cur := inFlight.Add(1)
				for {
					prev := maxConcurrent.Load()
					if cur <= prev || maxConcurrent.CompareAndSwap(prev, cur) {
						break
					}
				}
				time.Sleep(25 * time.Millisecond)
				defer inFlight.Add(-1)

				rawProf, err := os.ReadFile(profPath)
				if err != nil {
					mu.Lock()
					stubErrs = append(stubErrs, fmt.Sprintf("read %s: %v", profPath, err))
					mu.Unlock()
					return CmdResult{ExitCode: 1, Err: err}
				}
				mu.Lock()
				seenOutputs[outPath]++
				seenProfiles[profPath]++
				seenOSRels[osrelPath]++
				seenCmdlines[cmdPath]++
				mu.Unlock()

				if err := os.WriteFile(outPath, rawProf, 0o644); err != nil {
					return CmdResult{ExitCode: 1, Err: err}
				}
				return CmdResult{}
			}

			// Final ukify build: verify join-profile ordering and content integrity.
			for _, a := range args {
				if jp, ok := strings.CutPrefix(a, "--join-profile="); ok {
					joinOrder = append(joinOrder, filepath.Base(jp))
					raw, err := os.ReadFile(jp)
					if err != nil {
						return CmdResult{ExitCode: 1, Err: err}
					}
					firstLine, _, _ := strings.Cut(string(raw), "\n")
					joinContents = append(joinContents, firstLine)
				}
			}
			if err := os.WriteFile(outPath, []byte("final-uki-bytes"), 0o644); err != nil {
				return CmdResult{ExitCode: 1, Err: err}
			}
			return CmdResult{}
		},
	}

	if err := s.buildUKI("live", profs, out, "01234567", map[string]bool{}, ""); err != nil {
		t.Fatalf("buildUKI failed: %v", err)
	}
	if len(stubErrs) > 0 {
		t.Fatalf("stub worker errors: %v", stubErrs)
	}

	wantJoinOrder := []string{
		"profile-2.efi", "profile-3.efi", "profile-4.efi",
		"profile-5.efi", "profile-6.efi", "profile-7.efi",
	}
	if !slices.Equal(joinOrder, wantJoinOrder) {
		t.Fatalf("--join-profile order = %v, want %v", joinOrder, wantJoinOrder)
	}

	wantJoinContents := []string{
		"ID=snapshot-6", "ID=snapshot-5", "ID=snapshot-4",
		"ID=snapshot-3", "ID=snapshot-2", "ID=snapshot-1",
	}
	if !slices.Equal(joinContents, wantJoinContents) {
		t.Fatalf("--join-profile contents = %v, want %v", joinContents, wantJoinContents)
	}

	// Verify strict temp-path isolation across all 6 stub workers.
	for label, m := range map[string]map[string]int{
		"output":  seenOutputs,
		"profile": seenProfiles,
		"osrel":   seenOSRels,
		"cmdline": seenCmdlines,
	} {
		if len(m) != 6 {
			t.Fatalf("unique %s paths = %d, want 6", label, len(m))
		}
		for p, cnt := range m {
			if cnt != 1 {
				t.Fatalf("%s path %s used %d times, want 1", label, p, cnt)
			}
		}
	}

	if runtime.GOMAXPROCS(0) >= 2 && maxConcurrent.Load() < 2 {
		t.Fatalf("expected concurrent stub builds, maxConcurrent = %d", maxConcurrent.Load())
	}

	if got, err := os.ReadFile(out); err != nil || string(got) != "final-uki-bytes" {
		t.Fatalf("published UKI = %q (err=%v), want final-uki-bytes", got, err)
	}
}

func TestBuildUKIParallelProfileStubFailureDeterministic(t *testing.T) {
	s, out := setupBuildUKITest(t)
	if err := os.WriteFile(out, []byte("previous-good-uki"), 0o644); err != nil {
		t.Fatal(err)
	}

	profs := []Profile{
		{ID: "omarchy", Pretty: "Omarchy", Order: 1000000, Cmdline: "root=UUID=1"},
		{ID: "profile-ok", Pretty: "OK", Order: 4, Cmdline: "root=UUID=2"},
		{ID: "profile-fail-first", Pretty: "Fail First", Order: 3, Cmdline: "root=UUID=3"},
		{ID: "profile-ok-2", Pretty: "OK 2", Order: 2, Cmdline: "root=UUID=4"},
		{ID: "profile-fail-second", Pretty: "Fail Second", Order: 1, Cmdline: "root=UUID=5"},
	}

	var (
		finalCalled atomic.Bool
		active      atomic.Int32
	)
	s.Runner = &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "df" {
				return CmdResult{Stdout: "Avail\n1073741824\n"}
			}
			if name != "ukify" {
				return CmdResult{}
			}
			if slices.ContainsFunc(args, func(a string) bool { return strings.HasPrefix(a, "--linux=") }) {
				finalCalled.Store(true)
				return CmdResult{}
			}
			active.Add(1)
			defer active.Add(-1)

			var outPath string
			for _, a := range args {
				if v, ok := strings.CutPrefix(a, "--output="); ok {
					outPath = v
				}
			}
			switch filepath.Base(outPath) {
			case "profile-3.efi":
				// Fail later in wall-clock time, but earlier in profile order.
				time.Sleep(40 * time.Millisecond)
				return CmdResult{ExitCode: 1, Err: errors.New("exit 1"), Stderr: "first-in-order error\n"}
			case "profile-5.efi":
				// Fail immediately, later in profile order.
				return CmdResult{ExitCode: 1, Err: errors.New("exit 1"), Stderr: "second-in-order error\n"}
			default:
				_ = os.WriteFile(outPath, []byte("stub"), 0o644)
				return CmdResult{}
			}
		},
	}

	err := s.buildUKI("live", profs, out, "01234567", map[string]bool{}, "")
	if err == nil {
		t.Fatal("expected buildUKI to fail when profile stub workers fail")
	}
	if !strings.Contains(err.Error(), "profile-fail-first") || !strings.Contains(err.Error(), "first-in-order error") {
		t.Fatalf("expected deterministic first-in-order failure, got: %v", err)
	}
	if active.Load() != 0 {
		t.Fatalf("workers still active after buildUKI returned: %d", active.Load())
	}
	if finalCalled.Load() {
		t.Fatal("final ukify build must not run after stub failure")
	}
	if got, _ := os.ReadFile(out); string(got) != "previous-good-uki" {
		t.Fatalf("existing published UKI was modified: %q", got)
	}
}

func TestUKIInputsParallelMultiDTBOrder(t *testing.T) {
	tmp := t.TempDir()
	ukiConf := filepath.Join(tmp, "uki.conf")
	hwids := filepath.Join(tmp, "hwids")
	dtbsDir := filepath.Join(tmp, "dtbs")
	extraDir := filepath.Join(tmp, "extra")
	os.MkdirAll(filepath.Join(hwids, "aa64"), 0o755)
	os.MkdirAll(dtbsDir, 0o755)
	os.MkdirAll(extraDir, 0o755)

	hwidFile := filepath.Join(hwids, "aa64/board.json")
	os.WriteFile(hwidFile, []byte(`{"id":"board"}`), 0o644)

	var dtbPaths []string
	var wantBuf bytes.Buffer

	hwidSum := sha256.Sum256([]byte(`{"id":"board"}`))
	fmt.Fprintf(&wantBuf, "%s  %s\n", hex.EncodeToString(hwidSum[:]), hwidFile)

	var dtbLines []string
	for i := range 8 {
		p := filepath.Join(dtbsDir, fmt.Sprintf("board-%02d.dtb", i))
		data := []byte(fmt.Sprintf("dtb-content-%02d\n", i))
		os.WriteFile(p, data, 0o644)
		dtbPaths = append(dtbPaths, p)
		sum := sha256.Sum256(data)
		dtbLines = append(dtbLines, fmt.Sprintf("%s  %s\n", hex.EncodeToString(sum[:]), p))
	}

	extraFiles := []struct {
		name, data string
	}{
		{"b.json", "extra-b"},
		{"a.json", "extra-a"},
	}
	var extraLines []string
	for _, ef := range extraFiles {
		p := filepath.Join(extraDir, ef.name)
		os.WriteFile(p, []byte(ef.data), 0o644)
		sum := sha256.Sum256([]byte(ef.data))
		extraLines = append(extraLines, fmt.Sprintf("%s  %s", hex.EncodeToString(sum[:]), p))
	}
	slices.Sort(extraLines)

	confText := fmt.Sprintf("[UKI]\nDeviceTreeAuto=%s\nHWIDs=%s\n", strings.Join(dtbPaths, " "), extraDir)
	os.WriteFile(ukiConf, []byte(confText), 0o644)

	wantBuf.WriteString(confText)
	for _, l := range dtbLines {
		wantBuf.WriteString(l)
	}
	for _, l := range extraLines {
		wantBuf.WriteString(l)
		wantBuf.WriteByte('\n')
	}

	got, err := UKIInputs(ukiConf, hwids, "aa64")
	if err != nil {
		t.Fatalf("UKIInputs failed: %v", err)
	}
	if !bytes.Equal(got, wantBuf.Bytes()) {
		t.Fatalf("UKIInputs output mismatch:\ngot:\n%s\nwant:\n%s", got, wantBuf.Bytes())
	}
}

func BenchmarkBuildUKIProfileStubs(b *testing.B) {
	tmp := b.TempDir()
	binDir := filepath.Join(tmp, "bin")
	store := filepath.Join(tmp, "store")
	esp := filepath.Join(tmp, "esp")
	os.MkdirAll(binDir, 0o755)
	os.MkdirAll(filepath.Join(store, "images/live"), 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/Linux"), 0o755)

	os.WriteFile(filepath.Join(store, "images/live/vmlinuz"), []byte("kernel"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/initramfs.img"), []byte("initrd"), 0o644)
	os.WriteFile(filepath.Join(store, "images/live/manifest"), []byte("PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=UUID=1\n"), 0o644)

	ukifyScript := `#!/bin/bash
is_final=0
out=""
for a in "$@"; do
  case "$a" in
    --linux=*) is_final=1 ;;
    --output=*) out="${a#--output=}" ;;
  esac
done
if (( ! is_final )); then
  sleep 0.2
fi
printf 'uki\n' >"$out"
`
	dfScript := "#!/bin/bash\nprintf 'Avail\\n1073741824\\n'\n"
	if err := os.WriteFile(filepath.Join(binDir, "ukify"), []byte(ukifyScript), 0o755); err != nil {
		b.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(binDir, "df"), []byte(dfScript), 0o755); err != nil {
		b.Fatal(err)
	}
	b.Setenv("PATH", binDir+":"+os.Getenv("PATH"))

	s := &Syncer{
		Store:     store,
		ESP:       esp,
		Boot:      esp,
		UKIConfig: filepath.Join(tmp, "uki.conf"),
		HWIDs:     filepath.Join(tmp, "hwids"),
		EFIArch:   "x64",
		TestMode:  true,
		Runner:    OSRunner{},
		Stdout:    &bytes.Buffer{},
		Stderr:    &bytes.Buffer{},
	}
	out := filepath.Join(esp, "EFI/Linux/omarchy-01234567-live.efi")
	profs := []Profile{
		{ID: "omarchy", Pretty: "Omarchy", Order: 1000000, Cmdline: "root=UUID=1"},
		{ID: "snapshot-6", Pretty: "Snapshot 6", Title: "t6", Order: 6, Cmdline: "root=UUID=1 subvol=6"},
		{ID: "snapshot-5", Pretty: "Snapshot 5", Title: "t5", Order: 5, Cmdline: "root=UUID=1 subvol=5"},
		{ID: "snapshot-4", Pretty: "Snapshot 4", Title: "t4", Order: 4, Cmdline: "root=UUID=1 subvol=4"},
		{ID: "snapshot-3", Pretty: "Snapshot 3", Title: "t3", Order: 3, Cmdline: "root=UUID=1 subvol=3"},
		{ID: "snapshot-2", Pretty: "Snapshot 2", Title: "t2", Order: 2, Cmdline: "root=UUID=1 subvol=2"},
		{ID: "snapshot-1", Pretty: "Snapshot 1", Title: "t1", Order: 1, Cmdline: "root=UUID=1 subvol=1"},
	}

	b.ResetTimer()
	for range b.N {
		if err := s.buildUKI("live", profs, out, "01234567", map[string]bool{}, ""); err != nil {
			b.Fatal(err)
		}
	}
}
