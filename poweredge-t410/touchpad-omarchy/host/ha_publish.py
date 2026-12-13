"""Publish bytes from the unprivileged HA collector, never open its output paths."""
import grp
import json
import os
from pathlib import Path
import pwd
import stat
import subprocess
import sys
import tempfile

DEST = Path('/var/lib/touchpad-telemetry/ha-devices.json')
LEGACY = '/var/lib/touchpad-ha/ha-devices.json'
LIMIT = 8 * 1024 * 1024


def check_dir(path):
    info = path.lstat()
    # Group bits include the POSIX access ACL mask.
    if not stat.S_ISDIR(info.st_mode) or info.st_uid != 0 or info.st_mode & 0o022:
        raise ValueError(f'Expected a root-controlled directory: {path}')


def check_destination(path, *, migrate=False):
    for directory in reversed(path.parents):
        check_dir(directory)
    try:
        info = path.lstat()
    except FileNotFoundError:
        return
    if migrate and info.st_uid == 0 and stat.S_ISLNK(info.st_mode) and os.readlink(path) == LEGACY:
        path.unlink()  # Never resolve or read the legacy target.
        return
    if not (stat.S_ISREG(info.st_mode) and info.st_uid == 0 and info.st_nlink == 1
            and not stat.S_IMODE(info.st_mode) & ~0o640):
        raise ValueError(f'Refusing unexpected snapshot: {path}')


def collect_worker():
    if os.getuid() == 0:
        raise ValueError('HA collector must not run as root')
    sys.path.insert(0, '/usr/local/lib/touchpad-omarchy')
    from ha_devices import collect, aliases_from
    etc = Path('/etc/touchpad-omarchy')
    frame = collect(Path('/run/touchpad-ha-source'), aliases_from(etc / 'ha-aliases.json'),
                    aliases_from(etc / 'ha-circuits.json'))
    json.dump(frame, sys.stdout, allow_nan=False)


def collect_bytes(account):
    if not account.pw_uid or not account.pw_gid:
        raise ValueError('Use an unprivileged HA account and primary group')
    with subprocess.Popen([sys.executable, '-I', __file__, '--collect'], cwd='/',
                          user=account.pw_uid, group=account.pw_gid, extra_groups=[],
                          stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL) as proc:
        # Close on overflow rather than signalling across UIDs. The unit also
        # bounds the whole cgroup's runtime (including a stalled producer).
        with proc.stdout:
            data = proc.stdout.read(LIMIT + 1)
        if len(data) > LIMIT or not data:
            raise ValueError('Empty or oversized HA snapshot')
        if proc.wait() != 0:
            raise ValueError('HA collector failed')
        return data


def publish(path, data, desktop_uid, reader_gid):
    check_destination(path)
    with tempfile.NamedTemporaryFile(dir=path.parent, prefix='.ha-publish-', delete=False) as out:
        temp = Path(out.name)
        try:
            os.fchown(out.fileno(), -1, reader_gid)
            # Replace inherited ACLs completely before writing any snapshot bytes.
            acl = f'u::rw-,u:{desktop_uid}:r--,g::r--,m::r--,o::---'
            subprocess.run(['/usr/bin/setfacl', '--set', acl, '--', temp], check=True)
            out.write(data)
            out.flush()
            os.fsync(out.fileno())
            os.replace(temp, path)
        finally:
            temp.unlink(missing_ok=True)


if __name__ == '__main__':
    if sys.argv[1:] == ['--collect']:
        collect_worker()
    elif sys.argv[1:] == ['--migrate']:
        check_destination(DEST, migrate=True)
    elif len(sys.argv) == 3 and sys.argv[1] == '--publish':
        publish(DEST, collect_bytes(pwd.getpwnam(sys.argv[2])), int(os.environ['HA_DESKTOP_UID']),
                grp.getgrnam('touchdesk').gr_gid)
    else:
        sys.exit('Expected HA account name')
