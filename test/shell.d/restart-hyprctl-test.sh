#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

log="$test_tmp/hyprctl.log"
pacman_lock="$test_tmp/db.lck"
mkdir -p "$test_tmp/bin" "$test_tmp/empty-runtime" "$test_tmp/empty-proc"
cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "-j" && $2 == "instances" ]]; then
  printf '%s\n' "${HYPRCTL_INSTANCES:-[]}"
  exit "${HYPRCTL_EXIT:-0}"
fi
printf '%s\n' "$*" >>"$HYPRCTL_LOG"
echo ok
exit "${HYPRCTL_EXIT:-0}"
SH
chmod +x "$test_tmp/bin/hyprctl"

reload() {
  : >"$log"
  env -u OMARCHY_RELOAD_SKIP_REPLACED \
    OMARCHY_PACMAN_LOCK="$pacman_lock" \
    XDG_RUNTIME_DIR="$test_tmp/empty-runtime" \
    OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$test_tmp/empty-proc" \
    OMARCHY_HYPRLAND_RELOAD_GUARD_STATE_DIR="$test_tmp/reload-guard" \
    PATH="$test_tmp/bin:$ROOT/bin:$PATH" HYPRCTL_LOG="$log" "$@" "$ROOT/bin/omarchy-restart-hyprctl"
}

reload env HYPRLAND_INSTANCE_SIGNATURE=abc_1_1
[[ $(<"$log") == "reload" ]] || fail "reloads the session's own instance" "$(<"$log")"
pass "reloads the session's own instance"

reload env -u HYPRLAND_INSTANCE_SIGNATURE
[[ $(<"$log") == "--instance 0 reload" ]] || fail "reaches Hyprland outside the session" "$(<"$log")"
pass "reaches the running Hyprland outside the session"

touch "$pacman_lock"
reload env HYPRLAND_INSTANCE_SIGNATURE=abc_1_1
[[ $(<"$log") == "reload" ]] || fail "reloads during an unrelated package transaction" "$(<"$log")"
pass "reloads during an unrelated package transaction"

# A settings transaction pauses auto-reload, which an explicit reload bypasses.
mkdir -p "$test_tmp/reload-guard"
printf '%s\tfalse\tfalse\n' "$test_tmp/empty-runtime" >"$test_tmp/reload-guard/abc_1_1"
for signature in abc_1_1 ""; do
  reload env HYPRLAND_INSTANCE_SIGNATURE="$signature"
  [[ ! -s $log ]] || fail "does not bypass a paused package transaction" "$(<"$log")"
done
pass "defers session and outside-session reloads while a transaction is paused"
# If pacman aborted before PostTransaction, its lock is gone even though the
# pause marker remains; manual reloads should still apply settings.
rm -f "$pacman_lock"
reload env HYPRLAND_INSTANCE_SIGNATURE=abc_1_1
[[ $(<"$log") == "reload" ]] || fail "reloads when a stale pause marker remains after pacman exited" "$(<"$log")"
pass "reloads when a stale pause marker remains after pacman exited"
rm -rf "$test_tmp/reload-guard"
reload env HYPRLAND_INSTANCE_SIGNATURE=abc_1_1
[[ $(<"$log") == "reload" ]] || fail "reloads again after the transaction resumes" "$(<"$log")"
pass "reloads again after the transaction resumes"

# Migrations save config from outside the session, sometimes with no Hyprland running.
reload env -u HYPRLAND_INSTANCE_SIGNATURE HYPRCTL_EXIT=1 || fail "no running Hyprland does not fail the caller"
pass "no running Hyprland does not fail the caller"

# Set up replaced-binary and intact-binary fixtures.
proc_root="$test_tmp/proc"
runtime_dir="$test_tmp/runtime"
sig_old="deadbeef_1000_1"
sig_new="cafebabe_2000_2"
mkdir -p "$proc_root/4101" "$proc_root/4202" "$runtime_dir/hypr/$sig_old" "$runtime_dir/hypr/$sig_new"
ln -s "/usr/bin/Hyprland (deleted)" "$proc_root/4101/exe"
ln -s "/usr/bin/Hyprland" "$proc_root/4202/exe"
printf "4101\nwayland-1\n" >"$runtime_dir/hypr/$sig_old/hyprland.lock"
printf "4202\nwayland-2\n" >"$runtime_dir/hypr/$sig_new/hyprland.lock"

