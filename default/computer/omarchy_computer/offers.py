"""Products from every Shopify store at once, through Shop's own command, and ordering one of them there."""

import json
import os
import re
import shutil
import subprocess
import tempfile
import threading
import uuid
from pathlib import Path
from urllib.parse import urlsplit

from . import browserd
from .commitment import Confirmation
from .errors import ComputerError, NotFound

MOST = 8
DIGITS = {**dict.fromkeys(("BIF", "CLP", "DJF", "GNF", "ISK", "JPY", "KMF", "KRW", "PYG", "RWF", "UGX", "VND", "VUV", "XAF", "XOF", "XPF"), 0),
          **dict.fromkeys(("BHD", "IQD", "JOD", "KWD", "LYD", "OMR", "TND"), 3)}


class Refused(ComputerError):
  """Shop's own no, with the code it gives."""


def available() -> bool:
  return bool(shutil.which("shop"))


def _shop(*args, given: dict | None = None, timeout: int = 40) -> dict:
  try:
    # Not through a pipe: it exits before one has taken more than 64 KB, and a long answer comes out cut.
    with tempfile.TemporaryFile("w+", dir=os.environ.get("XDG_RUNTIME_DIR")) as out:
      subprocess.run(["shop", *args], input=json.dumps(given or {}), stdout=out, stderr=subprocess.DEVNULL, text=True, timeout=timeout)
      out.seek(0)
      told = json.load(out)
  except FileNotFoundError:
    raise ComputerError("Searching shops needs Shop's command: the person installs and connects it with omarchy agent browser card --use shop") from None
  except (OSError, subprocess.SubprocessError, ValueError):
    raise ComputerError("Shop did not answer") from None
  if not isinstance(told, dict) or not told.get("ok") or not isinstance(told.get("data"), dict):
    error = told.get("error") if isinstance(told, dict) else None
    error = error if isinstance(error, dict) else {}
    raise Refused(f'Shop refused: {_line(error.get("message") or "no reason given", 300)}', shop=error.get("code"))
  return told["data"]


class _Early:
  """The person's account, asked for while the search is still on, since buying needs it next."""

  def __init__(self):
    self.told = self.failed = None
    self.thread = threading.Thread(target=self._ask, daemon=True)
    self.thread.start()

  def _ask(self) -> None:
    try:
      self.told = _shop("account")
    except ComputerError as error:
      self.failed = error

  def answer(self) -> dict:
    self.thread.join()
    if self.failed:
      raise self.failed
    return self.told


_early: _Early | None = None


def _account() -> dict:
  """Once for each order, so that one changed since is seen."""
  global _early
  early, _early = _early, None
  return early.answer() if early else _shop("account")


def _line(text, most: int = 120) -> str:
  """A shop's words, on one line."""
  text = " ".join(str(text or "").split())
  return text if len(text) <= most else text[:most - 1] + "\u2026"


def money(amount: int, currency: str) -> str:
  digits = DIGITS.get(currency, 2)
  said = f"{amount / 10 ** digits:,.{digits}f}"
  return f"${said}" if currency == "USD" else f"{said} {currency}"


def _country() -> str:
  """Where this computer is by its time zone, which is where what is bought should go."""
  try:
    zone = str(Path("/etc/localtime").resolve()).split("/zoneinfo/", 1)[1]
    rows = [line.split("\t") for line in Path("/usr/share/zoneinfo/zone.tab").read_text().splitlines() if not line.startswith("#")]
    return next(row[0] for row in rows if row[2] == zone)
  except (OSError, IndexError, StopIteration):
    return "US"


def _kept() -> Path:
  return browserd.home() / "offers.json"


def _address(url) -> str | None:
  parts = urlsplit(url if isinstance(url, str) else "")
  return url if parts.scheme == "https" and parts.hostname and "." in parts.hostname else None


def search(query: str, buying: bool = False) -> dict:
  global _early
  _early = _Early() if buying else None
  country = _country()
  found = _shop("search", "--arguments", "-", given={"catalog": {
    "query": query, "context": {"address_country": country}, "filters": {"ships_to": {"country": country}}, "pagination": {"limit": MOST}}})
  offers = []
  for product in found.get("products") or []:
    for variant in product.get("variants") or []:
      price, seller = variant.get("price") or {}, variant.get("seller") or {}
      url, site = _address(variant.get("checkout_url")), urlsplit(seller.get("url") or "").hostname
      if not (variant.get("id") and url and site and seller.get("domain") and isinstance(price.get("amount"), int) and price.get("currency")
              and (variant.get("availability") or {}).get("available")):
        continue
      name, kind = _line(product.get("title")), _line(variant.get("title"), 60)
      ways = [o for m in (variant.get("fulfillment") or {}).get("methods") or [] for o in m.get("options") or []
              if isinstance((o.get("total") or {}).get("amount"), int) and o["total"].get("currency")]
      way = min(ways, key=lambda o: o["total"]["amount"], default=None)
      offers.append({"n": len(offers) + 1, "title": name if kind.rstrip("\u2026") in name or kind == "Default Title" else f"{name}, {kind}",
                     "price": money(price["amount"], price["currency"]), "shop": _line(seller.get("name") or site, 60), "site": site.removeprefix("www."),
                     "delivery": f'{money(way["total"]["amount"], way["total"]["currency"])} {_line(way.get("title"), 40)}'.strip() if way else None,
                     "id": variant["id"], "domain": seller["domain"], "checkout": url})
      break
  _kept().write_text(json.dumps(offers))
  return {"offers": offers}


