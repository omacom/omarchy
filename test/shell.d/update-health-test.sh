#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-update-health against stubs for every command it probes. The runtime
# directory is a scratch one holding only the sockets a case asks for, so the
# real session's compositor, shell, PipeWire and user bus never answer a probe.
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
tools_bin="$test_tmp/tools"
runtime_dir="$test_tmp/run"
export CALL_LOG="$test_tmp/calls"
mkdir -p "$stub_bin" "$tools_bin" "$test_tmp/home" "$test_tmp/tmp"

# Just the tools the report itself uses, omarchy-i18n and the jq it calls
# included, for a PATH on which a probed command can be truly missing.
for tool in awk bash cat cut env find grep jq mktemp rm sed sleep sort tail timeout; do
  ln -s "$(command -v "$tool")" "$tools_bin/$tool"
done
ln -s "$ROOT/bin/omarchy-i18n" "$tools_bin/omarchy-i18n"
health_path="$stub_bin:$ROOT/bin:/usr/bin:/bin"

# Each stub records how it was called, then runs its body.
write_stub() {
  local name="$1" body="$2"

  cat >"$stub_bin/$name" <<SH
#!/bin/bash
printf '%s %s\n' "\${0##*/}" "\$*" >>"\$CALL_LOG"
$body
SH
  chmod +x "$stub_bin/$name"
}

# The user manager: is-active answers with the words of $1 for PipeWire and
# WirePlumber, --failed lists the words of $2 for system units and of $3 for
# user units (a backslash keeps a unit's line together), and the session
# environment holds the words of $4, listed plainly or as JSON, in which
# $session_path_value, when set, is the OMARCHY_PATH. is-active exits as systemctl does, 0 when
# either unit is active.
systemctl_stub() {
  write_stub systemctl "case \"\$*\" in
  *is-active*) printf '%s\n' $1; [[ \" $1 \" == *' active '* ]] ;;
  *show-environment*json*) printf '%s\n' '$(jq -cn --arg env "${4:-}" --arg path "${session_path_value:-}" '$env | split(" ") | map(capture("^(?<key>[^=]+)=(?<value>.*)$")) | from_entries | if $path == "" then . else .OMARCHY_PATH = $path end')' ;;
  *show-environment*) printf '%s\n' ${4:-} ;;
  '--user --failed'*) printf '%s\n' ${3:-} ;;
  *) printf '%s\n' ${2:-} ;;
esac"
}

healthy_stubs() {
  write_stub hyprctl 'echo "$HYPRLAND_INSTANCE_SIGNATURE" >"$CALL_LOG.hypr"; echo "Hyprland 0.0.0"'
  write_stub omarchy-shell 'echo "$OMARCHY_PATH" >"$CALL_LOG.shell-path"; echo pong'
  write_stub busctl 'echo "(ssss) \"omarchy\" \"omarchy\" \"1\" \"1.2\""'
  write_stub wpctl 'printf "PipeWire '\''pipewire-0'\''\n └─ Clients:\n        32. WirePlumber\n"'
  write_stub nmcli '[[ $LC_ALL == "C" ]] || exit 3; echo connected'
  systemctl_stub "active active"
  write_stub pacman '[[ $1 == "-Dkq" ]] || exit 3'
  write_stub omarchy-version 'echo 4.0.0'
  # The report never asks for a password or an answer.
  write_stub sudo 'exit 99'
  write_stub gum 'exit 99'
}

