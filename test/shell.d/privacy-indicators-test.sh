#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# 1. PrivacyModel.js unit tests (Node)
run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/services/privacy/PrivacyModel.js')

assertEqual(model.parseSnapshot(''), null, 'empty privacy snapshot parses as null')
assertEqual(model.parseSnapshot('{broken'), null, 'malformed privacy JSON fails closed')
assertEqual(model.parseSnapshot('{"camera":true}'), null, 'incomplete privacy snapshot is rejected')

const parsed = model.parseSnapshot(JSON.stringify({
  camera: true,
  microphone: false,
  gps: true,
  cameraUsers: ['ffmpeg', 'ffmpeg', ' '],
  microphoneUsers: [],
  gpsUsers: ['geoclue'],
  cameraBlocked: false,
  microphoneBlocked: true
}))
assertDeepEqual(parsed, {
  camera: true,
  microphone: false,
  gps: true,
  cameraUsers: ['ffmpeg'],
  micUsers: [],
  gpsUsers: ['geoclue'],
  cameraBlocked: false,
  micBlocked: true
}, 'valid privacy snapshot is normalized and deduped')

// Unbound PipeWire nodes must never have properties accessed (Quickshell PwNode guard).
const unboundMic = {
  isStream: true,
  isSink: false,
  ready: false,
  audio: { muted: false },
  name: 'discord-mic',
  nickname: 'Discord',
  get properties() { throw new Error('must not read properties before node.ready') }
}
const mutedMic = {
  isStream: true,
  isSink: false,
  ready: true,
  audio: { muted: true },
  name: 'muted-app',
  properties: { 'media.class': 'Stream/Input/Audio', 'application.name': 'MutedApp' }
}
const levelMeter = {
  isStream: true,
  isSink: false,
  ready: true,
  audio: { muted: false },
  name: 'omarchy-level-meter',
  properties: { 'media.class': 'Stream/Input/Audio', 'application.name': 'quickshell' }
}
const hiddenPlatform = {
  isStream: true,
  isSink: false,
  ready: true,
  audio: { muted: false },
  name: 'platform-dsp-capture',
  properties: { 'media.class': 'Stream/Input/Audio', 'application.name': 'dsp' }
}
const playbackStream = {
  isStream: true,
  isSink: true,
  ready: true,
  audio: { muted: false },
  name: 'music-player',
  properties: { 'media.class': 'Stream/Output/Audio', 'application.name': 'Music' }
}
const videoCapture = {
  isStream: true,
  isSink: false,
  ready: true,
  name: 'firefox-cam',
  properties: {
    'media.class': 'Stream/Input/Video',
    'pipewire.access.portal.app_id': 'org.mozilla.firefox',
    'application.name': 'Firefox'
  }
}

const pw = model.pipewireCaptureState(
  [unboundMic, mutedMic, levelMeter, hiddenPlatform, playbackStream, videoCapture],
  ['discord-mic', 'muted-app', 'omarchy-level-meter', 'platform-dsp-capture', 'music-player', 'firefox-cam'],
  name => name === 'omarchy-level-meter',
  name => name === 'platform-dsp-capture'
)
assertDeepEqual(pw, {
  cameraActive: true,
  micActive: true,
  cameraUsers: ['org.mozilla.firefox'],
  micUsers: ['Discord']
}, 'PipeWire capture state filters muted, playback, level-meter, and platform-hidden streams without touching unbound properties')

const combined = model.combineState(parsed, pw)
assertDeepEqual(combined, {
  cameraActive: true,
  micActive: true,
  gpsActive: true,
  cameraBlocked: false,
  micBlocked: true,
  cameraUsers: ['ffmpeg', 'org.mozilla.firefox'],
  micUsers: ['Discord'],
  gpsUsers: ['geoclue']
}, 'combineState merges monitor and PipeWire capture users cleanly')
JS

