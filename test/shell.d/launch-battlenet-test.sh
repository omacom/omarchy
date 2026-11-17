#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

tmp_dir="$(mktemp -d)"
hidden_pid=""
trap 'kill $hidden_pid 2>/dev/null || true; rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/home"
export TEST_LOG="$tmp_dir/log"
export PATH="$tmp_dir/bin:$ROOT/bin:$PATH"
export HOME="$tmp_dir/home"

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
  *) printf '[{"name":"DP-1","focused":true,"scale":1}]\n' ;;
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

# A Battle.net window already open is focused rather than launched again.
echo '[{"class":"battle.net.exe","title":"Battle.net","address":"0xabc"}]' >"$tmp_dir/clients"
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

grep -q '^notify:.*Battle.net already running' "$TEST_LOG" && ! grep -q '^umu-run:' "$TEST_LOG" ||
  fail "Battle.net launch refuses to stack a tree that has no window" "$(cat "$TEST_LOG")"
pass "Battle.net launch refuses to stack a tree that has no window"
