# Lenovo Yoga Pro 9 15N1X11 (83SR, RTX Spark / GB10 N1X): lift the 25 W SoC
# power cap on Linux.
#
# The MediaTek SPBM/SSPM firmware boots with PL1 = 25 W / PL2 = 30 W (and resets
# to 25 W / 30 W on AC/battery transitions) because Linux lacks the platform's
# NVPCF 3.0 / Lenovo WMI power policy handshake. Under GPU load the rest of the
# SoC takes ~16-18 W, leaving ~7 W in SPBM_BUDGET_GPU_INST (+0x604) and clamping
# the GPU to ~850 MHz (clocks_event_reasons = 0x400).
#
# Prefers the spbm hwmon sysfs interface (power*_cap for pl1/pl2, works under
# Secure Boot lockdown without /dev/mem) and falls back to writing SPBM
# +0x120/+0x124 + UPDATE_SPBM (+0x000 = 1) at physical 0x1C238000 when spbm is
# not loaded and /dev/mem is permitted.

if omarchy-hw-aarch64-n1x && omarchy-hw-match "83SR"; then
  install -d /usr/local/libexec /etc/systemd/system /etc/udev/rules.d /etc/modprobe.d

  cat >/etc/modprobe.d/omarchy-n1x-spbm.conf <<'CONF'
# Allow root to write PL1/PL2 power caps via spbm hwmon on Lenovo Yoga Pro 9 N1X (83SR).
options spbm allow_power_cap=1
CONF

  cat >/usr/local/libexec/omarchy-n1x-spbm-power <<'PY'
#!/usr/bin/python3
"""Set SPBM PL1/PL2 power limits on Lenovo Yoga Pro 9 N1X (83SR)."""
import glob
import mmap
import os
import struct
import sys
import time

SPBM_BASE = 0x1C238000
SPBM_SIZE = 0x1000
OFF_UPDATE = 0x000
OFF_PL1_OS = 0x120
OFF_PL2_OS = 0x124
ADP_PATH = "/sys/class/power_supply/ADP0/online"

AC_PL1_MW, AC_PL2_MW = 75000, 90000
BATT_PL1_MW, BATT_PL2_MW = 45000, 55000


def ac_online():
  try:
    return open(ADP_PATH).read().strip() == "1"
  except OSError:
    return False


def write_via_hwmon(pl1_mw, pl2_mw):
  for name_path in glob.glob("/sys/class/hwmon/hwmon*/name"):
    try:
      if open(name_path).read().strip() != "spbm":
        continue
    except OSError:
      continue
    hwmon_dir = os.path.dirname(name_path)
    targets = {"pl1": pl1_mw * 1000, "pl2": pl2_mw * 1000}
    written = 0
    for label_path in glob.glob(os.path.join(hwmon_dir, "power*_label")):
      try:
        label = open(label_path).read().strip()
      except OSError:
        continue
      if label in targets:
        cap_path = label_path[:-6] + "_cap"
        try:
          with open(cap_path, "w") as f:
            f.write(f"{targets[label]}\n")
        except OSError as e:
          print(f"omarchy-n1x-spbm-power: hwmon write {cap_path} failed ({e}); falling back to /dev/mem", file=sys.stderr)
          return False
        written += 1
    if written == len(targets):
      return True
  return False


def write_via_devmem(pl1_mw, pl2_mw):
  try:
    fd = os.open("/dev/mem", os.O_RDWR | os.O_SYNC)
  except PermissionError:
    print("omarchy-n1x-spbm-power: spbm hwmon not present and /dev/mem blocked (lockdown); skipping", file=sys.stderr)
    return
  try:
    m = mmap.mmap(fd, SPBM_SIZE, mmap.MAP_SHARED, mmap.PROT_READ | mmap.PROT_WRITE, offset=SPBM_BASE)
    try:
      struct.pack_into("<I", m, OFF_PL1_OS, pl1_mw)
      struct.pack_into("<I", m, OFF_PL2_OS, pl2_mw)
      struct.pack_into("<I", m, OFF_UPDATE, 1)
    finally:
      m.close()
  finally:
    os.close(fd)


def main():
  if "--delay" in sys.argv:
    time.sleep(float(sys.argv[sys.argv.index("--delay") + 1]))
  pl1, pl2 = (AC_PL1_MW, AC_PL2_MW) if ac_online() else (BATT_PL1_MW, BATT_PL2_MW)
  if not write_via_hwmon(pl1, pl2):
    write_via_devmem(pl1, pl2)


if __name__ == "__main__":
  main()
PY
  chmod 0755 /usr/local/libexec/omarchy-n1x-spbm-power

  cat >/etc/systemd/system/omarchy-n1x-spbm-power.service <<'UNIT'
[Unit]
Description=Apply Lenovo Yoga Pro 9 N1X SPBM PL1/PL2 power limits
After=suspend.target hibernate.target hybrid-sleep.target suspend-then-hibernate.target

[Service]
Type=oneshot
ExecStart=/usr/local/libexec/omarchy-n1x-spbm-power --delay 2

[Install]
WantedBy=multi-user.target suspend.target hibernate.target hybrid-sleep.target suspend-then-hibernate.target
UNIT

  cat >/etc/udev/rules.d/90-omarchy-lenovo-yoga-pro9-n1x-power.rules <<'RULES'
# Re-apply SPBM PL1/PL2 after AC/battery transitions (firmware resets to 25 W)
# and when the spbm hwmon device appears.
ATTR{[dmi/id]sys_vendor}=="LENOVO*", ATTR{[dmi/id]product_name}=="83SR*", \
  SUBSYSTEM=="power_supply", KERNEL=="ADP0", ACTION=="change", \
  RUN+="/usr/bin/systemctl start --no-block omarchy-n1x-spbm-power.service"
ATTR{[dmi/id]sys_vendor}=="LENOVO*", ATTR{[dmi/id]product_name}=="83SR*", \
  SUBSYSTEM=="hwmon", ATTR{name}=="spbm", ACTION=="add", \
  RUN+="/usr/bin/systemctl start --no-block omarchy-n1x-spbm-power.service"
RULES

  systemctl enable omarchy-n1x-spbm-power.service >/dev/null 2>&1 || true

  if ! systemd-detect-virt --chroot -q 2>/dev/null; then
    udevadm control --reload >/dev/null 2>&1 || true
    systemctl start --no-block omarchy-n1x-spbm-power.service >/dev/null 2>&1 || true
  fi
fi
