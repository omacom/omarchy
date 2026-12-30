echo "Remove approval for new USB and Thunderbolt devices"

# Approval for new accessories (#11874) shipped briefly to edge and dev. The
# package update has already removed its commands, units and Polkit rules; this
# undoes what they left on the machine so devices connect as they did before.

usb_state=$HOME/.local/state/omarchy/usb-authorization
tb_dir=/var/lib/omarchy/thunderbolt-authorization
usb_boot_drop_in=/etc/limine-entry-tool.d/usb-authorization.conf
usb_boot_pending=/var/lib/omarchy/usb-authorization-boot.removing
usb_boot_parameter=usbcore.authorized_default=0
usbguard_shipped=1791573373 # when usbguard joined the default packages
# The access every Omarchy path granted with `usbguard add-user`.
usbguard_grant=$'Devices=list,modify,listen\nPolicy=list\nExceptions=listen'

# Reverting has already removed the approval UI. Make the owned daemon
# permissive before any fallible boot or Bolt work, and keep it that way across
# reboot until boot-time deny is gone. Preserve its original config and rules.
usb_removal=/var/lib/omarchy/usb-authorization-removal
usb_removal_override=/etc/systemd/system/usbguard.service.d/omarchy-removal.conf

# Publish complete files so a crash during a retry cannot truncate the policy
# that the next boot needs to authorize input.
usb_removal_write() {
  local path=$1 mode=$2 temporary
  temporary=$(sudo mktemp "$path.XXXXXX") || return 1
  if sudo tee "$temporary" >/dev/null && sudo chmod "$mode" "$temporary" && sudo mv -fT "$temporary" "$path"; then
    return 0
  else
    sudo rm -f "$temporary"
    return 1
  fi
}

# Leave a USBGuard the user set up before Omarchy shipped it. pacman resets the
# install date on every upgrade, so ask its log when usbguard first arrived.
usbguard_from_omarchy() {
  local first

  # Another user may already have completed this removal and enabled the new
  # lock policy. A stale per-user legacy marker must not uninstall its daemon.
  [[ ! -e /etc/omarchy/usb-lock.enabled && ! -e /etc/omarchy/usb-lock.disabled ]] || return 1
  # A previous user's failed cleanup already established ownership. Its
  # root-only recovery directory is shared even when this user has no grant.
  if [[ -d $usb_removal && ! -L $usb_removal && $(stat -c '%u:%a' "$usb_removal") == "0:700" ]]; then
    return 0
  fi
  if [[ -f $usb_state/policy-generated-by-omarchy ]]; then
    return 0
  fi
  first=$(grep -m1 -oP '^\[\K[^]]+(?=\] \[ALPM\] installed usbguard )' /var/log/pacman.log) || return 1
  (( $(date -d "$first" +%s) >= usbguard_shipped )) || return 1
  [[ $(sudo cat "/etc/usbguard/IPCAccessControl.d/$USER" 2>/dev/null) == "$usbguard_grant" ]]
}

usb_removal_prepare() {
  sudo install -d -m700 "$usb_removal"
  printf 'allow\n' | usb_removal_write "$usb_removal/rules.conf" 600
  usb_removal_write "$usb_removal/daemon.conf" 600 <<EOF
RuleFile=$usb_removal/rules.conf
ImplicitPolicyTarget=allow
PresentDevicePolicy=apply-policy
PresentControllerPolicy=keep
InsertedDevicePolicy=apply-policy
AuthorizedDefault=all
RestoreControllerDeviceState=false
IPCAllowedUsers=root
EOF
  sudo install -d -m755 "${usb_removal_override%/*}"
  usb_removal_write "$usb_removal_override" 644 <<EOF
[Service]
ExecStart=
ExecStart=/usr/bin/usbguard-daemon -f -s -c $usb_removal/daemon.conf
EOF
  sudo systemctl daemon-reload
  if systemctl is-failed --quiet usbguard.service; then
    sudo systemctl reset-failed usbguard.service
  fi
  sudo systemctl enable usbguard.service
  sudo systemctl restart usbguard.service
}

