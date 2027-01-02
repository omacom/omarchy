#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
python3 - "$ROOT/install/helpers/rootless-docker.sh" <<'PY'
from pathlib import Path
from types import SimpleNamespace
import fcntl
import os
import tempfile
import sys


helper = Path(sys.argv[1]).read_text()
embedded = helper.split("<<'PY'\n", 1)[1].split("\nPY\n", 1)[0]
definitions = embedded.rsplit("\nmain()", 1)[0]
namespace = {"__name__": "rootless_docker_subid_test"}
exec(compile(definitions, sys.argv[1], "exec"), namespace)
ensure_range = namespace["ensure_range"]
assigned_uids = namespace["assigned_uids"]
assigned_gids = namespace["assigned_gids"]
include_ranges_from = namespace["include_ranges_from"]
account = SimpleNamespace(pw_name="migration-user", pw_uid=1000, pw_gid=1000)


with tempfile.TemporaryDirectory() as directory:
    run = Path(directory) / "run"
    run.mkdir()
    parent = run / "lock"
    lock = parent / "omarchy-rootless-docker-subids.lock"
    subid_lock = namespace["subid_lock"]
    # Fresh arch-chroot: no tmpfiles-created lock directory yet.
    with subid_lock(run, os.getuid()), lock.open() as contender:
        try:
            fcntl.flock(contender, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            pass
        else:
            raise AssertionError("a second allocator could enter the locked section")
    parent.chmod(0o750)
    with subid_lock(run, os.getuid()):
        assert parent.stat().st_mode & 0o777 == 0o750
    lock.unlink()
    for unsafe in (parent, run):
        unsafe.chmod(0o777)
        try:
            with subid_lock(run, os.getuid()):
                raise AssertionError("a writable lock ancestor was accepted")
        except SystemExit:
            assert not lock.exists()
        unsafe.chmod(0o755)
    parent.rmdir()
    parent.symlink_to(Path(directory))
    try:
        with subid_lock(run, os.getuid()):
            raise AssertionError("a symlinked lock directory was accepted")
    except NotADirectoryError:
        assert not lock.exists()
print("ok - subordinate-ID allocation serializes in a fresh /run and rejects unsafe parents")


def expect_rejection(contents, assigned, message):
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "subids"
        path.write_text(contents)
        try:
            ensure_range(account, str(path), "--add-subuids", lambda ranges: assigned,
                         usermod="/bin/false")
        except SystemExit as error:
            assert message in str(error)
        else:
            raise AssertionError(f"unsafe subordinate IDs were accepted: {contents!r}")


expect_rejection("migration-user:0:65536\n", {0, 1000}, "intersects a host identity")
expect_rejection("alice:100000:65536\n", {0, 1000, 120000}, "intersects a host identity")
expect_rejection(
    "alice:100000:65536\nbob:150000:65536\n", {0, 1000}, "overlapping subordinate-ID ranges",
)

for assigned in ({0, 1000, 120000}, {0, 1000, 165535}):
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "subids"
        path.write_text("")

        def allocate(arguments, check):
            assert check is True
            start, end = map(int, arguments[2].split("-"))
            path.write_text(f"migration-user:{start}:{end - start + 1}\n")

        namespace["subprocess"].run = allocate
        ensure_range(account, str(path), "--add-subuids", lambda ranges: assigned,
                     usermod="/usr/bin/usermod")
        _name, start, count = path.read_text().strip().split(":")
        start, count = int(start), int(count)
        assert count == 65536
        assert all(not start <= identity < start + count for identity in assigned)

with tempfile.TemporaryDirectory() as directory:
    path = Path(directory) / "subids"
    path.write_text("")
    identity_sets = iter(({0, 1000}, {0, 1000, 120000}))

    def allocate_before_nss_change(arguments, check):
        path.write_text("migration-user:100000:65536\n")

    namespace["subprocess"].run = allocate_before_nss_change
    try:
        ensure_range(account, str(path), "--add-subgids", lambda ranges: next(identity_sets),
                     usermod="/usr/bin/usermod")
    except SystemExit as error:
        assert "intersects a host identity" in str(error)
    else:
        raise AssertionError("an NSS identity added during subordinate-ID allocation was missed")

foreign_account = SimpleNamespace(pw_name="foreign-user", pw_uid=110000, pw_gid=120000)
namespace["pwd"].getpwall = lambda: [foreign_account]
namespace["grp"].getgrall = lambda: []
namespace["os"].getgrouplist = lambda name, primary: [primary, 140000] if name == "foreign-user" else [primary]
foreign_primary_gids = lambda ranges: assigned_gids(account, ranges)
assert {120000, 140000} < foreign_primary_gids([])
with tempfile.TemporaryDirectory() as directory:
    path = Path(directory) / "subgids"
    path.write_text("")

    def allocate_around_foreign_primary_gid(arguments, check):
        start, end = map(int, arguments[2].split("-"))
        path.write_text(f"migration-user:{start}:{end - start + 1}\n")

    namespace["subprocess"].run = allocate_around_foreign_primary_gid
    ensure_range(account, str(path), "--add-subgids", foreign_primary_gids,
                 usermod="/usr/bin/usermod")
    _name, start, count = path.read_text().strip().split(":")
    start, count = int(start), int(count)
    assert all(not start <= identity < start + count for identity in (120000, 140000))

high_account = SimpleNamespace(pw_name="directory-user", pw_uid=120000, pw_gid=130000)
namespace["pwd"].getpwall = lambda: []
namespace["grp"].getgrall = lambda: []
namespace["os"].getgrouplist = lambda name, primary: [primary, 140000]
assert assigned_uids(high_account, []) == {0, 120000}
assert assigned_gids(high_account, []) == {0, 130000, 140000}
for assigned_ids, option in (
        (lambda ranges: assigned_uids(high_account, ranges), "--add-subuids"),
        (lambda ranges: assigned_gids(high_account, ranges), "--add-subgids")):
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "subids"
        path.write_text("")

        def allocate_for_non_enumerated_account(arguments, check):
            start, end = map(int, arguments[2].split("-"))
            path.write_text(f"directory-user:{start}:{end - start + 1}\n")

        namespace["subprocess"].run = allocate_for_non_enumerated_account
        ensure_range(high_account, str(path), option, assigned_ids,
                     usermod="/usr/bin/usermod")
        _name, start, count = path.read_text().strip().split(":")
        start, count = int(start), int(count)
        assert all(not start <= identity < start + count for identity in assigned_ids([]))

hidden_account = SimpleNamespace(pw_name="hidden-user", pw_uid=150000, pw_gid=170000)
namespace["pwd"].getpwall = lambda: []

def hidden_by_name(name):
    if name == hidden_account.pw_name:
        return hidden_account
    raise KeyError(name)


def hidden_by_uid(uid):
    if uid == hidden_account.pw_uid:
        return hidden_account
    raise KeyError(uid)


namespace["pwd"].getpwnam = hidden_by_name
namespace["pwd"].getpwuid = hidden_by_uid
namespace["os"].getgrouplist = lambda name, primary: [primary, 140000] if name == "hidden-user" else [primary]
for owner in (hidden_account.pw_name, str(hidden_account.pw_uid)):
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "subgids"
        path.write_text(f"{owner}:100000:65536\n")
        try:
            ensure_range(
                account, str(path), "--add-subgids",
                lambda ranges: assigned_gids(account, ranges), usermod="/bin/false",
            )
        except SystemExit as error:
            assert "intersects a host identity" in str(error)
        else:
            raise AssertionError("a non-enumerated subordinate-ID owner group was missed")

for current_kind, other_kind, option, assigned_ids, protected in (
        ("subuid", "subgid", "--add-subuids", assigned_uids, {hidden_account.pw_uid}),
        ("subgid", "subuid", "--add-subgids", assigned_gids, {hidden_account.pw_gid, 140000})):
    with tempfile.TemporaryDirectory() as directory:
        current_path = Path(directory) / current_kind
        other_path = Path(directory) / other_kind
        current_path.write_text("")
        other_path.write_text(f"{hidden_account.pw_name}:300000:65536\n")

        def allocate_with_cross_file_owner(arguments, check):
            start, end = map(int, arguments[2].split("-"))
            current_path.write_text(f"migration-user:{start}:{end - start + 1}\n")

        namespace["subprocess"].run = allocate_with_cross_file_owner
        cross_file_ids = lambda ranges: assigned_ids(
            account, include_ranges_from(ranges, str(other_path)),
        )
        ensure_range(account, str(current_path), option, cross_file_ids,
                     usermod="/usr/bin/usermod")
        _name, start, count = current_path.read_text().strip().split(":")
        start, count = int(start), int(count)
        assert all(not start <= identity < start + count for identity in protected)
PY
pass "subordinate ID ranges exclude current and newly observed NSS identities"

home="$test_dir/home"
mkdir -p "$home/.local/state/omarchy/rootless-docker"
touch "$home/.local/state/omarchy/rootless-docker/enabled"
generator="$ROOT/default/systemd/user-environment-generators/60-omarchy-rootless-docker"
expected="DOCKER_HOST=unix://$test_dir/runtime/docker.sock"
actual=$(HOME="$home" XDG_RUNTIME_DIR="$test_dir/runtime" "$generator")
[[ $actual == "$expected" ]] || fail "the rootless Docker API endpoint is exported" "$actual"
rm "$home/.local/state/omarchy/rootless-docker/enabled"
[[ -z $(HOME="$home" XDG_RUNTIME_DIR="$test_dir/runtime" "$generator") ]] ||
  fail "the API endpoint stays unchanged before migration completes"
pass "the Docker endpoint activates only after rootless setup completes"

(
  export OMARCHY_INSTALL="$test_dir/install" OMARCHY_INSTALL_USER=alice
  mkdir -p "$OMARCHY_INSTALL/helpers"
  printf 'rootless_docker_ensure_subids() { echo "subids:$1"; }\n' >"$OMARCHY_INSTALL/helpers/rootless-docker.sh"
  install() { echo "${!#}"; }

  OMARCHY_FIRST_INSTALL=0 OMARCHY_UPGRADE=1 source "$ROOT/install/config/docker.sh" >"$test_dir/upgrade"
  [[ ! -s $test_dir/upgrade ]] || fail "upgrade setup must leave rootful workloads pending"
  OMARCHY_FIRST_INSTALL=1 OMARCHY_UPGRADE=0 source "$ROOT/install/config/docker.sh" >"$test_dir/new"
  grep -Fxq 'subids:alice' "$test_dir/new" || fail "fresh Docker setup initializes the account"
  grep -Fxq /var/lib/omarchy/rootless-docker/enabled "$test_dir/new" || fail "fresh Docker setup initializes the machine"
)
pass "only fresh setup publishes machine readiness without migrating the rootful store"

first_run() (
  export HOME="$home"
  systemctl() { printf '%s\n' "$*"; }
  omarchy-input-method() { :; }
  omarchy-hook-install() { :; }
  source "$ROOT/install/user/first-run/enable-user-units.sh"
)
first_run >"$test_dir/uninitialized"
if grep -Fq docker.service "$test_dir/uninitialized"; then
  fail "first login must not enable or start Docker for an uninitialized account"
fi
touch "$home/.local/state/omarchy/rootless-docker/enabled"
first_run >"$test_dir/initialized"
grep -Fxq -- '--user enable --no-reload docker.service' "$test_dir/initialized" || fail "initialized user enables Docker"
grep -Fxq -- '--user start docker.service' "$test_dir/initialized" || fail "initialized user starts Docker"
pass "first login starts Docker only for an initialized account"

# The account check must precede any privileged VM repair. Use the actual
# Compose reader and owner classification, with only fixture accounts and API.
(
  export HOME="$test_dir/vm-home" OMARCHY_WINDOWS_DIR="$test_dir/vm"
  mkdir -p "$HOME/.config/windows" "$OMARCHY_WINDOWS_DIR"
  omarchy-hw-x86() { return 0; }
  source "$ROOT/bin/omarchy-windows-vm" help >/dev/null
  (
    ln -s "$HOME" "$test_dir/linked-home"
    export HOME="$test_dir/linked-home"
    source "$ROOT/bin/omarchy-windows-vm" help >/dev/null
    priv() { local action=$1; shift; "__priv_$action" "$@"; }
    preflight_windows_migration - || fail "a linked home blocked an upgrade without a Windows VM"
    __priv_preflight - legacy 2>/dev/null && fail "a linked home passed the legacy mount check"
    ln -s missing "$COMPOSE_FILE"
    preflight_windows_migration - 2>/dev/null && fail "a broken Compose link was treated as an absent VM"
    rm "$COMPOSE_FILE"
  )
  resolve_caller() {
    CALLER_UID=1000 USERS_DIR="$RUNTIME_DIR/mounts/users"
    EXPECTED_STORAGE="$USERS_DIR/1000/storage" EXPECTED_SHARED="$USERS_DIR/1000/shared"
    LEGACY_STORAGE="$HOME/.windows" LEGACY_SHARED="$HOME/Windows"
    OLD_EXPECTED_STORAGE="$test_dir/old/storage" OLD_EXPECTED_SHARED="$test_dir/old/shared"
  }
  getent() {
    [[ $* == "passwd 2000" ]] || return 1
    echo "other:x:2000:2000::/home/other:/bin/bash"
  }
  priv() {
    [[ $1 == "preflight" ]] || return 1
    __priv_preflight "$2" "$3"
  }
  check_preflight() {
    local status=0
    preflight_windows_migration "${2:--}" 2>"$test_dir/preflight.err" || status=$?
    ((status == $1)) || fail "unexpected Windows preflight status: $status, expected $1" "$(cat "$test_dir/preflight.err")"
  }
  check_preflight 0
  cat >"$LEGACY_COMPOSE_FILE" <<'LEG'
      RAM_SIZE: "4G"
      CPU_CORES: "2"
      DISK_SIZE: "64G"
      USERNAME: "legacyuser"
      PASSWORD: "ambiguous\tvalue"
LEG
  check_preflight 75
  grep -q 'omarchy-windows-vm install' "$test_dir/preflight.err" || fail "legacy settings require user guidance"
  sed -i 's/ambiguous.*$/escaped$$value"/' "$LEGACY_COMPOSE_FILE"
  check_preflight 0
  echo '      TZ: ""' >>"$LEGACY_COMPOSE_FILE"
  check_preflight 75
  sed -i '/TZ:/d' "$LEGACY_COMPOSE_FILE"
  [[ -f $LEGACY_COMPOSE_FILE && ! -e $COMPOSE_FILE && ! -e $CREDENTIALS_FILE && ! -e $HOME/.windows ]] ||
    fail "preflight changed the legacy VM, credentials or data directories"

  resolve_caller
  printf '  - %s/2000/storage:/storage\n  - %s/2000/shared:/shared\n' "$USERS_DIR" "$USERS_DIR" >"$COMPOSE_FILE"
  check_preflight 75
  sed -i 's|2000/shared|1000/shared|' "$COMPOSE_FILE"
  check_preflight 1
  sed -i 's|2000/storage|1000/storage|' "$COMPOSE_FILE"
  check_preflight 0
  vm_id=$(printf '%064d' 1)
  docker() {
    [[ $* == "inspect --type container omarchy-windows" ]] || return 1
    cat <<JSON
[{"Id":"$vm_id","Name":"/omarchy-windows",
  "Config":{"Image":"dockurr/windows","Labels":{"com.docker.compose.project":"windows","com.docker.compose.service":"windows"}},
  "Mounts":[{"Type":"bind","Source":"$USERS_DIR/2000/storage","Destination":"/storage"},
            {"Type":"bind","Source":"$USERS_DIR/2000/shared","Destination":"/shared"}]}]
JSON
  }
  check_preflight 1 "$vm_id"
  rm "$COMPOSE_FILE"
  check_preflight 75 "$vm_id"
  check_preflight 1 "$(printf '%064d' 2)"
  priv() { return 75; }
  check_preflight 1
)
pass "only a verified foreign Windows owner or incompatible legacy settings defer account setup"

(
  export HOME="$home" XDG_RUNTIME_DIR="$test_dir/runtime" OMARCHY_PATH="$test_dir/client"
  export DOCKER_CONTEXT=remote DOCKER_HOST=tcp://remote:2375
  mkdir -p "$OMARCHY_PATH/default/docker/rootless" "$test_dir/bin" "$test_dir/machine"
  sed "s|/var/lib/omarchy/rootless-docker|$test_dir/machine|g" "$ROOT/default/docker/rootless/client.sh" >"$OMARCHY_PATH/default/docker/rootless/client.sh"
  for cmd in docker lazydocker sudo; do
    printf '#!/bin/bash\nprintf "%%s|%%s|%%s|%%s\\n" "${0##*/}" "$DOCKER_HOST" "${DOCKER_CONTEXT:-}" "$*"\n' >"$test_dir/bin/$cmd"
  done
  chmod +x "$test_dir/bin/"*
  export PATH="$test_dir/bin:$PATH"
  tui="$ROOT/bin/omarchy-launch-docker-tui"
  dbs="$ROOT/bin/omarchy-install-docker-dbs"
  [[ $("$tui") == "lazydocker|unix://$XDG_RUNTIME_DIR/docker.sock||" ]] || fail "TUI selects the local user daemon"
  databases=$("$dbs" Redis postgresql)
  [[ $databases == *"docker|unix://$XDG_RUNTIME_DIR/docker.sock||run "*"127.0.0.1:6379:6379 "* &&
     $databases == *"docker|unix://$XDG_RUNTIME_DIR/docker.sock||run "*"127.0.0.1:5432:5432 "* ]] ||
    fail "database installer publishes each selection on the local user daemon's loopback" "$databases"
  if "$dbs" "redis --privileged"; then fail "database installer must reject unknown selections"; fi
  rm "$home/.local/state/omarchy/rootless-docker/enabled"
  [[ $("$tui") == "sudo|unix:///run/docker.sock||/usr/bin/env DOCKER_HOST=unix:///run/docker.sock /usr/bin/lazydocker" ]] || fail "pending TUI authenticates"
  [[ $("$dbs" Redis) == *"sudo|unix:///run/docker.sock||/usr/bin/docker --host unix:///run/docker.sock run "* ]] || fail "pending database installer authenticates"
  touch "$test_dir/machine/migration-owner"
  if "$dbs" Redis; then fail "database installer must not create workloads in a claimed store"; fi
  touch "$test_dir/machine/enabled"
  if "$tui"; then fail "uninitialized accounts must not open the recovery store"; fi
)
pass "Docker clients retain authenticated preflight access without adopting a claimed store"

listener_verifier="$ROOT/default/docker/rootless/rootful-listeners.py"
python3 - "$listener_verifier" <<'PY'
from contextlib import redirect_stderr, redirect_stdout
import importlib.util
import io
import json
import os
from pathlib import Path
import sys
import tempfile
from unittest.mock import patch

spec = importlib.util.spec_from_file_location("rootful_listeners", sys.argv[1])
listeners = importlib.util.module_from_spec(spec)
spec.loader.exec_module(listeners)

with tempfile.TemporaryDirectory() as directory:
    proc = Path(directory)
    (proc / "etc/docker").mkdir(parents=True)
    config = proc / "etc/docker/daemon.json"
    config.write_bytes((Path(os.environ["ROOT"]) / "etc/docker/daemon.json").read_bytes())
    config_ns = config.stat().st_ctime_ns
    # The first proc lookup can allocate an inode *after* a stock config
    # replaced the one loaded by an already running daemon.
    descriptors = proc / "4242/fd"
    descriptors.mkdir(parents=True)
    (proc / "4242/net").mkdir()
    clock_ticks = os.sysconf("SC_CLK_TCK")
    second = 1_000_000_000
    boot_ns = config_ns - 10 * second
    (proc / "stat").write_text(f"btime {boot_ns // second}\n")

    def process_started(seconds):
        (proc / "4242/stat").write_text(
            "4242 (dockerd) S " + " ".join(["0"] * 18) + f" {seconds * clock_ticks}\n"
        )

    process_started(20)
    (proc / "4242/cmdline").write_bytes(b"/usr/bin/dockerd\0-H\0fd://\0")
    (proc / "4242/exe").symlink_to("/usr/bin/dockerd")
    os.symlink("socket:[101]", descriptors / "3")
    (proc / "4242/net/unix").write_text(
        "Num RefCount Protocol Flags Type St Inode Path\n"
        "00000000: 00000002 00000000 00010000 0001 01 101 /run/docker.sock\n"
    )
    tcp_header = "sl local_address rem_address st tx_queue rx_queue tr tm->when retrnsmt uid timeout inode\n"
    (proc / "4242/net/tcp").write_text(tcp_header)
    (proc / "4242/net/tcp6").write_text(tcp_header)
    peer = lambda _endpoint: (4242, 0, 0)
    verify = listeners.verify

    def check_status(status, credentials=peer, service_ns=boot_ns + 20 * second):
        output, errors = io.StringIO(), io.StringIO()
        with patch.object(listeners.subprocess, "check_output", return_value=f"u 4242\nt {service_ns // 1000}\n"), \
             patch.object(listeners.time, "time_ns", return_value=boot_ns + 30 * second), \
             patch.object(listeners.time, "clock_gettime_ns", return_value=30 * second), \
             patch.object(sys, "argv", ["rootful-listeners.py", "4242"]), \
             patch.object(listeners, "verify", lambda pid: verify(pid, proc, proc, os.getuid(), credentials)), \
             redirect_stdout(output), redirect_stderr(errors):
            assert listeners.main() == status, errors.getvalue()
        assert output.getvalue() == ("unix:///proc/4242/root/run/docker.sock\n" if not status else "")
        return errors.getvalue()

    check_status(0)
    check_status(1, lambda _endpoint: (9999, 0, 0))

    process_started(5)
    assert "restart Docker" in check_status(os.EX_TEMPFAIL, service_ns=boot_ns + 5 * second)
    assert "restart Docker" in check_status(os.EX_TEMPFAIL)
    process_started(10)
    assert "restart Docker" in check_status(os.EX_TEMPFAIL)
    process_started(20)
    check_status(0, service_ns=config_ns + 1_000_000)
    assert "restart Docker" in check_status(os.EX_TEMPFAIL, service_ns=boot_ns + 5 * second)
    check_status(1, service_ns=0)
    process_started(31)
    check_status(1)
    process_started(20)

    def replaced_daemon(endpoint):
        process_started(21)
        return peer(endpoint)

    assert "service changed" in check_status(1, replaced_daemon)
    process_started(20)
    trusted_config = proc / "etc/docker/daemon.trusted.json"
    config.replace(trusted_config)
    config.symlink_to(trusted_config)
    check_status(1)
    config.unlink()
    trusted_config.replace(config)

    os.symlink("socket:[102]", descriptors / "4")
    (proc / "4242/net/tcp").write_text(
        tcp_header +
        "0: 0100007F:0947 00000000:0000 0A 00000000:00000000 00:00000000 00000000 0 0 102\n"
    )
    check_status(1)
    (proc / "4242/net/tcp").write_text(tcp_header)
    check_status(0)
    config.write_text("null")
    check_status(1)
    for key, value in (
            ("runtimes", {"nvidia": {"args": [], "path": "nvidia-container-runtime"}}),
            ("init", True),
            ("dns", ["203.0.113.53"]),
            ("default-ulimits", {"nofile": {"Soft": 64, "Hard": 64}}),
            ("default-stop-timeout", 321)):
        configured = dict(listeners.EXPECTED_DAEMON_CONFIG)
        configured[key] = value
        (proc / "etc/docker/daemon.json").write_text(json.dumps(configured))
        assert "custom workload defaults" in check_status(os.EX_TEMPFAIL)
    config.write_text(json.dumps(listeners.EXPECTED_DAEMON_CONFIG))
    (proc / "4242/exe").unlink()
    (proc / "4242/exe").symlink_to("/usr/local/bin/dockerd")
    check_status(1)
    (proc / "4242/exe").unlink()
    (proc / "4242/exe").symlink_to("/usr/bin/dockerd (deleted)")
    assert "restart Docker" in check_status(os.EX_TEMPFAIL)
    (proc / "4242/exe").unlink()
    (proc / "4242/exe").symlink_to("/usr/bin/dockerd")
    (proc / "4242/cmdline").write_bytes(b"/usr/bin/dockerd\0-H\0fd://\0--init=true\0")
    check_status(os.EX_TEMPFAIL)
print("ok - listener verification accepts only the protected rootful Unix socket")
PY
pass "rootful Docker listener verification rejects extra API endpoints"
