#!/bin/bash

set -euo pipefail

# shellcheck source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-update-aur-pkgs"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
printf 'pacman COLUMNS=%s %s\n' "${COLUMNS:-unset}" "$*" >>"$TEST_LOG"
case "$*" in
  -Qem)
    (( ${TEST_QEM_RC:-0} == 0 )) || exit "$TEST_QEM_RC"
    [[ -z ${TEST_QEM_OUT:-} ]] || printf '%s\n' "$TEST_QEM_OUT"
    exit 0
    ;;
  -Qmi)
    [[ -z ${TEST_QMI_ERR:-} ]] || printf '%s\n' "$TEST_QMI_ERR" >&2
    [[ -z ${TEST_QMI_OUT:-} ]] || printf '%s\n' "$TEST_QMI_OUT"
    exit "${TEST_QMI_RC:-0}"
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$stub_bin/omarchy-pkg-aur-accessible" <<'SH'
#!/bin/bash
printf 'omarchy-pkg-aur-accessible\n' >>"$TEST_LOG"
exit "${TEST_AUR_ACCESSIBLE_RC:-0}"
SH

cat >"$stub_bin/yay" <<'SH'
#!/bin/bash
printf 'yay %s\n' "$*" >>"$TEST_LOG"
exit "${TEST_YAY_RC:-0}"
SH

chmod +x "$stub_bin/"*

