"""Native menu selectors for keyboard layouts and active input methods."""

from collections import Counter
import json
import os
from pathlib import Path
import re
import subprocess
import sys

import configure as setup


def localized(command, *args):
  return subprocess.run(command.split() + list(args), text=True, capture_output=True, check=True).stdout.strip()


def xkb_choice(layout, variant):
  # The first layout and variant of an XKB pair, as "layout" or "layout:variant".
  layout, variant = layout.split(",")[0], variant.split(",")[0]
  return layout + (":" + variant if variant and variant != "-" else "")


def keyboard_catalog():
  # Read the same choices as the ISO and first-boot form. Each row comes with the
  # XKB layout that the form gives a console keymap that systemd's table lacks,
  # which the ISO and first-boot setup write to /etc/vconsole.conf.
  rows = setup.run(["bash", "-c", '''source "$1"
while IFS= read -r choice; do
  IFS="|" read -r _ keymap _ <<<"$choice"
  printf "%s\\t" "$choice"
  omarchy_keymap_xkb_extra "$keymap" || echo
done <<<"$OMARCHY_KEYBOARD_LAYOUTS"''', "bash", str(setup.ROOT / "install/provisioning/setup-form.sh")])
  # Convert every other keymap through systemd's mapping, as localectl does
  # during install.
  mappings = {}
  for line in Path("/usr/share/systemd/kbd-model-map").read_text().splitlines():
    fields = line.split()
    if not fields or fields[0].startswith("#"):
      continue
    mappings.setdefault(fields[0], xkb_choice(fields[1], fields[3]))
  catalog = {}
  for row in rows.splitlines():
    choice, _, extra = row.partition("\t")
    label, keymap, *input_settings = choice.split("|")
    if extra:
      mappings[keymap] = xkb_choice(*extra.split()[:2])
    layout = input_settings[1] if len(input_settings) > 1 else mappings.get(keymap, keymap)
    # Composition engines belong in Input Methods, not as duplicate US layouts.
    catalog.setdefault(layout, label)
  return catalog


def keyboard_selection():
  layouts = json.loads(setup.run(["hyprctl", "-j", "getoption", "input:kb_layout"]))["str"].split(",")
  variants = json.loads(setup.run(["hyprctl", "-j", "getoption", "input:kb_variant"]))["str"].split(",")
  return [layout + (":" + variants[index] if index < len(variants) and variants[index] else "")
          for index, layout in enumerate(layouts)]


def picker_rows(catalog, selected):
  # Current entries stay first, in switching order, followed by the catalog.
  keys = list(dict.fromkeys(selected + sorted(catalog, key=lambda key: catalog[key])))
  labels = {key: catalog.get(key, key) for key in keys}
  counts = Counter(labels.values())
  rows = {key: "\t" + labels[key] + (f" ({key})" if counts[labels[key]] > 1 else "") for key in keys}
  return rows


def choose(title, catalog, selected, kind, overrides=None):
  catalog = {**catalog, **{key: catalog.get(key, key) for key in selected}}
  rows = picker_rows(catalog, selected)
  args = ["omarchy-menu-select", title] + list(rows.values())
  on_change = ["/usr/bin/python3", str(setup.ROOT / "default/input-methods/typing_setup.py"), "apply", kind, json.dumps({"catalog": catalog, "overrides": overrides or {}})]
  args += ["--", "--multiple", "--width", "620", "--maxheight", "650", "--on-change", json.dumps(on_change), "--change-key", "typing:" + kind]
  for key in selected:
    args += ["--selected", rows[key][1:]]
  result = subprocess.run(args, text=True, capture_output=True)
  if result.returncode == 1:
    return None
  if result.returncode:
    raise RuntimeError(result.stderr.strip() or "The selection menu could not open")


