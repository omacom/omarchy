#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Exercise the actual MMIO save/restore logic on a regular file standing in
# for resource0. No root, real PCI device, or sleep transition is touched.
python3 - "$ROOT/default/apple/macbook81-lpss.py" <<'PY'
import importlib.util
import pathlib
import struct
import sys
import tempfile
import unittest

sys.dont_write_bytecode = True

spec = importlib.util.spec_from_file_location("macbook81_lpss", sys.argv[1])
lpss = importlib.util.module_from_spec(spec)
spec.loader.exec_module(lpss)


class LPSSRecovery(unittest.TestCase):
    def test_reject_other_pci_function(self):
        with tempfile.TemporaryDirectory() as work:
            with self.assertRaisesRegex(ValueError, "unrecognized LPSS controller"):
                lpss.process("save", "0000:00:15.5", pathlib.Path(work) / "snap")

    def test_reject_malformed_snapshot_before_opening_pci(self):
        with tempfile.TemporaryDirectory() as work:
            snapshot = pathlib.Path(work) / "snap"
            snapshot.write_text("12345678 00000003\n")
            with self.assertRaisesRegex(ValueError, "invalid LPSS register snapshot"):
                lpss.process("restore", lpss.SPI_PCI, snapshot)

    def test_reject_inactive_controller(self):
        with tempfile.TemporaryDirectory() as work:
            resource = pathlib.Path(work) / lpss.SPI_PCI / "resource0"
            resource.parent.mkdir(parents=True)
            resource.write_bytes(bytes(4096))
            with self.assertRaisesRegex(ValueError, "controller not active"):
                lpss.process("save", lpss.SPI_PCI, pathlib.Path(work) / "snap", work)

    def test_full_save_and_restore(self):
        with tempfile.TemporaryDirectory() as work:
            resource = pathlib.Path(work) / lpss.SPI_PCI / "resource0"
            resource.parent.mkdir(parents=True)
            raw = bytearray(4096)
            values = [0x80190005, 3, 0, 0, 0x800, 0x800, 3, 0, 0]
            for offset, value in zip(lpss.OFFSETS, values):
                struct.pack_into("<I", raw, offset, value)
            resource.write_bytes(raw)
            snapshot = pathlib.Path(work) / "snap"
            self.assertEqual(lpss.process("save", lpss.SPI_PCI, snapshot, work), values)
            self.assertEqual(lpss.read_snapshot(snapshot), values)
            resource.write_bytes(bytes(4096))
            self.assertEqual(lpss.process("restore", lpss.SPI_PCI, snapshot, work), values)
            restored = resource.read_bytes()
            self.assertEqual([struct.unpack_from("<I", restored, o)[0] for o in lpss.OFFSETS], values)


if __name__ == "__main__":
    unittest.main(argv=[sys.argv[0]])
PY

pass "MacBook8,1 LPSS MMIO validation, save, and restore"

setup="$ROOT/bin/omarchy-setup-macbook81-s3"
hook_source="$ROOT/default/systemd/system-sleep/omarchy-macbook81-s3"
test_tmp=$(mktemp -d)
trap 'chmod -R u+rwX "$test_tmp"; rm -rf "$test_tmp"' EXIT
machine="$test_tmp/machine"
spi=0000:00:15.4

# The scratch root is for tests only: real root must never be steered by it.
mkdir -p "$machine/sys/class/dmi/id"
echo "Decoy" >"$machine/sys/class/dmi/id/product_name"
as_root=()
(( EUID == 0 )) || as_root=(unshare --user --map-root-user)
if (( EUID == 0 )) || "${as_root[@]}" true 2>/dev/null; then
  status=$(OMARCHY_MACBOOK81_S3_TEST_ROOT="$machine" "${as_root[@]}" bash "$setup" status)
  [[ $status != *Decoy* ]] || fail "root ignores the test root" "$status"
  pass "root ignores the test root"
else
  skip "root ignores the test root (no user namespaces)"
fi
if (( EUID == 0 )); then
  skip "MacBook8,1 setup command and sleep hook (root would use the real system paths)"
  exit 0
fi
require_command systemd-analyze

# --- A MacBook8,1 whose system paths only root (the sudo stub) can write --------

