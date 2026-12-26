#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH"
mkdir -p "$HOME" "$work/bin"

export XDG_RUNTIME_DIR="$work"
mkdir "$work/omarchy-reminders"
message="$work/omarchy-reminders/omarchy-reminder-5m-123.message"
echo lunch >"$message"
ln -s /usr/bin/true "$work/bin/omarchy-shell"
cat >"$work/bin/systemctl" <<'SH'
#!/bin/bash
[[ $2 == "list-timers" ]] || exit 1
if [[ -n ${FAIL_LIST:-} ]]; then
  echo "Timer query failed" >&2
  exit 1
fi
if [[ $* == *"--output=json"* ]]; then
  echo '[]'
else
  echo "omarchy-reminder-5m-123.timer omarchy-reminder-5m-123.service"
fi
SH
cat >"$work/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
touch "$HOME/notified"
SH
chmod +x "$work/bin/systemctl" "$work/bin/omarchy-notification-send"

if omarchy-reminder clear; then fail "a failed stop returned success"; fi
[[ -f $message && ! -e $HOME/notified ]] || fail "a failed stop discarded a label or announced success"
pass "a failed stop keeps reminder labels"

if FAIL_LIST=1 omarchy-reminder clear 2>"$work/err"; then fail "a failed clear query returned success"; fi
grep -Fxq "Timer query failed" "$work/err" || fail "clear hid the timer query error"
[[ $(<"$message") == "lunch" && ! -e $HOME/notified ]] || fail "a failed query changed a label or announced success"
pass "clear reports timer query errors and keeps reminder labels"

for format in "" "--json"; do
  if FAIL_LIST=1 omarchy-reminder show ${format:+"$format"} >"$work/out" 2>"$work/err"; then
    fail "a failed timer query returned success"
  fi
  grep -Fxq "Timer query failed" "$work/err" || fail "show hid the timer query error"
  [[ ! -s $work/out && ! -e $HOME/notified ]] || fail "a failed query reported no reminders"
done
pass "an unavailable timer list is distinct from an empty one"

omarchy-reminder show --json >"$work/out"
jq -e '.count == 0 and .active == false and .reminders == []' "$work/out" >/dev/null || fail "show an empty timer list"
