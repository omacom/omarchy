#!/bin/bash

# Runs the update, or a one-click install, for the update window: in its own
# session and pseudo-terminal, so neither closing the window nor restarting the
# shell can interrupt a pacman transaction. The window follows $dir/out and
# answers questions through the $dir/in FIFO; a window opened later replays out.

dir=${1:?usage: run.sh <state-dir> <command>}
command=${2:?usage: run.sh <state-dir> <command>}
here=$(dirname "$(realpath "$0")")

exec 9>"$dir/running"
flock -n 9 || exit 1

rm -f "$dir/in" "$dir/out" "$dir/hidden" "$dir/finished"
mkfifo -m 600 "$dir/in"
: >"$dir/out"
printf '%s\n' "$$" >"$dir/active"
# Held open for both ends so script never reads EOF between answers.
exec 3<>"$dir/in"

# The shell runs with jemalloc, Qt theme and portal settings of its own
# (omarchy-launch-shell) and keeps the session's theme aside; what runs here
# gets the session's back, as Util.execArgv gives what the shell launches.
unset MALLOC_CONF QT_NO_XDG_DESKTOP_PORTAL
if [[ -v OMARCHY_CHILD_QT_QPA_PLATFORMTHEME ]]; then
  export QT_QPA_PLATFORMTHEME=$OMARCHY_CHILD_QT_QPA_PLATFORMTHEME
  unset OMARCHY_CHILD_QT_QPA_PLATFORMTHEME
fi

# sudo and gum announce their questions as OSC sequences the window turns into
# dialogs, and sudo, pacman, yay and the curated installer speak English for the
# window to read (see shims/english); everything else runs untouched. An app the installer launches
# gets the caller's environment back (see shims/launch).
export PATH="$here/shims:$PATH" OMARCHY_UPDATE_WINDOW=1 TERM=dumb
export SUDO_PROMPT=$'\e]5150;password\a'

# An installer may put the app's launch in the background and exit straight
# after. The launch is still in the session's process group, being looked up
# (shims/launch), when the session leader's exit would hang the terminal up
# on it, so the leader stays until the group has emptied, briefly at most.
linger='code=$?; for _ in {1..40}; do (( $(pgrep -c -g $$) > 1 )) || break; sleep 0.05; done; exit $code'
# The lock and the FIFO stay out of whatever the command leaves running.
SHELL=/bin/bash script -qefc "stty cols 110 rows 40 -echo; $command; $linger" /dev/null <&3 3>&- 9>&- >>"$dir/out" 2>&1
code=$?
printf '\e]5150;exit;%d\a' "$code" >>"$dir/out"
# Stays until the window has shown how it went (see Service.qml), so a run
# that ends while the shell restarts does not end unseen.
printf '%s\n' "$code" >"$dir/finished"
rm -f "$dir/active"