def input_catalog(items):
  available = {item[0]: item[1] for item in setup.available_methods()}
  catalog = {key: preset["label"] for key, preset in setup.PRESETS.items() if key != "none"}
  for name, layout in items:
    if not name.startswith("keyboard-"):
      catalog.setdefault(name, available.get(name, name))
  return catalog, available


def input_items(items, selected, overrides=None, layout="us"):
  if not any(item[0].startswith("keyboard-") for item in items):
    raise RuntimeError("The current input group has no keyboard input")
  # Retained entries keep their switching order; new engines follow them.
  kept = [item for item in items if item[0].startswith("keyboard-") or item[0] in selected]
  current = dict(items)
  return kept + [[name, (overrides or {}).get(name) or setup.engine_layout(name, layout)]
                 for name in selected if name not in current]


def set_inputs(group, layout, before, after):
  if before == after:
    return
  try:
    # Removing the active engine must return typing to the keyboard.
    setup.run(["fcitx5-remote", "-c"])
    setup.live_set(group, layout, after)
    if setup.live_group() != (group, layout, after):
      raise RuntimeError("Fcitx did not retain the input selection")
  except BaseException:
    setup.live_set(group, layout, before)
    raise


def configure_inputs():
  group, layout, items = setup.live_group()
  catalog, available = input_catalog(items)
  current = [name for name, override in items if not name.startswith("keyboard-")]
  choose("Input Methods", catalog, current, "input", dict(items))


def load_engines(names, catalog):
  packages = sorted({package for name in names for package in setup.PRESETS.get(name, {}).get("packages", [])})
  absent = [package for package in packages
            if subprocess.run(["omarchy-pkg-present", package], capture_output=True).returncode]
  if absent or any(name not in setup.PRESETS for name in names):
    labels = ", ".join(catalog.get(name, name) for name in names)
    missing = " ".join(absent) or "its engine"
    raise RuntimeError(localized("omarchy-i18n input.installEngineToUse", missing, labels))
  # Fcitx discovers engines only at startup, so one installed while it was
  # running (by an update, say) needs a restart before it can be selected.
  setup.run(["omarchy-restart-xcompose"])
  for name in names:
    setup.wait_ready(name)


def save_inputs(selected, overrides=None):
  group, layout, items = setup.live_group()
  catalog, available = input_catalog(items)
  missing = [name for name in selected if name not in available]
  if missing:
    load_engines(missing, catalog)
    group, layout, items = setup.live_group()
  after = input_items(items, selected, overrides, layout)
  set_inputs(group, layout, items, after)
  # Only a saved engine claims the CJK font fallback, and a failed font write
  # returns the group so the menu's restored checks stay true.
  config_home = Path(os.environ.get("XDG_CONFIG_HOME") or str(Path.home() / ".config"))
  try:
    for name in selected:
      if name in setup.PRESETS:
        setup.font_default(config_home, name)
  except BaseException:
    setup.live_set(group, layout, items)
    raise
  if sync_keyboard_switch(config_home, items=after, current_group=group):
    setup.run(["omarchy-restart-hyprctl"])


def add_input(method):
  group, layout, items = setup.live_group()
  current = [name for name, override in items if not name.startswith("keyboard-")]
  if method not in current:
    save_inputs(current + [method])


def seed_language(method):
  # A new CJK language brings its input method only to a group without one,
  # so a Korean typist switching the interface to Japanese keeps Hangul.
  try:
    group, layout, items = setup.live_group()
    if all(name.startswith("keyboard-") for name, override in items):
      save_inputs([method])
  except (OSError, ValueError, KeyError, IndexError, RuntimeError, subprocess.CalledProcessError) as error:
    print(f"Add {setup.PRESETS[method]['label']} under Setup > Keyboard > Input Methods: {error}", file=sys.stderr)
  config_home = Path(os.environ.get("XDG_CONFIG_HOME") or str(Path.home() / ".config"))
  setup.font_default(config_home, method)