# 2. WirePlumber Lua policy behavioral test
WP_LUA="$ROOT/etc/wireplumber/scripts/omarchy/60-omarchy-privacy-kill.lua"
WP_CONF="$ROOT/etc/wireplumber/wireplumber.conf.d/60-omarchy-privacy-kill.conf"
[[ -f $WP_LUA && -f $WP_CONF ]] || fail "WirePlumber privacy policy script and config exist"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

lua_bin=$(command -v lua || command -v lua5.4 || command -v luajit || true)
if [[ -n $lua_bin ]]; then
  cat >"$work/test_wp_privacy.lua" <<'LUA'
local script_path = assert(arg[1], "missing script path")

Perm = { NONE = 0, RX = 1, ALL = 7 }

local registered_hooks = {}
local plugins = {}
local pm_updates = 0
local rescans = 0

local mock_clients = {}
local mock_nodes = {}
local mock_links = {}

local function make_obj_manager(kind)
  local handlers = {}
  local om = { kind = kind }
  function om:activate() self.active = true end
  function om:connect(sig, fn) handlers[sig] = fn end
  function om:emit(sig, obj)
    if handlers[sig] then handlers[sig](self, obj) end
  end
  function om:lookup(constraint_list)
    local target_id = nil
    for _, c in ipairs(constraint_list or {}) do
      if c.key == "bound-id" then target_id = c.value end
    end
    local pool = (self.kind == "client") and mock_clients or mock_nodes
    for _, obj in ipairs(pool) do
      if tonumber(obj["bound-id"]) == tonumber(target_id) then return obj end
    end
    return nil
  end
  function om:iterate()
    local i = 0
    local list = (self.kind == "link") and mock_links or mock_nodes
    return function()
      i = i + 1
      return list[i]
    end
  end
  return om
end

local created_oms = {}
function ObjectManager(interest)
  local first = interest and (interest[1] or interest)
  local om = make_obj_manager(first and first.type or "node")
  created_oms[om.kind] = om
  return om
end

function Interest(t) return t end
function EventInterest(t) return t end
function Constraint(t) return { key = t[1], op = t[2], value = t[3], type = t.type } end

function PermissionManager()
  local pm = { default = nil, matches = {} }
  function pm:set_default_permissions(p) self.default = p end
  function pm:add_interest_match(fn, interest) table.insert(self.matches, { fn = fn, interest = interest }) end
  function pm:update_permissions() pm_updates = pm_updates + 1 end
  return pm
end

function SimpleEventHook(spec)
  return {
    register = function() registered_hooks[spec.name] = spec end,
  }
end

Log = {
  open_topic = function()
    return {
      info = function() end,
      notice = function() end,
      warning = function() end,
    }
  end,
}

local pps_store = {}
local pps_changed_cb = nil
plugins["portal-permissionstore"] = {
  call = function(_, method, tbl, id)
    assert(method == "lookup")
    return pps_store[tbl .. "/" .. id]
  end,
  connect = function(_, sig, fn)
    if sig == "changed" then pps_changed_cb = fn end
  end,
}
plugins["standard-event-source"] = {
  call = function(_, method, what)
    if method == "schedule-rescan" and what == "linking" then rescans = rescans + 1 end
  end,
}

Plugin = {
  find = function(name) return plugins[name] end,
}

package.preload["common-utils"] = function()
  return {
    get_client_access = function(props) return props and props["pipewire.access"] or "unrestricted" end,
  }
end

local policy = assert(dofile(script_path))

local client_app = { ["bound-id"] = 10, properties = { ["application.process.binary"] = "firefox", ["object.serial"] = "100" } }
local client_wp  = { ["bound-id"] = 20, properties = { ["application.process.binary"] = "wireplumber", ["object.serial"] = "200" } }
local client_pw  = { ["bound-id"] = 21, properties = { ["application.process.binary"] = "pipewire", ["object.serial"] = "201" } }
table.insert(mock_clients, client_app)
table.insert(mock_clients, client_wp)
table.insert(mock_clients, client_pw)

