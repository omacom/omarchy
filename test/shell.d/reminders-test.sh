#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"$XDG_RUNTIME_DIR/run"\n' >"$tmp/bin/systemd-run"
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"$XDG_RUNTIME_DIR/notice"\n' >"$tmp/bin/omarchy-notification-send"
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/omarchy-shell"
chmod +x "$tmp/bin"/*

XDG_RUNTIME_DIR="$tmp" OMARCHY_PATH="$ROOT" PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-reminder" 7 "Tea ready"

set_at=$(sed -n 's/^--unit=omarchy-reminder-7m-//p' "$tmp/run")
[[ $set_at =~ ^[0-9]+$ ]] || fail "reminder keeps its unit naming" "$(<"$tmp/run")"
due=$((set_at + 7 * 60))
grep -Fxq -- "--on-calendar=@$due" "$tmp/run" || fail "reminder uses a wall-clock deadline"
if grep -q '^--on-active=' "$tmp/run"; then
  fail "reminder avoids an active-time delay"
fi
grep -Fxq -- "--timer-property=AccuracySec=1s" "$tmp/run" || fail "reminder requests one-second accuracy"
grep -Fq -- "$(date -d "@$due" +%H:%M)" "$tmp/notice" || fail "confirmation shows the scheduled time"
[[ $(<"$tmp/omarchy-reminders/omarchy-reminder-7m-$set_at.message") == "Tea ready" ]] || fail "reminder keeps its custom message file"
pass "reminder is due at the time its confirmation names"
