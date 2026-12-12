#!/bin/bash

set -euo pipefail

# shellcheck source-path=SCRIPTDIR source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
mkdir -p "$t/bin"
SCRIPT=$ROOT/bin/omarchy-setup-disk-swap

# Storage and tools are stubbed through PATH: findmnt/lsblk answer from $TOPO,
# btrfs/chattr/swapon only log, so nothing here can touch a real disk.
cat >"$t/bin/findmnt" <<'SH'
#!/bin/bash
[[ $2 == FSTYPE ]] && echo "${FSTYPE:-btrfs}" || echo "/dev/mapper/root[/@]"
SH
cat >"$t/bin/lsblk" <<'SH'
#!/bin/bash
if [[ $2 == TYPE,ROTA,RM,TRAN,NAME ]]; then printf '%s\n' "$TOPO"; else printf '%s\n' "$TOPO" | awk '{ print $1 }'; fi
SH
for tool in btrfs chattr swapon; do
  cat >"$t/bin/$tool" <<SH
#!/bin/bash
echo "$tool \$*" >>"\$CALLS"
[[ \$1 == subvolume && \$2 == show ]] && exit 1
exit 0
SH
done
chmod +x "$t/bin/"*

nvme=$'crypt 0 0 root\ndisk 0 0 nvme nvme0n1'
swaps_zram=$'Filename Type Size Used Priority\n/dev/zram0 partition 8388604 0 100'

defaults() {
  gib=16 topo=$nvme fstype=btrfs total=500000 avail=400000 swaps=$swaps_zram fstab='# empty' swapfile=0 eligible=
}

# Runs the script on the globals above and prints the swapfile MiB it adds, or "none".
outcome() {
  local work="$t/work"
  rm -rf "$work"; mkdir -p "$work/swap" "$work/zram"
  printf 'MemTotal: %d kB\n' $(( gib * 1024 * 1024 )) >"$work/meminfo"
  printf '%s\n' "$swaps" >"$work/swaps"
  printf '%s\n' "$fstab" >"$work/fstab"
  (( swapfile == 0 )) || : >"$work/swap/swapfile"
  : >"$work/calls"
  env PATH="$t/bin:$PATH" TOPO="$topo" FSTYPE="$fstype" CALLS="$work/calls" \
    OMARCHY_MEMINFO="$work/meminfo" OMARCHY_SWAPS="$work/swaps" OMARCHY_FSTAB="$work/fstab" \
    OMARCHY_SWAP_DIR="$work/swap" OMARCHY_ZRAM_ETC_DIR="$work/zram" \
    OMARCHY_DISK_SWAP_ELIGIBLE="$eligible" \
    OMARCHY_ROOT_TOTAL_MIB="$total" OMARCHY_ROOT_AVAIL_MIB="$avail" \
    bash "${SCRIPT_UNDER_TEST:-$SCRIPT}" >"$work/out" 2>&1 || { echo "exit-$?"; return; }
  if grep -q 'adding a' "$work/out"; then
    sed -n 's/.*adding a \([0-9]*\) MiB.*/\1/p' "$work/out"
  else
    # Fail-closed means untouched: no fstab edit, backup, zram drop-in or storage command.
    [[ $(<"$work/fstab") == "$fstab" && -z $(ls "$work/zram") && ! -s $work/calls &&
      -z $(compgen -G "$work/fstab.*.back" || true) && ! -e $work/swap/swapfile || $swapfile == 1 ]] || echo "wrote-while-skipping"
    echo none
  fi
}

# --- Scenarios: name | expected | settings -----------------------------------

