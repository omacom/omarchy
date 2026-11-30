#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
copy_boundary_file bin/omarchy-refresh-pacman
copy_boundary_file bin/omarchy-apply-pacman
for file in default/pacman/pacman-rc.conf default/pacman/mirrorlist-rc \
  default/regions/cn/pacman/omarchy-rc.prepend default/regions/cn/pacman/mirrorlist-rc.prepend; do
  copy_boundary_file "$file"
done

# A sandboxed China machine: the render reads this region marker, never the
# host's /etc/omarchy/region.
mkdir -p "$SUDO_TEST_TARGET/etc/omarchy"
printf 'cn\n' >"$SUDO_TEST_TARGET/etc/omarchy/region"

# cp still logs its step, but now really copies, so the rendered files exist.
# Root's copies into /etc land in a capture directory instead of the host.
export SUDO_TEST_CAPTURE="$boundary_tmp/capture"
rm "$SUDO_TEST_ROOT/bin/cp"
cat >"$SUDO_TEST_ROOT/bin/cp" <<'STUB'
#!/bin/bash
set -euo pipefail
printf 'step:cp %s\n' "$*" >>"$SUDO_TEST_LOG"
destination=${!#}
if [[ $destination == /etc/* ]]; then
  source=${*: -2:1}
  [[ $source == /etc/* ]] && exit 0
  /usr/bin/mkdir -p "$SUDO_TEST_CAPTURE${destination%/*}"
  exec /usr/bin/cp "$source" "$SUDO_TEST_CAPTURE$destination"
fi
exec /usr/bin/cp "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/cp"

# Regional rendering must stay unprivileged: root only copies finished files,
# exactly as the channel refresh did before regions existed.
reset_boundary
"$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" rc >"$boundary_tmp/output" 2>&1 || fail "refresh failed" "$(<"$boundary_tmp/output")"
python3 - "$SUDO_TEST_LOG" "$SUDO_TEST_ROOT" <<'PY'
import re
import sys
events = open(sys.argv[1]).read().splitlines()
root = sys.argv[2]
copies = [i for i, e in enumerate(events) if e.startswith('sudo cp ')]
# The China render writes pacman.conf itself, so the rendered directory is the
# one root copies from, and it is a scratch directory, never the templates.
rendered = events[copies[2]].split()[-2].rsplit('/', 1)[0]
assert not rendered.startswith(root), events
assert [events[i] for i in copies[2:]] == [
    f'sudo cp -f {rendered}/pacman.conf /etc/pacman.conf',
    f'sudo cp -f {rendered}/mirrorlist /etc/pacman.d/mirrorlist',
], events
assert not any(e.startswith('sudo ') and 'omarchy-apply-pacman' in e for e in events), events
transaction = next(i for i, e in enumerate(events) if e.startswith('step:pacman '))
assert max(copies) < transaction, events
PY
sed "/^\[omarchy\]\$/r $ROOT/default/regions/cn/pacman/omarchy-rc.prepend" \
  "$ROOT/default/pacman/pacman-rc.conf" >"$boundary_tmp/expected-pacman.conf"
cat "$ROOT/default/regions/cn/pacman/mirrorlist-rc.prepend" "$ROOT/default/pacman/mirrorlist-rc" >"$boundary_tmp/expected-mirrorlist"
cmp -s "$boundary_tmp/expected-pacman.conf" "$SUDO_TEST_CAPTURE/etc/pacman.conf" ||
  fail "root installs the rendered China pacman.conf" "$(diff "$boundary_tmp/expected-pacman.conf" "$SUDO_TEST_CAPTURE/etc/pacman.conf" 2>&1)"
cmp -s "$boundary_tmp/expected-mirrorlist" "$SUDO_TEST_CAPTURE/etc/pacman.d/mirrorlist" ||
  fail "root installs the rendered China mirrorlist" "$(diff "$boundary_tmp/expected-mirrorlist" "$SUDO_TEST_CAPTURE/etc/pacman.d/mirrorlist" 2>&1)"
pass "refresh renders regional config unprivileged and gives root only plain copies"

reset_boundary
if "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" dev >"$boundary_tmp/output" 2>&1; then
  fail "refresh accepts an invalid channel"
fi
if grep -Eq '^(sudo cp |step:pacman )' "$SUDO_TEST_LOG"; then
  fail "invalid channel reached privileged work" "$(<"$SUDO_TEST_LOG")"
fi
pass "failed refresh does not proceed to privileged copies or a package update"

# A failed render still removes its scratch directory.
reset_boundary
mv "$SUDO_TEST_ROOT/bin/omarchy-apply-pacman" "$boundary_tmp/omarchy-apply-pacman"
cat >"$SUDO_TEST_ROOT/bin/omarchy-apply-pacman" <<'STUB'
#!/bin/bash
: >"$3/pacman.conf"
exit 1
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-apply-pacman"
mkdir -p "$boundary_tmp/scratch"
if TMPDIR="$boundary_tmp/scratch" "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" rc >"$boundary_tmp/output" 2>&1; then
  fail "refresh succeeds after a failed render"
fi
mv "$boundary_tmp/omarchy-apply-pacman" "$SUDO_TEST_ROOT/bin/omarchy-apply-pacman"
[[ -z $(ls -A "$boundary_tmp/scratch") ]] || fail "failed render leaves its scratch directory" "$(ls -AR "$boundary_tmp/scratch")"
if grep -Eq '^(sudo cp |step:pacman )' "$SUDO_TEST_LOG"; then
  fail "failed render reached privileged work" "$(<"$SUDO_TEST_LOG")"
fi
pass "failed render removes its scratch directory"

# Setup > Region > Edition: outside an update's log it first reruns itself under
# one; inside, the marker comes before anything that reads it and the update
# comes last. Root's installs are steps here, never writes to the host's /etc.
copy_boundary_file bin/omarchy-region-set
copy_boundary_file default/regions/cn/environment.conf
for step in install omarchy-refresh-applications omarchy-update; do
  ln -sf test-step "$SUDO_TEST_ROOT/bin/$step"
done
printf '#!/bin/bash\necho "step:script $OMARCHY_UPDATE_LOGGED $*" >>"$SUDO_TEST_LOG"\n' >"$SUDO_TEST_ROOT/bin/script"
chmod +x "$SUDO_TEST_ROOT/bin/script"
printf '#!/bin/bash\necho rc\n' >"$SUDO_TEST_ROOT/bin/omarchy-channel-current"
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-channel-current"
unset HYPRLAND_INSTANCE_SIGNATURE OMARCHY_UPDATE_LOGGED
for file in .gemrc .bundle/config .cargo/config.toml .config/composer/config.json; do
  copy_boundary_file "default/regions/cn/home/$file"
done
# Chrome is installed and Chromium is not; their policy directories are the
# sandbox's, never the host's /etc.
copy_boundary_file install/helpers/as-root.sh
copy_boundary_file install/helpers/browser-policy.sh
copy_boundary_file default/regions/cn/chromium/policies/recommended.json
sed -i "s|^  /etc/|  $SUDO_TEST_TARGET/etc/|" "$SUDO_TEST_ROOT/install/helpers/browser-policy.sh"
chrome_recommended=$SUDO_TEST_TARGET/etc/opt/chrome/policies/recommended
mkdir -p "$SUDO_TEST_TARGET/etc/opt/chrome/policies/managed" "$chrome_recommended"
# The switch seeds ~/, so the home is the sandbox's from here on.
export HOME=$SUDO_TEST_HOME

reset_boundary
"$SUDO_TEST_ROOT/bin/omarchy-region-set" cn >"$boundary_tmp/output" 2>&1 || fail "edition switch failed" "$(<"$boundary_tmp/output")"
[[ $(<"$SUDO_TEST_LOG") == "step:script 1 -qefc "*"omarchy-region-set cn ; exit \$? /tmp/omarchy-update.log" ]] ||
  fail "the switch reruns itself under the update's log before anything else" "$(<"$SUDO_TEST_LOG")"

reset_boundary
OMARCHY_UPDATE_LOGGED=1 "$SUDO_TEST_ROOT/bin/omarchy-region-set" cn >"$boundary_tmp/output" 2>&1 || fail "edition switch failed" "$(<"$boundary_tmp/output")"
python3 - "$SUDO_TEST_LOG" "$SUDO_TEST_ROOT" "$chrome_recommended" <<'PY'
import sys
events = open(sys.argv[1]).read().splitlines()
root, chrome = sys.argv[2:]
order = [
    'sudo install -D -m 644 /dev/stdin /etc/omarchy/region',
    f'sudo install -D -m 644 {root}/default/regions/cn/environment.conf /etc/environment.d/60-omarchy-region.conf',
    f'sudo install -m 644 -o root -g root -T {root}/default/regions/cn/chromium/policies/recommended.json {chrome}/omarchy-region.json',
    'step:omarchy-refresh-applications ',
]
positions = [events.index(event) for event in order]
assert positions == sorted(positions), events
assert not any('/etc/chromium' in e for e in events), events
refresh = next(i for i, e in enumerate(events) if e.startswith('sudo cp -f '))
assert positions[-1] < refresh, events
assert events[-1] == 'step:omarchy-update -y', events
PY

reset_boundary
if OMARCHY_UPDATE_LOGGED=1 SUDO_TEST_FAIL_STEP=pacman "$SUDO_TEST_ROOT/bin/omarchy-region-set" cn >"$boundary_tmp/output" 2>&1; then
  fail "a failed edition switch succeeds"
fi
grep -qF "rerun: omarchy-region-set cn" "$boundary_tmp/output" || fail "a failed switch says how to finish it" "$(<"$boundary_tmp/output")"
pass "an edition switch writes the marker first, recommends the edition's browser defaults, refreshes pacman, updates last, and says how to finish a failed one"

# China's config-file mirrors go in beside the user's own, and leave with China
# only while they still match what it shipped.
reset_boundary
rm -rf "$SUDO_TEST_HOME"
mkdir -p "$SUDO_TEST_HOME/.cargo" "$boundary_tmp/bundle-dotfiles"
printf 'mine\n' >"$SUDO_TEST_HOME/.cargo/config.toml"
ln -s "$boundary_tmp/bundle-dotfiles" "$SUDO_TEST_HOME/.bundle"
OMARCHY_UPDATE_LOGGED=1 "$SUDO_TEST_ROOT/bin/omarchy-region-set" cn >"$boundary_tmp/output" 2>&1 || fail "edition switch failed" "$(<"$boundary_tmp/output")"
cmp -s "$ROOT/default/regions/cn/home/.gemrc" "$SUDO_TEST_HOME/.gemrc" || fail "China seeds its config files"
[[ $(<"$SUDO_TEST_HOME/.cargo/config.toml") == "mine" ]] || fail "China keeps a config file the user already had"
[[ -z $(ls -A "$boundary_tmp/bundle-dotfiles") ]] || fail "China seeds nothing through a symlinked folder"
rm "$SUDO_TEST_HOME/.bundle"
mkdir -p "$SUDO_TEST_HOME/.bundle"
cp "$ROOT/default/regions/cn/home/.bundle/config" "$SUDO_TEST_HOME/.bundle/config"
printf '# mine\n' >>"$SUDO_TEST_HOME/.gemrc"
# A symlinked folder on the way, as a dotfiles repo makes, is never reached into.
mkdir -p "$boundary_tmp/dotfiles"
cp "$ROOT/default/regions/cn/home/.config/composer/config.json" "$boundary_tmp/dotfiles/config.json"
rm -r "$SUDO_TEST_HOME/.config/composer"
ln -s "$boundary_tmp/dotfiles" "$SUDO_TEST_HOME/.config/composer"
reset_boundary
cp "$ROOT/default/regions/cn/chromium/policies/recommended.json" "$chrome_recommended/omarchy-region.json"
OMARCHY_UPDATE_LOGGED=1 "$SUDO_TEST_ROOT/bin/omarchy-region-set" global >"$boundary_tmp/output" 2>&1 || fail "edition switch failed" "$(<"$boundary_tmp/output")"
[[ ! -e $chrome_recommended/omarchy-region.json ]] || fail "China's browser defaults leave with China"
[[ ! -e $SUDO_TEST_HOME/.bundle/config ]] || fail "unaltered China config files leave with China"
[[ -f $SUDO_TEST_HOME/.gemrc && $(<"$SUDO_TEST_HOME/.cargo/config.toml") == "mine" ]] || fail "edited and pre-existing config files stay"
[[ -f $boundary_tmp/dotfiles/config.json ]] || fail "a file behind a symlinked folder stays"
pass "an edition switch swaps the config-file mirrors, leaving any the user wrote, changed or linked, and takes China's browser defaults away"
