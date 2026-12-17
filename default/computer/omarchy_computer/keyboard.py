"""Typing and key combos through a virtual keyboard carrying the person's own layout, so the
keymap it leaves on the seat (and in fcitx5's keyboard, which copies it) still has every key."""

import ctypes
import json
import os
import struct
import subprocess
import time

from .errors import ComputerError, Usage
from .wayland import Connection

MODIFIERS = {
  "ctrl": "Control", "control": "Control",
  "shift": "Shift",
  "alt": "Mod1", "option": "Mod1",
  "super": "Mod4", "meta": "Mod4", "win": "Mod4", "cmd": "Mod4", "logo": "Mod4",
}

KEYS = {
  "enter": "Return", "return": "Return",
  "esc": "Escape", "escape": "Escape",
  "tab": "Tab", "space": "space",
  "backspace": "BackSpace", "delete": "Delete", "del": "Delete", "insert": "Insert",
  "home": "Home", "end": "End",
  "pageup": "Prior", "pgup": "Prior", "pagedown": "Next", "pgdn": "Next",
  "up": "Up", "down": "Down", "left": "Left", "right": "Right",
  "menu": "Menu", "print": "Print",
}

# Keys that type nothing.
SILENT = {"Return", "Escape", "Tab", "BackSpace", "Delete", "Insert", "Home", "End", "Prior", "Next", "Up", "Down",
          "Left", "Right", "Menu", "Print"}


def function_key(name: str) -> bool:
  return name[:1] == "F" and name[1:].isdigit()


CONTROL_CHARS = {"\n": 0xFF0D, "\r": 0xFF0D, "\t": 0xFF09}  # Return, Tab
# Keys no layout gives a symbol (KEY_UNKNOWN and rarities), so pressing one reaches no app as a key.
BLANK_KEYS = (240, 222, 214, 211)


def parse_combo(combo: str) -> tuple:
  """(modifier names, key name) for one combo such as ctrl+shift+t, Return or F5."""
  parts = combo.split("+")
  if not combo or any(not p for p in parts):
    raise Usage(f'"{combo}" is not a key combo: write it like ctrl+l, shift+Tab or Return')
  *mods, key = parts
  names = []
  for mod in mods:
    if mod.lower() not in MODIFIERS:
      raise Usage(f'Unknown modifier "{mod}" in {combo}: use ctrl, shift, alt or super')
    names.append(MODIFIERS[mod.lower()])
  name = KEYS.get(key.lower())
  if name is None and len(key) > 1 and key[0] in "fF" and key[1:].isdigit():
    name = f"F{key[1:]}"
  if name is None:
    # A single letter is the key itself: ctrl+T means ctrl+t, not ctrl+shift+t.
    name = key.lower() if len(key) == 1 else key
  return names, name


class _RuleNames(ctypes.Structure):
  _fields_ = [(f, ctypes.c_char_p) for f in ("rules", "model", "layout", "variant", "options")]


