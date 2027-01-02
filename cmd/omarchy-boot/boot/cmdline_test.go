package boot

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

func TestAssembleCmdline(t *testing.T) {
	tmp := t.TempDir()
	root := filepath.Join(tmp, "root")
	if err := os.MkdirAll(filepath.Join(root, "etc/kernel"), 0o755); err != nil {
		t.Fatal(err)
	}
	defaults := filepath.Join(tmp, "defaults")
	os.WriteFile(filepath.Join(root, "etc/kernel/cmdline"), []byte("root=/dev/mapper/root rw\n"), 0o644)
	os.WriteFile(defaults, []byte("# comment\nquiet splash\n"), 0o644)

	// No drop-ins directory at all.
	if got, err := AssembleCmdline(root, defaults); err != nil || got != "root=/dev/mapper/root rw quiet splash" {
		t.Fatalf("without drop-ins: got %q err=%v", got, err)
	}

	// Comment-only drop-in and ordered drop-ins.
	os.MkdirAll(filepath.Join(root, "etc/cmdline.d"), 0o755)
	os.WriteFile(filepath.Join(root, "etc/cmdline.d/zz-empty.conf"), []byte("# only a comment\n"), 0o644)
	os.WriteFile(filepath.Join(root, "etc/cmdline.d/resume.conf"), []byte("resume=/dev/mapper/root\n"), 0o644)
	if got, err := AssembleCmdline(root, defaults); err != nil || got != "root=/dev/mapper/root rw quiet splash resume=/dev/mapper/root" {
		t.Fatalf("with drop-ins: got %q err=%v", got, err)
	}

	// omarchy-defaults.conf replaces packaged defaults.
	os.WriteFile(filepath.Join(root, "etc/cmdline.d/omarchy-defaults.conf"), []byte("loglevel=3\n"), 0o644)
	if got, err := AssembleCmdline(root, defaults); err != nil || got != "root=/dev/mapper/root rw loglevel=3 resume=/dev/mapper/root" {
		t.Fatalf("with defaults override: got %q err=%v", got, err)
	}

	// Hidden dotfiles in etc/cmdline.d/ must be excluded (matching Bash glob).
	os.WriteFile(filepath.Join(root, "etc/cmdline.d/.backup.conf"), []byte("debug_hidden=1\n"), 0o644)
	if got, err := AssembleCmdline(root, defaults); err != nil || strings.Contains(got, "debug_hidden=1") {
		t.Fatalf("hidden dotfile leaked into cmdline: %q err=%v", got, err)
	}

	// Unreadable /etc/kernel/cmdline must fail instead of silently dropping boot settings.
	if os.Geteuid() != 0 {
		cmdlineFile := filepath.Join(root, "etc/kernel/cmdline")
		if err := os.Chmod(cmdlineFile, 0o000); err != nil {
			t.Fatal(err)
		}
		defer os.Chmod(cmdlineFile, 0o644)
		if _, err := AssembleCmdline(root, defaults); err == nil {
			t.Fatal("unreadable /etc/kernel/cmdline should return an error")
		}
	}
}

func TestCmdlineWithSubvol(t *testing.T) {
	got, err := CmdlineWithSubvol("root=UUID=1 rootflags=compress=zstd,subvol=@,noatime rw", "@/.snapshots/12/snapshot")
	if err != nil {
		t.Fatal(err)
	}
	want := "root=UUID=1 rootflags=compress=zstd,subvol=@/.snapshots/12/snapshot,noatime rw"
	if got != want {
		t.Fatalf("got %q, want %q", got, want)
	}

	if _, err := CmdlineWithSubvol("root=UUID=1 rootflags=subvolid=256,subvol=@ rw", "@/.snapshots/1/snapshot"); err == nil {
		t.Fatal("expected error for subvolid=")
	}
	if _, err := CmdlineWithSubvol("root=UUID=1 rw", "@/.snapshots/1/snapshot"); err == nil {
		t.Fatal("expected error for missing rootflags=subvol=")
	}
}

func TestCmdlineWithout(t *testing.T) {
	got := CmdlineWithout("root=UUID=1 resume=UUID=2 resume_offset=9 rw", "resume")
	if got != "root=UUID=1 resume_offset=9 rw" {
		t.Fatalf("got %q", got)
	}
}