scenarios=(
  "2 GiB|16384|gib=2"
  "4 GiB|16384|gib=4"
  "8 GiB|16384|gib=8"
  "12 GiB|12288|gib=12"
  "16 GiB|8192|gib=16"
  "20 GiB|4096|gib=20"
  "23 GiB|4096|gib=23"
  "24 GiB reaches the floor itself|none|gib=24"
  "32 GiB|none|gib=32"
  "64 GiB|none|gib=64"
  "SATA SSD|8192|topo=\$'crypt 0 0 root\ndisk 0 0 sata sda'"
  "HDD|none|topo=\$'crypt 0 0 root\ndisk 1 0 sata sda'"
  "eMMC|none|topo=\$'crypt 0 0 root\ndisk 0 0 nvme mmcblk0'"
  "eMMC without a transport|none|topo=\$'crypt 0 0 root\ndisk 0 0 mmcblk0'"
  "USB SSD|none|topo=\$'crypt 0 0 root\ndisk 0 0 usb sdb'"
  "removable NVMe|none|topo=\$'crypt 0 0 root\ndisk 0 1 nvme nvme1n1'"
  "NVMe plus HDD in one array|none|topo=\$'crypt 0 0 root\ndisk 0 0 nvme nvme0n1\ndisk 1 0 sata sda'"
  "no physical disk|none|topo=\$'crypt 0 0 root'"
  "unencrypted|none|topo=\$'disk 0 0 nvme nvme0n1'"
  "ext4 root|none|fstype=ext4"
  "exactly 128 GiB|8192|total=131072"
  "just under 128 GiB|none|total=131071"
  "exactly the 40 GiB minimum|4096|gib=20 avail=40960"
  "just under the 40 GiB minimum|none|gib=20 avail=40959"
  "16 GiB swapfile needs 5x free|none|gib=4 avail=81919"
  "16 GiB swapfile with exactly 5x free|16384|gib=4 avail=81920"
  "swap in /proc/swaps|none|swaps=\$'Filename Type Size Used Priority\n/dev/nvme0n1p3 partition 8388604 0 -2'"
  "zram only in /proc/swaps|8192|swaps=\$'Filename Type Size Used Priority\n/dev/zram0 partition 8388604 0 100'"
  "swap in /etc/fstab|none|fstab='UUID=x none swap defaults 0 0'"
  "commented swap in /etc/fstab|8192|fstab='# UUID=x none swap defaults 0 0'"
  "existing /swap/swapfile|none|swapfile=1"
  "test seam says ineligible|none|eligible=0"
  "test seam says eligible|8192|eligible=1 topo=''"
)

run_scenarios() { # prints every scenario's outcome, one per line
  local row name expected settings
  for row in "${scenarios[@]}"; do
    IFS='|' read -r name expected settings <<<"$row"
    defaults
    eval "$settings"
    echo "$name: $(outcome)"
  done
}

defaults
for row in "${scenarios[@]}"; do
  IFS='|' read -r name expected settings <<<"$row"
  defaults
  eval "$settings"
  got=$(outcome)
  [[ $got == "$expected" ]] || fail "$name: swapfile $expected MiB" "$got"
done
pass "${#scenarios[@]} scenarios: 24 GiB floor sizing at 2-64 GiB and every eligibility gate fails closed with zero writes"

# --- Arguments, unreadable RAM, and what a real run does ---------------------

status=0
bash "$SCRIPT" --bogus 2>/dev/null || status=$?
[[ $status == 2 ]] || fail "arguments exit 2" "$status"
printf 'nothing\n' >"$t/bad-meminfo"
OMARCHY_MEMINFO="$t/bad-meminfo" bash "$SCRIPT" >/dev/null 2>&1 || fail "unreadable MemTotal exits 0"
pass "arguments exit 2; an unreadable MemTotal exits 0"

work=$t/real
rm -rf "$work"; mkdir -p "$work/zram"
printf 'MemTotal: %d kB\n' $(( 12 * 1024 * 1024 )) >"$work/meminfo"
printf '%s\n' "$swaps_zram" >"$work/swaps"
printf 'UUID=x / btrfs defaults 0 0\n' >"$work/fstab"
env PATH="$t/bin:$PATH" TOPO="$nvme" CALLS="$work/calls" OMARCHY_MEMINFO="$work/meminfo" OMARCHY_SWAPS="$work/swaps" \
  OMARCHY_FSTAB="$work/fstab" OMARCHY_SWAP_DIR="$work/swap" OMARCHY_ZRAM_ETC_DIR="$work/zram" \
  OMARCHY_ROOT_TOTAL_MIB=500000 OMARCHY_ROOT_AVAIL_MIB=400000 bash "$SCRIPT" >/dev/null
