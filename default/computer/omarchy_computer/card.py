"""The person's payment card: kept in their keyring, and typed into a checkout only once they approved the purchase."""

import contextlib
import datetime
import getpass
import json
import re
import subprocess
import sys
import time
from urllib.parse import urlsplit

from . import wallet
from .errors import ComputerError

NAMES = ["application", "omarchy-agent-browser", "kind", "payment-card"]
LOCAL = ("localhost", "127.0.0.1", "::1")

# The card fields a document shows, kept for filling where they are empty and for hiding what they hold. A site's own mark for a field comes before its words.
FIELDS_JS = r"""(() => {
  const KINDS = [["number", /cc-number|card.?(?:number|no\b)|\bccn(?:um)?\b/i], ["code", /cc-csc|\bcv[cv]2?\b|\bcsc\b|security.?code|verification.?(?:code|value)/i],
    ["month", /cc-exp-month|(?:exp\w*|card|cc).{0,6}month|^(?:month|mm)\b(?!\s*\/)/i], ["year", /cc-exp-year|(?:exp\w*|card|cc).{0,6}year|^(?:year\b|yy(?:yy)?$)/i],
    ["expiry", /cc-exp\b|expir|\bexp\b|mm\s*\/\s*yy/i], ["name", /cc-name|name.?on.?(?:the.?)?card|card.?holder/i]]
  const shown = el => {
    const r = el.getBoundingClientRect(), s = getComputedStyle(el)
    return r.width > 3 && r.height > 3 && s.visibility !== "hidden" && s.display !== "none" && Number(s.opacity) > 0
  }
  let found = []
  const walk = root => {
    for (const el of root.querySelectorAll("*")) {
      if (el.shadowRoot) walk(el.shadowRoot)
      if (!el.matches("input:not([type=hidden]):not([type=checkbox]):not([type=radio]):not([type=submit]):not([type=button]), select")) continue
      if (!shown(el)) continue
      const marks = (el.getAttribute("autocomplete") || "").split(/\s+/), mark = marks.find(w => w.startsWith("cc-"))
      if (marks.includes("one-time-code")) continue
      const words = mark ? [mark] : [[...(el.labels || [])].map(l => l.innerText).join(" "), el.getAttribute("aria-label"), el.name, el.id, el.placeholder]
      const said = words.filter(Boolean).map(w => w.replace(/([a-z])([A-Z])/g, "$1 $2").replace(/[_-]+/g, mark ? "-" : " "))
      if (!mark && said.some(w => /\b(gift|loyalty|rewards?)\b/i.test(w))) continue
      const kind = KINDS.find(([, pattern]) => said.some(w => pattern.test(w)))?.[0]
      if (kind) found.push({ el, kind })
    }
  }
  walk(document)
  // Another form beside the card's, as for an account, asks for something else.
  const forms = found.filter(f => f.kind === "number").map(f => f.el.form)
  if (forms.length) found = found.filter(({ el }) => forms.includes(el.form))
  window.__omarchyCard = found.map(f => f.el)
  return found.map(({ el, kind }, i) => ({ i, kind, form: forms.indexOf(el.form), select: el.tagName === "SELECT", empty: !el.matches(":disabled, [readonly]") && (el.tagName === "SELECT" || !el.value),
    long: /yyyy/i.test(el.placeholder || "") || (kind === "year" && el.maxLength === 4) }))
})()"""

# Its characters are drawn as dots, so a screenshot shows none of them.
MASK_JS = """(window.__omarchyCard || []).forEach(el => { el.__omarchySecret = true; el.style.setProperty("-webkit-text-security", "disc", "important") })"""
# Only what was filled in is put back, as it was.
CLEAR_JS = """(window.__omarchyCard || []).forEach(el => { if (el.__omarchyWas === undefined) return
  if (el.tagName === "SELECT") el.selectedIndex = el.__omarchyWas; else el.value = el.__omarchyWas
  delete el.__omarchyWas; el.dispatchEvent(new Event("input", { bubbles: true })); el.dispatchEvent(new Event("change", { bubbles: true })) })"""
# Typed in the same breath as the field is seen to have focus, so the page cannot move focus in between.
TYPE_JS = """(() => { const el = window.__omarchyCard?.[%d]; if (!el?.isConnected) return false
  el.__omarchyWas ??= el.value
  el.__omarchySecret = true; el.style.setProperty("-webkit-text-security", "disc", "important")
  el.focus(); el.select?.(); let a = document.activeElement; while (a?.shadowRoot?.activeElement) a = a.shadowRoot.activeElement
  return a === el && document.execCommand("insertText", false, %s) })()"""
CHOOSE_JS = """(() => { const el = window.__omarchyCard?.[%d], wanted = %s
  const at = [...(el?.options || [])].findIndex(o => !o.disabled && wanted.some(w => o.value.trim() === w || o.text.trim() === w || o.text.trim().startsWith(w + " ")))
  if (at < 0) return false
  el.__omarchyWas ??= el.selectedIndex; el.selectedIndex = at; el.dispatchEvent(new Event("input", { bubbles: true })); el.dispatchEvent(new Event("change", { bubbles: true })); return true })()"""
