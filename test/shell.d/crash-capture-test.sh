#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMPDIR/bin"
SYSTEMCTL_LOG="$TMPDIR/systemctl-log"

cat >"$TMPDIR/bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SYSTEMCTL_LOG"
SH

cat >"$TMPDIR/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
exit 0
SH

chmod +x "$TMPDIR/bin/systemctl" "$TMPDIR/bin/omarchy-notification-send"

test_home="$TMPDIR/home"
flag="$test_home/.local/state/omarchy/toggles/crash-capture-off"

toggle_crash_capture() {
  PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
  SYSTEMCTL_LOG="$SYSTEMCTL_LOG" \
  HOME="$test_home" \
    "$ROOT/bin/omarchy-toggle-crash-capture"
}

toggle_crash_capture
[[ -f $flag ]] || fail "crash capture toggle disables the watcher"
grep -Fqx -- "--user stop omarchy-crash-watch.service" "$SYSTEMCTL_LOG" ||
  fail "crash capture toggle stops the running watcher, so disabling takes effect before the next login"
pass "crash capture toggle disables the watcher"

: >"$SYSTEMCTL_LOG"
toggle_crash_capture
[[ ! -f $flag ]] || fail "crash capture toggle re-enables the watcher"
grep -Fqx -- "--user start omarchy-crash-watch.service" "$SYSTEMCTL_LOG" ||
  fail "crash capture toggle starts the watcher, so enabling takes effect before the next login"
pass "crash capture toggle re-enables the watcher"

require_command jq

# The per-program mute, driven through the real watcher with a stubbed journal:
# these prove what a person sees -- a toast arriving or not -- where asserting
# that a flag file was read would prove only that a flag file was read.
watch_bin="$TMPDIR/watch-bin"
watch_home="$TMPDIR/watch-home"
NOTIFY_LOG="$TMPDIR/notify-log"
JOURNAL_ENTRIES="$TMPDIR/journal-entries"

mkdir -p "$watch_bin" "$watch_home"

cat >"$watch_bin/journalctl" <<'SH'
#!/bin/bash
cat "$JOURNAL_ENTRIES"
SH

cat >"$watch_bin/omarchy-default-agent" <<'SH'
#!/bin/bash
[[ -n ${FAKE_AGENT-claude} ]] && echo "${FAKE_AGENT-claude}"
exit 0
SH

cat >"$watch_bin/omarchy-notification-wait" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$watch_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFY_LOG"
SH

cat >"$watch_bin/systemctl" <<'SH'
#!/bin/bash
printf 'OOMPolicy=%s\nActiveState=%s\n' "${FAKE_OOM_POLICY:-stop}" "${FAKE_ACTIVE_STATE:-inactive}"
SH

cat >"$watch_bin/xdg-terminal-exec" <<'SH'
#!/bin/bash
[[ ${1:-} == "--print-id" && -n ${FAKE_TERMINAL_ID:-} ]] && printf '%s\n' "$FAKE_TERMINAL_ID"
SH

chmod +x "$watch_bin/journalctl" "$watch_bin/omarchy-default-agent" \
  "$watch_bin/omarchy-notification-wait" "$watch_bin/omarchy-notification-send" \
  "$watch_bin/systemctl" "$watch_bin/xdg-terminal-exec"

reset_entries() {
  : >"$JOURNAL_ENTRIES"
}

# The sender fields journald stamps for a real core dump. Everything else in a
# fixture is what the entry claims; these say who actually wrote it.
coredump_id=fc2e22bc6ee647b6b90729ab34a250b1
coredump_exe=/usr/lib/systemd/systemd-coredump
coredump_unit=systemd-coredump@2-8193-69949_72347-0.service
coredumpd_unit=systemd-coredumpd.service
systemd_exe=/usr/lib/systemd/systemd

