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

# Compiled Go cores under cmd/ are built into bin/ so wrappers don't run a stale or packaged copy.
mkdir -p "$checkout/cmd/omarchy-boot" "$test_tmp/sys-bin-with-core" "$test_tmp/sys-bin-empty"
touch "$checkout/cmd/omarchy-boot/go.mod"
printf '#!/bin/bash\nexec omarchy-boot-core "$@"\n' >"$checkout/bin/omarchy-boot-wrapper"
chmod +x "$checkout/bin/omarchy-boot-wrapper"
printf '#!/bin/bash\necho packaged-boot-ok\n' >"$test_tmp/sys-bin-with-core/omarchy-boot-core"
chmod +x "$test_tmp/sys-bin-with-core/omarchy-boot-core"
printf '#!/bin/bash\nif [[ $1 == "build" && $PWD == */cmd/omarchy-boot ]]; then printf "#!/bin/bash\\necho built-boot-ok\\n" >"${@: -2:1}"; chmod +x "${@: -2:1}"; fi\n' >"$stub_bin/go"
chmod +x "$stub_bin/go"
run_dev link "$checkout" --no-reboot >/dev/null
[[ -x $checkout/bin/omarchy-boot-core && $(PATH="$checkout/bin:$test_tmp/sys-bin-with-core:$PATH" "$checkout/bin/omarchy-boot-wrapper") == "built-boot-ok" ]] ||
  fail "dev link builds the checkout's Go cores"
pass "dev link builds the checkout's Go cores"

# When the rebuild fails and no packaged fallback exists, abort before touching system config
# and keep any existing working checkout core intact so an active checkout is not broken.
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/go"
: >"$log_file"
if OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/nofallback.err"; then
  fail "dev link fails when Go core build fails and no packaged fallback exists"
fi
[[ -x $checkout/bin/omarchy-boot-core && $(PATH="$checkout/bin:$PATH" "$checkout/bin/omarchy-boot-wrapper") == "built-boot-ok" ]] ||
  fail "failed relink preserves existing working Go core"
grep -F "Error: couldn't build omarchy-boot-core" "$test_tmp/nofallback.err" >/dev/null ||
  fail "dev link explains missing Go core fallback" "$(cat "$test_tmp/nofallback.err")"
if grep -Eq '^(sudo|gum|reboot)' "$log_file"; then
  fail "dev link writes nothing and skips reboot when Go core has no fallback" "$(cat "$log_file")"
fi
pass "dev link aborts without breaking an existing Go core or touching system config"

# A fallback outside sudo's secure_path (even when on caller PATH) is rejected and preserves the existing core.
: >"$log_file"
if PATH="$test_tmp/sys-bin-with-core:$PATH" OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/offpath.err"; then
  fail "dev link rejects a packaged core outside sudo secure_path"
fi
[[ -x $checkout/bin/omarchy-boot-core ]] || fail "dev link preserves existing Go core when rejecting off-secure_path fallback"
if grep -Eq '^(sudo|gum|reboot)' "$log_file"; then
  fail "dev link writes nothing when fallback is outside sudo secure_path" "$(cat "$log_file")"
fi
pass "dev link rejects a packaged Go core outside sudo's secure_path"

# When the rebuild fails and a packaged fallback exists on PATH, drop the stale core, warn,
# and verify the checkout wrapper actually resolves and executes the packaged fallback core.
: >"$log_file"
PATH="$test_tmp/sys-bin-with-core:$PATH" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" \
  run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/fallback.err"
[[ ! -e $checkout/bin/omarchy-boot-core ]] || fail "a failed rebuild leaves a stale Go core ahead of the packaged one"
grep -F "Falling back to $test_tmp/sys-bin-with-core/omarchy-boot-core" "$test_tmp/fallback.err" >/dev/null ||
  fail "dev link warns when falling back to packaged core" "$(cat "$test_tmp/fallback.err")"
grep -q 'sudo' "$log_file" || fail "dev link completes when packaged fallback core exists" "$(cat "$log_file")"
[[ $(PATH="$checkout/bin:$test_tmp/sys-bin-with-core:$PATH" "$checkout/bin/omarchy-boot-wrapper") == "packaged-boot-ok" ]] ||
  fail "checkout wrapper resolves and runs the packaged fallback core"
pass "dev link drops a stale Go core and falls back to the packaged core on PATH"