func TestCmdlineWithSecureBoot(t *testing.T) {
	x64 := SecureBootSwitches("x64")
	aa64 := SecureBootSwitches("aa64")
	wantX64 := "lockdown=integrity iommu.passthrough=0 intel_iommu=on sysctl.kernel.kexec_load_disabled=1"

	got := CmdlineWithSecureBoot("root=UUID=1 rw lockdown=none iommu.passthrough=1 -- init-arg lockdown=keep", x64)
	if got != "root=UUID=1 rw "+wantX64+" -- init-arg lockdown=keep" {
		t.Fatalf("before --: got %q", got)
	}
	if got := CmdlineWithSecureBoot("", x64); got != wantX64 {
		t.Fatalf("empty cmdline: got %q", got)
	}
	if got := CmdlineWithSecureBoot("root=UUID=1 foo=* -- bar=?", x64); got != "root=UUID=1 foo=* "+wantX64+" -- bar=?" {
		t.Fatalf("glob preservation: got %q", got)
	}
	gotAA := CmdlineWithSecureBoot("root=UUID=1 rw intel_iommu=on", aa64)
	if strings.Contains(gotAA, "intel_iommu") {
		t.Fatalf("aarch64 should omit intel_iommu: got %q", gotAA)
	}
}

func TestCmdlineValuesAndEquivalent(t *testing.T) {
	tmp := t.TempDir()
	if vals, err := CmdlineValues(filepath.Join(tmp, "missing")); err != nil || len(vals) != 0 {
		t.Fatalf("missing file should return nil, nil: %v, %v", vals, err)
	}
	f := filepath.Join(tmp, "limine.conf")
	os.WriteFile(f, []byte(`
# KERNEL_CMDLINE[default]="ignored comment"
KERNEL_CMDLINE[default]+=" root=UUID=1 rw"
KERNEL_CMDLINE[default]+=" quiet"
KERNEL_CMDLINE[fallback]+=" nomodeset"
`), 0o644)
	vals, err := CmdlineValues(f)
	if err != nil || len(vals) != 3 || vals[0] != " root=UUID=1 rw" || vals[1] != " quiet" || !strings.HasPrefix(vals[2], "UNSUPPORTED: ") {
		t.Fatalf("unexpected values: %#v err=%v", vals, err)
	}
	if os.Geteuid() != 0 {
		if err := os.Chmod(f, 0o000); err != nil {
			t.Fatal(err)
		}
		defer os.Chmod(f, 0o644)
		if _, err := CmdlineValues(f); err == nil {
			t.Fatal("unreadable limine config must return an error")
		}
	}

	if !CmdlineEquivalent("root=1 rw quiet", "quiet root=1 rw") {
		t.Fatal("reordered independent params should be equivalent")
	}
	if CmdlineEquivalent("root=1 ro rw", "root=1 rw ro") {
		t.Fatal("swapped ro/rw order must not be equivalent")
	}
	if CmdlineEquivalent("loglevel=0 loglevel=3", "loglevel=3 loglevel=0") {
		t.Fatal("swapped repeated param order must not be equivalent")
	}
	if !CmdlineEquivalent("a=1 b=2 a=3", "b=2 a=1 a=3") {
		t.Fatal("preserved relative order of repeated param should be equivalent")
	}

	// Kernel vs init arguments separated by "--" must be compared independently.
	if CmdlineEquivalent("root=1 quiet -- initarg=1", "root=1 -- quiet initarg=1") {
		t.Fatal("moving parameter across -- must not be equivalent")
	}
	if CmdlineEquivalent("root=1 rw", "root=1 rw --") {
		t.Fatal("presence/absence of -- must not be equivalent")
	}
	if !CmdlineEquivalent("root=1 quiet -- a=1 b=2", "quiet root=1 -- b=2 a=1") {
		t.Fatal("independent reordering within each side of -- should be equivalent")
	}
	if CmdlineEquivalent("root=1 -- a=1 a=2", "root=1 -- a=2 a=1") {
		t.Fatal("swapped repeated init arg after -- must not be equivalent")
	}
}

