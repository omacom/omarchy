#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# default/hypr/cloud.lua disables shell shortcuts, Xwayland, animations,
# startup hold, autostart, and powerprofiles-monitor, applies 1080p scale-1 for
# OMARCHY_CLOUD_OUTPUT (including Virtual-2), and launches omarchy-theme-set-cloud.
run_cloud_lua() {
  OMARCHY_CLOUD=$1 OMARCHY_CLOUD_OUTPUT=$2 OMARCHY_TINY=0 \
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
local has_bg, has_status, has_pp = false, false, false
for cmd in pairs(ran) do
  if cmd == "omarchy-theme-set-cloud" then has_bg = true end
  if cmd:find("omarchy-tiny-status", 1, true) then has_status = true end
  if cmd:find("omarchy-powerprofiles-monitor", 1, true) then has_pp = true end
end
local xwayland, startup_hold = nil, nil
for _, c in ipairs(configs) do
  if c.xwayland and c.xwayland.enabled ~= nil then xwayland = c.xwayland.enabled end
  if c.misc and c.misc.startup_hold_layer ~= nil then startup_hold = c.misc.startup_hold_layer end
end

if os.getenv("OMARCHY_CLOUD") == "1" then
  assert(o.cloud() and not o.mega(), "Cloud must be excluded from full Omarchy")
  assert(output and output.mode == "1920x1080@60" and output.scale == 1 and output.position == "0x0",
    "Cloud must configure the selected output at 1080p scale 1")
  assert(envs.GDK_SCALE == "1", "Cloud apps must use GDK scale 1")
  assert(has_bg and has_status, "Cloud must launch its background and status bar")
  assert(not has_pp, "Cloud must skip powerprofiles monitoring")
  assert(xwayland == false and startup_hold == "", "Cloud must disable Xwayland and startup hold")
  assert(not o.shell_shortcuts and not o.dictation_installed(), "Cloud must skip shell shortcuts and dictation")
else
  assert(not o.cloud() and o.mega(), "Cloud must be opt-in")
  assert(not output, "Desktop must ignore the Cloud output hint")
  assert(not has_bg and not has_status, "Desktop must skip Cloud autostart")
  assert(xwayland ~= false and startup_hold ~= "", "Cloud must leave desktop Xwayland and startup hold alone")
  assert(o.shell_shortcuts and o.dictation_installed(), "Cloud guards must leave desktop features enabled")
end
LUA
}

mkdir -p "$test_tmp/home/.config/omarchy/defaults"
printf 'sh\n' >"$test_tmp/home/.config/omarchy/defaults/dictation"

run_cloud_lua 1 Virtual-2 || fail "Cloud Hyprland config applies the headless desktop settings"
run_cloud_lua 0 Virtual-2 || fail "Desktop Hyprland config leaves Cloud settings off"
pass "Cloud Hyprland config is standalone, sets o.mega() properly, and leaves desktop untouched"

# bin/omarchy-mega succeeds only on full Omarchy (neither Tiny nor Cloud via env or markers).
mega_run="$test_tmp/mega-run"
mkdir -p "$mega_run"
env -u OMARCHY_TINY -u OMARCHY_CLOUD XDG_RUNTIME_DIR="$mega_run" "$ROOT/bin/omarchy-mega" ||
  fail "omarchy-mega succeeds on full Omarchy"
! env -u OMARCHY_CLOUD OMARCHY_TINY=1 XDG_RUNTIME_DIR="$mega_run" "$ROOT/bin/omarchy-mega" ||
  fail "omarchy-mega fails when OMARCHY_TINY=1"
! env -u OMARCHY_TINY OMARCHY_CLOUD=1 XDG_RUNTIME_DIR="$mega_run" "$ROOT/bin/omarchy-mega" ||
  fail "omarchy-mega fails when OMARCHY_CLOUD=1"
touch "$mega_run/omarchy-tiny"
! env -u OMARCHY_TINY -u OMARCHY_CLOUD XDG_RUNTIME_DIR="$mega_run" "$ROOT/bin/omarchy-mega" ||
  fail "omarchy-mega fails when omarchy-tiny runtime marker exists"
rm -f "$mega_run/omarchy-tiny"
touch "$mega_run/omarchy-cloud"
! env -u OMARCHY_TINY -u OMARCHY_CLOUD XDG_RUNTIME_DIR="$mega_run" "$ROOT/bin/omarchy-mega" ||
  fail "omarchy-mega fails when omarchy-cloud runtime marker exists"
pass "omarchy-mega checks both Tiny/Cloud env vars and runtime markers"

# bin/omarchy-cloud-headless waits for vkms over simpledrm, pins AQ_DRM_DEVICES
# and OMARCHY_CLOUD_OUTPUT, runs omarchy-provision-user --first-install once,
# and respects explicit GPU/DRM overrides.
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
  export OMARCHY_PATH="$ROOT" OMARCHY_DRI_DIR="$headless_dri" OMARCHY_SYS_ROOT="$headless_sys"
  export OMARCHY_VKMS_CONF="$vkms_conf" PATH="$headless_bin:$ROOT/bin:$PATH"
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
[[ $(cat "$headless_out") == "CLOUD=1 TINY= SW=1 DRM=$headless_dri/card1 OUT=Virtual-2" ]] ||
  fail "omarchy-cloud-headless waits for vkms over simpledrm and exports OMARCHY_CLOUD + AQ_DRM_DEVICES + OMARCHY_CLOUD_OUTPUT" "$(cat "$headless_out")"
