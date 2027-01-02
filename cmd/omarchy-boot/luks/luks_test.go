package luks

import (
	"bytes"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strings"
	"syscall"
	"testing"
	"time"
)

// --- Pure unit tests: LUKS metadata, recovery key, state & parsing ---

func TestSeveralPeople(t *testing.T) {
	for raw, want := range map[string]bool{
		`{"keyslots": {"0": {}}, "tokens": {"0": {"type": "omarchy-user", "keyslots": ["0"]}}}`: true,
		// A factory reset leaves the label without its slot.
		`{"keyslots": {"0": {}}, "tokens": {"0": {"type": "omarchy-user", "keyslots": []}}}`: false,
	} {
		meta, err := ParseLUKSMetadata(raw)
		if err != nil {
			t.Fatal(err)
		}
		if got := meta.SeveralPeople(); got != want {
			t.Errorf("SeveralPeople() = %v for %s", got, raw)
		}
	}
}

func TestParseLUKSMetadata(t *testing.T) {
	raw := `{
		"keyslots": {
			"0": {"type": "luks2"},
			"1": {"type": "luks2"},
			"2": {"type": "luks2"},
			"4": {"type": "luks2"},
			"5": {"type": "luks2"}
		},
		"tokens": {
			"0": {"type": "omarchy-recovery", "keyslots": ["1"]},
			"1": {"type": "systemd-tpm2", "keyslots": ["2"], "tpm2-pcrs": [], "tpm2-pin": true},
			"2": {"type": "omarchy-tpm2", "keyslots": ["2"]},
			"3": {"type": "systemd-tpm2", "keyslots": ["4"], "tpm2-pcrs": [7], "tpm2-pin": false},
			"4": {"type": "systemd-recovery", "keyslots": ["5"]},
			"5": {"type": "omarchy-tpm2", "keyslots": []}
		}
	}`

	meta, err := ParseLUKSMetadata(raw)
	if err != nil {
		t.Fatalf("ParseLUKSMetadata failed: %v", err)
	}

	if got := meta.TPM2PinTokens(); !slices.Equal(got, []TPM2PinToken{{TokenID: "1", Slot: "2"}}) {
		t.Errorf("TPM2PinTokens = %+v, want [{1 2}]", got)
	}
	if got := meta.OmarchyTPM2Slots(); !slices.Equal(got, []string{"2"}) {
		t.Errorf("OmarchyTPM2Slots = %v, want [2]", got)
	}
	if got := meta.OmarchyTPM2TokenID(); got != "1" {
		t.Errorf("OmarchyTPM2TokenID = %q, want 1", got)
	}
	if got := meta.RecoverySlots(); !slices.Equal(got, []string{"1", "5"}) {
		t.Errorf("RecoverySlots = %v, want [1 5]", got)
	}
	if got := meta.OmarchyRecoverySlots(); !slices.Equal(got, []string{"1"}) {
		t.Errorf("OmarchyRecoverySlots = %v, want [1]", got)
	}
	if got := meta.OtherRecoverySlots(); !slices.Equal(got, []string{"5"}) {
		t.Errorf("OtherRecoverySlots = %v, want [5]", got)
	}
	if got := meta.PassphraseSlots(); !slices.Equal(got, []string{"0"}) {
		t.Errorf("PassphraseSlots = %v, want [0]", got)
	}
	if got := meta.OrphanOmarchyTokenIDs(); !slices.Equal(got, []string{"5"}) {
		t.Errorf("OrphanOmarchyTokenIDs = %v, want [5]", got)
	}
	if got := meta.FirstFreeKeyslot(); got != "3" {
		t.Errorf("FirstFreeKeyslot = %q, want 3", got)
	}
	if got := meta.TokenFirstKeyslot("1"); got != "2" {
		t.Errorf("TokenFirstKeyslot(1) = %q, want 2", got)
	}
	if !meta.HasKeyslot("0") || meta.HasKeyslot("3") {
		t.Errorf("HasKeyslot mismatch")
	}
}

func TestParseLUKSVersion(t *testing.T) {
	dump := "LUKS header information\nVersion:        2\nEpoch:          5\n"
	if got := ParseLUKSVersion(dump); got != "2" {
		t.Errorf("ParseLUKSVersion = %q, want 2", got)
	}
	if got := ParseLUKSVersion("Version:\t1\n"); got != "1" {
		t.Errorf("ParseLUKSVersion(LUKS1) = %q, want 1", got)
	}
	if got := ParseLUKSVersion("no version line"); got != "" {
		t.Errorf("ParseLUKSVersion(empty) = %q, want empty", got)
	}
}

func TestParseLsblkAncestry(t *testing.T) {
	cases := []struct {
		name    string
		input   string
		wantDev string
		wantOK  bool
	}{
		{
			name:    "direct luks root",
			input:   "/dev/mapper/root crypt btrfs\n/dev/nvme0n1p2 part crypto_LUKS\n",
			wantDev: "/dev/nvme0n1p2",
			wantOK:  true,
		},
		{
			name:    "lvm on luks",
			input:   "/dev/mapper/vg-root lvm btrfs\n/dev/mapper/cryptlvm crypt LVM2_member\n/dev/nvme0n1p6 part crypto_LUKS\n",
			wantDev: "/dev/nvme0n1p6",
			wantOK:  true,
		},
		{
			name:    "unencrypted root",
			input:   "/dev/nvme0n1p2 part btrfs\n",
			wantDev: "",
			wantOK:  true,
		},
		{
			name:    "crypt without crypto_LUKS fails closed",
			input:   "/dev/mapper/root crypt btrfs\n/dev/nvme0n1p2 part ext4\n",
			wantDev: "",
			wantOK:  false,
		},
	}

	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			dev, ok := ParseLsblkAncestry(tc.input)
			if dev != tc.wantDev || ok != tc.wantOK {
				t.Errorf("ParseLsblkAncestry = (%q, %v), want (%q, %v)", dev, ok, tc.wantDev, tc.wantOK)
			}
		})
	}
}

func TestSupportsOmarchySplashEncrypt(t *testing.T) {
	if !SupportsOmarchySplashEncrypt("") {
		t.Error("empty hooks should be allowed")
	}
	if !SupportsOmarchySplashEncrypt("base udev omarchy-splash block encrypt filesystems") {
		t.Error("omarchy-splash without sd-encrypt should be allowed")
	}
	if SupportsOmarchySplashEncrypt("base systemd omarchy-splash sd-encrypt filesystems") {
		t.Error("sd-encrypt must disqualify")
	}
	if SupportsOmarchySplashEncrypt("base udev block encrypt filesystems") {
		t.Error("missing omarchy-splash must disqualify")
	}
}

func TestGenerateRecoveryKey(t *testing.T) {
	pat := regexp.MustCompile(`^[A-Z2-9]{4}(-[A-Z2-9]{4}){5}$`)
	seen := map[string]bool{}
	for range 32 {
		rk, err := GenerateRecoveryKey()
		if err != nil {
			t.Fatalf("GenerateRecoveryKey error: %v", err)
		}
		if len(rk) != 29 || !pat.MatchString(rk) {
			t.Fatalf("invalid recovery key format: %q", rk)
		}
		if strings.ContainsAny(rk, "01IO") {
			t.Fatalf("ambiguous character in recovery key: %q", rk)
		}
		if seen[rk] {
			t.Fatalf("duplicate recovery key generated: %q", rk)
		}
		seen[rk] = true
	}
}

func TestParseTwoSecrets(t *testing.T) {
	s1, s2 := ParseTwoSecrets([]byte("first pass\n\x00second\x00ignored"))
	if s1 != "first pass\n" || s2 != "second" {
		t.Errorf("got (%q, %q), want (%q, %q)", s1, s2, "first pass\n", "second")
	}
	s1, s2 = ParseTwoSecrets([]byte("only-one\x00"))
	if s1 != "only-one" || s2 != "" {
		t.Errorf("got (%q, %q), want (%q, %q)", s1, s2, "only-one", "")
	}
	s1, s2 = ParseTwoSecrets(nil)
	if s1 != "" || s2 != "" {
		t.Errorf("got (%q, %q), want empty", s1, s2)
	}
}

func TestParseTPM2StateAndPending(t *testing.T) {
	st := TPM2State{UUID: "1111-2222", Slot: "2", DisableSlot: "0"}
	parsed, ok := ParseTPM2State(st.Format())
	if !ok || parsed != st {
		t.Fatalf("roundtrip mismatch: parsed=%+v ok=%v", parsed, ok)
	}
	if _, ok := ParseTPM2State("UUID=abc\nSLOT=notanumber\n"); ok {
		t.Error("non-numeric SLOT must be rejected")
	}
	if _, ok := ParseTPM2State("UUID=abc\nSLOT=2\nDISABLE_SLOT=bad\n"); ok {
		t.Error("non-numeric DISABLE_SLOT must be rejected")
	}

	p := ParsePendingEnrollment("DEVICE_UUID=1111-2222\nPRE_PIN_SLOTS=2 6\n")
	if p.DeviceUUID != "1111-2222" || !slices.Equal(p.PrePinSlots, []string{"2", "6"}) || p.RecoveryInProgress || len(p.PreBareSlots) != 0 {
		t.Errorf("ParsePendingEnrollment = %+v", p)
	}

	pRec := PendingEnrollment{
		DeviceUUID:         "1111-2222",
		PrePinSlots:        []string{"2"},
		PreBareSlots:       []string{"0"},
		RecoveryInProgress: true,
	}
	parsedRec := ParsePendingEnrollment(pRec.Format())
	if parsedRec.DeviceUUID != pRec.DeviceUUID ||
		!slices.Equal(parsedRec.PrePinSlots, pRec.PrePinSlots) ||
		!slices.Equal(parsedRec.PreBareSlots, pRec.PreBareSlots) ||
		!parsedRec.RecoveryInProgress {
		t.Errorf("PendingEnrollment roundtrip = %+v, want %+v", parsedRec, pRec)
	}
}

// --- Pure unit tests: Secure Boot parsing & formatting ---

func TestParseEFIVarBool(t *testing.T) {
	if got := ParseEFIVarBool([]byte{6, 0, 0, 0, 0}); got != "0" {
		t.Errorf("got %q, want 0", got)
	}
	if got := ParseEFIVarBool([]byte{6, 0, 0, 0, 1}); got != "1" {
		t.Errorf("got %q, want 1", got)
	}
	if got := ParseEFIVarBool([]byte{6, 0, 0, 0}); got != "" {
		t.Errorf("truncated 4-byte efivar got %q, want empty", got)
	}
	if got := ParseEFIVarBool(nil); got != "" {
		t.Errorf("empty efivar got %q, want empty", got)
	}
	if got := ParseEFIVarBool([]byte{6, 0, 0, 0, 2}); got != "" {
		t.Errorf("invalid bool byte got %q, want empty", got)
	}
}

func TestVendorBIOSGuidance(t *testing.T) {
	cases := []struct {
		vendor string
		want   string
	}{
		{"Dell Inc.\n", "Expert Key Management"},
		{"LENOVO\n", "Reset to Setup Mode"},
		{"ASUSTeK COMPUTER INC.\n", "Windows UEFI Mode"},
		{"Micro-Star International Co., Ltd.", "Delete All Secure Boot Variables"},
		{"Gigabyte Technology Co., Ltd.", "Reset to Setup Mode"},
		{"ASRock", "Clear Secure Boot Keys"},
		{"HP\n", "Secure Boot Configuration"},
		{"Hewlett-Packard", "Secure Boot Configuration"},
		{"Framework", "PK Options"},
		{"Unknown Corp", "Clear all Secure Boot keys (Setup Mode)"},
	}
	for _, tc := range cases {
		if got := VendorBIOSGuidance(tc.vendor); !strings.Contains(got, tc.want) {
			t.Errorf("VendorBIOSGuidance(%q) = %q, missing %q", tc.vendor, got, tc.want)
		}
	}
	if got := VendorBIOSGuidance("Framework"); !strings.Contains(got, "Restore Secure Boot to Factory Settings") || strings.Contains(got, "Keep Enforce Secure Boot enabled") {
		t.Errorf("Framework guidance mismatch: %q", got)
	}
}