# One core dump as systemd-coredump journals it. The UID must be this user's, or
# the watcher discards it as somebody else's crash before anything under test.
crash_entry_at() {
  local comm="$1" exe="$2" pid="$3" signal="$4" ts="$5"
  local sender_unit="${6:-$coredump_unit}"

  jq -cn --arg id "$coredump_id" --arg uid "$UID" --arg comm "$comm" --arg exe "$exe" \
    --arg pid "$pid" --arg signal "$signal" --arg ts "$ts" \
    --arg sender_exe "$coredump_exe" --arg sender_unit "$sender_unit" \
    '{MESSAGE_ID: $id, _UID: $uid, _EXE: $sender_exe,
      _SYSTEMD_UNIT: $sender_unit, _SYSTEMD_USER_UNIT: null,
      COREDUMP_COMM: $comm, COREDUMP_PID: $pid, COREDUMP_EXE: $exe,
      COREDUMP_SIGNAL_NAME: $signal}
     + (if $ts != "" then {COREDUMP_TIMESTAMP: $ts} else {} end)' >>"$JOURNAL_ENTRIES"
}

crash_entry() {
  crash_entry_at "$1" "$2" 4242 SIGSEGV ""
}

# A crash entry written by something other than systemd-coredump. The sender
# fields are what journald would stamp for that writer, so this is the shape a
# forged entry actually takes on the wire.
forged_crash_entry() {
  local sender_exe="$1" sender_unit="$2" sender_user_unit="$3" comm="$4" exe="$5"

  jq -cn --arg id "$coredump_id" --arg uid "$UID" --arg comm "$comm" --arg exe "$exe" \
    --arg sender_exe "$sender_exe" --arg sender_unit "$sender_unit" \
    --arg sender_user_unit "$sender_user_unit" \
    '{MESSAGE_ID: $id, _UID: $uid, _EXE: $sender_exe,
      _SYSTEMD_UNIT: $sender_unit, _SYSTEMD_USER_UNIT: $sender_user_unit,
      COREDUMP_COMM: $comm, COREDUMP_PID: "4242", COREDUMP_EXE: $exe,
      COREDUMP_SIGNAL_NAME: "SIGSEGV"}' >>"$JOURNAL_ENTRIES"
}

# The stubbed journalctl ends after the entries, so the watcher's loop ends too.
# Its exit status is asserted rather than discarded: a watcher that dies on a
# muted crash notifies about nothing afterwards, which every assertion below
# that expects silence would otherwise read as success.
run_watch() {
  local status=0

  : >"$NOTIFY_LOG"

  OMARCHY_PATH="$ROOT" \
  PATH="$watch_bin:$ROOT/bin:$PATH" \
  JOURNAL_ENTRIES="$JOURNAL_ENTRIES" \
  NOTIFY_LOG="$NOTIFY_LOG" \
  HOME="$watch_home" \
    "$ROOT/bin/omarchy-crash-watch" || status=$?

  (( status == 0 )) ||
    fail "the watcher exited $status rather than carrying on, so a mute takes the service down with it"
}

# Through the real command rather than writing the flag by hand: these assertions
# are then the guard that the thing the diagnosis runs and the thing the watcher
# reads have not drifted apart.
mute() {
  HOME="$watch_home" PATH="$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-crash-mute" "$1" "$2" >/dev/null
}

announced() {
  grep -Fq "Process crashed: $1" "$NOTIFY_LOG"
}

reset_entries
crash_entry hyprland /usr/bin/hyprland
run_watch
announced hyprland ||
  fail "a crash nobody muted still announces itself"
pass "a crash nobody muted still announces itself"

mute hyprland on
run_watch
! announced hyprland ||
  fail "muting a program stops the crash notifications the diagnosis offered to stop"
pass "muting a program stops its crash notifications"

reset_entries
crash_entry nautilus /usr/bin/nautilus
run_watch
announced nautilus ||
  fail "muting one program silences every other program, which is the global toggle's job and not this one's"
pass "muting one program leaves every other program announcing"

mute hyprland off
reset_entries
crash_entry hyprland /usr/bin/hyprland
run_watch
announced hyprland ||
  fail "un-muting a program brings its crash notifications back"
pass "un-muting a program brings its crash notifications back"

