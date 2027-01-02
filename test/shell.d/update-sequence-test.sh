#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
copy_boundary_file bin/omarchy-update
test_tmp="$boundary_tmp"
mkdir -p "$test_tmp/run/systemd/system"
sed -i \
  -e "s#/tmp/omarchy-update\.log#$test_tmp/update.log#" \
  "$SUDO_TEST_ROOT/bin/omarchy-update"
sed -i \
  -e "s#/run/systemd/system#$test_tmp/run/systemd/system#g" \
  "$SUDO_TEST_ROOT/bin/omarchy-update-keyring-wkd-sync"
stub_bin="$SUDO_TEST_ROOT/bin"

# Every step omarchy-update runs, recorded in order with the unattended flag it
# was handed. One of them can be told to fail. omarchy-update-available is here
# so a recheck after the update would show up as an unexpected step.
steps=(
  omarchy-update-lock
  omarchy-update-requires-free-space
  omarchy-update-confirm
  omarchy-update-pkg-prune
  omarchy-snapshot
  omarchy-update-stay-awake
  omarchy-update-dev
  omarchy-update-legacy-mac-check
  omarchy-update-boot
  omarchy-update-repo-priority
  omarchy-update-keyring
  omarchy-update-system-pkgs
  omarchy-update-apple-graphics
  omarchy-migrate
  omarchy-restart-shell
  omarchy-hook
  omarchy-update-aur-pkgs
  omarchy-restart-browser
  omarchy-update-mise
  omarchy-update-orphan-pkgs
  omarchy-update-analyze-logs
  omarchy-done
  omarchy-shell
  omarchy-update-available
  omarchy-update-restart
)

for step in "${steps[@]}"; do
  rm -f "$stub_bin/$step"
  cat >"$stub_bin/$step" <<'STUB'