func TestParseWindowsPartUUIDs(t *testing.T) {
	out := strings.Join([]string{
		`Boot0001* Windows Boot Manager	VenHw(99e275e7-75a0-4b37-a2e6-c5385e6c00cb)`,
		`Boot0002* Windows Boot Manager	HD(1,GPT,0EF67B06-AA10-4244-8F36-F9EA6BC51D10,0x800,0x82000)/\EFI\Microsoft\Boot\bootmgfw.efi`,
		`Boot0003* Omarchy Boot`,
	}, "\n")
	got := ParseWindowsPartUUIDs(out)
	want := []string{"0ef67b06-aa10-4244-8f36-f9ea6bc51d10"}
	if !slices.Equal(got, want) {
		t.Errorf("ParseWindowsPartUUIDs = %v, want %v", got, want)
	}
}

func TestFormatSecureBootStatus(t *testing.T) {
	passOut := strings.Join([]string{
		"PASS  omarchy config         secure_boot=enabled",
		"PASS  firmware secure boot   SecureBoot=1 SetupMode=0",
		"PASS  omarchy CA in db       SHA-256 9f3c1e74...",
		"PASS  ESP loader             /boot/EFI/systemd/systemd-bootx64.efi",
	}, "\n")
	formatted := FormatSecureBootStatus(passOut)
	if !strings.Contains(formatted, "omarchy config") || !strings.Contains(formatted, "omarchy CA in db") {
		t.Errorf("unexpected pass grid:\n%s", formatted)
	}
	if strings.Contains(formatted, "checks passed") {
		t.Errorf("pass grid should not print failure summary:\n%s", formatted)
	}

	failOut := strings.Join([]string{
		"PASS  omarchy config         secure_boot=enabled",
		"PASS  firmware secure boot   SecureBoot=1 SetupMode=0",
		"FAIL  IOMMU                  0/0 DMA groups",
	}, "\n")
	formattedFail := FormatSecureBootStatus(failOut)
	if !strings.Contains(formattedFail, "IOMMU") || !strings.Contains(formattedFail, "2 of 3 checks passed.") {
		t.Errorf("unexpected fail output:\n%s", formattedFail)
	}
}

func TestParsePacmanSignedKernelVer(t *testing.T) {
	infoDesc := "Name : linux-omarchy-efi-signed\nDescription : Omarchy-signed aarch64 EFI kernel image (built from linux-omarchy 7.3.6-32, linux-omarchy-dtbs 7.3-110)\n"
	if got := ParsePacmanSignedKernelVer(infoDesc); got != "7.3.6-32" {
		t.Errorf("got %q, want 7.3.6-32", got)
	}
	infoDep := "Name : linux-omarchy-efi-signed\nDescription : Signed kernel\nDepends On : foo linux-omarchy=7.4.1-1 bar\n"
	if got := ParsePacmanSignedKernelVer(infoDep); got != "7.4.1-1" {
		t.Errorf("got %q, want 7.4.1-1", got)
	}
}

func TestParseKeyValueState(t *testing.T) {
	raw := "phase=trial\nnotice_key=first\nphase=active\n"
	if got := ParseKeyValueState(raw, "phase"); got != "active" {
		t.Errorf("got %q, want active", got)
	}
	if got := ParseKeyValueState(raw, "missing"); got != "" {
		t.Errorf("got %q, want empty", got)
	}
}

// --- Stateful integration-style Go unit tests with fake runner ---

type fakeRunner struct {
	handler  func(spec cmdSpec, stdin string) cmdResult
	lookFunc func(name string, useRootPath bool) (string, error)
	calls    []string
}

func (f *fakeRunner) run(spec cmdSpec) cmdResult {
	var stdinStr string
	if spec.stdin != nil {
		b, _ := io.ReadAll(spec.stdin)
		stdinStr = string(b)
	}
	f.calls = append(f.calls, strings.TrimSpace(spec.name+" "+strings.Join(spec.args, " ")))
	res := f.handler(spec, stdinStr)
	if !spec.captureStdout && !spec.combineOutput && spec.stdout != nil && res.stdout != "" {
		io.WriteString(spec.stdout, res.stdout)
	}
	if !spec.captureStderr && !spec.combineOutput && spec.stderr != nil && res.stderr != "" {
		io.WriteString(spec.stderr, res.stderr)
	}
	return res
}

func (f *fakeRunner) lookPath(name string, useRootPath bool) (string, error) {
	if f.lookFunc != nil {
		return f.lookFunc(name, useRootPath)
	}
	return "/usr/bin/" + name, nil
}

// fakeLUKS models an in-memory LUKS2 volume for testing all tpm2App flows without shell stubs.
type fakeLUKS struct {
	version       string
	uuid          string
	unencrypted   bool
	slots         map[string]string
	tokens        map[string]LUKSToken
	tpmVerifyFail bool
	passFail      bool
	wipeFailSlot  string
	autoWipeTPM2  bool
	pinDirectHelp bool
	dispatchOut   string
	dispatchCode  int
}

func newFakeLUKS() *fakeLUKS {
	return &fakeLUKS{
		version:       "2",
		uuid:          "11111111-2222-3333-4444-555555555555",
		slots:         map[string]string{"0": "my-disk-passphrase"},
		tokens:        map[string]LUKSToken{},
		pinDirectHelp: true,
	}
}

func (fl *fakeLUKS) nextSlot() string {
	for i := range 32 {
		s := fmt.Sprintf("%d", i)
		if _, ok := fl.slots[s]; !ok {
			return s
		}
	}
	return ""
}

func (fl *fakeLUKS) nextToken() string {
	for i := range 32 {
		s := fmt.Sprintf("%d", i)
		if _, ok := fl.tokens[s]; !ok {
			return s
		}
	}
	return ""
}

func (fl *fakeLUKS) dumpJSON() string {
	var b strings.Builder
	b.WriteString(`{"keyslots":{`)
	sKeys := make([]string, 0, len(fl.slots))
	for k := range fl.slots {
		sKeys = append(sKeys, k)
	}
	slices.Sort(sKeys)
	for i, k := range sKeys {
		if i > 0 {
			b.WriteByte(',')
		}
		fmt.Fprintf(&b, `%q:{"type":"luks2"}`, k)
	}
	b.WriteString(`},"tokens":{`)
	tKeys := make([]string, 0, len(fl.tokens))
	for k := range fl.tokens {
		tKeys = append(tKeys, k)
	}
	slices.Sort(tKeys)
	for i, k := range tKeys {
		if i > 0 {
			b.WriteByte(',')
		}
		tok := fl.tokens[k]
		ks := make([]string, len(tok.Keyslots))
		for j, s := range tok.Keyslots {
			ks[j] = fmt.Sprintf("%q", s)
		}
		if tok.TPM2Pin != nil {
			fmt.Fprintf(&b, `%q:{"type":%q,"keyslots":[%s],"tpm2-pin":%v}`, k, tok.Type, strings.Join(ks, ","), *tok.TPM2Pin)
		} else {
			fmt.Fprintf(&b, `%q:{"type":%q,"keyslots":[%s]}`, k, tok.Type, strings.Join(ks, ","))
		}
	}
	b.WriteString(`}}`)
	return b.String()
}