class Xkb:
  def __init__(self):
    try:
      lib = ctypes.CDLL("libxkbcommon.so.0")
    except OSError as e:
      raise ComputerError(f"libxkbcommon is missing: {e}")
    vp, u32 = ctypes.c_void_p, ctypes.c_uint32
    sigs = {
      "xkb_context_new": (vp, [ctypes.c_int]),
      "xkb_keymap_new_from_names": (vp, [vp, ctypes.POINTER(_RuleNames), ctypes.c_int]),
      "xkb_keymap_new_from_string": (vp, [vp, ctypes.c_char_p, ctypes.c_int, ctypes.c_int]),
      "xkb_keymap_get_as_string": (vp, [vp, ctypes.c_int]),
      "xkb_keymap_min_keycode": (u32, [vp]),
      "xkb_keymap_max_keycode": (u32, [vp]),
      "xkb_keymap_num_layouts_for_key": (u32, [vp, u32]),
      "xkb_keymap_num_levels_for_key": (u32, [vp, u32, u32]),
      "xkb_keymap_key_get_syms_by_level": (ctypes.c_int, [vp, u32, u32, u32, ctypes.POINTER(ctypes.POINTER(u32))]),
      "xkb_keymap_key_get_mods_for_level": (ctypes.c_size_t, [vp, u32, u32, u32, ctypes.POINTER(u32), ctypes.c_size_t]),
      "xkb_keymap_mod_get_index": (u32, [vp, ctypes.c_char_p]),
      "xkb_keysym_to_utf32": (u32, [u32]),
      "xkb_utf32_to_keysym": (u32, [u32]),
      "xkb_keysym_from_name": (u32, [ctypes.c_char_p, ctypes.c_int]),
      "xkb_keysym_to_lower": (u32, [u32]),
      "xkb_keymap_unref": (None, [vp]),
    }
    for name, (res, args) in sigs.items():
      fn = getattr(lib, name)
      fn.restype, fn.argtypes = res, args
    self.lib = lib
    self.libc = ctypes.CDLL(None)
    self.libc.free.argtypes = [vp]
    self.ctx = lib.xkb_context_new(0)
    if not self.ctx:
      raise ComputerError("libxkbcommon could not start")

  def compile_names(self, layout: dict):
    names = _RuleNames(None, *((layout.get(k) or "").encode() or None for k in ("model", "layout", "variant", "options")))
    keymap = self.lib.xkb_keymap_new_from_names(self.ctx, ctypes.byref(names), 0)
    if not keymap:
      raise ComputerError(f"libxkbcommon cannot compile the keyboard layout {layout}")
    return keymap

  def compile_string(self, text: str):
    keymap = self.lib.xkb_keymap_new_from_string(self.ctx, text.encode(), 1, 0)
    if not keymap:
      raise ComputerError("libxkbcommon refused a generated keymap")
    return keymap

  def as_string(self, keymap) -> bytes:
    ptr = self.lib.xkb_keymap_get_as_string(keymap, 1)
    if not ptr:
      raise ComputerError("libxkbcommon could not write out a keymap")
    try:
      return ctypes.string_at(ptr)
    finally:
      self.libc.free(ptr)

  def keysym(self, name: str) -> int:
    if len(name) == 1:
      return self.lib.xkb_utf32_to_keysym(ord(name))
    return self.lib.xkb_keysym_from_name(name.encode(), 1)  # XKB_KEYSYM_CASE_INSENSITIVE

  def table(self, keymap) -> tuple:
    """Maps from keysym and from character to (evdev code, modifier mask, layout), preferring the
    first layout and then the fewest modifiers, so a second layout only adds what the first lacks."""
    by_sym, by_char = {}, {}
    syms = ctypes.POINTER(ctypes.c_uint32)()
    masks = (ctypes.c_uint32 * 8)()
    keypad = set()
    rank = lambda entry: (entry[2], entry[0] in keypad, bin(entry[1]).count("1"))
    # Only keycodes up to 255: apps drop keys above that, such as the phone keypad's * (evdev 522).
    for kc in range(self.lib.xkb_keymap_min_keycode(keymap), min(self.lib.xkb_keymap_max_keycode(keymap), 255) + 1):
      for group in range(self.lib.xkb_keymap_num_layouts_for_key(keymap, kc)):
        for level in range(self.lib.xkb_keymap_num_levels_for_key(keymap, kc, group)):
          if self.lib.xkb_keymap_key_get_syms_by_level(keymap, kc, group, level, ctypes.byref(syms)) != 1:
            continue
          found = self.lib.xkb_keymap_key_get_mods_for_level(keymap, kc, group, level, masks, 8)
          if not found:
            continue
          entry = (kc - 8, min(masks[:found], key=lambda m: bin(m).count("1")), group)
          sym = syms[0]
          if 0xFF80 <= sym <= 0xFFBD:  # KP_*: rank keypad keys after the main keys for the same character
            keypad.add(kc - 8)
          if sym not in by_sym or rank(entry) < rank(by_sym[sym]):
            by_sym[sym] = entry
          char = self.lib.xkb_keysym_to_utf32(sym)
          if char and (chr(char) not in by_char or rank(entry) < rank(by_char[chr(char)])):
            by_char[chr(char)] = entry
    return by_sym, by_char

  def mod_mask(self, keymap, name: str) -> int:
    index = self.lib.xkb_keymap_mod_get_index(keymap, name.encode())
    return 0 if index == 0xFFFFFFFF else 1 << index


def hyprland_layout() -> dict:
  """The layout Hyprland gives its keyboards, so typed keys mean what the person's keys mean."""
  layout = {}
  for key in ("model", "layout", "variant", "options"):
    try:
      out = subprocess.run(["hyprctl", "-j", "getoption", f"input:kb_{key}"], capture_output=True, text=True, timeout=5)
      value = json.loads(out.stdout).get("str", "")
    except (OSError, subprocess.TimeoutExpired, json.JSONDecodeError, AttributeError):
      value = ""
    if value and value != "[[EMPTY]]":
      layout[key] = value
  return layout