HOLDS_JS = """(() => { const v = window.__omarchyCard?.[%d]?.value ?? ""; return %s.includes(%s) })()"""


def _keyring(verb: str, **more):
  return subprocess.run(["secret-tool", verb, *(["--label=Payment card for your agent"] if verb == "store" else []), *NAMES],
                        capture_output=True, text=True, timeout=60, **more)


def saved() -> dict | None:
  try:
    kept = _keyring("lookup")
  except (OSError, subprocess.SubprocessError):
    kept = None
  if kept is None or not kept.stdout.strip() and kept.stderr.strip():
    raise ComputerError("The person's keyring could not be read, so their card could not be used")
  return json.loads(kept.stdout) if kept.stdout.strip() else None


def _valid(number: str) -> bool:
  digits = [int(d) for d in number][::-1]
  return 12 <= len(digits) <= 19 and sum(sum(divmod(d * 2, 10)) if i % 2 else d for i, d in enumerate(digits)) % 10 == 0


def ask() -> dict:
  """Have the person type their card in a terminal, where only they see it."""
  if not (sys.stdin.isatty() and sys.stdout.isatty()):
    raise ComputerError("The person types their card themselves: ask them to run omarchy agent browser wallet in a terminal")
  number = re.sub(r"[\s-]", "", getpass.getpass("Card number (not shown): "))
  if not (number.isascii() and number.isdigit() and _valid(number)):
    raise ComputerError("That is not a card number, so nothing was saved")
  expiry = re.fullmatch(r"\s*(\d{1,2})\s*/\s*(?:20)?(\d\d)\s*", input("Expires (MM/YY): "))
  today = datetime.date.today()
  if not expiry or not 1 <= int(expiry[1]) <= 12 or (2000 + int(expiry[2]), int(expiry[1])) < (today.year, today.month):
    raise ComputerError("That is not a date to come, so nothing was saved")
  code = getpass.getpass("Security code (not shown): ").strip()
  if not re.fullmatch(r"[0-9]{3,4}", code):
    raise ComputerError("A security code has three or four digits, so nothing was saved")
  card = {"number": number, "month": f"{int(expiry[1]):02}", "year": expiry[2], "code": code, "name": " ".join(input("Name on the card: ").split())}
  try:
    _keyring("store", input=json.dumps(card))
    kept = saved()
  except (OSError, subprocess.SubprocessError):
    kept = None
  if kept != card:
    raise ComputerError("The card could not be saved in your keyring")
  return {"card": number[-4:]}


def forget() -> dict:
  _keyring("clear")
  if saved():
    raise ComputerError("The card is still in the keyring")
  return {"card": None}


class Place:
  """One document of the tab, its own or a frame's, where card fields may stand: many a shop has its payment company's."""

  def __init__(self, tab, session: str, frame: str, url: str):
    self.tab, self.session, self.frame, self.url = tab, session, frame, url
    self.context = self.call("Page.createIsolatedWorld", {"frameId": frame, "worldName": tab.world})["executionContextId"]
    self.fields = self.js(FIELDS_JS)

  @property
  def host(self) -> str:
    return urlsplit(self.url).netloc.rpartition("@")[2]

  def call(self, method: str, params: dict):
    return self.tab.conn.call(method, params, self.session, 10)

  def js(self, expression: str):
    reply = self.call("Runtime.evaluate", {"expression": expression, "contextId": self.context, "returnByValue": True})
    if "exceptionDetails" in reply:
      raise ComputerError("The page's card fields could not be read")
    return reply["result"].get("value")


def _frames(tree: dict):
  yield tree["frame"]
  for child in tree.get("childFrames", []):
    yield from _frames(child)


def mask(tab) -> None:
  """Draw as dots what the page's card fields hold, also in one the page put in place of the field that was filled."""
  found = places(tab, filled=True)
  if any(f["kind"] in ("number", "code") for place in found for f in place.fields):  # a year alone is any form's
    for place in found:
      place.js(MASK_JS)


def places(tab, filled: bool = False) -> list:
  """Where the tab shows card fields still to be filled, or with filled, any."""
  found, sessions, seen = [], [tab.session], set()
  others = tab.conn.call("Target.getTargets", {"filter": [{"type": "iframe"}]})["targetInfos"]
  while sessions:
    session = sessions.pop()
    # A frame of another site is a target of its own, whose id is its frame's: this tab's are those with an owner in it.
    for other in others:
      if other["targetId"] in seen:
        continue
      try:
        tab.conn.call("DOM.getFrameOwner", {"frameId": other["targetId"]}, session, 5)
      except ComputerError:
        continue
      seen.add(other["targetId"])
      with contextlib.suppress(ComputerError):  # one that went away meanwhile
        sessions.append(tab.conn.call("omarchy.session", {"targetId": other["targetId"]})["sessionId"])
    try:
      tree = tab.conn.call("Page.getFrameTree", {}, session, 5)["frameTree"]
    except ComputerError:
      if session == tab.session:
        raise
      continue
    for frame in _frames(tree):
      if frame["id"] in seen and session == tab.session:
        continue
      try:
        place = Place(tab, session, frame["id"], frame["url"])
      except ComputerError:
        continue  # a frame that went away, or takes no script
      place.fields = [f for f in place.fields or [] if filled or f["empty"]]
      if place.fields:
        found.append(place)
  return found