func (fl *fakeLUKS) runner() *fakeRunner {
	return &fakeRunner{
		handler: func(spec cmdSpec, stdin string) cmdResult {
			switch filepath.Base(spec.name) {
			case "findmnt":
				return cmdResult{stdout: "/dev/mapper/root[/@]\n"}
			case "lsblk":
				if len(spec.args) >= 2 && spec.args[0] == "-dno" && spec.args[1] == "UUID" {
					return cmdResult{stdout: fl.uuid + "\n"}
				}
				if fl.unencrypted {
					return cmdResult{stdout: "/dev/nvme0n1p2 part btrfs\n"}
				}
				return cmdResult{stdout: "/dev/mapper/root crypt btrfs\n/dev/nvme0n1p2 part crypto_LUKS\n"}
			case "readlink":
				return cmdResult{stdout: spec.args[len(spec.args)-1] + "\n"}
			case "bash":
				return cmdResult{stdout: "base udev omarchy-splash block encrypt filesystems\n"}
			case "omarchy-lifecycle-dispatch":
				return cmdResult{stdout: fl.dispatchOut, code: fl.dispatchCode}
			case "systemd-cryptenroll":
				if len(spec.args) == 1 && spec.args[0] == "--help" {
					if fl.pinDirectHelp {
						return cmdResult{stdout: "  --tpm2-with-pin=BOOL|direct\n"}
					}
					return cmdResult{stdout: "  --tpm2-with-pin=BOOL\n"}
				}
				credDir := ""
				for _, kv := range spec.extraEnv {
					if v, ok := strings.CutPrefix(kv, "CREDENTIALS_DIRECTORY="); ok {
						credDir = v
					}
				}
				for _, arg := range spec.args {
					if slot, ok := strings.CutPrefix(arg, "--wipe-slot="); ok {
						if slot == fl.wipeFailSlot {
							return cmdResult{code: 1}
						}
						if _, exists := fl.slots[slot]; !exists {
							return cmdResult{code: 1, stderr: "Failed to wipe non-existent slot " + slot + ", continuing.\n"}
						}
						delete(fl.slots, slot)
						for tid, tok := range fl.tokens {
							if slices.Contains(tok.Keyslots, slot) {
								if tok.Type == omarchyTPM2TokenType || tok.Type == omarchyRecoveryTokenType {
									tok.Keyslots = nil
									fl.tokens[tid] = tok
								} else {
									delete(fl.tokens, tid)
								}
							}
						}
						return cmdResult{code: 0}
					}
				}
				unlockTPM2 := slices.Contains(spec.args, "--unlock-tpm2-device=auto")
				verifyUnlock := func() bool {
					if unlockTPM2 {
						pin, err := os.ReadFile(filepath.Join(credDir, "cryptenroll.tpm2-pin"))
						if err != nil {
							return false
						}
						for _, v := range fl.slots {
							if v == "tpm2-sealed-"+string(pin) {
								return true
							}
						}
						return false
					}
					pass, err := os.ReadFile(filepath.Join(credDir, "cryptenroll.passphrase"))
					if err != nil {
						return false
					}
					for _, v := range fl.slots {
						if v == string(pass) {
							return true
						}
					}
					return false
				}
				if slices.Contains(spec.args, "--tpm2-device=auto") {
					if !verifyUnlock() {
						return cmdResult{code: 1}
					}
					pin, err := os.ReadFile(filepath.Join(credDir, "cryptenroll.new-tpm2-pin"))
					if err != nil {
						return cmdResult{code: 1}
					}
					var oldTPMSlots []string
					if fl.autoWipeTPM2 {
						tids := make([]string, 0, len(fl.tokens))
						for tid := range fl.tokens {
							tids = append(tids, tid)
						}
						slices.Sort(tids)
						for _, tid := range tids {
							tok := fl.tokens[tid]
							if tok.Type == "systemd-tpm2" && tok.TPM2Pin != nil && *tok.TPM2Pin && len(tok.Keyslots) > 0 {
								oldTPMSlots = append(oldTPMSlots, tok.Keyslots[0])
								break
							}
						}
					}
					s := fl.nextSlot()
					t := fl.nextToken()
					fl.slots[s] = "tpm2-sealed-" + string(pin)
					pinTrue := true
					fl.tokens[t] = LUKSToken{Type: "systemd-tpm2", Keyslots: []string{s}, TPM2Pin: &pinTrue}
					for _, oldSlot := range oldTPMSlots {
						delete(fl.slots, oldSlot)
						for tid, tok := range fl.tokens {
							if slices.Contains(tok.Keyslots, oldSlot) {
								if tok.Type == omarchyTPM2TokenType || tok.Type == omarchyRecoveryTokenType {
									tok.Keyslots = nil
									fl.tokens[tid] = tok
								} else {
									delete(fl.tokens, tid)
								}
							}
						}
					}
					return cmdResult{code: 0}
				}
				if slices.Contains(spec.args, "--password") {
					if !verifyUnlock() {
						return cmdResult{code: 1}
					}
					pw, err := os.ReadFile(filepath.Join(credDir, "cryptenroll.new-passphrase"))
					if err != nil {
						return cmdResult{code: 1}
					}
					fl.slots[fl.nextSlot()] = string(pw)
					return cmdResult{code: 0}
				}
				return cmdResult{code: 1}
			case "cryptsetup":
				switch spec.args[0] {
				case "luksDump":
					if len(spec.args) >= 2 && spec.args[1] == "--dump-json-metadata" {
						if fl.version != "2" {
							return cmdResult{code: 1}
						}
						return cmdResult{stdout: fl.dumpJSON()}
					}
					return cmdResult{stdout: "Version:        " + fl.version + "\n"}
				case "open":
					tokenOnly := slices.Contains(spec.args, "--token-only")
					tokenID, tokenType, keySlot := "", "", ""
					for i := 1; i < len(spec.args); i++ {
						switch {
						case strings.HasPrefix(spec.args[i], "--token-id="):
							tokenID = strings.TrimPrefix(spec.args[i], "--token-id=")
						case spec.args[i] == "--token-type" && i+1 < len(spec.args):
							tokenType = spec.args[i+1]
						case spec.args[i] == "--key-slot" && i+1 < len(spec.args):
							keySlot = spec.args[i+1]
						}
					}
					if tokenOnly && tokenID != "" {
						if fl.tpmVerifyFail {
							return cmdResult{code: 2}
						}
						tok, ok := fl.tokens[tokenID]
						if !ok || len(tok.Keyslots) == 0 {
							return cmdResult{code: 2}
						}
						if fl.slots[tok.Keyslots[0]] == "tpm2-sealed-"+stdin {
							return cmdResult{code: 0}
						}
						return cmdResult{code: 2}
					}
					if tokenType == "passphrase-only" {
						if fl.passFail {
							return cmdResult{code: 2}
						}
						if keySlot != "" {
							if fl.slots[keySlot] == stdin {
								return cmdResult{code: 0}
							}
							return cmdResult{code: 2}
						}
						for _, v := range fl.slots {
							if v == stdin {
								return cmdResult{code: 0}
							}
						}
						return cmdResult{code: 2}
					}
					return cmdResult{code: 2}
				case "luksAddKey":
					tokenOnly := slices.Contains(spec.args, "--token-only")
					tokenID, authFile, newSlot := "", "", ""
					keyfile := spec.args[len(spec.args)-1]
					for i := 1; i < len(spec.args); i++ {
						switch {
						case strings.HasPrefix(spec.args[i], "--token-id="):
							tokenID = strings.TrimPrefix(spec.args[i], "--token-id=")
						case spec.args[i] == "--key-file" && i+1 < len(spec.args):
							authFile = spec.args[i+1]
						case spec.args[i] == "--new-key-slot" && i+1 < len(spec.args):
							newSlot = spec.args[i+1]
						}
					}
					if tokenOnly && tokenID != "" {
						tok := fl.tokens[tokenID]
						if len(tok.Keyslots) == 0 || fl.slots[tok.Keyslots[0]] != "tpm2-sealed-"+stdin {
							return cmdResult{code: 2}
						}
					} else {
						auth, err := os.ReadFile(authFile)
						if err != nil {
							return cmdResult{code: 1}
						}
						matched := false
						for _, v := range fl.slots {
							if v == string(auth) {
								matched = true
								break
							}
						}
						if !matched {
							return cmdResult{code: 2}
						}
					}
					raw, err := os.ReadFile(keyfile)
					if err != nil {
						return cmdResult{code: 1}
					}
					slot := newSlot
					if slot == "" {
						slot = fl.nextSlot()
					} else if _, exists := fl.slots[slot]; exists {
						return cmdResult{code: 1}
					}
					fl.slots[slot] = string(raw)
					return cmdResult{code: 0}
				case "token":
					if spec.args[1] == "import" {
						meta, err := ParseLUKSMetadata(`{"tokens":{"0":` + stdin + `}}`)
						if err != nil {
							return cmdResult{code: 1}
						}
						fl.tokens[fl.nextToken()] = meta.Tokens["0"]
						return cmdResult{code: 0}
					}
					if spec.args[1] == "remove" {
						for i := 2; i < len(spec.args); i++ {
							if spec.args[i] == "--token-id" && i+1 < len(spec.args) {
								delete(fl.tokens, spec.args[i+1])
							}
						}
						return cmdResult{code: 0}
					}
				}
			}
			return cmdResult{code: 1}
		},
	}
}

