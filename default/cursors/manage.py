"""One lock covers the selection, rendering, publication and live handoff."""

import fcntl
import os
from pathlib import Path
import re
import resource
import shutil
import subprocess
import sys
import tempfile

from render import CURRENT, HOME, ICONS, INVALID, STOCK, USER, palette, preview, render, require

CHOICE = CURRENT / "cursors.name"
ACTIVE = CURRENT / "cursors.theme"
# Where libXcursor and Hyprland look for cursor themes, first match wins.
ROOTS = (ICONS, HOME/".icons", Path("/usr/local/share/icons"), Path("/usr/share/icons"))
# Installed theme names reach hyprctl, Lua and the environment: keep them plain.
THEME = re.compile("[A-Za-z0-9][A-Za-z0-9._+-]{0,99}")

def valid(name):
  return re.fullmatch("[a-z0-9_][a-z0-9._+-]{0,99}", name)

# Matches the picker's own label for a file name, so a picked label resolves.
def label(name):
  return re.sub(r"\b[a-z]", lambda m: m.group().upper(), re.sub("[-_]+", " ", name))

def key(name):
  return re.sub("[-_ ]+", "-", name.lower())

def sets(root):
  if root.is_dir():
    for path in sorted(root.iterdir()):
      if valid(path.name) and path.name != "adwaita" and not path.is_symlink() and path.is_dir():
        yield path.name

def own():
  return {"adwaita", *sets(STOCK), *sets(USER)}

# Cursor themes from packages or the person's own icons folders. They are used
# as they are: only Omarchy's sets are drawn in the theme's colors.
def installed():
  found, taken = {}, {key(name) for name in own()}
  for root in ROOTS:
    try:
      entries = sorted(root.iterdir())
    except OSError:
      continue
    for path in entries:
      name, cursors = path.name, path/"cursors"
      if (THEME.fullmatch(name) and name != "default" and not re.fullmatch("Omarchy-[0-9a-f]{20}", name)
          and key(name) not in taken and name not in found
          and any((cursors/shape).is_file() for shape in ("default", "left_ptr"))):
        taken.add(key(name))
        found[name] = cursors
  return found

def current():
  if not CHOICE.is_symlink() and CHOICE.is_file() and CHOICE.stat().st_size <= 101:
    name = CHOICE.read_text(errors="replace").strip()
    if valid(name) or THEME.fullmatch(name):
      return name
  return "adwaita"

def find(arg, names):
  names = {key(name): name for name in names}
  require(key(arg) in names, "Unknown cursor set")
  return names[key(arg)]

def write(path, value):
  with tempfile.NamedTemporaryFile(dir=CURRENT, mode="w", delete=False) as f:
    f.write(value+"\n")
  os.replace(f.name, path)

def folder(name):
  if name != "adwaita":
    return (STOCK if (STOCK/name).is_dir() else USER) / name

def publish(theme):
  write(ACTIVE, theme)
  subprocess.run(["omarchy-cursors-apply", theme], check=True)

def resolve(name):
  if name == "adwaita":
    return "Adwaita"
  if name in own():
    return render(folder(name), palette(CURRENT/"theme"))
  require(name in installed(), "Cursor theme is no longer installed")
  return name

def pick(name, theme=None):
  theme = theme or resolve(name)
  write(CHOICE, name)
  publish(theme)

def switcher():
  cache = Path(os.getenv("XDG_CACHE_HOME") or Path.home()/".cache") / "omarchy/cursors-selector"
  cache.mkdir(parents=True, exist_ok=True)
  with lock():
    colors = palette(CURRENT/"theme")
    themes = installed()
    keep = set()
    for name in choices():
      path = cache / (name+".png")
      try:
        if name in themes:
          preview(None, colors, path, themes[name])
        else:
          preview(folder(name), colors, path)
        keep.add(path)
      except INVALID as e:
        print(f"{name}: {e}", file=sys.stderr)
    for path in cache.glob("*.png"):
      if path not in keep:
        path.unlink()
  subprocess.run(["omarchy-menu-images", "--print-name", "--show-labels", "--filterable",
                  "--selected", cache/(current()+".png"), cache], check=True)

