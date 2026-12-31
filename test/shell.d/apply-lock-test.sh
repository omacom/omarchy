#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

apply_lock="$ROOT/bin/omarchy-apply-lock"

root_path_guard=$(awk '
  /^if \(\( EUID == 0 \)\); then$/ { inside = 1 }
  inside { print }
  inside && /^fi$/ { exit }
' "$apply_lock")
grep -Fx '  export PATH=/usr/share/omarchy/bin:/usr/local/bin:/usr/bin:/bin' <<<"$root_path_guard" >/dev/null ||
  fail "the root lock helper replaces its inherited command path"
if grep -E '(\.local/bin|target_user|target_home)' <<<"$root_path_guard" >/dev/null; then
  fail "the root lock helper does not retain a user-controlled command directory"
fi
pass "the root lock helper uses only trusted command directories"

grep -F '[[ -x /usr/bin/fprintd-list ]]' "$apply_lock" >/dev/null ||
  fail "the lock helper checks the trusted fprintd-list executable"
grep -F '/usr/bin/fprintd-list "$target_user"' "$apply_lock" >/dev/null ||
  fail "the lock helper invokes fprintd-list by its trusted absolute path"
if grep -F 'omarchy-cmd-present fprintd-list' "$apply_lock" >/dev/null ||
  grep -E '(^|[[:space:];&|])fprintd-list([[:space:]]|$)' "$apply_lock" >/dev/null ||
  grep -E 'command[[:space:]]+-v[[:space:]]+fprintd-list' "$apply_lock" >/dev/null; then
  fail "the lock helper does not resolve fprintd-list through PATH"
fi
pass "the lock helper pins fprintd-list to its packaged system path"

# Exercise the helper as real root when the suite already has it, or as root in
# an unprivileged user namespace otherwise. A hardened kernel can disable user
# namespaces, so preserve the static coverage above and skip only this probe.
root_runner=()
root_runtime_available=1
if (( EUID != 0 )); then
  if command -v unshare >/dev/null && unshare --user --map-root-user true 2>/dev/null; then
    root_runner=(unshare --user --map-root-user)
  else
    root_runtime_available=0
  fi
fi

if (( ! root_runtime_available )); then
  skip "no unprivileged user namespace; skipping the root lock-helper lookup matrix"
  exit 0
fi

# Retarget the two PAM files, the trusted fprintd-list binary, and the final
# shell status query in copies under this scratch directory. The production
# files and service stay untouched even when this suite itself runs as root.
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

poison_bin="$test_tmp/poison-bin"
trusted_root_bin="$test_tmp/trusted-root-bin"
trusted_fprintd="$test_tmp/trusted-fprintd-list"
password_pam="$test_tmp/omarchy-lock-password"
fingerprint_pam="$test_tmp/omarchy-lock-fingerprint"
attack_marker="$test_tmp/user-fprintd-list-ran"
trusted_uid="$test_tmp/trusted-fprintd-list.uid"
trusted_args="$test_tmp/trusted-fprintd-list.args"
attack_args="$test_tmp/user-fprintd-list.args"
patched_helper="$test_tmp/omarchy-apply-lock-patched"
absolute_only_helper="$test_tmp/omarchy-apply-lock-absolute-only"
root_path_only_helper="$test_tmp/omarchy-apply-lock-root-path-only"
unprotected_helper="$test_tmp/omarchy-apply-lock-unprotected"
hook_source="$test_tmp/fprintd-resume-source"
cp "$ROOT/default/systemd/system-sleep/fprintd-resume" "$hook_source"
timeout_source="$test_tmp/fprintd-stop-timeout-source"
cp "$ROOT/default/systemd/system/fprintd.service.d/10-stop-timeout.conf" "$timeout_source"
target_user=omarchy-regression-user
mkdir -p "$poison_bin" "$trusted_root_bin"

# The runtime copy pins to this isolated root path. It contains every bare
# command the exercised helper needs, but deliberately no fprintd-list.
for helper in grep rm tee install rmdir dirname mktemp chmod cmp stat; do
  ln -s "/usr/bin/$helper" "$trusted_root_bin/$helper"
done

# Publish the competing policy only after this helper has staged its own.
cat >"$trusted_root_bin/ln" <<'EOF'
#!/bin/bash
case ${COMPETITOR:-} in
  complete) /usr/bin/cp -p "$2" "$3" ;;
  private) /usr/bin/cp "$2" "$3"; chmod 600 "$3" ;;
  symlink) /usr/bin/ln -s "$2" "$3" ;;
  incomplete) echo '#%PAM-1.0' > "$3" ;;
  denied) exit 1 ;;