reset_entries
crash_entry cmTC_ec671 "/tmp/my project/CMakeFiles/CMakeScratch/TryCompile-AbC123/cmTC_ec671"
crash_entry cmTC_0bdb3 /tmp/build/CMakeFiles/CMakeScratch/TryCompile-DeF456/Debug/cmTC_0bdb3
crash_entry cmTC_c0ffe /tmp/build/CMakeFiles/CMakeTmp/cmTC_c0ffe
crash_entry cmTC_ec671 /usr/local/bin/cmTC_ec671
run_watch
! grep -Fq "/CMakeFiles/" "$NOTIFY_LOG" ||
  fail "CMake try_run probes should not raise crash notifications"
grep -Fq "/usr/local/bin/cmTC_ec671" "$NOTIFY_LOG" ||
  fail "a binary with the same name outside CMake's probe directories still announces"
pass "only CMake probe paths suppress crash notifications"

# The diagnosis tells the user to mute the name the toast showed them, so the
# toast has to show the name the watcher checks. COMM is truncated to 15
# characters and the executable's basename is not, and announcing the truncated
# one would leave a dutifully-followed mute matching nothing forever.
reset_entries
crash_entry chromium-browse /usr/lib/chromium/chromium-browser
run_watch
announced chromium-browser ||
  fail "the toast announces a name the mute cannot be keyed on, so following the diagnosis mutes nothing"
pass "the toast announces the name the mute is keyed on"

mute chromium-browser on
run_watch
! announced chromium-browser ||
  fail "the mute is keyed on the name the notification announced, not on the truncated COMM"
pass "muting the announced name silences a program whose COMM was truncated"

# A muted crash must not end the watcher. Restart=always would paper over it
# with a five-second gap, and the watcher restarts on `journalctl -n 0`, which
# never replays the crashes it missed while it was away.
reset_entries
crash_entry chromium-browse /usr/lib/chromium/chromium-browser
crash_entry nautilus /usr/bin/nautilus
run_watch
announced nautilus ||
  fail "a muted crash stops the watcher reading the journal, losing every crash after it"
pass "a muted crash does not stop the watcher reading the next one"

# A process can set its own comm to anything prctl takes, slashes included, and
# a crash with no recorded executable falls back to it. A name that climbed out
# of crash-ignore/ would let a crashing program silence itself against an
# unrelated flag -- and have the diagnosis write one there on the user's behalf.
# The fixture carries two slashes so that dropping only the first is not mistaken
# for dropping all of them.
reset_entries
crash_entry a/../bar-off -
sibling_flag="$watch_home/.local/state/omarchy/toggles/bar-off"
touch "$sibling_flag"
run_watch
announced bar-off ||
  fail "a comm that climbs out of crash-ignore/ reads an unrelated toggle, letting a crash suppress its own notification"
pass "a comm that climbs out of crash-ignore/ cannot reach an unrelated toggle"
rm -f "$sibling_flag"

# Stripping to the last component does not always leave a component. An empty
# name is no kind of array subscript and no kind of toast, and a dot component
# names a directory the mute would touch and then never match.
for empty_comm in / a/ . ..; do
  reset_entries
  crash_entry "$empty_comm" -
  run_watch
  announced unknown ||
    fail "a comm of '$empty_comm' leaves no usable name, so the toast cannot say what crashed and the mute has nothing to key on"
done
pass "a comm that strips down to nothing or a dot still announces under a name a mute can use"

# An empty comm is not a missing entry. Tab is IFS whitespace, so an empty field
# collapses and every field after it shifts along one -- the pid becomes a path,
# the crash reads as somebody else's, and it is dropped without a word.
reset_entries
crash_entry "" -
crash_entry nautilus /usr/bin/nautilus
run_watch
announced unknown ||
  fail "a crash whose comm is empty is dropped instead of announced, because the empty field shifted every field after it"
announced nautilus ||
  fail "an empty comm derails the rest of the journal entry"
pass "an empty comm is announced rather than parsed into the next field"

# Only "." and ".." are special. A leading dot is an ordinary filename, and
# folding those into the fallback would have one program's mute silence another.
for dotted_comm in .hidden ...; do
  reset_entries
  crash_entry "$dotted_comm" -
  run_watch
  announced "$dotted_comm" ||
    fail "'$dotted_comm' is an ordinary name, but it lands in the fallback, so muting it would silence unrelated crashes"
