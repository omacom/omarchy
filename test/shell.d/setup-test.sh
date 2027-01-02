#!/bin/bash
# test/shell.d/setup-test.sh — mock-based harness for setup.sh branch logic.
# Shims external commands (uname/sysctl/diskutil/lsblk/curl/sha256sum/shasum/dd/sudo/udisksctl/eject)
# so every scenario is asserted without real disk I/O. Run: bash test/shell.d/setup-test.sh
set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
TMP="$(mktemp -d)"
MOCKS="$TMP/mocks"
mkdir -p "$MOCKS"
trap 'rm -rf "$TMP"' EXIT

# --- shims ---
cat > "$MOCKS/uname" <<'SH'
#!/bin/bash
[[ "${1:-}" == "-s" ]] && echo "${MOCK_OS:-Darwin}" || echo "${MOCK_ARCH:-arm64}"
SH
cat > "$MOCKS/sysctl" <<'SH'
#!/bin/bash
echo "${MOCK_ROSETTA:-0}"
SH
cat > "$MOCKS/diskutil" <<'SH'
#!/bin/bash
case "${1:-}" in
  list) printf '%s\n' "${MOCK_DISKUTIL:-}" ;;
  info) printf 'Device / Media Name: %s\nDisk Size: %s (%s Bytes)\n' "${MOCK_NAME:-USB}" "${MOCK_SIZE:-31.0 GB}" "${MOCK_DISK_BYTES:-31029460992}" ;;
  *) exit 0 ;;
esac
SH
cat > "$MOCKS/lsblk" <<'SH'
#!/bin/bash
if [[ "${1:-}" == "-dn" && "${2:-}" == "-o" && "${3:-}" == "NAME,TYPE,TRAN" ]]; then
  printf '%s\n' "${MOCK_LSBLOCKS:-}"
elif [[ "${1:-}" == "-dn" && "${2:-}" == "-o" && "${3:-}" == "SIZE" ]]; then
  printf '%s\n' "${MOCK_SIZE_RAW:-31G}"
elif [[ "${1:-}" == "-b" && "${2:-}" == "-dn" && "${3:-}" == "-o" && "${4:-}" == "SIZE" ]]; then
  printf '%s\n' "${MOCK_DISK_BYTES:-31029460992}"