mkdir "$test_tmp/bin"
stub() {
  { echo '#!/bin/bash'; cat; } >"$test_tmp/bin/$1"
  chmod +x "$test_tmp/bin/$1"
}
stub sudo <<'SH'
echo "$*" >>"$TEST_LOG.sudo"
chmod -R u+w "$MACHINE/usr" "$MACHINE/sys"
status=0
"$@" || status=$?
chmod -R u-w "$MACHINE/usr" "$MACHINE/sys"
exit "$status"
SH
export MACHINE=$machine TEST_LOG="$test_tmp/calls" FAIL=""
export SPI_DEVICE="$machine/sys/bus/pci/devices/$spi" SPI_DRIVER="$machine/sys/bus/pci/drivers/pxa2xx_spi_pci"
installed_hook="$machine/usr/lib/systemd/system-sleep/omarchy-macbook81-s3"
installed_lib="$machine/usr/local/lib/omarchy/macbook81-s3/lpss.py"
mem_sleep="$machine/sys/power/mem_sleep"

new_machine() {
  FAIL=""
  chmod -R u+rwX "$machine"
  rm -rf "$machine"
  mkdir -p "$machine"/{proc/bus/input,run,usr/lib,sys/power,sys/class/dmi/id} \
    "$machine"/etc/{default,kernel,cmdline.d,limine-entry-tool.d,systemd/sleep.conf.d} "$SPI_DEVICE" "$SPI_DRIVER"
  echo "MacBook8,1" >"$machine/sys/class/dmi/id/product_name"
  echo "s2idle [deep]" >"$mem_sleep"
  echo "root=/dev/mapper/root rw initcall_blacklist=dw_pci_driver_init" >"$machine/proc/cmdline"
  echo 'N: Name="Apple SPI Keyboard"' >"$machine/proc/bus/input/devices"
  ln -s "$SPI_DRIVER" "$SPI_DEVICE/driver"
  : >"$SPI_DRIVER/bind"
  : >"$SPI_DRIVER/unbind"
  : >"$TEST_LOG"
  : >"$TEST_LOG.sudo"
}

# --- The setup command -----------------------------------------------------------

run_setup() {
  chmod -R u-w "$machine/usr" "$machine/sys"
  PATH="$test_tmp/bin:$PATH" OMARCHY_MACBOOK81_S3_TEST_ROOT="$machine" \
    "$setup" "$@" >"$test_tmp/out" 2>&1
}

enabled_machine() {
  new_machine
  run_setup enable || fail "a desktop user enables the recovery hook" "$(cat "$test_tmp/out")"
}

new_machine
run_setup status || fail "status works for a desktop user" "$(cat "$test_tmp/out")"
[[ $(cat "$test_tmp/out") == *"MacBook8,1"*"SPI PIO: present"*"Hook: absent"* && ! -s $TEST_LOG.sudo ]] ||
  fail "status reports without sudo" "$(cat "$test_tmp/out" "$TEST_LOG.sudo")"
pass "status reports without sudo"

enabled_machine
cmp "$installed_hook" "$hook_source" && cmp "$installed_lib" "$ROOT/default/apple/macbook81-lpss.py" &&
  [[ -x $installed_hook && $(cat "$mem_sleep") == "s2idle [deep]" ]] ||
  fail "enable installs the hook and its helper and leaves the sleep mode alone"
pass "a desktop user enables the recovery hook"

refuses_enable() {
  if run_setup enable; then fail "enable refuses $1" "$(cat "$test_tmp/out")"; fi
  [[ ! -s $TEST_LOG.sudo ]] || fail "enable changes nothing on $1" "$(cat "$TEST_LOG.sudo")"
}
new_machine
echo "MacBook9,1" >"$machine/sys/class/dmi/id/product_name"
refuses_enable "another model"
new_machine
echo "root=/dev/mapper/root rw" >"$machine/proc/cmdline"
refuses_enable "a boot without the SPI PIO workaround"
new_machine
echo "[s2idle]" >"$mem_sleep"
refuses_enable "a kernel without deep sleep"
new_machine
mkdir -p "${installed_hook%/*}"
echo "someone else's" >"$installed_hook"
refuses_enable "a hook it did not install"
pass "enable refuses other models, a missing workaround, no deep sleep and a foreign hook"

enabled_machine
run_setup disable || fail "a desktop user disables the recovery hook" "$(cat "$test_tmp/out")"
[[ ! -e $installed_hook && ! -e $installed_lib && $(cat "$mem_sleep") == "s2idle" ]] ||
  fail "disable switches to s2idle and removes the hook and its helper" "$(cat "$mem_sleep")"
pass "a desktop user disables the recovery hook"

refuses_disable() {
  if run_setup disable; then fail "disable refuses $1" "$(cat "$test_tmp/out")"; fi
  [[ -e $installed_hook && -e $installed_lib ]] || fail "the hook stays with $1"
  [[ $(cat "$test_tmp/out") == *"$2"* ]] || fail "disable names the cause: $1" "$(cat "$test_tmp/out")"
}

