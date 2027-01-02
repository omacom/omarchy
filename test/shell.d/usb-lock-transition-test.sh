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
# paths, logind and the service boundaries. No host services or policies are used.
sed -e "s|/usr/bin/omarchy-security-functions|$ROOT/bin/omarchy-security-functions|" \
  -e "s|/usr/share/omarchy/install/helpers/usb-lock.sh|$scratch/usb|" \
  -e "s|/usr/share/omarchy/install/helpers/thunderbolt-lock.sh|$scratch/bolt|" \
  -e "s|/run/lock/omarchy-usb-lock.lock|$scratch/root.lock|" \
  "$ROOT/bin/omarchy-usb-lock-state" >"$scratch/state"
chmod 755 "$scratch/state"
export PKEXEC_UID=1000
touch "$scratch/enabled"
a='["1",1000,"alice","seat0","/session/a"]'
b='["2",1001,"bob","seat0","/session/b"]'
sessions() {
  printf '{"type":"a(susso)","data":[[%s]]}\n' "$1" >"$scratch/sessions"
}
sessions "$a"
cat >"$scratch/login" <<SH
USB_LOCK_DIR='$scratch/runtime'
USB_LOCK_ENABLED='$scratch/enabled'
USB_LOCK_APPROVAL='$scratch/approval'
busctl() {
  case "\$*" in
    *"Manager ListSessions") cat '$scratch/sessions'; return ;;
    *"/session/a "*) uid=1000 ;;
    *"/session/b "*) uid=1001 ;;
    *) return 1 ;;
  esac
  printf '{"data":[{"User":{"data":[%s,"/user"]},"Class":{"data":"user"},"Active":{"data":%s},"Remote":{"data":%s}}]}\n' \\
    "\$uid" "\${active:-true}" "\${remote:-false}"
}
SH
cat >"$scratch/usb" <<SH
source '$scratch/login'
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
    if [[ -f '$scratch/child' ]]; then cat '$scratch/child' >>'$scratch/devices'; fi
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

"$scratch/state" lock >/dev/null
sessions "$a,$b"
: >"$scratch/calls"
[[ $(PKEXEC_UID=1001 XDG_SESSION_ID=1 "$scratch/state" unlock) == "held" && ! -s $scratch/calls ]] ||
  fail "another administrator's startup must not release either locked policy"
if active=false "$scratch/state" unlock || remote=true "$scratch/state" unlock ||
  env -u PKEXEC_UID "$scratch/state" unlock || PKEXEC_UID=1002 "$scratch/state" unlock; then
  fail "inactive, remote or unidentified callers cannot release policy"
fi
sessions "$a,$b,"'["3",1000,"alice","seat1","/session/c"]'
if "$scratch/state" unlock; then fail "a second seat for the owner must not impersonate the locking session"; fi
sessions ""
if "$scratch/state" unlock; then fail "a missing session inventory is not proof of logout"; fi
sessions "$a,$b"
[[ ! -s $scratch/calls && $(PKEXEC_UID=1001 "$scratch/state" unlock) == "held" ]] ||
  fail "failed identity checks must preserve the original hold"
[[ $("$scratch/state" lock) == "locked" && $("$scratch/state" unlock) == "unlocked" ]] ||
  fail "returning to the locking VT must allow re-enforcement and a real unlock"
pass "A lock, B login, A return forbids foreign, stale, remote and ambiguous releases"

"$scratch/state" lock >/dev/null
PKEXEC_UID=1001 "$scratch/state" lock >/dev/null
[[ $("$scratch/state" unlock) == "held" && $(PKEXEC_UID=1001 "$scratch/state" unlock) == "unlocked" ]] ||
  fail "only the last of two locking administrators may release policy"
"$scratch/state" lock >/dev/null
sessions "$b,"'["4",1000,"alice","","/session/ssh"]'
[[ $(PKEXEC_UID=1001 "$scratch/state" unlock) == "unlocked" ]] ||
  fail "a logged-out owner with only an SSH login left must not strand policy"
pass "overlapping holds are independent and the last seated logout retires an orphan"

