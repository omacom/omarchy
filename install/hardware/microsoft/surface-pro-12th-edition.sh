# Microsoft Surface Pro 12th Edition (13-inch, Snapdragon X2 Plus / X2 Elite) board-specific setup.

mkinitcpio_dir=${OMARCHY_SURFACE_PRO12E_MKINITCPIO_DIR:-/etc/mkinitcpio.conf.d}
uki_config=${OMARCHY_SURFACE_PRO12E_UKI_CONFIG:-/etc/kernel/uki.conf}
dtb_root=${OMARCHY_QUALCOMM_DTB_ROOT:-/boot/dtbs}
drm_root=${OMARCHY_SURFACE_PRO12E_DRM_ROOT:-/sys/class/drm}

# Matches both OLED (microsoft,surface-pro-12th-edition) and LCD
# (microsoft,surface-pro-12th-edition-lcd, which carries the base compatible
# second).
if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree microsoft,surface-pro-12th-edition; then
  echo "Detected Microsoft Surface Pro 12th Edition, applying board-specific support..."

  # Installs made before the Intel Surface fixes were limited to x86 carry
  # their keyboard module file, which resets MODULES to Intel drivers.
  rm -f "$mkinitcpio_dir/surface_device_modules.conf"

  # If UEFI did not expose EDID to systemd-stub and the LCD panel (LGD07CF,
  # PMIC PWM backlight) booted on the OLED tree, pin the LCD device tree in
  # uki.conf so subsequent boots have working PWM backlight control.
  surface_pro12e_panel=""
  for edid in "$drm_root"/card*-eDP-*/edid; do
    if [[ -r $edid ]]; then
      surface_pro12e_panel=$(python3 - "$edid" <<'PY' 2>/dev/null || true
import struct, sys
data = open(sys.argv[1], "rb").read()
if len(data) >= 12 and data[:8] == b"\x00\xff\xff\xff\xff\xff\xff\x00":
    mfg_raw = struct.unpack(">H", data[8:10])[0]
    mfg = "".join(chr(((mfg_raw >> s) & 0x1f) + 64) for s in (10, 5, 0))
    prod = struct.unpack("<H", data[10:12])[0]
    print(f"{mfg}{prod:04X}")
PY
      )
      [[ -n $surface_pro12e_panel ]] && break
    fi
  done

  # Reapplying hardware restores the Qualcomm auto list. Keep an existing
  # override even when the last boot successfully used the pinned LCD tree.
  if [[ $surface_pro12e_panel == "LGD07CF" ]] && {
    ! omarchy-hw-match-device-tree microsoft,surface-pro-12th-edition-lcd ||
      grep -Fqx "# BEGIN OMARCHY SURFACE PRO 12TH EDITION DEVICE TREE" "$uki_config" 2>/dev/null
  }; then
    surface_pro12e_dtb=""
    for dtb in "$dtb_root"/linux-omarchy/qcom/mahua-microsoft-surface-pro-12th-edition-lcd.dtb \
      "$dtb_root"/linux-omarchy*/qcom/mahua-microsoft-surface-pro-12th-edition-lcd.dtb; do
      if [[ -f $dtb ]]; then
        surface_pro12e_dtb=$dtb
        break
      fi
    done

    if [[ -n $surface_pro12e_dtb ]]; then
      mkdir -p "$(dirname "$uki_config")"
      uki_tmp=$(mktemp "${uki_config}.XXXXXX")

      if [[ -f $uki_config ]]; then
        cp -p "$uki_config" "$uki_tmp"
      else
        chmod 0644 "$uki_tmp"
      fi

      # A missing end marker leaves no way to distinguish later user settings.
      if [[ ! -f $uki_config ]] || awk '
        $0 == "# BEGIN OMARCHY SURFACE PRO 12TH EDITION DEVICE TREE" || $0 == "# BEGIN OMARCHY QUALCOMM DEVICE TREES" {
          if (closing) exit 1
          closing = $0
          sub(/^# BEGIN /, "# END ", closing)
          next
        }
        closing && $0 == closing { closing = ""; next }
        !closing { print }
        END { if (closing) exit 1 }
      ' "$uki_config" >"$uki_tmp"; then
        {
          echo "# BEGIN OMARCHY SURFACE PRO 12TH EDITION DEVICE TREE"
          echo "[UKI]"
          echo "DeviceTree=$surface_pro12e_dtb"
          echo "# END OMARCHY SURFACE PRO 12TH EDITION DEVICE TREE"
        } >>"$uki_tmp"

        if [[ -f $uki_config ]] && cmp -s "$uki_tmp" "$uki_config"; then
          rm -f "$uki_tmp"
        else
          mv -f "$uki_tmp" "$uki_config"
          if [[ -n ${OMARCHY_IMAGE_BOOT_REBUILD:-} ]]; then
            : >"$OMARCHY_IMAGE_BOOT_REBUILD"
          fi
        fi
      else
        rm -f "$uki_tmp"
        echo "Could not safely replace the device tree blocks in $uki_config" >&2
      fi
    fi
  fi

  # Bring up the panel, LCD PWM backlight, USB-C/USB4 display muxes, and the
  # Surface Type Cover keyboard (SAM KIP hub + HID) before disk unlock. As in
  # qualcomm/initramfs.sh, the ? skips a module a kernel does not have.
  mkdir -p "$mkinitcpio_dir"
  cat >"$mkinitcpio_dir/surface-pro-12th-edition-initramfs.conf" <<'CONF'
MODULES+=(msm? panel_edp? phy_qcom_edp? gpucc_glymur? gxclkctl_kaanapali?
  qrtr? qcom_q6v5_pas? thunderbolt? thunderbolt_qcom? thunderbolt_platform? pmic_glink? pmic_glink_altmode?
  ucsi_glink? leds_qcom_lpg? pwm_bl? surface_aggregator? surface_aggregator_registry?
  surface_aggregator_hub? surface_hid_core? surface_hid? nvme?)

# qcom_q6v5_pas starts the ADSP and CDSP from the initramfs and does not retry
# once the root filesystem is up, so their firmware, from
# microsoft-surface-pro-12th-edition-firmware, goes in the image too, along with
# Wi-Fi board data and the audio topology if their drivers probe early.
for firmware in \
  qcom/glymur/microsoft/surface-pro-12th-edition/qcadsp8480.mbn \
  qcom/glymur/microsoft/surface-pro-12th-edition/adsp_dtbs.elf \
  qcom/glymur/microsoft/surface-pro-12th-edition/qccdsp8480.mbn \
  qcom/glymur/microsoft/surface-pro-12th-edition/cdsp_dtbs.elf \
  ath12k/WCN7850/hw2.0/board.bin \
  qcom/glymur/GLYMUR-Microsoft-Surface-Laptop-8-tplg.bin; do
  for suffix in '' .zst .xz; do
    for directory in "${OMARCHY_SURFACE_PRO12E_FIRMWARE_ROOT:-/usr/lib/firmware}/updates" \
      "${OMARCHY_SURFACE_PRO12E_FIRMWARE_ROOT:-/usr/lib/firmware}"; do
      if [[ -f $directory/$firmware$suffix ]]; then
        FILES+=("$directory/$firmware$suffix")
        break 2
      fi
    done
  done
done
unset firmware directory suffix
CONF

  # Wi-Fi board data, audio topology and UCM, MAC addresses, sleep/USB PM rules,
  # USB4 router extractor, and iptsd for touchscreen and Surface Pen input.
  omarchy-pkg-add microsoft-surface-pro-12th-edition-support iptsd

  # USB4 docks: copy both router firmware images out of Windows' QcUsb4Filter8480.sys
  # if Windows is still on disk. Without Windows, USB4 stays off until rerun with FILE.
  surface-pro-12th-edition-usb4-firmware --no-rebuild || true
fi
