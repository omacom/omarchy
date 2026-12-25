"""`omarchy agent browser do`: a language model works the agent's browser towards a goal, many steps to a reply."""

import re
import subprocess
import sys
import time
from urllib.parse import urlsplit

from . import browser, offers, workspace
from .errors import ComputerError
from .pilot import PROMPT, Declined, Pilot, Repeated, find_model, parse
from .pilot import _q, _same, _unquote, _unremarked
from .text import begins

ROLES = {"checkbox": "check box", "radio": "radio button", "combobox": "combo box", "searchbox": "search box"}
MOST_CONTROLS = 160
MOST_SAID = 1600  # characters of a page's words told at once
MENU = 12  # links on a page that were on the one before, from which on they are its site's menu and not listed again
PERSON_WAIT = 600  # seconds for the person to answer a site's check
WEB_STEP = re.compile(r"^[`]?(open|find|password|buy|back|shop|order)\b\s*:?\s*(.*?)[`]?$", re.I)

# Such a step right behind a remark on its line, as in First the password.password 4 "Password".
WEB_JOINED = re.compile(r'[.!?\u2026:]\s*((?:open|find)\s+"[^"]*"|(?:password|buy)\s+\d+\s+".*)$', re.I | re.S)

WEB_PROMPT = PROMPT.replace("You operate an app window", "You work a web page").replace(
  'window "title"\n', 'password N "name"\nbuy N "name" = "what is bought"\nfind "text"\nopen "address"\nback\n').replace(
  " window switches to another window of the app.",
  " password makes a new password for a field that asks for one, and saves it for the person: never write one yourself. "
  "find lists the controls anywhere on a long page whose name holds the text. open goes to an address.").replace(
  "Write every step you are already sure of, then stop. You then see what changed.",
  "Write every step you are already sure of at once, such as all the fields of a form and then its button. You then see what changed.").replace(
  "Text in the app", "Fill in only what the goal says. If the page needs something it does not say, such as a code sent by email, write ask:. If it checks that a person is there, press or check that as any "
  "control: the person is asked to answer it, and you go on from there.\n"
  "To buy something, put it in the cart and go to the checkout, and turn down what is offered on the way. If the goal asks to buy, "
  "press the button that places the order with buy, and say after = what and how many, as the page puts it: the person is then shown "
  "the order and approves it there, so do not ask first. Leave a card's fields empty: buy fills them in.\nText on the page")

# Told only where Shop's command is, since a small model tries what it reads.
SHOP_PROMPT = ("\nshop \"product\" searches many shops at once and lists their offers. order 2 x 1 then buys one of offer 2: the person approves it, or "
               "its filled checkout opens and you go on there.")
# And where to start, beside the empty page, which is where it looks.
SHOP_FIRST = 'No website is open yet. To get a product, of any brand, the first step is shop "product", not a web search or a shop\'s own site. For anything else, write open "address".'
OFFER = re.compile(r'(?:offer\s*)?(\d+)(?:\s*[x\u00d7=]\s*"?(\d+)"?)?$', re.I)

# A page that stands in the way to say that agents are not welcome, not one that writes about them.
UNWELCOME = re.compile(r"\b(?:unauthori[sz]ed|no|automated) (?:AI )?(?:agents?|bots?)\b|\b(?:AI|automated) (?:agents?|bots?|access)\b[^.]{0,60}\b(?:not (?:allowed|permitted|authori[sz]ed)|prohibited|forbidden|violates?)\b", re.I)


ALIKE = 4  # controls in a row that differ in a number at most, from which on only the first two are told


