package boot

import (
	"bytes"
	"errors"
	"io"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"syscall"
	"testing"
	"time"
)

func newTestSwitcher(t *testing.T, r *fakeRunner) (*Switcher, string) {
	t.Helper()
	tmp := t.TempDir()
	store := filepath.Join(tmp, "store")
	esp := filepath.Join(tmp, "esp")
	snaps := filepath.Join(tmp, "snapshots")
	rootDir := filepath.Join(tmp, "root")
	efivars := filepath.Join(tmp, "efivars")
	os.MkdirAll(store, 0o755)
	os.MkdirAll(filepath.Join(esp, "EFI/Linux"), 0o755)
	os.MkdirAll(snaps, 0o755)
	os.MkdirAll(rootDir, 0o755)
	os.MkdirAll(efivars, 0o755)

	os.MkdirAll(filepath.Join(rootDir, "etc/mkinitcpio.conf.d"), 0o755)
	os.WriteFile(filepath.Join(rootDir, "etc/mkinitcpio.conf"), []byte("HOOKS=(base udev autodetect block filesystems fsck)\n"), 0o644)
	os.WriteFile(filepath.Join(rootDir, "etc/mkinitcpio.conf.d/00-omarchy-hooks.conf"),
		[]byte("HOOKS=(base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf kms keymap consolefont block encrypt filesystems fsck omarchy-snapshot-overlay omarchy-restore)\n"), 0o644)

	mid := filepath.Join(tmp, "machine-id")
	bid := filepath.Join(tmp, "boot-id")
	loaderSrc := filepath.Join(tmp, "systemd-bootx64.efi")
	os.WriteFile(mid, []byte("0123456789abcdef0123456789abcdef\n"), 0o644)
	os.WriteFile(bid, []byte("11111111-1111-1111-1111-111111111111\n"), 0o644)
	os.WriteFile(loaderSrc, []byte("systemd-boot\n"), 0o644)

	return &Switcher{
		Store:           store,
		ESP:             esp,
		Boot:            esp,
		EFIArch:         "x64",
		LoaderSource:    loaderSrc,
		LoaderPath:      `\EFI\systemd\systemd-bootx64.efi`,
		Fallback:        "EFI/BOOT/BOOTX64.EFI",
		LoaderLabel:     "Omarchy Boot",
		BootDefaults:    filepath.Join(tmp, "defaults"),
		Top:             filepath.Join(tmp, "top"),
		MachineIDFile:   mid,
		BootIDFile:      bid,
		PacmanHooksDir:  filepath.Join(tmp, "hooks"),
		SnapshotsDir:    snaps,
		RootDir:         rootDir,
		EFIVarsDir:      efivars,
		ProvisioningKey: filepath.Join(tmp, "no-provisioning-key"),
		Runner:          r,
		Stdin:           strings.NewReader(""),
		Stdout:          &bytes.Buffer{},
		Stderr:          &bytes.Buffer{},
	}, tmp
}

func writeEFIVar(t *testing.T, dir, name, val string) {
	t.Helper()
	var buf bytes.Buffer
	buf.Write([]byte{7, 0, 0, 0})
	for _, b := range []byte(val) {
		buf.WriteByte(b)
		buf.WriteByte(0)
	}
	buf.Write([]byte{0, 0})
	if err := os.WriteFile(filepath.Join(dir, name+"-"+LoaderGUID), buf.Bytes(), 0o644); err != nil {
		t.Fatal(err)
	}
}

func TestBackupAndRestoreESP(t *testing.T) {
	// Pre-existing systemd-boot is backed up once and restored on revert.
	w, _ := newTestSwitcher(t, &fakeRunner{})
	os.MkdirAll(filepath.Join(w.ESP, "EFI/systemd"), 0o755)
	os.MkdirAll(filepath.Join(w.ESP, "loader"), 0o755)
	os.WriteFile(filepath.Join(w.ESP, "EFI/systemd/systemd-bootx64.efi"), []byte("theirs\n"), 0o644)
	os.WriteFile(filepath.Join(w.ESP, "loader/loader.conf"), []byte("default theirs\n"), 0o644)
	os.WriteFile(filepath.Join(w.ESP, "EFI/Linux/other-os.efi"), []byte("theirs\n"), 0o644)

	if err := w.BackupESP(); err != nil {
		t.Fatal(err)
	}
	os.WriteFile(filepath.Join(w.ESP, "EFI/systemd/systemd-bootx64.efi"), []byte("ours\n"), 0o644)
	os.WriteFile(filepath.Join(w.ESP, "loader/loader.conf"), []byte("default omarchy\n"), 0o644)
	os.WriteFile(filepath.Join(w.ESP, "EFI/Linux/omarchy-01234567-linux-omarchy-abc.efi"), []byte("ours\n"), 0o644)
	// Second BackupESP must not overwrite first backup.
	if err := w.BackupESP(); err != nil {
		t.Fatal(err)
	}
	if err := w.RestoreESP(); err != nil {
		t.Fatal(err)
	}

	if got, _ := os.ReadFile(filepath.Join(w.ESP, "EFI/systemd/systemd-bootx64.efi")); string(got) != "theirs\n" {
		t.Fatalf("loader not restored: %q", got)
	}
	if got, _ := os.ReadFile(filepath.Join(w.ESP, "loader/loader.conf")); string(got) != "default theirs\n" {
		t.Fatalf("loader.conf not restored: %q", got)
	}
	if FileExists(filepath.Join(w.ESP, "EFI/Linux/omarchy-01234567-linux-omarchy-abc.efi")) {
		t.Fatal("our UKI should be removed")
	}
	if !FileExists(filepath.Join(w.ESP, "EFI/Linux/other-os.efi")) {
		t.Fatal("other-os UKI should stay")
	}

	// Early stop before BackupESP: RestoreESP leaves foreign systemd-boot untouched.
	w2, _ := newTestSwitcher(t, &fakeRunner{})
	os.MkdirAll(filepath.Join(w2.ESP, "EFI/systemd"), 0o755)
	os.WriteFile(filepath.Join(w2.ESP, "EFI/systemd/systemd-bootx64.efi"), []byte("theirs\n"), 0o644)
	w2.stateSet("backend", "limine")
	if err := w2.RestoreESP(); err != nil {
		t.Fatal(err)
	}
	if got, _ := os.ReadFile(filepath.Join(w2.ESP, "EFI/systemd/systemd-bootx64.efi")); string(got) != "theirs\n" {
		t.Fatalf("early stop disturbed foreign loader: %q", got)
	}
}

func TestFilterBootOrderAndRegisterTrial(t *testing.T) {
	table := "BootOrder: 0002,2002,0001\nBoot0001* EFI Hard Drive\nBoot0002* Limine\n"
	got, err := FilterBootOrder(table, "0002,0001,2001,3002,2002,2004,0000", "", false)
	if err != nil || got != "0002,0001" {
		t.Fatalf("got %q err %v", got, err)
	}

	// Hex entry 3E00 preserved and trial entry appended once.
	var efiCalls []string
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p1\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "efibootmgr":
				if len(args) == 0 {
					return CmdResult{Stdout: "BootOrder: 3E00,0002\nBoot0002* Entry\nBoot0003* Omarchy Boot\nBoot3E00* Entry\n"}
				}
				if len(args) == 1 && args[0] == "-v" {
					return CmdResult{Stdout: "BootOrder: 3E00,0002\nBoot0002* Entry\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\limine\\BOOTX64.EFI)\nBoot0003* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\\EFI\\systemd\\systemd-bootx64.efi\nBoot3E00* Entry\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\limine\\BOOTX64.EFI)\n"}
				}
				efiCalls = append(efiCalls, strings.Join(args, " "))
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	w.stateSet("boot_order", "3E00,0002")
	if err := w.RegisterTrial(); err != nil {
		t.Fatal(err)
	}
	if !slices.Contains(efiCalls, "--quiet --bootorder 3E00,0002,0003") || !slices.Contains(efiCalls, "--quiet --bootnext 0003") {
		t.Fatalf("unexpected efi calls: %v", efiCalls)
	}

	// Refuses to arm trial when no fallback survives.
	efiCalls = nil
	rNoFallback := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p1\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "efibootmgr":
				if len(args) == 0 {
					return CmdResult{Stdout: "BootCurrent: 0005\nBootOrder: 0005\nBoot0005* Omarchy Boot\n"}
				}
				if len(args) == 1 && args[0] == "-v" {
					return CmdResult{Stdout: "BootCurrent: 0005\nBootOrder: 0005\nBoot0005* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\\EFI\\systemd\\systemd-bootx64.efi\n"}
				}
				efiCalls = append(efiCalls, strings.Join(args, " "))
			}
			return CmdResult{}
		},
	}
	w2, _ := newTestSwitcher(t, rNoFallback)
	w2.stateSet("boot_order", "0001,0002")
	if err := w2.RegisterTrial(); err == nil {
		t.Fatal("expected error when no fallback remains")
	}
	if len(efiCalls) != 0 {
		t.Fatalf("should not touch EFI on error: %v", efiCalls)
	}

	// Inactive Limine, Windows Boot Manager, or another systemd-boot entry cannot satisfy fallback.
	badTables := []struct {
		name  string
		table string
		want  string
	}{
		{
			name:  "only inactive Limine",
			table: "BootOrder: 0002,0003\nBoot0002  Limine\nBoot0003* Omarchy Boot\n",
			want:  "0002,0003",
		},
		{
			name:  "only Windows Boot Manager",
			table: "BootOrder: 0001,0003\nBoot0001* Windows Boot Manager\nBoot0003* Omarchy Boot\n",
			want:  "0001,0003",
		},
		{
			name:  "Windows plus inactive Limine plus systemd-boot Linux Boot Manager",
			table: "BootOrder: 0001,0002,0004,0003\nBoot0001* Windows Boot Manager\nBoot0002  Limine\nBoot0004* Linux Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\systemd\\systemd-bootx64.efi)\nBoot0003* Omarchy Boot\n",
			want:  "0001,0002,0004,0003",
		},
		{
			name:  "plain Linux Boot Manager without path",
			table: "BootOrder: 0001,0004,0003\nBoot0001* Windows Boot Manager\nBoot0004* Linux Boot Manager\nBoot0003* Omarchy Boot\n",
			want:  "0001,0004,0003",
		},
		{
			name:  "removable systemd-boot Linux Boot Manager at BOOTX64.EFI",
			table: "BootOrder: 0001,0004,0003\nBoot0001* Windows Boot Manager\nBoot0004* Linux Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\BOOT\\BOOTX64.EFI)\nBoot0003* Omarchy Boot\n",
			want:  "0001,0004,0003",
		},
		{
			name:  "UEFI Ethernet controller with MAC/IPv4 device path",
			table: "BootOrder: 0001,0006,0003\nBoot0001* Windows Boot Manager\nBoot0006* UEFI: Intel(R) Ethernet Controller\tPciRoot(0x0)/Pci(0x1f,0x6)/MAC(001122334455,1)/IPv4(0.0.0.0)\nBoot0003* Omarchy Boot\n",
			want:  "0001,0006,0003",
		},
		{
			name:  "generic vendor label with MAC/IPv6 network device path",
			table: "BootOrder: 0001,0007,0003\nBoot0001* Windows Boot Manager\nBoot0007* Realtek NIC Boot\tPciRoot(0x0)/Pci(0x1c,0x0)/MAC(001122334455,1)/IPv6(::)\nBoot0003* Omarchy Boot\n",
			want:  "0001,0007,0003",
		},
		{
			name:  "stale USB installer stick with USB() device path",
			table: "BootOrder: 0001,0008,0003\nBoot0001* Windows Boot Manager\nBoot0008* UEFI: SanDisk\tPciRoot(0x0)/Pci(0x14,0x0)/USB(2,0)/HD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)\nBoot0003* Omarchy Boot\n",
			want:  "0001,0008,0003",
		},
	}
	for _, tc := range badTables {
		if _, err := FilterBootOrder(tc.table, tc.want, "0003", true); err == nil {
			t.Fatalf("%s: expected FilterBootOrder to refuse trial without active non-Windows non-systemd-boot fallback", tc.name)
		}
	}

	// Active Windows + active Limine succeeds while preserving Windows in BootOrder.
	goodTable := "BootOrder: 0001,0002,0003\nBoot0001* Windows Boot Manager\nBoot0002* Limine\nBoot0003* Omarchy Boot\n"
	if got, err := FilterBootOrder(goodTable, "0001,0002,0003", "0003", true); err != nil || got != "0001,0002,0003" {
		t.Fatalf("expected active Limine alongside Windows to pass: got %q err=%v", got, err)
	}

	// Active Limine on an external USB SSD (USB(...) in device path) is accepted as fallback.
	usbSSDTable := "BootOrder: 0001,0002,0003\nBoot0001* Windows Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\Microsoft\\Boot\\bootmgfw.efi)\nBoot0002* Limine\tPciRoot(0x0)/Pci(0x14,0x0)/USB(1,0)/HD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\limine\\limine_x64.efi)\nBoot0003* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\systemd\\systemd-bootx64.efi)\n"
	if got, err := FilterBootOrder(usbSSDTable, "0001,0002,0003", "0003", true); err != nil || got != "0001,0002,0003" {
		t.Fatalf("expected Limine on external USB SSD to be accepted as fallback: got %q err=%v", got, err)
	}

	staleLimine := strings.Replace(usbSSDTable, "USB(1,0)/HD(1,GPT,afb14d5f", "USB(1,0)/HD(1,GPT,12345678", 1)
	if _, err := FilterBootOrder(staleLimine, "0001,0002,0003", "0003", true); err == nil {
		t.Fatal("Limine on another USB disk counted as a fallback")
	}

	// Active BootCurrent Limine on a separate attached ESP is accepted as fallback when the trial uses another ESP.
	separateLimine := "BootCurrent: 0002\n" + staleLimine
	if got, err := filterBootOrder(separateLimine, "0001,0002,0003", "0003", true, func(part string) bool {
		return strings.HasPrefix(part, "12345678-")
	}); err != nil || got != "0001,0002,0003" {
		t.Fatalf("expected attached BootCurrent Limine on separate ESP to be accepted: got %q err=%v", got, err)
	}
	if _, err := filterBootOrder(separateLimine, "0001,0002,0003", "0003", true, func(string) bool { return false }); err == nil {
		t.Fatal("disconnected BootCurrent Limine on another USB disk counted as a fallback")
	}

	// External USB disk booting Limine through removable path (\EFI\BOOT\BOOTX64.EFI) is accepted when it is BootCurrent.
	usbBootCurrentTable := "BootCurrent: 0008\nBootOrder: 0001,0008,0003\nBoot0001* Windows Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\Microsoft\\Boot\\bootmgfw.efi)\nBoot0008* UEFI: SanDisk\tPciRoot(0x0)/Pci(0x14,0x0)/USB(2,0)/HD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\BOOT\\BOOTX64.EFI)\nBoot0003* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\systemd\\systemd-bootx64.efi)\n"
	if got, err := FilterBootOrder(usbBootCurrentTable, "0001,0008,0003", "0003", true); err != nil || got != "0001,0008,0003" {
		t.Fatalf("expected BootCurrent external removable USB entry to be accepted as fallback: got %q err=%v", got, err)
	}

	staleUSB := strings.Replace(usbBootCurrentTable, "USB(2,0)/HD(1,GPT,afb14d5f", "USB(2,0)/HD(1,GPT,12345678", 1)
	if _, err := FilterBootOrder(staleUSB, "0001,0008,0003", "0003", true); err == nil {
		t.Fatal("stale BootCurrent on another USB disk counted as a fallback")
	}

	// Active Limine explicitly pointing to \EFI\limine\ is accepted even if labeled "Linux Boot Manager".
	limineLabeledTable := "BootOrder: 0001,0004,0003\nBoot0001* Windows Boot Manager\nBoot0004* Linux Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\limine\\BOOTX64.EFI)\nBoot0003* Omarchy Boot\n"
	if got, err := FilterBootOrder(limineLabeledTable, "0001,0004,0003", "0003", true); err != nil || got != "0001,0004,0003" {
		t.Fatalf("expected Limine labeled Linux Boot Manager to be accepted as fallback: got %q err=%v", got, err)
	}

	// RegisterTrial refuses when only Windows and a removable/plain Linux Boot Manager remain.
	efiCalls = nil
	rOnlyLinuxBootMgr := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p1\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "efibootmgr":
				if len(args) == 0 {
					return CmdResult{Stdout: "BootOrder: 0001,0004,0003\nBoot0001* Windows Boot Manager\nBoot0004* Linux Boot Manager\nBoot0003* Omarchy Boot\n"}
				}
				if len(args) == 1 && args[0] == "-v" {
					return CmdResult{Stdout: "BootOrder: 0001,0004,0003\nBoot0001* Windows Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\Microsoft\\Boot\\bootmgfw.efi)\nBoot0004* Linux Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\BOOT\\BOOTX64.EFI)\nBoot0003* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\\EFI\\systemd\\systemd-bootx64.efi\n"}
				}
				efiCalls = append(efiCalls, strings.Join(args, " "))
			}
			return CmdResult{}
		},
	}
	w4, _ := newTestSwitcher(t, rOnlyLinuxBootMgr)
	w4.stateSet("boot_order", "0001,0004")
	if err := w4.RegisterTrial(); err == nil {
		t.Fatal("RegisterTrial must refuse when only Windows and removable systemd-boot Linux Boot Manager remain")
	}
	if len(efiCalls) != 0 {
		t.Fatalf("RegisterTrial must not touch EFI when only Linux Boot Manager remains: %v", efiCalls)
	}

	// RegisterTrial refuses to arm BootNext when only Windows Boot Manager survives.
	efiCalls = nil
	rOnlyWindows := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p1\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "efibootmgr":
				if len(args) == 0 {
					return CmdResult{Stdout: "BootOrder: 0001,0003\nBoot0001* Windows Boot Manager\nBoot0002  Limine\nBoot0003* Omarchy Boot\n"}
				}
				if len(args) == 1 && args[0] == "-v" {
					return CmdResult{Stdout: "BootOrder: 0001,0003\nBoot0001* Windows Boot Manager\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\Microsoft\\Boot\\bootmgfw.efi)\nBoot0002  Limine\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/File(\\EFI\\limine\\BOOTX64.EFI)\nBoot0003* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\\EFI\\systemd\\systemd-bootx64.efi\n"}
				}
				efiCalls = append(efiCalls, strings.Join(args, " "))
			}
			return CmdResult{}
		},
	}
	w3, _ := newTestSwitcher(t, rOnlyWindows)
	w3.stateSet("boot_order", "0001,0002")
	if err := w3.RegisterTrial(); err == nil {
		t.Fatal("RegisterTrial must refuse when only Windows and inactive Limine remain")
	}
	if len(efiCalls) != 0 {
		t.Fatalf("RegisterTrial must not touch EFI when fallback is invalid: %v", efiCalls)
	}
}