local mic_node = {
  ["bound-id"] = 30,
  properties = { ["media.class"] = "Audio/Source", ["node.name"] = "alsa_input.mic", ["client.id"] = "20" },
}
local cam_node = {
  ["bound-id"] = 31,
  properties = { ["media.class"] = "Video/Source", ["media.role"] = "Camera", ["device.api"] = "libcamera", ["node.name"] = "libcamera_input.front", ["client.id"] = "20" },
}
local app_mic_stream = {
  ["bound-id"] = 40,
  properties = { ["media.class"] = "Stream/Input/Audio", ["node.name"] = "firefox.rec", ["client.id"] = "10" },
}
local app_cam_stream = {
  ["bound-id"] = 41,
  properties = { ["media.class"] = "Stream/Input/Video", ["node.name"] = "firefox.cam", ["client.id"] = "10" },
}
local wp_mic_stream = {
  ["bound-id"] = 42,
  properties = { ["media.class"] = "Stream/Input/Audio", ["node.name"] = "wp.loopback", ["client.id"] = "20" },
}
table.insert(mock_nodes, mic_node)
table.insert(mock_nodes, cam_node)
table.insert(mock_nodes, app_mic_stream)
table.insert(mock_nodes, app_cam_stream)
table.insert(mock_nodes, wp_mic_stream)

local function make_link(out_id, in_id)
  return {
    destroyed = false,
    properties = { ["link.output.node"] = tostring(out_id), ["link.input.node"] = tostring(in_id) },
    request_destroy = function(self) self.destroyed = true end,
  }
end

local link_app_mic = make_link(30, 40)
local link_app_cam = make_link(31, 41)
local link_wp_mic  = make_link(30, 42)
table.insert(mock_links, link_app_mic)
table.insert(mock_links, link_app_cam)
table.insert(mock_links, link_wp_mic)

assert(not policy.blocked("microphone"))
assert(not policy.blocked("camera"))
assert(policy.exempt(client_wp) and policy.exempt(client_pw))
assert(not policy.exempt(client_app))
assert(policy.is_mic("Audio/Source") and policy.is_mic("Audio/Duplex"))
assert(policy.is_camera("Video/Source", "Camera", "v4l2") and policy.is_camera("Video/Source", nil, "libcamera"))
assert(not policy.privacy_target_refused(app_mic_stream, mic_node))
assert(not policy.privacy_target_refused(app_cam_stream, cam_node))
assert(policy.privacy_node_perm(client_app, { class = "Audio/Source" }, Perm.ALL) == Perm.ALL)

assert(pps_changed_cb ~= nil)
pps_changed_cb(nil, "omarchy-privacy", "microphone", false, { all = { "blocked" } })
assert(policy.blocked("microphone") and not policy.blocked("camera"))
assert(policy.privacy_node_perm(client_app, { class = "Audio/Source" }, Perm.ALL) == Perm.NONE)
assert(policy.privacy_node_perm(client_app, { class = "Video/Source", role = "Camera" }, Perm.ALL) == Perm.ALL)
assert(policy.privacy_target_refused(app_mic_stream, mic_node))
assert(not policy.privacy_target_refused(wp_mic_stream, mic_node))
assert(not policy.privacy_target_refused(app_cam_stream, cam_node))
assert(link_app_mic.destroyed and not link_app_cam.destroyed and not link_wp_mic.destroyed)
assert(pm_updates >= 2 and rescans >= 1)

pps_changed_cb(nil, "omarchy-privacy", "camera", false, { all = { "blocked" } })
assert(policy.blocked("camera"))
assert(policy.privacy_node_perm(client_app, { class = "Video/Source", role = "Camera", api = "libcamera" }, Perm.ALL) == Perm.NONE)
assert(policy.privacy_target_refused(app_cam_stream, cam_node))
assert(link_app_cam.destroyed)

local late_link = make_link(31, 41)
created_oms["link"]:emit("object-added", late_link)
assert(late_link.destroyed)