usbguard_masked=0
if omarchy-pkg-present usbguard && usbguard_from_omarchy; then
  if ! state=$(systemctl is-enabled usbguard.service); then
    case $state in
      masked | masked-runtime) usbguard_masked=1 ;;
      disabled | linked | linked-runtime) ;;
      *) exit 1 ;;
    esac
  fi
  if (( ! usbguard_masked )); then usb_removal_prepare; fi
fi

# The approval watchers. Their unit files are gone, so systemctl disable can't
# find them; drop the enablement links directly.
for unit in omarchy-usb-authorization.service omarchy-thunderbolt-authorization.service; do
  systemctl --user stop "$unit" 2>/dev/null || true
  rm -f "$HOME"/.config/systemd/user/*.{wants,requires}/"$unit"
done
legacy_watcher=$HOME/.config/systemd/user/omarchy-usb-authorization.service
if [[ ! $legacy_watcher -ef /dev/null && ( ! -f $legacy_watcher || -s $legacy_watcher ) ]]; then
  rm -f "$legacy_watcher"
fi
systemctl --user daemon-reload || [[ ! -S ${XDG_RUNTIME_DIR:-/run/user/$UID}/systemd/private ]]

bolt_list() {
  sudo busctl --system --json=short call org.freedesktop.bolt /org/freedesktop/bolt org.freedesktop.bolt1.Manager "$1" | jq -r '.data[0][]'
}

# A device or controller missing from Bolt's inventory has nothing to restore.
# Any other failed read stops the migration, so it is retried.
bolt_has() {
  grep -qxF "/org/freedesktop/bolt/$1/${2//-/_}" <<<"$bolt_known"
}

bolt_get() {
  sudo busctl --system --json=short get-property org.freedesktop.bolt "/org/freedesktop/bolt/$1/${2//-/_}" "org.freedesktop.bolt1.$3" "$4" | jq -c .data
}

if [[ -d $tb_dir || -e /etc/omarchy/thunderbolt-authorization.enabled || -e /etc/omarchy/thunderbolt-authorization.pending ]]; then
  sudo systemctl stop omarchy-thunderbolt-authorization.service 2>/dev/null || true
  sudo rm -f /etc/systemd/system/multi-user.target.wants/omarchy-thunderbolt-authorization.service \
    /etc/omarchy/thunderbolt-authorization.enabled /etc/omarchy/thunderbolt-authorization.pending
  sudo systemctl daemon-reload

  state=$(sudo cat "$tb_dir/policy.json" 2>/dev/null || echo '{}')
  recovery=$(sudo cat "$tb_dir/boot-recovery.json" 2>/dev/null || echo '{}')

  # Thunderbolt Boot replaced device policies and emptied the firmware boot
  # allowlists. The originals were saved when it was turned on, or only in the
  # recovery journal if turning it on was interrupted.
  firmware=$(jq -c --argjson recovery "$recovery" \
    '.boot_original // (if $recovery.policies then $recovery | {policies, acls} else {} end)' <<<"$state")

  bolt_devices=$(bolt_list ListDevices)
  bolt_domains=$(bolt_list ListDomains)
  bolt_known=$bolt_devices$'\n'$bolt_domains

  while read -r uid policy; do
    if bolt_has devices "$uid"; then
      current=$(bolt_get devices "$uid" Device Policy)
      if [[ $current != "\"$policy\"" ]]; then
        sudo boltctl config device.policy "$uid" "$policy"
      fi
    fi
  done < <(jq -r '.policies // {} | to_entries[] | "\(.key) \(.value)"' <<<"$firmware")

  # Bolt rejects a BootACL write that changes nothing, so compare first.
  unrestored=0
  while read -r uid; do
    acl=$(jq -c --arg uid "$uid" '.acls[$uid]' <<<"$firmware")
    if ! bolt_has domains "$uid"; then
      echo "Thunderbolt controller $uid is not present; its firmware boot allowlist was not restored."
      unrestored=1
      continue
    fi
    current=$(bolt_get domains "$uid" Domain BootACL)
    if [[ $current != "$acl" ]]; then
      mapfile -t entries < <(jq -r '.[]' <<<"$acl")
      sudo busctl --system set-property org.freedesktop.bolt "/org/freedesktop/bolt/domains/${uid//-/_}" \
        org.freedesktop.bolt1.Domain BootACL as "${#entries[@]}" "${entries[@]}"
    fi
  done < <(jq -r '.acls // {} | keys[]' <<<"$firmware")

  # Accessories approved here were stored with Bolt's manual policy, which
  # Bolt won't authorize on its own. Hand back the ones Omarchy stored, as the
  # removal command did, never a manual policy somebody else set.
  while read -r uid store_time; do
    if bolt_has devices "$uid"; then
      current=$(bolt_get devices "$uid" Device Policy)
      stored=$(bolt_get devices "$uid" Device StoreTime)
      if [[ $current == '"manual"' && $stored == "$store_time" ]]; then
        sudo boltctl config device.policy "$uid" auto
      fi
    fi
  done < <(jq -r '(.trusted // {}) as $trusted | .enrolled // {} | to_entries[] | select($trusted[.key]) | "\(.key) \(.value.StoreTime)"' <<<"$state")

  # A first setup that failed and then failed to undo itself can lose
  # policy.json after switching Bolt off; Bolt's original config is then only
  # in the setup journal. A deferred install that never finished setup left
  # Bolt's mode untouched and has neither.
  setup=$(sudo cat "$tb_dir/setup-recovery.json" 2>/dev/null || echo '{}')
  config=$(jq -c '[.files // {} | to_entries[] | select(.key | endswith("/boltd.conf")) | .value]' <<<"$setup")
  mode=$(jq -r '.original_authmode // empty' <<<"$state")
  if [[ -z $mode && $config != "[]" ]]; then
    mode=$(jq -r '.[0].data // ""' <<<"$config" | base64 -d | awk '
      /^[[:space:]]*\[/ { section = ($0 ~ /^[[:space:]]*\[config\][[:space:]]*$/) }
      section && /^[[:space:]]*AuthMode[[:space:]]*=/ { sub(/^[^=]*=[[:space:]]*/, ""); sub(/[[:space:]]*$/, ""); mode = $0 }
      END { print mode == "" ? "enabled" : mode }
    ')
  fi
  if [[ -n $mode ]]; then
    sudo boltctl config global.auth-mode "$mode"
  fi

  if (( unrestored )) && [[ -d $tb_dir ]]; then
    sudo mv -T "$tb_dir" "$tb_dir.unrestored"
    echo "The saved Thunderbolt settings are kept in $tb_dir.unrestored."
  else
    sudo rm -rf "$tb_dir"
  fi
  sudo rm -rf /run/omarchy-thunderbolt-authorization
