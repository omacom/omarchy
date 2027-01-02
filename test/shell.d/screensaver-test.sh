#!/bin/bash

set -euo pipefail

# The screensaver commands take a pasted URL to git and a name derived from it
# to rm, as omarchy-games-vibes-install does, and decide which screensaver is
# shown. Git is stubbed, so a guard that stopped working shows up as a clone
# that should never have been reached.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/git" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_GIT_CALLS"
[[ $* == *"config --get remote.origin.url" ]] && { cat "$2/.git/origin" 2>/dev/null; exit 0; }
[[ $* == *" status --ignored --porcelain" ]] && { printf '%s' "${OMARCHY_TEST_GIT_STATUS:-}"; exit 0; }
if [[ $1 == "clone" ]]; then
  mkdir -p "${*: -1}/.git"
  printf '%s' "${*: -2:1}" >"${*: -1}/.git/origin"
  [[ -n ${OMARCHY_TEST_GIT_EMPTY:-} ]] || printf 'cloned\n' >"${*: -1}/Screensaver.qml"
fi
exit 0
SH

for command in gum omarchy-launch-screensaver omarchy-notification-send; do
  printf '#!/bin/bash\nexit 0\n' >"$mock_bin/$command"
done
chmod +x "$mock_bin"/*

home="$test_tmp/home"
screensavers="$home/.config/omarchy/screensavers"
git_calls="$test_tmp/git-calls"

run() {
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_GIT_CALLS="$git_calls" \
    OMARCHY_TEST_GIT_STATUS="${OMARCHY_TEST_GIT_STATUS:-}" "$@" 2>&1
}

install_screensaver() {
  : >"$git_calls"
  run bash "$ROOT/bin/omarchy-screensaver-install" "$1" >"$test_tmp/out" || return $?
}

# The derived name is joined into the path that is replaced, and Terminal
# Effects always means the screensaver Omarchy draws itself.
for url in \
  "--upload-pack=touch /tmp/pwned" \
  "ext::sh -c id" \
  "https://example.com/..git" \
  'https://example.com/a$(id).git' \
  "https://example.com/-a.git" \
  "https://example.com/omarchy-terminal-effects-screensaver.git"; do
  if install_screensaver "$url"; then
    fail "omarchy-screensaver-install refuses '$url'"
  fi

  [[ ! -s $git_calls ]] || fail "omarchy-screensaver-install refuses '$url' before running git" "$(cat "$git_calls")"
done

pass "a URL that names a git option, a transport helper or an unusable name never reaches git"

if OMARCHY_TEST_GIT_EMPTY=1 install_screensaver "https://example.com/omarchy-empty-screensaver.git"; then
  fail "omarchy-screensaver-install refuses a repository with no Screensaver.qml"
fi
[[ ! -e $screensavers/empty ]] || fail "a repository with no Screensaver.qml is not installed"
pass "a repository with no Screensaver.qml is not installed"

install_screensaver "https://example.com/Omarchy-Night_Drive-screensaver.git" ||
  fail "omarchy-screensaver-install installs a screensaver" "$(cat "$test_tmp/out")"
[[ -f $screensavers/night-drive/Screensaver.qml ]] ||
  fail "a screensaver is named after its repository, without the omarchy- prefix and -screensaver suffix"
[[ $(run omarchy-screensaver-current) == "night-drive" ]] ||
  fail "an installed screensaver becomes the one shown" "$(run omarchy-screensaver-current)"
pass "a screensaver installs under its repository's name and is picked"

if install_screensaver "https://elsewhere.example/omarchy-night-drive-screensaver.git"; then
  fail "omarchy-screensaver-install refuses to replace a screensaver from another repository"
fi
if OMARCHY_TEST_GIT_STATUS=" M Screensaver.qml" install_screensaver "https://example.com/Omarchy-Night_Drive-screensaver.git"; then
  fail "omarchy-screensaver-install refuses to replace a clone with local changes"
fi
install_screensaver "https://example.com/Omarchy-Night_Drive-screensaver.git" ||
  fail "omarchy-screensaver-install replaces an unchanged clone from the same repository" "$(cat "$test_tmp/out")"
mkdir -p "$screensavers/mine"
printf 'mine\n' >"$screensavers/mine/Screensaver.qml"
if install_screensaver "https://example.com/omarchy-mine-screensaver.git"; then
  fail "omarchy-screensaver-install refuses to replace a screensaver made here"
fi
[[ $(<"$screensavers/mine/Screensaver.qml") == "mine" ]] || fail "a screensaver made here is left as it was"
pass "a screensaver made here, installed from elsewhere, or changed since it was cloned is never written over"

# With the real git: one made here and put under git to be shared has nothing
# to pull from yet.
git init -q "$screensavers/mine"
PATH="$ROOT/bin:$PATH" HOME="$home" omarchy-screensaver-update >"$test_tmp/out" 2>&1 ||
  fail "omarchy-screensaver-update has nothing to fail on in a screensaver made here" "$(cat "$test_tmp/out")"
if grep -q "mine" "$test_tmp/out"; then
  fail "omarchy-screensaver-update leaves a screensaver made here alone" "$(cat "$test_tmp/out")"
fi
pass "a screensaver made here is not pulled into"

[[ $(run omarchy-screensaver-list | head -1) == "terminal-effects" ]] ||
  fail "Terminal Effects is listed first" "$(run omarchy-screensaver-list)"

for name in medusa terminal-effects ../mine; do
  if run omarchy-screensaver-remove "$name" >/dev/null; then
    fail "omarchy-screensaver-remove refuses '$name'"
  fi
done
[[ -d $ROOT/default/screensavers/medusa && -d $screensavers/mine ]] ||
  fail "a refused removal removes nothing"
pass "a screensaver Omarchy ships, and a name that climbs out of the folder, cannot be removed"

run omarchy-screensaver-remove night-drive >/dev/null || fail "omarchy-screensaver-remove removes an installed screensaver"
[[ $(run omarchy-screensaver-current) == "terminal-effects" ]] ||
  fail "Terminal Effects is shown again once the picked screensaver is removed" "$(run omarchy-screensaver-current)"
pass "removing the picked screensaver brings back Terminal Effects"

# A theme's own is a shader or a movie drawn by Omarchy's QML, with nothing but
# numbers and booleans read from its settings. Quickshell and the shader
# compiler are stubbed, so this sees what the drawing is told.
themed="$home/.local/state/omarchy/current/theme/screensaver"
mkdir -p "$themed"
touch "$themed/screensaver.mp4" "$themed/image3.png" "$themed/Screensaver.qml"
printf 'rows = 256 # big\nsmooth = true\nmovie = "/etc/passwd"\nfps = "9"\n' >"$themed/screensaver.toml"
printf '#!/bin/bash\necho "$OMARCHY_SCREENSAVER_SETTINGS" >"$TOLD"\n' >"$mock_bin/quickshell"
chmod +x "$mock_bin/quickshell"
TOLD="$test_tmp/told" XDG_RUNTIME_DIR="$test_tmp" run omarchy-screensaver-run theme >/dev/null || fail "a theme's own screensaver runs"
[[ $(jq -c . "$test_tmp/told") == '{"rows":256,"smooth":true,"movie":"screensaver.mp4","images":{"3":"image3.png"}}' ]] ||
  fail "a theme's screensaver is told only its own files and plain settings" "$(<"$test_tmp/told")"
pass "a theme's own screensaver is drawn from its files and plain settings"

printf '# /**/ inc\\\nlude "/etc/passwd"\n' >"$themed/screensaver.frag"
rm "$test_tmp/told"
TOLD="$test_tmp/told" XDG_RUNTIME_DIR="$test_tmp" run omarchy-screensaver-run theme >/dev/null || fail "a theme with a movie and a broken shader runs"
[[ $(jq -r .movie "$test_tmp/told") == "screensaver.mp4" ]] || fail "a movie plays whatever the shader beside it"
rm "$test_tmp/told"
mv "$themed/screensaver.mp4" "$test_tmp/movie.mp4"
if TOLD="$test_tmp/told" XDG_RUNTIME_DIR="$test_tmp" run omarchy-screensaver-run theme >"$test_tmp/err" 2>&1 || [[ -e $test_tmp/told ]]; then
  fail "a theme's shader that includes a file is refused"
