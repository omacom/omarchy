#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

test_tmp=$(mktemp -d)
cleanup() {
  if [[ -f $test_tmp/run/omarchy-theme-music/daemon.pid ]]; then
    pid=$(cat "$test_tmp/run/omarchy-theme-music/daemon.pid" 2>/dev/null || true)
    [[ -n $pid ]] && kill "$pid" 2>/dev/null || true
  fi
  rm -rf "$test_tmp"
}
trap cleanup EXIT

home="$test_tmp/home"
stub_bin="$test_tmp/bin"
run_dir="$test_tmp/run"
calls="$test_tmp/calls.log"
mkdir -p "$home/.local/state/omarchy/current/theme/music" "$home/.config/omarchy/themes" "$stub_bin" "$run_dir"

# Stub notifications and i18n so tests never touch the host desktop.
cat >"$stub_bin/omarchy-notification-send" <<SH
#!/bin/bash
printf 'notify %s\n' "\$*" >>"$calls"
SH
cat >"$stub_bin/omarchy-i18n" <<'SH'
#!/bin/bash
case "$1" in
  theme.music) echo "Theme Music" ;;
  common.enabled) echo "Enabled" ;;
  common.disabled) echo "Disabled" ;;
  *) echo "$1" ;;
esac
SH
cat >"$stub_bin/pactl" <<'SH'
#!/bin/bash
if [[ $1 == "-f" ]]; then
  echo '[]'
  exit 0
fi
if [[ $1 == "subscribe" ]]; then
  sleep 30
  exit 0
fi
exit 0
SH
chmod +x "$stub_bin/omarchy-notification-send" "$stub_bin/omarchy-i18n" "$stub_bin/pactl"

# Keep real mpv headless and silent on CI machines without audio hardware.
if command -v mpv >/dev/null 2>&1; then
  real_mpv=$(command -v mpv)
  cat >"$stub_bin/mpv" <<SH
#!/bin/bash
exec "$real_mpv" --ao=null "\$@"
SH
  chmod +x "$stub_bin/mpv"
fi

run_music() {
  HOME="$home" OMARCHY_PATH="$ROOT" OMARCHY_PACKAGED_THEMES_PATH="$test_tmp/packaged" \
    XDG_RUNTIME_DIR="$run_dir" PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-music" "$@"
}

# 1. Unit tests on module helpers: precedence, overlays, reset, sink-input filter.
HOME="$home" OMARCHY_PATH="$ROOT" OMARCHY_PACKAGED_THEMES_PATH="$test_tmp/packaged" \
  XDG_RUNTIME_DIR="$run_dir" python3 - "$ROOT/bin/omarchy-theme-music" "$home" <<'PY'
import importlib.machinery
import importlib.util
from pathlib import Path
import sys

script_path, home_str = sys.argv[1], sys.argv[2]
home = Path(home_str)

loader = importlib.machinery.SourceFileLoader("otm", script_path)
spec = importlib.util.spec_from_loader(loader.name, loader)
otm = importlib.util.module_from_spec(spec)
loader.exec_module(otm)

# Duration parsing
assert otm.parse_duration(0) == 0.0
assert otm.parse_duration("infinite") == 0.0
assert otm.parse_duration("30") == 30.0
assert otm.parse_duration("45s") == 45.0
assert otm.parse_duration("2m") == 120.0
assert otm.parse_duration("1m30s") == 90.0

# Theme-bundled music + declarative music.toml defaults
bundled_theme = home / ".config" / "omarchy" / "themes" / "shire"
(bundled_theme / "music").mkdir(parents=True)
(bundled_theme / "music" / "theme.ogg").write_bytes(b"OggS")
(bundled_theme / "music.toml").write_text("duration = 35\nvolume = 42\n", encoding="utf-8")

tracks, source = otm.resolve_tracks_with_source("shire")
assert source == "theme" and [t.name for t in tracks] == ["theme.ogg"]
cfg = otm.effective_config("shire", source=source)
assert cfg["duration"] == 35.0 and cfg["volume"] == 42 and cfg["enabled"] is True

# Theme creator can ship opt-in tracks with enabled = false
optin_theme = home / ".config" / "omarchy" / "themes" / "quiet-theme"
(optin_theme / "music").mkdir(parents=True)
(optin_theme / "music" / "soft.ogg").write_bytes(b"OggS")
(optin_theme / "music.toml").write_text("enabled = false\n", encoding="utf-8")
_, src_optin = otm.resolve_tracks_with_source("quiet-theme")
assert src_optin == "theme"
assert otm.effective_config("quiet-theme", source="theme")["enabled"] is False