func TestCmdlineBaseWithoutManagedDuplicates(t *testing.T) {
	base := "root=UUID=test rw quiet resume=/dev/mapper/root resume_offset=123 rtc_cmos.use_acpi_alarm=1 console=ttyS0"
	assembled := base + " quiet resume=/dev/mapper/root resume_offset=123 rtc_cmos.use_acpi_alarm=1 console=ttyS0"
	if got := CmdlineBaseWithoutManagedDuplicates(base, assembled); got != "root=UUID=test rw console=ttyS0" {
		t.Fatalf("identical managed duplicates: got %q", got)
	}
	if got := CmdlineBaseWithoutManagedDuplicates(base, assembled+" resume_offset=456"); got != "root=UUID=test rw resume_offset=123 console=ttyS0" {
		t.Fatalf("conflicting value must stay: got %q", got)
	}
	if got := CmdlineBaseWithoutManagedDuplicates(base, assembled+" -- resume_offset=456"); got != base {
		t.Fatalf("-- separator must leave base unchanged: got %q", got)
	}
	if got := CmdlineBaseWithoutManagedDuplicates(base, assembled+" custom='a quiet b'"); got != base {
		t.Fatalf("quoted value must leave base unchanged: got %q", got)
	}
	// Hyphen/underscore equivalence in kernel param names.
	baseHyphen := "root=UUID=test rw resume-offset=123"
	if got := CmdlineBaseWithoutManagedDuplicates(baseHyphen, baseHyphen+" resume-offset=123"); got != "root=UUID=test rw" {
		t.Fatalf("hyphenated single-value key: got %q", got)
	}
}

func TestDedupeWords(t *testing.T) {
	if got := DedupeWords("a b a c b d"); got != "a b c d" {
		t.Fatalf("got %q", got)
	}
}

func TestStoreFstabEntry(t *testing.T) {
	cases := []string{
		"subvolid=256,subvol=/@",
		"rw,subvolid=256,subvol=/@,compress=zstd",
		"subvol=@,subvolid=256",
		"rw,subvol=/@",
	}
	for _, opts := range cases {
		entry := StoreFstabEntry("UUID=x / btrfs " + opts + " 0 0")
		fields := strings.Fields(entry)
		if len(fields) != 6 || fields[1] != "/var/lib/omarchy/boot" || fields[5] != "0" {
			t.Fatalf("bad entry for %s: %q", opts, entry)
		}
		if strings.Contains(fields[3], "subvolid=") {
			t.Fatalf("subvolid leaked in %q", entry)
		}
		if !strings.Contains(","+fields[3]+",", ",subvol=/@omarchy-boot,") {
			t.Fatalf("missing subvol=/@omarchy-boot in %q", entry)
		}
	}

	// Optional dump/pass fields (4-field and 5-field fstab(5) lines) are valid.
	if got := StoreFstabEntry("UUID=x / btrfs rw,subvol=/@"); got != "UUID=x\t/var/lib/omarchy/boot\tbtrfs\trw,subvol=/@omarchy-boot\t0\t0" {
		t.Fatalf("4-field fstab entry = %q", got)
	}
	if got := StoreFstabEntry("UUID=x / btrfs rw,subvol=@ 1"); got != "UUID=x\t/var/lib/omarchy/boot\tbtrfs\trw,subvol=/@omarchy-boot\t1\t0" {
		t.Fatalf("5-field fstab entry = %q", got)
	}
	if got := StoreFstabEntry("UUID=x / btrfs"); got != "" {
		t.Fatalf("3-field malformed fstab entry should return empty, got %q", got)
	}
}

