"""The person's mail, looked at only to finish what the agent's browser signs them up for: the mail a site sends right after
their address was filled in there, and of it only the code or the link that confirms the address."""

import argparse
import contextlib
import ctypes
import datetime
import email
import email.policy
import email.utils
import getpass
import html.parser
import imaplib
import json
import math
import os
import re
import shutil
import ssl
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path
from urllib.parse import urljoin, urlsplit

from .errors import ComputerError, Usage

LOCAL = ("localhost", "127.0.0.1", "::1")
# Where each keeps its mail, for all that speak IMAP. Proton's stands on this machine, where its Bridge decrypts it.
SERVERS = {"gmail": ("imap.gmail.com", 993, "an app password, made at myaccount.google.com/apppasswords"),
           "proton": ("127.0.0.1", 1143, "the password that Proton Mail Bridge shows for this address")}
KINDS = ("hey", *SERVERS, "imap")
LASTS = 30 * 60  # seconds that a site's mail is waited for after the address was filled in there
CODE = re.compile(r"^(?:[A-Z0-9]{3}[- ][A-Z0-9]{3}|\d{4,8}|(?=[A-Z0-9]*\d)[A-Z0-9]{5,8})$")
# The word code, where it is not a place's or a voucher's.
WORD = r"(?i:" + "".join(rf"(?<!\b{w}[ -])" for w in ("zip", "post", "postal", "area", "country", "promo", "coupon", "discount", "gift")) + r"\bcode\b)"
# What it says the code is: right behind that, or on the next line, where a year is one only if it stands there alone.
TOLD = re.compile(WORD + r"(?:\s+(?:is|to\s+\w+(?:\s+\w+){0,5}))? *[:\-]?(?: *|\s*(?=\S+$)|\s*(?!(?:19|20)\d\d\b))((?=[A-Z0-9-]*\d)[A-Z0-9]{3}-[A-Z0-9]{3}|\d{4,8})\b", re.M)
CONFIRMS = re.compile(r"\b(?:confirm|verif(?:y|ication)|activat|validat|complete (?:your )?(?:sign|registration)|finish (?:signing|setting)|bekr\u00e6ft|best\u00e4tig|confirme|bevestig)", re.I)
LEADS = re.compile(r"(?:(?:please|click|tap|open|visit|go|use|follow|the|this|here|link|button|url|on|to|at)\W*)*", re.I)  # words before a link that do not say what it is for
BEGINS = re.compile(r"\b(?:get started|sign[- ]?up|continue)\b", re.I)  # said of a link to the site itself, where the mail is about confirming
# What must not be answered in the person's name, whoever asked for it.
OTHER = re.compile(r"\b(?:reset|forgot|change)\w*\b.{0,30}\bpassword|password reset|new (?:sign|log)[- ]?in|(?:sign|log)[- ]?in(?:,? (?:enter|use|with)(?: (?:the|this|your))?(?: verification)?)? (?:code|link)|(?:code|link) (?:to|for) (?:sign|log)(?:ging|ing)?[- ]?in|two[- ]?factor|\b2fa\b|suspicious", re.I)
MONEY = re.compile(r"\b(?:payment|transfer|purchase)", re.I)


def _state(name: str) -> Path:
  return Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state") / "omarchy" / name


def _kept(name: str) -> dict:
  try:
    return json.loads(_state(name).read_text())
  except (OSError, ValueError):
    return {}


def _keep(name: str, what: dict) -> None:
  _state(name).parent.mkdir(parents=True, exist_ok=True)
  _state(name).write_text(json.dumps(what))
  _state(name).chmod(0o600)


def account() -> dict:
  """The mail the agent may look in: its kind, address and name, or nothing."""
  return _kept("agent-email")


def site(host: str) -> str:
  """What a host's site registered, as example.co.uk of mail.example.co.uk. Each has its own where many share a host, as on github.io."""
  host = (host or "").lower().rstrip(".")
  if host.replace(".", "").isdigit():
    return host
  psl = ctypes.CDLL("libpsl.so.5")
  psl.psl_builtin.restype, psl.psl_registrable_domain.restype = ctypes.c_void_p, ctypes.c_char_p
  psl.psl_registrable_domain.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
  return (psl.psl_registrable_domain(psl.psl_builtin(), host.encode()) or host.encode()).decode()