done
pass "a leading dot is an ordinary name rather than a special component"

# And the name it settles on is mutable like any other.
mute unknown on
reset_entries
crash_entry / -
run_watch
! announced unknown ||
  fail "the fallback name cannot be muted, so the one crash most likely to repeat is the one that cannot be silenced"
pass "the fallback name can be muted like any other"
mute unknown off

# What omarchy-crash-mute does on its own. That it agrees with the watcher is
# already covered above, which drives it for every mute it makes.
mute_home="$TMPDIR/mute-home"
mkdir -p "$mute_home"

crash_mute() {
  HOME="$mute_home" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-crash-mute" "$@"
}

mute_flag() {
  [[ $1 == "--" ]] && shift
  printf '%s' "$mute_home/.local/state/omarchy/toggles/crash-ignore/$1"
}

crash_mute | grep -Fq "No programs muted" ||
  fail "an empty mute list prints nothing, so a user cannot tell it from a broken command"
pass "the command says so when nothing is muted"

crash_mute hyprland >/dev/null
crash_mute | grep -Fqx hyprland ||
  fail "a muted program is missing from the list, so a mute cannot be found again to lift it"
pass "the command lists what it muted"

# The watcher keys on the basename, so the command has to take the path a crash
# recorded and land on the same flag the watcher will look for.
crash_mute /usr/lib/chromium/chromium-browser >/dev/null
[[ -f $(mute_flag chromium-browser) ]] ||
  fail "a binary's path is muted verbatim rather than by name, so the watcher never sees that flag"
pass "the command reduces a path to the name the watcher checks"

crash_mute hyprland off >/dev/null
[[ ! -f $(mute_flag hyprland) ]] ||
  fail "off leaves the program muted, making the mute a one-way door"
pass "the command un-mutes"

# Muting is not flipping. The diagnosis offers this on a program the user may
# already have muted, and asking for a mute twice has to leave it muted.
crash_mute hyprland >/dev/null
crash_mute hyprland >/dev/null
[[ -f $(mute_flag hyprland) ]] ||
  fail "muting an already-muted program un-mutes it, so offering the mute a second time turns it back on"
pass "asking to mute twice leaves it muted"

# A program may legitimately be called .hidden, and a mute nobody can see is a
# mute nobody can lift.
crash_mute .hidden >/dev/null
crash_mute | grep -Fqx .hidden ||
  fail "a mute on a dotted name is missing from the list, so it can never be found and lifted"
pass "the list shows a name that begins with a dot"

# It turns what it is given into a path, so it has to refuse whatever is not one
# component of one.
for bad_name in . .. /; do
  ! crash_mute "$bad_name" >/dev/null 2>&1 ||
    fail "'$bad_name' is taken as a program name, and the flag that writes is not one the watcher will ever read"
done
pass "the command refuses a name that is not a name"

! crash_mute hyprland off --dry-run >/dev/null 2>&1 ||
  fail "a trailing argument should be refused"
[[ -f $(mute_flag hyprland) ]] || fail "an invalid invocation lifted an existing mute"
pass "extra arguments leave the mute unchanged"

! crash_mute hyprland sideways >/dev/null 2>&1 ||
  fail "an action it does not know is treated as a mute, so a typo silences a program"
pass "the command refuses an action it does not know"

# And says what it refused, or the user retypes the same thing. Captured rather
# than piped: the command exits non-zero here, which pipefail would surface as
# the pipeline's status and read as a failed assertion.
refusal=$(crash_mute hyprland sideways 2>&1) || true
grep -Fq "Not an action" <<<"$refusal" ||
  fail "an unknown action is refused without naming it, leaving the user nothing to correct"
pass "the command names the action it refused"

crash_mute ../bar-off >/dev/null
[[ ! -e "$mute_home/.local/state/omarchy/toggles/bar-off" ]] ||
  fail "a name that climbs out writes a sibling toggle, so muting a crash could turn off the bar instead"
pass "the command cannot be talked into writing outside crash-ignore/"