#!/bin/bash
step=${0##*/}
# The pending check is a step of its own, so the order around the restart shows.
if [[ ( $step == "omarchy-migrate" || $step == "omarchy-update-aur-pkgs" ) && ${1:-} == "--pending" ]]; then
  step+=":--pending"
fi
printf '%s unattended=%s\n' "$step" "${OMARCHY_UPDATE_UNATTENDED:-}" >>"$STEP_LOG"
[[ $step != "omarchy-migrate:--pending" || ${NO_PENDING:-} != 1 ]] || exit 1
if [[ ${0##*/} == "omarchy-update-orphan-pkgs" ]]; then
  printf '%s\n' "$@" >"$STEP_LOG.orphan-args"
fi
if [[ ${0##*/} == "omarchy-shell" ]]; then
  printf '%s\n' "$*" >"$STEP_LOG.shell-args"
fi
if [[ ${0##*/} == "omarchy-update-analyze-logs" ]]; then
  printf '%s\n' "$*" >"$STEP_LOG.analyze-args"
fi
[[ ${FAILING_STEP:-} != "$step" ]] || exit 1
STUB
  chmod +x "$stub_bin/$step"
done

# OMARCHY_UPDATE_LOGGED stands in for the script(1) wrapper the update re-execs
# itself under; the stubbed lock reports itself already held.
run_update() {
  : >"$test_tmp/steps"
  STEP_LOG="$test_tmp/steps" \
    FAILING_STEP="${FAILING_STEP:-}" \
    OMARCHY_UPDATE_LOGGED=1 \
    PATH="$stub_bin:$PATH" \
    "$SUDO_TEST_ROOT/bin/omarchy-update" "$@" >"$test_tmp/out" 2>"$test_tmp/err"
}

steps_run() {
  cut -d' ' -f1 "$test_tmp/steps"
}

# Every step of a whole update, in order. $1 asks for the one a person confirms;
# an empty $2 leaves out the shell restart, for an update with nothing to migrate.
# Stay Awake bookends the work, so it is here twice.
expected_steps() {
  printf '%s\n' \
    omarchy-update-lock \
    omarchy-update-requires-free-space \
    ${1:+omarchy-update-confirm} \
    omarchy-update-pkg-prune \
    omarchy-snapshot \
    omarchy-update-stay-awake \
    omarchy-update-dev \
    omarchy-update-legacy-mac-check \
    omarchy-update-repo-priority \
    omarchy-update-keyring \
    omarchy-update-system-pkgs \
    omarchy-update-apple-graphics \
    omarchy-migrate:--pending \
    ${2-omarchy-restart-shell} \
    omarchy-migrate \
    omarchy-update-orphan-pkgs \
    omarchy-done \
    omarchy-shell \
    omarchy-update-restart \
    omarchy-hook \
    omarchy-update-mise \
    omarchy-update-aur-pkgs:--pending \
    omarchy-update-aur-pkgs \
    omarchy-restart-browser \
    omarchy-update-analyze-logs \
    omarchy-update-boot \
    omarchy-update-stay-awake \
    omarchy-update-restart
}

run_update -y || fail "an update where everything works reports a failure"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "an update where everything works does not run every step in order" "$(cat "$test_tmp/order")"
pass "an update where every step works runs all of them, in order"
[[ $(cat "$test_tmp/steps.orphan-args") == "-y" ]] || fail "an unattended update approves orphan removal"
pass "an unattended update approves orphan removal"
[[ $(cat "$test_tmp/steps.shell-args") == "-q omarchy.system-update clear" ]] ||
  fail "a finished update clears the shell update indicator" "$(cat "$test_tmp/steps.shell-args")"
pass "a finished update clears the shell update indicator without rechecking"

# A channel switch logs its own package transactions first; the log check reads
# only what came after them.
printf 'channel switch output\n' >"$test_tmp/update.log"
run_update -y || fail "an update after a channel switch reports a failure"
[[ $(cat "$test_tmp/steps.analyze-args") == "$(stat -c %s "$test_tmp/update.log")" ]] ||
  fail "the log check starts where the update's own output does" "$(cat "$test_tmp/steps.analyze-args")"
rm "$test_tmp/update.log"
run_update -y || fail "an update without a log reports a failure"
[[ $(cat "$test_tmp/steps.analyze-args") == "0" ]] || fail "without a log the check reads from the start"
pass "the update hands the log check the offset its own output starts at"

OMARCHY_UPDATE_PIPE_LOG=1 OMARCHY_UPDATE_FLUSH_TIMEOUT_MS=20 run_update -y
[[ $(cat "$test_tmp/steps.analyze-args") == "--assume-failed 0" ]] ||
  fail "an unconfirmed transcript was treated as complete"

analyzer_bin="$test_tmp/analyzer-bin"
mkdir -p "$analyzer_bin"
sed -e "s#/tmp/omarchy-update\.log#$test_tmp/analyze.log#" \
  -e "s#/usr/share/limine-entry-tool.d#$test_tmp/no-limine-usr.d#g" \
  -e "s#/etc/limine-entry-tool.conf#$test_tmp/no-limine-entry.conf#g" \
  -e "s#/etc/limine-entry-tool.d#$test_tmp/root-dropins#g" \
  -e "s#/etc/default/limine#$test_tmp/root-only-limine#g" \
  "$ROOT/bin/omarchy-update-analyze-logs" >"$analyzer_bin/omarchy-update-analyze-logs"
grep -qF "$test_tmp/analyze.log" "$analyzer_bin/omarchy-update-analyze-logs" && ! grep -qF /tmp/omarchy-update.log "$analyzer_bin/omarchy-update-analyze-logs" ||
  fail "the log check under test reads the test's log"
printf '#!/bin/bash\nexit 1\n' >"$analyzer_bin/omarchy-hw-aarch64-apple"
printf '#!/bin/bash\necho "${TEST_MANAGED_LOADERS:-limine}"\n' >"$analyzer_bin/omarchy-boot-backend"
chmod +x "$analyzer_bin/"*
ln -s "$ROOT/bin/omarchy-i18n" "$analyzer_bin/omarchy-i18n"
analyze() {
  XDG_STATE_HOME="$test_tmp/state" \
    OMARCHY_HOOK_BIN_DIR="${OMARCHY_HOOK_BIN_DIR:-$ROOT/bin}" \
    OMARCHY_LIMINE_USR_DROPIN_DIR="${OMARCHY_LIMINE_USR_DROPIN_DIR:-$test_tmp/no-limine-usr.d}" \
    OMARCHY_LIMINE_ENTRY_CONF="${OMARCHY_LIMINE_ENTRY_CONF:-$test_tmp/no-limine-entry.conf}" \
    OMARCHY_LIMINE_ETC_DROPIN_DIR="${OMARCHY_LIMINE_ETC_DROPIN_DIR:-$test_tmp/no-limine-etc.d}" \
    OMARCHY_LIMINE_DEFAULT="${OMARCHY_LIMINE_DEFAULT:-$test_tmp/no-limine-default}" \
    OMARCHY_BOOT_TRIAL_HOOK="${OMARCHY_BOOT_TRIAL_HOOK:-$test_tmp/no-trial}" \
    PATH="$analyzer_bin:$PATH" \
    omarchy-update-analyze-logs "$@"
}
build="(4/9) Updating linux initcpios..."
printf '%s\n' "$build" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
switch_end=$(stat -c %s "$test_tmp/analyze.log")
printf '%s\n' "$build" "==> ERROR: module not found" >>"$test_tmp/analyze.log"
[[ $(analyze "$switch_end") == *"may have failed"* ]] || fail "a channel switch's successful build hides the update's failed one"
printf '%s\n' "$build" "==> ERROR: module not found" >"$test_tmp/analyze.log"
for start in "" 999999 "a[0]"; do
  [[ $(analyze "$start") == *"may have failed"* ]] || fail "an unusable offset (${start:-none}) does not read the whole log"
done
pass "the log check reads only the update's own output, or all of it without a usable offset"

printf '%s\r\n' "(4/9) Updating Omarchy boot images..." "==> Initcpio image generation successful" "Omarchy boot images updated." >"$test_tmp/analyze.log"
[[ -z $(analyze) ]] || fail "a successful boot-image rebuild warns"
printf '%s\r\n' "omarchy-boot-rebuild: pacman install hook failed" >>"$test_tmp/analyze.log"
mkdir -p "$test_tmp/catalog/default/i18n/da"
printf 'da\n' >"$test_tmp/language"
printf '%s\n' '{' '  "update.bootImageRebuildFailed": "Localized boot warning"' '}' >"$test_tmp/catalog/default/i18n/da/cli.json"
warning=$(OMARCHY_PATH="$test_tmp/catalog" OMARCHY_LANGUAGE_FILE="$test_tmp/language" OMARCHY_UPDATE_EVENTS_FILE="$test_tmp/boot-rebuild.events" analyze)
[[ $warning == *"Localized boot warning"* ]] || fail "the failed systemd-boot rebuild does not warn in the selected language"
grep -qx 'warn=initramfs' "$test_tmp/boot-rebuild.events" || fail "the failed systemd-boot rebuild does not emit warn=initramfs"
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] || fail "the failed systemd-boot rebuild does not persist initramfs-warning"
log_end=$(stat -c %s "$test_tmp/analyze.log")
[[ -z $(analyze "$log_end") ]] || fail "a failed systemd-boot rebuild before the update triggers a warning"
# Targeted mkinitcpio failure for one kernel on systemd-boot should record only that kernel,
# not '*', so rebuilding just that kernel clears the warning when another kernel is installed.
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
mkdir -p "$test_tmp/sb-mods/6.17.1-arch1-1" "$test_tmp/sb-mods/6.12.1-lts"
printf 'linux\n' >"$test_tmp/sb-mods/6.17.1-arch1-1/pkgbase"
printf 'linux-lts\n' >"$test_tmp/sb-mods/6.12.1-lts/pkgbase"
printf '%s\n' "(4/9) Updating Omarchy boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> ERROR: module not found" "mkinitcpio failed for kernel linux (6.17.1-arch1-1)" "omarchy-boot-rebuild: pacman install hook failed" "error: command failed to execute correctly" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" && ! -e $test_tmp/state/omarchy/initramfs-warning ]] ||
  fail "a scoped systemd-boot mkinitcpio failure should record only the failed kernel in shared state" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
# An older clean build whose pre-package stamp was 'missing' must not erase a newer shared failure.
printf '%s\n' "(4/9) Updating Omarchy boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "Omarchy boot images updated." >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" OMARCHY_UPDATE_INITRAMFS_STAMP="missing" analyze >/dev/null
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "an older clean build cleared a newer shared boot failure"
# A repair started after the failure sees the matching stamp and clears the shared marker.
current_stamp=$(stat -c '%y:%i' -- "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" OMARCHY_UPDATE_INITRAMFS_STAMP="$current_stamp" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning && ! -e $test_tmp/state/omarchy/initramfs-warning ]] ||
  fail "rebuilding only the failed systemd-boot kernel did not clear its warning"
# A failed settings rebuild reports the same failure again from its exit trap.
printf '%s\n' \
  "Omarchy initramfs inputs changed; rebuilding boot images..." \
  "==> Starting build: '6.17.1-arch1-1'" \
  "mkinitcpio failed for kernel linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.12.1-lts'" \
  "mkinitcpio failed for kernel linux-lts (6.12.1-lts)" \
  "omarchy-boot-rebuild: pacman install hook failed" \
  "omarchy-boot-sync-initcpio: pacman hook failed" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'linux\nlinux-lts' ]] ||
  fail "the settings hook added an unknown failure that survives separate kernel repairs" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
# Repairing linux while linux-lts fails in the same update must drop linux from shared state
# even when pacman replays the buffered LTS failure error after omarchy-stderr-start,
# so rebuilding only linux-lts next clears the warning completely.
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
current_stamp=$(stat -c '%y:%i' -- "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(4/9) Updating Omarchy boot images...' \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "==> Starting build: '6.12.1-lts'" \
  "==> ERROR: module not found" \
  "mkinitcpio failed for kernel linux-lts (6.12.1-lts)" \
  "Omarchy boot images synced." \
  "omarchy-boot-rebuild: pacman install hook failed" \
  $'\033]1337;omarchy-tx-caps=111\007' \
  $'\033]1337;omarchy-stderr-start\007error: command failed to execute correctly' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" OMARCHY_UPDATE_INITRAMFS_STAMP="$current_stamp" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux-lts" && ! -e $test_tmp/state/omarchy/initramfs-warning ]] ||
  fail "repairing linux while linux-lts failed left stale linux or * in shared state" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
current_stamp=$(stat -c '%y:%i' -- "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")
printf '%s\n' "(4/9) Updating Omarchy boot images..." "==> Starting build: '6.12.1-lts'" "==> Initcpio image generation successful" "Omarchy boot images updated." >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" OMARCHY_UPDATE_INITRAMFS_STAMP="$current_stamp" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "rebuilding only linux-lts after linux was already repaired left a stale warning" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
# Promoting an unresolved private fallback warning must still merge into a shared marker
# created after our pre-package stamp so neither admin's failed kernel is lost.
mkdir -p "$test_tmp/state/omarchy" "$test_tmp/sb-mods/6.17.1-zen1-1"
printf 'linux-zen\n' >"$test_tmp/sb-mods/6.17.1-zen1-1/pkgbase"
printf 'linux\n' >"$test_tmp/state/omarchy/initramfs-warning"
printf 'linux-lts\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' "(4/9) Updating Omarchy boot images..." "==> Starting build: '6.17.1-zen1-1'" "==> Initcpio image generation successful" "Omarchy boot images updated." >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" OMARCHY_UPDATE_INITRAMFS_STAMP="missing" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'linux\nlinux-lts' && ! -e $test_tmp/state/omarchy/initramfs-warning ]] ||
  fail "promoting private linux warning lost linux when shared marker changed concurrently" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
rm -rf "$test_tmp/sb-mods/6.17.1-zen1-1"
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# During a Limine-to-systemd-boot trial, a failure in 95-omarchy-boot-trial.hook
# alongside a Limine failure must not be cleared by rebuilding only one kernel.
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  "(4/9) Updating linux initcpios..." \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> ERROR: module not found" \
  "(5/9) Updating staged systemd-boot images..." \
  "==> Starting build: '6.12.1-lts'" \
  "==> Initcpio image generation successful" \
  "omarchy-boot-rebuild: pacman install hook failed" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] || fail "boot failure did not persist shared machine-wide warning"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "a linux-only rebuild cleared a staged systemd-boot trial failure"
# Conversely, during an active trial, a clean staged systemd-boot trial rebuild (e.g. pcsclite)
# must NOT clear a failed Limine linux build, and a Limine rebuild must NOT clear staged:linux;
# once the trial hook is removed (revert or finalize), rebuilding linux clears staged:linux.
trial_hook="$test_tmp/95-omarchy-boot-trial.hook"
: >"$trial_hook"
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> ERROR: module not found" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
  fail "Limine linux failure did not record linux"
printf '%s\n' "(4/9) Updating staged systemd-boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "Omarchy boot images updated." >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
  fail "a staged systemd-boot trial rebuild cleared a failed Limine linux warning"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "rebuilding Limine linux cleanly did not clear its warning"
printf '%s\n' "(4/9) Updating staged systemd-boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> ERROR: module not found" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "staged:linux" ]] ||
  fail "staged systemd-boot trial failure did not record staged:linux"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "staged:linux" ]] ||
  fail "while trial hook exists, Limine rebuild cleared staged:linux"
# Rebuilding both loaders via hook 91 (omarchy-boot-sync-initcpio) while trial hook exists must clear staged:linux.
printf '%s\n' "Omarchy initramfs inputs changed; rebuilding boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "Omarchy initramfs inputs up to date." >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "rebuilding both loaders via omarchy-boot-sync-initcpio did not clear staged:linux during trial"
# Conversely, a failure inside hook 91 during a trial must record staged:linux too so
# a later Limine-only rebuild cannot clear the warning without repairing the staged image.
printf '%s\n' "Omarchy initramfs inputs changed; rebuilding boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> ERROR: module not found" "omarchy-boot-rebuild: pacman install hook failed" "omarchy-boot-sync-initcpio: pacman hook failed" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'linux\nstaged:linux' ]] ||
  fail "hook 91 failure during trial did not record both linux and staged:linux" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "staged:linux" ]] ||
  fail "a Limine-only rebuild cleared a failed hook 91 staged warning during trial" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
