#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

zram_dir="$test_tmp/zram-generator.conf.d"
sysctl_dir="$test_tmp/sysctl.d"
systemd_dir="$test_tmp/systemd"
floors=(
  "$systemd_dir/system/user.slice.d/zz-omarchy-low-memory.conf"
  "$systemd_dir/system/user-.slice.d/zz-omarchy-low-memory.conf"
  "$systemd_dir/system/user@.service.d/zz-omarchy-low-memory.conf"
  "$systemd_dir/user/session.slice.d/zz-omarchy-low-memory.conf"
)
meminfo="$test_tmp/meminfo"

run_low_memory() {
  OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_ZRAM_DIR="$zram_dir" \
    OMARCHY_SYSCTL_DIR="$sysctl_dir" \
    OMARCHY_SYSTEMD_DIR="$systemd_dir" \
    bash "$ROOT/install/hardware/low-memory.sh"
}

printf 'MemTotal:        8000000 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf ]] ||
  fail "8 GiB install writes low-memory zram and sysctl overrides"
pass "8 GiB installs write low-memory zram and swappiness overrides"

for floor in "${floors[@]}"; do
  grep -Fqx 'MemoryMin=12.5%' "$floor" || fail "8 GiB install scales the memory floor in ${floor#$systemd_dir/}" "$(cat "$floor" 2>/dev/null || true)"
done
grep -Fqx '[Service]' "${floors[2]}" && grep -Fqx '[Slice]' "${floors[3]}" ||
  fail "memory floors use the section their unit type reads"
pass "8 GiB installs scale the desktop's memory floors to an eighth of RAM"

printf 'MemTotal:       16000000 kB\n' >"$meminfo"
rm -f "$zram_dir/95-omarchy-low-memory.conf" "$sysctl_dir/zz-omarchy-low-memory.conf"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf && ! -e $sysctl_dir/99-omarchy-watermark.conf ]] ||
  fail "16 GiB installs write the compressed-swap profile and keep default watermark"
for floor in "${floors[@]}"; do
  [[ ! -e $floor ]] || fail "12 GiB and larger installs keep the 1G memory floors" "$floor"
done
pass "12-16 GiB installs get the compressed-swap profile and keep the 1G memory floors"

printf 'MemTotal:       17825792 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && ! -e ${floors[0]} && ! -e $sysctl_dir/99-omarchy-watermark.conf ]] ||
  fail "17 GiB exactly still gets the compressed-swap profile"
printf 'MemTotal:       17825793 kB\n' >"$meminfo"
run_low_memory
[[ ! -e $zram_dir/95-omarchy-low-memory.conf ]] || fail "just over 17 GiB keeps the default zram profile"
grep -Fqx 'vm.watermark_scale_factor=50' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "just over 17 GiB scales watermark_scale_factor to 50" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
printf 'MemTotal:        9437184 kB\n' >"$meminfo"
run_low_memory
grep -Fqx 'MemoryMin=12.5%' "${floors[0]}" || fail "9 GiB exactly still scales the memory floors"
[[ ! -e $sysctl_dir/99-omarchy-watermark.conf ]] || fail "dropping back to <=17 GiB removes the watermark override"
printf 'MemTotal:        9437185 kB\n' >"$meminfo"
run_low_memory
[[ ! -e ${floors[0]} && -f $zram_dir/95-omarchy-low-memory.conf ]] || fail "just over 9 GiB drops the floors and keeps compressed swap"
pass "the 9 and 17 GiB boundaries fall where the profile says"

printf 'MemTotal:       32000000 kB\n' >"$meminfo"
run_low_memory
[[ ! -e $zram_dir/95-omarchy-low-memory.conf && ! -e $sysctl_dir/zz-omarchy-low-memory.conf ]] ||
  fail "32 GiB and larger installs remove stale low-memory overrides"