esac
exec /usr/bin/ln "$@"
EOF
chmod +x "$trusted_root_bin/ln"

export TEST_ATTACK_ARGS="$attack_args"
export TEST_ATTACK_MARKER="$attack_marker"
export TEST_TRUSTED_ARGS="$trusted_args"
export TEST_TRUSTED_UID="$trusted_uid"

cat >"$trusted_fprintd" <<'EOF'
#!/bin/bash

printf '%s\n' "$EUID" >"$TEST_TRUSTED_UID"
printf '%s\n' "$*" >"$TEST_TRUSTED_ARGS"
printf '%s\n' "${TEST_FPRINTD_OUTPUT:- - #0: right-index-finger}"
exit "${TEST_FPRINTD_STATUS:-0}"
EOF

cat >"$poison_bin/fprintd-list" <<'EOF'
#!/bin/bash

printf '%s\n' "$EUID" >"$TEST_ATTACK_MARKER"
printf '%s\n' "$*" >"$TEST_ATTACK_ARGS"
printf '%s\n' "${TEST_FPRINTD_OUTPUT:- - #0: right-index-finger}"
exit "${TEST_FPRINTD_STATUS:-0}"
EOF

chmod +x "$trusted_fprintd" "$poison_bin/fprintd-list"

prepare_helper() {
  local destination="$1" keep_root_path="$2" use_absolute_fprintd="$3"

  awk \
    -v password_pam="$password_pam" \
    -v fingerprint_pam="$fingerprint_pam" \
    -v trusted_root_bin="$trusted_root_bin" \
    -v trusted_fprintd="$trusted_fprintd" \
    -v keep_root_path="$keep_root_path" \
    -v use_absolute_fprintd="$use_absolute_fprintd" \
    -v hook_src="$hook_source" \
    -v hook_dst="$test_tmp/system-sleep/fprintd-resume" \
    -v timeout_src="$timeout_source" \
    -v timeout_dst="$test_tmp/fprintd.service.d/10-stop-timeout.conf" '
    {
      line = $0
      gsub("/etc/pam\\.d/omarchy-lock-password", "\"" password_pam "\"", line)
      gsub("/etc/pam\\.d/omarchy-lock-fingerprint", "\"" fingerprint_pam "\"", line)

      if (line == "if (( EUID == 0 )); then" && keep_root_path == 0) {
        print "if (( 0 )); then"
        next
      }
      if (line == "  export PATH=/usr/share/omarchy/bin:/usr/local/bin:/usr/bin:/bin") {
        print "  export PATH=\"" trusted_root_bin "\""
        next
      }
      if (line == "if [[ -x /usr/bin/fprintd-list ]]; then") {
        if (use_absolute_fprintd == 1) {
          print "if [[ -x \"" trusted_fprintd "\" ]]; then"
        } else {
          print "if command -v fprintd-list >/dev/null 2>&1; then"
        }
        next
      }
      if (line == "  fingerprint_status=$(/usr/bin/fprintd-list \"$target_user\" 2>&1 || true)") {
        if (use_absolute_fprintd == 1) {
          print "  fingerprint_status=$(\"" trusted_fprintd "\" \"$target_user\" 2>&1 || true)"
        } else {
          print "  fingerprint_status=$(fprintd-list \"$target_user\" 2>&1 || true)"
        }
        next
      }
      if (line == "resume_hook_src=\"$OMARCHY_PATH/default/systemd/system-sleep/fprintd-resume\"") {
        print "resume_hook_src=\"" hook_src "\""
        next
      }
      if (line == "resume_hook_dst=/usr/lib/systemd/system-sleep/fprintd-resume") {
        print "resume_hook_dst=\"" hook_dst "\""
        next
      }
      if (line == "stop_timeout_src=\"$OMARCHY_PATH/default/systemd/system/fprintd.service.d/10-stop-timeout.conf\"") {
        print "stop_timeout_src=\"" timeout_src "\""
        next
      }
      if (line == "stop_timeout_dst=/etc/systemd/system/fprintd.service.d/10-stop-timeout.conf") {
        print "stop_timeout_dst=\"" timeout_dst "\""
        next
      }
      if (line == "  as_root systemctl daemon-reload" || line == "    as_root systemctl daemon-reload") {
        print "  :"
        next
      }
      if (line == "if omarchy-shell lock status >/dev/null 2>&1; then") {
        print "if false; then"
        next
      }

      print line
    }
  ' "$apply_lock" >"$destination"
  chmod +x "$destination"
}

