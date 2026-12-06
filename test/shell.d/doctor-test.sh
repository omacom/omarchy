#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

unset DF_PERCENT SHELL_PING QS_LIST BUSCTL_REPLY BUSCTL_STATUS SYSTEMCTL_STATUS FAILED_UNITS MIGRATE_OUT MIGRATE_STATUS

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/df" <<SH
#!/bin/bash
printf 'df\n' >>"$test_tmp/probed"
if [[ \${LC_ALL:-} != "C" ]]; then
  printf 'Use%%\nvoll\n'
elif [[ \${DF_PERCENT:-12} != "none" ]]; then
  printf 'Use%%\n%s%%\n' "\${DF_PERCENT:-12}"
fi
SH

cat >"$stub_bin/omarchy-shell" <<'SH'
#!/bin/bash
exit "${SHELL_PING:-0}"
SH

cat >"$stub_bin/quickshell" <<'SH'
#!/bin/bash
if (( $# == 2 )) && [[ $1 == "list" && $2 == "-a" ]]; then
  printf '%b' "${QS_LIST:-}"
fi
SH

cat >"$stub_bin/busctl" <<'SH'
#!/bin/bash
has_auto_start=false
has_user=false
for arg in "$@"; do
  [[ $arg == "--auto-start=no" ]] && has_auto_start=true
  [[ $arg == "--user" ]] && has_user=true
done
if [[ $has_auto_start != "true" || $has_user != "true" ]]; then
  exit 1
fi
if [[ -v BUSCTL_REPLY ]]; then
  printf '%s\n' "$BUSCTL_REPLY"
else
  printf '%s\n' '{"type":"ssss","data":["quickshell","quickshell","","1.2"]}'
fi
exit "${BUSCTL_STATUS:-0}"
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
has_user=false
for arg in "$@"; do
  [[ $arg == "--user" ]] && has_user=true
done
if [[ $has_user == "true" ]]; then
  printf '%b' "${FAILED_UNITS:-}"
else
  printf 'system-only.service loaded failed failed\n'
fi
exit "${SYSTEMCTL_STATUS:-0}"
SH

cat >"$stub_bin/omarchy-version" <<'SH'
#!/bin/bash
echo stub
SH

for name in sudo pkexec; do
  cat >"$stub_bin/$name" <<SH
#!/bin/bash
printf '%s\n' "$name" >>"$test_tmp/escalated"
exit 1
SH
done

chmod +x "$stub_bin"/*

expect() {
  local description=$1 expected=$2 actual=$3
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected"$'\n'"actual:   $actual"
  pass "$description"
}

# Verify escalation stubs record their names before any doctor test runs.
"$stub_bin/sudo" || true
"$stub_bin/pkexec" || true
expect "sudo and pkexec stubs record their names in the marker file" $'sudo\npkexec' "$(<"$test_tmp/escalated")"
rm -f "$test_tmp/escalated"

new_tree() {
  fake=$(mktemp -d "$test_tmp/tree.XXXXXX")
  mkdir -p "$fake/home/.local/state/omarchy/current/theme" "$fake/run" \
    "$fake/omarchy/bin" "$fake/omarchy/migrations" "$fake/etc" "$fake/proc"
  touch "$fake/run/wayland-0.lock" "$fake/run/wayland-1" "$fake/run/wayland-1.lock"
  printf '#!/bin/bash\n' >"$fake/omarchy/bin/omarchy"
  printf '#!/bin/bash\n' >"$fake/omarchy/bin/omarchy-launch-shell"
  chmod +x "$fake/omarchy/bin/omarchy" "$fake/omarchy/bin/omarchy-launch-shell"
  printf 'export OMARCHY_PATH="%s"\n' "$fake/omarchy" >"$fake/etc/omarchy.conf"
  touch "$fake/home/.local/state/omarchy/current/theme/colors.toml"
  printf 'ristretto\n' >"$fake/home/.local/state/omarchy/current/theme.name"
  touch "$fake/home/.local/state/omarchy/current/wallpaper.png"
  ln -s "$fake/home/.local/state/omarchy/current/wallpaper.png" "$fake/home/.local/state/omarchy/current/background"
}

run_doctor() {
  local -a unset_env=(-u OMARCHY_MIGRATION_STATE) extra_env=() base_env=()
  local set_omarchy_path=true
  while (( $# > 0 )); do
    case $1 in
      --env)
        extra_env+=("$2")
        shift 2
        ;;
      --unset)
        unset_env+=(-u "$2")
        [[ $2 == "OMARCHY_PATH" ]] && set_omarchy_path=false
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        break
        ;;
    esac
  done
  base_env=(
    "HOME=$fake/home"
    "XDG_RUNTIME_DIR=$fake/run"
    "OMARCHY_DOCTOR_ROOT=$fake"
    "PATH=$stub_bin:$ROOT/bin:$PATH"
    "LC_ALL=de_DE.UTF-8"
  )
  [[ $set_omarchy_path == "true" ]] && base_env+=("OMARCHY_PATH=$fake/omarchy")
  env "${unset_env[@]}" "${base_env[@]}" "${extra_env[@]}" "$ROOT/bin/omarchy-doctor" "$@"
}

doctor() {
  local -a extra_env=()
  while (( $# > 0 )); do
    case $1 in
      --env | --unset)
        extra_env+=("$1" "$2")
        shift 2
        ;;
      *)
        break
        ;;
    esac
  done
  run_doctor "${extra_env[@]}" -- --json "$@" 2>/dev/null
}

outcome() {
  local report
  report=$(doctor "$@") || true
  jq -r '.checks[0] | "\(.result): \(.detail)"' <<<"$report"
}

hint_of() {
  local report
  report=$(doctor "$@") || true
  jq -r '.checks[0].hint' <<<"$report"
}

setup_stale_logs() {
  mkdir -p "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-id/b" "$fake/run/quickshell/by-id/c" \
    "$fake/run/quickshell/by-pid" "$fake/proc/100" "$fake/proc/300"
  touch "$fake/run/quickshell/by-id/note"
  ln -s "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-pid/100"
  ln -s "$fake/run/quickshell/by-id/b" "$fake/run/quickshell/by-pid/200"
  ln -s "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-pid/300"
}

# runtime-dir
new_tree
expect "1: healthy runtime-dir passes" "pass: 12% used" "$(outcome runtime-dir)"
expect "2: runtime-dir at 89% passes" "pass: 89% used" "$(DF_PERCENT=89 outcome runtime-dir)"
expect "3: runtime-dir at 90% fails" "fail: 90% used" "$(DF_PERCENT=90 outcome runtime-dir)"
expect "3: runtime-dir at 90% without stale logs suggests du" \
  "Find what fills it: du -xh $fake/run | sort -h | tail" "$(DF_PERCENT=90 hint_of runtime-dir)"

new_tree
mkdir -p "$fake/home/run"
expect "3a: full runtime-dir under HOME fails" "fail: 90% used" \
  "$(DF_PERCENT=90 outcome --env "XDG_RUNTIME_DIR=$fake/home/run" runtime-dir)"
expect "3a: full runtime-dir under HOME shortens HOME prefix in hint" \
  "Find what fills it: du -xh ~/run | sort -h | tail" \
  "$(DF_PERCENT=90 hint_of --env "XDG_RUNTIME_DIR=$fake/home/run" runtime-dir)"

new_tree
setup_stale_logs
expect "4: runtime-dir counts stale shell log directories" "pass: 12% used, stale shell logs: 2" "$(outcome runtime-dir)"
expect "5: full runtime-dir with stale logs fails with stale count" \
  "fail: 95% used, stale shell logs: 2" "$(DF_PERCENT=95 outcome runtime-dir)"
expect "5: full runtime-dir with stale logs suggests deleting stale dirs" \
  "Delete the stale directories in $fake/run/quickshell/by-id, or log out and back in" "$(DF_PERCENT=95 hint_of runtime-dir)"

new_tree
expect "6: unreadable df output skips runtime-dir" "skip: usage could not be read" "$(DF_PERCENT=none outcome runtime-dir)"
expect "7: missing runtime-dir fails" "fail: missing: $fake/absent" "$(outcome --env "XDG_RUNTIME_DIR=$fake/absent" runtime-dir)"
expect "7: missing runtime-dir hint tells user to log out and back in" \
  "Log out and back in" "$(hint_of --env "XDG_RUNTIME_DIR=$fake/absent" runtime-dir)"

new_tree
mkdir -p "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-pid" "$fake/proc/100"
ln -s "/nonexistent/elsewhere/a" "$fake/run/quickshell/by-pid/100"
expect "7a: live pid symlink with nonexistent target still counts by-id dir as live" \
  "pass: 12% used" "$(outcome runtime-dir)"

new_tree
mkdir -p "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-pid" "$fake/proc/self"
ln -s "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-pid/self"
expect "7b: non-numeric by-pid name is never live" \
  "pass: 12% used, stale shell logs: 1" "$(outcome runtime-dir)"

new_tree
mkdir -p "$fake/run/quickshell/by-id/a"
expect "7c: missing by-pid marks by-id dirs as stale" \
  "pass: 12% used, stale shell logs: 1" "$(outcome runtime-dir)"

new_tree
mkdir -p "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-id/b" \
  "$fake/run/quickshell/by-pid" "$fake/proc/100" "$fake/proc/200"
ln -s "$fake/run/quickshell/by-id/a" "$fake/run/quickshell/by-pid/100"
ln -s "$fake/run/quickshell/by-id/b" "$fake/run/quickshell/by-pid/200"
expect "7d: two distinct live pids keep both by-id dirs live" \
  "pass: 12% used" "$(outcome runtime-dir)"

# shell
new_tree
rm "$fake/run/wayland-1"
expect "8: shell skips when no wayland socket exists" "skip: no desktop session" "$(outcome shell)"

new_tree
expect "9: shell fails when ping exits non-zero" "fail: not answering" "$(SHELL_PING=1 outcome shell)"
expect "9: shell failure hint suggests restarting shell" "Run: omarchy restart shell" "$(SHELL_PING=1 hint_of shell)"
touch "$fake/run/omarchy-tiny"
expect "9a: shell skips under Tiny instead of failing" "skip: Tiny runs without it" "$(SHELL_PING=1 outcome shell)"
rm "$fake/run/omarchy-tiny"

qs_instance() {
  local pid=$1 config_path=$2 display=$3
  printf 'Instance inst-%s:\n  Process ID: %s\n  Shell ID: 2ccd0973d86f3fbc931cfeefa353cba9\n  Config path: %s\n  Display connection: %s\n  Launch time: 2026-11-30 18:58:01 (running for 1 hours, 32 minutes, 41 seconds)\n' \
    "$pid" "$pid" "$config_path" "$display"
}

qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 102 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
)
expect "10: two shell instances on one display fail" "fail: 2 instances on one display" \
  "$(QS_LIST=$qs_list outcome shell)"
expect "10: duplicate shell instances hint suggests restarting shell" "Run: omarchy restart shell" \
  "$(QS_LIST=$qs_list hint_of shell)"

new_tree
mkdir -p "$fake/other/bin"
printf '#!/bin/bash\n' >"$fake/other/bin/omarchy-launch-shell"
chmod +x "$fake/other/bin/omarchy-launch-shell"
qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 102 "$fake/other/shell/shell.qml" "wayland/wayland-1"
)
expect "10a: two shell instances from different Omarchy trees on one display fail" "fail: 2 instances on one display" \
  "$(QS_LIST=$qs_list outcome shell)"
expect "10a: duplicate shell instances across trees hint suggests restarting shell" "Run: omarchy restart shell" \
  "$(QS_LIST=$qs_list hint_of shell)"

new_tree
mkdir -p "$fake/proc/4242"
printf 'HOME=/x\0OMARCHY_PATH=%s\0' "$fake/gone" >"$fake/proc/4242/environ"
qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 4242 "$fake/gone/shell/shell.qml" "wayland/wayland-1"
)
expect "10b: deleted tree shell matched by OMARCHY_PATH in proc environ counts" "fail: 2 instances on one display" \
  "$(QS_LIST=$qs_list outcome shell)"

printf 'HOME=/x\0OMARCHY_PATH=%s\0' "$fake/gone-too" >"$fake/proc/4242/environ"
expect "10c: OMARCHY_PATH prefix in proc environ does not match deleted tree" "pass: answering" \
  "$(QS_LIST=$qs_list outcome shell)"

new_tree
qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 102 "$fake/home/.config/quickshell/shell.qml" "wayland/wayland-1"
)
expect "10d: non-Omarchy quickshell config path is not counted" "pass: answering" \
  "$(QS_LIST=$qs_list outcome shell)"

new_tree
mkdir -p "$fake/mine/shell"
qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 102 "$fake/mine/shell/shell.qml" "wayland/wayland-1"
)
expect "10e: directory ending in /shell/shell.qml without launcher or environ is not counted" "pass: answering" \
  "$(QS_LIST=$qs_list outcome shell)"

new_tree
mkdir -p "$fake/my tree/bin"
printf '#!/bin/bash\n' >"$fake/my tree/bin/omarchy-launch-shell"
chmod +x "$fake/my tree/bin/omarchy-launch-shell"
qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 102 "$fake/my tree/shell/shell.qml" "wayland/wayland-1"
)
expect "10f: Omarchy tree path containing spaces is counted" "fail: 2 instances on one display" \
  "$(QS_LIST=$qs_list outcome shell)"

new_tree
qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 102 "$fake/omarchy/shell/shell.qml" "wayland/wayland-2"
)
expect "11: two shell instances on different displays pass" "pass: answering" \
  "$(QS_LIST=$qs_list outcome shell)"

qs_list=$(
  qs_instance 101 "$fake/omarchy/shell/shell.qml" "wayland/wayland-2"
  qs_instance 102 "$fake/omarchy/shell/shell.qml" "wayland/wayland-1"
  qs_instance 103 "$fake/omarchy/shell/shell.qml" "wayland/wayland-2"
)
expect "11a: non-adjacent duplicate display instances fail" "fail: 2 instances on one display" \
  "$(QS_LIST=$qs_list outcome shell)"

expect "12: empty quickshell list passes when ping answers" "pass: answering" "$(outcome shell)"

new_tree
rm "$fake/run/wayland-1"
python3 -c 'import socket,sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' "$fake/run/wayland-1"
expect "12a: shell passes with a real Unix wayland socket" "pass: answering" "$(outcome shell)"

# notifications
new_tree
rm "$fake/run/wayland-1"
expect "13: notifications skips when no wayland socket exists" "skip: no desktop session" "$(outcome notifications)"

new_tree
expect "14: notifications fails when busctl exits non-zero" "fail: no notification server answers" "$(BUSCTL_STATUS=1 outcome notifications)"
expect "14: notifications failure hint suggests restarting shell" "Run: omarchy restart shell" "$(BUSCTL_STATUS=1 hint_of notifications)"
touch "$fake/run/omarchy-tiny"
expect "14a: notifications skips under Tiny instead of failing" "skip: Tiny runs without it" "$(BUSCTL_STATUS=1 outcome notifications)"
rm "$fake/run/omarchy-tiny"
expect "15: notifications fails on empty data array" "fail: no notification server answers" "$(BUSCTL_REPLY='{"type":"ssss","data":[]}' outcome notifications)"
expect "15a: notifications fails on trailing garbage after JSON" "fail: no notification server answers" \
  "$(BUSCTL_REPLY='{"type":"ssss","data":["quickshell"]} garbage' outcome notifications)"
expect "15b: notifications fails on non-string data[0]" "fail: no notification server answers" \
  "$(BUSCTL_REPLY='{"type":"ssss","data":[7]}' outcome notifications)"
expect "16: notifications passes with --user and --auto-start=no" "pass: served by quickshell" "$(outcome notifications)"

# user-services
new_tree
expect "17: healthy user-services passes and passes --user" "pass: none failed" "$(outcome user-services)"

available_locales=$(locale -a 2>/dev/null || true)
sort_locale=de_DE.UTF-8
if grep -qxF 'en_US.utf8' <<<"$available_locales"; then
  sort_locale=en_US.utf8
elif grep -qxF 'de_DE.utf8' <<<"$available_locales"; then
  sort_locale=de_DE.utf8
fi

failed_units=$'alpha.service loaded failed failed A\n\nZeta.service loaded failed failed Z\nalpha.service loaded failed failed A\n'
expect "18: user-services deduplicates and sorts failed units in C locale" \
  "fail: failed: Zeta.service alpha.service" \
  "$(FAILED_UNITS=$failed_units outcome --env "LC_ALL=$sort_locale" user-services)"
expect "18: user-services hint inspects first sorted unit" \
  "Inspect: systemctl --user status Zeta.service" \
  "$(FAILED_UNITS=$failed_units hint_of --env "LC_ALL=$sort_locale" user-services)"
expect "19: user-services skips when systemctl exits non-zero" "skip: systemd did not answer" "$(SYSTEMCTL_STATUS=1 outcome user-services)"

# migrations
new_tree
expect "20: migrations passes when none are pending" "pass: none pending" "$(outcome migrations)"

touch "$fake/omarchy/migrations/1.sh" "$fake/omarchy/migrations/2.sh"
mkdir -p "$fake/home/.local/state/omarchy/migrations"
touch "$fake/home/.local/state/omarchy/migrations/1.sh"
expect "21: migrations fails with 1 pending when one marker exists" "fail: 1 pending" "$(outcome migrations)"
expect "21: migrations hint suggests omarchy migrate" "Run: omarchy migrate" "$(hint_of migrations)"

rm "$fake/home/.local/state/omarchy/migrations/1.sh"
expect "22: migrations fails with 2 pending when no markers exist" "fail: 2 pending" "$(outcome migrations)"

migrate_stub_bin="$test_tmp/migrate-bin"
mkdir -p "$migrate_stub_bin"
cat >"$migrate_stub_bin/omarchy-migrate" <<'SH'
#!/bin/bash
printf '%b' "${MIGRATE_OUT:-}"
exit "${MIGRATE_STATUS:-0}"
SH
chmod +x "$migrate_stub_bin/omarchy-migrate"

new_tree
migrate_path="$migrate_stub_bin:$stub_bin:$ROOT/bin:$PATH"
expect "22a: migrations skips when omarchy-migrate times out" "skip: omarchy-migrate did not answer" \
  "$(MIGRATE_STATUS=124 outcome --env "PATH=$migrate_path" migrations)"
expect "22b: migrations skips when omarchy-migrate fails to launch" "skip: omarchy-migrate did not answer" \
  "$(MIGRATE_STATUS=127 outcome --env "PATH=$migrate_path" migrations)"
expect "22c: migrations skips on timeout even with partial output" "skip: omarchy-migrate did not answer" \
  "$(MIGRATE_OUT='1.sh\n' MIGRATE_STATUS=124 outcome --env "PATH=$migrate_path" migrations)"
expect "22d: migrations skips when omarchy-migrate exits 0 with no output" "skip: omarchy-migrate did not answer" \
  "$(MIGRATE_STATUS=0 outcome --env "PATH=$migrate_path" migrations)"

# restarts
new_tree
expect "23: restarts passes when no marker files exist" "pass: none pending" "$(outcome restarts)"

touch "$fake/home/.local/state/omarchy/reboot-required"
expect "24: restarts fails when reboot-required exists" "fail: reboot required" "$(outcome restarts)"
expect "24: reboot-required hint suggests reboot" "Reboot: omarchy system reboot" "$(hint_of restarts)"

new_tree
touch "$fake/home/.local/state/omarchy/restart-bluetooth-required" \
  "$fake/home/.local/state/omarchy/restart-walker-required" \
  "$fake/home/.local/state/omarchy/restart--required"
mkdir -p "$fake/home/.local/state/omarchy/restart-dir-required"
expect "25: restarts lists regular service markers and ignores empty name and directories" \
  "fail: restart required: bluetooth walker" "$(outcome restarts)"
expect "25: service restarts hint suggests services-only restart" \
  "Run: omarchy update restart --services-only" "$(hint_of restarts)"

new_tree
touch "$fake/home/.local/state/omarchy/restart--required"
expect "25a: empty service restart name alone passes" "pass: none pending" "$(outcome restarts)"

new_tree
touch "$fake/home/.local/state/omarchy/reboot-required" \
  "$fake/home/.local/state/omarchy/restart-bluetooth-required" \
  "$fake/home/.local/state/omarchy/restart-walker-required" \
  "$fake/home/.local/state/omarchy/restart--required"
mkdir -p "$fake/home/.local/state/omarchy/restart-dir-required"
expect "26: restarts reports both reboot and services together" \
  "fail: reboot required; restart required: bluetooth walker" "$(outcome restarts)"
expect "26: combined reboot and service restarts hint suggests reboot" \
  "Reboot: omarchy system reboot" "$(hint_of restarts)"

# omarchy-path
new_tree
expect "27: healthy dev-linked omarchy-path passes" "pass: $fake/omarchy (dev link)" "$(outcome omarchy-path)"
expect "28: unset OMARCHY_PATH fails" "fail: OMARCHY_PATH is not set" "$(outcome --unset OMARCHY_PATH omarchy-path)"
expect "28: unset OMARCHY_PATH hint tells user to log out and back in" "Log out and back in" "$(hint_of --unset OMARCHY_PATH omarchy-path)"
expect "28a: empty OMARCHY_PATH fails" "fail: OMARCHY_PATH is not set" "$(outcome --env "OMARCHY_PATH=" omarchy-path)"

rm "$fake/omarchy/bin/omarchy"
expect "29: missing bin/omarchy fails" "fail: no Omarchy at $fake/omarchy" "$(outcome omarchy-path)"
expect "29: missing bin/omarchy hint tells user to fix omarchy.conf" \
  "Fix OMARCHY_PATH in /etc/omarchy.conf, then reboot" "$(hint_of omarchy-path)"

printf '#!/bin/bash\n' >"$fake/omarchy/bin/omarchy"
chmod -x "$fake/omarchy/bin/omarchy"
expect "29a: non-executable bin/omarchy fails" "fail: no Omarchy at $fake/omarchy" "$(outcome omarchy-path)"

rm "$fake/omarchy/bin/omarchy"
mkdir -p "$fake/omarchy/bin/omarchy"
expect "29b: directory bin/omarchy fails" "fail: no Omarchy at $fake/omarchy" "$(outcome omarchy-path)"

new_tree
rm "$fake/etc/omarchy.conf"
expect "30: missing omarchy.conf defaults to /usr/share/omarchy and fails on mismatch" \
  "fail: session uses $fake/omarchy, /etc/omarchy.conf says /usr/share/omarchy" "$(outcome omarchy-path)"
expect "30: mismatch hint suggests rebooting to configured path" \
  "Reboot to use /usr/share/omarchy" "$(hint_of omarchy-path)"

new_tree
ln -s "$fake/omarchy" "$fake/link"
printf 'export OMARCHY_PATH="%s"\n' "$fake/link" >"$fake/etc/omarchy.conf"
expect "31: omarchy.conf symlink pointing to OMARCHY_PATH matches" \
  "pass: $fake/omarchy (dev link)" "$(outcome omarchy-path)"

new_tree
mkdir -p "$fake/home/omarchy/bin"
cp "$fake/omarchy/bin/omarchy" "$fake/home/omarchy/bin/omarchy"
printf 'export OMARCHY_PATH="%s"\n' "$fake/home/omarchy" >"$fake/etc/omarchy.conf"
expect "32: OMARCHY_PATH under HOME shortens to ~/" \
  "pass: ~/omarchy (dev link)" "$(outcome --env "OMARCHY_PATH=$fake/home/omarchy" omarchy-path)"

new_tree
mkdir -p "$fake/home2/omarchy/bin"
cp "$fake/omarchy/bin/omarchy" "$fake/home2/omarchy/bin/omarchy"
printf 'export OMARCHY_PATH="%s"\n' "$fake/home2/omarchy" >"$fake/etc/omarchy.conf"
expect "32a: sibling path starting with HOME prefix is not shortened" \
  "pass: $fake/home2/omarchy (dev link)" "$(outcome --env "OMARCHY_PATH=$fake/home2/omarchy" omarchy-path)"

if [[ -f /usr/share/omarchy/bin/omarchy && -x /usr/share/omarchy/bin/omarchy ]]; then
  new_tree
  rm "$fake/etc/omarchy.conf"
  expect "32b: default /usr/share/omarchy passes without dev link suffix" \
    "pass: /usr/share/omarchy" "$(outcome --env "OMARCHY_PATH=/usr/share/omarchy" omarchy-path)"
else
  skip "32b: /usr/share/omarchy/bin/omarchy not installed on this machine"
fi

# theme
new_tree
expect "33: healthy theme passes with theme.name" "pass: ristretto" "$(outcome theme)"

rm "$fake/home/.local/state/omarchy/current/theme.name"
expect "34: missing theme.name passes as set" "pass: set" "$(outcome theme)"

printf 'ristretto\nsecond\n' >"$fake/home/.local/state/omarchy/current/theme.name"
expect "34a: multi-line theme.name reads first line only" "pass: ristretto" "$(outcome theme)"

printf '\nsecond\n' >"$fake/home/.local/state/omarchy/current/theme.name"
expect "34b: empty first line in theme.name passes as set" "pass: set" "$(outcome theme)"

new_tree
rm "$fake/home/.local/state/omarchy/current/theme/colors.toml"
touch "$fake/home/.local/state/omarchy/current/theme/.keep"
expect "34c: dotfile-only theme directory counts as non-empty" "pass: ristretto" "$(outcome theme)"

new_tree
mkdir -p "$fake/theme-target"
touch "$fake/theme-target/colors.toml"
rm -rf "$fake/home/.local/state/omarchy/current/theme"
ln -s "$fake/theme-target" "$fake/home/.local/state/omarchy/current/theme"
expect "34d: symlinked theme directory is read through symlink" "pass: ristretto" "$(outcome theme)"

new_tree
rm "$fake/home/.local/state/omarchy/current/theme/colors.toml"
expect "35: empty theme directory fails" "fail: no current theme" "$(outcome theme)"
expect "35: empty theme directory hint includes literal <name>" \
  "Run: omarchy theme set <name> (names: omarchy theme list)" "$(hint_of theme)"

rmdir "$fake/home/.local/state/omarchy/current/theme"
expect "36: missing theme directory fails" "fail: no current theme" "$(outcome theme)"

new_tree
rm "$fake/home/.local/state/omarchy/current/wallpaper.png"
expect "37: broken background symlink fails" "fail: background is missing" "$(outcome theme)"
expect "37: missing background hint suggests next bg" "Run: omarchy theme bg next" "$(hint_of theme)"

# whole command
new_tree
status=0
run_doctor >/dev/null 2>&1 || status=$?
expect "38: healthy full run exits 0" "0" "$status"

touch "$fake/home/.local/state/omarchy/reboot-required"
status=0
run_doctor >/dev/null 2>&1 || status=$?
expect "39: run with a failure exits 1" "1" "$status"

new_tree
rm -f "$test_tmp/probed"
usage_line="Usage: omarchy-doctor [--json] [--list] [check...]"

for bad_arg in "nonsense" "" " "; do
  status=0
  run_doctor -- "$bad_arg" >/dev/null 2>&1 || status=$?
  expect "40: invalid argument '$bad_arg' exits 2" "2" "$status"
done

check_bad_combo() {
  local label=$1
  shift
  local out_file="$test_tmp/out" err_file="$test_tmp/err" status=0 err_first
  run_doctor -- "$@" >"$out_file" 2>"$err_file" || status=$?
  expect "40: $label exits 2" "2" "$status"
  expect "40: $label writes nothing to stdout" "" "$(<"$out_file")"
  err_first=$(grep -v '^[^:]*bash: warning: setlocale:' "$err_file" | head -n 1 || true)
  expect "40: $label prints usage on stderr" "$usage_line" "$err_first"
}

check_bad_combo "--list nonsense" --list nonsense
check_bad_combo "nonsense --list" nonsense --list
check_bad_combo "--json nonsense" --json nonsense

out_file="$test_tmp/out"
status=0
run_doctor -- --help nonsense >"$out_file" 2>/dev/null || status=$?
expect "40: --help nonsense exits 0" "0" "$status"
expect "40: --help nonsense prints usage on stdout" "$usage_line" "$(head -n 1 "$out_file")"

status=0
run_doctor -- nonsense --help >/dev/null 2>&1 || status=$?
expect "40: nonsense --help exits 2" "2" "$status"

expect "40: invalid runs and --help run no checks" "absent" "$([[ -e $test_tmp/probed ]] && echo present || echo absent)"
run_doctor runtime-dir >/dev/null 2>&1
expect "40: runtime-dir run creates the df probe marker" "present" "$([[ -e $test_tmp/probed ]] && echo present || echo absent)"

new_tree
list_out=$(run_doctor --list 2>/dev/null)
expect "41: --list prints 8 lines" "8" "$(wc -l <<<"$list_out")"
expect "41: --list ids match CHECKS order" \
  "runtime-dir shell notifications user-services migrations restarts omarchy-path theme" \
  "$(awk '{print $1}' <<<"$list_out" | paste -sd' ' -)"
list_combo=$(run_doctor --json --list theme 2>/dev/null)
expect "41: --json --list theme prints the same 8 lines" "$list_out" "$list_combo"

dup_out=$(doctor theme theme)
expect "42: duplicate check id runs once" "1" "$(jq -r '.checks | length' <<<"$dup_out")"
order_out=$(doctor theme runtime-dir)
expect "42: selected checks run in CHECKS order" "runtime-dir theme" "$(jq -r '.checks | map(.id) | join(" ")' <<<"$order_out")"

full_json=$(doctor)
expect "43: --json stdout is one line" "1" "$(wc -l <<<"$full_json")"
expect "43: --json top-level keys are exact" "checks omarchy version" "$(jq -r 'keys | join(" ")' <<<"$full_json")"
expect "43: --json version is 1" "1" "$(jq -r '.version' <<<"$full_json")"
expect "43: --json omarchy is stub" "stub" "$(jq -r '.omarchy' <<<"$full_json")"
expect "43: --json check ids equal CHECKS in order" \
  "runtime-dir shell notifications user-services migrations restarts omarchy-path theme" \
  "$(jq -r '.checks | map(.id) | join(" ")' <<<"$full_json")"
expect "43: --json every check has exact four keys" \
  "detail hint id result" \
  "$(jq -r '[.checks[] | keys | join(" ")] | unique | join(",")' <<<"$full_json")"
expect "43: --json every passing check has empty hint" \
  "true" \
  "$(jq -r '[.checks[] | .hint == ""] | all' <<<"$full_json")"

new_tree
touch "$fake/omarchy/migrations/1.sh" "$fake/omarchy/migrations/2.sh"
run_doctor migrations >"$test_tmp/text.out" 2>/dev/null || true
if diff_out=$(diff -u - "$test_tmp/text.out" <<'TXT'
Omarchy doctor

  ✗ migrations    2 pending
      Run: omarchy migrate

0 passed, 1 failed, 0 skipped
TXT
); then
  pass "44: text output of failed migrations matches exact six lines"
else
  fail "44: text output of failed migrations matches exact six lines" "$diff_out"
fi

new_tree
rm "$fake/run/wayland-1"
skip_text=$(run_doctor shell 2>/dev/null)
if grep -qxF '  – shell         skipped: no desktop session' <<<"$skip_text"; then
  pass "45: text output of skipped shell contains expected line"
else
  fail "45: text output of skipped shell contains expected line" "$skip_text"
fi

router_status=0
router_out=$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy" doctor --list 2>/dev/null) || router_status=$?
expect "46: router omarchy doctor --list exits 0" "0" "$router_status"
expect "46: router omarchy doctor --list prints 8 lines" "8" "$(wc -l <<<"$router_out")"

new_tree
setup_stale_logs
touch "$fake/home/.local/state/omarchy/reboot-required" \
  "$fake/home/.local/state/omarchy/restart-bluetooth-required" \
  "$fake/home/.local/state/omarchy/restart-walker-required" \
  "$fake/home/.local/state/omarchy/restart--required"
mkdir -p "$fake/home/.local/state/omarchy/restart-dir-required"
before_tree=$(find "$fake" -printf '%p %y %s %T@ %l\n' | LC_ALL=C sort)
run_doctor >/dev/null 2>&1 || true
after_tree=$(find "$fake" -printf '%p %y %s %T@ %l\n' | LC_ALL=C sort)
expect "47: full doctor run leaves fake tree completely unchanged" "$before_tree" "$after_tree"

expect "48: doctor never invoked sudo or pkexec" "absent" "$([[ -e $test_tmp/escalated ]] && echo present || echo absent)"
