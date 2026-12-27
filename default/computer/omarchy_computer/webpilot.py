"""`omarchy agent browser do`: a language model works the agent's browser towards a goal, many steps to a reply."""

import difflib
import os
import re
import sys
import time
from urllib.parse import urlsplit

from . import browser, cli, mail, offers, workspace
from .commitment import adds
from .errors import ComputerError
from .pilot import PROMPT, Declined, Pilot, Repeated, find_model, parse
from .pilot import QUOTED, _aimed, _combos, _q, _same, _unquote, _unremarked
from .text import begins

ROLES = {"checkbox": "check box", "radio": "radio button", "combobox": "combo box", "searchbox": "search box"}
MOST_CONTROLS = 160
MOST_SAID = 1600  # characters of a page's words told at once
MENU = 12  # links on a page that were on the one before, from which on they are its site's menu and not listed again
PERSON_WAIT = 600  # seconds for the person to answer a site's check
WEB_STEP = re.compile(r"^[`]?(open|find|password|buy|back|shop|order|drag|mail)\b\s*:?\s*(.*?)[`]?$", re.I)

# Such a step right behind a remark on its line, as in First the password.password 4 "Password".
WEB_JOINED = re.compile(r'[.!?\u2026:]\s*((?:open|find)\s+"[^"]*"|(?:password|buy)\s+\d+\s+".*)$', re.I | re.S)

# One side of a drag: a control's number, its name, or both.
SIDE = rf'(?:\d+(?:\s+[a-z ]*?{QUOTED})?|[a-z ]*?{QUOTED})(?:\s+in\s+{QUOTED})?'
DRAG = re.compile(rf'^({SIDE})\s+(?:to\s+)?(?:the\s+)?(to|into|onto|in|on|before|above|after|below|under|behind|left of|right of)\s+({SIDE})$', re.I | re.S)
HOWS = {"before": "before", "above": "above", "after": "after", "below": "below", "under": "below", "behind": "after", "left of": "left", "right of": "right"}
# Told only where there is something to drag, since a small model tries what it reads.
DRAGS = re.compile(r"\bdrag(?:ging|gable)?\b", re.I)
DRAG_HINT = ('Things can be dragged here: drag N "name" to "list or place", or before or after or below "other item", or to "top" or to "2", its place in the '
             'list, or to "row, column" of a table or a calendar, or to "folder / one in it". If the goal only tells how something stands now, put it where the page says so')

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
# A goal that ends before the address is confirmed.
STOPS = re.compile(r"\bstop\b(?!(?:(?!\bbefore\b)[^.!?\n]){0,40}\b(?:once|when|after)\b(?:(?!\b(?:before|but|not)\b)[^.!?\n]){0,40}\b(?:confirmed|verified|activated)\b)"
                   r"|\b(?:don.?t|do not|without)\b.{0,30}\b(?:confirm|verif|open|mail)"
                   r"|\bnever (?:confirm|verify)\b(?! (?:my |the )?phone(?: number)?\s*(?:[.!?]|$))|\bleav(?:e|ing)\b(?:(?!phone)[^.!?\n]){0,30}\b(?:confirm|verif)(?:(?!phone)[^.!?\n]){0,30}\b(?:to|for) me\b", re.I)
SENT = re.compile(r"\b(?:check|open|go to) your (?:e-?mail|inbox)|\b(?:sent|e-?mailed)\b[^.]{0,80}\b(?:code|link|e-?mail|to \S+@)", re.I)
ENTER = re.compile(r"\benter (?:the |your )?(?:verification )?code from your e-?mail\b", re.I)
SENDS = re.compile(r"(?:send|get|request|e-?mail)\b.*\bcode\b", re.I)
MAILED = re.compile(SENT.pattern + r"|(?:confirm|verify)\b[^.]{0,30}\be-?mail|\bcode\b[^.]{0,40}\be-?mail", re.I)
OWN_NAME = re.compile(r"^(?:your |the )?(?:first|last|full|given|family|sur)?[ -]?name\b(?! of)|^what(?: should we call you|(?:.s| is) your name)", re.I)
GONE = re.compile(r"not (?:shown )?on the page|no longer on the page")
MENTION = re.compile(r"(?:^|\s)@\w")
MOST_ON = 40  # how often to go on in a page that has more at its end
OFFERED = ("option", "menuitem", "menuitemcheckbox", "menuitemradio", "treeitem", "link", "button", "control")  # what a list to choose from is made of
UNWELCOME = re.compile(r"\b(?:unauthori[sz]ed|no) (?:AI )?(?:agents?|bots?)\b|\b(?:AI|automated) (?:agents?|bots?|access)\b[^.]{0,60}\b(?:not (?:allowed|permitted|authori[sz]ed)|prohibited|forbidden|violates?)\b", re.I)


