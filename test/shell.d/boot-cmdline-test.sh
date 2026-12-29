#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-cmdline writes each named group of kernel parameters in the
# format of every boot loader omarchy-boot-backend says is managed. A Limine
# machine must get exactly the drop-in its leaves wrote by hand before.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
cat >"$tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' $BOOT_MANAGED
SH
chmod +x "$tmp/bin/omarchy-boot-backend"

limine=$tmp/limine-entry-tool.d
cmdline=$tmp/cmdline.d

boot_cmdline() {
  BOOT_MANAGED=$managed PATH="$tmp/bin:$ROOT/bin:$PATH" \
    OMARCHY_BOOT_LIMINE_DROPINS="$limine" OMARCHY_BOOT_CMDLINE_DIR="$cmdline" \
    omarchy-boot-cmdline "$@"
}

managed=limine
boot_cmdline set t2-mac intel_iommu=on iommu=pt
[[ $(<"$limine/t2-mac.conf") == 'KERNEL_CMDLINE[default]+=" intel_iommu=on iommu=pt"' && ! -e $cmdline ]] ||
  fail "on Limine, set writes a Limine drop-in only" "$(cat "$limine/t2-mac.conf")"
[[ $(boot_cmdline get t2-mac) == "intel_iommu=on iommu=pt" ]] || fail "on Limine, get reads the drop-in back"
# A drop-in written before, with a comment over the line, reads the same.
printf '# Intel Panther Lake FRED support\nKERNEL_CMDLINE[default]+=" fred=on"\n' >"$limine/fred.conf"
[[ $(boot_cmdline get fred) == "fred=on" ]] || fail "get skips a drop-in's comments"
[[ -z $(boot_cmdline get missing) ]] || fail "get prints nothing for a group that is not set"
pass "on Limine, set and get use the drop-in format Limine's entry tool reads"

rm -rf "$limine" "$cmdline"
managed=systemd-boot
boot_cmdline set resume resume=UUID=1234 resume_offset=42
[[ $(<"$cmdline/resume.conf") == "resume=UUID=1234 resume_offset=42" && ! -e $limine ]] ||
  fail "on systemd-boot, set writes plain parameters only" "$(cat "$cmdline/resume.conf")"
[[ $(boot_cmdline get resume) == "resume=UUID=1234 resume_offset=42" ]] || fail "on systemd-boot, get reads them back"
printf '# kept for later\n' >"$cmdline/later.conf"
out=$(boot_cmdline get later) && [[ -z $out ]] || fail "on systemd-boot, get reads a group of only comments as empty"
pass "on systemd-boot, set and get use plain /etc/cmdline.d files"

# While a switch is on trial both loaders boot, so both files are kept, and
# unset removes the group from both.
rm -rf "$limine" "$cmdline"
managed="limine systemd-boot"
boot_cmdline set rtc-alarm rtc_cmos.use_acpi_alarm=1
[[ -f $limine/rtc-alarm.conf && -f $cmdline/rtc-alarm.conf ]] || fail "during a trial, set writes both loaders' files"
boot_cmdline unset rtc-alarm
[[ ! -e $limine/rtc-alarm.conf && ! -e $cmdline/rtc-alarm.conf ]] || fail "unset removes both loaders' files"
pass "during a trial, set keeps both loaders current and unset clears both"

# A bracket range follows the locale's collation, and Latvian sorts y outside
# a-z, so a Latvian LC_COLLATE rejected amd-gpu-memory and stopped the update.
latvian=$(locale -a 2>/dev/null | grep -i -m1 -E '^lv_LV\.utf-?8$' || true)
if [[ -n $latvian ]]; then
  LC_ALL=$latvian boot_cmdline get amd-gpu-memory >/dev/null || fail "a group name with y is valid in a Latvian locale"
  pass "a group name with y is valid in a Latvian locale"
else
  skip "no Latvian locale installed; skipping the locale probe"
fi

