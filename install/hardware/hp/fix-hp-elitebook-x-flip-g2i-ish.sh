# Intel Integrated Sensor Hub (ISH) firmware alias for the HP EliteBook X Flip
# G2i (Panther Lake, board 8E86, product_family "103C_5336AN HP EliteBook x360").
#
# linux-firmware ships HP's Panther Lake ISH image at
# /usr/lib/firmware/HP/ish/ish_ptl_12128606_581.7779.0.bin.zst, but only links
# intel/ish/ish_ptl_12128606_93ec38f0.bin.zst to it. On the X Flip G2i,
# intel_ishtp hashes sys_vendor ("HP" -> 12128606) and product_family
# ("103C_5336AN HP EliteBook x360" -> efa8b87a), misses the link, falls back to
# generic intel/ish/ish_ptl.bin, and fails with "ISH loader: cmd 2 failed 10" —
# leaving all nine IIO sensors (dual accelerometers, gyro, dual ALS, proximity,
# orientation, gravity, 360-degree hinge angle) missing.
#
# Stage the alias under /usr/lib/firmware/updates/ so it never collides with
# linux-firmware upgrades, and skip once linux-firmware ships the link itself.

dmi_dir=${OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_DMI_DIR:-/sys/class/dmi/id}
firmware_dir=${OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_FIRMWARE_DIR:-/usr/lib/firmware}
pci_devices_dir=${OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_PCI_DEVICES_DIR:-/sys/bus/pci/devices}
iio_devices_dir=${OMARCHY_HP_ELITEBOOK_X_FLIP_G2I_IIO_DEVICES_DIR:-/sys/bus/iio/devices}

if omarchy-hw-pci 8086:e445 &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "HP" ]] &&
  [[ -r $dmi_dir/board_name && $(<"$dmi_dir/board_name") == "8E86" ]] &&
  [[ -r $dmi_dir/product_family && $(<"$dmi_dir/product_family") == "103C_5336AN HP EliteBook x360" ]]; then
  if [[ ! -e $firmware_dir/intel/ish/ish_ptl_12128606_efa8b87a.bin.zst && ! -e $firmware_dir/intel/ish/ish_ptl_12128606_efa8b87a.bin ]]; then
    linked=0
    for suffix in .zst ""; do
      src="$firmware_dir/HP/ish/ish_ptl_12128606_581.7779.0.bin$suffix"
      if [[ -f $src ]]; then
        install -d -m 0755 "$firmware_dir/updates/intel/ish"
        ln -sfn "$src" "$firmware_dir/updates/intel/ish/ish_ptl_12128606_efa8b87a.bin$suffix"
        linked=1
        break
      fi
    done

    if (( linked )) && ! systemd-detect-virt -r >/dev/null 2>&1; then
      shopt -s nullglob
      iio_devices=("$iio_devices_dir"/iio:device*)
      pci_devices=("$pci_devices_dir"/*)
      shopt -u nullglob

      if (( ${#iio_devices[@]} == 0 )); then
        for device in "${pci_devices[@]}"; do
          if [[ -r $device/vendor && -r $device/device && $(<"$device/vendor") == "0x8086" && $(<"$device/device") == "0xe445" && -e $device/driver ]]; then
            driver=$(readlink -f "$device/driver")
            { echo "${device##*/}" >"$driver/unbind" && echo "${device##*/}" >"$driver/bind"; } || true
          fi
        done
      fi
      unset iio_devices pci_devices device driver
    fi

    unset linked suffix src
  fi
fi