printf '%s\n' "(4/9) Updating staged systemd-boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "Omarchy boot images updated." >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "rebuilding the staged image did not clear staged:linux after hook 91 failure"
# No exit trap runs if a standalone rebuild dies after generating the image.
printf '%s\n' "Omarchy initramfs inputs changed; rebuilding boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'*\nstaged:*' ]] ||
  fail "an interrupted settings rebuild left reboot available"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# An unscoped post-build sync failure inside hook 91 during a trial must record staged:* too.
printf '%s\n' "Omarchy initramfs inputs changed; rebuilding boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "omarchy-boot-rebuild: pacman install hook failed" "omarchy-boot-sync-initcpio: pacman hook failed" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'*\nstaged:*' ]] ||
  fail "unscoped hook 91 sync failure during trial did not record * and staged:*" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "==> Starting build: '6.12.1-lts'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "staged:*" ]] ||
  fail "Limine-only rebuild of all kernels cleared staged:* during trial" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# If the settings hook dies or is killed during Checking Omarchy initramfs inputs...
# (with no stdout completion line, even when stderr is deferred past the next hook),
# it must still fail closed and record a warning.
printf '%s\n' "(4/9) Checking Omarchy initramfs inputs..." "(5/9) Refreshing icon cache..." $'\033]1337;omarchy-hook-end\007' "error: command failed to execute correctly" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'*\nstaged:*' ]] ||
  fail "failed Checking Omarchy initramfs inputs... hook went unrecorded" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# A killed hook cannot report its failure from the EXIT trap; missing confirmation fails closed.
printf '%s\n' "(4/9) Checking Omarchy initramfs inputs..." "(5/9) Refreshing icon cache..." $'\033]1337;omarchy-hook-end\007' "error: command terminated by signal 9: Killed" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'*\nstaged:*' ]] ||
  fail "a killed settings hook left reboot available during a boot trial"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# Reversing the hooks: a failing icon-cache hook before a clean unchanged settings hook
# must not block reboot even when buffered stderr replays after the settings hook.
printf '%s\n' "(4/9) Refreshing icon cache..." "(5/9) Checking Omarchy initramfs inputs..." "Omarchy initramfs inputs unchanged." "error: command failed to execute correctly" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "reversed icon-cache error blocked reboot after clean unchanged settings hook"
# A killed Updating Omarchy boot images... hook after mkinitcpio (during omarchy-boot-sync)
# omits Omarchy boot images updated. and must fail closed.
printf '%s\n' "(4/4) Updating Omarchy boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Image generation successful" "(5/5) Refreshing icon cache..." >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "*" ]] ||
  fail "killed Updating Omarchy boot images... after mkinitcpio did not fail closed"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# Unrelated makepkg/AUR errors or post-boundary errors after a clean final boot
# hook must not be blamed on that boot hook.
printf '%s\n' "(4/4) Updating Omarchy boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Image generation successful" "Omarchy boot images updated." "==> Making package: some-aur 1.0-1" "==> ERROR: Failure while downloading" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "unrelated makepkg ERROR after final boot hook triggered initramfs-warning"
printf '%s\n' "(4/4) Updating Omarchy boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> Image generation successful" "Omarchy boot images updated." $'\033]1337;omarchy-hook-end\007' "error: command failed to execute correctly" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "error after omarchy-hook-end boundary triggered initramfs-warning"
# End-to-end through omarchy-update-system-pkgs on a PTY: buffered stderr never
# swaps errors between adjacent hooks regardless of hook ordering.
pkgs_hook_dir="$test_tmp/pkgs-hook-order"
mkdir -p "$pkgs_hook_dir/bin"
cat >"$pkgs_hook_dir/bin/pacman" <<'STUB'
#!/bin/bash
exit 1
STUB
cat >"$pkgs_hook_dir/bin/pacman-conf" <<'STUB'
#!/bin/bash
exit 1
STUB
cat >"$pkgs_hook_dir/bin/omarchy-i18n" <<'STUB'
#!/bin/bash
echo "Updating system packages..."
STUB
cat >"$pkgs_hook_dir/bin/omarchy-update-pacman" <<'STUB'
#!/bin/bash
if [[ $HOOK_ORDER == "boot-killed-first" ]]; then
  echo "(1/2) Checking Omarchy initramfs inputs..."
  echo "error: command terminated by signal 9: Killed" >&2
  echo "(2/2) Updating icon theme caches..."
else
  echo "(1/2) Updating icon theme caches..."
  echo "error: command failed to execute correctly" >&2
  echo "(2/2) Checking Omarchy initramfs inputs..."
  echo "Omarchy initramfs inputs unchanged."
fi
STUB
chmod +x "$pkgs_hook_dir/bin/"*
HOOK_ORDER=boot-killed-first PATH="$pkgs_hook_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$pkgs_hook_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "omarchy-update-system-pkgs missed a killed initramfs settings hook followed by icon-cache"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
HOOK_ORDER=icon-failed-first PATH="$pkgs_hook_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$pkgs_hook_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "omarchy-update-system-pkgs let an icon-cache error block reboot after a clean settings hook"
# Limine x86 separate kernel/initramfs (and UKI) hooks:
# - QUIET_MODE=yes omits Updated: /boot/limine.conf; a clean quiet rebuild must
#   NOT false-warn and must clear an earlier warning for that kernel.
# - A Limine hook killed between generation and publication (quiet or normal)
#   replays pacman's signal error inside omarchy-stderr-start..end and fails closed.
# - A normal Limine rebuild that prints Updated: /boot/limine.conf is confirmed,
#   so a later unrelated icon-cache error in deferred stderr does not block reboot.
quiet_limine_cfg="$test_tmp/quiet-limine"
printf 'QUIET_MODE=yes\n' >"$quiet_limine_cfg"
quiet_limine_dropin="$test_tmp/limine-etc.d"
mkdir -p "$quiet_limine_dropin"
printf 'QUIET_MODE = yes' >"$quiet_limine_dropin/99-local.conf"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/2) Updating linux initcpios...' \
  "Building UKI for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "(2/2) Updating icon theme caches..." \
  $'\033]1337;omarchy-stderr-start\007\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "quiet Limine rebuild (QUIET_MODE=yes) falsely blocked reboot"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
OMARCHY_LIMINE_ETC_DROPIN_DIR="$quiet_limine_dropin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "quiet Limine rebuild via /etc/limine-entry-tool.d drop-in falsely blocked reboot"
mv "$quiet_limine_dropin/99-local.conf" "$quiet_limine_dropin/.local.conf"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
OMARCHY_LIMINE_ETC_DROPIN_DIR="$quiet_limine_dropin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] || fail "a hidden Limine drop-in falsely blocked reboot"
mv "$quiet_limine_dropin/.local.conf" "$quiet_limine_dropin/99-local.conf"
# Limine treats trailing text as part of the value, even after a quiet drop-in.
printf 'QUIET_MODE=yes # verbose\n' >"$test_tmp/verbose-limine"
OMARCHY_LIMINE_ETC_DROPIN_DIR="$quiet_limine_dropin" OMARCHY_LIMINE_DEFAULT="$test_tmp/verbose-limine" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
  fail "missing Limine publication went unnoticed after a verbose override"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# Limine sorts drop-in filenames in byte order (B before a), regardless of locale collation.
