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
[[ $* == *" status --ignored --porcelain"* ]] && { printf '%s' "${OMARCHY_TEST_GIT_STATUS:-}"; exit 0; }
if [[ $1 == "clone" ]]; then
  mkdir -p "${*: -1}/.git"
  touch "${*: -1}/.git/HEAD" "${*: -1}/.git/config"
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

# Exercise real checkouts without launching a screensaver.
(
  export HOME="$home" PATH="$mock_bin:$ROOT/bin:$PATH"
  rm "$mock_bin/git"
  ln -s /bin/true "$mock_bin/omarchy-screensaver-set"
  repo="$test_tmp/night"
  scene="$screensavers/night"
  git init -q "$repo"
  publish() {
    git -C "$repo" add -A
    git -C "$repo" -c user.name=test -c user.email=test@example.org commit -qm change
  }
  echo original >"$repo/Screensaver.qml"
  publish
  git clone -q "$repo" "$scene"

  git -C "$scene" worktree add -q --detach "$test_tmp/linked"
  if install_screensaver "$repo"; then fail "reinstall refuses linked worktrees"; fi
  git -C "$test_tmp/linked" status --porcelain
  git -C "$scene" worktree remove "$test_tmp/linked"

  git -C "$scene" config status.showUntrackedFiles no
  touch "$scene/art"
  if install_screensaver "$repo"; then fail "reinstall detects hidden untracked files"; fi
  rm "$scene/art"

  cat >"$mock_bin/git" <<'SH'
#!/bin/bash
[[ $1 == "clone" ]] && touch "$HOME/.config/omarchy/screensavers/night/note"
exec /usr/bin/git "$@"
SH
  chmod +x "$mock_bin/git"
  if install_screensaver "$repo"; then fail "reinstall detects edits during clone"; fi
  rm "$scene/note" "$mock_bin/git"

  ln -s /bin/false "$mock_bin/mv"
  if install_screensaver "$repo"; then fail "reinstall reports a failed move"; fi
  [[ -f $scene/Screensaver.qml ]] || fail "a failed move keeps the installed copy"
  rm "$mock_bin/mv"

  cat >"$mock_bin/mv" <<'SH'
#!/bin/bash
echo sketch >"$HOME/.config/omarchy/screensavers/night/art"
/usr/bin/mv "$@" || exit 1
kill -TERM $$
SH
  chmod +x "$mock_bin/mv"
  if install_screensaver "$repo"; then fail "reinstall reports an interrupted exchange"; fi
  grep -qx sketch "$screensavers"/.install.*/screensaver/art || fail "an interrupted exchange keeps late edits"
  rm "$mock_bin/mv"

  git -C "$scene" switch -qc alternate
  if install_screensaver "$repo"; then fail "reinstall refuses a different checked-out branch"; fi
  git -C "$scene" switch -q -
  install_screensaver "$repo" || fail "a clean checkout can be reinstalled"
  [[ $(git -C "$scene" config status.showUntrackedFiles) == "no" ]] ||
    fail "reinstall preserves local Git settings"
  # A local tracking branch is absent from a fresh clone of the same default.
  git -C "$scene" branch private-track
  git -C "$scene" branch --set-upstream-to=private-track
  if install_screensaver "$repo"; then fail "reinstall refuses to lose a custom upstream"; fi
  [[ $(git -C "$scene" rev-parse --abbrev-ref '@{upstream}') == "private-track" ]] ||
    fail "the original checkout still tracks its local branch"
  git -C "$scene" branch --set-upstream-to="origin/$(git -C "$scene" branch --show-current)"
  git -C "$scene" branch -d private-track

  git -C "$repo" branch -m renamed-default
  if omarchy-screensaver-update; then fail "update reports a missing remote branch"; fi
  [[ $(<"$scene/Screensaver.qml") == "original" ]] || fail "a missing branch leaves the scene alone"
  install_screensaver "$repo" || fail "a reinstall follows the renamed default branch"
  [[ $(git -C "$scene" rev-parse --abbrev-ref '@{upstream}') == "origin/renamed-default" ]] ||
    fail "the reinstalled clone tracks the new branch"
  pass "reinstall protects local files and linked checkouts"

  echo score >"$scene/.git/info/exclude"
  echo local >"$scene/score"
  echo shipped >"$repo/score"
  publish
  if omarchy-screensaver-update; then fail "update refuses an ignored file collision"; fi
  [[ $(<"$scene/score") == "local" ]] || fail "update keeps the local score"
  rm "$scene/score"
  mkdir "$scene/score"
  touch "$scene/score/local"
  if omarchy-screensaver-update; then fail "update refuses to replace an ignored directory"; fi
  rm "$scene/score/local"
  rmdir "$scene/score"
  echo local >"$scene/score"
  rm "$repo/score"
  mkdir "$repo/score"
  touch "$repo/score/data"
  publish
  if omarchy-screensaver-update; then fail "update refuses to replace an ignored file with a directory"; fi
  rm "$scene/score"
  omarchy-screensaver-update
  [[ -f $scene/score/data ]] || fail "a conflict-free update fast forwards"

  mv "$repo/Screensaver.qml" "$repo/Real.qml"
  ln -s Real.qml "$repo/Screensaver.qml"
  publish
  omarchy-screensaver-update || fail "an in-tree link to the scene is valid"
  [[ -L $scene/Screensaver.qml ]] || fail "the linked entry point was installed"
  rm "$repo/Real.qml"
  publish
  if omarchy-screensaver-update; then fail "update rejects a dangling entry point"; fi
  rm "$repo/Screensaver.qml"
  publish
  if omarchy-screensaver-update; then fail "update requires Screensaver.qml"; fi
  [[ -f $scene/Screensaver.qml ]] || fail "update keeps the working screensaver"
  pass "updates preserve ignored files and require a screensaver"
)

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
