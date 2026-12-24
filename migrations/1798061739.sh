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
  elif [[ -f $file ]]; then
    active=$(sudo sed '/^[[:space:]]*#/d' "$file")
    [[ $active != *"xe.enable_dpcd_backlight="* ]] || exit 0
  fi
done

sudo omarchy-boot-cmdline set asus-ptl-display-backlight "$param"

# A plain KERNEL_CMDLINE[default]= or a per-kernel override can replace
# earlier drop-ins. Only a successful lookup can tell us that happened.
limine_omitted=0
if [[ $backends == *"limine"* ]]; then
  modules_dir=${OMARCHY_KERNEL_MODULES_DIR:-/usr/lib/modules}
  limine_functions=${OMARCHY_LIMINE_FUNCTIONS:-/usr/lib/limine/limine-common-functions}
  fallback=""
  if [[ -r $limine_functions ]]; then
    # shellcheck disable=SC2016
    fallback=$(sudo bash -c 'source "$1" && load_config >/dev/null && printf "%s\n" "${MKINITCPIO_FALLBACK:-}"' _ "$limine_functions")
  fi
  omitted=()
  configured=0
  for kernel_dir in "$modules_dir"/*/; do
    [[ -f ${kernel_dir}modules.builtin ]] || continue
    kernel_name=$(pacman -Qqo "${kernel_dir}modules.builtin" 2>/dev/null) || continue
    entries=("$kernel_name")
    [[ $fallback != "yes" && $fallback != "$kernel_name" ]] || entries+=("$kernel_name-fallback")
    for entry in "${entries[@]}"; do
      kernel_cmdline=$(sudo limine-entry-tool --get-cmdline "$entry" | tail -n 1)
      if [[ -z $kernel_cmdline ]]; then
        echo "Limine returned no command line for $entry" >&2
        exit 1
      elif carries_param "$kernel_cmdline"; then
        configured=1
      else
        omitted+=("$entry")
      fi
    done
  done
  if (( ${#omitted[@]} )); then
    echo "Limine omits $param for ${omitted[*]}. Check the overrides in /etc/default/limine, use += to keep the defaults, then run sudo omarchy-boot-rebuild."
    limine_omitted=$(( !configured ))
  fi
fi

# When only Limine is managed and every entry overrides the drop-in, no rebuild can apply it.
if (( limine_omitted )) && [[ $backends != *"systemd-boot"* ]]; then
  sudo install -Dm644 /dev/null "$marker"
  exit 0
fi

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

# Only this machine's live kernels are rebuilt. A UKI can embed its command
# line while an old snapshot or another installation still prints one.
if [[ $backends == *"limine"* ]] && ((!limine_omitted)); then
  limine_conf=${OMARCHY_LIMINE_CONF:-}
  if [[ -z $limine_conf ]]; then
    esp=""
    if [[ -f /etc/default/limine ]]; then
      esp=$(sudo sed -n \
        -e 's/^ESP_PATH="\([^"]*\)".*/\1/p' \
        -e "s/^ESP_PATH='\([^']*\)'.*/\1/p" \
        -e 's/^ESP_PATH=\([^"'\''#[:space:]]*\).*/\1/p' \
        /etc/default/limine | tail -n 1)
    fi
    limine_conf="${esp:-/boot}/limine.conf"
  fi
  menu_cmdlines=$(sudo awk -v id="$(</etc/machine-id)" -v omitted=" ${omitted[*]} " '
    $1 ~ /^\/[^\/]/ { mine = 0 }
    $1 == "comment:" && $2 == "machine-id=" id { mine = 1 }
    $1 ~ /^\// { live = mine && $1 ~ /^\/\/[^\/]/ }
    live && $1 == "comment:" && sub(/^kernel-id=/, "", $2) && index(omitted, " " $2 " ") { live = 0 }
    live && $1 == "cmdline:" { print }
  ' "$limine_conf")
  while IFS= read -r menu_cmdline; do
    [[ -n $menu_cmdline ]] || continue
    if ! carries_param "${menu_cmdline#*cmdline:}"; then
      echo "A rebuilt Limine entry is missing $param" >&2
      exit 1
    fi
  done <<<"$menu_cmdlines"
fi

sudo install -Dm644 /dev/null "$marker"
omarchy-state set reboot-required
