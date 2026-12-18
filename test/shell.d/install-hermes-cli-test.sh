#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
unset HERMES_HOME

if (( EUID == 0 )); then
  skip "running as root, where omarchy-install-hermes-cli --now refuses to run; skipping"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
pkg_share="$test_tmp/pkg-share"
pkg_opt="$test_tmp/pkg-opt"
args_log="$test_tmp/install-args"
release_commit="0123456789abcdef0123456789abcdef01234567"
mkdir -p "$stub_bin" "$pkg_share" "$pkg_opt/resources"

touch "$pkg_share/runtime.patch"
printf '#!/bin/bash\nexit 0\n' >"$pkg_opt/Hermes"
chmod +x "$pkg_opt/Hermes"
touch "$pkg_opt/chrome-sandbox" "$pkg_opt/resources/app.asar"
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$pkg_opt/resources/install-stamp.json"

cat >"$stub_bin/git" <<'SH'
#!/bin/bash
[[ ${1:-} == "-C" ]] || exit 1
shift 2

case "${1:-}" in
  rev-parse)
    case "${2:-}" in
      HEAD) echo "$TEST_RELEASE_COMMIT" ;;
      --verify) echo "$TEST_RELEASE_COMMIT" ;;
      --is-shallow-repository) echo "false" ;;
      *) exit 1 ;;
    esac
    ;;
  switch|apply|status) exit 0 ;;
  *) exit 1 ;;
esac
SH

cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ ${1:-} == "hermes-desktop" ]]
SH

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
echo "unexpected omarchy-pkg-add $*" >&2
exit 1
SH

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub_bin/systemd-run" <<'SH'
#!/bin/bash
exit 0
SH

chmod +x "$stub_bin"/*

# The packaged installer and app live at fixed paths; run a copy rewritten to
# read fixtures there.
installer="$test_tmp/omarchy-install-hermes-cli"
sed \
  -e "s|/usr/share/hermes-desktop|$pkg_share|g" \
  -e "s|/opt/hermes-desktop|$pkg_opt|g" \
  "$ROOT/bin/omarchy-install-hermes-cli" >"$installer"
chmod +x "$installer"
grep -qF -- "$pkg_share/install.sh" "$installer" && ! grep -qF /usr/share/hermes-desktop "$installer" ||
  fail "installer copy reads packaged Hermes files from the fixture"

write_install_sh() {
  local supports_skip=$1
  local skip_branch=""

  if [[ $supports_skip == "true" ]]; then
    skip_branch="    --skip-computer-use) ;;"
  fi

  cat >"$pkg_share/install.sh" <<SH
#!/bin/bash
set -euo pipefail
printf '%s\n' "\$@" >"\$TEST_INSTALL_ARGS"

dir=""
hermes_home=""
while (( \$# > 0 )); do
  case \$1 in
    --skip-setup|--force-commit) ;;
$skip_branch
    --branch|--commit) shift ;;
    --dir) dir=\$2; shift ;;
    --hermes-home) hermes_home=\$2; shift ;;
    *)
      echo "Unknown option: \$1" >&2
      exit 1
      ;;
  esac
  shift
done

mkdir -p "\$dir/venv/bin" "\$HOME/.local/bin"
touch "\$dir/.hermes-bootstrap-complete"

cat >"\$dir/venv/bin/hermes" <<'HERMES'
#!/bin/bash
case \${1:-} in
  --version) echo "hermes 0.0.0" ;;
  chat) printf '  --tui\n  --query PROMPT\n' ;;
  *) exit 0 ;;
esac
HERMES
chmod +x "\$dir/venv/bin/hermes"

printf '#!/bin/bash\nexit 0\n' >"\$dir/venv/bin/python"
chmod +x "\$dir/venv/bin/python"

cat >"\$HOME/.local/bin/hermes" <<WRAPPER
#!/bin/bash
# Hermes home: \$hermes_home/
exec "\$dir/venv/bin/hermes" "\\\$@"
WRAPPER
chmod +x "\$HOME/.local/bin/hermes"
SH
  chmod +x "$pkg_share/install.sh"
}

fresh_home() {
  rm -rf "$test_tmp/home"
  mkdir -p "$test_tmp/home"
  export HOME="$test_tmp/home"
}

run_installer() {
  : >"$args_log"
  PATH="$HOME/.local/bin:$stub_bin:$ROOT/bin:$PATH" \
    TEST_RELEASE_COMMIT="$release_commit" \
    TEST_INSTALL_ARGS="$args_log" \
    "$installer" --now >/dev/null
}

# Packaged installers that advertise --skip-computer-use receive it during
# initial runtime setup so cua-driver is not left holding $HERMES_HOME open or
# mutating unrelated agent configs.
write_install_sh true
fresh_home
run_installer
grep -qx -- '--skip-computer-use' "$args_log" ||
  fail "omarchy-install-hermes-cli passes --skip-computer-use when install.sh supports it" "$(cat "$args_log")"
pass "omarchy-install-hermes-cli passes --skip-computer-use when install.sh supports it"

# Older packaged installers that predate --skip-computer-use do not receive the
# flag and still succeed.
write_install_sh false
fresh_home
run_installer
! grep -qx -- '--skip-computer-use' "$args_log" ||
  fail "omarchy-install-hermes-cli omits --skip-computer-use for older install.sh scripts" "$(cat "$args_log")"
pass "omarchy-install-hermes-cli omits --skip-computer-use for older install.sh scripts"
