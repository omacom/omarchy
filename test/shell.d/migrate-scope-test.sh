#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

test_root="$test_tmp/omarchy"
test_home="$test_tmp/home"
stub_bin="$test_tmp/bin"
mkdir -p "$test_root/migrations" "$test_home" "$stub_bin"

cat >"$stub_bin/omarchy-notification-dismiss" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >>"$TEST_DISMISSALS"
SH
chmod +x "$stub_bin/omarchy-notification-dismiss"

cat >"$test_root/migrations/100-first.sh" <<'SH'
[[ $OMARCHY_PATH == "$TEST_EXPECTED_OMARCHY_PATH" ]]
echo first >>"$TEST_CALLS"
SH
cat >"$test_root/migrations/200-second.sh" <<'SH'
[[ $OMARCHY_PATH == "$TEST_EXPECTED_OMARCHY_PATH" ]]
echo second >>"$TEST_CALLS"
SH

calls="$test_tmp/calls"
dismissals="$test_tmp/dismissals"

# $1 is HOME, $2 is OMARCHY_PATH; the rest are omarchy-migrate's arguments.
run_migrate() {
  local home="$1" root="$2"
  shift 2
  HOME="$home" \
  OMARCHY_PATH="$root" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_EXPECTED_OMARCHY_PATH="$root" \
  TEST_CALLS="${TEST_CALLS:-$calls}" \
  TEST_DISMISSALS="$dismissals" \
    "$ROOT/bin/omarchy-migrate" "$@"
}

if ! run_migrate "$test_home" "$test_root" --pending >"$test_tmp/pending.out"; then
  fail "migration runner reports pending migrations before state exists"
fi
grep -q '^100-first\.sh$' "$test_tmp/pending.out" || fail "migration runner lists first pending migration filename"
grep -q '^200-second\.sh$' "$test_tmp/pending.out" || fail "migration runner lists second pending migration filename"
pass "migration runner detects pending migrations"

run_migrate "$test_home" "$test_root" >"$test_tmp/first-run.out"
[[ $(sed -n '1p' "$calls") == "first" ]] || fail "migration runner runs first migration"
[[ $(sed -n '2p' "$calls") == "second" ]] || fail "migration runner runs second migration"
[[ -f $test_home/.local/state/omarchy/migrations/100-first.sh ]] || fail "migration runner records first migration marker"
[[ -f $test_home/.local/state/omarchy/migrations/200-second.sh ]] || fail "migration runner records second migration marker"
pass "migration runner runs all migrations"

grep -Fx 'Omarchy Migrations' "$dismissals" >/dev/null || fail "migration runner dismisses migration notifications"
pass "migration runner clears completed migration notifications"

run_migrate "$test_home" "$test_root" >"$test_tmp/second-run.out"
(( $(wc -l <"$calls") == 2 )) || fail "migration runner skips completed migrations"
pass "migration runner skips completed migrations"

if run_migrate "$test_home" "$test_root" --pending >"$test_tmp/not-pending.out"; then
  fail "migration runner reports no pending migrations after state exists"
fi
[[ ! -s $test_tmp/not-pending.out ]] || fail "migration runner --pending stays quiet without pending migrations"
pass "migration runner detects no pending migrations"

failure_root="$test_tmp/failure-omarchy"
failure_home="$test_tmp/failure-home"
mkdir -p "$failure_root/migrations" "$failure_home"

cat >"$failure_root/migrations/500-fail.sh" <<'SH'
echo before-fail >>"$TEST_CALLS"
false
echo after-fail >>"$TEST_CALLS"
SH

set +e
run_migrate "$failure_home" "$failure_root" >"$test_tmp/failure.out" 2>"$test_tmp/failure.err"
failure_status=$?
set -e
(( failure_status != 0 )) || fail "migration runner exits non-zero when a migration fails"
[[ ! -f $failure_home/.local/state/omarchy/migrations/500-fail.sh ]] || fail "migration runner does not mark failed migration complete"
grep -q '^before-fail$' "$calls" || fail "migration runner started failing migration"
! grep -q '^after-fail$' "$calls" || fail "migration runner stops failing migration under strict mode"
pass "migration runner does not mark failed migrations complete"

