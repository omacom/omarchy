import argparse
import array
import json
import os
import socket
import stat
import struct
import subprocess
import sys
import time

SHUTDOWN = "__omarchy_update_privilege_shutdown__"


def send_response(connection, payload):
  try:
    connection.sendall(json.dumps(payload).encode() + b"\n")
  except OSError:
    pass


def probe_server(sock_path):
  with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as connection:
    connection.settimeout(1.0)
    try:
      connection.connect(sock_path)
    except OSError:
      raise SystemExit(1)
  raise SystemExit(0)


def run_client(sock_path, args):
  if not args:
    sys.stderr.write("Error: no command given to the Omarchy privilege helper.\n")
    raise SystemExit(2)
  with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as connection:
    connection.connect(sock_path)
    request = {"args": args, "cwd": os.getcwd()}
    payload = json.dumps(request).encode() + b"\n"
    fds = array.array("i", [0, 1, 2])
    connection.sendmsg([payload], [(socket.SOL_SOCKET, socket.SCM_RIGHTS, fds)])
    data = bytearray()
    while b"\n" not in data:
      chunk = connection.recv(65536)
      if not chunk:
        sys.stderr.write("Error: the Omarchy privilege helper closed the connection.\n")
        raise SystemExit(1)
      data.extend(chunk)
  reply = json.loads(bytes(data).split(b"\n", 1)[0])
  if "error" in reply:
    sys.stderr.write("Error: " + str(reply["error"]) + "\n")
    raise SystemExit(1)
  raise SystemExit(int(reply.get("exit", 1)))


def allowed_uid(requested):
  if os.geteuid() == 0:
    env_uid = os.environ.get("PKEXEC_UID", "")
    if not env_uid.isdigit() or int(env_uid) != requested:
      raise SystemExit("Error: the Omarchy privilege helper caller does not match PKEXEC_UID.")
  return requested


def parent_alive(parent):
  return parent == 0 or os.path.exists(f"/proc/{parent}")


def receive_request(connection):
  fds = array.array("i")
  data = bytearray()
  while b"\n" not in data and len(data) <= 1_000_000:
    chunk, ancillary, _, _ = connection.recvmsg(
      65536, socket.CMSG_SPACE(3 * fds.itemsize)
    )
    for level, kind, payload in ancillary:
      if level == socket.SOL_SOCKET and kind == socket.SCM_RIGHTS:
        received = array.array("i")
        received.frombytes(payload[: len(payload) - len(payload) % fds.itemsize])
        fds.extend(received)
    if not chunk:
      break
    data.extend(chunk)
  return bytes(data).split(b"\n", 1)[0], list(fds)


def close_fds(fds):
  for fd in fds:
    try:
      os.close(fd)
    except OSError:
      pass