pps_changed_cb(nil, "omarchy-privacy", "microphone", false, { all = { "allowed" } })
pps_changed_cb(nil, "omarchy-privacy", "camera", true, {})
assert(not policy.blocked("microphone") and not policy.blocked("camera"))
assert(not policy.privacy_target_refused(app_mic_stream, mic_node))
assert(not policy.privacy_target_refused(app_cam_stream, cam_node))
assert(registered_hooks["client/find-omarchy-privacy-access"] ~= nil)
assert(registered_hooks["linking/omarchy-privacy-target"] ~= nil)
LUA
  "$lua_bin" "$work/test_wp_privacy.lua" "$WP_LUA" || fail "WirePlumber 60-omarchy-privacy-kill.lua policy checks pass"
  pass "WirePlumber 60-omarchy-privacy-kill.lua enforces camera and microphone kills"
else
  skip "lua not installed; skipping WirePlumber Lua policy test"
fi

# 3. bin/omarchy-privacy CLI, /proc, PipeWire, GeoClue2, and PermissionStore tests
require_command python3
HELPER="$ROOT/bin/omarchy-privacy"
python3 -m py_compile "$HELPER" || fail "omarchy-privacy has valid Python syntax"
pass "omarchy-privacy has valid Python syntax"

python3 - "$HELPER" "$work" <<'PY'
import json
import os
from pathlib import Path
import shutil
import stat
import subprocess
import sys

helper = Path(sys.argv[1])
work = Path(sys.argv[2])

dev_root = work / "dev"
(dev_root / "snd").mkdir(parents=True)
(dev_root / "video0").touch()
(dev_root / "snd" / "pcmC0D0c").touch()

proc_root = work / "proc"
state_dir = work / "state"
runtime_file = work / "runtime" / "omarchy-privacy.json"

mock_bin = work / "bin"
mock_bin.mkdir()
call_log = work / "calls.log"
pw_call_log = work / "pw-calls.log"
pw_json_file = work / "pw-dump.json"
geoclue_file = work / "geoclue.out"

def write_exec(path: Path, body: str) -> None:
    path.write_text(body, encoding="utf-8")
    path.chmod(0o755)

write_exec(mock_bin / "pw-dump", f"#!/bin/sh\necho pw >> '{pw_call_log}'\ncat '{pw_json_file}'\n")
write_exec(mock_bin / "geoclue-mock", f"#!/bin/sh\ncat '{geoclue_file}'\n")
write_exec(mock_bin / "perm-store-mock", f"#!/bin/sh\necho \"perm $*\" >> '{call_log}'\n")
write_exec(mock_bin / "wpctl-mock", f"#!/bin/sh\necho \"wpctl $*\" >> '{call_log}'\n")
write_exec(
    mock_bin / "gdbus-monitor-mock",
    "#!/bin/sh\n"
    "printf \"/org/freedesktop/GeoClue2/Manager: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.GeoClue2.Manager', {'InUse': <true>}, @as [])\\n\"\n"
    "printf \"/org/freedesktop/GeoClue2/Manager: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.GeoClue2.Manager', {'InUse': <false>}, @as [])\\n\"\n",
)

def make_proc_holder(pid: int, comm: str, target: Path) -> None:
    pdir = proc_root / str(pid)
    (pdir / "fd").mkdir(parents=True, exist_ok=True)
    (pdir / "comm").write_text(comm + "\n", encoding="utf-8")
    link = pdir / "fd" / "3"
    if link.exists() or link.is_symlink():
        link.unlink()
    link.symlink_to(target)

def clear_proc() -> None:
    if proc_root.exists():
        shutil.rmtree(proc_root)
    proc_root.mkdir()