# Ordinary callers (monitor recovery, clamshell, toggles) still reload even when
# Hyprland was replaced, so a deferred reboot never breaks display recovery.
reload env XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$proc_root" HYPRLAND_INSTANCE_SIGNATURE="$sig_old"
[[ $(<"$log") == "reload" ]] || fail "ordinary callers still reload on a replaced binary" "$(<"$log")"
pass "ordinary callers still reload on a replaced binary"

# Opt-in callers still reload an intact session and when the lock is unreadable.
reload env OMARCHY_RELOAD_SKIP_REPLACED=1 XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$proc_root" HYPRLAND_INSTANCE_SIGNATURE="$sig_new"
[[ $(<"$log") == "reload" ]] || fail "opt-in reloads an intact session" "$(<"$log")"
pass "opt-in reloads an intact session"

reload env OMARCHY_RELOAD_SKIP_REPLACED=1 HYPRLAND_INSTANCE_SIGNATURE=abc_1_1
[[ $(<"$log") == "reload" ]] || fail "opt-in reloads when the lock is unreadable" "$(<"$log")"
pass "opt-in reloads when the lock is unreadable"

# Opt-in callers (omarchy-theme-refresh during migrations) skip reloading a
# replaced Hyprland binary so omarchy-hyprland-reload-guard stays in effect.
reload env OMARCHY_RELOAD_SKIP_REPLACED=1 XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$proc_root" HYPRLAND_INSTANCE_SIGNATURE="$sig_old"
[[ ! -s $log ]] || fail "skips reload when the session Hyprland binary was replaced" "$(<"$log")"
pass "skips reload when the session Hyprland binary was replaced"

# Outside the session, hyprctl -j instances supplies both PID and instance signature.
# Use two-instance fixtures in both orders so instance 0 selection is pinned.
reload env -u HYPRLAND_INSTANCE_SIGNATURE OMARCHY_RELOAD_SKIP_REPLACED=1 \
  OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$proc_root" \
  HYPRCTL_INSTANCES="[{\"instance\":\"$sig_old\",\"pid\":4101},{\"instance\":\"$sig_new\",\"pid\":4202}]"
[[ ! -s $log ]] || fail "skips reload outside the session when the first instance binary was replaced" "$(<"$log")"
pass "skips reload outside the session when the first instance binary was replaced"

# When the first instance is intact (even if a later instance was replaced), reload that exact signature.
reload env -u HYPRLAND_INSTANCE_SIGNATURE OMARCHY_RELOAD_SKIP_REPLACED=1 \
  OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$proc_root" \
  HYPRCTL_INSTANCES="[{\"instance\":\"$sig_new\",\"pid\":4202},{\"instance\":\"$sig_old\",\"pid\":4101}]"
[[ $(<"$log") == "--instance $sig_new reload" ]] || fail "reloads the first inspected signature when its binary is intact" "$(<"$log")"
pass "reloads the first inspected signature when its binary is intact"

# When outside-session discovery yields no live instance, skip rather than reloading an uninspected --instance 0.
reload env -u HYPRLAND_INSTANCE_SIGNATURE OMARCHY_RELOAD_SKIP_REPLACED=1 \
  OMARCHY_RESTART_HYPRCTL_PROC_ROOT="$proc_root" \
  HYPRCTL_INSTANCES="[]"
[[ ! -s $log ]] || fail "skips reload outside the session when discovery returns no instances" "$(<"$log")"
pass "skips reload outside the session when discovery returns no instances"

# omarchy-theme-refresh opts into skipping replaced-compositor reloads.
refresh_home="$test_tmp/refresh-home"
refresh_log="$test_tmp/theme-set.log"
mkdir -p "$refresh_home/.local/state/omarchy/current"
printf "tokyo-night\n" >"$refresh_home/.local/state/omarchy/current/theme.name"
cat >"$test_tmp/bin/omarchy-theme-set" <<'SH'
#!/bin/bash
printf 'wait=%s skip_bg=%s skip_replaced=%s theme=%s\n' \
  "${OMARCHY_THEME_WAIT:-}" "${OMARCHY_THEME_SKIP_BACKGROUND:-}" "${OMARCHY_RELOAD_SKIP_REPLACED:-}" "$1" >"$THEME_SET_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-theme-set"
HOME="$refresh_home" PATH="$test_tmp/bin:$PATH" THEME_SET_LOG="$refresh_log" "$ROOT/bin/omarchy-theme-refresh"
[[ $(<"$refresh_log") == "wait=1 skip_bg=1 skip_replaced=1 theme=tokyo-night" ]] ||
  fail "omarchy-theme-refresh opts into skipping replaced-compositor reloads" "$(<"$refresh_log")"
pass "omarchy-theme-refresh opts into skipping replaced-compositor reloads"