run_aur_update() {
  : >"$test_tmp/log"
  TEST_LOG="$test_tmp/log" \
    OMARCHY_PATH="$ROOT" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$@" "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

stanza() {
  local name=$1 packager=$2 reason=$3 validated=$4
  printf 'Name            : %s\nVersion         : 1.0.0-1\nPackager        : %s\nInstall Reason  : %s\nValidated By    : %s\n\n' \
    "$name" "$packager" "$reason" "$validated"
}

# 1. Signed repository package absent from sync DBs is skipped without touching AUR.
qmi_signed=$(stanza "repo-kernel" "Unknown Packager" "Explicitly installed" "Signature")
run_aur_update env TEST_QEM_OUT="repo-kernel 1.0.0-1" TEST_QMI_OUT="$qmi_signed" ||
  fail "repo-validated foreign package run exits 0" "$(<"$test_tmp/err")"
if grep -Fq "yay " "$test_tmp/log"; then
  fail "repo-validated foreign package must not invoke yay" "$(<"$test_tmp/log")"
fi
if grep -Fq "omarchy-pkg-aur-accessible" "$test_tmp/log"; then
  fail "repo-validated foreign package must not probe AUR" "$(<"$test_tmp/log")"
fi
grep -Fq "repo-kernel" "$test_tmp/out" ||
  fail "skipped repo-origin foreign package is reported" "$(<"$test_tmp/out")"
pass "signed former-repository foreign package is skipped without invoking yay"

# 2. Checksum-validated and distro-packaged foreign packages are also skipped.
qmi_distro=$({ stanza "repo-hash" "Unknown Packager" "Explicitly installed" "SHA-256 Sum"; stanza "omarchy-local" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "None"; stanza "arch-local" "Christian Hesse <eworm@archlinux.org>" "Explicitly installed" "None"; stanza "alarm-local" "Arch Linux ARM Build System <builder+n1@archlinuxarm.org>" "Explicitly installed" "None"; })
run_aur_update env TEST_QEM_OUT="repo-hash 1.0.0-1" TEST_QMI_OUT="$qmi_distro" ||
  fail "checksum and distro-packaged foreign packages exit 0" "$(<"$test_tmp/err")"
if grep -Fq "yay " "$test_tmp/log"; then
  fail "checksum and distro-packaged foreign packages must not invoke yay" "$(<"$test_tmp/log")"
fi
for pkg in repo-hash omarchy-local arch-local alarm-local; do
  grep -Fq "$pkg" "$test_tmp/out" || fail "notice includes $pkg" "$(<"$test_tmp/out")"
done
pass "checksum-validated and distro-packaged foreign packages are skipped"

# 3. Mix of repo-origin (explicit + dependency) and locally built AUR package ignores repo-origin ones.
qmi_mixed=$({ stanza "repo-kernel" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "Signature"; stanza "repo-dep" "Omarchy <pkgs@omarchy.org>" "Installed as a dependency for another package" "Signature"; stanza "local-app" "Unknown Packager" "Explicitly installed" "None"; })
run_aur_update env TEST_QEM_OUT="local-app 1.0.0-1" TEST_QMI_OUT="$qmi_mixed" ||
  fail "mixed foreign packages run exits 0" "$(<"$test_tmp/err")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs,repo-kernel,repo-dep" "$test_tmp/log" ||
  fail "yay ignores repo-origin explicit and dependency foreign packages" "$(<"$test_tmp/log")"
grep -Fq "repo-kernel" "$test_tmp/out" ||
  fail "mixed run reports skipped repo-kernel" "$(<"$test_tmp/out")"
grep -Fq "repo-dep" "$test_tmp/out" ||
  fail "mixed run reports skipped repo-dep" "$(<"$test_tmp/out")"
pass "mixed foreign packages update locally built AUR packages while ignoring repo-origin ones"

# 4. Pure locally built AUR package runs yay with default ignore list and no skip notice.
qmi_local=$(stanza "local-app" "Unknown Packager" "Explicitly installed" "None")
run_aur_update env TEST_QEM_OUT="local-app 1.0.0-1" TEST_QMI_OUT="$qmi_local" ||
  fail "pure local AUR package run exits 0" "$(<"$test_tmp/err")"
grep -Fxq "yay -Sua --noconfirm --cleanafter --ignore gcc14,gcc14-libs" "$test_tmp/log" ||
  fail "pure local AUR package keeps default ignore list" "$(<"$test_tmp/log")"
if grep -Fq "Skipping" "$test_tmp/out"; then
  fail "pure local AUR package must not print skip notice" "$(<"$test_tmp/out")"
fi
pass "locally built AUR packages keep default yay upgrade behavior"

# 5. Zero foreign packages exits 0 without probing AUR or calling yay.
run_aur_update env TEST_QEM_RC=1 TEST_QMI_RC=1 ||
  fail "empty foreign package list exits 0" "$(<"$test_tmp/err")"
if grep -Fq "yay " "$test_tmp/log" || grep -Fq "omarchy-pkg-aur-accessible" "$test_tmp/log"; then
  fail "empty foreign package list must not call yay or probe AUR" "$(<"$test_tmp/log")"
fi
pass "empty foreign package list exits cleanly"

# 6. Real pacman query failure surfaces stderr and exits non-zero.
if run_aur_update env TEST_QMI_RC=1 TEST_QMI_ERR="error: failed to initialize alpm library"; then
  fail "pacman query failure must exit non-zero"
fi
grep -Fq "failed to initialize alpm library" "$test_tmp/err" ||
  fail "pacman query error is preserved on stderr" "$(<"$test_tmp/err")"
if grep -Fq "yay " "$test_tmp/log"; then
  fail "pacman query failure must not call yay" "$(<"$test_tmp/log")"
fi
pass "pacman query error fails without invoking yay"

# 7. Incomplete stanza missing Validated By fails closed and skips yay.
qmi_missing_val=$(printf 'Name            : partial-pkg\nPackager        : Unknown Packager\nInstall Reason  : Explicitly installed\n\n')
run_aur_update env TEST_QEM_OUT="partial-pkg 1.0.0-1" TEST_QMI_OUT="$qmi_missing_val" ||
  fail "stanza missing Validated By exits 0" "$(<"$test_tmp/err")"
if grep -Fq "yay " "$test_tmp/log"; then
  fail "stanza missing Validated By must not invoke yay" "$(<"$test_tmp/log")"
fi
pass "incomplete package metadata fails closed"

# 8. Only a local dependency alongside a repo-origin explicit package does not trigger yay.
qmi_dep_only=$({ stanza "repo-kernel" "Omarchy <pkgs@omarchy.org>" "Explicitly installed" "Signature"; stanza "local-dep" "Unknown Packager" "Installed as a dependency for another package" "None"; })
run_aur_update env TEST_QEM_OUT="repo-kernel 1.0.0-1" TEST_QMI_OUT="$qmi_dep_only" ||
  fail "local dependency with repo explicit exits 0" "$(<"$test_tmp/err")"
if grep -Fq "yay " "$test_tmp/log"; then
  fail "dependency-only local foreign package must not trigger yay" "$(<"$test_tmp/log")"
fi
pass "dependency-only local foreign package does not trigger yay"

# 9. Benign pacman warning on stderr with empty foreign list exits 0 and preserves warning.
run_aur_update env COLUMNS=35 TEST_QMI_RC=1 TEST_QMI_ERR="warning: config file /etc/pacman.conf, line 12: directive 'foo' not recognized." ||
  fail "warning-only empty foreign list exits 0" "$(<"$test_tmp/err")"
grep -Fq "warning: config file /etc/pacman.conf" "$test_tmp/err" ||
  fail "pacman warning is preserved on stderr" "$(<"$test_tmp/err")"
grep -Fq "pacman COLUMNS=0 -Qmi" "$test_tmp/log" ||
  fail "pacman -Qmi disables terminal line wrapping with COLUMNS=0" "$(<"$test_tmp/log")"
if grep -Fq "yay " "$test_tmp/log"; then
  fail "warning-only empty foreign list must not call yay" "$(<"$test_tmp/log")"
fi
pass "benign pacman warnings on empty foreign list exit 0 and query uses COLUMNS=0"
