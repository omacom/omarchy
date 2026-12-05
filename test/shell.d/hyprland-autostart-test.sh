#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

harness="$tmpdir/autostart.lua"
cat >"$harness" <<'LUA'
local handlers = {}
local commands = {}
local waylandDisplay = nil

hl = {
  on = function(event, callback) handlers[event] = callback end,
  exec_cmd = function(command) table.insert(commands, command) end,
}
o = { launch = function(command) return command end }
os.getenv = function(name)
  if name == "WAYLAND_DISPLAY" then return waylandDisplay end
end

dofile(arg[1])

handlers["config.reloaded"]()
assert(#commands == 0, "the initial config reload launched before Wayland was ready")

handlers["hyprland.start"]()
assert(#commands == 1 and commands[1] == "omarchy-hyprland-autostart",
  "normal startup did not delegate autostart")

commands = {}
waylandDisplay = "wayland-1"
handlers["config.reloaded"]()
assert(#commands == 1 and commands[1] == "omarchy-hyprland-autostart",
  "late config reload did not delegate autostart")

commands = {}
o.run_default_autostart()
local function hasCommand(needle)
  for _, command in ipairs(commands) do
    if command:find(needle, 1, true) then return true end
  end
  return false
end
assert(hasCommand("omarchy-launch-shell"), "autostart did not launch the shell")
assert(hasCommand("omarchy-hook post-boot"), "autostart did not run post-boot hooks")
LUA

lua "$harness" "$ROOT/default/hypr/autostart.lua"
pass "Hyprland delegates startup and late reloads without a synchronous claim"

runtime_dir="$tmpdir/runtime"
instance_dir="$runtime_dir/hypr/test-instance"
mkdir -p "$instance_dir"
mock_bin="$tmpdir/mock-bin"
proc_root="$tmpdir/proc"
mkdir -p "$mock_bin" "$proc_root/123"
cat >"$mock_bin/pgrep" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_QUICKSHELL_RUNNING:-false} == "true" ]] && printf '123\n'
SH
cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
[[ $1 == "dispatch" && $2 == "o.run_default_autostart" ]] || exit 1
if [[ ${OMARCHY_TEST_DISPATCH_FAILURE:-false} == "true" ]]; then
  printf 'cannot connect to Hyprland\n'
  exit 1
fi
printf 'start\n' >>"$XDG_RUNTIME_DIR/startup.log"
printf 'ok\n'
SH
chmod +x "$mock_bin/pgrep" "$mock_bin/hyprctl"
printf 'HYPRLAND_INSTANCE_SIGNATURE=test-instance\0' >"$proc_root/123/environ"
printf 'quickshell\0-n\0-p\0%s/shell\0' "$ROOT" >"$proc_root/123/cmdline"
if PATH="$mock_bin:$PATH" OMARCHY_PROC_ROOT="$proc_root" OMARCHY_PATH="$ROOT" OMARCHY_TEST_QUICKSHELL_RUNNING=false \
  XDG_RUNTIME_DIR="$runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=test-instance \
  "$ROOT/bin/omarchy-hyprland-autostart"; then
  pass "the first Hyprland autostart claim succeeds"
else
  fail "the first Hyprland autostart claim succeeds"
fi
if PATH="$mock_bin:$PATH" OMARCHY_PROC_ROOT="$proc_root" OMARCHY_PATH="$ROOT" OMARCHY_TEST_QUICKSHELL_RUNNING=false \
  XDG_RUNTIME_DIR="$runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=test-instance \
  "$ROOT/bin/omarchy-hyprland-autostart"; then
  fail "a repeated Hyprland autostart claim is rejected"
fi
[[ $(<"$runtime_dir/startup.log") == "start" ]] || fail "only one claim starts the session"
pass "a repeated Hyprland autostart claim is rejected across processes"

retry_runtime_dir="$tmpdir/retry-runtime"
mkdir -p "$retry_runtime_dir/hypr/retry-instance"
if PATH="$mock_bin:$PATH" OMARCHY_PROC_ROOT="$proc_root" OMARCHY_PATH="$ROOT" OMARCHY_TEST_DISPATCH_FAILURE=true \
  XDG_RUNTIME_DIR="$retry_runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=retry-instance \
  "$ROOT/bin/omarchy-hyprland-autostart"; then
  fail "a failed dispatch releases the startup claim"
fi
[[ ! -e $retry_runtime_dir/hypr/retry-instance/omarchy-autostart ]] ||
  fail "a failed dispatch releases the startup claim"
if PATH="$mock_bin:$PATH" OMARCHY_PROC_ROOT="$proc_root" OMARCHY_PATH="$ROOT" \
  XDG_RUNTIME_DIR="$retry_runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=retry-instance \
  "$ROOT/bin/omarchy-hyprland-autostart"; then
  pass "a later callback can retry after a dispatch failure"
else
  fail "a later callback can retry after a dispatch failure"
fi

legacy_runtime_dir="$tmpdir/legacy-runtime"
mkdir -p "$legacy_runtime_dir/hypr/legacy-instance"
# A running shell can have an environment larger than a pipe buffer.
{
  printf 'HYPRLAND_INSTANCE_SIGNATURE=legacy-instance\0'
  for index in {1..8}; do
    printf 'LARGE_ENV_%s=%65536s\0' "$index" ''
  done
} >"$proc_root/123/environ"
if PATH="$mock_bin:$PATH" OMARCHY_PROC_ROOT="$proc_root" OMARCHY_PATH="$ROOT" OMARCHY_TEST_QUICKSHELL_RUNNING=true \
  XDG_RUNTIME_DIR="$legacy_runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=legacy-instance \
  "$ROOT/bin/omarchy-hyprland-autostart"; then
  fail "a pre-marker shell is adopted instead of claiming fresh startup"
fi
[[ -d $legacy_runtime_dir/hypr/legacy-instance/omarchy-autostart ]] ||
  fail "adopting a pre-marker shell persists the startup claim"
[[ ! -e $legacy_runtime_dir/startup.log ]] ||
  fail "adopting an existing shell does not dispatch startup"
pass "a pre-marker shell is adopted and its startup claim is persisted"

unrelated_runtime_dir="$tmpdir/unrelated-runtime"
mkdir -p "$unrelated_runtime_dir/hypr/unrelated-instance"
printf 'HYPRLAND_INSTANCE_SIGNATURE=other-instance\0' >"$proc_root/123/environ"
if PATH="$mock_bin:$PATH" OMARCHY_PROC_ROOT="$proc_root" OMARCHY_PATH="$ROOT" OMARCHY_TEST_QUICKSHELL_RUNNING=true \
  XDG_RUNTIME_DIR="$unrelated_runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=unrelated-instance \
  "$ROOT/bin/omarchy-hyprland-autostart"; then
  pass "an unrelated Quickshell process does not suppress session startup"
else
  fail "an unrelated Quickshell process does not suppress session startup"
fi
