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

# The marker records the setup and rebuild as owed before the setup changes the
# pin, so a retry reruns both while it is there, not only when the pin is
# missing.
rebuild_pending=/var/lib/omarchy/migrations/1796583325-rebuild-pending
lcd_pinned() {
  grep -q '^DeviceTree=.*/x1p42100-asus-vivobook-s14-lcd\.dtb$' "$uki_config" 2>/dev/null
}

if [[ -e $rebuild_pending ]] || ! lcd_pinned; then
  sudo install -Dm644 /dev/null "$rebuild_pending" || exit 1
  sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
    source "$OMARCHY_PATH/install/hardware/asus/vivobook-s14.sh"
  '
  if ! lcd_pinned; then
    sudo rm -f "$rebuild_pending"
    echo "Waiting for linux-omarchy-dtbs to ship x1p42100-asus-vivobook-s14-lcd.dtb"
    exit 75
  fi
fi

if [[ -e $rebuild_pending ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
    exit 1
  fi

  sudo rm -f "$rebuild_pending"
  omarchy-state set reboot-required
fi
