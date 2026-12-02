#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export HOME=$work/home XDG_DATA_HOME=$work/data XDG_CONFIG_HOME=$work/config XDG_DATA_DIRS=$work/system
mkdir -p "$HOME" "$XDG_DATA_HOME/applications" "$XDG_CONFIG_HOME" "$XDG_DATA_DIRS"
cat >"$XDG_CONFIG_HOME/user-dirs.dirs" <<'DIRS'
XDG_DESKTOP_DIR="$HOME/"
DIRS

python3 -B - "$ROOT/shell/plugins/desktop-icons/files.py" <<'PY'
import json
import os
from pathlib import Path
import select
import subprocess
import sys
import time

helper = sys.argv[1]
home = Path.home()
desktop = home / "Desktop"
marker = home / "app-ran"
application = Path(os.environ["XDG_DATA_HOME"]) / "applications/test-desktop-icons.desktop"
application.write_text("[Desktop Entry]\nType=Application\nName=Calculator\nExec=/usr/bin/touch " + str(marker) + "\nIcon=accessories-calculator\n")


def run(*args, ok=True, shown=desktop):
  if args[0] in ("open", "rename", "reveal"):
    args = (args[0], str(shown), *args[1:])
  result = subprocess.run([sys.executable, "-B", helper, *args], text=True, capture_output=True, timeout=5)
  assert (result.returncode == 0) == ok, (args, result.stderr)
  assert "Traceback" not in result.stderr, result.stderr
  return result.stdout


def entries():
  return {r["name"]: r for r in json.loads(run("list"))["items"]}


(home / "private-note").touch()
assert json.loads(run("list")) == {"directory": str(desktop), "items": []}
folder = desktop / "Folder"
folder.mkdir()
document = desktop / "Résumé & notes.pdf"
document.write_bytes(b"%PDF-1.4")
(desktop / ".hidden").touch()
os.mkfifo(desktop / "pipe")
(desktop / "broken").symlink_to(home / "absent")
assert set(entries()) == {folder.name, document.name}
assert entries()[folder.name]["kind"] == "folder"
assert entries()[document.name]["kind"] == "file"
run("rename", document.name, folder.name, ok=False)
run("rename", document.name, "broken", ok=False)
run("rename", document.name, "../outside", ok=False)
assert document.is_file() and folder.is_dir() and (desktop / "broken").is_symlink()
assert json.loads(run("rename", document.name, "renamed.pdf")) == "renamed.pdf"
assert (desktop / "renamed.pdf").read_bytes() == b"%PDF-1.4"
run("open", "pipe", ok=False)

run("pin", application.stem)
assert (desktop / application.name).resolve() == application
assert entries()[application.name]["trusted"]
assert entries()[application.name]["label"] == "Calculator"
run("pin", application.name)
assert json.loads(run("rename", application.name, "My calculator")) == "My calculator.desktop"
assert entries()["My calculator.desktop"]["label"] == "My calculator"
run("pin", application.name)
assert not (desktop / application.name).exists()
(desktop / "My calculator.desktop").unlink()
copied = desktop / "Calculator.desktop"
copied.write_bytes(application.read_bytes())
run("pin", application.stem)
assert not (desktop / application.name).exists()
conflict = desktop / application.name
conflict.write_text("Existing file")
run("pin", application.name, ok=False)
assert conflict.read_text() == "Existing file"
conflict.unlink()
assert entries()[copied.name]["trusted"]
run("open", copied.name)
for attempt in range(50):
  if marker.exists():
    break
  time.sleep(0.02)
assert marker.is_file()
marker.unlink()
copied.write_text(application.read_text().replace("Name=Calculator", "Name=Unknown"))
assert not entries()[copied.name]["trusted"]
run("open", copied.name, ok=False)
assert not marker.exists()
run("pin", "missing.desktop", ok=False)
(desktop / application.name).write_text("Existing file")
run("pin", application.name, ok=False)
assert (desktop / application.name).read_text() == "Existing file"

# The file monitor must see a file created after startup and recover after the folder moves.
watcher = subprocess.Popen([sys.executable, "-B", helper, "watch"], stdout=subprocess.PIPE, text=True)
def wait_entries(predicate):
  deadline = time.monotonic() + 5
  while time.monotonic() < deadline:
    ready, _, _ = select.select([watcher.stdout], [], [], max(0, deadline - time.monotonic()))
    if ready:
      names = {r["name"] for r in json.loads(watcher.stdout.readline())["items"]}
      if predicate(names):
        return
  raise AssertionError("Desktop monitor did not deliver the expected change.")
try:
  wait_entries(lambda names: "renamed.pdf" in names)
  (desktop / "new item").touch()
  wait_entries(lambda names: "new item" in names)
  desktop.rename(home / "saved")
  wait_entries(lambda names: not names)
  desktop.symlink_to(home, target_is_directory=True)
  wait_entries(lambda names: not names)
  desktop.unlink()
  desktop.mkdir()
  (desktop / "returned").touch()
  wait_entries(lambda names: names == {"returned"})

  # A configuration edit moves the live view. A pending action on the old
  # directory must not rename a same-named file in the user's new directory.
  config = Path(os.environ["XDG_CONFIG_HOME"]) / "user-dirs.dirs"
  bureau = home / "Bureau"
  bureau.mkdir()
  (bureau / "returned").write_text("new directory")
  (bureau / "French").touch()
  config.write_text('XDG_DESKTOP_DIR="$HOME/Bureau"\n')
  wait_entries(lambda names: names == {"returned", "French"})
  run("rename", "returned", "replacement", shown=desktop, ok=False)
  assert (bureau / "returned").read_text() == "new directory"
  assert json.loads(run("rename", "returned", "replacement", shown=bureau)) == "replacement"
  wait_entries(lambda names: names == {"replacement", "French"})
  link = home / "desk-link"
  link.symlink_to(bureau, target_is_directory=True)
  config.write_text('XDG_DESKTOP_DIR="$HOME/desk-link"\n')
  wait_entries(lambda names: names == {"replacement", "French"})
  alternate = home / "replacement-link"
  alternate.symlink_to(desktop, target_is_directory=True)
  alternate.replace(link)
  wait_entries(lambda names: names == {"returned"})
finally:
  watcher.terminate()
  watcher.wait(timeout=5)

config = Path(os.environ["XDG_CONFIG_HOME"]) / "user-dirs.dirs"
config.write_text('XDG_DESKTOP_DIR="$HOME/Bureau"\n')
assert json.loads(run("list"))["directory"] == str(home / "Bureau")
PY

pass "Desktop directory, live changes, safe rename and registered application shortcuts"
