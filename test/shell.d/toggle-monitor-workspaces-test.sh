#!/bin/bash

set -euo pipefail
# shellcheck source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mkdir -p "$tmpdir/bin" "$tmpdir/home"
export HOME="$tmpdir/home" XDG_STATE_HOME="$tmpdir/state" CALLS="$tmpdir/calls"
export PATH="$tmpdir/bin:$PATH" OMARCHY_PATH="$ROOT"

cat >"$tmpdir/bin/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CALLS"
exit "${RELOAD_FAILURE:-0}"
SH
for command in omarchy-shell omarchy-notification-send omarchy-i18n; do
  cat >"$tmpdir/bin/$command" <<'SH'
#!/bin/bash
printf '%s\n' "$(basename "$0") $*" >>"$CALLS"
SH
done
chmod +x "$tmpdir/bin/"*

flag="$XDG_STATE_HOME/omarchy/toggles/no-monitor-workspaces"
command="$ROOT/bin/omarchy-toggle-monitor-workspaces"
"$command" off
[[ -f $flag ]] || fail "off persists global numbering under XDG_STATE_HOME"
grep -qx 'reload' "$CALLS" || fail "off reloads Hyprland"
grep -q 'omarchy.workspaces refresh' "$CALLS" || fail "off refreshes the workspace widget"
[[ ! -e $HOME/.local/state/omarchy/toggles/no-monitor-workspaces ]] || fail "the command respects XDG_STATE_HOME"
pass "off saves the opt-out, reloads Hyprland and refreshes the bar"

: >"$CALLS"
"$command" off
[[ ! -s $CALLS ]] || fail "off is idempotent"
"$command" on
[[ ! -e $flag ]] || fail "on restores the default"
"$command"
[[ -f $flag ]] || fail "toggle switches to global"
"$command" toggle
[[ ! -e $flag ]] || fail "toggle switches back to per-monitor"
pass "on, off and toggle are explicit and idempotent"

: >"$CALLS"
if "$command" invalid 2>"$tmpdir/error"; then fail "invalid mode is rejected"; fi
if "$command" on extra 2>"$tmpdir/error"; then fail "extra arguments are rejected"; fi
[[ ! -s $CALLS && ! -e $flag ]] || fail "invalid input cannot change state or reload"
pass "invalid arguments leave the desktop untouched"

if RELOAD_FAILURE=1 "$command" off 2>"$tmpdir/error"; then fail "reload failure is reported"; fi
[[ ! -e $flag ]] || fail "failed off restores the previous setting"
"$command" off
if RELOAD_FAILURE=1 "$command" on 2>"$tmpdir/error"; then fail "reload failure on enable is reported"; fi
[[ -f $flag ]] || fail "failed on restores the previous setting"
pass "reload failure rolls back either setting"

XDG_STATE_HOME='' "$command" off
[[ -f $HOME/.local/state/omarchy/toggles/no-monitor-workspaces ]] || fail "empty XDG_STATE_HOME falls back to HOME"
pass "empty XDG_STATE_HOME uses the standard state directory"
