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
  TEST_MACHINE="${TEST_CALLS:-$calls}.machine" \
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
  -e 's|/usr/bin/omarchy-windows-vm |windows_vm |g' \
  -e 's|Path("/var/lib/omarchy/rootless-docker")|Path(os.environ["TEST_MACHINE"]) / "rootless-docker"|' \
  -e 's|"/run/lock/omarchy-rootless-docker-owner.lock"|root.parent / "owner.lock"|' \
  -e 's|metadata.st_uid != 0|metadata.st_uid != os.getuid()|g' \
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
    boot_app = os.environ["TEST_SOURCE"].startswith("boot-")
    policy = {"boot-unless": "unless-stopped", "boot-manual": "no"}.get(os.environ["TEST_SOURCE"], "always")
    return {
        "Id": "a" * 64, "Name": "/project-web", "State": {"Running": True},
        "Config": {"User": "0:0", "Labels": {"com.docker.compose.project": "project"}},
        "NetworkSettings": {"Networks": {"bridge": {}}},
        "HostConfig": {"NetworkMode": "bridge" if boot_app else "project_default", "ShmSize": 67108864,
                       "RestartPolicy": {"Name": policy},
                       "LogConfig": {"Type": transfer.TARGET_DAEMON_CONFIG["log-driver"],
                                     "Config": transfer.TARGET_DAEMON_CONFIG["log-opts"]}},
    }
transfer.inspect = inspect
def service_query(args, **kwargs):
    scenario = os.environ["TEST_SOURCE"]
    if scenario.startswith("boot-") and scenario != "boot-manual":
        if args == ["/usr/bin/systemctl", "show", "docker.service", "--property=UnitFileState", "--value"]:
            state = "disabled" if scenario == "boot-socket" else "enabled"
            return transfer.subprocess.CompletedProcess(args, 0, stdout=state)
        if args == ["/usr/bin/loginctl", "show-user", str(os.getuid()), "--property=Linger", "--value"]:
            assert scenario != "boot-socket"
            if scenario == "boot-fault":
                raise transfer.subprocess.CalledProcessError(1, args)
            return transfer.subprocess.CompletedProcess(args, 0, stdout="yes" if scenario == "boot-linger" else "no")
    raise AssertionError("unexpected subprocess during Docker fixture")