# has and remove inspect both loaders' files independently, handling quoted
# systemd-boot options, Limine tabs/fallback entries, and differing trial-boot
# copies without erasing sibling options.
rm -rf "$limine" "$cmdline"
mkdir -p "$limine" "$cmdline"
managed="limine systemd-boot"

printf 'msm.psr_enabled=1 systemd.setenv="FOO=hello world"\n' >"$cmdline/ux3407na.conf"
boot_cmdline has ux3407na msm.psr_enabled=1 || fail "has finds standalone parameter in systemd-boot drop-in"
boot_cmdline remove ux3407na msm.psr_enabled=1
[[ $(<"$cmdline/ux3407na.conf") == 'systemd.setenv="FOO=hello world"' ]] ||
  fail "remove preserves quoted systemd-boot options" "$(cat "$cmdline/ux3407na.conf")"
rc=0
boot_cmdline has ux3407na msm.psr_enabled=1 || rc=$?
(( rc == 1 )) || fail "has returns 1 after parameter is removed" "$rc"
pass "has and remove preserve quoted systemd-boot options"

printf 'systemd.setenv="FOO=msm.psr_enabled=1" bar=1\n' >"$cmdline/ux3407na.conf"
rc=0
boot_cmdline has ux3407na msm.psr_enabled=1 || rc=$?
(( rc == 1 )) || fail "has returns 1 for parameter inside a quoted value" "$rc"
boot_cmdline remove ux3407na msm.psr_enabled=1
[[ $(<"$cmdline/ux3407na.conf") == 'systemd.setenv="FOO=msm.psr_enabled=1" bar=1' ]] ||
  fail "remove leaves quoted parameter values untouched" "$(cat "$cmdline/ux3407na.conf")"
pass "has and remove ignore quoted parameter values"

rm -f "$cmdline/ux3407na.conf"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1\tqcom_aoss.prevent_aoss_sleep=1"\nKERNEL_CMDLINE[fallback]+=" msm.psr_enabled=1"\n' \
  >"$limine/ux3407na.conf"
boot_cmdline has ux3407na msm.psr_enabled=1 || fail "has finds tab-separated parameter in Limine drop-in"
boot_cmdline remove ux3407na msm.psr_enabled=1
[[ $(<"$limine/ux3407na.conf") == 'KERNEL_CMDLINE[default]+=" qcom_aoss.prevent_aoss_sleep=1"' ]] ||
  fail "remove strips Limine tab-separated and fallback PSR entries" "$(cat "$limine/ux3407na.conf")"
pass "has and remove handle Limine tabs and fallback entries"

printf 'msm.psr_enabled=1\n' >"$cmdline/ux3407na.conf"
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1 other_opt=1"\n' >"$limine/ux3407na.conf"
boot_cmdline remove ux3407na msm.psr_enabled=1
[[ ! -e $cmdline/ux3407na.conf ]] || fail "trial boot remove deletes empty systemd-boot drop-in"
[[ $(<"$limine/ux3407na.conf") == 'KERNEL_CMDLINE[default]+=" other_opt=1"' ]] ||
  fail "trial boot remove keeps sibling option in Limine drop-in" "$(cat "$limine/ux3407na.conf")"
pass "trial boot remove updates systemd-boot and Limine drop-ins independently"

# Unreadable drop-ins return an error (exit 2) instead of silently succeeding.
if (( EUID != 0 )); then
  printf 'msm.psr_enabled=1\n' >"$cmdline/unreadable.conf"
  chmod 000 "$cmdline/unreadable.conf"
  rc=0
  boot_cmdline has unreadable msm.psr_enabled=1 2>/dev/null || rc=$?
  (( rc == 2 )) || fail "has returns 2 on unreadable drop-in" "$rc"
  rc=0
  boot_cmdline remove unreadable msm.psr_enabled=1 2>/dev/null || rc=$?
  (( rc == 2 )) || fail "remove returns 2 on unreadable drop-in" "$rc"
  chmod 644 "$cmdline/unreadable.conf"
  pass "has and remove report unreadable drop-ins with exit 2"
else
  skip "running as root; skipping unreadable drop-in checks"
fi