# Every source of the next boot's command line, for either boot loader.
while IFS='|' read -r file line; do
  enabled_machine
  chmod -R u+w "$machine/usr"
  mkdir -p "$(dirname "$machine/$file")"
  printf '# a comment\n%s\n' "$line" >"$machine/$file"
  refuses_disable "deep sleep set in $file" "/$file"
done <<'CONFIGS'
etc/default/limine|KERNEL_CMDLINE[default]+=" quiet mem_sleep_default=deep"
etc/limine-entry-tool.conf|KERNEL_CMDLINE[default]="mem_sleep_default=deep"
etc/limine-entry-tool.d/sleep.conf|KERNEL_CMDLINE[default]+=" mem_sleep_default=deep"
usr/share/limine-entry-tool.d/sleep.conf|KERNEL_CMDLINE[default]+=" mem_sleep_default=deep"
etc/kernel/cmdline|root=/dev/mapper/root rw mem_sleep_default=deep
etc/cmdline.d/sleep.conf|mem_sleep_default=deep
CONFIGS
pass "disable refuses deep sleep set for the next boot, whichever the boot loader"

enabled_machine
echo "root=/dev/mapper/root mem_sleep_default=deep initcall_blacklist=dw_pci_driver_init" >"$machine/proc/cmdline"
refuses_disable "a running kernel booted into deep sleep" "reboot"
pass "disable refuses while the running kernel was booted into deep sleep"

enabled_machine
printf '[Sleep]\nMemorySleepMode=deep s2idle\n' >"$machine/etc/systemd/sleep.conf.d/10-deep.conf"
refuses_disable "MemorySleepMode=deep" "MemorySleepMode"
printf '[Sleep]\nMemorySleepMode=s2idle\n' >"$machine/etc/systemd/sleep.conf.d/20-s2idle.conf"
run_setup disable || fail "a later drop-in's s2idle lets disable go on" "$(cat "$test_tmp/out")"
pass "disable follows the MemorySleepMode systemd would use"

enabled_machine
echo '  # KERNEL_CMDLINE[default]+=" mem_sleep_default=deep"' >"$machine/etc/default/limine"
echo 'KERNEL_CMDLINE[default]+=" mem_sleep_default=s2idle"' >"$machine/etc/limine-entry-tool.d/sleep.conf"
printf '# mem_sleep_default=deep\nquiet\n' >"$machine/etc/cmdline.d/sleep.conf"
printf '[Sleep]\n#MemorySleepMode=deep\n' >"$machine/etc/systemd/sleep.conf"
run_setup disable || fail "comments and s2idle do not block disable" "$(cat "$test_tmp/out")"
pass "comments and s2idle do not block disable"

for unreadable in etc/default/limine etc/cmdline.d etc/systemd/sleep.conf.d/deep.conf; do
  enabled_machine
  [[ -e $machine/$unreadable ]] || echo "unknown" >"$machine/$unreadable"
  chmod 000 "$machine/$unreadable"
  refuses_disable "an unreadable $unreadable" "Cannot"
done
pass "disable refuses when it cannot read a configuration"

enabled_machine
chmod -R u+w "$machine/sys"
rm "$mem_sleep"
mkdir "$mem_sleep"
refuses_disable "a sleep mode it cannot change" "s2idle"
pass "disable keeps the hook when it cannot leave deep sleep"

# --- The sleep hook --------------------------------------------------------------

# The kernel's side of the hook: unbinding drops the driver link, and applespi
# finds its keyboard only on a bound controller whose registers are back.
stub modprobe <<'SH'
echo "modprobe $*" >>"$TEST_LOG"
if [[ $1 == "-r" ]]; then
  [[ $FAIL != "unload" ]] || exit 1
  : >"$MACHINE/proc/bus/input/devices"
else
  [[ $FAIL != "reload" ]] || exit 1
  [[ ! -s $SPI_DRIVER/bind ]] || ln -sfn "$SPI_DRIVER" "$SPI_DEVICE/driver"
  if [[ -L $SPI_DEVICE/driver && ! -e $MACHINE/registers-lost ]]; then
    echo 'N: Name="Apple SPI Keyboard"' >"$MACHINE/proc/bus/input/devices"
  fi
fi
SH
stub python3 <<'SH'
[[ ! -s $SPI_DRIVER/unbind ]] || rm -f "$SPI_DEVICE/driver"
bound=unbound
[[ ! -L $SPI_DEVICE/driver ]] || bound=bound
echo "lpss $2 $3 $bound" >>"$TEST_LOG"
[[ $FAIL != "$2" ]] || exit 1
if [[ $2 == "save" ]]; then echo registers >"$4"; else rm "$MACHINE/registers-lost"; fi
SH
stub touch <<'SH'
[[ $FAIL != "mark" ]] || exit 1
exec /usr/bin/touch "$@"
SH
stub setpci <<'SH'
echo "setpci $*" >>"$TEST_LOG"
SH
stub logger <<'SH'
[[ $* == *" -- "* ]] || cat >/dev/null
SH
stub sleep </dev/null

