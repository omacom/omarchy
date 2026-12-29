#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/theme-core.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Cloud (headless runtime) is orthogonal to Tiny vs. Full (Quickshell):
# - Cloud + Tiny (default): 1080p scale-1, no startup hold, omarchy-theme-set-cloud,
#   omarchy-tiny-status, no powerprofiles-monitor, no Quickshell.
# - Cloud + Full (cloud-full / OMARCHY_TINY=0): 1080p scale-1, no startup hold,
#   launches omarchy-launch-shell (Quickshell), skips desktop power/drive/prewarm hooks.
# - Desktop: ignores Cloud overrides.
run_cloud_lua() {
  # Each simulated login needs its own Hyprland startup claim.
  local instance="cloud-$1-tiny-$2"
  mkdir -p "$test_tmp/runtime/hypr/$instance"
  XDG_RUNTIME_DIR="$test_tmp/runtime" HYPRLAND_INSTANCE_SIGNATURE="$instance" \
    WAYLAND_DISPLAY=wayland-1 PATH="$ROOT/bin:$PATH" \
    OMARCHY_CLOUD=$1 OMARCHY_TINY=$2 OMARCHY_CLOUD_OUTPUT=$3 \
    OMARCHY_PATH="$ROOT" HOME="$test_tmp/home" XDG_CONFIG_HOME="$test_tmp/home/.config" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path
local monitors, envs, ran, start_fns, configs, bindings = {}, {}, {}, {}, {}, {}
local function proxy()
  return setmetatable({}, {
    __index = function(self, k) local v = proxy(); rawset(self, k, v); return v end,
    __call = function() return {} end,
  })
end
local dsp = proxy()
rawset(dsp, "exec_cmd", function(c) return { exec = c } end)
hl = setmetatable({
  dsp = dsp,
  plugin = { load = function() end },
  monitor = function(t) table.insert(monitors, t) end,
  env = function(k, v) envs[k] = v end,
  on = function(ev, fn) if ev == "hyprland.start" then table.insert(start_fns, fn) end end,
  exec_cmd = function(c) ran[c] = true end,
  config = function(t) table.insert(configs, t) end,
  bind = function(keys, spec) bindings[keys] = spec end,
  unbind = function(keys) bindings[keys] = nil end,
  get_config = function(key) if key == "misc.startup_hold_layer" then return "omarchy-shell" end end,
}, { __index = function() return function() return {} end end })

require("default.hypr.omarchy")
for _, fn in ipairs(start_fns) do fn() end

local cloud_output = os.getenv("OMARCHY_CLOUD_OUTPUT")
local output
for _, m in ipairs(monitors) do
  if m.output == cloud_output then output = m end
end
local has_cloud_bg, has_tiny_bg, has_status, has_shell, has_pp, has_drive, has_prewarm = false, false, false, false, false, false, false
for cmd in pairs(ran) do
  if cmd == "omarchy-theme-set-cloud" then has_cloud_bg = true end
  if cmd == "omarchy-theme-set-tiny" then has_tiny_bg = true end
  if cmd:find("omarchy-tiny-status", 1, true) then has_status = true end
  if cmd == "omarchy-launch-shell" then has_shell = true end
  if cmd:find("omarchy-powerprofiles", 1, true) then has_pp = true end
  if cmd:find("omarchy-drive-automount", 1, true) then has_drive = true end
  if cmd:find("omarchy-browser-prewarm", 1, true) then has_prewarm = true end
end
local xwayland, startup_hold = nil, nil
for _, c in ipairs(configs) do
  if c.xwayland and c.xwayland.enabled ~= nil then xwayland = c.xwayland.enabled end
  if c.misc and c.misc.startup_hold_layer ~= nil then startup_hold = c.misc.startup_hold_layer end
end

local is_cloud = os.getenv("OMARCHY_CLOUD") == "1"
local is_tiny = os.getenv("OMARCHY_TINY") == "1"

if is_cloud and is_tiny then
  assert(o.cloud() and o.tiny(), "Cloud+Tiny must set both o.cloud() and o.tiny()")
  assert(output and output.mode == "1920x1080@60" and output.scale == 1 and output.position == "0x0",
    "Cloud+Tiny must configure the selected output at 1080p scale 1")
  assert(envs.GDK_SCALE == "1", "Cloud+Tiny must set GDK_SCALE=1")
  assert(has_cloud_bg and not has_tiny_bg and has_status and not has_shell,
    "Cloud+Tiny must launch Cloud background + status bar without Quickshell")
  assert(not has_pp and not has_drive and not has_prewarm, "Cloud+Tiny must skip power/drive/prewarm hooks")
  assert(xwayland == false and startup_hold == "", "Cloud+Tiny must disable Xwayland and startup hold")
  assert(not o.shell_shortcuts and not o.dictation_installed(), "Cloud+Tiny must skip shell shortcuts and dictation")
elseif is_cloud and not is_tiny then
  assert(o.cloud() and not o.tiny(), "Cloud+Full must set o.cloud() and leave o.tiny() false")
  assert(output and output.mode == "1920x1080@60" and output.scale == 1 and output.position == "0x0",
    "Cloud+Full must configure the selected output at 1080p scale 1")
  assert(envs.GDK_SCALE == "1", "Cloud+Full must set GDK_SCALE=1")
  assert(has_shell and not has_cloud_bg and not has_status,
    "Cloud+Full must launch Quickshell without Tiny background/status")
  assert(not has_pp and not has_drive and not has_prewarm,
    "Cloud+Full must skip laptop powerprofiles, drive automount, and browser prewarm")
  assert(xwayland ~= false and startup_hold == "", "Cloud+Full keeps Xwayland and clears startup hold")
  assert(o.shell_shortcuts, "Cloud+Full keeps shell shortcuts enabled")
else
  assert(not o.cloud() and not o.tiny(), "Desktop must leave Cloud and Tiny off")
  assert(not output, "Desktop must ignore the Cloud output hint")
  assert(has_shell and has_pp and has_drive and has_prewarm and not has_cloud_bg and not has_status,
    "Desktop must run standard Full autostart")
  assert(xwayland ~= false and startup_hold ~= "", "Cloud must leave desktop Xwayland and startup hold alone")
  assert(o.shell_shortcuts and o.dictation_installed(), "Cloud guards must leave desktop features enabled")
end
LUA
}