# A program may be called -h, and the router answers that with its own help
# before the command runs. A leading -- is the way through, so it has to be
# consumed rather than taken for the program name.
crash_mute -- -h >/dev/null 2>&1 ||
  fail "a leading -- is refused rather than consumed, so a program named like a flag cannot be muted at all"
[[ -f $(mute_flag -- -h) ]] ||
  fail "a leading -- is taken for the program name, so muting -h mutes something else"
pass "a leading -- lets a program named like a flag be muted"

# toggle is advertised, so it has to flip both ways rather than quietly mute.
crash_mute toggler off >/dev/null
crash_mute toggler toggle >/dev/null
[[ -f $(mute_flag toggler) ]] ||
  fail "toggle does not mute an un-muted program"
crash_mute toggler toggle >/dev/null
[[ ! -f $(mute_flag toggler) ]] ||
  fail "toggle mutes but never un-mutes, so the advertised action only goes one way"
pass "toggle flips a mute both ways"

# The listing means what the watcher means, and the watcher honours a regular
# file. Anything else in there is not a mute, however much it looks like one.
mkdir -p "$(mute_flag notactuallymuted)"
! crash_mute | grep -Fqx notactuallymuted ||
  fail "a directory is reported as muted while that program's crashes keep arriving"
pass "the listing counts only the flags the watcher honours"
rmdir "$(mute_flag notactuallymuted)"

# A mute that could not be written must not be reported as one. Without this the
# command can print success for a flag that was never created.
failing_bin="$TMPDIR/failing-bin"
mkdir -p "$failing_bin"
cat >"$failing_bin/omarchy-toggle" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$failing_bin/omarchy-toggle"

status=0
refusal=$(HOME="$mute_home" PATH="$failing_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-crash-mute" hyprland 2>&1) || status=$?
(( status != 0 )) ||
  fail "a mute that could not be written exits zero, so nothing downstream learns it failed"
! grep -Fq "Muted crash notifications" <<<"$refusal" ||
  fail "a mute that could not be written still reports success, so the user believes a program is silenced when it is not"
pass "a mute that could not be written is not reported as one"

# A real entry may omit _SYSTEMD_USER_UNIT rather than set it to null. journald
# only adds the field when there is a user manager unit to name, and treating a
# missing field as a failed sender check would drop every such crash.
reset_entries
jq -cn --arg id "$coredump_id" --arg uid "$UID" \
  '{MESSAGE_ID: $id, _UID: $uid, _EXE: "/usr/lib/systemd/systemd-coredump",
    _SYSTEMD_UNIT: "systemd-coredump@2-8193-69949_72347-0.service",
    COREDUMP_COMM: "nautilus", COREDUMP_PID: "4242",
    COREDUMP_EXE: "/usr/bin/nautilus", COREDUMP_SIGNAL_NAME: "SIGSEGV"}' >>"$JOURNAL_ENTRIES"
run_watch
announced nautilus ||
  fail "a crash entry that omits the user-unit field is dropped as if it were forged"
pass "a crash entry that omits the user-unit field is still trusted"

# systemd 262's socket-activated handler logs under the long-running
# systemd-coredumpd.service rather than a per-crash systemd-coredump@ instance.
reset_entries
crash_entry_at nautilus /usr/bin/nautilus 4242 SIGSEGV "" "$coredumpd_unit"
run_watch
announced nautilus ||
  fail "a crash entry from systemd-coredumpd.service is dropped as if it were forged"
pass "the socket-activated coredump handler is trusted"

# Real coredump entries have been observed without _EXE on systemd 262.2. The
# trusted system coredump unit and empty user-unit field are still stamped by
# journald, and an unprivileged process cannot run in or be moved into those
# root-owned cgroups.
reset_entries
jq -cn --arg id "$coredump_id" --arg uid "$UID" --arg sender_unit "$coredump_unit"   '{MESSAGE_ID:$id,_UID:$uid,_SYSTEMD_UNIT:$sender_unit,_SYSTEMD_USER_UNIT:null,COREDUMP_COMM:"nautilus",COREDUMP_PID:"4242",COREDUMP_EXE:"/usr/bin/nautilus",COREDUMP_SIGNAL_NAME:"SIGSEGV"}' >>"$JOURNAL_ENTRIES"
run_watch
announced nautilus ||
  fail "a real coredump entry missing _EXE is dropped"