func TestConfirmStaleBootCurrentAndTrialBootID(t *testing.T) {
	var efiOrders []string
	efiCurrent := "0000"
	efiEntries := "Boot0000* A\nBoot0001* B\nBoot0002* C\nBoot0003* Omarchy Boot\n"
	efiFail := false

	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "efibootmgr":
				if efiFail {
					return CmdResult{ExitCode: 1, Err: io.EOF}
				}
				if len(args) >= 3 && args[1] == "--bootorder" {
					efiOrders = append(efiOrders, args[2])
					return CmdResult{}
				}
				return CmdResult{Stdout: "BootCurrent: " + efiCurrent + "\nBootOrder: 0001,0002\n" + efiEntries}
			case "findmnt":
				if slices.Contains(args, "FSROOT") {
					return CmdResult{Stdout: "/@\n"}
				}
				return CmdResult{Stdout: "/dev/nvme0n1p2\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "omarchy-boot-sync":
				return CmdResult{}
			}
			return CmdResult{}
		},
	}

	// Trial boot with stale BootCurrent 0000 promotes when our ESP & loader match.
	w, tmp := newTestSwitcher(t, r)
	w.stateSet("phase", "trial")
	w.stateSet("loader_entry", "0003")
	writeEFIVar(t, w.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
	writeEFIVar(t, w.EFIVarsDir, "LoaderDevicePartUUID", "AFB14D5F-1582-4EC5-8A76-A32BC3D163D5")
	writeEFIVar(t, w.EFIVarsDir, "LoaderImageIdentifier", `\EFI\systemd\systemd-bootx64.efi`)
	if err := w.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := w.phase(); p != "promoted" {
		t.Fatalf("expected promoted, got %s", p)
	}
	if nk, _ := w.stateGet("notice_key"); nk != "trialUp" {
		t.Fatalf("expected trialUp, got %s", nk)
	}
	if len(efiOrders) != 1 || efiOrders[0] != "0003,0001,0002" {
		t.Fatalf("unexpected boot orders: %v", efiOrders)
	}
	if tid, _ := w.stateGet("trial_boot_id"); tid != "11111111-1111-1111-1111-111111111111" {
		t.Fatalf("trial_boot_id not saved: %q", tid)
	}

	// Repeat confirm on the same boot does not finalize.
	if err := w.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := w.phase(); p != "promoted" {
		t.Fatalf("repeat confirm on same boot changed phase to %s", p)
	}

	// Unreadable boot_id fails explicitly and refuses finalization.
	w.BootIDFile = filepath.Join(tmp, "missing-boot-id")
	if err := w.Confirm(); err == nil {
		t.Fatal("expected explicit error when boot_id is missing/unreadable")
	}
	if p, _ := w.phase(); p != "promoted" {
		t.Fatalf("unreadable boot_id should not finalize")
	}

	// Empty boot_id fails explicitly even when BootCurrent matches loader_entry.
	efiCurrent = "0003"
	emptyBootID := filepath.Join(tmp, "empty-boot-id")
	os.WriteFile(emptyBootID, []byte("   \n"), 0o644)
	w.BootIDFile = emptyBootID
	if err := w.Confirm(); err == nil {
		t.Fatal("expected explicit error when boot_id is empty with matching BootCurrent")
	}
	if p, _ := w.phase(); p != "promoted" {
		t.Fatalf("empty boot_id must not finalize, got phase %s", p)
	}

	// Limine still needs to recover the saved order when the boot ID is unavailable.
	writeEFIVar(t, w.EFIVarsDir, "LoaderInfo", "Limine")
	w.stateSet("boot_order", "0002,0001")
	if err := w.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := w.phase(); p != "trial-failed" || !slices.Equal(efiOrders, []string{"0003,0001,0002", "0002,0001,0003"}) {
		t.Fatalf("Limine recovery with empty boot ID: phase=%s orders=%v", p, efiOrders)
	}

	// Legacy pre-#21261 promotion (missing trial_boot_id):
	// 1. Stale BootCurrent != loader_entry must NOT finalize even if startedOurLoader() is true.
	efiCurrent = "0000"
	wLegacyStale, _ := newTestSwitcher(t, r)
	wLegacyStale.stateSet("phase", "promoted")
	wLegacyStale.stateSet("loader_entry", "0003")
	writeEFIVar(t, wLegacyStale.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
	writeEFIVar(t, wLegacyStale.EFIVarsDir, "LoaderDevicePartUUID", "AFB14D5F-1582-4EC5-8A76-A32BC3D163D5")
	writeEFIVar(t, wLegacyStale.EFIVarsDir, "LoaderImageIdentifier", `\EFI\systemd\systemd-bootx64.efi`)
	if err := wLegacyStale.Confirm(); err != nil {
		t.Fatalf("legacy promoted with stale BootCurrent returned unexpected error: %v", err)
	}
	if p, _ := wLegacyStale.phase(); p != "promoted" {
		t.Fatalf("legacy promoted with stale BootCurrent must not finalize, got phase %s", p)
	}

	// 2. BootCurrent == loader_entry allows legacy promotion to proceed into Finalize.
	efiCurrent = "0003"
	wLegacyMatch, _ := newTestSwitcher(t, r)
	wLegacyMatch.stateSet("phase", "promoted")
	wLegacyMatch.stateSet("loader_entry", "0003")
	writeEFIVar(t, wLegacyMatch.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
	if err := wLegacyMatch.Confirm(); err == nil {
		t.Fatal("expected legacy promoted with BootCurrent==loader_entry to invoke Finalize (and fail on missing cached package)")
	}
	if nk, _ := wLegacyMatch.stateGet("notice_key"); nk != "finishNoPackage" {
		t.Fatalf("expected legacy promoted to enter Finalize and emit finishNoPackage, got notice_key=%q", nk)
	}

	// Trial phase with empty or missing boot_id fails explicitly without promoting or altering BootOrder.
	efiOrders = nil
	wEmptyTrial, tmpEmptyTrial := newTestSwitcher(t, r)
	wEmptyTrial.stateSet("phase", "trial")
	wEmptyTrial.stateSet("loader_entry", "0003")
	writeEFIVar(t, wEmptyTrial.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
	os.WriteFile(filepath.Join(tmpEmptyTrial, "boot-id"), []byte("\n"), 0o644)
	if err := wEmptyTrial.Confirm(); err == nil {
		t.Fatal("expected explicit error when promoting with empty boot_id")
	}
	if p, _ := wEmptyTrial.phase(); p != "trial" {
		t.Fatalf("empty boot_id must not promote, got phase %s", p)
	}
	if len(efiOrders) != 0 {
		t.Fatalf("BootOrder must not be modified when boot_id is empty: %v", efiOrders)
	}
	efiCurrent = "0000"

	// Failed efibootmgr stops trial confirmation without changing state.
	w2, _ := newTestSwitcher(t, r)
	w2.stateSet("phase", "trial")
	w2.stateSet("loader_entry", "0003")
	writeEFIVar(t, w2.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
	efiFail = true
	if err := w2.Confirm(); err == nil {
		t.Fatal("expected error when efibootmgr fails")
	}
	if p, _ := w2.phase(); p != "trial" {
		t.Fatalf("phase mutated on efibootmgr error: %s", p)
	}
	efiFail = false

	// Forward-slash LoaderImageIdentifier must not match.
	w3, _ := newTestSwitcher(t, r)
	w3.stateSet("phase", "trial")
	w3.stateSet("loader_entry", "0003")
	writeEFIVar(t, w3.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
	writeEFIVar(t, w3.EFIVarsDir, "LoaderDevicePartUUID", "afb14d5f-1582-4ec5-8a76-a32bc3d163d5")
	writeEFIVar(t, w3.EFIVarsDir, "LoaderImageIdentifier", "/EFI/systemd/systemd-bootx64.efi")
	if err := w3.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := w3.phase(); p != "trial" {
		t.Fatalf("forward-slash LoaderImageIdentifier must not promote")
	}
}

func TestFinalizeStepsAndRecoverySnapshotReuse(t *testing.T) {
	// Missing cached package leaves switch revertible with finishNoPackage.
	w0, _ := newTestSwitcher(t, &fakeRunner{})
	w0.stateSet("phase", "promoted")
	if err := w0.Finalize(); err == nil {
		t.Fatal("expected error without cached package")
	}
	fs0, _ := w0.stateGet("final_step")
	nk0, _ := w0.stateGet("notice_key")
	if fs0 != "" || nk0 != "finishNoPackage" {
		t.Fatalf("unexpected state: final_step=%q notice=%q", fs0, nk0)
	}

	// Keeps 95-omarchy-boot-trial.hook during pacman -U and removes it after,
	// deletes Limine snapshots, and replaces only Limine fallback loader.
	var snapperCalls []string
	var hookPresentDuringPacman bool
	var w *Switcher
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "pacman":
				if len(args) > 0 && args[0] == "-U" {
					hookPresentDuringPacman = IsRegularFile(filepath.Join(w.PacmanHooksDir, "95-omarchy-boot-trial.hook"))
				}
				return CmdResult{}
			case "omarchy-boot-mkinitcpio-hooks":
				return CmdResult{Stdout: "base udev filesystems fsck omarchy-snapshot-overlay omarchy-restore\n"}
			case "omarchy-pkg-present":
				return CmdResult{ExitCode: 1}
			case "snapper":
				snapperCalls = append(snapperCalls, strings.Join(args, " "))
				if len(args) >= 3 && args[2] == "create" {
					os.MkdirAll(filepath.Join(w.SnapshotsDir, "42/snapshot"), 0o755)
					return CmdResult{Stdout: "42\n"}
				}
				return CmdResult{}
			case "omarchy-boot-sync":
				if len(args) >= 2 && args[0] == "pin" {
					os.WriteFile(filepath.Join(w.SnapshotsDir, args[1], "omarchy-boot-image"), []byte("img\n"), 0o644)
				} else if len(args) >= 1 && args[0] == "sync" {
					os.WriteFile(filepath.Join(w.Store, "entries"), []byte("snapshot-42\tomarchy.efi@snapshot-42\tSnapshot 42\n"), 0o644)
				}
				return CmdResult{}
			}
			return CmdResult{}
		},
	}
	w, _ = newTestSwitcher(t, r)
	os.MkdirAll(w.PacmanHooksDir, 0o755)
	os.MkdirAll(filepath.Join(w.Store, "packages"), 0o755)
	os.MkdirAll(filepath.Join(w.ESP, "EFI/BOOT"), 0o755)
	os.MkdirAll(filepath.Join(w.SnapshotsDir, "7/snapshot"), 0o755)
	os.WriteFile(filepath.Join(w.PacmanHooksDir, "95-omarchy-boot-trial.hook"), []byte("hook"), 0o644)
	os.WriteFile(filepath.Join(w.Store, "packages/omarchy-boot-systemd-4.6.0-1-any.pkg.tar.zst"), []byte("pkg"), 0o644)
	os.WriteFile(filepath.Join(w.ESP, "EFI/BOOT/BOOTX64.EFI"), []byte("Limine 10.1\n"), 0o644)

	if err := w.Finalize(); err != nil {
		t.Fatal(err)
	}
	if !hookPresentDuringPacman {
		t.Fatal("95-omarchy-boot-trial.hook was removed before pacman -U")
	}
	if FileExists(filepath.Join(w.PacmanHooksDir, "95-omarchy-boot-trial.hook")) {
		t.Fatal("95-omarchy-boot-trial.hook should be removed after pacman -U")
	}
	if got, _ := os.ReadFile(filepath.Join(w.ESP, "EFI/BOOT/BOOTX64.EFI")); string(got) != "systemd-boot\n" {
		t.Fatalf("Limine fallback not replaced: %q", got)
	}
	if !slices.Contains(snapperCalls, "-c root delete 7") {
		t.Fatalf("unbootable snapshot 7 not deleted: %v", snapperCalls)
	}
	p, _ := w.phase()
	nk, _ := w.stateGet("notice_key")
	if p != "active" || nk != "switched" {
		t.Fatalf("expected active/switched, got %s/%s", p, nk)
	}
}

func TestPreflightGPT(t *testing.T) {
	runGPT := func(espMounts, pttype string, lsblkFail bool) ([]string, bool) {
		lsblkRan := false
		var w *Switcher
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "findmnt":
					if slices.Contains(args, "/") {
						return CmdResult{Stdout: "btrfs /@\n"}
					}
					if espMounts == "" {
						return CmdResult{ExitCode: 1}
					}
					return CmdResult{Stdout: espMounts + "\n"}
				case "lsblk":
					lsblkRan = true
					if lsblkFail {
						return CmdResult{ExitCode: 1, Err: io.EOF}
					}
					return CmdResult{Stdout: pttype + "\n"}
				case "df":
					return CmdResult{Stdout: "Avail\n10737418240\n"}
				}
				return CmdResult{}
			},
		}
		w, _ = newTestSwitcher(t, r)
		problems, _ := w.Preflight(true, true)
		return problems, lsblkRan
	}

	probs, _ := runGPT("vfat /dev/vda1", "dos", false)
	joined := strings.Join(probs, "\n")
	if !strings.Contains(joined, "isn't on a GPT disk (found MBR/dos)") {
		t.Fatalf("expected MBR/dos problem, got %q", joined)
	}

	probs, _ = runGPT("vfat /dev/vda1", "", true)
	if !strings.Contains(strings.Join(probs, "\n"), "isn't on a GPT disk (found unknown)") {
		t.Fatalf("expected unknown GPT problem, got %v", probs)
	}

	probs, _ = runGPT("vfat /dev/vda1[/subdir]", "gpt", false)
	if strings.Contains(strings.Join(probs, "\n"), "GPT disk") {
		t.Fatalf("valid GPT with bind-mount suffix should pass, got %v", probs)
	}

	probs, lsblkRan := runGPT("autofs systemd-1\nvfat /dev/vda1", "gpt", false)
	if lsblkRan {
		t.Fatal("lsblk must not run when ESP is not a single vfat mount")
	}
	if strings.Contains(strings.Join(probs, "\n"), "GPT disk") {
		t.Fatalf("should not emit GPT error on non-single vfat mount: %v", probs)
	}
}

