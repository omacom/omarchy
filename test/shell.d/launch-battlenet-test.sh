#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

tmp_dir="$(mktemp -d)"
hidden_pid=""
launch_pid=""
trap 'kill $hidden_pid $launch_pid 2>/dev/null || true; rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/home" "$tmp_dir/runtime"
export TEST_LOG="$tmp_dir/log"
export PATH="$tmp_dir/bin:$ROOT/bin:$PATH"
export HOME="$tmp_dir/home"
export XDG_RUNTIME_DIR="$tmp_dir/runtime"

prefix="$HOME/Games/battlenet"
mkdir -p "$prefix/drive_c/Program Files (x86)/Battle.net"
touch "$prefix/drive_c/Program Files (x86)/Battle.net/Battle.net Launcher.exe"
# DPI matching reads user.reg on a real launch; keep a stub registry so the
# current launcher can start when no Battle.net tree is running.
cat >"$prefix/user.reg" <<'REG'
[Control Panel\\Desktop] 1793676771
#time=1dd5ff435e0edbe
"LogPixels"=dword:00000060
REG

echo '[]' >"$tmp_dir/clients"
cat >"$tmp_dir/bin/hyprctl" <<SCRIPT
#!/bin/bash
case \$1 in
  clients) cat "$tmp_dir/clients" ;;
  dispatch) printf 'dispatch:%s\n' "\$*" >>"\$TEST_LOG" ;;
  monitors)
    if [[ -n \${STARTUP_GATE:-} ]]; then
      touch "\$STARTUP_GATE.ready"
      while [[ ! -e \$STARTUP_GATE ]]; do sleep 0.02; done
    fi
    printf '[{"name":"DP-1","focused":true,"scale":1}]\n'
    ;;
esac
SCRIPT
cat >"$tmp_dir/bin/umu-run" <<'SCRIPT'
#!/bin/bash
printf 'umu-run:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
cat >"$tmp_dir/bin/omarchy-notification-send" <<'SCRIPT'
#!/bin/bash
printf 'notify:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
cat >"$tmp_dir/bin/omarchy-hw-hybrid-gpu" <<'SCRIPT'
#!/bin/bash
exit 1
SCRIPT
chmod +x "$tmp_dir/bin/hyprctl" "$tmp_dir/bin/umu-run" "$tmp_dir/bin/omarchy-notification-send" "$tmp_dir/bin/omarchy-hw-hybrid-gpu"

# With no window and no running tree, the launcher still starts Battle.net.
: >"$TEST_LOG"
"$ROOT/bin/omarchy-launch-battlenet"
grep -q '^umu-run:.*Battle.net Launcher.exe$' "$TEST_LOG" ||
  fail "Battle.net launch starts umu-run when no tree exists" "$(cat "$TEST_LOG")"
pass "Battle.net launch starts umu-run when no tree exists"

# The launcher is focused even when a game sharing its class comes first.
cat >"$tmp_dir/clients" <<'CLIENTS'
[
  {"class":"steam_app_battlenet","title":"World of Warcraft","address":"0xdef"},
  {"class":"steam_app_battlenet","title":"Battle.net","address":"0xabc"}
]
CLIENTS
: >"$TEST_LOG"
"$ROOT/bin/omarchy-launch-battlenet"

grep -q '^dispatch:.*address:0xabc' "$TEST_LOG" && ! grep -q '^umu-run:' "$TEST_LOG" ||
  fail "Battle.net launch focuses an open window instead of starting another" "$(cat "$TEST_LOG")"
pass "Battle.net launch focuses an open window instead of starting another"

# A windowless process whose command line reads like umu-run's, as pgrep sees it.
start_tree() {
  (exec -a "umu-run $1" sleep 60) >/dev/null 2>&1 &
  hidden_pid=$!
  local i
  for (( i = 0; i < 50; i++ )); do
    [[ $(tr '\0' ' ' 2>/dev/null </proc/"$hidden_pid"/cmdline) == umu-run* ]] && return 0
    sleep 0.1
  done
  fail "a windowless umu-run tree starts for the test"
}

# umu-run sandboxes each launch past Battle.net's own single-instance lock, so a
# tree with no window yet (or hidden in a missing tray) is refused, not stacked.
echo '[]' >"$tmp_dir/clients"
start_tree "$prefix/drive_c/Program Files (x86)/Battle.net/Battle.net Launcher.exe"
: >"$TEST_LOG"
"$ROOT/bin/omarchy-launch-battlenet" 2>/dev/null

expected_title=$(jq -er '."battlenet.alreadyRunning"' "$ROOT/default/i18n/en/cli.json")
grep '^notify:' "$TEST_LOG" | grep -F -- "$expected_title" >/dev/null && ! grep -q '^umu-run:' "$TEST_LOG" ||
  fail "Battle.net launch refuses to stack a tree that has no window" "$(cat "$TEST_LOG")"
pass "Battle.net launch refuses to stack a tree that has no window"

kill "$hidden_pid"
wait "$hidden_pid" 2>/dev/null || true
hidden_pid=""

# Pause the first launch before it reaches umu-run and try a second launch.
: >"$TEST_LOG"
gate="$tmp_dir/startup"
STARTUP_GATE="$gate" timeout 10 "$ROOT/bin/omarchy-launch-battlenet" >"$tmp_dir/startup.log" 2>&1 &
launch_pid=$!
for (( i = 0; i < 50; i++ )); do
  [[ -e $gate.ready ]] && break
  sleep 0.1
done
[[ -e $gate.ready ]] || fail "first launch reached the startup gate" "$(cat "$tmp_dir/startup.log")"
timeout 5 "$ROOT/bin/omarchy-launch-battlenet" 2>"$tmp_dir/overlap.log"
touch "$gate"
wait "$launch_pid"
launch_pid=""
[[ $(grep -c '^umu-run:' "$TEST_LOG") == 1 ]] ||
  fail "overlapping Battle.net launches start only one tree" "$(cat "$TEST_LOG")"
pass "overlapping Battle.net launches start only one tree"
