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
[[ $* == *" status --porcelain" ]] && { printf '%s' "${OMARCHY_TEST_GIT_STATUS:-}"; exit 0; }
if [[ $1 == "clone" ]]; then
  mkdir -p "${*: -1}/.git"
  printf '%s' "${*: -2:1}" >"${*: -1}/.git/origin"
  [[ -n ${OMARCHY_TEST_GIT_EMPTY:-} ]] || printf 'cloned\n' >"${*: -1}/${OMARCHY_TEST_GIT_SCENE:-Screensaver.qml}"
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
  fail "omarchy-screensaver-install refuses a repository with no screensaver in it"
fi
[[ ! -e $screensavers/empty ]] || fail "a repository with no screensaver in it is not installed"
pass "a repository with no screensaver in it is not installed"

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

[[ $(run omarchy-screensaver-list | head -1) == "terminal-effects" ]] ||
  fail "Terminal Effects is listed first" "$(run omarchy-screensaver-list)"

for name in plasma terminal-effects ../mine; do
  if run omarchy-screensaver-remove "$name" >/dev/null; then
    fail "omarchy-screensaver-remove refuses '$name'"
  fi
done
[[ -d $ROOT/default/screensavers/plasma && -d $screensavers/mine ]] ||
  fail "a refused removal removes nothing"
pass "a screensaver Omarchy ships, and a name that climbs out of the folder, cannot be removed"

run omarchy-screensaver-remove night-drive >/dev/null || fail "omarchy-screensaver-remove removes an installed screensaver"
[[ $(run omarchy-screensaver-current) == "terminal-effects" ]] ||
  fail "Terminal Effects is shown again once the picked screensaver is removed" "$(run omarchy-screensaver-current)"
pass "removing the picked screensaver brings back Terminal Effects"

OMARCHY_TEST_GIT_SCENE=screensaver.wasm install_screensaver "https://example.com/omarchy-embers-screensaver.git" ||
  fail "omarchy-screensaver-install installs a WebAssembly screensaver" "$(cat "$test_tmp/out")"
[[ $(run omarchy-screensaver-current) == "embers" ]] ||
  fail "an installed WebAssembly screensaver becomes the one shown" "$(run omarchy-screensaver-current)"

# The commands name the native screensaver by its path, so a copy of each names
# the stub instead.
native="$test_tmp/native"
cat >"$native" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_NATIVE_CALLS"
[[ $1 != "--module" ]] || exit "${OMARCHY_TEST_NATIVE_STATUS:-0}"
SH
printf '#!/bin/bash\nprintf "accent\\t#010203\\n"\n' >"$mock_bin/omarchy-theme-color"
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/omarchy-toggle-enabled"
printf '#!/bin/bash\nexit 0\n' >"$mock_bin/omarchy-hw-software-rendering"
for command in omarchy-launch-screensaver omarchy-screensaver-run; do
  sed "s|/usr/lib/omarchy-screensaver/omarchy-screensaver|$native|" "$ROOT/bin/$command" >"$mock_bin/$command"
done
chmod +x "$native" "$mock_bin"/*

launch() {
  : >"$test_tmp/native-calls"
  OMARCHY_TEST_NATIVE_CALLS="$test_tmp/native-calls" run omarchy-launch-screensaver force >"$test_tmp/out" || true
  cat "$test_tmp/native-calls"
}

shown=$'--module '"$screensavers/embers/screensaver.wasm"$' --colors accent\t#010203 force'
[[ $(launch) == "$shown" ]] || fail "a WebAssembly screensaver is shown by the native one, GPU or not" "$(launch)"
for status in 1 2; do
  [[ $(OMARCHY_TEST_NATIVE_STATUS=$status launch) == "$shown"$'\nforce' ]] ||
    fail "a WebAssembly screensaver that fails gives way to Terminal Effects" "$(OMARCHY_TEST_NATIVE_STATUS=$status launch)"
done
[[ $(OMARCHY_TEST_NATIVE_STATUS=143 launch) == "$shown" ]] ||
  fail "a WebAssembly screensaver that was stopped does not come back as Terminal Effects"
pass "a WebAssembly screensaver installs, is shown by the native one, and gives way to Terminal Effects when it fails"

run omarchy-screensaver-remove embers >/dev/null || fail "omarchy-screensaver-remove removes a WebAssembly screensaver"
[[ $(run omarchy-screensaver-current) == "terminal-effects" ]] || fail "a removed WebAssembly screensaver is no longer picked"
pass "a WebAssembly screensaver is removed as any other is"