def hushed(url: str) -> str:
  """An address without what may be a secret in it, as anywhere in a link from a mail."""
  to = urlsplit(url)
  return f"{to.scheme}://{to.netloc}/" + ("\u2026" if to.path.strip("/") or to.query or to.fragment else "")


def filled(host: str, text: str, at: float) -> None:
  """Kept of a field the agent's browser filled in: that the person's own address was given to a site, and when."""
  if (address := account().get("address")) and text.strip().casefold() == address.casefold():
    _keep("agent-email-waits", {**{h: at for h, at in _kept("agent-email-waits").items() if time.time() - at < LASTS}, site(host): at})


def expected(host: str) -> bool:
  """Whether a site may just now have sent the person a mail to confirm their address."""
  return bool(account()) and time.time() - _kept("agent-email-waits").get(site(host), 0) < LASTS


class Hey:
  def _run(self, *args) -> str:
    try:
      done = subprocess.run(["hey", *args], capture_output=True, text=True, timeout=60)
    except subprocess.TimeoutExpired:
      raise ComputerError("HEY did not answer in time") from None
    if done.returncode:
      raise ComputerError("HEY did not answer: sign in with hey auth login")
    return done.stdout

  def recent(self, name: str, since: float):
    """Mail since then: when it came, who from, about what, and how to get its text. A sender who is new waits in the Screener,
    and is read there without being let in."""
    # Its --from takes only a whole address, which is not known beforehand: who sent what it finds is looked at after.
    found = {t["topic_id"]: t["subject"] for t in json.loads(self._run("search", name, "--date", "last_7_days", "--json"))["data"] or []
             if _when(t["updated_at"]) >= since}
    found |= {t["topic_id"]: t.get("subject", "") for t in json.loads(self._run("screener", "list", "--json"))["data"] or []
              if "topic_id" in t and name in f'{t.get("name")} {t.get("email_address")}'.casefold()}
    for topic, subject in sorted(found.items(), reverse=True)[:10]:
      last = [m for m in json.loads(self._run("thread", "read", str(topic), "--json"))["data"] or [] if m["kind"] == "message"][-1:]
      if last and (at := _when(last[0]["created_at"])) >= since:
        yield at, last[0]["creator"]["email_address"], subject, lambda body=last[0]["body"]: body


class Imap:
  def __init__(self, kept: dict, password: str = ""):
    self.host, self.port, self.user, self.password = kept["host"], kept["port"], kept["address"], password or _password(kept)

  @contextlib.contextmanager
  def _open(self):
    context = ssl.create_default_context()
    if self.host in LOCAL:  # Bridge's own certificate, which nobody else vouches for, and nothing leaves this machine
      context.check_hostname, context.verify_mode = False, ssl.CERT_NONE
    try:
      server = None
      # Bridge can be set to either on the one port. Its greeting where it speaks plainly is no answer to this, and ends it at once.
      with contextlib.suppress(*([ssl.SSLError] if self.host in LOCAL else [])):
        if self.port == 993 or self.host in LOCAL:
          server = imaplib.IMAP4_SSL(self.host, self.port, ssl_context=context, timeout=20)
      if server is None:
        server = imaplib.IMAP4(self.host, self.port, timeout=20)
        if "STARTTLS" in server.capabilities:
          server.starttls(context)
        elif self.host not in LOCAL:
          raise ComputerError(f"{self.host} takes a password only in the clear, so it was not given one")
      server.login(self.user, self.password)
    except (OSError, imaplib.IMAP4.error) as error:
      raise ComputerError(f"{self.host} did not let the agent in: {error}") from None
    try:
      yield server
    except (OSError, imaplib.IMAP4.error) as error:
      raise ComputerError(f"{self.host} stopped answering: {error}") from None
    finally:
      with contextlib.suppress(OSError, imaplib.IMAP4.error):
        server.logout()

  def recent(self, name: str, since: float):
    """As for HEY. Looked at without marking it as read."""
    day = datetime.datetime.fromtimestamp(since - 86400, datetime.timezone.utc)
    with self._open() as server:
      server.select("INBOX", readonly=True)
      numbers = server.uid("SEARCH", "SINCE", f'{day.day}-{"Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec".split()[day.month - 1]}-{day.year}')[1][0] or b""
      for number in reversed(numbers.split()[-15:]):
        got = next((part for part in server.uid("FETCH", number.decode(), "(INTERNALDATE BODY.PEEK[])")[1] if isinstance(part, tuple)), None)
        if not got or not (came := imaplib.Internaldate2tuple(got[0])) or time.mktime(came) < since:
          continue
        message = email.message_from_bytes(got[1], policy=email.policy.default)
        if re.search(r"\bdmarc=fail", str(message["Authentication-Results"] or ""), re.I):  # the first is the person's own server's
          continue
        body = message.get_body(("html", "plain"))
        try:
          text = body.get_content() if body else ""
        except LookupError:  # written in letters nobody here knows
          continue
        yield time.mktime(came), email.utils.parseaddr(str(message["From"]))[1], str(message["Subject"] or ""), lambda text=text: text


