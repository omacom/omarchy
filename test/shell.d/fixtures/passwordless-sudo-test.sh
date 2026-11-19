#!/bin/bash

# Exercise complete production functions with private paths and harmless
# command stand-ins. Never install sudo policy on the host.
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export TEST_GRANT_ROOT=$test_tmp
mkdir -p "$test_tmp/bin" "$test_tmp/etc/sudoers.d" "$test_tmp/run/lock" "$test_tmp/var/lib"
cat >"$test_tmp/bin/mock" <<'STUB'
#!/bin/bash
set -euo pipefail
name=${0##*/}
printf '%s %s\n' "$name" "$*" >>"$TEST_GRANT_ROOT/commands"
case "$name" in
  stat)
    path=${@: -1}
    owner=0
    mode=$(/usr/bin/stat -Lc '%a' -- "$path")
    [[ $path != /tmp ]] || mode=755
    [[ $path != "${TEST_BAD_PATH:-}" ]] || owner=1000
    case $2 in
      '%u') echo "$owner" ;;
      '%a') echo "$mode" ;;
      '%u %a') echo "$owner $mode" ;;
      *) exec /usr/bin/stat "$@" ;;
    esac
    ;;
  chown) exit 0 ;;
  install)
    args=()
    while (($#)); do
      case $1 in -o|-g) shift 2 ;; *) args+=("$1"); shift ;; esac
    done
    exec /usr/bin/install "${args[@]}"
    ;;
  rm)
    [[ ${TEST_DELETE_FAIL:-0} != 1 ]] || exit 1
    exec /usr/bin/rm "$@"
    ;;
  mv)
    [[ ${TEST_PUBLISH_FAIL:-0} != 1 ]] || exit 1
    /usr/bin/mv "$@"
    [[ ${TEST_CANCEL_ENABLE:-0} != 1 ]] || kill -TERM "$PPID"
    ;;
  omarchy-shell) ;;
  id) echo "${TEST_GROUPS:-audituser wheel}" ;;
  getent) printf '%s:x:1000:1000:Test:/nonexistent:/bin/bash\n' "${TEST_ACCOUNT:-audituser}" ;;
  sudo)
    if [[ ${1:-} == -n && ${2:-} == -l ]]; then
      [[ ${TEST_POLICY_FAILURE:-0} != 1 ]] || exit 1
      if (( $# == 3 )) && [[ -n ${TEST_UNFILTERED_POLICY:-} ]]; then
        printf '%s\n' "$TEST_UNFILTERED_POLICY"
        exit 0
      fi
      default_policy='    Options: authenticate'
      [[ ${TEST_STATUS:-3} == 3 ]] || default_policy='    Options: !authenticate'
      printf '%s\n' "${TEST_POLICY:-$default_policy}"
      exit 0
    fi
    if [[ ${1:-} == -n ]]; then shift; fi
    if [[ ${1:-} == -kn ]]; then shift; fi
    if [[ ${1:-} == -- ]]; then shift; fi
    [[ ${2:-} != __status ]] || exit "${TEST_STATUS:-3}"
    [[ ${2:-} != __enable || ${TEST_ENABLE_FAIL:-0} != 1 ]] || exit 1
    ;;
  gum) exit "${TEST_CONFIRM_STATUS:-1}" ;;
  *) exit 99 ;;
esac
STUB
chmod +x "$test_tmp/bin/mock"
for name in stat chown install rm mv id getent sudo gum omarchy-shell; do
  ln -s mock "$test_tmp/bin/$name"
done

python3 - "$ROOT" "$test_tmp" <<'PY'
from pathlib import Path
import sys
root, temp = map(Path, sys.argv[1:])
for name in ('omarchy-sudo-passwordless', 'omarchy-security-functions'):
    text = (root/'bin'/name).read_text()
    for path in ('/etc/', '/var/lib', '/run/'):
        text = text.replace(path, str(temp) + path)
    text = text.replace('((EUID == 0))', '((${TEST_EUID:-1} == 0))')
    for command in ('stat', 'chown', 'install', 'rm', 'mv', 'id -nG', 'getent', 'sudo', 'gum', 'omarchy-shell'):
        text = text.replace('/usr/bin/' + command, str(temp/'bin'/command))
    (temp/name).write_text(text)
    (temp/name).chmod(0o755)
PY
library="$test_tmp/functions.sh"
{
  printf 'source %q\n' "$test_tmp/omarchy-security-functions"
  awk '/^set -euo pipefail$/ { functions=1 } /^case "\$\{1:-\}" in$/ { exit } functions { print }' "$test_tmp/omarchy-sudo-passwordless"
} >"$library"
: >"$test_tmp/commands"

# New subshell per case prevents one test's overrides and readonly constants
# from affecting the next. External commands log enough to verify ordering.
assert_status() {
  local expected=$1 actual=0
  shift
  "$@" || actual=$?
  (( actual == expected )) || fail "expected status $expected, got $actual from $*"
}
reset_grant() {
  rm -f "$test_tmp"/etc/sudoers.d/*
  : >"$test_tmp/commands"
}
