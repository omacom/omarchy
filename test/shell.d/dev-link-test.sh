#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
log_file="$test_tmp/dev.log"
conf_file="$test_tmp/omarchy.conf"
sudoers_file="$test_tmp/omarchy-dev-path"
mkdir -p "$stub_bin" "$test_tmp/home"

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

printf 'sudo' >>"$OMARCHY_DEV_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$OMARCHY_DEV_TEST_LOG"
done
printf '\n' >>"$OMARCHY_DEV_TEST_LOG"

case "$1" in
  tee)
    cat >"$OMARCHY_DEV_TEST_CONF"
    ;;
  install)
    # The staged file is the second-to-last argument.
    cp "${@: -2:1}" "$OMARCHY_DEV_TEST_SUDOERS"
    ;;
esac
SH
chmod +x "$stub_bin/sudo"

cat >"$stub_bin/gum" <<'SH'
#!/bin/bash

printf 'gum' >>"$OMARCHY_DEV_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$OMARCHY_DEV_TEST_LOG"
done
printf '\n' >>"$OMARCHY_DEV_TEST_LOG"
SH
chmod +x "$stub_bin/gum"

cat >"$stub_bin/omarchy-system" <<'SH'
#!/bin/bash
[[ $1 == "reboot" ]] || exit 2

printf 'reboot\n' >>"$OMARCHY_DEV_TEST_LOG"
SH
chmod +x "$stub_bin/omarchy-system"

run_dev() {
  local command="$1"
  shift

  HOME="$test_tmp/home" \
    OMARCHY_DEV_TEST_LOG="$log_file" \
    OMARCHY_DEV_TEST_CONF="$conf_file" \
    OMARCHY_DEV_TEST_SUDOERS="$sudoers_file" \
    PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-dev-$command" "$@"
}

make_checkout() {
  local checkout="$test_tmp/$1"

  mkdir -p "$checkout/bin" "$checkout/default" "$checkout/shell"
  printf '%s' "$checkout"
}

checkout=$(make_checkout checkout)

: >"$log_file"
: >"$sudoers_file"
run_dev link "$checkout" --no-reboot >"$test_tmp/link.out"

[[ $(<"$conf_file") == "export OMARCHY_PATH=\"$checkout\"" ]] ||
  fail "dev link points OMARCHY_PATH at the checkout" "$(<"$conf_file")"
pass "dev link points OMARCHY_PATH at the checkout"

# sudo reads secure_path, not the caller's PATH, so the checkout has to come
# first there too or `sudo omarchy-*` runs the packaged copy.
[[ $(<"$sudoers_file") == "Defaults secure_path=\"$checkout/bin:/usr/local/sbin:/usr/local/bin:/usr/bin\"" ]] ||
  fail "dev link prepends the checkout to sudo's secure_path" "$(<"$sudoers_file")"
pass "dev link prepends the checkout to sudo's secure_path"

grep -Eq $'^sudo\tinstall\t-Dm440\t-o\troot\t-g\troot\t[^\t]+\t/etc/sudoers\\.d/omarchy-dev-path$' "$log_file" ||
  fail "dev link installs the drop-in root-owned and read-only" "$(cat "$log_file")"
pass "dev link installs the drop-in root-owned and read-only"

visudo -cf "$sudoers_file" >/dev/null ||
  fail "dev link writes a sudoers drop-in sudo can parse" "$(<"$sudoers_file")"
pass "dev link writes a sudoers drop-in sudo can parse"

grep -F "sudo now resolves omarchy-* from $checkout/bin" "$test_tmp/link.out" >/dev/null ||
  fail "dev link reports the sudo change" "$(cat "$test_tmp/link.out")"
pass "dev link reports the sudo change"

if grep -Eq '^(gum|reboot)' "$log_file"; then
  fail "dev link --no-reboot skips the reboot prompt" "$(cat "$log_file")"
fi
pass "dev link --no-reboot skips the reboot prompt"

# A path sudoers would have to escape, not one the shell alone handles.
quoted_checkout=$(make_checkout 'check "out"')

: >"$log_file"
: >"$sudoers_file"
run_dev link "$quoted_checkout" --no-reboot >/dev/null

