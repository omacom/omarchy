# Disable MediaTek MT7925 CLC on the Framework Laptop 13 (AMD Ryzen AI 300 Series).
#
# The BIOS exposes mismatched ACPI SAR/CLC tables ("MTDS is v2, MTCL says v3;
# using v2"). With CLC enabled, mt7925_common programs 0 (0.0 dBm) TX power for
# OFDM, HT20, VHT20 and HE26-242 rates in txpower_sku, so management, ACK and
# 20 MHz fallback frames barely reach the AP: ~60% TX retries and 100-400 ms
# LAN latency while RX stays healthy. Disabling CLC restores 16.5-18 dBm.

if [[ $(cat /sys/class/dmi/id/sys_vendor 2>/dev/null) == "Framework" ]] &&
  omarchy-hw-match "Laptop 13 (AMD Ryzen AI 300 Series)" && omarchy-hw-pci 14c3:0717; then
  conf=/etc/modprobe.d/omarchy-framework13-ai300-mt7925.conf

  # Leave any administrator-configured disable_clc alone. Read kmod's parsed
  # options so equivalent module spellings and continued lines count.
  if [[ ! -f $conf ]] && ! modprobe -c | grep -E '^options mt7925_common (.*[[:blank:]])?disable_clc(=|[[:blank:]]|$)' >/dev/null; then
    install -Dm644 /dev/stdin "$conf" <<'CONF'
# Framework Laptop 13 (AMD Ryzen AI 300 Series): disable MediaTek MT7925 CLC to
# avoid zeroed OFDM/20 MHz TX power from mismatched ACPI MTDS/MTCL tables.
options mt7925_common disable_clc=1
CONF
  fi
fi
