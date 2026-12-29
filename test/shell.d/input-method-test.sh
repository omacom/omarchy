#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export DBUS_SESSION_BUS_ADDRESS=""
unset FCITX_CONFIG_HOME

OMARCHY_PATH="$ROOT" python "$ROOT/test/shell.d/input-method-checks.py"

require_command lua

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

# Fire the terminal Ctrl+Space binding with optional stubbed D-Bus owner
# environment, verifying daemon/drop-in FCITX_CONFIG_HOME precedence over
# ~/.config/fcitx5/config and non-blocking behavior when Fcitx5 is not running.
fire_ctrl_space() {
  local tags="$1"
  local home="$test_dir/home"
  local stubs="$test_dir/stubs"
  local marker="$test_dir/busctl-called"

  rm -rf "$home" "$stubs" "$marker"
  mkdir -p "$home/.config/fcitx5" "$stubs"

  if [[ -v TEST_STOCK_CONFIG ]]; then
    printf '%s\n' "$TEST_STOCK_CONFIG" >"$home/.config/fcitx5/config"
  else
    cp "$ROOT/config/fcitx5/config" "$home/.config/fcitx5/config"
  fi

  if [[ -v TEST_DAEMON_CONFIG_DIR ]]; then
    mkdir -p "$home/$TEST_DAEMON_CONFIG_DIR"
    if [[ -v TEST_DAEMON_CONFIG ]]; then
      printf '%s\n' "$TEST_DAEMON_CONFIG" >"$home/$TEST_DAEMON_CONFIG_DIR/config"
    fi
  fi

  if [[ -v TEST_HYPR_CONFIG_DIR ]]; then
    mkdir -p "$home/$TEST_HYPR_CONFIG_DIR"
    if [[ -v TEST_HYPR_CONFIG ]]; then
      printf '%s\n' "$TEST_HYPR_CONFIG" >"$home/$TEST_HYPR_CONFIG_DIR/config"
    fi
  fi

  cat >"$stubs/busctl" <<'SH'
#!/bin/bash
printf 'called\n' >"$TEST_BUSCTL_MARKER"
case "${TEST_BUSCTL_MODE:-owner}" in
  owner)
    expected=(--user --timeout=300ms call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus GetConnectionUnixProcessID s org.fcitx.Fcitx5)
    if [[ "$*" != "${expected[*]}" ]]; then
      echo "unexpected busctl args: $*" >&2
      exit 2
    fi
    printf 'u 4242\n'
    ;;
  not_running)
    exit 1
    ;;
  stall)
    exec sleep 5
    ;;
  *)
    exit 1
    ;;
esac
SH
  chmod +x "$stubs/busctl"

  cat >"$stubs/readlink" <<'SH'
#!/bin/bash
if [[ ${1:-} == "/proc/4242/cwd" && -n ${TEST_DAEMON_CWD:-} ]]; then
  printf '%s\n' "$TEST_DAEMON_CWD"
  exit 0
fi
exec /usr/bin/readlink "$@"
SH
  chmod +x "$stubs/readlink"

  local env_file="$test_dir/owner.environ"
  rm -f "$env_file"
  if [[ -v TEST_OWNER_ENV_ENTRIES ]]; then
    printf '%b' "$TEST_OWNER_ENV_ENTRIES" >"$env_file"
  fi

  local extra_env=(-u DBUS_SESSION_BUS_ADDRESS)
  if [[ -v TEST_HYPR_FCITX_CONFIG_HOME ]]; then
    extra_env+=(FCITX_CONFIG_HOME="$TEST_HYPR_FCITX_CONFIG_HOME")
  else
    extra_env+=(-u FCITX_CONFIG_HOME)
  fi

  if [[ -v TEST_DBUS_SESSION_BUS_ADDRESS ]]; then
    extra_env+=(DBUS_SESSION_BUS_ADDRESS="$TEST_DBUS_SESSION_BUS_ADDRESS")
  fi

  # Hyprland's io.popen children inherit its blocked SIGTERM.
  env --block-signal=TERM "${extra_env[@]}" \
    PATH="$stubs:$PATH" \
    HOME="$home" \
    XDG_CONFIG_HOME="$home/.config" \
    OMARCHY_PATH="$ROOT" \
    TEST_TAGS="$tags" \
    TEST_BUSCTL_MARKER="$marker" \
    TEST_BUSCTL_MODE="${TEST_BUSCTL_MODE:-owner}" \
    TEST_OWNER_ENV_FILE="$env_file" \
    TEST_DAEMON_CWD="${TEST_DAEMON_CWD:-}" \
    lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local real_open = io.open
