#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

intro_home="$test_tmp/home"
intro_runtime="$test_tmp/runtime"
intro_state="$intro_home/.local/state/omarchy/current"
theme_intro_dir="$intro_state/theme/backgrounds/intros"
background="$intro_state/theme/backgrounds/road.webp"
mkdir -p "$(dirname "$background")" "$theme_intro_dir" "$intro_runtime"
printf 'matching still\n' >"$background"
printf 'theme video\n' >"$theme_intro_dir/road.mp4"
printf 'tokyo-night\n' >"$intro_state/theme.name"
ln -s "$background" "$intro_state/background"

resolved=$(HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-only)
[[ $resolved == "$theme_intro_dir/road.mp4" ]] || fail "a sibling intro matches the current image by filename" "$resolved"
rm "$theme_intro_dir/road.mp4"
resolved=$(HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-only)
[[ -z $resolved ]] || fail "a background without a matching video has no intro" "$resolved"
printf 'theme video\n' >"$theme_intro_dir/road.mp4"

custom_background="$intro_home/.config/omarchy/backgrounds/tokyo-night/road.webp"
mkdir -p "${custom_background%/*}"
printf 'different still with the same name\n' >"$custom_background"
ln -nsf "$custom_background" "$intro_state/background"
resolved=$(HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-only)
[[ -z $resolved ]] || fail "a different image directory does not inherit the theme intro" "$resolved"
ln -nsf "$background" "$intro_state/background"

toggle="$intro_home/.local/state/omarchy/toggles/background-intros-off"
marker="$intro_home/.local/state/omarchy/background-intro.session-id"
command_bin="$test_tmp/bin"
command_log="$test_tmp/command-log"
mkdir -p "$command_bin"
cat >"$command_bin/owe" <<'SH'
#!/bin/bash
printf 'owe: %s\n' "$*" >>"$COMMAND_LOG"
case ${1:-} in
  intro)
    [[ ${OWE_FAIL:-} != "interrupted" && ${OWE_FAIL:-} != "unavailable" ]] || exit 1
    [[ -z ${OWE_READY_FILE:-} || -f $OWE_READY_FILE ]] || exit 1
    ;;
  status)
    [[ ${OWE_FAIL:-} != "unavailable" ]] || exit 1
    # OWE comes up on probe OWE_READY_AFTER, first running OWE_WHILE_STARTING:
    # a change made while the launcher is already waiting.
    if [[ -n ${OWE_READY_AFTER:-} && ! -f $OWE_READY_FILE ]]; then
      probes=$(( $(cat "$OWE_READY_FILE.probes" 2>/dev/null || echo 0) + 1 ))
      echo "$probes" >"$OWE_READY_FILE.probes"
      if (( probes >= OWE_READY_AFTER )); then
        [[ -z ${OWE_WHILE_STARTING:-} ]] || bash -c "$OWE_WHILE_STARTING"
        touch "$OWE_READY_FILE"
      fi
    fi
    [[ -z ${OWE_READY_FILE:-} || -f $OWE_READY_FILE ]] || exit 1
    printf '{"status":"ok"}\n'
    ;;
esac
SH
chmod +x "$command_bin/owe"
cat >"$command_bin/hyprctl" <<'SH'
#!/bin/bash
printf '{"option":"animations:enabled","int":%s,"bool":%s}\n' \
  "$([[ ${ANIMATIONS:-on} == on ]] && echo 1 || echo 0)" "$([[ ${ANIMATIONS:-on} == on ]] && echo true || echo false)"
SH
chmod +x "$command_bin/hyprctl"

mkdir -p "$(dirname "$toggle")"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-startup)
[[ $resolved == "$theme_intro_dir/road.mp4" ]] || fail "OWE can prepare the selected intro while the shell starts" "$resolved"
[[ ! -e $marker && ! -s $command_log ]] || fail "startup preparation does not consume the login or start playback"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" ANIMATIONS=off "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-enabled)
[[ -z $resolved ]] || fail "disabled animations skip enabled resolution"
touch "$toggle"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-startup)
[[ -z $resolved ]] || fail "disabled intros skip startup preparation"
pass "speculative login preparation respects settings and leaves playback to the shell"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OMARCHY_SESSION_ID=disabled-boot "$ROOT/bin/omarchy-theme-bg-boot-intro")
[[ -z $resolved && $(<"$marker") == "disabled-boot" ]] || fail "the global toggle consumes the current login without playing"
rm "$toggle"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OMARCHY_SESSION_ID=disabled-boot "$ROOT/bin/omarchy-theme-bg-boot-intro")
[[ -z $resolved ]] || fail "enabling midway through a login does not start a delayed intro" "$resolved"

