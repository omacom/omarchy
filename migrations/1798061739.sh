echo "Enable OLED brightness control on the ASUS ROG Zephyrus G16 GU606AX"

marker=${OMARCHY_MIGRATION_MARKER:-/var/lib/omarchy/migrations/1798061739}
[[ ! -e $marker ]] || exit 0
omarchy-hw-asus-zephyrus-gu606ax || exit 0
backends=$(omarchy-boot-backend --managed)
[[ -n $backends && $backends != "none" ]] || exit 0

# Respect local backlight choices. An interrupted rebuild can leave our own
# drop-in behind, so only the machine-wide marker means we're done.
shopt -s nullglob
files=()
if [[ $backends == *"systemd-boot"* ]]; then
  files+=(/etc/kernel/cmdline "${OMARCHY_BOOT_CMDLINE_DIR:-/etc/cmdline.d}"/*.conf)
fi
if [[ $backends == *"limine"* ]]; then
  files+=(/etc/default/limine /etc/limine-entry-tool.conf "${OMARCHY_BOOT_LIMINE_DROPINS:-/etc/limine-entry-tool.d}"/*.conf)
fi
for file in "${files[@]}"; do
  if [[ ${file##*/} == "asus-ptl-display-backlight.conf" ]]; then
    [[ -f $file && ! -L $file ]] || exit 0
    case $(<"$file") in
      'xe.enable_dpcd_backlight=2' | 'KERNEL_CMDLINE[default]+=" xe.enable_dpcd_backlight=2"') ;;
      *) exit 0 ;;
    esac
  elif [[ -f $file ]] && grep -Fq 'xe.enable_dpcd_backlight=' "$file"; then
    exit 0
  fi
done

sudo omarchy-boot-cmdline set asus-ptl-display-backlight xe.enable_dpcd_backlight=2
if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo install -Dm644 /dev/null "$marker"
omarchy-state set reboot-required