prepare_helper "$patched_helper" 1 1
prepare_helper "$absolute_only_helper" 0 1
prepare_helper "$root_path_only_helper" 1 0
prepare_helper "$unprotected_helper" 0 0

for helper in "$patched_helper" "$absolute_only_helper" "$root_path_only_helper" "$unprotected_helper"; do
  if grep -F '/etc/pam.d/' "$helper" >/dev/null ||
    grep -F '/usr/bin/fprintd-list' "$helper" >/dev/null ||
    grep -F '/usr/lib/systemd/system-sleep' "$helper" >/dev/null ||
    grep -F '/etc/systemd/system/' "$helper" >/dev/null ||
    grep -F 'systemctl daemon-reload' "$helper" >/dev/null ||
    grep -F 'omarchy-shell lock status' "$helper" >/dev/null; then
    fail "the isolated root fixture redirects every live-system lock-helper target"
  fi
done

reset_runtime_files() {
  rm -f "$password_pam" "$fingerprint_pam" "$trusted_uid" "$trusted_args" "$attack_marker" "$attack_args"
}

run_as_root() {
  local helper="$1" description="$2" output

  shift 2
  if ! output=$(PATH="$poison_bin:/usr/bin:/bin" OMARCHY_INSTALL_USER="$target_user" \
    "${root_runner[@]}" /bin/bash "$helper" "$@" 2>&1); then
    fail "$description" "$output"
  fi
}

reset_runtime_files
run_as_root "$patched_helper" "the fully hardened lock helper runs in an isolated root context"
[[ ! -e $attack_marker ]] || fail "the hardened root lock helper executes the user-planted fprintd-list"
grep -Fx '0' "$trusted_uid" >/dev/null || fail "the trusted fprintd-list probe runs with EUID 0"
grep -Fx "$target_user" "$trusted_args" >/dev/null || fail "the trusted fprintd-list probe receives the target user"
[[ -s $password_pam && -s $fingerprint_pam ]] ||
  fail "the isolated root lock-helper run writes both scratch PAM fixtures"
[[ -x $test_tmp/system-sleep/fprintd-resume ]] ||
  fail "the lock helper installs the resume hook beside the fingerprint PAM file"
[[ -f $test_tmp/fprintd.service.d/10-stop-timeout.conf ]] ||
  fail "the lock helper installs the stop-timeout drop-in beside the resume hook"
pass "the hardened root lock helper uses the trusted fingerprint probe"

rm "$password_pam"
run_as_root "$patched_helper" "fingerprint setup restores a missing password service" --keep-password
grep -q pam_unix.so "$password_pam" || fail "screen lock needs the missing password service restored"

echo 'auth required custom_password.so' > "$password_pam"
rm "$fingerprint_pam"
run_as_root "$patched_helper" "a screen-only opt-in can restore the fingerprint service" --keep-password
[[ -s $fingerprint_pam && $(<"$password_pam") == "auth required custom_password.so" ]] ||
  fail "fingerprint-only setup must leave custom password policy untouched"