local owner_env_file = os.getenv("TEST_OWNER_ENV_FILE")
io.open = function(path, mode)
  if path == "/proc/4242/environ" and owner_env_file then
    return real_open(owner_env_file, mode)
  end
  return real_open(path, mode)
end

local binds = {}
o = {
  bind = function(keys, description, dispatcher, options)
    binds[keys] = { dispatcher = dispatcher, options = options or {} }
  end,
  shell_succeeds = function(command)
    print("exec " .. command)
    return true
  end,
}

local window = { tags = {} }
for tag in os.getenv("TEST_TAGS"):gmatch("[^,]+") do
  table.insert(window.tags, tag)
end

hl = {
  get_active_window = function() return window end,
}

require("default.hypr.bindings.input-method")

local bind = binds["CTRL + SPACE"]
if bind.options.non_consuming then
  print("non_consuming")
end
bind.dispatcher()
LUA
}

assert_ctrl_space() {
  local description="$1" expected="$2" tags="${3:-terminal*}"
  local actual

  actual=$(fire_ctrl_space "$tags") || fail "$description" "$actual"
  [[ $actual == "$expected" ]] ||
    fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

direct=$'non_consuming\nexec timeout 0.3 fcitx5-remote --check -c'

# Daemon drop-in sets FCITX_CONFIG_HOME with Control+space while stock
# ~/.config/fcitx5/config omits it. With no address, busctl uses the runtime socket.
TEST_DAEMON_CONFIG_DIR="daemon-fcitx" \
TEST_DAEMON_CONFIG=$'[Hotkey/TriggerKeys]\n0=Control+space' \
TEST_OWNER_ENV_ENTRIES="HOME=$test_dir/home\0FCITX_CONFIG_HOME=$test_dir/home/daemon-fcitx\0" \
  assert_ctrl_space "daemon FCITX_CONFIG_HOME with Control+space takes precedence over stock ~/.config/fcitx5/config" \
  "non_consuming"

# Daemon drop-in sets FCITX_CONFIG_HOME excluding Control+space while stock
# ~/.config/fcitx5/config binds Control+space.
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_STOCK_CONFIG=$'[Hotkey/TriggerKeys]\n0=Control+space' \
TEST_DAEMON_CONFIG_DIR="daemon-fcitx" \
TEST_DAEMON_CONFIG=$'[Hotkey/TriggerKeys]\n0=Zenkaku_Hankaku' \
TEST_OWNER_ENV_ENTRIES="HOME=$test_dir/home\0FCITX_CONFIG_HOME=$test_dir/home/daemon-fcitx\0" \
  assert_ctrl_space "daemon FCITX_CONFIG_HOME excluding Control+space takes precedence over stock ~/.config/fcitx5/config" \
  "$direct"

# Daemon drop-in sets FCITX_CONFIG_HOME to a directory with no config file
# (so Fcitx5 uses its built-in Control+space default), even while stock
# ~/.config/fcitx5/config exists and omits Control+space.
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_DAEMON_CONFIG_DIR="daemon-empty" \
TEST_OWNER_ENV_ENTRIES="HOME=$test_dir/home\0FCITX_CONFIG_HOME=$test_dir/home/daemon-empty\0" \
  assert_ctrl_space "daemon FCITX_CONFIG_HOME missing config yields to built-in Control+space even when stock config exists" \
  "non_consuming"

# Daemon drop-in sets XDG_CONFIG_HOME (no FCITX_CONFIG_HOME) while Hyprland's
# own environment has FCITX_CONFIG_HOME pointing elsewhere.
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_DAEMON_CONFIG_DIR="daemon-xdg/fcitx5" \
TEST_DAEMON_CONFIG=$'[Hotkey/TriggerKeys]\n0=Control+space' \
TEST_HYPR_CONFIG_DIR="hypr-fcitx" \
TEST_HYPR_CONFIG=$'[Hotkey/TriggerKeys]\n0=Zenkaku_Hankaku' \
TEST_HYPR_FCITX_CONFIG_HOME="$test_dir/home/hypr-fcitx" \
TEST_OWNER_ENV_ENTRIES="HOME=$test_dir/home\0XDG_CONFIG_HOME=$test_dir/home/daemon-xdg\0" \
  assert_ctrl_space "daemon XDG_CONFIG_HOME takes precedence over Hyprland FCITX_CONFIG_HOME" \
  "non_consuming"

# Daemon drop-in sets a relative FCITX_CONFIG_HOME resolved against /proc/<pid>/cwd.
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_STOCK_CONFIG=$'[Hotkey/TriggerKeys]\n0=Control+space' \
TEST_DAEMON_CONFIG_DIR="cwd/rel/fcitx" \
TEST_DAEMON_CONFIG=$'[Hotkey/TriggerKeys]\n0=Zenkaku_Hankaku' \
TEST_DAEMON_CWD="$test_dir/home/cwd" \
TEST_OWNER_ENV_ENTRIES="HOME=$test_dir/home\0FCITX_CONFIG_HOME=rel/fcitx\0" \
  assert_ctrl_space "daemon relative FCITX_CONFIG_HOME resolves against /proc/<pid>/cwd" \
  "$direct"

# When DBUS_SESSION_BUS_ADDRESS is empty, skip busctl entirely so a fallback
# user session bus cannot override the local XDG_CONFIG_HOME fixture.
TEST_DBUS_SESSION_BUS_ADDRESS="" \
TEST_BUSCTL_MODE="owner" \
TEST_DAEMON_CONFIG_DIR="daemon-fcitx" \
TEST_DAEMON_CONFIG=$'[Hotkey/TriggerKeys]\n0=Control+space' \
TEST_OWNER_ENV_ENTRIES="HOME=$test_dir/home\0FCITX_CONFIG_HOME=$test_dir/home/daemon-fcitx\0" \
  assert_ctrl_space "empty DBUS_SESSION_BUS_ADDRESS bypasses busctl and uses scratch XDG_CONFIG_HOME" \
  "$direct"
[[ ! -e "$test_dir/busctl-called" ]] || fail "empty DBUS_SESSION_BUS_ADDRESS does not invoke busctl"
pass "empty DBUS_SESSION_BUS_ADDRESS does not invoke busctl"

# When Fcitx5 is not running (busctl fails with NameHasNoOwner), fall back to
# Hyprland's own environment without blocking.
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_BUSCTL_MODE="not_running" \
  assert_ctrl_space "falls back to ~/.config/fcitx5/config when Fcitx5 is not running" \
  "$direct"

TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_BUSCTL_MODE="not_running" \
TEST_HYPR_CONFIG_DIR="hypr-fcitx" \
TEST_HYPR_CONFIG=$'[Hotkey/TriggerKeys]\n0=Control+space' \
TEST_HYPR_FCITX_CONFIG_HOME="$test_dir/home/hypr-fcitx" \
  assert_ctrl_space "falls back to Hyprland FCITX_CONFIG_HOME when Fcitx5 is not running" \
  "non_consuming"

# A stalled D-Bus query is bounded by timeout 0.3 so Hyprland is not blocked.
start_sec=$SECONDS
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_BUSCTL_MODE="stall" \
  assert_ctrl_space "stalled D-Bus query times out quickly and falls back" \
  "$direct"
elapsed=$((SECONDS - start_sec))
(( elapsed < 3 )) || fail "stalled D-Bus query did not block Hyprland" "elapsed=${elapsed}s"
pass "stalled D-Bus query did not block Hyprland (${elapsed}s)"

# Outside terminals, the callback does not query D-Bus at all.
TEST_DBUS_SESSION_BUS_ADDRESS="unix:path=/nonexistent" \
TEST_BUSCTL_MODE="owner" \
  assert_ctrl_space "outside terminals Ctrl+Space leaves input alone" \
  "non_consuming" "browser"
[[ ! -e "$test_dir/busctl-called" ]] || fail "outside terminals Ctrl+Space does not query D-Bus"
pass "outside terminals Ctrl+Space does not query D-Bus"
