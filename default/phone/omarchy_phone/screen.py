"""What is on the phone's screen: its controls, numbered so a number keeps meaning the same control,
its text, and what changed after an action."""

import re

from .errors import NotFound, PhoneError

# Windows a person acts on. The status and navigation bars are system windows too, but small; the
# notification shade and system dialogs are large, focused or both.
SKIP_WINDOWS = {"keyboard", "overlay", "divider"}
ACTIONABLE = {"clickable", "longclickable", "editable", "checked", "unchecked", "scrollable"}


def _role(node: dict, flags: set) -> str:
  cls = node["class"].rsplit(".", 1)[-1]
  if "editable" in flags or cls in ("EditText", "AutoCompleteTextView"):
    return "field"
  if "Switch" in cls:
    return "switch"
  if "CheckBox" in cls:
    return "checkbox"
  if "RadioButton" in cls:
    return "radio"
  if "SeekBar" in cls or "Slider" in cls:
    return "slider"
  if "Spinner" in cls:
    return "dropdown"
  if "Tab" in cls:
    return "tab"
  if flags & {"checked", "unchecked"}:
    return "toggle"
  if "Button" in cls or "ImageView" in cls or cls in ("TextView", "View"):
    return "button" if flags & {"clickable", "longclickable"} else "list"
  if not flags & {"clickable", "longclickable"}:
    return "list"
  return "item"


def _humanize_id(view_id: str) -> str:
  return re.sub(r"[_\s]+", " ", view_id.rsplit("/", 1)[-1]).strip() if view_id else ""


def _large(w: dict, tree: dict) -> bool:
  l, t, r, b = w["bounds"]
  return (r - l) * (b - t) * 2 >= tree["width"] * tree["height"]


def _dialog(w: dict, tree: dict) -> bool:
  # A focused system window the size of a dialog, such as the USB debugging prompt, never the
  # status or navigation bar, which are thin strips along an edge.
  l, t, r, b = w["bounds"]
  return bool(w.get("focused")) and (b - t) * 7 >= tree["height"]


def _overlap(a: list, b: list) -> bool:
  return a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3]


def _windows(tree: dict) -> list:
  windows = sorted(tree["windows"], key=lambda w: -w.get("layer", 0))
  shown = [w for w in windows if w["type"] not in SKIP_WINDOWS
           and (w["type"] == "app" or _large(w, tree) or _dialog(w, tree))]
  # What a dialog or the notification shade covers is out of reach: an accessibility click would
  # still reach it, behind the person's back. Split-screen halves do not overlap and both stay.
  top = next((w for w in shown if w.get("focused")), None) or next((w for w in shown if w.get("active")), None)
  if not top:
    return shown
  return [w for w in shown if w is top or w.get("layer", 0) > top.get("layer", 0) or not _overlap(w["bounds"], top["bounds"])]


def foreground(tree: dict) -> dict:
  """The window the person is in: a system window over the app such as the notification shade,
  else the active app window, else the topmost app window."""
  shown = _windows(tree)
  apps = [w for w in shown if w["type"] == "app"]
  showing = {}
  for n in tree["nodes"]:
    window = int(n["key"].split(":")[0])
    showing[window] = showing.get(window, 0) + 1
  over = next((w for w in shown if w["type"] != "app" and (w.get("focused") or w.get("active"))
               and showing.get(w["id"], 0) > 1), None)
  w = over or next((w for w in apps if w.get("active")), None) or next(iter(apps), None) or next(iter(shown), None)
  return {"package": w["package"], "title": w["title"]} if w else {"package": "", "title": ""}


