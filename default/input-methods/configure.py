"""Fcitx defaults for offline finalization and updates."""

import argparse
from contextlib import contextmanager
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import sys
import time

# Cloud installs can run migrations without the desktop's Python bindings.
try:
  import indicator
except ImportError:
  indicator = None


ROOT = Path(os.environ["OMARCHY_PATH"])
PRESETS = json.loads((ROOT / "default/input-methods/presets.json").read_text())
NON_LATIN = set("af am ara bd bg by et ge gr il in iq ir kg kh kz la lk mk mm mn mv np rs ru sy th tj ua".split())
CONTROLLER = ["busctl", "--user", "call", "org.fcitx.Fcitx5", "/controller", "org.fcitx.Fcitx.Controller1"]


def is_non_latin(layout, variant=""):
  return layout in NON_LATIN and not (layout == "rs" and variant.startswith("latin") and not variant.startswith("latinunicode"))


def run(args, **kwargs):
  return subprocess.run(args, check=True, text=True, capture_output=True, **kwargs).stdout.strip()


def read(path):
  return path.read_text() if path.exists() else ""


def values(text):
  result = {}
  for line in text.splitlines():
    match = re.match(r"^\s*([\w ]+)\s*=\s*(.*?)\s*(?:\s+#.*)?$", line)
    if match:
      result[match[1].strip()] = match[2].strip("\"'")
  return result


def sections(text):
  result = {}
  current = ""
  for line in text.splitlines():
    match = re.match(r"^\s*\[([^]]+)\]\s*$", line)
    if match:
      current = match[1]
      result.setdefault(current, {})
    elif current:
      result[current].update(values(line))
  return result


def atomic_write(path, text):
  # Follow a user's config symlink rather than replacing the link itself.
  path = path.resolve()
  if read(path) == text:
    return False
  path.parent.mkdir(parents=True, exist_ok=True)
  mode = path.stat().st_mode & 0o777 if path.exists() else 0o644
  fd, temporary = tempfile.mkstemp(prefix=".omarchy-input-", dir=path.parent)
  try:
    with os.fdopen(fd, "w") as file:
      file.write(text)
    os.chmod(temporary, mode)
    os.replace(temporary, path)
  finally:
    if os.path.exists(temporary):
      os.unlink(temporary)
  return True


def key_list(entries):
  # Fcitx canonicalizes modifiers (e.g. Shift+Super instead of Super+Shift).
  return {frozenset(value.split("+")) for value in entries.values()}


def without_ctrl_space(text):
  # Ctrl+Space belongs to tmux and Herdr, and the terminal binding returns to
  # direct input on it; a Fcitx toggle on the same key would undo that. Without
  # a TriggerKeys list Fcitx falls back to its default, which has Ctrl+Space.
  section = re.search(r"(?ms)^\[Hotkey/TriggerKeys\][ \t]*\n(.*?)(?=^\[|\Z)", text)
  if not section:
    return text.rstrip() + ("\n\n" if text.strip() else "") + "[Hotkey/TriggerKeys]\n0=Zenkaku_Hankaku\n1=Hangul\n"
  keys = values(section[1])
  kept = [keys[key] for key in sorted(keys, key=lambda key: int(key) if key.isdigit() else 0) if keys[key] != "Control+space"]
  if len(kept) == len(keys):
    return text
  body = "".join(f"{index}={key}\n" for index, key in enumerate(kept)) + ("\n" if section[1].endswith("\n\n") else "")
  return text[:section.start(1)] + body + text[section.end(1):]


def user_config():
  return Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config")


def fcitx_home(running=True):
  # A service drop-in can move Fcitx's files without moving the picker's.
  if indicator is None:
    return Path(os.environ.get("FCITX_CONFIG_HOME") or user_config() / "fcitx5")
  owner = None
  if running:
    try:
      owner = indicator.owner_environment(indicator.Gio.bus_get_sync(indicator.Gio.BusType.SESSION, None))
    except indicator.GLib.Error:
      pass
  return Path(indicator.profile_path(owner)).parent