func TestInstallFreshAndRevert(t *testing.T) {
	// InstallFresh passes --initramfs and cleans up chroot mounts via defer even on failure.
	var calls []string
	var rebuildCmd string
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			calls = append(calls, name+" "+strings.Join(args, " "))
			switch name {
			case "findmnt":
				if slices.Contains(args, "FSTYPE") {
					return CmdResult{Stdout: "vfat\n"}
				}
				return CmdResult{Stdout: "/dev/nvme0n1p2\n"}
			case "stat":
				return CmdResult{Stdout: "btrfs\n"}
			case "omarchy-boot-backend":
				return CmdResult{Stdout: "systemd-boot\n"}
			case "mountpoint":
				return CmdResult{ExitCode: 1}
			case "systemd-detect-virt":
				return CmdResult{ExitCode: 0} // simulate chroot
			case "omarchy-boot-rebuild":
				rebuildCmd = strings.Join(args, " ")
				return CmdResult{}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	os.MkdirAll(w.BootDefaults, 0o755)
	os.WriteFile(filepath.Join(w.BootDefaults, "loader.conf"), []byte("timeout 0\n"), 0o644)
	os.MkdirAll(w.rootPath("etc/kernel"), 0o755)
	os.WriteFile(w.rootPath("etc/kernel/cmdline"), []byte("root=UUID=1 rw\n"), 0o644)
	os.WriteFile(w.rootPath("etc/fstab"), []byte("UUID=1 / btrfs rw,subvol=/@ 0 0\n"), 0o644)

	if err := w.InstallFresh([]string{"--no-efi-register", "--no-fallback", "--initramfs", "linux-omarchy=/tmp/pre.img", "--prefer", "linux-lts"}); err != nil {
		t.Fatal(err)
	}
	if rebuildCmd != "--initramfs linux-omarchy=/tmp/pre.img" {
		t.Fatalf("rebuild args = %q", rebuildCmd)
	}
	pref, _ := w.stateGet("preferred")
	p, _ := w.phase()
	if pref != "linux-lts" || p != "active" {
		t.Fatalf("unexpected state: preferred=%q phase=%q", pref, p)
	}
	if !slices.Contains(calls, "umount "+w.Top) || !slices.Contains(calls, "umount "+w.Store) {
		t.Fatalf("chroot mount cleanup missing: %v", calls)
	}

	// Revert keeps switch state if EFI listing fails when loader_entry is set.
	rFail := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "efibootmgr" && (len(args) == 0 || (len(args) == 1 && args[0] == "-v")) {
				return CmdResult{ExitCode: 1, Err: io.EOF}
			}
			return CmdResult{}
		},
	}
	wRev, _ := newTestSwitcher(t, rFail)
	os.MkdirAll(filepath.Join(wRev.ESP, "EFI/systemd"), 0o755)
	os.WriteFile(filepath.Join(wRev.ESP, "EFI/systemd/systemd-bootx64.efi"), []byte("ours"), 0o644)
	wRev.stateSet("phase", "trial")
	wRev.stateSet("loader_entry", "0005")
	wRev.stateSet("loader_entry_created", "1")
	wRev.stateSet("boot_order", "0000,0002")
	wRev.stateSet("esp_backed_up", "1")
	if err := wRev.Revert(); err == nil {
		t.Fatal("expected revert to stop when efibootmgr fails")
	}
	if !FileExists(filepath.Join(wRev.ESP, "EFI/systemd/systemd-bootx64.efi")) {
		t.Fatal("revert wiped ESP despite efibootmgr failure")
	}
}

func TestConfirmPrebuiltRebuildScheduling(t *testing.T) {
	var scheduled string
	isLive := true
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				if isLive {
					return CmdResult{Stdout: "/@\n"}
				}
				return CmdResult{Stdout: "/@/.snapshots/5/snapshot\n"}
			case "systemd-run":
				scheduled = strings.Join(args, " ")
			}
			return CmdResult{}
		},
	}
	w, tmp := newTestSwitcher(t, r)
	w.stateSet("phase", "active")
	os.WriteFile(filepath.Join(w.Store, "prebuilt-initramfs"), nil, 0o644)

	// Snapshot boot skips scheduling.
	isLive = false
	w.Confirm()
	if scheduled != "" {
		t.Fatalf("snapshot boot scheduled rebuild: %q", scheduled)
	}

	// Unprovisioned root skips scheduling.
	isLive = true
	w.ProvisioningKey = filepath.Join(tmp, "prov.key")
	os.WriteFile(w.ProvisioningKey, []byte("k"), 0o644)
	w.Confirm()
	if scheduled != "" {
		t.Fatalf("unprovisioned root scheduled rebuild: %q", scheduled)
	}

	// Active live provisioned boot schedules rebuild.
	os.Remove(w.ProvisioningKey)
	w.Confirm()
	if !strings.Contains(scheduled, "/usr/bin/omarchy-boot-rebuild --prebuilt") {
		t.Fatalf("expected prebuilt rebuild scheduling, got %q", scheduled)
	}
}