# Extra characters go on the letter and digit keys' codes: apps act on a key's code as well as its
# symbol (Chromium reads Escape's code as Escape whatever it types), and drop codes above 255, but
# every app takes a printable key's character from its symbol.
SLOTS = [*range(16, 26), *range(30, 39), *range(44, 51), *range(2, 12)]


def supplement(chars: list) -> str:
  """A keymap putting each character the person's layout cannot type on one of SLOTS, in order."""
  if len(chars) > len(SLOTS):
    raise ValueError("more characters than slots")
  codes = "\n".join(f"  <K{SLOTS[i]}> = {SLOTS[i] + 8};" for i in range(len(chars)))
  symbols = "\n".join(f"  key <K{SLOTS[i]}> {{ [ U{ord(c):04X} ] }};" for i, c in enumerate(chars))
  return (f'xkb_keymap {{\nxkb_keycodes "omarchy" {{\n  minimum = 8;\n  maximum = 255;\n{codes}\n}};\n'
          f'xkb_types "omarchy" {{ include "complete" }};\nxkb_compatibility "omarchy" {{ include "complete" }};\n'
          f'xkb_symbols "omarchy" {{\n{symbols}\n}};\n}};\n')


class VirtualKeyboard:
  """The person's layout on one virtual keyboard, each extra keymap on another: Hyprland hands an
  app a new keymap when the typing keyboard changes, not when one keyboard uploads another."""

  def __init__(self):
    self.xkb = Xkb()
    self.keymap = self.xkb.compile_names(hyprland_layout())
    self.real = self.xkb.as_string(self.keymap)
    self.by_sym, self.by_char = self.xkb.table(self.keymap)
    self.blank = next((c for c in BLANK_KEYS if not self.xkb.lib.xkb_keymap_num_layouts_for_key(self.keymap, c + 8)), None)
    self.wl = Connection()
    self.seat = self.wl.bind("wl_seat", 1, "seat")
    self.manager = self.wl.bind("zwp_virtual_keyboard_manager_v1", 1, "virtual keyboard")
    self.keyboards = {}  # keymap -> [object id, current modifier mask]
    self.current = None
    self.use(self.real)

  def use(self, keymap: bytes) -> None:
    if self.current is not None and self.current != keymap:
      # Release the last keyboard's modifiers first: the seat would carry them to the next one's keys.
      kb = self.keyboards[self.current]
      if kb[1] not in (None, (0, 0)):
        self.wl.send(kb[0], 2, struct.pack("<IIII", 0, 0, 0, 0))
        kb[1] = (0, 0)
    if keymap not in self.keyboards:
      kb = self.wl.new_id()
      self.wl.send(self.manager, 0, struct.pack("<II", self.seat, kb))
      fd = os.memfd_create("omarchy-computer-keymap")
      try:
        os.write(fd, keymap + b"\0")
        self.wl.send(kb, 0, struct.pack("<II", 1, len(keymap) + 1), fd=fd)  # XKB_V1
        self.wl.sync()
      finally:
        os.close(fd)
      self.keyboards[keymap] = [kb, None]
    self.current = keymap

  def tap(self, code: int, mask: int = 0, group: int = 0) -> None:
    kb = self.keyboards[self.current]
    if kb[1] != (mask, group):
      self.wl.send(kb[0], 2, struct.pack("<IIII", mask, 0, 0, group))
      kb[1] = (mask, group)
    now = int(time.monotonic() * 1000) & 0xFFFFFFFF
    self.wl.send(kb[0], 1, struct.pack("<III", now, code, 1))
    self.wl.send(kb[0], 1, struct.pack("<III", now, code, 0))
    self.wl.sync()

  def close(self) -> None:
    try:
      if self.current != self.real and self.blank is not None:
        # Leave the real layout as the last one typed with, through a key that types nothing.
        self.use(self.real)
        self.tap(self.blank)
      for keymap, (kb, _) in list(self.keyboards.items()):
        if keymap != self.real:
          self.wl.send(kb, 3)
      kb, mods = self.keyboards[self.real]
      if mods not in (None, (0, 0)):
        self.wl.send(kb, 2, struct.pack("<IIII", 0, 0, 0, 0))
      self.wl.send(kb, 3)
      self.wl.sync()
    finally:
      self.wl.close()