def jis_mozc(fcitx):
  # Fcitx hotkeys are global. The same keysyms are Korean mode keys.
  profile = sections(read(fcitx / "profile"))
  layout = profile.get("Groups/0", {}).get("Default Layout", "")
  if layout.split("-")[0] != "jp" or any(re.fullmatch(r"Groups/[1-9]\d*", key) for key in profile):
    return False
  items = [(data.get("Name"), data.get("Layout", "")) for key, data in profile.items() if re.fullmatch(r"Groups/0/Items/\d+", key)]
  if items != [(f"keyboard-{layout}", ""), ("mozc", "")]:
    return False
  layouts = values(read(user_config() / "omarchy/keyboard-layouts")).get("XKBLAYOUT")
  if not layouts:
    layouts, _, _ = installed_keyboard()
  return "kr" not in layouts.split(",")


def mode_keys(fcitx, was_jis=False):
  japanese = jis_mozc(fcitx)
  if not japanese and not was_jis:
    return False

  # Move Hangul from toggle to activate as one change. Never split a custom
  # set of shortcuts, even when just one list has been explicitly cleared.
  path = fcitx / "config"
  text = read(path)
  config = sections(text)
  names = ("Hotkey/TriggerKeys", "Hotkey/ActivateKeys", "Hotkey/DeactivateKeys")
  stock = (["Control+space", "Zenkaku_Hankaku", "Hangul"], ["Hangul_Hanja"], ["Hangul_Romaja"])
  current = tuple(list(config[name].values()) if name in config else fallback for name, fallback in zip(names, stock))
  # Only configure --defaults owns the Ctrl+Space policy.
  toggle = ["Control+space", "Zenkaku_Hankaku"] if "Control+space" in current[0] else ["Zenkaku_Hankaku"]
  standard = (toggle + ["Hangul"], ["Henkan"], ["Muhenkan"])
  jis = (toggle, ["Henkan", "Hangul"], ["Muhenkan", "Hangul_Hanja"])
  if japanese:
    if current[0] != standard[0] or current[1:] not in (standard[1:], stock[1:]):
      return False
  elif current != jis:
    return False

  # Leaving a JIS-only profile in the picker restores the Korean toggle.
  target = jis if japanese else standard
  for name, keys in zip(names, target):
    body = "".join(f"{index}={key}\n" for index, key in enumerate(keys))
    if name not in config:
      text = text.rstrip() + ("\n\n" if text.strip() else "") + f"[{name}]\n" + body
    else:
      pattern = r"(?m)^\[" + name + r"\][ \t]*\n((?:\d+=.*(?:\n|$))*)"
      matches = list(re.finditer(pattern, text))
      if len(matches) != 1 or len(matches[0][1].splitlines()) != len(config[name]):
        return False
      text = text[:matches[0].start(1)] + body + text[matches[0].end(1):]
  return atomic_write(path, text)


