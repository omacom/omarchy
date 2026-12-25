echo "Disable MediaTek MT7925 CLC and ASPM on ASUS ProArt PX13 (HN7306EA)"

# On the ASUS ProArt PX13 HN7306EA, mismatched ACPI MTDS/MTGS (v2) vs MTCL (v3)
# tables cause mt7925_common CLC to program 0.0 dBm TX power for 5 GHz OFDM and
# 20 MHz rates, causing severe TX retries and stalls. Leave any administrator-
# configured disable_clc option alone.
if ! omarchy-hw-match "ProArt PX13 HN7306EA" || ! omarchy-hw-pci 14c3:7925; then
  exit 0
fi

conf=/etc/modprobe.d/omarchy-asus-px13-mt7925e.conf

# Read kmod's parsed options so equivalent module spellings and continued lines count.
if [[ ! -f $conf ]] && ! modprobe -c | grep -E '^options mt7925_common (.*[[:blank:]])?disable_clc(=|[[:blank:]]|$)' >/dev/null; then
  sudo install -Dm644 /dev/stdin "$conf" <<'CONF'
# ASUS ProArt PX13 (HN7306EA): disable MediaTek MT7925 CLC and PCIe ASPM to
# avoid zeroed 5 GHz OFDM/20 MHz TX power from mismatched ACPI MTDS/MTCL tables.
options mt7925e disable_aspm=1
options mt7925_common disable_clc=1
CONF
  omarchy-state set reboot-required
fi