def run_cli(*args: str, parse_json: bool = True, check: bool = True):
    cmd = [
        sys.executable, str(helper), *args,
        "--no-notify",
        "--dev-root", str(dev_root),
        "--proc-root", str(proc_root),
        "--state-dir", str(state_dir),
        "--runtime-file", str(runtime_file),
        "--pw-dump-cmd", str(mock_bin / "pw-dump"),
        "--geoclue-cmd", str(mock_bin / "geoclue-mock"),
        "--permission-store-cmd", str(mock_bin / "perm-store-mock"),
        "--wpctl-cmd", str(mock_bin / "wpctl-mock"),
    ]
    proc = subprocess.run(cmd, capture_output=True, text=True, check=check)
    if parse_json:
        return json.loads(proc.stdout.strip())
    return proc

# Case A: Idle wireplumber holding /dev/video0 does not falsely light camera.
clear_proc()
make_proc_holder(1001, "wireplumber", dev_root / "video0")
pw_json_file.write_text("[]", encoding="utf-8")
geoclue_file.write_text("b false\n", encoding="utf-8")

snap = run_cli("status", "--json")
assert snap["camera"] is False, snap
assert snap["microphone"] is False, snap
assert snap["gps"] is False, snap
assert runtime_file.is_file()
assert stat.S_IMODE(runtime_file.stat().st_mode) == 0o600

# Case B: Direct V4L2 app + PipeWire running mic stream + GeoClue2 InUse.
make_proc_holder(2002, "ffmpeg", dev_root / "video0")
pw_json_file.write_text(json.dumps([
    {
        "type": "PipeWire:Interface:Node",
        "info": {
            "state": "running",
            "props": {"media.class": "Stream/Input/Audio", "application.name": "VoiceRecorder"},
        },
    },
    {
        "type": "PipeWire:Interface:Node",
        "info": {
            "state": "suspended",
            "props": {"media.class": "Stream/Input/Audio", "application.name": "IdleApp"},
        },
    },
]), encoding="utf-8")
geoclue_file.write_text("b true\n", encoding="utf-8")

snap = run_cli("status", "--json")
assert snap["camera"] is True and snap["cameraUsers"] == ["ffmpeg"], snap
assert snap["microphone"] is True and snap["microphoneUsers"] == ["VoiceRecorder"], snap
assert snap["gps"] is True and snap["gpsUsers"] == ["geoclue"], snap

human = run_cli("status", parse_json=False).stdout
assert "camera: active (ffmpeg)" in human, human
assert "microphone: active (VoiceRecorder)" in human, human
assert "location: active (geoclue)" in human, human

# Case C: --no-pipewire never spawns pw-dump.
if pw_call_log.exists():
    pw_call_log.unlink()
snap_nopw = run_cli("status", "--json", "--no-pipewire")
assert not pw_call_log.exists(), "status --no-pipewire must not invoke pw-dump"
assert snap_nopw["camera"] is True and snap_nopw["microphone"] is False, snap_nopw

# Case D: block / allow / toggle / sync persist 0600 JSON + call PermissionStore + wpctl.
snap = run_cli("block", "microphone", "--json")
assert snap["microphoneBlocked"] is True and snap["cameraBlocked"] is False, snap
kill_file = state_dir / "kill.json"
assert kill_file.is_file()
assert stat.S_IMODE(kill_file.stat().st_mode) == 0o600

snap = run_cli("block", "camera", "--json")
assert snap["cameraBlocked"] is True and snap["microphoneBlocked"] is True, snap

snap = run_cli("toggle", "microphone", "--json")
assert snap["microphoneBlocked"] is False and snap["cameraBlocked"] is True, snap

snap = run_cli("allow", "camera", "--json")
assert snap["cameraBlocked"] is False and snap["microphoneBlocked"] is False, snap

calls = call_log.read_text(encoding="utf-8").splitlines()
assert "perm omarchy-privacy microphone all blocked" in calls, calls
assert "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 1" in calls, calls
assert "perm omarchy-privacy camera all blocked" in calls, calls
assert "perm omarchy-privacy microphone all allowed" in calls, calls
assert "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 0" in calls, calls
assert "perm omarchy-privacy camera all allowed" in calls, calls

