echo "Keep non-Latin keyboard layouts out of the initramfs so the LUKS passphrase stays typeable"

# Bundling vconsole.conf in the initramfs makes Plymouth apply the user's
# layout at the LUKS prompt. For layouts that don't type Latin letters, that
# makes the (Latin) passphrase untypeable and locks the user out (#6229).
# Drop the bundling for those layouts and rebuild the UKI. The packaged
# omarchy_hooks.conf now applies the same condition on every rebuild.

hooks_conf="${OMARCHY_MKINITCPIO_HOOKS_CONF:-/etc/mkinitcpio.conf.d/omarchy_hooks.conf}"
vconsole_conf="${OMARCHY_VCONSOLE_CONF:-/etc/vconsole.conf}"
mkinitcpio_cmd="${OMARCHY_BOOT_MKINITCPIO:-/usr/bin/mkinitcpio}"
rebuild_pending="${OMARCHY_VCONSOLE_REBUILD_PENDING:-/var/lib/omarchy/migrations/1784476564.rebuild-pending}"

# vconsole.conf only guarantees KEYMAP, and it need not exist at all. Sourcing
# one that isn't there fails, and under omarchy-migrate's `bash -euo pipefail`
# that aborts every migration behind this one. Unset first so an exported
# XKBLAYOUT can't answer for a file that sets none.
layout=""
[[ -f $vconsole_conf ]] && layout=$(unset XKBLAYOUT; . "$vconsole_conf"; echo "${XKBLAYOUT:-}")
layout="${layout%%,*}"

needs_edit=0
if [[ $layout =~ ^(af|am|ara|bd|bg|by|et|ge|gr|il|in|iq|ir|kg|kh|kz|la|lk|mk|mm|mn|mv|np|rs|ru|sy|th|tj|ua)$ ]] &&
  [[ -f $hooks_conf ]] && grep -qx 'FILES+=(/etc/vconsole.conf)' "$hooks_conf"; then
  needs_edit=1
fi
(( needs_edit )) || [[ -e $rebuild_pending ]] || exit 0

rebuild=()
backends=$(omarchy-boot-backend --managed 2>/dev/null || true)
if [[ -n $backends && $backends != "none" ]] || omarchy-hw-aarch64-googlebook; then
  rebuild=(omarchy-boot-rebuild)
elif omarchy-hw-aarch64-apple && [[ -x $mkinitcpio_cmd ]]; then
  rebuild=("$mkinitcpio_cmd" -P)
fi

if (( needs_edit )); then
  # Record the rebuild before removing the line that triggers it.
  if (( ${#rebuild[@]} )); then
    sudo install -Dm644 /dev/null "$rebuild_pending"
  fi
  sudo sed -i '\|^FILES+=(/etc/vconsole.conf)$|d' "$hooks_conf"
fi

[[ -e $rebuild_pending ]] || exit 0
if (( ${#rebuild[@]} == 0 )); then
  echo "No boot image rebuild tool is available. Run omarchy-migrate again once it is available." >&2
  exit 1
fi

sudo "${rebuild[@]}"
sudo rm -f "$rebuild_pending"
