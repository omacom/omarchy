#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

STUB_BIN="$TMPDIR/bin"
TEST_HOME="$TMPDIR/home"
ETC_DIR="$TMPDIR/etc"
MOD_DIR="$TMPDIR/modules"
CTX_FILE="$TMPDIR/rescue-context.txt"
SYSTEMCTL_LOG="$TMPDIR/systemctl.log"
AGENT_LOG="$TMPDIR/agent.log"
DF_AVAIL_KB=209715200
DEFAULT_AGENT="claude"

mkdir -p "$STUB_BIN" "$TEST_HOME/.cache/hyprland" "$ETC_DIR" "$MOD_DIR/$(uname -r)"

cat >"$TEST_HOME/.cache/hyprland/hyprlandCrashReport1234.txt" <<'CRASH'
Hyprland received signal 11(SEGV)
Tag: v0.57.2
CRASH

cat >"$STUB_BIN/df" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-Pk" ]]; then
  printf 'Filesystem 1024-blocks Used Available Capacity Mounted on\n'
  printf '/dev/root 486539264 276824064 %s 57%% /\n' "$TEST_DF_AVAIL_KB"
else
  printf 'Filesystem Size Used Avail Use%% Mounted on\n'
  printf '/dev/root 464G 264G 200G 57%% /\n'
fi
SH

cat >"$STUB_BIN/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SYSTEMCTL_LOG"
case "${1:-}" in
  is-enabled)
    [[ ${2:-} == "greetd.service" ]] && echo "enabled" && exit 0
    exit 1
    ;;
  is-active)
    echo "active"
    exit 0
    ;;
esac
exit 0
SH

cat >"$STUB_BIN/coredumpctl" <<'SH'
#!/bin/bash
echo "Tue 2026-12-01 15:07:36 1517 1000 1000 SIGABRT none /usr/bin/Hyprland"
SH

cat >"$STUB_BIN/journalctl" <<'SH'
#!/bin/bash
echo "Dec 01 15:07:37 host systemd-coredump[1]: Process 1517 (Hyprland) terminated"
SH

cat >"$STUB_BIN/nmcli" <<'SH'
#!/bin/bash
echo "enp6s0:ethernet:connected:Wired"
SH

cat >"$STUB_BIN/kmscon" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$STUB_BIN/omarchy-default-agent" <<'SH'
#!/bin/bash
printf '%s' "$TEST_DEFAULT_AGENT"
SH

cat >"$STUB_BIN/omarchy-agent" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$AGENT_LOG"
SH