deferred_root="$test_tmp/deferred-omarchy"
deferred_home="$test_tmp/deferred-home"
deferred_calls="$test_tmp/deferred-calls"
mkdir -p "$deferred_root/migrations" "$deferred_home"

cat >"$deferred_root/migrations/100-waiting.sh" <<'SH'
echo waiting >>"$TEST_CALLS"
exit 75
SH
cat >"$deferred_root/migrations/200-later.sh" <<'SH'
echo later >>"$TEST_CALLS"
SH

: >"$dismissals"
TEST_CALLS="$deferred_calls" run_migrate "$deferred_home" "$deferred_root" >"$test_tmp/deferred.out" ||
  fail "a migration waiting on a package does not fail the run"
grep -qx waiting "$deferred_calls" || fail "migration runner started the waiting migration"
! grep -qx later "$deferred_calls" || fail "a waiting migration holds back the rest of the queue"
[[ ! -e $deferred_home/.local/state/omarchy/migrations/100-waiting.sh ]] || fail "a waiting migration stays pending"
[[ ! -s $dismissals ]] || fail "a waiting migration keeps the pending-migrations reminder"
pass "migration runner defers a migration that exits 75"

# Manual workload intervention must not indefinitely hold unrelated repairs.
docker_root="$test_tmp/docker-omarchy"
docker_home="$test_tmp/docker-home"
mkdir -p "$docker_root/migrations" "$docker_root/default/docker/rootless" "$docker_home"
# Exercise the real preflight, isolating the runtime lock and substituting only
# the system boundary and the active daemon's live inspection data.
sed -e 's|^export XDG_RUNTIME_DIR=.*|export XDG_RUNTIME_DIR="$HOME"|' \
  -e 's|/usr/bin/docker |docker |g' \
  -e 's|^/usr/bin/omarchy-windows-vm |windows_vm |' \
  "$ROOT/default/docker/rootless/migrate.sh" >"$docker_root/default/docker/rootless/migrate.sh"
ln -s "$ROOT/config" "$docker_root/config"
ln -s "$ROOT/default/once" "$docker_root/default/once"
cat >"$docker_root/default/docker/rootless/migrate.py" <<'PY'
import importlib.util
import os
from pathlib import Path

spec = importlib.util.spec_from_file_location("transfer", Path(os.environ["ROOT"]) / "default/docker/rootless/migrate.py")
transfer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(transfer)
config = transfer.TARGET_DAEMON_CONFIG if os.environ.get("TEST_SOURCE") else {"init": True}
transfer.target_daemon_policy = lambda: (config, None, None, None, None, ())
def security(engine):
    options = ["name=cgroupns", "name=seccomp,profile=builtin"]
    if engine == transfer.TARGET:
        options.append("name=rootless")
    elif os.environ["TEST_SOURCE"] == "confinement":
        options.append("name=userns")
    return options
transfer.daemon_security = security
transfer.source_default_nofile = lambda: {"soft": 1024, "hard": 1024}
transfer.target_user_maps = lambda: ([range(65536)], [range(65536)])
def inspect(engine, kind, name):
    assert (engine, kind, name) == (transfer.SOURCE, "container", "project-web")
    if os.environ["TEST_SOURCE"] == "failed-inspect":
        raise transfer.subprocess.CalledProcessError(1, ["docker", "inspect"])
    return {
        "Id": "a" * 64, "Name": "/project-web", "State": {"Running": True},
        "Config": {"Labels": {"com.docker.compose.project": "project"}},
        "HostConfig": {"NetworkMode": "project_default", "RestartPolicy": {"Name": "always"},
                       "LogConfig": {"Type": transfer.TARGET_DAEMON_CONFIG["log-driver"],
                                     "Config": transfer.TARGET_DAEMON_CONFIG["log-opts"]}},
    }
transfer.inspect = inspect
def unexpected_command(*args, **kwargs):
    raise AssertionError("unexpected subprocess during Docker fixture")
transfer.subprocess.run = unexpected_command
with open(os.environ["TEST_CALLS"], "a") as log:
    print("transfer", file=log)
