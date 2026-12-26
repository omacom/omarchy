#!/bin/bash

set -euo pipefail
source "$(dirname "$0")/base-test.sh"
if (( EUID != 0 )); then
  if unshare --user --map-root-user true 2>/dev/null; then
    exec unshare --user --map-root-user bash "$0"
  fi
  skip "no unprivileged user namespace; skipping combined root transitions"
  exit 0
fi

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
# Execute the protected production entrypoint, replacing only fixed installed
# paths and the two service boundaries. No host services or policies are used.
sed -e "s|/usr/bin/omarchy-security-functions|$ROOT/bin/omarchy-security-functions|" \
  -e "s|/usr/share/omarchy/install/helpers/usb-lock.sh|$scratch/usb|" \
  -e "s|/usr/share/omarchy/install/helpers/thunderbolt-lock.sh|$scratch/bolt|" \
  -e "s|/run/lock/omarchy-usb-lock.lock|$scratch/root.lock|" \
  "$ROOT/bin/omarchy-usb-lock-state" >"$scratch/state"
chmod 755 "$scratch/state"
cat >"$scratch/usb" <<SH
usb_lock_change() {
  printf 'usb\n' >>'$scratch/calls'
  [[ ! -e '$scratch/fail-usb' ]] || return 1
  printf '%s\n' "\$1" >'$scratch/applied-usb'
  if [[ \$1 == lock ]]; then echo locked; else echo unlocked; fi
}
SH
cat >"$scratch/bolt" <<SH
tb_lock_confirm() {
  printf 'bolt\n' >>'$scratch/calls'
  [[ ! -e '$scratch/fail-bolt' ]]
}
tb_lock_change() {
  if [[ \$1 == lock ]]; then
    printf 'freeze\n' >>'$scratch/calls'
  else
    tb_lock_confirm || return 1
  fi
  printf '%s\n' "\$1" >'$scratch/applied-bolt'
}
SH

for action in lock unlock; do
  for outage in bolt usb both none; do
    rm -f "$scratch"/{fail-*,applied-*,calls}
    [[ $outage != "bolt" && $outage != "both" ]] || touch "$scratch/fail-bolt"
    [[ $outage != "usb" && $outage != "both" ]] || touch "$scratch/fail-usb"
    result=0
    "$scratch/state" "$action" >"$scratch/reply" || result=$?
    if [[ $action == "lock" ]]; then
      [[ $(<"$scratch/calls") == $'freeze\nusb\nbolt' ]] || fail 'lock did not freeze before service calls or delayed USB behind Bolt'
      [[ $(<"$scratch/applied-bolt") == "lock" ]] || fail 'a service outage left Bolt unlocked'
    else
      [[ $(<"$scratch/calls") == $'usb\nbolt' ]] || fail 'unlock skipped a controller or opened tunnels before USB'
    fi
    for name in usb bolt; do
      if [[ ! -e $scratch/fail-$name ]]; then
        [[ $(<"$scratch/applied-$name") == "$action" ]] || fail "$outage outage prevented $name $action"
      fi
    done
    if [[ $outage == "none" ]]; then
      (( result == 0 )) && [[ $(<"$scratch/reply") == "${action}ed" ]] || fail "successful combined transition was not acknowledged"
    else
      (( result != 0 )) || fail "partial protection was acknowledged as complete"
      [[ ! -s $scratch/reply ]] || fail "partial transition emitted a success reply"
    fi
    pass "$action attempts both policies and reports $outage failure accurately"
  done
done