# User overlay replaces bundled tracks and ignores theme's enabled = false
user_overlay = home / ".config" / "omarchy" / "music" / "quiet-theme"
user_overlay.mkdir(parents=True)
(user_overlay / "custom.ogg").write_bytes(b"OggS")
u_tracks, u_src = otm.resolve_tracks_with_source("quiet-theme")
assert u_src == "user" and [t.name for t in u_tracks] == ["custom.ogg"]
assert otm.effective_config("quiet-theme", source=u_src)["enabled"] is True

# Explicit user config overrides theme's music.toml while preserving commented defaults
otm.update_config_key("volume", 55)
assert otm.effective_config("shire", source="theme")["volume"] == 55
assert otm.effective_config("shire", source="theme")["duration"] == 35.0

otm.update_config_key("duration", 90, theme_slug="shire")
assert otm.effective_config("shire", source="theme")["duration"] == 90.0
assert otm.remove_theme_config_section("shire") is True
assert otm.effective_config("shire", source="theme")["duration"] == 35.0

# Symlinked audio / music.toml inside a git-cloned theme are ignored
cloned = home / ".config" / "omarchy" / "themes" / "cloned-theme"
(cloned / ".git").mkdir(parents=True)
(cloned / "music").mkdir(parents=True)
secret = home / "secret.ogg"
secret.write_bytes(b"secret")
(cloned / "music" / "leak.ogg").symlink_to(secret)
(cloned / "music" / "real.ogg").write_bytes(b"OggS")
c_tracks, c_src = otm.resolve_tracks_with_source("cloned-theme")
assert c_src == "theme" and [t.name for t in c_tracks] == ["real.ogg"]

# Auto-pause sink-input filtering
own = [{"corked": False, "mute": False, "properties": {"application.name": "omarchy-theme-music", "application.process.id": "100"}}]
corked = [{"corked": True, "mute": False, "properties": {"application.name": "Firefox", "application.process.id": "200"}}]
muted = [{"corked": False, "mute": True, "properties": {"application.name": "Spotify", "application.process.id": "201"}}]
notif = [{"corked": False, "mute": False, "properties": {"application.name": "shell", "media.role": "notification"}}]
other = [{"corked": False, "mute": False, "properties": {"application.name": "Brave", "application.process.id": "202"}}]
assert not otm.is_other_audio_playing(own + corked + muted + notif, own_mpv_pid=100)
assert otm.is_other_audio_playing(own + other, own_mpv_pid=100)
assert not otm.is_other_audio_playing(own + other, own_mpv_pid=100, ignore_apps=["brave"])

# Perceptual fade curve compensates for mpv cubic volume scaling
mid_fade = otm.ThemeMusicDaemon._perceptual_step(0.0, 50.0, 0.25)
assert 30.0 < mid_fade < 35.0, mid_fade
PY
pass "theme music config precedence, overlays, cloned-theme safety, and auto-pause filters work"

# 2. CLI toggle / enable / disable and reset workflow
printf 'shire\n' >"$home/.local/state/omarchy/current/theme.name"
cp "$home/.config/omarchy/themes/shire/music/theme.ogg" "$home/.local/state/omarchy/current/theme/music/theme.ogg"
cp "$home/.config/omarchy/themes/shire/music.toml" "$home/.local/state/omarchy/current/theme/music.toml"

run_music disable >/dev/null
[[ -f $home/.local/state/omarchy/toggles/theme-music-off ]] || fail "disable creates theme-music-off toggle file"
grep -q 'notify Theme Music Disabled' "$calls" || fail "disable notifies via omarchy-notification-send"

run_music enable >/dev/null
[[ ! -f $home/.local/state/omarchy/toggles/theme-music-off ]] || fail "enable removes theme-music-off toggle file"
grep -q 'notify Theme Music Enabled' "$calls" || fail "enable notifies via omarchy-notification-send"

# User overlay replaces bundled shire track, and reset restores theme default
mkdir -p "$home/.config/omarchy/music/shire"
printf 'OggS' >"$home/.config/omarchy/music/shire/override.ogg"
run_music duration 15s --theme shire >/dev/null
status_before=$(run_music status --json)
echo "$status_before" | grep -q '"source": "user"' || fail "user overlay takes precedence over theme bundled tracks"
echo "$status_before" | grep -q '"duration": 15.0' || fail "per-theme duration override applies"