func TestFinalizeCheckpointWriteFailuresProtectLimine(t *testing.T) {
	if os.Geteuid() == 0 {
		t.Skip("chmod 0555 does not block root writes")
	}

	setupPromote := func(t *testing.T, onHook func(w *Switcher, cmd string, args []string)) (*Switcher, *bool, *bool) {
		var w *Switcher
		pacmanRan := false
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if onHook != nil {
					onHook(w, name, args)
				}
				switch name {
				case "omarchy-boot-mkinitcpio-hooks":
					return CmdResult{Stdout: "base udev filesystems fsck omarchy-snapshot-overlay omarchy-restore\n"}
				case "pacman":
					if len(args) > 0 && args[0] == "-U" {
						pacmanRan = true
					}
				case "omarchy-pkg-present":
					return CmdResult{ExitCode: 1}
				case "snapper":
					if len(args) >= 3 && args[2] == "create" {
						os.MkdirAll(filepath.Join(w.SnapshotsDir, "42/snapshot"), 0o755)
						return CmdResult{Stdout: "42\n"}
					}
				case "omarchy-boot-sync":
					if len(args) >= 2 && args[0] == "pin" {
						os.WriteFile(filepath.Join(w.SnapshotsDir, args[1], "omarchy-boot-image"), []byte("img\n"), 0o644)
					} else if len(args) >= 1 && args[0] == "sync" {
						os.WriteFile(filepath.Join(w.Store, "entries"), []byte("snapshot-42\tomarchy.efi@snapshot-42\tSnapshot 42\n"), 0o644)
					}
				}
				return CmdResult{}
			},
		}
		w, _ = newTestSwitcher(t, r)
		os.MkdirAll(filepath.Join(w.Store, "packages"), 0o755)
		os.WriteFile(filepath.Join(w.Store, "packages/omarchy-boot-systemd-4.6.0-1-any.pkg.tar.zst"), []byte("pkg"), 0o644)
		os.MkdirAll(filepath.Join(w.ESP, "EFI/limine"), 0o755)
		os.WriteFile(filepath.Join(w.ESP, "EFI/limine/BOOTX64.EFI"), []byte("limine"), 0o644)
		w.stateSet("phase", "promoted")
		return w, &pacmanRan, nil
	}

	// 1. Failure writing final_step=packages-started must prevent pacman -U and keep revert available.
	t.Run("fail before packages-started", func(t *testing.T) {
		w, pacmanRan, _ := setupPromote(t, nil)
		os.Chmod(w.Store, 0o555)
		defer os.Chmod(w.Store, 0o755)
		if err := w.Finalize(); err == nil {
			t.Fatal("expected Finalize to fail when state write is blocked")
		}
		if *pacmanRan {
			t.Fatal("pacman -U ran despite failed final_step=packages-started write")
		}
		os.Chmod(w.Store, 0o755)
		if fs, _ := w.stateGet("final_step"); fs != "" {
			t.Fatalf("expected empty final_step, got %q", fs)
		}
		if !FileExists(filepath.Join(w.ESP, "EFI/limine/BOOTX64.EFI")) {
			t.Fatal("Limine ESP files were removed")
		}
	})

	// 2. Failure writing final_step=packages after pacman -U stops before snapshot/ESP steps.
	t.Run("fail before packages checkpoint", func(t *testing.T) {
		var storeDir string
		w, _, _ := setupPromote(t, func(sw *Switcher, cmd string, args []string) {
			if cmd == "pacman" && len(args) > 0 && args[0] == "-U" {
				os.Chmod(sw.Store, 0o555)
				storeDir = sw.Store
			}
		})
		defer func() {
			if storeDir != "" {
				os.Chmod(storeDir, 0o755)
			}
		}()
		if err := w.Finalize(); err == nil {
			t.Fatal("expected Finalize to fail when final_step=packages write fails")
		}
		if !FileExists(filepath.Join(w.ESP, "EFI/limine/BOOTX64.EFI")) {
			t.Fatal("Limine ESP files were deleted despite failed packages checkpoint")
		}
	})

	// 3. Failure writing final_step=snapshot must prevent Limine ESP deletion.
	t.Run("fail before snapshot checkpoint", func(t *testing.T) {
		var storeDir string
		w, _, _ := setupPromote(t, func(sw *Switcher, cmd string, args []string) {
			if cmd == "omarchy-boot-sync" && len(args) > 0 && args[0] == "sync" {
				// Let sync write entries, then lock store before final_step=snapshot write.
				os.WriteFile(filepath.Join(sw.Store, "entries"), []byte("snapshot-42\tomarchy.efi@snapshot-42\tSnapshot 42\n"), 0o644)
				os.Chmod(sw.Store, 0o555)
				storeDir = sw.Store
			}
		})
		defer func() {
			if storeDir != "" {
				os.Chmod(storeDir, 0o755)
			}
		}()
		if err := w.Finalize(); err == nil {
			t.Fatal("expected Finalize to fail when final_step=snapshot write fails")
		}
		if !FileExists(filepath.Join(w.ESP, "EFI/limine/BOOTX64.EFI")) {
			t.Fatal("Limine ESP files were deleted despite failed snapshot checkpoint")
		}
	})

	// 4. Failure writing phase=active aborts without marking switch active.
	t.Run("fail before active phase", func(t *testing.T) {
		var storeDir string
		w, _, _ := setupPromote(t, func(sw *Switcher, cmd string, args []string) {
			if cmd == "efibootmgr" && slices.Contains(args, "--delete-bootnum") {
				os.Chmod(sw.Store, 0o555)
				storeDir = sw.Store
			}
		})
		defer func() {
			if storeDir != "" {
				os.Chmod(storeDir, 0o755)
			}
		}()
		// Inject a Limine boot entry so efibootmgr --delete-bootnum triggers right before final_step=esp/active.
		origHandler := w.Runner.(*fakeRunner).handler
		w.Runner.(*fakeRunner).handler = func(env []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p1\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "efibootmgr":
				if slices.Contains(args, "-v") {
					return CmdResult{Stdout: "Boot0001* Limine\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\\EFI\\limine\\BOOTX64.EFI\n"}
				}
			}
			return origHandler(env, name, args...)
		}
		if err := w.Finalize(); err == nil {
			t.Fatal("expected Finalize to fail when final_step=esp / phase=active write fails")
		}
		if storeDir != "" {
			os.Chmod(storeDir, 0o755)
		}
		if p, _ := w.phase(); p == "active" {
			t.Fatal("phase must not become active when state write failed")
		}
	})

	// 5. Failure persisting trial_boot_id aborts trial promotion so same-boot confirm cannot finalize.
	t.Run("fail persisting trial_boot_id", func(t *testing.T) {
		var w *Switcher
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "efibootmgr":
					if len(args) >= 3 && args[1] == "--bootorder" {
						os.Chmod(w.Store, 0o555)
						return CmdResult{}
					}
					return CmdResult{Stdout: "BootCurrent: 0003\nBootOrder: 0001,0003\nBoot0001* Limine\nBoot0003* Omarchy Boot\n"}
				case "findmnt":
					return CmdResult{Stdout: "/@\n"}
				}
				return CmdResult{}
			},
		}
		w, _ = newTestSwitcher(t, r)
		defer os.Chmod(w.Store, 0o755)
		w.stateSet("phase", "trial")
		w.stateSet("loader_entry", "0003")
		writeEFIVar(t, w.EFIVarsDir, "LoaderInfo", "systemd-boot 262")
		if err := w.Confirm(); err == nil {
			t.Fatal("expected Confirm to fail when trial_boot_id write fails")
		}
		os.Chmod(w.Store, 0o755)
		if p, _ := w.phase(); p != "trial" {
			t.Fatalf("phase changed despite failed trial_boot_id write: %q", p)
		}
	})
}

func TestRevertRemovesCreatedCmdlineUnderRootDir(t *testing.T) {
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "mountpoint":
				return CmdResult{ExitCode: 1}
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p2[/@]\n"}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	names := []string{"custom.conf", "my file.conf"}
	for _, name := range names {
		if err := WriteFileAtomic(w.rootPath("etc/limine-entry-tool.d/"+name), []byte("KERNEL_CMDLINE=\"quiet\"\n"), 0o644); err != nil {
			t.Fatal(err)
		}
	}
	unrelated := w.rootPath("file.conf")
	if err := os.WriteFile(unrelated, []byte("keep"), 0o644); err != nil {
		t.Fatal(err)
	}
	if err := w.convertCmdline(); err != nil {
		t.Fatal(err)
	}
	for _, name := range names {
		if !FileExists(w.rootPath("etc/cmdline.d/" + name)) {
			t.Fatalf("missing staged drop-in %s", name)
		}
	}
	if err := w.stateSet("phase", "staged"); err != nil {
		t.Fatal(err)
	}
	if err := w.Revert(); err != nil {
		t.Fatal(err)
	}
	for _, name := range names {
		if FileExists(w.rootPath("etc/cmdline.d/" + name)) {
			t.Errorf("Revert left %s under RootDir", name)
		}
	}
	if !FileExists(unrelated) {
		t.Error("Revert removed an unrelated file under RootDir")
	}
}

func TestRevertTransactionRetainsStoreOnFailure(t *testing.T) {
	setupRevert := func(t *testing.T, r *fakeRunner) *Switcher {
		w, _ := newTestSwitcher(t, r)
		os.MkdirAll(filepath.Join(w.Store, "backup"), 0o755)
		os.WriteFile(filepath.Join(w.Store, "backup/kernel-cmdline"), []byte("root=UUID=1 rw\n"), 0o644)
		os.MkdirAll(w.rootPath("etc/kernel"), 0o755)
		os.WriteFile(w.rootPath("etc/kernel/cmdline"), []byte("new\n"), 0o644)
		os.WriteFile(w.rootPath("etc/fstab"), []byte("UUID=1 / btrfs rw,subvol=/@ 0 0\n# Omarchy boot images (omarchy-boot-switch)\nUUID=1 /var/lib/omarchy/boot btrfs rw,subvol=/@omarchy-boot 0 0\n"), 0o644)
		os.MkdirAll(filepath.Join(w.Top, "@omarchy-boot"), 0o755)
		w.stateSet("phase", "staged")
		return w
	}

	t.Run("failed umount retains @omarchy-boot", func(t *testing.T) {
		deletedSubvol := false
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "mountpoint":
					return CmdResult{ExitCode: 0}
				case "umount":
					return CmdResult{ExitCode: 1, Err: io.EOF}
				case "btrfs":
					if slices.Contains(args, "delete") {
						deletedSubvol = true
					}
				}
				return CmdResult{}
			},
		}
		w := setupRevert(t, r)
		if err := w.Revert(); err == nil {
			t.Fatal("expected Revert to fail when umount store fails")
		}
		if deletedSubvol {
			t.Fatal("@omarchy-boot was deleted despite failed umount")
		}
	})

	t.Run("failed daemon-reload keeps store mounted for retry and retains @omarchy-boot", func(t *testing.T) {
		deletedSubvol := false
		unmountedStore := false
		failDaemonReload := true
		var order []string
		var w *Switcher
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "mountpoint":
					if slices.Contains(args, w.Store) {
						return CmdResult{ExitCode: 0}
					}
					return CmdResult{ExitCode: 1}
				case "findmnt":
					return CmdResult{Stdout: "/dev/nvme0n1p2[/@]\n"}
				case "systemctl":
					if slices.Contains(args, "daemon-reload") {
						order = append(order, "daemon-reload")
						if failDaemonReload {
							return CmdResult{ExitCode: 1, Err: io.EOF}
						}
					}
				case "umount":
					if slices.Contains(args, w.Store) {
						unmountedStore = true
						order = append(order, "umount-store")
					}
				case "btrfs":
					if slices.Contains(args, "delete") {
						deletedSubvol = true
						order = append(order, "btrfs-delete")
					}
				}
				return CmdResult{}
			},
		}
		w = setupRevert(t, r)
		if err := w.Revert(); err == nil {
			t.Fatal("expected Revert to fail when systemctl daemon-reload fails")
		}
		if unmountedStore {
			t.Fatal("Revert unmounted store before systemctl daemon-reload succeeded")
		}
		if deletedSubvol {
			t.Fatal("@omarchy-boot was deleted despite failed daemon-reload")
		}

		// Retry after daemon-reload recovers succeeds in order: daemon-reload -> umount -> delete.
		failDaemonReload = false
		order = nil
		if err := w.Revert(); err != nil {
			t.Fatalf("Revert retry failed: %v", err)
		}
		wantOrder := []string{"daemon-reload", "umount-store", "btrfs-delete"}
		if !slices.Equal(order, wantOrder) {
			t.Fatalf("Revert step order = %v, want %v", order, wantOrder)
		}
	})

	t.Run("failed cmdline restore retains @omarchy-boot", func(t *testing.T) {
		if os.Geteuid() == 0 {
			t.Skip("chmod 0555 does not block root writes")
		}
		deletedSubvol := false
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "btrfs" && slices.Contains(args, "delete") {
					deletedSubvol = true
				}
				return CmdResult{}
			},
		}
		w := setupRevert(t, r)
		os.Chmod(w.rootPath("etc/kernel"), 0o555)
		defer os.Chmod(w.rootPath("etc/kernel"), 0o755)
		if err := w.Revert(); err == nil {
			t.Fatal("expected Revert to fail when /etc/kernel/cmdline restore fails")
		}
		if deletedSubvol {
			t.Fatal("@omarchy-boot was deleted despite failed cmdline restore")
		}
	})

	t.Run("failed fstab rewrite keeps store mounted for retry and retains @omarchy-boot", func(t *testing.T) {
		if os.Geteuid() == 0 {
			t.Skip("chmod 0555 does not block root writes")
		}
		deletedSubvol := false
		unmountedStore := false
		var w *Switcher
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "mountpoint":
					if slices.Contains(args, w.Store) {
						return CmdResult{ExitCode: 0}
					}
					return CmdResult{ExitCode: 1}
				case "findmnt":
					return CmdResult{Stdout: "/dev/nvme0n1p2[/@]\n"}
				case "umount":
					if slices.Contains(args, w.Store) {
						unmountedStore = true
					}
				case "btrfs":
					if slices.Contains(args, "delete") {
						deletedSubvol = true
					}
				}
				return CmdResult{}
			},
		}
		w = setupRevert(t, r)
		os.Chmod(w.rootPath("etc"), 0o555)
		defer os.Chmod(w.rootPath("etc"), 0o755)
		if err := w.Revert(); err == nil {
			t.Fatal("expected Revert to fail when /etc/fstab rewrite fails")
		}
		if unmountedStore {
			t.Fatal("Revert unmounted store before /etc/fstab rewrite succeeded")
		}
		if deletedSubvol {
			t.Fatal("@omarchy-boot was deleted despite failed fstab rewrite")
		}

		// Restoring /etc permissions allows retry to complete cleanly.
		os.Chmod(w.rootPath("etc"), 0o755)
		if err := w.Revert(); err != nil {
			t.Fatalf("Revert retry after fstab fix failed: %v", err)
		}
		if !unmountedStore || !deletedSubvol {
			t.Fatalf("expected retry to unmount store (%v) and delete @omarchy-boot (%v)", unmountedStore, deletedSubvol)
		}
	})

	t.Run("preexisting Top mount is not unmounted by Revert", func(t *testing.T) {
		unmountedTop := false
		var w *Switcher
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "mountpoint":
					if slices.Contains(args, w.Top) {
						return CmdResult{ExitCode: 0}
					}
					return CmdResult{ExitCode: 1}
				case "findmnt":
					if slices.Contains(args, w.Top) {
						return CmdResult{Stdout: "btrfs /dev/nvme0n1p2 / rw,subvolid=5,subvol=/\n"}
					}
					return CmdResult{Stdout: "/dev/nvme0n1p2[/@]\n"}
				case "umount":
					if slices.Contains(args, w.Top) {
						unmountedTop = true
					}
				}
				return CmdResult{}
			},
		}
		w = setupRevert(t, r)
		if err := w.Revert(); err != nil {
			t.Fatalf("Revert failed: %v", err)
		}
		if unmountedTop {
			t.Fatal("Revert unmounted preexisting Top mount it did not create")
		}
	})
}

