"""Fingerprint a quiesced volume, using the caller's numeric UID/GID namespace."""

import ctypes
from contextlib import contextmanager
import errno
import hashlib
import json
import os
from pathlib import Path
import re
import stat
import sys


libc = ctypes.CDLL(None, use_errno=True)
SYS_OPENAT2 = 437  # Linux x86_64 and aarch64
RESOLVE_NO_XDEV = 0x01
# struct open_how: flags, mode, resolve. Pin even links and special files
# without opening them for I/O or crossing a mount during lookup.
ENTRY_HOW = (ctypes.c_uint64 * 3)(os.O_PATH | os.O_NOFOLLOW | os.O_CLOEXEC, 0, RESOLVE_NO_XDEV)
AT_EMPTY_PATH = 0x1000
OPEN_TREE_CLONE = 1


@contextmanager
def pinned_root(root):
    root = Path(root)
    descriptor = os.open(root, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        info = os.fstat(descriptor)
        current = root.lstat()
        if (not stat.S_ISDIR(info.st_mode) or current.st_dev != info.st_dev or
                current.st_ino != info.st_ino):
            raise RuntimeError("volume root is not a stable directory")
        yield descriptor, info.st_dev
    finally:
        os.close(descriptor)


def metadata_identity(info):
    return (
        info.st_dev, info.st_ino, info.st_mode, info.st_uid, info.st_gid,
        info.st_nlink, info.st_size, info.st_mtime_ns, info.st_ctime_ns, info.st_rdev,
    )


def object_identity(info):
    return info.st_dev, info.st_ino, stat.S_IFMT(info.st_mode)


def entry_descriptor(parent, name):
    descriptor = libc.syscall(SYS_OPENAT2, parent, os.fsencode(name), ENTRY_HOW, ctypes.sizeof(ENTRY_HOW))
    if descriptor < 0:
        error = ctypes.get_errno()
        if error == errno.EXDEV:
            raise RuntimeError("volume contains a nested mount")
        raise OSError(error, os.strerror(error), name)
    return descriptor


@contextmanager
def pinned_entry(parent, name, root_device, *, removing=False):
    descriptor = entry_descriptor(parent, name)
    try:
        info = os.fstat(descriptor)
        if info.st_dev != root_device:
            raise RuntimeError("volume contains a nested filesystem")
        directory = stat.S_ISDIR(info.st_mode)
        if directory:
            reader = os.open(".", os.O_RDONLY | os.O_DIRECTORY, dir_fd=descriptor)
            os.close(descriptor)
            descriptor = reader
        yield descriptor, info

        # Deleting children changes directory metadata, but never its identity.
        identity = object_identity if removing and directory else metadata_identity
        current = entry_descriptor(parent, name)
        try:
            if identity(os.fstat(current)) != identity(info):
                raise RuntimeError("volume changed during traversal")
        finally:
            os.close(current)
    finally:
        os.close(descriptor)


def descriptor_attributes(descriptor):
    return [(name, os.getxattr(descriptor, name).hex())
            for name in sorted(os.listxattr(descriptor))]


def fingerprint_open(root_descriptor, root_device):
    digest = hashlib.sha256()
    hardlinks = {}

    def add_row(info, relative, attributes, contents=None, link=None):
        # Unix sockets are transient process endpoints; tar does not copy them.
        if stat.S_ISSOCK(info.st_mode):
            return
        row = [str(relative), stat.S_IFMT(info.st_mode), stat.S_IMODE(info.st_mode),
               info.st_uid, info.st_gid, info.st_mtime_ns, attributes]
        if stat.S_ISREG(info.st_mode):
            first_link = hardlinks.setdefault((info.st_dev, info.st_ino), str(relative))
            row += [info.st_size, contents, first_link]
        elif stat.S_ISLNK(info.st_mode):
            row.append(link)
        elif stat.S_ISCHR(info.st_mode) or stat.S_ISBLK(info.st_mode):
            row.append(info.st_rdev)
        digest.update(json.dumps(row, ensure_ascii=True, separators=(',', ':')).encode() + b'\n')

    def visit_directory(descriptor, relative, info):
        add_row(info, relative, descriptor_attributes(descriptor))
        names = sorted(os.listdir(descriptor))
        for name in names:
            visit_entry(descriptor, name, relative / name)
        if sorted(os.listdir(descriptor)) != names:
            raise RuntimeError("volume changed while it was fingerprinted")

    def visit_entry(parent_descriptor, name, relative):
        with pinned_entry(parent_descriptor, name, root_device) as (descriptor, info):
            if stat.S_ISDIR(info.st_mode):
                visit_directory(descriptor, relative, info)
            elif stat.S_ISREG(info.st_mode):
                contents = hashlib.sha256()
                with open(f"/proc/self/fd/{descriptor}", "rb") as source:
                    if metadata_identity(os.fstat(source.fileno())) != metadata_identity(info):
                        raise RuntimeError("volume changed while it was fingerprinted")
                    for block in iter(lambda: source.read(1024 * 1024), b''):
                        contents.update(block)
                    if metadata_identity(os.fstat(source.fileno())) != metadata_identity(info):
                        raise RuntimeError("volume changed while it was fingerprinted")
                    add_row(info, relative, descriptor_attributes(source.fileno()), contents.hexdigest())
            else:
                link = os.readlink("", dir_fd=descriptor) if stat.S_ISLNK(info.st_mode) else None
                add_row(info, relative, descriptor_attributes(f"/proc/self/fd/{descriptor}"), link=link)

    root_info = os.fstat(root_descriptor)
    visit_directory(root_descriptor, Path('.'), root_info)
    return digest.hexdigest()


def fingerprint(root):
    with pinned_root(root) as (descriptor, root_device):
        return fingerprint_open(descriptor, root_device)


@contextmanager
def source_mount_namespace(root):
    # open_tree can only clone a mount belonging to the calling namespace.
    # Join dockerd's namespace for that syscall alone, not to resolve tar.
    source = re.match(r"/proc/([1-9][0-9]*)/root/", os.fspath(root))
    if not source:
        yield
        return
    with open("/proc/self/ns/mnt", "rb") as current, open(f"/proc/{source[1]}/ns/mnt", "rb") as daemon:
        if os.path.sameopenfile(current.fileno(), daemon.fileno()):
            yield
        else:
            os.setns(daemon.fileno(), os.CLONE_NEWNS)
            try:
                yield
            finally:
                os.setns(current.fileno(), os.CLONE_NEWNS)


def archive(root):
    with pinned_root(root) as (descriptor, root_device):
        fingerprint_open(descriptor, root_device)
        # GNU tar's --one-file-system misses same-device binds. Give it a
        # detached, nonrecursive clone of the validated root so even a late
        # mount cannot be followed. Only the privileged source uses --archive.
        with source_mount_namespace(root):
            tree = libc.open_tree(descriptor, b"", AT_EMPTY_PATH | OPEN_TREE_CLONE | os.O_CLOEXEC)
            if tree < 0:
                error = ctypes.get_errno()
                raise OSError(error, os.strerror(error), root)
        try:
            os.set_inheritable(tree, True)
            os.execvpe("/usr/bin/tar", [
                "/usr/bin/tar", "--format=pax", "--numeric-owner", "--sparse",
                "--acls", "--xattrs", "--xattrs-include=*", "--one-file-system",
                "-C", f"/proc/self/fd/{tree}", "-cpf", "-", ".",
            ], {"PATH": "/usr/bin", "LC_ALL": "C"})
        finally:
            os.close(tree)


def clear(root):
    with pinned_root(root) as (root_descriptor, root_device):
        def walk(parent, *, removing):
            for name in os.listdir(parent):
                with pinned_entry(parent, name, root_device, removing=removing) as (descriptor, info):
                    directory = stat.S_ISDIR(info.st_mode)
                    if directory:
                        walk(descriptor, removing=removing)
                if removing:
                    if directory:
                        os.rmdir(name, dir_fd=parent)
                    else:
                        os.unlink(name, dir_fd=parent)

        # Reject an unsafe retained tree before deleting even an ordinary
        # sibling. Recheck every lookup on the destructive pass as well.
        walk(root_descriptor, removing=False)
        walk(root_descriptor, removing=True)


def sync_filesystem(root):
    with pinned_root(root) as (descriptor, _root_device):
        if libc.syncfs(descriptor) != 0:
            error = ctypes.get_errno()
            raise OSError(error, os.strerror(error), root)


if __name__ == '__main__':
    if sys.argv[1:2] == ["--archive"] and len(sys.argv) == 3:
        archive(sys.argv[2])
    elif sys.argv[1:2] == ["--clear"] and len(sys.argv) == 3:
        clear(sys.argv[2])
    elif sys.argv[1:2] == ["--sync"] and len(sys.argv) == 3:
        sync_filesystem(sys.argv[2])
    elif len(sys.argv) == 2:
        print(fingerprint(sys.argv[1]))
    else:
        raise SystemExit("usage: volume-manifest.py [--archive|--clear|--sync] ROOT")