func setupTPM2TestApp(t *testing.T, fl *fakeLUKS) (*tpm2App, *fakeRunner, string) {
	t.Helper()
	root := t.TempDir()
	for _, dir := range []string{
		"sys/class/tpmrm",
		"dev",
		"etc/mkinitcpio.conf.d",
		"var/lib/omarchy",
		"run/lock",
		"home/alice",
		"usr/lib/cryptsetup",
	} {
		if err := os.MkdirAll(filepath.Join(root, dir), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	os.WriteFile(filepath.Join(root, "sys/class/tpmrm/tpmrm0"), nil, 0o644)
	os.WriteFile(filepath.Join(root, "etc/mkinitcpio.conf"), []byte("HOOKS=(base udev omarchy-splash block encrypt)\n"), 0o644)
	os.WriteFile(filepath.Join(root, "usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"), nil, 0o644)

	r := fl.runner()
	app := newTPM2AppWithConfig(root, 1000, "", "", r)
	return app, r, root
}

func TestTPM2EnrollVerifyRekeyDisableLifecycle(t *testing.T) {
	fl := newFakeLUKS()
	app, r, root := setupTPM2TestApp(t, fl)

	var stdout, stderr bytes.Buffer
	app.stdout = &stdout
	app.stderr = &stderr

	// Wrong passphrase exits 2 without modifying slots.
	app.stdin = strings.NewReader("wrong-pass\x00")
	if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 2 {
		t.Fatalf("wrong passphrase rc = %d, want 2", rc)
	}
	if len(fl.slots) != 1 || fl.slots["0"] != "my-disk-passphrase" {
		t.Fatalf("wrong passphrase mutated slots: %+v", fl.slots)
	}

	// Preflight reports enable mode with bare slot 0.
	stdout.Reset()
	if rc := app.run([]string{"__preflight"}); rc != 0 {
		t.Fatalf("__preflight rc = %d, stderr=%s", rc, stderr.String())
	}
	if got := stdout.String(); !strings.Contains(got, "MODE=enable\n") || !strings.Contains(got, "BARE_SLOTS=0\n") {
		t.Fatalf("unexpected __preflight output: %q", got)
	}

	// Successful enrollment creates recovery key + TPM2+PIN, stages key 0600, wipes slot 0.
	app.stdin = strings.NewReader("my-disk-passphrase\x00")
	if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 0 {
		t.Fatalf("enroll rc = %d, stderr=%s", rc, stderr.String())
	}
	if app.run([]string{"--active"}) != 0 {
		t.Fatal("expected --active to succeed after enroll")
	}
	if _, has0 := fl.slots["0"]; has0 {
		t.Fatal("keyslot 0 should have been wiped")
	}
	stagedPath := filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")
	info, err := os.Stat(stagedPath)
	if err != nil {
		t.Fatalf("staged recovery key missing: %v", err)
	}
	if info.Mode().Perm() != 0o600 {
		t.Errorf("staged recovery key mode = %o, want 0600", info.Mode().Perm())
	}
	// Ensure no secret ever leaked onto command arguments.
	for _, call := range r.calls {
		if strings.Contains(call, "my-disk-passphrase") {
			t.Fatalf("passphrase leaked into command args: %s", call)
		}
	}

	// __verify accepts valid PIN and rejects wrong PIN with exit 2.
	app.stdin = strings.NewReader("my-disk-passphrase\x00")
	if rc := app.run([]string{"__verify"}); rc != 0 {
		t.Fatalf("__verify valid rc = %d, want 0", rc)
	}
	app.stdin = strings.NewReader("nope\x00")
	if rc := app.run([]string{"__verify"}); rc != 2 {
		t.Fatalf("__verify invalid rc = %d, want 2", rc)
	}

	// __rekey rotates PIN while preserving recovery slot.
	app.stdin = strings.NewReader("my-disk-passphrase\x00new-pin\x00")
	if rc := app.run([]string{"__rekey"}); rc != 0 {
		t.Fatalf("__rekey rc = %d", rc)
	}
	app.stdin = strings.NewReader("new-pin\x00")
	if rc := app.run([]string{"__verify"}); rc != 0 {
		t.Fatalf("__verify after __rekey rc = %d", rc)
	}

	// __add_keyfile rejects symlinks and accepts regular files.
	kf := filepath.Join(root, "boot.key")
	os.WriteFile(kf, []byte("binary-key"), 0o600)
	sym := filepath.Join(root, "boot.link")
	os.Symlink(kf, sym)
	app.stdin = strings.NewReader("new-pin\x00")
	if rc := app.run([]string{"__add_keyfile", sym}); rc == 0 {
		t.Fatal("__add_keyfile must reject symlink")
	}
	app.stdin = strings.NewReader("new-pin\x00")
	if rc := app.run([]string{"__add_keyfile", kf}); rc != 0 {
		t.Fatalf("__add_keyfile regular file rc = %d", rc)
	}

	// A stale enrollment journal can name the slot now occupied by the keyfile.
	if err := app.writePending(PendingEnrollment{DeviceUUID: fl.uuid, RecoveryInProgress: true, RecoverySlot: "2"}); err != nil {
		t.Fatal(err)
	}
	app.stdin = strings.NewReader("new-pin\x00")
	if rc := app.run([]string{"disable"}); rc != 1 || fl.slots["2"] != "binary-key" || !pathExists(app.pendingFile) {
		t.Fatalf("disable should stop before retiring an unmarked slot: rc=%d, slots=%v", rc, fl.slots)
	}
	if err := os.Remove(app.pendingFile); err != nil {
		t.Fatal(err)
	}

	// Interrupted disable retry must accept its own DISABLE_SLOT even if a stale
	// enrollment journal happens to name that same slot.
	if err := app.writeState(fl.uuid, "0", "3"); err != nil {
		t.Fatal(err)
	}
	fl.slots["3"] = "new-pin"
	if err := app.writePending(PendingEnrollment{DeviceUUID: fl.uuid, PreBareSlots: []string{"2"}, RecoveryInProgress: true, RecoverySlot: "3"}); err != nil {
		t.Fatal(err)
	}

	// disable restores bare passphrase and removes Omarchy recovery + TPM2 slots + staged file.
	app.stdin = strings.NewReader("new-pin\x00")
	if rc := app.run([]string{"disable", "--clear-staged-for", "alice"}); rc != 0 {
		t.Fatalf("disable rc = %d", rc)
	}
	if app.run([]string{"--active"}) == 0 {
		t.Fatal("--active should fail after disable")
	}
	if fl.slots["3"] != "new-pin" {
		t.Errorf("restored bare slot 3 = %q, want new-pin (slots=%+v)", fl.slots["3"], fl.slots)
	}
	if fl.slots["2"] != "binary-key" {
		t.Errorf("unrelated keyfile slot 2 = %q, want binary-key", fl.slots["2"])
	}
	if _, has0 := fl.slots["0"]; has0 {
		t.Errorf("old TPM2 slot 0 should be wiped, slots=%+v", fl.slots)
	}
	if _, has1 := fl.slots["1"]; has1 {
		t.Errorf("Omarchy recovery slot 1 should be wiped, slots=%+v", fl.slots)
	}
	if pathExists(stagedPath) {
		t.Error("staged recovery key should be removed after disable")
	}
}

func TestTPM2SettleReconcileAndRotate(t *testing.T) {
	fl := newFakeLUKS()
	app, _, root := setupTPM2TestApp(t, fl)
	pinTrue := true

	// Set up an interrupted rekey: slot 1 recovery, slot 2 marked TPM2, slot 3 unmarked new TPM2, slot 6 user TPM2.
	fl.slots = map[string]string{
		"1": "K7MP-4XNR-9QWT-6VBC-2HJD-8FZY",
		"2": "tpm2-sealed-old-pin",
		"3": "tpm2-sealed-new-pin",
		"6": "user-pin",
	}
	fl.tokens = map[string]LUKSToken{
		"0": {Type: "systemd-recovery", Keyslots: []string{"1"}},
		"1": {Type: "systemd-tpm2", Keyslots: []string{"2"}, TPM2Pin: &pinTrue},
		"2": {Type: omarchyTPM2TokenType, Keyslots: []string{"2"}},
		"3": {Type: "systemd-tpm2", Keyslots: []string{"3"}, TPM2Pin: &pinTrue},
		"4": {Type: "systemd-tpm2", Keyslots: []string{"6"}, TPM2Pin: &pinTrue},
	}
	os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"),
		[]byte("DEVICE_UUID=11111111-2222-3333-4444-555555555555\nPRE_PIN_SLOTS=2 6\n"), 0o644)

	app.stdin = strings.NewReader("new-pin\x00")
	if rc := app.run([]string{"__settle"}); rc != 0 {
		t.Fatalf("__settle rc = %d, want 0", rc)
	}
	if _, has2 := fl.slots["2"]; has2 || fl.slots["3"] == "" || fl.slots["1"] == "" || fl.slots["6"] == "" {
		t.Fatalf("unexpected slots after __settle: %+v", fl.slots)
	}
	if pathExists(filepath.Join(root, "var/lib/omarchy/tpm2.pending")) {
		t.Error("tpm2.pending should be cleared by __settle")
	}

	// __rotate fails closed when no bare passphrase slots remain.
	app.stdin = strings.NewReader("other-pass\x00")
	if rc := app.run([]string{"__rotate"}); rc == 0 {
		t.Fatal("__rotate must refuse to wipe active TPM2 slot when no bare slot exists")
	}

	// __reconcile recovers state file removed by snapshot restore.
	os.Remove(filepath.Join(root, "var/lib/omarchy/tpm2"))
	if rc := app.run([]string{"__reconcile"}); rc != 0 {
		t.Fatalf("__reconcile rc = %d", rc)
	}
	if app.run([]string{"--active"}) != 0 {
		t.Fatal("__reconcile should restore active state for TPM2-only header")
	}

	// __reconcile drops stale state file when disk returned to bare passphrase.
	fl.slots = map[string]string{"0": "bare-pass"}
	fl.tokens = map[string]LUKSToken{}
	if rc := app.run([]string{"__reconcile"}); rc != 0 {
		t.Fatalf("__reconcile stale rc = %d", rc)
	}
	if app.run([]string{"--active"}) == 0 {
		t.Fatal("__reconcile should clear stale state when disk has bare passphrase only")
	}

	// __rotate succeeds cleanly when TPM2 is not active (no TPM2 token enrolled),
	// even if a leftover RECOVERY_IN_PROGRESS=1 pending file without RECOVERY_SLOT
	// exists after luksChangeKey moved the bare passphrase to a new slot, and clears
	// the stale pending file so adding another bare passphrase later doesn't block enrollment.
	fl.slots = map[string]string{"1": "rotated-bare-pass"}
	fl.tokens = map[string]LUKSToken{}
	pendingPath := filepath.Join(root, "var/lib/omarchy/tpm2.pending")
	os.WriteFile(pendingPath, []byte("DEVICE_UUID="+fl.uuid+"\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\n"), 0o644)
	app.stdin = strings.NewReader("rotated-bare-pass\x00")
	if rc := app.run([]string{"__rotate"}); rc != 0 {
		t.Fatalf("__rotate should return 0 when TPM2 is not active despite leftover RECOVERY_IN_PROGRESS=1 pending file, got %d", rc)
	}
	if fl.slots["1"] != "rotated-bare-pass" {
		t.Fatalf("__rotate must leave rotated bare slot untouched: %+v", fl.slots)
	}
	if _, err := os.Stat(pendingPath); !os.IsNotExist(err) {
		t.Fatalf("__rotate should clear stale pending file when only one bare slot remains: err=%v", err)
	}

	// Same-slot password change after power loss before luksAddKey also clears
	// the stale pending file so a subsequently added bare passphrase isn't misread
	// as an unverified pending recovery slot during future enrollment.
	fl.slots = map[string]string{"0": "changed-in-place"}
	os.WriteFile(pendingPath, []byte("DEVICE_UUID="+fl.uuid+"\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\n"), 0o644)
	app.stdin = strings.NewReader("changed-in-place\x00")
	if rc := app.run([]string{"__rotate"}); rc != 0 {
		t.Fatalf("__rotate after same-slot change rc = %d", rc)
	}
	if _, err := os.Stat(pendingPath); !os.IsNotExist(err) {
		t.Fatalf("__rotate should clear stale pending file after same-slot change: err=%v", err)
	}
	fl.slots["2"] = "second-bare-pass"
	metaAfter, err := app.luksMetadata("/dev/mapper/cryptroot")
	if err != nil {
		t.Fatalf("luksMetadata after adding bare slot: %v", err)
	}
	if rec, err := app.pendingUnmarkedRecoverySlots(fl.uuid, metaAfter); err != nil || len(rec) != 0 {
		t.Fatalf("stale pending file should not block future enrollment after adding bare passphrase: rec=%v err=%v", rec, err)
	}
}

func TestSecureBootSbctlConfJSONAndLingeringSetupMode(t *testing.T) {
	root := t.TempDir()
	os.MkdirAll(filepath.Join(root, "etc/sbctl"), 0o755)
	os.WriteFile(filepath.Join(root, "etc/sbctl/sbctl.conf"), []byte("keydir: /custom/keys\n"), 0o644)
	writeFakeEFIVar(t, root, "SecureBoot", 0)
	writeFakeEFIVar(t, root, "SetupMode", 1)
	// PK > 4 bytes while SetupMode=1 simulates firmware that stays in Setup Mode until reboot.
	os.WriteFile(filepath.Join(root, "sys/firmware/efi/efivars/PK-"+efiGlobalGUID), make([]byte, 64), 0o644)

	r := &fakeRunner{
		handler: func(spec cmdSpec, _ string) cmdResult {
			switch spec.name {
			case "systemctl":
				return cmdResult{}
			case "omarchy-boot-backend":
				return cmdResult{stdout: "systemd-boot\n"}
			case "omarchy-hw-aarch64", "omarchy-hw-match-device-tree":
				return cmdResult{code: 1}
			case "efibootmgr":
				return cmdResult{stdout: "Boot0001* Omarchy Boot\n"}
			case "gum":
				return cmdResult{code: 0}
			case "sudo":
				if len(spec.args) >= 2 && spec.args[0] == "sbctl" {
					return cmdResult{stdout: `{"keydir":"/custom/keys"}` + "\n"}
				}
				if len(spec.args) >= 2 && spec.args[0] == "test" {
					if slices.Contains(spec.args, root+"/custom/keys/PK/PK.key") {
						return cmdResult{code: 0}
					}
					return cmdResult{code: 1}
				}
				if len(spec.args) >= 2 && spec.args[0] == "omarchy-boot-secure" && spec.args[1] == "enable" {
					return cmdResult{
						stderr: "omarchy-boot-secure: firmware is still in Setup Mode after sbctl enroll-keys; PK enrollment did not complete\n",
						code:   1,
					}
				}
				if len(spec.args) >= 2 && spec.args[0] == "omarchy-boot-secure" && spec.args[1] == "status" {
					return cmdResult{
						stdout: "PASS  omarchy CA in db\nPASS  ESP loader\nPASS  ESP kernel\n",
						code:   1,
					}
				}
				return cmdResult{code: 0}
			}
			return cmdResult{code: 0}
		},
	}

	app := newSecureBootAppWithConfig(root, false, "", root, r)
	if !app.hasSbctlKeys() {
		t.Error("hasSbctlKeys should parse custom keydir from sbctl JSON config")
	}

	var out, errBuf bytes.Buffer
	app.stdout = &out
	app.stderr = &errBuf
	if rc := app.run(); rc != 0 {
		t.Fatalf("lingering SetupMode with ready boot chain should succeed, rc=%d stderr=%s", rc, errBuf.String())
	}
	if strings.Contains(errBuf.String(), "still in Setup Mode") {
		t.Errorf("lingering Setup Mode error should be filtered from stderr: %q", errBuf.String())
	}
	if !strings.Contains(out.String(), "Secure Boot is configured") {
		t.Errorf("expected configured confirmation in stdout:\n%s", out.String())
	}
}

func TestTPM2EnrollRollbackOnVerifyFailure(t *testing.T) {
	fl := newFakeLUKS()
	fl.tpmVerifyFail = true
	app, _, root := setupTPM2TestApp(t, fl)
	app.stdin = strings.NewReader("my-disk-passphrase\x00")

	if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc == 0 {
		t.Fatal("enroll should fail when live verification fails")
	}
	if len(fl.slots) != 1 || fl.slots["0"] != "my-disk-passphrase" {
		t.Errorf("rollback failed to restore slots: %+v", fl.slots)
	}
	if len(fl.tokens) != 0 {
		t.Errorf("rollback left tokens behind: %+v", fl.tokens)
	}
	if pathExists(filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")) {
		t.Error("rollback left staged recovery key behind")
	}
}

func TestTPM2RequireRootAndUsage(t *testing.T) {
	app := newTPM2AppWithConfig("", 1000, "", "", &fakeRunner{})
	var stderr bytes.Buffer
	app.stderr = &stderr

	if rc := app.run(nil); rc != 2 {
		t.Errorf("empty args rc = %d, want 2", rc)
	}
	if rc := app.run([]string{"enroll"}); rc != 1 || !strings.Contains(stderr.String(), "requires root") {
		t.Errorf("non-root enroll rc=%d stderr=%q", rc, stderr.String())
	}
}

// --- Secure Boot unit tests ---

func writeFakeEFIVar(t *testing.T, root, name string, val byte) {
	t.Helper()
	dir := filepath.Join(root, "sys/firmware/efi/efivars")
	os.MkdirAll(dir, 0o755)
	os.WriteFile(filepath.Join(dir, name+"-"+efiGlobalGUID), []byte{6, 0, 0, 0, val}, 0o644)
}

func TestSecureBootSetupModeFlow(t *testing.T) {
	root := t.TempDir()
	os.MkdirAll(filepath.Join(root, "var/lib/omarchy/boot"), 0o755)
	os.MkdirAll(filepath.Join(root, "sys/class/dmi/id"), 0o755)
	os.WriteFile(filepath.Join(root, "sys/class/dmi/id/board_vendor"), []byte("ASUSTeK COMPUTER INC.\n"), 0o644)
	writeFakeEFIVar(t, root, "SecureBoot", 0)
	writeFakeEFIVar(t, root, "SetupMode", 1)

	r := &fakeRunner{
		handler: func(spec cmdSpec, _ string) cmdResult {
			switch spec.name {
			case "systemctl":
				return cmdResult{}
			case "omarchy-boot-backend":
				return cmdResult{stdout: "systemd-boot\n"}
			case "sudo":
				if len(spec.args) >= 2 && spec.args[0] == "-n" && spec.args[1] == "true" {
					return cmdResult{code: 0}
				}
				if len(spec.args) >= 1 && spec.args[0] == "test" {
					return cmdResult{code: 1}
				}
				return cmdResult{code: 0}
			case "omarchy-hw-aarch64", "omarchy-hw-match-device-tree":
				return cmdResult{code: 1}
			case "efibootmgr":
				return cmdResult{stdout: "Boot0001* Omarchy Boot\n"}
			case "gum":
				return cmdResult{code: 0}
			case "omarchy-provision-next-boot", "omarchy-system":
				return cmdResult{code: 0}
			}
			return cmdResult{code: 1}
		},
	}

	app := newSecureBootAppWithConfig(root, false, "", root, r)
	app.pollInterval = time.Millisecond
	var out bytes.Buffer
	app.stdout = &out
	app.stderr = &out

	if rc := app.run(); rc != 0 {
		t.Fatalf("RunSecureBoot rc = %d, out=%s", rc, out.String())
	}
	if !strings.Contains(out.String(), "UEFI Setup Mode is active.") || !strings.Contains(out.String(), "Windows UEFI Mode") {
		t.Errorf("unexpected output:\n%s", out.String())
	}
	if !slices.Contains(r.calls, "sudo omarchy-boot-secure enable --yes") || !slices.Contains(r.calls, "omarchy-system reboot") {
		t.Errorf("missing expected calls: %v", r.calls)
	}
}

func TestSecureBootPromotedRetryRestartsInProcess(t *testing.T) {
	root := t.TempDir()
	stateFile := filepath.Join(root, "var/lib/omarchy/boot/state")
	os.MkdirAll(filepath.Dir(stateFile), 0o755)
	os.MkdirAll(filepath.Join(root, "proc/sys/kernel/random"), 0o755)
	os.MkdirAll(filepath.Join(root, "var/lib/pacman"), 0o755)
	os.WriteFile(filepath.Join(root, "proc/sys/kernel/random/boot_id"), []byte("boot-id-1\n"), 0o644)
	os.WriteFile(filepath.Join(root, "var/lib/pacman/db.lck"), nil, 0o644)
	os.WriteFile(stateFile, []byte("phase=promoted\ntrial_boot_id=boot-id-0\nnotice_key=finishInstallFailed\nnotice_boot=boot-id-1\n"), 0o644)

	r := &fakeRunner{
		handler: func(spec cmdSpec, _ string) cmdResult {
			switch spec.name {
			case "systemctl":
				return cmdResult{}
			case "omarchy-boot-backend":
				return cmdResult{stdout: "systemd-boot\n"}
			case "gum":
				return cmdResult{code: 0}
			case "sudo":
				if len(spec.args) >= 2 && spec.args[0] == "systemctl" && spec.args[1] == "restart" {
					os.WriteFile(stateFile, []byte("phase=active\n"), 0o644)
					return cmdResult{code: 0}
				}
				if len(spec.args) >= 2 && spec.args[0] == "omarchy-boot-secure" && spec.args[1] == "--check" {
					return cmdResult{code: 1}
				}
				return cmdResult{code: 0}
			case "omarchy-hw-aarch64":
				return cmdResult{code: 1}
			}
			return cmdResult{code: 0}
		},
	}

	app := newSecureBootAppWithConfig(root, false, "", root, r)
	app.pollInterval = time.Millisecond
	var out bytes.Buffer
	app.stdout = &out
	app.stderr = &out

	if rc := app.run(); rc != 1 {
		t.Fatalf("rc = %d, want 1 (from --check after retry)", rc)
	}
	if !strings.Contains(out.String(), "sudo rm /var/lib/pacman/db.lck") {
		t.Errorf("expected db.lck guidance in output:\n%s", out.String())
	}
	if !slices.Contains(r.calls, "sudo omarchy-boot-switch --apply") || !slices.Contains(r.calls, "sudo omarchy-boot-secure --check") {
		t.Errorf("expected apply then restart to --check, calls=%v", r.calls)
	}
}

func TestReadTwoSecretsWithoutEOF(t *testing.T) {
	pr, pw := io.Pipe()
	defer pr.Close()
	defer pw.Close()

	// Write two NUL-delimited fields in separate writes and intentionally keep pw open (no EOF).
	go func() {
		_, _ = pw.Write([]byte("first-pass\n\x00"))
		_, _ = pw.Write([]byte("second-pin\x00"))
	}()

	type res struct{ s1, s2 string }
	done := make(chan res, 1)
	go func() {
		s1, s2 := ReadTwoSecrets(pr)
		done <- res{s1, s2}
	}()

	select {
	case got := <-done:
		if got.s1 != "first-pass\n" || got.s2 != "second-pin" {
			t.Fatalf("ReadTwoSecrets = (%q, %q), want (%q, %q)", got.s1, got.s2, "first-pass\n", "second-pin")
		}
	case <-time.After(2 * time.Second):
		t.Fatal("ReadTwoSecrets blocked waiting for EOF after two NUL-delimited fields")
	}

	if s1, s2 := ReadTwoSecrets(nil); s1 != "" || s2 != "" {
		t.Errorf("ReadTwoSecrets(nil) = (%q, %q), want empty", s1, s2)
	}
	if s1, s2 := ReadTwoSecrets(strings.NewReader("only-no-nul")); s1 != "only-no-nul" || s2 != "" {
		t.Errorf("ReadTwoSecrets(no-nul) = (%q, %q), want (%q, %q)", s1, s2, "only-no-nul", "")
	}
}

func TestResolveMkinitcpioHooksExcludesDotfiles(t *testing.T) {
	root := t.TempDir()
	confDir := filepath.Join(root, "etc/mkinitcpio.conf.d")
	if err := os.MkdirAll(confDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(root, "etc/mkinitcpio.conf"),
		[]byte("HOOKS=(base udev omarchy-splash block encrypt filesystems)\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	// Hidden dotfile backup containing sd-encrypt must be ignored.
	if err := os.WriteFile(filepath.Join(confDir, ".99-sd-encrypt.conf"),
		[]byte("HOOKS=(base systemd sd-encrypt filesystems)\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(confDir, "10-visible.conf"),
		[]byte("HOOKS=(base udev omarchy-splash block encrypt)\n"), 0o644); err != nil {
		t.Fatal(err)
	}

	var bashArgs []string
	r := &fakeRunner{
		handler: func(spec cmdSpec, _ string) cmdResult {
			if spec.name == "bash" {
				bashArgs = append([]string(nil), spec.args...)
			}
			return cmdResult{stdout: "base udev omarchy-splash block encrypt\n"}
		},
	}
	app := newTPM2AppWithConfig(root, 1000, "", "", r)
	_ = app.resolveMkinitcpioHooks()

	for _, arg := range bashArgs {
		if strings.Contains(arg, ".99-sd-encrypt.conf") {
			t.Fatalf("hidden dotfile was passed to bash: %v", bashArgs)
		}
	}
	if !slices.Contains(bashArgs, filepath.Join(confDir, "10-visible.conf")) {
		t.Fatalf("visible drop-in missing from bash args: %v", bashArgs)
	}

	// Also verify end-to-end with real bash execution.
	realApp := newTPM2AppWithConfig(root, 1000, "", "", osRunner{})
	if !realApp.supportsOmarchySplashEncrypt() {
		t.Fatal("supportsOmarchySplashEncrypt returned false; hidden dotfile .99-sd-encrypt.conf leaked into hooks")
	}
}

func TestTPM2RecoveryKeyRequiresDeliveryDestination(t *testing.T) {
	t.Run("plain enroll without existing recovery slot refuses", func(t *testing.T) {
		fl := newFakeLUKS()
		app, _, root := setupTPM2TestApp(t, fl)
		var stderr bytes.Buffer
		app.stderr = &stderr
		app.stdin = strings.NewReader("my-disk-passphrase\x00")

		if rc := app.run([]string{"enroll"}); rc != 1 {
			t.Fatalf("plain enroll rc = %d, want 1", rc)
		}
		if !strings.Contains(stderr.String(), "--stage-for") {
			t.Errorf("expected --stage-for error on stderr, got %q", stderr.String())
		}
		if len(fl.slots) != 1 || fl.slots["0"] != "my-disk-passphrase" {
			t.Fatalf("plain enroll mutated slots: %+v", fl.slots)
		}
		if len(fl.tokens) != 0 {
			t.Fatalf("plain enroll created tokens: %+v", fl.tokens)
		}
		if pathExists(filepath.Join(root, "var/lib/omarchy/tpm2.pending")) {
			t.Fatal("plain enroll should not leave pending journal")
		}
	})

	t.Run("empty stage-for is rejected as usage error", func(t *testing.T) {
		fl := newFakeLUKS()
		app, _, _ := setupTPM2TestApp(t, fl)
		if rc := app.run([]string{"enroll", "--stage-for", ""}); rc != 2 {
			t.Fatalf("enroll --stage-for '' rc = %d, want 2", rc)
		}
	})

	t.Run("staging failure rolls back recovery slot and preserves passphrase", func(t *testing.T) {
		fl := newFakeLUKS()
		app, _, root := setupTPM2TestApp(t, fl)
		// Block writing staged recovery key by placing a regular file where the state dir goes.
		blocker := filepath.Join(root, "home/alice/.local")
		if err := os.WriteFile(blocker, []byte("not-a-dir"), 0o600); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("my-disk-passphrase\x00")

		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("enroll with failed staging rc = %d, want 1", rc)
		}
		if len(fl.slots) != 1 || fl.slots["0"] != "my-disk-passphrase" {
			t.Fatalf("failed staging did not roll back recovery slot / keep passphrase: %+v", fl.slots)
		}
		if len(fl.tokens) != 0 {
			t.Fatalf("failed staging left tokens: %+v", fl.tokens)
		}
	})

	t.Run("plain enroll succeeds when recovery slot already exists", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["4"] = "K7MP-4XNR-9QWT-6VBC-2HJD-8FZY"
		fl.tokens["9"] = LUKSToken{Type: "systemd-recovery", Keyslots: []string{"4"}}
		app, _, _ := setupTPM2TestApp(t, fl)
		app.stdin = strings.NewReader("my-disk-passphrase\x00")

		if rc := app.run([]string{"enroll"}); rc != 0 {
			t.Fatalf("plain enroll with existing recovery slot rc = %d, want 0", rc)
		}
		if _, has0 := fl.slots["0"]; has0 {
			t.Fatalf("slot 0 should be wiped after enrollment: %+v", fl.slots)
		}
		if fl.slots["4"] == "" {
			t.Fatalf("existing recovery slot 4 should be preserved: %+v", fl.slots)
		}
	})
}

func TestTPM2AmbiguousNewSlotRefusalAndPendingRetained(t *testing.T) {
	t.Run("ambiguous new TPM2 PIN slots refuse and retain pending journal", func(t *testing.T) {
		fl := newFakeLUKS()
		app, baseRunner, root := setupTPM2TestApp(t, fl)
		var stderr bytes.Buffer
		app.stderr = &stderr

		origHandler := baseRunner.handler
		baseRunner.handler = func(spec cmdSpec, stdin string) cmdResult {
			res := origHandler(spec, stdin)
			if filepath.Base(spec.name) == "systemd-cryptenroll" && slices.Contains(spec.args, "--tpm2-device=auto") && res.code == 0 {
				// Simulate a concurrent process adding a second unmarked TPM2 PIN slot.
				s := fl.nextSlot()
				tokID := fl.nextToken()
				fl.slots[s] = "tpm2-sealed-other"
				pinTrue := true
				fl.tokens[tokID] = LUKSToken{Type: "systemd-tpm2", Keyslots: []string{s}, TPM2Pin: &pinTrue}
			}
			return res
		}

		app.stdin = strings.NewReader("my-disk-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("ambiguous TPM2 enroll rc = %d, want 1", rc)
		}
		if !strings.Contains(stderr.String(), "Multiple new TPM2 PIN slots") {
			t.Errorf("expected ambiguity error on stderr, got %q", stderr.String())
		}
		// Original passphrase intact; recovery slot 1 rolled back; neither ambiguous TPM2 slot (2, 3) guessed/wiped.
		if fl.slots["0"] != "my-disk-passphrase" {
			t.Fatalf("keyslot 0 was disturbed: %+v", fl.slots)
		}
		if _, has1 := fl.slots["1"]; has1 {
			t.Fatalf("known recovery slot 1 should be rolled back: %+v", fl.slots)
		}
		if fl.slots["2"] == "" || fl.slots["3"] == "" {
			t.Fatalf("ambiguous TPM2 slots 2 and 3 must not be guessed/wiped: %+v", fl.slots)
		}
		if pathExists(filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")) {
			t.Error("staged recovery key should be cleared when recovery slot was cleanly wiped")
		}
		if !pathExists(filepath.Join(root, "var/lib/omarchy/tpm2.pending")) {
			t.Fatal("tpm2.pending MUST be retained when rollback slot ownership is ambiguous")
		}
	})

	t.Run("ambiguous new bare recovery slots refuse without guessing and retain pending journal", func(t *testing.T) {
		fl := newFakeLUKS()
		app, baseRunner, root := setupTPM2TestApp(t, fl)
		var stderr bytes.Buffer
		app.stderr = &stderr

		pendingExistedBeforeAdd := false
		pendingPath := filepath.Join(root, "var/lib/omarchy/tpm2.pending")
		origHandler := baseRunner.handler
		baseRunner.handler = func(spec cmdSpec, stdin string) cmdResult {
			if filepath.Base(spec.name) == "cryptsetup" && len(spec.args) > 0 && spec.args[0] == "luksAddKey" {
				pendingExistedBeforeAdd = pathExists(pendingPath)
			}
			res := origHandler(spec, stdin)
			if filepath.Base(spec.name) == "cryptsetup" && len(spec.args) > 0 && spec.args[0] == "luksAddKey" && res.code == 0 {
				// Simulate a second concurrent bare keyslot appearing alongside the recovery key.
				fl.slots[fl.nextSlot()] = "concurrent-bare-slot"
			}
			return res
		}

		app.stdin = strings.NewReader("my-disk-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("ambiguous recovery enroll rc = %d, want 1", rc)
		}
		if !pendingExistedBeforeAdd {
			t.Fatal("tpm2.pending MUST be persisted BEFORE cryptsetup luksAddKey runs")
		}
		if !strings.Contains(stderr.String(), "Multiple new bare keyslots") {
			t.Errorf("expected bare slot ambiguity error on stderr, got %q", stderr.String())
		}
		if fl.slots["0"] != "my-disk-passphrase" || fl.slots["1"] == "" || fl.slots["2"] == "" {
			t.Fatalf("ambiguous bare slots must not be guessed/wiped: %+v", fl.slots)
		}
		if pathExists(filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")) {
			t.Error("recovery key must not be staged when slot ownership is ambiguous")
		}
		rawPending, err := os.ReadFile(pendingPath)
		if err != nil {
			t.Fatalf("tpm2.pending MUST be retained when bare recovery slot ownership is ambiguous: %v", err)
		}
		parsedPending := ParsePendingEnrollment(string(rawPending))
		if !parsedPending.RecoveryInProgress || !slices.Equal(parsedPending.PreBareSlots, []string{"0"}) {
			t.Fatalf("unexpected pending recovery journal contents: %+v (%q)", parsedPending, string(rawPending))
		}

		// A subsequent enroll attempt must detect the ambiguous pending bare slots and refuse safely.
		stderr.Reset()
		app.stdin = strings.NewReader("my-disk-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("retry with ambiguous pending recovery slots rc = %d, want 1", rc)
		}
		if !strings.Contains(stderr.String(), "Multiple unmarked bare keyslots") {
			t.Errorf("expected pending recovery ambiguity error on retry, got %q", stderr.String())
		}
	})

	t.Run("early recovery rollback wipe failure retains pending journal and staged key", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.wipeFailSlot = "1"
		app, baseRunner, root := setupTPM2TestApp(t, fl)

		origHandler := baseRunner.handler
		baseRunner.handler = func(spec cmdSpec, stdin string) cmdResult {
			// Fail marking the recovery token so rollback runs BEFORE Step 2 (TPM2 enroll).
			if filepath.Base(spec.name) == "cryptsetup" &&
				len(spec.args) >= 2 && spec.args[0] == "token" && spec.args[1] == "import" &&
				strings.Contains(stdin, omarchyRecoveryTokenType) {
				return cmdResult{code: 1}
			}
			return origHandler(spec, stdin)
		}

		app.stdin = strings.NewReader("my-disk-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("enroll rc = %d, want 1", rc)
		}
		pendingPath := filepath.Join(root, "var/lib/omarchy/tpm2.pending")
		if !pathExists(pendingPath) {
			t.Fatal("tpm2.pending MUST be retained when early recovery rollback wipe fails")
		}
		if !pathExists(filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")) {
			t.Fatal("staged recovery key must be retained when recovery slot wipe fails")
		}

		// Because slot 1 is unmarked, retry cannot prove ownership and refuses to wipe it automatically.
		fl.wipeFailSlot = ""
		baseRunner.handler = origHandler
		app.stdin = strings.NewReader("my-disk-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("retry with unmarked recovery slot rc = %d, want 1", rc)
		}
		if !pathExists(pendingPath) || fl.slots["1"] == "" {
			t.Fatalf("retry must preserve unmarked slot 1 and tpm2.pending: slots=%+v", fl.slots)
		}
	})

	t.Run("rollback wipe failure retains pending journal and staged key", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.tpmVerifyFail = true
		fl.wipeFailSlot = "1" // recovery slot wipe fails during rollback
		app, _, root := setupTPM2TestApp(t, fl)
		app.stdin = strings.NewReader("my-disk-passphrase\x00")

		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("enroll rc = %d, want 1", rc)
		}
		if fl.slots["0"] != "my-disk-passphrase" {
			t.Fatalf("keyslot 0 must stay intact: %+v", fl.slots)
		}
		if _, has2 := fl.slots["2"]; has2 {
			t.Fatalf("new TPM2 slot 2 should be wiped during rollback: %+v", fl.slots)
		}
		if fl.slots["1"] == "" {
			t.Fatalf("recovery slot 1 wipe was simulated to fail: %+v", fl.slots)
		}
		if !pathExists(filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")) {
			t.Fatal("staged recovery key must be retained if its recovery slot could not be wiped")
		}
		if !pathExists(filepath.Join(root, "var/lib/omarchy/tpm2.pending")) {
			t.Fatal("tpm2.pending MUST be retained when rollback cleanup fails")
		}
	})

	t.Run("unrecorded recovery slot does not wipe admin-added bare passphrase slot on retry", func(t *testing.T) {
		fl := newFakeLUKS()
		// Simulate power loss after writing RECOVERY_IN_PROGRESS=1 (no RECOVERY_SLOT),
		// followed by an administrator adding a new bare passphrase in slot 1.
		fl.slots["1"] = "admin-added-passphrase"
		app, _, root := setupTPM2TestApp(t, fl)
		var stderr bytes.Buffer
		app.stderr = &stderr

		pendingPath := filepath.Join(root, "var/lib/omarchy/tpm2.pending")
		os.MkdirAll(filepath.Dir(pendingPath), 0o755)
		os.WriteFile(pendingPath, []byte("DEVICE_UUID="+fl.uuid+"\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\n"), 0o644)

		app.stdin = strings.NewReader("admin-added-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("retry with unverified bare slot rc = %d, want 1", rc)
		}
		if fl.slots["1"] != "admin-added-passphrase" {
			t.Fatalf("admin-added bare slot 1 must NOT be wiped: %+v", fl.slots)
		}
		if !strings.Contains(stderr.String(), "without a recorded RECOVERY_SLOT") {
			t.Errorf("expected unrecorded RECOVERY_SLOT warning on stderr, got %q", stderr.String())
		}
		if !pathExists(pendingPath) {
			t.Error("tpm2.pending should remain intact for admin inspection")
		}
	})

	t.Run("recorded recovery slot matching caller passphrase is never wiped on retry", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["1"] = "caller-passphrase"
		app, _, root := setupTPM2TestApp(t, fl)
		var stderr bytes.Buffer
		app.stderr = &stderr

		pendingPath := filepath.Join(root, "var/lib/omarchy/tpm2.pending")
		os.MkdirAll(filepath.Dir(pendingPath), 0o755)
		os.WriteFile(pendingPath, []byte("DEVICE_UUID="+fl.uuid+"\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\nRECOVERY_SLOT=1\n"), 0o644)

		app.stdin = strings.NewReader("caller-passphrase\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 1 {
			t.Fatalf("retry where caller passphrase unlocks RECOVERY_SLOT rc = %d, want 1", rc)
		}
		if fl.slots["1"] != "caller-passphrase" {
			t.Fatalf("slot unlocked by caller passphrase must NOT be wiped: %+v", fl.slots)
		}
		if !strings.Contains(stderr.String(), "Cannot confirm ownership of unmarked recovery keyslot 1") {
			t.Errorf("expected uncertain-ownership refusal on stderr, got %q", stderr.String())
		}
	})
}

