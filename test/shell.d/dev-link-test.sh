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
run_dev link --help >"$test_tmp/help.out"
grep -F "Usage: omarchy dev link" "$test_tmp/help.out" >/dev/null ||
  fail "dev link shows help on request"
if run_dev link >"$test_tmp/empty.out" 2>"$test_tmp/empty.err" ||
  run_dev link "$checkout" --no-reboot extra >"$test_tmp/extra.out" 2>"$test_tmp/extra.err"; then
  fail "dev link rejects missing and excess arguments"
fi
if run_dev link "$log_file" --no-reboot >"$test_tmp/file.out" 2>"$test_tmp/file.err"; then
  fail "dev link rejects a regular file as the checkout"
fi
[[ ! -s $log_file ]] || fail "dev link leaves the system alone on invalid input" "$(cat "$log_file")"
pass "dev link distinguishes help from invalid arguments and non-directory checkouts"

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

# Isolate mise from the host machine so tests control when mise can provide Go.
cat >"$test_tmp/failing-mise" <<'SH'
#!/bin/bash
exit 1
SH
install -m755 "$test_tmp/failing-mise" "$stub_bin/mise"

# The wrappers in bin/ would otherwise run the packaged Go cores.
mkdir -p "$checkout/cmd/omarchy-theme" "$test_tmp/sys-bin-with-core" "$test_tmp/sys-bin-empty"
touch "$checkout/cmd/omarchy-theme/go.mod"
printf '#!/bin/bash\nexec omarchy-theme-core "$@"\n' >"$checkout/bin/omarchy-theme-wrapper"
chmod +x "$checkout/bin/omarchy-theme-wrapper"
printf '#!/bin/bash\necho packaged-core-ok\n' >"$test_tmp/sys-bin-with-core/omarchy-theme-core"
chmod +x "$test_tmp/sys-bin-with-core/omarchy-theme-core"
# mise may select Go only inside the module, even when the caller has no Go.
cat >"$test_tmp/working-go" <<'SH'
#!/bin/bash
if [[ $PWD != */cmd/omarchy-* ]]; then
  echo "mise ERROR No version is set for shim: go" >&2
  exit 1
