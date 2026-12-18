#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
unset HERMES_HOME

if (( EUID == 0 )); then
  skip "running as root, where omarchy-install-hermes-cli --now refuses to run"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
pkg_share="$test_tmp/pkg-share"
pkg_opt="$test_tmp/pkg-opt"
args_log="$test_tmp/install-args"
mkdir -p "$stub_bin" "$pkg_share" "$pkg_opt/resources"

touch "$pkg_share/runtime.patch"
printf '{"branch":"main","commit":"0123456789abcdef0123456789abcdef01234567"}\n' >"$pkg_opt/resources/install-stamp.json"

cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ ${1:-} == "hermes-desktop" ]]
SH

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
echo "unexpected omarchy-pkg-add $*" >&2
exit 1
SH

chmod +x "$stub_bin"/*

# Redirect the command's package paths to the fixture.
installer="$test_tmp/omarchy-install-hermes-cli"
sed \
  -e "s|/usr/share/hermes-desktop|$pkg_share|g" \
  -e "s|/opt/hermes-desktop|$pkg_opt|g" \
  "$ROOT/bin/omarchy-install-hermes-cli" >"$installer"

write_install_sh() {
  local skip_option=$1

  # Stop after accepting the arguments. Runtime and app setup do not affect this check.
  cat >"$pkg_share/install.sh" <<SH
#!/bin/bash
printf '%s\n' "\$@" >"\$TEST_INSTALL_ARGS"
while (( \$# > 0 )); do
  case \$1 in
    --skip-setup|--force-commit$skip_option) shift ;;
    --branch|--commit|--dir|--hermes-home) shift 2 ;;
    *) echo "Unknown option: \$1" >&2; exit 1 ;;
  esac
done
exit 42
SH
}

run_installer() {
  local home=$1 status=0
  mkdir "$home"
  : >"$args_log"
  HOME="$home" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_INSTALL_ARGS="$args_log" \
    bash "$installer" --now >"$test_tmp/output" 2>&1 || status=$?
  (( status == 42 )) || fail "Hermes installer reached the end of option parsing" "$(cat "$test_tmp/output")"
}

write_install_sh '|--skip-computer-use'
run_installer "$test_tmp/home-current"
grep -qxF -- '--skip-computer-use' "$args_log" ||
  fail "omarchy-install-hermes-cli passes --skip-computer-use when install.sh supports it" "$(cat "$args_log")"
pass "omarchy-install-hermes-cli passes --skip-computer-use when install.sh supports it"

write_install_sh ''
run_installer "$test_tmp/home-older"
! grep -qxF -- '--skip-computer-use' "$args_log" ||
  fail "omarchy-install-hermes-cli omits --skip-computer-use for older install.sh scripts" "$(cat "$args_log")"
pass "omarchy-install-hermes-cli omits --skip-computer-use for older install.sh scripts"