class Payment:
  """A purchase's card fields, found before the person is asked and filled after."""

  def __init__(self, tab):
    self.tab, self.card, self.wallet = tab, None, None
    self.places = places(tab)
    if not any(f["kind"] == "number" for p in self.places for f in p.fields):
      self.places = [p for p in self.places if any(f["kind"] == "code" for f in p.fields)]  # a card on file may want its code
    if not self.places:
      return
    kinds = [f["kind"] for p in self.places for f in p.fields]
    if twice := next((k for k in kinds if kinds.count(k) > 1), None):
      raise ComputerError(f"The page asks for a card's {twice} in more than one place: ask the person to fill it in")
    if any(len({f["form"] for f in p.fields}) > 1 for p in self.places):  # such as one on file and a new one
      raise ComputerError("The page has more than one form for a card: ask the person to fill it in")
    top = tab.frame()
    for place in self.places:
      if not place.host:
        raise ComputerError(f'The page takes the card in a {"page" if place.frame == top else "frame"} that does not say whose it is, so it gets none: ask the person to pay there')
    # The page around a payment company's frame says what is paid, and to whom.
    for where in map(urlsplit, [tab.js("location.href"), *(p.url for p in self.places)]):
      if where.scheme != "https" and where.hostname not in LOCAL:
        raise ComputerError("The page takes a card without https, so it gets none")
    if "number" not in kinds:
      raise ComputerError("The page asks for the security code of a card the site has on file: ask the person to fill it in")
    if kind := wallet.chosen():
      # Shopify's own checkouts take Shop Pay itself, which Shop asks agents to use there.
      if kind == "shop" and any(p.host.endswith(("shopifycs.com", "shopifyinc.com", ".shopify.com")) for p in self.places):
        raise ComputerError("This shop takes Shop Pay itself: press its Shop Pay button instead, and have the person sign in to Shop there once")
      self.wallet = wallet.Wallet(kind)
      return
    self.card = saved()
    if not self.card:
      raise ComputerError("The page asks for a card and the person has saved none. Ask them to run omarchy agent browser wallet in a "
                          "terminal, once, or to fill it in here themselves")

  @property
  def pays(self) -> bool:
    return bool(self.card or self.wallet)

  def shown(self) -> dict:
    """What the person is told of it."""
    if not self.pays:
      return {}
    return {"card": self.card["number"][-4:] if self.card else None, "hosts": sorted({p.host for p in self.places if p.host})}

  def fill(self) -> None:
    if not self.pays:
      return
    same = lambda p: (p.frame, p.url, [f["kind"] for f in p.fields])
    now = places(self.tab)
    if sorted(str(same(p)) for p in now) != sorted(str(same(p)) for p in self.places):
      raise ComputerError("The page changed its card fields during confirmation, so no card was filled in")
    self.places = now  # which one is which may have moved
    if self.wallet:
      self.card = self.wallet.card()
    for place in self.places:
      for field in place.fields:
        self._fill(place, field)

  def undo(self) -> None:
    """After an approval that came to nothing: leave no card on the page, and none to be charged."""
    for place in self.places if self.card else []:
      with contextlib.suppress(ComputerError, OSError):
        place.js(CLEAR_JS)
    if self.wallet:
      self.wallet.cancel()

  def _fill(self, place: Place, field: dict) -> None:
    card, kind = self.card, field["kind"]
    full = "20" + card["year"]
    texts = {"number": [card["number"]], "code": [card["code"]], "name": [card["name"]], "month": [card["month"], str(int(card["month"]))],
             "year": [full, card["year"]] if field["long"] or field["select"] else [card["year"], full],
             "expiry": [f'{card["month"]}/{full if field["long"] else card["year"]}']}[kind]
    failed = ComputerError(f"The page did not take the card's {kind}, so nothing was bought: ask the person to pay there")
    if field["select"]:
      if not place.js(CHOOSE_JS % (field["i"], json.dumps(texts))):
        raise failed
      return
    if not texts[0]:
      return
    if not place.js(TYPE_JS % (field["i"], json.dumps(texts[0]))):
      raise failed
    if kind == "name":
      return
    digits = re.sub(r"\D", "", texts[0])
    accepted = [digits] + ([card["month"] + full, card["month"] + card["year"]] if kind == "expiry" else [])
    deadline = time.monotonic() + 1
    while not place.js(HOLDS_JS % (field["i"], json.dumps(accepted), r'v.replace(/\D/g, "")')):
      if time.monotonic() > deadline:
        raise failed
      self.tab.conn.pump(0.05)