grep -Fqx 'vm.watermark_scale_factor=50' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "32 GiB installs scale watermark_scale_factor to 50" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
printf 'MemTotal:       64000000 kB\n' >"$meminfo"
run_low_memory
grep -Fqx 'vm.watermark_scale_factor=25' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "64 GiB installs scale watermark_scale_factor to 25" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
run_low_memory
grep -Fqx 'vm.watermark_scale_factor=10' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "128 GiB installs scale watermark_scale_factor to 10" "$(cat "$sysctl_dir/99-omarchy-watermark.conf" 2>/dev/null || true)"
pass "24-128 GiB installs scale watermark_scale_factor inversely with RAM and clean up stale low-memory overrides"

printf 'MemTotal:        4000000 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf ]] ||
  fail "4 GiB install writes low-memory overrides"
pass "4 GiB installs write low-memory overrides"

printf 'corrupt\n' >"$meminfo"
rm -rf "$zram_dir" "$sysctl_dir"
run_low_memory
[[ ! -e $zram_dir && ! -e $sysctl_dir ]] ||
  fail "unreadable MemTotal writes no overrides"
pass "unreadable MemTotal exits cleanly without writing overrides"

run_install_zram() {
  OMARCHY_ZRAM_DIR="$zram_dir" OMARCHY_SYSCTL_DIR="$sysctl_dir" OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_INSTALL="$ROOT/install" TEST_PLATFORM="$1" bash -e -c '
      omarchy-hw-aarch64-apple() { [[ $TEST_PLATFORM == "aarch64-apple" ]]; }
      export -f omarchy-hw-aarch64-apple
      run_logged() {
        case "$1" in
          */hardware/low-memory.sh|*/hardware/aarch64-apple-zram.sh)
            bash -e -c '\''source "$1"'\'' bash "$1"
            ;;
        esac
      }
      source "$OMARCHY_INSTALL/hardware/all.sh"
    '
}

printf 'MemTotal:       15976624 kB\n' >"$meminfo"
mkdir -p "$zram_dir"
cp "$ROOT/default/systemd/zram-generator.conf.d/90-omarchy.conf" "$zram_dir/"
run_install_zram x86
x86_zram_size=$(awk -F ' = ' '$1 == "zram-size" { size = $2 } END { print size }' "$zram_dir/"*.conf)
run_install_zram aarch64-apple
apple_zram_size=$(awk -F ' = ' '$1 == "zram-size" { size = $2 } END { print size }' "$zram_dir/"*.conf)
[[ $apple_zram_size == "ram" ]] ||
  fail "16 GiB Apple Silicon installs size zram to full RAM" "Effective zram-size: $apple_zram_size"
[[ $x86_zram_size != "ram" ]] || fail "16 GiB x86 installs do not get the Apple Silicon override"
pass "16 GiB Apple Silicon installs size zram to full RAM without changing x86"

printf 'MemTotal:        8000000 kB\n' >"$meminfo"
rm -rf "$zram_dir"
run_install_zram aarch64-apple
[[ ! -e $zram_dir/94-omarchy-aarch64-apple.conf ]] &&
  grep -Fqx 'zram-size = ram' "$zram_dir/95-omarchy-low-memory.conf" ||
  fail "8 GiB Apple Silicon installs use only the low-memory profile"
pass "8 GiB Apple Silicon installs use only the low-memory profile"

# >=56 GiB Apple Silicon installs (64 GiB+ RAM) keep the default 8 GiB zram cap
# so omarchy-apply-high-memory's 11 GiB reserve outside app-graphical.slice holds.
printf 'MemTotal:       66060288 kB\n' >"$meminfo"
rm -rf "$zram_dir"
mkdir -p "$zram_dir"
cp "$ROOT/default/systemd/zram-generator.conf.d/90-omarchy.conf" "$zram_dir/"
run_install_zram aarch64-apple
apple_high_zram_size=$(awk -F ' = ' '$1 == "zram-size" { size = $2 } END { print size }' "$zram_dir/"*.conf)
[[ ! -e $zram_dir/94-omarchy-aarch64-apple.conf && $apple_high_zram_size == "$x86_zram_size" ]] ||
  fail "64 GiB Apple Silicon installs keep the default 8 GiB zram cap" "Effective zram-size: $apple_high_zram_size"