mkdir -p "$test_tmp/home/.config/omarchy/defaults"
printf 'sh\n' >"$test_tmp/home/.config/omarchy/defaults/dictation"

run_cloud_lua 1 1 Virtual-2 || fail "Cloud+Tiny Hyprland config"
run_cloud_lua 1 0 Virtual-2 || fail "Cloud+Full (Quickshell) Hyprland config"
run_cloud_lua 0 0 Virtual-2 || fail "Desktop Hyprland config leaves Cloud settings off"
pass "Cloud Hyprland config is orthogonal to Tiny vs Full (Quickshell) and leaves desktop untouched"

# bin/omarchy-cloud-headless waits for vkms over simpledrm, pins AQ_DRM_DEVICES
# and OMARCHY_CLOUD_OUTPUT, defaults to Tiny, switches to Full with cloud-full,
# runs omarchy-provision-user --first-install once, and respects GPU overrides.
headless_bin="$test_tmp/headless-bin"
headless_dri="$test_tmp/headless-dri"
headless_sys="$test_tmp/headless-sys"
headless_run="$test_tmp/headless-run"
headless_home="$test_tmp/headless-home"
headless_out="$test_tmp/headless-out"
vkms_conf="$test_tmp/vkms.conf"
printf 'vkms\n' >"$vkms_conf"
mkdir -p "$headless_bin" "$headless_dri" "$headless_run" "$headless_home/.config/uwsm/env.d" \
  "$headless_sys/devices/platform/simple-framebuffer.0" \
  "$headless_sys/class/drm/card0"
ln -s ../../devices/platform/simple-framebuffer.0 "$headless_sys/class/drm/card0/device"
touch "$headless_dri/card0"
cat >"$headless_home/.config/uwsm/default" <<'SH'
export EDITOR=cloud-test-editor
export TERMINAL=cloud-test-legacy-terminal
SH
cat >"$headless_home/.config/uwsm/env.d/50-cloud-test" <<'SH'
export TERMINAL=cloud-test-terminal
export LC_TIME=C
SH
cat >"$headless_bin/Hyprland" <<'SH'
#!/bin/bash
printf 'CLOUD=%s TINY=%s SW=%s DRM=%s OUT=%s\n' \
  "${OMARCHY_CLOUD:-}" "${OMARCHY_TINY:-}" "${LIBGL_ALWAYS_SOFTWARE:-}" \
  "${AQ_DRM_DEVICES:-}" "${OMARCHY_CLOUD_OUTPUT:-}" >"$HEADLESS_OUT"