if locale -a 2>/dev/null | grep -qix 'en_US.utf-\?8'; then
  locale_limine_dropin="$test_tmp/limine-locale.d"
  mkdir -p "$locale_limine_dropin"
  printf 'QUIET_MODE=no\n' >"$locale_limine_dropin/B-vendor.conf"
  printf 'QUIET_MODE=yes\n' >"$locale_limine_dropin/a-local.conf"
  locale_order=$(LC_ALL=en_US.UTF-8 bash -c 'printf "%s\n" "$1"/*.conf' _ "$locale_limine_dropin")
  [[ ${locale_order%%$'\n'*} == */a-local.conf ]] ||
    fail "en_US.UTF-8 did not collate a-local.conf before B-vendor.conf" "$locale_order"
  printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
  LC_ALL=en_US.UTF-8 OMARCHY_LIMINE_ETC_DROPIN_DIR="$locale_limine_dropin" OMARCHY_LIMINE_DEFAULT="$test_tmp/nonexistent-limine" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
  [[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
    fail "locale collation sorted Limine drop-ins differently from Limine ConfigReader" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
  pass "Limine drop-in sorting follows byte order regardless of locale collation"
else
  skip "no en_US.UTF-8 locale; skipping Limine drop-in collation check"
fi
# When /etc/default/limine is readable only by root, read_limine_quiet_mode falls
# back to sudo -n so a root-only QUIET_MODE=yes override is still honored, and
# fails closed if sudo -n is unavailable.
if (( EUID != 0 )); then
  root_only_limine="$test_tmp/root-only-limine"
  printf 'QUIET_MODE=yes\n' >"$root_only_limine"
  chmod 000 "$root_only_limine"
  root_only_sudo_bin="$test_tmp/root-only-sudo-bin"
  mkdir -p "$root_only_sudo_bin" "$test_tmp/root-dropins"
  ln -s missing "$test_tmp/root-dropins/stale.conf"
  cat >"$root_only_sudo_bin/sudo" <<STUB
#!/bin/bash
[[ \$1 == -n ]] && shift
chmod 644 "$root_only_limine"
status=0
"\$@" || status=\$?
chmod 000 "$root_only_limine"
exit "\$status"
STUB
  chmod +x "$root_only_sudo_bin/sudo"
  printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
  PATH="$root_only_sudo_bin:$PATH" OMARCHY_LIMINE_DEFAULT="$root_only_limine" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
  [[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
    fail "root-only /etc/default/limine QUIET_MODE=yes override was not read via sudo -n" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
  cat >"$root_only_sudo_bin/sudo" <<'STUB'
#!/bin/bash
exit 1
STUB
  chmod +x "$root_only_sudo_bin/sudo"
  printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
  PATH="$root_only_sudo_bin:$PATH" OMARCHY_LIMINE_ETC_DROPIN_DIR="$quiet_limine_dropin" OMARCHY_LIMINE_DEFAULT="$root_only_limine" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
  [[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
    fail "unreadable /etc/default/limine did not fail closed when sudo -n failed" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
  chmod 644 "$root_only_limine"
  rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
  pass "root-only Limine config is read via sudo -n and fails closed without it"
else
  skip "running as root; skipping unreadable Limine config check"
fi
# On Limine, when linux-lts publishes cleanly and only linux fails, Limine's
# generic summary lines must preserve the scoped linux failure without adding *.
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/1) Updating linux initcpios...' \
  "Building initramfs for linux-lts (6.12.1-lts)" \
  "==> Starting build: '6.12.1-lts'" \
  "==> Initcpio image generation successful" \
  "Updated: /boot/limine.conf" \
  "Building initramfs for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> ERROR: module not found" \
  "mkinitcpio failed for kernel 6.17.1-arch1-1, skipping." \
  "WARNING: One or more kernel installations failed." \
  "WARNING: Boot entries may be unusable. Do not reboot before repairing them." \
  $'\033]1337;omarchy-stderr-start\007error: command failed to execute correctly' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
  fail "Limine summary after confirmed LTS publication added * alongside linux" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
printf '%s\n' \
  "(1/1) Updating linux initcpios..." \
  "Building initramfs for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "Updated: /boot/limine.conf" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "rebuilding only linux did not clear warning after Limine summary"
# On a quiet Limine run, if linux-lts fails before mkinitcpio starts (e.g. cmdline
# resolution failure, so it is only in limine_req and not h_builds) while linux fails
# in mkinitcpio, linux-lts must still be recorded and not cleared by a linux-only repair.
printf '%s\n' \
  "(1/1) Updating linux initcpios..." \
  "Building UKI for linux-lts (6.12.1-lts)" \
  "ERROR: failed to get kernel cmdline for 'linux-lts'." \
  "Building UKI for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> ERROR: module not found" \
  "mkinitcpio failed for kernel 6.17.1-arch1-1, skipping." \
  "WARNING: One or more kernel installations failed." \
  "WARNING: Boot entries may be unusable. Do not reboot before repairing them." \
  "error: command failed to execute correctly" >"$test_tmp/analyze.log"
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux-lts' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "early pre-mkinitcpio Limine LTS failure went unrecorded" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# During a quiet dual-loader trial, Hook 91 printing Omarchy boot images synced.
# only confirms systemd-boot, not Limine; if Limine failed to copy linux-lts while
# linux failed in mkinitcpio, an unscoped warning must remain after repairing linux.
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/1) Checking Omarchy initramfs inputs...' \
  "Omarchy initramfs inputs changed; rebuilding boot images..." \
  "Building UKI for linux-lts (6.12.1-lts)" \
  "==> Starting build: '6.12.1-lts'" \
  "==> Initcpio image generation successful" \
  "Building UKI for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> ERROR: module not found" \
  "mkinitcpio failed for kernel 6.17.1-arch1-1, skipping." \
  "==> Starting build: '6.12.1-lts'" \
  "==> Initcpio image generation successful" \
  "Omarchy boot images synced." \
  "omarchy-boot-rebuild: pacman install hook failed" \
  "omarchy-boot-sync-initcpio: pacman hook failed" \
  $'\033]1337;omarchy-tx-caps=111\007' \
  $'\033]1337;omarchy-stderr-start\007error: command failed to execute correctly' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "quiet dual-loader Hook 91 treated systemd-boot sync as confirming Limine LTS" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# On a non-trial dev-linked Limine machine, the older settings hook publishes
# Updated: without an Omarchy completion line or systemd-boot sync; an unrelated
# later hook failure must not write initramfs-warning.
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/2) Checking Omarchy initramfs inputs...' \
  "Omarchy initramfs inputs changed; rebuilding boot images..." \
  "Building UKI for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "Updated: /boot/limine.conf" \
  "(2/2) Updating icon theme caches..." \
  $'\033]1337;omarchy-tx-caps=000\007' \
  $'\033]1337;omarchy-stderr-start\007error: command failed to execute correctly' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "dev-linked non-trial Limine settings rebuild was wrongly blocked by later hook error" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
TEST_MANAGED_LOADERS=$'limine\nsystemd-boot' OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx 'staged:\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "Limine publication cleared a staged switch warning before the trial hook was installed"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# If the update is interrupted (e.g. SIGTERM or killed pacman) after UKI generation
# and before installation or error replay finishes, preserve the existing linux
# warning and fail closed rather than clearing it.
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/2) Updating linux initcpios...' \
  "Building UKI for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "interrupted buffered transaction before error replay cleared linux or missed failure" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
# Truncating the log mid-replay (between omarchy-stderr-start and omarchy-stderr-end)
# must also fail closed and keep the existing linux warning.
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/2) Updating linux initcpios...' \
  "Building UKI for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  $'\033]1337;omarchy-stderr-start\007' >"$test_tmp/analyze.log"
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "log truncated during error replay cleared linux or missed failure" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
# If tail hits an I/O error after partial output or awk fails, analyze must fail
# closed and record * instead of defaulting to none or ok.
scan_fail_bin="$test_tmp/scan-fail-bin"
mkdir -p "$scan_fail_bin"
printf '%s\n' "(1/1) Updating linux initcpios..." "Building UKI for linux (6.17.1-arch1-1)" "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" "Updated: /boot/limine.conf" >"$test_tmp/analyze.log"
cat >"$scan_fail_bin/tail" <<'STUB'
#!/bin/bash
printf '(1/1) Updating linux initcpios...\nBuilding UKI for linux (6.17.1-arch1-1)\n==> Starting build: '\''6.17.1-arch1-1'\''\n==> Initcpio image generation successful\nUpdated: /boot/limine.conf\n'
exit 1
STUB
chmod +x "$scan_fail_bin/tail"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
PATH="$scan_fail_bin:$PATH" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "tail I/O error during log scan passed boot check" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$scan_fail_bin/tail" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
cat >"$scan_fail_bin/awk" <<'STUB'
#!/bin/bash
exit 1
STUB
chmod +x "$scan_fail_bin/awk"
PATH="$scan_fail_bin:$PATH" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "awk failure during log scan defaulted to none instead of failing closed" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -rf "$scan_fail_bin" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
OMARCHY_UPDATE_LOGGED=1 OMARCHY_UPDATE_LOG_PATH="$test_tmp/lost.log" analyze >/dev/null
grep -qxF '*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" || fail "losing the active update log left reboot available"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# If linux generation fails and the Limine hook is killed before publishing linux-lts
# (even under QUIET_MODE=yes), linux-lts must NOT be cleared.
printf 'linux\nlinux-lts\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/2) Updating linux initcpios...' \
  "Building initramfs for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> ERROR: module not found" \
  "mkinitcpio failed for kernel 6.17.1-arch1-1, skipping." \
  "Building initramfs for linux-lts (6.12.1-lts)" \
  "==> Starting build: '6.12.1-lts'" \
  "==> Initcpio image generation successful" \
  $'\033]1337;omarchy-stderr-start\007error: command terminated by signal 9: Killed' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux-lts' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "linux failure + unpublished linux-lts cleared linux-lts" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