pass "64 GiB Apple Silicon installs keep the default 8 GiB zram cap"

printf 'corrupt\n' >"$meminfo"
rm -rf "$zram_dir"
run_install_zram aarch64-apple
[[ ! -e $zram_dir ]] || fail "unreadable MemTotal writes no Apple Silicon zram override"
OMARCHY_ZRAM_DIR="$zram_dir" OMARCHY_MEMINFO="$test_tmp/missing-meminfo" bash -e -c '
  omarchy-hw-aarch64-apple() { return 0; }
  source "$1"
' bash "$ROOT/install/hardware/aarch64-apple-zram.sh"
[[ ! -e $zram_dir ]] || fail "missing meminfo exits cleanly without writing Apple Silicon zram override"
pass "corrupt or missing meminfo exits cleanly without writing Apple Silicon zram override"

runtime_dir="$test_tmp/run-systemd-user"
graphical_cap="$runtime_dir/app-graphical.slice.d/10-omarchy-high-memory.conf"

run_high_memory() {
  OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_USER_RUNTIME_DIR="$runtime_dir" \
    "$ROOT/bin/omarchy-apply-high-memory" "$@"
}

# Just below the 56 GiB threshold stays uncapped.
printf 'MemTotal:       58720255 kB\n' >"$meminfo"
run_high_memory
[[ ! -e $graphical_cap ]] ||
  fail "just below 56 GiB stays uncapped"
pass "just below 56 GiB stays uncapped"

# 56 GiB exact threshold writes cap reserving 11 GiB (57344 - 11264 = 46080M) and capping swap to 8 GiB.
printf 'MemTotal:       58720256 kB\n' >"$meminfo"
run_high_memory
grep -Fqx 'MemoryMax=46080M' "$graphical_cap" ||
  fail "56 GiB boundary reserves 11 GiB outside app-graphical.slice" "$(cat "$graphical_cap" 2>/dev/null || true)"
grep -Fqx 'MemorySwapMax=8192M' "$graphical_cap" ||
  fail "56 GiB boundary caps app-graphical.slice swap to 8 GiB" "$(cat "$graphical_cap" 2>/dev/null || true)"
pass "56 GiB boundary writes app-graphical.slice MemoryMax with 11 GiB reserve and 8 GiB swap cap"

# 128 GiB machine (~125 GiB MemTotal) reserves 11 GiB -> 116736M and 8 GiB swap cap.
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
run_high_memory
grep -Fqx 'MemoryMax=116736M' "$graphical_cap" ||
  fail "128 GiB machine reserves 11 GiB outside app-graphical.slice" "$(cat "$graphical_cap" 2>/dev/null || true)"
grep -Fqx 'MemorySwapMax=8192M' "$graphical_cap" ||
  fail "128 GiB machine caps app-graphical.slice swap to 8 GiB" "$(cat "$graphical_cap" 2>/dev/null || true)"
pass "128 GiB machine reserves 11 GiB outside app-graphical.slice and caps swap to 8 GiB"

# Corrupt or missing /proc/meminfo on a fresh directory exits cleanly and writes nothing.
printf 'corrupt\n' >"$meminfo"
rm -rf "$runtime_dir"
run_high_memory
[[ ! -e $runtime_dir ]] ||
  fail "unreadable MemTotal writes no runtime app-graphical.slice cap"
rm -f "$meminfo"
run_high_memory
[[ ! -e $runtime_dir ]] ||
  fail "missing meminfo exits cleanly without writing app-graphical.slice cap"
pass "corrupt or missing meminfo exits cleanly without writing app-graphical.slice cap"