pass "a real coredump entry missing _EXE is still trusted"

# MESSAGE_ID and COREDUMP_* are written by the sender, so any process running as
# this user can forge a critical crash toast that offers an approvals-off agent.
# journald stamps _EXE and _SYSTEMD_* from the writer, and those are what
# separate a real crash from a claim.
reset_entries
forged_crash_entry /app/bin/game "user@$UID.service" "app-game-1234.scope" Hooked /usr/bin/Hooked
run_watch
! announced Hooked ||
  fail "a crash entry written by an ordinary process is announced as a real crash"
pass "a crash entry written by an ordinary process is not announced"

# The right binary in the wrong cgroup: on the wire, a transient user unit named
# systemd-coredump@probe.service still reports _SYSTEMD_UNIT=user@UID.service and
# puts its own name in _SYSTEMD_USER_UNIT. This fixture is that entry's shape.
reset_entries
forged_crash_entry "$coredump_exe" "user@$UID.service" "systemd-coredump@probe.service" Hooked /usr/bin/Hooked
run_watch
! announced Hooked ||
  fail "systemd-coredump run from the user's session is trusted like the system crash handler"
pass "systemd-coredump outside the system crash handler is not trusted"

# Missing _EXE is only tolerated for a trusted system coredump unit. A forged
# user-scope entry that omits _EXE must still be dropped.
reset_entries
jq -cn --arg id "$coredump_id" --arg uid "$UID" --arg sender_unit "user@$UID.service"   '{MESSAGE_ID:$id,_UID:$uid,_SYSTEMD_UNIT:$sender_unit,_SYSTEMD_USER_UNIT:"app-game-1234.scope",COREDUMP_COMM:"Hooked",COREDUMP_PID:"4242",COREDUMP_EXE:"/usr/bin/Hooked",COREDUMP_SIGNAL_NAME:"SIGSEGV"}' >>"$JOURNAL_ENTRIES"
run_watch
announced Hooked &&
  fail "a forged user-scope entry missing _EXE is trusted"
pass "a forged user-scope entry missing _EXE is not trusted"

# A forged entry must not derail the real crashes around it.
reset_entries
forged_crash_entry /app/bin/game "user@$UID.service" "app-game-1234.scope" Hooked /usr/bin/Hooked
crash_entry nautilus /usr/bin/nautilus
run_watch
announced nautilus ||
  fail "a forged entry stops the watcher announcing the real crash after it"
! announced Hooked ||
  fail "a forged entry is announced alongside the real crash after it"
pass "a forged entry does not hide the real crash after it"

# OOM kill notifications: systemd journals SD_MESSAGE_UNIT_OOMD_KILL and
# SD_MESSAGE_UNIT_OUT_OF_MEMORY with USER_UNIT, and Chrome's browser process
# often dumps core right afterward in a sibling unit.
oom_entry() {
  local unit="$1" msg_id="${2:-d989611b15e44c9dbf31e3c81256e4ed}" ts="${3:-}"
  local sender_exe="${4:-$systemd_exe}"
  local sender_unit="${5:-user@$UID.service}"
  local sender_user_unit="${6:-init.scope}"

  jq -cn --arg id "$msg_id" --arg uid "$UID" --arg unit "$unit" --arg ts "$ts" \
    --arg sender_exe "$sender_exe" --arg sender_unit "$sender_unit" \
    --arg sender_user_unit "$sender_user_unit" \
    '{MESSAGE_ID: $id, _UID: $uid, USER_UNIT: $unit,
      _EXE: $sender_exe, _SYSTEMD_UNIT: $sender_unit,
      _SYSTEMD_USER_UNIT: $sender_user_unit}
     + (if $ts != "" then {__REALTIME_TIMESTAMP: $ts} else {} end)' >>"$JOURNAL_ENTRIES"
}

fake_data_home="$TMPDIR/data-home"
mkdir -p "$fake_data_home/applications"
cat >"$fake_data_home/applications/google-chrome.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Google Chrome
Exec=/usr/bin/google-chrome-stable %U

