#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A reminder is due at a time, which passes while the machine sleeps. An
# --on-active countdown stands still then, and may run a minute over.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"$TEST_LOG"\n' >"$tmp/bin/systemd-run"
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"$TEST_NOTICE"\n' >"$tmp/bin/omarchy-notification-send"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/omarchy-shell"
chmod +x "$tmp/bin"/*
export TEST_LOG="$tmp/log" TEST_NOTICE="$tmp/notice" XDG_RUNTIME_DIR="$tmp" OMARCHY_PATH="$ROOT" PATH="$tmp/bin:$ROOT/bin:$PATH"

"$ROOT/bin/omarchy-reminder" 90 "Check the oven" || fail "omarchy-reminder sets a reminder"
set_at=$(sed -n 's/^--unit=omarchy-reminder-90m-//p' "$tmp/log")
[[ $set_at =~ ^[0-9]+$ ]] || fail "the timer's name says when it was set" "$(<"$tmp/log")"
due=$((set_at + 90 * 60))
grep -qxF -- "--on-calendar=@$due" "$tmp/log" || fail "a reminder is due at a time, not after a countdown" "$(<"$tmp/log")"
grep -qxF -- "--timer-property=AccuracySec=1s" "$tmp/log" || fail "a reminder comes within a second" "$(<"$tmp/log")"
grep -qF -- "$(date -d "@$due" +%H:%M)" "$tmp/notice" || fail "the confirmation names the time the timer is due" "$(<"$tmp/notice")"
pass "a reminder is due at the time its confirmation names"