: >"$command_log"
PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" ANIMATIONS=off OMARCHY_SESSION_ID=still-boot "$ROOT/bin/omarchy-theme-bg-boot-intro"
[[ $(<"$marker") == "still-boot" ]] || fail "with animations off the session is consumed"
! grep -q '^owe: intro ' "$command_log" || fail "with animations off no intro plays"

rm "$marker"
: >"$command_log"
# This case runs a scratch copy with the five-second OWE window shortened
# to two seconds; it proves the wait retries and then gives up, not the
# window's real length. SECONDS is whole seconds, so a one-second window could
# close straight after the first probe.
boot_intro_fast="$test_tmp/boot-intro-fast"
sed 's/SECONDS + 5/SECONDS + 2/' "$ROOT/bin/omarchy-theme-bg-boot-intro" >"$boot_intro_fast"
! cmp -s "$ROOT/bin/omarchy-theme-bg-boot-intro" "$boot_intro_fast" || fail "the scratch copy shortens the OWE window"
chmod +x "$boot_intro_fast"
if ! PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_FAIL=unavailable OMARCHY_SESSION_ID=unavailable-boot timeout 15 "$boot_intro_fast"; then
  fail "an unavailable OWE settles startup rather than requesting another launcher"
fi
probes=$(grep -c '^owe: status' "$command_log" || true)
(( probes >= 2 )) || fail "startup keeps probing OWE through its window" "$probes"
[[ $(<"$marker") == "unavailable-boot" ]] || fail "an unavailable OWE still settles the session"
! grep -q '^owe: intro ' "$command_log" || fail "an unavailable OWE never starts an intro"
PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OMARCHY_SESSION_ID=unavailable-boot "$ROOT/bin/omarchy-theme-bg-boot-intro"
! grep -q '^owe: intro ' "$command_log" || fail "starting OWE after the deadline does not play a late intro"

rm "$marker"
: >"$command_log"
ready="$test_tmp/owe-ready"
PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_READY_FILE="$ready" OWE_READY_AFTER=3 OMARCHY_SESSION_ID=delayed-boot "$ROOT/bin/omarchy-theme-bg-boot-intro"
[[ $(<"$marker") == "delayed-boot" ]] || fail "waiting for OWE keeps the session consumed"
grep -Fxq "owe: intro --start first-frame --hold --print-shown $theme_intro_dir/road.mp4" "$command_log" || fail "a ready OWE holds the video on its first frame without revealing the still"

rm -f "$marker" "$ready"*
: >"$command_log"
PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_READY_FILE="$ready" OMARCHY_SESSION_ID=restart-while-waiting "$ROOT/bin/omarchy-theme-bg-boot-intro" &
waiting_pid=$!
for attempt in {1..500}; do
  [[ -f $marker && $(<"$marker") == "restart-while-waiting" ]] && break
  sleep 0.01
done
[[ -f $marker && $(<"$marker") == "restart-while-waiting" ]] || fail "the waiting launcher consumes the session before it waits for OWE"
# The waiting launcher holds out for OWE for five seconds; returning well
# inside that shows the restart did not queue behind it.
if ! PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_READY_FILE="$ready" OMARCHY_SESSION_ID=restart-while-waiting timeout 3 "$ROOT/bin/omarchy-theme-bg-boot-intro"; then
  kill "$waiting_pid" 2>/dev/null || true
  wait "$waiting_pid" || true
  fail "a restarted shell reads the consumed session without waiting for the old launcher"
fi
touch "$ready"
wait "$waiting_pid"

rm -f "$marker" "$ready"*
: >"$command_log"
PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_READY_FILE="$ready" OWE_READY_AFTER=2 \
  OWE_WHILE_STARTING="touch '$toggle'" OMARCHY_SESSION_ID=disabled-while-waiting "$ROOT/bin/omarchy-theme-bg-boot-intro"
[[ -f $toggle ]] || fail "intros are disabled while the launcher waits for OWE"
! grep -q '^owe: intro ' "$command_log" || fail "disabling intros while waiting cancels startup playback"
rm -f "$toggle" "$ready"* "$marker"
: >"$command_log"
PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_READY_FILE="$ready" OWE_READY_AFTER=2 \
  OWE_WHILE_STARTING="ln -nsf '$custom_background' '$intro_state/background'" OMARCHY_SESSION_ID=changed-while-waiting "$ROOT/bin/omarchy-theme-bg-boot-intro"