run_music reset shire >/dev/null
[[ ! -e $home/.config/omarchy/music/shire ]] || fail "reset removes user overlay directory"
status_after=$(run_music status --json)
echo "$status_after" | grep -q '"source": "theme"' || fail "reset restores theme bundled default tracks"
echo "$status_after" | grep -q '"duration": 35.0' || fail "reset restores theme music.toml duration default"
pass "toggle, enable, disable, overlay replacement, and one-command reset work"

# 3. omarchy-theme-set-music fast-path skips Python when a theme has no music
fast_home="$test_tmp/fast-home"
fast_run="$test_tmp/fast-run"
fast_bin="$test_tmp/fast-bin"
fast_calls="$test_tmp/fast-calls.log"
mkdir -p "$fast_home/.local/state/omarchy/current/theme" "$fast_run" "$fast_bin"
printf 'silent-theme\n' >"$fast_home/.local/state/omarchy/current/theme.name"
cat >"$fast_bin/omarchy-theme-music" <<SH
#!/bin/bash
printf 'music %s\n' "\$*" >>"$fast_calls"
SH
chmod +x "$fast_bin/omarchy-theme-music"

HOME="$fast_home" XDG_RUNTIME_DIR="$fast_run" PATH="$fast_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-set-music"
[[ ! -s $fast_calls ]] || fail "omarchy-theme-set-music skips spawning omarchy-theme-music when no music or daemon exists"

mkdir -p "$fast_home/.local/state/omarchy/current/theme/music"
touch "$fast_home/.local/state/omarchy/current/theme/music/pad.ogg"
HOME="$fast_home" XDG_RUNTIME_DIR="$fast_run" PATH="$fast_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-set-music"
grep -q '^music play --quiet$' "$fast_calls" || fail "omarchy-theme-set-music triggers playback when bundled music exists"
pass "omarchy-theme-set-music fast-path skips silent themes and launches when music exists"

# 4. Headless mpv IPC lifecycle test (silent --ao=null)
if command -v mpv >/dev/null 2>&1; then
  wav_file="$home/.config/omarchy/music/ipc-test.wav"
  python3 - "$wav_file" <<'PY'
import sys, wave
with wave.open(sys.argv[1], "wb") as wf:
    wf.setnchannels(1)
    wf.setsampwidth(2)
    wf.setframerate(8000)
    wf.writeframes(b"\x00\x00" * 8000 * 6)
PY
  printf 'ipc-test\n' >"$home/.local/state/omarchy/current/theme.name"
  run_music duration infinite --theme ipc-test >/dev/null
  run_music play ipc-test >/dev/null

  playing=0
  for _ in {1..30}; do
    if run_music status --json | grep -q '"state": "playing"'; then
      playing=1
      break
    fi
    sleep 0.15
  done
  (( playing == 1 )) || fail "mpv IPC daemon reaches playing state"

  run_music pause >/dev/null
  run_music status --json | grep -q '"state": "paused"' || fail "pause switches daemon to paused state"
  run_music pause >/dev/null
  run_music status --json | grep -q '"state": "playing"' || fail "second pause resumes playback"

  # Hot-swap to a second theme reuses the live mpv daemon without restarting it
  cp "$wav_file" "$home/.config/omarchy/music/ipc-test-2.wav"
  pid_before=$(run_music status --json | python3 -c 'import json,sys; print(json.load(sys.stdin)["playback"]["pid"])')
  run_music play ipc-test-2 >/dev/null
  status_swapped=$(run_music status --json)
  pid_after=$(printf '%s' "$status_swapped" | python3 -c 'import json,sys; print(json.load(sys.stdin)["playback"]["pid"])')
  [[ $pid_before == "$pid_after" ]] || fail "theme switch hot-swaps inside running daemon (before=$pid_before after=$pid_after)"
  printf '%s' "$status_swapped" | grep -q '"theme": "ipc-test-2"' || fail "hot-swap updates active theme"
  printf '%s' "$status_swapped" | grep -q '"track": "ipc-test-2.wav"' || fail "hot-swap loads new theme track"

  run_music stop --fade 0.1 -q
  run_music status --json | grep -q '"playback": null' || fail "stop terminates daemon cleanly"
  pass "headless mpv IPC play, hot-swap, pause, resume, and stop work cleanly"
fi