func TestTPM2EnrollSignalInterruptions(t *testing.T) {
	type interruptCase struct {
		name              string
		trigger           func(spec cmdSpec, stdin string) bool
		wantRolledBack    bool
		wantPendingExists bool
		wantSlot0Exists   bool
	}

	cases := []interruptCase{
		{
			name: "before_recovery_key_add",
			trigger: func(spec cmdSpec, _ string) bool {
				return filepath.Base(spec.name) == "cryptsetup" &&
					len(spec.args) > 0 && spec.args[0] == "open" &&
					slices.Contains(spec.args, "passphrase-only")
			},
			wantRolledBack:    true,
			wantPendingExists: false,
			wantSlot0Exists:   true,
		},
		{
			name: "after_recovery_key_add",
			trigger: func(spec cmdSpec, _ string) bool {
				return filepath.Base(spec.name) == "cryptsetup" &&
					len(spec.args) > 0 && spec.args[0] == "luksAddKey"
			},
			wantRolledBack:    true,
			wantPendingExists: false,
			wantSlot0Exists:   true,
		},
		{
			name: "after_recovery_token_mark",
			trigger: func(spec cmdSpec, stdin string) bool {
				return filepath.Base(spec.name) == "cryptsetup" &&
					len(spec.args) >= 2 && spec.args[0] == "token" && spec.args[1] == "import" &&
					strings.Contains(stdin, omarchyRecoveryTokenType)
			},
			wantRolledBack:    true,
			wantPendingExists: false,
			wantSlot0Exists:   true,
		},
		{
			name: "after_tpm2_slot_enroll",
			trigger: func(spec cmdSpec, _ string) bool {
				return filepath.Base(spec.name) == "systemd-cryptenroll" &&
					slices.Contains(spec.args, "--tpm2-device=auto")
			},
			wantRolledBack:    true,
			wantPendingExists: false,
			wantSlot0Exists:   true,
		},
		{
			name: "after_tpm2_token_mark",
			trigger: func(spec cmdSpec, stdin string) bool {
				return filepath.Base(spec.name) == "cryptsetup" &&
					len(spec.args) >= 2 && spec.args[0] == "token" && spec.args[1] == "import" &&
					strings.Contains(stdin, omarchyTPM2TokenType)
			},
			wantRolledBack:    true,
			wantPendingExists: false,
			wantSlot0Exists:   true,
		},
		{
			name: "immediately_after_pin_verification",
			trigger: func(spec cmdSpec, _ string) bool {
				return filepath.Base(spec.name) == "cryptsetup" &&
					len(spec.args) > 0 && spec.args[0] == "open" &&
					slices.Contains(spec.args, "--token-only")
			},
			wantRolledBack:    true,
			wantPendingExists: false,
			wantSlot0Exists:   true,
		},
		{
			name: "after_disarm_during_bare_slot_wipe",
			trigger: func(spec cmdSpec, _ string) bool {
				return filepath.Base(spec.name) == "systemd-cryptenroll" &&
					slices.Contains(spec.args, "--wipe-slot=0")
			},
			wantRolledBack:    false,
			wantPendingExists: true,
			wantSlot0Exists:   false,
		},
	}

	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			fl := newFakeLUKS()
			app, baseRunner, root := setupTPM2TestApp(t, fl)
			sigCh := make(chan os.Signal, 1)
			app.signalCh = sigCh

			fired := false
			origHandler := baseRunner.handler
			baseRunner.handler = func(spec cmdSpec, stdin string) cmdResult {
				res := origHandler(spec, stdin)
				if !fired && tc.trigger(spec, stdin) {
					fired = true
					sigCh <- syscall.SIGTERM
				}
				return res
			}

			app.stdin = strings.NewReader("my-disk-passphrase\x00")
			rc := app.run([]string{"enroll", "--stage-for", "alice"})
			if !fired {
				t.Fatalf("signal trigger never fired for %s", tc.name)
			}
			if wantRC := 128 + int(syscall.SIGTERM); rc != wantRC {
				t.Fatalf("rc = %d, want %d", rc, wantRC)
			}

			stagedPath := filepath.Join(root, "home/alice/.local/state/omarchy/disk-recovery-key")
			pendingPath := filepath.Join(root, "var/lib/omarchy/tpm2.pending")

			if tc.wantRolledBack {
				if len(fl.slots) != 1 || fl.slots["0"] != "my-disk-passphrase" {
					t.Errorf("expected full rollback to slot 0 only, got slots=%+v", fl.slots)
				}
				if len(fl.tokens) != 0 {
					t.Errorf("expected all tokens rolled back, got tokens=%+v", fl.tokens)
				}
				if pathExists(stagedPath) {
					t.Error("expected staged recovery key to be removed on rollback")
				}
			} else {
				// After rollback disarm, the verified new TPM2 slot + recovery slot + staged RK MUST remain intact.
				if fl.slots["1"] == "" || fl.slots["2"] == "" {
					t.Errorf("disarmed enrollment must not roll back verified slots, got slots=%+v", fl.slots)
				}
				if !pathExists(stagedPath) {
					t.Error("disarmed enrollment must preserve staged recovery key")
				}
			}

			_, hasSlot0 := fl.slots["0"]
			if hasSlot0 != tc.wantSlot0Exists {
				t.Errorf("slot 0 exists = %v, want %v (slots=%+v)", hasSlot0, tc.wantSlot0Exists, fl.slots)
			}
			if gotPending := pathExists(pendingPath); gotPending != tc.wantPendingExists {
				t.Errorf("tpm2.pending exists = %v, want %v", gotPending, tc.wantPendingExists)
			}
		})
	}
}