transfer.subprocess.run = service_query
transfer.container_nofile = lambda container, default, intent: default
transfer.validate_target_nofile = lambda limits: None
transfer.exists = lambda kind, name: False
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
  windows_vm() {
    echo "windows $*" >>"$TEST_CALLS"
    case "$TEST_SOURCE:$1" in
      windows-owner:__migration-preflight) return 75 ;;
      windows-fault:__migration-preflight) return 1 ;;
      windows-late:__migration-secure) return 75 ;;
    esac
  }
  dbus-update-activation-environment() { :; }
  systemctl() {
    if [[ -n ${TEST_SOURCE:-} ]]; then
      case "$*" in
        "--user daemon-reload"|"--user set-environment DOCKER_HOST=unix://$HOME/docker.sock") return 0 ;;
        "--user show-environment")
          [[ $TEST_SOURCE != "logged-out" && $TEST_SOURCE != "bus-fault" ]]
          return "$?"
          ;;
        "show user@"*".service --property=ActiveState --value")
          if [[ $TEST_SOURCE == "logged-out" ]]; then echo inactive; else echo active; fi
          return 0
          ;;
        "--user enable docker.service") echo user-enabled >>"$TEST_CALLS"; return 0 ;;
        "--user is-failed --quiet docker.service") return 1 ;;
        "--user is-active --quiet docker.service")
          [[ $TEST_SOURCE != "target-fault" ]] || return 1
          return 0
          ;;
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
      "/usr/bin/python3 - check "*|"/usr/bin/python3 - claim "*)
        if [[ ${TEST_SOURCE:-} == "auth-failed" ]]; then return 1; fi
        if [[ $3 == "claim" && $TEST_SOURCE == "lost-race" ]]; then
          echo "2200:other" >"$TEST_MACHINE/rootless-docker/migration-owner"
        fi
        "$@"
        return "$?"
        ;;
    esac
    [[ -n ${TEST_SOURCE:-} ]] || return 1
    case "$*" in
      "/usr/bin/systemctl daemon-reload"|"/usr/bin/systemctl start docker.socket docker.service") ;;
      *" --property=SocketUser --value"|*" --property=SocketGroup --value") echo root ;;
      *" --property=SocketMode --value")
        case "$TEST_SOURCE" in
          custom-socket) echo 0660 ;;
          socket-query-fault) return 1 ;;
          *) echo 0600 ;;
        esac
        ;;
      *" --property=Listen --value") echo "/run/docker.sock (Stream)" ;;
      *" --property MainPID --value") echo 4242 ;;
      "/usr/bin/test -S "*/run/docker.sock) ;;
      "/usr/bin/setfacl -b "*/run/docker.sock) echo restrict >>"$TEST_CALLS" ;;
      "/usr/bin/chown root:root "*/run/docker.sock|"/usr/bin/chmod 0600 "*/run/docker.sock) ;;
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
          compose|failed-inspect|boot-*) printf '%064d project-web\n' 1 ;;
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

  # The updater must not ask a logged-out account to authenticate merely to
  # learn that the user manager isn't running. An active but broken bus fails.
  OMARCHY_UPDATE_LOGGED=1 TEST_SOURCE=logged-out TEST_CALLS="$test_tmp/logged-out" \
    run_migrate "$docker_home" "$docker_root" 2>"$test_tmp/logged-out.err" ||
    fail "a logged-out desktop must not block the updater"
  grep -q 'Log in as .*rerun omarchy-migrate' "$test_tmp/logged-out.err" &&
    [[ ! -e $test_tmp/logged-out.machine ]] || fail "logged-out transfer requested authorization or gave no guidance"

  exec {lock_fd}<"$docker_home/omarchy-rootless-docker-migration.lock"
  /usr/bin/flock -n "$lock_fd"
  TEST_SOURCE=overlap TEST_CALLS="$test_tmp/overlap" run_migrate "$docker_home" "$docker_root" ||
    fail "an overlapping migration should leave the transfer pending"
  exec {lock_fd}<&-
  [[ ! -e $test_tmp/overlap.machine ]] || fail "the second transfer passed the account lock"

  for scenario in owner broken-owner busy; do
    mkdir -p "$test_tmp/$scenario.machine/rootless-docker"
  done
  echo "2200:other" >"$test_tmp/owner.machine/rootless-docker/migration-owner"
  echo "not an owner" >"$test_tmp/broken-owner.machine/rootless-docker/migration-owner"
  exec {lock_fd}>"$test_tmp/busy.machine/owner.lock"
  /usr/bin/flock -n "$lock_fd"
  for scenario in owner busy lost-race windows-owner windows-fault windows-late auth-failed broken-owner bus-fault target-fault; do
    status=0
    TEST_SOURCE="$scenario" TEST_CALLS="$test_tmp/$scenario" run_migrate "$docker_home" "$docker_root" \
      2>"$test_tmp/$scenario.err" || status=$?
    case "$scenario" in
      owner|busy|lost-race|windows-owner)
        (( status == 0 )) || fail "$scenario must defer before cutover" "$(cat "$test_tmp/$scenario.err")" ;;
      *) (( status != 0 )) || fail "$scenario was treated as safe to reboot" ;;
    esac
    if [[ $scenario != "windows-late" && -e $test_tmp/$scenario ]]; then
      ! grep -Eq '^(restrict|windows __migration-secure|revoked|user-enabled)' "$test_tmp/$scenario" ||
        fail "$scenario changed source access or enabled a user daemon"
    fi
    [[ ! -f $docker_home/.local/state/omarchy/rootless-docker/enabled ]] || fail "$scenario completed the transfer"
  done
  exec {lock_fd}>&-
  [[ ! -e $test_tmp/windows-owner.machine/rootless-docker/migration-owner ]] ||
    fail "an account that cannot secure Windows claimed the shared store"
  grep -qx 'windows __migration-secure' "$test_tmp/windows-late" ||
    fail "a post-claim Windows failure must be fatal even on exit 75"

  for scenario in boot-always boot-unless boot-fault; do
    status=0
    TEST_SOURCE="$scenario" TEST_CALLS="$test_tmp/$scenario" run_migrate "$docker_home" "$docker_root" \
      2>"$test_tmp/$scenario.err" || status=$?
    if [[ $scenario == "boot-fault" ]]; then
      (( status != 0 )) || fail "failed loginctl was mistaken for disabled linger"
    else
      (( status == 0 )) && grep -q "sudo loginctl enable-linger $(id -u)" "$test_tmp/$scenario.err" ||
        fail "automatic restart needs explicit linger authorization" "$(cat "$test_tmp/$scenario.err")"
    fi
    ! grep -Eq '^(restrict|windows |retired|user-enabled)' "$test_tmp/$scenario" ||
      fail "$scenario disturbed an always-on deployment"
  done
  for scenario in boot-manual boot-socket boot-linger; do
    TEST_SOURCE="$scenario" TEST_CALLS="$test_tmp/$scenario" HOME="$docker_home" \
      /usr/bin/python3 "$docker_root/default/docker/rootless/migrate.py" --preflight project-web ||
      fail "$scenario blocked compatible Docker workloads"
  done
  pass "the transfer defers only known conflicts and preserves boot availability until authorized"

  for scenario in unsupported confinement broken untrusted wrong-pid late custom-socket socket-query-fault; do
    status=0
    TEST_SOURCE="$scenario" TEST_CALLS="$test_tmp/$scenario" run_migrate "$docker_home" "$docker_root" \
      2>"$test_tmp/$scenario.err" || status=$?
    if [[ $scenario == "unsupported" || $scenario == "confinement" || $scenario == "custom-socket" ]]; then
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
  mkdir -p "$test_tmp/secondary.machine/rootless-docker"
  echo "2200:other" >"$test_tmp/secondary.machine/rootless-docker/migration-owner"
  touch "$test_tmp/secondary.machine/rootless-docker/enabled"
  TEST_SOURCE=secondary TEST_CALLS="$test_tmp/secondary" run_migrate "$test_tmp/secondary-home" "$docker_root"
  [[ -f $test_tmp/secondary-home/.local/state/omarchy/rootless-docker/enabled ]] &&
    grep -qx user-enabled "$test_tmp/secondary" &&
    ! grep -Eq '^(source|restrict|windows |revoked|retired)' "$test_tmp/secondary" ||
    fail "an additional account must initialize without touching the original owner's recovery store"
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

