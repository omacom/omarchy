"""One-time cards from the person's Link or Shop wallet, each for one order, which they approve in that wallet."""

import json
import os
import re
import shutil
import subprocess
import tempfile
import uuid
from pathlib import Path
from urllib.parse import urlsplit

from .errors import ComputerError

DIGITS = {**dict.fromkeys(("BIF", "CLP", "DJF", "GNF", "ISK", "JPY", "KMF", "KRW", "PYG", "RWF", "UGX", "VND", "VUV", "XAF", "XOF", "XPF"), 0),
          **dict.fromkeys(("BHD", "IQD", "JOD", "KWD", "LYD", "OMR", "TND"), 3)}
SIGNS = {"$": "USD", "US$": "USD", "CA$": "CAD", "C$": "CAD", "A$": "AUD", "AU$": "AUD", "\u20ac": "EUR", "\u00a3": "GBP", "\u20b9": "INR"}
DOLLARS = "USD|CAD|AUD|NZD|SGD|HKD|MXN|TWD"
SUM = re.compile(rf"(?:((?:\b(?:{DOLLARS})\s?)?[A-Z]{{0,3}}[$\u20ac\u00a3\u20b9])|\b([A-Z]{{3}})\b)?\s?(?<![\d.,])(\d+(?:[.,\u00a0\u202f\u2019' ]\d{{3}})*(?:[.,]\d{{2}})?(?![\d.,]*\d))\s?(\u20ac|\u00a3|\b[A-Z]{{3}}\b)?")
KINDS = {
  "link": {"name": "Link", "program": "link-cli", "package": "link-cli-bin", "hosts": ("link.com", "stripe.com"),
           "login": ["auth", "login", "--client-name", "Omarchy agent browser", "--no-financial-insights", "--interval", "3"]},
  "shop": {"name": "Shop", "program": "shop", "package": "shop-cli", "hosts": ("shop.app", "shop.com"),
           "login": ["account", "login", "--device-name", "Omarchy agent browser"]},
}


def _choice() -> Path:
  return Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state") / "omarchy" / "agent-pays-with"


def chosen() -> str | None:
  try:
    kind = _choice().read_text().strip()
  except OSError:
    return None
  return kind if kind in KINDS else None


def use(kind: str) -> dict:
  """Pay with the saved card, or connect a wallet, which the person approves in it."""
  if kind == "saved":
    _choice().unlink(missing_ok=True)
    return {"use": "saved"}
  wallet = KINDS[kind]
  if not shutil.which(wallet["program"]) and (subprocess.run(["omarchy-pkg-add", wallet["package"]]).returncode or not shutil.which(wallet["program"])):
    raise ComputerError(f'{wallet["name"]} needs the {wallet["package"]} package, which could not be installed')
  # Its own words, on this terminal: a link and a code for the person to approve.
  if subprocess.run([wallet["program"], *wallet["login"]]).returncode:
    raise ComputerError(f'{wallet["name"]} was not connected')
  _choice().parent.mkdir(parents=True, exist_ok=True)
  _choice().write_text(kind + "\n")
  return {"use": kind}


def amount(line: str) -> tuple:
  """An order's total as minor units and a currency, from the one line that states it."""
  found = [m for m in SUM.finditer(line) if m[1] or m[2] or m[4]]
  if len(found) == 1:
    sign, before, digits, after = found[0].groups()
    code = (sign[:3] if sign[:3] in DOLLARS.split("|") else SIGNS.get(sign)) if sign else SIGNS.get(after, after) if after else before
    if sign and after and len(after) == 3:
      code = after  # $48.38 CAD
    digits = re.sub(r"[\s\u2019']", "", digits)
    whole, cents = re.fullmatch(r"(.*?)(?:[.,](\d{2}))?", digits).groups()
    if code and re.fullmatch(r"\d+|\d{1,3}([.,]\d{3})+", whole) and code not in DIGITS and code != "HUF":
      return int(re.sub(r"\D", "", whole)) * 100 + int(cents or 0), code
  raise ComputerError("The page does not state one clear total, so no one-time card could be asked for: ask the person to pay there")