transfer.main()
PY
: >"$dismissals"
(
  pacman() { [[ $1 == "-Qq" ]] || return 127; }
  omarchy-pkg-add() { :; }
  id() {
    if [[ $1 == "-nG" ]]; then echo users; else command id "$@"; fi
  }
  windows_vm() { echo "windows $*" >>"$TEST_CALLS"; }
  dbus-update-activation-environment() { :; }
  systemctl() {
    if [[ -n ${TEST_SOURCE:-} ]]; then
      case "$*" in
        "--user daemon-reload"|"--user set-environment DOCKER_HOST=unix://$HOME/docker.sock") return 0 ;;
        "--user enable docker.service") echo user-enabled >>"$TEST_CALLS"; return 0 ;;
        "--user is-failed --quiet docker.service") return 1 ;;
      esac
    fi
    case "$*" in
      "is-active --quiet once-background.service"|"is-enabled --quiet once-background.service") return 1 ;;
      "--user show-environment"|"--user is-active --quiet docker.service") return 0 ;;
      *) echo "unexpected service change: $*" >>"$TEST_CALLS"; return 1 ;;
    esac
  }
  docker() { [[ $* == "--host unix://$HOME/docker.sock info" ]]; }
  sudo() {
    case "$*" in
      "/usr/bin/bash "*) return 0 ;;
      "/usr/bin/test -f /var/lib/omarchy/rootless-docker/enabled") return 1 ;;
    esac
    [[ -n ${TEST_SOURCE:-} ]] || return 1
    case "$*" in
      "/usr/bin/systemctl daemon-reload"|"/usr/bin/systemctl start docker.socket docker.service") ;;
      *" --property=SocketUser --value"|*" --property=SocketGroup --value") echo root ;;
      *" --property=SocketMode --value") echo 0600 ;;
      *" --property=Listen --value") echo "/run/docker.sock (Stream)" ;;
      *" --property MainPID --value") echo 4242 ;;
      "/usr/bin/test -L "*|"/usr/bin/test -S "*) return 1 ;;
      "/usr/bin/test -f "*rootful-listeners.py) ;;
      "/usr/bin/stat "*rootful-listeners.py)
        if [[ $TEST_SOURCE == "untrusted" ]]; then echo 1000:1000:644; else echo 0:0:644; fi
        ;;
      "/usr/bin/stat "*/run/docker.sock) echo 0:0:600 ;;
      "/usr/bin/python3 "*rootful-listeners.py" 4242")
        case "$TEST_SOURCE" in
          unsupported) return 75 ;;
          broken) return 1 ;;
          wrong-pid) echo unix:///proc/1010/root/run/docker.sock; return 0 ;;
          late)
            if grep -qx source "$TEST_CALLS"; then
              echo changed >>"$TEST_CALLS"
              return 75
            fi
            ;;
        esac
        echo unix:///proc/4242/root/run/docker.sock
        ;;
      "docker --host unix:///proc/4242/root/run/docker.sock info") echo source >>"$TEST_CALLS" ;;
      "docker --host unix:///proc/4242/root/run/docker.sock ps "*)
        case "$TEST_SOURCE" in
          compose|failed-inspect) printf '%064d project-web\n' 1 ;;
          newcomer)
            if grep -qx verified "$TEST_CALLS"; then
              printf '%064d newcomer\n' 2
            elif grep -qx revoked "$TEST_CALLS"; then
              echo verified >>"$TEST_CALLS"
            fi
            ;;
        esac
        ;;
      "/usr/bin/python3 -"*) cat >/dev/null ;;
      "/usr/bin/systemctl restart docker.service") echo revoked >>"$TEST_CALLS" ;;
      "/usr/bin/systemctl start docker.socket") ;;
      "/usr/bin/systemctl disable docker.service") echo retired >>"$TEST_CALLS" ;;
      "/usr/bin/systemctl enable docker.socket")
        [[ $TEST_SOURCE != "socket-failure" ]] || return 1
        echo socket-enabled >>"$TEST_CALLS"
        ;;
      "/usr/bin/touch /var/lib/omarchy/rootless-docker/enabled") echo machine-ready >>"$TEST_CALLS" ;;
      "/usr/bin/chown root:root "*"/enabled"|"/usr/bin/chmod 0644 "*"/enabled") ;;
      *) echo "unexpected privileged operation: $*" >>"$TEST_CALLS"; return 1 ;;
    esac
  }
  export -f pacman omarchy-pkg-add id windows_vm dbus-update-activation-environment systemctl sudo docker
  TEST_CALLS="$test_tmp/docker-calls" run_migrate "$docker_home" "$docker_root" 2>"$test_tmp/docker-reason"
  grep -Fq 'custom daemon defaults' "$test_tmp/docker-reason" || fail "a blocked transfer must explain the incompatible policy"
  grep -Fq 'rerun omarchy-migrate' "$test_tmp/docker-reason" || fail "a blocked transfer must show how to retry"
  printf 'echo repair >>"$TEST_CALLS"\n' >"$docker_root/migrations/300-repair.sh"
  TEST_CALLS="$test_tmp/docker-calls" run_migrate "$docker_home" "$docker_root"
  [[ $(<"$test_tmp/docker-calls") == $'transfer\nrepair\ntransfer' ]] || fail "new repairs run before retrying blocked workloads"

  for scenario in unsupported confinement broken untrusted wrong-pid late; do
    status=0
    TEST_SOURCE="$scenario" TEST_CALLS="$test_tmp/$scenario" run_migrate "$docker_home" "$docker_root" \
      2>"$test_tmp/$scenario.err" || status=$?
    if [[ $scenario == "unsupported" || $scenario == "confinement" ]]; then
      (( status == 0 )) && grep -q 'rerun omarchy-migrate' "$test_tmp/$scenario.err" ||
        fail "unsupported source policy should defer with retry guidance" "$(cat "$test_tmp/$scenario.err")"
    else
      (( status == 1 )) || fail "a failed verifier or a changed policy during cutover must fail the update"
    fi
    if [[ $scenario == "confinement" || $scenario == "late" ]]; then
      grep -qx source "$test_tmp/$scenario" || fail "stock listener policy did not reach the verified source"
    elif grep -qx source "$test_tmp/$scenario"; then
      fail "source API used after listener rejection"
    fi
  done
  grep -qx changed "$test_tmp/late" || fail "the cutover did not recheck the source policy"

  for scenario in compose failed-inspect newcomer socket-failure; do
    status=0
    TEST_SOURCE="$scenario" TEST_CALLS="$test_tmp/$scenario" run_migrate "$docker_home" "$docker_root" \
      2>"$test_tmp/$scenario.err" || status=$?
    if [[ $scenario == "compose" ]]; then
      (( status == 0 )) && grep -q 'Compose default network' "$test_tmp/$scenario.err" ||
        fail "the unsupported project network must defer before cutover" "$(cat "$test_tmp/$scenario.err")"
    else
      (( status == 1 )) || fail "$scenario must block reboot"
    fi
    if [[ $scenario == "compose" || $scenario == "failed-inspect" ]]; then
      ! grep -Eq '^(windows |revoked)' "$test_tmp/$scenario" || fail "preflight disturbed Windows"
    fi
    ! grep -qx retired "$test_tmp/$scenario" || fail "$scenario retired always-on Docker"
    ! grep -qx machine-ready "$test_tmp/$scenario" || fail "$scenario published the machine marker"
  done
  [[ $(run_migrate "$docker_home" "$docker_root" --pending) == "rootless-docker" ]] || fail "the blocked transfer remains pending"
  [[ ! -s $dismissals ]] || fail "blocked workloads keep the pending reminder"
  TEST_SOURCE=complete TEST_CALLS="$test_tmp/complete" run_migrate "$docker_home" "$docker_root"
  grep -qx retired "$test_tmp/complete" && grep -qx socket-enabled "$test_tmp/complete" &&
    grep -qx machine-ready "$test_tmp/complete" && grep -qx user-enabled "$test_tmp/complete" ||
    fail "successful retry must leave rootful Docker socket-activated and user Docker enabled"
)
if run_migrate "$docker_home" "$docker_root" --pending; then
  fail "initialized accounts do not reenter workload transfer"