def snapshot(tree: dict, state: dict) -> dict:
  """The controls on screen, numbered from `state`, and the app in front."""
  shown = {w["id"]: w for w in _windows(tree)}
  nodes = tree["nodes"]
  children = {}
  for i, n in enumerate(nodes):
    children.setdefault(n["parent"], []).append(i)

  def actionable(i):
    return bool(set(nodes[i]["flags"]) & ACTIONABLE)

  # A row is named by the text inside it, leaving out controls of its own, such as its switch.
  def label(i, depth=0, parts=None):
    parts = [] if parts is None else parts
    for c in children.get(i, []):
      if len(parts) >= 4 or depth > 6:
        break
      if actionable(c):
        continue
      own = nodes[c]["text"] or nodes[c]["desc"]
      if own:
        parts.append(own)
      label(c, depth + 1, parts)
    return parts

  # A control in a list belongs to the row it sits in, clickable or not: the nearest container
  # inside the list with text of its own, which tells one row's Delete button from the next.
  def row_of(i):
    row, parent = None, nodes[i]["parent"]
    while parent >= 0:
      if "scrollable" in nodes[parent]["flags"]:
        return row or ""
      if row is None and label(parent):
        row = " ".join(" ".join(label(parent)).split())[:120]
      parent = nodes[parent]["parent"]
    return ""

  def scroll_axis(i):
    cls = nodes[i]["class"].rsplit(".", 1)[-1]
    # ViewPager2 reports ViewPager for both orientations. Forward can mean either down or right.
    if "ViewPager" in cls:
      return None
    if cls == "HorizontalScrollView":
      return "horizontal"
    if cls in ("ScrollView", "NestedScrollView", "ListView"):
      return "vertical"
    # Grid layouts report one class for both directions, but a tall one runs down the screen.
    l, t, r, b = nodes[i]["bounds"]
    if cls in ("GridView", "StaggeredGridLayoutManager") and (b - t) * 2 >= tree["height"]:
      return "vertical"
    # A carousel and a grid with one visible row can look identical at any height.
    bounds = (nodes[row]["bounds"] for row in children.get(i, []))
    boxes = [(l, t, r, b) for l, t, r, b in bounds if r > l and b > t]
    # ViewPager2 keeps its pages in an inner list of their own, which turns like the pager.
    parent = nodes[i]["parent"]
    if len(boxes) < 2 and parent >= 0 and "ViewPager" in nodes[parent]["class"]:
      return None
    if len(boxes) > 1:
      stacked = max(t for l, t, r, b in boxes) >= min(b for l, t, r, b in boxes)
      adjacent = max(l for l, t, r, b in boxes) >= min(r for l, t, r, b in boxes)
      return "vertical" if stacked and not adjacent else None
    # With no second row to compare, a wide list filling a landscape screen is still usually vertical.
    l, t, r, b = nodes[i]["bounds"]
    return "horizontal" if r - l > b - t and (b - t) * 2 < tree["height"] else "vertical"

  controls = []
  says = {}
  scrollable = {}
  by_index = {}
  for i, n in enumerate(nodes):
    window = int(n["key"].split(":")[0])
    if window not in shown or not actionable(i):
      continue
    l, t, r, b = n["bounds"]
    if r <= l or b <= t:
      continue
    flags = set(n["flags"])
    role = _role(n, flags)
    parent = n["parent"]
    while parent >= 0 and parent not in by_index:
      parent = nodes[parent]["parent"]
    row = row_of(i) or (by_index[parent]["name"] if parent >= 0 else "")
    if role == "field":
      name = n.get("hint") or n["desc"] or (n["text"] if "hintshown" in flags else "")
      name = name or " ".join(label(i)) or _humanize_id(n["id"])
    elif role in ("switch", "checkbox", "radio", "toggle") and not (n["text"] or n["desc"]):
      # A switch rarely names itself: its row says what it turns on.
      name = row or " ".join(label(n["parent"])) or _humanize_id(n["id"])
    else:
      name = n["text"] or n["desc"] or " ".join(label(i)) or _humanize_id(n["id"])
    name = " ".join(name.split())[:120]
    if not name and role != "field":
      continue  # nothing to call it by, nor to say what it does
    # View ids are unique within an app's process, so a control keeps its number when its
    # screen comes back in a window with a new id.
    c = {"key": n["key"], "id": f"{shown[window]['package']}:{n['key'].split(':', 1)[1]}", "role": role, "name": name}
    if role == "field" and "hintshown" not in flags:
      c["value"] = "" if "password" in flags else n["text"][:200].replace("\n", " ")
    states = [s for s in ("focused", "checked", "unchecked", "selected", "password") if s in flags]
    if "disabled" in flags:
      states.append("disabled")
    if states:
      c["states"] = states
    c["center"] = {"x": (l + r) // 2, "y": (t + b) // 2}
    c["box"] = [l, t, r, b]
    if row and row != name:
      c["row"] = row
    by_index[i] = c
    controls.append(c)
    says[n["key"]] = f"{n['text']}\x1f{n['desc']}\x1f{n.get('hint', '')}"
    if "scrollable" in flags:
      scrollable[n["key"]] = scroll_axis(i)

  _number(controls, state)
  return {"app": foreground(tree), "controls": controls, "says": says, "scrollable": scrollable,
          "text": _lines(tree), "keyboard": any(w["type"] == "keyboard" for w in tree["windows"])}


def _signature(c: dict) -> str:
  # The row too: a recycled list row's Delete button showing another row is another control.
  return f"{c['role']}\x1f{c['name']}\x1f{c.get('row', '')}"


def _number(controls: list, state: dict):
  """A control keeps its number while it is on screen. A recycled view, the same key showing
  something else, gets a new number, so an old number never comes to mean a different control."""
  known = state.get("numbers", {})
  counter = state.get("next", 1)
  numbers = {}
  for c in controls:
    entry = known.get(c["id"])
    if entry and entry[1] == _signature(c):
      c["n"] = entry[0]
    else:
      c["n"] = counter
      counter += 1
    numbers[c["id"]] = [c["n"], _signature(c)]
  state["numbers"] = numbers
  state["next"] = counter


def find(snap: dict, query: str, role=None) -> dict:
  """A control by its number from a listing, or by its name or value."""
  controls = [c for c in snap["controls"] if not role or c["role"] == role]
  if query.isdigit():
    n = int(query)
    match = next((c for c in controls if c["n"] == n), None)
    if match:
      return match
    raise NotFound(f"Control {n} is no longer on screen, or changed. List the controls again.")
  q = query.casefold()
  for test in (lambda c: c["name"].casefold() == q or c.get("value", "").casefold() == q,
               lambda c: q in c["name"].casefold() or q in c.get("value", "").casefold()):
    matches = [c for c in controls if test(c)]
    if len(matches) == 1:
      return matches[0]
    if matches:
      raise NotFound(f'{len(matches)} controls match "{query}". Press one by its number.', candidates=matches[:12])
  raise NotFound(f'No control matches "{query}". See them with: omarchy phone controls')


def read(tree: dict, limit: int) -> str:
  """The text on screen, top window first, each piece once."""
  return "\n".join(_lines(tree))[:limit]


def _lines(tree: dict) -> list:
  shown = {w["id"] for w in _windows(tree)}
  lines = []
  for n in tree["nodes"]:
    if int(n["key"].split(":")[0]) not in shown or "password" in n["flags"]:
      continue
    for piece in (n["text"], n["desc"] if n["desc"] != n["text"] else ""):
      piece = piece.strip()
      if piece and (not lines or lines[-1] != piece):
        lines.append(piece)
  return lines


def changes(before: dict, after: dict) -> dict:
  """What an action changed: the whole listing when it left the screen it was on, else the controls
  that are new or changed and the ones gone."""
  keyboard = {"keyboard": "shown" if after["keyboard"] else "hidden"} if before["keyboard"] != after["keyboard"] else {}
  if before["app"] != after["app"]:
    return {"app": after["app"], "moved": True, "controls": after["controls"], **keyboard}
  seen = {(c["id"], _signature(c)) for c in before["controls"]}
  now = {(c["id"], _signature(c)) for c in after["controls"]}
  new = [c for c in after["controls"] if (c["id"], _signature(c)) not in seen
         or c.get("value") != _value(before, c) or c.get("states") != _states(before, c)]
  gone = [c for c in before["controls"] if (c["id"], _signature(c)) not in now]
  # A result or an error is often plain text, not a control.
  # Text a listed control already carries in its name or value is said once, there.
  said = [c["name"] for c in after["controls"]] + [c.get("value", "") for c in after["controls"]]
  text = []
  for line in after["text"]:
    if line not in before["text"] and line not in text and not any(line in s for s in said):
      text.append(line)
  return {"app": after["app"], "new": new, "gone": gone, "same": len(after["controls"]) - len(new), "text": text, **keyboard}


def _value(snap, c):
  return next((b.get("value") for b in snap["controls"] if b["id"] == c["id"]), c.get("value"))


def _states(snap, c):
  return next((b.get("states") for b in snap["controls"] if b["id"] == c["id"]), c.get("states"))


def require_unlocked(info: dict):
  # An answer without a lock state is taken as locked.
  if info.get("locked", True) and info.get("secure", True):
    raise PhoneError("The phone is locked. Ask the person to unlock it; its PIN is theirs to enter.")


def check_pressable(c: dict):
  if "disabled" in c.get("states", []):
    raise PhoneError(f'{c["role"]} "{c["name"]}" is disabled')
  if c["role"] == "list":
    raise PhoneError(f'"{c["name"]}" is a list. Scroll it with: omarchy phone scroll down {c["n"]}')