fi
grep -q "word include" "$test_tmp/err" || fail "a refused shader says why" "$(<"$test_tmp/err")"
rm "$themed/screensaver.frag"
mv "$test_tmp/movie.mp4" "$themed/screensaver.mp4"
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/jq"
chmod +x "$mock_bin/jq"
if TOLD="$test_tmp/told" XDG_RUNTIME_DIR="$test_tmp" run omarchy-screensaver-run theme >/dev/null 2>&1 || [[ -e $test_tmp/told ]]; then
  fail "a theme's screensaver without settings doesn't run"
fi
rm "$mock_bin/jq"
pass "a theme's screensaver can't include files, and never falls back to its own QML"

rm "$themed/screensaver.mp4"
status=0
TOLD="$test_tmp/told" XDG_RUNTIME_DIR="$test_tmp" run omarchy-screensaver-run theme >/dev/null 2>&1 || status=$?
(( status == 1 )) && [[ ! -e $test_tmp/told ]] || fail "a theme without a movie or shader gives way to Terminal Effects"
pass "a theme without a movie or shader gives way to Terminal Effects"

# What the lock and the idle service stop by its command line.
pattern=$(sed -n "s/^screensaver='\(.*\)'$/\1/p" "$ROOT/bin/omarchy-system-lock")
for running in "/bin/bash /usr/share/omarchy/bin/omarchy-screensaver-run medusa" \
  "quickshell -p /run/user/1000/omarchy-screensaver-run.a1B2c3/shell.qml --no-color"; do
  grep -qE -- "$pattern" <<<"$running" || fail "a stop reaches '$running'"