ALIKE = 4  # controls in a row that differ in a number at most, from which on only the first two are told


def _unsent(text: str, controls: list) -> bool:
  # Some sites keep the address editable even after they say they sent a code.
  sent = SENT.search(text) or ENTER.search(text) and not any(SENDS.match(c["name"]) for c in controls)
  return not sent and any("@" in str(c.get("value") or "") and "editable" in c.get("states", []) for c in controls)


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
        self.tab = browser.worked_in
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
    self.fetched = False  # whether the site's mail was looked for
    self.mailed = ""  # the address a mail's link led to, which may hold its token
    self.unsure = False  # whether an order may have been placed that nobody confirmed
    self.dialog = None  # one of the browser's own that waits for an answer
    self.answer = None  # what to write in it
    self.filled = None  # the field filled in last
    self.at = ""  # the page it is on
    self.onto = False  # whether it reads on in a page that has more at its end
    self.held = {}  # what each field was filled in with
    self.ends = {}  # how often a page came with more at its end
    self.behind = []  # the tabs that links have opened others from
    self.drawn = ""  # the page's text when last listed
    self.read = ""  # the page's text when last read
    self.sought = {}  # what the steps before looked for, and what was found of each
    self.outcomes = {}  # what the page said after each step that was done, by what the step was, whatever its number was
    self.asked = False  # whether it has been told so when it gave up
    self.drags = False  # whether the page has things to drag
    self.dragged = None  # the drag just done, and what came of it: done again, two that changed places would change back
    self.perhaps = False  # whether it only listens for a press anywhere, as some that drag do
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
    if verb == "drag":
      rest = re.sub(r'(?:\bto\s+)?"(before|above|after|below|under|into)"\s+(?=")', r"\1 ", rest, flags=re.I)
      if not (sides := DRAG.match(rest)):
        return {"verb": verb, "error": 'Write drag N "name" to "place", or before "other item", or after "other item"'}
      return {**_aimed("press", sides[1]), "verb": verb, "how": HOWS.get(sides[2].lower(), "to"), "place": _aimed("press", sides[3])}
    if verb == "mail":
      return None if rest else {"verb": verb, "text": ""}
    if verb == "order":
      if not (which := OFFER.match(rest)):
        return {"verb": verb, "error": "Write order N x how many, with the number of an offer"}
      return {"verb": verb, "offer": which[1], "quantity": which[2] or "1", "text": rest}
    if verb == "find" and (one := re.match(QUOTED, rest)):
      rest = one[0]  # with where it is behind it, say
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

  def _text(self, limit: int = 20000) -> str:
    read = self.runner.run("read", ["--limit", str(limit)])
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
    lines = [f'{title or "page"} {_q(page["title"])} {(mail.hushed(page["url"]) if page["url"] == self.mailed else page["url"])[:120]}',
             *(folded.get(n) or line for n, line in zip(told, self._lines(set(told))))]
    if menu:
      lines.append(f'and {len(menu)} links of the page before, which are still here: write find "text" for one')
    if page.get("truncated"):
      lines.append('The page has more controls: write find "text" for one not shown')
    text = self.drawn = page["text"] if "text" in page else self._text()
    self.drags = bool(page.get("drags") or any("draggable" in e.get("states", []) for e in self.entries.values()) or DRAGS.search(text))
    if self.drags:
      lines.append(DRAG_HINT + (f', by its words, such as {_q(page["drags"])}' if page.get("drags") else ""))
    self.perhaps = page.get("drags") == ""
    if self.perhaps and not self.drags:
      lines.append('If something is to be moved here, try: drag "its words" to "place"')
    # Further down a long page it is a story about agents, or its terms.
    self.unwelcome = (urlsplit(self.url).hostname or "This page") if UNWELCOME.search(text if len(text) < 1500 else text[:600]) else None
    if words := self._news(text):
      lines += ["it says:", *words]
    if mail.account() and MAILED.search(text) and not STOPS.search(self.goal) and not _unsent(text, page["controls"]):
      lines.append("The code or link it sent by email is found and used with the step mail")
    return "\n".join(lines)

  def _instead(self, step: dict) -> dict:
    """What is still to do where it would stop: a small model takes a page that says to look in the mail for the end."""
    if self.fetched or STOPS.search(self.goal) or not mail.expected(urlsplit(self.url).hostname) or not MAILED.search(text := self._text()):
      return step
    if _unsent(text, self._every() or []):
      return step
    return {"verb": "mail", "text": ""}

  def _another_way(self) -> str | None:
    if self.unwelcome or self.url == "about:blank":
      return None
    if not self.steps and self._text() != self.drawn:  # it was listed before it had drawn itself
      return self._look("the page shows more now:")
    if self.asked or any(s["step"].startswith("drag") for s in self.steps):
      return None
    self.asked = True
    if self.drags:
      return 'Things can be dragged here, whatever controls there are: if something is to be moved, write drag "its words" to "place". If that is not it, ask again'
    if not self.perhaps:  # said of a page that drags nothing, it only leads a small model astray
      return None
    self.drags = True
    return ('If something is to be moved or put in order, things here may be dragged though the page does not say so: write drag "its words" to '
            '"place", or before or after "other item". If that is not it, ask again')

  def begin(self, url: str | None = None) -> None:
    page = self._act("open", [url])["result"] if url else None
    try:
      # A page that opens a dialog answers nothing until that is out of the way.
      told = self._answered(page["dialog"]) if page and "dialog" in page else ""
      if self.dialog:
        self.url = url.split("#")[0]
        listing = told
      else:
        listing = "\n\n".join(filter(None, [told, self._look(page=None if told else page)]))
      if not self.url:
        raise ComputerError(listing)
    except ComputerError:
      if url:
        raise
      listing = self._look(page=self._act("open", ["about:blank"])["result"])
    if self.url == "about:blank" and offers.available():
      listing = SHOP_FIRST
    self.messages = [{"role": "system", "content": (WEB_PROMPT.replace(", such as a code sent by email,", ",") if mail.account() else WEB_PROMPT) + (SHOP_PROMPT if offers.available() else "")}, {"role": "user", "content": f"goal: {self.goal}{self._person()}\n\n{listing}"}]

  def _person(self) -> str:
    """Who all this is for, so that none is made up where a page asks."""
    who = mail.account()
    return f'\nthe person: {" ".join(filter(None, [who["name"], who["address"]]))}' if who and ("@" not in self.goal or who["address"].casefold() in self.goal.casefold()) else ""

  def _answered(self, dialog: dict) -> str:
    """A browser dialog in the model's words. One that only tells something is put away, as there is one answer to it."""
    said = _q(dialog.get("message", ""))
    if dialog.get("type") != "alert":
      self.dialog = dialog
      return f"the browser asks: {said}\n{self._ways()}"
    self.dialog = None
    answer = self.runner.run("dialog", ["dismiss"])
    more = ((answer.get("result") or {}).get("page") or {}).get("dialog")
    return "\n".join([f"the page said: {said}", *([self._answered(more)] if more else [])])

  def _ways(self) -> str:
    asks = self.dialog.get("type") == "prompt"
    return ('Write fill "Answer" = "..." and then press "OK", or press "Cancel"' if asks else 'Write press "OK" or press "Cancel"')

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
        raise ComputerError("That spends or moves money. If it is the last step of what the goal asks, such as placing the order or approving the "
                            'transfer, write buy N "name" = "what is bought or paid": the person then approves it. If not, find a way past it') from None
      raise

  def _do(self, step: dict) -> tuple:
    entry = self.entries.get(step.get("n") or 0) or {}
    same = (step["verb"], entry.get("name") or step.get("name"), entry.get("role"), str(entry.get("trail")), str(step.get("text")), self.url)
    were = self.outcomes.get(same, [])
    if step["verb"] in ("press", "fill", "enter", "choose") and len(were) > 1 and were[-1] == were[-2]:
      raise Repeated("That was done several times now, and each time the page came to say the same: it does not get further. Try something else, "
                     "such as enter in place of fill, another control, or read"
                     + ('. If it is to be moved, write drag "its words" to "place"' if self.drags and step["verb"] == "press" else ""))
    told, sure = self._done_so(step)
    thing = entry or next((e for e in self.entries.values() if _same(e["name"], step.get("name") or "")), {})
    if step["verb"] != "drag":
      self.dragged = self.dragged if step["verb"] in ("read", "find") else None
    if step["verb"] == "press" and ("draggable" in thing.get("states", []) or self.perhaps and thing.get("role") == "control") and told.startswith("it went through, and nothing"):
      told += f'. It {"is" if "draggable" in thing.get("states", []) else "may be"} there to be dragged: write drag {_q(thing["name"])} to "place", such as a list, or to "trash" to be rid of it, which may show only once it is held'
    self.outcomes[same] = [*were, self._outcome() if were else None]
    if not self.drags and any("draggable" in e.get("states", []) for e in self.entries.values()):  # drawn only since it was listed
      self.drags = True
      told = f"{told}\n{DRAG_HINT}".strip()
    return told, sure

  def _every(self) -> list | None:
    """All the page's controls as they are now, or None where it does not say, as between two pages."""
    now = self.runner.run("controls", ["--all", "--limit", "5000"])
    return now["result"]["controls"] if now["ok"] else None

  def _outcome(self) -> int:
    held = [(c["name"], c.get("value"), c.get("states")) for c in self._every() or []]
    return hash((self._text(), str(held)))

  def _done_so(self, step: dict) -> tuple:
    if self.unwelcome and step["verb"] not in ("open", "back", "shop", "read"):
      raise Declined(f"{self.unwelcome} says it does not allow AI agents, so nothing more was done there. The person can go on there themselves")
    try:
      try:
        told, sure = self._step(step)
        if (step["verb"] in ("read", "key") or step["verb"] == "press" and told.startswith("it went through, and nothing")) and self._puzzled():
          raise ComputerError("a puzzle", person=True)
        pressed = step.get("n") or next((n for n, e in self.entries.items() if step.get("name") and _same(e["name"], step["name"])), None)
        if lost := self._emptied(pressed):
          told, sure = told + lost, False
        if step["verb"] == "fill" and step.get("text"):
          self.filled = next((n for n, e in self.entries.items() if n == step.get("n") or step.get("n") is None and _same(e["name"], step.get("name") or "")), None)
          self.held[self.filled], self.at = step["text"], self.url
      except ComputerError as error:  # the one it knows by that name is put away, and another may be in its place
        if step.get("n") is not None or not GONE.search(str(error)) or not self._caught_up(True, step.get("name")):
          raise
        told, sure = self._step(step)
      if self.runner.alerts:
        told, self.runner.alerts = "\n".join([*(f"the page said: {_q(said)}" for said in self.runner.alerts), told]), []
      return told, sure
    except ComputerError as error:
      if not error.details.get("person") and not self._puzzled():
        raise
      self._handed()
      return self._look("the person answered the check, now on page"), False

  def _puzzled(self) -> bool:
    now = self.runner.run("controls", [])
    return bool(now["ok"] and now["result"].get("puzzle"))

  def _handed(self) -> None:
    """Have the person answer the site's check that one is there, and return once it is out of the way."""
    self.say("  waiting for you to answer the site's check that a person is there")
    if self.runner.tab:  # in front of whatever else is open there, such as an extension's greeting
      self.runner.run("tab", [str(tab["n"]) for tab in self.runner.run("tabs", [])["result"]["tabs"] if tab.get("current")])
    title = f"{workspace.agent()[1]} needs you"
    body = f"{urlsplit(self.url).hostname or 'The site'} wants to know a person is there. Answer its check, and the task goes on by itself."
    with workspace.request(title, body, "Show"):
      deadline, passed, laid, before = time.monotonic() + PERSON_WAIT, 0, False, self._outcome()
      while time.monotonic() < deadline:
        time.sleep(1)
        now = self.runner.run("controls", ["--all", "--limit", "5000"])
        if not now["ok"]:
          continue  # between two pages
        laid = laid or now["result"].get("puzzle")
        checks = [c for c in now["result"]["controls"] if browser.is_human_check(c["name"])]
        # Ticked, it often stands a moment longer while the site makes up its mind.
        passed = passed + (1 if checks else 3) if not now["result"].get("puzzle") and all("checked" in c.get("states", []) for c in checks) else 0
        if passed >= 6:
          # A puzzle left alone for a minute or two goes away by itself.
          if laid and not now["result"].get("solved") and now["result"]["url"].split("#")[0] == self.url and self._outcome() == before:
            raise Declined(f"{urlsplit(self.url).hostname or 'The site'} asks for a puzzle to be solved by a person, and it closed without an answer. It was not finished: ask again when the person is there to answer it")
          return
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
    self.onto = self.onto and verb == "read"
    if self.reads > 1 and (self.onto or not self._changed()):
      was = self._text(200000)
      if (kind := browser.onward(self.runner.tab)) and (now := self._text(200000)) != was:
        more = now[len(os.path.commonprefix([was, now])):]
        if kind == "list":  # which holds only what is in view, so a screen of it at a time would take a step each
          more, last = "\n".join(self._further_down(was.splitlines(), now.splitlines())), now
          while len(more) < 6000 and browser.onward(self.runner.tab) == "list" and (now := self._text(200000)) != last:
            more += "\n" + "\n".join(self._further_down(last.splitlines(), now.splitlines()))
            last = now
        self.reads, self.onto = 1, True
        return "the page goes on, and has more now:\n" + more[:8000], False
      raise Repeated("reading again shows nothing new: take a step with one of the controls, or write done: or ask:")
    if verb == "window":
      raise ComputerError("This is a web page: work on it, or write open with an address")
    if verb != "find":
      self.sought = {}
    if self.dialog:
      if verb != "press" or (step.get("name") or "").casefold() not in ("ok", "cancel"):
        if self.dialog.get("type") == "prompt" and verb == "fill":
          self.answer = step["text"]
          return "", False
        raise ComputerError(f'the browser asks first: {_q(self.dialog.get("message", ""))}. {self._ways()}')
      said = ["--text", self.answer] if self.answer is not None and step["name"].casefold() == "ok" else []
      self.answer = None
      answered = self._act("dialog", ["accept" if step["name"].casefold() == "ok" else "dismiss", *said])["result"].get("page") or {}
      self.dialog = None
      return self._answered(answered["dialog"]) if "dialog" in answered else self._look("answered, now on page", answered), False
    if verb == "read":
      self.read = self._act("read", ["--limit", "8000"])["result"]["text"]
      self._fresh(0)
      came = self._lines(set(self._take(self.unlisted)))[:60]  # what the page has drawn since it was listed
      return "\n".join(["text:", self.read, *(["and these controls are new:", *came] if came else [])]), False
    if verb == "back" and self.behind:
      try:
        return self._look("now on page", self._act("back", [])["result"]), False
      except ComputerError:  # the first page of a tab that a link opened: what is before it is in the other one
        return self._look("back in the first tab, on page", self._act("tab", [self.behind.pop()])["result"]), False
    if verb == "mail":
      if STOPS.search(self.goal):
        raise ComputerError("The goal says to stop before confirming the address. Leave the mail to the person")
      if _unsent(self._text(), self._every() or []):
        raise ComputerError("The form still asks for the email address. Finish the form before checking mail")
      self.say("  waiting for the site's mail")
      self.fetched = True
      came = self._act("confirm-email", [])["result"]
      if came["confirmed"] == "link":
        self.mailed = self._act("controls", [])["result"]["url"]
      return self._look("the code from the mail is filled in, now on page" if came["confirmed"] == "code" else "the link in the mail opened, now on page",
                        None if came["confirmed"] == "code" else came), False
    if verb == "open" and step["text"].strip().casefold().startswith("file:") and step["text"].strip() not in self.goal:
      raise ComputerError("That is a file on the person's computer, which they did not ask for: open web pages only")
    if verb in ("open", "back"):
      return self._look("now on page", self._act(verb, [step["text"]] if verb == "open" else [])["result"]), False
    if verb == "find":
      # Asked for once more, it is another one that is wanted, further on.
      again = step["text"] in self.sought
      seen = self.sought.get(step["text"], set())
      while True:
        found = [c for c in self._act("controls", ["--all", "--limit", "40", "--find", step["text"]])["result"]["controls"] if (c["name"], str(c.get("trail"))) not in seen]
        if found or not again or not self._further():
          break
      if found:
        self.sought[step["text"]] = seen | {(c["name"], str(c.get("trail"))) for c in found}
      if again and not found:
        raise Repeated(f'The page has no more with {_q(step["text"])} than what you were shown')
      if found:
        return "\n".join(self._lines(set(self._take(found)))), False
      if self._further():
        return self._step(step)
      wanted = step["text"].casefold()
      lines = [line for raw in self._text().splitlines() if (line := " ".join(raw.split()))]
      # A row laid out without a table has each of its cells on a line, so a short one is told with those beside it.
      said = [line if len(line) > 60 else " / ".join(lines[max(0, i - 1):i + 2]) for i, line in enumerate(lines) if wanted in line.casefold()]
      return "\n".join([f'no control on the page holds {_q(step["text"])}', *(f"but it says: {_q(line[:200])}" for line in said[:8]),
                        *(["To drag what is no control, give its words alone, as the page has them"] if said and self.drags else []),
                        *([f'A place to drag to may show only once something is held: try drag "its words" to {_q(step["text"])}'] if self.drags and not said else [])]), False
    if verb == "shop":
      found = self._act("shop", ["--", step["text"]])
      return found["text"] + ("\nwrite order N x 1 to take one of offer N to its checkout" if found["result"]["offers"] else ""), False
    if verb in ("order", "buy") and self.unsure:
      raise ComputerError("An order before this one may have been placed: order nothing more, and write ask: with that")
    if verb == "order":
      self.say("  ordering through Shop, which may ask for your approval on the desktop")
      try:
        bought = self._act("shop", ["--order", step["offer"], "--quantity", step["quantity"], "--confirm"])
      except ComputerError as error:
        self.unsure = bool(error.details.get("unsure"))
        raise
      return (bought["text"] if "placed" in bought["result"] else self._look("its checkout opened, now on page", bought["result"])), False
    if verb == "key":
      return self._told(self._act("key", _combos(step["text"])), {}, (self._state(), "key", step["text"]))
    if verb == "drag":
      return self._drag(step)
    entry = self._find(step)
    n, states = entry["n"], set(entry.get("states", []))
    if "disabled" in states and verb != "buy":  # which may wait for the card that buy fills in
      entry = self._fresh(n) or entry  # often only until the fields before it are filled in
      if "disabled" in entry.get("states", []) and browser.read_on(n, self.runner.tab):
        until = time.monotonic() + 1.5  # as a site that is asked whether a name is taken
        while "disabled" in entry.get("states", []) and time.monotonic() < until:
          time.sleep(0.1)
          entry = self._fresh(n) or entry
        states = set(entry.get("states", []))
      if "disabled" in entry.get("states", []):
        news = self._news()
        raise ComputerError("\n".join([f'{n} {_q(entry["name"])} is disabled', *(["and the page now says:", *news[:8]] if news else [])]))
      if step.get("name") and not _same(entry["name"], step["name"]):
        raise ComputerError(f'{n} now reads {_q(entry["name"])}')
    if verb == "check":
      if entry["role"] not in ("check box", "switch", "radio button"):
        raise ComputerError(f'{n} is a {entry["role"]}: check is for check boxes, switches and radio buttons')
      if ("checked" in states) == step["on"]:
        return f'{n} is already {"on" if step["on"] else "off"}', True
      self._act("press", [str(n), "--no-changes"])
      now = self._fresh(n)
      if ("checked" in (now or {}).get("states", [])) != step["on"] and self._caught_up(True) and n not in self.entries:  # the page drew it anew
        now = next((e for e in self.entries.values() if (e["role"], e["name"], self._row(e)) == (entry["role"], entry["name"], self._row(entry))), None)
        n = now["n"] if now else n
      if ("checked" in (now or {}).get("states", [])) != step["on"]:
        return f'{n} is still {"off" if step["on"] else "on"}', False
      told = f'{n} is {"on" if step["on"] else "off"}'
      # Choosing one often swaps what stands beside it, such as the button of the plan chosen.
      came = self._lines(set(self._take(self.unlisted)))
      return "\n".join([told, *came]), not came
    if verb == "press" and entry["role"] == "listbox":
      raise ComputerError(f'{n} is a list, which a press on takes nothing in: write choose {n} {_q(entry["name"])} = "one of its lines"')
    if verb == "password":
      self._act("press", [str(n), "--new-password", "--no-changes"])
      self._fresh(n)
      return f"{n} holds a new password, saved for the person", True
    if verb in ("fill", "enter") and OWN_NAME.search(entry["name"]) and (who := mail.account()):
      known = re.findall(r"\w+", f"{self.goal} {who['name']} {who['address']} {self._text()}".casefold())
      if made := [word for word in re.findall(r"\w+", step["text"].casefold()) if word not in known]:
        raise ComputerError(f'{_q(step["text"])} is made up: nothing here says {_q(" ".join(made))}. Fill in the name the goal gives, or write ask:')
    if verb in ("fill", "choose") or verb == "enter" and entry["role"] == "combo box" and "editable" not in states:
      self._keeps(entry, step["text"], False)
      try:
        filled = self._act("press", [str(n), f'--text={step["text"]}', "--no-changes"])
      except Declined:
        raise
      except ComputerError:
        if entry["role"] in ("gridcell", "control") and step["text"]:
          return self._edit(n, entry, step["text"]), False
        if entry["role"] != "combo box" or "editable" in states:
          raise
        return self._pick(n, step["text"]), True
      if note := filled["result"].get("note"):
        raise ComputerError(note)
      came = self._came(n, 0.8 if entry["role"] == "combo box" and "editable" in states or verb == "choose" else 0.9 if entry.get("suggests") else 0)
      # A field that offers what fits what is typed there takes only one of those.
      offered = [e for e in came if e["role"] in OFFERED and begins(e["name"].casefold(), step["text"].casefold())]
      if verb == "choose" and "editable" in states and len(picked := [e for e in offered if _same(e["name"], step["text"])] or offered) == 1:
        self._act("press", [str(picked[0]["n"]), "--no-changes"])
        self._fresh(n)
        return f'{n} = {_q(picked[0]["name"])}', True
      told = [f'{n} = {_q(step["text"])}', *self._lines({e["n"] for e in came})[:40]]
      if verb == "fill" and not came and "editable" in states:
        if suggested := browser.offers(n, self.runner.tab):
          told.append("the browser suggests for it, in case only one of these is taken: " + ", ".join(map(_q, suggested)))
        elif MENTION.search(step["text"]):
          told.append('A person is only mentioned once picked: fill it with a text that ends in @ and the start of the name, then press the one it offers')
        else:
          return told[0], True
        return "\n".join(told), False
      return "\n".join(told), not came
    if verb == "buy" and adds(entry["name"]):
      verb = "press"
    if verb == "buy":
      self.say("  waiting for your approval on the desktop")
      return self._told(self._act("press", [str(n), "--confirm", f'--about={step["text"]}']), entry,
                        (self._state(), self.url, verb, n, step["text"]))
    key = (self._state(), self.url, verb, n, step.get("text"))
    self._once(key, "That step")
    args = [str(n)] + ([f'--text={step["text"]}', "--enter"] if verb == "enter" else [])
    return self._told(self._act("press", args), entry, key)

  def _drag(self, step: dict) -> tuple:
    """Drag one thing to another. Neither has to be a control: a list has only its heading, and many a line only its words."""
    def side(said):
      try:
        return str(self._find({"verb": "drag", **said})["n"])
      except ComputerError:
        if said["name"] is None or said["row"] or sum(_same(e["name"], said["name"]) for e in self.entries.values()) > 1:
          raise
        return f'"{said["name"]}"' if said["name"].isdigit() else said["name"]
    what, place = side({k: step[k] for k in ("n", "name", "row")}), side(step["place"])
    same = (what, place, step["how"], self.url)
    if self.dragged and self.dragged[0] == same:
      raise Repeated(f"That was just done, and is not done again: {self.dragged[1]}. If that is what the goal asks, write done:")
    self.dragged = None
    try:
      answer = self._act("drag", [" " + what if what.startswith("-") else what, f'--{step["how"]}={place}'])
    except ComputerError as error:
      if not (which := error.details.get("candidates")):
        raise
      raise ComputerError("\n".join([f"{error}, from first to last on the page", *self._lines(set(self._take(which)))])) from None
    result = answer["result"]
    said = browser.lies(result)
    if result["there"]:
      self.dragged = (same, said)
    if result.get("already"):
      if step["how"] in ("below", "after"):
        return f"{said}\nTo put it in under that one, as a part of it, write into in place of {step['how']}", False
      return said, True
    told, _ = self._told(answer, {}, (self._state(), "drag", what, place))
    self._caught_up(True)
    changes = result.get("changes") or {}
    went = "dialog" in changes or changes.get("navigated") or changes.get("moved") or result.get("opened")
    if told.startswith("it went through"):
      return said, bool(result["there"])
    return f"{said}\n{told}", bool(result["there"]) and not went

  def _edit(self, n: int, entry: dict, text: str) -> str:
    """Write in what is only words until it is pressed, such as a cell of a table or a title."""
    for verb, args in (("press", [str(n), "--no-changes"]), ("key", ["Return"])):
      if verb == "key" and entry["role"] != "gridcell":
        break
      self._act(verb, args)
      self._came(n)
      if field := next((c for c in self._every() or [] if {"focused", "editable"} <= set(c.get("states", []))), None):
        self._take([field])
        self._act("press", [str(field["n"]), f"--text={text}", "--enter"])
        self._caught_up(True)
        return f'{_q(entry["name"])} is now {_q(text)}'
    raise ComputerError(f'{n} {_q(entry["name"])} did not open to write in: press it and look at what it opens')

  def _pick(self, n: int, text: str) -> str:
    """Choose from a list that the page draws itself, which is there only once its box is pressed."""
    options = [e for e in self.entries.values() if e["role"] == "option"]
    if "expanded" not in (self._fresh(n) or {}).get("states", []) or not options:
      self._act("press", [str(n), "--no-changes"])
      options = [e for e in self._came(n, 0.8) if e["role"] in OFFERED]
    named = [e for e in options if _same(e["name"], text)] or [e for e in options if begins(e["name"].casefold(), text.casefold())]
    if len(named) != 1:
      raise ComputerError(f"{n} is open, and offers " + ", ".join(self._line(e, True) for e in options[:30]) + ". Press one of them" if options
                          else f"{n} has no list to choose from: look at what it opened")
    self._act("press", [str(named[0]["n"]), "--no-changes"])
    self._fresh(n)
    return f'{n} = {_q(named[0]["name"])}'

  def _find(self, step: dict) -> dict:
    try:
      return super()._find(step)
    except ComputerError:
      if not self._caught_up(step["n"] is None, step["name"]) and not step["row"]:
        raise
      return super()._find(step)

  @staticmethod
  def _further_down(was: list, now: list) -> list:
    """The lines that came as a list was scrolled, where some of it still shows what it did, and what is around it stays."""
    return [now[k] for tag, _, _, j, end in difflib.SequenceMatcher(None, was, now, autojunk=False).get_opcodes() if tag in ("insert", "replace") for k in range(j, end)]

  def _further(self) -> bool:
    """Whether the page came with more at its end. Not asked again of one that did not, or that goes on for long."""
    went = self.ends.get(self.url, 0)
    # What a page loads takes a second or so each time, and may go on without end.
    self.ends[self.url] = went + {"list": 1, "load": 8, None: MOST_ON}[browser.onward(self.runner.tab)] if went < MOST_ON else went
    return self.ends[self.url] < MOST_ON

  def _emptied(self, n: int | None) -> str:
    """A field filled in before that lost what it was given once it was left, as one does that wants a choice made."""
    was, self.filled = self.filled, None
    if was and was != n and (n is None or n < was) and self.at == self.url and not self._fresh(was, True):
      # A value that turns into a field when pressed often drops what is typed there unless Enter is.
      text = self.held.get(was, "")
      if text and text.casefold() not in self._text().casefold() and not any(e.get("value") == text for e in self.entries.values()):
        return f'\nThe field with {_q(text)} is gone, and the page does not show that text: open it again and write enter in place of fill'
      return ""
    empty = lambda k: (now := self._fresh(k)) and now.get("value") == "" and "editable" in now.get("states", [])
    if not was or was == n or not empty(was):
      return ""
    # One that took an address or a tag shows it beside the field, which is then empty for the next.
    said = self._text().casefold()
    lost = [k for k, text in self.held.items() if k and k != n and (k == was or empty(k)) and text.casefold() not in said]
    if was not in lost:
      return ""
    names = ", ".join(f'{k} {_q(self.entries[k]["name"])}' for k in lost)
    return f'\n{names} {"are" if lost[1:] else "is"} empty again: fill {"each" if lost[1:] else "it"} and press what it offers, or write enter in place of fill'

  def _caught_up(self, forget: bool, name: str | None = None) -> bool:
    """Take the page as it is now, which may have drawn more since it was listed, or the same anew. Whether it had. A
    number stays known when it is gone, so that a step which gives it is told so."""
    now = self._every()
    there = set(self.entries) if now is None else {c["n"] for c in now}
    gone = [n for n in self.entries if n not in there] if forget else []
    for n in gone:
      del self.entries[n]
    self._fresh(0)
    # Of a page too long to be told whole, only what is looked for.
    named = [c for c in now or [] if self.partial and name and _same(c["name"], name)]
    return bool(self._take(self.unlisted) or self._take(named) or gone)

  def _came(self, n: int, wait: float = 0) -> list:
    """The controls that came with what was put in a field, such as what it offers for it. Those take a moment."""
    until = time.monotonic() + wait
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

  def _fresh(self, n: int, there: bool = False) -> dict | None:
    """A control as it reads now, or was when it is gone unless it has to be there."""
    controls = self._every() or []
    self._take([c for c in controls if c["n"] in self.entries])
    named = [c for c in controls if c["n"] not in self.entries and (c["name"] or c.get("trail") or "editable" in c.get("states", []))]
    self.unlisted = [] if self.partial else named
    return None if there and all(c["n"] != n for c in controls) else self.entries.get(n)

  def _told(self, answer: dict, acted: dict, key: tuple) -> tuple:
    """What a press did to the page, and whether the model should look before it goes on."""
    result = answer["result"]
    changes = result.get("changes") or {}
    # Not one the browser opened on its own, as an extension does to greet the person.
    if opened := [tab for tab in result.get("opened", []) if tab.get("from_page")]:
      self.behind.append(next((str(tab["n"]) for tab in self.runner.run("tabs", [])["result"]["tabs"] if tab.get("current")), "1"))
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
    present = self._every()
    present = set(self.entries) if present is None else {c["n"] for c in present}
    left = [self.entries.pop(e["n"]) for e in gone if e["n"] in self.entries and e["n"] not in present and e["n"] != acted.get("n")]
    if left:
      lines.append("gone: " + ", ".join(_q(e["name"]) for e in left[:12]))
    lines += [f"now says: {_q(text)}" for text in self._news()[:15]]
    if refused := changes.get("refused"):
      lines.insert(0, f'not sent: {_q(refused["name"])} says {_q(refused["why"])}')
    self.tried[key] = not lines
    self.unread = self.unread or bool(lines)
    if refused:
      raise ComputerError("\n".join(lines))
    return ("\n".join(lines), False) if lines else ("it went through, and nothing visible changed", None)


def run(a) -> dict:
  cli.STDIN = None
  model = find_model(a.url, a.model)
  pilot = WebPilot(model, a.goal, a.max_steps, say=lambda line: print(line, file=sys.stderr, flush=True))
  try:
    pilot.begin(a.start)
    return pilot.run()
  finally:
    model.close()