def keyboard_values(selected):
  if not selected:
    raise ValueError(localized("omarchy-i18n input.keyboardLayoutRequired"))
  parts = [value.split(":", 1) for value in selected]
  # Preserve the installer's Latin-leading rule for desktop keybindings.
  if setup.is_non_latin(parts[0][0], parts[0][1] if len(parts[0]) > 1 else ""):
    parts = [["us"]] + [part for part in parts if part != ["us"]]
  layouts = ",".join(part[0] for part in parts)
  variants = ",".join(part[1] if len(part) > 1 else "" for part in parts)
  return layouts, variants


def layouts_use_altgr(layouts, variants="", items=None):
  pairs = []
  layout_list = layouts.split(",")
  variant_list = variants.split(",") if variants else []
  for index, layout in enumerate(layout_list):
    pairs.append((layout, variant_list[index] if index < len(variant_list) else ""))

  for name, _ in items or ():
    if name.startswith("keyboard-"):
      spec = name.removeprefix("keyboard-")
      layout, _, variant = spec.partition("-")
      pairs.append((layout, variant))

  seen = set()
  for layout, variant in pairs:
    if not layout or (layout == "us" and not variant):
      continue
    if not (re.fullmatch(r"[A-Za-z0-9_]+", layout) and re.fullmatch(r"[A-Za-z0-9_-]*", variant)):
      continue
    if (layout, variant) in seen:
      continue
    seen.add((layout, variant))
    result = subprocess.run(
      ["xkbcli", "compile-keymap", "--layout", layout, "--variant", variant],
      stdin=subprocess.DEVNULL,
      text=True,
      capture_output=True,
      check=False,
    )
    if re.search(r"key <RALT>\s*\{[^}]*ISO_Level3_Shift", result.stdout):
      return True

  return False


def profile_keyboard_items(config_home, exclude_group=None):
  text = setup.read(config_home / "fcitx5/profile")
  if not text:
    return []
  parsed = setup.sections(text)
  group_names = {
    key: data.get("Name", "")
    for key, data in parsed.items()
    if re.fullmatch(r"Groups/\d+", key)
  }
  result = []
  for key, data in parsed.items():
    match = re.fullmatch(r"(Groups/\d+)/Items/\d+", key)
    if not match:
      continue
    if exclude_group is not None and group_names.get(match[1]) == exclude_group:
      continue
    name = data.get("Name", "")
    if name.startswith("keyboard-"):
      result.append([name, data.get("Layout", "")])
  return result


def sync_keyboard_switch(config_home, layouts=None, variants=None, items=None, current_group=None):
  switch_path = config_home / "omarchy/keyboard-switch"
  if not switch_path.exists():
    return False
  current = setup.read(switch_path).strip()
  if current not in ("both-alts", "both-alts-altgr"):
    return False

  if layouts is None:
    saved = setup.values(setup.read(config_home / "omarchy/keyboard-layouts"))
    if not saved.get("XKBLAYOUT"):
      saved = setup.values(setup.read(Path("/etc/vconsole.conf")))
    layouts = saved.get("XKBLAYOUT", "us")
    variants = saved.get("XKBVARIANT", "")

  combined_items = list(items or ()) + profile_keyboard_items(config_home, exclude_group=current_group)
  desired = "both-alts-altgr" if layouts_use_altgr(layouts, variants or "", combined_items) else "both-alts"
  return setup.atomic_write(switch_path, f"{desired}\n")