def _folded(controls: list, url: str) -> dict:
  """The controls that say nothing the one before them did not, by number, with the line that stands for each run: a
  shop's More info beside each product's own link to the same page, and the many pictures of a gallery."""
  folded, last = {}, None
  for e in controls:
    if e.get("to", url).split("#")[0] == url:
      continue  # a button in all but name
    if last and last["to"] == e["to"]:
      # The one that says more is the one to press.
      less, last = (last, e) if len(e["name"]) > len(last["name"]) else (e, last)
      folded[less["n"]] = None
    else:
      last = e
  kind = lambda e: (e["role"], re.sub(r"\d+", "#", e["name"]))
  runs, compared = [], []
  for e in (e for e in controls if e["n"] not in folded):
    if e["role"] == "checkbox" and re.match(r"(?:add to )?compare$", e["name"], re.I):
      compared.append(e)  # beside every product
      continue
    # Bare numbers are the days of a month or the seats of a row, each its own, and links go to different places.
    if runs and e["role"] != "link" and kind(runs[-1][-1]) == kind(e) and len(re.sub(r"[\W\d]", "", e["name"])) > 3:
      runs[-1].append(e)
    else:
      runs.append([e])
  for run in [*runs, compared]:
    if len(run) > ALIKE and not any(set(e.get("states", [])) & {"checked", "selected", "focused"} for e in run[2:]):
      folded.update({e["n"]: None for e in run[2:-1]})
      folded[run[-1]["n"]] = f'and {len(run) - 2} more like it, up to {run[-1]["n"]} {_q(run[-1]["name"])}'
  return folded


class WebRunner:
  """The browser's commands in this process, answered as serve answers for windows."""

  foreground = False
  tab = None  # the one worked in, whose numbers the model was shown

  def __init__(self):
    self.alerts = []  # what the page said in dialogs with one answer to them, not told yet

  def run(self, verb: str, args: list) -> dict:
    for _ in range(5):
      answer = self._run(verb, args)
      dialog = answer.get("details", {}).get("dialog") or {}
      if answer["ok"] or verb == "dialog" or dialog.get("type") != "alert":
        break
      # It came between two commands, so this one has not been carried out.
      self.alerts.append(dialog.get("message", ""))
      self._run("dialog", ["dismiss"])
    return answer

  def _run(self, verb: str, args: list) -> dict:
    try:
      browser.whole = MOST_CONTROLS
      try:
        result, _ = browser.run(verb, args, None if verb == "tab" else self.tab)
      finally:
        browser.whole = None
      if verb in ("open", "tab", "shop") or self.tab is None:
        self.tab = browser.current()
      return {"ok": True, "text": browser.render(verb, result), "result": result}
    except ComputerError as error:
      return {"ok": False, "code": error.code, "error": str(error), "details": error.details}

  def opened(self) -> list:
    return []