visudo -cf "$sudoers_file" >/dev/null ||
  fail "dev link escapes a checkout path for sudoers" "$(<"$sudoers_file")"
pass "dev link escapes a checkout path for sudoers"

: >"$log_file"
if run_dev link "$test_tmp/missing" --no-reboot >/dev/null 2>"$test_tmp/missing.err"; then
  fail "dev link rejects a path that does not exist"
fi
grep -F "Error: path does not exist: $test_tmp/missing" "$test_tmp/missing.err" >/dev/null ||
  fail "dev link explains a path that does not exist" "$(cat "$test_tmp/missing.err")"
if grep -q 'sudo' "$log_file"; then
  fail "dev link touches nothing when the path does not exist" "$(cat "$log_file")"
fi
pass "dev link rejects a path that does not exist"

: >"$log_file"
run_dev unlink --no-reboot

grep -Fx $'sudo\ttee\t/etc/omarchy.conf' "$log_file" >/dev/null ||
  fail "dev unlink writes the package path without rebooting" "$(cat "$log_file")"
[[ $(<"$conf_file") == 'export OMARCHY_PATH="/usr/share/omarchy"' ]] ||
  fail "dev unlink writes the package path guard" "$(<"$conf_file")"

# Left behind, it keeps sudo running a checkout nothing else points at.
grep -Fx $'sudo\trm\t-f\t/etc/sudoers.d/omarchy-dev-path' "$log_file" >/dev/null ||
  fail "dev unlink drops the sudo secure_path drop-in" "$(cat "$log_file")"
pass "dev unlink drops the sudo secure_path drop-in"

if grep -Eq '^(gum|reboot)' "$log_file"; then
  fail "dev unlink --no-reboot skips the reboot prompt" "$(cat "$log_file")"
fi
pass "dev unlink --no-reboot skips the reboot prompt"

: >"$log_file"
run_dev unlink

grep -Fx $'gum\tconfirm\tReboot now to activate?' "$log_file" >/dev/null ||
  fail "interactive dev unlink still prompts for reboot" "$(cat "$log_file")"
grep -Fx 'reboot' "$log_file" >/dev/null ||
  fail "interactive dev unlink still reboots after confirmation" "$(cat "$log_file")"
pass "interactive dev unlink keeps its reboot prompt"

if run_dev unlink --invalid >"$test_tmp/invalid.out" 2>"$test_tmp/invalid.err"; then
  fail "dev unlink rejects unknown arguments"
fi
grep -F 'Usage: omarchy dev unlink [--no-reboot]' "$test_tmp/invalid.err" >/dev/null ||
  fail "dev unlink explains valid arguments" "$(cat "$test_tmp/invalid.err")"
pass "dev unlink rejects unknown arguments"

if command -v go >/dev/null; then
  go_checkout=$(make_checkout go-checkout)
  mkdir -p "$go_checkout/cmd/omarchy-sample"
  cat >"$go_checkout/cmd/omarchy-sample/go.mod" <<'GOMOD'
module omarchy-sample

go 1.27
GOMOD
  cat >"$go_checkout/cmd/omarchy-sample/main.go" <<'GO'
package main

import "fmt"

