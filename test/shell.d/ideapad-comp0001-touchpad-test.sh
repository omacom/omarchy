#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

setup="$ROOT/install/hardware/lenovo/fix-ideapad-comp0001-touchpad.sh"
bridge="$ROOT/bin/omarchy-apply-ideapad-comp0001-touchpad"
unit="$ROOT/default/systemd/system/omarchy-ideapad-comp0001-touchpad.service"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

bash -n "$setup" || fail "IdeaPad COMP0001 setup script has valid bash syntax"
python3 -W error -m py_compile "$bridge" || fail "IdeaPad COMP0001 bridge compiles without warnings"

# 1. Static unit passes systemd-analyze verify.
if command -v systemd-analyze >/dev/null 2>&1; then
  # Point ExecStart at the repo copy so verify works before package install.
  sed "s|^ExecStart=/usr/bin/omarchy-apply-ideapad-comp0001-touchpad\$|ExecStart=$bridge|" \
    "$unit" >"$scratch/omarchy-ideapad-comp0001-touchpad.service"
  systemd-analyze verify "$scratch/omarchy-ideapad-comp0001-touchpad.service" >/dev/null 2>&1 ||
    fail "unit passes systemd-analyze verify"
fi
pass "unit passes systemd-analyze verify"

# 2. Hardware leaf gates strictly on 83BF, installs the unit, and starts on deferred first boot.
run_setup() {
  local dir=$1 match=$2 deferred=${3:-}
  mkdir -p "$dir/systemd"
  (
    omarchy-hw-match() { [[ $match == "1" && $1 == "83BF" ]]; }
    sudo() {
      case $1 in
        install) install "${@:2}" ;;
        systemctl) printf 'systemctl %s\n' "${*:2}" >>"$dir/calls.log" ;;
        *) fail "unexpected sudo command: $*" ;;
      esac
    }
    OMARCHY_PATH="$ROOT" \
      OMARCHY_IDEAPAD_COMP0001_SYSTEMD_DIR="$dir/systemd" \
      OMARCHY_IMAGE_DEFERRED_HARDWARE="$deferred" \
      source "$setup"
  )
}

run_setup "$scratch/non-83bf" 0
[[ ! -e $scratch/non-83bf/systemd/omarchy-ideapad-comp0001-touchpad.service && ! -e $scratch/non-83bf/calls.log ]] ||
  fail "non-83BF hardware leaves systemd untouched"

run_setup "$scratch/83bf" 1
cmp -s "$unit" "$scratch/83bf/systemd/omarchy-ideapad-comp0001-touchpad.service" ||
  fail "83BF hardware installs the shipped service unit"
grep -Fxq 'systemctl enable omarchy-ideapad-comp0001-touchpad.service' "$scratch/83bf/calls.log" ||
  fail "83BF hardware enables the service"
if grep -Fq 'systemctl start' "$scratch/83bf/calls.log"; then
  fail "normal install does not start the service"
fi

run_setup "$scratch/83bf-deferred" 1 1
grep -Fxq 'systemctl start --no-block omarchy-ideapad-comp0001-touchpad.service' "$scratch/83bf-deferred/calls.log" ||
  fail "deferred first boot starts the service with --no-block"
pass "setup leaf gates on 83BF, installs static unit, and handles deferred first boot"

# 3. Bridge strictly validates COMP0001:00, resolves exact DesignWare adapter (never /dev/i2c-1),
#    and returns non-zero when COMP0001:00 is present on i2c_designware.0 but its device node is missing.
python3 - "$bridge" "$scratch/comp0001" <<'PY' || fail "bridge adapter resolution and exit-code checks failed"
import importlib.machinery, importlib.util, os, select, signal, socket, subprocess, sys

bridge_path, base = sys.argv[1], sys.argv[2]
loader = importlib.machinery.SourceFileLoader("bridge", bridge_path)
spec = importlib.util.spec_from_loader("bridge", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

sysfs = os.path.join(base, "sys")
dev = os.path.join(base, "dev")
empty_input = os.path.join(base, "empty-input")
os.makedirs(dev, exist_ok=True)
os.makedirs(empty_input, exist_ok=True)
open(os.path.join(dev, "i2c-1"), "w").close()

notify_path = os.path.join(base, "notify.sock")
notify_sock = socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM)
notify_sock.bind(notify_path)
notify_sock.setblocking(False)

base_env = dict(
    os.environ,
    OMARCHY_SYSFS_ROOT=sysfs,
    OMARCHY_DEV_ROOT=dev,
    OMARCHY_INPUT_CLASS_PATH=empty_input,
    OMARCHY_COMP0001_WAIT_SECONDS="0",
    NOTIFY_SOCKET=notify_path,
)

def drain_notify():
    msgs = []
    while True:
        try:
            msgs.append(notify_sock.recv(256).decode("utf-8"))
        except BlockingIOError:
            return msgs

# Absent COMP0001:00 skips cleanly with exit 0, signals READY=1, and never falls back to /dev/i2c-1.
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env).returncode == 0
assert drain_notify() == ["READY=1"]

acpi = os.path.join(sysfs, "bus", "acpi", "devices", "COMP0001:00")
os.makedirs(acpi, exist_ok=True)
open(os.path.join(acpi, "hid"), "w").write("COMP0001\n")
open(os.path.join(acpi, "status"), "w").write("15\n")
open(os.path.join(acpi, "path"), "w").write(r"\_SB_.PC00.I2C0.TPAD" + "\n")