[[ $(<"$work/calls") == "btrfs subvolume show $work/swap
btrfs subvolume create $work/swap
chattr +C $work/swap
btrfs filesystem mkswapfile -s 12288M $work/swap/swapfile
swapon -p 0 $work/swap/swapfile" ]] || fail "a real run provisions the btrfs swapfile like hibernation setup" "$(<"$work/calls")"
[[ $(tail -n 2 "$work/fstab") == "# Btrfs swapfile for virtual memory floor
$work/swap/swapfile none swap defaults,pri=0 0 0" ]] || fail "fstab gets the swapfile entry" "$(<"$work/fstab")"
[[ $(cat "$work"/fstab.*.back) == 'UUID=x / btrfs defaults 0 0' ]] || fail "the old fstab is backed up"
[[ $(<"$work/zram/95-omarchy-zswap.conf") == "# Fast disk swap is active: disable zram so zswap manages compressed RAM
# without double compression or zram+disk LRU inversion.
[zram0]
host-memory-limit = 0" ]] || fail "zram is turned off for zswap" "$(<"$work/zram/95-omarchy-zswap.conf")"
pass "a real run: subvolume, NoCOW, mkswapfile 12288M, fstab entry and backup, swapon, zram off"

# Idempotent: a second run sees the swapfile and changes nothing.
mkdir -p "$work/swap"
: >"$work/swap/swapfile"
before=$(<"$work/fstab")
env PATH="$t/bin:$PATH" TOPO="$nvme" CALLS="$work/calls" OMARCHY_MEMINFO="$work/meminfo" OMARCHY_SWAPS="$work/swaps" \
  OMARCHY_FSTAB="$work/fstab" OMARCHY_SWAP_DIR="$work/swap" OMARCHY_ZRAM_ETC_DIR="$work/zram" \
  OMARCHY_ROOT_TOTAL_MIB=500000 OMARCHY_ROOT_AVAIL_MIB=400000 bash "$SCRIPT" >/dev/null
[[ $(<"$work/fstab") == "$before" ]] || fail "a second run leaves fstab alone"
pass "a second run changes nothing"

# OMARCHY_DRY_RUN=1 on an eligible machine plans the work and writes nothing at all.
dry=$t/dry
rm -rf "$dry"; mkdir -p "$dry/zram"
printf 'MemTotal: %d kB\n' $(( 12 * 1024 * 1024 )) >"$dry/meminfo"
printf '%s\n' "$swaps_zram" >"$dry/swaps"
printf 'UUID=x / btrfs defaults 0 0\n' >"$dry/fstab"
: >"$dry/calls"
env PATH="$t/bin:$PATH" TOPO="$nvme" CALLS="$dry/calls" OMARCHY_DRY_RUN=1 OMARCHY_MEMINFO="$dry/meminfo" OMARCHY_SWAPS="$dry/swaps" \
  OMARCHY_FSTAB="$dry/fstab" OMARCHY_SWAP_DIR="$dry/swap" OMARCHY_ZRAM_ETC_DIR="$dry/zram" \
  OMARCHY_ROOT_TOTAL_MIB=500000 OMARCHY_ROOT_AVAIL_MIB=400000 bash "$SCRIPT" >"$dry/out" 2>&1 || fail "a dry run exits 0" "$(<"$dry/out")"
for planned in "would create a 12288 MiB swapfile at $dry/swap/swapfile" "would update $dry/fstab" "would write $dry/zram/95-omarchy-zswap.conf"; do
  grep -Fq "$planned" "$dry/out" || fail "a dry run says '$planned'" "$(<"$dry/out")"
done
[[ ! -s $dry/calls && ! -e $dry/swap && -z $(ls "$dry/zram") && $(<"$dry/fstab") == 'UUID=x / btrfs defaults 0 0' &&
  -z $(compgen -G "$dry/fstab.*.back" || true) ]] || fail "a dry run writes nothing" "$(<"$dry/calls") $(ls -A "$dry")"
pass "OMARCHY_DRY_RUN=1 on an eligible machine prints the plan, exits 0 and writes no file"

# --- Real zram-generator with the zram-off drop-in ---------------------------

generator=/usr/lib/systemd/system-generators/zram-generator
if [[ -x $generator ]]; then
  gen=$t/zg
  mkdir -p "$gen/etc/systemd/zram-generator.conf.d" "$gen/proc" "$gen/out"
  cp "$ROOT/default/systemd/zram-generator.conf.d/90-omarchy.conf" "$gen/etc/systemd/zram-generator.conf.d/"
  printf '[zram0]\nhost-memory-limit = 0\n' >"$gen/etc/systemd/zram-generator.conf.d/95-omarchy-zswap.conf"
  printf 'MemTotal: %d kB\n' $(( 16 * 1024 * 1024 )) >"$gen/proc/meminfo"
  ZRAM_GENERATOR_ROOT=$gen prlimit --core=1:1 -- "$generator" "$gen/out" "$gen/out" "$gen/out" >"$gen/log" 2>&1 ||
    fail "zram-generator accepts the zram-off drop-in" "$(<"$gen/log")"
  [[ -z $(find "$gen/out" -name '*.swap' -o -name 'systemd-zram-setup@*') ]] ||
    fail "zram-generator emits no swap unit with host-memory-limit = 0" "$(find "$gen/out" -type f -o -type l)"
  pass "the real zram-generator emits no zram swap unit with 90-omarchy.conf + 95-omarchy-zswap.conf"
else
  skip "zram-generator is not installed here; skipped the zram-off drop-in check"
fi

# --- omarchy-apply-memory-profile: zswap and zram never both on --------------

profile=$t/profile
zs=$profile/zswap
swaps_file=$profile/swaps
profile_run() { # DISK_KIB ZRAM_KIB SLOW; leaves zswap files pre-set to the opposite state
  rm -rf "$profile"; mkdir -p "$zs"
  printf '%s' "${PRE:-N}" >"$zs/enabled"; echo 7 >"$zs/max_pool_percent"; echo N >"$zs/shrinker_enabled"
  printf 'Filename Type Size Used Priority\n' >"$swaps_file"
  (( $1 == 0 )) || printf '/swap/swapfile file %d 0 0\n' "$1" >>"$swaps_file"
  (( $2 == 0 )) || printf '/dev/zram0 partition %d 0 100\n' "$2" >>"$swaps_file"
  printf 'MemTotal: %d kB\n' $(( 16 * 1024 * 1024 )) >"$profile/meminfo"
  OMARCHY_MEMINFO="$profile/meminfo" OMARCHY_SWAPS="$swaps_file" OMARCHY_ROOT_SLOW_STORAGE="$3" \
    OMARCHY_SYSCTL_DIR="$profile/sysctl.d" OMARCHY_SYSTEM_RUNTIME_DIR="$profile/system" \
    OMARCHY_USER_RUNTIME_DIR="$profile/user" OMARCHY_OOMD_RUNTIME_DIR="$profile/oomd" \
    OMARCHY_ZRAM_ETC_DIR="$profile/zram-etc" OMARCHY_ZRAM_RUNTIME_DIR="$profile/zram-run" \
    OMARCHY_ZSWAP_SYSFS_DIR="$zs" bash "$ROOT/bin/omarchy-apply-memory-profile" >/dev/null
}
zswap_state() { echo "$(<"$zs/enabled")/$(<"$zs/max_pool_percent")/$(<"$zs/shrinker_enabled")"; }
oomd_limit() { awk -F= '$1 == "SwapUsedLimit" { print $2 }' "$profile/oomd/20-memory-profile.conf" 2>/dev/null || true; }

profile_run 16777216 0 0
[[ $(zswap_state) == Y/20/Y && -z $(oomd_limit) ]] || fail "16 GiB NVMe swapfile: zswap on, oomd default" "$(zswap_state) $(oomd_limit)"
profile_run 63543040 0 0
[[ $(zswap_state) == Y/20/Y && $(oomd_limit) == 26% ]] || fail "60.6 GiB NVMe hibernation swapfile: zswap on, oomd 26%" "$(zswap_state) $(oomd_limit)"
profile_run 536870912 0 0
[[ $(zswap_state) == Y/20/Y && $(oomd_limit) == 3% ]] || fail "512 GiB NVMe hibernation swapfile: oomd 3%, at most 16 GiB of swap used" "$(zswap_state) $(oomd_limit)"
pass "fast disk swap and no zram: zswap Y/20/Y; oomd default at 16 GiB, 26% at 60.6 GiB, 3% at 512 GiB"

for case in "16777216 8388604 0:disk swap and zram" "0 0 0:no disk swap" "16777216 0 1:slow storage" "0 8388604 0:zram only"; do
  read -r d z s _ <<<"${case%%:*}"
  PRE=Y profile_run "$d" "$z" "$s"
  [[ $(<"$zs/enabled") == N ]] || fail "zswap off with ${case#*:}" "$(zswap_state)"
done
pass "zswap is off with zram active, with no disk swap, and on slow storage"

# --- Snapshot boot: no disk swap and zram suppressed must fall back to zram --

# A Btrfs snapshot keeps 95-omarchy-zswap.conf and fstab but not the nested /swap
# subvolume, so disk swap is gone while zram is still switched off.
snap=$t/snap
snap_run() { # DISK_KIB ZRAM_KIB: runs live with stubbed systemctl and sysctl, zswap pre-set to Y
  rm -rf "$snap"; mkdir -p "$snap/zswap" "$snap/bin" "$snap/zram-etc"
  printf Y >"$snap/zswap/enabled"; echo 20 >"$snap/zswap/max_pool_percent"; echo Y >"$snap/zswap/shrinker_enabled"
  printf '[zram0]\nhost-memory-limit = 0\n' >"$snap/zram-etc/95-omarchy-zswap.conf"
  printf 'Filename Type Size Used Priority\n' >"$snap/swaps"
  (( $1 == 0 )) || printf '/swap/swapfile file %d 0 0\n' "$1" >>"$snap/swaps"
  (( $2 == 0 )) || printf '/dev/zram0 partition %d 0 100\n' "$2" >>"$snap/swaps"
  printf 'MemTotal: %d kB\n' $(( 16 * 1024 * 1024 )) >"$snap/meminfo"
  cat >"$snap/bin/systemctl" <<SH
#!/bin/bash
echo "\$*" >>"$snap/calls"
[[ \$1 == is-active && \$* == *systemd-* ]] && exit 3
exit 0
SH
  cat >"$snap/bin/sysctl" <<SH
#!/bin/bash
echo "sysctl \$*" >>"$snap/calls"
exit 0
SH
  chmod +x "$snap/bin/systemctl" "$snap/bin/sysctl"
  : >"$snap/calls"
  PATH="$snap/bin:$PATH" OMARCHY_APPLY_LIVE=1 \
    OMARCHY_MEMINFO="$snap/meminfo" OMARCHY_SWAPS="$snap/swaps" OMARCHY_ROOT_SLOW_STORAGE=0 \
    OMARCHY_SYSCTL_DIR="$snap/sysctl.d" OMARCHY_SYSTEM_RUNTIME_DIR="$snap/system" \
    OMARCHY_SYSTEM_ETC_DIR="$snap/etc-system" OMARCHY_USER_RUNTIME_DIR="$snap/user" \
    OMARCHY_OOMD_RUNTIME_DIR="$snap/oomd" OMARCHY_ZRAM_ETC_DIR="$snap/zram-etc" \
    OMARCHY_ZRAM_RUNTIME_DIR="$snap/zram-run" OMARCHY_ZSWAP_SYSFS_DIR="$snap/zswap" \
    bash "$ROOT/bin/omarchy-apply-memory-profile" >/dev/null
}
fallback_conf=$snap/zram-run/99-omarchy-zram-fallback.conf

snap_run 0 0
[[ $(<"$fallback_conf") == "# Generated by omarchy-apply-memory-profile; do not edit.
[zram0]
host-memory-limit = none" ]] || fail "a snapshot boot writes the zram fallback drop-in" "$(cat "$fallback_conf" 2>&1)"
[[ $(grep -E '^(daemon-reload|start )' "$snap/calls") == $'daemon-reload\nstart dev-zram0.swap' ]] ||
  fail "a snapshot boot reloads systemd and starts zram" "$(<"$snap/calls")"
[[ $(<"$snap/zswap/enabled") == N ]] || fail "a snapshot boot leaves zswap off" "$(<"$snap/zswap/enabled")"
pass "snapshot boot (no disk swap, zram off): fallback drop-in written, zram started, zswap N"

snap_run 16777216 0
[[ ! -e $fallback_conf && ! -e $snap/zram-run ]] || fail "a normal boot with disk swap removes a stale fallback"
mkdir -p "$snap/zram-run"
printf 'stale\n' >"$fallback_conf"
env PATH="$snap/bin:$PATH" OMARCHY_APPLY_LIVE=1 OMARCHY_MEMINFO="$snap/meminfo" OMARCHY_SWAPS="$snap/swaps" \
  OMARCHY_ROOT_SLOW_STORAGE=0 OMARCHY_SYSCTL_DIR="$snap/sysctl.d" OMARCHY_SYSTEM_RUNTIME_DIR="$snap/system" \
  OMARCHY_SYSTEM_ETC_DIR="$snap/etc-system" OMARCHY_USER_RUNTIME_DIR="$snap/user" OMARCHY_OOMD_RUNTIME_DIR="$snap/oomd" \
  OMARCHY_ZRAM_ETC_DIR="$snap/zram-etc" OMARCHY_ZRAM_RUNTIME_DIR="$snap/zram-run" OMARCHY_ZSWAP_SYSFS_DIR="$snap/zswap" \
  bash "$ROOT/bin/omarchy-apply-memory-profile" >/dev/null
[[ ! -e $fallback_conf ]] || fail "active disk swap removes a stale zram fallback drop-in"
[[ $(<"$snap/zswap/enabled") == Y ]] || fail "active disk swap puts zswap on"
pass "normal boot with active disk swap removes a stale zram fallback and keeps zswap on"

snap_run 0 8388604
[[ ! -e $fallback_conf ]] || fail "active zram needs no fallback drop-in"
rm -rf "$snap/zram-etc"
mkdir -p "$snap/zram-etc"
printf 'Filename Type Size Used Priority\n' >"$snap/swaps"   # no swap at all, but no zram-off drop-in
env PATH="$snap/bin:$PATH" OMARCHY_APPLY_LIVE=1 OMARCHY_MEMINFO="$snap/meminfo" OMARCHY_SWAPS="$snap/swaps" \
  OMARCHY_SYSCTL_DIR="$snap/sysctl.d" OMARCHY_SYSTEM_RUNTIME_DIR="$snap/system" OMARCHY_ROOT_SLOW_STORAGE=0 \
  OMARCHY_SYSTEM_ETC_DIR="$snap/etc-system" OMARCHY_USER_RUNTIME_DIR="$snap/user" OMARCHY_OOMD_RUNTIME_DIR="$snap/oomd" \
  OMARCHY_ZRAM_ETC_DIR="$snap/zram-etc" OMARCHY_ZRAM_RUNTIME_DIR="$snap/zram-run" OMARCHY_ZSWAP_SYSFS_DIR="$snap/zswap" \
  bash "$ROOT/bin/omarchy-apply-memory-profile" >/dev/null
[[ ! -e $fallback_conf ]] || fail "no zswap drop-in means no fallback drop-in"
! grep -qE '^(daemon-reload|start )' "$snap/calls" || fail "no zswap drop-in means no zram start" "$(<"$snap/calls")"
pass "active zram, or no zram-off drop-in: no fallback drop-in and no zram start"

# Real zram-generator: the /run fallback beats the /etc zram-off drop-in.
if [[ -x $generator ]]; then
  gen=$t/zg-fallback
  mkdir -p "$gen/etc/systemd/zram-generator.conf.d" "$gen/run/systemd/zram-generator.conf.d" "$gen/proc" "$gen/out"
  cp "$ROOT/default/systemd/zram-generator.conf.d/90-omarchy.conf" "$gen/etc/systemd/zram-generator.conf.d/"
  printf '[zram0]\nhost-memory-limit = 0\n' >"$gen/etc/systemd/zram-generator.conf.d/95-omarchy-zswap.conf"
  printf '[zram0]\nhost-memory-limit = none\n' >"$gen/run/systemd/zram-generator.conf.d/99-omarchy-zram-fallback.conf"
  printf 'MemTotal: %d kB\n' $(( 16 * 1024 * 1024 )) >"$gen/proc/meminfo"
  ZRAM_GENERATOR_ROOT=$gen prlimit --core=1:1 -- "$generator" "$gen/out" "$gen/out" "$gen/out" >"$gen/log" 2>&1 ||
    fail "zram-generator accepts the fallback drop-in" "$(<"$gen/log")"
  [[ -n $(find "$gen/out" -name 'dev-zram0.swap') ]] ||
    fail "zram-generator emits dev-zram0.swap with the /run fallback" "$(find "$gen/out" -type f -o -type l)"
  pass "the real zram-generator emits dev-zram0.swap when 99-omarchy-zram-fallback.conf overrides 95-omarchy-zswap.conf"
else
  skip "zram-generator is not installed here; skipped the fallback drop-in check"
fi

# Without a fake sysfs and off a real boot, the real /sys is never touched.
rm -rf "$profile"; mkdir -p "$profile"
printf 'MemTotal: 16777216 kB\n' >"$profile/meminfo"
before=$(cat /sys/module/zswap/parameters/enabled 2>/dev/null || echo none)
env -u OMARCHY_ZSWAP_SYSFS_DIR OMARCHY_MEMINFO="$profile/meminfo" OMARCHY_SWAPS="$swaps_file" OMARCHY_ROOT_SLOW_STORAGE=0 \
  OMARCHY_SYSCTL_DIR="$profile/sysctl.d" OMARCHY_SYSTEM_RUNTIME_DIR="$profile/system" \
  OMARCHY_USER_RUNTIME_DIR="$profile/user" OMARCHY_OOMD_RUNTIME_DIR="$profile/oomd" \
  OMARCHY_ZRAM_ETC_DIR="$profile/zram-etc" OMARCHY_ZRAM_RUNTIME_DIR="$profile/zram-run" \
  bash "$ROOT/bin/omarchy-apply-memory-profile" >/dev/null
[[ $(cat /sys/module/zswap/parameters/enabled 2>/dev/null || echo none) == "$before" ]] || fail "a test run never writes the real zswap sysfs"
pass "off a real boot the real zswap sysfs is left alone"

# --- Mutation tests: every gate and constant must be load-bearing ------------

original=$(run_scenarios)
mapfile -t mutants <<'MUTANTS'
target_mib=24576 => target_mib=20480
max_swap_mib=16384 => max_swap_mib=12288
min_swap_mib=4096 => min_swap_mib=2048
min_total_mib=131072 => min_total_mib=65536
min_avail_mib=40960 => min_avail_mib=20480
5 * swap_mib => 2 * swap_mib
root_total_mib >= min_total_mib => root_total_mib > min_total_mib
root_avail_mib >= need_mib => root_avail_mib > need_mib
(( ram_mib < target_mib )) => (( ram_mib <= target_mib ))
grep -qx crypt => grep -qxv crypt
$rota == 0 && => $rota != 9 &&
$rm == 0 && => 
$name != mmcblk* => $name != nomatch*
( $tran == nvme || $tran == sata ) => ( $tran == nvme )
(( disks > 0 )) => true
[[ $(findmnt -no FSTYPE / 2>/dev/null || true) == btrfs ]] => true
NR > 1 && => NR > 99 &&
$3 == "swap" => $3 == "swapx"
[[ -e $swap_dir/swapfile ]] => false
MUTANTS
killed=0
for row in "${mutants[@]}"; do
  from=${row%% => *} to=${row#* => }
  src=$(<"$SCRIPT")
  [[ $src == *"$from"* ]] || fail "mutant source text exists" "$from"
  printf '%s\n' "${src/"$from"/$to}" >"$t/mutant"
  if [[ $(SCRIPT_UNDER_TEST=$t/mutant run_scenarios) != "$original" ]]; then
    killed=$(( killed + 1 ))
  else
    fail "mutant survived" "$from -> $to"
  fi
done
pass "mutation: ${killed}/${#mutants[@]} mutants of omarchy-setup-disk-swap killed (100%)"
