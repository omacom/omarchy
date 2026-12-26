#!/bin/bash

set -euo pipefail
source "$(dirname "$0")/base-test.sh"
export PATH="$ROOT/bin:$PATH"
source "$ROOT/install/helpers/usb-lock.sh"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
USB_LOCK_DIR=$scratch/runtime
USB_LOCK_ENABLED=$scratch/enabled
USB_LOCK_DISABLED=$scratch/disabled
USB_LOCK_APPROVAL=$scratch/approval
USB_LOCK_TRUST=$scratch/trust
USB_LOCK_SYSFS=$scratch/sysfs
mkdir -p "$USB_LOCK_SYSFS/usb1" "$USB_LOCK_SYSFS/1-1"
echo 0 >"$USB_LOCK_SYSFS/usb1/authorized_default"
echo 0 >"$USB_LOCK_SYSFS/1-1/authorized"
calls=$scratch/calls
device_inventory_file=$scratch/devices
active=1 enabled=0 failure="" manual=0 limited=0

usbguard() {
  if [[ $1 == "append-rule" ]]; then
    [[ $# == 3 && $2 == "--temporary" && $failure != "append" ]] || return 1
    usbguard-rule-parser "$3" >/dev/null || return 1
    cp "$USB_LOCK_DIR/rules.conf" "$scratch/loaded"
    case $failure in
      kill-append) kill -KILL "$BASHPID" ;;
      lost-reply) return 1 ;;
      reconnect) sed -i 's/^4: allow /7: block /' "$device_inventory_file" ;;
    esac
    echo 20
    return
  elif [[ $1 == "allow-device" || $1 == "block-device" ]]; then
    local line target=${1%-device}
    if [[ $failure == "replaced" ]]; then
      sed -i 's/Dock keyboard/Replacement/' "$device_inventory_file"
    fi
    while IFS= read -r line; do
      if [[ ${line#*: } == "$2" ]]; then
        printf '%s: %s %s\n' "${line%%:*}" "$target" "${2#* }"
      else
        printf '%s\n' "$line"
      fi
    done <"$device_inventory_file" >"$scratch/updated"
    mv "$scratch/updated" "$device_inventory_file"
    if [[ $1 == "allow-device" ]]; then
      case $failure in
        interrupted) kill -TERM "$BASHPID" ;;
        kill-allow) kill -KILL "$BASHPID" ;;
      esac
    fi
    return
  fi
  [[ $1 == "list-devices" ]] || return 1
  (( active )) || return 1
  [[ $failure != "inventory" ]] || return 1
  case ${2:-} in
    --blocked) grep ': block ' "$device_inventory_file" || [[ $? == 1 ]] ;;
    --allowed) grep ': allow ' "$device_inventory_file" || [[ $? == 1 ]] ;;
    *) cat "$device_inventory_file" ;;
  esac
}
systemctl() {
  printf '%s\n' "$*" >>"$calls"
  if [[ $1 == "is-enabled" ]]; then
    local status=$enabled
    [[ $failure != "query" ]] || return 1
    if [[ ${!#} == "${masked_unit:-}" ]]; then echo "$mask"; return 1; fi
    if [[ ${!#} == "usbguard.service" || ${!#} == "usbguard-dbus.service" ]]; then status=$manual; fi
    if [[ $2 != "--quiet" ]]; then
      if (( status )); then echo enabled; else echo disabled; fi
    fi
    (( status ))
  elif [[ ${!#} == "usbguard.service" || ${!#} == "usbguard-dbus.service" ]]; then
    (( manual ))
  elif [[ $1 == "is-active" ]]; then
    (( active ))
  elif [[ $1 == "is-failed" ]]; then
    (( limited ))
  elif [[ $1 == "show" ]]; then
    echo 0123456789abcdef0123456789abcdef
  elif [[ $1 == "enable" ]]; then
    enabled=1
    if [[ $failure == "enable" ]]; then active=0 limited=1; return 1; fi
    (( ! limited )) || return 1
    active=1
  elif [[ $1 == "reset-failed" ]]; then
    limited=0
  elif [[ $1 == "restart" ]]; then
    if [[ $failure == "restart" ]]; then active=0 limited=1; return 1; fi
    (( ! limited )) || return 1
    active=1
    cp "$USB_LOCK_DIR/rules.conf" "$scratch/loaded"
    # Model PresentDevicePolicy=apply-policy for the crash fixture's device.
    if [[ -n ${reapply:-} && $failure != "stale-live" ]] && ! grep -Fqx -- "$reapply" "$scratch/loaded"; then
      usbguard block-device "$reapply"
    fi
  elif [[ $1 == "disable" ]]; then
    [[ $failure != "stop" ]] || return 1
    enabled=0
    active=0
  fi
}

# omarchy-settings stages etc/ recursively. Assert both shipped files and
# refuse activation when either is missing from an installed package tree.
mkdir "$scratch/package"
cp -a "$ROOT/etc" "$scratch/package/"
USB_LOCK_UNIT=$scratch/package/etc/systemd/system/omarchy-usb-lock.service
USB_LOCK_POLKIT=$scratch/package/etc/polkit-1/rules.d/40-omarchy-usb-lock.rules
USB_LOCK_WATCH=$scratch/package/etc/systemd/user/omarchy-usb-lock-watch.service
[[ -f $USB_LOCK_UNIT && -f $USB_LOCK_POLKIT ]] || fail "the settings package needs the service and Polkit rule"
grep -Fq 'ExecStartPre=/usr/bin/omarchy-usb-lock-admin prepare' "$USB_LOCK_UNIT" || fail "the installed unit must prepare its policy"
run_node_test <<'JS'
const vm = require('vm')
const fs = require('fs')
let rule
vm.runInNewContext(fs.readFileSync(path.join(root, 'etc/polkit-1/rules.d/40-omarchy-usb-lock.rules'), 'utf8'), {
  polkit: {addRule(fn) {rule = fn}, Result: {YES: 'yes', NO: 'no'}}
})
const subject = {local: true, active: true, isInGroup: group => group === 'wheel'}
const action = {id: 'org.freedesktop.policykit.exec', lookup: key => key === 'program' ? '/usr/bin/omarchy-usb-lock-state' : ''}
assert(rule(action, subject) === 'yes', 'active local wheel users can request a policy transition through pkexec')
assert(rule({...action, id: 'org.omarchy.usb-lock.state'}, subject) === 'yes', 'preview action compatibility retains the same boundary')
assert(rule(action, {...subject, active: false}) === 'no', 'inactive sessions cannot request a transition')
assert(rule(action, {...subject, local: false}) === 'no', 'remote sessions cannot request a transition')
assert(rule(action, {...subject, isInGroup: () => false}) === 'no', 'non-administrators cannot request a transition')
assert(rule({...action, lookup: () => '/usr/bin/omarchy-usb-lock-admin'}, subject) === undefined, 'the rule cannot elevate the administrative helper')
assert(rule({...action, id: 'another.action'}, subject) === undefined, 'unrelated actions receive no grant')
JS
for path in "$USB_LOCK_UNIT" "$USB_LOCK_POLKIT" "$USB_LOCK_WATCH"; do
  mv "$path" "$path.saved"
  if usb_lock_enable >"$scratch/setup-error" 2>&1; then fail "missing package support must reject enable"; fi
  grep -q 'service or permissions are missing' "$scratch/setup-error" || fail "setup must identify incomplete packaging"
  [[ ! -e $USB_LOCK_ENABLED ]] || fail "incomplete setup must not publish an enable marker"
  mv "$path.saved" "$path"
done
pass "package tree includes service and permissions; missing files prevent enforcement"

device='allow id 046d:c53a serial "" name "USB Receiver" hash "KCUFt1MumW4Pfs/8YXWzGQB6Hsnm8qkDqFVjfY0NIBY=" parent-hash "m7yTNWlczwBbYn+uRP6TRsY5AceKmAZ0Et6mgy58+/o=" via-port "3-1.1.2.1" with-interface { 03:01:01 03:01:02 03:00:00 } with-connect-type "unknown"'
portable=$(usb_lock_portable_rule "$device")
expected=${device/ parent-hash* with-interface/ with-interface}
[[ $portable == "${expected% with-connect-type*}" ]] || fail "portable policy must retain all non-location attributes"
for connection in hotplug hardwired; do
  moved=${device/unknown/$connection}
  moved=${moved/3-1.1.2.1/2-4}
  [[ $(usb_lock_portable_rule "$moved") == "$portable" ]] || fail "moving a $connection device behind a hub changed its identity"
done
hostile='allow id 1234:5678 name "via-port \"fake\" parent-hash \"fake\" $(touch /tmp/usb-lock-injected)" hash "identity" via-port "1-2"'
[[ $(usb_lock_portable_rule "$hostile") == "${hostile% via-port*}" ]] || fail "quoted device names must remain data"
if usb_lock_portable_rule 'allow id 1234:5678 name "unterminated' >/dev/null; then fail "malformed identity must fail"; fi
pass "portable identities preserve attributes and treat device text as data"

printf '7: %s\n8: block id 1234:5678 name "Blocked"\n' "$device" >"$device_inventory_file"
: >"$calls"
usb_lock_prepare || fail "boot preparation works"
[[ $(<"$USB_LOCK_DIR/rules.conf") == $'# unlocked\nallow' ]] || fail "new boot starts permissive"
[[ $(usb_lock_change lock) == off ]] || fail "disabled feature is a no-op"
touch "$USB_LOCK_ENABLED"
[[ $(usb_lock_change lock) == locked ]] || fail "lock acknowledges applied policy"
grep -qx block "$scratch/loaded" || fail "locked policy denies unmatched devices"
! grep -q 'Blocked\|via-port\|parent-hash' "$scratch/loaded" || fail "snapshot contains only allowed portable identities"
pass "boot is permissive; locking freezes portable identities and excludes blocked devices"

cp "$scratch/loaded" "$scratch/frozen"
printf '9: allow id 1234:5678 name "Arrived while locked"\n' >>"$device_inventory_file"
usb_lock_prepare
usb_lock_change lock >/dev/null || fail "repeat lock works"
cmp -s "$scratch/loaded" "$scratch/frozen" || fail "restart or repeated lock learned a new device"
pass "daemon preparation, shell recovery and repeat lock preserve the frozen snapshot"

usb_lock_change unlock >/dev/null || fail "unlock applies permissive policy"
[[ $(<"$scratch/loaded") == $'# unlocked\nallow' ]] || fail "unlock authorizes waiting devices through policy reload"
pass "unlock reloads a permissive policy without permanent approvals"

# Default-mode unlock admission must survive disconnection across later locks.
# Keep a separate runtime so this lifecycle also models expiration at reboot.
(
  USB_LOCK_DIR=$scratch/reconnect/runtime
  USB_LOCK_TRUST=$scratch/reconnect/trust
  device_inventory_file=$scratch/reconnect/devices
  usb_lock_prepare
  printf '1: allow id 1111:1111 name "Boot input"\n' >"$device_inventory_file"
  usb_lock_change lock >/dev/null
  printf '7: %s\n' "${device/allow /block }" >>"$device_inventory_file"
  usb_lock_change unlock >/dev/null
  [[ -f $USB_LOCK_DIR/session.conf ]] && grep -Fqx -- "$portable" "$USB_LOCK_DIR/session.conf" ||
    fail "default unlock lost the temporary identity of a waiting device"
  [[ ! -e $USB_LOCK_TRUST/approved.conf ]] || fail "automatic admission became permanent"
  # The admitted receiver is absent for the next entire lock/unlock cycle.
  printf '1: allow id 1111:1111 name "Boot input"\n' >"$device_inventory_file"
  usb_lock_change lock >/dev/null
  grep -Fqx -- "$portable" "$scratch/loaded" || fail "a disconnected admitted device cannot reconnect during the next lock"
  usb_lock_change unlock >/dev/null
  usb_lock_change lock >/dev/null
  grep -Fqx -- "$portable" "$scratch/loaded" || fail "an offline lock cycle discarded temporary trust"
  ! grep -Eq 'via-port|parent-hash' "$scratch/loaded" || fail "temporary identity depends on its old port or hub"
  # A repeat lock must not capture a different identity that arrives afterward.
  printf '8: %s\n' "${device/USB Receiver/Different identity}" >>"$device_inventory_file"
  usb_lock_change lock >/dev/null
  ! grep -q 'Different identity' "$scratch/loaded" || fail "a repeat lock trusted a different identity"
  rm -r "$USB_LOCK_DIR"
  usb_lock_prepare
  printf '1: allow id 1111:1111 name "Boot input"\n' >"$device_inventory_file"
  usb_lock_change lock >/dev/null
  ! grep -Fqx -- "$portable" "$scratch/loaded" || fail "a fresh boot retained temporary consent"
)
pass "default unlock consent survives disconnected lock cycles and expires with the boot runtime"

active=0
if usb_lock_change lock >/dev/null; then fail "a first lock needs a live inventory"; fi
[[ $(<"$USB_LOCK_DIR/rules.conf") == $'# unlocked\nallow' ]] || fail "an unavailable inventory must not create a trusted snapshot"
usb_lock_change unlock >/dev/null || fail "unlock can restore the unavailable daemon before another lock"
active=1
pass "an outage before the first snapshot never invents trusted devices"

failure=inventory
if usb_lock_change lock >/dev/null; then fail "inventory failure must not acknowledge protection"; fi
[[ $(<"$USB_LOCK_DIR/rules.conf") == $'# unlocked\nallow' ]] || fail "inventory failure changes policy"
failure=restart
if usb_lock_change lock >/dev/null; then fail "restart failure must not acknowledge protection"; fi
grep -qx '# locked' "$USB_LOCK_DIR/rules.conf" || fail "failed restart discarded frozen policy"
cp "$USB_LOCK_DIR/rules.conf" "$scratch/frozen"
printf '10: allow id 1111:2222 name "Late arrival"\n' >>"$device_inventory_file"
failure=""
usb_lock_change lock >/dev/null || fail "retry applies the frozen policy"
cmp -s "$scratch/loaded" "$scratch/frozen" || fail "retry recaptured devices"
(( active )) || fail "lock retry must restart an inactive daemon"
active=0 limited=1
usb_lock_change unlock >/dev/null || fail "unlock must recover an inactive rate-limited daemon"
[[ $(<"$scratch/loaded") == $'# unlocked\nallow' ]] || fail "recovered unlock must allow queued devices"
(( active )) || fail "unlock recovery did not start the daemon"
pass "inventory and daemon failures do not report success or widen the lock snapshot"

manual=1
if usb_lock_enable >/dev/null 2>&1; then fail "setup replaces an existing USBGuard service"; fi
if usb_lock_disable >/dev/null 2>&1; then fail "removal relaxes a different USBGuard service"; fi
manual=0 failure=stop
if usb_lock_disable >/dev/null; then fail "failed stop must fail removal"; fi
[[ -e $USB_LOCK_ENABLED ]] || fail "failed removal lost its recovery marker"
[[ $(<"$USB_LOCK_SYSFS/usb1/authorized_default") == 0 ]] || fail "failed removal relaxed kernel defaults"
failure=""
usb_lock_disable >/dev/null || fail "removal can be retried"
[[ ! -e $USB_LOCK_ENABLED && ! -e $USB_LOCK_DIR/rules.conf ]] || fail "removal leaves protection enabled"
[[ $(<"$USB_LOCK_SYSFS/usb1/authorized_default") == 1 && $(<"$USB_LOCK_SYSFS/1-1/authorized") == 1 ]] || fail "removal restores connected devices and hub defaults without legacy helpers"
pass "manual USBGuard is preserved and failed removal remains retryable"

# Each update/login respects explicit machine-wide mode and opt-out state.
usb_lock_defaults >/dev/null || fail "an opted-out default migration must succeed"
[[ ! -e $USB_LOCK_ENABLED ]] || fail "migration reenabled an opted-out machine"
rm "$USB_LOCK_DISABLED"
manual=1
usb_lock_defaults >/dev/null || fail "manual policy preservation must succeed"
[[ ! -e $USB_LOCK_ENABLED ]] || fail "defaults replaced a manual USBGuard"
manual=0
for mask in masked masked-runtime; do
  for masked_unit in usbguard.service usbguard-dbus.service "$USB_LOCK_SERVICE"; do
    usb_lock_defaults >/dev/null || fail "a $mask $masked_unit must not block default setup"
    [[ ! -e $USB_LOCK_ENABLED ]] || fail "defaults ignored a $mask $masked_unit"
  done
done
unset masked_unit
failure=query
if usb_lock_defaults >/dev/null; then fail "failed policy lookup must not be treated as a mask"; fi
[[ ! -e $USB_LOCK_ENABLED ]] || fail "defaults published a marker without establishing ownership"
failure=enable
if usb_lock_defaults >/dev/null; then fail "failed initial start must fail default setup"; fi
failure=""
ln -s /dev/null "$scratch/masked-watch.service"
USB_LOCK_WATCH=$scratch/masked-watch.service usb_lock_defaults >/dev/null || fail "a masked watcher must not prevent default lock protection"
[[ -e $USB_LOCK_ENABLED && ! -e $USB_LOCK_APPROVAL ]] || fail "default mode must protect only while locked"
(( active )) || fail "default setup retry must start USBGuard after an initial failure"
pass "defaults enable lock protection and preserve opt-outs and manual policy"

# Enabling optional approval trusts current input. Later unlock refreshes must
# not turn into blanket approval; only devices arriving during a lock qualify.
printf '1: allow id 1111:1111 name "Keyboard"\n' >"$device_inventory_file"
usb_lock_mode approval
usb_lock_change unlock >/dev/null
[[ $(head -n1 "$scratch/loaded") == '# approval' ]] || fail "optional mode must deny new unlocked arrivals"
printf '2: block id 2222:2222 name "Already denied" via-port "1-3" with-connect-type "hotplug"\n' >>"$device_inventory_file"
usb_lock_change unlock >/dev/null
! grep -q 'Already denied' "$scratch/loaded" || fail "repeated unlock approved a new arrival"
usb_lock_change lock >/dev/null
sed -i 's/via-port "1-3" with-connect-type "hotplug"/via-port "4-2.1" with-connect-type "unknown"/' "$device_inventory_file"
printf '3: block id 3333:3333 name "Arrived while locked"\n' >>"$device_inventory_file"
usb_lock_change unlock >/dev/null
[[ $(head -n1 "$scratch/loaded") == '# approval' ]] || fail "unlock must retain the optional mode"
grep -q 'Arrived while locked' "$scratch/loaded" || fail "unlock must automatically admit devices connected while locked"
! grep -q 'Already denied' "$scratch/loaded" || fail "unlock admitted a device denied before locking"
printf '4: block id 4444:4444 name "Later unlocked arrival"\n' >>"$device_inventory_file"
usb_lock_change unlock >/dev/null
! grep -q 'Later unlocked arrival' "$scratch/loaded" || fail "refresh must not automatically approve unlocked arrivals"
pass "optional unlocked protection admits locked arrivals only and preserves earlier denials"

generation=0123456789abcdef0123456789abcdef
# The dock controller appeared only after the PCIe tunnel opened. There is
# no evidence its children were connected before the unlock inventory.
(
  USB_LOCK_DIR=$scratch/dock-runtime
  device_inventory_file=$scratch/dock-devices
  usb_lock_prepare
  printf '2: block id 2222:2222 name "Already denied"\n' >"$device_inventory_file"
  usb_lock_change unlock >/dev/null
  usb_lock_change lock >/dev/null
  usb_lock_change unlock >/dev/null
  dock='block id 5555:5555 name "Dock keyboard" via-port "4-1"'
  printf '5: %s\n6: block id 6666:6666 name "Other port"\n' "$dock" >>"$device_inventory_file"
  usb_lock_change unlock >/dev/null
  if grep -Eq 'Dock keyboard|Other port|Already denied' "$scratch/loaded"; then fail "late discovery widened unlocked approval"; fi
  if usb_lock_approve session 5 "$dock" aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa; then fail "temporary approval accepted a stale generation"; fi
  failure=replaced
  if usb_lock_approve session 5 "$dock" "$generation"; then fail "temporary approval accepted a replacement"; fi
  [[ -z $(usb_lock_list_approved) ]] || fail "a replaced device left a reusable grant"
  failure=""
  sed -i 's/Replacement/Dock keyboard/' "$device_inventory_file"
  usb_lock_approve session 5 "$dock" "$generation" || fail "cannot temporarily allow the selected USB child"
  [[ ! -e $USB_LOCK_TRUST/approved.conf ]] || fail "temporary USB approval wrote permanent consent"
  grep -Fqx '5: allow id 5555:5555 name "Dock keyboard" via-port "4-1"' "$device_inventory_file" || fail "selected USB device stayed blocked"
  inventory=$(usb_lock_list_approved)
  token=${inventory%%$'\t'*}
  sed -i '/Dock keyboard/d' "$device_inventory_file"
  usb_lock_change lock >/dev/null
  grep -Fqx 'allow id 5555:5555 name "Dock keyboard"' "$scratch/loaded" || fail "temporary USB approval lost on disconnect and lock"
  if grep -Eq 'Other port|Already denied' "$scratch/loaded"; then fail "temporary approval included another device"; fi
  if usb_lock_approve session 6 'block id 6666:6666 name "Other port"' "$generation"; then fail "temporary approval during a lock"; fi
  usb_lock_change unlock >/dev/null
  (
    USB_LOCK_DIR=$scratch/next-boot
    usb_lock_prepare
    [[ -z $(usb_lock_list_approved) && -z $(usb_lock_rules) ]] || fail "temporary approval survived fresh boot state"
  )
  usb_lock_forget "$token" || fail "temporary approval cannot be forgotten"
  usb_lock_change lock >/dev/null
  if grep -q 'Dock keyboard' "$scratch/loaded"; then fail "forgotten temporary approval returned"; fi
)
pass "late dock USB needs explicit temporary approval, bound to one live identity until forgotten or reboot"

rule='block id 4444:4444 name "Later unlocked arrival"'
for choice in always session; do
  (
    cp "$device_inventory_file" "$scratch/consent-devices"
    device_inventory_file=$scratch/consent-devices
    USB_LOCK_DIR=$scratch/consent-$choice
    USB_LOCK_TRUST=$scratch/trust-$choice
    mkdir -p "$USB_LOCK_DIR" "$USB_LOCK_TRUST"
    runtime_policy="$USB_LOCK_DIR/rules.conf"
    printf '# approval\nallow id 1111:1111\n' >"$runtime_policy"
    printf 'allow id 1111:1111\n' >"$USB_LOCK_TRUST/approved.conf"
    mv() {
      if [[ $failure == "save" && ${!#} == */approved.conf ]]; then return 1; fi
      if [[ $failure == "policy" && ${!#} == "$runtime_policy" ]]; then return 1; fi
      command mv "$@"
    }
    for failure in save policy append lost-reply reconnect interrupted; do
      if usb_lock_approve "$choice" 4 "$rule" "$generation"; then fail "accepted failed $choice $failure"; fi
      if [[ $failure == "reconnect" ]]; then
        grep -Fqx "7: $rule" "$device_inventory_file" || fail "approval touched the replacement connection"
        sed -i 's/^7: block /4: block /' "$device_inventory_file"
      else
        grep -Fqx "4: $rule" <<<"$(usbguard list-devices --blocked)" || fail "$failure lost the blocked device"
      fi
      if [[ $failure == "lost-reply" ]]; then
        cmp -s "$scratch/loaded" "$runtime_policy" || fail "the daemon retained an unconfirmed live grant"
      fi
      [[ $(usb_lock_rules) == 'allow id 1111:1111' && $(<"$USB_LOCK_DIR/rules.conf") == $'# approval\nallow id 1111:1111' ]] ||
        fail "$failure changed saved consent or the restart policy"
    done
    failure=""
    usb_lock_approve "$choice" 4 "$rule" "$generation" || fail "cannot retry $choice approval after a write failure"
    grep -Fqx "4: allow ${rule#block }" <<<"$(usbguard list-devices --allowed)" || fail "retry did not authorize the reviewed device"
  )
done
pass "failed permanent and temporary approvals retain policy and permit retry on the same connection"

# Kill the approval subshell itself. Neither its signal handlers nor its EXIT
# trap can repair a live allowance or a half-published restart policy.
for choice in always session; do
  for point in allow append policy consent; do
    (
      scratch=$scratch/crash-$choice-$point
      USB_LOCK_DIR=$scratch/runtime
      USB_LOCK_TRUST=$scratch/trust
      device_inventory_file=$scratch/devices
      mkdir -p "$USB_LOCK_DIR" "$USB_LOCK_TRUST"
      printf 'allow id 1111:1111\n' >"$USB_LOCK_TRUST/approved.conf"
      printf 'allow id 2222:2222\n' >"$USB_LOCK_DIR/approved.conf"
      printf 'allow id 3333:3333\n' >"$USB_LOCK_DIR/session.conf"
      runtime_policy=$USB_LOCK_DIR/rules.conf
      { echo '# approval'; usb_lock_rules; } >"$runtime_policy"
      cp "$runtime_policy" "$scratch/before"
      prior=$(usb_lock_list_approved)
      reapply="allow ${rule#block }"
      printf '4: %s\n' "$rule" >"$device_inventory_file"
      mv() {
        command mv "$@" || return 1
        if [[ ( $failure == "kill-policy" && ${!#} == "$runtime_policy" ) ||
              ( $failure == "kill-consent" && ${!#} == */approved.conf ) ]]; then
          kill -KILL "$BASHPID"
        fi
      }
      failure=kill-$point
      status=0
      { usb_lock_approve "$choice" 4 "$rule" "$generation" || status=$?; } 2>"$scratch/kill"
      (( status == 137 )) || fail "$choice approval exited $status instead of SIGKILL after $point" "$(<"$scratch/kill")"
      failure=""
      if [[ $point == "policy" ]]; then
        usb_lock_prepare || fail "cannot prepare a restart with interrupted approval"
        cmp -s "$scratch/before" "$USB_LOCK_DIR/rules.conf" || fail "restart loaded uncommitted $choice consent"
      elif [[ $point == "append" ]]; then
        failure=stale-live
        if usb_lock_change lock >/dev/null; then fail "lock captured a surviving live $choice grant"; fi
        failure=""
      fi
      (
        USB_LOCK_DIR=$scratch/reboot
        usb_lock_prepare
        permanent='allow id 1111:1111'
        if [[ $choice == "always" && $point == "consent" ]]; then permanent+=$'\n'"$reapply"; fi
        [[ $(usb_lock_rules) == "$permanent" ]] || fail "wrong $choice trust after reboot at $point"
      )
      usb_lock_change lock >/dev/null || fail "cannot recover $choice approval after $point"
      for id in 1111 2222 3333; do
        grep -Fqx "allow id $id:$id" "$scratch/loaded" || fail "recovery lost existing $id trust"
      done
      if [[ $point == "consent" ]]; then
        grep -Fqx -- "$reapply" "$scratch/loaded" || fail "recovery discarded committed $choice consent"
      else
        if grep -Fqx -- "$reapply" "$scratch/loaded" "$USB_LOCK_DIR/session.conf"; then
          fail "lock promoted $choice approval killed after $point"
        fi
        [[ $(usb_lock_list_approved) == "$prior" ]] || fail "recovery changed earlier consent"
        usb_lock_change unlock >/dev/null
        grep -Fqx "4: $rule" "$device_inventory_file" || fail "unlock lost the pending device"
        usb_lock_approve "$choice" 4 "$rule" "$generation" || fail "cannot retry $choice approval after $point"
      fi
      grep -Fqx -- "$reapply" <<<"$(usb_lock_explicit_rules)" || fail "missing explicit $choice consent"
    )
  done
done
pass "SIGKILL before the consent rename cannot grant either lifetime; committed trust survives recovery"

if usb_lock_approve always 4 "$rule" aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa; then fail "a stale daemon invocation must reject approval"; fi
if usb_lock_approve always 3 "$rule" "$generation"; then fail "a mismatched device snapshot must reject approval"; fi
manual=1
if usb_lock_approve always 4 "$rule" "$generation"; then fail "approval must not modify a replacement vendor daemon"; fi
manual=0 active=0
if usb_lock_approve always 4 "$rule" "$generation"; then fail "approval requires the owned daemon to be active"; fi
active=1
usb_lock_approve always 4 "$rule" "$generation" || fail "permanent approval must apply the exact device"
grep -Fqx 'allow id 4444:4444 name "Later unlocked arrival"' "$USB_LOCK_TRUST/approved.conf" || fail "permanent approval was not saved"
! grep -qx block "$USB_LOCK_DIR/rules.conf" || fail "a terminal block rule would shadow appended live approvals"
usb_lock_change lock >/dev/null
if usb_lock_approve always 2 'block id 2222:2222 name "Already denied"' "$generation"; then fail "locked policy must reject interactive approvals"; fi
usb_lock_change unlock >/dev/null
if usb_lock_approve unknown 2 'block id 2222:2222 name "Already denied"' "$generation"; then fail "unknown approval choices must be rejected"; fi
grep -q 'Arrived while locked' "$USB_LOCK_DIR/session.conf" || fail "automatic unlock allowance must survive daemon restarts"
! grep -q 'Arrived while locked' "$USB_LOCK_TRUST/approved.conf" || fail "automatic unlock allowance became permanent"
pass "Always allow saves permanent consent; automatic allowances stay temporary"

approved='allow id 4444:4444 name "Later unlocked arrival"'
token=$(printf '%s' "$approved" | sha256sum)
token=${token%% *}
[[ $(usb_lock_list_approved) == "$token"$'\t'"$approved" ]] || fail "saved approvals must have stable identity tokens"
printf '%s\n' "$approved" >>"$USB_LOCK_DIR/session.conf"
usb_lock_change lock >/dev/null
if usb_lock_forget "$token"; then fail "forget must refuse locked policy"; fi
usb_lock_change unlock >/dev/null
manual=1
if usb_lock_forget "$token"; then fail "forget must preserve another daemon"; fi
manual=0
if usb_lock_forget ../../etc/passwd; then fail "forget must reject arbitrary paths"; fi
if usb_lock_forget aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa; then fail "forget must reject an unknown approval"; fi
failure=restart
if usb_lock_forget "$token"; then fail "failed enforcement must not report forgotten"; fi
grep -Fqx "$approved" "$USB_LOCK_TRUST/approved.conf" || fail "failed forget must retain a retryable saved entry"
failure=""
usb_lock_forget "$token" || fail "forget must recover after a failed daemon restart"
for file in "$scratch/loaded" "$USB_LOCK_TRUST/approved.conf" "$USB_LOCK_DIR/session.conf"; do
  ! grep -Fqx "$approved" "$file" || fail "forgotten approval remains in $file"
done
grep -q 'Arrived while locked' "$scratch/loaded" || fail "forget must preserve unrelated automatic allowances"
pass "forget revokes saved and temporary copies and preserves retry after enforcement failure"

# Saved approvals are independent of ephemeral daemon IDs and remain removable
# when the device is disconnected. A different identity must be preserved.
printf '%s\n' "$approved" 'allow id 4444:4444 name "Different identity"' >"$USB_LOCK_TRUST/approved.conf"
printf '1: allow id 1111:1111 name "Keyboard"\n' >"$device_inventory_file"
inventory=$(usb_lock_list_approved) || fail "saved approval listing must succeed"
grep -Fq "$approved" <<<"$inventory" || fail "disconnected approval missing from list"
usb_lock_forget "$token" || fail "disconnected approval must be removable"
[[ $(<"$USB_LOCK_TRUST/approved.conf") == 'allow id 4444:4444 name "Different identity"' ]] || fail "forget removed a different identity"
if usb_lock_forget "$token"; then fail "a stale approval selection must fail"; fi
pass "forget works offline and never deletes a different or stale identity"

# A device name cannot disguise a blocked target as allow during capture.
[[ -z $(usb_lock_capture '9: block id 9999:9999 name "name: allow fake"' 0) ]] || fail "device text forged its target"
usb_lock_mode locked
usb_lock_change unlock >/dev/null
[[ $(<"$scratch/loaded") == $'# unlocked\nallow' ]] || fail "returning to the default must restore ordinary unlocked USB"
usb_lock_disable >/dev/null
pass "mode switching returns to ordinary unlocked USB and capture ignores forged names"

for entry in omarchy-usb-lock-admin omarchy-usb-lock-state omarchy-usb-lock-approve; do
  sed -e "s|source /usr/bin/omarchy-security-functions|source $ROOT/bin/omarchy-security-functions|" \
    -e 's|source /usr/share/omarchy/install/helpers/usb-lock.sh|exit 126|' \
    "$ROOT/bin/$entry" >"$scratch/entry"
  chmod 755 "$scratch/entry"
  printf 'set -p\n' >"$scratch/decoy"
  if BASH_ENV="$scratch/decoy" /usr/bin/bash "$scratch/entry" -p; then fail "$entry accepts an unsafe launch"; fi
  printf 'touch "%s"\n' "$scratch/injected" >"$scratch/startup"
  if BASH_ENV="$scratch/startup" "$scratch/entry" >/dev/null 2>&1; then fail "$entry fixture boundary"; fi
  if /usr/bin/env 'BASH_FUNC_source%%=() { touch "$USB_TEST_INJECTED"; }' USB_TEST_INJECTED="$scratch/injected" "$scratch/entry" >/dev/null 2>&1; then fail "$entry exported function boundary"; fi
  [[ ! -e $scratch/injected ]] || fail "$entry executes untrusted startup code"
  pass "$entry rejects startup injection and an ordinary Bash launch with decoy -p"
done

run_node_test <<'JS'
const vm = require('vm')
const fs = require('fs')
const text = fs.readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')
const deferred = []
const state = {
  usbTarget: '', usbApplied: '', usbInFlight: '', usbFailureReported: false,
  usbGeneration: 0, usbInFlightGeneration: 0,
  usbInactive: false, usbHeld: false, usbLogoutPending: false, usbSeatMonitor: {running: false},
  usbSeatFailures: 0, usbSeatRestart: {running: false, restart() {this.running = true}, stop() {this.running = false}},
  strandedLockRetryTimer: {rearm() {state.rearmed = true}}, strandedLockCheckProc: {running: false},
  omarchyPath: '/test', usbPolicyProc: {running: false}, usbPolicyOutput: {text: ''},
  usbPolicyRetry: {restart() {state.retry = true}, stop() {state.retry = false}}, usbFailureNotice: {running: false},
  Qt: {callLater(fn) {deferred.push(fn)}}, logEvent() {}
}
state.root = state
vm.createContext(state)
for (const name of ['requestUsbPolicy', 'startUsbPolicy', 'usbSeatChanged', 'checkStrandedLock', 'retryStrandedLock']) {
  const body = text.match(new RegExp('  function ' + name + '\\([^]*?\\n  }'))[0]
  vm.runInContext(body, state)
}
const handler = text.split('id: usbPolicyProc')[1].match(/onExited: function\(exitCode\) \{([^]*?)\n    }/)[1]
vm.runInContext('function complete(exitCode) {' + handler + '\n}', state)
function finish(reply, code = 0) {
  state.usbPolicyProc.running = false
  state.usbPolicyOutput.text = reply
  state.complete(code)
  while (deferred.length) deferred.shift()()
}
state.requestUsbPolicy('lock')
state.requestUsbPolicy('unlock')
assert(state.usbInFlight === 'lock', 'unlock waits for the in-flight lock')
finish('locked')
assert(state.usbInFlight === 'unlock', 'the queued unlock runs after the lock')
state.requestUsbPolicy('lock')
finish('unlocked')
assert(state.usbInFlight === 'lock' && state.usbApplied !== 'lock', 'a late unlock cannot satisfy a newer lock')
finish('', 1)
assert(state.retry && state.usbFailureNotice.running && state.usbApplied !== 'lock', 'failed protection stays unacknowledged and reports failure')
state.startUsbPolicy()
finish('locked')
assert(state.usbApplied === 'lock' && !state.usbFailureReported, 'successful retry acknowledges the current lock')
state.requestUsbPolicy('lock')
finish('', 1)
state.startUsbPolicy()
finish('', 1)
assert(!state.retry && state.usbApplied !== 'lock', 'a sustained outage stops retries without claiming success')
for (const exitCode of [126, 127]) {
  state.requestUsbPolicy('lock')
  finish('', 1)
  assert(state.retry, 'service failure schedules a retry')
  state.requestUsbPolicy('lock')
  finish('', exitCode)
  assert(!state.retry && state.usbApplied !== 'lock', 'authorization failure leaves protection unconfirmed without polling again')
}
state.requestUsbPolicy('unlock')
finish('off')
assert(state.usbApplied === 'unlock', 'disabled protection never obstructs ordinary locking')
state.requestUsbPolicy('lock')
finish('off')
const refresh = text.match(/    function refreshUsbPolicy\(\): string \{([^]*?)\n    }/)[1]
state.currentlyLocked = () => true
vm.runInContext('function refresh() {' + refresh + '\n}', state)
state.refresh()
assert(state.usbApplied !== 'lock' && state.usbPolicyProc.running, 'enabling during a lock invalidates the cached disabled acknowledgement')
state.refresh()
finish('off')
assert(state.usbApplied !== 'lock' && state.usbPolicyProc.running, 'an in-flight disabled reply cannot acknowledge a newer enablement')
finish('locked')
assert(state.usbApplied === 'lock', 'setup refresh applies protection without another screen lock')
state.currentlyLocked = () => false
state.strandedLockResolved = false
state.refresh()
assert(!state.usbPolicyProc.running && state.usbTarget === '', 'refresh cannot release a frozen policy during lock discovery')
assert(state.rearmed && state.strandedLockCheckProc.running, 'a refresh retries an inconclusive compositor probe')

const probe = text.split('id: strandedLockCheckProc')[1].match(/onExited: function\(exitCode, exitStatus\) \{([^]*?)\n    }/)[1]
const event = text.match(/function onRawEvent\(event\) \{([^]*?)\n    }/)[1]
vm.runInContext('function probeDone(exitCode, exitStatus) {' + probe + '\n}\nfunction compositor(event) {' + event + '\n}', state)
state.strandedLockRetryTimer.remaining = 0
state.recoverStrandedLock = () => {}
function answer(code, status = 0) {
  state.strandedLockCheckProc.running = false
  state.probeDone(code, status)
  while (deferred.length) deferred.shift()()
}
answer(2)
assert(!state.strandedLockCheckProc.running && !state.usbPolicyProc.running, 'an external locker outlasting the retry budget sleeps without releasing policy')
state.compositor({name: 'createworkspacev2'})
assert(state.strandedLockCheckProc.running, 'a recovered workspace retries detection without a screen change')
answer(127)
assert(!state.strandedLockCheckProc.running && !state.usbPolicyProc.running, 'a broken helper neither polls nor unlocks')
state.retryStrandedLock()
state.retryStrandedLock()
answer(1, 1)
assert(state.strandedLockCheckProc.running && !state.usbPolicyProc.running, 'an unlock event during a crashed probe schedules a fresh check, not a release')
answer(1)
assert(state.usbInFlight === 'unlock' && state.usbPolicyProc.running, 'only a confirmed late unlock releases inherited protection')
finish('unlocked')
state.retryStrandedLock()
assert(!state.strandedLockCheckProc.running, 'late events after discovery do not restart the probe')
state.strandedLock = true
state.refresh()
assert(state.usbInFlight === 'lock' && state.usbPolicyProc.running, 'refresh protects a stranded session before recovery')
finish('locked')
state.usbSeatChanged('inactive')
assert(!state.usbApplied && !state.usbPolicyProc.running, 'switching away invalidates the old lock acknowledgement')
state.usbSeatChanged('active')
assert(state.usbInFlight === 'lock' && state.usbPolicyProc.running, 'returning to a locked VT re-enforces both policies')
state.usbSeatChanged('inactive')
finish('locked')
assert(!state.usbApplied && !state.usbPolicyProc.running, 'a delayed acknowledgement cannot follow the shell across VTs')
state.usbSeatChanged('active')
finish('locked')
assert(state.usbApplied === 'lock', 'only a fresh acknowledgement restores readiness')

state.strandedLock = false
state.requestUsbPolicy('unlock')
finish('held')
assert(!state.retry && !state.usbApplied && state.usbHeld, 'a foreign lock neither claims release nor causes retries')
state.usbSeatChanged('logout')
assert(state.strandedLockCheckProc.running && !state.usbPolicyProc.running, 'owner logout asks the compositor before releasing policy')
state.usbSeatChanged('inactive')
state.usbSeatChanged('active')
answer(1)
assert(state.strandedLockCheckProc.running && !state.usbPolicyProc.running, 'a probe from before a seat change cannot release the inherited lock')
answer(1)
assert(state.usbInFlight === 'unlock' && state.usbPolicyProc.running, 'only a fresh compositor answer requests release')
finish('unlocked')
assert(state.usbApplied === 'unlock' && !state.usbHeld, 'a fresh unlocked probe resumes normal policy after owner logout')
state.requestUsbPolicy('unlock')
state.usbSeatChanged('logout')
finish('held')
assert(state.strandedLockCheckProc.running && !state.usbPolicyProc.running, 'an owner logout racing the held reply is not lost')

const seatExit = text.split('id: usbSeatMonitor')[1].match(/onExited: function\(exitCode\) \{([^]*?)\n    }/)[1]
vm.runInContext('function monitorExited(exitCode) {' + seatExit + '\n}', state)
state.usbSeatMonitor.running = false
state.monitorExited(1)
assert(state.usbSeatRestart.running && !state.usbApplied, 'a lost monitor invalidates readiness and schedules one reconnect')
state.usbSeatRestart.stop()
state.usbSeatMonitor.running = true
state.usbSeatChanged('ready')
state.usbSeatMonitor.running = false
state.monitorExited(1)
state.requestUsbPolicy('unlock')
assert(!state.usbSeatRestart.running && !state.usbSeatMonitor.running && !state.usbPolicyProc.running,
       'a flapping bus cannot cause an endless monitor restart loop or release policy')
state.currentlyLocked = () => true
state.refresh()
assert(state.usbSeatMonitor.running, 'an explicit policy refresh rearms monitoring after an outage')
JS

# Drive the native subscription from a private Wayland socket. No window,
# display change, locker process exit or desktop session is involved.
timeout 5 python3 - "$scratch" <<'PY'
import os, socket, struct, subprocess, sys

def event(obj, opcode, payload=b""):
  return struct.pack("II", obj, (8 + len(payload)) << 16 | opcode) + payload

def request(obj, opcode):
  target, word = struct.unpack("II", client.recv(8, socket.MSG_WAITALL))
  assert (target, word & 0xffff) == (obj, opcode)
  return client.recv((word >> 16) - 8, socket.MSG_WAITALL)

def new_id(data):
  return struct.unpack("I", data[-4:])[0]

with socket.socket(socket.AF_UNIX) as server:
  server.bind(sys.argv[1] + "/wayland-test")
  server.listen()
  watcher = subprocess.Popen([sys.executable, os.environ["ROOT"] + "/shell/plugins/lock/watch-lock.py"],
    env=dict(os.environ, XDG_RUNTIME_DIR=sys.argv[1], WAYLAND_DISPLAY="wayland-test"), stdout=subprocess.PIPE)
  client, _ = server.accept()
  with client:
    registry = new_id(request(1, 1))
    initial = new_id(request(1, 0))
    name = b"hyprland_lock_notifier_v1\0"
    interface = struct.pack("II", 37, len(name)) + name + bytes(-len(name) % 4) + struct.pack("I", 1)
    client.sendall(event(registry, 0, interface) + event(initial, 0, bytes(4)))
    binding = request(registry, 0)
    assert binding[:-4] == interface
    listener = new_id(request(new_id(binding), 1))
    ready = new_id(request(1, 0))
    client.sendall(event(listener, 0) + event(ready, 0, bytes(4)))
    assert watcher.stdout.readline() == b"recheck\n"
    client.sendall(event(listener, 1))
    assert watcher.stdout.readline() == b"recheck\n"
  assert watcher.wait(timeout=1) == 0 and not watcher.stdout.read()
PY
pass "native lock watcher covers registration races and external unlock, then exits with the compositor"

# Run the actual setup command: installation overlaps a lock, then setup must
# push a refresh and wait for its acknowledgement before declaring success.
mkdir "$scratch/setup-bin"
cat >"$scratch/setup-bin/mock" <<'SH'
#!/bin/bash
case ${0##*/} in
  gum) echo "locked" ;;
  sudo|systemctl) ;;
  pacman) [[ $* == "-T bolt" ]] ;;
  omarchy-pkg-add)
    [[ " $* " != *" bolt "* ]] || exit 1
    touch "$USB_TEST_SETUP/locked" ;;
  omarchy-shell)
    if [[ $* == "lock refreshUsbPolicy" ]]; then
      [[ -e $USB_TEST_SETUP/locked ]] || exit 1
      touch "$USB_TEST_SETUP/refreshed"
      echo ok
    elif [[ -e $USB_TEST_SETUP/refreshed ]]; then
      if [[ -e $USB_TEST_SETUP/pending && ${USB_TEST_FAIL:-0} == 0 ]]; then
        echo '{"usbPolicyApplied":true}'
      else
        touch "$USB_TEST_SETUP/pending"
        echo '{"usbPolicyApplied":false}'
      fi
    else
      echo '{"usbPolicyApplied":true}'
    fi
    ;;
  sleep) ;;
esac
SH
chmod +x "$scratch/setup-bin/mock"
for name in gum sudo systemctl pacman omarchy-pkg-add omarchy-shell sleep; do ln -s mock "$scratch/setup-bin/$name"; done
USB_TEST_SETUP=$scratch OMARCHY_PATH=$ROOT PATH="$scratch/setup-bin:$PATH" \
  "$ROOT/bin/omarchy-setup-security-usb-lock" >"$scratch/setup-output"
[[ -e $scratch/refreshed && -e $scratch/pending ]] || fail "setup must refresh and wait for the current screen policy"
if USB_TEST_FAIL=1 USB_TEST_SETUP=$scratch OMARCHY_PATH=$ROOT PATH="$scratch/setup-bin:$PATH" \
  "$ROOT/bin/omarchy-setup-security-usb-lock" >"$scratch/setup-output" 2>&1; then
  fail "setup must not report success before acknowledgement"
fi
grep -q 'not confirmed' "$scratch/setup-output" || fail "setup must explain an unconfirmed policy"
pass "setup refreshes the current policy and reports success only after acknowledgement"

# Exercise real event dispatch with a tiny IPC/notification fixture. No device
# strings are carried through the notification's executable command.
mkdir -p "$scratch/events/bin" "$scratch/events/runtime"
sed "s|/etc/omarchy/usb-lock|$scratch/events/mode|g" "$ROOT/bin/omarchy-usb-lock-event" >"$scratch/events/bin/omarchy-usb-lock-event"
chmod +x "$scratch/events/bin/omarchy-usb-lock-event"
sed -e "s|/etc/omarchy/usb-lock|$scratch/events/mode|g" -e "s|/etc/omarchy/thunderbolt-lock|$scratch/events/bolt|g" \
  "$ROOT/bin/omarchy-usb-lock-watch" >"$scratch/events/watch"
touch "$scratch/events/mode.approval" "$scratch/events/mode.enabled" "$scratch/events/devices" "$scratch/events/sent"
printf '0123456789abcdef0123456789abcdef\n' >"$scratch/events/generation"
echo '{"locked":false}' >"$scratch/events/status"
cat >"$scratch/events/bin/mock" <<'SH'
#!/bin/bash
case ${0##*/} in
  systemctl)
    if [[ $1 == "--user" ]]; then echo test; else cat "$USB_TEST_EVENTS/generation"; fi ;;
  usbguard) cat "$USB_TEST_EVENTS/devices" ;;
  gdbus) cat "$USB_TEST_EVENTS/owners" ;;
  sleep) ;;
  omarchy-shell) cat "$USB_TEST_EVENTS/status" ;;
  omarchy-notification-wait)
    [[ ! -e $USB_TEST_EVENTS/offline ]] || exit 1
    if [[ -e $USB_TEST_EVENTS/lock-during-wait ]]; then echo '{"locked":true}' >"$USB_TEST_EVENTS/status"; fi ;;
  omarchy-notification-send) printf '%s\n' "$*" >>"$USB_TEST_EVENTS/sent" ;;
  omarchy-notification-dismiss) echo dismissed >>"$USB_TEST_EVENTS/dismissed" ;;
esac
SH
chmod +x "$scratch/events/bin/mock"
for command in systemctl usbguard gdbus sleep omarchy-shell omarchy-notification-wait omarchy-notification-send omarchy-notification-dismiss; do
  ln -s mock "$scratch/events/bin/$command"
done
run_event() {
  USB_TEST_EVENTS="$scratch/events" XDG_RUNTIME_DIR="$scratch/events/runtime" OMARCHY_USB_LOCK_WATCH_ID=test \
    USBGUARD_IPC_SIGNAL="$1" USBGUARD_DEVICE_EVENT="${2:-Insert}" USBGUARD_DEVICE_TARGET_NEW="${3:-block}" \
    USBGUARD_DEVICE_ID=9 USBGUARD_DEVICE_RULE='block id 1111:2222 name "Mouse"' \
    PATH="$scratch/events/bin:$PATH" omarchy-usb-lock-event
}
run_event Device.PresenceChanged
run_event Device.PolicyApplied
[[ ! -s $scratch/events/sent ]] || fail "trusted initial block must not create a warning"
printf '9: block id 1111:2222 name "Mouse"\n' >"$scratch/events/devices"
run_event Device.PolicyApplied Insert allow
[[ ! -s $scratch/events/sent ]] || fail "an allow event must not warn about another device's transient initial block"
run_event Device.PolicyApplied
run_event Device.PolicyApplied
[[ $(wc -l <"$scratch/events/sent") == 1 ]] || fail "concurrent policy events must coalesce"
echo aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa >"$scratch/events/generation"
run_event IPC.Connected
[[ $(wc -l <"$scratch/events/sent") == 2 ]] || fail "daemon reconnect must rescan pending approvals"
: >"$scratch/events/devices"
run_event Device.PresenceChanged Remove
[[ ! -e $scratch/events/runtime/omarchy-usb-lock-notices/current && -s $scratch/events/dismissed ]] || fail "cleared devices must dismiss stale warnings"
echo '{"locked":true}' >"$scratch/events/status"
echo '9: block id 1111:2222' >"$scratch/events/devices"
run_event Device.PolicyApplied
[[ $(wc -l <"$scratch/events/sent") == 2 ]] || fail "blocked devices must not prompt over the lock screen"
pass "final policy events, reconnect scans, deduplication and cleared/locked notifications work"

run_owners() {
  printf '%s\n' "$@" >"$scratch/events/owners"
  USB_TEST_EVENTS="$scratch/events" XDG_RUNTIME_DIR="$scratch/events/runtime" \
    PATH="$scratch/events/bin:$PATH" bash "$scratch/events/watch" --notifications
}
owner='The name org.freedesktop.Notifications is owned by :1.42'
echo '{"locked":false}' >"$scratch/events/status"
touch "$scratch/events/offline"
run_event IPC.Connected
rm "$scratch/events/offline"
echo '10: block id 1111:3333' >"$scratch/events/devices"
run_owners "The name org.freedesktop.Notifications does not have an owner"
[[ $(wc -l <"$scratch/events/sent") == 2 ]] || fail "failed readiness or loss of owner must not prompt"
echo '{"locked":false,"lockResolved":false}' >"$scratch/events/status"
run_owners "$owner"
echo '{"locked":false}' >"$scratch/events/status"
touch "$scratch/events/lock-during-wait"
run_owners "$owner"
[[ $(wc -l <"$scratch/events/sent") == 2 ]] || fail "unknown or newly locked sessions must not receive a delayed USB prompt"
rm "$scratch/events/lock-during-wait"
echo '{"locked":false}' >"$scratch/events/status"
run_owners "$owner" "$owner"
[[ $(wc -l <"$scratch/events/sent") == 3 ]] || fail "Notifications return must rescan current USB inventory once, not replay the lost event"
run_event IPC.Connected
[[ $(wc -l <"$scratch/events/sent") == 3 ]] || fail "a USBGuard event after a readiness scan must use the same deduplication token"
pass "USB review survives a delayed Notifications owner and rechecks lock state before delivery"