run_hook() {
  PATH="$test_tmp/bin:$PATH" OMARCHY_MACBOOK81_S3_TEST_ROOT="$machine" "$hook_source" "$1" "${2:-suspend}" 2>/dev/null
}
keyboard_works() { grep -q "Apple SPI Keyboard" "$machine/proc/bus/input/devices"; }

suspended_machine() {
  new_machine
  run_hook pre
  [[ -e $machine/run/omarchy-macbook81-s3/prepared ]] || fail "pre saves the controller" "$(cat "$TEST_LOG")"
  # Deep sleep: the controller loses its registers.
  : >"$machine/registers-lost"
}

suspended_machine
run_hook post
[[ $(cat "$TEST_LOG") == "modprobe -r applespi
lpss save $spi unbound
setpci -s 00:15.4 COMMAND.w=0006
lpss restore $spi unbound
modprobe applespi" ]] || fail "the controller is saved and restored while unbound, in order" "$(cat "$TEST_LOG")"
keyboard_works && [[ $(cat "$mem_sleep") == "s2idle [deep]" ]] ||
  fail "the keyboard returns and deep sleep stays selected" "$(cat "$mem_sleep")"
pass "the keyboard returns after deep sleep"

for failure in unload unbind save mark; do
  new_machine
  FAIL=$failure
  if [[ $failure == "unbind" ]]; then
    rm "$SPI_DRIVER/unbind"
    mkdir "$SPI_DRIVER/unbind"
  fi
  run_hook pre
  [[ $(cat "$mem_sleep") == "s2idle" ]] || fail "a failed $failure falls back to s2idle" "$(cat "$mem_sleep")"
  keyboard_works || fail "a failed $failure leaves the keyboard working" "$(cat "$TEST_LOG")"
  : >"$TEST_LOG"
  run_hook post
  [[ ! -s $TEST_LOG ]] || fail "nothing is restored after a failed $failure" "$(cat "$TEST_LOG")"
done
pass "a failure before sleep falls back to s2idle with the keyboard working"

for failure in restore bind reload; do
  suspended_machine
  FAIL=$failure
  if [[ $failure == "bind" ]]; then
    rm "$SPI_DRIVER/bind"
    mkdir "$SPI_DRIVER/bind"
  fi
  run_hook post
  [[ $(cat "$mem_sleep") == "s2idle" ]] || fail "a failed $failure switches to s2idle" "$(cat "$mem_sleep")"
  [[ $(tail -n 1 "$TEST_LOG") == "modprobe applespi" ]] ||
    fail "a failed $failure still tries to bring the keyboard back" "$(cat "$TEST_LOG")"
done
pass "a failure after sleep switches to s2idle"

suspended_machine
echo "[s2idle] deep" >"$mem_sleep"
run_hook post
keyboard_works || fail "what pre took down comes back even if the sleep mode changed meanwhile" "$(cat "$TEST_LOG")"
pass "what pre took down comes back even if the sleep mode changed meanwhile"

# A post that never ran leaves its marker behind. It must not reset the
# controller under a bound driver after a later s2idle sleep.
new_machine
echo "[s2idle] deep" >"$mem_sleep"
mkdir "$machine/run/omarchy-macbook81-s3"
: >"$machine/run/omarchy-macbook81-s3/prepared"
run_hook pre
run_hook post
[[ ! -s $TEST_LOG ]] || fail "an s2idle sleep is left alone" "$(cat "$TEST_LOG")"
pass "an s2idle sleep is left alone"

new_machine
echo "root=/dev/mapper/root rw" >"$machine/proc/cmdline"
run_hook pre
[[ ! -s $TEST_LOG && $(cat "$mem_sleep") == "s2idle" ]] ||
  fail "without the SPI PIO workaround the hook only selects s2idle" "$(cat "$TEST_LOG" "$mem_sleep")"
new_machine
echo "MacBook9,1" >"$machine/sys/class/dmi/id/product_name"
run_hook pre
[[ ! -s $TEST_LOG && $(cat "$mem_sleep") == "s2idle [deep]" ]] ||
  fail "another model is left alone" "$(cat "$TEST_LOG" "$mem_sleep")"
pass "the hook leaves other models and unprepared kernels alone"
