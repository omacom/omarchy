#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/state"
export TEST_LOG="$tmp/log" XDG_STATE_HOME="$tmp/state" OMARCHY_PACMAN_ROOT="$tmp/root"
mkdir -p "$tmp/root/var/lib/pacman/local/lib-old-1.0-1"
printf '%%SIZE%%\n524288000\n' >"$tmp/root/var/lib/pacman/local/lib-old-1.0-1/desc"

cat >"$tmp/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s|' "$@" >>"$TEST_LOG"
echo >>"$TEST_LOG"
echo 7
SH
printf '#!/bin/bash\necho "$*" >>"$TEST_LOG.dismissed"\n' >"$tmp/bin/omarchy-shell"
printf '#!/bin/bash\ncat "$TEST_LOG.server" 2>/dev/null | tee "$TEST_LOG.read"\n' >"$tmp/bin/busctl"
printf '#!/bin/bash\nshift 0\necho "$*"\n' >"$tmp/bin/omarchy-i18n"

# Let the runner observe each stage before the fake installer advances.
cat >"$tmp/bin/wait-for-log" <<'SH'
#!/bin/bash
for ((i = 0; i < 100; i++)); do
  grep -Fq -- "$1" "${2:-$TEST_LOG}" 2>/dev/null && exit 0
  sleep 0.05
done
exit 1
SH

# What pacman draws on a PTY, in another language.
cat >"$tmp/bin/fake-pacman" <<'SH'
#!/bin/bash
[[ ! -t 0 && -t 1 ]] || { echo "error: wrong terminals"; exit 9; }
printf '\e[0;1mSamlet hentningsstørrelse:\e[0m  340,00 MiB\r\n'
printf 'Samlet installeret størrelse:  900,00 MiB\r\n'
printf ' blender-5.1-1   170.0 MiB  9.10 MiB/s 00:09 [####----] 100%%\r'
printf '\e[1F Total ( 1/12)    170.0 MiB  9.10 MiB/s 00:09 [####\e[1;33mC\e[m---]  50%%\r'
wait-for-log '--progress|40|' || exit 1
for pass in nøgler integritet indlæser konflikter plads; do
  printf '( 0/12) %s  [----]   0%%\r(12/12) %s  [####] 100%%\r\n' "$pass" "$pass"
done
printf ':: Behandler pakkeændringer...\r\n'
printf '( 6/12) installerer blender [----]   0%%\r( 6/12) installerer blender [####] 100%%\r\n'
wait-for-log '--progress|92|' || exit 1
# Blender, and a dependency with an app of its own.
for package in blender:943718400:blender:Blender lib-tool:104857600:tool:Tool; do
  IFS=: read -r name size id title <<<"$package"
  mkdir -p "$OMARCHY_PACMAN_ROOT/var/lib/pacman/local/$name-1.0-1" "$OMARCHY_PACMAN_ROOT/usr/share/applications"
  printf '%%NAME%%\n%s\n\n%%SIZE%%\n%s\n\n' "$name" "$size" >"$OMARCHY_PACMAN_ROOT/var/lib/pacman/local/$name-1.0-1/desc"
  printf '%%FILES%%\nusr/\nusr/share/applications/%s.desktop\nusr/share/icons/hicolor/48x48/apps/%s-icon.png\nusr/share/icons/hicolor/256x256/apps/%s-icon.png\n' "$id" "$id" "$id" >"$OMARCHY_PACMAN_ROOT/var/lib/pacman/local/$name-1.0-1/files"
  printf '[Desktop Entry]\nName=%s\nIcon=%s-icon\n' "$title" "$id" >"$OMARCHY_PACMAN_ROOT/usr/share/applications/$id.desktop"