[[ -f $headless_run/omarchy-cloud && -f $headless_run/omarchy-cloud-headless && ! -e $headless_run/omarchy-tiny ]] ||
  fail "omarchy-cloud-headless marks Cloud runtime files without touching Tiny markers"
[[ $(cat "$test_tmp/provision.log") == "1:--first-install" ]] ||
  fail "omarchy-cloud-headless runs omarchy-provision-user --first-install once" "$(cat "$test_tmp/provision.log")"
grep -qxF cloud-test-terminal "$headless_out.env" || fail "Cloud loads the saved terminal override"
grep -qxF cloud-test-editor "$headless_out.env" || fail "Cloud loads the legacy editor override"
grep -qxF C "$headless_out.env" || fail "Cloud loads the saved regional setting"
grep -qxF LC_TIME "$headless_run/omarchy-session-cleanup-vars" || fail "Cloud records the saved regional setting for cleanup"

: >"$test_tmp/provision.log"
run_headless -u OMARCHY_TINY LIBGL_ALWAYS_SOFTWARE=0 AQ_DRM_DEVICES="$headless_dri/card0" OMARCHY_CLOUD_DRM_WAIT_SECONDS=1
[[ $(cat "$headless_out") == "CLOUD=1 TINY= SW=0 DRM=$headless_dri/card0 OUT=" ]] ||
  fail "omarchy-cloud-headless respects explicit GPU/DRM overrides" "$(cat "$headless_out")"
[[ ! -s $test_tmp/provision.log ]] || fail "omarchy-cloud-headless skips user finalization once marked done"
pass "omarchy-cloud-headless waits for vkms, pins DRM/output, and finalizes new users once"

# Cloud background renders cloud.pam (logo in accent bands, CLOUD in foreground)
# and launches via systemd --user env lookup when called outside Hyprland.
PATH="$ROOT/bin:$PATH" python3 -I - "$ROOT/bin/omarchy-theme-set-cloud" "$ROOT/default/hypr/cloud.pam" <<'PY' || fail "Cloud's background renders cloud.pam in theme colors"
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

BG_OUT="$bg_out" MOCK_SYSTEMCTL_ENV="" env -u OMARCHY_CLOUD -u WAYLAND_DISPLAY \
  HOME="$headless_home" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" \
  PATH="$bg_bin:$ROOT/bin:/usr/bin:/bin" "$ROOT/bin/omarchy-theme-set-cloud"
[[ ! -e $bg_out ]] || fail "omarchy-theme-set-cloud skips launching without WAYLAND_DISPLAY"

BG_OUT="$bg_out" MOCK_SYSTEMCTL_ENV="WAYLAND_DISPLAY=wayland-1" env -u OMARCHY_CLOUD -u WAYLAND_DISPLAY \
  HOME="$headless_home" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" \
  PATH="$bg_bin:$ROOT/bin:/usr/bin:/bin" "$ROOT/bin/omarchy-theme-set-cloud"
for _ in {1..20}; do
  [[ -s $bg_out ]] && break
  sleep 0.05
done
[[ $(cat "$bg_out" 2>/dev/null) == *"WAYLAND=wayland-1"* && $(cat "$bg_out" 2>/dev/null) == *"cloud-background.pam"* ]] ||
  fail "omarchy-theme-set-cloud discovers WAYLAND_DISPLAY via systemd --user and launches cloud background" "$(cat "$bg_out" 2>/dev/null)"
pass "omarchy-theme-set-cloud renders cloud.pam and resolves WAYLAND_DISPLAY on headless sessions"

# Cloud drops notifications quietly, skips shell restarts, makes lock a no-op,
# and restarts omarchy-cloud-headless.service on session stop.
session_bin="$test_tmp/session-bin"
session_log="$test_tmp/session.log"
mkdir -p "$session_bin"
for cmd in busctl omarchy-shell omarchy-system systemctl; do
  printf '#!/bin/bash\necho "%s $*" >>"$SESSION_LOG"\n' "$cmd" >"$session_bin/$cmd"
done
chmod +x "$session_bin"/*
: >"$session_log"
SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" PATH="$session_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-notification-send" "Title" "Body"
! SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" PATH="$session_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-notification-wait" 1 || fail "omarchy-notification-wait fails immediately in Cloud"
SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" OMARCHY_PATH="$ROOT" PATH="$session_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-restart-shell"
SESSION_LOG="$session_log" OMARCHY_CLOUD=1 PATH="$session_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-system-lock"
! grep -Eq '^(busctl|omarchy-shell|omarchy-system) ' "$session_log" ||
  fail "Cloud drops notifications, skips shell restart, and makes lock a no-op" "$(cat "$session_log")"

SESSION_LOG="$session_log" XDG_RUNTIME_DIR="$headless_run" PATH="$session_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-system-session" stop
grep -qx "systemctl --user restart omarchy-cloud-headless.service" "$session_log" ||
  fail "omarchy-system-session stop restarts omarchy-cloud-headless.service in Cloud" "$(cat "$session_log")"
pass "Cloud drops notifications, skips shell restart, treats lock as no-op, and restarts on logout"