func TestRegisterTrialRequiresBootOrderAndQueueReportPropagatesErrors(t *testing.T) {
	// Empty saved boot_order must refuse to arm BootNext.
	bootNextCalled := false
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				return CmdResult{Stdout: "/dev/nvme0n1p1\n"}
			case "lsblk":
				return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
			case "efibootmgr":
				if slices.Contains(args, "-v") {
					return CmdResult{Stdout: "Boot0003* Omarchy Boot\tHD(1,GPT,afb14d5f-1582-4ec5-8a76-a32bc3d163d5)/\\EFI\\systemd\\systemd-bootx64.efi\n"}
				}
				if slices.Contains(args, "--bootnext") {
					bootNextCalled = true
				}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	if err := w.RegisterTrial(); err == nil {
		t.Fatal("RegisterTrial must fail when boot_order is empty")
	}
	if bootNextCalled {
		t.Fatal("BootNext must not be armed when boot_order is missing")
	}

	// queueReport failure propagates through Dispatch.
	rFailQueue := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "omarchy-provision-next-boot" {
				return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "queue failed"}
			}
			return CmdResult{}
		},
	}
	w2, _ := newTestSwitcher(t, rFailQueue)
	w2.SelfCmd = []string{"omarchy-boot-switch"}
	w2.stateSet("phase", "promoted")
	if rc := w2.Dispatch([]string{"--yes"}); rc == 0 {
		t.Fatal("Dispatch must return non-zero when queueReport fails")
	}
}

func TestSwitchLockSerializationAndCheckCmdlineEdgeCases(t *testing.T) {
	// Holding the switch lock blocks concurrent Dispatch mutations without blocking Syncer lock.
	w, tmp := newTestSwitcher(t, &fakeRunner{})
	w.LockPath = filepath.Join(tmp, "switch.lock")
	w.LockWait = 60 * time.Millisecond

	held, err := AcquireLock(w.LockPath, time.Second)
	if err != nil {
		t.Fatal(err)
	}
	defer held.Close()

	// Syncer's separate lock can still be acquired concurrently.
	syncLock, err := AcquireLock(filepath.Join(tmp, "sync.lock"), time.Second)
	if err != nil {
		t.Fatalf("separate sync lock blocked by switch lock: %v", err)
	}
	syncLock.Close()

	if rc := w.Dispatch([]string{"confirm"}); rc == 0 {
		t.Fatal("confirm should fail while switch lock is held")
	}

	// checkCmdline reports /proc/cmdline read errors and excludes hidden dotfiles.
	rCmd := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "limine-entry-tool" {
				return CmdResult{Stdout: "root=UUID=1 rw\n"}
			}
			return CmdResult{}
		},
	}
	w2, tmp2 := newTestSwitcher(t, rCmd)
	os.MkdirAll(w2.rootPath("usr/lib/modules/7.2"), 0o755)
	os.WriteFile(w2.rootPath("usr/lib/modules/7.2/pkgbase"), []byte("linux-omarchy\n"), 0o644)
	os.MkdirAll(w2.rootPath("etc/default"), 0o755)
	os.WriteFile(w2.rootPath("etc/default/limine"), []byte("KERNEL_CMDLINE[default]+=\"root=UUID=1 rw\"\n"), 0o644)
	os.MkdirAll(w2.rootPath("etc/limine-entry-tool.d"), 0o755)
	os.WriteFile(w2.rootPath("etc/limine-entry-tool.d/.hidden.conf"), []byte("KERNEL_CMDLINE[default]+=\"bad_hidden=1\"\n"), 0o644)
	w2.ProcCmdline = filepath.Join(tmp2, "missing-proc-cmdline")

	probs := w2.checkCmdline()
	joined := strings.Join(probs, "\n")
	if !strings.Contains(joined, "Could not read") {
		t.Fatalf("expected /proc/cmdline read error in problems, got %v", probs)
	}
	if strings.Contains(joined, "bad_hidden=1") {
		t.Fatalf("hidden dotfile in limine-entry-tool.d leaked into checkCmdline: %v", probs)
	}

	// cachedPackage selects newest mtime in one pass and skips .sig files.
	pkgDir := filepath.Join(w2.Store, "packages")
	os.MkdirAll(pkgDir, 0o755)
	oldPkg := filepath.Join(pkgDir, "omarchy-boot-systemd-1.0-1-any.pkg.tar.zst")
	newPkg := filepath.Join(pkgDir, "omarchy-boot-systemd-2.0-1-any.pkg.tar.zst")
	sigPkg := newPkg + ".sig"
	os.WriteFile(oldPkg, []byte("old"), 0o644)
	os.WriteFile(newPkg, []byte("new"), 0o644)
	os.WriteFile(sigPkg, []byte("sig"), 0o644)
	now := time.Now()
	os.Chtimes(oldPkg, now.Add(-time.Hour), now.Add(-time.Hour))
	os.Chtimes(newPkg, now.Add(-time.Minute), now.Add(-time.Minute))
	os.Chtimes(sigPkg, now, now)
	if got := w2.cachedPackage(); got != newPkg {
		t.Fatalf("cachedPackage() = %q, want %q", got, newPkg)
	}
}

func TestFstabOptionalFieldsAndPermissionsPreserved(t *testing.T) {
	// 4-field and 5-field fstab(5) root lines are accepted by createStore, and 0600 perms
	// survive both createStore and Revert.
	for _, tc := range []struct {
		name     string
		rootLine string
		wantDump string
	}{
		{"4-field root line", "UUID=1 / btrfs rw,subvol=/@\n", "0"},
		{"5-field root line", "UUID=1 / btrfs rw,subvol=@ 1\n", "1"},
	} {
		t.Run(tc.name, func(t *testing.T) {
			r := &fakeRunner{
				handler: func(_ []string, name string, args ...string) CmdResult {
					switch name {
					case "findmnt":
						return CmdResult{Stdout: "/dev/nvme0n1p2[/@]\n"}
					case "mountpoint":
						return CmdResult{ExitCode: 1}
					}
					return CmdResult{}
				},
			}
			w, _ := newTestSwitcher(t, r)
			os.MkdirAll(w.rootPath("etc"), 0o755)
			fstabPath := w.rootPath("etc/fstab")
			os.WriteFile(fstabPath, []byte(tc.rootLine), 0o600)
			if err := os.Chmod(fstabPath, 0o600); err != nil {
				t.Fatal(err)
			}

			if _, _, err := w.createStore(); err != nil {
				t.Fatalf("createStore failed for %s: %v", tc.name, err)
			}
			raw, err := os.ReadFile(fstabPath)
			if err != nil {
				t.Fatal(err)
			}
			wantEntry := "UUID=1\t/var/lib/omarchy/boot\tbtrfs\trw,subvol=/@omarchy-boot\t" + tc.wantDump + "\t0"
			if !strings.Contains(string(raw), wantEntry) {
				t.Fatalf("fstab missing %q:\n%s", wantEntry, string(raw))
			}
			info, err := os.Stat(fstabPath)
			if err != nil {
				t.Fatal(err)
			}
			if info.Mode().Perm() != 0o600 {
				t.Fatalf("fstab perm after createStore = %04o, want 0600", info.Mode().Perm())
			}

			// Revert removes the store entry while preserving 0600 permissions.
			w.stateSet("phase", "staged")
			if err := w.Revert(); err != nil {
				t.Fatalf("Revert failed: %v", err)
			}
			info, err = os.Stat(fstabPath)
			if err != nil {
				t.Fatal(err)
			}
			if info.Mode().Perm() != 0o600 {
				t.Fatalf("fstab perm after Revert = %04o, want 0600", info.Mode().Perm())
			}
			after, _ := os.ReadFile(fstabPath)
			if string(after) != tc.rootLine {
				t.Fatalf("fstab after Revert = %q, want %q", string(after), tc.rootLine)
			}
		})
	}
}

func TestInstallFreshChrootUnmountsTopMountedBySync(t *testing.T) {
	// When Store is already mounted before InstallFresh, createStore skips mounting Top,
	// but omarchy-boot-rebuild -> omarchy-boot-sync mounts Top. Chroot defer cleanup
	// must still unmount Top.
	topMounted := false
	var umounts []string
	var w *Switcher
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "findmnt":
				if slices.Contains(args, "FSTYPE") {
					return CmdResult{Stdout: "vfat\n"}
				}
				return CmdResult{Stdout: "/dev/nvme0n1p2\n"}
			case "stat":
				return CmdResult{Stdout: "btrfs\n"}
			case "omarchy-boot-backend":
				return CmdResult{Stdout: "systemd-boot\n"}
			case "mountpoint":
				if slices.Contains(args, w.Store) {
					return CmdResult{ExitCode: 0} // Store already mounted
				}
				if slices.Contains(args, w.Top) && topMounted {
					return CmdResult{ExitCode: 0}
				}
				return CmdResult{ExitCode: 1}
			case "systemd-detect-virt":
				return CmdResult{ExitCode: 0} // chroot
			case "omarchy-boot-rebuild":
				topMounted = true // simulates omarchy-boot-sync mounting Top
				return CmdResult{}
			case "umount":
				umounts = append(umounts, strings.Join(args, " "))
				return CmdResult{}
			}
			return CmdResult{}
		},
	}
	w, _ = newTestSwitcher(t, r)
	os.MkdirAll(w.BootDefaults, 0o755)
	os.WriteFile(filepath.Join(w.BootDefaults, "loader.conf"), []byte("timeout 0\n"), 0o644)
	os.MkdirAll(w.rootPath("etc/kernel"), 0o755)
	os.WriteFile(w.rootPath("etc/kernel/cmdline"), []byte("root=UUID=1 rw\n"), 0o644)
	os.WriteFile(w.rootPath("etc/fstab"), []byte("UUID=1 / btrfs rw,subvol=/@ 0 0\n"), 0o644)

	if err := w.InstallFresh([]string{"--no-efi-register", "--no-fallback"}); err != nil {
		t.Fatalf("InstallFresh failed: %v", err)
	}
	if !slices.Contains(umounts, w.Top) {
		t.Fatalf("expected chroot InstallFresh to unmount Top even when mounted by rebuild/sync; umounts=%v", umounts)
	}
	if slices.Contains(umounts, w.Store) {
		t.Fatalf("InstallFresh should not unmount pre-existing Store mount; umounts=%v", umounts)
	}
}

func TestSwitchForwardsSubprocessStderr(t *testing.T) {
	t.Run("restore-commit stderr forwarded during active Confirm", func(t *testing.T) {
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "omarchy-boot-sync" && len(args) > 0 && args[0] == "restore-commit" {
					return CmdResult{ExitCode: 1, Stderr: "restore-commit boom\n"}
				}
				return CmdResult{}
			},
		}
		w, _ := newTestSwitcher(t, r)
		w.stateSet("phase", "active")
		_ = w.Confirm()
		if got := w.Stderr.(*bytes.Buffer).String(); !strings.Contains(got, "restore-commit boom") {
			t.Fatalf("restore-commit stderr lost: %q", got)
		}
	})

	t.Run("pacman -Sw stderr forwarded in stagePackage", func(t *testing.T) {
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "pacman" && len(args) > 0 && args[0] == "-Sw" {
					return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "pacman -Sw mirror error"}
				}
				return CmdResult{}
			},
		}
		w, _ := newTestSwitcher(t, r)
		if err := w.stagePackage(); err == nil {
			t.Fatal("expected stagePackage error")
		}
		if got := w.Stderr.(*bytes.Buffer).String(); !strings.Contains(got, "pacman -Sw mirror error") {
			t.Fatalf("pacman -Sw stderr lost: %q", got)
		}
	})

	t.Run("pacman -U, pin, and sync stderr forwarded in Finalize", func(t *testing.T) {
		for _, tc := range []struct {
			name     string
			step     string
			failCmd  string
			failArg  string
			wantText string
		}{
			{"pacman -U", "", "pacman", "-U", "pacman -U conflict detail"},
			{"pin", "packages", "omarchy-boot-sync", "pin", "boot-sync pin detail"},
			{"sync", "packages", "omarchy-boot-sync", "sync", "boot-sync sync detail"},
		} {
			t.Run(tc.name, func(t *testing.T) {
				var w *Switcher
				r := &fakeRunner{
					handler: func(_ []string, name string, args ...string) CmdResult {
						if name == tc.failCmd && len(args) > 0 && args[0] == tc.failArg {
							return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: tc.wantText}
						}
						switch name {
						case "omarchy-boot-mkinitcpio-hooks":
							return CmdResult{Stdout: "base udev filesystems fsck omarchy-snapshot-overlay omarchy-restore\n"}
						case "snapper":
							os.MkdirAll(filepath.Join(w.SnapshotsDir, "42/snapshot"), 0o755)
							return CmdResult{Stdout: "42\n"}
						case "omarchy-boot-sync":
							if len(args) >= 2 && args[0] == "pin" {
								os.WriteFile(filepath.Join(w.SnapshotsDir, args[1], "omarchy-boot-image"), []byte("img\n"), 0o644)
							}
						}
						return CmdResult{}
					},
				}
				w, _ = newTestSwitcher(t, r)
				os.MkdirAll(filepath.Join(w.Store, "packages"), 0o755)
				os.WriteFile(filepath.Join(w.Store, "packages/omarchy-boot-systemd-1.0-1-any.pkg.tar.zst"), []byte("pkg"), 0o644)
				if tc.step != "" {
					w.stateSet("final_step", tc.step)
				}
				if err := w.Finalize(); err == nil {
					t.Fatalf("expected Finalize failure for %s", tc.name)
				}
				if got := w.Stderr.(*bytes.Buffer).String(); !strings.Contains(got, tc.wantText) {
					t.Fatalf("%s stderr lost: %q", tc.name, got)
				}
			})
		}
	})

	t.Run("rebuild and verify stderr forwarded in InstallFresh and trial Confirm", func(t *testing.T) {
		for _, tc := range []struct {
			name     string
			failCmd  string
			wantText string
		}{
			{"rebuild", "omarchy-boot-rebuild", "rebuild ukify error"},
			{"verify", "omarchy-boot-sync", "verify checksum mismatch"},
		} {
			t.Run("InstallFresh "+tc.name, func(t *testing.T) {
				r := &fakeRunner{
					handler: func(_ []string, name string, args ...string) CmdResult {
						if name == tc.failCmd {
							return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: tc.wantText}
						}
						switch name {
						case "findmnt":
							if slices.Contains(args, "FSTYPE") {
								return CmdResult{Stdout: "vfat\n"}
							}
							return CmdResult{Stdout: "/dev/nvme0n1p2\n"}
						case "stat":
							return CmdResult{Stdout: "btrfs\n"}
						case "omarchy-boot-backend":
							return CmdResult{Stdout: "systemd-boot\n"}
						case "mountpoint", "systemd-detect-virt":
							return CmdResult{ExitCode: 1}
						}
						return CmdResult{}
					},
				}
				w, _ := newTestSwitcher(t, r)
				os.MkdirAll(w.BootDefaults, 0o755)
				os.WriteFile(filepath.Join(w.BootDefaults, "loader.conf"), []byte("timeout 0\n"), 0o644)
				os.MkdirAll(w.rootPath("etc/kernel"), 0o755)
				os.WriteFile(w.rootPath("etc/kernel/cmdline"), []byte("root=UUID=1 rw\n"), 0o644)
				os.WriteFile(w.rootPath("etc/fstab"), []byte("UUID=1 / btrfs rw,subvol=/@ 0 0\n"), 0o644)
				if err := w.InstallFresh([]string{"--no-efi-register", "--no-fallback"}); err == nil {
					t.Fatalf("expected InstallFresh error for %s", tc.name)
				}
				if got := w.Stderr.(*bytes.Buffer).String(); !strings.Contains(got, tc.wantText) {
					t.Fatalf("InstallFresh %s stderr lost: %q", tc.name, got)
				}
			})
		}

		// Trial Confirm verify failure forwards stderr.
		r := &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "efibootmgr":
					return CmdResult{Stdout: "BootCurrent: 0003\nBootOrder: 0001,0003\nBoot0001* Limine\nBoot0003* Omarchy Boot\n"}
				case "findmnt":
					return CmdResult{Stdout: "/@\n"}
				case "omarchy-boot-sync":
					return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "trial verify failed detail"}
				}
				return CmdResult{}
			},
		}
		w, _ := newTestSwitcher(t, r)
		w.stateSet("phase", "trial")
		w.stateSet("loader_entry", "0003")
		writeEFIVar(t, w.EFIVarsDir, "LoaderInfo", "systemd-boot 262")
		if err := w.Confirm(); err != nil {
			t.Fatalf("trial Confirm returned unexpected error: %v", err)
		}
		if got := w.Stderr.(*bytes.Buffer).String(); !strings.Contains(got, "trial verify failed detail") {
			t.Fatalf("trial verify stderr lost: %q", got)
		}
	})
}