def listing(offers: list) -> str:
  return "\n".join(f'offer {o["n"]} {json.dumps(o["title"], ensure_ascii=False)} {o["price"]} at {o["shop"]} ({o["site"]})'
                   + (f', delivery from {o["delivery"]}' if o["delivery"] else "") for o in offers) or "no shop has that: try other words"


def _terms(checkout: dict) -> dict:
  """All of an order the person approves, so that a change to any of it is seen."""
  methods = [{"to": m.get("selected_destination_id"), "by": [g.get("selected_option_id") for g in m.get("groups") or []]}
             for m in (checkout.get("fulfillment") or {}).get("methods") or []]
  return {"status": checkout.get("status"), "currency": checkout.get("currency"), "totals": checkout.get("totals"), "delivery": methods,
          "items": [[(i.get("item") or {}).get("id"), i.get("quantity"), i.get("parent_id")] for i in checkout.get("line_items") or []]}


def _instrument(checkout: dict) -> dict | None:
  offered = [i for i in (checkout.get("payment") or {}).get("instruments") or [] if isinstance(i, dict) and i.get("id")]
  chosen = [i for i in offered if i.get("selected")] or offered
  return chosen[0] if len(chosen) == 1 else None


def order(number: int, quantity: int, confirm: bool) -> dict:
  """Buy an offer through the person's Shop account, on their approval of the finished order. Where that takes anything
  more than their approval, such as an address or signing in, say where its filled checkout is instead."""
  try:
    offer = next(o for o in json.loads(_kept().read_text()) if o["n"] == number)
  except (OSError, ValueError, StopIteration):
    raise NotFound(f"There is no offer {number}: search again") from None
  what = f'{quantity} \u00d7 {offer["title"]}'
  reason = lambda total: (f'{what}, from {offer["shop"]}, for {total}. The buyer asked their agent on their own computer to find this and buy it for them, '
                          "and approves the final order themselves.")[:500]
  # The same address with the number of them in its path.
  page = re.sub(r"(/\d+:)1(?=[?/]|$)", rf"\g<1>{quantity}", offer["checkout"], count=1)
  if quantity > 1 and page == offer["checkout"]:
    raise ComputerError(f"Shop's checkout for offer {number} takes one only")
  try:
    account = _account()
  except Refused as error:
    if error.details.get("shop") != "auth_required":
      raise
    return {"open": page}
  homes = [a for a in account.get("addresses") or [] if isinstance(a, dict) and a.get("id")]
  home = next((a for a in homes if a["id"] == account.get("preferred_address_id")), homes[0] if len(homes) == 1 else None)
  if not home:
    return {"open": page}
  checkout = _shop("checkout", "create", "--arguments", "-", given={
    "shop": offer["domain"], "meta": {"idempotency-key": str(uuid.uuid4())},
    "checkout": {"line_items": [{"item": {"id": offer["id"]}, "quantity": quantity}],
                 "context": {"reviewer": "human", "intent": reason(offer["price"] + (" each" if quantity > 1 else ""))},
                 "fulfillment": {"methods": [{"type": "shipping", "destinations": [home], "selected_destination_id": home["id"]}]}}})
  terms, paying = _terms(checkout), _instrument(checkout)
  if checkout.get("status") != "ready_for_complete" or not paying:
    return {"open": _address(checkout.get("continue_url")) or page}
  totals = [t for t in checkout.get("totals") or [] if t.get("type") == "total" and isinstance(t.get("amount"), int)]
  if [i[:2] for i in terms["items"] if not i[2]] != [[offer["id"], quantity]] or len(totals) != 1 or not checkout.get("currency"):
    raise ComputerError(f'{offer["shop"]} put together another order than the one asked for, so nothing was bought')
  total = money(totals[0]["amount"], checkout["currency"])
  card = str((paying.get("display") or {}).get("last_digits") or "")
  Confirmation(confirm).check("Pay with Shop", question="Place this order and pay for it?", about=what, order={
    "total": f"Total: {total}", "site": offer["site"], "shop": offer["shop"], "summary": _line(checkout.get("checkout_summary"), 2000),
    **({"card": card, "hosts": [offer["site"]]} if re.fullmatch(r"\d{4}", card) else {})})
  now = _shop("checkout", "get", checkout["id"], "--shop", offer["domain"])
  if now.get("id") != checkout["id"] or _terms(now) != terms or (_instrument(now) or {}).get("id") != paying["id"]:
    raise ComputerError("The order changed while it was being approved, so nothing was bought. Order it again")
  _kept().unlink(missing_ok=True)  # it is paid for once, whatever Shop answers now
  done = {}
  try:
    done = _shop("checkout", "complete", checkout["id"], "--shop", offer["domain"], "--reviewer", "human", "--intent", reason(total),
                 "--instrument", "-", given=_instrument(now), timeout=120)
  except ComputerError:
    pass
  if done.get("status") != "completed":
    try:
      done = _shop("checkout", "get", checkout["id"], "--shop", offer["domain"])
    except ComputerError:
      done = {}
  number = (done.get("order") or {}).get("id")
  if done.get("status") != "completed" or not number:
    raise ComputerError(f'No word came back from {offer["shop"]} about the order, which may have been placed all the same. Do not order it again: '
                        "ask the person to look at their orders in Shop", unsure=True)
  return {"placed": {"order": _line((done.get("order") or {}).get("label") or str(number).rsplit("/", 1)[-1], 60), "what": what, "total": total, "shop": offer["shop"]}}
