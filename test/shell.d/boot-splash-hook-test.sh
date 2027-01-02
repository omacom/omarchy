#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# etc/initcpio/install/omarchy-splash builds an image on Limine, on
# systemd-boot, and while switching between them.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
if [[ ${1:-} == --managed ]]; then
  cat "$TEST_BACKENDS"
else
  head -n 1 "$TEST_BACKENDS"
fi
SH
chmod +x "$test_tmp/bin/omarchy-boot-backend"

# Prepare a copy of the hook pointing at the repo's default/splash and a fake
# native omarchy-splashd binary so build() runs without host installation.
fake_splashd="$test_tmp/omarchy-splashd"
printf '#!/bin/sh\n' >"$fake_splashd"
chmod +x "$fake_splashd"

sed -e "s|source=/usr/share/omarchy/default/splash|source=$ROOT/default/splash|" \
    -e "s|splashd=/usr/lib/omarchy-splash/omarchy-splashd|splashd=$fake_splashd|" \
  "$ROOT/etc/initcpio/install/omarchy-splash" >"$test_tmp/omarchy-splash"

# Runs the hook's build() where omarchy-boot-backend --managed prints the
# arguments, one per line. Its first addition ends the run.
build_hook() {
  printf '%s\n' "$@" >"$test_tmp/backends"
  (
    export PATH="$test_tmp/bin:$PATH" TEST_BACKENDS="$test_tmp/backends"
    HOOKS=(base udev omarchy-splash)
    error() { echo "error: $*"; }
    add_binary() { echo "added: add_binary $*"; exit 0; }
    source "$test_tmp/omarchy-splash"
    build
  )
}

for backends in "limine" "systemd-boot" "limine systemd-boot"; do
  # shellcheck disable=SC2086 # one backend per word
  output=$(build_hook $backends) || fail "an image for $backends" "$output"
  [[ $output == "added: add_binary $fake_splashd" ]] ||
    fail "an image for $backends" "$output"
done
pass "builds an image on Limine, systemd-boot, and during a switch"

# Fails cleanly when omarchy-splashd is missing.
chmod -x "$fake_splashd"
if output=$(build_hook limine); then
  fail "missing omarchy-splashd must fail build()" "$output"
fi
[[ $output == *"is missing"* ]] || fail "missing omarchy-splashd reports error" "$output"
chmod +x "$fake_splashd"
pass "fails build cleanly when omarchy-splashd is missing"

# Runs build() end-to-end with stubbed mkinitcpio helpers to verify that
# OMARCHY_SPLASH_NO_KMS=1 adds /usr/lib/omarchy-splash/no-kms via add_file /dev/null,
# leaves it absent by default, and installs the retained splash scripts and inputs.
build_full_hook() {
  local no_kms=$1
  printf 'limine\n' >"$test_tmp/backends"
  (
    export PATH="$test_tmp/bin:$PATH" TEST_BACKENDS="$test_tmp/backends"
    OMARCHY_SPLASH_NO_KMS=$no_kms
    HOOKS=(base udev omarchy-splash)
    error() { echo "error: $*"; }
    warning() { :; }
    add_binary() { echo "binary: $*"; }
    add_module() { :; }
    add_all_modules() { :; }
    add_checked_modules() { :; }
    add_full_dir() { echo "dir: $*"; }
    add_udev_rule() { echo "udev: $*"; }
    add_symlink() { echo "symlink: $1 -> $2"; }
    add_runscript() { echo "runscript"; }
    add_file() {
      local dst=${2:-$1}
      [[ $1 == - ]] && cat >/dev/null
      echo "file: $1 -> $dst (${3:-})"
    }
    source "$test_tmp/omarchy-splash"
    build
  )
}

output=$(build_full_hook 1)
grep -qx "binary: $fake_splashd" <<<"$output" ||
  fail "build adds omarchy-splashd binary" "$output"
grep -qx "file: - -> /usr/lib/omarchy-splash/vconsole.conf (644)" <<<"$output" ||
  fail "build adds generated vconsole.conf" "$output"
for script in answer plymouth power-button session stop; do
  grep -qx "file: $ROOT/default/splash/$script -> /usr/lib/omarchy-splash/$script (755)" <<<"$output" ||
    fail "build adds retained splash script $script" "$output"
done
grep -qx "symlink: /usr/bin/plymouth -> /usr/lib/omarchy-splash/plymouth" <<<"$output" ||
  fail "build symlinks /usr/bin/plymouth to the stand-in" "$output"
grep -qx "udev: 60-input-id.rules" <<<"$output" ||
  fail "build adds input-id udev rules for libinput" "$output"
grep -qx "runscript" <<<"$output" ||
  fail "build adds runscript" "$output"
grep -qx "file: /dev/null -> /usr/lib/omarchy-splash/no-kms (644)" <<<"$output" ||
  fail "OMARCHY_SPLASH_NO_KMS=1 must add /usr/lib/omarchy-splash/no-kms directly" "$output"
pass "adds native daemon, retained inputs, and no-kms marker when OMARCHY_SPLASH_NO_KMS=1 is set"

