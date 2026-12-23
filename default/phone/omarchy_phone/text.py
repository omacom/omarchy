"""The default output: a few short lines a model reads at a glance, instead of JSON it pays for in tokens."""

import json


def _q(text) -> str:
  return json.dumps(str(text), ensure_ascii=False)


def control(c: dict, boxes: bool = False, row: bool = True) -> str:
  parts = [str(c["n"])] if "n" in c else []
  parts += [c["role"], _q(c["name"])]
  if "value" in c:
    parts.append(f"= {_q(c['value'])}")
  if row and c.get("row"):
    parts.append(f"in {_q(c['row'])}")
  if c.get("states"):
    parts.append(f"[{' '.join(c['states'])}]")
  if boxes and c.get("center"):
    parts.append(f"@{c['center']['x']},{c['center']['y']}")
  return " ".join(parts)


def app(a: dict) -> str:
  return f"{a['package']} {_q(a['title'])}" if a.get("package") else "no app in front"


def _listing(controls: list, boxes: bool = False) -> list:
  # A row only tells apart controls that share a name, such as a Delete on every line.
  names = {}
  for c in controls:
    names[(c["role"], c["name"])] = names.get((c["role"], c["name"]), 0) + 1
  return [control(c, boxes, names[(c["role"], c["name"])] > 1) for c in controls]


def changes(c: dict) -> list:
  head = f"now {app(c['app'])}" + (f", keyboard {c['keyboard']}" if c.get("keyboard") else "")
  if c.get("moved"):
    shown = c["controls"][:60]
    more = len(c["controls"]) - len(shown)
    return [head + ":"] + _listing(shown) + ([f"{more} more: omarchy phone controls"] if more > 0 else [])
  text = [f"new text: {_q(line[:160])}" for line in c.get("text", [])[:8]]
  if not c["new"] and not c["gone"]:
    return [head + (": nothing else changed" if not text else ":")] + text
  counts = [f"{len(c['new'])} new or changed" if c["new"] else "", f"{len(c['gone'])} gone" if c["gone"] else "",
            f"{c['same']} as before"]
  lines = [head + ": " + ", ".join(filter(None, counts))]
  lines += [control(e) for e in c["new"][:40]]
  if len(c["new"]) > 40:
    lines.append(f"{len(c['new']) - 40} more: omarchy phone controls")
  if c["gone"]:
    names = ", ".join(f"{g['role']} {_q(g['name'])}" for g in c["gone"][:8])
    lines.append(f"gone: {names}" + (f" and {len(c['gone']) - 8} more" if len(c["gone"]) > 8 else ""))
  return lines + text


def _notes(result: dict) -> list:
  return [result[k] for k in ("truncated", "note", "hint") if result.get(k)]


def _with_changes(line: str, result: dict) -> str:
  return "\n".join([line] + _notes(result) + (changes(result["changes"]) if result.get("changes") else []))


def render(verb: str, result: dict) -> str:
  if verb == "status":
    if result.get("locked"):
      power = "locked" + ("" if result.get("secure", True) else " without a PIN")
    else:
      power = "awake" if result.get("awake", True) else "asleep"
    lines = [f"{result['model']} (Android {result['release']}) {result['serial']} over {result['transport']},"
             f" {result['width']}x{result['height']}, {power}",
             f"in front: {app(result['app'])}" + (", keyboard shown" if result.get("keyboard") else "")]
    return "\n".join(lines)
  if verb == "apps":
    return "\n".join(f"{_q(x['name'])} {x['package']}" for x in result["apps"]) or "no apps match"
  if verb == "controls":
    return "\n".join([app(result["app"])] + _listing(result["controls"], result.get("boxes")) + _notes(result))
  if verb == "read":
    return result["text"]
  if verb == "screenshot":
    image = result["image"]
    return (f"{result['path']} {image['width']}x{image['height']} of the {result['width']}x{result['height']} screen"
            f" (scale {result['scale']})")
  if verb == "send":
    return "\n".join(f"sent {s['file']} to {s['on_phone']}" for s in result["sent"])
  if verb == "photo":
    from .files import ago
    return "\n".join(f"{p['path']} taken {ago(p['taken'])}" for p in result["photos"])
  if verb == "press":
    done = "filled" if "filled" in result else "pressed"
    entered = " and submitted it" if result.get("entered") else ""
    return _with_changes(f"{done} {control(result[done])} via {result['via']}{entered}", result)
  if verb == "open":
    o = result["opened"]
    return _with_changes(f"opened {o['link']}" if "link" in o else f"opened {_q(o['name'])} {o['package']}", result)
  if verb == "tap":
    t = result["tapped"]
    return _with_changes(f"{'long-' if t['long'] else ''}tapped {t['x']:g},{t['y']:g}", result)
  if verb == "swipe":
    s = result["swiped"]
    return _with_changes(f"swiped {s['from']['x']:g},{s['from']['y']:g} to {s['to']['x']:g},{s['to']['y']:g}", result)
  if verb == "scroll":
    s = result["scrolled"]
    how = (f" {_q(s['list']['name'])}" if s.get("list") else "") + (" by swiping" if s.get("swiped") else "")
    return _with_changes(f"scrolled {s['direction']}{how}", result)
  if verb == "type":
    return _with_changes(f"typed {result['typed']} characters", result)
  if verb == "key":
    return _with_changes("sent " + " ".join(result["keys"]), result)
  return json.dumps(result, ensure_ascii=False)


def candidates(details: dict) -> str:
  lines = []
  for c in details.get("candidates", []):
    if "role" in c:
      lines.append("  " + control(c))
    elif "activity" in c:
      lines.append(f"  {_q(c['name'])} {c['package']}")
    else:
      lines.append("  " + " ".join(str(v) for v in c.values() if v))
  return "\n".join(lines)
