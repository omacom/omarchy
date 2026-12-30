#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

quirks_tsv="$ROOT/default/hardware/quirks.tsv"
apply_script="$ROOT/install/hardware/apply-hardware-quirks.sh"

# --- 1. Schema validation of default/hardware/quirks.tsv ----------------------

[[ -r $quirks_tsv ]] || fail "default/hardware/quirks.tsv exists and is readable"

declare -A seen_ids=()
row_count=0
line_no=0

while IFS= read -r raw_line || [[ -n $raw_line ]]; do
  (( line_no += 1 ))
  [[ -z $raw_line || $raw_line == \#* ]] && continue

  # Count TAB delimiters: 7 columns = 6 TABs.
  stripped=${raw_line//$'\t'/}
  tab_count=$(( ${#raw_line} - ${#stripped} ))
  (( tab_count == 6 )) || fail "quirks.tsv line $line_no must have 7 TAB-separated columns (found $((tab_count + 1)))" "$raw_line"

  IFS=$'\t' read -r id platform match_type match_pattern action target value <<<"$raw_line"

  (LC_ALL=C; [[ $id =~ ^[a-z0-9][a-z0-9._-]*$ ]]) || fail "quirks.tsv line $line_no has invalid id: $id"
  [[ -z ${seen_ids[$id]:-} ]] || fail "quirks.tsv line $line_no has duplicate id: $id"
  seen_ids[$id]=1

  case $platform in
    '*' | x86 | aarch64 | aarch64-apple | aarch64-qualcomm | aarch64-n1x | aarch64-gb10) ;;
    *) fail "quirks.tsv line $line_no has invalid platform: $platform" ;;
  esac

  case $match_type in
    always)
      [[ $match_pattern == "*" ]] || fail "quirks.tsv line $line_no always match must use '*' pattern: $match_pattern"
      ;;
    dmi | dt | pci)
      [[ -n $match_pattern ]] || fail "quirks.tsv line $line_no has empty match_pattern"
      ;;
    *)
      fail "quirks.tsv line $line_no has invalid match_type: $match_type"
      ;;
  esac

  case $action in
    modprobe | sysctl | udev | udev-once | cmdline)
      (LC_ALL=C; [[ $target =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]) ||
        fail "quirks.tsv line $line_no has invalid target for $action: $target"
      ;;
    pkg)
      [[ $target == "-" ]] || fail "quirks.tsv line $line_no pkg action must use '-' target: $target"
      ;;
    *)
      fail "quirks.tsv line $line_no has invalid action: $action"
      ;;
  esac

  [[ -n $value ]] || fail "quirks.tsv line $line_no has empty value"
  (( row_count += 1 ))
done <"$quirks_tsv"

(( row_count >= 10 )) || fail "quirks.tsv should contain migrated hardware quirks" "found: $row_count"
pass "default/hardware/quirks.tsv passes schema validation ($row_count entries)"

# --- Helper for mock environment ----------------------------------------------

make_mock_bin() {
  local dir=$1 arch=$2
  mkdir -p "$dir"

  cat >"$dir/uname" <<SH
#!/bin/bash
[[ \${1:-} == -m ]] && { printf '%s\n' "$arch"; exit 0; }
exec /usr/bin/uname "\$@"
SH

  cat >"$dir/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo limine
SH

  cat >"$dir/pacman" <<'SH'
#!/bin/bash
if [[ $1 == "-Q" ]]; then
  exit 1
fi
exit 0
SH

  chmod +x "$dir/uname" "$dir/omarchy-boot-backend" "$dir/pacman"
}

run_quirks() {
  local bin_dir=$1 sys_root=$2 proc_root=$3 root_prefix=$4 pkg_queue=$5 quirks_override=${6:-}
  OMARCHY_PATH="$ROOT" \
    OMARCHY_SYS_ROOT="$sys_root" \
    OMARCHY_PROC_ROOT="$proc_root" \
    OMARCHY_ROOT_PREFIX="$root_prefix" \
    OMARCHY_PKG_QUEUE_FILE="$pkg_queue" \
    OMARCHY_QUIRKS_FILE="$quirks_override" \
    PATH="$bin_dir:$ROOT/bin:$PATH" \
    bash -eE -c 'source "$1"' bash "$apply_script"
}

if (( EUID == 0 )); then
  skip "fixture root-prefix isolation tests require non-root EUID"
  exit 0