def run_server(sock_path, uid, parent, idle_timeout):
  uid = allowed_uid(uid)
  if not parent_alive(parent):
    raise SystemExit("Error: the Omarchy privilege helper has no live caller.")

  # When running as root, verify this script and every directory up to / are
  # root-owned, not symlinks, and writable by nobody else, so a user-writable
  # checkout cannot inject code into the broker. Walk the path with lstat
  # instead of realpath, which would resolve away a symlinked component. These
  # are the trust rules of docs/lifecycle-dispatch.md.
  if os.geteuid() == 0:
    current = "/"
    parts = [part for part in os.path.abspath(__file__).split("/") if part]
    for part in parts:
      current = os.path.join(current, part)
      try:
        st = os.lstat(current)
      except OSError:
        raise SystemExit("Error: refusing to run as root from an unreadable helper path.")
      if stat.S_ISLNK(st.st_mode) or st.st_uid != 0 or st.st_mode & 0o022:
        raise SystemExit("Error: refusing to run as root from a non-root-owned helper path.")
    if not parts or not stat.S_ISREG(st.st_mode):
      raise SystemExit("Error: refusing to run as root from a non-regular helper file.")

  sock_dir = os.path.dirname(sock_path)
  temporary = sock_path + ".starting"

  # When running as root, verify the socket directory is root-owned and not a
  # symlink, so the user cannot swap the socket path between bind and
  # chmod/chown (TOCTOU). The caller constructs the path under
  # /run/omarchy-pkexec/ which this helper creates on first use.
  # Tests override the directory with OMARCHY_PKEXEC_SOCKET_DIR.
  if os.geteuid() == 0:
    root_sock_dir = os.environ.get("OMARCHY_PKEXEC_SOCKET_DIR", "/run/omarchy-pkexec")
    try:
      os.mkdir(root_sock_dir, 0o755)
    except FileExistsError:
      pass
    st = os.lstat(root_sock_dir)
    if st.st_uid != 0 or not stat.S_ISDIR(st.st_mode) or stat.S_ISLNK(st.st_mode):
      raise SystemExit("Error: unsafe root socket directory.")
    if os.path.dirname(sock_path) != root_sock_dir:
      raise SystemExit("Error: root broker socket must live in the root socket directory.")

  try:
    os.unlink(temporary)
  except FileNotFoundError:
    pass

  devnull = os.open(os.devnull, os.O_RDWR)
  for fd in (0, 1, 2):
    os.dup2(devnull, fd)
  os.close(devnull)

  server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
  try:
    server.bind(temporary)
    # Verify the bound path is still the socket we created (not swapped).
    st = os.lstat(temporary)
    if not stat.S_ISSOCK(st.st_mode):
      raise SystemExit("Error: socket path was replaced during setup.")
    os.chmod(temporary, 0o600)
    if os.geteuid() == 0:
      os.chown(temporary, uid, -1)
    server.listen(16)
    os.replace(temporary, sock_path)
    server.settimeout(0.5)
    last_activity = time.monotonic()
    stop = False
    while not stop and parent_alive(parent):
      if not os.path.isdir(sock_dir):
        break
      if idle_timeout > 0 and time.monotonic() - last_activity >= idle_timeout:
        break
      try:
        connection, _ = server.accept()
      except socket.timeout:
        continue
      with connection:
        last_activity = time.monotonic()
        credentials = connection.getsockopt(
          socket.SOL_SOCKET, socket.SO_PEERCRED, struct.calcsize("3i")
        )
        _, peer_uid, _ = struct.unpack("3i", credentials)
        if peer_uid != uid:
          send_response(connection, {"error": "permission denied"})
          continue
        fds = []
        try:
          raw, fds = receive_request(connection)
          request = json.loads(raw)
          args = request.get("args")
          if (
            not isinstance(args, list)
            or not args
            or not all(isinstance(arg, str) and "\x00" not in arg for arg in args)
          ):
            raise ValueError("invalid command")
          if args == [SHUTDOWN]:
            send_response(connection, {"exit": 0})
            stop = True
            continue
          cwd = request.get("cwd")
          if not isinstance(cwd, str) or not cwd.startswith("/"):
            raise ValueError("invalid working directory")
          if len(fds) != 3:
            raise ValueError("missing standard stream descriptors")
          try:
            result = subprocess.run(
              args, cwd=cwd, stdin=fds[0], stdout=fds[1], stderr=fds[2]
            )
            code = result.returncode
            if code < 0:
              code = 128 - code
            send_response(connection, {"exit": code})
          except OSError as error:
            send_response(connection, {"error": str(error)})
        except (ValueError, json.JSONDecodeError) as error:
          send_response(connection, {"error": str(error)})
        finally:
          close_fds(fds)
  finally:
    server.close()
    for path in (temporary, sock_path):
      try:
        os.unlink(path)
      except FileNotFoundError:
        pass


def main():
  parser = argparse.ArgumentParser()
  parser.add_argument("--client", action="store_true")
  parser.add_argument("--probe", action="store_true")
  parser.add_argument("--serve", action="store_true")
  parser.add_argument("--socket")
  parser.add_argument("--uid", type=int)
  parser.add_argument("--parent", type=int)
  parser.add_argument("--idle-timeout", type=int, default=0)
  parser.add_argument("command", nargs=argparse.REMAINDER)
  options = parser.parse_args()

  args = options.command
  if args and args[0] == "--":
    args = args[1:]
  if options.probe:
    if not options.socket:
      parser.error("--probe requires --socket")
    probe_server(options.socket)
  elif options.client:
    if not options.socket:
      parser.error("--client requires --socket")
    run_client(options.socket, args)
  elif options.serve:
    if not options.socket or options.uid is None or options.parent is None:
      parser.error("--serve requires --socket, --uid and --parent")
    run_server(options.socket, options.uid, options.parent, options.idle_timeout)
  else:
    parser.error("use --client or --serve")


if __name__ == "__main__":
  main()