[[ $(readlink "$intro_state/background") == "$custom_background" ]] || fail "the background changes while the launcher waits for OWE"
! grep -q '^owe: intro ' "$command_log" || fail "changing the background while waiting cancels its old intro"
ln -nsf "$background" "$intro_state/background"

rm "$marker"
if PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OWE_FAIL=interrupted OMARCHY_SESSION_ID=interrupted-boot "$ROOT/bin/omarchy-theme-bg-boot-intro"; then
  fail "an interrupted intro reports a failure"
else
  status=$?
  (( status == 1 )) || fail "an interrupted intro does not request a retry" "$status"
fi
[[ $(<"$marker") == "interrupted-boot" ]] || fail "an intro interrupted after OWE accepted it still consumes the session"

rm "$marker"
: >"$command_log"
for index in {1..32}; do
  PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" OMARCHY_SESSION_ID=concurrent-boot "$ROOT/bin/omarchy-theme-bg-boot-intro" >"$test_tmp/output.$index" &
  intro_pids[$index]=$!
done
for intro_pid in "${intro_pids[@]}"; do
  wait "$intro_pid"
done
intro_count=$(grep -c '^owe: intro ' "$command_log")
(( intro_count == 1 )) || fail "concurrent launchers start exactly one intro" "$intro_count"

pass "login intros settle the session once, wait briefly for OWE, and start on the first frame"

: >"$command_log"
for session in first-login first-login second-login; do
  PATH="$command_bin:$PATH" HOME="$intro_home" XDG_RUNTIME_DIR="$intro_runtime" COMMAND_LOG="$command_log" \
    OMARCHY_SESSION_ID="" HYPRLAND_INSTANCE_SIGNATURE="$session" "$ROOT/bin/omarchy-theme-bg-boot-intro"
done
intro_count=$(grep -c '^owe: intro ' "$command_log")
(( intro_count == 2 )) || fail "a new login replays the intro while a shell restart in the same session does not" "$intro_count"
[[ $(<"$marker") == "second-login" ]] || fail "the marker identifies the latest compositor session"
pass "logging out and back in replays the intro without requiring a reboot"

ln -s "$ROOT/bin/omarchy-theme-bg-boot-intro" "$command_bin/omarchy-theme-bg-boot-intro"

cat >"$command_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf 'notification: %s\n' "$*" >>"$COMMAND_LOG"
SH
cat >"$command_bin/omarchy-theme-bg-current" <<'SH'
#!/bin/bash
printf 'Road\n'
SH
chmod +x "$command_bin"/omarchy-*

PATH="$command_bin:$PATH" HOME="$intro_home" COMMAND_LOG="$command_log" "$ROOT/bin/omarchy-theme-bg-intro" disable
if PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-intro" status; then
  fail "disabled background intros report a disabled status"
fi
PATH="$command_bin:$PATH" HOME="$intro_home" COMMAND_LOG="$command_log" "$ROOT/bin/omarchy-theme-bg-intro" enable
PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-intro" status || fail "enabled background intros report an enabled status"
pass "background intros have one global on/off control"

# The shell asks which clip a background change would play.
: >"$command_log"
before_marker=$(<"$marker")
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-enabled "$background")
[[ $resolved == "$theme_intro_dir/road.mp4" ]] || fail "a background's clip resolves while intros are on" "$resolved"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" ANIMATIONS=off "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-enabled "$background")
[[ -z $resolved ]] || fail "no clip resolves while animations are off"
PATH="$command_bin:$PATH" HOME="$intro_home" COMMAND_LOG="$command_log" "$ROOT/bin/omarchy-theme-bg-intro" disable
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-enabled "$background")
PATH="$command_bin:$PATH" HOME="$intro_home" COMMAND_LOG="$command_log" "$ROOT/bin/omarchy-theme-bg-intro" enable
[[ -z $resolved ]] || fail "no clip resolves while intros are off"
! grep -q '^owe: ' "$command_log" || fail "resolving a clip plays nothing"
[[ $(<"$marker") == "$before_marker" ]] || fail "resolving a clip leaves login startup alone"
pass "a background's clip resolves only while intros and animations are on"

