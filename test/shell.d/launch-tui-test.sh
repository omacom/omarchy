#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A window opened by an agent's command doesn't inherit the agent's colorless,
# pagerless environment, and one opened by the user keeps what they set.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# The terminal launcher stands in for the rest of the launch chain and records
# the environment and arguments omarchy-launch-tui hands off.
mkdir -p "$test_tmp/bin" "$test_tmp/omarchy/bin"
cat >"$test_tmp/omarchy/bin/omarchy-launch-terminal" <<STUB
#!/bin/bash
printf 'NO_COLOR=%s PAGER=%s GIT_PAGER=%s\n' "\${NO_COLOR-unset}" "\${PAGER-unset}" "\${GIT_PAGER-unset}" >"$test_tmp/window-env"
printf '%s\0' "\$@" >"$test_tmp/window-argv"
STUB
chmod +x "$test_tmp/omarchy/bin/omarchy-launch-terminal"

launch() {
  rm -f "$test_tmp/window-env" "$test_tmp/window-argv"
  env -u NO_COLOR -u PAGER -u GIT_PAGER "$@" \
    OMARCHY_PATH="$test_tmp/omarchy" \
    bash "$ROOT/bin/omarchy-launch-tui" --app-id=org.omarchy.test btop --utf-force
  cat "$test_tmp/window-env"
}

[[ $(launch NO_COLOR=1 PAGER=cat GIT_PAGER=cat) == "NO_COLOR=unset PAGER=unset GIT_PAGER=unset" ]] ||
  fail "a window opened from an agent's command gets its colors and pager back" "$(cat "$test_tmp/window-env")"
mapfile -d '' -t window_args <"$test_tmp/window-argv"
cat >"$test_tmp/bin/btop" <<'STUB'
#!/bin/bash
printf '|%s' "$@"
STUB
chmod +x "$test_tmp/bin/btop"
[[ $(PATH="$test_tmp/bin:$PATH" "${window_args[@]:3}") == $'\033]2;btop\007|--utf-force' ]] ||
  fail "omarchy-launch-tui sets OSC 2 title from the program name and preserves arguments"
pass "a window opened from an agent's command gets its colors and pager back"

# env-wrapped launches (such as agent account pins) still title after the real binary.
rm -f "$test_tmp/window-argv"
OMARCHY_PATH="$test_tmp/omarchy" \
  bash "$ROOT/bin/omarchy-launch-tui" --app-id=org.omarchy.agent env -u UNSET_ME TEST_PIN=ok btop --utf-force
mapfile -d '' -t window_args <"$test_tmp/window-argv"
[[ $(PATH="$test_tmp/bin:$PATH" "${window_args[@]:3}") == $'\033]2;btop\007|--utf-force' ]] ||
  fail "omarchy-launch-tui skips env wrappers when deriving the title"
pass "omarchy-launch-tui sets OSC 2 titles for direct and env-wrapped commands"

# --title names the window in place of the program, in either order with --app-id.
for flags in "--app-id=org.omarchy.agent|--title=My Agent" "--title=My Agent|--app-id=org.omarchy.agent"; do
  IFS='|' read -r first second <<<"$flags"
  rm -f "$test_tmp/window-argv"
  OMARCHY_PATH="$test_tmp/omarchy" bash "$ROOT/bin/omarchy-launch-tui" "$first" "$second" btop --utf-force
  mapfile -d '' -t window_args <"$test_tmp/window-argv"
  [[ ${window_args[*]:0:3} == *"--app-id=org.omarchy.agent"* ]] ||
    fail "omarchy-launch-tui keeps the app-id alongside --title ($flags)" "${window_args[*]}"
  [[ $(PATH="$test_tmp/bin:$PATH" "${window_args[@]:3}") == $'\033]2;My Agent\007|--utf-force' ]] ||
    fail "omarchy-launch-tui titles the window from --title ($flags)"
done
pass "omarchy-launch-tui takes an explicit --title"

[[ $(launch NO_COLOR=1 PAGER=less) == "NO_COLOR=1 PAGER=less GIT_PAGER=unset" ]] ||
  fail "NO_COLOR the user set for themselves stays" "$(cat "$test_tmp/window-env")"
[[ $(launch PAGER=cat GIT_PAGER=delta) == "NO_COLOR=unset PAGER=cat GIT_PAGER=delta" ]] ||
  fail "a pager the user chose stays" "$(cat "$test_tmp/window-env")"
[[ $(launch) == "NO_COLOR=unset PAGER=unset GIT_PAGER=unset" ]] ||
  fail "a plain launch is unchanged" "$(cat "$test_tmp/window-env")"
pass "what the user set for themselves stays as it is"