fi

# limine-mkinitcpio reports success even when a kernel image fails to build, so
# check every current kernel entry. Limine's command line wins, except under
# Secure Boot, where the signed image's embedded one does.
usb_boot_cleared() {
  local entries key value esp secure_boot=0 found=0
  local efivar=/sys/firmware/efi/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c

  if [[ -r $efivar && $(od -An -t u1 -j 4 -N 1 "$efivar") == *1 ]]; then
    secure_boot=1
  fi
  esp=$(sed -n 's/^ESP_PATH=["'\'']\?\([^"'\'']*\).*/\1/p' /etc/default/limine | tail -1)
  esp=${esp:-/boot}
  entries=$(sudo awk '
    /^  \/\/[^\/]/ { entry = 1; next }
    /^ *\// { entry = 0 }
    entry && /^  (path|cmdline):/ { key = $1; sub(/^  [a-z]+:[[:space:]]*/, ""); print key "\t" $0 }
  ' "$esp/limine.conf") || return 1

  while IFS=$'\t' read -r key value; do
    if [[ $key == "cmdline:" ]]; then
      [[ " $value " != *" $usb_boot_parameter "* ]] || return 1
    elif [[ $key == "path:" ]]; then
      found=1
      if (( secure_boot )); then
        value=${value#'boot():'}
        value=$esp${value%%#*}
        sudo test -r "$value" || return 1
        if sudo grep -qaF "$usb_boot_parameter" "$value"; then
          return 1
        fi
      fi
    fi
  done <<<"$entries"
  (( found ))
}

# The opt-in USB at Boot setting: the parameter on the kernel command line, for
# new boot entries and new snapshots. Keep a marker until the rebuilt entries
# are verified, so an interrupted rebuild is retried rather than skipped.
if [[ -e $usb_boot_drop_in || -e $usb_boot_pending ]] || grep -Fqx '# Omarchy USB authorization begin' /etc/default/limine 2>/dev/null; then
  sudo touch "$usb_boot_pending"
  sudo rm -f "$usb_boot_drop_in"
  sudo sed -i '/^# Omarchy USB authorization begin$/,/^# Omarchy USB authorization end$/d' /etc/default/limine
  sudo limine-mkinitcpio
  if ! usb_boot_cleared; then
    echo "A boot entry still has $usb_boot_parameter, so USBGuard stays permissive until it is rebuilt. Run omarchy-migrate to retry."
    exit 1
  fi
  sudo rm -f "$usb_boot_pending"
fi

if omarchy-pkg-present usbguard && usbguard_from_omarchy; then
  if (( usbguard_masked )); then
    # A mask doesn't stop an already running daemon, and disable ignores
    # masked units. Remove only the old enablement links, never the mask.
    if ! state=$(systemctl is-active usbguard.service); then
      [[ -n $state ]] || exit 1
    fi
    case $state in
      inactive | failed) ;;
      *) sudo systemctl stop usbguard.service ;;
    esac
    for link in /{etc,run}/systemd/system/multi-user.target.wants/usbguard.service; do
      if [[ -L $link && $link -ef /usr/lib/systemd/system/usbguard.service ]]; then
        sudo rm -f "$link"
      fi
    done
  else
    sudo systemctl disable --now usbguard.service
  fi
  # USBGuard leaves the root hubs denying new devices when it exits, until
  # the next boot. Restore the kernel default and authorize what it blocked.
  shopt -s nullglob
  echo 1 | sudo tee /sys/bus/usb/devices/usb*/authorized_default /sys/bus/usb/devices/*/authorized >/dev/null
  shopt -u nullglob
  omarchy-pkg-drop usbguard

  # The approval access granted to each user outlives the package.
  while IFS= read -r -d '' grant; do
    if [[ $(sudo cat "$grant") == "$usbguard_grant" ]]; then
      sudo rm -f "$grant"
    fi
  done < <(sudo find /etc/usbguard/IPCAccessControl.d -maxdepth 1 -type f -print0 2>/dev/null)
  sudo rmdir /etc/usbguard/IPCAccessControl.d /etc/usbguard 2>/dev/null || true
fi

if [[ -d $usb_removal ]] && ! omarchy-pkg-present usbguard; then
  sudo rm -f "$usb_removal_override"
  sudo rm -rf "$usb_removal"
  sudo systemctl daemon-reload
fi

for action in /usr/share/polkit-1/actions/org.omarchy.usb.policy /usr/share/polkit-1/actions/org.omarchy.thunderbolt.policy; do
  if [[ -e $action ]] && ! pacman -Qo "$action" &>/dev/null; then
    sudo rm -f "$action"
  fi
done

rm -rf "$usb_state"