# A video background's intro plays on a change but not at login, which OWE
# starts before anything could stand in for the video. Outros sit in outros/.
video="$intro_state/theme/backgrounds/loop.mp4"
mkdir -p "${video%/*}/outros"
printf 'loop\n' >"$video"
printf 'loop intro\n' >"$theme_intro_dir/loop.mp4"
printf 'road outro\n' >"${video%/*}/outros/road.mkv"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-enabled "$video")
[[ $resolved == "$theme_intro_dir/loop.mp4" ]] || fail "a video background's intro resolves for a change" "$resolved"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-startup "$video")
[[ -z $resolved ]] || fail "a video background has no login intro" "$resolved"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-outro-enabled)
[[ $resolved == "${video%/*}/outros/road.mkv" ]] || fail "the current background's outro resolves" "$resolved"
resolved=$(PATH="$command_bin:$PATH" HOME="$intro_home" ANIMATIONS=off "$ROOT/bin/omarchy-theme-bg-boot-intro" --resolve-outro-enabled)
[[ -z $resolved ]] || fail "no outro resolves while animations are off"
rm -rf "$video" "$theme_intro_dir/loop.mp4" "${video%/*}/outros"
pass "video backgrounds resolve intros for changes only, and outros resolve under the same settings"

# Picker preparation is speculative and must not consume login startup or play.
prepare_root="$test_tmp/prepare-repo"
prepare_backgrounds="$prepare_root/themes/demo/backgrounds"
mkdir -p "$prepare_backgrounds/intros" "$intro_home/.local/state/omarchy/theme-backgrounds"
printf 'first still\n' >"$prepare_backgrounds/1-first.webp"
printf 'remembered still\n' >"$prepare_backgrounds/2-remembered.webp"
printf 'remembered video\n' >"$prepare_backgrounds/intros/2-remembered.mp4"
printf '%s\n' "$intro_state/theme/backgrounds/2-remembered.webp" >"$intro_home/.local/state/omarchy/theme-backgrounds/demo"
rm -f "$toggle"
: >"$command_log"
marker_before=$(<"$marker")
PATH="$command_bin:$PATH" HOME="$intro_home" OMARCHY_PATH="$prepare_root" COMMAND_LOG="$command_log" "$ROOT/bin/omarchy-theme-bg-boot-intro" --prepare-theme demo
grep -Fxq "owe: intro-prepare $prepare_backgrounds/intros/2-remembered.mp4" "$command_log" || fail "picker preparation follows the theme's remembered background"
! grep -q '^owe: intro ' "$command_log" || fail "preparation does not play an intro"
[[ $(<"$marker") == "$marker_before" ]] || fail "preparation leaves login startup alone"
touch "$toggle"
: >"$command_log"
PATH="$command_bin:$PATH" HOME="$intro_home" OMARCHY_PATH="$prepare_root" COMMAND_LOG="$command_log" "$ROOT/bin/omarchy-theme-bg-boot-intro" --prepare-theme demo
[[ ! -s $command_log ]] || fail "disabled intros do not warm the renderer"
pass "picker preparation respects the remembered background, login startup, and intro toggle"

require_quickshell "BackgroundIntro framePoll failure cutoff test"

qml_fixture_scratch
trap 'qml_fixture_cleanup; rm -rf "$test_tmp"' EXIT

mkdir -p "$QML_FIXTURE_TMP/home/.local/state/omarchy"
printf 'framepoll-test-session\n' >"$QML_FIXTURE_TMP/home/.local/state/omarchy/background-intro.session-id"

cat >"$QML_FIXTURE_TMP/bin/omarchy-theme-bg-boot-intro" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$QML_FIXTURE_TMP/bin/owe" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_QML_TEST_OWE_LOG"
exit 1
SH
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-theme-bg-boot-intro" "$QML_FIXTURE_TMP/bin/owe"

owe_poll_log="$QML_FIXTURE_TMP/owe-poll.log"
: >"$owe_poll_log"
cover_snapshot="$QML_FIXTURE_TMP/previous-1.ppm"
cover_snapshot_next="$QML_FIXTURE_TMP/previous-2.ppm"
printf 'P6\n4 4\n255\n' >"$cover_snapshot"
dd if=/dev/zero bs=48 count=1 status=none >>"$cover_snapshot"
cp "$cover_snapshot" "$cover_snapshot_next"

OMARCHY_SESSION_ID=framepoll-test-session \
OMARCHY_QML_TEST_OWE_LOG="$owe_poll_log" \
OMARCHY_QML_TEST_SNAPSHOT="$cover_snapshot" \
OMARCHY_QML_TEST_SNAPSHOT_NEXT="$cover_snapshot_next" \
  run_qml_fixture background-intro "BackgroundIntro stops framePoll after persistent owe failures and does not cache cover snapshots" services Commons Ui