func TestPrivateCmdlineSurvivesSwitchAndRevert(t *testing.T) {
	w, _ := newTestSwitcher(t, &fakeRunner{handler: func(_ []string, name string, args ...string) CmdResult {
		switch name {
		case "findmnt":
			return CmdResult{Stdout: "/dev/root"}
		case "mountpoint":
			return CmdResult{ExitCode: 1}
		}
		return CmdResult{}
	}})
	path := w.rootPath("etc/kernel/cmdline")
	if err := WriteFileAtomic(path, []byte("private setting\n"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := w.convertCmdline(); err != nil {
		t.Fatal(err)
	}
	if mode := filePermOrDefault(filepath.Join(w.Store, "backup/kernel-cmdline"), 0); mode != 0o600 {
		t.Errorf("backup permissions = %o, want 0600", mode)
	}
	if err := w.Revert(); err != nil {
		t.Fatal(err)
	}
	if mode := filePermOrDefault(path, 0); mode != 0o600 {
		t.Errorf("restored permissions = %o, want 0600", mode)
	}
}

func TestConvertCmdlineFailsWhenCommandsFail(t *testing.T) {
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "omarchy-boot-sync", "limine-entry-tool":
				return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: name + " failed"}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	os.MkdirAll(filepath.Dir(w.rootPath("/etc/default/limine")), 0o755)
	os.WriteFile(w.rootPath("/etc/default/limine"), []byte("KERNEL_CMDLINE[default]=\"root=UUID=1 rw\"\n"), 0o644)
	if err := w.convertCmdline(); err == nil {
		t.Fatal("convertCmdline succeeded when both omarchy-boot-sync cmdline and limine-entry-tool failed")
	}
}

func TestConfirmPromotedSameBootBeforeFirmwareQueries(t *testing.T) {
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "efibootmgr" {
				return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "efibootmgr unavailable"}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	bootID := "aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee"
	os.WriteFile(w.BootIDFile, []byte(bootID+"\n"), 0o644)
	w.stateSet("phase", "promoted")
	w.stateSet("trial_boot_id", bootID)
	w.stateSet("loader_entry", "0003")
	if err := w.Confirm(); err != nil {
		t.Fatalf("same-boot promoted Confirm failed: %v", err)
	}
	phase, _ := w.phase()
	if phase != "promoted" {
		t.Fatalf("phase changed from promoted to %q on same-boot confirm", phase)
	}
}

func TestStageDoesNotCreateStoreWhenEfibootmgrFails(t *testing.T) {
	mountpointCalled := false
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "efibootmgr":
				return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "EFI variables not supported"}
			case "mountpoint":
				mountpointCalled = true
				return CmdResult{ExitCode: 0}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	if err := w.stage(); err == nil {
		t.Fatal("expected stage() to fail when efibootmgr fails")
	}
	if mountpointCalled {
		t.Fatal("stage() called createStore even though efibootmgr failed first")
	}
	if b, _ := w.stateGet("backend"); b != "" {
		t.Fatalf("stage() mutated store state (backend=%q) even though efibootmgr failed first", b)
	}
}

func TestSetBootOrderNoDuplicateStderrOnDispatch(t *testing.T) {
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "efibootmgr" {
				return CmdResult{Stdout: "BootCurrent: 0003\nBootOrder: 0003\nBoot0003* Omarchy Boot\n"}
			}
			return CmdResult{}
		},
	}
	w, _ := newTestSwitcher(t, r)
	err := w.setBootOrder("0003", "0003", true)
	if err == nil {
		t.Fatal("expected setBootOrder error")
	}
	if got := w.Stderr.(*bytes.Buffer).String(); got != "" {
		t.Fatalf("setBootOrder should return error without also writing to stderr (causes duplicate output in Dispatch); got %q", got)
	}
}

func TestOSRunnerBootSignalExitCode(t *testing.T) {
	r := OSRunner{}
	res := r.Run("/bin/sh", "-c", "kill -TERM $$")
	if res.ExitCode != 143 {
		t.Fatalf("OSRunner.Run signaled child ExitCode = %d, want 143", res.ExitCode)
	}
	rc := r.RunAttached(nil, io.Discard, io.Discard, "/bin/sh", "-c", "kill -INT $$")
	if rc != 130 {
		t.Fatalf("OSRunner.RunAttached signaled child rc = %d, want 130", rc)
	}
}

func TestCopyFileExplicitModeUnderRestrictiveUmask(t *testing.T) {
	old := syscall.Umask(0o077)
	defer syscall.Umask(old)
	dir := t.TempDir()
	src := filepath.Join(dir, "src")
	dst := filepath.Join(dir, "dst")
	if err := os.WriteFile(src, []byte("hello"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := CopyFile(src, dst, 0o644); err != nil {
		t.Fatalf("CopyFile failed: %v", err)
	}
	info, err := os.Stat(dst)
	if err != nil {
		t.Fatal(err)
	}
	if info.Mode().Perm() != 0o644 {
		t.Fatalf("CopyFile mode = %o, want 0644 under umask 0077", info.Mode().Perm())
	}
}

func TestInstallLoaderSplashCredentials(t *testing.T) {
	setupLoader := func(t *testing.T) (*Switcher, string, string) {
		t.Helper()
		w, _ := newTestSwitcher(t, &fakeRunner{})
		if err := os.MkdirAll(filepath.Dir(w.LoaderSource), 0o755); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(w.LoaderSource, []byte("efi"), 0o644); err != nil {
			t.Fatal(err)
		}
		if err := os.MkdirAll(w.BootDefaults, 0o755); err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(filepath.Join(w.BootDefaults, "loader.conf"), []byte("# omarchy-boot-switch\n"), 0o644); err != nil {
			t.Fatal(err)
		}
		loginDir := w.rootPath("var/lib/omarchy/login")
		if err := os.MkdirAll(loginDir, 0o755); err != nil {
			t.Fatal(err)
		}
		credsDir := filepath.Join(w.Boot, "loader/credentials")
		return w, loginDir, credsDir
	}

	t.Run("copies colors and unlock picture", func(t *testing.T) {
		w, loginDir, credsDir := setupLoader(t)
		colorsPath := filepath.Join(loginDir, "colors")
		if err := os.WriteFile(colorsPath, []byte("background=#112233\nignored=foo\naccent=#abcdef\n"), 0o644); err != nil {
			t.Fatal(err)
		}
		pic := []byte("GRID\x01\x02\x03")
		if err := os.WriteFile(filepath.Join(loginDir, "unlock-picture"), pic, 0o644); err != nil {
			t.Fatal(err)
		}
		if err := w.installLoader(); err != nil {
			t.Fatalf("installLoader failed: %v", err)
		}
		gotColors, err := os.ReadFile(filepath.Join(credsDir, "omarchy-splash.cred"))
		if err != nil {
			t.Fatalf("missing splash colors cred: %v", err)
		}
		if string(gotColors) != "background=#112233\naccent=#abcdef\n" {
			t.Fatalf("omarchy-splash.cred = %q", string(gotColors))
		}
		gotPic, err := os.ReadFile(filepath.Join(credsDir, "omarchy-splash-picture.cred"))
		if err != nil {
			t.Fatalf("missing splash picture cred: %v", err)
		}
		if !bytes.Equal(gotPic, pic) {
			t.Fatalf("omarchy-splash-picture.cred = %q, want %q", gotPic, pic)
		}
		savedColors, _ := os.ReadFile(colorsPath)
		if strings.Contains(string(savedColors), "# The boot splash did not take these.") {
			t.Fatalf("unexpected retry marker in colors: %q", string(savedColors))
		}
	})

	t.Run("removes stale picture cred when unlock-picture is absent", func(t *testing.T) {
		w, loginDir, credsDir := setupLoader(t)
		colorsPath := filepath.Join(loginDir, "colors")
		if err := os.WriteFile(colorsPath, []byte("background=#112233\n"), 0o644); err != nil {
			t.Fatal(err)
		}
		if err := os.MkdirAll(credsDir, 0o755); err != nil {
			t.Fatal(err)
		}
		stalePic := filepath.Join(credsDir, "omarchy-splash-picture.cred")
		if err := os.WriteFile(stalePic, []byte("stale"), 0o644); err != nil {
			t.Fatal(err)
		}
		if err := w.installLoader(); err != nil {
			t.Fatalf("installLoader failed: %v", err)
		}
		if _, err := os.Stat(stalePic); !errors.Is(err, os.ErrNotExist) {
			t.Fatalf("stale omarchy-splash-picture.cred still exists: err=%v", err)
		}
		savedColors, _ := os.ReadFile(colorsPath)
		if strings.Contains(string(savedColors), "# The boot splash did not take these.") {
			t.Fatalf("unexpected retry marker in colors: %q", string(savedColors))
		}
	})

	t.Run("marks colors for retry when picture copy fails", func(t *testing.T) {
		w, loginDir, credsDir := setupLoader(t)
		colorsPath := filepath.Join(loginDir, "colors")
		if err := os.WriteFile(colorsPath, []byte("background=#112233\n"), 0o644); err != nil {
			t.Fatal(err)
		}
		// Empty unlock-picture fails putCredential, matching `[[ -s $tmp ]]`.
		if err := os.WriteFile(filepath.Join(loginDir, "unlock-picture"), nil, 0o644); err != nil {
			t.Fatal(err)
		}
		if err := w.installLoader(); err != nil {
			t.Fatalf("installLoader should stay best-effort on splash failure: %v", err)
		}
		if _, err := os.Stat(filepath.Join(credsDir, "omarchy-splash-picture.cred")); !errors.Is(err, os.ErrNotExist) {
			t.Fatalf("empty picture should not be written as credential: err=%v", err)
		}
		savedColors, _ := os.ReadFile(colorsPath)
		if !strings.Contains(string(savedColors), "# The boot splash did not take these.\n") {
			t.Fatalf("expected retry marker in colors, got %q", string(savedColors))
		}
	})
}

func TestConfirmLimineRecoveryWhenEfibootmgrFails(t *testing.T) {
	var setOrders []string
	r := &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			if name == "efibootmgr" {
				if len(args) == 1 && args[0] == "-v" {
					return CmdResult{Stdout: "Boot0001* Limine\nBoot0002* Other\n"}
				}
				if len(args) >= 3 && args[1] == "--bootorder" {
					setOrders = append(setOrders, args[2])
					return CmdResult{}
				}
				return CmdResult{ExitCode: 1, Err: io.EOF, Stderr: "efibootmgr query failed\n"}
			}
			return CmdResult{}
		},
	}

	// Trial phase on Limine records trial-failed even when querying BootCurrent fails.
	wTrial, _ := newTestSwitcher(t, r)
	wTrial.stateSet("phase", "trial")
	wTrial.stateSet("loader_entry", "0003")
	writeEFIVar(t, wTrial.EFIVarsDir, "LoaderInfo", "Limine")
	if err := wTrial.Confirm(); err != nil {
		t.Fatalf("trial Limine recovery failed on efibootmgr query error: %v", err)
	}
	if p, _ := wTrial.phase(); p != "trial-failed" {
		t.Fatalf("expected trial-failed, got %s", p)
	}

	// Promoted phase on Limine restores saved boot_order even when querying BootCurrent fails.
	wProm, _ := newTestSwitcher(t, r)
	wProm.stateSet("phase", "promoted")
	wProm.stateSet("loader_entry", "0003")
	wProm.stateSet("boot_order", "0002,0001")
	wProm.stateSet("trial_boot_id", "old-boot-id")
	writeEFIVar(t, wProm.EFIVarsDir, "LoaderInfo", "Limine")
	if err := wProm.Confirm(); err != nil {
		t.Fatalf("promoted Limine recovery failed on efibootmgr query error: %v", err)
	}
	if p, _ := wProm.phase(); p != "trial-failed" || !slices.Equal(setOrders, []string{"0002,0001"}) {
		t.Fatalf("promoted Limine recovery mismatch: phase=%s orders=%v", p, setOrders)
	}

	// Unmounted/empty efivarfs must NOT mark trial or promoted as trial-failed.
	wNoEFI, _ := newTestSwitcher(t, r)
	wNoEFI.stateSet("phase", "trial")
	wNoEFI.stateSet("loader_entry", "0003")
	if err := wNoEFI.Confirm(); err == nil {
		t.Fatal("expected error when efivarfs is empty during trial Confirm")
	}
	if p, _ := wNoEFI.phase(); p != "trial" {
		t.Fatalf("empty efivarfs must keep phase=trial, got %s", p)
	}

	wNoEFIProm, _ := newTestSwitcher(t, r)
	wNoEFIProm.stateSet("phase", "promoted")
	wNoEFIProm.stateSet("loader_entry", "0003")
	wNoEFIProm.stateSet("trial_boot_id", "old-boot-id")
	if err := wNoEFIProm.Confirm(); err == nil {
		t.Fatal("expected error when efivarfs is empty during promoted Confirm")
	}
	if p, _ := wNoEFIProm.phase(); p != "promoted" {
		t.Fatalf("empty efivarfs must keep phase=promoted, got %s", p)
	}
}