def _when(said: str) -> float:
  return datetime.datetime.fromisoformat(said).timestamp()


def _password(kept: dict) -> str:
  found = subprocess.run(["secret-tool", "lookup", "application", "omarchy-agent-email", "user", kept["address"], "host", kept["host"]], capture_output=True, text=True, timeout=20)
  if not found.stdout.strip():
    raise ComputerError("The password for the mail is not in the keyring: the person sets it with omarchy agent email use")
  return found.stdout.strip()


def _box():
  kept = account()
  if not kept:
    raise ComputerError("The agent has no mail to look in: the person sets it with omarchy agent email use hey, gmail, proton or imap")
  return Hey() if kept["kind"] == "hey" else Imap(kept)


class _Parts(html.parser.HTMLParser):
  """The lines and the links of a mail."""

  def __init__(self, text: str):
    super().__init__()
    self.lines, self.links, self.hidden, self.linked = [""], [], 0, False
    if re.search(r"</?(?:html|body|div|p|br|a|b|strong|table|td|span|h\d)\b[^>]*>", text, re.I):
      self.feed(text)
      return
    text = re.sub(r"\*\*|^#+ ", "", text, flags=re.M)
    self.lines, after = text.split("\n"), 0
    for link in re.finditer(r"\[([^\]]+)\]\((https?://[^\s<>)]+)\)|https?://[^\s<>]+", text):
      href = link[2] or link[0].rstrip(".,;:!?)'\"")
      # A bare address is said what it is for by its own line, or else by the paragraph before it.
      before, _, line = text[after:link.start()].rstrip(" <(").rpartition("\n")
      self.links.append([href, link[1] or (before.rstrip().split("\n\n")[-1] if LEADS.fullmatch(line.lstrip()) else line) + " " + href])
      after = link.end()

  def handle_starttag(self, tag, attrs):
    if tag in ("style", "script", "title"):
      self.hidden += 1
    if tag == "a":
      self.links.append([dict(attrs).get("href") or "", ""])
      self.linked = True
    elif tag not in ("b", "strong", "span", "em", "i", "font", "u"):
      self.lines.append("")

  def handle_endtag(self, tag):
    if tag in ("style", "script", "title"):
      self.hidden = max(0, self.hidden - 1)
    elif tag == "a":
      self.linked = False
    elif tag not in ("b", "strong", "span", "em", "i", "font", "u"):
      self.lines.append("")

  def handle_data(self, data):
    if not self.hidden:
      self.lines[-1] += data
      if self.linked:
        self.links[-1][1] += data