fi
pass "workload transfer stays visible and retryable without blocking future repairs"

stdin_root="$test_tmp/stdin-omarchy"
stdin_home="$test_tmp/stdin-home"
stdin_calls="$test_tmp/stdin-calls"
mkdir -p "$stdin_root/migrations" "$stdin_home"

cat >"$stdin_root/migrations/100-reader.sh" <<'SH'
IFS= read -r value
printf 'reader:%s\n' "$value" >>"$TEST_CALLS"
SH
cat >"$stdin_root/migrations/200-after.sh" <<'SH'
echo after-reader >>"$TEST_CALLS"
SH

printf 'migration input\n' |
  TEST_CALLS="$stdin_calls" run_migrate "$stdin_home" "$stdin_root" >"$test_tmp/stdin.out"

grep -q '^reader:migration input$' "$stdin_calls" ||
  fail "migration runner preserves the caller's stdin for a migration" "$(cat "$stdin_calls")"
grep -q '^after-reader$' "$stdin_calls" ||
  fail "a migration reading stdin does not swallow later queue entries" "$(cat "$stdin_calls")"
[[ -f $stdin_home/.local/state/omarchy/migrations/100-reader.sh &&
  -f $stdin_home/.local/state/omarchy/migrations/200-after.sh ]] ||
  fail "migration runner marks both stdin-isolated migrations complete"
