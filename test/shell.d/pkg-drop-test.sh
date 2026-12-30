#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_path="$test_tmp/pkg-drop-bin"
mkdir -p "$mock_path"

cat >"$mock_path/pacman" <<'EOF'
#!/bin/bash
if [[ $1 == "-Qq" ]]; then
  if [[ ${TEST_PACKAGES_EMPTY:-0} == "0" ]]; then
    printf '%s\n' exact-package provider-package
  fi
  exit "${TEST_QUERY_STATUS:-0}"
fi
EOF

cat >"$mock_path/sudo" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >"$TEST_TMP/pkg-drop-command"
exit "${TEST_REMOVE_STATUS:-0}"
EOF

chmod +x "$mock_path/pacman" "$mock_path/sudo"
mock_path="$mock_path:$ROOT/bin"

PATH="$mock_path:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-drop" exact-package virtual-package provider-package exact-package

[[ $(<"$test_tmp/pkg-drop-command") == "pacman -Rns --noconfirm exact-package provider-package" ]] ||
  fail "package removal targets exact installed names only"
pass "package removal ignores providers and duplicate arguments"

rm "$test_tmp/pkg-drop-command"
if PATH="$mock_path:$PATH" TEST_TMP="$test_tmp" TEST_QUERY_STATUS=1 \
  "$ROOT/bin/omarchy-pkg-drop" exact-package >"$test_tmp/output" 2>&1; then
  fail "failed package discovery must fail removal even with partial output"
fi
[[ ! -e $test_tmp/pkg-drop-command ]] || fail "failed discovery must not request privileges"
pass "package removal propagates discovery errors before requesting privileges"

PATH="$mock_path:$PATH" TEST_TMP="$test_tmp" TEST_PACKAGES_EMPTY=1 \
  "$ROOT/bin/omarchy-pkg-drop" exact-package
[[ ! -e $test_tmp/pkg-drop-command ]] || fail "empty package database must not request privileges"
pass "an empty package database is a successful no-op"

if PATH="$mock_path:$PATH" TEST_TMP="$test_tmp" TEST_REMOVE_STATUS=1 \
  "$ROOT/bin/omarchy-pkg-drop" exact-package; then
  fail "failed package transaction must fail removal"
fi
pass "package removal propagates transaction failures"