def confirmation(host: str, sender: str, subject: str, text: str) -> dict | None:
  """The code or the link by which a mail confirms the address to a site. None if it is about something else, or not theirs."""
  own, theirs = site(host), site(sender.rpartition("@")[2])
  name = own.split(".")[0]
  # Some write from their name under another ending, whose links are followed only to the site itself.
  if theirs != own and theirs.split(".")[0] != name or OTHER.search(subject) or MONEY.search(subject):
    return None
  parts = _Parts(text)
  lines = [" ".join(line.split()) for line in parts.lines if line.strip()]
  asks = max((i for i, line in enumerate(lines) if CODE.match(line) or TOLD.search(line) or CONFIRMS.search(line)), default=len(lines))
  for at, said in ((i, said) for i, line in enumerate(lines) for said in re.split(r"(?<=[.!?]) ", line)):
    # Below what the mail asks for stand its footers, which count only where they speak of the code or the link.
    what = (at <= asks or re.search(WORD + r"|\blink\b", said)) and OTHER.search(said) or (re.search(WORD, said) or CONFIRMS.search(said)) and MONEY.search(said)
    # Not where it is said of what else to do, as in If you did not ask, reset your password. A warning behind it changes nothing.
    if what and not re.search(r"\b(?:not|didn.t|wasn.t|never)\b", said[:what.end()], re.I):
      return None
  whole = f"{subject}\n" + "\n".join(lines)
  if theirs == own and re.search(WORD, whole):
    said = TOLD.search(whole)
    # Alone on a line, near where a code is spoken of, or else no postal code or year.
    alone = [(re.search(WORD, "\n".join(lines[max(0, i - 3):i + 2])) is None, re.fullmatch(r"\d{5}|(?:19|20)\d\d", line) is not None, line) for i, line in enumerate(lines) if CODE.match(line)]
    code = said[1] if said else next((line for far, place, line in sorted(alone, key=lambda a: a[0]) if not (far and place)), None)
    if not code and (titled := re.search(r"\b\d{6}\b|\b[A-Z0-9]{3}-[A-Z0-9]{3}\b", subject)):
      code = titled[0]
    if code:
      return {"code": code}
  parsed_links = []
  for href, said in parts.links:
    try:
      to = urlsplit(href)
    except ValueError:
      continue
    if to[2:] not in (("", "", ""), ("/", "", "")):  # a site's front page confirms nothing
      parsed_links.append((href, said, to))
  for href, said, to in parsed_links:
    # Many send every link by way of a service that counts it: only where the sender's address is the site's own.
    if (to.scheme == "https" or own in LOCAL) and (site(to.hostname) == own or theirs == own) and CONFIRMS.search(f"{said} {to.path if site(to.hostname) == own else ''}"):
      return {"link": href}
  for href, said, to in parsed_links:  # only where none says that it confirms
    if to.scheme == "https" and site(to.hostname) == own and BEGINS.search(said) and CONFIRMS.search(subject):
      return {"link": href}
  return None


class _Stay(urllib.request.HTTPRedirectHandler):
  def redirect_request(self, *_):
    return None


def _leads(link: str, own: str) -> str | None:
  """Where a link leads on the site itself, by way of a service that counts it. The site's own address is not opened."""
  for _ in range(6):
    to = urlsplit(link)
    if to.scheme != "https" and own not in LOCAL:
      return None
    if site(to.hostname) == own:
      return link
    try:
      urllib.request.build_opener(_Stay).open(link, timeout=10).close()
      return None
    except urllib.error.HTTPError as answer:
      if not answer.headers.get("Location"):
        return None
      link = urljoin(link, answer.headers["Location"])
    except OSError:
      return None
  return None


def wait(host: str, timeout: float = 120) -> dict:
  """The confirmation a site sent since the person's address was filled in there: {"code" or "link", "from", "subject"}."""
  if not math.isfinite(timeout) or timeout < 0:
    raise Usage("Give a finite, non-negative number of seconds for --timeout")
  asked = _kept("agent-email-waits").get(site(host))
  if not asked or time.time() - asked > LASTS:
    raise ComputerError(f"Nothing is expected from {site(host)}: the agent's browser has not filled in {account().get('address', 'the address')} there just now")
  box, until, other = _box(), time.monotonic() + timeout, False
  while True:
    lost = None
    for _, sender, subject, text in sorted(box.recent(site(host).split(".")[0], asked - 2), key=lambda m: m[0], reverse=True):
      found = confirmation(host, sender, subject, text())
      if found and "link" in found and not (found := {"link": _leads(found["link"], site(host))})["link"]:
        lost = sender
        continue
      if found:
        return {**found, "from": sender, "subject": subject}
      if site(sender.rpartition("@")[2]) == site(host):
        other = True
    if lost:
      raise ComputerError(f"The link in the mail from {lost} does not lead to {site(host)}, so it was not opened: ask the person to look")
    if (left := until - time.monotonic()) <= 0:
      raise ComputerError(f"No mail from {site(host)} with a code or a link to confirm came within {round(timeout)} s"
                          + (". It did send something else, which the person can look at" if other else ". It may be in the spam folder"))
    time.sleep(min(3, left))


