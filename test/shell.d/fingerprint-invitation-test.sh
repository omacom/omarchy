#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

stub_bin="$scratch/bin"
home_dir="$scratch/home"
root_copy="$scratch/omarchy"
mkdir -p "$stub_bin" "$home_dir" "$root_copy/install/user/first-run" "$root_copy/bin"

TEST_LOCK_PAM="$scratch/omarchy-lock-fingerprint"
NOTIFY_LOG="$scratch/notify.log"
NOTIFY_FAIL="$scratch/notify-fail"
HW_OK="$scratch/hw-ok"
ONLINE_OK="$scratch/online-ok"
: >"$NOTIFY_LOG"
touch "$HW_OK" "$ONLINE_OK"

sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" \
  "$ROOT/install/user/first-run/setup-fingerprint.hook" >"$root_copy/install/user/first-run/setup-fingerprint.hook"
sed "s|/etc/pam.d/omarchy-lock-fingerprint|$TEST_LOCK_PAM|g" \
  "$ROOT/bin/omarchy-invite-fingerprint" >"$root_copy/bin/omarchy-invite-fingerprint"
chmod +x "$root_copy/install/user/first-run/setup-fingerprint.hook" "$root_copy/bin/omarchy-invite-fingerprint"

cat >"$stub_bin/omarchy-hw-fingerprint" <<'SH'
#!/bin/bash
[[ -e $HW_OK ]]
SH
cat >"$stub_bin/omarchy-i18n" <<'SH'
#!/bin/bash
echo "$1"
SH
cat >"$stub_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
[[ ! -e $NOTIFY_FAIL ]] || exit 1
printf '%s\n' "$*" >>"$NOTIFY_LOG"
SH
cat >"$stub_bin/omarchy-notification-wait" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$stub_bin/nm-online" <<'SH'
#!/bin/bash
[[ -e $ONLINE_OK ]]
SH
chmod +x "$stub_bin/"*

run_hook() {
  HOME="$home_dir" PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$root_copy" \
    HW_OK="$HW_OK" NOTIFY_LOG="$NOTIFY_LOG" NOTIFY_FAIL="$NOTIFY_FAIL" \
    bash "$root_copy/install/user/first-run/setup-fingerprint.hook"
}

run_invite() {
  HOME="$home_dir" PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$root_copy" \
    HW_OK="$HW_OK" ONLINE_OK="$ONLINE_OK" NOTIFY_LOG="$NOTIFY_LOG" NOTIFY_FAIL="$NOTIFY_FAIL" \
    "$root_copy/bin/omarchy-invite-fingerprint"
}

# A failed delivery does not burn the done marker, so a retry succeeds once the
# notification server is reachable, and a subsequent run stays silent.
touch "$NOTIFY_FAIL"
run_hook || true
[[ ! -s $NOTIFY_LOG ]] || fail "a failed notification delivery logs nothing"
[[ ! -e $home_dir/.local/state/omarchy/done/fingerprint-setup-invitation ]] ||
  fail "a failed notification delivery must not mark the invitation done"
rm -f "$NOTIFY_FAIL"

run_hook
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "retry sends the fingerprint invitation once delivery succeeds"
[[ -f $home_dir/.local/state/omarchy/done/fingerprint-setup-invitation ]] ||
  fail "successful delivery marks the invitation done"

run_hook
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "the invitation is never sent a second time once marked done"
pass "setup-fingerprint.hook marks done only after delivery succeeds"

# Already configured machines and machines without a reader receive no toast.
rm -f "$home_dir/.local/state/omarchy/done/fingerprint-setup-invitation"
: >"$NOTIFY_LOG"
touch "$TEST_LOCK_PAM"
run_hook
[[ ! -s $NOTIFY_LOG ]] || fail "a configured machine is not invited"
rm -f "$TEST_LOCK_PAM" "$HW_OK"
run_hook
[[ ! -s $NOTIFY_LOG ]] || fail "a machine without a reader is not invited"
touch "$HW_OK"
pass "setup-fingerprint.hook skips configured or readerless machines"

# omarchy-invite-fingerprint delivers the toast asynchronously once online and
# never leaves the invitation marker unset afterward.
: >"$NOTIFY_LOG"
run_invite
for _ in $(seq 1 40); do
  [[ -f $home_dir/.local/state/omarchy/done/fingerprint-setup-invitation ]] && break
  sleep 0.05
done
[[ $(grep -c . "$NOTIFY_LOG") == 1 ]] || fail "omarchy-invite-fingerprint delivers the invitation once online"
[[ -f $home_dir/.local/state/omarchy/done/fingerprint-setup-invitation ]] ||
  fail "omarchy-invite-fingerprint marks the invitation done after delivery"
pass "omarchy-invite-fingerprint invites once online after an update reboot"
