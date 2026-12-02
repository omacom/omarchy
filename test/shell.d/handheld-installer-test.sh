#!/bin/bash

set -eu -o pipefail

source "${BASH_SOURCE[0]%/*}/base-test.sh"
source_dir=$ROOT/install/handheld
fixture=$(mktemp -d)
trap 'rm -rf -- "$fixture"' EXIT
export HOME="$fixture/home with spaces"
export XDG_DATA_HOME="$fixture/share with spaces"
export XDG_CONFIG_HOME="$fixture/config with spaces"
export XDG_RUNTIME_DIR="$fixture/runtime"
export TEST_INSTALLED="$fixture/installed"
export TEST_PACKAGE_CALLS="$fixture/package-calls"
export TEST_OFFLINE_CALLS="$fixture/offline-calls"
export TEST_CACHE="$fixture/pacman cache"
export TEST_RELOADS="$fixture/autostart-reloads"
export PATH="$fixture/bin:$PATH"

release=$fixture/release
installer=$release/install
store=$XDG_DATA_HOME/omarchy-handheld
desktop=$XDG_DATA_HOME/applications/omarchy-handheld.desktop
launcher=$HOME/.local/bin/omarchy-handheld
mkdir -m 700 -- "$HOME" "$XDG_RUNTIME_DIR" "$fixture/bin"
mkdir -p -- "$release/bin" "$release/libexec" "$release/share/applications" "$release/share/autostart" "$TEST_CACHE"
cp -- "$source_dir/install" "$installer"
cp -- "$source_dir/libexec/"{startup,display,input,input-watch.py,power,power-hold.py,audio,game-tools,sleep,device-controls,media,keyboard,package-plan} "$release/libexec/"
cp -- "$source_dir/share/autostart/omarchy-handheld.desktop" "$release/share/autostart/"
: >"$release/libexec/hardware-rc71l"
printf '%s\n' vulkan-radeon lib32-vulkan-radeon steam >"$release/packages"
printf '[Desktop Entry]\nExec=omarchy-handheld\n' >"$release/share/applications/omarchy-handheld.desktop"
cp -- "$release/packages" "$TEST_INSTALLED"

cp -- "$source_dir/bin/omarchy-handheld" "$release/bin/"
cat >"$release/libexec/hardware" <<'SH'
#!/bin/bash
if [[ $1 == "status" ]]; then
  printf 'Hardware: ASUS ROG Ally (RC71L)\n'
  exit 0
fi
[[ $1 == "identify" ]] || exit 2
if [[ ${TEST_DEVICE:-RC71L} == "RC71L" ]]; then
  printf 'asus-rog-ally-rc71l\n'
else
  printf 'Unsupported hardware.\n' >&2
  exit 1
fi
SH
cat >"$release/libexec/session" <<'SH'
#!/bin/bash
case $1 in
  status) printf '%s\n' "${TEST_MODE:-desktop}" ;;
  recoverable) printf '%s\n' "$2" ;;
  recover) printf '%s\n' "$2" >"$XDG_RUNTIME_DIR/recovered" ;;
  *) exit 2 ;;
esac
SH
cp -- "$ROOT/bin/omarchy-cmd-present" "$fixture/bin/"
cp -- "$ROOT/bin/omarchy-update-lock" "$fixture/bin/"
cp -- "$ROOT/bin/omarchy-i18n" "$fixture/bin/"
cat >"$fixture/bin/omarchy" <<'SH'
#!/bin/bash
exit 0
SH
for helper in omarchy-hw-x86 omarchy-menu-select omarchy-shell omarchy-notification-send; do
  cp -- "$fixture/bin/omarchy" "$fixture/bin/$helper"
done
cat >"$fixture/bin/systemctl" <<'SH'
#!/bin/bash
[[ $* != "--user daemon-reload" ]] || printf 'reload\n' >>"$TEST_RELOADS"
SH
cat >"$fixture/bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
grep -Fxq -- "$1" "$TEST_INSTALLED"
SH
cat >"$fixture/bin/pacman" <<'SH'
#!/bin/bash
if [[ $1 == "-Qq" ]]; then
  cat -- "$TEST_INSTALLED"
  exit