func TestEditLoaderConfForWindows(t *testing.T) {
	base := "timeout 0\neditor no\ndefault omarchy.efi\n"
	raised := EditLoaderConfForWindows(base, true)
	wantRaised := TimeoutMark + "\ntimeout 5\neditor no\ndefault omarchy.efi\n"
	if raised != wantRaised {
		t.Fatalf("raised:\ngot:  %q\nwant: %q", raised, wantRaised)
	}
	// Idempotent second run.
	if again := EditLoaderConfForWindows(raised, true); again != raised {
		t.Fatalf("idempotent run changed: %q", again)
	}
	// Undo when Windows removed.
	if undone := EditLoaderConfForWindows(raised, false); undone != base {
		t.Fatalf("undone:\ngot:  %q\nwant: %q", undone, base)
	}
	// User timeout left alone.
	userConf := "timeout 3\ndefault omarchy.efi\n"
	if got := EditLoaderConfForWindows(userConf, true); got != userConf {
		t.Fatalf("user timeout modified: %q", got)
	}
	// User-modified raised timeout becomes theirs.
	edited := strings.Replace(raised, "timeout 5", "timeout 7", 1)
	afterEdit := EditLoaderConfForWindows(edited, true)
	afterGone := EditLoaderConfForWindows(afterEdit, false)
	if afterGone != "timeout 7\neditor no\ndefault omarchy.efi\n" {
		t.Fatalf("edited raised timeout: %q", afterGone)
	}
	// Legacy BitLocker marks removed while user setting stays.
	for _, mark := range BitlockerMarks {
		withOld := base + mark + "\nreboot-for-bitlocker yes\n"
		got := EditLoaderConfForWindows(withOld, true)
		if strings.Contains(got, "reboot-for-bitlocker") || strings.Contains(got, "BitLocker") {
			t.Fatalf("legacy mark %q not stripped: %q", mark, got)
		}
	}
	withUserBL := base + "reboot-for-bitlocker yes\n"
	if got := EditLoaderConfForWindows(withUserBL, false); !strings.Contains(got, "reboot-for-bitlocker yes\n") {
		t.Fatalf("user reboot-for-bitlocker dropped: %q", got)
	}
	// Missing trailing newline handled cleanly.
	noNL := "timeout 0\ndefault omarchy.efi"
	got := EditLoaderConfForWindows(noNL, true)
	if got != TimeoutMark+"\ntimeout 5\ndefault omarchy.efi\n" {
		t.Fatalf("no trailing newline: %q", got)
	}
}

func TestUKIInputs(t *testing.T) {
	tmp := t.TempDir()
	ukiConf := filepath.Join(tmp, "uki.conf")
	hwids := filepath.Join(tmp, "hwids")

	none, err := UKIInputs(ukiConf, hwids, "x64")
	if err != nil {
		t.Fatal(err)
	}

	dtbs := filepath.Join(tmp, "dtbs")
	os.MkdirAll(dtbs, 0o755)
	dtb1 := filepath.Join(dtbs, "x1e80100-laptop.dtb")
	dtb2 := filepath.Join(dtbs, "other.dtb")
	os.WriteFile(dtb1, []byte("tree-1\n"), 0o644)
	os.WriteFile(ukiConf, []byte("[UKI]\nDeviceTree="+dtb1+"\n"), 0o644)
	first, _ := UKIInputs(ukiConf, hwids, "x64")
	if string(first) == string(none) {
		t.Fatal("uki.conf should change UKI inputs")
	}
	if os.Geteuid() != 0 {
		if err := os.Chmod(ukiConf, 0o000); err != nil {
			t.Fatal(err)
		}
		if _, err := UKIInputs(ukiConf, hwids, "x64"); err == nil {
			os.Chmod(ukiConf, 0o644)
			t.Fatal("unreadable uki.conf must return an error")
		}
		if err := os.Chmod(ukiConf, 0o644); err != nil {
			t.Fatal(err)
		}
	}

	os.WriteFile(dtb1, []byte("tree-2\n"), 0o644)
	second, _ := UKIInputs(ukiConf, hwids, "x64")
	if string(second) == string(first) {
		t.Fatal("changed DTB should change UKI inputs")
	}

	os.WriteFile(dtb2, []byte("tree-2\n"), 0o644)
	os.WriteFile(ukiConf, []byte("[UKI]\nDeviceTreeAuto="+dtb1+" "+dtb2+"\n"), 0o644)
	third, _ := UKIInputs(ukiConf, hwids, "x64")
	os.WriteFile(dtb2, []byte("tree-3\n"), 0o644)
	fourth, _ := UKIInputs(ukiConf, hwids, "x64")
	if string(fourth) == string(third) {
		t.Fatal("every DTB in DeviceTreeAuto should affect UKI inputs")
	}

	// HWIDs directory and symlinks.
	os.MkdirAll(filepath.Join(hwids, "x64"), 0o755)
	os.MkdirAll(filepath.Join(tmp, "vendor"), 0o755)
	hwidA := filepath.Join(hwids, "x64/a.json")
	os.WriteFile(hwidA, []byte(`{"name":"a"}`), 0o644)
	before, _ := UKIInputs(ukiConf, hwids, "x64")
	os.WriteFile(hwidA, []byte(`{"name":"b"}`), 0o644)
	after, _ := UKIInputs(ukiConf, hwids, "x64")
	if string(after) == string(before) {
		t.Fatal("changed HWID file should change UKI inputs")
	}

	vendorC := filepath.Join(tmp, "vendor/c.json")
	os.WriteFile(vendorC, []byte(`{"name":"c"}`), 0o644)
	os.Symlink(vendorC, filepath.Join(hwids, "x64/c.json"))
	before, _ = UKIInputs(ukiConf, hwids, "x64")
	os.WriteFile(vendorC, []byte(`{"name":"d"}`), 0o644)
	after, _ = UKIInputs(ukiConf, hwids, "x64")
	if string(after) == string(before) {
		t.Fatal("changed symlinked HWID file should change UKI inputs")
	}

	// Directory named in uki.conf.
	named := filepath.Join(tmp, "named")
	os.MkdirAll(named, 0o755)
	os.WriteFile(filepath.Join(named, "e.json"), []byte(`{"name":"e"}`), 0o644)
	os.WriteFile(ukiConf, []byte("[UKI]\nHWIDs="+named+"\n"), 0o644)
	before, _ = UKIInputs(ukiConf, hwids, "x64")
	os.WriteFile(filepath.Join(named, "e.json"), []byte(`{"name":"f"}`), 0o644)
	after, _ = UKIInputs(ukiConf, hwids, "x64")
	if string(after) == string(before) {
		t.Fatal("changed file in directory named by uki.conf should change UKI inputs")
	}
}

