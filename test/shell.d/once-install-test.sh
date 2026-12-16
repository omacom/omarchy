#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf -- "$test_dir"' EXIT
stub_bin="$test_dir/bin"
mkdir -p "$stub_bin" "$test_dir/home"

cat >"$stub_bin/omarchy-pkg-add" <<'STUB'
#!/bin/bash
exit "$OMARCHY_TEST_PACKAGE_STATUS"
STUB
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
case $1 in
  systemctl)
    touch "$OMARCHY_TEST_DIR/service-called"
    exit "$OMARCHY_TEST_SERVICE_STATUS"
    ;;
  once) touch "$OMARCHY_TEST_DIR/once-called" ;;
  *) exit 99 ;;
esac
STUB
chmod +x "$stub_bin/omarchy-pkg-add" "$stub_bin/sudo"

run_once_install() {
  rm -f "$test_dir/service-called" "$test_dir/once-called"
  status=0
  HOME="$test_dir/home" PATH="$stub_bin:$PATH" OMARCHY_TEST_DIR="$test_dir" \
    OMARCHY_TEST_PACKAGE_STATUS="$1" OMARCHY_TEST_SERVICE_STATUS="$2" \
    bash "$ROOT/bin/omarchy-install-service-once" >"$test_dir/output" 2>&1 || status=$?
}

run_once_install 17 0
[[ $status == 17 && ! -e $test_dir/service-called && ! -e $test_dir/once-called ]] ||
  fail "ONCE install reports package failure before enabling the service or launching the TUI" "$(<"$test_dir/output")"
pass "ONCE install stops after package failure"

run_once_install 0 23
[[ $status == 23 && -e $test_dir/service-called && ! -e $test_dir/once-called ]] ||
  fail "ONCE install reports service failure before launching the TUI" "$(<"$test_dir/output")"
pass "ONCE install stops after service failure"

run_once_install 0 0
[[ $status == 0 && -e $test_dir/service-called && -e $test_dir/once-called ]] ||
  fail "ONCE install enables the service and launches the TUI on success" "$(<"$test_dir/output")"
pass "ONCE install launches the TUI after successful setup"