fi

# --- 2. Real quirks.tsv on x86 Lenovo Yoga Pro 7 + Intel BE200 ----------------

case1="$test_tmp/x86-yoga"
make_mock_bin "$case1/bin" x86_64
mkdir -p "$case1/sys/class/dmi/id" "$case1/proc" "$case1/root" \
  "$case1/sys/bus/pci/devices/0000:00:14.3"
printf 'LENOVO\n' >"$case1/sys/class/dmi/id/sys_vendor"
printf '83E2\n' >"$case1/sys/class/dmi/id/product_name"
printf 'Yoga Pro 7 14IAH10\n' >"$case1/sys/class/dmi/id/product_family"
printf '0x8086\n' >"$case1/sys/bus/pci/devices/0000:00:14.3/vendor"
printf '0x272b\n' >"$case1/sys/bus/pci/devices/0000:00:14.3/device"
printf '0x028000\n' >"$case1/sys/bus/pci/devices/0000:00:14.3/class"
: >"$case1/pkg.queue"

out1=$(run_quirks "$case1/bin" "$case1/sys" "$case1/proc" "$case1/root" "$case1/pkg.queue")

[[ $(<"$case1/root/etc/modprobe.d/lenovo-yoga-pro7-bass.conf") == "options snd-sof-intel-hda-generic hda_model=alc287-yoga9-bass-spk-pin" ]] ||
  fail "Yoga Pro 7 bass speaker modprobe quirk applied"
[[ $(<"$case1/root/etc/modprobe.d/iwlwifi-disable-eht.conf") == "options iwlwifi disable_11be=Y" ]] ||
  fail "Intel BE200 Wi-Fi 7 EHT modprobe quirk applied"
! grep -qx 'sof-firmware' "$case1/pkg.queue" || fail "sof-firmware stays in standalone intel/sof-firmware.sh for omarchy-iso"
! grep -qx 'asusctl' "$case1/pkg.queue" || fail "non-matching asusctl must not be queued"
! grep -qx 'broadcom-wl-dkms' "$case1/pkg.queue" || fail "non-matching broadcom-wl-dkms must not be queued"
[[ ! -e $case1/root/etc/udev/rules.d/99-omarchy-asus-z13-touchpad.rules ]] || fail "non-matching Z13 udev rule must not be written"
[[ ! -e $case1/root/etc/limine-entry-tool.d/qualcomm-snapdragon.conf ]] || fail "Qualcomm cmdline must not be written on x86"
grep -Fq "Applied hardware quirk: lenovo-yoga-pro7-bass-speakers" <<<"$out1" || fail "applied quirks are logged"
pass "x86 DMI + PCI quirks apply matching modprobe entries and skip non-matching ones"

# --- 3. Real quirks.tsv on x86 ASUS ROG Flow Z13 ------------------------------

case2="$test_tmp/x86-z13"
make_mock_bin "$case2/bin" x86_64
mkdir -p "$case2/sys/class/dmi/id" "$case2/proc" "$case2/root"
printf 'ASUSTeK COMPUTER INC.\n' >"$case2/sys/class/dmi/id/sys_vendor"
printf 'ROG Flow Z13 GZ302EA\n' >"$case2/sys/class/dmi/id/product_name"
printf 'ROG Flow Z13\n' >"$case2/sys/class/dmi/id/product_family"
: >"$case2/pkg.queue"

run_quirks "$case2/bin" "$case2/sys" "$case2/proc" "$case2/root" "$case2/pkg.queue" >/dev/null

grep -qx 'asusctl' "$case2/pkg.queue" || fail "ASUS ROG queues asusctl"
[[ -f $case2/root/etc/udev/rules.d/99-omarchy-asus-z13-touchpad.rules ]] || fail "ASUS Z13 writes touchpad udev rule"
grep -Fq 'ENV{ID_INPUT_TOUCHPAD_INTEGRATION}="internal"' "$case2/root/etc/udev/rules.d/99-omarchy-asus-z13-touchpad.rules" ||
  fail "ASUS Z13 udev rule contains internal touchpad integration"
! grep -qx 'qmk-hid' "$case2/pkg.queue" || fail "non-matching Framework 16 pkg must not be queued"
pass "x86 vendor+family+match DMI quirks apply for ASUS ROG Flow Z13"

# --- 4. Real quirks.tsv on aarch64-qualcomm ASUS Zenbook 14 UX3480QA ----------