fi
SH
cat > "$MOCKS/curl" <<'SH'
#!/bin/bash
if [[ "$*" == *api.github.com* ]]; then printf '%s' "${MOCK_RELEASE_JSON:-}"; exit 0; fi
if [[ "$*" == *.sha256* ]]; then printf '%s\n' "${MOCK_SHA_SIDECAR:-}"; exit 0; fi
out=""; prev=""
for a in "$@"; do [[ $prev == "-o" ]] && out="$a"; prev="$a"; done
[[ -n $out ]] && : > "$out"
exit 0
SH
cat > "$MOCKS/sha256sum" <<'SH'
#!/bin/bash
echo "${MOCK_ACTUAL_SHA:-0000000000000000000000000000000000000000000000000000000000000000}"
SH
cat > "$MOCKS/shasum" <<'SH'
#!/bin/bash
echo "${MOCK_ACTUAL_SHA:-0000000000000000000000000000000000000000000000000000000000000000}"
SH
cat > "$MOCKS/dd" <<'SH'
#!/bin/bash
echo "dd-mock: $*"
SH
cat > "$MOCKS/sudo" <<'SH'
#!/bin/bash
echo "sudo-mock: $*"
SH
cat > "$MOCKS/udisksctl" <<'SH'
#!/bin/bash
echo "udisksctl-mock: $*"
SH
cat > "$MOCKS/eject" <<'SH'
#!/bin/bash
echo "eject-mock: $*"
SH
cat > "$MOCKS/df" <<'SH'
#!/bin/bash
# Always report ample free space so setup.sh's tmpfs fallback never fires in tests
# (and never inspects or writes to the real $HOME).
echo "Filesystem 1024-blocks Used Available Capacity Mounted on"
echo "/dev/fake 999999999 1 999999998 1% /"
SH
cat > "$MOCKS/grep" <<'SH'
#!/bin/bash
# Force the WSL probe (grep -qi microsoft /proc/version) to report "no match" so the
# Linux scenarios run the native Linux path even on a WSL host; delegate everything
# else to the real grep.
if [[ "$*" == *microsoft* && "$*" == */proc/version* ]]; then exit 1; fi
exec /usr/bin/grep "$@"
SH
cat > "$MOCKS/stat" <<'SH'
#!/bin/bash
# Report the (mocked) ISO size so the undersized-stick check can be exercised.
echo "${MOCK_ISO_BYTES:-0}"
SH
chmod +x "$MOCKS"/*
export PATH="$MOCKS:$PATH"
export TMPDIR="$TMP"
export HOME="$TMP"

# Mock device nodes: real files so the device-node existence check passes.
touch "$TMP/disk4" "$TMP/disk5"
DEV4="$TMP/disk4 (external, physical):"
DEV5="$TMP/disk5 (external, physical):"

run()    { set +e; out="$(bash "$ROOT/setup.sh" "$@" 2>&1 </dev/null)"; rc=$?; set -e; }
run_in() { local in="$1"; shift; set +e; out="$(printf '%s' "$in" | bash "$ROOT/setup.sh" "$@" 2>&1)"; rc=$?; set -e; }
ck()  { if [[ "$out" == *"$1"* ]]; then pass "$2"; else fail "$2" "expected: $1"; fi; }
ckrc(){ if [[ "$rc" == "$1" ]]; then pass "$2"; else fail "$2" "exit $rc != $1"; fi; }
ck_not(){ if [[ "$out" != *"$1"* ]]; then pass "$2"; else fail "$2" "unexpected: $1"; fi; }
# reset clears all MOCK vars (exported so the child bash inherits them).
reset() { export MOCK_OS="" MOCK_ARCH="" MOCK_ROSETTA="" MOCK_DISKUTIL="" MOCK_LSBLOCKS="" MOCK_ACTUAL_SHA="" MOCK_RELEASE_JSON="" MOCK_SHA_SIDECAR="" MOCK_NAME="" MOCK_SIZE="" MOCK_SIZE_RAW="" MOCK_DISK_BYTES="" MOCK_ISO_BYTES=""; }

SHA_X86="c96912857727a267c074d984a5a6c86a3aa0665dd790a410ac64c2bc88472272"
SHA_ARM="78031c1ac84db0f68f0b5b9b35c465dba4b65ff9f189263d48ef309edd2f1e2b"
SHA_SNAP="14a44e135b9a3e936d03b789643d2d5cbd18ef0ed2ea19b76505564af62a9a2f"

# S1 Apple Silicon native
reset; export MOCK_OS=Darwin MOCK_ARCH=arm64; run
ck "Apple Silicon Mac detected" "S1 AppleSilicon: native guide"
ckrc 0 "S1 exit 0"

# S2 Rosetta (Apple Silicon shell running under Rosetta: uname -m = x86_64)
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ROSETTA=1; run
ck "Apple Silicon Mac detected" "S2 Rosetta: native guide"
ckrc 0 "S2 exit 0"

# S3 Intel x86_64 (macOS) — single external disk, --yes -> writes
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4"
run --yes
ck "SHA-256 verified" "S3 IntelX86: verified"
ck "Writing ISO to /dev/rdisk" "S3 IntelX86: dd to raw device"
ckrc 0 "S3 exit 0"

# S4 Linux x86_64 (USB transport) — detection selects USB disk; write needs real /dev/sda (Tier 3)
reset; export MOCK_OS=Linux MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_LSBLOCKS="zzfakeusb disk usb"
run --yes
ck "SHA-256 verified" "S4 LinuxX86: verified"
ck "About to WIPE /dev/zzfakeusb" "S4 LinuxX86: USB disk selected"
ckrc 1 "S4 exit 1 (device-node check: mock /dev/sda absent)"

# S5 Linux ARM aarch64 (USB transport) — --arch aarch64 pins the generic ARM image
# so a real Qualcomm /proc/cpuinfo on the test host can't flip it to snapdragon
reset; export MOCK_OS=Linux MOCK_ARCH=aarch64 MOCK_ACTUAL_SHA="$SHA_ARM" MOCK_LSBLOCKS="zzfakeusb disk usb"
run --arch aarch64 --yes
ck "SHA-256 verified" "S5 LinuxARM: verified"
ck "About to WIPE /dev/zzfakeusb" "S5 LinuxARM: USB disk selected"
ckrc 1 "S5 exit 1 (device-node check)"

# S6 --latest (version from API tag_name, SHA from the .sha256 sidecar) — fake
# version/digest so the test proves the sidecar was fetched, not the pinned values
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" MOCK_DISKUTIL="$DEV4" MOCK_RELEASE_JSON='{"tag_name":"v9.9.9"}' MOCK_SHA_SIDECAR="aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa  omarchy-9.9.9-x86.iso"
run --latest --yes
ck "Latest: v9.9.9" "S6 --latest: version parsed"
ck "SHA-256 verified" "S6 --latest: SHA from sidecar"
ckrc 0 "S6 exit 0"

# S7 --arch override forces x86 on an arm64 host
reset; export MOCK_OS=Darwin MOCK_ARCH=arm64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4"
run --arch x86_64 --yes
ck "SHA-256 verified" "S7 --arch override: x86 path"
ckrc 0 "S7 exit 0"

# S8 USB absent (no external disk)
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL=""
run --yes
ck "no external USB disk detected" "S8 USBabsent: clean error"
ckrc 1 "S8 exit 1"

# S9 --yes with multiple external disks aborts
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4"$'\n'"$DEV5"
run --yes
ck "error: --yes requires exactly one" "S9 --yes+multi: abort"
ckrc 1 "S9 exit 1"

# S10 internal drive refused
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="/dev/disk0 (external, physical):"
run --yes
ck "internal drive — refusing" "S10 internal: refuse"
ckrc 1 "S10 exit 1"

# S11 SHA mismatch aborts
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef" MOCK_DISKUTIL="$DEV4"
run --yes
ck "SHA-256 mismatch" "S11 SHA-mismatch: abort"
ckrc 1 "S11 exit 1"

# S12 multi-disk prompt: leading-zero "01" normalizes to index 1, proceeds (stdin: idx + proceed)
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4"$'\n'"$DEV5"
run_in $'01\ny\n'
ck "Writing ISO to /dev/rdisk" "S12 idx '01' -> index 1, proceeds"
ckrc 0 "S12 exit 0"

# S13 multi-disk prompt: "08" is out of range -> clean invalid (no octal crash)
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4"$'\n'"$DEV5"
run_in $'08\n'
ck "invalid selection" "S13 idx '08' -> invalid (no octal crash)"
ckrc 1 "S13 exit 1"

# S14 invalid --arch value aborts
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64
run --arch foo --yes
ck "error: --arch must be" "S14 invalid --arch: abort"
ckrc 1 "S14 exit 1"

# S15 --arch snapdragon -> snapdragon ISO + SHA_SNAP
reset; export MOCK_OS=Linux MOCK_ARCH=aarch64 MOCK_ACTUAL_SHA="$SHA_SNAP" MOCK_LSBLOCKS="zzfakeusb disk usb"
run --arch snapdragon --yes
ck "SHA-256 verified" "S15 snapdragon: verified"
ck "About to WIPE /dev/zzfakeusb" "S15 snapdragon: USB disk selected"
ckrc 1 "S15 exit 1 (device-node check)"

# S16 --choose interactive: pick 1 (x86_64) -> writes
reset; export MOCK_OS=Darwin MOCK_ARCH=arm64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4"
run_in $'1\n' --choose --yes
ck "SHA-256 verified" "S16 --choose 1 (x86_64): verified"
ck "Writing ISO to /dev/rdisk" "S16 --choose 1: writes"
ckrc 0 "S16 exit 0"

# S17 --choose interactive: pick 3 (snapdragon) -> writes with SHA_SNAP
reset; export MOCK_OS=Darwin MOCK_ARCH=arm64 MOCK_ACTUAL_SHA="$SHA_SNAP" MOCK_DISKUTIL="$DEV4"
run_in $'3\n' --choose --yes
ck "SHA-256 verified" "S17 --choose 3 (snapdragon): verified"
ck "Writing ISO to /dev/rdisk" "S17 --choose 3: writes"
ckrc 0 "S17 exit 0"

# S18 --choose interactive: invalid choice aborts
reset; export MOCK_OS=Darwin MOCK_ARCH=arm64
run_in $'9\n' --choose
ck "error: invalid choice" "S18 --choose invalid: abort"
ckrc 1 "S18 exit 1"

# S19 undersized stick (4 GB) vs a ~7 GiB ISO -> abort before writing, no dd
reset; export MOCK_OS=Darwin MOCK_ARCH=x86_64 MOCK_ACTUAL_SHA="$SHA_X86" MOCK_DISKUTIL="$DEV4" MOCK_DISK_BYTES="4000000000" MOCK_ISO_BYTES="7340032000"
run --yes
ck "too small for the ISO" "S19 undersized stick: abort"
ck_not "Writing ISO to" "S19 undersized stick: no dd attempted"
ckrc 1 "S19 exit 1"