# A real Tiny startup dispatches the session helper, without launching the
# shell or actually elevating. Leave other Hyprland start commands inert.
mkdir "$scratch/bin"
sed "s|/etc/omarchy/usb-lock.enabled|$scratch/enabled|" "$ROOT/bin/omarchy-usb-lock-session" >"$scratch/session"
cat >"$scratch/bin/pkexec" <<SH
#!/bin/bash
[[ \$# == 3 && \$1 == "--disable-internal-agent" && \$2 == "/usr/bin/omarchy-usb-lock-state" ]] || exit 64
exec '$scratch/state' "\$3"
SH
chmod +x "$scratch/bin/pkexec" "$scratch/session"
cat >"$scratch/bin/gdbus" <<'SH'
#!/bin/bash
echo 'The name org.freedesktop.login1 is owned by :1.12'
for id in 2 1; do
  echo "/org/freedesktop/login1/seat/seat0: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.login1.Seat', {'ActiveSession': <('$id', objectpath '/session/$id')>}, @as [])"
done
echo "/org/freedesktop/login1: org.freedesktop.login1.Manager.SessionRemoved ('2', objectpath '/session/2')"
SH
cat >"$scratch/bin/loginctl" <<SH
#!/bin/bash
[[ \${!#} == "1" ]] || exit 1
read -r activity <'$scratch/active'
sed -i '1d' '$scratch/active'
echo "\$activity"
SH
chmod +x "$scratch/bin/"{gdbus,loginctl}
printf 'yes\nno\nyes\nyes\n' >"$scratch/active"
if XDG_SESSION_ID=1 PATH="$scratch/bin:$PATH" "$scratch/session" watch >"$scratch/events"; then
  fail "a lost login1 subscription must request recovery"
fi
[[ $(<"$scratch/events") == $'ready\ninactive\nactive\nlogout' ]] ||
  fail "the shell needs activation and logout edges even without compositor changes"
pass "the session monitor reports VT and logout events and detects stream loss"

tiny_login() {
  OMARCHY_TINY=1 OMARCHY_TINY_BATTERY= OMARCHY_CLOUD= lua - <<'LUA' | while read -r command action; do
o = {launch = function(command) return command end}
hl = {config = function() end, exec_cmd = print,
      on = function(event, handler) if event == "hyprland.start" then handler() end end}
dofile(os.getenv("ROOT") .. "/default/hypr/cloud.lua")
dofile(os.getenv("ROOT") .. "/default/hypr/tiny.lua")
LUA
    if [[ $command == "omarchy-usb-lock-session" ]]; then
      PATH="$scratch/bin:$PATH" "$scratch/session" "$action"
    fi
  done
}

# Exercise USB's actual rule publication and retry, stubbing only the device
# and service calls. Opening the tunnel makes another device enumerable.
parser=$(command -v usbguard-rule-parser)
cat >"$scratch/usb" <<SH
source '$ROOT/install/helpers/usb-lock.sh'
source '$scratch/login'
USB_LOCK_TRUST='$scratch/trust'
usbguard-rule-parser() { '$parser' "\$@"; }
systemctl() { [[ \${!#} == "\$USB_LOCK_SERVICE" ]]; }
usbguard() {
  [[ \$1 == "list-devices" && ! -e '$scratch/fail-usb' ]] || return 1
  if [[ \${2:-} != "--blocked" ]]; then cat '$scratch/devices'; fi
}
SH
sessions "$a"
rm -rf "$scratch/runtime"
mkdir "$scratch/runtime"
printf '# unlocked\nallow\n' >"$scratch/runtime/rules.conf"
touch "$scratch/approval"
echo '1: allow id 1111:1111 name "Boot keyboard"' >"$scratch/devices"
login_result=$(tiny_login) && [[ $login_result == "unlocked" ]] && grep -qx '# approval' "$scratch/runtime/rules.conf" &&
  grep -q 'Boot keyboard' "$scratch/runtime/rules.conf" && [[ $(<"$scratch/applied-bolt") == "unlock" ]] ||
  fail "Tiny login must activate approval without removing boot input"
pass "Tiny's shell-less startup activates approval through the same privileged transition"

"$scratch/state" lock >/dev/null
sessions "$a,$b"
login_result=$(PKEXEC_UID=1001 tiny_login) && [[ $login_result == "held" ]] || fail "Tiny must respect another session's lock"
echo '2: block id 2222:2222 name "Late child"' >"$scratch/child"
touch "$scratch/fail-usb"
if "$scratch/state" unlock; then fail "an unreadable unlock inventory must not be acknowledged"; fi
[[ $(<"$scratch/applied-bolt") == "lock" ]] || fail "Bolt opened the tunnel before freezing USB admission"
rm "$scratch/fail-usb"
[[ $("$scratch/state" unlock) == "unlocked" ]] && grep -q 'Late child' "$scratch/devices" ||
  fail "a recovered USB inventory should permit the waiting tunnel"
if grep -q 'Late child' "$scratch/runtime/"{session,rules}.conf; then
  fail "a retry implicitly admitted a dock child that enumerated after unlock"
fi
pass "failed approval inventory leaves the dock closed until USB's successful retry"