done
SH
echo initial >"$TEST_LOG.server"
chmod +x "$tmp/bin"/*
export PATH="$tmp/bin:$ROOT/bin:$PATH"

# OpenCode's desktop id itself ends in .desktop. gtk-launch needs the full filename.
mkdir -p "$OMARCHY_PACMAN_ROOT/usr/share/applications"
printf '[Desktop Entry]\nIcon=opencode\n' >"$OMARCHY_PACMAN_ROOT/usr/share/applications/ai.opencode.desktop.desktop"
"$ROOT/bin/omarchy-install-progress" --foreground --open ai.opencode.desktop "OpenCode Desktop" true
[[ $(tail -n 1 "$TEST_LOG") == *'|-i|opencode|'*'|--exec|omarchy-launch-app|--|gtk-launch|ai.opencode.desktop.desktop|' ]] ||
  fail "the notification opens an app whose id ends in .desktop" "$(tail -n 1 "$TEST_LOG")"
pass "an install notification keeps a desktop id ending in .desktop"
"$ROOT/bin/omarchy-install-progress" --foreground --open ai.opencode.desktop.desktop "OpenCode Desktop" true
[[ $(tail -n 1 "$TEST_LOG") == *'|-i|opencode|'*'|--exec|omarchy-launch-app|--|gtk-launch|ai.opencode.desktop.desktop|' ]] ||
  fail "a complete desktop filename stays intact" "$(tail -n 1 "$TEST_LOG")"
pass "an explicit desktop filename is passed through"
: >"$TEST_LOG"

"$ROOT/bin/omarchy-install-progress" --foreground --open blender Blender fake-pacman
grep -Fq -- '--progress|40|install.title Blender|--body-text|install.downloadingSpeed 357 MB 10|' "$TEST_LOG" ||
  fail "the download shows its size, from the total and not one package" "$(<"$TEST_LOG")"
grep -Fq -- '-r|7|--sticky|--transient|-g|' "$TEST_LOG" || fail "progress stays in one card" "$(<"$TEST_LOG")"
grep -Fq -- '--progress|92|install.title Blender|--body-text|install.unpacking|' "$TEST_LOG" ||
  fail "installing carries on from the checks" "$(<"$TEST_LOG")"
[[ $(tail -n 1 "$TEST_LOG") == *'|--image|'"$tmp"'/root/usr/share/icons/hicolor/256x256/apps/blender-icon.png|-i|blender-icon|install.ready Blender|--body-text|install.diskSize 1.0 GB|--exec|omarchy-launch-app|--|gtk-launch|blender|' ]] ||
  fail "a finished install shows its app, size on disk, and opens it" "$(tail -n 1 "$TEST_LOG")"
pass "an install is followed in one notification, whatever pacman's language"

# Chinese has a full-width colon, and a quick check may only be drawn once it is done.
PYTHONPATH="$ROOT/default/omarchy" python3 -B - <<'PY' || fail "the reader takes in what pacman may draw"
from pacman_progress import PacmanProgress

progress = PacmanProgress()
progress.feed("下载大小：  39.72 MiB")
assert progress.total == 39.72 * 1024**2, progress.total
for done, check in enumerate(("keys", "integrity", "files", "conflicts", "space"), 1):
    progress.feed(f"(2/2) {check}  [####] 100%")
    assert (progress.stage, progress.fraction) == ("verifying", done / 5), (check, progress.fraction)
PY
pass "the reader finds a Chinese total and counts checks that start out done"

: >"$TEST_LOG"
status=0
"$ROOT/bin/omarchy-install-progress" --foreground "Foo's App" bash -c 'echo working; echo "error: no space left"; echo bye; exit 3' || status=$?
(( status == 3 )) || fail "a failed install keeps its status" "$status"
result=$(tail -n 1 "$TEST_LOG")
[[ $result == *"--sticky|"*"install.failed Foo's App|--body-text|error: no space left|"* ]] ||
  fail "a failed install says why and stays" "$result"
[[ $result == *"install.log|omarchy-launch-tui|"*"$tmp/state/omarchy/installs/foo-s-app-"*".log|"* ]] ||
  fail "a failed install links its log" "$result"
log=$(ls "$tmp"/state/omarchy/installs/foo-s-app-*.log)
grep -Fxq 'error: no space left' "$log" || fail "the log has the output"
"$ROOT/bin/omarchy-install-progress" --foreground "Foo's App" bash -c 'echo again; exit 3' || true
grep -Fxq 'error: no space left' "$log" || fail "a retry leaves the failed run's log alone"
pass "a failed install says why, and links its log and a terminal"

status=0
"$ROOT/bin/omarchy-install-progress" --foreground Killed bash -c 'kill -TERM $$' || status=$?
(( status == 143 )) || fail "an installer killed by SIGTERM returns 128 plus the signal number" "$status"
grep -Fxq 'Exit code 143' "$tmp"/state/omarchy/installs/killed-*.log || fail "the log keeps the same status"
pass "a signalled installer reports its shell status to both caller and log"

: >"$TEST_LOG"
"$ROOT/bin/omarchy-install-progress" --foreground -- --open true pkg false
[[ $(tail -n 1 "$TEST_LOG") == *'install.ready --open|'* ]] || fail "a name that looks like an option stays a name" "$(<"$TEST_LOG")"
pass "a name that looks like an option stays a name"

# An app the installer opens keeps the PTY; the install is over all the same.
: >"$TEST_LOG"
timeout 5 "$ROOT/bin/omarchy-install-progress" --foreground App bash -c 'omarchy-install-note "Look in the tray"; sleep 20 & echo $! >"$TEST_LOG.pid"' ||
  fail "an install ends when its command does"
kill "$(<"$TEST_LOG.pid")"
[[ $(tail -n 1 "$TEST_LOG") == *'install.ready App|--body-text|Look in the tray|' ]] ||
  fail "an installer's note ends up in the notification" "$(tail -n 1 "$TEST_LOG")"
pass "an install ends with its command and shows its note"

: >"$TEST_LOG"
"$ROOT/bin/omarchy-install-progress" --foreground --apps google --icon google-services "Google Services" true
[[ $(tail -n 1 "$TEST_LOG") == *'|-i|google-services|install.readyApps Google Services|--body-text|install.launchFromApps|--exec|omarchy-shell|omarchy.dock|searchApps|google|' ]] ||
  fail "a set of apps opens the apps menu searched for them" "$(tail -n 1 "$TEST_LOG")"
pass "a set of apps opens the apps menu searched for them"

: >"$TEST_LOG"
"$ROOT/bin/omarchy-install-progress" --foreground One bash -c 'echo running >"$TEST_LOG.running"; wait-for-log install.waiting; echo one >>"$TEST_LOG.order"' &
wait-for-log running "$TEST_LOG.running" || fail "the first install starts"
"$ROOT/bin/omarchy-install-progress" --foreground Two bash -c 'echo two >>"$TEST_LOG.order"'
wait
[[ $(<"$TEST_LOG.order") == $'one\ntwo' ]] || fail "installs queue" "$(<"$TEST_LOG.order")"
grep -Fq 'install.title Two|--body-text|install.waiting|' "$TEST_LOG" || fail "a queued install says it is waiting"
pass "installs queue behind one another"

: >"$TEST_LOG"
"$ROOT/bin/omarchy-install-progress" --foreground Stopped bash -c 'echo $$ >"$TEST_LOG.stopped"; echo " pkg 1 MiB 1 MiB/s 00:01 [##--] 50%"; exec sleep 20' &
runner=$!
wait-for-log 'install.title Stopped' && wait-for-log '-r|7|' || fail "the install to cancel starts"
kill -TERM "$runner"
status=0
wait "$runner" || status=$?
# The stopped command is reaped a moment after the runner leaves.
for _ in {1..100}; do
  kill -0 "$(<"$TEST_LOG.stopped")" 2>/dev/null || break
  sleep 0.05
done
(( status == 130 )) && ! kill -0 "$(<"$TEST_LOG.stopped")" 2>/dev/null || fail "cancelling stops the install" "$status"
grep -qx -- '-q notifications dismissId 7' "$TEST_LOG.dismissed" || fail "cancelling takes the notification away"
pass "a cancelled install stops and takes its notification away"

: >"$TEST_LOG"
rm "$TEST_LOG.dismissed"
"$ROOT/bin/omarchy-install-progress" --foreground --quiet Quiet true
grep -qx -- '-q notifications dismissId 7' "$TEST_LOG.dismissed" && ! grep -q 'install.ready' "$TEST_LOG" ||
  fail "a quiet install ends without saying it's ready" "$(<"$TEST_LOG")"
: >"$TEST_LOG"
"$ROOT/bin/omarchy-install-progress" --foreground --quiet Quiet false || true
grep -q 'install.failed Quiet' "$TEST_LOG" && ! grep -q -- '--quiet' "$TEST_LOG" ||
  fail "a quiet install still reports failing, and Try again reports success" "$(<"$TEST_LOG")"
pass "a quiet install only speaks up when it fails"

: >"$TEST_LOG"
echo one >"$TEST_LOG.server"
"$ROOT/bin/omarchy-install-progress" --foreground Font bash -c 'wait-for-log one "$TEST_LOG.read" && echo two >"$TEST_LOG.server"'
[[ $(tail -n 1 "$TEST_LOG") == '-p|-g|'*'install.ready Font|'* ]] ||
  fail "a shell restarted by the install gets a card of its own" "$(<"$TEST_LOG")"
pass "a shell restarted by the install gets a card of its own"

: >"$TEST_LOG.dismissed"
: >"$TEST_LOG.read"
"$ROOT/bin/omarchy-install-progress" --foreground --quiet Font bash -c 'wait-for-log two "$TEST_LOG.read" && echo three >"$TEST_LOG.server"'
[[ ! -s $TEST_LOG.dismissed ]] || fail "a quiet install leaves a restarted shell's reused id alone"
pass "a quiet install leaves a restarted shell's reused id alone"

: >"$TEST_LOG"
# Without a usable OMARCHY_PATH, which a command run over SSH may not have.
output=$(OMARCHY_PATH="$tmp" SSH_CONNECTION=1 "$ROOT/bin/omarchy-install-progress" App echo installed)
[[ $output == installed && ! -s $TEST_LOG ]] || fail "over SSH an install runs in the session that asked" "$output"
pass "over SSH an install runs in the session that asked"

touch "$tmp/omarchy-tiny"
status=0
output=$(SSH_CONNECTION= XDG_RUNTIME_DIR="$tmp" "$ROOT/bin/omarchy-install-progress" Font bash -c 'echo failed >&2; exit 3' 2>&1) || status=$?
[[ $status == 3 && $output == failed && ! -s $TEST_LOG ]] || fail "Tiny keeps install errors and status in the terminal" "$output"
pass "Tiny keeps install errors and status in the terminal"