func main() { fmt.Println("sample-core-ok") }
GO

  printf '#!/bin/bash\nexec omarchy-sample-core "$@"\n' >"$go_checkout/bin/omarchy-sample-wrapper"
  chmod +x "$go_checkout/bin/omarchy-sample-wrapper"

  run_dev link "$go_checkout" --no-reboot >/dev/null
  [[ -x $go_checkout/bin/omarchy-sample-core && $(PATH="$go_checkout/bin:$PATH" "$go_checkout/bin/omarchy-sample-wrapper") == "sample-core-ok" ]] ||
    fail "dev link builds cmd/*/go.mod cores into bin/<name>-core"
  pass "dev link builds cmd/*/go.mod cores into bin/<name>-core"

  printf 'package main\nfunc main() { broken( }\n' >"$go_checkout/cmd/omarchy-sample/main.go"
  empty_sysbin="$test_tmp/empty-sysbin"
  mkdir -p "$empty_sysbin"
  : >"$log_file"
  if OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$empty_sysbin" run_dev link "$go_checkout" --no-reboot >/dev/null 2>"$test_tmp/go-fail-no-pkg.err"; then
    fail "dev link fails when building a Go core fails and no packaged binary exists"
  fi
  [[ -x $go_checkout/bin/omarchy-sample-core && $(PATH="$go_checkout/bin:$PATH" "$go_checkout/bin/omarchy-sample-wrapper") == "sample-core-ok" ]] ||
    fail "failed relink preserves existing working bin/<name>-core"
  grep -F "couldn't build omarchy-sample-core" "$test_tmp/go-fail-no-pkg.err" >/dev/null ||
    fail "dev link explains missing packaged Go core on build failure" "$(cat "$test_tmp/go-fail-no-pkg.err")"
  if grep -q 'sudo' "$log_file"; then
    fail "dev link does not write /etc/omarchy.conf when a Go core fails without a packaged fallback" "$(cat "$log_file")"
  fi
  pass "dev link fails without breaking an existing Go core or writing config"

  pkg_sysbin="$test_tmp/pkg-sysbin"
  mkdir -p "$pkg_sysbin"
  printf '#!/bin/sh\necho packaged\n' >"$pkg_sysbin/omarchy-sample-core"
  chmod +x "$pkg_sysbin/omarchy-sample-core"
  : >"$log_file"
  PATH="$pkg_sysbin:$PATH" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$pkg_sysbin" \
    run_dev link "$go_checkout" --no-reboot >/dev/null 2>"$test_tmp/go-fail-pkg.err"
  [[ ! -e $go_checkout/bin/omarchy-sample-core ]] ||
    fail "dev link removes a stale bin/<name>-core when falling back to packaged binary"
  grep -F "Falling back to $pkg_sysbin/omarchy-sample-core" "$test_tmp/go-fail-pkg.err" >/dev/null ||
    fail "dev link warns when falling back to a packaged Go core" "$(cat "$test_tmp/go-fail-pkg.err")"
  grep -Fx $'sudo\ttee\t/etc/omarchy.conf' "$log_file" >/dev/null ||
    fail "dev link proceeds to write /etc/omarchy.conf when a packaged Go core fallback exists" "$(cat "$log_file")"
  [[ $(PATH="$go_checkout/bin:$pkg_sysbin:$PATH" "$go_checkout/bin/omarchy-sample-wrapper") == "packaged" ]] ||
    fail "checkout wrapper runs packaged fallback Go core on PATH"
  pass "dev link warns, removes stale Go core, and falls back to packaged core on PATH"

  # Verify omarchy-update-dev rebuilds cmd/*/go.mod cores after fast-forwarding.
  git_remote="$test_tmp/update-remote.git"
  git_clone="$test_tmp/update-checkout"
  git init --bare -q "$git_remote"
  git clone -q "$git_remote" "$git_clone"
  mkdir -p "$git_clone/bin" "$git_clone/cmd/omarchy-sample"
  cat >"$git_clone/cmd/omarchy-sample/go.mod" <<'GOMOD'
module omarchy-sample

go 1.27
GOMOD
  cat >"$git_clone/cmd/omarchy-sample/main.go" <<'GO'
package main

import "fmt"

func main() { fmt.Println("v1") }
GO
  git -C "$git_clone" -c user.name=Test -c user.email=test@example.com add .
  git -C "$git_clone" -c user.name=Test -c user.email=test@example.com commit -q -m "v1"
  git -C "$git_clone" push -q -u origin HEAD

  git_peer="$test_tmp/update-peer"
  git clone -q "$git_remote" "$git_peer"
  cat >"$git_peer/cmd/omarchy-sample/main.go" <<'GO'
package main

import "fmt"

func main() { fmt.Println("v2") }
GO
  git -C "$git_peer" -c user.name=Test -c user.email=test@example.com commit -q -am "v2"
  git -C "$git_peer" push -q origin HEAD

  OMARCHY_PATH="$git_clone" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null
  [[ -x $git_clone/bin/omarchy-sample-core && $("$git_clone/bin/omarchy-sample-core") == "v2" ]] ||
    fail "update-dev rebuilds cmd/*/go.mod cores after fast-forwarding"
  pass "update-dev rebuilds cmd/*/go.mod cores after fast-forwarding"
else
  skip "go not installed; skipping Go core dev-link tests"
fi
