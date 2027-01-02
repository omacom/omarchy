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
if [[ -n $BOOT_MANAGED ]]; then
  printf '%s\n' $BOOT_MANAGED
fi
exit "${BOOT_STATUS:-0}"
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

# The installer can write hardware parameters before installing Limine.
managed=none
boot_cmdline set early psr=1
[[ $(<"$limine/early.conf") == 'KERNEL_CMDLINE[default]+=" psr=1"' && ! -e $cmdline/early.conf ]] ||
  fail "an explicit none uses the early installer format"
pass "before loader installation, set writes Limine parameters"

printf 'KERNEL_CMDLINE[default]+=" original"\n' >"$limine/saved.conf"
printf 'previous\n' >"$cmdline/saved.conf"
for managed in "" unknown "limine unknown" "systemd-boot limine"; do
  if boot_cmdline set saved changed 2>"$tmp/error"; then
    fail "set refuses an invalid loader list"
  fi
  [[ -s $tmp/error ]] || fail "set explains a failed lookup"
done
for managed in "" limine systemd-boot none; do
  if BOOT_STATUS=1 boot_cmdline set saved changed 2>"$tmp/error"; then
    fail "set refuses a failed lookup even if it printed a loader"
  fi
done
[[ $(<"$limine/saved.conf") == 'KERNEL_CMDLINE[default]+=" original"' && $(<"$cmdline/saved.conf") == previous ]] ||
  fail "neither group changes on a failed lookup"
[[ ! -e $limine/saved.conf.new && ! -e $cmdline/saved.conf.new ]] || fail "set stages no file before validating the list"
pass "set checks the complete reply before writing parameters"

managed=""
[[ $(BOOT_STATUS=1 boot_cmdline get saved) == original ]] || fail "get can still read an old Limine group"
BOOT_STATUS=1 boot_cmdline unset saved
[[ ! -e $limine/saved.conf && ! -e $cmdline/saved.conf ]] || fail "unset removes both files without a loader"
pass "cleanup can still find and remove saved parameters"

# Selective unset removes only verified managed drop-ins and leaves custom,
# symlinked, or unmanaged files untouched.
rm -rf "$limine" "$cmdline"
mkdir -p "$limine" "$cmdline"
managed=systemd-boot
printf 'KERNEL_CMDLINE[default]+=" msm.psr_enabled=1"\n' >"$limine/psr.conf"
printf 'msm.psr_enabled=1\n' >"$cmdline/psr.conf"
printf 'msm.psr_enabled=1 foo=bar\n' >"$cmdline/custom.conf"
ln -s /dev/null "$cmdline/masked.conf"
boot_cmdline unset psr --if-exact msm.psr_enabled=1
boot_cmdline unset custom --if-exact msm.psr_enabled=1
boot_cmdline unset masked --if-exact msm.psr_enabled=1
[[ -e $limine/psr.conf && ! -e $cmdline/psr.conf && -e $cmdline/custom.conf && -L $cmdline/masked.conf ]] ||
  fail "unset --if-exact removes only exact managed drop-ins"
pass "unset --if-exact preserves unmanaged, customized, and masked files"

# A bracket range follows the locale's collation, and Latvian sorts y outside
# a-z, so a Latvian LC_COLLATE rejected amd-gpu-memory and stopped the update.
latvian=$(locale -a 2>/dev/null | grep -i -m1 -E '^lv_LV\.utf-?8$' || true)
if [[ -n $latvian ]]; then
  LC_ALL=$latvian boot_cmdline get amd-gpu-memory >/dev/null || fail "a group name with y is valid in a Latvian locale"
  pass "a group name with y is valid in a Latvian locale"
else
  skip "no Latvian locale installed; skipping the locale probe"
fi
