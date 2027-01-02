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

# A package's program. The launcher runs from a copy that names a stand-in for
# the native screensaver, which would otherwise come up on the desktop of
# whoever runs this.
packaged="$test_tmp/packaged"
program_home="$test_tmp/program-home"
untrusted="$program_home/.config/omarchy/screensavers/untrusted"
ran="$test_tmp/ran"
fell_back="$test_tmp/fell-back"
mkdir -p "$packaged/scenes" "$packaged/not-executable" "$packaged/theme" "$untrusted"

cat >"$packaged/scenes/run" <<'SH'
#!/bin/bash
echo $$ >"$RAN"
[[ -z ${PROGRAM_STATUS:-} ]] || exit "$PROGRAM_STATUS"
exec sleep 30
SH
cp "$packaged/scenes/run" "$packaged/theme/run"
cp "$packaged/scenes/run" "$untrusted/run"
cp "$packaged/scenes/run" "$packaged/not-executable/run"
chmod +x "$packaged"/{scenes,theme}/run "$untrusted/run"
chmod -x "$packaged/not-executable/run"

printf '#!/bin/bash\necho native >"$FELL_BACK"\n' >"$mock_bin/native-screensaver"
sed "s|^native=.*|native=$mock_bin/native-screensaver|" "$ROOT/bin/omarchy-launch-screensaver" >"$test_tmp/launch"
grep -q "^native=$mock_bin/native-screensaver$" "$test_tmp/launch" || fail "the launcher's native screensaver is stubbed"
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/omarchy-hw-software-rendering"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-shell"
chmod +x "$mock_bin"/* "$test_tmp/launch"

program_env=(env HOME="$program_home" XDG_STATE_HOME="$program_home/.local/state" XDG_RUNTIME_DIR="$test_tmp"
  OMARCHY_PATH="$ROOT" OMARCHY_PACKAGED_SCREENSAVERS_PATH="$packaged" PATH="$mock_bin:$ROOT/bin:$PATH" RAN="$ran" FELL_BACK="$fell_back")

wait_for_program() {
  for _ in {1..100}; do
    [[ ! -s $ran ]] || return 0
    sleep 0.05
  done
  fail "the program starts"
}

program_ended() {
  for _ in {1..40}; do
    kill -0 "$1" 2>/dev/null || return 0
    sleep 0.05
  done
  return 1
}

listed=$("${program_env[@]}" omarchy-screensaver-list)
[[ $listed == $'terminal-effects\nmedusa\nscenes' ]] ||
  fail "only an executable run in the packaged folder is listed" "$listed"
"${program_env[@]}" omarchy-screensaver-set scenes >/dev/null || fail "a package's program can be picked"
[[ $("${program_env[@]}" omarchy-screensaver-current) == "scenes" ]] || fail "a picked program is the one in use"
pass "a package's program is listed and picked"

if "${program_env[@]}" omarchy-screensaver-set untrusted >/dev/null; then
  fail "a program outside the packaged folder can't be picked"
fi
for name in untrusted not-executable theme ../packaged/scenes; do
  if "${program_env[@]}" PROGRAM_STATUS=0 omarchy-screensaver-run "$name" 2>/dev/null; then
    fail "omarchy-screensaver-run refuses the program of '$name'"
  fi
  [[ ! -e $ran ]] || fail "the program of '$name' is not run"
done
pass "a program of the user's own, or a theme's, is never run"

status=0
"${program_env[@]}" omarchy-screensaver-run scenes --look "$test_tmp" 2>"$test_tmp/err" || status=$?
(( status == 1 )) && [[ ! -e $ran ]] || fail "--look refuses a program without running it" "status: $status"
grep -q "scenes is a program screensaver and cannot be previewed" "$test_tmp/err" || fail "a refused --look says why" "$(<"$test_tmp/err")"
pass "a program is refused a look in a window"

for status in 0 143 137; do
  rm -f "$ran" "$fell_back"
  "${program_env[@]}" PROGRAM_STATUS="$status" "$test_tmp/launch" force
  [[ -s $ran && ! -e $fell_back ]] || fail "a program that ends with $status was dismissed, not broken"
done
for status in 1 3; do
  rm -f "$ran" "$fell_back"
  "${program_env[@]}" PROGRAM_STATUS="$status" "$test_tmp/launch" force
  [[ -s $ran && -e $fell_back ]] || fail "a program that fails with $status gives way to Terminal Effects"
done
pass "a program that fails gives way to Terminal Effects, and one that was dismissed does not"

# Stopped as the lock and the idle service stop it: by the runner's command
# line, here only the runner this launcher started.
rm -f "$ran" "$fell_back"
"${program_env[@]}" "$test_tmp/launch" force &
launcher=$!
wait_for_program
program=$(<"$ran")
runner=$(pgrep -P "$launcher" -f "$pattern") || fail "a stop reaches the runner while its program is up"
[[ $(ps -o ppid= -p "$program" | tr -d ' ') == "$runner" ]] || fail "the program is the runner's child"
kill -TERM "$runner"
wait "$launcher" || true
program_ended "$program" || fail "a stop ends the program too"
[[ ! -e $fell_back ]] || fail "a stopped program does not give way to Terminal Effects"
pass "a stop reaches the runner, and through it the program"

rm -r "$packaged/scenes"
[[ $("${program_env[@]}" omarchy-screensaver-current) == "terminal-effects" ]] ||
  fail "Terminal Effects is back once the picked program's package is removed"
pass "removing the package of the picked program brings back Terminal Effects"

# Ambient undoes its own setup, which it can only do while it is installed.
calls="$test_tmp/calls"
for command in omarchy-pkg-add omarchy-pkg-drop omarchy-ambient; do
  printf '#!/bin/bash\necho "%s $*" >>"$CALLS"\n[[ "%s $*" != "${CALL_FAILS:-}" ]]\n' "$command" "$command" >"$mock_bin/$command"
  chmod +x "$mock_bin/$command"
done
ambient() {
  : >"$calls"
  "${program_env[@]}" CALLS="$calls" CALL_FAILS="${2:-}" "omarchy-$1-media-ambient" >/dev/null
}

ambient install || fail "omarchy-install-media-ambient installs Ambient"
[[ $(<"$calls") == $'omarchy-pkg-add omarchy-ambient\nomarchy-ambient install' ]] || fail "Ambient sets itself up once installed" "$(<"$calls")"
if ambient install "omarchy-pkg-add omarchy-ambient" || grep -q "^omarchy-ambient" "$calls"; then
  fail "a failed install stops before Ambient's setup" "$(<"$calls")"
fi
ambient remove || fail "omarchy-remove-media-ambient removes Ambient"
[[ $(<"$calls") == $'omarchy-ambient remove\nomarchy-pkg-drop omarchy-ambient' ]] || fail "Ambient undoes its setup before it is dropped" "$(<"$calls")"
if ambient remove "omarchy-ambient remove" || grep -q "^omarchy-pkg-drop" "$calls"; then
  fail "Ambient stays installed while its setup could not be undone" "$(<"$calls")"
fi
pass "Ambient is set up after its package is installed and undone before it is dropped"
