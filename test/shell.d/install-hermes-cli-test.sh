#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
unset HERMES_HOME

if (( EUID == 0 )); then
  skip "running as root, where omarchy-install-hermes-cli --now refuses to run"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
package="$test_tmp/package"
seed="$test_tmp/seed"
args_log="$test_tmp/install-args"
mkdir -p "$stub_bin" "$package/resources" "$seed"

cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ ${1:-} == "hermes-desktop" ]]
SH

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
echo "unexpected omarchy-pkg-add $*" >&2
exit 1
SH

for stub in systemctl systemd-run mise; do
  printf '#!/bin/bash\nexit 0\n' >"$stub_bin/$stub"
done
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/omarchy-hw-aarch64"

printf '.hermes/\n.hermes-bootstrap-complete\napps/desktop/release/\n' >"$seed/.gitignore"
HOME="$test_tmp" git -C "$seed" init -q -b main
HOME="$test_tmp" git -C "$seed" add .
HOME="$test_tmp" git -C "$seed" -c user.name=Test -c user.email=test@example.invalid commit -qm release

release_commit=$(git -C "$seed" rev-parse HEAD)
printf '{"branch":"main","commit":"%s"}\n' "$release_commit" >"$package/resources/install-stamp.json"
printf '#!/bin/bash\n' >"$package/Hermes"
chmod +x "$package/Hermes"
touch "$package/resources/app.asar" "$package/chrome-sandbox"

# Redirect the command's package paths to the fixture.
installer="$test_tmp/omarchy-install-hermes-cli"
sed \
  -e "s#/usr/share/hermes-desktop#$package#g" \
  -e "s#/opt/hermes-desktop#$package#g" \
  "$ROOT/bin/omarchy-install-hermes-cli" >"$installer"
chmod +x "$stub_bin/"* "$installer"

write_install_sh() {
  local skip_option=$1

  cat >"$package/install.sh" <<SH
#!/bin/bash
set -e
printf '%s\n' "\$@" >"\$TEST_INSTALL_ARGS"
stage=""
while (( \$# > 0 )); do
  case "\$1" in
    --dir) runtime=\$2; shift ;;
    --commit) commit=\$2; shift ;;
    --stage) stage=\$2; shift ;;
    --branch|--hermes-home) shift ;;
    --skip-setup$skip_option) ;;
    *) echo "Unknown option: \$1" >&2; exit 1 ;;
  esac
  shift
done
case "\$stage" in
  "")
    git clone -q "\$TEST_SEED" "\$runtime"
    git -C "\$runtime" checkout -q --detach "\$commit"
    mkdir -p "\$runtime/.hermes/bin"
    printf '#!/bin/bash\necho "[-q QUERY, --query QUERY] [--tui]"\n' >"\$runtime/.hermes/bin/hermes"
    chmod +x "\$runtime/.hermes/bin/hermes"
    touch "\$runtime/.hermes-bootstrap-complete"
    ;;
  products) ;;
esac
command="\$HOME/.local/bin/hermes"
mkdir -p "\$HOME/.local/bin"
if [[ ! -e \$command ]]; then
  printf '#!/bin/sh\nexec %s/.hermes/bin/hermes "\$@"\n' "\$runtime" >"\$command"
  chmod +x "\$command"
fi
SH
}

run_installer() {
  local home=$1 output
  mkdir -p "$home/.local/bin"
  : >"$args_log"
  output=$(HOME="$home" PATH="$stub_bin:$home/.local/bin:$PATH" TEST_SEED="$seed" TEST_INSTALL_ARGS="$args_log" \
    "$installer" --now 2>&1) || fail "omarchy-install-hermes-cli --now succeeds" "$output"
  HOME="$home" PATH="$stub_bin:$home/.local/bin:$PATH" "$installer" --check ||
    fail "omarchy-install-hermes-cli --check succeeds after setup"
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
