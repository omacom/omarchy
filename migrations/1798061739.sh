echo "Enable OLED brightness control on the ASUS ROG Zephyrus G16 GU606AX"

marker=${OMARCHY_MIGRATION_MARKER:-/var/lib/omarchy/migrations/1798061739}
param="xe.enable_dpcd_backlight=2"
[[ ! -e $marker ]] || exit 0
omarchy-hw-asus-zephyrus-gu606ax || exit 0
backends=$(omarchy-boot-backend --managed)
[[ -n $backends && $backends != "none" ]] || exit 0

# Whether a command line carries the parameter as the kernel reads it: split on
# spaces, tabs, and newlines outside quotes, with the last assignment winning.
carries_param() {
  local cmdline=$1 word="" last="" quote="" char i
  for ((i = 0; i < ${#cmdline}; i++)); do
    char=${cmdline:i:1}
    if [[ -z $quote && ($char == '"' || $char == "'") ]]; then
      quote=$char
    elif [[ $char == "$quote" ]]; then
      quote=""
    elif [[ -z $quote && $' \t\n\r' == *"$char"* ]]; then
      [[ $word != "${param%%=*}="* ]] || last=$word
      word=""
    else
      word+=$char
    fi
  done
  [[ $word != "${param%%=*}="* ]] || last=$word
  [[ $last == "$param" ]]
}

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
      "$param" | "KERNEL_CMDLINE[default]+=\" $param\"") ;;
      *) exit 0 ;;
    esac
  elif [[ -f $file ]] && grep -Fq 'xe.enable_dpcd_backlight=' "$file"; then
    exit 0
  fi
done

sudo omarchy-boot-cmdline set asus-ptl-display-backlight "$param"

# On Limine, a plain KERNEL_CMDLINE[default]= in /etc/default/limine (without
# +=) or per-kernel overrides replace earlier drop-ins. Check whether Limine's
# effective config actually carries the parameter before claiming a rebuild
# fixed brightness.
limine_omitted=0
if [[ $backends == *"limine"* ]] && omarchy-cmd-present limine-entry-tool; then
  modules_dir=${OMARCHY_KERNEL_MODULES_DIR:-/usr/lib/modules}
  limine_functions=${OMARCHY_LIMINE_FUNCTIONS:-/usr/lib/limine/limine-common-functions}
  fallback=""
  if [[ -r $limine_functions ]]; then
    # shellcheck disable=SC2016
    fallback=$(sudo bash -c 'source "$1" && load_config >/dev/null && printf "%s\n" "${MKINITCPIO_FALLBACK:-}"' _ "$limine_functions") || fallback=""
  fi
  checked=0
  configured=0
  for kernel_dir in "$modules_dir"/*/; do
    [[ -f ${kernel_dir}modules.builtin ]] || continue
    kernel_name=$(pacman -Qqo "${kernel_dir}modules.builtin" 2>/dev/null) || continue
    entries=("$kernel_name")
    [[ $fallback != "yes" && $fallback != "$kernel_name" ]] || entries+=("$kernel_name-fallback")
    for entry in "${entries[@]}"; do
      checked=1
      kernel_cmdline=$(sudo limine-entry-tool --get-cmdline "$entry" 2>/dev/null | tail -n 1) || continue
      ! carries_param "$kernel_cmdline" || configured=1
    done
  done
  if ((checked)) && ((!configured)); then
    limine_omitted=1
    echo "The Limine kernel command line leaves out $param; use += rather than = in /etc/default/limine to keep Omarchy's defaults"
  fi
fi

# If Limine is the only managed backend and its config drops our drop-in, no
# rebuild can apply it: warn without pretending a reboot will fix brightness,
# and mark done so updates do not fail in a loop.
if ((limine_omitted)) && [[ $backends != *"systemd-boot"* ]]; then
  sudo install -Dm644 /dev/null "$marker"
  exit 0
fi

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

# Verify Limine actually wrote an entry with the parameter when limine.conf
# carries cmdline: entries; if not, leave the migration pending to retry.
if [[ $backends == *"limine"* ]] && ((!limine_omitted)); then
  limine_conf=${OMARCHY_LIMINE_CONF:-}
  if [[ -z $limine_conf ]]; then
    esp=""
    if [[ -r /etc/default/limine ]]; then
      esp=$(sed -n 's/^ESP_PATH=["'\'']\?\([^"'\'']*\).*/\1/p' /etc/default/limine | tail -n 1)
    fi
    limine_conf="${esp:-/boot}/limine.conf"
  fi
  menu_cmdlines=$(sudo grep -E '^[[:space:]]*cmdline:' "$limine_conf" 2>/dev/null) || menu_cmdlines=""
  built=0
  while IFS= read -r menu_cmdline; do
    ! carries_param "${menu_cmdline#*cmdline:}" || built=1
  done <<<"$menu_cmdlines"
  if [[ -n $menu_cmdlines ]] && ((!built)); then
    echo "The boot menu still has no entry with $param after the rebuild" >&2
    exit 1
  fi
fi

sudo install -Dm644 /dev/null "$marker"
omarchy-state set reboot-required