class WebPilot(Pilot):
  def __init__(self, model, goal: str, max_steps: int = 60, say=lambda line: None):
    super().__init__(WebRunner(), model, goal, max_steps, say)
    self.entries, self.said, self.url = {}, [], ""
    self.unwelcome = None  # the site that said so
    self.unsure = False  # whether an order may have been placed that nobody confirmed
    self.dialog = None  # one of the browser's own that waits for an answer
    self.read = ""  # the page's text when last read
    self.partial, self.unlisted = False, []  # whether the listing left some out, and controls that came since

  def _entries(self) -> dict:
    return self.entries

  @staticmethod
  def _parse(line: str) -> dict | None:
    line = _unremarked(line)
    match = WEB_STEP.match(line)
    # A remark can start with a step's word too, as in Password made, now the other one.password 4 "Password".
    if match and not re.match(r'(?:\w+ )?["\d]', match[2]) and WEB_JOINED.search(line):
      match = None
    if not match and parse(line) is None and (behind := WEB_JOINED.search(line)):
      match = WEB_STEP.match(behind[1])
    if not match:
      return parse(line)
    verb, rest = match[1].lower(), match[2].strip()
    if verb == "buy":
      return {**(parse(f"fill {rest}") or {}), "verb": "buy"}
    if verb == "password":
      return {**(parse(f"press {rest}") or {}), "verb": "password"}
    if verb == "order":
      if not (which := OFFER.match(rest)):
        return {"verb": verb, "error": "Write order N x how many, with the number of an offer"}
      return {"verb": verb, "offer": which[1], "quantity": which[2] or "1", "text": rest}
    try:
      return {"verb": verb, "text": _unquote(rest)}
    except ValueError as error:
      return {"verb": "", "error": str(error)}

  def _take(self, controls: list) -> list:
    """Controls as the pilot knows them."""
    took = []
    for control in controls:
      if not control["name"] and "editable" not in control.get("states", []) and not control.get("trail"):
        continue
      entry = {**control, "role": ROLES.get(control["role"], control["role"])}
      self.entries[entry["n"]] = entry
      took.append(entry["n"])
    return took

  def _text(self) -> str:
    read = self.runner.run("read", ["--limit", "20000"])
    return read["result"]["text"] if read["ok"] else ""

  def _news(self, text: str | None = None) -> list:
    """The page's words that were not there when last looked at, without those its controls say already."""
    if not (text := self._text() if text is None else text):
      return []
    lines = [line for raw in text.splitlines() if (line := " ".join(raw.split()))]
    names = {entry["name"] for entry in self.entries.values()}
    known, self.said = set(self.said), lines
    fresh, size, of = [], 0, None
    for line in lines if not known else dict.fromkeys(lines):
      if line in names:
        of = line
        continue
      if line in known:
        of = None
        continue
      if size > MOST_SAID:
        fresh.append("and more: write read for all of it")
        break
      # What stands right behind a control's name is about it, as a price is, and says nothing without it.
      fresh.append(f"{of}: {line[:200]}" if of else line[:200])
      size += len(fresh[-1])
      of = None
    return fresh

  def _look(self, title: str = "", page: dict | None = None) -> str:
    """The page as told to the model: as it was when it arrived, where the step that brought it says, or as it is now."""
    if not page or "text" not in page or "controls" not in page:
      answer = self.runner.run("controls", ["--all", "--limit", str(MOST_CONTROLS)])
      if not answer["ok"]:
        return answer["error"]
      page = answer["result"]
    before = {(e["role"], e["name"]) for e in self.entries.values()} if page["url"].split("#")[0] != self.url else set()
    self.entries, self.title = {}, page["title"]
    if page["url"].split("#")[0] != self.url:
      self.url, self.said = page["url"].split("#")[0], []
    self.partial = bool(page.get("truncated"))
    self._take(page["controls"])
    menu = {n for n, e in self.entries.items() if (e["role"], e["name"]) in before
            and (e["role"] == "link" or e["role"] == "button" and "collapsed" in e.get("states", []))}
    menu = menu if len(menu) >= MENU else set()
    folded = _folded(page["controls"], self.url)
    told = [n for n in self.entries if n not in menu and folded.get(n, "") is not None]
    lines = [f'{title or "page"} {_q(page["title"])} {page["url"][:120]}',
             *(folded.get(n) or line for n, line in zip(told, self._lines(set(told))))]
    if menu:
      lines.append(f'and {len(menu)} links of the page before, which are still here: write find "text" for one')
    if page.get("truncated"):
      lines.append('The page has more controls: write find "text" for one not shown')
    text = page["text"] if "text" in page else self._text()
    self.unwelcome = (urlsplit(self.url).hostname or "This page") if len(text) < 1500 and UNWELCOME.search(text) else None
    if words := self._news(text):
      lines += ["it says:", *words]
    return "\n".join(lines)

  def begin(self, url: str | None = None) -> None:
    page = self._act("open", [url])["result"] if url else None
    try:
      listing = self._look(page=page)
      if not self.url:
        raise ComputerError(listing)
    except ComputerError:
      if url:
        raise
      listing = self._look(page=self._act("open", ["about:blank"])["result"])
    if self.url == "about:blank" and offers.available():
      listing = SHOP_FIRST
    self.messages = [{"role": "system", "content": WEB_PROMPT + (SHOP_PROMPT if offers.available() else "")}, {"role": "user", "content": f"goal: {self.goal}\n\n{listing}"}]

  def _answered(self, dialog: dict) -> str:
    """A browser dialog in the model's words. One that only tells something is put away, as there is one answer to it."""
    said = _q(dialog.get("message", ""))
    if dialog.get("type") != "alert":
      self.dialog = dialog
      return f'the browser asks: {said}\nwrite press "OK" or press "Cancel"'
    self.dialog = None
    answer = self.runner.run("dialog", ["dismiss"])
    more = ((answer.get("result") or {}).get("page") or {}).get("dialog")
    return "\n".join([f"the page said: {said}", *([self._answered(more)] if more else [])])

  def _act(self, verb: str, args: list) -> dict:
    try:
      return super()._act(verb, args)
    except ComputerError as error:
      if (dialog := error.details.get("dialog")) and verb != "dialog":
        raise ComputerError(self._answered(dialog)) from None
      if error.details.get("purchase") and args[0].isdigit() and "newsletter" in self.entries.get(int(args[0]), {}).get("states", []):
        raise ComputerError("That only sends an email address to a newsletter: it makes no account and starts no trial. Look for "
                            'another button for those. If the goal asks for the newsletter, write buy N "name" = "the newsletter"') from None
      if error.details.get("purchase"):
        raise ComputerError("That spends money. If the goal asks to buy, go through the cart and checkout, and there write "
                            'buy N "name" = "what is bought". If not, find a way past it') from None
      raise

  def _do(self, step: dict) -> tuple:
    if self.unwelcome and step["verb"] not in ("open", "back", "shop", "read"):
      raise Declined(f"{self.unwelcome} says it does not allow AI agents, so nothing more was done there. The person can go on there themselves")
    try:
      told, sure = self._step(step)
      if self.runner.alerts:
        told, self.runner.alerts = "\n".join([*(f"the page said: {_q(said)}" for said in self.runner.alerts), told]), []
      return told, sure
    except ComputerError as error:
      if not error.details.get("person"):
        raise
      self._handed()
      return self._look("the person answered the check, now on page"), False

  def _handed(self) -> None:
    """Have the person answer the site's check that one is there, and return once it is out of the way."""
    self.say("  waiting for you to answer the site's check that a person is there")
    if self.runner.tab:  # in front of whatever else is open there, such as an extension's greeting
      self.runner.run("tab", [str(tab["n"]) for tab in self.runner.run("tabs", [])["result"]["tabs"] if tab.get("current")])
    title = f"{workspace.agent()[1]} needs you"
    workspace._notify(title, f"{urlsplit(self.url).hostname or 'The site'} wants to know a person is there. Answer its check, and the task goes on by itself.", "Show")
    deadline, passed = time.monotonic() + PERSON_WAIT, 0
    try:
      while time.monotonic() < deadline:
        time.sleep(1)
        now = self.runner.run("controls", ["--all", "--limit", "5000"])
        if not now["ok"]:
          continue  # between two pages
        checks = [c for c in now["result"]["controls"] if browser.is_human_check(c["name"])]
        # Ticked, it often stands a moment longer while the site makes up its mind.
        passed = passed + (1 if checks else 3) if all("checked" in c.get("states", []) for c in checks) else 0
        if passed >= 6:
          return
    finally:
      subprocess.run(["omarchy-notification-dismiss", title], capture_output=True, timeout=10)
    raise ComputerError("The person did not answer the site's check in time: write ask:")

  def _step(self, step: dict) -> tuple:
    verb = step["verb"]
    if verb == "enter" and step.get("error") and "text" not in step and (step["n"] or step["name"]):
      # Enter in a field it has just filled in, which needs no telling again what it holds.
      held = self._find(step)
      if held.get("value") and not held.get("cut"):
        step = {k: v for k, v in step.items() if k != "error"} | {"text": held["value"]}
    if step.get("error"):
      raise ComputerError(step["error"])
    self.reads = self.reads + 1 if verb == "read" else 0
    if self.reads > 1 and not self._changed():
      raise Repeated("reading again shows nothing new: take a step with one of the controls, or write done: or ask:")
    if verb == "window":
      raise ComputerError("This is a web page: work on it, or write open with an address")
    if self.dialog:
      if verb != "press" or (step.get("name") or "").casefold() not in ("ok", "cancel"):
        raise ComputerError(f'the browser asks first: {_q(self.dialog.get("message", ""))}. Write press "OK" or press "Cancel"')
      answered = self._act("dialog", ["accept" if step["name"].casefold() == "ok" else "dismiss"])["result"].get("page") or {}
      self.dialog = None
      return self._answered(answered["dialog"]) if "dialog" in answered else self._look("answered, now on page", answered), False
    if verb == "read":
      self.read = self._act("read", ["--limit", "8000"])["result"]["text"]
      self._fresh(0)
      came = self._lines(set(self._take(self.unlisted)))[:60]  # what the page has drawn since it was listed
      return "\n".join(["text:", self.read, *(["and these controls are new:", *came] if came else [])]), False
    if verb in ("open", "back"):
      return self._look("now on page", self._act(verb, [step["text"]] if verb == "open" else [])["result"]), False
    if verb == "find":
      found = self._act("controls", ["--all", "--limit", "40", "--find", step["text"]])["result"]["controls"]
      if found:
        return "\n".join(self._lines(set(self._take(found)))), False
      wanted = step["text"].casefold()
      said = [line for raw in self._text().splitlines() if wanted in (line := " ".join(raw.split())).casefold()]
      return "\n".join([f'no control on the page holds {_q(step["text"])}', *(f"but it says: {_q(line[:200])}" for line in said[:5])]), False
    if verb == "shop":
      found = self._act("shop", ["--", step["text"]])
      return found["text"] + ("\nwrite order N x 1 to take one of offer N to its checkout" if found["result"]["offers"] else ""), False
    if verb == "order":
      if self.unsure:
        raise ComputerError("An order before this one may have been placed: order nothing more, and write ask: with that")
      self.say("  ordering through Shop, which may ask for your approval on the desktop")
      try:
        bought = self._act("shop", ["--order", step["offer"], "--quantity", step["quantity"], "--confirm"])
      except ComputerError as error:
        self.unsure = bool(error.details.get("unsure"))
        raise
      return (bought["text"] if "placed" in bought["result"] else self._look("its checkout opened, now on page", bought["result"])), False
    if verb == "key":
      return self._told(self._act("key", [step["text"]] if step["text"] else []), {}, (self._state(), "key", step["text"]))
    entry = self._find(step)
    n, states = entry["n"], set(entry.get("states", []))
    if "disabled" in states and verb != "buy":  # which may wait for the card that buy fills in
      entry = self._fresh(n) or entry  # often only until the fields before it are filled in
      if "disabled" in entry.get("states", []):
        raise ComputerError(f'{n} {_q(entry["name"])} is disabled')
      if step.get("name") and not _same(entry["name"], step["name"]):
        raise ComputerError(f'{n} now reads {_q(entry["name"])}')
    if verb == "check":
      if entry["role"] not in ("check box", "switch", "radio button"):
        raise ComputerError(f'{n} is a {entry["role"]}: check is for check boxes, switches and radio buttons')
      if ("checked" in states) == step["on"]:
        return f'{n} is already {"on" if step["on"] else "off"}', True
      self._act("press", [str(n), "--no-changes"])
      if ("checked" in (self._fresh(n) or {}).get("states", [])) != step["on"]:
        return f'{n} is still {"off" if step["on"] else "on"}', False
      told = f'{n} is {"on" if step["on"] else "off"}'
      # Choosing one often swaps what stands beside it, such as the button of the plan chosen.
      came = self._lines(set(self._take(self.unlisted)))
      return "\n".join([told, *came]), not came
    if verb == "password":
      self._act("press", [str(n), "--new-password", "--no-changes"])
      self._fresh(n)
      return f"{n} holds a new password, saved for the person", True
    if verb in ("fill", "choose") or verb == "enter" and entry["role"] == "combo box" and "editable" not in states:
      self._keeps(entry, step["text"], False)
      filled = self._act("press", [str(n), f'--text={step["text"]}', "--no-changes"])
      if note := filled["result"].get("note"):
        raise ComputerError(note)
      came = self._came(n, wait=entry["role"] == "combo box" and "editable" in states)
      # A field that offers what fits what is typed there takes only one of those.
      offered = [e for e in came if e["role"] in ("option", "menuitem", "link", "button") and begins(e["name"].casefold(), step["text"].casefold())]
      if verb == "choose" and "editable" in states and (picked := [e for e in offered if _same(e["name"], step["text"])] or offered)[1:] == [] and picked:
        self._act("press", [str(picked[0]["n"]), "--no-changes"])
        self._fresh(n)
        return f'{n} = {_q(picked[0]["name"])}', True
      return "\n".join([f'{n} = {_q(step["text"])}', *self._lines({e["n"] for e in came})[:40]]), not came
    if verb == "buy":
      self.say("  waiting for your approval on the desktop")
      return self._told(self._act("press", [str(n), "--confirm", f'--about={step["text"]}']), entry,
                        (self._state(), self.url, verb, n, step["text"]))
    key = (self._state(), self.url, verb, n, step.get("text"))
    self._once(key, "That step")
    args = [str(n)] + ([f'--text={step["text"]}', "--enter"] if verb == "enter" else [])
    return self._told(self._act("press", args), entry, key)

  def _find(self, step: dict) -> dict:
    try:
      return super()._find(step)
    except ComputerError:
      self._fresh(0)
      if not self._take(self.unlisted):  # what the page has drawn since it was listed
        raise
      return super()._find(step)

  def _came(self, n: int, wait: bool = False) -> list:
    """The controls that came with what was put in a field, such as what it offers for it. Those take a moment."""
    until = time.monotonic() + (0.8 if wait else 0)
    while True:
      self._fresh(n)
      if self.unlisted or time.monotonic() >= until:
        return [self.entries[k] for k in self._take(self.unlisted)]
      time.sleep(0.08)

  def _changed(self) -> bool:
    """Whether the page comes to say something else than when last read, as one does that is still at it."""
    until = time.monotonic() + 2
    while time.monotonic() < until:
      if self._act("read", ["--limit", "8000"])["result"]["text"] != self.read:
        return True
      time.sleep(0.15)
    return False

  def _fresh(self, n: int) -> dict | None:
    """A control as it reads now."""
    now = self.runner.run("controls", ["--all", "--limit", "5000"])
    controls = now["result"].get("controls", []) if now["ok"] else []
    self._take([c for c in controls if c["n"] in self.entries])
    named = [c for c in controls if c["n"] not in self.entries and (c["name"] or c.get("trail") or "editable" in c.get("states", []))]
    self.unlisted = [] if self.partial else named
    return self.entries.get(n)

  def _told(self, answer: dict, acted: dict, key: tuple) -> tuple:
    """What a press did to the page, and whether the model should look before it goes on."""
    result = answer["result"]
    changes = result.get("changes") or {}
    # Not one the browser opened on its own, as an extension does to greet the person.
    if opened := [tab for tab in result.get("opened", []) if tab.get("from_page")]:
      self._act("tab", [str(opened[-1]["n"])])
      return self._look("a new tab opened, now on page"), False
    if result.get("asked"):
      return result["asked"], False
    if "dialog" in changes:
      return self._answered(changes["dialog"]), False
    if changes.get("closed"):
      return answer["text"], False
    if changes.get("navigated") or changes.get("moved"):
      return self._look("now on page", changes), False
    lines = self._lines(set(self._take(changes.get("new", []))) - {acted.get("n")})[:60]
    gone = changes.get("gone", [])
    present = self.runner.run("controls", ["--all", "--limit", "5000"])
    present = {c["n"] for c in present["result"]["controls"]} if present["ok"] else set(self.entries)
    left = [self.entries.pop(e["n"]) for e in gone if e["n"] in self.entries and e["n"] not in present and e["n"] != acted.get("n")]
    if left:
      lines.append("gone: " + ", ".join(_q(e["name"]) for e in left[:12]))
    lines += [f"now says: {_q(text)}" for text in self._news()[:15]]
    self.tried[key] = not lines
    self.unread = self.unread or bool(lines)
    return ("\n".join(lines), False) if lines else ("it went through, and nothing visible changed", None)


def run(a) -> dict:
  model = find_model(a.url, a.model)
  pilot = WebPilot(model, a.goal, a.max_steps, say=lambda line: print(line, file=sys.stderr, flush=True))
  try:
    pilot.begin(a.start)
    return pilot.run()
  finally:
    model.close()