printf '%s\n' "${TERMINAL:-}" "${EDITOR:-}" "${LC_TIME:-}" >"$HEADLESS_OUT.env"
SH
cat >"$headless_bin/omarchy-provision-user" <<'SH'
#!/bin/bash
printf '%s:%s\n' "${OMARCHY_THEME_HEADLESS:-}" "$*" >>"$PROVISION_LOG"
omarchy-done mark finalize-user
SH
chmod +x "$headless_bin"/*

run_headless() (
  export HEADLESS_OUT="$headless_out" PROVISION_LOG="$test_tmp/provision.log"
  export HOME="$headless_home" XDG_CONFIG_HOME="$headless_home/.config" XDG_RUNTIME_DIR="$headless_run"
  export XDG_STATE_HOME="$headless_home/.local/state"
  export OMARCHY_PATH="$ROOT" OMARCHY_DRI_DIR="$headless_dri" OMARCHY_SYS_ROOT="$headless_sys"
  export OMARCHY_VKMS_CONF="$vkms_conf" PATH="$headless_bin:$PATH"
  exec env "$@" "$ROOT/bin/omarchy-system-session" start-cloud
)

if run_headless -u AQ_DRM_DEVICES OMARCHY_CLOUD_DRM_WAIT_SECONDS=0 2>"$test_tmp/vkms-missing.log"; then
  fail "omarchy-cloud-headless must exit for a service retry when only simpledrm is available"
fi
[[ ! -e $headless_out ]] || fail "omarchy-cloud-headless must not start Hyprland on simpledrm"
grep -Fq "vkms did not become ready" "$test_tmp/vkms-missing.log" || fail "omarchy-cloud-headless must explain why it is retrying"

(
  sleep 0.2
  mkdir -p "$headless_sys/module/vkms" "$headless_sys/devices/faux/vkms" \
    "$headless_sys/class/drm/card1" "$headless_sys/class/drm/card1-Virtual-2"
  ln -s ../../devices/faux/vkms "$headless_sys/class/drm/card1/device"
  printf 'connected\n' >"$headless_sys/class/drm/card1-Virtual-2/status"
  touch "$headless_dri/card1"
) &
wait_card_pid=$!
run_headless -u AQ_DRM_DEVICES -u LIBGL_ALWAYS_SOFTWARE -u OMARCHY_TINY LC_TIME=POSIX OMARCHY_CLOUD_DRM_WAIT_SECONDS=2
wait "$wait_card_pid"
[[ $(cat "$headless_out") == "CLOUD=1 TINY=1 SW=1 DRM=$headless_dri/card1 OUT=Virtual-2" ]] ||
  fail "omarchy-cloud-headless defaults to Tiny and exports OMARCHY_CLOUD + AQ_DRM_DEVICES + OMARCHY_CLOUD_OUTPUT" "$(cat "$headless_out")"
[[ -f $headless_run/omarchy-cloud && -f $headless_run/omarchy-cloud-headless && -f $headless_run/omarchy-tiny ]] ||
  fail "omarchy-cloud-headless marks Cloud and Tiny runtime files by default"
[[ $(cat "$test_tmp/provision.log") == "1:--first-install" ]] ||
  fail "omarchy-cloud-headless runs omarchy-provision-user --first-install once" "$(cat "$test_tmp/provision.log")"
grep -qxF cloud-test-terminal "$headless_out.env" || fail "Cloud loads the saved terminal override"
grep -qxF cloud-test-editor "$headless_out.env" || fail "Cloud loads the legacy editor override"
grep -qxF C "$headless_out.env" || fail "Cloud loads the saved regional setting"
grep -qxF LC_TIME "$headless_run/omarchy-session-cleanup-vars" || fail "Cloud records the saved regional setting for cleanup"

# Opting into Full Omarchy via ~/.local/state/omarchy/cloud-full disables Tiny and runs Quickshell,
# even when uwsm/env.d exports a conflicting OMARCHY_TINY=1.
mkdir -p "$headless_home/.local/state/omarchy"
touch "$headless_home/.local/state/omarchy/cloud-full"
: >"$test_tmp/provision.log"
run_headless OMARCHY_TINY=1 LIBGL_ALWAYS_SOFTWARE=0 AQ_DRM_DEVICES="$headless_dri/card0" OMARCHY_CLOUD_DRM_WAIT_SECONDS=1
[[ $(cat "$headless_out") == "CLOUD=1 TINY= SW=0 DRM=$headless_dri/card0 OUT=" ]] ||
  fail "omarchy-cloud-headless runs Full mode when cloud-full exists even if OMARCHY_TINY=1 is set" "$(cat "$headless_out")"
[[ -f $headless_run/omarchy-cloud && -f $headless_run/omarchy-cloud-headless && ! -e $headless_run/omarchy-tiny ]] ||
  fail "omarchy-cloud-headless clears omarchy-tiny runtime marker in Full mode"
[[ ! -s $test_tmp/provision.log ]] || fail "omarchy-cloud-headless skips user finalization once marked done"
# Switching back to Tiny via ~/.local/state/omarchy/tiny overrides a conflicting OMARCHY_TINY=0.
rm -f "$headless_home/.local/state/omarchy/cloud-full"
touch "$headless_home/.local/state/omarchy/tiny"
run_headless OMARCHY_TINY=0 LIBGL_ALWAYS_SOFTWARE=0 AQ_DRM_DEVICES="$headless_dri/card0" OMARCHY_CLOUD_DRM_WAIT_SECONDS=1
[[ $(cat "$headless_out") == "CLOUD=1 TINY=1 SW=0 DRM=$headless_dri/card0 OUT=" ]] ||
  fail "omarchy-cloud-headless runs Tiny mode when state/tiny exists even if OMARCHY_TINY=0 is set" "$(cat "$headless_out")"
rm -f "$headless_home/.local/state/omarchy/tiny"
touch "$headless_run/omarchy-tiny"

# start-cloud resolves omarchy-cloud-headless from OMARCHY_PATH/bin ahead of PATH.
checkout_dir="$test_tmp/fake-checkout"
shadow_bin="$test_tmp/shadow-bin"
mkdir -p "$checkout_dir/bin" "$shadow_bin"
cat >"$checkout_dir/bin/omarchy-cloud-headless" <<'SH'
#!/bin/bash
printf 'checkout:%s\n' "$PATH" >"$HEADLESS_OUT.launcher"
SH
cat >"$shadow_bin/omarchy-cloud-headless" <<'SH'
#!/bin/bash
printf 'packaged\n' >"$HEADLESS_OUT.launcher"
SH
chmod +x "$checkout_dir/bin/omarchy-cloud-headless" "$shadow_bin/omarchy-cloud-headless"
env HEADLESS_OUT="$headless_out" HOME="$headless_home" XDG_CONFIG_HOME="$headless_home/.config" \
  XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$checkout_dir" PATH="$shadow_bin:/usr/bin:/bin" \
  "$ROOT/bin/omarchy-system-session" start-cloud
[[ $(cat "$headless_out.launcher") == checkout:"$checkout_dir/bin":* ]] ||
  fail "start-cloud must run OMARCHY_PATH/bin/omarchy-cloud-headless and prepend OMARCHY_PATH/bin to PATH" "$(cat "$headless_out.launcher")"
pass "omarchy-cloud-headless defaults to Tiny, honors state files over env overrides, resolves checkout launcher, pins DRM/output, and finalizes users once"

# Cloud background renders cloud.pam (logo in accent bands, CLOUD in foreground),
# launches via systemd --user env lookup in Cloud+Tiny, and stays off in Cloud+Full.
python3 -I - "$ROOT/bin/omarchy-theme-set-cloud" "$ROOT/default/hypr/cloud.pam" <<'PY' || fail "Cloud's background renders cloud.pam in theme colors"
import importlib.machinery, importlib.util, subprocess, sys

loader = importlib.machinery.SourceFileLoader("cloud_bg", sys.argv[1])
spec = importlib.util.spec_from_loader(loader.name, loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

header, _, pixels = mod.render(sys.argv[2], "#7aa2f7", "#1a1b26", "#c0caf5").partition(b"ENDHDR\n")
fields = dict(line.split(None, 1) for line in header.decode().splitlines()[1:] if " " in line)
w, h = int(fields["WIDTH"]), int(fields["HEIGHT"])
assert fields["DEPTH"] == "3" and len(pixels) == w * h * 3
bg = bytes.fromhex("1a1b26")
fg = bytes.fromhex("c0caf5")
bands = [bytes.fromhex(c.lstrip("#")) for c in subprocess.check_output(["omarchy-theme-logo-colors", "#7aa2f7"], text=True).split()]
assert pixels[:3] == bg, "corner should be theme background"
assert any(pixels[i:i+3] == bands[0] for i in range(0, w * 50 * 3, 3)), "top of logo should use top accent band"
assert any(pixels[i:i+3] == fg for i in range(w * 340 * 3, len(pixels), 3)), "CLOUD label should use foreground"
PY

bg_bin="$test_tmp/bg-bin"
bg_out="$test_tmp/bg-out"
mkdir -p "$bg_bin" "$headless_home/.local/state/omarchy/current/theme"
printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#c0caf5"\n' \
  >"$headless_home/.local/state/omarchy/current/theme/colors.toml"
cat >"$bg_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "${MOCK_SYSTEMCTL_ENV:-}"
SH
cat >"$bg_bin/pgrep" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$bg_bin/systemd-run" <<'SH'
#!/bin/bash
printf 'WAYLAND=%s ARGS=%s\n' "${WAYLAND_DISPLAY:-}" "$*" >"$BG_OUT"
SH
chmod +x "$bg_bin"/*

# In Cloud+Full (no omarchy-tiny marker), omarchy-theme-set-cloud does nothing so Quickshell owns the wallpaper.
rm -f "$headless_run/omarchy-tiny"
BG_OUT="$bg_out" MOCK_SYSTEMCTL_ENV="WAYLAND_DISPLAY=wayland-1" env -u OMARCHY_CLOUD -u OMARCHY_TINY -u WAYLAND_DISPLAY \
  HOME="$headless_home" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" \
  PATH="$bg_bin:$PATH" "$ROOT/bin/omarchy-theme-set-cloud"
[[ ! -e $bg_out ]] || fail "omarchy-theme-set-cloud must not run in Cloud+Full mode"

# In Cloud+Tiny, omarchy-theme-set-cloud resolves WAYLAND_DISPLAY and launches the CLOUD background.
touch "$headless_run/omarchy-tiny"
BG_OUT="$bg_out" OMARCHY_TINY=1 HOME="$headless_home" XDG_RUNTIME_DIR="$headless_run" \
  PATH="$bg_bin:$PATH" "$ROOT/bin/omarchy-theme-set-tiny"
[[ ! -e $headless_home/.cache/omarchy/tiny-background.pam ]] || fail "Tiny leaves the Cloud background alone"
BG_OUT="$bg_out" MOCK_SYSTEMCTL_ENV="" env -u OMARCHY_CLOUD -u OMARCHY_TINY -u WAYLAND_DISPLAY \
  HOME="$headless_home" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" \
  PATH="$bg_bin:$PATH" "$ROOT/bin/omarchy-theme-set-cloud"
[[ ! -e $bg_out ]] || fail "omarchy-theme-set-cloud skips launching without WAYLAND_DISPLAY"

BG_OUT="$bg_out" MOCK_SYSTEMCTL_ENV="WAYLAND_DISPLAY=wayland-1" env -u OMARCHY_CLOUD -u OMARCHY_TINY -u WAYLAND_DISPLAY \
  HOME="$headless_home" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" \
  PATH="$bg_bin:$PATH" "$ROOT/bin/omarchy-theme-set-cloud"
for _ in {1..20}; do
  [[ -s $bg_out ]] && break
  sleep 0.05
done
[[ $(cat "$bg_out" 2>/dev/null) == *"WAYLAND=wayland-1"* && $(cat "$bg_out" 2>/dev/null) == *"cloud-background.pam"* ]] ||
  fail "omarchy-theme-set-cloud discovers WAYLAND_DISPLAY via systemd --user and launches cloud background" "$(cat "$bg_out" 2>/dev/null)"
pass "omarchy-theme-set-cloud renders cloud.pam in Cloud+Tiny and stays off in Cloud+Full"

# Cloud+Tiny drops notifications and skips shell restart; lock is a no-op on Cloud;
# session stop and omarchy-system-tiny on/off restart omarchy-cloud-headless.service live.
session_bin="$test_tmp/session-bin"
session_log="$test_tmp/session.log"
mkdir -p "$session_bin"
for cmd in busctl omarchy-shell omarchy-system systemctl; do
  printf '#!/bin/bash\necho "%s $*" >>"$SESSION_LOG"\n' "$cmd" >"$session_bin/$cmd"
done
chmod +x "$session_bin"/*
: >"$session_log"
SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" PATH="$session_bin:$PATH" \
  "$ROOT/bin/omarchy-notification-send" "Title" "Body"
! SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" PATH="$session_bin:$PATH" \
  "$ROOT/bin/omarchy-notification-wait" 1 || fail "omarchy-notification-wait fails immediately in Cloud+Tiny"
SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" PATH="$session_bin:$PATH" \
  "$ROOT/bin/omarchy-restart-shell"
SESSION_LOG="$session_log" OMARCHY_CLOUD=1 PATH="$session_bin:$PATH" \
  "$ROOT/bin/omarchy-system-lock"
! grep -Eq '^(busctl|omarchy-shell|omarchy-system) ' "$session_log" ||
  fail "Cloud+Tiny drops notifications, skips shell restart, and makes lock a no-op" "$(cat "$session_log")"

SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" PATH="$session_bin:$PATH" \
  "$ROOT/bin/omarchy-system-session" stop
grep -qx "systemctl --user restart omarchy-cloud-headless.service" "$session_log" ||
  fail "omarchy-system-session stop restarts omarchy-cloud-headless.service in Cloud" "$(cat "$session_log")"

# omarchy-system-tiny off/on switches Cloud live between Tiny and Full (Quickshell).
: >"$session_log"
tiny_status=$(HOME="$headless_home" XDG_STATE_HOME="$headless_home/.local/state" XDG_RUNTIME_DIR="$headless_run" \
  OMARCHY_CLOUD_PROFILE="$test_tmp/no-profile" "$ROOT/bin/omarchy-system-tiny" status)
grep -Fq "This session is Tiny" <<<"$tiny_status" && grep -Fq "Every login is Tiny until: omarchy system tiny off" <<<"$tiny_status" ||
  fail "omarchy-system-tiny status reports Cloud Tiny default" "$tiny_status"

SESSION_LOG="$session_log" HOME="$headless_home" XDG_STATE_HOME="$headless_home/.local/state" XDG_RUNTIME_DIR="$headless_run" \
  PATH="$session_bin:$PATH" "$ROOT/bin/omarchy-system-tiny" off
[[ -f $headless_home/.local/state/omarchy/cloud-full && ! -e $headless_run/omarchy-tiny ]] ||
  fail "omarchy-system-tiny off arms cloud-full and clears runtime marker on Cloud"
grep -qx "systemctl --user restart omarchy-cloud-headless.service" "$session_log" ||
  fail "omarchy-system-tiny off restarts omarchy-cloud-headless.service live" "$(cat "$session_log")"

: >"$session_log"
SESSION_LOG="$session_log" HOME="$headless_home" XDG_STATE_HOME="$headless_home/.local/state" XDG_RUNTIME_DIR="$headless_run" \
  PATH="$session_bin:$PATH" "$ROOT/bin/omarchy-system-tiny" on
[[ ! -e $headless_home/.local/state/omarchy/cloud-full && -f $headless_home/.local/state/omarchy/tiny ]] ||
  fail "omarchy-system-tiny on clears cloud-full and arms tiny on Cloud"
grep -qx "systemctl --user restart omarchy-cloud-headless.service" "$session_log" ||
  fail "omarchy-system-tiny on restarts omarchy-cloud-headless.service live" "$(cat "$session_log")"

# When headless is stopped on a Cloud VM (profile=cloud, no runtime marker), tiny on/off must never reboot the VM.
stopped_run="$test_tmp/stopped-run"
cloud_prof="$test_tmp/cloud-profile"
mkdir -p "$stopped_run"
printf 'cloud\n' >"$cloud_prof"
: >"$session_log"
SESSION_LOG="$session_log" HOME="$headless_home" XDG_STATE_HOME="$headless_home/.local/state" XDG_RUNTIME_DIR="$stopped_run" \
  OMARCHY_CLOUD_PROFILE="$cloud_prof" PATH="$session_bin:$PATH" "$ROOT/bin/omarchy-system-tiny" on
SESSION_LOG="$session_log" HOME="$headless_home" XDG_STATE_HOME="$headless_home/.local/state" XDG_RUNTIME_DIR="$stopped_run" \
  OMARCHY_CLOUD_PROFILE="$cloud_prof" PATH="$session_bin:$PATH" "$ROOT/bin/omarchy-system-tiny" off
! grep -q 'omarchy-system reboot' "$session_log" ||
  fail "omarchy-system-tiny on/off must not reboot a Cloud VM when headless service is stopped" "$(cat "$session_log")"
pass "Cloud Tiny/Full switching, notifications, lock, and logout restart work cleanly"