func TestMkinitcpioHooksPreflightAndFinalize(t *testing.T) {
	binDir, err := filepath.Abs(filepath.Join("..", "..", "..", "bin"))
	if err != nil {
		t.Fatal(err)
	}
	t.Setenv("PATH", binDir+":"+os.Getenv("PATH"))

	setupHooks := func(t *testing.T) (*Switcher, string, string) {
		t.Helper()
		w, tmp := newTestSwitcher(t, &fakeRunner{
			handler: func(env []string, name string, args ...string) CmdResult {
				if name == "omarchy-boot-mkinitcpio-hooks" {
					return (OSRunner{}).RunWithEnv(env, name, args...)
				}
				if name == "pacman" {
					t.Errorf("pacman must not run when mkinitcpio hooks are invalid: %v", args)
					return CmdResult{ExitCode: 1, Err: errors.New("pacman must not run")}
				}
				return CmdResult{}
			},
		})
		conf := filepath.Join(tmp, "mkinitcpio/mkinitcpio.conf")
		confDir := filepath.Join(tmp, "mkinitcpio/mkinitcpio.conf.d")
		os.MkdirAll(confDir, 0o755)
		os.WriteFile(conf, []byte("HOOKS=(base udev autodetect block filesystems fsck)\n"), 0o644)
		os.WriteFile(filepath.Join(confDir, "00-omarchy-hooks.conf"),
			[]byte("HOOKS=(base udev omarchy-slim-hwdb keyboard autodetect omarchy-splash microcode modconf kms keymap consolefont block encrypt filesystems fsck omarchy-snapshot-overlay omarchy-restore)\n"), 0o644)
		w.MkinitcpioConf = conf
		w.MkinitcpioConfDir = confDir
		return w, conf, confDir
	}

	// Clean 4.6 baseline passes.
	w, _, confDir := setupHooks(t)
	os.WriteFile(filepath.Join(confDir, "omarchy_hooks.conf"), []byte("FILES+=(/etc/vconsole.conf)\n"), 0o644)
	if probs := w.checkMkinitcpioHooks(); len(probs) != 0 {
		t.Fatalf("clean 4.6 hooks failed: %v", probs)
	}

	// Inactive conditional drop-in passes with mkinitcpio's combined file semantics.
	os.WriteFile(filepath.Join(confDir, "50-resume.conf"), []byte("[[ -e /dev/null/disabled ]] && HOOKS+=(resume)\n"), 0o644)
	if probs := w.checkMkinitcpioHooks(); len(probs) != 0 {
		t.Fatalf("inactive conditional drop-in failed: %v", probs)
	}

	// Pre-package omarchy_hooks.conf naming btrfs-overlayfs is rejected and points to .pacnew.
	w, _, confDir = setupHooks(t)
	os.WriteFile(filepath.Join(confDir, "omarchy_hooks.conf"),
		[]byte("HOOKS=(base udev plymouth keyboard autodetect microcode modconf kms keymap consolefont block encrypt filesystems fsck btrfs-overlayfs)\nFILES+=(/etc/vconsole.conf)\n"), 0o644)
	os.WriteFile(filepath.Join(confDir, "omarchy_hooks.conf.pacnew"), []byte("# packaged adjuster\n"), 0o644)
	if probs := strings.Join(w.checkMkinitcpioHooks(), "\n"); !strings.Contains(probs, "btrfs-overlayfs") || !strings.Contains(probs, "omarchy_hooks.conf.pacnew") {
		t.Fatalf("expected btrfs-overlayfs + pacnew hint, got %q", probs)
	}

	// Later drop-in overriding HOOKS without omarchy-restore is rejected.
	w, _, confDir = setupHooks(t)
	os.WriteFile(filepath.Join(confDir, "99-custom.conf"), []byte("HOOKS=(base udev keyboard autodetect block encrypt filesystems fsck)\n"), 0o644)
	if probs := strings.Join(w.checkMkinitcpioHooks(), "\n"); !strings.Contains(probs, "omarchy-restore") {
		t.Fatalf("expected missing omarchy-restore error, got %q", probs)
	}

	// Broken drop-in propagates read/source failure and forwards stderr.
	w, _, confDir = setupHooks(t)
	os.WriteFile(filepath.Join(confDir, "50-broken.conf"), []byte("if then\n"), 0o644)
	if probs := strings.Join(w.checkMkinitcpioHooks(), "\n"); !strings.Contains(probs, "Could not read effective mkinitcpio HOOKS") {
		t.Fatalf("expected broken drop-in error, got %q", probs)
	}
	if errOut := w.Stderr.(*bytes.Buffer).String(); !strings.Contains(errOut, "syntax error") {
		t.Fatalf("expected parser stderr to be forwarded, got %q", errOut)
	}

	// Symlink /etc/kernel/cmdline is preserved across convertCmdline backup and Revert.
	w, tmp := newTestSwitcher(t, &fakeRunner{
		handler: func(_ []string, name string, args ...string) CmdResult {
			switch name {
			case "omarchy-boot-sync":
				return CmdResult{Stdout: "root=UUID=1 rw\n"}
			case "limine-entry-tool":
				return CmdResult{Stdout: "root=UUID=1 rw\n"}
			}
			return CmdResult{}
		},
	})
	os.MkdirAll(filepath.Join(w.RootDir, "etc/default"), 0o755)
	os.MkdirAll(filepath.Join(w.RootDir, "etc/kernel"), 0o755)
	os.WriteFile(filepath.Join(w.RootDir, "etc/default/limine"), []byte("KERNEL_CMDLINE[default]+=\"root=UUID=1 rw\"\n"), 0o644)
	targetFile := filepath.Join(tmp, "cmdline-target")
	os.WriteFile(targetFile, []byte("root=UUID=orig rw\n"), 0o644)
	etcCmd := filepath.Join(w.RootDir, "etc/kernel/cmdline")
	if err := os.Symlink(targetFile, etcCmd); err != nil {
		t.Fatal(err)
	}
	if err := w.convertCmdline(); err != nil {
		t.Fatalf("convertCmdline failed: %v", err)
	}
	backupCmd := filepath.Join(w.Store, "backup/kernel-cmdline")
	if gotTarget, err := os.Readlink(backupCmd); err != nil || gotTarget != targetFile {
		t.Fatalf("backup should preserve symlink to %q, got %q err=%v", targetFile, gotTarget, err)
	}
	if err := copyPreservingSymlink(backupCmd, etcCmd); err != nil {
		t.Fatalf("restore symlink failed: %v", err)
	}
	if gotTarget, err := os.Readlink(etcCmd); err != nil || gotTarget != targetFile {
		t.Fatalf("restored cmdline should be symlink to %q, got %q err=%v", targetFile, gotTarget, err)
	}

	// Trial hook removal failure stops Finalize before recording final_step=packages.
	if os.Geteuid() != 0 {
		wHook, _ := newTestSwitcher(t, &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "omarchy-boot-mkinitcpio-hooks":
					return CmdResult{Stdout: "base udev filesystems fsck omarchy-snapshot-overlay omarchy-restore\n"}
				case "omarchy-pkg-present":
					return CmdResult{ExitCode: 1}
				}
				return CmdResult{}
			},
		})
		os.MkdirAll(wHook.PacmanHooksDir, 0o755)
		os.WriteFile(filepath.Join(wHook.PacmanHooksDir, "95-omarchy-boot-trial.hook"), []byte("hook"), 0o644)
		os.MkdirAll(filepath.Join(wHook.Store, "packages"), 0o755)
		os.WriteFile(filepath.Join(wHook.Store, "packages/omarchy-boot-systemd-4.6.1-1-x86_64.pkg.tar.zst"), []byte("pkg\n"), 0o644)
		os.Chmod(wHook.PacmanHooksDir, 0o555)
		defer os.Chmod(wHook.PacmanHooksDir, 0o755)
		if err := wHook.Finalize(); err == nil {
			t.Fatal("expected Finalize to fail when removing 95-omarchy-boot-trial.hook fails")
		}
		if fs, _ := wHook.stateGet("final_step"); fs != "packages-started" {
			t.Fatalf("expected final_step=packages-started to stay retryable, got %q", fs)
		}
	}

	// Outdated 00-omarchy-hooks.conf keeps the update-first message.
	w, _, confDir = setupHooks(t)
	os.WriteFile(filepath.Join(confDir, "00-omarchy-hooks.conf"), []byte("HOOKS=(base udev block encrypt filesystems fsck)\n"), 0o644)
	if probs := strings.Join(w.checkMkinitcpioHooks(), "\n"); !strings.Contains(probs, "Run omarchy update first.") {
		t.Fatalf("expected update-first message, got %q", probs)
	}

	// Finalize stops before packages-started when effective HOOKS still name btrfs-overlayfs.
	w, _, confDir = setupHooks(t)
	os.WriteFile(filepath.Join(confDir, "omarchy_hooks.conf"),
		[]byte("HOOKS=(base udev plymouth keyboard autodetect microcode modconf kms keymap consolefont block encrypt filesystems fsck btrfs-overlayfs)\n"), 0o644)
	os.MkdirAll(filepath.Join(w.Store, "packages"), 0o755)
	os.WriteFile(filepath.Join(w.Store, "packages/omarchy-boot-systemd-4.6.1-1-x86_64.pkg.tar.zst"), []byte("pkg\n"), 0o644)
	w.stateSet("phase", "promoted")
	if err := w.Finalize(); err == nil {
		t.Fatal("expected Finalize to refuse stale btrfs-overlayfs hooks")
	}
	if fs, _ := w.stateGet("final_step"); fs != "" {
		t.Fatalf("expected empty final_step so switch stays revertible, got %q", fs)
	}
	if nk, _ := w.stateGet("notice_key"); nk != "finishInvalidHooks" {
		t.Fatalf("expected notice_key=finishInvalidHooks, got %q", nk)
	}

	// Retrying Finalize after packages-started also rechecks effective HOOKS without resetting final_step.
	w.stateSet("final_step", "packages-started")
	if err := w.Finalize(); err == nil {
		t.Fatal("expected Finalize retry to refuse stale btrfs-overlayfs hooks")
	}
	if fs, _ := w.stateGet("final_step"); fs != "packages-started" {
		t.Fatalf("expected final_step=packages-started preserved, got %q", fs)
	}
	if nk, _ := w.stateGet("notice_key"); nk != "finishInvalidHooks" {
		t.Fatalf("expected notice_key=finishInvalidHooks, got %q", nk)
	}
}