def used(host: str) -> None:
  """A site's mail has done what it was waited for."""
  _keep("agent-email-waits", {h: at for h, at in _kept("agent-email-waits").items() if h != site(host)})


def _forget() -> None:
  """Leave no password of the mail that was looked in until now."""
  if (old := account()).get("host"):
    subprocess.run(["secret-tool", "clear", "application", "omarchy-agent-email", "user", old["address"], "host", old["host"]], capture_output=True)


def use(kind: str, address: str, name: str, host: str, port: int) -> None:
  """Let the agent look in the person's mail, once it was seen to work."""
  if kind == "hey":
    if not shutil.which("hey"):
      raise ComputerError("HEY needs its command: install it with omarchy pkg add hey-cli")
    status = subprocess.run(["hey", "auth", "status", "--json"], capture_output=True, text=True)
    if (status.returncode or not json.loads(status.stdout)["data"]["authenticated"]) and subprocess.run(["hey", "auth", "login"]).returncode:
      raise ComputerError("HEY was not connected")
    kept = {"kind": kind, "address": address, "name": name}
    next(iter(Hey().recent("omarchy", time.time())), None)
  else:
    known = SERVERS.get(kind)
    host, port = (known[0], port or known[1]) if known else (host, port or 993)
    if not host:
      raise Usage("imap takes --host too, such as imap.example.com")
    if not sys.stdin.isatty():
      raise ComputerError("The person types the password at a terminal: omarchy agent email use " + kind)
    kept = {"kind": kind, "address": address, "name": name, "host": host, "port": port}
    password = getpass.getpass(f'Password for {address} at {host}{f" ({known[2]})" if known else ""}: ').replace("\u00a0", " ").strip()
    if kind == "gmail":
      password = password.replace(" ", "")
    with Imap(kept, password)._open():
      pass
    if subprocess.run(["secret-tool", "store", f"--label=Mail of {address}, for your agent", "application", "omarchy-agent-email", "user", address, "host", host], input=password, text=True).returncode:
      raise ComputerError("The password could not be saved in the keyring")
  if (address, kept.get("host")) != (account().get("address"), account().get("host")):
    _forget()  # only now that the new one is kept
  if kept != account():
    _state("agent-email-waits").unlink(missing_ok=True)
  _keep("agent-email", kept)


def main() -> int:
  parser = argparse.ArgumentParser(prog="omarchy agent email")
  verbs = parser.add_subparsers(dest="verb", required=True)
  verbs.add_parser("status")
  to = verbs.add_parser("use")
  to.add_argument("kind", choices=[*KINDS, "none"])
  to.add_argument("--address", default="")
  to.add_argument("--name", default="")
  to.add_argument("--host", default="")
  to.add_argument("--port", type=int, default=0)
  waits = verbs.add_parser("wait")
  waits.add_argument("site")
  waits.add_argument("--timeout", type=float, default=120)
  for one in verbs.choices.values():
    one.add_argument("--json", action="store_true")
  a = parser.parse_args()
  try:
    if a.verb == "wait":
      r = wait(urlsplit(a.site).hostname or a.site, a.timeout)
      said = f'{"code" if "code" in r else "link"}: {r.get("code") or r["link"]}'
    else:
      if a.verb == "use" and a.kind == "none":
        _forget()
        _state("agent-email").unlink(missing_ok=True)
        _state("agent-email-waits").unlink(missing_ok=True)
      elif a.verb == "use":
        if "@" not in a.address:
          raise Usage("Give the address to sign up with: --address you@example.com")
        use(a.kind, a.address, a.name, a.host, a.port)
      r = account()
      said = f'signs up {"as " + r["name"] + " " if r["name"] else ""}with {r["address"]}, and looks for confirmations in {r["kind"]}' if r else "the agent has no mail to look in"
  except (ComputerError, OSError, subprocess.SubprocessError) as error:
    print(json.dumps({"error": str(error)}) if a.json else f"omarchy agent email: {error}", file=sys.stdout if a.json else sys.stderr)
    return 2 if isinstance(error, Usage) else 1
  print(json.dumps(r) if a.json else said)
  return 0


if __name__ == "__main__":
  sys.exit(main())