# Exercise both clients with the actual policy just installed. Neither the
# label manager nor the live probe may acquire another account's preference.
sed "s|/etc/pam.d/omarchy-lock-fingerprint|$fingerprint_pam|g" "$ROOT/default/fingerprint/lock.py" > "$test_tmp/lock.py"
sed "s|/etc/pam.d/|$test_tmp/|g; s|/usr/lib/pam.d/|$test_tmp/vendor/|g" "$ROOT/default/fingerprint/sudo_pam.py" > "$test_tmp/sudo_pam.py"
mkdir "$test_tmp/probe"
ln -s "$trusted_fprintd" "$test_tmp/probe/fprintd-list"
choice() {
  HOME="$test_tmp/$1" USER="$1" PATH="$test_tmp/probe:/usr/bin" python3 -I "$test_tmp/lock.py" "$2"
}
check_unlock() {
  local snapshot probe=no
  snapshot=$(HOME="$test_tmp/$1" PYTHONPATH="$test_tmp:$ROOT/default/fingerprint" python3 -B -c 'import manage; print(manage.empty_snapshot()["lock"])')
  [[ $2 == True ]] && probe=' - #0: right-index-finger'
  [[ $snapshot == "$2" && $(choice "$1" probe) == "$probe" ]] || fail "unexpected screen unlock for $1: $snapshot"
}
choice alice on
check_unlock alice True
check_unlock bob False
choice bob initial
check_unlock bob True
choice alice off
choice alice initial
check_unlock alice False
check_unlock bob True
pass "screen unlock is per account and first setup respects an opt-out"

rm "$fingerprint_pam"
COMPETITOR=complete run_as_root "$patched_helper" "a second opt-in accepts the winning installation" --keep-password
check_unlock bob True
for competitor in denied private symlink incomplete; do
  rm -f "$fingerprint_pam"
  if COMPETITOR="$competitor" OMARCHY_INSTALL_USER="$target_user" \
    "${root_runner[@]}" /bin/bash "$patched_helper" --keep-password >"$test_tmp/link-error" 2>&1; then
    fail "a failed publication cannot claim success: $competitor"
  fi
done
[[ $(<"$fingerprint_pam") == '#%PAM-1.0' ]] || fail "a competing policy was overwritten"
pass "concurrent opt-in accepts only a complete fingerprint service"

install -m 644 /dev/null "$fingerprint_pam"
if choice alice on 2>"$test_tmp/empty-policy"; then
  fail "an empty policy cannot enable fingerprint unlock"
fi
[[ -f $test_tmp/alice/.local/state/omarchy/toggles/lock-fingerprint-off ]] ||
  fail "an unsuccessful opt-in must preserve the opt-out"
pass "an empty fingerprint policy leaves the account opted out"

echo 'auth required custom_reader.so' > "$fingerprint_pam"
check_unlock carol True
run_as_root "$patched_helper" "a concurrent custom fingerprint service is not replaced" --keep-password
[[ $(<"$fingerprint_pam") == "auth required custom_reader.so" ]] || fail "lost custom fingerprint policy"
if TEST_FPRINTD_OUTPUT="User has no fingers enrolled" PATH="$poison_bin:/usr/bin:/bin" OMARCHY_INSTALL_USER="$target_user" \
  "${root_runner[@]}" /bin/bash "$patched_helper" --keep-password > "$test_tmp/no-print" 2>&1; then
  fail "screen-only setup must fail without a saved print"
fi
[[ $(<"$password_pam") == "auth required custom_password.so" && $(<"$fingerprint_pam") == "auth required custom_reader.so" ]] ||
  fail "failed screen-only opt-in changed PAM"
pass "screen-only enrollment recovery preserves custom PAM on success and failure"

reset_runtime_files
run_as_root "$absolute_only_helper" "the absolute-path-only lock helper runs in an isolated root context"
[[ ! -e $attack_marker ]] || fail "an absolute fprintd-list path permits the user-planted command"
grep -Fx '0' "$trusted_uid" >/dev/null || fail "the absolute-path defense runs the trusted probe as root"
pass "the absolute fprintd-list path independently blocks the user-planted command"

