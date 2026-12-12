import json
import os
import shutil
import stat as stat_mod
import subprocess
import sys
import heapq
from pathlib import Path


PLAN_QUOTAS = {
  "basic": 2_000_000_000,
  "plus": 2_000_000_000_000,
  "pro": 3_000_000_000_000,
  "professional": 3_000_000_000_000,
  "essentials": 3_000_000_000_000,
}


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
  stack = [(path, "/")]
  while stack:
    current_dir, folder = stack.pop()
    is_root = folder == "/"
    # Recheck queued subdirectories so a directory replaced with a symlink
    # during the scan is not followed (while still allowing a symlinked root).
    if not is_root and os.path.islink(current_dir):
      continue
    subdirs = []
    # Note: an OSError mid-directory stops that directory while keeping entries
    # already visited in it.
    try:
      with os.scandir(current_dir) as entries:
        for entry in entries:
          name = entry.name
          # Internal metadata and staged downloads are not account files or stored usage.
          if is_root and name in internal_names:
            continue
          try:
            if entry.is_symlink():
              continue
            if entry.is_dir(follow_symlinks=False):
              next_folder = name if is_root else f"{folder}/{name}"
              subdirs.append((entry.path, next_folder))
              continue
            st = entry.stat(follow_symlinks=False)
          except OSError:
            continue
          if stat_mod.S_ISLNK(st.st_mode) or stat_mod.S_ISDIR(st.st_mode):
            continue
          size = st.st_size
          total += size
          if limit <= 0:
            continue
          mtime = int(st.st_mtime)
          counter += 1
          if len(recent) < limit:
            heapq.heappush(recent, (mtime, counter, name, entry.path, folder, size))
          elif mtime >= recent[0][0]:
            heapq.heapreplace(recent, (mtime, counter, name, entry.path, folder, size))
    except OSError:
      continue
    if subdirs:
      stack.extend(reversed(subdirs))
  rows = [
    {
      "name": name,
      "path": file_path,
      "folder": folder,
      "modifiedTs": mtime,
      "sizeBytes": size,
    }
    for mtime, _, name, file_path, folder, size in sorted(recent, reverse=True)
  ]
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
  quota = PLAN_QUOTAS.get(plan.lower(), 0)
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
  used, files = scan_dropbox(account_path, limit) if authenticated and not status_only else (0, [])
  usage_percent = (used / quota * 100) if quota > 0 else 0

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
    "usagePercent": usage_percent,
    "quotaKnown": quota > 0,
    "files": files,
  }))


if __name__ == "__main__":
  main()