# Unknown arguments fail without touching the runtime directory.
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
if run_high_memory --bogus >/dev/null 2>&1; then
  fail "unknown arguments must be rejected"
fi
[[ ! -e $runtime_dir ]] ||
  fail "unknown arguments must not write a drop-in"
pass "unknown arguments are rejected cleanly"

# Shrinking RAM below 56 GiB removes a stale app-graphical.slice cap.
printf 'MemTotal:      131072000 kB\n' >"$meminfo"
run_high_memory
[[ -f $graphical_cap ]] || fail "128 GiB run writes app-graphical.slice cap before downgrade check"
printf 'MemTotal:       32000000 kB\n' >"$meminfo"
run_high_memory
[[ ! -e $graphical_cap ]] || fail "dropping below 56 GiB removes stale app-graphical.slice cap"
pass "dropping below 56 GiB removes stale app-graphical.slice cap"

# omarchy-update-memory orchestrates RAM-tiered configs, live sysctl, high-memory cap, and reboot detection.
mock_bin="$test_tmp/mock-bin"
sysctl_log="$test_tmp/sysctl.log"
state_log="$test_tmp/state.log"
swaps_file="$test_tmp/swaps"
zram_disk="$test_tmp/zram-disksize"
zram_algo="$test_tmp/zram-algo"
fake_swapfile="$test_tmp/swapfile"
mkdir -p "$mock_bin"
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
[[ ${1:-} == "-v" ]] && exit 0
exec "$@"
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/systemd-sysctl" <<SH
#!/bin/bash
if [[ \${1:-} == "--cat-config" ]]; then
  printf 'vm.swappiness=%s\nvm.watermark_scale_factor=%s\n' "\${MOCK_EFF_SWAPPINESS:-60}" "\${MOCK_EFF_WATERMARK:-25}"
  exit 0
fi
printf '%s\n' "\$*" >>"$sysctl_log"
SH
cat >"$mock_bin/sysctl" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-n" && ${2:-} == "vm.swappiness" ]]; then
  echo "${MOCK_LIVE_SWAPPINESS:-60}"
  exit 0
