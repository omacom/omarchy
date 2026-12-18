# Beelink SER5 (AZW SER, AMD Lucienne Mini PC) hardware tuning:
#
# 1. Enable PCI runtime PM ("auto") on the onboard Realtek RTL8111/8168 Gigabit
#    NIC (10ec:8168) so it suspends to D3hot when unused instead of radiating
#    continuous idle heat beside the Intel AX200 Wi-Fi card inside the compact
#    enclosure.
# 2. Disable snd_hda_intel idle codec suspend on mains-powered SER5 units with
#    the Realtek ALC897 codec (0x10ec0897) to prevent analog line-out wake pops
#    and clipped notification audio.

_omarchy_ser5_write_atomic() {
  local dest=$1 tmp
  mkdir -p "$(dirname "$dest")"
  tmp=$(mktemp "$(dirname "$dest")/.$(basename "$dest").XXXXXX") || return 1
  if cat >"$tmp" && chmod 0644 "$tmp" && mv -f "$tmp" "$dest"; then
    return 0
  fi
  rm -f "$tmp"
  return 1
}

_omarchy_ser5_has_alc897() {
  local hda_dir="${OMARCHY_HDA_DEVICES_PATH:-/sys/bus/hdaudio/devices}" codec
  shopt -s nullglob
  for codec in "$hda_dir"/*; do
    if grep -qxF "0x10ec0897" "$codec/vendor_id" 2>/dev/null; then
      shopt -u nullglob
      return 0
    fi
  done
  shopt -u nullglob
  return 1
}

if omarchy-hw-beelink-ser5; then
  udev_rules_dir="${OMARCHY_UDEV_RULES_DIR:-/etc/udev/rules.d}"
  modprobe_dir="${OMARCHY_MODPROBE_DIR:-/etc/modprobe.d}"
  sys_root="${OMARCHY_SYS_ROOT:-/sys}"

  pm_rule="$udev_rules_dir/71-omarchy-beelink-ser5-pm.rules"
  if [[ ! -e $pm_rule && ! -L $pm_rule ]] && omarchy-hw-pci --class 0200 10ec:8168; then
    _omarchy_ser5_write_atomic "$pm_rule" <<'RULES'
# Beelink SER5: allow PCI runtime PM on onboard Realtek RTL8111/8168 Gigabit
# Ethernet so unused Ethernet suspends to D3hot; see install/hardware/beelink/ser5.sh.
ACTION=="add|change", SUBSYSTEM=="pci", ATTR{vendor}=="0x10ec", ATTR{device}=="0x8168", ATTR{power/control}="auto"
RULES

    shopt -s nullglob
    for dev in "$sys_root"/bus/pci/devices/*; do
      [[ -r $dev/vendor && -r $dev/device && -w $dev/power/control ]] || continue
      if [[ $(<"$dev/vendor") == "0x10ec" && $(<"$dev/device") == "0x8168" ]]; then
        echo auto >"$dev/power/control" 2>/dev/null || true
      fi
    done
    shopt -u nullglob
  fi

  audio_conf="$modprobe_dir/omarchy-beelink-ser5-audio.conf"
  if [[ ! -e $audio_conf && ! -L $audio_conf ]] && ! omarchy-hw-laptop && omarchy-hw-pci --class 0403 1022:15e3 && _omarchy_ser5_has_alc897; then
    _omarchy_ser5_write_atomic "$audio_conf" <<'CONF'
# Beelink SER5 (AC-only Mini PC): disable Realtek ALC897 HDA idle power-saving
# to prevent analog line-out wake pops and clipped notification audio.
options snd_hda_intel power_save=0 power_save_controller=N
CONF

    if [[ -w $sys_root/module/snd_hda_intel/parameters/power_save ]]; then
      echo 0 >"$sys_root/module/snd_hda_intel/parameters/power_save" 2>/dev/null || true
    fi
    if [[ -w $sys_root/module/snd_hda_intel/parameters/power_save_controller ]]; then
      echo N >"$sys_root/module/snd_hda_intel/parameters/power_save_controller" 2>/dev/null || true
    fi
  fi
fi

unset -f _omarchy_ser5_write_atomic _omarchy_ser5_has_alc897
