# ASUS Vivobook S 14 S3407QA (Snapdragon X Plus X1P-42-100) board setup:
# the LCD and OLED models.

uki_config=${OMARCHY_VIVOBOOK_S14_UKI_CONFIG:-/etc/kernel/uki.conf}
drm_root=${OMARCHY_VIVOBOOK_S14_DRM_ROOT:-/sys/class/drm}
dtb_root=${OMARCHY_QUALCOMM_DTB_ROOT:-/boot/dtbs}

# The OLED and LCD models share their SMBIOS identity (empty product SKU, same
# product and board names), so if UEFI does not expose EDID to systemd-stub,
# systemd-stub boots the OLED tree on both. On the LCD model the OLED tree's
# samsung,atna33xc20 driver registers dp_aux_backlight with max_brightness = 0,
# so brightness never changes. Match the LCD panel by its EDID manufacturer and
# product code (bytes 8 to 11) and pin the LCD tree in uki.conf:
# - 38706100: BOE NE140QDM-N61 (NCP0061), 2560x1600 IPS LCD
if omarchy-hw-aarch64-qualcomm &&
  omarchy-hw-match-device-tree asus,vivobook-s14-s3407qa; then
  echo "Detected ASUS Vivobook S 14 S3407QA, applying board-specific support..."

  vivobook_s14_lcd=0
  # sysfs gives the EDID a size of 0, so a read tells whether it holds one.
  for edid in "$drm_root"/card*-eDP-*/edid; do
    if [[ -r $edid ]]; then
      case $(od -An -v -tx1 -j8 -N4 "$edid" | tr -d ' \n') in
        38706100) vivobook_s14_lcd=1 ;;
      esac
    fi
  done

  if (( vivobook_s14_lcd )); then
    # Embed the LCD tree instead of the list dtb-uki.sh writes, found the way
    # dtb-uki.sh finds it; without it the list stays and an earlier pin goes.
    vivobook_s14_dtb=""
    for dtb in "$dtb_root"/linux-omarchy/qcom/x1p42100-asus-vivobook-s14-lcd.dtb \
      "$dtb_root"/linux-omarchy*/qcom/x1p42100-asus-vivobook-s14-lcd.dtb; do
      if [[ -f $dtb ]]; then
        vivobook_s14_dtb=$dtb
        break
      fi
    done

    if [[ -n $vivobook_s14_dtb || -f $uki_config ]]; then
      mkdir -p "$(dirname "$uki_config")"
      uki_tmp=$(mktemp "${uki_config}.XXXXXX")

      if [[ -f $uki_config ]]; then
        cp -p "$uki_config" "$uki_tmp"
        awk -v pinned="${vivobook_s14_dtb:+1}" '
          $0 == "# BEGIN OMARCHY VIVOBOOK S14 DEVICE TREE" || (pinned && $0 == "# BEGIN OMARCHY QUALCOMM DEVICE TREES") { managed = 1; next }
          managed && ($0 == "# END OMARCHY VIVOBOOK S14 DEVICE TREE" || $0 == "# END OMARCHY QUALCOMM DEVICE TREES") { managed = 0; next }
          !managed { print }
        ' "$uki_config" >"$uki_tmp"
      else
        chmod 0644 "$uki_tmp"
      fi

      if [[ -n $vivobook_s14_dtb ]]; then
        {
          echo "# BEGIN OMARCHY VIVOBOOK S14 DEVICE TREE"
          echo "[UKI]"
          echo "DeviceTree=$vivobook_s14_dtb"
          echo "# END OMARCHY VIVOBOOK S14 DEVICE TREE"
        } >>"$uki_tmp"
      fi

      if [[ -f $uki_config ]] && cmp -s "$uki_tmp" "$uki_config"; then
        rm -f "$uki_tmp"
      else
        mv -f "$uki_tmp" "$uki_config"
        # As in dtb-uki.sh: an image's first boot rebuilds after its last step,
        # but does not watch this file.
        if [[ -n ${OMARCHY_IMAGE_BOOT_REBUILD:-} ]]; then
          : >"$OMARCHY_IMAGE_BOOT_REBUILD"
        fi
      fi
    fi
  fi
fi
