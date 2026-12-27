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

# Compiled shaders are kept between starts. The kept one is swapped for a marked
# one, so the host seeing the mark is what tells that nothing was compiled.
if [[ -x /usr/lib/qt6/bin/qsb ]]; then
  mkdir -p "$screensavers/glow"
  touch "$screensavers/glow/Screensaver.qml"
  echo 'const float GAIN = 0.5;' >"$test_tmp/gain.glsl"
  ln -s "$test_tmp/gain.glsl" "$screensavers/glow/gain.glsl"
  cat >"$screensavers/glow/glow.frag" <<'GLSL'
#version 440
#extension GL_GOOGLE_include_directive : enable
#include "gain.glsl"
layout(location = 0) out vec4 fragColor;
void main() { fragColor = vec4(GAIN); }
GLSL
  cat >"$mock_bin/quickshell" <<'SH'
#!/bin/bash
cp "${2%/shell.qml}/scene/glow.frag.qsb" "$TOLD"
SH

  glow() {
    rm -f "$test_tmp/told"
    TOLD="$test_tmp/told" XDG_CACHE_HOME="$test_tmp/cache" XDG_RUNTIME_DIR="$test_tmp" run omarchy-screensaver-run glow >"$test_tmp/out" 2>&1 ||
      fail "a screensaver with a shader runs" "$(<"$test_tmp/out")"
  }
  compiled() { [[ -s $test_tmp/told && $(<"$test_tmp/told") != "kept" ]]; } 2>/dev/null

  glow
  compiled || fail "a shader is compiled on the first start"

  mkdir "$test_tmp/kept"
  mark() {
    tar -xf "$test_tmp/cache/omarchy/screensavers/glow.tar" -C "$test_tmp/kept"
    echo "kept" >"$test_tmp/kept/scene/glow.frag.qsb"
    [[ -z ${1:-} ]] || sed -i "$1" "$test_tmp/kept/kept"
    tar -cf "$test_tmp/cache/omarchy/screensavers/glow.tar" -C "$test_tmp/kept" kept scene/glow.frag.qsb
  }
  mark
  glow
  [[ $(<"$test_tmp/told") == "kept" ]] || fail "an unchanged shader is not compiled again"

  echo 'const float GAIN = 0.8;' >"$test_tmp/gain.glsl"
  glow
  compiled || fail "a shader is compiled again once a file it includes changes"

  mark "s/$(/usr/lib/qt6/bin/qsb --version)/an older qsb/"
  glow
  compiled || fail "a shader is compiled again by another qsb"

  mark
  tar --delete -f "$test_tmp/cache/omarchy/screensavers/glow.tar" scene/glow.frag.qsb
  glow
  compiled || fail "a shader is compiled again when the kept one is missing"

  rm -r "$test_tmp/cache"
  touch "$test_tmp/cache"
  glow
  compiled || fail "a shader is compiled when nothing can be kept"
  pass "compiled shaders are kept until the screensaver changes"
else
  skip "qsb not installed on this host"
fi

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