func TestSecureBootQueueReportErrorPropagation(t *testing.T) {
	t.Run("omarchy-boot-switch --yes failure propagates without reopen promise", func(t *testing.T) {
		root := t.TempDir()
		r := &fakeRunner{
			handler: func(spec cmdSpec, _ string) cmdResult {
				switch spec.name {
				case "systemctl":
					return cmdResult{}
				case "omarchy-boot-backend":
					return cmdResult{stdout: "limine\n"}
				case "omarchy-hw-aarch64":
					return cmdResult{code: 1}
				case "omarchy-boot-secure":
					return cmdResult{code: 0}
				case "gum":
					return cmdResult{code: 0}
				case "omarchy-boot-switch":
					if slices.Contains(spec.args, "--yes") {
						return cmdResult{code: 1}
					}
					return cmdResult{code: 0}
				}
				return cmdResult{code: 0}
			},
		}

		app := newSecureBootAppWithConfig(root, false, "", root, r)
		var out bytes.Buffer
		app.stdout = &out
		app.stderr = &out

		if rc := app.run(); rc != 1 {
			t.Fatalf("rc = %d, want 1", rc)
		}
		if strings.Contains(out.String(), "This setup reopens after the reboot") {
			t.Errorf("must not promise setup reopens when omarchy-boot-switch --yes failed:\n%s", out.String())
		}
		if slices.Contains(r.calls, "omarchy-system reboot") {
			t.Errorf("must not reboot after omarchy-boot-switch --yes failure: calls=%v", r.calls)
		}
	})

	t.Run("offerReboot propagates queueResume failure without reopen promise", func(t *testing.T) {
		root := t.TempDir()
		stateFile := filepath.Join(root, "var/lib/omarchy/boot/state")
		os.MkdirAll(filepath.Dir(stateFile), 0o755)
		os.WriteFile(stateFile, []byte("phase=trial\n"), 0o644)

		r := &fakeRunner{
			handler: func(spec cmdSpec, _ string) cmdResult {
				switch spec.name {
				case "systemctl":
					return cmdResult{}
				case "omarchy-provision-next-boot":
					return cmdResult{code: 1}
				}
				return cmdResult{code: 0}
			},
		}

		app := newSecureBootAppWithConfig(root, false, "", root, r)
		var out bytes.Buffer
		app.stdout = &out
		app.stderr = &out

		if rc := app.run(); rc != 1 {
			t.Fatalf("rc = %d, want 1", rc)
		}
		if strings.Contains(out.String(), "This setup reopens afterwards.") {
			t.Errorf("must not promise setup reopens when queueResume failed:\n%s", out.String())
		}
		if slices.Contains(r.calls, "omarchy-system reboot") {
			t.Errorf("must not reboot after queueResume failure: calls=%v", r.calls)
		}
	})
}