def defaults(fcitx, fresh=False):
  changed = False
  japanese = fresh and jis_mozc(fcitx)
  files = ["config", "conf/quickphrase.conf", "conf/wayland.conf", "conf/xcb.conf", "conf/pinyin.conf"]
  for name in files:
    target = fcitx / name
    original = read(target)
    shipped = read(ROOT / "config/fcitx5" / name)
    if name == "config" or name == "conf/quickphrase.conf":
      if name == "config":
        original = without_ctrl_space(original)
      existing = sections(original)
      additions = []
      for section, entries in sections(shipped).items():
        # Missing hotkey sections also represent a choice: Fcitx's defaults.
        if japanese and section in ("Hotkey/ActivateKeys", "Hotkey/DeactivateKeys"):
          # Apply all three lists together once the profile has been saved.
          continue
        if not fresh and section.startswith("Hotkey/"):
          continue
        # Existing lists (including explicitly empty lists) are user choices.
        # A fresh profile has no working IME shortcut to preserve.
        stock_lists = {
          "Hotkey/ActivateKeys": {"0": "Hangul_Hanja"},
          "Hotkey/DeactivateKeys": {"0": "Hangul_Romaja"},
          "Hotkey/EnumerateGroupForwardKeys": {"0": "Super+space"},
          "Hotkey/EnumerateGroupBackwardKeys": {"0": "Super+Shift+space"},
          "TriggerKey": {"0": "Super+grave", "1": "Super+semicolon"},
        }
        if fresh and section in existing and section in stock_lists and (key_list(existing[section]) == key_list(stock_lists[section]) or (not existing[section] and section in {"Hotkey/ActivateKeys", "Hotkey/DeactivateKeys"})):
          original = re.sub(r"(?ms)^\[" + re.escape(section) + r"\]\s*\n.*?(?=^\[|\Z)", "", original)
          existing.pop(section)
        if section not in existing:
          additions.append(f"[{section}]\n" + "".join(f"{key}={value}\n" for key, value in entries.items()))
      if additions:
        original = original.rstrip() + ("\n\n" if original.strip() else "") + "\n".join(additions)
      changed |= atomic_write(target, original)
    elif name == "conf/pinyin.conf":
      # Suppress the first-use cloud prompt while preserving any explicit
      # cloud-prediction preference and all other existing engine settings.
      if not original:
        updated = shipped
      elif "FirstRun" in values(original):
        updated = re.sub(r"(?m)^\s*FirstRun\s*=.*$", "FirstRun=False", original)
      else:
        updated = "FirstRun=False\n" + original
      changed |= atomic_write(target, updated)
    elif not target.exists() and not target.is_symlink():
      changed |= atomic_write(target, shipped)
  return changed


def activation_default():
  data_home = Path(os.environ.get("XDG_DATA_HOME") or str(Path.home() / ".local/share"))
  path = data_home / "dbus-1/services/org.fcitx.Fcitx5.service"
  original = read(path)
  # Repair the package's plain activation entry, but retain custom launchers.
  packaged = values(original).get("Exec") in ("/usr/bin/fcitx5", "/usr/bin/fcitx5 -d")
  if not original or (packaged and "SystemdService" not in values(original)):
    return atomic_write(path, read(ROOT / "default/input-methods/org.fcitx.Fcitx5.service"))
  return False


@contextmanager
def transaction(fcitx):
  data_home = Path(os.environ.get("XDG_DATA_HOME") or str(Path.home() / ".local/share"))
  paths = [fcitx / name for name in ["profile", "config", "conf/quickphrase.conf", "conf/wayland.conf", "conf/xcb.conf", "conf/pinyin.conf"]]
  paths += [font_path(user_config()), data_home / "dbus-1/services/org.fcitx.Fcitx5.service"]
  before = {path.resolve(): path.read_text() if path.exists() else None for path in paths}
  try:
    yield
  except BaseException:
    for path, original in before.items():
      if original is None:
        path.unlink(missing_ok=True)
      else:
        atomic_write(path, original)
    raise


def installed_keyboard():
  vconsole = values(read(Path(os.environ.get("OMARCHY_VCONSOLE", "/etc/vconsole.conf"))))
  preference = values(read(Path(os.environ.get("OMARCHY_INPUT_SELECTION", "/etc/omarchy/input-method"))))
  layout = vconsole.get("XKBLAYOUT", "us")
  variant = vconsole.get("XKBVARIANT", "")
  if preference.get("XKB_LAYOUT") in ("kr", "kr:kr104", "la") and layout == "us" and not variant:
    layout, _, variant = preference["XKB_LAYOUT"].partition(":")
  return layout, variant, preference


def selection():
  layouts, variants, preference = installed_keyboard()
  layout = layouts.split(",")[0] or "us"
  variant = variants.split(",")[0]
  method = preference.get("INPUT_METHOD", "mozc" if layout == "jp" else "none")
  if method not in PRESETS:
    raise ValueError(f"Unknown installed input method: {method}")
  if is_non_latin(layout, variant):
    layout, variant = "us", ""
  group_layout = layout + (f"-{variant}" if variant else "")
  if not re.fullmatch(r"[A-Za-z0-9_-]+", group_layout):
    raise ValueError("Invalid installed keyboard layout")
  return method, group_layout