chmod +x "$STUB_BIN"/*

run_rescue() {
  PATH="$STUB_BIN:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  HOME="$TEST_HOME" \
  OMARCHY_RESCUE_CONTEXT="$CTX_FILE" \
  OMARCHY_RESCUE_MODULES_DIR="$MOD_DIR" \
  OMARCHY_RESCUE_SUDO="" \
  TEST_DF_AVAIL_KB="$DF_AVAIL_KB" \
  TEST_DEFAULT_AGENT="$DEFAULT_AGENT" \
  SYSTEMCTL_LOG="$SYSTEMCTL_LOG" \
  AGENT_LOG="$AGENT_LOG" \
    "$ROOT/bin/omarchy-system-rescue" "$@"
}

# 1. Snapshot captures disk, services, coredumps, Hyprland crash report, and journal errors
snapshot_out=$(run_rescue --snapshot)
[[ $snapshot_out == *"Omarchy TTY Rescue Console"* ]] || fail "snapshot prints header"
[[ $snapshot_out == *"hyprlandCrashReport1234.txt"* ]] || fail "snapshot prints latest crash report"
[[ -f $CTX_FILE ]] || fail "snapshot writes diagnostics file"
grep -Fq "Hyprland received signal 11(SEGV)" "$CTX_FILE" || fail "diagnostics includes Hyprland crash report"
grep -Fq "Process 1517 (Hyprland) terminated" "$CTX_FILE" || fail "diagnostics includes journal errors"
pass "omarchy-system-rescue --snapshot captures crash and system diagnostics"

# 2. Low-disk emergency (<512 MB) warns and instructs agent
DF_AVAIL_KB=102400
low_out=$(run_rescue --snapshot)
[[ $low_out == *"LOW DISK EMERGENCY"* ]] || fail "low-disk warning shown when / has <512 MB free"
run_rescue --agent >/dev/null
grep -Fq -- "--inline" "$AGENT_LOG" || fail "agent launched inline on TTY"
grep -Fq "CRITICAL: root filesystem / has <512 MB free" "$AGENT_LOG" || fail "agent prompt notes low-disk emergency"
grep -Fq "Use sudo rather than pkexec" "$AGENT_LOG" || fail "agent prompt notes sudo for VT"
grep -Fq "diagnose-crash/SKILL.md" "$AGENT_LOG" || fail "agent prompt references diagnose-crash skill"
pass "omarchy-system-rescue flags low-disk emergency and dispatches inline agent"
DF_AVAIL_KB=209715200

# 3. Kernel module mismatch warning when modules directory is missing
rm -rf "$MOD_DIR/$(uname -r)"
mismatch_out=$(run_rescue --snapshot)
[[ $mismatch_out == *"KERNEL MISMATCH"* ]] || fail "kernel mismatch warning shown when modules dir missing"
grep -Fq "boot chain / initramfs mismatch" "$CTX_FILE" || fail "diagnostics notes kernel mismatch"
pass "omarchy-system-rescue detects booted kernel vs modules mismatch"
mkdir -p "$MOD_DIR/$(uname -r)"

# 4. --agent fails cleanly when no default agent is configured
DEFAULT_AGENT=""
if run_rescue --agent >/dev/null 2>&1; then
  fail "--agent exits nonzero when no default agent is configured"
fi
pass "omarchy-system-rescue --agent rejects unset default agent cleanly"
DEFAULT_AGENT="claude"

# 5. omarchy-setup-rescue-tty refuses tty1
run_setup() {
  PATH="$STUB_BIN:$ROOT/bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_RESCUE_ETC_DIR="$ETC_DIR" \
  OMARCHY_RESCUE_SUDO="" \
  SYSTEMCTL_LOG="$SYSTEMCTL_LOG" \
    "$ROOT/bin/omarchy-setup-rescue-tty" "$@"
}

if run_setup --enable --vt tty1 >/dev/null 2>&1; then
  fail "omarchy-setup-rescue-tty refuses tty1"
fi
pass "omarchy-setup-rescue-tty refuses tty1"

# 6. Enable creates kmscon.conf, installs profile hook, and enables kmsconvt@tty6
: >"$SYSTEMCTL_LOG"
run_setup --enable --vt tty6 >/dev/null
[[ -f $ETC_DIR/kmscon/kmscon.conf ]] || fail "kmscon.conf created on enable"
[[ -f $ETC_DIR/profile.d/omarchy-rescue-tty.sh ]] || fail "profile.d hook created on enable"
grep -Fq 'XDG_VTNR:-} == "6"' "$ETC_DIR/profile.d/omarchy-rescue-tty.sh" || fail "profile.d hook checks VT 6"
grep -Fqx "enable --now kmsconvt@tty6.service" "$SYSTEMCTL_LOG" || fail "enables kmsconvt@tty6.service"
pass "omarchy-setup-rescue-tty --enable configures kmscon and profile hook"

# 7. Existing kmscon.conf is preserved on re-enable
echo "# custom user config" >"$ETC_DIR/kmscon/kmscon.conf"
run_setup --enable --vt tty6 >/dev/null
grep -Fqx "# custom user config" "$ETC_DIR/kmscon/kmscon.conf" || fail "existing kmscon.conf preserved"
pass "omarchy-setup-rescue-tty preserves existing kmscon.conf"

# 8. Disable removes profile hook and disables service while keeping kmscon.conf
: >"$SYSTEMCTL_LOG"
run_setup --disable --vt tty6 >/dev/null
[[ ! -e $ETC_DIR/profile.d/omarchy-rescue-tty.sh ]] || fail "profile.d hook removed on disable"
[[ -f $ETC_DIR/kmscon/kmscon.conf ]] || fail "kmscon.conf kept on disable"
grep -Fqx "disable --now kmsconvt@tty6.service" "$SYSTEMCTL_LOG" || fail "disables kmsconvt@tty6.service"
pass "omarchy-setup-rescue-tty --disable cleans up hook and disables service"
