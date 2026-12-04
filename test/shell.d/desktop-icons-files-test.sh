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

export HOME=$work/transfer-home XDG_CONFIG_HOME=$work/transfer-config
mkdir -p "$HOME/Desktop" "$XDG_CONFIG_HOME"
cat >"$XDG_CONFIG_HOME/user-dirs.dirs" <<'DIRS'
XDG_DESKTOP_DIR="$HOME/Desktop"
DIRS

python3 -B - "$ROOT/shell/plugins/desktop-icons/files.py" <<'PY'
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

home = Path.home()
desktop = home / "Desktop"
sources = home / "Files"
sources.mkdir()
folder = desktop / "Folder"
folder.mkdir()


def transfer(action, *paths, target="", shown=desktop, ok=True, env=None):
  urls = [p.as_uri() if isinstance(p, Path) else p for p in paths]
  args = [sys.executable, "-B", sys.argv[1], "transfer", str(shown), target, action, *urls]
  result = subprocess.run(args, text=True, capture_output=True, timeout=10, env=env)
  assert (result.returncode == 0) == ok, (args, result.stderr)
  assert "Traceback" not in result.stderr, result.stderr
  return [json.loads(line) for line in result.stdout.splitlines()]


# The desktop accepts the URI list supplied by a file manager. Escaped names
# map to the original file name, and a repeated URI represents one file.
first = sources / "Résumé 100% #1.txt"
second = sources / "-drafts"
second.mkdir()
(second / "child").write_text("contents")
(second / "missing link").symlink_to("absent")
first.write_text("original")
first.chmod(0o750)
assert transfer("copy", first, second, first) == [first.name, second.name]
copied = desktop / first.name
assert first.is_file() and copied.read_text() == "original" and copied.stat().st_mode & 0o777 == 0o750
assert (desktop / second.name / "child").read_text() == "contents"
assert (desktop / second.name / "missing link").readlink() == Path("absent")
assert transfer("move", copied, desktop / second.name, target="Folder") == []
assert not copied.exists() and not (desktop / second.name).exists()
assert (folder / first.name).read_text() == "original"
assert (folder / second.name / "missing link").is_symlink()
transfer("move", folder / first.name, target="Folder")

link = sources / "launcher.desktop"
link.symlink_to(first)
transfer("move", link)
assert not link.is_symlink() and (desktop / link.name).readlink() == first

# Check all conflicts up front. A directory cannot be moved into itself or a
# descendant through an alternate path. Existing symlinks count as occupied.
taken = desktop / "reserved"
taken.symlink_to("missing")
conflict = sources / taken.name
conflict.write_text("do not remove")
transfer("move", first, conflict, ok=False)
assert first.exists() and not copied.exists() and conflict.read_text() == "do not remove"
assert taken.is_symlink()
transfer("copy", second / "child", folder / second.name / "child", ok=False)
assert not (desktop / "child").exists()
transfer("move", sources, second / "child", ok=False)
assert sources.is_dir() and not (desktop / sources.name).exists()
transfer("move", desktop, target=folder.name, ok=False)
alias = desktop / "alias"
alias.symlink_to(second)
transfer("copy", sources, target=alias.name, ok=False)
transfer("copy", first, target="../Files", ok=False)
transfer("copy", first, target="missing", ok=False)
transfer("copy", first, shown=home, ok=False)
transfer("link", first, ok=False)
for bad in ("https://example.invalid/report", "file://elsewhere/tmp/report", first.as_uri() + "?name=x",
            first.as_uri() + "#fragment", "file:///tmp/one%2Ftwo", "file:///tmp/name%00"):
  transfer("move", first, bad, ok=False)
assert first.exists() and not copied.exists()

# A failed or interrupted copy must not leave a partial visible file. A file
# created after the preflight check must survive the final publication.
wrappers = home / "test-tools"
wrappers.mkdir()
env = dict(os.environ, PATH=str(wrappers) + ":" + os.environ["PATH"])
fake = wrappers / "cp"
fake.write_text('#!/bin/bash\nlast=${!#}\nprintf incomplete >"$last"\nexit 1\n')
fake.chmod(0o700)
transfer("copy", first, env=env, ok=False)
assert not copied.exists() and not list(desktop.glob(".omarchy-drop-*"))
fake.unlink()
fake = wrappers / "mv"
fake.write_text('#!/bin/bash\nlast=${!#}\nprintf concurrent >"$last"\nexec /usr/bin/mv "$@"\n')
fake.chmod(0o700)
transfer("copy", first, env=env, ok=False)
assert copied.read_text() == "concurrent" and first.read_text() == "original"
assert not list(desktop.glob(".omarchy-drop-*"))
copied.unlink()
transfer("move", first, env=env, ok=False)
assert copied.read_text() == "concurrent" and first.read_text() == "original"

# If a later copy fails, place only items that reached the desktop.
partial = sources / "successful"
partial.touch()
copied.unlink()
fake.unlink()
fake = wrappers / "cp"
fake.write_text('#!/bin/bash\n[[ ${@: -2:1} != */successful ]] && exit 1\nexec /usr/bin/cp "$@"\n')
fake.chmod(0o700)
assert transfer("copy", partial, first, env=env, ok=False) == [partial.name]
assert (desktop / partial.name).exists() and not copied.exists()
fake.unlink()

# /dev/shm supplies a separate filesystem on the stock system.
ram = Path("/dev/shm")
if ram.is_dir() and os.access(ram, os.W_OK) and ram.stat().st_dev != desktop.stat().st_dev:
  with tempfile.TemporaryDirectory(dir=ram) as mount:
    external = Path(mount) / "nested folder"
    external.mkdir()
    (external / "text").write_text("cross-device")
    os.link(external / "text", external / "second link")
    # Simulate the copy phase exhausting storage. The new path must stay absent.
    fake = wrappers / "cp"
    fake.write_text('#!/bin/bash\nlast=${!#}\nprintf incomplete >"$last"\nexit 1\n')
    fake.chmod(0o700)
    transfer("move", external, target=folder.name, env=env, ok=False)
    assert (external / "text").read_text() == "cross-device" and not (folder / external.name).exists()
    assert not list(folder.glob(".omarchy-drop-*"))
    fake.unlink()
    transfer("move", external, target=folder.name)
    assert not external.exists() and (folder / "nested folder/text").read_text() == "cross-device"
    assert (folder / "nested folder/second link").samefile(folder / "nested folder/text")
PY

pass "Desktop file drops copy or move files and folders without replacing existing items"