fi
[[ $1 == "-Sp" ]] || exit 1
[[ ${TEST_REPO_UNAVAILABLE:-0} == 0 ]] || exit 1
if [[ ${TEST_REPO_RACE:-0} == 1 ]]; then
  sed -i '/^lib32-vulkan-radeon$/d' "$TEST_INSTALLED"
fi
while [[ $1 != "--" ]]; do
  if [[ $1 == "--print-format" ]]; then
    format=$2
  fi
  shift
done
shift
[[ $format == '%r|%n|%v|%f|%h' && $* == "steam" ]] || exit 1
for package in steam lib32-demo; do
  version=1.0-1
  if [[ $package == "lib32-demo" && ${TEST_PLAN_RACE:-0} == 1 ]] && omarchy-update-lock held; then
    version=1.0-2
  fi
  checksum=$(printf 'Fixture archive for %s\n' "$package" | sha256sum)
  printf 'multilib|%s|%s|%s-%s-x86_64.pkg.tar.zst|%s\n' "$package" "$version" "$package" "$version" "${checksum%% *}"
done
SH
cat >"$fixture/bin/pacman-conf" <<'SH'
#!/bin/bash
case $* in
  CacheDir) printf '%s\n' "$TEST_CACHE" ;;
  SigLevel) printf '%s\n' "${TEST_OFFLINE_GLOBAL_POLICY:-PackageRequired}" PackageTrustedOnly ;;
  '--repo multilib SigLevel')
    if [[ -n ${TEST_OFFLINE_REPO_POLICY:-} ]] && omarchy-update-lock held; then
      printf '%s\n' "$TEST_OFFLINE_REPO_POLICY"
    fi
    ;;
  *) exit 1 ;;
esac
SH
cat >"$fixture/bin/sudo" <<'SH'
#!/bin/bash
omarchy-update-lock held || exit 1
[[ $* != "/usr/bin/true" ]] || exit 0
if [[ ${TEST_AUTH_EXPIRED:-0} == 1 ]]; then
  printf 'sudo: a password is required\n' >&2
  exit 1
fi
case $* in
  '-n -- /usr/bin/pacman -S --noconfirm --needed -- steam')
    printf 'steam\n' >>"$TEST_PACKAGE_CALLS"
    [[ ${TEST_PACKAGE_FAIL:-0} == 0 ]] || exit 1
    printf 'steam\n' >>"$TEST_INSTALLED"
    ;;
  '-n -- /usr/bin/unshare --net -- /usr/bin/pacman -S --noconfirm --needed -- steam')
    printf '%s\n' "$@" >>"$TEST_OFFLINE_CALLS"
    [[ ${TEST_OFFLINE_INSTALL_FAIL:-0} == 0 ]] || exit 1
    printf '%s\n' steam lib32-demo >>"$TEST_INSTALLED"
    ;;
  *) exit 1 ;;
esac
SH

