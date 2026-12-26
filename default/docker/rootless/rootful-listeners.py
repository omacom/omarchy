"""Verify that rootful Docker accepts API connections only through its protected Unix socket."""

from contextlib import contextmanager
import json
import os
from pathlib import Path
import re
import socket
import stat
import struct
import subprocess
import sys
import time


EXPECTED_SOCKET = "/run/docker.sock"
INTERNAL_UNIX_SOCKETS = re.compile(
    r"/(?:var/)?run/docker/(?:metrics\.sock|libnetwork/[a-f0-9]+\.sock)"
)
EXPECTED_DAEMON_CONFIG = {
    "log-driver": "json-file",
    "log-opts": {"max-size": "10m", "max-file": "5"},
    # The rootful bridge exposes systemd-resolved on its gateway. RootlessKit
    # supplies the corresponding resolver inside the user network namespace.
    "dns": ["172.17.0.1"],
    "bip": "172.17.0.1/16",
}


class UnsupportedPolicy(RuntimeError):
    """An identified daemon setting that prevents automatic transfer."""


def process_start_token(proc, pid):
    try:
        record = (proc / str(pid) / "stat").read_bytes()
        # comm may itself contain spaces or closing parentheses.
        fields = record.rsplit(b") ", 1)[1].split()
        token = fields[19].decode("ascii")
    except (IndexError, OSError, UnicodeDecodeError) as error:
        raise RuntimeError("Docker process start identity cannot be verified") from error
    if (not record.startswith(f"{pid} (".encode()) or fields[0] in (b"Z", b"X") or
            not re.fullmatch(r"[1-9][0-9]{0,19}", token)):
        raise RuntimeError("Docker process start identity is invalid")
    return token


def service_identity(user):
    # Read systemd's historical realtime timestamp in microseconds, without
    # rounding to a second or parsing a localized systemctl date.
    try:
        properties = subprocess.check_output([
            "/usr/bin/busctl", "--user" if user else "--system", "get-property",
            "org.freedesktop.systemd1", "/org/freedesktop/systemd1/unit/docker_2eservice",
            "org.freedesktop.systemd1.Service", "MainPID", "ExecMainStartTimestamp",
        ], text=True)
    except (OSError, subprocess.CalledProcessError, UnicodeDecodeError) as error:
        raise RuntimeError("Docker service start identity cannot be inspected") from error
    match = re.fullmatch(r"u ([1-9][0-9]{0,9})\nt ([1-9][0-9]{0,19})\n?", properties)
    if not match or int(match[1]) <= 1:
        raise RuntimeError("Docker service has no valid main process and start time")
    return int(match[1]), int(match[2]) * 1000


@contextmanager
def docker_service(proc, user=False):
    pid, started_ns = service_identity(user)
    token = process_start_token(proc, pid)
    try:
        yield pid, token, started_ns
    finally:
        if (process_start_token(proc, pid) != token or
                service_identity(user) != (pid, started_ns)):
            raise RuntimeError("Docker service changed while its policy was inspected")


def process_start_time(token, service_start_ns):
    # /proc/PID's inode may first be created long after exec. Field 22 of
    # stat instead counts ticks since boot, including suspend. Sample realtime
    # first so sampling latency can only move the lower bound earlier.
    ticks = os.sysconf("SC_CLK_TCK")
    now_ns = time.time_ns()
    uptime_ns = time.clock_gettime_ns(time.CLOCK_BOOTTIME)
    if ticks <= 0 or not 0 < service_start_ns <= now_ns or not 0 < uptime_ns < now_ns:
        raise RuntimeError("Docker service start time cannot be verified")
    elapsed_ns = int(token) * 1_000_000_000 // ticks
    if not 0 < elapsed_ns <= uptime_ns:
        raise RuntimeError("Docker process start time is invalid")
    # A realtime clock step must not make a later configuration look older.
    # Require it to predate both dockerd and systemd's recorded service start
    # (the parent RootlessKit process for the user service).
    return min(service_start_ns, now_ns - uptime_ns + elapsed_ns)


def parse_daemon_config(payload):
    def unique_keys(pairs):
        result = dict(pairs)
        if len(result) != len(pairs):
            raise RuntimeError("Docker daemon configuration contains duplicate keys")
        return result

    def invalid_number(value):
        raise RuntimeError("Docker daemon configuration contains an invalid number")

    try:
        configured = json.loads(payload.decode("utf-8"), object_pairs_hook=unique_keys,
                                parse_constant=invalid_number)
    except ValueError as error:
        raise RuntimeError("Docker daemon configuration is unreadable") from error
    if not isinstance(configured, dict):
        raise RuntimeError("Docker daemon configuration must be an object")
    return configured


def process_socket_inodes(pid, proc=Path("/proc")):
    if not isinstance(pid, int) or pid <= 1:
        raise RuntimeError("rootful Docker has no valid main process")
    inodes = set()
    try:
        descriptors = (proc / str(pid) / "fd").iterdir()
        for descriptor in descriptors:
            try:
                target = os.readlink(descriptor)
            except FileNotFoundError:
                continue
            match = re.fullmatch(r"socket:\[(\d+)]", target)
            if match:
                inodes.add(match.group(1))
    except FileNotFoundError as error:
        raise RuntimeError("rootful Docker process disappeared while its listeners were checked") from error
    return inodes


