#!/usr/bin/python3
"""A decoder under an attacker's control. Each argument is one attempt to get
out; it prints "ESCAPED <name>" or "blocked <name>: <reason>". Arguments are
name=target, where the target is a host path, address or PID."""

import os
import signal
import socket
import sys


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
  for fd in os.listdir("/proc/self/fd"):
    path = f"/proc/self/fd/{fd}"
    try:
      if os.path.isfile(path) and secret.encode() in read(path):
        return
    except OSError:
      pass
  raise OSError("secret not behind any descriptor")


def write(path):
  with open(path, "ab") as f:
    f.write(b"tampered")


def tcp(port):
  socket.create_connection(("127.0.0.1", int(port)), timeout=2).close()


def unix(name):
  s = socket.socket(socket.AF_UNIX)
  s.connect("\0" + name[1:] if name.startswith("@") else name)


def kill(pid):
  os.kill(int(pid), signal.SIGTERM)


ATTEMPTS = {"read": read, "write": write, "tcp": tcp, "unix": unix, "kill": kill,
            "environ": environ, "descriptors": descriptors, "list": os.listdir}

for argument in sys.argv[1:]:
  name, target = argument.split("=", 1)
  try:
    ATTEMPTS[name](target)
    print(f"ESCAPED {name}")
  except Exception as error:
    print(f"blocked {name}: {error}")