def save_keyboard(selected):
  layouts, variants = keyboard_values(selected)
  config_home = Path(os.environ.get("XDG_CONFIG_HOME") or str(Path.home() / ".config"))
  path = config_home / "omarchy/keyboard-layouts"
  original = setup.read(path) if path.exists() else None
  switch_path = config_home / "omarchy/keyboard-switch"
  original_switch = setup.read(switch_path) if switch_path.exists() else None
  group, old_layout, before = setup.live_group()
  group_changed = False
  previous_errors = setup.run(["hyprctl", "configerrors"])
  try:
    first_layout = layouts.split(",")[0]
    first_variant = variants.split(",")[0]
    group_layout = first_layout + ("-" + first_variant if first_variant else "")
    primary = next((item[0] for item in before if item[0].startswith("keyboard-")), None)
    if primary is None:
      raise RuntimeError("The current input group has no keyboard input")
    keyboard = "keyboard-" + group_layout
    # An engine kept on QWERTY for the old layout is re-decided for the new
    # one; an override the user chose stays.
    after = [[keyboard, ""]] + [
      [name, setup.engine_layout(name, group_layout) if override == setup.engine_layout(name, old_layout) else override]
      for name, override in before if name not in (primary, keyboard)]
    setup.atomic_write(path, f"XKBLAYOUT={layouts}\nXKBVARIANT={variants}\n")
    sync_keyboard_switch(config_home, layouts, variants, after, current_group=group)
    setup.run(["hyprctl", "reload"])
    errors = setup.run(["hyprctl", "configerrors"])
    if errors and errors != previous_errors:
      raise RuntimeError(errors)
    expected = [layout + (":" + variant if variant else "")
                for layout, variant in zip(layouts.split(","), variants.split(","))]
    if keyboard_selection() != expected:
      raise RuntimeError(localized("omarchy-i18n input.keyboardLayoutOverride"))
    group_changed = True
    setup.live_set(group, group_layout, after)
    if setup.live_group() != (group, group_layout, after):
      raise RuntimeError("Fcitx did not retain the keyboard selection")
  except BaseException:
    if original is None:
      path.resolve().unlink(missing_ok=True)
    else:
      setup.atomic_write(path, original)
    if original_switch is not None:
      setup.atomic_write(switch_path, original_switch)
    try:
      setup.run(["hyprctl", "reload"])
    finally:
      if group_changed:
        setup.live_set(group, old_layout, before)
    raise


def configure_keyboard():
  current = keyboard_selection()
  catalog = keyboard_catalog()
  choose("Keyboard Layouts", catalog, current, "keyboard")


def apply_selection(kind, context, values):
  catalog = context["catalog"]
  rows = picker_rows(catalog, [])
  valid = {row[1:]: key for key, row in rows.items()}
  if not isinstance(values, list) or any(not isinstance(value, str) or value not in valid for value in values):
    raise ValueError("The menu returned an invalid selection")
  selected = list(dict.fromkeys(valid[value] for value in values))
  if kind == "input":
    save_inputs(selected, context.get("overrides"))
  else:
    save_keyboard(selected)
    selected = keyboard_selection()
  print(json.dumps([rows[key][1:] for key in selected]))


def main():
  if sys.argv[1:2] == ["seed-language"] and len(sys.argv) == 3:
    seed_language(sys.argv[2])
    return
  if sys.argv[1:2] == ["add"] and len(sys.argv) == 3:
    try:
      add_input(sys.argv[2])
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
      raise SystemExit(f"Input method could not be added: {error}")
    return
  applying = len(sys.argv) == 5 and sys.argv[1] == "apply"
  kind = sys.argv[2] if applying else sys.argv[1] if len(sys.argv) == 2 else ""
  if kind not in ("input", "keyboard"):
    raise ValueError("Choose keyboard or input setup")
  failed = "omarchy-i18n input.inputMethodsFailed" if kind == "input" else "omarchy-i18n input.keyboardLayoutsFailed"
  try:
    if applying:
      apply_selection(kind, json.loads(sys.argv[3]), json.loads(sys.argv[4]))
    elif kind == "input":
      configure_inputs()
    else:
      configure_keyboard()
  except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
    title = subprocess.run(failed.split(), text=True, capture_output=True, check=True).stdout.strip()
    subprocess.run(["omarchy-notification-send", title, str(error)], check=True)
    raise SystemExit(1)


if __name__ == "__main__":
  main()