func TestWriteAtomicFileSyncAndPermissions(t *testing.T) {
	dir := t.TempDir()
	dst := filepath.Join(dir, "sub", "secret")
	if err := writeAtomicFile(dst, 0o600, []byte("first\n")); err != nil {
		t.Fatalf("writeAtomicFile failed: %v", err)
	}
	if err := writeAtomicFile(dst, 0o600, []byte("second\n")); err != nil {
		t.Fatalf("writeAtomicFile overwrite failed: %v", err)
	}
	info, err := os.Stat(dst)
	if err != nil {
		t.Fatal(err)
	}
	if info.Mode().Perm() != 0o600 {
		t.Errorf("mode = %o, want 0600", info.Mode().Perm())
	}
	got, err := os.ReadFile(dst)
	if err != nil || string(got) != "second\n" {
		t.Fatalf("content = %q err=%v, want second\\n", got, err)
	}
	entries, err := os.ReadDir(filepath.Dir(dst))
	if err != nil || len(entries) != 1 {
		t.Fatalf("unexpected temp files left behind: %v (err=%v)", entries, err)
	}
}

func TestInterruptedRekeyMarker(t *testing.T) {
	fl := newFakeLUKS()
	app, runner, _ := setupTPM2TestApp(t, fl)
	app.stdin = strings.NewReader("my-disk-passphrase\x00")
	if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 0 {
		t.Fatalf("enroll failed: %d", rc)
	}
	app.signalCh = make(chan os.Signal, 1)
	run := runner.handler
	runner.handler = func(spec cmdSpec, stdin string) cmdResult {
		res := run(spec, stdin)
		if filepath.Base(spec.name) == "cryptsetup" && spec.args[0] == "token" && spec.args[1] == "import" && strings.Contains(stdin, omarchyTPM2TokenType) {
			app.signalCh <- syscall.SIGTERM
		}
		return res
	}
	app.stdin = strings.NewReader("my-disk-passphrase\x00replacement\x00")
	if rc := app.run([]string{"__rekey"}); rc != 128+int(syscall.SIGTERM) {
		t.Fatalf("interrupted rekey returned %d", rc)
	}
	after, err := ParseLUKSMetadata(fl.dumpJSON())
	if err != nil {
		t.Fatal(err)
	}
	if !slices.Equal(after.OmarchyTPM2Slots(), []string{"2"}) {
		t.Fatalf("expected only the original TPM2 slot after interruption, got %v", after.OmarchyTPM2Slots())
	}
}

func TestFailedRekeyWithUnreadableRollbackMetadata(t *testing.T) {
	fl := newFakeLUKS()
	app, runner, _ := setupTPM2TestApp(t, fl)
	app.stdin = strings.NewReader("my-disk-passphrase\x00")
	if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 0 {
		t.Fatalf("enroll failed: %d", rc)
	}
	before, err := ParseLUKSMetadata(fl.dumpJSON())
	if err != nil {
		t.Fatal(err)
	}
	run := runner.handler
	failedVerify := false
	runner.handler = func(spec cmdSpec, stdin string) cmdResult {
		if filepath.Base(spec.name) == "cryptsetup" {
			if spec.args[0] == "open" && stdin == "replacement" {
				failedVerify = true
				return cmdResult{code: 2}
			}
			if failedVerify && spec.args[0] == "luksDump" {
				return cmdResult{code: 1}
			}
		}
		return run(spec, stdin)
	}
	app.stdin = strings.NewReader("my-disk-passphrase\x00replacement\x00")
	if rc := app.run([]string{"__rekey"}); rc == 0 || !failedVerify {
		t.Fatalf("expected a failed replacement verification, rc=%d", rc)
	}
	after, err := ParseLUKSMetadata(fl.dumpJSON())
	if err != nil {
		t.Fatal(err)
	}
	if !slices.Equal(after.OmarchyTPM2Slots(), before.OmarchyTPM2Slots()) {
		t.Fatalf("early boot can select the failed replacement: %v", after.OmarchyTPM2Slots())
	}
}

func TestTPM2RekeyAutoWipeAndRollbackPreservation(t *testing.T) {
	fl := newFakeLUKS()
	fl.autoWipeTPM2 = true
	app, _, root := setupTPM2TestApp(t, fl)
	var stderr bytes.Buffer
	app.stderr = &stderr

	app.stdin = strings.NewReader("my-disk-passphrase\x00")
	if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc != 0 {
		t.Fatalf("enroll rc = %d, stderr=%s", rc, stderr.String())
	}

	app.stdin = strings.NewReader("my-disk-passphrase\x00rotated-pin\x00")
	if rc := app.run([]string{"__rekey"}); rc != 0 {
		t.Fatalf("__rekey under systemd-cryptenroll auto-wipe rc = %d, stderr=%s", rc, stderr.String())
	}
	if _, err := os.Stat(filepath.Join(root, "var/lib/omarchy/tpm2.pending")); !os.IsNotExist(err) {
		t.Fatalf("expected tpm2.pending removed after auto-wipe __rekey, err=%v", err)
	}
	app.stdin = strings.NewReader("rotated-pin\x00")
	if rc := app.run([]string{"__verify"}); rc != 0 {
		t.Fatalf("__verify should accept rotated-pin, got rc=%d", rc)
	}

	// Verification failure after systemd-cryptenroll already auto-wiped the prior slot
	// must NOT wipe the sole remaining TPM2 slot and must retain tpm2.pending for __settle.
	fl.tpmVerifyFail = true
	app.stdin = strings.NewReader("rotated-pin\x00third-pin\x00")
	if rc := app.run([]string{"__rekey"}); rc == 0 {
		t.Fatalf("expected __rekey failure when live verify fails")
	}
	fl.tpmVerifyFail = false
	meta, err := ParseLUKSMetadata(fl.dumpJSON())
	if err != nil {
		t.Fatal(err)
	}
	if len(meta.TPM2PinTokens()) != 1 {
		t.Fatalf("expected sole remaining TPM2 slot preserved after auto-wipe rollback, got %+v", meta.TPM2PinTokens())
	}
	if meta.OmarchyTPM2TokenID() == "" {
		t.Fatalf("preserved replacement TPM2 slot must carry omarchy-tpm2 marker for early-boot unlock")
	}
	if _, err := os.Stat(filepath.Join(root, "var/lib/omarchy/tpm2.pending")); err != nil {
		t.Fatalf("expected tpm2.pending retained after auto-wipe rollback: %v", err)
	}
	app.stdin = strings.NewReader("third-pin\x00")
	if rc := app.run([]string{"__settle"}); rc != 0 {
		t.Fatalf("__settle failed after auto-wipe rollback: rc=%d stderr=%s", rc, stderr.String())
	}
	app.stdin = strings.NewReader("third-pin\x00")
	if rc := app.run([]string{"__verify"}); rc != 0 {
		t.Fatalf("__verify should accept third-pin after __settle, got rc=%d", rc)
	}
}

