# Lenovo Yoga Pro 9 15N1X11 (83SR, RTX Spark / GB10 N1X): lift the 25 W SoC
# power cap on Linux.
#
# The MediaTek SPBM/SSPM firmware boots with PL1 = 25 W / PL2 = 30 W (and resets
# to 25 W / 30 W on AC/battery transitions) because Linux lacks the platform's
# NVPCF 3.0 / Lenovo WMI power policy handshake. Under GPU load the rest of the
# SoC takes ~16-18 W, leaving ~7 W in SPBM_BUDGET_GPU_INST (+0x604) and clamping
# the GPU to ~850 MHz (clocks_event_reasons = 0x400).
#
# Writing PL1/PL2 (mW) to SPBM +0x120/+0x124 at physical 0x1C238000 and poking
# UPDATE_SPBM (+0x000 = 1) commits the limits in SSPM (+0x160/+0x164), restoring
# ~2560 MHz / 45-49 W sustained GPU load (~71 W SoC, ~68 C GPU / 75 C SoC) while
# EC/SSPM keep autonomous fan and thermal control.

if omarchy-hw-aarch64-n1x && omarchy-hw-match "83SR"; then
  install -d /usr/local/libexec /etc/systemd/system /etc/udev/rules.d

  cat >/usr/local/libexec/omarchy-n1x-spbm-power <<'PY'
#!/usr/bin/python3
"""Set SPBM PL1/PL2 power limits on Lenovo Yoga Pro 9 N1X (0x1C238000)."""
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


def main():
  if "--delay" in sys.argv:
    time.sleep(float(sys.argv[sys.argv.index("--delay") + 1]))
  pl1, pl2 = (AC_PL1_MW, AC_PL2_MW) if ac_online() else (BATT_PL1_MW, BATT_PL2_MW)
  try:
    fd = os.open("/dev/mem", os.O_RDWR | os.O_SYNC)
  except PermissionError:
    print("omarchy-n1x-spbm-power: /dev/mem blocked (kernel lockdown / Secure Boot); skipping", file=sys.stderr)
    return
  try:
    m = mmap.mmap(fd, SPBM_SIZE, mmap.MAP_SHARED, mmap.PROT_READ | mmap.PROT_WRITE, offset=SPBM_BASE)
    try:
      struct.pack_into("<I", m, OFF_PL1_OS, pl1)
      struct.pack_into("<I", m, OFF_PL2_OS, pl2)
      struct.pack_into("<I", m, OFF_UPDATE, 1)
    finally:
      m.close()
  finally:
    os.close(fd)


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
# Re-apply SPBM PL1/PL2 after AC/battery transitions (firmware resets to 25 W).
ATTR{[dmi/id]sys_vendor}=="LENOVO*", ATTR{[dmi/id]product_name}=="83SR*", \
  SUBSYSTEM=="power_supply", KERNEL=="ADP0", ACTION=="change", \
  RUN+="/usr/bin/systemctl start --no-block omarchy-n1x-spbm-power.service"
RULES

  systemctl enable omarchy-n1x-spbm-power.service >/dev/null 2>&1 || true

  if ! systemd-detect-virt --chroot -q 2>/dev/null; then
    udevadm control --reload >/dev/null 2>&1 || true
    systemctl start --no-block omarchy-n1x-spbm-power.service >/dev/null 2>&1 || true
  fi
fi