func TestConvertCmdlineAndRevertRejectInvalidBackupState(t *testing.T) {
	newCmdlineSwitcher := func(t *testing.T) *Switcher {
		t.Helper()
		w, _ := newTestSwitcher(t, &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "findmnt":
					return CmdResult{Stdout: "/dev/root\n"}
				case "mountpoint":
					return CmdResult{ExitCode: 1}
				case "omarchy-boot-sync", "limine-entry-tool":
					return CmdResult{Stdout: "root=UUID=1 rw\n"}
				}
				return CmdResult{}
			},
		})
		os.MkdirAll(filepath.Join(w.RootDir, "etc/default"), 0o755)
		os.MkdirAll(filepath.Join(w.RootDir, "etc/kernel"), 0o755)
		os.WriteFile(filepath.Join(w.RootDir, "etc/default/limine"), []byte("KERNEL_CMDLINE[default]+=\"root=UUID=1 rw\"\n"), 0o644)
		return w
	}

	t.Run("convertCmdline stops on ENOTDIR backup lookup without overwriting cmdline", func(t *testing.T) {
		w := newCmdlineSwitcher(t)
		etcCmd := w.rootPath("etc/kernel/cmdline")
		os.WriteFile(etcCmd, []byte("original=1\n"), 0o600)
		// Replace $STORE/backup with a regular file so Lstat($STORE/backup/kernel-cmdline) returns ENOTDIR.
		os.RemoveAll(filepath.Join(w.Store, "backup"))
		os.WriteFile(filepath.Join(w.Store, "backup"), []byte("not-a-dir"), 0o644)

		if err := w.convertCmdline(); err == nil {
			t.Fatal("convertCmdline must fail when backup lookup returns ENOTDIR")
		}
		got, err := os.ReadFile(etcCmd)
		if err != nil || string(got) != "original=1\n" {
			t.Fatalf("cmdline was overwritten despite ENOTDIR backup failure: %q err=%v", string(got), err)
		}
	})

	t.Run("convertCmdline rejects directory at backup path without overwriting cmdline", func(t *testing.T) {
		w := newCmdlineSwitcher(t)
		etcCmd := w.rootPath("etc/kernel/cmdline")
		os.WriteFile(etcCmd, []byte("original=2\n"), 0o600)
		os.MkdirAll(filepath.Join(w.Store, "backup/kernel-cmdline"), 0o755)

		if err := w.convertCmdline(); err == nil {
			t.Fatal("convertCmdline must fail when backup/kernel-cmdline is a directory")
		}
		got, err := os.ReadFile(etcCmd)
		if err != nil || string(got) != "original=2\n" {
			t.Fatalf("cmdline was overwritten despite directory backup path: %q err=%v", string(got), err)
		}
	})

	t.Run("Revert stops on ENOTDIR backup lookup and keeps boot store", func(t *testing.T) {
		deletedStore := false
		w, _ := newTestSwitcher(t, &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "findmnt":
					return CmdResult{Stdout: "/dev/root\n"}
				case "mountpoint":
					return CmdResult{ExitCode: 1}
				case "btrfs":
					if len(args) >= 3 && args[2] == "delete" {
						deletedStore = true
					}
				}
				return CmdResult{}
			},
		})
		os.RemoveAll(filepath.Join(w.Store, "backup"))
		os.WriteFile(filepath.Join(w.Store, "backup"), []byte("not-a-dir"), 0o644)
		os.WriteFile(filepath.Join(w.Store, "state"), []byte("phase=staged\n"), 0o644)
		os.MkdirAll(filepath.Join(w.Top, "@omarchy-boot"), 0o755)

		if err := w.Revert(); err == nil {
			t.Fatal("Revert must fail when cmdline backup lookup returns ENOTDIR")
		}
		if deletedStore {
			t.Fatal("Revert deleted @omarchy-boot after ENOTDIR on cmdline backup")
		}
	})

	t.Run("Revert rejects directory at backup path and keeps boot store", func(t *testing.T) {
		deletedStore, touchedFirmware := false, false
		w, _ := newTestSwitcher(t, &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "findmnt":
					return CmdResult{Stdout: "/dev/root\n"}
				case "mountpoint":
					return CmdResult{ExitCode: 1}
				case "efibootmgr":
					touchedFirmware = true
				case "btrfs":
					if len(args) >= 3 && args[2] == "delete" {
						deletedStore = true
					}
				}
				return CmdResult{}
			},
		})
		os.MkdirAll(filepath.Join(w.Store, "backup/kernel-cmdline"), 0o755)
		os.WriteFile(filepath.Join(w.Store, "state"), []byte("phase=staged\n"), 0o644)
		os.MkdirAll(filepath.Join(w.Top, "@omarchy-boot"), 0o755)

		if err := w.Revert(); err == nil {
			t.Fatal("Revert must fail when cmdline backup is a directory")
		}
		if deletedStore {
			t.Fatal("Revert deleted @omarchy-boot when cmdline backup is a directory")
		}
		if touchedFirmware {
			t.Fatal("Revert touched the firmware before rejecting the backup")
		}
	})

	t.Run("convertCmdline keeps private 0600 permissions across both rewrites", func(t *testing.T) {
		w := newCmdlineSwitcher(t)
		w.Runner = &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				if name == "omarchy-boot-sync" || name == "limine-entry-tool" {
					return CmdResult{Stdout: "root=UUID=1 splash rw splash\n"}
				}
				return CmdResult{}
			},
		}
		os.MkdirAll(w.rootPath("etc/limine-entry-tool.d"), 0o755)
		os.WriteFile(w.rootPath("etc/default/limine"), []byte("KERNEL_CMDLINE[default]+=\"root=UUID=1 splash rw\"\n"), 0o644)
		os.WriteFile(w.rootPath("etc/limine-entry-tool.d/10-splash.conf"), []byte("KERNEL_CMDLINE[default]+=\"splash\"\n"), 0o644)
		etcCmd := w.rootPath("etc/kernel/cmdline")
		os.WriteFile(etcCmd, []byte("private=1\n"), 0o600)

		if err := w.convertCmdline(); err != nil {
			t.Fatalf("convertCmdline failed: %v", err)
		}
		got, err := os.ReadFile(etcCmd)
		if err != nil {
			t.Fatal(err)
		}
		if string(got) != "root=UUID=1 rw\n" {
			t.Fatalf("converted /etc/kernel/cmdline = %q, want %q", string(got), "root=UUID=1 rw\n")
		}
		if mode := filePermOrDefault(etcCmd, 0); mode != 0o600 {
			t.Fatalf("converted /etc/kernel/cmdline permissions = %04o, want 0600", mode)
		}
	})

	t.Run("convertCmdline backs up a dangling symlink /etc/kernel/cmdline", func(t *testing.T) {
		w := newCmdlineSwitcher(t)
		etcCmd := w.rootPath("etc/kernel/cmdline")
		if err := os.Symlink("/nonexistent/custom-cmdline", etcCmd); err != nil {
			t.Fatal(err)
		}

		if err := w.convertCmdline(); err != nil {
			t.Fatalf("convertCmdline failed: %v", err)
		}
		target, err := os.Readlink(filepath.Join(w.Store, "backup/kernel-cmdline"))
		if err != nil || target != "/nonexistent/custom-cmdline" {
			t.Fatalf("backup symlink target = %q, err=%v; want /nonexistent/custom-cmdline", target, err)
		}
	})
}

func TestConfirmFirmwareKeptLimineRecovery(t *testing.T) {
	// 1. User moves Omarchy Boot above Limine in UEFI setup: first systemd-boot
	// boot returns to promoted without rewriting BootOrder, repeat confirm on
	// the same boot stays promoted, and a second unattended boot calls Finalize
	// (tested here by checking transition to promoted + BootOrder untouched,
	// and verifying a second boot proceeds past the same-boot guard).
	var efiOrders []string
	verifyOK := true
	efiTable := strings.Join([]string{
		"BootCurrent: 0002",
		"BootOrder: 0002,0001,0003,0000,3001,2001,2002,2004",
		"Boot0000* EFI Hard Drive",
		"Boot0001* Limine",
		"Boot0002* Omarchy Boot",
		"Boot0003* Windows Boot Manager",
		"Boot3001* Internal Hard Disk",
	}, "\n") + "\n"

	makeRunner := func() *fakeRunner {
		return &fakeRunner{
			handler: func(_ []string, name string, args ...string) CmdResult {
				switch name {
				case "efibootmgr":
					if len(args) >= 3 && args[1] == "--bootorder" {
						efiOrders = append(efiOrders, args[2])
						return CmdResult{}
					}
					return CmdResult{Stdout: efiTable}
				case "findmnt":
					if slices.Contains(args, "FSROOT") {
						return CmdResult{Stdout: "/@\n"}
					}
					return CmdResult{Stdout: "/dev/nvme0n1p2\n"}
				case "lsblk":
					return CmdResult{Stdout: "afb14d5f-1582-4ec5-8a76-a32bc3d163d5\n"}
				case "omarchy-boot-sync":
					if !verifyOK {
						return CmdResult{ExitCode: 1, Err: errors.New("verify failed")}
					}
					return CmdResult{}
				}
				return CmdResult{}
			},
		}
	}

	setupSDVars := func(w *Switcher) {
		writeEFIVar(t, w.EFIVarsDir, "LoaderInfo", "systemd-boot 262.2-1-arch")
		writeEFIVar(t, w.EFIVarsDir, "LoaderDevicePartUUID", "afb14d5f-1582-4ec5-8a76-a32bc3d163d5")
		writeEFIVar(t, w.EFIVarsDir, "LoaderImageIdentifier", `\EFI\systemd\systemd-bootx64.efi`)
	}

	w, tmp := newTestSwitcher(t, makeRunner())
	setupSDVars(w)
	boot2 := filepath.Join(tmp, "boot-id-2")
	os.WriteFile(boot2, []byte("22222222-2222-2222-2222-222222222222\n"), 0o644)
	w.BootIDFile = boot2
	w.stateSet("phase", "trial-failed")
	w.stateSet("notice_key", "firmwareKeptLimine")
	w.stateSet("loader_entry", "0002")
	w.stateSet("limine_entry", "0001")
	w.stateSet("boot_order", "0001,0003,0000,3001")
	w.stateSet("trial_boot_id", "11111111-1111-1111-1111-111111111111")

	if err := w.Confirm(); err != nil {
		t.Fatalf("recovery confirm failed: %v", err)
	}
	if p, _ := w.phase(); p != "promoted" {
		t.Fatalf("expected promoted after UEFI order recovery, got %s", p)
	}
	if nk, _ := w.stateGet("notice_key"); nk != "trialUp" {
		t.Fatalf("expected trialUp notice, got %s", nk)
	}
	if tid, _ := w.stateGet("trial_boot_id"); tid != "22222222-2222-2222-2222-222222222222" {
		t.Fatalf("expected trial_boot_id updated to boot-2, got %q", tid)
	}
	if len(efiOrders) != 0 {
		t.Fatalf("recovery must not rewrite BootOrder, got %v", efiOrders)
	}
	// Repeat confirm on the same boot stays promoted.
	if err := w.Confirm(); err != nil {
		t.Fatalf("repeat confirm failed: %v", err)
	}
	if p, _ := w.phase(); p != "promoted" {
		t.Fatalf("repeat confirm on same boot changed phase to %s", p)
	}

	// 2. One-time boot-menu selection (Limine still ahead of Omarchy Boot in BootOrder)
	// never promotes across boots.
	efiTable = strings.Join([]string{
		"BootCurrent: 0002",
		"BootOrder: 0001,0003,0000,3001,0002",
		"Boot0001* Limine",
		"Boot0002* Omarchy Boot",
	}, "\n") + "\n"
	wPicker, _ := newTestSwitcher(t, makeRunner())
	setupSDVars(wPicker)
	wPicker.stateSet("phase", "trial-failed")
	wPicker.stateSet("notice_key", "firmwareKeptLimine")
	wPicker.stateSet("loader_entry", "0002")
	wPicker.stateSet("limine_entry", "0001")
	if err := wPicker.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := wPicker.phase(); p != "trial-failed" {
		t.Fatalf("boot-menu selection must stay trial-failed, got %s", p)
	}
	if len(efiOrders) != 0 {
		t.Fatalf("boot-menu selection must not rewrite BootOrder, got %v", efiOrders)
	}

	// 3. Inactive or missing Omarchy Boot entry in BootOrder does not promote.
	for _, extra := range []string{"", "Boot0002 Omarchy Boot\n"} {
		efiTable = "BootCurrent: 0005\nBootOrder: 0002,0001\nBoot0001* Limine\nBoot0005* Boot from file\n" + extra
		wStale, _ := newTestSwitcher(t, makeRunner())
		setupSDVars(wStale)
		wStale.stateSet("phase", "trial-failed")
		wStale.stateSet("notice_key", "firmwareKeptLimine")
		wStale.stateSet("loader_entry", "0002")
		wStale.stateSet("limine_entry", "0001")
		if err := wStale.Confirm(); err != nil {
			t.Fatal(err)
		}
		if p, _ := wStale.phase(); p != "trial-failed" {
			t.Fatalf("stale/inactive entry must stay trial-failed, got %s", p)
		}
	}

	// 4. Non-firmwareKeptLimine (trialFailed), failed verify, and unreadable boot_id stay trial-failed.
	efiTable = "BootCurrent: 0002\nBootOrder: 0002,0001\nBoot0001* Limine\nBoot0002* Omarchy Boot\n"
	wOther, _ := newTestSwitcher(t, makeRunner())
	setupSDVars(wOther)
	wOther.stateSet("phase", "trial-failed")
	wOther.stateSet("notice_key", "trialFailed")
	wOther.stateSet("loader_entry", "0002")
	wOther.stateSet("limine_entry", "0001")
	if err := wOther.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := wOther.phase(); p != "trial-failed" {
		t.Fatalf("trialFailed must stay trial-failed, got %s", p)
	}

	verifyOK = false
	wBadVerify, _ := newTestSwitcher(t, makeRunner())
	setupSDVars(wBadVerify)
	wBadVerify.stateSet("phase", "trial-failed")
	wBadVerify.stateSet("notice_key", "firmwareKeptLimine")
	wBadVerify.stateSet("loader_entry", "0002")
	wBadVerify.stateSet("limine_entry", "0001")
	if err := wBadVerify.Confirm(); err != nil {
		t.Fatal(err)
	}
	if p, _ := wBadVerify.phase(); p != "trial-failed" {
		t.Fatalf("failed verify must stay trial-failed, got %s", p)
	}
	verifyOK = true

	wNoBootID, tmpNoID := newTestSwitcher(t, makeRunner())
	setupSDVars(wNoBootID)
	wNoBootID.BootIDFile = filepath.Join(tmpNoID, "no-such-boot-id")
	wNoBootID.stateSet("phase", "trial-failed")
	wNoBootID.stateSet("notice_key", "firmwareKeptLimine")
	wNoBootID.stateSet("loader_entry", "0002")
	wNoBootID.stateSet("limine_entry", "0001")
	if err := wNoBootID.Confirm(); err != nil {
		t.Fatalf("unreadable boot_id should be tolerated in recovery, got %v", err)
	}
	if p, _ := wNoBootID.phase(); p != "trial-failed" {
		t.Fatalf("unreadable boot_id must stay trial-failed, got %s", p)
	}
}