done
if grep -qE -- "$pattern" <<<"nvim /home/user/omarchy/bin/omarchy-screensaver-run"; then
  fail "a stop leaves an editor with the runner open alone"
fi
pass "a stop reaches the screensaver and nothing that only names it"

# A theme's own screensaver overrides the selection. Start with a fresh home
# so the launcher runs Terminal Effects even without options.
export HOME="$test_tmp/launcher-home" XDG_RUNTIME_DIR="$test_tmp/run"
export PATH="$mock_bin:$ROOT/bin:$PATH"
export CALL_LOG="$test_tmp/calls"
export OMARCHY_SCREENSAVER_BIN="$mock_bin/mock-screensaver"
mkdir -p "$HOME" "$XDG_RUNTIME_DIR"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
printf 'hyprctl %s\n' "$*" >>"$CALL_LOG"
if [[ ${HYPRCTL_FAIL_EVAL:-0} == "1" && $1 == "eval" ]]; then
  exit 1
fi
SH

cat >"$mock_bin/mock-screensaver" <<'SH'
#!/bin/bash
printf 'screensaver %s\n' "$*" >>"$CALL_LOG"
[[ $1 == "--headless" ]] && exit 0
exec 9<>"$XDG_RUNTIME_DIR/omarchy-screensaver.lock"
flock -n 9 || exit 0
printf '%s\n' "$$" >"$XDG_RUNTIME_DIR/omarchy-screensaver.lock"
case ${MOCK_MODE:-kill} in
  kill)
    kill -KILL $$
    ;;
  term-wait)
    sleep 20 9<&- &
    sleep_pid=$!
    trap 'kill "$sleep_pid" 2>/dev/null || true; printf "screensaver-term\n" >>"$CALL_LOG"; exit 0' TERM
    printf 'ready\n' >"$READY_FIFO"
    wait "$sleep_pid"
    exit 1
    ;;
esac
SH

chmod +x "$mock_bin/hyprctl" "$OMARCHY_SCREENSAVER_BIN"
launcher="$ROOT/bin/omarchy-launch-screensaver"

: >"$CALL_LOG"
status=0
"$launcher" force --demo || status=$?
(( status == 137 )) || fail "screensaver launcher preserves SIGKILL status" "got $status"
grep -qxF 'screensaver force --demo' "$CALL_LOG" || fail "screensaver launcher forwards arguments" "$(<"$CALL_LOG")"
grep -Fq 'cursor = { invisible = false }' "$CALL_LOG" ||
  fail "screensaver launcher restores cursor visibility after SIGKILL" "$(<"$CALL_LOG")"
pass "screensaver launcher restores cursor visibility when killed abruptly"

: >"$CALL_LOG"
status=0
HYPRCTL_FAIL_EVAL=1 "$launcher" || status=$?
(( status == 137 )) || fail "keyword fallback preserves SIGKILL status" "got $status"
grep -qxF 'hyprctl keyword cursor:invisible false' "$CALL_LOG" ||
  fail "screensaver launcher falls back to hyprctl keyword" "$(<"$CALL_LOG")"
pass "screensaver launcher falls back to hyprctl keyword when hyprctl eval fails"

: >"$CALL_LOG"
(
  flock -n 9
  "$launcher"
) 9<"$XDG_RUNTIME_DIR/omarchy-screensaver.lock"
! grep -q '^hyprctl ' "$CALL_LOG" ||
  fail "duplicate screensaver exit does not unhide cursor while live instance runs" "$(<"$CALL_LOG")"
pass "duplicate screensaver exit leaves active screensaver cursor hidden"

# Headless mode exits without taking ownership of the cursor.
: >"$CALL_LOG"
"$launcher" --headless
! grep -q '^hyprctl ' "$CALL_LOG" || fail "headless run leaves the cursor alone" "$(<"$CALL_LOG")"
pass "headless run leaves the cursor alone"

: >"$CALL_LOG"
export READY_FIFO="$test_tmp/ready.fifo"
mkfifo "$READY_FIFO"
MOCK_MODE=term-wait timeout --kill-after=2s 15s bash -c '
  "$1" &
  launcher_pid=$!
  read -r ready_line <"$READY_FIFO" &&
    [[ $ready_line == "ready" ]] &&
    kill -TERM "$launcher_pid" &&
    wait "$launcher_pid"
' _ "$launcher" || fail "screensaver launcher exited cleanly after SIGTERM" "$(<"$CALL_LOG")"
mapfile -t events <"$CALL_LOG"
(( ${#events[@]} >= 3 )) || fail "launcher recorded child stop and cursor restore" "$(<"$CALL_LOG")"
[[ ${events[1]} == "screensaver-term" ]] || fail "launcher forwarded SIGTERM to child" "$(<"$CALL_LOG")"
[[ ${events[2]} == *"invisible = false"* ]] || fail "launcher restored cursor after forwarded SIGTERM" "$(<"$CALL_LOG")"
pass "launcher forwards SIGTERM to screensaver child and restores cursor"