# Hyprland's modifier bits, which match XKB's standard Shift, Control, Mod1 and Mod4; Caps and Num Lock don't count.
BIND_MODS = 1 | 4 | 8 | 64


def _shortcuts(xkb: Xkb, by_sym: dict) -> dict:
  """(evdev code, modifier bits) -> description for every key Hyprland keeps for itself."""
  from . import hypr

  binds = hypr.query("binds")  # unreadable binds fail the command rather than let a shortcut through
  found = {}
  for b in binds if isinstance(binds, list) else []:
    if b.get("mouse") or b.get("non_consuming") or b.get("submap"):
      continue
    if b.get("keycode"):
      code = b["keycode"] - 8
      level = 0
    else:
      sym = xkb.keysym(b.get("key") or "")
      lower = xkb.lib.xkb_keysym_to_lower(sym)
      sym = lower if lower in by_sym else sym  # "W" names the w key; "plus" stays shift+=
      if sym not in by_sym:
        continue
      code, level = by_sym[sym][0], by_sym[sym][1]
    what = b.get("description") or b.get("dispatcher") or "a desktop shortcut"
    mods = b.get("modmask", 0)
    for mask in {mods & BIND_MODS, (mods | level) & BIND_MODS}:
      found[(code, mask)] = what
  return found


def resolve_keys(combos: list) -> list:
  """(evdev code, modifier mask, layout) for each combo, refusing any the layout lacks or the desktop
  keeps for itself, since those never reach the window. Called before anything is focused or sent."""
  parsed = [parse_combo(c) for c in combos]
  xkb = Xkb()
  keymap = xkb.compile_names(hyprland_layout())
  try:
    by_sym, _ = xkb.table(keymap)
    shortcuts = None
    keys = []
    for combo, (mods, name) in zip(combos, parsed):
      sym = xkb.keysym(name)
      if not sym or sym not in by_sym:
        raise Usage(f'This keyboard layout has no key "{name}" (in {combo})')
      code, mask, group = by_sym[sym]
      for mod in mods:
        mask |= xkb.mod_mask(keymap, mod)
      if shortcuts is None:
        shortcuts = _shortcuts(xkb, by_sym)
      taken = shortcuts.get((code, mask & BIND_MODS))
      if taken:
        raise Usage(f"{combo} is the desktop's shortcut for {taken}, so the window would never get it; "
                    "use an omarchy command for that instead")
      keys.append((code, mask, group))
    return keys
  finally:
    xkb.lib.xkb_keymap_unref(keymap)


def send(combos: list, text: str | None = None, window: dict | None = None, ready=None, recheck: int = 0) -> dict:
  """Press the combos, then type the text, into window (focused first) or the focused one. Everything
  is resolved and the keyboards made before focusing, so nothing slow sits between focus and keys;
  ready, if given, is the last check before the first key. With recheck it also runs between batches."""
  from . import hypr

  if text is not None and not text:
    raise Usage("Nothing to type")
  if text:
    text = text.replace("\r\n", "\n")
    bad = sorted({c for c in text if (ord(c) < 32 or 0x7F <= ord(c) < 0xA0) and c not in CONTROL_CHARS})
    if bad:
      raise Usage(f"Cannot type control characters {', '.join(repr(c) for c in bad)}: use key for keys")
  keys = resolve_keys(combos) if combos else []
  kb = VirtualKeyboard()
  try:
    plan = [(kb.real, key) for key in keys]
    if text:
      missing = sorted({c for c in text if c not in kb.by_char and c not in CONTROL_CHARS})
      extra = {}  # character -> (keymap, code)
      for start in range(0, len(missing), len(SLOTS)):
        chunk = missing[start : start + len(SLOTS)]
        compiled = kb.xkb.compile_string(supplement(chunk))
        keymap = kb.xkb.as_string(compiled)
        kb.xkb.lib.xkb_keymap_unref(compiled)
        extra.update({c: (keymap, (SLOTS[i], 0, 0)) for i, c in enumerate(chunk)})
      for c in text:
        entry = kb.by_sym.get(CONTROL_CHARS[c]) if c in CONTROL_CHARS else kb.by_char.get(c)
        if c not in extra and entry is None:
          raise ComputerError(f"This keyboard layout has no key for {c!r}")
        plan.append(extra[c] if c in extra else (kb.real, entry))
    for keymap, _ in plan:
      kb.use(keymap)  # upload every keymap now; switching between them later is instant
    kb.use(kb.real)
    if window is not None:
      hypr.focus(window)
    if ready is not None:
      ready()
    for index, (keymap, key) in enumerate(plan):
      if index and ready is not None and recheck and index % recheck == 0:
        ready()
      kb.use(keymap)
      kb.tap(*key)
  finally:
    kb.close()
  result = {}
  if combos:
    result["keys"] = combos
  if text:
    result["typed"] = len(text)
  return result


