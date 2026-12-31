#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin" "$work/home"
for command in omarchy-i18n omarchy-notification-send omarchy-shell systemd-run systemctl jq; do
  printf '#!/bin/bash\nexit 0\n' >"$work/bin/$command"
done
cat >"$work/bin/date" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-d" ]]; then
  printf '12:00\n'
  exit 0
fi
printf '1700000000\n'
SH
chmod +x "$work/bin"/*

set_reminder() {
  env -u XDG_RUNTIME_DIR HOME="$work/home" XDG_STATE_HOME="$work/$1" \
    PATH="$work/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-reminder" "$2" "$3" >/dev/null
}

set_reminder state 5 "oven check"
message=$(find "$work/state/omarchy/omarchy-reminders" -name '*.message' -print -quit)
[[ -n $message && ! -L $message && $(cat "$message") == "oven check" ]] ||
  fail "reminder text is stored in the private state dir"
[[ $(stat -f %Lp "$message" 2>/dev/null) == "600" || $(stat -c %a "$message" 2>/dev/null) == "600" ]] ||
  fail "reminder text is not readable by other accounts"
pass "reminder text stays in private storage"

cat >"$work/bin/systemctl" <<'SH'
#!/bin/bash
[[ $2 == show ]] || exit 0
case $3 in
  *stale*) printf 'not-found\n' ;;
  *active*) printf 'loaded\n' ;;
  *) exit 1 ;;
esac
SH
chmod +x "$work/bin/systemctl"
reminder_dir="$work/state/omarchy/omarchy-reminders"
printf 'old private text' >"$reminder_dir/omarchy-reminder-stale.message"
printf 'active private text' >"$reminder_dir/omarchy-reminder-active.message"
printf 'unconfirmed private text' >"$reminder_dir/omarchy-reminder-unknown.message"
set_reminder state 6 "next reminder"
[[ ! -e $reminder_dir/omarchy-reminder-stale.message ]] || fail "orphaned reminder text is removed"
[[ -f $reminder_dir/omarchy-reminder-active.message ]] || fail "active reminder text is retained"
[[ -f $reminder_dir/omarchy-reminder-unknown.message ]] || fail "a failed unit query retains reminder text"
pass "only confirmed orphaned reminder text is removed"

printf '#!/bin/bash\nexit 1\n' >"$work/bin/systemd-run"
if set_reminder state 5 "duplicate" 2>/dev/null; then
  fail "a duplicate reminder is rejected"
fi
[[ $(<"$message") == "oven check" ]] || fail "duplicate registration lost the first message"
pass "a rejected reminder keeps the first message"

if set_reminder failed-state 5 "unscheduled reminder"; then
  fail "failed timer registration is reported"
fi
[[ -z $(find "$work/failed-state" -name '*.message' -print -quit) ]] ||
  fail "failed timer registration removes its reminder text"
pass "failed timer registration removes its reminder text"