pass "migration queue uses a private file descriptor instead of migration stdin"

# When an older omarchy-update stays in memory across pacman -Syu and a package
# upgrade revokes temporary passwordless sudo, omarchy-migrate re-authenticates
# once before running pending migrations — never during --pending or standalone runs.
sudo_root="$test_tmp/sudo-omarchy"
sudo_home="$test_tmp/sudo-home"
sudo_calls="$test_tmp/sudo-calls"
sudo_log="$test_tmp/sudo-log"
sudo_bin="$test_tmp/sudo-bin"
mkdir -p "$sudo_root/migrations" "$sudo_home" "$sudo_bin"

cat >"$sudo_root/migrations/100-needs-sudo.sh" <<'SH'
echo ran-migration >>"$TEST_CALLS"
SH

cat >"$sudo_bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SUDO_LOG"
if [[ ${1:-} == "-n" ]]; then
  exit 1
fi
[[ ${TEST_SUDO_FAIL:-0} != "1" ]] || exit 1
exit 0
SH
chmod +x "$sudo_bin/sudo"

: >"$sudo_log"
OMARCHY_UPDATE_LOGGED=1 TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" --pending >"$test_tmp/sudo-pending.out"
[[ ! -s $sudo_log ]] || fail "omarchy-migrate --pending must not invoke sudo" "$(cat "$sudo_log")"
pass "migration --pending never invokes sudo even when update authorization expired"

: >"$sudo_log"
: >"$sudo_calls"
TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/sudo-standalone.out"
[[ ! -s $sudo_log ]] || fail "standalone omarchy-migrate must not prompt via update guard" "$(cat "$sudo_log")"
pass "standalone omarchy-migrate leaves sudo prompts to migrations"

rm -f "$sudo_home/.local/state/omarchy/migrations/100-needs-sudo.sh"
: >"$sudo_log"
: >"$sudo_calls"
if OMARCHY_UPDATE_LOGGED=1 TEST_SUDO_FAIL=1 TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/sudo-fail.out" 2>&1; then
  fail "omarchy-migrate must fail when re-authentication fails during an update"
fi
[[ ! -s $sudo_calls ]] || fail "omarchy-migrate ran migrations after failed re-authentication" "$(cat "$sudo_calls")"
pass "omarchy-migrate stops before pending migrations when update re-authentication fails"

: >"$sudo_log"
: >"$sudo_calls"
OMARCHY_UPDATE_LOGGED=1 TEST_SUDO_LOG="$sudo_log" PATH="$sudo_bin:$stub_bin:$ROOT/bin:$PATH" \
  HOME="$sudo_home" OMARCHY_PATH="$sudo_root" TEST_EXPECTED_OMARCHY_PATH="$sudo_root" \
  TEST_CALLS="$sudo_calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/sudo-ok.out"
grep -Fxq -- "-n true" "$sudo_log" || fail "omarchy-migrate did not check cached sudo during update" "$(cat "$sudo_log")"
grep -Fxq -- "true" "$sudo_log" || fail "omarchy-migrate did not re-authenticate when update sudo expired" "$(cat "$sudo_log")"
grep -Fxq "ran-migration" "$sudo_calls" || fail "omarchy-migrate did not run pending migration after re-auth" "$(cat "$sudo_calls")"
pass "omarchy-migrate re-authenticates before pending migrations when update sudo expired"
