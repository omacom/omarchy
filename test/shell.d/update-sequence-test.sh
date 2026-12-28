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
if [[ ${0##*/} == "omarchy-snapshot" && -n ${SNAPSHOT_EXIT:-} ]]; then
  exit "$SNAPSHOT_EXIT"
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
    omarchy-update-analyze-logs \
    omarchy-done \
    omarchy-shell \
    omarchy-update-restart \
    omarchy-hook \
    omarchy-update-mise \
    omarchy-update-aur-pkgs:--pending \
    omarchy-update-aur-pkgs \
    omarchy-restart-browser \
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

analyzer_bin="$test_tmp/analyzer-bin"
mkdir -p "$analyzer_bin"
sed "s#/tmp/omarchy-update\.log#$test_tmp/analyze.log#" "$ROOT/bin/omarchy-update-analyze-logs" >"$analyzer_bin/omarchy-update-analyze-logs"
grep -qF "$test_tmp/analyze.log" "$analyzer_bin/omarchy-update-analyze-logs" && ! grep -qF /tmp/omarchy-update.log "$analyzer_bin/omarchy-update-analyze-logs" ||
  fail "the log check under test reads the test's log"
printf '#!/bin/bash\nexit 1\n' >"$analyzer_bin/omarchy-hw-aarch64-apple"
chmod +x "$analyzer_bin/"*
ln -s "$ROOT/bin/omarchy-i18n" "$analyzer_bin/omarchy-i18n"
analyze() { PATH="$analyzer_bin:$PATH" omarchy-update-analyze-logs "$@"; }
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

printf '%s\r\n' "(4/9) Updating Omarchy boot images..." "==> Initcpio image generation successful" >"$test_tmp/analyze.log"
[[ -z $(analyze) ]] || fail "a successful boot-image rebuild warns"
printf '%s\r\n' "omarchy-boot-rebuild: pacman install hook failed" >>"$test_tmp/analyze.log"
mkdir -p "$test_tmp/catalog/default/i18n/da"
printf 'da\n' >"$test_tmp/language"
printf '%s\n' '{' '  "update.bootImageRebuildFailed": "Localized boot warning"' '}' >"$test_tmp/catalog/default/i18n/da/cli.json"
warning=$(OMARCHY_PATH="$test_tmp/catalog" OMARCHY_LANGUAGE_FILE="$test_tmp/language" analyze)
[[ $warning == *"Localized boot warning"* ]] || fail "the failed systemd-boot rebuild does not warn in the selected language"
log_end=$(stat -c %s "$test_tmp/analyze.log")
[[ -z $(analyze "$log_end") ]] || fail "a failed systemd-boot rebuild before the update triggers a warning"
pass "the log check warns for a failed systemd-boot rebuild in the current update"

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

# Pre-update Snapper snapshot guard: exit 0 continues normally, exit 127
# (Snapper absent) skips silently, and any other non-zero exit fails closed
# unless bypassed with OMARCHY_UPDATE_FORCE=1 or confirmed on an interactive TTY.
gum_log="$test_tmp/snapshot-gum.log"
cat >"$stub_bin/gum" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$GUM_LOG"
if [[ ${1:-} == "confirm" ]]; then
  exit "${GUM_STATUS:-1}"
fi
exit 0
SH
chmod +x "$stub_bin/gum"

run_snapshot_case() {
  : >"$test_tmp/steps"
  : >"$gum_log"
  GUM_LOG="$gum_log" \
    GUM_STATUS="${GUM_STATUS:-1}" \
    SNAPSHOT_EXIT="${SNAPSHOT_EXIT:-0}" \
    OMARCHY_UPDATE_FORCE="${OMARCHY_UPDATE_FORCE:-0}" \
    STEP_LOG="$test_tmp/steps" \
    OMARCHY_UPDATE_LOGGED=1 \
    PATH="$stub_bin:$PATH" \
    "$SUDO_TEST_ROOT/bin/omarchy-update" "$@" >"$test_tmp/out" 2>"$test_tmp/err"
}

run_snapshot_tty_case() {
  : >"$test_tmp/steps"
  : >"$gum_log"
  : >"$test_tmp/tty.out"
  GUM_LOG="$gum_log" \
    GUM_STATUS="${GUM_STATUS:-1}" \
    SNAPSHOT_EXIT="${SNAPSHOT_EXIT:-1}" \
    OMARCHY_UPDATE_FORCE="${OMARCHY_UPDATE_FORCE:-0}" \
    STEP_LOG="$test_tmp/steps" \
    OMARCHY_UPDATE_LOGGED=1 \
    PATH="$stub_bin:$PATH" \
    script -qefc "$(printf '%q ' "$SUDO_TEST_ROOT/bin/omarchy-update" "$@")" "$test_tmp/tty.out" >/dev/null 2>&1
}

expected_snapshot_failed=$(OMARCHY_PATH="$SUDO_TEST_ROOT" "$SUDO_TEST_ROOT/bin/omarchy-i18n" update.snapshotFailed 1)
expected_snapshot_aborted=$(OMARCHY_PATH="$SUDO_TEST_ROOT" "$SUDO_TEST_ROOT/bin/omarchy-i18n" update.snapshotAborted "OMARCHY_UPDATE_FORCE=1")
expected_snapshot_forced=$(OMARCHY_PATH="$SUDO_TEST_ROOT" "$SUDO_TEST_ROOT/bin/omarchy-i18n" update.noSnapshotForced "OMARCHY_UPDATE_FORCE=1")
expected_snapshot_confirm=$(OMARCHY_PATH="$SUDO_TEST_ROOT" "$SUDO_TEST_ROOT/bin/omarchy-i18n" update.noSnapshotConfirm)
expected_no_snapshot=$(OMARCHY_PATH="$SUDO_TEST_ROOT" "$SUDO_TEST_ROOT/bin/omarchy-i18n" update.noSnapshot)

SNAPSHOT_EXIT=127 run_snapshot_case -y || fail "absent Snapper (exit 127) blocks the update"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "absent Snapper (exit 127) skips update steps" "$(cat "$test_tmp/order")"
[[ ! -s $test_tmp/err ]] || fail "absent Snapper (exit 127) emits unexpected stderr" "$(cat "$test_tmp/err")"
pass "absent Snapper (exit 127) skips silently and continues the update"

SNAPSHOT_EXIT=0 run_snapshot_case -y || fail "successful snapshot (exit 0) fails the update"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "successful snapshot (exit 0) skips update steps" "$(cat "$test_tmp/order")"
[[ ! -s $test_tmp/err ]] || fail "successful snapshot (exit 0) emits unexpected stderr" "$(cat "$test_tmp/err")"
pass "successful snapshot (exit 0) continues the update normally"

if SNAPSHOT_EXIT=1 run_snapshot_case -y; then
  fail "failed snapshot in unattended mode (-y) must abort non-zero"
fi
! grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "failed snapshot in unattended mode (-y) still upgraded packages"
grep -qF "$expected_snapshot_failed" "$test_tmp/err" ||
  fail "failed snapshot in unattended mode (-y) does not explain rollback risk" "$(cat "$test_tmp/err")"
grep -qF "install/config/snapper.sh" "$test_tmp/err" ||
  fail "failed snapshot in unattended mode (-y) does not point at install/config/snapper.sh" "$(cat "$test_tmp/err")"
grep -qF "OMARCHY_UPDATE_FORCE=1" "$test_tmp/err" ||
  fail "failed snapshot in unattended mode (-y) does not mention OMARCHY_UPDATE_FORCE=1" "$(cat "$test_tmp/err")"
[[ ! -s $gum_log ]] || fail "failed snapshot in unattended mode (-y) must not prompt interactively" "$(cat "$gum_log")"
pass "failed snapshot in unattended mode (-y) aborts before modifying packages"

if SNAPSHOT_EXIT=1 run_snapshot_case </dev/null; then
  fail "failed snapshot without a TTY must abort non-zero"
fi
! grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "failed snapshot without a TTY still upgraded packages"
[[ ! -s $gum_log ]] || fail "failed snapshot without a TTY must not prompt interactively" "$(cat "$gum_log")"
pass "failed snapshot without a TTY aborts before modifying packages"

# Verify non-interactive abort still triggers when omarchy-update re-execs itself
# through script(1), which allocates a fresh PTY for the inner process.
: >"$test_tmp/steps"
: >"$gum_log"
if env -u OMARCHY_UPDATE_LOGGED -u OMARCHY_UPDATE_HAS_TTY \
  GUM_LOG="$gum_log" \
  GUM_STATUS=0 \
  SNAPSHOT_EXIT=1 \
  OMARCHY_UPDATE_FORCE=0 \
  STEP_LOG="$test_tmp/steps" \
  PATH="$stub_bin:$PATH" \
  "$SUDO_TEST_ROOT/bin/omarchy-update" </dev/null >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "failed snapshot without a TTY through script(1) must abort non-zero"
fi
grep -q '^omarchy-snapshot ' "$test_tmp/steps" ||
  fail "failed snapshot without a TTY through script(1) never reached omarchy-snapshot" "$(cat "$test_tmp/steps")"
grep -qF "$expected_snapshot_aborted" "$test_tmp/out" ||
  fail "failed snapshot without a TTY through script(1) did not report snapshot abort" "$(cat "$test_tmp/out")"
! grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "failed snapshot without a TTY through script(1) still upgraded packages"
[[ ! -s $gum_log ]] || fail "failed snapshot without a TTY through script(1) must not prompt interactively" "$(cat "$gum_log")"
pass "failed snapshot without a TTY aborts even when re-execed through script(1)"

# Verify redirecting stderr in a real terminal still preserves interactive TTY
# detection across script(1), since script forwards PTY output to stdout.
: >"$test_tmp/steps"
: >"$gum_log"
: >"$test_tmp/tty.out"
if env -u OMARCHY_UPDATE_LOGGED -u OMARCHY_UPDATE_HAS_TTY \
  GUM_LOG="$gum_log" \
  GUM_STATUS=1 \
  SNAPSHOT_EXIT=1 \
  OMARCHY_UPDATE_FORCE=0 \
  STEP_LOG="$test_tmp/steps" \
  PATH="$stub_bin:$PATH" \
  script -qefc "$(printf '%q ' "$SUDO_TEST_ROOT/bin/omarchy-update") 2>$(printf '%q' "$test_tmp/outer-stderr.log")" "$test_tmp/tty.out" >/dev/null 2>&1; then
  fail "declining the interactive snapshot prompt with redirected stderr must abort non-zero"
fi
grep -q '^omarchy-snapshot ' "$test_tmp/steps" ||
  fail "interactive snapshot check with redirected stderr never reached omarchy-snapshot" "$(cat "$test_tmp/steps")"
grep -qF "confirm --default=false" "$gum_log" && grep -qF "$expected_snapshot_confirm" "$gum_log" ||
  fail "redirecting stderr in a terminal suppressed the interactive snapshot prompt" "$(cat "$gum_log")"
! grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "declining the interactive snapshot prompt with redirected stderr still upgraded packages"
pass "failed snapshot still prompts interactively when stderr is redirected in a terminal"

SNAPSHOT_EXIT=1 OMARCHY_UPDATE_FORCE=1 run_snapshot_case -y ||
  fail "OMARCHY_UPDATE_FORCE=1 does not bypass a snapshot failure"
diff <(expected_steps) <(steps_run) >"$test_tmp/order" ||
  fail "OMARCHY_UPDATE_FORCE=1 skips update steps after snapshot failure" "$(cat "$test_tmp/order")"
grep -qF "install/config/snapper.sh" "$test_tmp/err" ||
  fail "forced snapshot bypass does not point at install/config/snapper.sh" "$(cat "$test_tmp/err")"
grep -qF "$expected_snapshot_forced" "$test_tmp/err" ||
  fail "forced snapshot bypass does not warn that OMARCHY_UPDATE_FORCE=1 bypassed the failure" "$(cat "$test_tmp/err")"
pass "failed snapshot with OMARCHY_UPDATE_FORCE=1 warns and continues the update"

if SNAPSHOT_EXIT=1 GUM_STATUS=1 run_snapshot_tty_case; then
  fail "declining the interactive snapshot prompt must abort non-zero"
fi
! grep -q '^omarchy-update-system-pkgs ' "$test_tmp/steps" ||
  fail "declining the interactive snapshot prompt still upgraded packages"
grep -qF "confirm --default=false" "$gum_log" && grep -qF "$expected_snapshot_confirm" "$gum_log" ||
  fail "interactive snapshot failure does not prompt with gum confirm" "$(cat "$gum_log")"
pass "failed snapshot on an interactive TTY aborts when the user declines"

SNAPSHOT_EXIT=1 GUM_STATUS=0 run_snapshot_tty_case ||
  fail "accepting the interactive snapshot prompt should allow the update to continue"
diff <(expected_steps confirmed) <(steps_run) >"$test_tmp/order" ||
  fail "accepting the interactive snapshot prompt skips update steps" "$(cat "$test_tmp/order")"
grep -qF "confirm --default=false" "$gum_log" && grep -qF "$expected_snapshot_confirm" "$gum_log" ||
  fail "interactive snapshot acceptance did not use the expected gum confirm prompt" "$(cat "$gum_log")"
grep -qF "$expected_no_snapshot" "$test_tmp/tty.out" ||
  fail "accepting the interactive snapshot prompt does not log continuing without a snapshot" "$(cat "$test_tmp/tty.out")"
pass "failed snapshot on an interactive TTY continues when the user confirms"

rm -f "$stub_bin/gum"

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
