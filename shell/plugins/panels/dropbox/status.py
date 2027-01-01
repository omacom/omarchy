import json
import os
import shutil
import socket
import subprocess
import sys
import heapq
from pathlib import Path


def read_info():
  info_path = Path.home() / ".dropbox" / "info.json"
  if not info_path.exists():
    return {}
  try:
    with info_path.open("r", encoding="utf-8") as handle:
      return json.load(handle)
  except (OSError, json.JSONDecodeError):
    return {}


def dropbox_account(info):
  for key in ("personal", "business"):
    account = info.get(key)
    if isinstance(account, dict):
      return account
  return {}


def command_output(command):
  try:
    completed = subprocess.run(command, check=False, capture_output=True, text=True, timeout=4)
  except (OSError, subprocess.TimeoutExpired):
    return 1, ""
  return completed.returncode, (completed.stdout + completed.stderr).strip()


def daemon_quota():
  try:
    with socket.socket(socket.AF_UNIX) as sock:
      sock.settimeout(3)
      sock.connect(str(Path.home() / ".dropbox" / "command_socket"))
      sock.sendall(b"get_quota\ndone\n")
      with sock.makefile("rb") as reply:
        if reply.readline() != b"ok\n":
          return None
        quota = {}
        for line in reply:
          if line == b"done\n":
            break  # Dropbox keeps the connection open after the reply.
          if line.startswith(b"quota_json\t"):
            quota = json.loads(line.removeprefix(b"quota_json\t"))
        else:
          return None

    used, limit = quota["used_bytes"], quota["limit_bytes"]
    if type(used) is int and type(limit) is int and 0 <= used <= sys.maxsize and 0 < limit <= sys.maxsize:
      return used, limit
  except (OSError, ValueError, KeyError, TypeError):
    pass
  return None


# The same check `dropbox-cli running` makes, without the CLI's inverted exit code.
def daemon_running():
  try:
    pid = int((Path.home() / ".dropbox" / "dropbox.pid").read_text())
    return "dropbox" in Path(f"/proc/{pid}/cmdline").read_text().lower()
  except (OSError, ValueError):
    return False


def scan_dropbox(path, limit):
  total = 0
  counter = 0
  recent = []
  internal_names = {".dropbox", ".dropbox.cache"}
  try:
    for root, dirs, files in os.walk(path):
      # Internal metadata and staged downloads are not account files or stored usage.
      dirs[:] = [name for name in dirs if not (root == path and name in internal_names) and not os.path.islink(os.path.join(root, name))]
      for name in files:
        if root == path and name in internal_names:
          continue
        file_path = os.path.join(root, name)
        if os.path.islink(file_path):
          continue
        try:
          stat = os.stat(file_path)
        except OSError:
          continue
        total += stat.st_size
        rel = os.path.relpath(file_path, path)
        folder = os.path.dirname(rel)
        row = {
          "name": name,
          "path": file_path,
          "folder": "/" if folder in ("", ".") else folder,
          "modifiedTs": int(stat.st_mtime),
          "sizeBytes": stat.st_size,
        }
        counter += 1
        entry = (row["modifiedTs"], counter, row)
        if len(recent) < limit:
          heapq.heappush(recent, entry)
        else:
          heapq.heappushpop(recent, entry)
  except OSError:
    return 0, []
  rows = [entry[2] for entry in sorted(recent, reverse=True)]
  return total, rows


def main():
  limit = 25
  if len(sys.argv) > 1:
    try:
      limit = max(1, min(100, int(sys.argv[1])))
    except ValueError:
      limit = 25

  dropbox_cli = shutil.which("dropbox-cli")
  info = read_info()
  account = dropbox_account(info)
  account_path = account.get("path") if isinstance(account.get("path"), str) else ""
  plan = account.get("subscription_type") if isinstance(account.get("subscription_type"), str) else ""
  authenticated = account_path != "" and Path(account_path).exists()

  running = False
  status_text = "Not installed"
  if dropbox_cli and not authenticated:
    # `dropbox-cli status` asks an unlinked daemon for a link URL, and each ask voids the one Log in opened.
    running = daemon_running()
    status_text = "Waiting to be linked to a Dropbox account" if running else "Stopped"
  elif dropbox_cli:
    status_exit, status_output = command_output([dropbox_cli, "status"])
    status_text = status_output if status_exit == 0 and status_output else "Stopped"
    lowered = status_text.lower()
    stopped = "not running" in lowered or "isn't running" in lowered or lowered == "stopped"
    running = status_exit == 0 and status_output != "" and not stopped

  status_only = "--status-only" in sys.argv
  used, quota, files = 0, 0, []
  if authenticated and not status_only:
    local_used, files = scan_dropbox(account_path, limit)
    # Selective sync can leave only part of the account on disk.
    used, quota = daemon_quota() or (local_used, 0)

  print(json.dumps({
    "ok": True,
    "statusOnly": status_only,
    "installed": dropbox_cli is not None,
    "running": running,
    "authenticated": authenticated,
    "statusText": status_text,
    "accountPath": account_path,
    "plan": plan,
    "usedBytes": used,
    "quotaBytes": quota,
    "usagePercent": used / quota * 100 if quota else 0,
    "quotaKnown": quota > 0,
    "files": files,
  }))


if __name__ == "__main__":
  main()