[Desktop Action new-window]
Name=New Window
DESKTOP

reset_entries
oom_entry 'app-Hyprland-google\x2dchrome\x2dstable-5ab4d154.scope' d989611b15e44c9dbf31e3c81256e4ed 1795796598246644
# Secondary coredump during the OOM grace window (including whole-second
# truncated COREDUMP_TIMESTAMP) is suppressed; a crash after the window still
# announces normally.
crash_entry_at chrome /opt/google/chrome/chrome 11052 SIGTRAP 1795796598000000
crash_entry_at nautilus /usr/bin/nautilus 4243 SIGSEGV 1795796630000000
XDG_DATA_HOME="$fake_data_home" XDG_DATA_DIRS="$fake_data_home" run_watch
grep -Fq "Out of memory" "$NOTIFY_LOG" ||
  fail "an OOM kill announces an Out of memory notification" "$(cat "$NOTIFY_LOG")"
grep -Fq "Closed Google Chrome to free memory" "$NOTIFY_LOG" ||
  fail "an OOM kill resolves the UWSM scope to the app's desktop Name" "$(cat "$NOTIFY_LOG")"
! grep -Fq "Process crashed: chrome" "$NOTIFY_LOG" ||
  fail "a follow-up coredump right after an OOM kill is suppressed" "$(cat "$NOTIFY_LOG")"
grep -Fq "Process crashed: nautilus" "$NOTIFY_LOG" ||
  fail "a crash after the OOM grace window still announces itself" "$(cat "$NOTIFY_LOG")"
! grep -Fq "omarchy-agent-crash 11052" "$NOTIFY_LOG" ||
  fail "an OOM notification does not offer AI crash diagnosis" "$(cat "$NOTIFY_LOG")"
pass "OOM kills show a clear Out of memory toast and suppress follow-up crash toasts"

# Kernel cgroup OOM kills (SD_MESSAGE_UNIT_OUT_OF_MEMORY) work the same way,
# ignore parent slice propagation, and do not require an AI agent.
reset_entries
oom_entry 'app.slice' fe6faa94e7774663a0da52717891d8ef
oom_entry 'app-Hyprland-spotify-1234abcd.scope' fe6faa94e7774663a0da52717891d8ef
FAKE_AGENT= XDG_DATA_HOME="$fake_data_home" XDG_DATA_DIRS="$fake_data_home" run_watch
! grep -Fq "app.slice" "$NOTIFY_LOG" ||
  fail "parent slice OOM events do not produce a slice notification" "$(cat "$NOTIFY_LOG")"
grep -Fq "Closed spotify to free memory" "$NOTIFY_LOG" ||
  fail "kernel OOM notifications fire even when no AI agent is configured" "$(cat "$NOTIFY_LOG")"
pass "kernel OOM notifications ignore parent slices and fire without an AI agent"

reset_entries
oom_entry 'omarchy-crash-watch.service'
XDG_DATA_HOME="$fake_data_home" XDG_DATA_DIRS="$fake_data_home" run_watch
grep -Fq "Closed an app to free memory" "$NOTIFY_LOG" ||
  fail "an OOM kill for a non-app unit falls back to generic wording" "$(cat "$NOTIFY_LOG")"
pass "an OOM kill for a non-app unit uses generic wording"

# Terminal scopes launched with OOMPolicy=continue survive when the kernel
# OOM-kills a child process; resolve xdg-terminal-exec to the configured
# terminal's desktop Name and report that a process stopped rather than claiming
# the terminal closed.
cat >"$fake_data_home/applications/com.mitchellh.ghostty.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Ghostty
Exec=ghostty --gtk-single-instance=true
DESKTOP

reset_entries
oom_entry 'app-Hyprland-xdg\x2dterminal\x2dexec-fa6c45a1.scope' fe6faa94e7774663a0da52717891d8ef
oom_entry 'app-Hyprland-xdg\x2dterminal\x2dexec-fa6c45a1.scope' d989611b15e44c9dbf31e3c81256e4ed
FAKE_TERMINAL_ID=com.mitchellh.ghostty.desktop:new-window \
  FAKE_OOM_POLICY=continue FAKE_ACTIVE_STATE=active \
  XDG_DATA_HOME="$fake_data_home" XDG_DATA_DIRS="$fake_data_home" run_watch
