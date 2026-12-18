#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-update-boot-splash --theme follows a theme change: where the boot
# image runs Plymouth, it rebuilds it when the theme's Plymouth images differ
# from the ones its last rebuild took, and again when they changed while it
# ran; where it runs the boot splash, which reads its colors from the ESP, it
# rebuilds nothing.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

root="$test_tmp/root"
images="$root/var/lib/omarchy/login/plymouth"
log="$test_tmp/rebuild.log"
mkdir -p "$root/etc/mkinitcpio.conf.d" "$images" "$test_tmp/bin"
printf 'HOOKS=(base systemd plymouth autodetect block filesystems fsck)\n' >"$root/etc/mkinitcpio.conf"

cat >"$test_tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo limine
SH
# Records each rebuild, whether a shutdown waited for it, and runs what the
# case asks for while it builds.
cat >"$test_tmp/bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
printf 'rebuild%s\n' "${INHIBITED:+ inhibited}" >>"$TEST_LOG"
eval "${DURING_REBUILD:-}" || true
SH
cat >"$test_tmp/bin/systemd-inhibit" <<'SH'
#!/bin/bash
[[ " $* " == *" --what=shutdown "* && " $* " == *" --mode=block "* ]] && export INHIBITED=1
while [[ $1 == --* ]]; do shift; done
exec "$@"
SH
chmod +x "$test_tmp/bin/"*

update() {
  : >"$log"
  OMARCHY_BOOT_SPLASH_ROOT="$root" PATH="$test_tmp/bin:$PATH" TEST_LOG="$log" \
    "$ROOT/bin/omarchy-update-boot-splash" "$@"
}

assert_rebuilds() {
  local description=$1 expected=$2 actual
  actual=$(cat "$log")
  [[ $actual == "$expected" ]] || fail "$description" "expected: '$expected', got: '$actual'"
  pass "$description"
}

printf 'one' >"$images/logo.png"
update --theme
assert_rebuilds "new Plymouth images rebuild the image, with shutdown held off" "rebuild inhibited"

update --theme
assert_rebuilds "the same images rebuild nothing" ""

printf 'two' >"$images/logo.png"
update --theme
assert_rebuilds "changed images rebuild again" "rebuild inhibited"

printf 'three' >"$images/logo.png"
DURING_REBUILD='[[ $(cat "'"$images"'/logo.png") == three ]] && printf four >"'"$images"'/logo.png"' update --theme
assert_rebuilds "images changed during a rebuild rebuild once more" $'rebuild inhibited\nrebuild inhibited'

# The writer swaps the directory for the next set and deletes the last, which
# can take the files from under a hash already in it.
cat >"$test_tmp/bin/sha256sum" <<'SH'
#!/bin/bash
if [[ ${1:-} == -- && ! -e $TEST_LOG.hashed ]]; then
  touch "$TEST_LOG.hashed"
  echo "sha256sum: ./logo.png: No such file or directory" >&2
  exit 1
fi
exec /usr/bin/sha256sum "$@"
SH
chmod +x "$test_tmp/bin/sha256sum"
printf 'swapped' >"$images/logo.png"
update --theme
assert_rebuilds "a set swapped away mid-hash is hashed again, and rebuilt" "rebuild inhibited"
[[ -e $log.hashed ]] || fail "the swapped-away case ran through the failing hash"
rm -f "$test_tmp/bin/sha256sum" "$log.hashed"
update --theme
assert_rebuilds "the set hashed on the second try is the one recorded" ""

update
assert_rebuilds "without --theme a Plymouth image rebuilds nothing" ""

printf 'HOOKS=(base udev keyboard autodetect omarchy-splash block encrypt filesystems fsck)\n' >"$root/etc/mkinitcpio.conf"
printf 'five' >"$images/logo.png"
update --theme
assert_rebuilds "the boot splash's image is not rebuilt for a theme" ""