case3="$test_tmp/qcom-ux3480qa"
make_mock_bin "$case3/bin" aarch64
mkdir -p "$case3/sys/class/dmi/id" "$case3/sys/firmware/efi" "$case3/proc/device-tree" "$case3/root"
printf 'asus,zenbook-14-ux3480qa\0qcom,x1p42100\0' >"$case3/proc/device-tree/compatible"
printf 'ASUSTeK COMPUTER INC.\n' >"$case3/sys/class/dmi/id/sys_vendor"
printf 'ASUS Zenbook 14 UX3480QA\n' >"$case3/sys/class/dmi/id/product_name"
printf 'Zenbook\n' >"$case3/sys/class/dmi/id/product_family"
: >"$case3/pkg.queue"

run_quirks "$case3/bin" "$case3/sys" "$case3/proc" "$case3/root" "$case3/pkg.queue" >/dev/null

grep -qx 'asus-zenbook-14-ux3480qa-audio' "$case3/pkg.queue" || fail "UX3480QA audio pkg queued on aarch64-qualcomm"
[[ -f $case3/root/etc/limine-entry-tool.d/qualcomm-snapdragon.conf ]] || fail "Qualcomm cmdline drop-in written"
grep -Fq 'clk_ignore_unused pd_ignore_unused arm64.nopauth systemd.tpm2_wait=0 iommu.passthrough=0' \
  "$case3/root/etc/limine-entry-tool.d/qualcomm-snapdragon.conf" || fail "Qualcomm cmdline drop-in has expected params"
! grep -qx 'asusctl' "$case3/pkg.queue" || fail "x86 quirks must be skipped on aarch64-qualcomm"
pass "aarch64-qualcomm DMI + always quirks apply pkg and cmdline and skip x86 quirks"

# --- 5. All actions (including sysctl & dt) + idempotency ---------------------

case4="$test_tmp/all-actions"
make_mock_bin "$case4/bin" aarch64
mkdir -p "$case4/sys/firmware/devicetree/base" "$case4/sys/firmware/efi" "$case4/proc" "$case4/root" \
  "$case4/sys/bus/pci/devices/0000:00:1f.3"
printf 'Vendor,Board-Test\0qcom,x1e80100\0' >"$case4/sys/firmware/devicetree/base/compatible"
printf '0x8086\n' >"$case4/sys/bus/pci/devices/0000:00:1f.3/vendor"
printf '0x7e28\n' >"$case4/sys/bus/pci/devices/0000:00:1f.3/device"
printf '0x040380\n' >"$case4/sys/bus/pci/devices/0000:00:1f.3/class"
: >"$case4/pkg.queue"

cat >"$case4/quirks.tsv" <<'TSV'
# Synthetic quirks exercising all match types and actions
test-dt-sysctl	aarch64-qualcomm	dt	vendor,board-test	sysctl	99-test-quirk.conf	vm.swappiness = 10
test-dt-udev	*	dt	other,board vendor,board-test	udev	99-test-quirk.rules	ACTION=="add", KERNEL=="test0", TAG+="uaccess"
test-dt-modprobe	aarch64-qualcomm	dt	vendor,board-test	modprobe	99-test-quirk.conf	options dummy numdummies=1
test-dt-cmdline	aarch64-qualcomm	dt	vendor,board-test	cmdline	test-quirk	quiet splash
test-dt-pkg	aarch64-qualcomm	dt	vendor,board-test	pkg	-	test-pkg-one test-pkg-two
test-pci-class	*	pci	--class 040100,040380 8086:*	pkg	-	test-pci-class-pkg
test-pci-wrong-class	*	pci	--class 028000 8086:*	pkg	-	test-pci-wrong-pkg
test-wrong-dt	aarch64-qualcomm	dt	vendor,other-board	sysctl	99-wrong.conf	vm.swappiness = 99
test-wrong-platform	x86	dt	vendor,board-test	sysctl	99-wrong-plat.conf	vm.swappiness = 99
TSV

first_out=$(run_quirks "$case4/bin" "$case4/sys" "$case4/proc" "$case4/root" "$case4/pkg.queue" "$case4/quirks.tsv")

