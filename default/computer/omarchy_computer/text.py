"""The default output: a few short lines a model reads at a glance, instead of JSON it pays for in tokens."""

import json
import re


SECRET = re.compile(r"pass(word|wd|phrase|code|key)|\bpin\b|secret|\botp\b|one.time|verification code|auth\w* code|"
                    r"card number|security code|\bcvc\b|\bcvv\b", re.I)


def begins(label: str, words: str) -> bool:
  """Whether label starts with words and a word ends there: "Save" begins "Save as…", "new" does not begin "News"."""
  return label.startswith(words) and not label[len(words):len(words) + 1].isalnum()


def _q(text) -> str:
  return json.dumps(str(text), ensure_ascii=False)


def control(e: dict, boxes: bool = False, row: bool = True) -> str:
  parts = [str(e["n"])] if "n" in e else []
  parts += [e["role"], _q(e["name"])]
  if "value" in e:
    parts.append(f"= {_q(e['value'])}" + (" and more" if e.get("cut") else ""))
  label = next((part for part in str(e.get("row", "")).split("|") if any(ch.isalnum() for ch in part)), "")
  if row and label:
    parts.append(f"in {_q(label)}")
  if e.get("states"):
    parts.append(f"[{' '.join(e['states'])}]")
  if boxes and e.get("center"):
    parts.append(f"@{e['center']['x']},{e['center']['y']}")
  return " ".join(parts)


def window(w: dict) -> str:
  flags = [f for f in ("focused", "floating", "fullscreen", "pinned") if w.get(f)]
  if not w.get("visible", True):
    flags.append("hidden")
  line = f"{w['address']} {w['class']} {_q(w['title'])} {w['width']}x{w['height']} at {w['x']},{w['y']} workspace {w['workspace']}"
  return line + (f" [{' '.join(flags)}]" if flags else "")


def changes(c: dict) -> list:
  if "unknown" in c:
    return [f"after: {c['unknown']}"]
  w = c["window"]
  if c.get("closed"):
    return [f"{w['class']} {_q(w['title'])} closed"]
  if c.get("says"):
    return changes({key: value for key, value in c.items() if key != "says"}) + ["now says: " + "; ".join(map(_q, c["says"]))]
  if c.get("reordered"):
    told = changes({key: value for key, value in c.items() if key != "reordered"}) if c["new"] or c["gone"] else [f"now {w['class']} {_q(w['title'])}:"]
    return told + ["the controls are in a new order: omarchy agent computer controls"] + ([c["note"]] if c.get("note") and not (c["new"] or c["gone"]) else [])
  head = f"now {w['class']} {_q(w['title'])}"
  if "controls" in c:
    shown = c["controls"][:60]
    more = len(c["controls"]) - len(shown)
    return ([head + (" (another window)" if c.get("moved") else "") + ":"] + [control(e) for e in shown]
            + ([f"{more} more: omarchy agent computer controls"] if more > 0 else []) + ([c["note"]] if c.get("note") else []))
  if not c["new"] and not c["gone"]:
    return [head + ": no controls changed (text is not compared: omarchy agent computer read)"] + ([c["note"]] if c.get("note") else [])
  counts = [f"{len(c['new'])} new or changed" if c["new"] else "", f"{len(c['gone'])} gone" if c["gone"] else "",
            f"{c['same']} as before"]
  lines = [head + ": " + ", ".join(filter(None, counts))]
  lines += [control(e) for e in c["new"][:40]]
  if len(c["new"]) > 40:
    lines.append(f"{len(c['new']) - 40} more: omarchy agent computer controls")
  if c.get("note"):
    lines.append(c["note"])
  if c["gone"]:
    names = ", ".join(f"{g['role']} {_q(g['name'])}" for g in c["gone"][:8])
    lines.append(f"gone: {names}" + (f" and {len(c['gone']) - 8} more" if len(c["gone"]) > 8 else ""))
  return lines


def _notes(result: dict) -> list:
  return [result[k] for k in ("truncated", "note", "hint") if result.get(k)]