def unix_listeners(pid, inodes, proc=Path("/proc")):
    listeners = []
    for line in (proc / str(pid) / "net/unix").read_text().splitlines()[1:]:
        fields = line.split(maxsplit=7)
        if (len(fields) >= 7 and fields[3] == "00010000" and fields[4] == "0001" and
                fields[6] in inodes):
            listeners.append(fields[7] if len(fields) == 8 else "")
    return listeners


def has_tcp_listener(pid, inodes, proc=Path("/proc")):
    for table in ("net/tcp", "net/tcp6"):
        for line in (proc / str(pid) / table).read_text().splitlines()[1:]:
            fields = line.split()
            if len(fields) > 9 and fields[3] == "0A" and fields[9] in inodes:
                return True
    return False


def trusted_configuration(pid, config_path, started_ns, proc, filesystem, trusted_uid):
    if config_path != "/etc/docker/daemon.json":
        raise UnsupportedPolicy("rootful Docker uses a custom configuration path")
    root = Path(filesystem) if filesystem is not None else proc / str(pid) / "root"
    try:
        root_flags = os.O_RDONLY | os.O_DIRECTORY
        if filesystem is not None:
            root_flags |= os.O_NOFOLLOW
        root_fd = os.open(root, root_flags)
    except OSError as error:
        raise RuntimeError("rootful Docker mount namespace cannot be opened safely") from error
    descriptors = [root_fd]
    try:
        root_metadata = os.fstat(root_fd)
        if (not stat.S_ISDIR(root_metadata.st_mode) or root_metadata.st_uid != trusted_uid or
                root_metadata.st_mode & 0o022):
            raise RuntimeError("rootful Docker mount namespace has an unsafe root")
        parent_fd = root_fd
        for component in ("etc", "docker"):
            descriptor = os.open(
                component, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW,
                dir_fd=parent_fd,
            )
            descriptors.append(descriptor)
            metadata = os.fstat(descriptor)
            if (not stat.S_ISDIR(metadata.st_mode) or metadata.st_uid != trusted_uid or
                    metadata.st_mode & 0o022):
                raise RuntimeError("rootful Docker configuration has an unsafe parent")
            parent_fd = descriptor
        descriptor = os.open(
            "daemon.json", os.O_RDONLY | os.O_NONBLOCK | os.O_NOFOLLOW, dir_fd=parent_fd,
        )
        descriptors.append(descriptor)
        metadata = os.fstat(descriptor)
        if (not stat.S_ISREG(metadata.st_mode) or metadata.st_uid != trusted_uid or
                metadata.st_mode & 0o022 or metadata.st_ctime_ns <= 0):
            raise RuntimeError("rootful Docker daemon configuration is not trusted")
        with os.fdopen(os.dup(descriptor), "rb") as source:
            configured = parse_daemon_config(source.read())
        latest = os.fstat(descriptor)
        if ((latest.st_dev, latest.st_ino, latest.st_mode, latest.st_uid,
             latest.st_gid, latest.st_size, latest.st_mtime_ns, latest.st_ctime_ns) !=
                (metadata.st_dev, metadata.st_ino, metadata.st_mode, metadata.st_uid,
                 metadata.st_gid, metadata.st_size, metadata.st_mtime_ns, metadata.st_ctime_ns)):
            raise RuntimeError("rootful Docker daemon configuration changed while it was read")
    except OSError as error:
        raise RuntimeError("rootful Docker daemon configuration cannot be read safely") from error
    finally:
        for descriptor in reversed(descriptors):
            os.close(descriptor)
    if metadata.st_ctime_ns >= started_ns:
        raise UnsupportedPolicy(
            "rootful Docker configuration changed after the daemon started; "
            "restart Docker or reboot when safe for running workloads"
        )
    return configured


