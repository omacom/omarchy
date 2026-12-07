# Disable MediaTek MT7925 CLC and PCIe ASPM on the ASUS ProArt PX13 (HN7306EA).
#
# ASUS's BIOS exposes mismatched ACPI SAR/CLC tables ("MTDS is v2, MTCL says
# v3; using v2"). With CLC enabled, mt7925_common programs 0 (0.0 dBm) TX power
# for 5 GHz OFDM, HT20, VHT20, HE26-242, and EHT26-242 rates in txpower_sku,
# stalling management/ACK/20 MHz fallback frames (~82% TX retries and 16-40%
# packet loss while RX stays unaffected). Disabling CLC restores 16.5 dBm TX
# power across all rates.

if omarchy-hw-match "ProArt PX13 HN7306EA" && omarchy-hw-pci 14c3:7925; then
  install -Dm644 /dev/stdin /etc/modprobe.d/omarchy-asus-px13-mt7925e.conf <<'CONF'
# ASUS ProArt PX13 (HN7306EA): disable MediaTek MT7925 CLC and PCIe ASPM to
# avoid zeroed 5 GHz OFDM/20 MHz TX power from mismatched ACPI MTDS/MTCL tables.
options mt7925e disable_aspm=1
options mt7925_common disable_clc=1
CONF
fi