# An interactive conflict retry in a localized (e.g. French) terminal must keep
# the linux warning when the Limine hook is killed after generation (both non-quiet
# via missing Updated: and quiet via localized libalpm signal diagnostic).
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  "(1/2) Updating linux initcpios..." \
  "Building initramfs for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "erreur : commande terminée par le signal 9 : Processus arrêté" >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "French terminal conflict retry cleared linux after killed non-quiet Limine hook" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
LC_ALL=en_US.UTF-8 LANGUAGE=fr OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "French terminal conflict retry cleared linux after killed quiet Limine hook" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
# Basque puts the signal number first.
sed -i '/^erreur /d' "$test_tmp/analyze.log"
printf '9 seinaleak eten du komandoa: Killed\n' >>"$test_tmp/analyze.log"
LC_ALL=en_US.UTF-8 LANGUAGE=eu OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx linux "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" || fail "signal-first diagnostic cleared linux"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  "(1/2) Updating linux initcpios..." \
  "Building initramfs for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "(2/2) Updating icon theme caches..." \
  $'\033]1337;omarchy-stderr-start\007error: command terminated by signal 9: Killed' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
  fail "Limine hook killed between generation and publication left reboot unblocked or lost linux scope" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
printf '%s\n' \
  "(1/2) Updating linux initcpios..." \
  "Building initramfs for linux (6.17.1-arch1-1)" \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "Updated: /boot/limine.conf" \
  "(2/2) Updating icon theme caches..." \
  $'\033]1337;omarchy-stderr-start\007error: command failed to execute correctly' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "confirmed Limine publication did not clear linux or let icon-cache error block reboot" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
# Under omarchy dev link, pacman hooks still run the released /usr/bin/* helpers
# that predate stdout completion lines:
# - Clean rebuilds and silent no-ops without hook errors must NOT false-block reboot.
# - A killed legacy settings or systemd-boot hook whose signal error replays in
#   omarchy-stderr-start..end MUST fail closed and MUST NOT clear an existing warning.
legacy_hook_bin="$test_tmp/legacy-usr-bin"
mkdir -p "$legacy_hook_bin"
printf '#!/bin/bash\nexit 0\n' >"$legacy_hook_bin/omarchy-boot-rebuild"
printf '#!/bin/bash\nexit 0\n' >"$legacy_hook_bin/omarchy-boot-sync-initcpio"
printf '#!/bin/bash\nexit 0\n' >"$legacy_hook_bin/omarchy-update-boot-splash"
chmod +x "$legacy_hook_bin/"*
printf '%s\n' \
  "(4/9) Updating Omarchy boot images..." \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Image generation successful" \
  "(5/9) Checking Omarchy initramfs inputs..." \
  "(6/9) Rebuilding the boot images for the updated boot splash..." \
  $'\033]1337;omarchy-stderr-start\007\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "legacy released /usr/bin hooks under omarchy dev link blocked reboot after clean update"
printf '%s\n' \
  "(1/2) Checking Omarchy initramfs inputs..." \
  "(2/2) Updating icon theme caches..." \
  $'\033]1337;omarchy-stderr-start\007error: command terminated by signal 9: Killed' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == $'*\nstaged:*' ]] ||
  fail "killed legacy settings hook under omarchy dev link went unrecorded" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' \
  "(1/2) Updating Omarchy boot images..." \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Image generation successful" \
  "(2/2) Updating icon theme caches..." \
  $'\033]1337;omarchy-stderr-start\007error: command terminated by signal 9: Killed' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "killed legacy systemd-boot hook under omarchy dev link cleared linux or missed failure" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# A trial-only legacy staged hook failure must record only staged:* (not *), so
# rebuilding every staged image clears the warning completely.
printf '%s\n' \
  $'\033]1337;omarchy-tx-start\007(1/1) Updating staged systemd-boot images...' \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Image generation successful" \
  $'\033]1337;omarchy-stderr-start\007error: command terminated by signal 9: Killed' \
  $'\033]1337;omarchy-stderr-end\007' >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "staged:*" ]] ||
  fail "trial-only legacy staged hook failure wrote active * alongside staged:*" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# Separate transactions (-Syu then swap_dev_pkgs): an icon-cache error in -Syu
# must not carry into swap_dev_pkgs's silent legacy settings hook.
swap_hook_dir="$test_tmp/swap-hook-sep"
mkdir -p "$swap_hook_dir/bin"
cat >"$swap_hook_dir/bin/pacman" <<'STUB'
#!/bin/bash
[[ $1 == -Q && $2 == omarchy ]] && exit 0
exit 1
STUB
cat >"$swap_hook_dir/bin/pacman-conf" <<'STUB'
#!/bin/bash
echo "https://pkgs.omarchy.org/edge/x86_64"
STUB
cat >"$swap_hook_dir/bin/omarchy-i18n" <<'STUB'
#!/bin/bash
echo "Updating system packages..."
STUB
cat >"$swap_hook_dir/bin/omarchy-update-pacman" <<'STUB'
#!/bin/bash
if [[ $1 == -Syu && $QUIET_BUILD == 1 ]]; then
  echo "(1/1) Updating linux initcpios..."
  echo "Building UKI for linux (6.17.1-arch1-1)"
  echo "==> Starting build: '6.17.1-arch1-1'"
  echo "==> Initcpio image generation successful"
elif [[ $1 == -Syu ]]; then
  echo "(1/1) Updating icon theme caches..."
  echo "error: command failed to execute correctly" >&2
else
  echo "(1/1) Checking Omarchy initramfs inputs..."
fi
STUB
chmod +x "$swap_hook_dir/bin/"*
OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" PATH="$swap_hook_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$swap_hook_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1
OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "-Syu icon-cache error leaked into swap_dev_pkgs silent settings hook"
QUIET_BUILD=1 OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" PATH="$swap_hook_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$swap_hook_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_HOOK_BIN_DIR="$legacy_hook_bin" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] || fail "a dev swap made a completed quiet rebuild look interrupted"
# Mid-update package swap: -Syu runs the older /usr/bin/omarchy-boot-rebuild (no
# Omarchy boot images updated. line), then swap_dev_pkgs replaces /usr/bin helpers
# with the new ones. Per-transaction omarchy-tx-caps must evaluate -Syu under the
# legacy contract so the completed rebuild does not falsely block reboot.
swap_caps_dir="$test_tmp/swap-caps-usr-bin"
mkdir -p "$swap_caps_dir"
/usr/bin/cp "$legacy_hook_bin/"* "$swap_caps_dir/"
cat >"$swap_hook_dir/bin/omarchy-update-pacman" <<STUB
#!/bin/bash
if [[ \$1 == -Syu ]]; then
  echo "(1/1) Updating Omarchy boot images..."
  echo "==> Starting build: '6.17.1-arch1-1'"
  echo "==> Image generation successful"
else
  /usr/bin/cp "$ROOT/bin/omarchy-boot-rebuild" "$ROOT/bin/omarchy-boot-sync-initcpio" "$ROOT/bin/omarchy-update-boot-splash" "$swap_caps_dir/"
  echo "(1/1) Checking Omarchy initramfs inputs..."
  echo "Omarchy initramfs inputs unchanged."
fi
STUB
chmod +x "$swap_hook_dir/bin/omarchy-update-pacman"
OMARCHY_HOOK_BIN_DIR="$swap_caps_dir" PATH="$swap_hook_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$swap_hook_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1
OMARCHY_HOOK_BIN_DIR="$swap_caps_dir" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "swapping omarchy to omarchy-dev made the earlier legacy rebuild falsely block reboot"
# Interactive conflict retry on quiet Limine: a conflicting -Syu --noconfirm leaves
# its attempt unclosed, then the interactive retry gets its own boundary — passing
# cleanly when the retry succeeds and failing closed when the retry is killed.
conflict_retry_dir="$test_tmp/conflict-retry"
mkdir -p "$conflict_retry_dir/bin"
cat >"$conflict_retry_dir/bin/pacman" <<'STUB'
#!/bin/bash
exit 1
STUB
cat >"$conflict_retry_dir/bin/pacman-conf" <<'STUB'
#!/bin/bash
exit 1
STUB
cat >"$conflict_retry_dir/bin/omarchy-i18n" <<'STUB'
#!/bin/bash
echo "Updating system packages..."
STUB
cat >"$conflict_retry_dir/bin/omarchy-update-pacman" <<'STUB'
#!/bin/bash
if [[ " $* " == *" --noconfirm "* ]]; then
  echo "error: unresolvable package conflicts detected" >&2
  exit 1