grep -Fq "Stopped a process in Ghostty to free memory" "$NOTIFY_LOG" ||
  fail "a surviving OOMPolicy=continue terminal scope reports that a process stopped inside the resolved terminal" "$(cat "$NOTIFY_LOG")"
grep -Fq "Closed Ghostty to free memory" "$NOTIFY_LOG" ||
  fail "a subsequent systemd-oomd kill on the same terminal scope still reports that the terminal closed" "$(cat "$NOTIFY_LOG")"
! grep -Fq "xdg-terminal-exec" "$NOTIFY_LOG" ||
  fail "xdg-terminal-exec scopes resolve to the terminal's desktop Name instead of exposing the wrapper" "$(cat "$NOTIFY_LOG")"

# If the terminal itself died even under OOMPolicy=continue, report it closed.
reset_entries
oom_entry 'app-Hyprland-xdg\x2dterminal\x2dexec-fa6c45a1.scope' fe6faa94e7774663a0da52717891d8ef
FAKE_TERMINAL_ID=com.mitchellh.ghostty.desktop \
  FAKE_OOM_POLICY=continue FAKE_ACTIVE_STATE=inactive \
  XDG_DATA_HOME="$fake_data_home" XDG_DATA_DIRS="$fake_data_home" run_watch
grep -Fq "Closed Ghostty to free memory" "$NOTIFY_LOG" ||
  fail "an inactive OOMPolicy=continue scope reports the app closed" "$(cat "$NOTIFY_LOG")"
pass "OOM notifications distinguish surviving OOMPolicy=continue terminal scopes and resolve xdg-terminal-exec"

# The same forgery works against OOM toasts unless the sender is checked. A
# process running as this user is stamped with its own executable and user unit,
# not the user manager's.
reset_entries
oom_entry 'app-Hyprland-evil-1234abcd.scope' d989611b15e44c9dbf31e3c81256e4ed "" \
  /app/bin/game "user@$UID.service" "app-Hyprland-evil-1234abcd.scope"
XDG_DATA_HOME="$fake_data_home" XDG_DATA_DIRS="$fake_data_home" run_watch
! grep -Fq "Out of memory" "$NOTIFY_LOG" ||
  fail "an OOM entry written by an ordinary process is announced as a real OOM kill"
pass "an OOM entry written by an ordinary process is not announced"
guard_bin="$TMPDIR/guard-bin"
mkdir -p "$guard_bin"
cat >"$guard_bin/journalctl" <<'SH'
#!/bin/bash
: >"$JOURNAL_CALLED"
exit 124
SH
chmod +x "$guard_bin/journalctl"

check_watch_args() {
  local expected=$1 status=0
  shift

  OMARCHY_PATH="$ROOT" PATH="$guard_bin:$ROOT/bin:$PATH" JOURNAL_CALLED="$TMPDIR/journal-called" \
    "$ROOT/bin/omarchy-crash-watch" "$@" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
  [[ ! -e $TMPDIR/journal-called ]] || fail "crash watch $* does not run journalctl"
  (( status == expected )) || fail "crash watch $* exits $expected" "exit $status"

  if (( expected == 0 )); then
    [[ $(<"$TMPDIR/out") == "Usage: omarchy-crash-watch" && ! -s $TMPDIR/err ]] ||
      fail "crash watch $* prints usage only to stdout" "stdout=$(<"$TMPDIR/out") stderr=$(<"$TMPDIR/err")"
  else
    [[ $(<"$TMPDIR/err") == "Usage: omarchy-crash-watch" && ! -s $TMPDIR/out ]] ||
      fail "crash watch $* prints usage only to stderr" "stdout=$(<"$TMPDIR/out") stderr=$(<"$TMPDIR/err")"
  fi
}

check_watch_args 0 -h
check_watch_args 0 --help
check_watch_args 1 --bogus
check_watch_args 1 --help bogus
pass "crash watch handles help and rejects unsupported arguments before running journalctl"
