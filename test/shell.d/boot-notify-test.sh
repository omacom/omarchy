#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The login notifier runs on every machine, including Limine ones with no boot
# store: there it has nothing to say and exits cleanly instead of failing the
# user unit.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"
for cmd in omarchy-notification-wait omarchy-notification-send; do
  printf '#!/bin/bash\necho "%s $*" >>"%s/calls"\n' "$cmd" "$test_tmp" >"$test_tmp/bin/$cmd"
done
printf '#!/bin/bash\necho "$*"\n' >"$test_tmp/bin/omarchy-i18n"
# omarchy-boot-confirm: queued for as many checks as $test_tmp/queued holds,
# then it writes its notice and is done.
cat >"$test_tmp/bin/systemctl" <<SH
#!/bin/bash
[[ \$1 == list-jobs ]] || exit 0
left=\$(cat "$test_tmp/queued" 2>/dev/null || echo 0)
if ((left > 0)); then
  echo \$((left - 1)) >"$test_tmp/queued"
  echo "42 omarchy-boot-confirm.service start waiting"
elif [[ -f $test_tmp/next-notice ]]; then
  mv "$test_tmp/next-notice" "$test_tmp/store/state"
fi
SH
chmod +x "$test_tmp/bin/"*
echo 'BOOT_IMAGE=/vmlinuz root=UUID=1 rootflags=subvol=@ rw' >"$test_tmp/cmdline"

notify() {
  env PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_STORE="$test_tmp/store" XDG_STATE_HOME="$test_tmp/state" \
    OMARCHY_PROC_CMDLINE="$test_tmp/cmdline" bash "$ROOT/bin/omarchy-boot-notify"
}

notify || fail "the notifier exits cleanly without a boot store"
! grep -q notification-send "$test_tmp/calls" 2>/dev/null || fail "nothing is shown without a boot store"
pass "a machine without a boot store gets no notice and no failure"

mkdir -p "$test_tmp/store"
printf 'notice_id=7\nnotice_key=restored\nnotice_arg=8\n' >"$test_tmp/store/state"
notify || fail "the notifier shows a notice"
grep -q 'notification-send' "$test_tmp/calls" || fail "a waiting notice is shown" "$(cat "$test_tmp/calls")"
: >"$test_tmp/calls"
notify || fail "the notifier runs again"
! grep -q notification-send "$test_tmp/calls" || fail "a notice is shown only once"
pass "a waiting notice is shown once"

# A login that beats omarchy-boot-confirm, still queued behind
# graphical.target, waits for the notice it writes.
printf 'notice_id=8\nnotice_key=switched\nnotice_arg=\n' >"$test_tmp/next-notice"
echo 1 >"$test_tmp/queued"
: >"$test_tmp/calls"
notify || fail "the notifier waits for a queued confirm"
grep -q 'notification-send.*boot.notice.switched' "$test_tmp/calls" || fail "the notice confirm writes after the login is shown" "$(cat "$test_tmp/calls")"
pass "a login before omarchy-boot-confirm ran still gets this boot's notice"

# A trial that came back on Limine says why, and its Report opens the debug
# log with the attempt's own boot; a boot ID that isn't one goes nowhere.
for boot in 0123456789abcdef0123456789abcdef '-x; rm'; do
  printf 'notice_id=%s\nnotice_key=trialFailedUnit\nnotice_arg=display-manager.service\nnotice_boot=%s\n' "${#boot}" "$boot" >"$test_tmp/store/state"
  : >"$test_tmp/calls"
  notify || fail "the notifier shows a failed trial"
  grep -q 'boot.notice.backOnLimine.trialFailedUnit display-manager.service --action boot.notice.backOnLimine.report omarchy-launch-floating-terminal-with-presentation omarchy-debug' "$test_tmp/calls" ||
    fail "a failed trial names the unit and offers a report" "$(cat "$test_tmp/calls")"
  if [[ $boot == -x* ]]; then
    ! grep -q -- '--boot' "$test_tmp/calls" || fail "a malformed boot ID isn't passed on" "$(cat "$test_tmp/calls")"
  else
    grep -q -- "--with --boot $boot\$" "$test_tmp/calls" || fail "the report covers the attempt's boot" "$(cat "$test_tmp/calls")"
  fi
done
pass "a trial that came back on Limine says why and reports the attempt's boot"

# Limine's own restore notification is hidden, in the home every root shares,
# while a switch keeps Limine, and shown again once it doesn't; one the user
# hid themselves stays, and a snapshot boot changes nothing.
override=$test_tmp/config/autostart/limine-restore-notify.desktop
limine_restore() { env XDG_CONFIG_HOME="$test_tmp/config" OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_PROC_CMDLINE="$1" bash "$ROOT/bin/omarchy-boot-notify" --limine-restore; }
echo 'BOOT_IMAGE=/vmlinuz rootflags=subvol=@/.snapshots/12/snapshot rw' >"$test_tmp/snapshot-cmdline"
printf 'phase=promoted\n' >"$test_tmp/store/state"
limine_restore "$test_tmp/snapshot-cmdline"
[[ ! -e $override ]] || fail "a snapshot boot leaves the autostart alone"
limine_restore "$test_tmp/cmdline"
grep -qx 'Hidden=true' "$override" || fail "a switch that keeps Limine hides its restore notification"
rm -f "$test_tmp/store/state"
limine_restore "$test_tmp/cmdline"
[[ ! -e $override ]] || fail "a reverted switch shows Limine's restore notification again"
printf '[Desktop Entry]\nHidden=true\n' >"$override"
limine_restore "$test_tmp/cmdline"
[[ -e $override ]] || fail "an override the user wrote stays"
pass "Limine's restore notification is hidden while a switch keeps Limine"