fi
echo "(1/1) Updating linux initcpios..."
echo "Building UKI for linux (6.17.1-arch1-1)"
echo "==> Starting build: '6.17.1-arch1-1'"
echo "==> Initcpio image generation successful"
[[ ${RETRY_KILL:-0} != "1" ]] || exit 137
STUB
chmod +x "$conflict_retry_dir/bin/"*
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
PATH="$conflict_retry_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$conflict_retry_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "successful quiet Limine interactive retry left reboot blocked" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
RETRY_KILL=1 PATH="$conflict_retry_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$conflict_retry_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1 || true
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "interrupted quiet Limine interactive retry cleared linux or left no warning" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# If pacman itself exits non-zero (e.g. killed) after an unconfirmed Limine build,
# omarchy-update-system-pkgs omits omarchy-stderr-end so the analyzer fails closed.
cat >"$swap_hook_dir/bin/omarchy-update-pacman" <<'STUB'
#!/bin/bash
echo "(1/1) Updating linux initcpios..."
echo "Building UKI for linux (6.17.1-arch1-1)"
echo "==> Starting build: '6.17.1-arch1-1'"
echo "==> Initcpio image generation successful"
exit 137
STUB
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
PATH="$swap_hook_dir/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$swap_hook_dir" \
  script -qec "bash '$ROOT/bin/omarchy-update-system-pkgs'" "$test_tmp/analyze.log" >/dev/null 2>&1 || true
OMARCHY_LIMINE_DEFAULT="$quiet_limine_cfg" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
grep -qx '\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "killed pacman (status 137) emitted stderr-end and cleared linux" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" 2>/dev/null || true)"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# Rebuilding both loaders via hook 90 + real omarchy-update-boot-splash must also clear staged:linux.
splash_test_dir="$test_tmp/splash-test"
mkdir -p "$splash_test_dir/bin" "$splash_test_dir/mkinitcpio.conf.d"
printf 'HOOKS=(base omarchy-splash)\n' >"$splash_test_dir/mkinitcpio.conf"
cat >"$splash_test_dir/bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
echo "limine"
STUB
cat >"$splash_test_dir/bin/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
printf '%s\n' "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful"
STUB
chmod +x "$splash_test_dir/bin/"*
sed "s#/etc/mkinitcpio#$splash_test_dir/mkinitcpio#g" "$ROOT/bin/omarchy-update-boot-splash" >"$splash_test_dir/bin/omarchy-update-boot-splash"
chmod +x "$splash_test_dir/bin/omarchy-update-boot-splash"
printf 'staged:linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
{
  sed -n 's/^Description = /(4\/9) /p' "$ROOT/default/libalpm/hooks/90-omarchy-boot-splash.hook"
  PATH="$splash_test_dir/bin:$PATH" "$splash_test_dir/bin/omarchy-update-boot-splash"
} >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "rebuilding both loaders via boot splash hook + helper did not clear staged:linux during trial"
# If flush times out (--assume-failed) during an active trial, record staged:* alongside * so
# a Limine-only rebuild of all kernels cannot clear the warning while the trial hook remains.
printf '%s\n' "(4/9) Updating staged systemd-boot images..." "==> Starting build: '6.17.1-arch1-1'" "==> ERROR: module not found" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze --assume-failed >/dev/null
grep -qx 'staged:linux' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" && grep -qx 'staged:\*' "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning" ||
  fail "--assume-failed dropped staged trial targets during an active trial" "$(cat "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning")"
printf '%s\n' \
  "(4/9) Updating linux initcpios..." \
  "==> Starting build: '6.17.1-arch1-1'" \
  "==> Initcpio image generation successful" \
  "==> Starting build: '6.12.1-lts'" \
  "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "a Limine-only full rebuild cleared an --assume-failed warning during an active trial"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf 'staged:linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' "(4/9) Updating linux initcpios..." "==> Starting build: '6.17.1-arch1-1'" "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
rm -f "$trial_hook"
OMARCHY_BOOT_TRIAL_HOOK="$trial_hook" OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ ! -e $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "after trial hook removal (revert/finalize), rebuilding linux did not clear staged:linux"
# An older logged updater that omits OMARCHY_UPDATE_INITRAMFS_STAMP must fail closed and not erase a shared warning.
printf 'linux\n' >"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
OMARCHY_UPDATE_INITRAMFS_STAMP="" OMARCHY_UPDATE_LOGGED=1 OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze >/dev/null
[[ $(<"$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning") == "linux" ]] ||
  fail "a logged updater without OMARCHY_UPDATE_INITRAMFS_STAMP erased a shared warning"
rm -f "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# A CR/ANSI-prefixed omarchy-boot-rebuild failure must still warn and persist initramfs-warning.
printf '\r\033[0Komarchy-boot-rebuild: pacman install hook failed\n' >"$test_tmp/analyze.log"
[[ -n $(OMARCHY_BOOT_MODULES="$test_tmp/sb-mods" analyze) && -f $OMARCHY_SYSTEM_STATE_DIR/initramfs-warning ]] ||
  fail "CR/ANSI-prefixed omarchy-boot-rebuild failure went unreported"
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
# A failing or killed 90-omarchy-boot-splash.hook must warn, while a confirmed no-op splash hook must not.
printf '%s\n' "(4/9) Rebuilding the boot images for the updated boot splash..." "Omarchy boot splash hook not enabled; skipping rebuild." >"$test_tmp/analyze.log"
[[ -z $(analyze) ]] || fail "a confirmed no-op splash hook warned"
printf '%s\n' "(4/9) Rebuilding the boot images for the updated boot splash..." "(5/9) Refreshing icon cache..." >"$test_tmp/analyze.log"
[[ $(analyze) == *"may have failed"* ]] ||
  fail "a killed splash rebuild hook did not warn"
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
printf '%s\n' "(4/9) Rebuilding the boot images for the updated boot splash..." "==> Building image from preset: /etc/mkinitcpio.d/linux.preset: 'default'" "==> ERROR: hook failed" >"$test_tmp/analyze.log"
[[ $(analyze) == *"may have failed"* ]] ||
  fail "a failed splash rebuild hook did not warn"
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
pass "the log check warns for a failed systemd-boot rebuild in the current update"

printf '#!/bin/bash\nexit 0\n' >"$analyzer_bin/omarchy-hw-aarch64-apple"
export OMARCHY_LIMINE_GATE="$test_tmp/limine.enabled" OMARCHY_LIMINE_DEFAULT="$test_tmp/limine"
printf '%s\n' "(3/9) Updating linux initcpios under /boot (Apple Silicon)..." "==> Initcpio image generation successful" "$build" >"$test_tmp/analyze.log"
[[ -z $(analyze) ]] || fail "a skipped Limine hook warns after a successful Apple Silicon build"
touch "$OMARCHY_LIMINE_GATE" "$OMARCHY_LIMINE_DEFAULT"
[[ $(analyze) == *"may have failed"* ]] || fail "a missing Limine build goes unnoticed after activation"
unset OMARCHY_LIMINE_GATE OMARCHY_LIMINE_DEFAULT
rm -f "$test_tmp/state/omarchy/initramfs-warning" "$OMARCHY_SYSTEM_STATE_DIR/initramfs-warning"
pass "the log check expects the second Apple Silicon build only when Limine is active"

grep -q '^omarchy-update-system-pkgs unattended=1$' "$test_tmp/steps" ||
  fail "-y does not mark the update unattended"
run_update </dev/null || fail "a confirmed update reports a failure"
diff <(expected_steps confirmed) <(steps_run) >"$test_tmp/order" ||
  fail "a confirmed update runs a different set of steps" "$(cat "$test_tmp/order")"
grep -q '^omarchy-update-system-pkgs unattended=$' "$test_tmp/steps" ||
  fail "an update a person confirmed is treated as unattended"
pass "-y is what marks an update unattended, not the update itself"
[[ $(cat "$test_tmp/steps.orphan-args") == "-y" ]] || fail "a confirmed update approves orphan removal"
pass "a confirmed update approves orphan removal"

NO_PENDING=1 run_update -y || fail "an update with nothing to migrate reports a failure"
diff <(expected_steps "" "") <(steps_run) >"$test_tmp/order" ||
  fail "an update with nothing to migrate restarts the shell anyway" "$(cat "$test_tmp/order")"
pass "an update restarts the shell before migrating only when migrations are pending"

# Migrations ship with the packages the upgrade installs and are written against
# them. Running them against what is still on disk is the failure this ordering
# exists to prevent, so the update stops where the packages did.
if FAILING_STEP=omarchy-update-system-pkgs run_update -y; then
  fail "an update whose packages did not upgrade passes for a whole one"
fi
for step in omarchy-migrate omarchy-restart-shell omarchy-hook omarchy-update-aur-pkgs omarchy-update-restart; do
  if grep -q "^$step " "$test_tmp/steps"; then
    fail "a blocked package upgrade still runs $step"
  fi