# Case E: Symlinked kill.json is refused on write and ignored on read.
sym_state = work / "sym-state"
sym_state.mkdir()
outside = work / "outside.json"
outside.write_text('{"camera":true}\n', encoding="utf-8")
(sym_state / "kill.json").symlink_to(outside)
proc_sym_read = subprocess.run(
    [
        sys.executable, str(helper), "status", "--json", "--no-pipewire",
        "--dev-root", str(dev_root), "--proc-root", str(proc_root),
        "--state-dir", str(sym_state), "--geoclue-cmd", str(mock_bin / "geoclue-mock"),
    ],
    capture_output=True, text=True, check=True,
)
assert json.loads(proc_sym_read.stdout)["cameraBlocked"] is False
proc_sym_write = subprocess.run(
    [
        sys.executable, str(helper), "block", "camera", "--no-notify", "--no-pipewire",
        "--dev-root", str(dev_root), "--proc-root", str(proc_root),
        "--state-dir", str(sym_state), "--permission-store-cmd", str(mock_bin / "perm-store-mock"),
    ],
    capture_output=True, text=True, check=False,
)
assert proc_sym_write.returncode != 0, "block must refuse symlinked kill.json"
assert outside.read_text(encoding="utf-8") == '{"camera":true}\n'

# Case F: Invalid sensor argument returns exit code 2.
bad = run_cli("block", "gps", parse_json=False, check=False)
assert bad.returncode == 2, bad.returncode

# Case G: watch --once emits valid NDJSON and watch handles GeoClue2 signal stream.
geoclue_file.write_text("b false\n", encoding="utf-8")
clear_proc()
proc_once = subprocess.run(
    [
        sys.executable, str(helper), "watch", "--once", "--no-pipewire",
        "--dev-root", str(dev_root), "--proc-root", str(proc_root),
        "--state-dir", str(state_dir), "--runtime-file", str(runtime_file),
        "--geoclue-cmd", str(mock_bin / "geoclue-mock"),
    ],
    capture_output=True, text=True, check=True,
)
once_snap = json.loads(proc_once.stdout.strip().splitlines()[-1])
assert once_snap["camera"] is False and once_snap["gps"] is False, once_snap

# Verify live gdbus PropertiesChanged parsing via watch's GeoClue2 monitor hook.
proc_mon = subprocess.Popen(
    [
        sys.executable, str(helper), "watch", "--no-pipewire",
        "--dev-root", str(dev_root), "--proc-root", str(proc_root),
        "--state-dir", str(state_dir), "--runtime-file", str(runtime_file),
        "--geoclue-cmd", str(mock_bin / "geoclue-mock"),
        "--geoclue-monitor-cmd", str(mock_bin / "gdbus-monitor-mock"),
    ],
    stdout=subprocess.PIPE, stderr=subprocess.PIPE,
)
try:
    lines = []
    assert proc_mon.stdout is not None
    fd = proc_mon.stdout.fileno()
    buf = ""
    import select, time
    deadline = time.monotonic() + 15.0
    while time.monotonic() < deadline and len(lines) < 3:
        r, _, _ = select.select([fd], [], [], 0.2)
        if not r:
            if proc_mon.poll() is not None:
                break
            continue
        chunk = os.read(fd, 4096)
        if not chunk:
            break
        buf += chunk.decode("utf-8", errors="replace")
        while "\n" in buf:
            ln, buf = buf.split("\n", 1)
            if ln.strip():
                lines.append(json.loads(ln))
    gps_seq = [entry["gps"] for entry in lines]
    assert gps_seq == [False, True, False], f"expected [False, True, False] GeoClue2 transitions, got {gps_seq}"
finally:
    proc_mon.terminate()
    proc_mon.wait(timeout=5)
PY
pass "omarchy-privacy CLI, /proc, PipeWire, GeoClue2, and PermissionStore checks pass"