fi
[[ $1 == "version" ]] && exit 0
[[ $1 == "build" ]] || exit 1
printf '#!/bin/bash\necho built-core-ok\n' >"${@: -2:1}"
chmod +x "${@: -2:1}"
SH
install -m755 "$test_tmp/working-go" "$stub_bin/go"
run_dev link "$checkout" --no-reboot >/dev/null
[[ -x $checkout/bin/omarchy-theme-core ]] || fail "dev link builds the checkout's Go cores"
[[ $(PATH="$checkout/bin:$test_tmp/sys-bin-with-core:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "built-core-ok" ]] ||
  fail "checkout wrapper runs the newly built Go core"
pass "dev link builds the checkout's Go cores"

# When the rebuild fails and no packaged fallback exists, abort before touching system config
# and keep any existing working checkout core intact so an active checkout is not broken.
printf '#!/bin/bash\n[[ $1 == "version" ]] && exit 0\necho "compile failed" >&2\nexit 1\n' >"$test_tmp/broken-go"
install -m755 "$test_tmp/broken-go" "$stub_bin/go"
: >"$log_file"
if OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/nofallback.err"; then
  fail "dev link fails when Go core build fails and no packaged fallback exists"
fi
[[ -x $checkout/bin/omarchy-theme-core && $(PATH="$checkout/bin:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "built-core-ok" ]] ||
  fail "failed relink preserves existing working Go core"
grep -F "Error: couldn't build omarchy-theme-core" "$test_tmp/nofallback.err" >/dev/null ||
  fail "dev link explains missing Go core fallback" "$(cat "$test_tmp/nofallback.err")"
if grep -Eq '^(sudo|gum|reboot)' "$log_file"; then
  fail "dev link writes nothing and skips reboot when Go core has no fallback" "$(cat "$log_file")"
fi
pass "dev link aborts without breaking an existing Go core or touching system config"

# A fallback directory that is not on PATH must not be accepted.
: >"$log_file"
if OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/offpath.err"; then
  fail "dev link rejects a packaged fallback that is not on PATH"
fi
[[ -x $checkout/bin/omarchy-theme-core ]] || fail "rejected off-PATH fallback preserves existing Go core"
pass "dev link rejects a packaged fallback outside PATH"

# When the rebuild fails and a packaged fallback exists on PATH, drop the stale core, warn,
# and verify the checkout wrapper actually resolves and executes the packaged fallback core.
: >"$log_file"
PATH="$test_tmp/sys-bin-with-core:$PATH" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" \
  run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/fallback.err"
[[ ! -e $checkout/bin/omarchy-theme-core ]] || fail "a failed rebuild leaves a previous Go core ahead of the packaged one"
grep -Fq "compile failed" "$test_tmp/fallback.err" || fail "dev link keeps Go build errors visible"
grep -F "Falling back to $test_tmp/sys-bin-with-core/omarchy-theme-core" "$test_tmp/fallback.err" >/dev/null ||
  fail "dev link warns when falling back to packaged core" "$(cat "$test_tmp/fallback.err")"
grep -q 'sudo' "$log_file" || fail "dev link completes when packaged fallback core exists" "$(cat "$log_file")"
[[ $(PATH="$checkout/bin:$test_tmp/sys-bin-with-core:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "packaged-core-ok" ]] ||
  fail "checkout wrapper resolves and runs the packaged fallback core"
pass "dev link drops a stale Go core and falls back to the packaged core on PATH"

# omarchy-update-dev rebuilds Go cores after fast-forwarding a dev checkout.
printf '#!/bin/bash\necho "$*"\n' >"$stub_bin/omarchy-i18n"
chmod +x "$stub_bin/omarchy-i18n"
git_remote="$test_tmp/remote.git"
git_work="$test_tmp/work-checkout"
git init --bare -q "$git_remote"
git clone -q "$git_remote" "$git_work" 2>/dev/null
mkdir -p "$git_work/bin" "$git_work/cmd/omarchy-theme"
touch "$git_work/cmd/omarchy-theme/go.mod"
git -C "$git_work" config user.email test@example.com
git -C "$git_work" config user.name Test
git -C "$git_work" add -A
git -C "$git_work" commit -q -m init
git -C "$git_work" push -q -u origin HEAD

install -m755 "$test_tmp/working-go" "$stub_bin/go"
OMARCHY_PATH="$git_work" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null
[[ -x $git_work/bin/omarchy-theme-core ]] || fail "omarchy-update-dev rebuilds Go cores after fast-forward"
pass "omarchy-update-dev rebuilds Go cores after fast-forward"

# A core that can't be rebuilt still fits the checkout until a pull changes it.
install -m755 "$test_tmp/broken-go" "$stub_bin/go"
OMARCHY_PATH="$git_work" OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>&1
[[ -x $git_work/bin/omarchy-theme-core ]] || fail "omarchy-update-dev keeps a Go core the pull didn't change"
pass "omarchy-update-dev keeps a Go core the pull didn't change"

git clone -q "$git_remote" "$test_tmp/other-checkout"
git -C "$test_tmp/other-checkout" -c user.email=test@example.com -c user.name=Test commit -q --allow-empty -m next
git -C "$test_tmp/other-checkout" push -q
OMARCHY_PATH="$git_work" OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-fallback.err"
[[ ! -e $git_work/bin/omarchy-theme-core ]] || fail "omarchy-update-dev drops stale Go core on rebuild failure"
grep -Fq "compile failed" "$test_tmp/update-fallback.err" || fail "omarchy-update-dev keeps Go build errors visible"
grep -F "Falling back to $test_tmp/sys-bin-with-core/omarchy-theme-core" "$test_tmp/update-fallback.err" >/dev/null ||
  fail "omarchy-update-dev warns on fallback" "$(cat "$test_tmp/update-fallback.err")"
pass "omarchy-update-dev drops stale Go core and falls back when packaged core exists"

touch "$git_work/bin/omarchy-theme-core"
OMARCHY_PATH="$git_work" OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-nofallback.err"
[[ ! -e $git_work/bin/omarchy-theme-core ]] || fail "omarchy-update-dev drops stale Go core when rebuild fails"
grep -F "continuing so system package updates can supply it" "$test_tmp/update-nofallback.err" >/dev/null ||
  fail "omarchy-update-dev warns when rebuild fails without fallback" "$(cat "$test_tmp/update-nofallback.err")"
pass "omarchy-update-dev warns and continues without blocking system package updates when rebuild fails"

# A shim can be inactive everywhere or only work in the caller's project.
cat >"$stub_bin/go" <<'SH'
#!/bin/bash
[[ $PWD == "$OMARCHY_TEST_GO_PROJECT" && $1 == "version" ]] && exit 0
echo "mise ERROR No version is set for shim: go" >&2
exit 1
SH
project_dir="$test_tmp/go-project"
mkdir -p "$project_dir"
for caller in "$test_tmp/home" "$project_dir"; do
  cp "$test_tmp/sys-bin-with-core/omarchy-theme-core" "$checkout/bin/omarchy-theme-core"
  git -C "$test_tmp/other-checkout" -c user.email=test@example.com -c user.name=Test commit -q --allow-empty -m shim
  git -C "$test_tmp/other-checkout" push -q
  touch "$git_work/bin/omarchy-theme-core"

  (
    cd "$caller"
    export OMARCHY_TEST_GO_PROJECT="$project_dir"
    PATH="$test_tmp/sys-bin-with-core:$PATH" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" \
      run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/link-shim.err"
    OMARCHY_PATH="$git_work" OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" PATH="$stub_bin:$PATH" \
      "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/update-shim.err"
  )
  [[ ! -e $checkout/bin/omarchy-theme-core ]] || fail "dev link drops a stale core with an inactive Go shim"
  [[ ! -e $git_work/bin/omarchy-theme-core ]] || fail "omarchy-update-dev drops a stale core with an inactive Go shim"
  for command in link update; do
    err="$test_tmp/$command-shim.err"
    grep -Fq "Falling back to $test_tmp/sys-bin-with-core/omarchy-theme-core" "$err" ||
      fail "$command falls back when Go is inactive in the module" "$(cat "$err")"
    if grep -Fq "mise ERROR" "$err"; then
      fail "$command leaked a mise error from $caller" "$(cat "$err")"
    fi
    pass "$command falls back quietly with Go inactive in the module (caller: ${caller##*/})"
  done
done

# mise automatically supplies Go when Go is missing or an inactive shim,
# reusing an already-installed version (for offline builds) or installing latest.
mise_log="$test_tmp/mise.log"
cat >"$test_tmp/working-mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MISE_LOG"
if [[ $1 == "ls" ]]; then
  if [[ -n ${OMARCHY_TEST_MISE_INSTALLED:-} ]]; then
    printf '%s\n' "$OMARCHY_TEST_MISE_INSTALLED"
  fi
  exit 0
fi
if [[ $1 == "x" ]]; then
  [[ ${MISE_AUTO_INSTALL:-} == "1" && ${MISE_EXEC_AUTO_INSTALL:-} == "1" && ${MISE_MINIMUM_RELEASE_AGE:-} == "0" ]] || exit 1
  spec=$2
  shift 2
  [[ $1 == "--" && $2 == "go" ]] || exit 1
  shift 2
  [[ $1 == "version" ]] && { echo "go version go1.27.5 linux/amd64"; exit 0; }
  [[ $1 == "build" && ${CGO_ENABLED:-} == "0" ]] || exit 1
  printf '#!/bin/bash\necho mise-built:%s\n' "$spec" >"${@: -2:1}"
  chmod +x "${@: -2:1}"
  exit 0
fi
exit 1
SH
install -m755 "$test_tmp/working-mise" "$stub_bin/mise"

# 1) Inactive mise Go shim with no Go installed yet -> asks mise for go@latest.
: >"$mise_log"
rm -f -- "$checkout/bin/omarchy-theme-core" "$git_work/bin/omarchy-theme-core"
OMARCHY_TEST_MISE_LOG="$mise_log" run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/mise-link.err"
[[ $(PATH="$checkout/bin:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "mise-built:go@latest" ]] ||
  fail "dev link uses mise go@latest when go shim is inactive" "$(cat "$test_tmp/mise-link.err" "$mise_log")"
if grep -Fq "mise ERROR" "$test_tmp/mise-link.err"; then
  fail "dev link leaked inactive shim error before falling back to mise" "$(cat "$test_tmp/mise-link.err")"
fi
OMARCHY_PATH="$git_work" OMARCHY_TEST_MISE_LOG="$mise_log" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/mise-update.err"
[[ $(PATH="$git_work/bin:$PATH" "$git_work/bin/omarchy-theme-core") == "mise-built:go@latest" ]] ||
  fail "omarchy-update-dev uses mise go@latest when go shim is inactive" "$(cat "$test_tmp/mise-update.err" "$mise_log")"
pass "dev link and update-dev automatically build with mise when the go shim is inactive"

# An older updater can pull the Go wrappers without building any cores.
mkdir -p "$git_work/cmd/omarchy-boot"
touch "$git_work/cmd/omarchy-boot/go.mod"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/pacman"
printf '#!/bin/bash\ntouch "$OMARCHY_PATH/transaction"\n' >"$stub_bin/omarchy-update-pacman"
chmod +x "$stub_bin/pacman" "$stub_bin/omarchy-update-pacman"
# The CLI can see a separate bin directory that the privileged boot wrapper never searches.
ln -s /usr/bin/true "$test_tmp/sys-bin-with-core/omarchy-boot-core"
update_packages() {
  OMARCHY_PATH="$git_work" OMARCHY_TEST_MISE_LOG="$mise_log" \
    OMARCHY_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" \
    PATH="$stub_bin:$test_tmp/sys-bin-empty:$PATH" "$ROOT/bin/omarchy-update-system-pkgs"
}
install -m755 "$test_tmp/failing-mise" "$stub_bin/mise"
install -m755 "$test_tmp/broken-go" "$stub_bin/go"
if update_packages >"$test_tmp/packages.log" 2>&1 || [[ -e $git_work/transaction ]]; then
  fail "package upgrade ran without the boot core"
fi
printf '#!/bin/bash\necho packaged-boot-ok\n' >"$test_tmp/sys-bin-empty/omarchy-boot-core"
chmod +x "$test_tmp/sys-bin-empty/omarchy-boot-core"
update_packages >>"$test_tmp/packages.log" 2>&1
[[ ! -e $git_work/bin/omarchy-boot-core && -e $git_work/transaction ]] ||
  fail "package upgrade ignored the packaged boot core" "$(cat "$test_tmp/packages.log")"
cp "$ROOT/bin/omarchy-boot-sync" "$git_work/bin/"
[[ $(OMARCHY_BOOT_CORE="" PATH="$test_tmp/sys-bin-empty:$PATH" "$git_work/bin/omarchy-boot-sync" status) == "packaged-boot-ok" ]] ||
  fail "boot wrapper did not resolve the packaged core"
rm -f "$git_work/transaction"
install -m755 "$test_tmp/working-go" "$stub_bin/go"
update_packages >>"$test_tmp/packages.log" 2>&1
[[ -x $git_work/bin/omarchy-boot-core && $("$git_work/bin/omarchy-boot-core") == "built-core-ok" && -e $git_work/transaction ]] ||
  fail "package upgrade skipped building checkout boot core when a packaged copy existed" "$(cat "$test_tmp/packages.log")"
rm -f "$test_tmp/sys-bin-empty/omarchy-boot-core" "$git_work/bin/omarchy-boot-core" "$git_work/transaction"
update_packages >>"$test_tmp/packages.log" 2>&1
[[ -x $git_work/bin/omarchy-boot-core && $("$git_work/bin/omarchy-boot-core") == "built-core-ok" && -e $git_work/transaction ]] ||
  fail "package upgrade did not bootstrap the missing boot core" "$(cat "$test_tmp/packages.log")"
pass "package upgrade requires a working boot core after an old updater pulls Go wrappers"

# When omarchy-update-dev fails to rebuild omarchy-boot-core after a pull with no
# packaged fallback, drop the stale core and abort — and keep blocking retries until fixed.
install -m755 "$test_tmp/broken-go" "$stub_bin/go"
git -C "$test_tmp/other-checkout" -c user.email=test@example.com -c user.name=Test commit -q --allow-empty -m boot-abort
git -C "$test_tmp/other-checkout" push -q
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/boot-abort.err"; then
  fail "omarchy-update-dev continued when omarchy-boot-core failed with no packaged fallback"
fi
[[ ! -e $git_work/bin/omarchy-boot-core && ! -e $git_work/bin/omarchy-theme-core ]] ||
  fail "omarchy-update-dev left a stale core after a failed rebuild"
grep -Fq "Error: couldn't build omarchy-boot-core" "$test_tmp/boot-abort.err" ||
  fail "omarchy-update-dev did not explain boot core abort" "$(cat "$test_tmp/boot-abort.err")"
if OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-update-dev" >/dev/null 2>&1; then
  fail "retrying omarchy-update-dev bypassed the missing boot core check"
fi
pass "omarchy-update-dev drops a stale boot core on abort and keeps blocking retries"

# With a packaged fallback, omarchy-update-dev drops the stale checkout boot core and falls back.
install -m755 "$test_tmp/working-go" "$stub_bin/go"
OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-update-dev" >/dev/null
[[ -x $git_work/bin/omarchy-boot-core ]] || fail "omarchy-update-dev did not rebuild boot core once Go recovered"
install -m755 "$test_tmp/broken-go" "$stub_bin/go"
printf '#!/bin/bash\necho packaged-boot-ok\n' >"$test_tmp/sys-bin-empty/omarchy-boot-core"
chmod +x "$test_tmp/sys-bin-empty/omarchy-boot-core"
git -C "$test_tmp/other-checkout" -c user.email=test@example.com -c user.name=Test commit -q --allow-empty -m boot-fallback
git -C "$test_tmp/other-checkout" push -q
OMARCHY_PATH="$git_work" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-empty" PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-update-dev" >/dev/null 2>"$test_tmp/boot-fallback.err"
[[ ! -e $git_work/bin/omarchy-boot-core ]] ||
  fail "omarchy-update-dev left a stale boot core ahead of the packaged fallback"
grep -Fq "Falling back to $test_tmp/sys-bin-empty/omarchy-boot-core" "$test_tmp/boot-fallback.err" ||
  fail "omarchy-update-dev did not warn when falling back to packaged boot core" "$(cat "$test_tmp/boot-fallback.err")"
pass "omarchy-update-dev drops a stale boot core and falls back when packaged copy exists"

rm -rf "$git_work/cmd/omarchy-boot" "$test_tmp/sys-bin-empty/omarchy-boot-core" "$git_work/transaction"
install -m755 "$test_tmp/working-mise" "$stub_bin/mise"

# 2) Go completely absent from PATH -> asks mise for go@latest directly.
nogo_bin="$test_tmp/nogo-bin"
mkdir -p "$nogo_bin"
for cmd in bash awk sort tail realpath dirname basename mkdir mktemp rm mv cp chmod cat grep visudo; do
  ln -sf "$(type -P "$cmd")" "$nogo_bin/$cmd"
done
rm -f -- "$stub_bin/go" "$checkout/bin/omarchy-theme-core"
: >"$mise_log"
PATH="$nogo_bin" OMARCHY_TEST_MISE_LOG="$mise_log" run_dev link "$checkout" --no-reboot >/dev/null
[[ $(PATH="$checkout/bin:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "mise-built:go@latest" ]] ||
  fail "dev link uses mise go@latest when go is absent from PATH" "$(cat "$mise_log")"
pass "dev link automatically builds with mise when go is absent from PATH"

# 3) Already-installed mise Go is reused directly (works offline).
: >"$mise_log"
rm -f -- "$checkout/bin/omarchy-theme-core"
PATH="$nogo_bin" OMARCHY_TEST_MISE_LOG="$mise_log" OMARCHY_TEST_MISE_INSTALLED=$'go  1.26.9\ngo  1.27.5' \
  run_dev link "$checkout" --no-reboot >/dev/null
[[ $(PATH="$checkout/bin:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "mise-built:go@1.27.5" ]] ||
  fail "dev link reuses the newest already-installed mise Go" "$(cat "$mise_log")"
pass "dev link reuses an already-installed mise Go"

# 4) Working PATH Go builds directly without calling mise.
install -m755 "$test_tmp/working-go" "$stub_bin/go"
: >"$mise_log"
rm -f -- "$checkout/bin/omarchy-theme-core"
OMARCHY_TEST_MISE_LOG="$mise_log" run_dev link "$checkout" --no-reboot >/dev/null
[[ $(PATH="$checkout/bin:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "built-core-ok" ]] ||
  fail "dev link uses PATH Go directly when it works"
[[ ! -s $mise_log ]] || fail "dev link skips mise when PATH Go works" "$(cat "$mise_log")"
pass "dev link uses PATH Go directly without invoking mise"

install -m755 "$test_tmp/failing-mise" "$stub_bin/mise"
install -m755 "$test_tmp/working-go" "$stub_bin/go"
rm -f -- "$checkout/bin/omarchy-theme-core"
: >"$log_file"
PATH="$test_tmp/sys-bin-with-core:$PATH" OMARCHY_DEV_TEST_SYSTEM_BIN_DIR="$test_tmp/sys-bin-with-core" \
  run_dev link "$checkout" --no-reboot >/dev/null 2>"$test_tmp/module-go.err"
[[ -x $checkout/bin/omarchy-theme-core ]] || fail "dev link builds when Go works in the module directory"
[[ $(PATH="$checkout/bin:$test_tmp/sys-bin-with-core:$PATH" "$checkout/bin/omarchy-theme-wrapper") == "built-core-ok" ]] ||
  fail "checkout wrapper runs the core built from the module directory"
if grep -F "mise ERROR" "$test_tmp/module-go.err" >/dev/null; then
  fail "dev link does not print mise shim errors when the module directory has Go" "$(cat "$test_tmp/module-go.err")"
fi
pass "dev link rebuilds when Go works in the module directory"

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

# A dev checkout backed by the edge repo swaps lingering release packages
# (omarchy / omarchy-settings) to omarchy-dev / omarchy-settings-dev during
# omarchy-update-system-pkgs so migrations do not stall on exit 75.
swap_bin="$test_tmp/swap-bin"
mkdir -p "$swap_bin"
swap_log="$test_tmp/swap-pacman.log"
cat >"$swap_bin/pacman" <<'STUB'
#!/bin/bash
if [[ $1 == -Q ]]; then
  case " ${INSTALLED_PKGS:-} " in
    *" $2 "*) exit 0 ;;
    *) exit 1 ;;
  esac
fi
exit 1
STUB
cat >"$swap_bin/pacman-conf" <<'STUB'
#!/bin/bash
exec /usr/bin/pacman-conf --config "$SWAP_PACMAN_CONF" "$@"
STUB
cat >"$swap_bin/omarchy-update-pacman" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$SWAP_LOG"
STUB
chmod +x "$swap_bin/pacman" "$swap_bin/pacman-conf" "$swap_bin/omarchy-update-pacman"

edge_conf="$test_tmp/pacman-edge.conf"
printf '[options]\nArchitecture = auto\n[omarchy]\nServer = https://pkgs.omarchy.org/edge/$arch\n' >"$edge_conf"
cn_edge_inc="$test_tmp/omarchy-cn-edge.inc"
printf 'Server = https://pkgs.omarchy.cn/edge/$arch\nServer = https://pkgs.omarchy.org/edge/$arch\n' >"$cn_edge_inc"
cn_edge_conf="$test_tmp/pacman-cn-edge.conf"
printf '[options]\nArchitecture = auto\n[omarchy]\nInclude = %s\n' "$cn_edge_inc" >"$cn_edge_conf"
mixed_conf="$test_tmp/pacman-mixed.conf"
printf '[options]\nArchitecture = auto\n[omarchy]\nServer = https://pkgs.omarchy.org/stable/$arch\nServer = https://pkgs.omarchy.org/edge/$arch\n' >"$mixed_conf"
stable_conf="$test_tmp/pacman-stable.conf"
printf '[options]\nArchitecture = auto\n[omarchy]\nServer = https://pkgs.omarchy.org/stable/$arch\n[other]\nServer = https://pkgs.omarchy.org/edge/$arch\n' >"$stable_conf"

run_swap_test() {
  local omarchy_path="$1" conf="$2" installed="$3"
  : >"$swap_log"
  OMARCHY_PATH="$omarchy_path" SWAP_PACMAN_CONF="$conf" \
    INSTALLED_PKGS="$installed" SWAP_LOG="$swap_log" \
    PATH="$swap_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-update-system-pkgs" >/dev/null 2>&1
}

run_swap_test "$git_work" "$edge_conf" "omarchy omarchy-settings"
grep -Fxq -- "-S --needed --noconfirm --overwrite /usr/share/omarchy/* --ask 4 omarchy/omarchy-dev omarchy/omarchy-settings-dev" "$swap_log" ||
  fail "dev update on edge swaps release packages to omarchy/*-dev" "$(<"$swap_log")"

run_swap_test "$git_work" "$cn_edge_conf" "omarchy-dev omarchy-settings"
grep -Fxq -- "-S --needed --noconfirm --overwrite /usr/share/omarchy/* --ask 4 omarchy/omarchy-settings-dev" "$swap_log" ||
  fail "dev update on included CN edge swaps only the missing omarchy/*-dev package" "$(<"$swap_log")"

run_swap_test "$git_work" "$edge_conf" "omarchy-dev omarchy-settings-dev"
if grep -q -- "omarchy-dev" "$swap_log"; then
  fail "dev update skips swap when -dev packages are already installed" "$(<"$swap_log")"
fi

run_swap_test "$git_work" "$mixed_conf" "omarchy omarchy-settings"
if grep -q -- "omarchy-dev" "$swap_log"; then
  fail "dev update with mixed-channel [omarchy] servers does not swap to -dev" "$(<"$swap_log")"
fi

run_swap_test "$git_work" "$stable_conf" "omarchy omarchy-settings"
if grep -q -- "omarchy-dev" "$swap_log"; then
  fail "dev update with stable [omarchy] ignores edge URLs in other repos" "$(<"$swap_log")"
fi

run_swap_test "/usr/share/omarchy" "$edge_conf" "omarchy omarchy-settings"
if grep -q -- "omarchy-dev" "$swap_log"; then
  fail "non-dev install on edge does not swap to -dev packages" "$(<"$swap_log")"
fi
pass "dev update swaps lingering release packages to -dev only when [omarchy] resolves to edge"