# launch-or-focus and its TUI/webapp wrappers must pass arguments without eval
# splitting or shell-executing metacharacters such as & and $(...).
cat >"$test_tmp/bin/hyprctl" <<'STUB'
#!/bin/bash
printf '[]\n'
STUB
cat >"$test_tmp/bin/omarchy-launch-webapp" <<STUB
#!/bin/bash
printf '%s\0' "\$@" >"$test_tmp/webapp-argv"
STUB
cat >"$test_tmp/bin/omarchy-launch-tui" <<STUB
#!/bin/bash
printf '%s\0' "\$@" >"$test_tmp/tui-argv"
STUB
cat >"$test_tmp/bin/systemd-run" <<STUB
#!/usr/bin/python3
import os, sys
with open("$test_tmp/units", "a") as units: print(sys.argv[3], file=units)
command = sys.argv[sys.argv.index("--") + 1:]
os.execvp(command[0], command)
STUB
chmod +x "$test_tmp/bin/hyprctl" "$test_tmp/bin/omarchy-launch-webapp" "$test_tmp/bin/omarchy-launch-tui" "$test_tmp/bin/systemd-run"

marker="$test_tmp/injected"
PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-launch-or-focus-webapp" Calendar "https://example.com/?a=1&b=\$(touch '$marker')"
[[ ! -e $marker ]] || fail "launch-or-focus-webapp does not execute shell metacharacters in URLs"
mapfile -d '' -t webapp_args <"$test_tmp/webapp-argv"
[[ ${#webapp_args[@]} == 1 && ${webapp_args[0]} == "https://example.com/?a=1&b=\$(touch '$marker')" ]] ||
  fail "launch-or-focus-webapp preserves URLs with & and \$()" "${webapp_args[*]}"
pass "launch-or-focus-webapp preserves URL metacharacters without eval"

PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-launch-or-focus-tui" nvim "my file; touch $marker"
[[ ! -e $marker ]] || fail "launch-or-focus-tui does not execute shell metacharacters in arguments"
mapfile -d '' -t tui_args <"$test_tmp/tui-argv"
[[ ${#tui_args[@]} == 2 && ${tui_args[0]} == "nvim" && ${tui_args[1]} == "my file; touch $marker" ]] ||
  fail "launch-or-focus-tui preserves spaces and metacharacters" "${tui_args[*]}"

# Legacy single-string command invocations (such as the menu extension example)
# still work via the legacy eval path while multi-arg calls bypass eval.
PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-launch-or-focus-tui" "zsh -c 'fastfetch; read -k 1'"
mapfile -d '' -t tui_args <"$test_tmp/tui-argv"
[[ ${#tui_args[@]} == 3 && ${tui_args[0]} == "zsh" && ${tui_args[1]} == "-c" && ${tui_args[2]} == "fastfetch; read -k 1" ]] ||
  fail "launch-or-focus-tui preserves legacy single-string commands" "${tui_args[*]}"
pass "launch-or-focus-tui preserves multi-arg spaces without eval and keeps legacy single-string commands"

# The user's own command needs a scope as well, or a kernel OOM kill of the app
# ends the session. Here it's a script without a #! line, named after its app.
printf 'exec omarchy-launch-app -- printf %%s "$1"' >"$test_tmp/printf"
chmod +x "$test_tmp/printf"
for command in "-- ./printf 'a b'" "\"./printf 'a b'\""; do
  : >"$test_tmp/units"
  output=$(cd "$test_tmp" && PATH="$test_tmp/bin:$ROOT/bin:$PATH" bash -c "omarchy-launch-or-focus some-window $command" 2>&1) || true
  [[ $output == "a b" && $(sort -u "$test_tmp/units" | wc -l) == 2 ]] ||
    fail "launch-or-focus gives the user's own command a scope: $command" "$output $(cat "$test_tmp/units")"
done
pass "launch-or-focus gives the user's own command a scope"

cat >"$test_tmp/bin/omarchy-launch-app" <<STUB
#!/bin/bash
printf '%s\0' "\$@" >"$test_tmp/launch-app-argv"
STUB
chmod +x "$test_tmp/bin/omarchy-launch-app"

PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-launch-or-focus" "app;touch $marker"
[[ ! -e $marker ]] || fail "single-arg launch-or-focus does not eval the window pattern"
mapfile -d '' -t app_args <"$test_tmp/launch-app-argv"
[[ ${#app_args[@]} == 2 && ${app_args[0]} == "--" && ${app_args[1]} == "app;touch $marker" ]] ||
  fail "single-arg launch-or-focus passes the pattern as one argument" "${app_args[*]}"
pass "single-arg launch-or-focus avoids eval"