done
grep -q '^omarchy-update-analyze-logs ' "$test_tmp/steps" || fail "a failed package upgrade skips the check for initramfs failures"
[[ $(cat "$test_tmp/steps.analyze-args") == "--fail-only "* ]] ||
  fail "an aborted package upgrade must run --fail-only so it never clears existing boot warnings" "$(cat "$test_tmp/steps.analyze-args")"
pass "a blocked package upgrade stops the update before it migrates"

# Repository priority has to be in place before pacman runs. A later migration
# cannot repair it in time, and a failed earlier migration must not skip it.
if FAILING_STEP=omarchy-update-repo-priority run_update -y; then
  fail "an update whose repository priority was not applied passes for a whole one"
fi
for step in omarchy-update-keyring omarchy-update-system-pkgs omarchy-migrate; do
  if grep -q "^$step " "$test_tmp/steps"; then
    fail "a blocked repository-priority repair still runs $step"
  fi
done
pass "a blocked repository-priority repair stops the update before pacman runs"

if FAILING_STEP=omarchy-migrate run_update -y; then
  fail "an update whose migrations failed passes for a whole one"
fi
diff <(expected_steps | sed '/^omarchy-migrate$/q') <(steps_run | sed '/^omarchy-migrate$/q') >"$test_tmp/order" ||
  fail "a failed migration changed the steps before it" "$(cat "$test_tmp/order")"
pass "repository priority is applied before the package upgrade even when a migration fails"

if FAILING_STEP=omarchy-hook run_update -y; then
  fail "a failed post-update hook passes for a whole update"
fi
grep -q '^omarchy-update-analyze-logs ' "$test_tmp/steps" || fail "a failed hook skips the check for initramfs failures"
pass "a failed post-update hook still checks the log for initramfs failures"

# Optional tools may fail after system packages have already changed. Finish
# AUR work, verify boot files and release Stay Awake before offering a reboot.
FAILING_STEP=omarchy-update-mise run_update -y || fail "a failed mise update prevents system update completion"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "a failed mise update skips later update steps" "$(cat "$test_tmp/order")"
grep -q "omarchy update mise" "$test_tmp/err" || fail "the tool update failure has no retry guidance"
pass "a mise failure still finishes the update, offers a reboot and explains how to retry"

FAILING_STEP=omarchy-update-aur-pkgs run_update -y || fail "a failed AUR update prevents system update completion"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "a failed AUR update skips later update steps" "$(cat "$test_tmp/order")"
grep -q "omarchy update aur pkgs" "$test_tmp/err" || fail "the AUR update failure has no retry guidance"
pass "an AUR failure still finishes the update, offers a reboot and explains how to retry"

# Multiple Hyprland PIDs must not break the deleted-executable reboot check.
restart_bin="$test_tmp/restart-bin"
restart_home="$test_tmp/restart-home"
mkdir -p "$restart_bin" "$restart_home" "$test_tmp/modules/6.14.0-test"
: >"$test_tmp/modules/6.14.0-test/modules.builtin"

cat >"$restart_bin/uname" <<'SH'
#!/bin/bash
printf '6.14.0-test\n'
SH
cat >"$restart_bin/pacman" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$restart_bin/pgrep" <<'SH'
#!/bin/bash
printf '101\n202\n'
SH
cat >"$restart_bin/readlink" <<'SH'
#!/bin/bash
case "$*" in
  /proc/101/exe) printf '/usr/bin/Hyprland\n' ;;
  /proc/202/exe) printf '/usr/bin/Hyprland (deleted)\n' ;;
  *) exit 1 ;;
esac
SH
cat >"$restart_bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' "$1"
SH
cat >"$restart_bin/gum" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$RESTART_PROMPTS"
if [[ -n ${LATE_WARNING:-} ]]; then
  touch "$LATE_WARNING"
  exit 0