reset_runtime_files
run_as_root "$root_path_only_helper" "the root-PATH-only lock helper runs in an isolated root context"
[[ ! -e $attack_marker ]] || fail "the trusted root path permits the user-planted fprintd-list"
pass "the trusted root path independently blocks the user-planted command"

# Mutation control: removing both protections must execute the planted command
# as UID 0, proving the matrix detects the original privilege-boundary failure.
reset_runtime_files
run_as_root "$unprotected_helper" "the unprotected mutation runs in an isolated root context"
grep -Fx '0' "$attack_marker" >/dev/null ||
  fail "the root lock-helper fixture detects a PATH-resolved fprintd-list regression"
grep -Fx "$target_user" "$attack_args" >/dev/null ||
  fail "the planted fprintd-list receives the target user"
[[ -s $fingerprint_pam ]] || fail "the planted fprintd-list controls the fingerprint PAM branch"
pass "the root lock-helper matrix rejects the vulnerable PATH lookup"

# A failed probe must retain the recovery machinery needed by a later resume.
run_as_root "$patched_helper" "restore the enrolled fingerprint fixture"
cp "$fingerprint_pam" "$test_tmp/saved-pam"
cp "$test_tmp/system-sleep/fprintd-resume" "$test_tmp/saved-hook"
cp "$test_tmp/fprintd.service.d/10-stop-timeout.conf" "$test_tmp/saved-timeout"
TEST_FPRINTD_OUTPUT="Impossible to get devices: Could not activate remote peer" TEST_FPRINTD_STATUS=1 \
  run_as_root "$patched_helper" "an unavailable daemon preserves fingerprint authentication"
for pair in "$fingerprint_pam:saved-pam" "$test_tmp/system-sleep/fprintd-resume:saved-hook" "$test_tmp/fprintd.service.d/10-stop-timeout.conf:saved-timeout"; do
  cmp -s "${pair%:*}" "$test_tmp/${pair##*:}" || fail "an unknown enrollment probe preserves existing recovery files"
done
pass "an unknown enrollment probe preserves existing recovery files"

# The device name and empty-enrollment prose both contain the word "finger".
TEST_FPRINTD_OUTPUT="User alice has no fingers enrolled for Goodix MOC Fingerprint Sensor." \
  run_as_root "$patched_helper" "an empty enrollment clears fingerprint authentication"
[[ -s $password_pam ]] || fail "password authentication remains configured without fingerprints"
[[ ! -e $fingerprint_pam && ! -e $test_tmp/system-sleep/fprintd-resume && ! -e $test_tmp/fprintd.service.d/10-stop-timeout.conf ]] ||
  fail "empty enrollment removes fingerprint PAM and resume recovery files"
pass "empty enrollment removes fingerprint authentication and its resume recovery"

# Never enable fingerprint PAM before both recovery files are installed.
for source in "$hook_source" "$timeout_source"; do
  reset_runtime_files
  mv "$source" "$source.saved"
  if PATH="$poison_bin:/usr/bin:/bin" OMARCHY_INSTALL_USER="$target_user" \
    "${root_runner[@]}" /bin/bash "$patched_helper" >"$test_tmp/failed-install" 2>&1; then
    fail "missing recovery source must fail installation"
  fi
  [[ ! -e $fingerprint_pam ]] || fail "failed recovery installation cannot create fingerprint PAM"
  mv "$source.saved" "$source"
done
pass "failed recovery installation cannot create fingerprint PAM"

run_as_root "$patched_helper" "restore enrollment before removing fprintd-list"
rm -f "$trusted_fprintd"
run_as_root "$patched_helper" "a missing fingerprint package clears fingerprint authentication"
[[ ! -e $fingerprint_pam && ! -e $test_tmp/system-sleep/fprintd-resume && ! -e $test_tmp/fprintd.service.d/10-stop-timeout.conf ]] ||
  fail "a missing fprintd-list removes fingerprint PAM and resume recovery files"
pass "a missing fprintd-list removes fingerprint authentication and its resume recovery"