class Wallet:
  def __init__(self, kind: str):
    self.kind, self.about = kind, KINDS[kind]
    self.name, self.id, self.url = self.about["name"], None, None

  def _run(self, *args, given: str | None = None, timeout: int = 40) -> dict:
    try:
      done = subprocess.run([self.about["program"], *args, "--format", "json"], input=given, stdin=None if given else subprocess.DEVNULL,
                            capture_output=True, text=True, timeout=timeout)
      told = json.loads(done.stdout)
    except (OSError, subprocess.SubprocessError, ValueError):
      raise ComputerError(f"{self.name} did not answer, so nothing was bought") from None
    if isinstance(told, list):  # one result, or for a request, the one of that id
      told = next((t for t in told if isinstance(t, dict) and (not self.id or t.get("id") == self.id)), None)
    if not isinstance(told, dict):
      raise ComputerError(f"{self.name} gave no answer that could be read, so nothing was bought")
    error = told.get("error") or (told.get("message") if done.returncode else None)
    if done.returncode or error:
      said = error.get("message") if isinstance(error, dict) else error
      raise ComputerError(f"{self.name} refused: {str(said or 'no reason given')[:300]}")
    for key in ("result", "data", "spend_request", "structuredContent"):
      told = told[key] if isinstance(told.get(key), dict) else told
    return told

  def ask(self, purchase: dict) -> None:
    """Ask for a card for this order. It holds the total and no more, and exists only once the person approved it."""
    cents, currency = amount(purchase["total"])
    shop, address = purchase["shop"], f'https://{purchase["site"]}'
    why = (f'{purchase["about"]}, from {shop}, {purchase["total"]} in {currency}. I asked my agent to buy this for me in its own '
           "browser, and to pay with a card for this one order.")[:500]
    if self.kind == "link":
      told = self._run("spend-request", "create", "--merchant-name", shop, "--merchant-url", address, "--context", why, "--amount", str(cents),
                       "--currency", currency.lower(), "--total", f"type:total,display_text:Total,amount:{cents}", "--request-approval")
      self.url = told.get("approval_url")
    else:
      told = self._run("spend-request", "create", "--arguments", "-", given=json.dumps({
        "spend_request": {"business": {"name": shop, "url": address}, "currency": currency, "approval_limit": cents,
                          "totals": [{"type": "total", "amount": cents}], "context": {"intent": why}},
        "meta": {"idempotency-key": str(uuid.uuid4())}}))
      self.url = told.get("continue_url")
    self.id = told.get("id")
    if not isinstance(self.id, str) or not re.fullmatch(r"[\w-]+", self.id):
      raise ComputerError(f"{self.name} opened no request, so nothing was bought")
    where = urlsplit(self.url or "")
    if where.scheme != "https" or not any(where.hostname == h or (where.hostname or "").endswith("." + h) for h in self.about["hosts"]):
      self.url = None  # the request still waits in the person's app

  def approved(self) -> bool | None:
    """Whether the person approved it, or None while they have not answered."""
    verb = "retrieve" if self.kind == "link" else "get"
    told = self._run("spend-request", verb, self.id)
    if told.get("id") != self.id:
      raise ComputerError(f"{self.name} answered for another request, so nothing was bought")
    status = str(told.get("status"))
    if status == "approved":
      return True
    return None if status in ("created", "pending", "pending_approval", "requires_action", "submitted") else False

  def cancel(self) -> None:
    try:
      self._run("spend-request", "cancel", self.id, timeout=15)
    except ComputerError:
      pass  # it runs out by itself

  def card(self) -> dict:
    """The card itself, through a private file that is gone at once. Asked for once: a wallet may issue it only once."""
    with tempfile.TemporaryDirectory(dir=os.environ.get("XDG_RUNTIME_DIR")) as folder:
      path = Path(folder) / "card.json"
      verb = "retrieve" if self.kind == "link" else "get"
      self._run("spend-request", verb, self.id, "--include", "card", "--output-file", str(path), timeout=90)
      try:
        told = json.loads(path.read_text())
      except (OSError, ValueError):
        raise ComputerError(f"{self.name} approved the order but gave no card, so nothing was bought") from None
    parts = {}
    def gather(part):
      for key, value in part.items():
        if isinstance(value, dict):
          if key not in ("billing_address", "display"):
            gather(value)
        else:
          parts[key.lower()] = str(value)
    gather(told if isinstance(told, dict) else {})
    pick = lambda *names: next((parts[n] for n in names if parts.get(n) and parts[n] != "None"), "")
    card = {"number": re.sub(r"\D", "", pick("number", "pan", "card_number")), "code": pick("cvc", "cvv", "security_code", "verification_value"),
            "month": pick("exp_month", "expiry_month", "expiration_month", "month").zfill(2),
            "year": pick("exp_year", "expiry_year", "expiration_year", "year")[-2:], "name": pick("name", "cardholder_name", "holder_name")}
    if not (len(card["number"]) >= 12 and re.fullmatch(r"\d{3,4}", card["code"]) and re.fullmatch(r"\d\d", card["month"]) and re.fullmatch(r"\d\d", card["year"])):
      raise ComputerError(f"{self.name} gave a card that could not be read, so nothing was bought")
    return card