fi
exit 1
SH
chmod +x "$restart_bin"/*

: >"$test_tmp/restart-prompts"
HOME="$restart_home" \
  OMARCHY_KERNEL_MODULES_PATH="$test_tmp/modules" \
  RESTART_PROMPTS="$test_tmp/restart-prompts" \
  PATH="$restart_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-restart" --reboot-only >/dev/null
grep -q "update.hyprlandReboot" "$test_tmp/restart-prompts" ||
  fail "omarchy-update-restart offers a reboot when a later Hyprland PID runs a deleted binary" "$(cat "$test_tmp/restart-prompts")"
pass "omarchy-update-restart checks every Hyprland PID for a deleted executable"

# Exercise the service phase an older updater executes after replacing its package.
restart_with_marker="$test_tmp/restart-with-marker"
sed "s#/var/lib/omarchy/first-update#$test_tmp/first-update#" "$ROOT/bin/omarchy-update-restart" >"$restart_with_marker"
sudo true
STEP_LOG="$test_tmp/steps" HOME="$restart_home" OMARCHY_UPDATE_LOGGED=0 bash "$restart_with_marker" --services-only >/dev/null
[[ ! -e $test_tmp/first-update ]] || fail "a standalone service restart marks the system updated"
STEP_LOG="$test_tmp/steps" HOME="$restart_home" OMARCHY_UPDATE_LOGGED=1 bash "$restart_with_marker" --services-only >/dev/null
[[ -f $test_tmp/first-update ]] || fail "the post-upgrade service phase leaves no shared completion marker"
pass "only the update's service restart phase records first-update completion"

# A terminal update must not prompt to reboot while a persistent boot warning exists.
mkdir -p "$test_tmp/warn-sys"
: >"$test_tmp/warn-sys/initramfs-warning"
: >"$test_tmp/warn-steps"
RESTART_PROMPTS="$test_tmp/warn-steps" HOME="$restart_home" XDG_STATE_HOME="$test_tmp/warn-state" \
  OMARCHY_SYSTEM_STATE_DIR="$test_tmp/warn-sys" OMARCHY_KERNEL_MODULES_PATH="$test_tmp/modules" \
  PATH="$restart_bin:$PATH" "$ROOT/bin/omarchy-update-restart" --reboot-only >/dev/null 2>"$test_tmp/warn-restart.err"
[[ ! -s $test_tmp/warn-steps ]] || fail "terminal restart prompted to reboot despite active initramfs-warning" "$(cat "$test_tmp/warn-steps")"
[[ -s $test_tmp/warn-restart.err ]] || fail "terminal restart did not explain why reboot was withheld"
: >"$test_tmp/gui-warn-events"
OMARCHY_UPDATE_GUI=1 OMARCHY_UPDATE_EVENTS_FILE="$test_tmp/gui-warn-events" HOME="$restart_home" \
  XDG_STATE_HOME="$test_tmp/warn-state" OMARCHY_SYSTEM_STATE_DIR="$test_tmp/warn-sys" \
  OMARCHY_KERNEL_MODULES_PATH="$test_tmp/modules" PATH="$restart_bin:$PATH" \
  "$ROOT/bin/omarchy-update-restart" --reboot-only >"$test_tmp/gui-warn.out" 2>"$test_tmp/gui-warn.err"
grep -qx 'reboot=hyprland' "$test_tmp/gui-warn-events" ||
  fail "GUI restart did not record reboot reason while boot warning active" "$(cat "$test_tmp/gui-warn-events")"
! grep -q 'update.rebootLater' "$test_tmp/gui-warn.out" && grep -q 'update.bootUnverified' "$test_tmp/gui-warn.err" ||
  fail "GUI restart printed reboot instructions contradicting Do Not Reboot Yet" "$(cat "$test_tmp/gui-warn.out")"
rm -f "$test_tmp/warn-sys/initramfs-warning"
pass "terminal restart refuses to offer a reboot while a boot warning marker is active"

printf '#!/bin/bash\necho "$*" >>"$STEP_LOG"\n' >"$restart_bin/omarchy-system"
chmod +x "$restart_bin/omarchy-system"
STEP_LOG="$test_tmp/reboots" RESTART_PROMPTS="$test_tmp/warn-steps" HOME="$restart_home" XDG_STATE_HOME="$test_tmp/warn-state" \
  LATE_WARNING="$test_tmp/warn-sys/boot-unverified" OMARCHY_SYSTEM_STATE_DIR="$test_tmp/warn-sys" OMARCHY_KERNEL_MODULES_PATH="$test_tmp/modules" \
  PATH="$restart_bin:$PATH" "$ROOT/bin/omarchy-update-restart" --reboot-only >/dev/null 2>"$test_tmp/late-warning.err"
[[ -s $test_tmp/warn-steps && -s $test_tmp/late-warning.err && ! -e $test_tmp/reboots ]] ||
  fail "a boot failure during confirmation must stop the reboot and explain why"
pass "terminal restart rechecks boot warnings after confirmation"

# Pause archlinux-keyring-wkd-sync.timer around package operations, wait for an
# in-flight Type=oneshot run (ActiveState=activating SubState=start) or queued
# start Job, cancel a pending auto-restart, and restore the timer only when it
# was active before.
wkd_log="$test_tmp/wkd-systemctl.log"
wkd_state="$test_tmp/wkd-state"
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$WKD_LOG"
case "${1:-}" in
  is-active)
    [[ ${WKD_TIMER_ACTIVE:-0} == 1 ]]
    ;;
  show)
    step=0
    [[ ! -f $WKD_STATE ]] || step=$(<"$WKD_STATE")
    echo $((step + 1)) >"$WKD_STATE"
    case "${WKD_SERVICE_MODE:-inactive}" in
      oneshot-then-done)
        if (( step == 0 )); then
          printf 'ActiveState=activating\nSubState=start\nJob=\n'
        elif (( step == 1 )); then
          printf 'ActiveState=inactive\nSubState=dead\nJob=42\n'
        else
          printf 'ActiveState=inactive\nSubState=dead\nJob=\n'
        fi
        ;;
      auto-restart)
        printf 'ActiveState=activating\nSubState=auto-restart\nJob=\n'
        ;;
      *)
        printf 'ActiveState=inactive\nSubState=dead\nJob=\n'
        ;;
    esac
    ;;
  stop|start)
    printf 'systemctl:%s %s\n' "$1" "$2" >>"$STEP_LOG"
    if [[ $1 == "start" && ${WKD_START_FAIL_FIRST:-0} == 1 && ! -f $WKD_STATE.started ]]; then
      touch "$WKD_STATE.started"
      exit 1
    fi
    exit 0
    ;;
esac
SH
cat >"$stub_bin/sleep" <<'SH'
#!/bin/bash
[[ ${1:-} == "1" ]] && exit 0
exec /usr/bin/sleep "$@"
SH
chmod +x "$stub_bin/systemctl" "$stub_bin/sleep"

: >"$wkd_log"
rm -f "$wkd_state"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=oneshot-then-done \
  run_update -y || fail "update succeeds after waiting for an active wkd-sync oneshot run"
stop_line=$(grep -n '^systemctl:stop archlinux-keyring-wkd-sync.timer$' "$test_tmp/steps" | cut -d: -f1 || true)
keyring_line=$(grep -n '^omarchy-update-keyring ' "$test_tmp/steps" | cut -d: -f1 || true)
aur_line=$(grep -n '^omarchy-update-aur-pkgs ' "$test_tmp/steps" | cut -d: -f1 || true)
start_line=$(grep -n '^systemctl:start archlinux-keyring-wkd-sync.timer$' "$test_tmp/steps" | cut -d: -f1 || true)
[[ -n $stop_line && -n $keyring_line && -n $aur_line && -n $start_line ]] &&
  (( stop_line < keyring_line && aur_line < start_line )) ||
  fail "update pauses wkd-sync timer before keyring/package steps and restarts it after AUR" "$(cat "$test_tmp/steps")"
! grep -qx 'systemctl stop archlinux-keyring-wkd-sync.service' "$wkd_log" ||
  fail "update waits for an in-flight wkd-sync oneshot run instead of killing it" "$(cat "$wkd_log")"
(( $(<"$wkd_state") >= 3 )) ||
  fail "update polled until activating oneshot and queued Job finished" "polls=$(<"$wkd_state")"
pass "update pauses active wkd-sync timer around package steps, waits for oneshot/job, and restarts timer"

: >"$wkd_log"
rm -f "$wkd_state"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=0 WKD_SERVICE_MODE=auto-restart \
  run_update -y || fail "update cancels a pending wkd-sync auto-restart safely"
grep -qx 'systemctl stop archlinux-keyring-wkd-sync.service' "$wkd_log" ||
  fail "update stops wkd-sync service when queued in auto-restart" "$(cat "$wkd_log")"
! grep -qx 'systemctl start archlinux-keyring-wkd-sync.timer' "$wkd_log" ||
  fail "update never starts wkd-sync timer when it was inactive beforehand" "$(cat "$wkd_log")"
pass "update cancels pending wkd-sync auto-restart and leaves an inactive timer stopped"

: >"$wkd_log"
rm -f "$wkd_state" "$wkd_state.started"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=inactive \
  WKD_START_FAIL_FIRST=1 run_update -y || fail "update still finishes if first timer restart fails"
(( $(grep -cx 'systemctl start archlinux-keyring-wkd-sync.timer' "$wkd_log") == 2 )) ||
  fail "cleanup retries restarting wkd-sync timer when the first restart fails" "$(cat "$wkd_log")"
pass "update retries restarting wkd-sync timer in cleanup if the first restart fails"

: >"$wkd_log"
rm -f "$wkd_state"
WKD_LOG="$wkd_log" WKD_STATE="$wkd_state" WKD_TIMER_ACTIVE=1 WKD_SERVICE_MODE=inactive \
  FAILING_STEP=omarchy-update-system-pkgs run_update -y && fail "failed system-pkgs should fail update"
grep -qx 'systemctl start archlinux-keyring-wkd-sync.timer' "$wkd_log" ||
  fail "update restores a paused wkd-sync timer even when the update fails" "$(cat "$wkd_log")"
pass "update restores a paused wkd-sync timer on failure"

reset_boundary
prune_status=0
SUDO_TEST_SUDO_FAIL=1 \
  "$ROOT/bin/omarchy-update-pkg-prune" --bogus >/dev/null 2>"$test_tmp/prune.err" || prune_status=$?
(( prune_status == 2 )) ||
  fail "omarchy-update-pkg-prune rejects extra arguments with exit 2" "status $prune_status: $(<"$test_tmp/prune.err")"
[[ $(<"$test_tmp/prune.err") == "Usage: omarchy-update-pkg-prune" ]] ||
  fail "omarchy-update-pkg-prune prints usage to stderr on extra arguments" "$(<"$test_tmp/prune.err")"
[[ ! -s $SUDO_TEST_LOG ]] ||
  fail "omarchy-update-pkg-prune does not invoke sudo on extra arguments" "$(<"$SUDO_TEST_LOG")"
pass "omarchy-update-pkg-prune rejects extra arguments without invoking sudo"

help_bin="$test_tmp/help-bin"
help_log="$test_tmp/help-side-effects.log"
help_runtime="$test_tmp/help-runtime"
mkdir -p "$help_bin" "$help_runtime"
for cmd in script omarchy-update-lock omarchy-update-requires-free-space omarchy-update-confirm gum pacman omarchy-pkg-drop; do
  cat >"$help_bin/$cmd" <<'STUB'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$HELP_SIDE_EFFECTS"
exit 1
STUB
  chmod +x "$help_bin/$cmd"
done

check_update_help() {
  local binary="$1"
  local expected_binary="$2"
  shift 2

  : >"$help_log"
  rm -f "$test_tmp/update.log"
  env -u OMARCHY_UPDATE_LOGGED \
    HELP_SIDE_EFFECTS="$help_log" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_SYSTEM_BIN_DIR="" \
    XDG_RUNTIME_DIR="$help_runtime" \
    PATH="$help_bin:$ROOT/bin:$PATH" \
    "$binary" "$@" </dev/null >"$test_tmp/help.out" 2>&1 ||
    fail "$expected_binary $* exits 0" "$(cat "$test_tmp/help.out")"
  awk -v bin="  $expected_binary" '
    $0 == "Usage:" { saw_usage = 1 }
    prev == "Binary:" && $0 == bin { saw_binary = 1 }
    { prev = $0 }
    END { exit !(saw_usage && saw_binary) }
  ' "$test_tmp/help.out" ||
    fail "$expected_binary $* prints its own usage" "$(cat "$test_tmp/help.out")"
  [[ ! -s $help_log && ! -e $test_tmp/update.log && ! -e $help_runtime/omarchy-update.lock ]] ||
    fail "$expected_binary $* causes no side effects" "$(cat "$help_log" 2>/dev/null || true)"
}

for flag in -h --help; do
  check_update_help "$SUDO_TEST_ROOT/bin/omarchy-update" omarchy-update "$flag"
  check_update_help "$SUDO_TEST_ROOT/bin/omarchy-update" omarchy-update -y "$flag"
  check_update_help "$ROOT/bin/omarchy-update-confirm" omarchy-update-confirm "$flag"
  check_update_help "$ROOT/bin/omarchy-update-orphan-pkgs" omarchy-update-orphan-pkgs "$flag"
  check_update_help "$ROOT/bin/omarchy-update-orphan-pkgs" omarchy-update-orphan-pkgs -y "$flag"
done

: >"$help_log"
if HELP_SIDE_EFFECTS="$help_log" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_SYSTEM_BIN_DIR="" \
  PATH="$help_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-update-confirm" -- --help </dev/null >"$test_tmp/help.out" 2>&1; then
  fail "omarchy-update-confirm -- --help stops scanning help flags at --" "$(cat "$test_tmp/help.out")"
fi
grep -q '^gum ' "$help_log" ||
  fail "omarchy-update-confirm -- --help continues to prompt" "$(cat "$help_log")"
pass "update prompt commands forward -h and --help without side effects"
