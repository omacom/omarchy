echo "Give a console keymap the XKB layout the boot splash types the disk password with, where the splash's migration skipped it"

# 1795834060 skipped this on a machine whose edited omarchy_hooks.conf still set
# Plymouth's line, then marked itself done, so merging the .pacnew later left the
# splash a KEYMAP it cannot type with. Machine-wide, like that migration.
marker=/var/lib/omarchy/migrations/1796207640
[[ ! -e $marker ]] || exit 0

hooks=$(bash -c 'source <(cat -- /etc/mkinitcpio.conf /etc/mkinitcpio.conf.d/*.conf 2>/dev/null) && echo " ${HOOKS[*]} "')
pending=""
if [[ -e /etc/mkinitcpio.conf.d/omarchy_hooks.conf.pacnew && $hooks == *" udev "* && $hooks == *" plymouth "* && $hooks != *" systemd "* ]]; then
  pending=$(bash -c '
    files=(/etc/mkinitcpio.conf)
    for file in /etc/mkinitcpio.conf.d/*.conf; do
      if [[ $file == */omarchy_hooks.conf ]]; then
        file+=.pacnew
      fi
      files+=("$file")
    done
    source <(cat -- "${files[@]}" 2>/dev/null) && echo " ${HOOKS[*]} "
  ')
fi

# Recorded before the lines go in, so a failed rebuild is retried once they are
# there and the keymap no longer needs them.
rebuild=$marker.rebuild

source "$OMARCHY_PATH/install/provisioning/setup-form.sh"
vconsole_keymap=$(unset KEYMAP XKBLAYOUT; . /etc/vconsole.conf 2>/dev/null || true; [[ -n ${XKBLAYOUT:-} ]] || printf %s "${KEYMAP:-}")
if [[ $hooks == *" omarchy-splash "* || $pending == *" omarchy-splash "* ]] && vconsole_xkb=$(omarchy_keymap_xkb_settings "$vconsole_keymap"); then
  echo "Giving console keymap $vconsole_keymap the XKB layout the boot splash types the disk password with"
  sudo install -Dm644 /dev/null "$rebuild"
  { [[ -z $(tail -c 1 /etc/vconsole.conf) ]] || echo; printf '%s\n' "$vconsole_xkb"; } | sudo tee -a /etc/vconsole.conf >/dev/null
fi

# Only an image the splash draws reads the new lines.
if [[ -e $rebuild && $hooks == *" omarchy-splash "* ]] && ! sudo omarchy-update-boot-splash; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

sudo rm -f "$rebuild"
sudo install -Dm644 /dev/null "$marker"
