"""The agent's browser and desktop commands for tests, through the test program of cmd/omarchy-computer (see bridge_test.go there). A person, their
card and their mail are what a test puts in their place with hook(name, answer)."""

import contextlib
import functools
import itertools
import json
import os
import pathlib
import queue
import subprocess
import threading


class ComputerError(Exception):
  def __init__(self, message, code=1, **details):
    super().__init__(message)
    self.code, self.details = code, details


class NotFound(ComputerError):
  pass


class Usage(ComputerError):
  pass


class Declined(ComputerError):
  pass


class Repeated(ComputerError):
  pass


@functools.cache
def program():
  """The test program: the one a shell test built, or one built now."""
  if "OMARCHY_COMPUTER_TEST" in os.environ:
    return os.environ["OMARCHY_COMPUTER_TEST"]
  source = pathlib.Path(__file__).resolve().parents[2] / "cmd/omarchy-computer"
  built = source / "build/omarchy-computer.test"
  built.parent.mkdir(exist_ok=True)
  made = built.with_suffix(f".{os.getpid()}")  # others may be running the one before
  subprocess.run(["go", "test", "-c", "-o", made, "."], cwd=source, check=True)
  made.replace(built)
  return built


class Bridge:
  """The one test program. Several threads may ask it at once, and what answers for a person may ask it too."""

  def __init__(self):
    self.program = subprocess.Popen([program()], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True,
                                    env={**os.environ, "OMARCHY_TEST_BRIDGE": "1"})
    self.numbers, self.writing, self.waiting, self.wrong = itertools.count(1), threading.Lock(), {}, []
    threading.Thread(target=self._read, daemon=True).start()
    self.ask("hooks", hooks=["confirm", "card", "wallet", "mail", "person"])

  def _write(self, what):
    with self.writing:
      self.program.stdin.write(json.dumps(what) + "\n")
      self.program.stdin.flush()

  def _read(self):
    for line in self.program.stdout:
      got = json.loads(line)
      if "ask" in got:
        threading.Thread(target=self._answer, args=(got,), daemon=True).start()
      else:
        self.waiting[got["id"]].put(got)
    for waiting in self.waiting.values():
      waiting.put(None)

  def _answer(self, asked):
    answer = None
    try:
      answer = HOOKS[asked["ask"]](*(asked["args"] or []))
    except BaseException as error:  # for the test itself, which waits for what asked this
      self.wrong.append(error)
    self._write({"op": "answer", "id": asked["id"], "answer": answer})

  def ask(self, op, **more):
    mine = next(self.numbers)
    self.waiting[mine] = queue.SimpleQueue()
    self._write({"op": op, "id": mine, **more})
    try:
      got = self.waiting[mine].get(timeout=600 if op in ("go", "computer") else 60)
    except queue.Empty:
      raise RuntimeError(f"the agent's browser is stuck in {op} {more}") from None
    del self.waiting[mine]
    if self.wrong:
      raise self.wrong.pop()
    if got is None:
      raise RuntimeError("the agent's browser ended")
    if "error" in got:
      kind = Declined if got["declined"] else Repeated if got["repeated"] else {2: Usage, 3: NotFound}.get(got["code"], ComputerError)
      raise kind(got["error"], got["code"], **(got["details"] or {}))
    return got["result"]


@functools.cache
def bridge() -> Bridge:
  return Bridge()


@contextlib.contextmanager
def hook(name, answer):
  """Have a test answer for: confirm, given what the person is shown; card; wallet; mail, given a site's name and since when;
  person, given a request's title, text and button, and dismissed once that is over; waited, for the mail that a site sent, and
  used once it was; address, given one that is to be opened."""
  bridge().ask("hooks", hooks=[name])
  before, HOOKS[name] = HOOKS[name], answer
  try:
    yield
  finally:
    HOOKS[name] = before


def _nobody(*said):
  raise AssertionError(f"nobody was to be asked: {said}")


HOOKS = {"confirm": _nobody, "card": lambda: None, "wallet": lambda: "", "mail": lambda *_: [], "person": _nobody, "dismissed": lambda: None,
         "waited": _nobody, "used": lambda _host: None, "address": lambda said: said}


def told(verb, *args):
  """What a command came to, and how it says so."""
  got = bridge().ask("run", args=[verb, *args])
  if got.get("answered"):
    got["result"]["dialog"] = got["answered"]
  return got["result"], got["text"]


def run(verb, *args):
  return told(verb, *args)[0]


def computer(verb, *args):
  """What a command of omarchy agent computer came to."""
  return bridge().ask("computer", args=[verb, *args])["result"]


def ask(op, text="", args=(), most=0):
  return bridge().ask(op, text=text, args=list(args), most=most)


def js(*expressions):
  """What the last of these comes to on the page, also while a command waits for the person."""
  return bridge().ask("js", args=list(expressions))


def dialog():
  return bridge().ask("asking")


def parse(line):
  return bridge().ask("parse", text=line)


class WebPilot:
  def __init__(self, goal, most=60, url="", model="", key=""):
    self.of = bridge()
    self.id = self.of.ask("pilot", goal=goal, most=most, url=url, args=[model, key])

  def begin(self, start=""):
    self.of.ask("begin", pilot=self.id, start=start)

  def do(self, line):
    return tuple(self.of.ask("step", pilot=self.id, text=line))

  def run(self):
    """All of it, with the model at url."""
    return self.of.ask("go", pilot=self.id)

  def look(self, title=""):
    return self.of.ask("listing", pilot=self.id, text=title)

  def instead(self, question):
    return self.of.ask("instead", pilot=self.id, text=question)

  def catch_up(self):
    self.of.ask("caught-up", pilot=self.id)

  def state(self):
    return self.of.ask("state", pilot=self.id)

  def __getattr__(self, name):
    return self.state()[name]