[[ $(<"$case4/root/etc/sysctl.d/99-test-quirk.conf") == "vm.swappiness = 10" ]] || fail "dt sysctl quirk applied"
[[ $(<"$case4/root/etc/udev/rules.d/99-test-quirk.rules") == 'ACTION=="add", KERNEL=="test0", TAG+="uaccess"' ]] || fail "dt udev quirk applied"
[[ $(<"$case4/root/etc/modprobe.d/99-test-quirk.conf") == "options dummy numdummies=1" ]] || fail "dt modprobe quirk applied"
grep -Fq 'KERNEL_CMDLINE[default]+=" quiet splash"' "$case4/root/etc/limine-entry-tool.d/test-quirk.conf" || fail "dt cmdline quirk applied"
grep -qx 'test-pkg-one' "$case4/pkg.queue" && grep -qx 'test-pkg-two' "$case4/pkg.queue" || fail "dt pkg quirk queued all packages"
grep -qx 'test-pci-class-pkg' "$case4/pkg.queue" || fail "pci --class quirk queued matching class"
! grep -qx 'test-pci-wrong-pkg' "$case4/pkg.queue" || fail "pci --class quirk skipped non-matching class"
[[ ! -e $case4/root/etc/sysctl.d/99-wrong.conf ]] || fail "non-matching DT quirk skipped"
[[ ! -e $case4/root/etc/sysctl.d/99-wrong-plat.conf ]] || fail "non-matching platform quirk skipped"
grep -Fq "Applied hardware quirk: test-dt-sysctl" <<<"$first_out" || fail "first run logs file write"

# Capture inodes before second run to verify unchanged files are not rewritten.
sysctl_inode=$(stat -c '%i' "$case4/root/etc/sysctl.d/99-test-quirk.conf")
udev_inode=$(stat -c '%i' "$case4/root/etc/udev/rules.d/99-test-quirk.rules")
modprobe_inode=$(stat -c '%i' "$case4/root/etc/modprobe.d/99-test-quirk.conf")
cmdline_inode=$(stat -c '%i' "$case4/root/etc/limine-entry-tool.d/test-quirk.conf")

second_out=$(run_quirks "$case4/bin" "$case4/sys" "$case4/proc" "$case4/root" "$case4/pkg.queue" "$case4/quirks.tsv")

[[ $(stat -c '%i' "$case4/root/etc/sysctl.d/99-test-quirk.conf") == "$sysctl_inode" ]] || fail "idempotent run does not rewrite sysctl drop-in"
[[ $(stat -c '%i' "$case4/root/etc/udev/rules.d/99-test-quirk.rules") == "$udev_inode" ]] || fail "idempotent run does not rewrite udev rule"
[[ $(stat -c '%i' "$case4/root/etc/modprobe.d/99-test-quirk.conf") == "$modprobe_inode" ]] || fail "idempotent run does not rewrite modprobe drop-in"
[[ $(stat -c '%i' "$case4/root/etc/limine-entry-tool.d/test-quirk.conf") == "$cmdline_inode" ]] || fail "idempotent run does not rewrite cmdline drop-in"
(( $(wc -l <"$case4/root/etc/sysctl.d/99-test-quirk.conf") == 1 )) || fail "idempotent run does not duplicate lines"
! grep -Fq "Applied hardware quirk: test-dt-sysctl" <<<"$second_out" || fail "idempotent run does not re-log unchanged sysctl quirk"
! grep -Fq "Applied hardware quirk: test-dt-cmdline" <<<"$second_out" || fail "idempotent run does not re-log unchanged cmdline quirk"
pass "DT fallback, all 5 actions, and idempotent re-execution pass"

# --- 6. Security: EUID == 0 ignores OMARCHY_SYS_ROOT / OMARCHY_ROOT_PREFIX ---

