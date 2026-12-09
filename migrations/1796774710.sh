echo "Disable MediaTek MT7925 CLC on the Framework Laptop 13 (AMD Ryzen AI 300 Series)"

# Mismatched ACPI MTDS/MTGS (v2) vs MTCL (v3) tables make mt7925_common CLC
# program 0.0 dBm TX power for OFDM and 20 MHz rates, causing heavy TX retries
# and 100-400 ms latency. Leave any administrator-configured disable_clc alone.
if [[ $(cat /sys/class/dmi/id/sys_vendor 2>/dev/null) != "Framework" ]] ||
  ! omarchy-hw-match "Laptop 13 (AMD Ryzen AI 300 Series)" || ! omarchy-hw-pci 14c3:0717; then
  exit 0
fi

conf=/etc/modprobe.d/omarchy-framework13-ai300-mt7925.conf

# Read kmod's parsed options so equivalent module spellings and continued lines count.
if [[ ! -f $conf ]] && ! modprobe -c | grep -E '^options mt7925_common (.*[[:blank:]])?disable_clc(=|[[:blank:]]|$)' >/dev/null; then
  sudo install -Dm644 /dev/stdin "$conf" <<'CONF'
# Framework Laptop 13 (AMD Ryzen AI 300 Series): disable MediaTek MT7925 CLC to
# avoid zeroed OFDM/20 MHz TX power from mismatched ACPI MTDS/MTCL tables.
options mt7925_common disable_clc=1
CONF
  omarchy-state set reboot-required
fi