func TestTPM2RotateCleansStep2PendingAndPreservesUserSlots(t *testing.T) {
	t.Run("step1 interrupted recovery slot is NOT wiped by __rotate without TPM2 active", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["1"] = "newly-changed-user-passphrase"
		app, _, root := setupTPM2TestApp(t, fl)
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\nRECOVERY_SLOT=1\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o644); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("newly-changed-user-passphrase\x00")
		if rc := app.run([]string{"__rotate"}); rc != 0 {
			t.Fatalf("__rotate failed: rc=%d", rc)
		}
		if _, exists := fl.slots["1"]; !exists {
			t.Fatalf("__rotate must not wipe bare slot 1 when TPM2 is inactive")
		}
	})

	t.Run("leftover TPM slot and reused recovery slot", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["1"] = "changed-passphrase"
		fl.slots["2"] = "tpm2-sealed-old-pin"
		fl.tokens["0"] = LUKSToken{Type: omarchyTPM2TokenType, Keyslots: []string{"2"}}
		app, _, root := setupTPM2TestApp(t, fl)
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=2\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\nRECOVERY_SLOT=1\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o600); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("changed-passphrase\x00")
		if rc := app.run([]string{"__rotate"}); rc != 0 || fl.slots["1"] != "changed-passphrase" || fl.slots["2"] != "" {
			t.Fatalf("rotation must keep the new passphrase and retire the old TPM slot (rc=%d)", rc)
		}
	})

	t.Run("step2 pending removed even with multiple bare passphrase slots", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["1"] = "second-user-passphrase"
		app, _, root := setupTPM2TestApp(t, fl)
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o644); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("my-disk-passphrase\x00")
		if rc := app.run([]string{"__rotate"}); rc != 0 {
			t.Fatalf("__rotate failed: rc=%d", rc)
		}
		if _, exists := fl.slots["1"]; !exists {
			t.Fatalf("second user bare slot 1 must not be touched")
		}
		if _, err := os.Stat(filepath.Join(root, "var/lib/omarchy/tpm2.pending")); !os.IsNotExist(err) {
			t.Fatalf("expected Step-2 tpm2.pending removed with >=2 bare slots, err=%v", err)
		}
	})
}

func TestOSRunnerSignalExitCode(t *testing.T) {
	r := osRunner{}
	res := r.run(cmdSpec{name: "/bin/sh", args: []string{"-c", "kill -TERM $$"}})
	if res.code != 143 {
		t.Fatalf("signaled child code = %d, want 143 (128+SIGTERM)", res.code)
	}
}

func TestLookupUserHomeViaGetent(t *testing.T) {
	nonlocalHome := filepath.Join(t.TempDir(), "homed-user")
	if err := os.MkdirAll(nonlocalHome, 0o755); err != nil {
		t.Fatal(err)
	}
	var runuserCalls []string
	r := &fakeRunner{
		handler: func(spec cmdSpec, _ string) cmdResult {
			switch spec.name {
			case "getent":
				if len(spec.args) == 3 && spec.args[0] == "passwd" && spec.args[1] == "--" && spec.args[2] == "homeduser" {
					return cmdResult{stdout: "homeduser:x:60123:60123::" + nonlocalHome + ":/bin/bash\n"}
				}
				return cmdResult{code: 2}
			case "runuser":
				runuserCalls = append(runuserCalls, strings.Join(spec.args, " "))
				return cmdResult{}
			}
			return cmdResult{code: 1}
		},
	}
	app := &tpm2App{runner: r, stdout: io.Discard, stderr: io.Discard}
	if err := app.stageRecoveryKeyForUser("homeduser", "TEST-KEY"); err != nil {
		t.Fatalf("stageRecoveryKeyForUser failed for nonlocal getent user: %v", err)
	}
	if err := app.clearStagedRecoveryKeyForUser("homeduser"); err != nil {
		t.Fatalf("clearStagedRecoveryKeyForUser failed for nonlocal getent user: %v", err)
	}
	if len(runuserCalls) != 2 || !strings.Contains(runuserCalls[0], nonlocalHome) || !strings.Contains(runuserCalls[1], nonlocalHome) {
		t.Fatalf("expected runuser calls against %s, got %v", nonlocalHome, runuserCalls)
	}
}

func TestTPM2PreservesUncertainReusedRecoverySlot(t *testing.T) {
	t.Run("enroll preserves unrelated keyfile in reused RECOVERY_SLOT", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["1"] = "admin-keyfile-secret"
		app, _, root := setupTPM2TestApp(t, fl)
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\nRECOVERY_SLOT=1\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o600); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("my-disk-passphrase\x00123456\x00")
		if rc := app.run([]string{"enroll", "--stage-for", "alice"}); rc == 0 {
			t.Fatal("enroll must refuse when an unmarked recovery slot has uncertain ownership")
		}
		if fl.slots["1"] != "admin-keyfile-secret" {
			t.Fatalf("enroll wiped unrelated keyfile slot 1: slots=%v", fl.slots)
		}
		if !pathExists(app.pendingFile) {
			t.Fatal("enroll must keep tpm2.pending when refusing uncertain recovery slot")
		}
	})

	t.Run("__rekey preserves unrelated keyfile in reused RECOVERY_SLOT", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["0"] = "tpm2-sealed-old-pin"
		fl.tokens["0"] = LUKSToken{Type: "systemd-tpm2", Keyslots: []string{"0"}, TPM2Pin: new(true)}
		fl.tokens["1"] = LUKSToken{Type: omarchyTPM2TokenType, Keyslots: []string{"0"}}
		fl.slots["1"] = "existing-recovery-key"
		fl.tokens["2"] = LUKSToken{Type: omarchyRecoveryTokenType, Keyslots: []string{"1"}}
		fl.slots["2"] = "admin-keyfile-secret"
		fl.slots["3"] = "extra-bare-passphrase"
		app, _, root := setupTPM2TestApp(t, fl)
		if err := app.writeState(fl.uuid, "0", ""); err != nil {
			t.Fatal(err)
		}
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=0\nPRE_BARE_SLOTS=3\nRECOVERY_IN_PROGRESS=1\nRECOVERY_SLOT=2\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o600); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("old-pin\x00new-pin\x00")
		if rc := app.run([]string{"__rekey"}); rc == 0 {
			t.Fatal("__rekey must refuse when an unmarked recovery slot has uncertain ownership")
		}
		if fl.slots["2"] != "admin-keyfile-secret" {
			t.Fatalf("__rekey wiped unrelated keyfile slot 2: slots=%v", fl.slots)
		}
		if !pathExists(app.pendingFile) {
			t.Fatal("__rekey must keep tpm2.pending when refusing uncertain recovery slot")
		}
	})

	t.Run("__rotate retires stale TPM slot without wiping unrelated keyfile in reused RECOVERY_SLOT", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["0"] = "new-user-passphrase"
		fl.slots["1"] = "admin-keyfile-secret"
		fl.slots["2"] = "tpm2-sealed-old-pin"
		fl.tokens["0"] = LUKSToken{Type: omarchyTPM2TokenType, Keyslots: []string{"2"}}
		app, _, root := setupTPM2TestApp(t, fl)
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=2\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\nRECOVERY_SLOT=1\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o600); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("new-user-passphrase\x00")
		if rc := app.run([]string{"__rotate"}); rc != 0 {
			t.Fatalf("__rotate failed: rc=%d", rc)
		}
		if fl.slots["2"] != "" {
			t.Fatalf("__rotate must retire stale TPM2 slot 2: slots=%v", fl.slots)
		}
		if fl.slots["1"] != "admin-keyfile-secret" {
			t.Fatalf("__rotate wiped unrelated keyfile slot 1: slots=%v", fl.slots)
		}
		if !pathExists(app.pendingFile) {
			t.Fatal("__rotate must retain tpm2.pending while uncertain unmarked bare slot remains")
		}
		rawPending, err := os.ReadFile(app.pendingFile)
		if err != nil {
			t.Fatal(err)
		}
		if parsed := ParsePendingEnrollment(string(rawPending)); !parsed.PinRetired || !slices.Equal(parsed.PrePinSlots, []string{"2"}) {
			t.Fatalf("retained pending journal must keep PRE_PIN_SLOTS baseline with PIN_RETIRED=1: %+v", parsed)
		}

		// A subsequently enrolled unrelated TPM2+PIN slot must not be claimed
		// by the retained recovery-only pending journal on a later __rotate.
		pinTrue := true
		fl.slots["3"] = "admin-tpm2-pin"
		fl.tokens["1"] = LUKSToken{Type: "systemd-tpm2", Keyslots: []string{"3"}, TPM2Pin: &pinTrue}
		app.stdin = strings.NewReader("new-user-passphrase\x00")
		if rc := app.run([]string{"__rotate"}); rc != 0 {
			t.Fatalf("second __rotate failed: rc=%d", rc)
		}
		if fl.slots["3"] != "admin-tpm2-pin" {
			t.Fatalf("second __rotate wiped subsequently enrolled unrelated TPM2+PIN slot 3: slots=%v", fl.slots)
		}
		if fl.slots["1"] != "admin-keyfile-secret" {
			t.Fatalf("second __rotate wiped unrelated keyfile slot 1: slots=%v", fl.slots)
		}
	})

	t.Run("__rotate refuses to wipe unmarked TPM2 slot when RECOVERY_SLOT is missing", func(t *testing.T) {
		fl := newFakeLUKS()
		fl.slots["0"] = "user-passphrase"
		fl.slots["1"] = "unmarked-bare-slot"
		pinTrue := true
		fl.slots["2"] = "admin-tpm2-pin"
		fl.tokens["0"] = LUKSToken{Type: "systemd-tpm2", Keyslots: []string{"2"}, TPM2Pin: &pinTrue}
		app, _, root := setupTPM2TestApp(t, fl)
		pending := "DEVICE_UUID=" + fl.uuid + "\nPRE_PIN_SLOTS=\nPRE_BARE_SLOTS=0\nRECOVERY_IN_PROGRESS=1\n"
		if err := os.WriteFile(filepath.Join(root, "var/lib/omarchy/tpm2.pending"), []byte(pending), 0o600); err != nil {
			t.Fatal(err)
		}
		app.stdin = strings.NewReader("user-passphrase\x00")
		if rc := app.run([]string{"__rotate"}); rc == 0 {
			t.Fatal("__rotate must refuse to wipe unmarked TPM2 slot when recovery ownership is unverified")
		}
		if fl.slots["2"] != "admin-tpm2-pin" {
			t.Fatalf("__rotate wiped unrelated TPM2+PIN slot 2: slots=%v", fl.slots)
		}
	})
}

func TestMakeCredDirUsesDevShm(t *testing.T) {
	dir, err := makeCredDir()
	if err != nil {
		t.Fatalf("makeCredDir() error = %v", err)
	}
	defer os.RemoveAll(dir)

	if filepath.Dir(dir) != "/dev/shm" {
		t.Fatalf("makeCredDir() = %q, want directory under /dev/shm", dir)
	}
	info, err := os.Stat(dir)
	if err != nil {
		t.Fatalf("stat %q: %v", dir, err)
	}
	if perm := info.Mode().Perm(); perm != 0o700 {
		t.Fatalf("makeCredDir() mode = %o, want 700", perm)
	}
}