def choices():
  return sorted(own()) + list(installed())

# A shallow clone may still contain a very large pack. Keep the incoming
# pack in one file and cap it before inspecting any trees or expanding blobs.
def limit_clone():
  resource.setrlimit(resource.RLIMIT_FSIZE, (8 << 20, 8 << 20))
  resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))

def install(url):
  subprocess.run(["omarchy-git-url-check", url], check=True)
  name = re.split("[/:]", url.rstrip("/"))[-1].lower().removesuffix(".git").removeprefix("omarchy-").removesuffix("-cursors")
  require(valid(name) and key(name) not in map(key, choices()), "Invalid or existing cursor set name")
  USER.mkdir(parents=True, exist_ok=True)
  # Read blobs directly. No checkout filters, hooks, submodules or symlinks.
  # Install a snapshot so no git state from the source survives.
  with tempfile.TemporaryDirectory(prefix=".install-", dir=USER) as tmp:
    repo = Path(tmp)/"repo"
    stage = Path(tmp)/"set"
    stage.mkdir()
    git = ["git", "-c", "core.hooksPath=/dev/null", "-c", "fetch.unpackLimit=1", "-c", "pack.threads=1"]
    subprocess.run([*git, "clone", "--bare", "--no-local", "--depth=1", "--single-branch", "--no-tags", "--", url, repo],
                   check=True, preexec_fn=limit_clone)
    git.extend(["-C", repo])
    require(int(subprocess.check_output([*git, "cat-file", "-s", "HEAD^{tree}"])) < 8192, "Oversized tree")
    tree = subprocess.check_output([*git, "ls-tree", "-lz", "HEAD"])
    entries = tree.rstrip(b"\0").split(b"\0")
    require(len(entries) <= 68, "Too many cursor files")
    for entry in entries:
      info, filename = entry.split(b"\t", 1)
      mode, kind, oid, size = info.split()
      require(mode == b"100644" and kind == b"blob" and int(size) <= 16384 and
              re.fullmatch(rb"[a-zA-Z0-9][a-zA-Z0-9.-]{0,63}", filename), "Invalid cursor file")
      (stage/filename.decode()).write_bytes(subprocess.check_output([*git, "cat-file", "blob", oid]))
    with lock():
      require(not (USER/name).exists() and not (USER/name).is_symlink(), "Cursor set already exists")
      theme = render(stage, palette(CURRENT/"theme"))
      stage.rename(USER/name)
      pick(name, theme)

def lock():
  CURRENT.mkdir(parents=True, exist_ok=True)
  handle = (CURRENT/".cursors.lock").open("a")
  fcntl.flock(handle, fcntl.LOCK_EX)
  return handle

def refresh():
  try:
    theme = resolve(current())
  except INVALID:
    publish("Adwaita")
    raise
  publish(theme)

def main(action, arg=""):
  if action == "list":
    for name in (sets(USER) if arg == "--user" else choices()):
      print(label(name))
  elif action == "current":
    print(current() if arg == "--id" else label(current()))
  elif action == "switcher":
    switcher()
  elif action == "install":
    install(arg)
  elif action == "refresh":
    with lock():
      refresh()
  else:
    require(THEME.fullmatch(key(arg)), "Invalid cursor set name")
    with lock():
      if action == "set":
        pick(find(arg, choices()))
      elif action == "remove":
        name = find(arg, sets(USER))
        shutil.rmtree(USER/name)
        if current() == name:
          pick("adwaita")

try:
  require(len(sys.argv) <= 3, "Too many arguments")
  main(*sys.argv[1:])
except INVALID as e:
  sys.exit(f"omarchy cursors: {e}")