# omarchy-update-dev rebuilds Go cores on every update when go is available (even no-op pulls).
printf '#!/bin/bash\necho "$*"\n' >"$stub_bin/omarchy-i18n"
chmod +x "$stub_bin/omarchy-i18n"
git_remote="$test_tmp/remote.git"
git_work="$test_tmp/work-checkout"
git_pusher="$test_tmp/pusher-checkout"
git init --bare -q "$git_remote"
git clone -q "$git_remote" "$git_work" 2>/dev/null
mkdir -p "$git_work/bin" "$git_work/default" "$git_work/shell" "$git_work/cmd/omarchy-boot"
touch "$git_work/cmd/omarchy-boot/go.mod"
git -C "$git_work" config user.email test@example.com
git -C "$git_work" config user.name Test
git -C "$git_work" add -A
git -C "$git_work" commit -q -m init
git -C "$git_work" push -q -u origin HEAD
git clone -q "$git_remote" "$git_pusher" 2>/dev/null
git -C "$git_pusher" config user.email test@example.com
git -C "$git_pusher" config user.name Test

push_remote_commit() {
  local msg="$1"
  printf '%s\n' "$msg" >>"$git_pusher/cmd/omarchy-boot/go.mod"
  git -C "$git_pusher" add -A
  git -C "$git_pusher" commit -q -m "$msg"
  git -C "$git_pusher" push -q origin HEAD
}

printf '#!/bin/bash\nif [[ $1 == "build" && $PWD == */cmd/omarchy-boot ]]; then printf "#!/bin/bash\\necho built-v1\\n" >"${@: -2:1}"; chmod +x "${@: -2:1}"; fi\n' >"$stub_bin/go"
chmod +x "$stub_bin/go"
OMARCHY_PATH="$git_work" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null
[[ -x $git_work/bin/omarchy-boot-core ]] || fail "omarchy-update-dev builds Go cores"
pass "omarchy-update-dev builds Go cores"

# Even on a no-op pull (HEAD unchanged), rebuild when go is available (e.g. after manual git pull).
printf '#!/bin/bash\nif [[ $1 == "build" && $PWD == */cmd/omarchy-boot ]]; then printf "#!/bin/bash\\necho built-v2\\n" >"${@: -2:1}"; chmod +x "${@: -2:1}"; fi\n' >"$stub_bin/go"
chmod +x "$stub_bin/go"
OMARCHY_PATH="$git_work" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null
[[ $("$git_work/bin/omarchy-boot-core") == "built-v2" ]] ||
  fail "omarchy-update-dev rebuilds Go cores on a no-op pull when go is available" "$("$git_work/bin/omarchy-boot-core")"
pass "omarchy-update-dev rebuilds Go cores on a no-op pull when go is available"

# If build fails on a no-op pull and an executable checkout core exists, keep it and succeed.
cp "$stub_bin/go" "$test_tmp/build-go"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/go"
OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-keep.err"
[[ -x $git_work/bin/omarchy-boot-core && $("$git_work/bin/omarchy-boot-core") == "built-v2" ]] ||
  fail "omarchy-update-dev keeps existing executable core when HEAD did not change"
pass "omarchy-update-dev keeps existing executable core when HEAD did not change"

# Dirty local edits under cmd/omarchy-boot must NOT keep the stale core matching HEAD when rebuild fails.
printf '// dirty uncommitted edit\n' >>"$git_work/cmd/omarchy-boot/go.mod"
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-dirty.err"; then
  fail "omarchy-update-dev must not keep stale core when cmd/omarchy-boot has uncommitted edits and build fails"
fi
git -C "$git_work" checkout -- cmd/omarchy-boot/go.mod

relink_with_go() {
  cp "$test_tmp/build-go" "$stub_bin/go"
  run_dev link "$git_work" --no-reboot >/dev/null
  printf '#!/bin/bash\nexit 1\n' >"$stub_bin/go"
}

# The rejected update cleared the stamp. Start again with a clean build.
relink_with_go
printf 'package main\n' >"$git_work/cmd/omarchy-boot/local.go"
git -C "$git_work" config status.showUntrackedFiles no
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-untracked.err"; then
  fail "omarchy-update-dev must not keep stale core when an untracked Go file exists under status.showUntrackedFiles=no"
fi