# A removal from the menu asks in one dialog, which covers its cleanup. The
# stand-in runs a script as the test's own user, so the omarchy-pkg-drop inside
# it asks again where root wouldn't, and pacman itself is never run.
mkdir "$test_tmp/dialog-bin"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$TEST_TMP/asked"\n[[ -z ${DISMISS:-} ]] || exit 126\n[[ $1 != */bash ]] || exec "$@"\nexit ${PACMAN_EXIT:-0}\n' >"$test_tmp/dialog-bin/pkexec"
printf '#!/bin/bash\necho "sudo $*" >>"$TEST_TMP/asked"\n' >"$test_tmp/dialog-bin/sudo"
printf '#!/bin/bash\n[[ $1 == -Qq ]] && printf "app\\n1password\\n" \n' >"$test_tmp/dialog-bin/pacman"
printf '#!/bin/bash\nprintf "%%s\\n" "${@: -2}" >"$TEST_TMP/expected"\n' >"$test_tmp/dialog-bin/omarchy-shell"
printf '#!/bin/bash\necho "$*" >>"$TEST_TMP/cards"\n' >"$test_tmp/dialog-bin/omarchy-notification-send"
printf '#!/bin/bash\necho "$*"\n' >"$test_tmp/dialog-bin/omarchy-i18n"
# The browser extension's files are the system's own, so only the test's go.
printf '#!/bin/bash\necho "ran rm $*" >>"$TEST_TMP/asked"\n[[ $* != *"$TEST_TMP"* ]] || exec /usr/bin/rm "$@"\n' >"$test_tmp/dialog-bin/rm"
chmod +x "$test_tmp/dialog-bin"/*
export TEST_TMP="$test_tmp"
remove_app() {
  rm -f "$test_tmp/asked"
  HOME="$test_tmp/home" WAYLAND_DISPLAY=test XDG_RUNTIME_DIR="$test_tmp" PATH="$test_tmp/dialog-bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-remove-app" "$@"
}
if (( EUID == 0 )); then
  skip "running as root, where a removal asks for no password"
else
  remove_app App omarchy-pkg-drop app gone
  [[ $(<"$test_tmp/asked") == "/usr/bin/pacman -Rns --noconfirm app" && $(<"$test_tmp/expected") == "/usr/bin/pacman -Rns --noconfirm app"$'\nremove.reason App' ]] ||
    fail "a removal says in the password dialog what it's for" "$(cat "$test_tmp"/{asked,expected})"
  pass "a removal says in the password dialog what it's for"
  pass "a program ahead of the system's in PATH never runs as root"

  rc=0
  printf '#!/bin/bash\n' >"$test_tmp/dialog-bin/only-in-path"
  chmod +x "$test_tmp/dialog-bin/only-in-path"
  rm -f "$test_tmp/asked"
  PATH="$test_tmp/dialog-bin:$PATH" WAYLAND_DISPLAY=test XDG_RUNTIME_DIR="$test_tmp" "$ROOT/bin/omarchy-sudo-prompt" only-in-path 2>/dev/null || rc=$?
  [[ $rc == 127 && ! -e $test_tmp/asked ]] || fail "only a system command is run as root by name" "exit $rc"
  pass "only a system command is run as root by name"

  mkdir -p "$test_tmp/home/.config/1Password"
  rc=0
  DISMISS=1 remove_app 1Password omarchy-remove-service-1password || rc=$?
  [[ $rc == 126 && -d $test_tmp/home/.config/1Password ]] || fail "a dismissed removal keeps the app's files" "exit $rc"
  pass "a dismissed removal keeps the app's files"

  rc=0
  PACMAN_EXIT=1 remove_app 1Password omarchy-remove-service-1password || rc=$?
  [[ $rc != 0 && $(<"$test_tmp/asked") != *"ran rm"* && -d $test_tmp/home/.config/1Password ]] ||
    fail "a removal that fails cleans nothing up" "exit $rc: $(<"$test_tmp/asked")"
  pass "a removal that fails cleans nothing up"

  remove_app 1Password omarchy-remove-service-1password
  [[ $(grep -c '^/usr/bin/bash -ec ' "$test_tmp/asked") == 1 && ! -d $test_tmp/home/.config/1Password ]] &&
    grep -A1 '^/usr/bin/pacman -Rns --noconfirm 1password$' "$test_tmp/asked" | grep -q '^ran rm -f /usr/share/google-chrome/extensions/' ||
    fail "one password covers a removal and its cleanup" "$(<"$test_tmp/asked")"
  pass "one password covers a removal and its cleanup"

  rm -f "$test_tmp/asked"
  PATH="$test_tmp/dialog-bin:$PATH" "$ROOT/bin/omarchy-pkg-drop" app </dev/null
  [[ $(<"$test_tmp/asked") == "sudo pacman -Rns --noconfirm app" ]] || fail "other removals keep sudo" "$(<"$test_tmp/asked")"
  pass "other removals keep sudo"
fi
rm -f "$test_tmp/cards"

# The menu's removals say how they went once, and nothing when dismissed.
export OMARCHY_PACMAN_ROOT="$test_tmp/pacman-root"
db="$OMARCHY_PACMAN_ROOT/var/lib/pacman/local"
mkdir -p "$db"/{app,dep,kept}-1.0-1
printf '%%SIZE%%\n440000000\n\n' >"$db/app-1.0-1/desc"
printf '%%SIZE%%\n10000000\n\n' >"$db/dep-1.0-1/desc"
printf '%%SIZE%%\n2000000000\n\n' >"$db/kept-1.0-1/desc"
remove_app "My App" rm -r "$db/app-1.0-1" "$db/dep-1.0-1"
[[ $(<"$test_tmp/cards") == *"remove.done My App --body-text remove.returned 450 MB" ]] || fail "a removal says how much space it returned" "$(<"$test_tmp/cards")"
pass "a removal says how much space it returned"
rm "$test_tmp/cards"
rm -r "$db/kept-1.0-1"
remove_app "My App" true
rc=0
remove_app "My App" bash -c 'exit 126' || rc=$?
[[ $rc == 126 ]] || fail "a dismissed removal keeps its status" "$rc"
rc=0
remove_app "My App" bash -c 'echo no; echo why; exit 7' || rc=$?
[[ $rc == 7 ]] || fail "a failed removal keeps its status" "$rc"
! remove_app "My App" bash -c "echo \":: removing app breaks dependency 'app' required by other\"; exit 1" || fail "a blocked removal keeps its status"
[[ $(tail -n 1 "$test_tmp/cards") == *"--body-text remove.neededBy other" ]] || fail "a blocked removal names what needs the app" "$(<"$test_tmp/cards")"
sed -i '$d' "$test_tmp/cards"
[[ $(wc -l <"$test_tmp/cards") == 2 && $(head -n 1 "$test_tmp/cards") == "-u low "*"remove.done My App" && $(tail -n 1 "$test_tmp/cards") == "-u critical "*"remove.failed My App --body-text why" ]] ||
  fail "a removal sends one notification" "$(<"$test_tmp/cards")"
pass "a removal sends one notification, and none when dismissed"
remove_app "My App" bash -c 'echo gone; echo "Note: Restart to finish"'
[[ $(tail -n 1 "$test_tmp/cards") == *"--body-text Restart to finish" ]] || fail "a removal passes on what is left to do" "$(<"$test_tmp/cards")"
pass "a removal passes on what is left to do"

# omarchy-pkg-add queues packages when OMARCHY_PKG_DEFER=1 with a queue file,
# skips already-installed queued packages on flush, and folds queued packages
# into the next immediate install.
add_bin="$test_tmp/pkg-add-bin"
mkdir -p "$add_bin"
cat >"$add_bin/pacman" <<'EOF'
#!/bin/bash
if [[ $1 == "-Q" ]]; then
  shift
  [[ ${1:-} == "--" ]] && shift
  (( $# > 0 )) || exit 0
  for pkg in "$@"; do
    grep -qxF "$pkg" "$TEST_TMP/installed" 2>/dev/null || exit 1
  done
  exit 0
fi
if [[ $1 == "-S" ]]; then
  printf '%s\n' "$*" >>"$TEST_TMP/pkg-add-calls"
  for arg in "$@"; do
    [[ $arg == -* ]] && continue
    echo "$arg" >>"$TEST_TMP/installed"
  done
  exit 0
fi
EOF
cat >"$add_bin/sudo" <<'EOF'
#!/bin/bash
exec "$@"
EOF
chmod +x "$add_bin/pacman" "$add_bin/sudo"

printf 'already-installed\n' >"$test_tmp/installed"
queue_file="$test_tmp/pkg-queue"
: >"$queue_file"

PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" OMARCHY_PKG_QUEUE_FILE="$queue_file" OMARCHY_PKG_DEFER=1 \
  "$ROOT/bin/omarchy-pkg-add" pkg-a already-installed pkg-b
PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" OMARCHY_PKG_QUEUE_FILE="$queue_file" OMARCHY_PKG_DEFER=1 \
  "$ROOT/bin/omarchy-pkg-add" pkg-b pkg-c
[[ ! -e $test_tmp/pkg-add-calls ]] || fail "deferred pkg-add must not invoke pacman immediately"

# Calling omarchy-pkg-add without OMARCHY_PKG_DEFER=1 for already-installed
# packages must not flush the deferred queue early.
PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" OMARCHY_PKG_QUEUE_FILE="$queue_file" \
  "$ROOT/bin/omarchy-pkg-add" already-installed
[[ ! -e $test_tmp/pkg-add-calls ]] || fail "already-installed immediate pkg-add must not flush deferred queue early"
[[ -s $queue_file ]] || fail "already-installed immediate pkg-add must keep deferred queue intact"

PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" OMARCHY_PKG_QUEUE_FILE="$queue_file" \
  "$ROOT/bin/omarchy-pkg-add" already-installed pkg-d
[[ $(<"$test_tmp/pkg-add-calls") == "-S --noconfirm --needed -- pkg-a pkg-b pkg-c pkg-d" ]] ||
  fail "immediate pkg-add flushes deduplicated missing queued packages in one transaction" "$(<"$test_tmp/pkg-add-calls")"
[[ ! -s $queue_file ]] || fail "queue file must be empty after flush"
pass "pkg-add batches deferred packages into a single pacman transaction"

test_curated_package_routes() (
  test_tmp="$test_tmp/curated"
  mkdir -p "$test_tmp/bin"

  # Keep the copied helper away from the system policy and package manager.
  command="$test_tmp/omarchy-pkg-add-curated"
  sed -e 's|^list=.*|list=$CURATED_LIST|' \
    -e 's|-x $packaged|-x $CURATED_HELPER|' \
    -e 's|/usr/bin/pacman|"$TEST_TMP/bin/pacman"|g' \
    "$ROOT/bin/omarchy-pkg-add-curated" >"$command"
  export TEST_TMP="$test_tmp" PATH="$test_tmp/bin:$PATH"
  export CURATED_LIST="$ROOT/default/omarchy/curated.packages" CURATED_HELPER="$command"

  # What the privileged half accepts, with the root check answered for it.
  sed -e 's/EUID == 0/1/' "$command" >"$command-root"
  printf '#!/bin/bash\necho "pacman $*"\n' >"$test_tmp/bin/pacman"
  chmod +x "$test_tmp/bin/pacman"
  as_root() { bash "$command-root" "$@" 2>/dev/null; }
  [[ $(as_root steam steam-devices) == "pacman -S --noconfirm --needed -- steam steam-devices" ]] ||
    fail "the privileged half installs what the list names"
  for refused in "steam nmap" "#" "Installed" "" "nmap" "steam --root=/tmp" "steam -y"; do
    # shellcheck disable=SC2086
    ! as_root $refused >/dev/null || fail "the privileged half refuses what the list does not name" "$refused"
  done
  pass "the privileged half installs only what the list names"

  (
    source "$SHELL_TEST_DIR/fixtures/turkish-test-locale.sh"
    for test_locale in C tr_TR.UTF-8; do
      if [[ $test_locale == "tr_TR.UTF-8" ]] && ! prepare_turkish_test_locale "$test_tmp/locales"; then
        skip "Turkish locale not available for curated package validation test"
        continue
      fi

      for pkg in openai-codex antigravity github-cli perplexity; do
        LC_ALL=$test_locale as_root "$pkg" >/dev/null || fail "curated package $pkg accepted under $test_locale"
      done
      for bad in "../evil" "bad;cmd" "not-in-list"; do
        ! LC_ALL=$test_locale as_root "$bad" >/dev/null || fail "invalid package $bad rejected under $test_locale"
      done
      pass "curated package validation under $test_locale"
    done
  )

  if (( EUID == 0 )); then
    skip "curated package authorization requires an unprivileged caller"
    return
  fi

  printf '#!/bin/bash\nexit 99\n' >"$test_tmp/bin/pacman"
  chmod +x "$command"

  for tool in sudo pkexec; do
    printf '#!/bin/bash\necho "%s $*" >>"$TEST_TMP/log"\n[[ ! -e $TEST_TMP/refused ]] || exit 1\ntouch "$TEST_TMP/installed"\n' "$tool" >"$test_tmp/bin/$tool"
  done
  printf '#!/bin/bash\n[[ -e $TEST_TMP/installed ]]\n' >"$test_tmp/bin/omarchy-pkg-present"
  # pkcheck answers 2 when the session would have to authenticate.
  printf '#!/bin/bash\necho "$2" >"$TEST_TMP/action"\n[[ -e $TEST_TMP/local ]] || exit 2\n' >"$test_tmp/bin/pkcheck"
  chmod +x "$test_tmp/bin"/*

  in_terminal() {
    rm -f "$test_tmp"/{log,installed}
    script -qec 'exec "$CURATED_HELPER" claude-code' /dev/null </dev/null >/dev/null
  }

  without_terminal() {
    rm -f "$test_tmp"/{log,installed}
    "$command" claude-code </dev/null
  }

  in_terminal || fail "a curated app installs in a terminal that has to authenticate"
  [[ $(<"$test_tmp/log") == "sudo /usr/bin/omarchy-pkg-add-curated claude-code" ]] ||
    fail "a terminal that has to authenticate, as over SSH, gets sudo" "$(<"$test_tmp/log")"
  grep -Fq "<action id=\"$(<"$test_tmp/action")\">" "$ROOT/default/polkit/org.omarchy.pkg-add-curated.policy" ||
    fail "polkit is asked about the action the policy defines" "$(<"$test_tmp/action")"
  pass "a terminal that has to authenticate, as over SSH, gets sudo"

  touch "$test_tmp/refused"
  if in_terminal; then
    fail "a refused sudo fails the install"
  fi
  rm "$test_tmp/refused"
  pass "a refused sudo fails the install"

  without_terminal || fail "a curated app installs without a terminal"
  [[ $(<"$test_tmp/log") == "pkexec /usr/bin/omarchy-pkg-add-curated claude-code" ]] ||
    fail "without a terminal pkexec asks in its dialog" "$(<"$test_tmp/log")"
  pass "without a terminal pkexec asks in its dialog"

  touch "$test_tmp/local"
  in_terminal || fail "a curated app installs in the machine's own terminal"
  [[ $(<"$test_tmp/log") == "pkexec /usr/bin/omarchy-pkg-add-curated claude-code" ]] ||
    fail "the machine's own terminal installs through pkexec, without a password" "$(<"$test_tmp/log")"
  pass "the machine's own terminal installs through pkexec, without a password"

  rm -f "$test_tmp"/{log,installed}
  "$command" steam nmap </dev/null
  [[ $(<"$test_tmp/log") == "pkexec "*"/pacman -S --noconfirm --needed -- steam nmap" ]] ||
    fail "a package off the list takes the password for the lot" "$(<"$test_tmp/log")"
  pass "a package off the list takes the password for the lot"
)

test_curated_package_routes

# omarchy-pkg-present, omarchy-pkg-missing, and omarchy-pkg-add batch pacman -Q
# queries instead of spawning pacman once per package.
batch_bin="$test_tmp/batch-bin"
mkdir -p "$batch_bin"
cat >"$batch_bin/pacman" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_TMP/batch-pacman-calls"
if [[ $1 == "-Q" ]]; then
  shift
  [[ ${1:-} == "--" ]] && shift
  (( $# > 0 )) || exit 0
  for pkg in "$@"; do
    grep -qxF "$pkg" "$TEST_TMP/batch-installed" 2>/dev/null || exit 1
  done
  exit 0
fi
if [[ $1 == "-S" ]]; then
  for arg in "$@"; do
    [[ $arg == -* ]] && continue
    echo "$arg" >>"$TEST_TMP/batch-installed"
  done
  exit 0
fi
exit 2
EOF
cat >"$batch_bin/sudo" <<'EOF'
#!/bin/bash
exec "$@"
EOF
chmod +x "$batch_bin/pacman" "$batch_bin/sudo"

printf 'alpha\nbeta\ngamma\nvirtual-provide\n' >"$test_tmp/batch-installed"

# Empty-arg edge cases must not call pacman.
: >"$test_tmp/batch-pacman-calls"
PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" "$ROOT/bin/omarchy-pkg-present" ||
  fail "pkg-present with no args exits 0"
if PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" "$ROOT/bin/omarchy-pkg-missing"; then
  fail "pkg-missing with no args exits 1"
fi
[[ ! -s $test_tmp/batch-pacman-calls ]] ||
  fail "empty-arg pkg-present/pkg-missing must not invoke pacman" "$(<"$test_tmp/batch-pacman-calls")"

# Multi-package pkg-present batches into 1 pacman -Q call (including virtual provides).
: >"$test_tmp/batch-pacman-calls"
PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-present" alpha beta virtual-provide ||
  fail "pkg-present succeeds when all packages are installed"
[[ $(<"$test_tmp/batch-pacman-calls") == "-Q -- alpha beta virtual-provide" ]] ||
  fail "pkg-present batches all packages into one pacman -Q call" "$(<"$test_tmp/batch-pacman-calls")"

: >"$test_tmp/batch-pacman-calls"
if PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-present" alpha missing-pkg gamma; then
  fail "pkg-present fails when any package is missing"
fi
[[ $(<"$test_tmp/batch-pacman-calls") == "-Q -- alpha missing-pkg gamma" ]] ||
  fail "pkg-present checks missing packages in one pacman -Q call" "$(<"$test_tmp/batch-pacman-calls")"

# Multi-package pkg-missing batches into 1 pacman -Q call with silent output.
: >"$test_tmp/batch-pacman-calls"
missing_out=$(PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-missing" alpha beta gamma) && fail "pkg-missing exits 1 when all packages are installed"
[[ -z $missing_out && $(<"$test_tmp/batch-pacman-calls") == "-Q -- alpha beta gamma" ]] ||
  fail "pkg-missing batches all-present check into one pacman -Q call" "$(<"$test_tmp/batch-pacman-calls")"

: >"$test_tmp/batch-pacman-calls"
missing_out=$(PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-missing" alpha missing-pkg gamma) ||
  fail "pkg-missing exits 0 when any package is missing"
[[ -z $missing_out && $(<"$test_tmp/batch-pacman-calls") == "-Q -- alpha missing-pkg gamma" ]] ||
  fail "pkg-missing checks missing packages in one pacman -Q call" "$(<"$test_tmp/batch-pacman-calls")"

# omarchy-pkg-add uses 1 pacman -Q when all args are installed, avoids double-querying
# a single missing arg, preserves exact missing order, and batches post-install verification.
: >"$test_tmp/batch-pacman-calls"
PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-add" alpha beta gamma
[[ $(<"$test_tmp/batch-pacman-calls") == "-Q -- alpha beta gamma" ]] ||
  fail "pkg-add makes one pacman -Q call when all packages are installed" "$(<"$test_tmp/batch-pacman-calls")"

: >"$test_tmp/batch-pacman-calls"
PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-add" solo-pkg
[[ $(<"$test_tmp/batch-pacman-calls") == $'-Q -- solo-pkg\n-S --noconfirm --needed -- solo-pkg\n-Q -- solo-pkg' ]] ||
  fail "pkg-add avoids redundant pacman -Q for a single missing package" "$(<"$test_tmp/batch-pacman-calls")"

: >"$test_tmp/batch-pacman-calls"
PATH="$batch_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  "$ROOT/bin/omarchy-pkg-add" alpha missing-first beta missing-second
grep -Fxq -- '-S --noconfirm --needed -- missing-first missing-second' "$test_tmp/batch-pacman-calls" ||
  fail "pkg-add installs only missing packages in exact input order" "$(<"$test_tmp/batch-pacman-calls")"
[[ $(tail -n 1 "$test_tmp/batch-pacman-calls") == "-Q -- missing-first missing-second" ]] ||
  fail "pkg-add batches post-install verification into one pacman -Q call" "$(<"$test_tmp/batch-pacman-calls")"
pass "pkg-present, pkg-missing, and pkg-add batch pacman -Q queries"

# Failed pacman transactions must leave the queue intact instead of truncating it.
cat >"$add_bin/pacman" <<'EOF'
#!/bin/bash
if [[ $1 == "-Q" ]]; then
  shift
  [[ ${1:-} == "--" ]] && shift
  (( $# > 0 )) || exit 0
  for pkg in "$@"; do
    grep -qxF "$pkg" "$TEST_TMP/installed" 2>/dev/null || exit 1
  done
  exit 0
fi
if [[ $1 == "-S" ]]; then
  printf '%s\n' "$*" >>"$TEST_TMP/pkg-add-calls"
  if [[ ${TEST_PACMAN_FAIL:-0} == "1" ]]; then
    exit 1
  fi
  for arg in "$@"; do
    [[ $arg == -* ]] && continue
    echo "$arg" >>"$TEST_TMP/installed"
  done
  exit 0
fi
EOF
cat >"$add_bin/systemctl" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_TMP/systemctl-calls"
exit "${TEST_SYSTEMCTL_FAIL:-0}"
EOF
chmod +x "$add_bin/pacman" "$add_bin/systemctl"

rm -f "$test_tmp/pkg-add-calls" "$test_tmp/systemctl-calls"
printf 'pkg-fail\n' >"$queue_file"
service_queue="$test_tmp/service-queue"
printf 'intel_lpmd.service\nthermald.service\nintel_lpmd.service\n' >"$service_queue"

if PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" TEST_PACMAN_FAIL=1 \
  OMARCHY_PKG_QUEUE_FILE="$queue_file" OMARCHY_SERVICE_QUEUE_FILE="$service_queue" \
  bash -eE "$ROOT/install/helpers/flush-packages.sh"; then
  fail "flush-packages.sh must fail when pacman fails"
fi
[[ $(<"$queue_file") == "pkg-fail" ]] || fail "failed pacman transaction must preserve package queue"
[[ ! -e $test_tmp/systemctl-calls ]] || fail "failed pacman transaction must not enable queued services"
[[ -s $service_queue ]] || fail "failed pacman transaction must preserve service queue"
pass "failed package flush preserves both package and service queues"

# Succeeding flush installs queued packages, enables deduplicated services once,
# and empties both queues.
rm -f "$test_tmp/pkg-add-calls" "$test_tmp/systemctl-calls"
PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  OMARCHY_PKG_QUEUE_FILE="$queue_file" OMARCHY_SERVICE_QUEUE_FILE="$service_queue" \
  bash -eE "$ROOT/install/helpers/flush-packages.sh"
[[ $(<"$test_tmp/pkg-add-calls") == "-S --noconfirm --needed -- pkg-fail" ]] ||
  fail "flush-packages.sh installs queued packages"
[[ $(<"$test_tmp/systemctl-calls") == "enable intel_lpmd.service thermald.service" ]] ||
  fail "flush-packages.sh enables deduplicated services in one call" "$(<"$test_tmp/systemctl-calls")"
[[ ! -s $queue_file && ! -s $service_queue ]] || fail "successful flush empties both queues"
pass "flush-packages.sh installs queued packages and batches service enablement"

# Queued services are still enabled even when all queued packages are already installed.
rm -f "$test_tmp/pkg-add-calls" "$test_tmp/systemctl-calls"
printf 'already-installed\n' >"$queue_file"
printf 'thermald.service\n' >"$service_queue"
PATH="$add_bin:$ROOT/bin:$PATH" TEST_TMP="$test_tmp" \
  OMARCHY_PKG_QUEUE_FILE="$queue_file" OMARCHY_SERVICE_QUEUE_FILE="$service_queue" \
  bash -eE "$ROOT/install/helpers/flush-packages.sh"
[[ ! -e $test_tmp/pkg-add-calls ]] || fail "already-installed queued packages must not invoke pacman -S"
[[ $(<"$test_tmp/systemctl-calls") == "enable thermald.service" ]] ||
  fail "queued services must still be enabled when packages are already installed"
[[ ! -s $queue_file && ! -s $service_queue ]] || fail "both queues are cleared when packages were already installed"
pass "flush-packages.sh enables queued services when packages are already installed"

# run_logged skips leaves belonging to other platforms at execution time while
# keeping hardware/all.sh pure run_logged lines so image builds enumerate the
# full ordered list.
hw_x86_bin="$test_tmp/platform-x86"
hw_n1x_bin="$test_tmp/platform-n1x"
hw_qcom_bin="$test_tmp/platform-qcom"
mkdir -p "$hw_x86_bin" "$hw_n1x_bin" "$hw_qcom_bin"
printf '#!/bin/bash\n[[ ${1:-} == -m ]] && { echo x86_64; exit 0; }\nexec /usr/bin/uname "$@"\n' >"$hw_x86_bin/uname"
printf '#!/bin/bash\n[[ ${1:-} == -m ]] && { echo aarch64; exit 0; }\nexec /usr/bin/uname "$@"\n' >"$hw_n1x_bin/uname"
printf '#!/bin/bash\necho aarch64-n1x\n' >"$hw_n1x_bin/omarchy-hw-platform"
printf '#!/bin/bash\n[[ ${1:-} == -m ]] && { echo aarch64; exit 0; }\nexec /usr/bin/uname "$@"\n' >"$hw_qcom_bin/uname"
printf '#!/bin/bash\necho aarch64-qualcomm\n' >"$hw_qcom_bin/omarchy-hw-platform"
chmod +x "$hw_x86_bin/uname" "$hw_n1x_bin/uname" "$hw_n1x_bin/omarchy-hw-platform" "$hw_qcom_bin/uname" "$hw_qcom_bin/omarchy-hw-platform"

list_hw_executed() {
  local bin_dir=$1
  PATH="$bin_dir:$ROOT/bin:$PATH" OMARCHY_INSTALL="$ROOT/install" \
    bash -c '
      source "$OMARCHY_INSTALL/helpers/logging.sh"
      run_logged() {
        omarchy_skip_leaf "$1" && return 0
        printf "%s\n" "${1#"$OMARCHY_INSTALL"/}"
      }
      source "$OMARCHY_INSTALL/hardware/all.sh"
    '
}

list_hw_enumerated() {
  local bin_dir=$1
  PATH="$bin_dir:$ROOT/bin:$PATH" OMARCHY_INSTALL="$ROOT/install" \
    bash -c 'run_logged() { printf "%s\n" "${1#"$OMARCHY_INSTALL"/}"; }; source "$OMARCHY_INSTALL/hardware/all.sh"'
}

hw_x86=$(list_hw_executed "$hw_x86_bin")
hw_n1x=$(list_hw_executed "$hw_n1x_bin")
hw_qcom=$(list_hw_executed "$hw_qcom_bin")
hw_enum=$(list_hw_enumerated "$hw_x86_bin")

! grep -qx 'hardware/qualcomm/firmware.sh' <<<"$hw_x86" || fail "x86 execution must skip Qualcomm leaves"
! grep -qx 'hardware/microsoft/surface-pro-12.sh' <<<"$hw_x86" || fail "x86 execution must skip the Surface Pro 12in leaf"
! grep -qx 'hardware/qualcomm/hibernation.sh' <<<"$hw_x86" || fail "x86 execution must skip Qualcomm hibernation leaf"
! grep -qx 'hardware/gb10/sleep.sh' <<<"$hw_x86" || fail "x86 execution must skip GB10 leaves"
! grep -qx 'hardware/n1x.sh' <<<"$hw_x86" || fail "x86 execution must skip N1x leaf"
grep -qx 'hardware/nvidia.sh' <<<"$hw_x86" || fail "x86 execution must keep mixed nvidia.sh leaf"
grep -qx 'hardware/amd/rocm.sh' <<<"$hw_x86" || fail "x86 execution must keep AMD ROCm leaf"
grep -qx 'hardware/fix-fkeys.sh' <<<"$hw_x86" || fail "x86 execution must keep fix-fkeys.sh"
grep -qx 'hardware/apple/fix-brcmfmac-supplicant.sh' <<<"$hw_x86" || fail "x86 execution must keep Intel Apple Broadcom leaf"
grep -qx 'hardware/qualcomm/firmware.sh' <<<"$hw_enum" || fail "image enumeration on x86 must include ARM leaves"
grep -qx 'hardware/microsoft/surface-pro-12.sh' <<<"$hw_enum" || fail "image enumeration must include the Surface Pro 12in leaf"
grep -qx 'hardware/microsoft/surface-pro-12.sh' <<<"$hw_qcom" || fail "Qualcomm execution must keep the Surface Pro 12in leaf"

grep -qx 'hardware/n1x.sh' <<<"$hw_n1x" || fail "N1x execution must keep N1x leaf"
grep -qx 'hardware/dell-xps-touchpad-haptics.sh' <<<"$hw_n1x" || fail "N1x execution must keep Dell XPS haptic touchpad leaf"
! grep -qx 'hardware/amd/rocm.sh' <<<"$hw_n1x" || fail "N1x execution must skip AMD leaves"
! grep -qx 'hardware/intel/lpmd.sh' <<<"$hw_n1x" || fail "N1x execution must skip Intel leaves"
! grep -qx 'hardware/apple/fix-t2.sh' <<<"$hw_n1x" || fail "N1x execution must skip Intel Apple leaves"
! grep -qx 'hardware/qualcomm/firmware.sh' <<<"$hw_n1x" || fail "N1x execution must skip Qualcomm leaves"
! grep -qx 'hardware/microsoft/surface-pro-12.sh' <<<"$hw_n1x" || fail "N1x execution must skip the Surface Pro 12in leaf"
! grep -qx 'hardware/gb10/sleep.sh' <<<"$hw_n1x" || fail "N1x execution must skip GB10 leaves"
! grep -qx 'hardware/raspberrypi/raspberry-pi-4.sh' <<<"$hw_n1x" || fail "N1x execution must skip Raspberry Pi leaves"

grep -qx 'hardware/qualcomm/firmware.sh' <<<"$hw_qcom" || fail "Qualcomm execution must keep Qualcomm leaves"
grep -qx 'hardware/qualcomm/hibernation.sh' <<<"$hw_qcom" || fail "Qualcomm execution must keep Qualcomm hibernation leaf"
! grep -qx 'hardware/n1x.sh' <<<"$hw_qcom" || fail "Qualcomm execution must skip N1x leaves"
! grep -qx 'hardware/amd/rocm.sh' <<<"$hw_qcom" || fail "Qualcomm execution must skip AMD leaves"
! grep -qx 'hardware/intel/lpmd.sh' <<<"$hw_qcom" || fail "Qualcomm execution must skip Intel leaves"
pass "run_logged skips non-matching platform leaves while preserving full image enumeration"

# install/hardware/amd/rocm.sh queues ROCm GPU tools only on x86_64 machines with an AMD GPU.
rocm_pci_amd="$test_tmp/pci-amd"
rocm_pci_nvidia="$test_tmp/pci-nvidia"
mkdir -p "$rocm_pci_amd/0000:c4:00.0" "$rocm_pci_nvidia/0000:01:00.0"
printf '0x1002\n' >"$rocm_pci_amd/0000:c4:00.0/vendor"
printf '0x1586\n' >"$rocm_pci_amd/0000:c4:00.0/device"
printf '0x038000\n' >"$rocm_pci_amd/0000:c4:00.0/class"
printf '0x10de\n' >"$rocm_pci_nvidia/0000:01:00.0/vendor"
printf '0x2684\n' >"$rocm_pci_nvidia/0000:01:00.0/device"
printf '0x030000\n' >"$rocm_pci_nvidia/0000:01:00.0/class"

rocm_queue="$test_tmp/rocm.queue"
: >"$rocm_queue"
OMARCHY_PCI_DEVICES_PATH="$rocm_pci_amd" OMARCHY_PKG_QUEUE_FILE="$rocm_queue" \
  PATH="$hw_x86_bin:$ROOT/bin:$PATH" bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/hardware/amd/rocm.sh"
[[ $(tr '\n' ' ' <"$rocm_queue") == "rocminfo amdsmi rocm-smi-lib " ]] ||
  fail "amd/rocm.sh queues ROCm GPU tools on x86_64 AMD GPU" "$(cat "$rocm_queue")"

: >"$rocm_queue"
OMARCHY_PCI_DEVICES_PATH="$rocm_pci_nvidia" OMARCHY_PKG_QUEUE_FILE="$rocm_queue" \
  PATH="$hw_x86_bin:$ROOT/bin:$PATH" bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/hardware/amd/rocm.sh"
[[ ! -s $rocm_queue ]] || fail "amd/rocm.sh skips non-AMD GPUs" "$(cat "$rocm_queue")"

# The Navi 31 HDMI audio function carries the AMD vendor ID but is not a GPU.
rocm_pci_amd_audio="$test_tmp/pci-amd-audio"
mkdir -p "$rocm_pci_amd_audio/0000:03:00.1"
printf '0x1002\n' >"$rocm_pci_amd_audio/0000:03:00.1/vendor"
printf '0xab30\n' >"$rocm_pci_amd_audio/0000:03:00.1/device"
printf '0x040300\n' >"$rocm_pci_amd_audio/0000:03:00.1/class"
: >"$rocm_queue"
OMARCHY_PCI_DEVICES_PATH="$rocm_pci_amd_audio" OMARCHY_PKG_QUEUE_FILE="$rocm_queue" \
  PATH="$hw_x86_bin:$ROOT/bin:$PATH" bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/hardware/amd/rocm.sh"
[[ ! -s $rocm_queue ]] || fail "amd/rocm.sh skips an AMD function that is not a GPU" "$(cat "$rocm_queue")"

: >"$rocm_queue"
OMARCHY_PCI_DEVICES_PATH="$rocm_pci_amd" OMARCHY_PKG_QUEUE_FILE="$rocm_queue" \
  PATH="$hw_n1x_bin:$ROOT/bin:$PATH" bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/hardware/amd/rocm.sh"
[[ ! -s $rocm_queue ]] || fail "amd/rocm.sh skips aarch64 machines" "$(cat "$rocm_queue")"
pass "install/hardware/amd/rocm.sh queues ROCm GPU tools only on x86_64 AMD GPUs"

# install/hardware/network.sh batches systemctl disable and falls back per-unit on error.
# Copy the script with /etc/systemd/network pointed at test_tmp so host files are never touched.
net_bin="$test_tmp/net-bin"
net_dir="$test_tmp/etc/systemd/network"
net_script="$test_tmp/network-test-copy.sh"
mkdir -p "$net_bin" "$net_dir"
sed "s|/etc/systemd/network|$net_dir|g" "$ROOT/install/hardware/network.sh" >"$net_script"
cat >"$net_bin/systemctl" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_TMP/net-systemctl"
if [[ $1 == "disable" && ${TEST_BATCH_FAIL:-0} == "1" ]] && (( $# > 2 )); then
  exit 1
fi
exit 0
EOF
chmod +x "$net_bin/systemctl"

rm -f "$test_tmp/net-systemctl"
PATH="$net_bin:$PATH" TEST_TMP="$test_tmp" bash -eE "$net_script"
grep -qx 'disable iwd.service systemd-networkd.service systemd-networkd.socket systemd-networkd-varlink.socket systemd-networkd-varlink-metrics.socket systemd-networkd-resolve-hook.socket systemd-networkd-wait-online.service' "$test_tmp/net-systemctl" ||
  fail "network.sh batches all 7 systemctl disable units into one call" "$(cat "$test_tmp/net-systemctl")"
grep -qx 'mask systemd-networkd-wait-online.service' "$test_tmp/net-systemctl" ||
  fail "network.sh keeps wait-online mask separate"

rm -f "$test_tmp/net-systemctl"
PATH="$net_bin:$PATH" TEST_TMP="$test_tmp" TEST_BATCH_FAIL=1 bash -eE "$net_script"
(( $(grep -c '^disable ' "$test_tmp/net-systemctl") == 8 )) ||
  fail "network.sh falls back to per-unit disable when batch disable fails" "$(cat "$test_tmp/net-systemctl")"
pass "network.sh batches systemctl disable with per-unit fallback"