poll_count=$(grep -c '^render-status$' "$owe_poll_log" || true)
(( poll_count == 5 )) || fail "BackgroundIntro stops polling owe after 5 consecutive failures" "expected 5, got $poll_count"
pass "BackgroundIntro stops polling owe after 5 consecutive failures"

# Only a second poll can see the selected video, paused on its first frame.
cat >"$QML_FIXTURE_TMP/bin/owe" <<'SH'
#!/bin/bash
if mkdir "$HOME/outgoing" 2>/dev/null; then
  echo '{"path":"/media/old.mp4","kind":"video","ready":true,"has_transition":false,"time_pos":4.2}'
else
  echo selected >>"$OMARCHY_QML_TEST_OWE_LOG"
  echo '{"path":"/media/new.mp4","kind":"video","ready":true,"has_transition":false,"time_pos":0}'
fi
SH

OMARCHY_SESSION_ID=framepoll-test-session \
OMARCHY_QML_TEST_OWE_LOG="$owe_poll_log" \
OMARCHY_QML_TEST_SNAPSHOT="$cover_snapshot_next" \
  run_qml_fixture background-video-handoff "the cover opens for the selected video paused at frame zero" services Commons Ui
if rg -q 'ReferenceError|TypeError|Error:|Unable to assign|Binding loop' "$QML_FIXTURE_LOG"; then
  fail "video handoff fixture has no QML errors" "$(<"$QML_FIXTURE_LOG")"
fi
grep -qx selected "$owe_poll_log" || fail "the cover opened over the outgoing video"
pass "the cover stays while OWE still shows the outgoing video"

# An asynchronous video handoff link that completes across prepareThemeIntro
# and the theme command's own link write must be repaired when the incoming
# theme selects a still.
race_dir="$QML_FIXTURE_TMP/race"
mkdir -p "$race_dir" "$QML_FIXTURE_TMP/home/.local/state/omarchy/current"
cp "$ROOT/default/omarchy/black.png" "$race_dir/initial.png"
cp "$ROOT/default/omarchy/black.png" "$race_dir/handoff.png"
cp "$ROOT/default/omarchy/black.png" "$race_dir/new.png"
printf 'old video\n' >"$race_dir/old.mp4"
printf 'old intro\n' >"$race_dir/old-intro.mp4"
ln -nsf -- "$race_dir/initial.png" "$QML_FIXTURE_TMP/home/.local/state/omarchy/current/background"

cat >"$QML_FIXTURE_TMP/bin/omarchy-theme-bg-boot-intro" <<'SH'
#!/bin/bash
if [[ ${1:-} == "--handoff" ]]; then
  printf '%s\n' "$OMARCHY_QML_RACE_HANDOFF"
fi
exit 0
SH
cat >"$QML_FIXTURE_TMP/bin/owe" <<'SH'
#!/bin/bash
exit 0
SH
real_ln=$(command -v ln)
cat >"$QML_FIXTURE_TMP/bin/ln" <<SH
#!/bin/bash
if [[ \${1:-} == "-nsf" && \${2:-} == "--" && \${3:-} == "\${OMARCHY_QML_RACE_OLD_VIDEO:-}" && -n \${OMARCHY_QML_RACE_GATE:-} ]]; then
  : >"\$OMARCHY_QML_RACE_GATE.started"
  for _ in {1..300}; do
    [[ -f "\$OMARCHY_QML_RACE_GATE.release" ]] && break
    sleep 0.02
  done
  # Written before the theme's own link, this one could not overwrite it.
  [[ -f "\$OMARCHY_QML_RACE_GATE.release" ]] || exit 1
  "$real_ln" "\$@"
  rc=\$?
  : >"\$OMARCHY_QML_RACE_GATE.done"
  exit "\$rc"
fi
exec "$real_ln" "\$@"
SH
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-theme-bg-boot-intro" "$QML_FIXTURE_TMP/bin/owe" "$QML_FIXTURE_TMP/bin/ln"

OMARCHY_SESSION_ID=framepoll-test-session \
OMARCHY_QML_RACE_INITIAL="$race_dir/initial.png" \
OMARCHY_QML_RACE_HANDOFF="$race_dir/handoff.png" \
OMARCHY_QML_RACE_OLD_VIDEO="$race_dir/old.mp4" \
OMARCHY_QML_RACE_OLD_INTRO="$race_dir/old-intro.mp4" \
OMARCHY_QML_RACE_NEW_STILL="$race_dir/new.png" \
OMARCHY_QML_RACE_GATE="$race_dir/gate" \
  run_qml_fixture background-switch-race "BackgroundSwitch repairs a stale video link that raced with an incoming theme still" services Commons Ui
