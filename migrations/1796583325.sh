echo "Boot the LCD ASUS Vivobook S 14 S3407QA on its own device tree"

# See install/hardware/asus/vivobook-s14.sh. Installs made before it told the
# OLED and LCD models apart boot the LCD model on the OLED tree when UEFI does
# not expose EDID to systemd-stub, leaving dp_aux_backlight at max_brightness=0.
uki_config=/etc/kernel/uki.conf

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree asus,vivobook-s14-s3407qa; then
  exit 0
fi

vivobook_s14_lcd=0
for edid in /sys/class/drm/card*-eDP-*/edid; do
  if [[ -r $edid ]]; then
    case $(od -An -v -tx1 -j8 -N4 "$edid" | tr -d ' \n') in
      38706100) vivobook_s14_lcd=1 ;;
    esac
  fi
done

if (( ! vivobook_s14_lcd )); then
  exit 0
fi

# Skip machines that removed linux-omarchy-dtbs (custom kernel) or do not use a
# managed boot backend: the LCD tree from linux-omarchy-dtbs will never arrive.
omarchy-pkg-present linux-omarchy-dtbs || exit 0

backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
[[ -n $backends && $backends != "none" ]] || exit 0

dtbs_ver=$(pacman -Q linux-omarchy-dtbs 2>/dev/null | awk '{print $2}')
if [[ -n $dtbs_ver ]] && (( $(vercmp "$dtbs_ver" 7.3-127) < 0 )); then
  echo "Waiting for linux-omarchy-dtbs>=7.3-127 to ship x1p42100-asus-vivobook-s14-lcd.dtb" >&2
  exit 75
fi

# The marker records the setup and rebuild as owed before the setup changes the
# pin, so a retry reruns both while it is there, not only when the pin is
# missing.
rebuild_pending=/var/lib/omarchy/migrations/1796583325-rebuild-pending
lcd_pinned() {
  grep -q '^DeviceTree=.*/x1p42100-asus-vivobook-s14-lcd\.dtb$' "$uki_config" 2>/dev/null
}

# Under Omarchy Secure Boot on systemd-boot, Type 1 entries boot the pre-signed
# linux-omarchy-efi-signed image instead of building a local UKI from uki.conf.
# Still write the uki.conf pin for non-Secure-Boot UKIs, but do not run a
# rebuild that leaves the signed entry unchanged or claim it applied the pin.
secure_boot_type1=0
if [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null; then
  secure_boot_type1=1
fi

if [[ -e $rebuild_pending ]] || ! lcd_pinned; then
  if (( ! secure_boot_type1 )); then
    sudo install -Dm644 /dev/null "$rebuild_pending" || exit 1
  fi
  sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
    source "$OMARCHY_PATH/install/hardware/asus/vivobook-s14.sh"
  '
  if ! lcd_pinned; then
    sudo rm -f "$rebuild_pending"
    exit 0
  fi
fi

if (( secure_boot_type1 )); then
  sudo rm -f "$rebuild_pending"
  if ! omarchy-hw-match-device-tree asus,vivobook-s14-s3407qa-lcd; then
    echo "Omarchy Secure Boot uses the signed kernel's embedded device-tree list and ignores /etc/kernel/uki.conf pins; LCD selection requires UEFI panel EDID matching in linux-omarchy-efi-signed or disabling Secure Boot." >&2
  fi
  exit 0
fi

if [[ -e $rebuild_pending ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi

  sudo rm -f "$rebuild_pending"
  omarchy-state set reboot-required
fi