def render(verb: str, result: dict) -> str:
  if verb == "windows":
    lines = [f"monitor {m['name']} {m['width']}x{m['height']} at {m['x']},{m['y']} scale {m['scale']} workspace {m['workspace']}"
             + (" [focused]" if m.get("focused") else "") for m in result["monitors"]]
    lines += [window(w) for w in result["windows"]]
    cursor = result.get("cursor") or {}
    if cursor.get("x") is not None:
      lines.append(f"cursor {cursor['x']},{cursor['y']}")
    return "\n".join(lines)
  if verb == "controls":
    w = result["window"]
    # A row only tells apart controls that share a name, such as a Delete on every line, or says why --find matched.
    names = {}
    for e in result["controls"]:
      names[(e["role"], e["name"])] = names.get((e["role"], e["name"]), 0) + 1
    lines = [f"{w['class']} {_q(w['title'])}"] + [
      control(e, result.get("boxes"), names[(e["role"], e["name"])] > 1 or "find" in result) for e in result["controls"]]
    return "\n".join(lines + _notes(result))
  if verb == "read":
    return "\n".join([result["text"]] + _notes(result))
  if verb == "press":
    done = "filled" if "filled" in result else "pressed"
    entered = " and pressed Enter" if result.get("entered") else ""
    return "\n".join([f"{done} {control(result[done])} via {result['via']}{entered}"] + _notes(result)
                     + (changes(result["changes"]) if result.get("changes") else []))
  if verb == "point":
    if "cleared" in result:
      return "the note is gone" if result["cleared"] else "there was no note"
    return "\n".join([f"pointing at {control(result['pointed'])}: {result['note_text']}"] + _notes(result))
  if verb == "screenshot":
    image = result["image"]
    line = (f"{result['path']} {image['width']}x{image['height']} showing {result['width']}x{result['height']}"
            f" at {result['x']},{result['y']} (scale {result['scale']})")
    if result.get("click_at"):
      line += f'\nClick an image point with `omarchy agent computer click-at X Y --shot {_q(result["path"])}`'
    return "\n".join([line] + _notes(result))
  if verb == "sequence":
    lines = [render(step["verb"], step["result"]) for step in result["steps"]]
    return "\n".join(lines + (changes(result["changes"]) if result.get("changes") else []))
  if verb in ("key", "type"):
    said = []
    if result.get("keys"):
      said.append("sent " + " ".join(result["keys"]))
    if result.get("typed"):
      said.append(f"typed {result['typed']} characters")
    return "\n".join(["; ".join(said) or "done"] + (changes(result["changes"]) if result.get("changes") else []))
  if verb == "launch":
    return "\n".join([f"launched {result['launched']}"] + ([window(result["window"])] if result.get("window") else [])
                     + _notes(result))
  if verb in ("show", "hide"):
    return f"agent workspace {result['agent_workspace']}"
  if verb == "borrow":
    if result["borrowed"]:
      return ("your workspace is on the person's screen: click, drag, scroll and move now reach your windows.\n"
              "Give it back with omarchy agent computer hide as soon as you are done")
    return "the person has not lent the screen: carry on without the pointer, or tell them what you could not do"
  if verb == "ask":
    line = f"asked: {result['asked']}"
    if "answered" in result:
      line += ("\nthe person looked at the agent workspace and left it" if result["answered"]
               else "\nno answer yet" + (": they looked but have not left the agent workspace" if result.get("seen") else ""))
    return line
  for done in ("clicked", "moved", "scrolled", "dragged"):
    if done in result:
      d = result[done]
      if done == "dragged":
        return f"dragged {d['from']['x']:g},{d['from']['y']:g} to {d['to']['x']:g},{d['to']['y']:g}"
      if done == "scrolled":
        at = f" at {d['x']:g},{d['y']:g}" if d.get("x") is not None else ""
        return f"scrolled {d['notches']}{' horizontally' if d['horizontal'] else ''}{at}"
      extra = f" {d['button']}" if d.get("button", "left") != "left" else ""
      extra += " twice" if d.get("count") == 2 else ""
      return f"{done} {d['x']:g},{d['y']:g}{extra}"
  return json.dumps(result, ensure_ascii=False)


def candidates(details: dict) -> str:
  lines = []
  for c in details.get("candidates", []):
    if isinstance(c, dict) and "role" in c:
      lines.append("  " + control(c))
    elif isinstance(c, dict) and "address" in c:
      lines.append(f"  {c['address']} {c.get('class', '')} {_q(c.get('title', ''))}")
    else:
      lines.append(f"  {c}")
  rest = {k: v for k, v in details.items() if k != "candidates"}
  if rest:
    lines.append(json.dumps(rest, ensure_ascii=False))
  return "\n".join(lines)
