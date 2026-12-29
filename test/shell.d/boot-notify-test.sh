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
printf 'notice_id=8\nnotice_key=restoreFailed\nnotice_arg=why\n' >"$test_tmp/next-notice"
echo 1 >"$test_tmp/queued"
: >"$test_tmp/calls"
notify || fail "the notifier waits for a queued confirm"
grep -q 'notification-send.*boot.notice.restoreFailed' "$test_tmp/calls" || fail "the notice confirm writes after the login is shown" "$(cat "$test_tmp/calls")"
pass "a login before omarchy-boot-confirm ran still gets this boot's notice"

# The boot loader switch reports in the setup terminal it reopens, not here.
printf 'notice_id=9\nnotice_key=finishInstallFailed\nnotice_arg=\n' >"$test_tmp/store/state"
: >"$test_tmp/calls"
notify || fail "the notifier runs with a switch notice waiting"
[[ ! -s $test_tmp/calls ]] || fail "a boot loader switch notice is not a notification" "$(cat "$test_tmp/calls")"
pass "the boot loader switch's notices are left to the setup terminal"

for arg in 'rootflags=subvol=@/.snapshots/12/snapshot-backup' 'otherrootflags=subvol=@/.snapshots/12/snapshot' 'rootflags=othersubvol=@/.snapshots/12/snapshot'; do
  echo "$arg rw" >"$test_tmp/cmdline"
  notify || fail "the notifier handles a similar boot argument"
  [[ ! -s $test_tmp/calls ]] || fail "a partial match must not offer to restore snapshot 12" "$arg"
done

for flags in 'subvol=@/.snapshots/12/snapshot' 'compress=zstd,subvol=/@/.snapshots/12/snapshot,noatime' 'subvol=@/.snapshots/12/snapshot rw'; do
  : >"$test_tmp/calls"
  echo "root=UUID=1 rootflags=$flags" >"$test_tmp/cmdline"
  notify || fail "the notifier handles a snapshot boot"
  grep -q 'omarchy-snapshot restore 12$' "$test_tmp/calls" || fail "a snapshot boot offers to restore the right snapshot" "$flags"
done
pass "the restore offer requires a complete snapshot subvolume name"

# An unnumbered restore should recognize the same snapshot boots as the notifier.
sed "s|/proc/cmdline|$test_tmp/cmdline|g" "$ROOT/bin/omarchy-snapshot" >"$test_tmp/snapshot"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/omarchy-cmd-missing"
printf '#!/bin/bash\necho systemd-boot\n' >"$test_tmp/bin/omarchy-boot-backend"
printf '#!/bin/bash\n[[ $1 == choose ]] && echo 8\n' >"$test_tmp/bin/gum"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/bin/sudo"
chmod +x "$test_tmp/bin/"*
printf 'snapshot-8\tSnapshot 8\tExample\n' >"$test_tmp/store/entries"

restore_prompt() {
  echo "rootflags=subvol=@/.snapshots/12/$1 rw" >"$test_tmp/cmdline"
  PATH="$test_tmp/bin:$PATH" OMARCHY_BOOT_STORE="$test_tmp/store" bash "$test_tmp/snapshot" restore || true
}

[[ $(restore_prompt snapshot-backup) == "snapshot.restoreExplain 8" ]] || fail "a different subvolume leaves the restore choice to the user"
[[ $(restore_prompt snapshot) == "snapshot.restoreExplain 12" ]] || fail "a snapshot boot defaults to the booted snapshot"
pass "the restore prompt only defaults to a complete snapshot subvolume"