def stock_profile(text):
  if not text.strip():
    return True
  groups = sections(text)
  items = [data.get("Name", "") for key, data in groups.items() if re.fullmatch(r"Groups/\d+/Items/\d+", key)]
  group = groups.get("Groups/0", {})
  return (items == ["keyboard-us"]
    and list(key for key in groups if re.fullmatch(r"Groups/\d+", key)) == ["Groups/0"]
    and group.get("Name", "Default") == "Default"
    and group.get("Default Layout", "us") == "us"
    and not groups.get("Groups/0/Items/0", {}).get("Layout"))


def engine_layout(method, group_layout):
  # Hangul, Zhuyin and Cangjie keys sit where QWERTY puts them whatever the
  # Latin layout, so Dvorak or AZERTY must not move them. Korean and JIS layouts
  # already put them there, and keep their own input keys (한/영, 半角/全角).
  layout = PRESETS.get(method, {}).get("layout", "")
  if not layout or group_layout == layout or group_layout.split("-")[0] in ("kr", "jp"):
    return ""
  return layout


def profile_text(layout, method):
  default_im = method if method != "none" else f"keyboard-{layout}"
  text = f"[Groups/0]\nName=Default\nDefault Layout={layout}\nDefaultIM={default_im}\n\n[Groups/0/Items/0]\nName=keyboard-{layout}\nLayout=\n"
  if method != "none":
    text += f"\n[Groups/0/Items/1]\nName={method}\nLayout={engine_layout(method, layout)}\n"
  return text + "\n[GroupOrder]\n0=Default\n"


FONT_VARIANTS = ("JP", "KR", "SC", "TC", "HK")


def font_path(config_home):
  return config_home / "fontconfig/conf.d/50-omarchy-input-method.conf"


def font_set(config_home, variant):
  if variant is not None and variant not in FONT_VARIANTS:
    raise ValueError(f"Unknown CJK variant: {variant}")
  # Only CJK fallback changes; retain the interface and terminal's Latin font.
  # No variant still writes the file, so a later language or input method
  # does not seed over an explicit return to the system's choice.
  rules = []
  for families, face in [("sans-serif|Liberation Sans", "Sans"), ("serif|Liberation Serif", "Serif"), ("monospace|JetBrainsMono Nerd Font", "Sans Mono")]:
    for family in families.split("|"):
      if variant:
        rules.append(f'<alias><family>{family}</family><accept><family>Noto {face} CJK {variant}</family></accept></alias>')
  atomic_write(font_path(config_home), '<?xml version="1.0"?>\n<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">\n<fontconfig>\n' + "\n".join(rules) + "\n</fontconfig>\n")


def font_default(config_home, method, variant=None):
  variant = variant or PRESETS[method]["font"]
  path = font_path(config_home)
  if not variant or path.exists() or path.is_symlink():
    return
  font_set(config_home, variant)


def live_group():
  group = run(["fcitx5-remote", "-q"])
  info = json.loads(run(CONTROLLER[:1] + ["--json=short"] + CONTROLLER[1:] + ["InputMethodGroupInfo", "s", group]))["data"]
  layout, items = info[:2]
  return group, layout, items


def live_set(group, layout, items):
  args = [group, layout, str(len(items))]
  for name, item_layout in items:
    args.extend([name, item_layout])
  run(CONTROLLER + ["SetInputMethodGroupInfo", "ssa(ss)"] + args)
  run(CONTROLLER + ["Save"])