if (( EUID == 0 )) || unshare --user --map-root-user true 2>/dev/null; then
  root_runner=()
  (( EUID == 0 )) || root_runner=(unshare --user --map-root-user)

  hostile="$test_tmp/hostile-root"
  mkdir -p "$hostile/root" "$hostile/sys/class/dmi/id" "$hostile/proc"
  printf 'hostile-probe\t*\talways\t*\tsysctl\t99-hostile.conf\tvm.swappiness = 1\n' >"$hostile/quirks.tsv"

  # As root (in a user namespace where real /etc is read-only / unowned),
  # OMARCHY_ROOT_PREFIX and OMARCHY_QUIRKS_FILE must be ignored.
  OMARCHY_PATH="$ROOT" \
    OMARCHY_SYS_ROOT="$hostile/sys" \
    OMARCHY_PROC_ROOT="$hostile/proc" \
    OMARCHY_ROOT_PREFIX="$hostile/root" \
    OMARCHY_QUIRKS_FILE="$hostile/quirks.tsv" \
    PATH="$ROOT/bin:$PATH" \
    "${root_runner[@]}" bash -eE -c 'source "$1"' bash "$apply_script" >/dev/null 2>&1 || true

  [[ ! -e $hostile/root/etc/sysctl.d/99-hostile.conf ]] ||
    fail "root must ignore OMARCHY_ROOT_PREFIX and OMARCHY_QUIRKS_FILE"
  pass "EUID == 0 ignores OMARCHY_SYS_ROOT, OMARCHY_PROC_ROOT, OMARCHY_ROOT_PREFIX, and OMARCHY_QUIRKS_FILE"
else
  skip "no unprivileged user namespace; skipping EUID == 0 fixture-override probe"
fi

# --- 7. Deferred image build accepts apply-hardware-quirks.sh in all.sh -------

if (( EUID == 0 )); then
  skip "running as root; skipping unprivileged deferred hardware enumeration check"
else
  defer_root="$test_tmp/defer-image"
  mkdir -p "$defer_root/var/lib/omarchy/image" "$defer_root/etc/systemd/system"
  chmod 755 "$defer_root/var/lib/omarchy/image"
  printf 'format=1\nplatform=x86\n' >"$defer_root/var/lib/omarchy/image/target"
  chmod 644 "$defer_root/var/lib/omarchy/image/target"
  (
    OMARCHY_INSTALL="$ROOT/install"
    OMARCHY_IMAGE_ROOT="$defer_root"
    source "$ROOT/install/helpers/image-target.sh"
    omarchy_image_init && omarchy_image_read_manifest && omarchy_image_defer_hardware >/dev/null
  ) || fail "omarchy_image_defer_hardware accepts apply-hardware-quirks.sh in hardware/all.sh"
  grep -qx 'install/hardware/apply-hardware-quirks.sh' "$defer_root/var/lib/omarchy/image/deferred-steps" ||
    fail "deferred-steps includes install/hardware/apply-hardware-quirks.sh"
  grep -qx 'install/hardware/intel/sof-firmware.sh' "$defer_root/var/lib/omarchy/image/deferred-steps" ||
    fail "deferred-steps keeps standalone install/hardware/intel/sof-firmware.sh for omarchy-iso"
  pass "image build hardware deferral includes install/hardware/apply-hardware-quirks.sh and intel/sof-firmware.sh"
fi

# --- 8. Read-only /etc fails loudly instead of reporting quirk applied --------

if (( EUID == 0 )); then
  skip "running as root; skipping read-only directory write-failure test"
else
  ro_case="$test_tmp/ro-etc"
  make_mock_bin "$ro_case/bin" x86_64
  mkdir -p "$ro_case/sys/bus/pci/devices/0000:00:14.3" "$ro_case/proc" "$ro_case/root/etc/modprobe.d"
  printf '0x8086\n' >"$ro_case/sys/bus/pci/devices/0000:00:14.3/vendor"
  printf '0x272b\n' >"$ro_case/sys/bus/pci/devices/0000:00:14.3/device"
  printf '0x028000\n' >"$ro_case/sys/bus/pci/devices/0000:00:14.3/class"
  : >"$ro_case/pkg.queue"
  chmod 0555 "$ro_case/root/etc/modprobe.d"

  ro_status=0
  ro_out=$(run_quirks "$ro_case/bin" "$ro_case/sys" "$ro_case/proc" "$ro_case/root" "$ro_case/pkg.queue" 2>&1) || ro_status=$?
  chmod 0755 "$ro_case/root/etc/modprobe.d"

  (( ro_status != 0 )) || fail "read-only /etc/modprobe.d must fail apply-hardware-quirks.sh" "$ro_out"
  ! grep -Fq "Applied hardware quirk: intel-wifi7-disable-eht" <<<"$ro_out" ||
    fail "failed write must not log quirk as applied" "$ro_out"
  [[ ! -e $ro_case/root/etc/modprobe.d/iwlwifi-disable-eht.conf ]] ||
    fail "target file must not exist after failed write"
  pass "read-only /etc/modprobe.d fails non-zero without reporting quirk applied"
fi
