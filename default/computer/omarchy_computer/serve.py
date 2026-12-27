"""Run many commands in one process: a JSON request per line in, a JSON answer per line out.

  {"id": 1, "verb": "press", "args": ["12", "--window", "0x5581"]}
  {"id": 1, "ok": true, "text": "pressed 12 ...", "result": {...}}

The interpreter, the accessibility bus and its event listener are set up once, so a command costs what it does and
not what it takes to start. Every command keeps the checks it has on the command line."""

import json
import os
import sys

from . import cli, desktop, hypr
from .accessibility_events import Settling
from .errors import ComputerError, Usage

VERBS = {"windows", "controls", "press", "read", "type", "key", "sequence", "click", "click-at", "move", "scroll", "drag",
         "screenshot", "launch"}
LONGEST_LINE = 1024 * 1024


class Runner:
  """The commands of one session, all on the person's screen or all on the agent's own desktop."""

  def __init__(self, foreground: bool = False):
    self.foreground = foreground
    self.known = None  # the windows a command has told of, or that were there at the start
    cli.STDIN = False
    desktop.KEEP = True
    Settling.QUIET = 0.03  # a window that opens later is reported with the next answer

  def run(self, verb, args) -> dict:
    """What cli.main prints, as a dict: ok with text and result, or an error with its code and details."""
    from . import text
    late = []
    try:
      if self.known is None:
        self._remember()
      verbs = VERBS | {"point"} if self.foreground else VERBS  # a note is on the person's screen
      if verb not in verbs:
        raise Usage(f"serve takes {', '.join(sorted(verbs))}")
      if not isinstance(args, list) or any(not isinstance(arg, str) for arg in args):
        raise Usage("args is a list of strings")
      # Read as the command reads it: what follows a launch's command is the app's own, a --foreground included.
      if not self.foreground and getattr(cli._parser(verb).parse_args(args), "foreground", False):
        raise Usage("Start serve with --foreground to work on the person's screen")
      late = self.opened()
      # Before the other arguments, since a launch passes on everything after its command.
      result, _ = cli.run(verb, ["--foreground", *args] if self.foreground else args)
      answer = {"ok": True, "text": text.render(verb, result), "result": result}
      self._remember(json.dumps(result, default=str))
      if late:
        answer["opened"] = late
      return answer
    except ComputerError as error:
      details = {key: value for key, value in error.details.items() if key != "absent"}
      return {"ok": False, "code": error.code, "error": str(error), "details": details, **({"opened": late} if late else {})}
    except SystemExit:  # argparse, for --help
      return {"ok": False, "code": 2, "error": "serve has no help: see omarchy agent computer --help", "details": {}}
    except Exception as error:  # one failed command does not end the session
      return {"ok": False, "code": 1, "error": f"{verb} failed: {type(error).__name__}: {error}", "details": {},
              **({"opened": late} if late else {})}

  def _addresses(self):
    try:
      return {c["address"]: c for c in hypr.clients()}
    except ComputerError:
      return None

  def _remember(self, told: str | None = None) -> None:
    """Every window there now is known, or with told only those already known or named in it: one that opened just
    after a report was made is still news."""
    now = self._addresses()
    if now is not None:
      self.known = {address for address in now if told is None or address in (self.known or ()) or address in told}

  def opened(self) -> list:
    """Windows that opened since the last answer, such as a dialog that came after its report."""
    now = self._addresses() if self.known is not None else None
    if not now:
      return []
    late = [{"address": address, "class": c.get("class", ""), "title": c.get("title", ""), "pid": c.get("pid")}
            for address, c in now.items() if address not in self.known]
    self.known |= {w["address"] for w in late}
    return late


def _requests(fd: int):
  """Lines from fd, serving accessibility events meanwhile so they never pile up between requests."""
  from gi.repository import GLib
  import gi
  gi.require_version("GLibUnix", "2.0")
  from gi.repository import GLibUnix

  context, ready = GLib.MainContext.default(), []

  def readable(*_):
    ready.append(True)
    return False

  pending, skipping = b"", False
  while True:
    ready.clear()
    source = GLibUnix.fd_add_full(GLib.PRIORITY_DEFAULT, fd, GLib.IOCondition.IN | GLib.IOCondition.HUP | GLib.IOCondition.ERR,
                                 readable)
    while not ready:
      context.iteration(True)
    if context.find_source_by_id(source) is not None:
      GLib.source_remove(source)
    block = os.read(fd, 65536)
    if not block:
      if not skipping and pending.strip():
        yield pending
      return
    *lines, pending = (pending + block).split(b"\n")
    for line in lines:
      if skipping:  # the end of a line that was too long
        skipping = False
      elif len(line) > LONGEST_LINE:
        yield b""
      elif line.strip():
        yield line
    if len(pending) > LONGEST_LINE:
      if not skipping:
        yield b""
      pending, skipping = b"", True


def run(foreground: bool) -> None:
  # The apps and tools commands start inherit standard input and output: keep both ends of the conversation from them.
  requests, answers = os.dup(0), os.dup(1)
  null = os.open(os.devnull, os.O_RDONLY)
  os.dup2(null, 0)
  os.close(null)
  os.dup2(2, 1)
  runner = Runner(foreground)

  def answer(message: dict) -> None:
    line = (json.dumps(message, separators=(",", ":")) + "\n").encode()
    while line:
      line = line[os.write(answers, line):]

  try:
    answer({"ready": True, "foreground": foreground})
    for line in _requests(requests):
      try:
        request = json.loads(line)
        if not isinstance(request, dict):
          raise ValueError
      except ValueError:
        answer({"id": None, "ok": False, "code": 2, "error": 'Send one JSON object per line of at most a megabyte, such as {"id":1,"verb":"windows"}',
                "details": {}})
        continue
      answer({"id": request.get("id"), **runner.run(request.get("verb"), request.get("args", []))})
  except BrokenPipeError:
    pass
  finally:
    sys.stdout.flush()