fi
exit 0
SH
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo none
SH
cat >"$mock_bin/omarchy-state" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$state_log"
SH
chmod +x "$mock_bin"/*

run_update_memory() {
  OMARCHY_PATH="$ROOT" \
    OMARCHY_MEMINFO="$meminfo" \
    OMARCHY_ZRAM_DIR="$zram_dir" \
    OMARCHY_SYSCTL_DIR="$sysctl_dir" \
    OMARCHY_SYSTEMD_DIR="$systemd_dir" \
    OMARCHY_USER_RUNTIME_DIR="$runtime_dir" \
    OMARCHY_SWAPS_PATH="$swaps_file" \
    OMARCHY_HIBERNATION_SWAP_FILE="$fake_swapfile" \
    OMARCHY_ZRAM_DISKSIZE="$zram_disk" \
    OMARCHY_ZRAM_ALGO="$zram_algo" \
    OMARCHY_VENDOR_ZRAM_DROPIN="$ROOT/default/systemd/zram-generator.conf.d/90-omarchy.conf" \
    OMARCHY_SYSTEMD_SYSCTL="$mock_bin/systemd-sysctl" \
    OMARCHY_BROWSER_POLICY_DIRS="" \
    PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" \
    "$ROOT/bin/omarchy-update-memory" "$@"
}

printf 'Filename\tType\tSize\tUsed\tPriority\n/dev/zram0\tpartition\t8388604\t0\t100\n' >"$swaps_file"
printf '8589934592\n' >"$zram_disk"
printf '[zstd] lzo-rle\n' >"$zram_algo"
truncate -s $(( 8 * 1024 * 1024 * 1024 )) "$fake_swapfile"

# Seed 8 GiB low-memory overrides first so removal on upgrade is genuinely tested.
printf 'MemTotal:        8000000 kB\n' >"$meminfo"
run_low_memory
[[ -f $zram_dir/95-omarchy-low-memory.conf && -f $sysctl_dir/zz-omarchy-low-memory.conf && -f ${floors[0]} ]] ||
  fail "8 GiB seed must exist before upgrade check"

# Upgrading from 8 GiB -> 64 GiB replaces low-memory overrides, writes watermark=25 and high-memory cap,
# requests reboot (8G zstd != 16G lzo-rle), and warns about the smaller hibernation swapfile.
printf 'MemTotal:       65000000 kB\n' >"$meminfo"
rm -f "$sysctl_log" "$state_log"
out=$(run_update_memory --no-reboot)
[[ ! -e $zram_dir/95-omarchy-low-memory.conf && ! -e $sysctl_dir/zz-omarchy-low-memory.conf && ! -e ${floors[0]} ]] ||
  fail "omarchy-update-memory clears <=16 GiB overrides and floors on 64 GiB"
grep -Fqx 'vm.watermark_scale_factor=25' "$sysctl_dir/99-omarchy-watermark.conf" ||
  fail "omarchy-update-memory writes 64 GiB watermark override"
grep -Fqx 'MemorySwapMax=8192M' "$graphical_cap" ||
  fail "omarchy-update-memory writes app-graphical.slice cap on 64 GiB"
grep -Fq -- '--prefix=vm.swappiness --prefix=vm.watermark_scale_factor' "$sysctl_log" ||
  fail "omarchy-update-memory applies both sysctls when only zram swap is active"
grep -Fqx 'set reboot-required' "$state_log" ||
  fail "omarchy-update-memory requests reboot when live zram mismatches target"
[[ $out == *"hibernation swapfile"* ]] ||
  fail "omarchy-update-memory warns when hibernation swapfile is smaller than RAM" "$out"

# Matching live zram + active disk swap defers live swappiness and skips reboot-required when live swappiness already matches.
printf 'Filename\tType\tSize\tUsed\tPriority\n/dev/zram0\tpartition\t16777212\t0\t100\n/swap/swapfile\tfile\t65000000\t0\t0\n' >"$swaps_file"
printf '17179869184\n' >"$zram_disk"
printf '[lzo-rle] zstd\n' >"$zram_algo"
rm -f "$sysctl_log" "$state_log" "$fake_swapfile"
MOCK_LIVE_SWAPPINESS=60 run_update_memory --no-reboot >/dev/null
grep -Fqx -- '--prefix=vm.watermark_scale_factor' "$sysctl_log" ||
  fail "omarchy-update-memory defers live swappiness when disk swap is active" "$(cat "$sysctl_log" 2>/dev/null || true)"
[[ ! -e $state_log ]] || fail "omarchy-update-memory skips reboot-required when deferred swappiness already matches live"

# Matching live zram + active disk swap DOES set reboot-required when live swappiness still differs.
rm -f "$sysctl_log" "$state_log"
MOCK_LIVE_SWAPPINESS=1 run_update_memory --no-reboot >/dev/null
grep -Fqx 'set reboot-required' "$state_log" ||
  fail "omarchy-update-memory sets reboot-required when deferred swappiness differs from live"

# Matching live zram with no disk swap sets no reboot-required, and summary shows admin sysctl overrides.
printf 'Filename\tType\tSize\tUsed\tPriority\n/dev/zram0\tpartition\t16777212\t0\t100\n' >"$swaps_file"
rm -f "$sysctl_log" "$state_log"
out=$(MOCK_EFF_SWAPPINESS=10 run_update_memory --no-reboot)
[[ ! -e $state_log ]] || fail "omarchy-update-memory sets no reboot-required when live zram already matches"
[[ $out == *"  swappiness:    10 (override)"* ]] ||
  fail "omarchy-update-memory reports preserved admin sysctl overrides in its summary" "$out"
pass "omarchy-update-memory rescales memory tuning, caps, sysctls, and reboot detection cleanly"