def reload_bus():
  # Offline finalization and updates over SSH may have no session bus.
  try:
    run(["busctl", "--user", "call", "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "ReloadConfig"])
  except (OSError, subprocess.CalledProcessError, RuntimeError) as error:
    print(f"Input activation reload deferred until login: {error}", file=sys.stderr)


def available_methods():
  return json.loads(run(CONTROLLER[:1] + ["--json=short"] + CONTROLLER[1:] + ["AvailableInputMethods"]))["data"][0]


def wait_ready(method):
  for attempt in range(100):
    try:
      available = available_methods()
      if any(item[0] == method for item in available) and live_group()[2]:
        return
    except (OSError, ValueError, KeyError, IndexError, subprocess.CalledProcessError):
      pass
    time.sleep(0.1)
  raise RuntimeError(f"Fcitx did not load the {method} engine after restart")


def fcitx_running():
  return subprocess.run(["pgrep", "-u", str(os.getuid()), "-x", "fcitx5"], capture_output=True).returncode == 0


def configure(args):
  running = fcitx_running()
  # Finalization can be retried after login. A live daemon owns its profile.
  if args.seed and running:
    return
  fcitx = fcitx_home(running)
  with transaction(fcitx):
    configure_inner(args, fcitx, running)


def configure_inner(args, fcitx, running):
  method, layout = selection()
  profile = fcitx / "profile"
  original = read(profile)
  if args.seed:
    if not stock_profile(original):
      return
    atomic_write(profile, profile_text(layout, method))
    defaults(fcitx, fresh=True)
    mode_keys(fcitx)
    activation_default()
    font_default(user_config(), method)
    return

  fresh = stock_profile(original)
  if activation_default():
    reload_bus()
  # Upgrades can run through sudo/SSH without access to the live user's bus.
  # Never overwrite its profile or restart input in that context.
  if fresh:
    if running:
      try:
        group, old_layout, items = live_group()
        if old_layout == "us" and items == [["keyboard-us", ""]]:
          new_items = [[f"keyboard-{layout}", ""]]
          if method != "none":
            if any(item[0] == method for item in available_methods()):
              new_items.append([method, engine_layout(method, layout)])
            else:
              print(f"Finish input setup after login: omarchy setup input {method}", file=sys.stderr)
          live_set(group, layout, new_items)
          if live_group()[1:] != (layout, new_items):
            live_set(group, old_layout, items)
            raise RuntimeError("Fcitx did not retain the installed keyboard settings")
      except (OSError, ValueError, KeyError, IndexError, RuntimeError, subprocess.CalledProcessError) as error:
        print(f"Input profile alignment deferred until login: {error}", file=sys.stderr)
    else:
      atomic_write(profile, profile_text(layout, method))
  changed = defaults(fcitx, fresh=fresh)
  changed |= mode_keys(fcitx)
  if running and changed:
    reload_config()


def reload_config():
  try:
    run(CONTROLLER + ["ReloadConfig"])
  except (OSError, subprocess.CalledProcessError) as error:
    print(f"Input defaults reload deferred until login: {error}", file=sys.stderr)


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  commands = parser.add_subparsers(dest="command", required=True)
  commands.add_parser("status")
  commands.add_parser("mode-keys")
  configure_parser = commands.add_parser("configure")
  mode = configure_parser.add_mutually_exclusive_group(required=True)
  mode.add_argument("--seed", action="store_true")
  mode.add_argument("--defaults", action="store_true")
  font_parser = commands.add_parser("font")
  font_parser.add_argument("--seed", action="store_true")
  font_parser.add_argument("variant", choices=[variant.lower() for variant in FONT_VARIANTS] + ["default"])
  args = parser.parse_args()
  config_home = user_config()
  if args.command == "status":
    method, layout = selection()
    print(json.dumps({"installed_method": method, "layout": layout}))
  elif args.command == "mode-keys":
    running = fcitx_running()
    if mode_keys(fcitx_home(running)) and running:
      reload_config()
  elif args.command == "font" and args.variant == "default":
    font_set(config_home, None)
  elif args.command == "font" and args.seed:
    font_default(config_home, None, args.variant.upper())
  elif args.command == "font":
    font_set(config_home, args.variant.upper())
  else:
    configure(args)


if __name__ == "__main__":
  try:
    main()
  except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
    raise SystemExit(f"Input method setup failed: {error}")