# A Unix socket in the scratch runtime directory for each path given, below
# it. A desktop session has the compositor's, the display's and the user bus.
# Each Hyprland instance also gets the hyprland.lock Hyprland writes: its
# process id, here this test's own (alive), or HYPR_PID when a case sets it,
# and the display it serves, wayland-1.
desktop_sockets=(hypr/instance/.socket.sock wayland-1 bus pipewire-0)
make_sockets() {
  local name

  rm -rf "$runtime_dir"
  mkdir -p "$runtime_dir"
  (( $# > 0 )) || return 0
  python3 - "$runtime_dir" "$@" <<'PY'
import os, socket, sys
for name in sys.argv[2:]:
    path = os.path.join(sys.argv[1], name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    socket.socket(socket.AF_UNIX).bind(path)
PY
  for name in "$@"; do
    [[ $name == hypr/*/.socket.sock ]] || continue
    printf '%s\nwayland-1\n' "${HYPR_PID:-$$}" >"$runtime_dir/${name%/.socket.sock}/hyprland.lock"
  done
}

# Writes the report's process id to $1 before running it, for the Ctrl-C case.
printf '#!/bin/bash\necho $$ >"$1"\nshift\nexec "$@"\n' >"$test_tmp/pidwrap"
chmod +x "$test_tmp/pidwrap"

# A process id that is no longer running: a child that has exited and been reaped.
dead_pid() {
  local pid

  sleep 0 &
  pid=$!
  wait "$pid"
  printf '%s' "$pid"
}

# Runs the report in a desktop session unless told otherwise: $1 is the
# Hyprland instance signature, empty for none, HEALTH_NO_RUNTIME (set, even
# empty) leaves XDG_RUNTIME_DIR out as non-PAM SSH does, HEALTH_WAYLAND_DISPLAY the
# display it is handed, none by default, and HEALTH_OMARCHY_PATH the checkout
# whose catalogs it reads, this one by default. OMARCHY_UPDATE_HEALTH_* in the
# caller's environment are handed on. HEALTH_RUN names a run's own output and
# call log, so runs can go side by side.
run_health() {
  local signature=${1-instance}
  local CALL_LOG="$CALL_LOG${HEALTH_RUN:-}"

  : >"$CALL_LOG"
  rm -f "$CALL_LOG.hypr" "$CALL_LOG.shell-path"
  status=0
  env -i \
    HOME="$test_tmp/home" \
    XDG_CONFIG_HOME="$test_tmp/home/.config" \
    XDG_STATE_HOME="$test_tmp/home/.local/state" \
    XDG_CACHE_HOME="$test_tmp/home/.cache" \
    ${HEALTH_NO_RUNTIME-XDG_RUNTIME_DIR=$runtime_dir} \
    TMPDIR="$test_tmp/tmp" \
    OMARCHY_PATH="${HEALTH_OMARCHY_PATH:-$ROOT}" \
    CALL_LOG="$CALL_LOG" \
    ${OMARCHY_UPDATE_HEALTH_TIMEOUT+OMARCHY_UPDATE_HEALTH_TIMEOUT=$OMARCHY_UPDATE_HEALTH_TIMEOUT} \
    ${OMARCHY_UPDATE_HEALTH_BASELINE:+OMARCHY_UPDATE_HEALTH_BASELINE=$OMARCHY_UPDATE_HEALTH_BASELINE} \
    ${OMARCHY_UPDATE_HEALTH_SNAPSHOT:+OMARCHY_UPDATE_HEALTH_SNAPSHOT=$OMARCHY_UPDATE_HEALTH_SNAPSHOT} \
    ${signature:+HYPRLAND_INSTANCE_SIGNATURE=$signature} \
    ${HEALTH_WAYLAND_DISPLAY:+WAYLAND_DISPLAY=$HEALTH_WAYLAND_DISPLAY} \
    PATH="$health_path" \
    ${HEALTH_PIDFILE:+"$test_tmp/pidwrap" "$HEALTH_PIDFILE"} "$ROOT/bin/omarchy-update-health" </dev/null >"$test_tmp/raw${HEALTH_RUN:-}" 2>&1 || status=$?
  printf '%s\n' "$status" >"$test_tmp/status${HEALTH_RUN:-}"
  sed 's/\x1b\[[0-9;]*m//g' "$test_tmp/raw${HEALTH_RUN:-}" >"$test_tmp/out${HEALTH_RUN:-}"
}

catalog="$ROOT/default/i18n/en/cli.json"
declare -A msg=()
while IFS=$'\t' read -r key value; do
  msg[$key]=$value
done < <(jq -r 'to_entries[] | select(.key | startswith("update.health")) | "\(.key)\t\(.value | if type == "object" then .other else . end)"' "$catalog")

t() {
  local text="${msg[$1]}" i
  shift
  for (( i = 1; i <= $#; i++ )); do
    text=${text//"%"$i/"${!i}"}
  done
  printf '%s' "$text"
}

word_width=0
for key in update.healthPassed update.healthFailed update.healthSkipped update.healthNoted; do
  (( ${#msg[$key]} <= word_width )) || word_width=${#msg[$key]}
done

row() {
  local word="${msg[update.health${1^}]}" name="$2" detail="${3:-}"
  printf '  %s%*s%s' "$word" "$(( word_width + 2 - ${#word} ))" "" "$name"
  [[ -z $detail ]] || printf ' (%s)' "$detail"
}

failed_prefix=${msg[update.healthFailedChecks]%%"%1"*}
rollback_line=$(t update.healthRollback "omarchy snapshot restore")

expect_line() {
  local line="$1" description="$2" out="$test_tmp/out${HEALTH_RUN:-}"

  grep -qxF -- "$line" "$out" || fail "$description" "expected: $line"$'\n'"$(cat "$out")"
}

called() {
  grep -q "^$1 " "$CALL_LOG"
}

healthy_stubs
systemctl_stub "active active" "" "" "OMARCHY_PATH=/stale/omarchy OMARCHY_PATH=/session/omarchy"
make_sockets "${desktop_sockets[@]}"
find "$runtime_dir" | sort >"$test_tmp/runtime-before"
run_health
(( status == 0 )) || fail "a healthy system reports success" "status $status"
for line in \
  "$(row passed "Hyprland")" \
  "$(row passed "$(t update.healthShell)")" \
  "$(row passed "$(t update.healthNotifications)")" \
  "$(row passed "$(t update.healthAudio)")" \
  "$(row passed "$(t update.healthNetwork)")" \
  "$(row passed "$(t update.healthSystemServices)")" \
  "$(row passed "$(t update.healthUserServices)")" \
  "$(row passed "$(t update.healthPackageDatabase)")" \
  "$(row passed "Omarchy" "4.0.0")"; do
  expect_line "$line" "a healthy system passes every probe"
done
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "a healthy system lists no failed checks" "$(cat "$test_tmp/out")"
grep -q '^systemctl --user --failed ' "$CALL_LOG" && grep -q '^systemctl --failed ' "$CALL_LOG" ||
  fail "a healthy system checks both system and user units" "$(cat "$CALL_LOG")"
grep -q '^omarchy-shell shell ping$' "$CALL_LOG" || fail "the shell probe pings the shell" "$(cat "$CALL_LOG")"
pass "a healthy system passes every probe"

[[ $(cat "$CALL_LOG.shell-path") == "/session/omarchy" ]] ||
  fail "the shell is pinged through the session's OMARCHY_PATH" "$(cat "$CALL_LOG.shell-path")"
pass "the shell is pinged through the checkout the session runs"

session_path_value="/session/Omarchy Worktree" systemctl_stub "active active"
HEALTH_RUN=-spaces run_health
[[ $(cat "$CALL_LOG-spaces.shell-path") == "/session/Omarchy Worktree" ]] ||
  fail "a session checkout with spaces in its path is handed on as it is" "$(cat "$CALL_LOG-spaces.shell-path")"
pass "the shell is pinged through a session checkout with spaces in its path"

grep -q '^busctl --user --auto-start=no call org.freedesktop.Notifications ' "$CALL_LOG" ||
  fail "the notification probe never starts an activatable server" "$(cat "$CALL_LOG")"
pass "the notification probe never starts an activatable server"

! called sudo && ! called gum || fail "the report never asks for a password or an answer" "$(cat "$CALL_LOG")"
[[ -z $(find "$test_tmp/home" "$test_tmp/tmp" -mindepth 1 -print -quit) ]] ||
  fail "the report writes nothing" "$(find "$test_tmp/home" "$test_tmp/tmp")"
diff "$test_tmp/runtime-before" <(find "$runtime_dir" | sort) ||
  fail "the report writes nothing in the runtime directory"
pass "the report never prompts and writes nothing"

# A dev checkout's version is flattened into the report's parentheses.
healthy_stubs
write_stub omarchy-version 'echo "dev (c33e5a2)"'
make_sockets "${desktop_sockets[@]}"
run_health
expect_line "$(row passed "Omarchy" "dev c33e5a2")" "a dev checkout's version does not nest parentheses"
pass "a dev checkout's version reads without nested parentheses"

# Warnings on stderr, as nmcli prints when NetworkManager was upgraded under
# it, do not fail a probe whose answer is fine.
healthy_stubs
write_stub nmcli 'echo "Warning: nmcli (1.54.0) and NetworkManager (1.52.0) versions don'\''t match." >&2; echo connected'
write_stub systemctl 'case "$*" in *is-active*) printf "active\nactive\n" ;; *--failed*) echo "Warning: The unit file changed on disk." >&2 ;; esac'
make_sockets "${desktop_sockets[@]}"
run_health
expect_line "$(row passed "$(t update.healthNetwork)")" "a warning on stderr does not fail the network probe"
expect_line "$(row passed "$(t update.healthSystemServices)")" "a warning on stderr is not read as a failed unit"
expect_line "$(row passed "$(t update.healthUserServices)")" "a warning on stderr is not read as a failed user unit"
pass "only stdout is read as a probe's answer"

healthy_stubs
write_stub omarchy-shell 'echo "omarchy-shell is not running" >&2; exit 1'
write_stub busctl 'echo "Call failed: The name is not activatable" >&2; exit 1'
write_stub wpctl 'echo "PipeWire '\''pipewire-0'\''"'
write_stub nmcli 'echo disconnected'
systemctl_stub "active active" "snapper-cleanup.service\ loaded\ failed\ failed\ Cleanup foo.mount\ loaded\ failed\ failed\ Foo" \
  "waybar.service\ loaded\ failed\ failed\ Bar"
write_stub pacman 'echo "error: missing '\''linux'\'' dependency for '\''mkinitcpio'\''"; exit 1'
write_stub omarchy-version 'exit 1'
make_sockets "${desktop_sockets[@]}"
run_health
(( status == 0 )) || fail "failed probes do not fail the report" "status $status"
expect_line "$(row passed "Hyprland")" "a failing system still passes what works"
expect_line "$(row failed "$(t update.healthShell)" "omarchy-shell is not running")" "a shell that does not answer fails with its reason"
expect_line "$(row failed "$(t update.healthNotifications)" "Call failed: The name is not activatable")" "a missing notification server fails"
expect_line "$(row failed "$(t update.healthAudio)" "$(t update.healthWireplumberDisconnected)")" "PipeWire without WirePlumber fails"
expect_line "$(row failed "$(t update.healthNetwork)" "$(t update.healthNetworkState disconnected)")" "a disconnected network fails with its state"
expect_line "$(row failed "$(t update.healthSystemServices)" "$(t update.healthMayPredate "snapper-cleanup.service foo.mount")")" \
  "without a list from before the update, failed system units fail and may predate it"
expect_line "$(row failed "$(t update.healthUserServices)" "$(t update.healthMayPredate "waybar.service")")" "failed user units are named"
expect_line "$(row failed "$(t update.healthPackageDatabase)" "error: missing 'linux' dependency for 'mkinitcpio'")" "a damaged package database fails with pacman's error"
expect_line "$(row failed "Omarchy" "$(t update.healthExitStatus 1)")" "a missing Omarchy version fails"
expect_line "$(t update.healthFailedChecks "$(t update.healthShell), $(t update.healthNotifications), $(t update.healthAudio), $(t update.healthNetwork), $(t update.healthSystemServices), $(t update.healthUserServices), $(t update.healthPackageDatabase), Omarchy")" \
  "the summary names every failed check"
! grep -qF -- "$rollback_line" "$test_tmp/out" || fail "without a snapshot from the update, no snapshot is offered" "$(cat "$test_tmp/out")"
pass "failed probes are named with their reasons"

OMARCHY_UPDATE_HEALTH_SNAPSHOT=0 run_health
! grep -qF -- "$rollback_line" "$test_tmp/out" || fail "an update that took no snapshot offers none" "$(cat "$test_tmp/out")"
OMARCHY_UPDATE_HEALTH_SNAPSHOT=1 run_health
expect_line "$rollback_line" \
  "an update that took a snapshot points at restoring it from the boot menu"
pass "the way back through the snapshot is offered only when the update took one"

# Units that had already failed before the update are noted, not failed.
mkdir -p "$test_tmp/baseline"
printf '%s\n' snapper-cleanup.service >"$test_tmp/baseline/system"
: >"$test_tmp/baseline/user"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline" run_health
expect_line "$(row failed "$(t update.healthSystemServices)" "foo.mount")" "a unit that failed during the update fails"
expect_line "$(row noted "$(t update.healthSystemServices)" "$(t update.healthFailedBefore "snapper-cleanup.service")")" \
  "a unit that had already failed is noted"
expect_line "$(row failed "$(t update.healthUserServices)" "waybar.service")" "a user unit that failed during the update fails"
systemctl_stub "active active" "snapper-cleanup.service\ loaded\ failed\ failed\ Cleanup"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline" run_health
expect_line "$(row passed "$(t update.healthSystemServices)")" "only units that had already failed do not fail the check"
expect_line "$(row noted "$(t update.healthSystemServices)" "$(t update.healthFailedBefore "snapper-cleanup.service")")" \
  "a unit that had already failed is still shown"
! grep -qF -- "$(t update.healthSystemServices)" <(grep -F -- "$failed_prefix" "$test_tmp/out") ||
  fail "a unit that had already failed is not a failed check" "$(cat "$test_tmp/out")"
pass "units that had failed before the update are noted apart from ones that failed during it"

# So are problems the package database already had: pacman -Dk prints them as
# errors, and only a new one fails the check.
printf '%s\n' "error: missing 'linux' dependency for 'mkinitcpio'" >"$test_tmp/baseline/packages"
write_stub pacman 'echo "error: missing '\''linux'\'' dependency for '\''mkinitcpio'\''" >&2; exit 1'
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline" run_health
expect_line "$(row passed "$(t update.healthPackageDatabase)")" "a problem the package database already had does not fail the check"
expect_line "$(row noted "$(t update.healthPackageDatabase)" "$(t update.healthProblemBefore "error: missing 'linux' dependency for 'mkinitcpio'")")" \
  "a problem the package database already had is noted"
write_stub pacman 'printf "%s\n" "error: missing '\''linux'\'' dependency for '\''mkinitcpio'\''" "error: '\''foo'\'' conflicts with '\''bar'\''" >&2; exit 1'
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline" run_health
expect_line "$(row failed "$(t update.healthPackageDatabase)" "error: 'foo' conflicts with 'bar'")" "a new package database problem fails the check"
# Up to three problems are named, old and new alike, not only the first of each.
printf '%s\n' "error: missing 'linux' dependency for 'mkinitcpio'" "error: missing 'glibc' dependency for 'bash'" >"$test_tmp/baseline/packages"
write_stub pacman 'printf "%s\n" "error: missing '\''linux'\'' dependency for '\''mkinitcpio'\''" "error: missing '\''glibc'\'' dependency for '\''bash'\''" "error: '\''foo'\'' conflicts with '\''bar'\''" "error: '\''baz'\'' conflicts with '\''qux'\''" >&2; exit 2'
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline" run_health
expect_line "$(row failed "$(t update.healthPackageDatabase)" "error: 'foo' conflicts with 'bar'; error: 'baz' conflicts with 'qux'")" \
  "every new package database problem is named"
expect_line "$(row noted "$(t update.healthPackageDatabase)" "$(t update.healthProblemBefore "error: missing 'linux' dependency for 'mkinitcpio'; error: missing 'glibc' dependency for 'bash'")")" \
  "every package database problem from before the update is named"
# Past three, the rest are counted, so many problems do not make one huge line.
printf "error: missing 'lib%s' dependency for 'app%s'\n" 1 1 2 2 3 3 4 4 >"$test_tmp/baseline/packages"
write_stub pacman 'for n in 1 2 3 4; do echo "error: missing '\''lib$n'\'' dependency for '\''app$n'\''"; done >&2
for n in 1 2 3 4 5; do echo "error: '\''foo$n'\'' conflicts with '\''bar$n'\''"; done >&2; exit 2'
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline" run_health
expect_line "$(row failed "$(t update.healthPackageDatabase)" "$(t update.healthAndMore "error: 'foo1' conflicts with 'bar1'; error: 'foo2' conflicts with 'bar2'; error: 'foo3' conflicts with 'bar3'" 2)")" \
  "past three new package database problems, the rest are counted"
expect_line "$(row noted "$(t update.healthPackageDatabase)" "$(t update.healthProblemBefore "$(t update.healthAndMore "error: missing 'lib1' dependency for 'app1'; error: missing 'lib2' dependency for 'app2'; error: missing 'lib3' dependency for 'app3'" 1)")")" \
  "past three package database problems from before the update, the rest are counted"
pass "package database problems from before the update are noted apart from new ones"

# A notification server the user turned off in the shell is not missing. One
# the shell still has on, and that does not answer, still fails.
healthy_stubs
write_stub busctl 'echo "Call failed: The name is not activatable" >&2; exit 1'
write_stub omarchy-shell "case \"\$*\" in *listPlugins*) echo '[{\"id\":\"omarchy.notifications\",\"enabled\":false}]' ;; *) echo pong ;; esac"
make_sockets "${desktop_sockets[@]}"
run_health
expect_line "$(row skipped "$(t update.healthNotifications)" "$(t update.healthNotificationsOff)")" "a notification server turned off in the shell is skipped"
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "a notification server turned off is not a failure" "$(cat "$test_tmp/out")"
write_stub omarchy-shell "case \"\$*\" in *listPlugins*) echo '[{\"id\":\"omarchy.notifications\",\"enabled\":true}]' ;; *) echo pong ;; esac"
run_health
expect_line "$(row failed "$(t update.healthNotifications)" "Call failed: The name is not activatable")" "a notification server the shell has on that does not answer fails"
write_stub omarchy-shell "case \"\$*\" in *listPlugins*) echo '[{\"id\":\"omarchy.notifications\",\"enabled\":false},{\"id\":\"user.notifications\",\"clonedFrom\":\"omarchy.notifications\",\"enabled\":true}]' ;; *) echo pong ;; esac"
run_health
expect_line "$(row failed "$(t update.healthNotifications)" "Call failed: The name is not activatable")" "an enabled clone of omarchy.notifications that does not answer still fails"
pass "notifications turned off are skipped, and one turned on (or replaced by an enabled clone) that does not answer fails"

# Every probe runs whatever Hyprland says: the shell and notifications need
# only the Wayland display and the user bus.
healthy_stubs
write_stub hyprctl 'echo "Couldn'\''t connect to the Hyprland socket" >&2; exit 4'
make_sockets "${desktop_sockets[@]}"
run_health
expect_line "$(row failed "Hyprland" "Couldn't connect to the Hyprland socket")" "a Hyprland that does not answer fails"
expect_line "$(row passed "$(t update.healthShell)")" "the shell is still pinged when Hyprland does not answer"
expect_line "$(row passed "$(t update.healthNotifications)")" "notifications are still checked when Hyprland does not answer"
pass "a Hyprland that does not answer does not hide the probes after it"

# A signature left over from an earlier session, or none at all, is replaced
# by the newest instance whose socket is still there.
healthy_stubs
make_sockets hypr/older/.socket.sock hypr/live/.socket.sock hypr/stale/.socket2.sock wayland-1 bus pipewire-0
touch -h -d '2 hours ago' "$runtime_dir/hypr/older/.socket.sock"
touch -h -d '1 hour ago' "$runtime_dir/hypr/live/.socket.sock"
for signature in stale ""; do
  run_health "$signature"
  expect_line "$(row passed "Hyprland")" "a ${signature:-missing} signature finds the running instance"
  [[ $(cat "$CALL_LOG.hypr") == "live" ]] ||
    fail "a ${signature:-missing} signature asks the newest instance with a socket" "$(cat "$CALL_LOG.hypr")"
done
pass "a stale or missing signature finds the running Hyprland instance"

# Non-PAM SSH, such as Tailscale SSH, leaves XDG_RUNTIME_DIR unset while the
# desktop runs. The report recovers the directory from the user manager, as
# omarchy-restart-shell does, and probes the running session instead of
# skipping it.
healthy_stubs
systemctl_stub "active active" "" "" "XDG_RUNTIME_DIR=$runtime_dir"
make_sockets "${desktop_sockets[@]}"
HEALTH_NO_RUNTIME= run_health ""
for line in \
  "$(row passed "Hyprland")" \
  "$(row passed "$(t update.healthShell)")" \
  "$(row passed "$(t update.healthNotifications)")" \
  "$(row passed "$(t update.healthAudio)")" \
  "$(row passed "$(t update.healthUserServices)")"; do
  expect_line "$line" "an SSH login without XDG_RUNTIME_DIR still probes the running desktop"
done
[[ $(cat "$CALL_LOG.hypr") == "instance" ]] ||
  fail "an SSH login without XDG_RUNTIME_DIR asks the running Hyprland instance" "$(cat "$CALL_LOG.hypr" 2>/dev/null)"
grep -q '^systemctl --user show-environment' "$CALL_LOG" ||
  fail "the runtime directory is recovered from the user manager" "$(cat "$CALL_LOG")"
pass "an SSH login without XDG_RUNTIME_DIR recovers it and probes the desktop"

# A TTY or SSH login has the socket-activated PipeWire socket and the user bus,
# but no desktop, and PipeWire not running. Nothing that needs those is asked,
# and nothing is started by asking.
healthy_stubs
systemctl_stub "inactive inactive"
make_sockets bus pipewire-0
run_health ""
(( status == 0 )) || fail "an update from a TTY reports success" "status $status"
for line in \
  "$(row skipped "Hyprland" "$(t update.healthNoHyprland)")" \
  "$(row skipped "$(t update.healthShell)" "$(t update.healthNoWayland)")" \
  "$(row skipped "$(t update.healthNotifications)" "$(t update.healthNoWayland)")" \
  "$(row skipped "$(t update.healthAudio)" "$(t update.healthPipewireStopped)")" \
  "$(row passed "$(t update.healthNetwork)")" \
  "$(row passed "$(t update.healthSystemServices)")" \
  "$(row passed "$(t update.healthUserServices)")" \
  "$(row passed "$(t update.healthPackageDatabase)")"; do
  expect_line "$line" "a TTY update skips what needs the desktop and checks the rest"
done
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "skipped probes are not failures" "$(cat "$test_tmp/out")"
for command in hyprctl omarchy-shell busctl wpctl; do
  ! called "$command" || fail "a TTY update does not run $command" "$(cat "$CALL_LOG")"
done
pass "a TTY login's sockets do not make the report start PipeWire or ask for a desktop"

make_sockets
run_health ""
expect_line "$(row skipped "$(t update.healthAudio)" "$(t update.healthNoUserBus)")" "without a user bus, audio is skipped"
expect_line "$(row skipped "$(t update.healthUserServices)" "$(t update.healthNoUserBus)")" "without a user bus, user units are skipped"
! grep -q '^systemctl --user ' "$CALL_LOG" || fail "without a user bus the user manager is not asked" "$(cat "$CALL_LOG")"
pass "without a user bus, the probes that need it are skipped"

# A compositor that crashed leaves its sockets behind. An update run from a
# TTY to recover from that finds them, but no live Hyprland behind them, and
# skips what needs the desktop instead of failing it.
healthy_stubs
HYPR_PID=$(dead_pid) make_sockets "${desktop_sockets[@]}"
HEALTH_WAYLAND_DISPLAY=wayland-1 run_health instance
for line in \
  "$(row skipped "Hyprland" "$(t update.healthNoHyprland)")" \
  "$(row skipped "$(t update.healthShell)" "$(t update.healthNoWayland)")" \
  "$(row skipped "$(t update.healthNotifications)" "$(t update.healthNoWayland)")"; do
  expect_line "$line" "sockets a crashed compositor left behind are no desktop"
done
for command in hyprctl omarchy-shell busctl; do
  ! called "$command" || fail "sockets a crashed compositor left behind do not make the report run $command" "$(cat "$CALL_LOG")"
done
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "a crashed compositor's leftovers are not failures" "$(cat "$test_tmp/out")"
pass "sockets a crashed compositor left behind are skipped, not failed"

# A live instance is still found next to a dead one.
healthy_stubs
make_sockets hypr/dead/.socket.sock hypr/live/.socket.sock wayland-1 bus pipewire-0
printf '%s\nwayland-1\n' "$(dead_pid)" >"$runtime_dir/hypr/dead/hyprland.lock"
touch -h -d '1 hour ago' "$runtime_dir/hypr/live/.socket.sock"
run_health dead
expect_line "$(row passed "Hyprland")" "a dead signature falls back to the live instance"
[[ $(cat "$CALL_LOG.hypr") == "live" ]] || fail "a dead signature asks the live instance, not a newer dead one" "$(cat "$CALL_LOG.hypr")"
pass "a dead instance is passed over for the live one, even when its socket is newer"

# PipeWire or NetworkManager that had already failed before the update is
# noted under Audio or Network, as under the services checks, and does not
# bring up the rollback advice.
healthy_stubs
systemctl_stub "failed active"
make_sockets "${desktop_sockets[@]}"
mkdir -p "$test_tmp/baseline-audio"
: >"$test_tmp/baseline-audio/system"
printf '%s\n' pipewire.service >"$test_tmp/baseline-audio/user"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline-audio" OMARCHY_UPDATE_HEALTH_SNAPSHOT=1 run_health
expect_line "$(row noted "$(t update.healthAudio)" "$(t update.healthFailedBefore "pipewire.service")")" "a PipeWire that had already failed is noted under Audio"
! grep -qF -- "$failed_prefix" "$test_tmp/out" && ! grep -qF -- "$rollback_line" "$test_tmp/out" || fail "a unit that failed before the update brings up no rollback advice" "$(cat "$test_tmp/out")"
: >"$test_tmp/baseline-audio/user"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline-audio" OMARCHY_UPDATE_HEALTH_SNAPSHOT=1 run_health
expect_line "$(row failed "$(t update.healthAudio)" "$(t update.healthAudioUnits failed active)")" "a PipeWire that failed during the update still fails Audio"
pass "a PipeWire that had already failed is noted under Audio, one that failed during the update fails it"

# The states of NetworkManager and systemd-networkd are the words of $1.
network_systemctl() {
  write_stub systemctl "case \"\$*\" in
  *is-active*NetworkManager*) printf '%s\n' $1; exit 3 ;;
  *is-active*) printf '%s\n' active active ;;
esac"
}
healthy_stubs
write_stub nmcli 'echo "Error: NetworkManager is not running." >&2; exit 8'
network_systemctl "failed inactive"
make_sockets "${desktop_sockets[@]}"
printf '%s\n' NetworkManager.service >"$test_tmp/baseline-audio/system"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline-audio" OMARCHY_UPDATE_HEALTH_SNAPSHOT=1 run_health
expect_line "$(row noted "$(t update.healthNetwork)" "$(t update.healthFailedBefore "NetworkManager.service")")" "a NetworkManager that had already failed is noted under Network"
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "a NetworkManager that failed before the update is no failed check" "$(cat "$test_tmp/out")"
network_systemctl "active inactive"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline-audio" run_health
expect_line "$(row failed "$(t update.healthNetwork)" "Error: NetworkManager is not running.")" "an nmcli that does not answer fails Network once NetworkManager has recovered"
network_systemctl "failed inactive"
: >"$test_tmp/baseline-audio/system"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline-audio" run_health
expect_line "$(row failed "$(t update.healthNetwork)" "Error: NetworkManager is not running.")" "a NetworkManager that failed during the update still fails Network"
pass "a NetworkManager that had already failed is noted under Network; one that failed during the update, or recovered without answering, fails it"

# A cloud image: systemd-networkd runs the network and NetworkManager is off,
# so nmcli is not asked. Beside a running networkd, a NetworkManager that
# failed still fails the check.
healthy_stubs
write_stub nmcli 'echo "Error: NetworkManager is not running." >&2; exit 8'
network_systemctl "inactive active"
run_health
expect_line "$(row skipped "$(t update.healthNetwork)" "$(t update.healthNetworkd)")" "a network systemd-networkd manages is skipped"
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "a machine on systemd-networkd has no failed check" "$(cat "$test_tmp/out")"
! grep -q '^nmcli ' "$CALL_LOG" || fail "nmcli is not asked when systemd-networkd manages the network" "$(cat "$CALL_LOG")"
network_systemctl "failed active"
run_health
expect_line "$(row failed "$(t update.healthNetwork)" "Error: NetworkManager is not running.")" "a failed NetworkManager beside systemd-networkd still fails Network"
network_systemctl "inactive inactive"
run_health
expect_line "$(row failed "$(t update.healthNetwork)" "Error: NetworkManager is not running.")" "a stopped NetworkManager with nothing in its place fails Network"
pass "Network is skipped where systemd-networkd manages it, and fails when NetworkManager failed or nothing runs"

# Ctrl-C stops the report, not what runs it: the probe under way finishes
# and reports (here a Hyprland that does not answer, the usual reason to press
# it), the rest are skipped, the summary still prints, and it exits 0.
healthy_stubs
write_stub hyprctl ': >"$CALL_LOG.hypr-started"; sleep 2; echo "Couldn'\''t connect to the Hyprland socket" >&2; exit 4'
make_sockets "${desktop_sockets[@]}"
rm -f "$CALL_LOG.hypr-started" "$test_tmp/health.pid" "$test_tmp/status"
# Job control on, so the backgrounded run does not start with SIGINT ignored
# the way a plain background job does; a real Ctrl-C reaches a foreground job.
set -m
HEALTH_PIDFILE="$test_tmp/health.pid" run_health &
health_runner=$!
set +m
for _ in $(seq 100); do
  [[ -e $CALL_LOG.hypr-started && -s $test_tmp/health.pid ]] && break
  sleep 0.1
done
[[ -e $CALL_LOG.hypr-started ]] || fail "the Hyprland probe started" "$(cat "$CALL_LOG")"
kill -INT "$(cat "$test_tmp/health.pid")"
wait "$health_runner"
status=$(<"$test_tmp/status")
(( status == 0 )) || fail "a report stopped with Ctrl-C exits 0" "status $status"
expect_line "$(row failed "Hyprland" "Couldn't connect to the Hyprland socket")" "the probe under way when Ctrl-C came still reports"
expect_line "  $(t update.healthInterrupted)" "Ctrl-C says the report stopped early"
expect_line "$(t update.healthFailedChecks "Hyprland")" "the probe under way counts in the summary"
! grep -qxF -- "$(row passed "$(t update.healthNetwork)")" "$test_tmp/out" || fail "Ctrl-C skips the probes after the one under way" "$(cat "$test_tmp/out")"
pass "Ctrl-C stops the report early, keeps the probe under way, and still prints its summary"

# Runs the report and presses Ctrl-C once the stub of $1 has started, which it
# says by creating $CALL_LOG.started.
interrupt_during() {
  rm -f "$CALL_LOG.started" "$test_tmp/health.pid"
  set -m
  HEALTH_PIDFILE="$test_tmp/health.pid" run_health &
  health_runner=$!
  set +m
  for _ in $(seq 100); do
    [[ -e $CALL_LOG.started && -s $test_tmp/health.pid ]] && break
    sleep 0.1
  done
  [[ -e $CALL_LOG.started ]] || fail "the $1 probe started" "$(cat "$CALL_LOG")"
  kill -INT "$(cat "$test_tmp/health.pid")"
  wait "$health_runner"
}

# A check that says more about its probe, or asks a second one, still reports
# when Ctrl-C comes during the first.
healthy_stubs
write_stub busctl ': >"$CALL_LOG.started"; sleep 1; echo "Call failed: no answer" >&2; exit 1'
make_sockets "${desktop_sockets[@]}"
interrupt_during busctl
expect_line "$(row failed "$(t update.healthNotifications)" "Call failed: no answer")" "a notification server that did not answer before Ctrl-C still fails"
expect_line "$(t update.healthFailedChecks "$(t update.healthNotifications)")" "it counts in the summary"
healthy_stubs
write_stub pacman ': >"$CALL_LOG.started"; sleep 1; printf "error: %s\n" old new >&2; exit 1'
printf 'error: old\n' >"$test_tmp/baseline-audio/packages"
OMARCHY_UPDATE_HEALTH_BASELINE="$test_tmp/baseline-audio" interrupt_during pacman
rm "$test_tmp/baseline-audio/packages"
expect_line "$(row failed "$(t update.healthPackageDatabase)" "error: new")" "a package problem found before Ctrl-C still fails"
expect_line "$(row noted "$(t update.healthPackageDatabase)" "$(t update.healthProblemBefore "error: old")")" "the problem from before the update is still noted beside it"
pass "Ctrl-C drops no row of the check under way"

# Tiny runs Hyprland with no shell and no notification server, by design.
healthy_stubs
make_sockets "${desktop_sockets[@]}"
: >"$runtime_dir/omarchy-tiny"
OMARCHY_UPDATE_HEALTH_SNAPSHOT=1 run_health
expect_line "$(row passed "Hyprland")" "Tiny's Hyprland is still checked"
expect_line "$(row skipped "$(t update.healthShell)" "$(t update.healthTiny)")" "Tiny's missing shell is skipped"
expect_line "$(row skipped "$(t update.healthNotifications)" "$(t update.healthTiny)")" "Tiny's missing notification server is skipped"
for command in omarchy-shell busctl; do
  ! called "$command" || fail "Tiny does not make the report run $command" "$(cat "$CALL_LOG")"
done
! grep -qF -- "$failed_prefix" "$test_tmp/out" || fail "Tiny is no failed check" "$(cat "$test_tmp/out")"
pass "Tiny skips the shell and notifications instead of failing them"

# The shell is asked on the display a live Hyprland serves, not on a stray
# socket left from another session, inherited or newest.
healthy_stubs
write_stub omarchy-shell 'printf "%s\n" "${WAYLAND_DISPLAY:-}" >>"$CALL_LOG.display"; echo pong'
make_sockets "${desktop_sockets[@]}" wayland-2
for inherited in wayland-2 ""; do
  rm -f "$CALL_LOG.display"
  HEALTH_WAYLAND_DISPLAY=$inherited run_health
  [[ $(sort -u "$CALL_LOG.display") == "wayland-1" ]] ||
    fail "the shell is asked on the live display (inherited: ${inherited:-none})" "$(cat "$CALL_LOG.display")"
done
pass "the shell is asked on the display the live Hyprland serves"

# Run on its own, with no list from before an update, every problem pacman
# found is listed, up to three and then counted.
healthy_stubs
write_stub pacman 'printf "error: missing '\''lib%s'\'' dependency for '\''app%s'\''\n" 1 1 2 2 3 3 4 4 >&2; exit 1'
make_sockets "${desktop_sockets[@]}"
run_health
expect_line "$(row failed "$(t update.healthPackageDatabase)" "$(t update.healthAndMore "error: missing 'lib1' dependency for 'app1'; error: missing 'lib2' dependency for 'app2'; error: missing 'lib3' dependency for 'app3'" 1)")" "a standalone run lists the package problems"
pass "a standalone run lists every package database problem, up to three"

# A display named by an absolute path has its socket outside the runtime
# directory, and is still the session's desktop to check.
make_sockets bus
python3 -c 'import socket, sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' "$test_tmp/display"
HEALTH_WAYLAND_DISPLAY="$test_tmp/display" run_health ""
expect_line "$(row passed "$(t update.healthShell)")" "a display named by its socket's path has its shell checked"
expect_line "$(row passed "$(t update.healthNotifications)")" "a display named by its socket's path has its notifications checked"
rm -f "$test_tmp/display"
HEALTH_WAYLAND_DISPLAY="$test_tmp/display" run_health ""
expect_line "$(row skipped "$(t update.healthShell)" "$(t update.healthNoWayland)")" "a display whose socket is gone is no desktop"
pass "a display named by an absolute path is checked where its socket is"

healthy_stubs
systemctl_stub "failed inactive"
make_sockets "${desktop_sockets[@]}"
run_health
expect_line "$(row failed "$(t update.healthAudio)" "$(t update.healthAudioUnits failed inactive)")" "a failed PipeWire fails"
systemctl_stub "active inactive"
run_health
expect_line "$(row failed "$(t update.healthAudio)" "$(t update.healthWireplumberStopped)")" "PipeWire without its session manager fails"
! called wpctl || fail "PipeWire that is not fully running is not asked" "$(cat "$CALL_LOG")"
pass "a failed or half-running audio stack fails without being asked"

# A probed command that is missing fails with the reason and the rest still run.
healthy_stubs
rm "$stub_bin/pacman"
make_sockets "${desktop_sockets[@]}"
health_path="$stub_bin:$tools_bin"
run_health
health_path="$stub_bin:$ROOT/bin:/usr/bin:/bin"
(( status == 0 )) || fail "a missing command does not fail the report" "status $status"
grep -qF -- "$(row failed "$(t update.healthPackageDatabase)") (" "$test_tmp/out" &&
  grep -F -- "$(row failed "$(t update.healthPackageDatabase)") (" "$test_tmp/out" | grep -q "pacman" ||
  fail "a missing command fails its probe and names it" "$(cat "$test_tmp/out")"
expect_line "$(row passed "Omarchy" "4.0.0")" "the probes after a missing command still run"
pass "a missing command fails its probe and the rest still run"

# A wedged service is reported once the probe timeout runs out, not waited on.
# A timeout of 0 would wait forever, and one that is not a number would fail
# every probe; both fall back to the default. Those fallback runs each wait
# the full default out, so all four runs go side by side, each with its own
# output, call log and status. How long they take is not measured: a slow
# machine would fail that, and a probe left to finish answers differently.
healthy_stubs
write_stub nmcli 'exec sleep 30'
make_sockets "${desktop_sockets[@]}"
cp -a "$stub_bin" "$test_tmp/bin-fallback"
# This one ignores TERM, and says so if it was left to finish.
write_stub pacman 'trap "" TERM; sleep 15; : >"$CALL_LOG.outlived"'

timed_run() {
  local run="$1" timeout="$2"

  HEALTH_RUN="-$run" OMARCHY_UPDATE_HEALTH_TIMEOUT=$timeout run_health
  echo "$status" >"$test_tmp/result-$run"
}

timed_run hang 1 &
for timeout in 0 abc 1x; do
  health_path="$test_tmp/bin-fallback:$ROOT/bin:/usr/bin:/bin" timed_run "fallback-$timeout" "$timeout" &
done
wait

HEALTH_RUN=-hang
read -r status <"$test_tmp/result-hang"
(( status == 0 )) || fail "a probe that times out does not fail the report" "status $status"
expect_line "$(row failed "$(t update.healthNetwork)" "$(t update.healthNoAnswer 1)")" "a probe that hangs fails with the timeout"
expect_line "$(row failed "$(t update.healthPackageDatabase)" "$(t update.healthNoAnswer 1)")" "a probe that ignores TERM is reported as no answer"
[[ ! -e $CALL_LOG-hang.outlived ]] || fail "a probe that ignores TERM is killed"
expect_line "$(row passed "$(t update.healthSystemServices)")" "the probes after a timeout still run"
pass "a probe that hangs fails at the timeout and the rest still run"

for timeout in 0 abc 1x; do
  HEALTH_RUN="-fallback-$timeout"
  expect_line "$(row failed "$(t update.healthNetwork)" "$(t update.healthNoAnswer 5)")" "a timeout of $timeout falls back to 5 seconds"
  expect_line "$(row passed "$(t update.healthPackageDatabase)")" "a timeout of $timeout does not fail the probes that answer"
done
unset HEALTH_RUN
pass "a timeout that is not a positive number falls back to the default"

# What the report writes itself follows the language through omarchy-i18n,
# and the names still line up in one column when the words for the results
# differ in length from the English ones. A key the language has not
# translated stays English.
i18n_root="$test_tmp/i18n-root"
mkdir -p "$i18n_root/default/i18n/en" "$i18n_root/default/i18n/de" "$test_tmp/home/.config/omarchy"
cp "$ROOT/default/i18n/en/cli.json" "$i18n_root/default/i18n/en/"
cp "$ROOT/default/i18n/locales.json" "$ROOT/default/i18n/plural.jq" "$i18n_root/default/i18n/"
cat >"$i18n_root/default/i18n/de/cli.json" <<'JSON'
{
  "update.health": "Systemzustand wird geprüft",
  "update.healthPassed": "bestanden",
  "update.healthNetwork": "Netzwerk",
  "update.healthAndMore": {
    "one": "%1; und %2 weiteres",
    "other": "%1; und %2 weitere"
  }
}
JSON
echo de >"$test_tmp/home/.config/omarchy/language"
healthy_stubs
write_stub pacman 'echo "error: damaged" >&2; exit 1'
make_sockets "${desktop_sockets[@]}"
for count in 4 5; do
  write_stub pacman "printf 'error: %s\\n' \$(seq $count) >&2; exit 1"
  HEALTH_OMARCHY_PATH="$i18n_root" run_health
  more="1 weiteres"
  (( count == 4 )) || more="2 weitere"
  grep -qF "error: 1; error: 2; error: 3; und $more)" "$test_tmp/out" || fail "the count of further problems takes the language's plural form" "$(cat "$test_tmp/out")"
done
write_stub pacman 'echo "error: damaged" >&2; exit 1'
HEALTH_OMARCHY_PATH="$i18n_root" run_health
rm "$test_tmp/home/.config/omarchy/language"
de_passed="bestanden"
de_width=${#de_passed}
for key in update.healthFailed update.healthSkipped update.healthNoted; do
  (( ${#msg[$key]} <= de_width )) || de_width=${#msg[$key]}
done
expect_line "Systemzustand wird geprüft" "the heading follows the language"
expect_line "$(printf '  %s%*s%s' "$de_passed" "$(( de_width + 2 - ${#de_passed} ))" "" "Netzwerk")" "a longer word for a result keeps two spaces before the name"
expect_line "$(printf '  %s%*s%s' "$de_passed" "$(( de_width + 2 - ${#de_passed} ))" "" "$(t update.healthAudio)")" "a name the language has not translated stays English"
expect_line "$(printf '  %s%*s%s (%s)' "${msg[update.healthFailed]}" "$(( de_width + 2 - ${#msg[update.healthFailed]} ))" "" "$(t update.healthPackageDatabase)" "error: damaged")" "an English word for a result lines up with the translated ones"
pass "the report's own text follows the language"
