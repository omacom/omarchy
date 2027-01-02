#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

theme="$test_tmp/.local/state/omarchy/current/theme"
flag="$test_tmp/.local/state/omarchy/toggles/startup-sound-on"
mkdir -p "$test_tmp/bin" "$theme"

printf '#!/bin/bash\n' >"$test_tmp/bin/wpctl"
printf '#!/bin/bash\necho "${@: -1}" >>"%s/played"\nexit 1\n' "$test_tmp" >"$test_tmp/bin/pw-play"
chmod +x "$test_tmp/bin/"*

startup_sound() {
  HOME="$test_tmp" PATH="$test_tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-startup-sound" "$@"
}

startup_sound on
[[ -f $flag && ! -e $test_tmp/played ]] || fail "a theme without a sound turns on and stays silent"
pass "a theme without a sound turns on and stays silent"

touch "$theme/startup.wav" "$theme/startup.mp3"
startup_sound play || fail "a player that fails doesn't fail the command"
[[ $(<"$test_tmp/played") == "$theme/startup.mp3" ]] || fail "one sound plays"
pass "one sound plays"

startup_sound off
[[ ! -e $flag && $(wc -l <"$test_tmp/played") == 1 ]] || fail "turning it off plays nothing"
pass "turning it off plays nothing"
