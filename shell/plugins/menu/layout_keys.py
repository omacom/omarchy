"""Print what every key types on each configured keyboard layout.

Search in the menu matches what the user types, so a query typed on the wrong
layout finds nothing: "ашкуаўч" for "firefox" on us,by. This reads the
configured layouts through libxkbcommon and prints a JSON array with one row
per layout. Every row lists the character each key types, plain and shifted,
in the same key order, so the character at one position in two rows comes from
the same key press: on us,by, "o" and "ў" share a position.

Fewer than two layouts print [], as there is nothing to retype between.
"""

import ctypes
import json
import subprocess
import sys


XKB_KEYMAP_COMPILE_NO_FLAGS = 0
LEVELS = (0, 1)
# <AD01>..<AD12>, <AC01>..<AC11> and <AB01>..<AB10>: the three letter rows.
LETTER_KEYCODES = frozenset((*range(24, 36), *range(38, 49), *range(52, 62)))


class RuleNames(ctypes.Structure):
  _fields_ = [(name, ctypes.c_char_p) for name in ("rules", "model", "layout", "variant", "options")]


def hyprland_option(name):
  try:
    output = subprocess.run(["hyprctl", "-j", "getoption", f"input:{name}"],
                            capture_output=True, text=True, timeout=2).stdout
    return json.loads(output).get("str") or ""
  except (OSError, subprocess.SubprocessError, ValueError):
    return ""


def load_xkb():
  xkb = ctypes.CDLL("libxkbcommon.so.0")
  xkb.xkb_context_new.restype = ctypes.c_void_p
  xkb.xkb_context_new.argtypes = [ctypes.c_int]
  xkb.xkb_keymap_new_from_names.restype = ctypes.c_void_p
  xkb.xkb_keymap_new_from_names.argtypes = [ctypes.c_void_p, ctypes.POINTER(RuleNames), ctypes.c_int]
  xkb.xkb_keymap_num_layouts.restype = ctypes.c_uint32
  xkb.xkb_keymap_num_layouts.argtypes = [ctypes.c_void_p]
  xkb.xkb_keymap_min_keycode.restype = ctypes.c_uint32
  xkb.xkb_keymap_min_keycode.argtypes = [ctypes.c_void_p]
  xkb.xkb_keymap_max_keycode.restype = ctypes.c_uint32
  xkb.xkb_keymap_max_keycode.argtypes = [ctypes.c_void_p]
  xkb.xkb_keymap_key_get_syms_by_level.restype = ctypes.c_int
  xkb.xkb_keymap_key_get_syms_by_level.argtypes = [
    ctypes.c_void_p, ctypes.c_uint32, ctypes.c_uint32, ctypes.c_uint32,
    ctypes.POINTER(ctypes.POINTER(ctypes.c_uint32))]
  xkb.xkb_keysym_to_utf32.restype = ctypes.c_uint32
  xkb.xkb_keysym_to_utf32.argtypes = [ctypes.c_uint32]
  xkb.xkb_keymap_unref.argtypes = [ctypes.c_void_p]
  xkb.xkb_context_unref.argtypes = [ctypes.c_void_p]
  return xkb


def compile_keymap(xkb, context, names):
  encoded = [value.encode() if value else None for value in names]
  return xkb.xkb_keymap_new_from_names(context, ctypes.byref(RuleNames(*encoded)), XKB_KEYMAP_COMPILE_NO_FLAGS)


def key_char(xkb, keymap, keycode, layout, level):
  syms = ctypes.POINTER(ctypes.c_uint32)()
  if xkb.xkb_keymap_key_get_syms_by_level(keymap, keycode, layout, level, ctypes.byref(syms)) != 1:
    return ""
  codepoint = xkb.xkb_keysym_to_utf32(syms[0])
  return chr(codepoint) if codepoint >= 0x20 and codepoint != 0x7f else ""


def layout_rows(xkb, keymap):
  layouts = range(xkb.xkb_keymap_num_layouts(keymap))
  rows = [[] for _ in layouts]
  # A reader takes the first key that types a character, so the letter rows
  # lead: a layout that also has a letter on the number row or the keypad
  # (Gothic numerals are letters) means the letter key.
  keycodes = range(xkb.xkb_keymap_min_keycode(keymap), xkb.xkb_keymap_max_keycode(keymap) + 1)
  for keycode in sorted(keycodes, key=lambda keycode: keycode not in LETTER_KEYCODES):
    for level in LEVELS:
      chars = [key_char(xkb, keymap, keycode, layout, level) for layout in layouts]
      if any(chars):
        for row, char in zip(rows, chars):
          row.append(char)
  return rows if len(rows) > 1 else []


def main(argv):
  if len(argv) > 1:
    names = ["", "", argv[1], argv[2] if len(argv) > 2 else "", ""]
  else:
    names = [hyprland_option(f"kb_{name}") for name in ("rules", "model", "layout", "variant", "options")]

  rows = []
  if "," in names[2]:
    xkb = load_xkb()
    context = xkb.xkb_context_new(0)
    if context:
      # Letters come from the layout and its variant. When a rules file, a
      # model or an option fails to resolve here, they are enough on their own.
      keymap = compile_keymap(xkb, context, names) or compile_keymap(xkb, context, ["", "", names[2], names[3], ""])
      if keymap:
        rows = layout_rows(xkb, keymap)
        xkb.xkb_keymap_unref(keymap)
      xkb.xkb_context_unref(context)

  # ASCII escapes, so the output does not depend on the locale's encoding.
  print(json.dumps(rows, separators=(",", ":")))
  return 0


if __name__ == "__main__":
  sys.exit(main(sys.argv))
