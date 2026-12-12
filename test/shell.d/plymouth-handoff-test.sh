#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

helper="$ROOT/bin/omarchy-plymouth-handoff"
autostart="$ROOT/default/hypr/autostart.lua"
reaper="$ROOT/bin/omarchy-plymouth-reap"

[[ -x $helper ]] || fail "boot handoff helper is installed as an executable"
[[ -x $reaper ]] || fail "the Plymouth reaper is installed as an executable"
python3 -c 'import ast, sys; ast.parse(open(sys.argv[1]).read())' "$reaper" || fail "the Plymouth reaper parses"
pass "boot handoff helper and Plymouth reaper are present and valid"

# Execute autostart.lua with a stubbed hl table: with a Plymouth boot frame and
# the continuity client, startup goes through the handoff helper; without them
# it launches the shell directly, first, as on every other boot.
autostart_tmp=$(mktemp -d "${TMPDIR:-/var/tmp}/ttfx-autostart.XXXXXXXX")
printf 'OMBFRAW1' >"$autostart_tmp/frame"
printf '#!/bin/bash\n' >"$autostart_tmp/launcher"
run_autostart() {
  ROOT="$ROOT" EXPECT_HANDOFF=$1 HOME="$autostart_tmp/home" \
    OMARCHY_PLYMOUTH_HANDOFF_FRAME=$2 OMARCHY_PLYMOUTH_CONTINUITY_LAUNCHER=$3 lua - <<'LUA'
local executed = {}
local handlers = {}
o = { launch = function(cmd) return cmd end }
hl = {
  on = function(event, fn) handlers[event] = fn end,
  exec_cmd = function(cmd) executed[#executed + 1] = cmd end,
}
dofile(os.getenv("ROOT") .. "/default/hypr/autostart.lua")
assert(handlers["hyprland.start"], "expected hyprland.start handler")
handlers["hyprland.start"]()
local expected = os.getenv("EXPECT_HANDOFF") == "true" and "omarchy-plymouth-handoff --launch-shell" or "omarchy-launch-shell"
assert(executed[1] == expected, "expected " .. expected .. " first, got " .. tostring(executed[1]))
for i = 2, #executed do
  assert(executed[i] ~= "omarchy-launch-shell" and executed[i] ~= "omarchy-plymouth-handoff --launch-shell",
    "the shell starts once: " .. executed[i])
end
LUA
}
run_autostart true "$autostart_tmp/frame" "$autostart_tmp/launcher" ||
  fail "autostart.lua launches the shell through omarchy-plymouth-handoff after a Plymouth boot"
run_autostart false "$autostart_tmp/missing" "$autostart_tmp/launcher" ||
  fail "autostart.lua launches the shell directly without a Plymouth boot frame"
run_autostart false "$autostart_tmp/frame" "$autostart_tmp/missing" ||
  fail "autostart.lua launches the shell directly without the continuity client"
rm -rf -- "$autostart_tmp"
pass "Hyprland startup runs the continuity client ahead of the shell only after a Plymouth boot"

tmp=$(mktemp -d "${TMPDIR:-/var/tmp}/ttfx-test.XXXXXXXX")
printf 'Test fixtures: %s\n' "$tmp"
mkdir -p "$tmp/bin"

cat >"$tmp/launcher" <<'EOF'
#!/bin/bash
line=launcher
for arg in "$@"; do line+=" <$arg>"; done
printf '%s\n' "$line" >>"$HANDOFF_TEST_LOG"
EOF
cat >"$tmp/bin/omarchy-launch-shell" <<'EOF'
#!/bin/bash
printf 'shell args=%s\n' "$#" >>"$HANDOFF_TEST_LOG"
EOF
chmod 0755 "$tmp/launcher" "$tmp/bin/omarchy-launch-shell"
printf 'OMBFRAW1' >"$tmp/frame"

# Runs one scenario in its own runtime directory and waits for the
# backgrounded launcher, which the helper never waits for.
run_case() {
  local name=$1
  shift
  local case_dir="$tmp/$name"
  mkdir -p "$case_dir/runtime"
  : >"$case_dir/log"
  env PATH="$tmp/bin:/usr/bin:/bin" XDG_RUNTIME_DIR="$case_dir/runtime" HANDOFF_TEST_LOG="$case_dir/log" \
    OMARCHY_PLYMOUTH_CONTINUITY_LAUNCHER="${CASE_LAUNCHER:-$tmp/launcher}" \
    OMARCHY_PLYMOUTH_HANDOFF_FRAME="${CASE_FRAME:-$tmp/frame}" \
    "$helper" "$@" || fail "$name: the helper never fails login"
  for _ in {1..100}; do
    [[ -z ${CASE_EXPECT_LAUNCHER:-} ]] || grep -q '^launcher' "$case_dir/log" && break
    sleep 0.02
  done
  case_log=$(<"$case_dir/log")
}

expected_launch="launcher <--settle-ms> <30> <--pid-file> <$tmp/handoff/runtime/omarchy-plymouth-continuity.pid>"

CASE_EXPECT_LAUNCHER=1 run_case handoff --launch-shell
grep -Fx -- "$expected_launch" <<<"$case_log" >/dev/null || fail "a boot frame starts the continuity client" "$case_log"
grep -Fx 'shell args=0' <<<"$case_log" >/dev/null || fail "the shell starts after the continuity client" "$case_log"
pass "a boot frame starts the continuity client, then the shell"

CASE_EXPECT_LAUNCHER=1 run_case no-shell
grep -q '^launcher' <<<"$case_log" || fail "without --launch-shell the client still starts" "$case_log"
grep -q '^shell' <<<"$case_log" && fail "without --launch-shell no shell starts" "$case_log"
pass "without --launch-shell only the continuity client starts"

CASE_FRAME="$tmp/missing" run_case no-frame --launch-shell
[[ $case_log == 'shell args=0' ]] || fail "without a boot frame only the shell starts" "$case_log"
pass "without a boot frame only the shell starts"

cp "$tmp/launcher" "$tmp/writable-launcher"
chmod 0775 "$tmp/writable-launcher"
CASE_LAUNCHER="$tmp/writable-launcher" run_case writable --launch-shell
[[ $case_log == 'shell args=0' ]] || fail "a group-writable launcher is never run" "$case_log"
ln -s "$tmp/launcher" "$tmp/linked-launcher"
CASE_LAUNCHER="$tmp/linked-launcher" run_case symlink --launch-shell
[[ $case_log == 'shell args=0' ]] || fail "a symlinked launcher is never run" "$case_log"
CASE_LAUNCHER="$tmp/missing" run_case no-launcher --launch-shell
[[ $case_log == 'shell args=0' ]] || fail "a missing launcher still starts the shell" "$case_log"
pass "an untrusted or missing launcher is skipped and the shell still starts"

run_case extra-arguments --launch-shell extra
sleep 0.2
[[ -z $(<"$tmp/extra-arguments/log") ]] || fail "unexpected arguments start nothing" "$(<"$tmp/extra-arguments/log")"
pass "unexpected arguments start nothing but never fail"