real_mv=$(type -P mv)
export TEST_REAL_MV=$real_mv
cat >"$fixture/bin/mv" <<'SH'
#!/bin/bash
destination=${!#}
if [[ $1 == "--exchange" && ${TEST_REPAIR_FAIL:-0} == 1 ]]; then
  exit 1
fi
if [[ $destination == "$XDG_DATA_HOME/omarchy-handheld/selected" ]]; then
  if [[ ${TEST_MV_KILL:-0} == 1 ]]; then
    kill -KILL "$PPID"
    exit 1
  fi
  [[ ${TEST_MV_FAIL:-0} == 0 ]] || exit 1
fi
if [[ $destination == "$XDG_DATA_HOME/omarchy-handheld" ]]; then
  if [[ ${TEST_STORE_KILL:-0} == 1 ]]; then
    kill -KILL "$PPID"
    exit 1
  fi
  [[ ${TEST_STORE_FAIL:-0} == 0 ]] || exit 1
fi
exec "$TEST_REAL_MV" "$@"
SH
chmod +x -- "$fixture"/bin/* "$release"/bin/* "$release"/libexec/*

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

LC_ALL=C
export LC_ALL
mkdir -p -- "$fixture/packaged/install"
ln -s -- "$release" "$fixture/packaged/install/handheld"
entry=$ROOT/bin/omarchy-install-gaming-handheld
OMARCHY_PATH="$fixture/packaged" "$entry" --supported || fail "packaged command did not recognise the original Ally"
if TEST_DEVICE=RC72LA OMARCHY_PATH="$fixture/packaged" "$entry" --supported; then
  fail "packaged command accepted unsupported hardware"
fi
OMARCHY_PATH="$fixture/packaged" "$entry" --check --offline || fail "packaged command did not forward setup options"
[[ ! -e $XDG_DATA_HOME && ! -e $launcher ]] || fail "packaged preflight created files"

if TEST_DEVICE=RC72LA "$installer" --offline >"$fixture/out" 2>&1; then
  fail "installer accepted unsupported hardware"
fi
grep -Fq 'Unsupported hardware' "$fixture/out" || fail "no unsupported-device explanation"
[[ ! -e $XDG_DATA_HOME && ! -e $launcher ]] || fail "unsupported hardware created files"

sed -i '/^steam$/d' "$TEST_INSTALLED"
if "$installer" --offline >"$fixture/out" 2>&1; then
  fail "offline mode accepted missing packages"
fi
grep -Fq 'Missing packages: steam' "$fixture/out" || fail "offline failure omitted the package"
[[ ! -e $XDG_DATA_HOME && ! -e $TEST_PACKAGE_CALLS ]] || fail "failed offline installation changed files"

if TEST_REPO_UNAVAILABLE=1 "$installer" --check >"$fixture/out" 2>&1; then
  fail "preflight accepted a missing repository"
fi
grep -Fq 'check the required repositories' "$fixture/out" || fail "preflight omitted how to recover"
[[ ! -e $XDG_DATA_HOME ]] || fail "read-only preflight changed files"

"$installer" --check || fail "valid online preflight failed"
[[ ! -e $XDG_DATA_HOME ]] || fail "read-only preflight changed files"

printf 'lib32-demo\n' >>"$TEST_INSTALLED"
if script -q -e -c "$installer --yes" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "online setup accepted an upgrade to an installed dependency"
fi
grep -Fq 'plan would change installed package versions (lib32-demo)' "$fixture/out" ||
  fail "online setup did not explain the installed dependency conflict"
[[ ! -e $TEST_PACKAGE_CALLS && ! -e $store ]] || fail "online setup changed files for a partial upgrade"
sed -i '/^lib32-demo$/d' "$TEST_INSTALLED"

printf 'n\n' | script -q -e -c "$installer" "$fixture/out" >"$fixture/terminal" 2>&1 &&
  fail "declining package installation succeeded"
grep -Fq 'Package installation cancelled' "$fixture/out" || fail "setup omitted cancellation acknowledgement"
[[ ! -e $XDG_DATA_HOME && ! -e $TEST_PACKAGE_CALLS ]] || fail "declining changed files"

if TEST_REPO_RACE=1 script -q -e -c "$installer --yes" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "setup accepted a different package plan after confirmation"
fi
grep -Fq 'missing packages changed' "$fixture/out" || fail "setup omitted a changed package plan"
[[ ! -e $TEST_PACKAGE_CALLS && ! -e $store ]] || fail "changed package plan installed files"
printf 'lib32-vulkan-radeon\n' >>"$TEST_INSTALLED"

if TEST_PLAN_RACE=1 script -q -e -c "$installer --yes" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "online setup accepted a different dependency version after confirmation"
fi
grep -Fq 'package plan changed' "$fixture/out" || fail "setup did not explain the changed dependency"
[[ ! -e $TEST_PACKAGE_CALLS && ! -e $store ]] || fail "a changed online dependency plan installed files"

if TEST_AUTH_EXPIRED=1 script -q -e -c "$installer --yes" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "online setup accepted expired authorisation"
fi
grep -Fq 'Run setup again if sudo needs a password' "$fixture/out" || fail "setup did not explain expired authorisation"
[[ ! -e $TEST_PACKAGE_CALLS && ! -e $store ]] || fail "expired authorisation installed packages or files"

if TEST_PACKAGE_FAIL=1 script -q -e -c "$installer --yes" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "setup accepted package transaction failure"
fi
grep -Fq 'Package installation failed' "$fixture/out" || fail "package failure omitted recovery"
if grep -Fq 'If Omarchy is updating' "$fixture/out"; then
  fail "setup also blamed update contention for a transaction that held the lock"
fi
[[ ! -e $store && ! -e $launcher && ! -e $desktop ]] || fail "package failure published an overlay"

mkdir -p -- "${launcher%/*}"
printf '# user launcher\n' >"$launcher"
if "$installer" --yes >"$fixture/out" 2>&1; then
  fail "setup overwrote a user launcher"
fi
[[ $(<"$launcher") == '# user launcher' && ! -e $store ]] || fail "launcher conflict changed files"
rm -- "$launcher"

if TEST_STORE_FAIL=1 script -q -e -c "$installer --yes" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "reported success when first publication failed"
fi
grep -Fq "Can't activate the release store" "$fixture/out" || fail "setup did not reach first publication"
[[ ! -e $store && ! -L $launcher && ! -L $desktop ]] || fail "failed first publication left active files"
[[ $(<"$TEST_PACKAGE_CALLS") == $'steam\nsteam' ]] || fail "installed packages outside the approved list"
if TEST_STORE_KILL=1 "$installer" --offline >"$fixture/out" 2>&1; then
  fail "a hard stop during first publication succeeded"
fi
[[ ! -e $store ]] || fail "a hard stop exposed a partial release store"
"$installer" --offline
first=$(readlink -f -- "$store/current")
[[ $(readlink -- "$launcher") == "$store/current/bin/omarchy-handheld" ]] || fail "stable launcher points elsewhere"
[[ $(readlink -- "$desktop") == "$store/current/share/applications/omarchy-handheld.desktop" ]] || fail "desktop entry points elsewhere"
"$launcher" status >"$fixture/out"
grep -Fxq 'Mode: desktop' "$fixture/out" || fail "stable launcher did not invoke the installed release"

# A language change while the confirmation is open must still act on the row the user saw.
catalog=$fixture/localised/default/i18n
mkdir -p "$catalog/fr"
ln -s "$ROOT/default/i18n/"{en,locales.json,plural.jq} "$catalog/"
printf '%s\n' '{"handheld.closeSteamAndGames":"Fermer Steam et les jeux ?","handheld.closeSteam":"Fermer Steam"}' >"$catalog/fr/cli.json"
printf 'fr\n' >"$fixture/language"
cat >"$fixture/bin/omarchy-menu-select" <<'SH'
#!/bin/bash
[[ $1 == "Fermer Steam et les jeux ?" && $3 == "Fermer Steam" ]] || { printf 'Unexpected recovery menu: %s\n' "$*" >&2; exit 2; }
printf 'en\n' >"$OMARCHY_LANGUAGE_FILE"
printf '%s\n' "$3"
SH
invocation=11111111222222223333333344444444
OMARCHY_PATH="$fixture/localised" OMARCHY_LANGUAGE_FILE="$fixture/language" "$launcher" recover "$invocation" ||
  fail "could not choose recovery in the French menu"
[[ -f $XDG_RUNTIME_DIR/recovered && $(<"$XDG_RUNTIME_DIR/recovered") == "$invocation" ]] ||
  fail "the translated recovery choice did not reach its Steam session"

[[ -z $("$installer" --can-rollback 2>&1) ]] || fail "rollback probe produced output"
if "$installer" --can-rollback; then
  fail "fresh installation offered rollback"
fi

TAR_OPTIONS=--format=posix "$installer" --offline
[[ $(readlink -f -- "$store/current") == "$first" && ! -e $store/previous ]] ||
  fail "reinstall rotated an unchanged release"
printf '\n# updated launcher\n' >>"$release/bin/omarchy-handheld"
"$installer" --offline
second=$(readlink -f -- "$store/current")
[[ $second != "$first" && $(readlink -f -- "$store/previous") == "$first" ]] ||
  fail "upgrade lost its previous release"
"$installer" --can-rollback || fail "previous release unavailable"

selection=$(readlink -- "$store/selected")
autostart=$XDG_CONFIG_HOME/autostart/omarchy-handheld.desktop
"$launcher" startup on
startup_target=$(readlink -- "$autostart")
: >"$TEST_RELOADS"
printf '\n# local change\n' >>"$second/libexec/display"
if "$store/current/install" --offline >"$fixture/out" 2>&1; then
  fail "repair promoted a modified installed copy to a new release"
fi
grep -Fq 'verified Handheld archive' "$fixture/out" || fail "repair did not point to the archive"
rm -- "$second/libexec/hardware-rc71l" "$second/share/autostart/omarchy-handheld.desktop"
"$installer" --check --offline >"$fixture/out"
grep -Fq 'can repair this Handheld release' "$fixture/out" || fail "preflight missed the damaged release"
if TEST_REPAIR_FAIL=1 "$installer" --offline >"$fixture/out" 2>&1; then
  fail "failed directory exchange reported success"
fi
[[ $(readlink -- "$store/selected") == "$selection" && ! -e $second/libexec/hardware-rc71l ]] ||
  fail "failed repair changed the original release"
[[ $(readlink -- "$autostart") == "$startup_target" && ! -e $autostart ]] ||
  fail "failed repair discarded the enabled startup preference"
[[ ! -s $TEST_RELOADS ]] || fail "failed repair reloaded missing startup entries"
"$installer" --offline >"$fixture/out"
[[ $(readlink -- "$store/selected") == "$selection" && $(readlink -f -- "$store/previous") == "$first" ]] ||
  fail "repair rotated the release selection"
cmp -- "$second/libexec/hardware-rc71l" "$release/libexec/hardware-rc71l"
cmp -- "$second/libexec/display" "$release/libexec/display"
backups=("$store"/releases/.damaged.*)
(( ${#backups[@]} == 1 )) || fail "repair retained an unused replacement"
grep -Fxq '# local change' "${backups[0]}/release/libexec/display" || fail "repair lost the damaged payload"
[[ ! -e ${backups[0]}/release/libexec/hardware-rc71l ]] || fail "backup is not the original damaged payload"
[[ $(readlink -- "$autostart") == "$startup_target" && $("$launcher" startup status) == "on" ]] ||
  fail "repair did not restore the enabled startup preference"
[[ $(<"$TEST_RELOADS") == "reload" ]] || fail "restored startup entry was not reloaded"
"$launcher" startup off
"$launcher" status >"$fixture/out"
grep -Fxq 'Mode: desktop' "$fixture/out" || fail "repaired launcher cannot run"

printf '\n# next update\n' >>"$release/bin/omarchy-handheld"
if TEST_MV_FAIL=1 "$installer" --offline >"$fixture/out" 2>&1; then
  fail "failed publication exited successfully"
fi
[[ $(readlink -f -- "$store/current") == "$second" && $(readlink -f -- "$store/previous") == "$first" ]] ||
  fail "failed publication did not restore the release pointers"
releases=("$store"/releases/release-*)
(( ${#releases[@]} == 2 )) || fail "failed publication retained its candidate release"

if TEST_MV_KILL=1 "$installer" --offline >"$fixture/out" 2>&1; then
  fail "interrupted publication exited successfully"
fi
[[ $(readlink -f -- "$store/current") == "$second" && $(readlink -f -- "$store/previous") == "$first" ]] ||
  fail "interrupted publication lost a release"

mv -- "$first/libexec/hardware-rc71l" "$fixture/saved-hardware"
if "$installer" --can-rollback; then
  fail "setup offered to roll back to an incomplete release"
fi
mv -- "$fixture/saved-hardware" "$first/libexec/hardware-rc71l"

if TEST_MODE=starting "$installer" --rollback >"$fixture/out" 2>&1; then
  fail "rolled back while Steam was starting"
fi
if TEST_MODE=fullscreen-steam "$installer" --uninstall >"$fixture/out" 2>&1; then
  fail "uninstalled during fullscreen Steam"
fi
[[ -L $launcher && -L $desktop && $(readlink -f -- "$store/current") == "$second" ]] ||
  fail "a running session did not protect the installation"

"$store/current/install" --rollback
[[ $(readlink -f -- "$store/current") == "$first" && $(readlink -f -- "$store/previous") == "$second" ]] ||
  fail "rollback did not restore the previous release"
sed -i '/^steam$/d' "$TEST_INSTALLED"
"$launcher" status >"$fixture/out"
grep -Fq 'Mode: desktop' "$fixture/out" || fail "status omitted session details"
grep -Fq 'Missing packages: steam' "$fixture/out" || fail "status omitted a missing package"
printf 'steam\n' >>"$TEST_INSTALLED"

"$launcher" startup on
cp -a -- "$second" "$fixture/legacy"
rm -- "$fixture/legacy/libexec/startup" "$fixture/legacy/share/autostart/omarchy-handheld.desktop"
# Model a stored release from before the autostart capability existed.
legacy_checksum=$(tar -C "$fixture/legacy" --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner \
  -cf - -- install packages bin libexec share | sha256sum)
legacy=releases/release-${legacy_checksum%% *}
mv -T -- "$fixture/legacy" "$store/$legacy"
ln -sfT -- "../../$legacy" "$store/selected/previous"
if TEST_MV_FAIL=1 "$launcher" rollback >"$fixture/out" 2>&1; then
  fail "failed legacy rollback exited successfully"
fi
[[ -f $autostart ]] || fail "failed rollback did not restore the startup entry"
"$launcher" rollback
[[ ! -e $autostart && ! -L $autostart && $(readlink -f -- "$store/current") == "$store/$legacy" ]] ||
  fail "rolling back to a release without startup left its entry active"
# An interruption after switching releases can leave the old link dangling.
ln -sT -- "$store/current/share/autostart/omarchy-handheld.desktop" "$autostart"
"$installer" --offline
[[ $("$launcher" startup status) == "off" ]] || fail "upgrading again silently enabled startup"

rm -- "$desktop"
printf '# user desktop replacement\n' >"$desktop"
"$launcher" startup on
[[ -L $autostart ]] || fail "enabling startup did not create the dedicated entry"
"$store/current/install" --uninstall
[[ ! -e $autostart && ! -L $autostart ]] || fail "uninstall left the overlay's startup entry"
[[ ! -e $store && ! -L $launcher && $(<"$desktop") == '# user desktop replacement' ]] ||
  fail "uninstall touched a user desktop entry or left overlay files"
for package in vulkan-radeon lib32-vulkan-radeon steam; do
  omarchy-pkg-present "$package" || fail "uninstall touched installed packages"
done
"$installer" --uninstall

rm -- "$desktop"
sed -i '/^steam$/d' "$TEST_INSTALLED"
steam_archive=$TEST_CACHE/steam-1.0-1-x86_64.pkg.tar.zst
dependency_archive=$TEST_CACHE/lib32-demo-1.0-1-x86_64.pkg.tar.zst
printf 'Fixture archive for steam\n' >"$steam_archive"
printf 'Fixture signature\n' >"$steam_archive.sig"
printf 'Fixture archive for lib32-demo\n' >"$TEST_CACHE/lib32-demo-0.9-1-x86_64.pkg.tar.zst"

if "$installer" --check --offline-cache >"$fixture/out" 2>&1; then
  fail "offline preflight accepted a stale cached dependency"
fi
grep -Fq 'Missing or unreadable in pacman cache: lib32-demo-1.0-1-x86_64.pkg.tar.zst' "$fixture/out" ||
  fail "offline preflight omitted the exact missing dependency"
printf 'Fixture archive for lib32-demo\n' >"$dependency_archive"
if "$installer" --check --offline-cache >"$fixture/out" 2>&1; then
  fail "offline preflight accepted a missing detached signature"
fi
grep -Fq 'Missing or unreadable in pacman cache: lib32-demo-1.0-1-x86_64.pkg.tar.zst.sig' "$fixture/out" ||
  fail "offline preflight omitted the missing signature"

printf 'Fixture signature\n' >"$dependency_archive.sig"
printf 'Partial archive\n' >>"$dependency_archive"
if "$installer" --check --offline-cache >"$fixture/out" 2>&1; then
  fail "offline preflight accepted a corrupted cache archive"
fi
grep -Fq "Checksum mismatch in pacman cache: $dependency_archive" "$fixture/out" ||
  fail "offline preflight omitted the corrupted archive"
printf 'Fixture archive for lib32-demo\n' >"$dependency_archive"

printf 'lib32-demo\n' >>"$TEST_INSTALLED"
if "$installer" --check --offline-cache >"$fixture/out" 2>&1; then
  fail "offline preflight accepted an upgrade to an installed dependency"
fi
grep -Fq 'plan would change installed package versions (lib32-demo)' "$fixture/out" ||
  fail "offline preflight omitted the reason to avoid a partial upgrade"
sed -i '/^lib32-demo$/d' "$TEST_INSTALLED"

"$installer" --check --offline-cache >"$fixture/out" 2>&1 || fail "complete offline cache did not pass preflight"
grep -Fq 'multilib/steam 1.0-1' "$fixture/out" || fail "offline preflight omitted the selected Steam version"
grep -Fq 'multilib/lib32-demo 1.0-1' "$fixture/out" || fail "offline preflight omitted a transitive dependency"
[[ ! -e $store && ! -e $TEST_OFFLINE_CALLS ]] || fail "offline preflight changed the installation"

if TEST_OFFLINE_GLOBAL_POLICY=PackageNever "$installer" --check --offline-cache >"$fixture/out" 2>&1; then
  fail "offline preflight accepted a repository inheriting disabled package signatures"
fi
grep -Fq 'multilib repository must require signatures from trusted package keys' "$fixture/out" ||
  fail "offline preflight omitted the insecure repository policy"

if TEST_OFFLINE_REPO_POLICY=$'PackageRequired\nPackageTrustAll' script -q -e -c "$installer --yes --offline-cache" \
  "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "offline installation accepted a repository override that trusts every signature"
fi
grep -Fq 'multilib repository must require signatures from trusted package keys' "$fixture/out" ||
  fail "offline installation omitted the insecure repository override"
[[ ! -e $store && ! -e $TEST_OFFLINE_CALLS ]] || fail "an insecure repository policy installed packages or published a release"

if TEST_PLAN_RACE=1 script -q -e -c "$installer --yes --offline-cache" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "offline installation accepted a changed dependency version under the lock"
fi
grep -Fq 'package plan changed' "$fixture/out" || fail "offline installation omitted the change in its plan"
[[ ! -e $store && ! -e $TEST_OFFLINE_CALLS ]] || fail "a changed offline plan installed packages or published a release"

if TEST_AUTH_EXPIRED=1 script -q -e -c "$installer --yes --offline-cache" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "offline installation succeeded after sudo authorisation expired"
fi
grep -Fq 'Run setup again if sudo needs a password' "$fixture/out" || fail "expired sudo authorisation omitted recovery"
[[ ! -e $store && ! -e $TEST_OFFLINE_CALLS ]] || fail "an expired sudo authorisation installed packages or published a release"

if TEST_OFFLINE_INSTALL_FAIL=1 script -q -e -c "$installer --yes --offline-cache" "$fixture/out" >"$fixture/terminal" 2>&1; then
  fail "offline installation accepted a failed package transaction"
fi
grep -Fq 'Offline package installation failed' "$fixture/out" || fail "offline package failure omitted recovery"
[[ ! -e $store && ! -e $launcher && ! -e $desktop ]] || fail "offline package failure published a release"
rm -- "$TEST_OFFLINE_CALLS"

script -q -e -c "$installer --yes --offline-cache" "$fixture/out" >"$fixture/terminal" 2>&1 ||
  fail "complete offline cache did not install"
[[ -f $desktop && -x $launcher ]] || fail "offline installation did not publish the release"
[[ $(<"$TEST_OFFLINE_CALLS") == $'-n\n--\n/usr/bin/unshare\n--net\n--\n/usr/bin/pacman\n-S\n--noconfirm\n--needed\n--\nsteam' ]] ||
  fail "offline installation skipped network isolation or bypassed the configured repository policy"
"$installer" --uninstall
printf 'Installer fixtures passed.\n'