# xkb modifier -> Hyprland's name for it, for keys sent to a window without focusing it.
HYPR_MODS = (("Shift", "SHIFT"), ("Lock", "CAPS"), ("Control", "CTRL"), ("Mod1", "ALT"), ("Mod2", "MOD2"),
             ("Mod3", "MOD3"), ("Mod4", "SUPER"), ("Mod5", "MOD5"))


def window_plan(combos: list, text: str | None, by_sym: dict, by_char: dict, keysym, mod_bits: dict) -> list:
  """(Hyprland mods, keycode) for each combo, then each character. Hyprland's send_key_state
  dispatch sends modifiers with layout group 0, regardless of the active group on the seat."""
  plan = []
  for combo in combos:
    mods, name = parse_combo(combo)
    entry = by_sym.get(keysym(name))
    if entry is None or entry[2] != 0:
      raise Usage(f'This keyboard layout has no key "{name}" (in {combo})')
    code, mask, _ = entry
    for mod in mods:
      mask |= mod_bits.get(mod, 0)
    plan.append((code, mask))
  for c in text or "":
    entry = by_sym.get(CONTROL_CHARS[c]) if c in CONTROL_CHARS else by_char.get(c)
    if entry is None or entry[2] != 0:
      raise ComputerError(f"This keyboard layout has no key for {c!r}, and a window on the agent's workspace only "
                          "takes keys the layout has: fill the field with press --text instead")
    plan.append(entry[:2])
  return [(" ".join(hy for name, hy in HYPR_MODS if mask & mod_bits.get(name, 0)), code + 8) for code, mask in plan]


def resolve_window_keys(combos: list, text: str | None) -> list:
  xkb = Xkb()
  keymap = xkb.compile_names(hyprland_layout())
  try:
    by_sym, by_char = xkb.table(keymap)
    bits = {name: xkb.mod_mask(keymap, name) for name, _ in HYPR_MODS}
    return window_plan(combos, text, by_sym, by_char, xkb.keysym, bits)
  finally:
    xkb.lib.xkb_keymap_unref(keymap)


def send_to(window: dict, combos: list, text: str | None = None, ready=None) -> dict:
  """Press the combos, then type the text, into window without focusing it or touching the pointer, as
  Hyprland's key events addressed to that window. ready, if given, is called just before the keys go out
  and stops them by raising."""
  from . import hypr

  if text is not None and not text:
    raise Usage("Nothing to type")
  if text:
    text = text.replace("\r\n", "\n")
    bad = sorted({c for c in text if (ord(c) < 32 or 0x7F <= ord(c) < 0xA0) and c not in CONTROL_CHARS})
    if bad:
      raise Usage(f"Cannot type control characters {', '.join(repr(c) for c in bad)}: use key for keys")
  plan = resolve_window_keys(combos, text)
  target = f"address:{window['address']}"
  if window.get("xwayland"):
    # Hyprland sends a key addressed to an XWayland window to the focused one instead, when that is XWayland too.
    active = hypr.query("activewindow")
    if isinstance(active, dict) and active.get("xwayland") and active.get("address") != window["address"]:
      raise ComputerError(f"{window['class'] or window['address']} is an XWayland app, and while the person works in "
                          f"{active.get('class') or 'another'}, also XWayland, its keys would reach theirs: press its controls instead")
  if ready:
    ready()
  hypr.dispatch_all([f'hl.dsp.send_key_state({{ mods = "{mods}", key = "code:{code}", state = "{state}", window = "{target}" }})'
                     for mods, code in plan for state in ("down", "up")])
  result = {}
  if combos:
    result["keys"] = combos
  if text:
    result["typed"] = len(text)
  return result