func TestSwapHoldsHibernationImage(t *testing.T) {
	tmp := t.TempDir()
	swap := filepath.Join(tmp, "swapfile")
	if holds, err := SwapHoldsHibernationImage(swap, 4096); err != nil || holds {
		t.Fatalf("missing swapfile should not hold hibernation image: holds=%v err=%v", holds, err)
	}
	for _, pageSize := range []int{4096, 16384, 65536} {
		buf := make([]byte, pageSize)
		copy(buf[pageSize-10:], "SWAPSPACE2")
		os.WriteFile(swap, buf, 0o600)
		if holds, err := SwapHoldsHibernationImage(swap, pageSize); err != nil || holds {
			t.Fatalf("clean %d-byte swapfile reported hibernation image: holds=%v err=%v", pageSize, holds, err)
		}

		// Hibernated image (even with stale SWAPSPACE2 at 4086 on >4K pages).
		buf = make([]byte, pageSize)
		if pageSize > 4096 {
			copy(buf[4086:], "SWAPSPACE2")
		}
		copy(buf[pageSize-10:], "S1SUSPEND\x00")
		os.WriteFile(swap, buf, 0o600)
		if holds, err := SwapHoldsHibernationImage(swap, pageSize); err != nil || !holds {
			t.Fatalf("hibernated %d-byte swapfile did not report hibernation image: holds=%v err=%v", pageSize, holds, err)
		}
	}
	if os.Geteuid() != 0 {
		if err := os.Chmod(swap, 0o000); err != nil {
			t.Fatal(err)
		}
		defer os.Chmod(swap, 0o600)
		if _, err := SwapHoldsHibernationImage(swap, 4096); err == nil {
			t.Fatal("unreadable swapfile must return an error")
		}
	}
}

func TestVerifyCACertPEM(t *testing.T) {
	caPEM := filepath.Join("..", "..", "..", "default", "boot", "omarchy-secure-boot-ca.pem")
	if !IsRegularFile(caPEM) {
		t.Fatalf("committed Root CA PEM missing at %s", caPEM)
	}
	if !VerifyCACertPEM(caPEM, DefaultCASHA256) {
		t.Fatal("committed Root CA PEM failed verification against DefaultCASHA256")
	}
	bad := filepath.Join(t.TempDir(), "bad.pem")
	os.WriteFile(bad, []byte("not-a-cert\n"), 0o644)
	if VerifyCACertPEM(bad, DefaultCASHA256) {
		t.Fatal("tampered CA PEM must fail verification")
	}
}
