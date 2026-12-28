echo "Strip Optional TrustAll from [omarchy] if an upgrade reintroduced it"

# migrations/1787589206.sh already dropped SigLevel = Optional TrustAll once.
# omarchy-upgrade-to-quattro used to rewrite that override when repointing the
# channel, so installs that ran the first migration and then upgraded again
# (or finished upgrade before the packaging fix) can still have it. Strip any
# remaining copy so [omarchy] inherits Required DatabaseOptional.

omarchy_sig_override='SigLevel = Optional TrustAll'

[[ -e /etc/pacman.conf ]] || exit 0

# A non-wheel user can never authorize the repair, so leave it to a wheel user
# rather than deferring this migration forever.
(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

pacman_conf=""
if [[ -r /etc/pacman.conf ]]; then
  pacman_conf=$(cat /etc/pacman.conf)
elif (( EUID != 0 )) && ! pacman_conf=$(sudo -n cat /etc/pacman.conf 2>/dev/null); then
  # 0600 root-only configs are unreadable here. sudo -n true can succeed while
  # sudo cat still prompts, and a cancelled prompt aborts later migrations.
  echo "Waiting for sudo authorization to read pacman signature settings. Run omarchy update as a wheel user."
  exit 75
elif (( EUID == 0 )); then
  pacman_conf=$(cat /etc/pacman.conf)
fi

printf '%s\n' "$pacman_conf" | sed -n '/^\[omarchy\]/,/^\[/p' | grep -qxF "$omarchy_sig_override" || exit 0

# Migrations must never prompt for sudo. Without a cached ticket, defer (75):
# the migration stays pending and runs once omarchy update has authorized,
# like migrations/1795943076.sh.
if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to repair pacman signature settings. Run omarchy update as a wheel user."
  exit 75
fi

# Requiring signatures with an untrusted packaging key would fail every
# omarchy transaction, including the one that could repair it. --local only
# touches the local keyring, so it never prompts past the sudo above.
if omarchy-pkg-missing omarchy-keyring ||
  ! sudo -n pacman-key --list-keys 40DFB630FF42BCFFB047046CF0134EE680CAC571 &>/dev/null; then
  omarchy-update-keyring --local
fi

sudo -n sed -i "/^\[omarchy\]/,/^\[/{/^$omarchy_sig_override$/d}" /etc/pacman.conf