i2c_bus_dir = os.path.join(sysfs, "bus", "i2c", "devices")
os.makedirs(i2c_bus_dir, exist_ok=True)

def link_client(adapter, bus):
    real = os.path.join(sysfs, "devices", "pci0000:00", "0000:00:15.0", adapter, bus, "i2c-COMP0001:00")
    os.makedirs(real, exist_ok=True)
    link = os.path.join(i2c_bus_dir, "i2c-COMP0001:00")
    if os.path.lexists(link):
        os.unlink(link)
    os.symlink(real, link)
    return real

# Wrong DesignWare adapter is rejected cleanly even when /dev/i2c-1 exists.
link_client("i2c_designware.1", "i2c-1")
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env).returncode == 0
assert drain_notify() == ["READY=1"]

# Matched adapter (i2c_designware.0 -> i2c-7) with missing /dev/i2c-7 must NOT fall
# back to /dev/i2c-1, must NOT signal READY=1, and must exit non-zero so migration flags reboot-required.
real = link_client("i2c_designware.0", "i2c-7")
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env, stderr=subprocess.DEVNULL).returncode == 1
assert drain_notify() == []

# Matched adapter with present /dev/i2c-7 resolves /dev/i2c-7 exactly.
open(os.path.join(dev, "i2c-7"), "w").close()
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) == os.path.join(dev, "i2c-7")

# Missing \_SB_.GPI0 controller exits non-zero without signalling READY=1.
assert mod.resolve_gpio_chip_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env, stderr=subprocess.DEVNULL).returncode == 1
assert drain_notify() == []

# Wrong ACPI path on gpiochip0 is rejected; exact \_SB_.GPI0 on gpiochip3 resolves /dev/gpiochip3.
for chip, acpi_path in (("gpiochip0", r"\_SB_.OTHER"), ("gpiochip3", r"\_SB_.GPI0")):
    fw = os.path.join(sysfs, "bus", "gpio", "devices", chip, "firmware_node")
    os.makedirs(fw, exist_ok=True)
    open(os.path.join(fw, "path"), "w").write(acpi_path + "\n")
open(os.path.join(dev, "gpiochip0"), "w").close()
assert mod.resolve_gpio_chip_dev(sysfs, dev) is None
open(os.path.join(dev, "gpiochip3"), "w").close()
assert mod.resolve_gpio_chip_dev(sysfs, dev) == os.path.join(dev, "gpiochip3")

# Already-bound kernel driver skips cleanly and signals READY=1.
os.makedirs(os.path.join(real, "driver"), exist_ok=True)
assert mod.resolve_comp0001_i2c_dev(sysfs, dev) is None
assert subprocess.run([sys.executable, bridge_path], env=base_env).returncode == 0
assert drain_notify() == ["READY=1"]

# SIGTERM must wake an idle bridge blocked in poller.poll(-1) immediately.
os.rmdir(os.path.join(real, "driver"))
open(os.path.join(dev, "uhid"), "wb").close()
sigterm_runner = """
import importlib.machinery, os, struct, sys
loader = importlib.machinery.SourceFileLoader("bridge", sys.argv[1])
mod = importlib.util.module_from_spec(importlib.util.spec_from_loader("bridge", loader))
loader.exec_module(mod)
gpio_r, gpio_w = os.pipe()
hid_desc = struct.pack("<HHHHHHHHHHHHHI", 30, 0x0100, 4, 2, 3, 31, 4, 0, 5, 6, 0x04F3, 0x327E, 4, 0)
mod.i2c_write_read = lambda fd, addr, wdata, rlen: hid_desc if rlen == 30 else b"\\x05\\x01\\x09\\x02"
mod.i2c_write = lambda fd, addr, data: None
mod.i2c_read = lambda fd, addr, length: b"\\x00" * length
mod.open_gpio_irq = lambda chip, line: gpio_r
mod.gpio_line_is_low = lambda fd: False
# Keep uhid_fd idle in poll() by handing main() a silent pipe read end.
uhid_r, uhid_w = os.pipe2(os.O_NONBLOCK)
orig_open = os.open
def fake_open(path, flags, *a, **kw):
    if path.endswith("/uhid"):
        return uhid_r
    return orig_open(path, flags, *a, **kw)
orig_write = os.write
def fake_write(fd, data):
    if fd == uhid_r:
        return len(data)
    return orig_write(fd, data)
os.open = fake_open
os.write = fake_write

real_poll = mod.select.poll

class ObservablePoll:
    def __init__(self):
        self.poller = real_poll()
        self.register = self.poller.register

    def poll(self, timeout):
        if timeout == -1:
            print("idle", flush=True)
        return self.poller.poll(timeout)

mod.select.poll = ObservablePoll
sys.argv = [sys.argv[1]]
sys.exit(mod.main())
"""
with subprocess.Popen(
    [sys.executable, "-c", "import importlib.util\n" + sigterm_runner, bridge_path],
    env=base_env,
    stdout=subprocess.PIPE,
) as proc:
    try:
        ready, _, _ = select.select([proc.stdout], [], [], 10)
        assert ready and proc.stdout.readline() == b"idle\n", "bridge did not reach idle poll"
        proc.send_signal(signal.SIGTERM)
        rc = proc.wait(timeout=10)
        assert rc == 0, f"expected clean exit 0 on SIGTERM, got {rc}"
    finally:
        if proc.poll() is None:
            proc.kill()

notify_sock.close()
PY
pass "bridge validates COMP0001:00, resolves exact adapter, and reports missing device nodes accurately"