output=$(build_full_hook "")
if grep -Fq "/usr/lib/omarchy-splash/no-kms" <<<"$output"; then
  fail "no-kms marker must be omitted by default" "$output"
fi
pass "omits no-kms marker by default"

# add_omarchy_splash_dir bulk-copies static data directories, points chained
# relative directory symlinks at the resolved target so they never dangle in
# the image, and triggers mkinitcpio's add_* build-error trap when cp fails.
mkdir -p "$test_tmp/copy/opt/xkb/sub" "$test_tmp/copy/share/X11" "$test_tmp/copy/buildroot"
printf 'xkb-data\n' >"$test_tmp/copy/opt/xkb/sub/us"
ln -s "$test_tmp/copy/opt/xkb" "$test_tmp/copy/share/xkb-current"
ln -s ../xkb-current "$test_tmp/copy/share/X11/xkb"
(
  BUILDROOT="$test_tmp/copy/buildroot"
  add_dir() { mkdir -p "$BUILDROOT$1"; }
  add_symlink() { ln -sfn "$2" "$BUILDROOT$1"; }
  error() { echo "error: $*" >&2; }
  source "$test_tmp/omarchy-splash"
  add_omarchy_splash_dir "$test_tmp/copy/share/X11/xkb"
)
link_target=$(readlink "$test_tmp/copy/buildroot$test_tmp/copy/share/X11/xkb")
[[ $link_target == "$test_tmp/copy/opt/xkb" ]] ||
  fail "add_omarchy_splash_dir points chained symlinks at the resolved target" "$link_target"
[[ $(<"$test_tmp/copy/buildroot$link_target/sub/us") == "xkb-data" ]] ||
  fail "add_omarchy_splash_dir copies target directory contents"
pass "bulk-copies static splash data directories and resolves chained symlinks"

mkdir -p "$test_tmp/copy/failsrc" "$test_tmp/copy/failroot"
printf 'data\n' >"$test_tmp/copy/failsrc/file"
copy_errors=$(
  set +e
  set -o functrace
  declare -i _builderrors=0
  trap '(( $? )) && [[ ${FUNCNAME[0]:-} == add_* ]] && (( ++_builderrors ))' RETURN
  BUILDROOT="$test_tmp/copy/failroot"
  # Create a file where the destination directory should be so cp -a fails even as root.
  add_dir() { mkdir -p "$(dirname "$BUILDROOT$1")" && : >"$BUILDROOT$1"; }
  error() { :; }
  source "$test_tmp/omarchy-splash"
  add_omarchy_splash_dir "$test_tmp/copy/failsrc" 2>/dev/null
  printf '%d\n' "$_builderrors"
)
(( copy_errors >= 1 )) ||
  fail "add_omarchy_splash_dir increments mkinitcpio's _builderrors on copy failure" "errors=$copy_errors"
pass "reports splash data copy failures to mkinitcpio"

# Exercise both hooks on a private controlling terminal. Redirect only the
# device and filesystem paths, so stty still changes a real terminal.
mkdir -p "$test_tmp/runtime/systemd"
: >"$test_tmp/cmdline"
sed -e "s|/run/omarchy-splash|$test_tmp/runtime/splash|g" \
    -e "s|/run/systemd/system|$test_tmp/runtime/systemd|g" \
    -e "s|/proc/cmdline|$test_tmp/cmdline|g" \
    -e 's|/dev/tty1|/dev/tty|g' \
    -e 's|/usr/lib/omarchy-splash/session|/usr/bin/true|g' \
    -e "s|/usr/lib/omarchy-splash/stop|bash $test_tmp/stop|g" \
  "$ROOT/etc/initcpio/hooks/omarchy-splash" >"$test_tmp/hook"
sed -e "s|/run/omarchy-splash|$test_tmp/runtime/splash|g" -e 's|/dev/tty1|/dev/tty|g' \
  "$ROOT/default/splash/stop" >"$test_tmp/stop"
export SPLASH_TEST_DIR="$test_tmp"
cat >"$test_tmp/check-console" <<'SH'
set -e
source "$SPLASH_TEST_DIR/hook"
pidof() { return 1; }
export -f pidof

getarg() { printf '%s\n' y; }
stty echo
before=$(stty -g)
run_hook
[[ $(stty -a) =~ (^|[[:space:]])-echo[[:space:]] ]]
run_emergencyhook
[[ $(stty -g) == "$before" ]]

printf 'text-only\n'
getarg() { return 0; }
run_hook
run_emergencyhook
SH
output=$(script -qec 'bash "$SPLASH_TEST_DIR/check-console"' /dev/null) ||
  fail "the splash disables echo and restores the original terminal settings" "$output"
[[ ${output%%text-only*} == *$'\033[2J\033[H'* ]] || fail "splash emergency boot clears the console"
[[ ${output#*text-only} != *$'\033[2J'* ]] || fail "text-only emergency boot preserves console output"
pass "disables and restores terminal echo and preserves text-only emergency output"