relink_with_go
rm -f "$git_work/cmd/omarchy-boot/local.go"
git -C "$git_work" config --unset status.showUntrackedFiles
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-discarded.err"; then
  fail "omarchy-update-dev reused a dev-link build after its untracked source was removed"
fi
# First verify dev link wrote a clean .rev stamp that lets no-Go update-dev keep the core,
# then overwrite the binary and confirm update-dev rejects the hash mismatch.
relink_with_go
OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-devlink-keep.err" ||
  fail "omarchy-update-dev did not keep a clean core stamped by dev link" "$(cat "$test_tmp/update-devlink-keep.err")"
printf '#!/bin/bash\necho tampered-edited-build\n' >"$git_work/bin/omarchy-boot-core"
chmod +x "$git_work/bin/omarchy-boot-core"
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-hash-mismatch.err"; then
  fail "omarchy-update-dev reused a binary whose hash did not match the clean .rev stamp"
fi
pass "omarchy-update-dev refuses to keep stale core when cmd/omarchy-boot is dirty"

# If HEAD changed and build fails with a packaged fallback on PATH+secure_path, drop stale core and warn.
push_remote_commit "advance-for-fallback"
OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" PATH="$stub_bin:$test_tmp/sys-bin-with-core:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-fallback.err"
[[ ! -e $git_work/bin/omarchy-boot-core ]] || fail "omarchy-update-dev drops stale Go core on rebuild failure after HEAD change"
grep -F "Falling back to $test_tmp/sys-bin-with-core/omarchy-boot-core" "$test_tmp/update-fallback.err" >/dev/null ||
  fail "omarchy-update-dev warns on fallback" "$(cat "$test_tmp/update-fallback.err")"
pass "omarchy-update-dev drops stale Go core and falls back when packaged core exists"

# Off-secure_path OMARCHY_SYSTEM_BIN_DIR fallback is rejected when HEAD changes without breaking existing core.
printf '#!/bin/bash\necho existing-core\n' >"$git_work/bin/omarchy-boot-core"
chmod +x "$git_work/bin/omarchy-boot-core"
push_remote_commit "advance-for-offpath"
if OMARCHY_PATH="$git_work" OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" PATH="$stub_bin:$test_tmp/sys-bin-with-core:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-offpath.err"; then
  fail "omarchy-update-dev rejects a packaged core outside sudo secure_path"
fi
[[ -x $git_work/bin/omarchy-boot-core ]] || fail "omarchy-update-dev preserves existing Go core when aborting"
pass "omarchy-update-dev rejects a packaged Go core outside sudo's secure_path"

# If HEAD changed and build fails without packaged fallback, preserve existing core and abort with guidance.
# Retrying omarchy-update-dev on the same HEAD must STILL fail rather than silently proceeding with the old core.
push_remote_commit "advance-for-nofallback"
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-nofallback.err"; then
  fail "omarchy-update-dev must exit non-zero when HEAD changed, rebuild failed, and no packaged fallback exists"
fi
[[ -x $git_work/bin/omarchy-boot-core ]] || fail "omarchy-update-dev preserves existing working Go core when aborting without fallback"
grep -F "Error: couldn't build omarchy-boot-core" "$test_tmp/update-nofallback.err" >/dev/null ||
  fail "omarchy-update-dev explains missing Go core fallback" "$(cat "$test_tmp/update-nofallback.err")"
grep -F "omarchy dev unlink" "$test_tmp/update-nofallback.err" >/dev/null ||
  fail "omarchy-update-dev suggests installing go or running omarchy dev unlink" "$(cat "$test_tmp/update-nofallback.err")"
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-retry-stale.err"; then
  fail "retrying omarchy-update-dev must not proceed with a stale core after a previous failed rebuild"
fi
[[ -x $git_work/bin/omarchy-boot-core ]] || fail "retry still preserves existing working Go core while failing"
pass "omarchy-update-dev preserves existing core and aborts (including on retry) when stale core cannot rebuild"

# Even on a no-op pull, missing checkout core + failed build + no packaged fallback must exit non-zero.
rm -f "$git_work/bin/omarchy-boot-core"
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-missing-core.err"; then
  fail "omarchy-update-dev must exit non-zero when no checkout core or packaged fallback exists"
fi
pass "omarchy-update-dev aborts on no-op pull when neither checkout nor packaged core exists"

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