def daemon_configuration(pid, started_ns, proc, filesystem, trusted_uid):
    try:
        arguments = (proc / str(pid) / "cmdline").read_bytes().split(b"\0")
        arguments = [argument.decode() for argument in arguments if argument]
        executable = os.readlink(proc / str(pid) / "exe")
    except (FileNotFoundError, PermissionError, UnicodeDecodeError) as error:
        raise RuntimeError("rootful Docker daemon process cannot be inspected") from error
    if arguments and arguments[0] == "/usr/bin/dockerd" and executable == "/usr/bin/dockerd (deleted)":
        raise UnsupportedPolicy(
            "the running Docker executable was replaced; restart Docker or reboot when safe for running workloads"
        )
    if (not arguments or arguments[0] != "/usr/bin/dockerd" or
            executable != "/usr/bin/dockerd"):
        raise RuntimeError("rootful Docker does not use the packaged daemon executable")
    hosts = []
    config_path = "/etc/docker/daemon.json"
    index = 1
    while index < len(arguments):
        argument = arguments[index]
        if argument in ("-H", "--host"):
            index += 1
            if index >= len(arguments):
                raise RuntimeError("rootful Docker has an incomplete host option")
            hosts.append(arguments[index])
        elif argument.startswith("-H=") or argument.startswith("--host="):
            hosts.append(argument.split("=", 1)[1])
        elif argument in ("--config-file",):
            index += 1
            if index >= len(arguments):
                raise RuntimeError("rootful Docker has an incomplete config-file option")
            config_path = arguments[index]
        elif argument.startswith("--config-file="):
            config_path = argument.split("=", 1)[1]
        elif argument == "--containerd":
            index += 1
            if index >= len(arguments):
                raise RuntimeError("rootful Docker has an incomplete containerd option")
            if arguments[index] != "/run/containerd/containerd.sock":
                raise UnsupportedPolicy("rootful Docker uses a custom containerd service")
        elif argument.startswith("--containerd="):
            if argument.split("=", 1)[1] != "/run/containerd/containerd.sock":
                raise UnsupportedPolicy("rootful Docker uses a custom containerd service")
        else:
            # Daemon flags such as --init, --dns, and --default-ulimit can
            # change a container without appearing in docker inspect.
            raise UnsupportedPolicy(f"rootful Docker uses an unsupported daemon option: {argument}")
        index += 1

    configured = trusted_configuration(pid, config_path, started_ns, proc, filesystem, trusted_uid)
    file_hosts = configured.get("hosts", [])
    if not isinstance(file_hosts, list) or any(not isinstance(host, str) for host in file_hosts):
        raise RuntimeError("rootful Docker has an invalid hosts configuration")
    if hosts and file_hosts:
        raise RuntimeError("rootful Docker has conflicting host configuration")
    workload_config = {key: value for key, value in configured.items() if key != "hosts"}
    if workload_config != EXPECTED_DAEMON_CONFIG:
        raise UnsupportedPolicy(
            "rootful Docker has custom workload defaults; restore Omarchy's daemon.json or migrate containers explicitly"
        )
    return hosts or file_hosts or ["unix:///var/run/docker.sock"]


def unix_peer_credentials(path):
    connection = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    try:
        connection.connect(path)
        payload = connection.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED,
                                        struct.calcsize("3i"))
    except OSError as error:
        raise RuntimeError("rootful Docker API endpoint cannot be identified") from error
    finally:
        connection.close()
    return struct.unpack("3i", payload)


def verify(pid, proc=Path("/proc"), filesystem=None, trusted_uid=0,
           peer_credentials=unix_peer_credentials):
    with docker_service(proc) as (main_pid, token, service_start_ns):
        if pid != main_pid:
            raise RuntimeError("rootful Docker service no longer owns the supplied process")
        started_ns = process_start_time(token, service_start_ns)
        return verify_listeners(pid, started_ns, proc, filesystem, trusted_uid, peer_credentials)


def verify_listeners(pid, started_ns, proc, filesystem, trusted_uid, peer_credentials):
    inodes = process_socket_inodes(pid, proc)
    listeners = unix_listeners(pid, inodes, proc)
    hosts = daemon_configuration(pid, started_ns, proc, filesystem, trusted_uid)
    safe_hosts = (["fd://"], ["unix:///run/docker.sock"], ["unix:///var/run/docker.sock"])
    if hosts not in safe_hosts:
        raise UnsupportedPolicy("rootful Docker uses custom API hosts; remove them before automatic migration")
    if (has_tcp_listener(pid, inodes, proc) or
            listeners.count(EXPECTED_SOCKET) != 1 or
            any(path != EXPECTED_SOCKET and not INTERNAL_UNIX_SOCKETS.fullmatch(path)
                for path in listeners)):
        raise RuntimeError("rootful Docker has a custom API listener; remove it before automatic migration")
    endpoint = f"/proc/{pid}/root{EXPECTED_SOCKET}"
    peer_pid, peer_uid, _peer_gid = peer_credentials(endpoint)
    # A daemon-created socket reports dockerd. A systemd-activated socket can
    # report PID 1, whose root-owned endpoint is separately pinned to the
    # verified docker.socket unit by the migration shell.
    if peer_uid != 0 or peer_pid not in (1, pid):
        raise RuntimeError("rootful Docker API endpoint belongs to a different process")
    if peer_pid == 1:
        try:
            peer_executable = os.readlink(proc / "1/exe")
        except OSError as error:
            raise RuntimeError("rootful Docker socket activator cannot be identified") from error
        if peer_executable != "/usr/lib/systemd/systemd":
            raise RuntimeError("rootful Docker API endpoint has an unexpected socket activator")
    return f"unix://{endpoint}"


def main():
    if len(sys.argv) != 2 or not sys.argv[1].isdigit():
        raise SystemExit("usage: rootful-listeners.py DOCKER_PID")
    try:
        print(verify(int(sys.argv[1])))
    except (OSError, RuntimeError) as error:
        print(f"Rootful Docker listener verification failed: {error}", file=sys.stderr)
        return os.EX_TEMPFAIL if isinstance(error, UnsupportedPolicy) else 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
