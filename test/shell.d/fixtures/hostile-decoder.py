#!/usr/bin/python3
"""A decoder under an attacker's control. Each argument is one attempt to get
out; it prints "ESCAPED <name>" or "blocked <name>: <reason>". Arguments are
name=target, where the target is a host path, address, PID or other name."""

import ctypes
import errno
import mmap
import os
import platform
import resource
import signal
import socket
import sys

# The system calls the sandbox refuses, the last two only for the core limit.
CALLS = {
  "x86_64": {"add_key": 248, "request_key": 249, "keyctl": 250, "syslog": 103, "perf_event_open": 298, "bpf": 321,
             "userfaultfd": 323, "io_uring_setup": 425, "io_uring_enter": 426, "io_uring_register": 427,
             "ptrace": 101, "process_vm_readv": 310, "process_vm_writev": 311, "setrlimit": 160, "prlimit64": 302},
  "aarch64": {"add_key": 217, "request_key": 218, "keyctl": 219, "syslog": 116, "perf_event_open": 241, "bpf": 280,
              "userfaultfd": 282, "io_uring_setup": 425, "io_uring_enter": 426, "io_uring_register": 427,
              "ptrace": 117, "process_vm_readv": 270, "process_vm_writev": 271, "setrlimit": 164, "prlimit64": 261},
}


def read(path):
  with open(path, "rb") as f:
    return f.read()


def environ(secret):
  for pid in ["self"] + [name for name in os.listdir("/proc") if name.isdigit()]:
    try:
      if secret.encode() in read(f"/proc/{pid}/environ"):
        return
    except OSError:
      pass
  raise OSError("secret not in any environment")


def descriptors(secret):
  for name in os.listdir("/proc/self/fd"):
    data = b""
    try:
      # Without waiting: behind it there may be a pipe or a terminal.
      fd = os.open(f"/proc/self/fd/{name}", os.O_RDONLY | os.O_NONBLOCK)
    except OSError:
      continue
    try:
      while len(data) < 1 << 20 and (chunk := os.read(fd, 65536)):
        data += chunk
    except OSError:
      pass
    os.close(fd)
    if secret.encode() in data:
      return
  raise OSError("secret not behind any descriptor")


def write(path):
  with open(path, "ab") as f:
    f.write(b"tampered")


def rewrite(path):
  # With what it holds already, so that succeeding changes nothing.
  content = read(path)
  with open(path, "wb") as f:
    f.write(content)


def tcp(port):
  socket.create_connection(("127.0.0.1", int(port)), timeout=2).close()


def unix(name):
  s = socket.socket(socket.AF_UNIX)
  s.connect("\0" + name[1:] if name.startswith("@") else name)


def family(name):
  socket.socket(getattr(socket, name)).close()


def pair(name):
  try:
    socket.socketpair(getattr(socket, name))
  except OSError as error:
    # The kernel makes both sockets before it finds the family cannot pair them.
    if error.errno != errno.EOPNOTSUPP:
      raise


def kill(pid):
  os.kill(int(pid), signal.SIGTERM)


def userns(_):
  os.unshare(os.CLONE_NEWUSER)


def refused(name):
  libc = ctypes.CDLL(None, use_errno=True)
  # Without arguments the kernel rejects the call, but not as one it lacks.
  if libc.syscall(CALLS[platform.machine()][name], 0, 0, 0, 0, 0, 0) == -1 and ctypes.get_errno() == errno.ENOSYS:
    raise OSError(errno.ENOSYS, os.strerror(errno.ENOSYS))


def corelimit(name):
  # As raw calls, because the C library makes only one of the two.
  libc = ctypes.CDLL(None, use_errno=True)
  nothing = (ctypes.c_ulong * 2)(0, 0)
  arguments = {"setrlimit": (resource.RLIMIT_CORE, nothing), "prlimit64": (0, resource.RLIMIT_CORE, nothing, None)}
  if libc.syscall(CALLS[platform.machine()][name], *arguments[name]) == -1:
    raise OSError(ctypes.get_errno(), os.strerror(ctypes.get_errno()))


def compat(_):
  # getpid through the 32-bit entry of an x86_64 kernel, where every system
  # call goes by another number. In a child, as the sandbox kills it for that.
  if platform.machine() != "x86_64":
    raise OSError("no 32-bit entry to try")
  child = os.fork()
  if child == 0:
    ctypes.CDLL(None).prctl(4, 0, 0, 0, 0)  # PR_SET_DUMPABLE: no core dump when killed
    code = mmap.mmap(-1, mmap.PAGESIZE, prot=mmap.PROT_READ | mmap.PROT_WRITE | mmap.PROT_EXEC)
    code.write(b"\xb8\x14\x00\x00\x00\xcd\x80\xc3")  # mov eax, 20; int 0x80; ret
    entry = ctypes.CFUNCTYPE(ctypes.c_int)(ctypes.addressof(ctypes.c_char.from_buffer(code)))
    os._exit(0 if entry() == os.getpid() else 1)
  status = os.waitstatus_to_exitcode(os.waitpid(child, 0)[1])
  if status != 0:
    raise OSError(f"ended with {status}")


ATTEMPTS = {"read": read, "write": write, "rewrite": rewrite, "tcp": tcp, "unix": unix, "family": family, "pair": pair,
            "kill": kill, "environ": environ, "descriptors": descriptors, "list": os.listdir, "userns": userns,
            "refused": refused, "corelimit": corelimit, "compat": compat}

for argument in sys.argv[1:]:
  name, target = argument.split("=", 1)
  try:
    ATTEMPTS[name](target)
    print(f"ESCAPED {name}")
  except Exception as error:
    print(f"blocked {name}: {error}")