# sudo refuses an account outside wheel, which would leave the migration pending
# at every login, so its machine-wide steps are left to an administrator.
limited_root="$test_tmp/limited"
limited_home="$test_tmp/limited-home"
mkdir -p "$limited_root/migrations" "$limited_home" "$test_tmp/limited-bin"
ln -s "$ROOT/default" "$limited_root/default"
cat >"$limited_root/migrations/100-both.sh" <<'SH'
printf 'x\n' | sudo tee "$TEST_CALLS.machine" >/dev/null
echo own >>"$TEST_CALLS"
SH
echo 'sudo limine-entry-tool --tree | grep -q kernel' >"$limited_root/migrations/200-needs-output.sh"
cat >"$limited_root/migrations/300-exec.sh" <<'SH'
(exec sudo pacman -Syu)
echo after >>"$TEST_CALLS"
SH
cat >"$limited_root/migrations/400-package.sh" <<'SH'
omarchy-pkg-add omarchy-not-a-package
echo without-package >>"$TEST_CALLS"
SH
echo '[[ $(sudo cat /boot/x) == "absent" ]] || exit 75' >"$limited_root/migrations/500-waits.sh"
echo 'echo last >>"$TEST_CALLS"' >"$limited_root/migrations/600-last.sh"
printf '#!/bin/bash\necho people\n' >"$test_tmp/limited-bin/id"
printf '#!/bin/bash\necho wheel:x:998:owner\n' >"$test_tmp/limited-bin/getent"
chmod +x "$test_tmp/limited-bin/"*
PATH="$test_tmp/limited-bin:$sudo_bin:$stub_bin:$ROOT/bin:$PATH" TEST_SUDO_FAIL=1 TEST_SUDO_LOG="$sudo_log" \
  HOME="$limited_home" OMARCHY_PATH="$limited_root" TEST_CALLS="$test_tmp/limited-calls" TEST_DISMISSALS="$dismissals" \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/limited.out" 2>&1 || fail "a standard user's migrations finish" "$(cat "$test_tmp/limited.out")"
[[ $(<"$test_tmp/limited-calls") == $'own\nafter\nlast' && ! -e $test_tmp/limited-calls.machine ]] ||
  fail "a standard user's migration runs its own part and leaves the machine's"
[[ -f $limited_home/.local/state/omarchy/migrations/200-needs-output.sh ]] || fail "a standard user's migration that needs what sudo prints doesn't hold up the rest"
[[ -f $limited_home/.local/state/omarchy/migrations/400-package.sh ]] || fail "a standard user's migration doesn't wait for a package that may never come"
pass "a standard user's migrations leave the machine-wide steps to an administrator"
