"""Have the computer do what the person asked for, while Omi goes on listening."""

from __future__ import annotations

from collections import deque
import json
import os
import re
import subprocess
import tempfile
import threading
from typing import Callable

REQUEST = re.compile(r"^(?:please\s+)?(?:use|drive)\s+(?:the|my|your)\s*(?:computer|desktop|screen)\b", re.I)

TASK_TOOLS = [
  {
    "type": "function",
    "function": {
      "name": "do_task",
      "description": (
        "Get something done for the person in an app or on the web, step by step, while you go on talking with them: find, compare, "
        "book, order, sign up, fill in, change or save something, or show them where something is in an app they have open. "
        "Use it whenever they want something done rather than explained, unless open_app or dictate_text alone does it. "
        "A name that ends in .com or the like, also where it was heard as chores, com, is a website for this, never an app to open or look for. "
        "The result is told to them when it is there."
      ),
      "parameters": {
        "type": "object",
        "properties": {
          "goal": {"type": "string", "description": "What they want in the end, not the first click towards it, whole in itself: every name, number, date and limit the person gave, and nothing they did not say"},
          "where": {
            "type": "string", "enum": ["window", "app", "site", "web", "there"],
            "description": "window: what they have in front of them, as in this window, this app, this inbox or the one I have open. app: one they call by its name. site: a website they name, such as example.com. web: anywhere on the web. there: where the task before this was done, when this is about the same thing",
          },
          "name": {"type": "string", "description": "For app or site, its name or address, as they said it. Where the goal takes several, all of them with commas between, and web among them for the web: notes, web"},
        },
        "required": ["goal", "where"],
      },
    },
  },
  {
    "type": "function",
    "function": {
      "name": "steer_task",
      "description": "Pass on what the person says about the task that is running, waiting for an answer or just done: an answer, a correction, or what to do next with it.",
      "parameters": {
        "type": "object",
        "properties": {"words": {"type": "string", "description": "What they said, whole in itself"}},
        "required": ["words"],
      },
    },
  },
  {
    "type": "function",
    "function": {
      "name": "stop_task",
      "description": "End the task that is running, when the person wants it no more. For a change to it, use steer_task.",
      "parameters": {"type": "object", "properties": {}},
    },
  },
  {
    "type": "function",
    "function": {
      "name": "answer",
      "description": (
        "Say something back, when they ask or tell you something and want nothing done: a question you can answer yourself, how something is done, "
        "a greeting, thanks. What to say comes after."
      ),
      "parameters": {"type": "object", "properties": {}},
    },
  },
]
SAY_IT = "Say it now."  # what comes of calling answer


def request(text: str) -> re.Match | None:
  return REQUEST.match(text.strip())


def answered() -> list[dict]:
  """The call to answer and what came of it, after which the model speaks."""
  return [{"role": "assistant", "content": None, "tool_calls": [{"id": "call_0", "type": "function", "function": {"name": "answer", "arguments": "{}"}}]},
          {"role": "tool", "tool_call_id": "call_0", "content": SAY_IT}]


class Worker:
  """The one task Omi has going. `omarchy agent computer|browser do --talk` works on it, and takes in what the person says next."""

  def __init__(self, find_app: Callable[[str], tuple[str, str] | None]):
    self.find_app = find_app
    self.model = {}  # the environment that has `do` ask the model that Omi talks with
    # on_news(kind, text): "start", "step" with what it is about as it goes, "approve" where the person has to look, "end" with the answer, or "stop".
    self.on_news: Callable[[str, str], None] = lambda kind, text: None
    self.goal = self.where = self.answer = ""
    self.window = ""  # the address of the one in front when they asked
    self._early: list[str] = []  # what they said before the task could hear it
    self.past: deque[tuple[str, str]] = deque(maxlen=3)
    self.state = ""  # "", "working", "waiting" for the person, or "done"
    self.steps: deque[str] = deque(maxlen=4)
    self._lock = threading.Lock()
    self._proc: subprocess.Popen | None = None
    self._run = 0
    self._listings = tempfile.TemporaryDirectory(prefix="omarchy-voice-controls-", dir=os.environ.get("XDG_RUNTIME_DIR"))

  @property
  def busy(self) -> bool:
    return self.state in ("working", "waiting")

  def tasks(self) -> list[tuple[str, str]]:
    """What they asked for, and what it came to."""
    return [*self.past, *([(self.goal, self.answer)] if self.state == "done" else [])]

  def about(self) -> str:
    """What the model is told of the task along with what the person says."""
    past = "".join(f"[Before that they asked: \"{goal}\" It came to: \"{answer}\"]\n" for goal, answer in self.past)
    if not self.state:
      return past
    said = {"working": "You are at this for them", "waiting": "You asked them something about this, and wait for the answer", "done": "You just did this for them"}[self.state]
    if self.state != "working":
      steps = f" You told them: \"{self.answer}\""
    else:
      steps = f" So far: {'; '.join(self.steps)}." if self.steps else ""
    return (f"{past}[{said}: \"{self.goal}\"{steps} If what they say now is about it, call steer_task with it, which alone changes anything. "
            "If they only ask how it goes, tell them from this.]")

  def start(self, goal: str, where: str) -> None:
    self.past = deque(self.tasks(), maxlen=3)
    self.stop()
    with self._lock:
      self._run += 1
      run = self._run
      self.goal, self.where, self.state = goal, where, "working"
      self.steps.clear()
      self._early.clear()
    self.on_news("start", "")
    threading.Thread(target=self._work, args=(run, goal, where), daemon=True).start()

  def tell(self, words: str) -> bool:
    words = " ".join(words.split())
    with self._lock:
      if self._proc is None and self.state == "working":  # its app is still starting
        self._early.append(words)
      elif self._proc is None or self._proc.poll() is not None:
        return False
      else:
        try:
          self._proc.stdin.write(words + "\n")
          self._proc.stdin.flush()
        except OSError:
          return False
      self.goal, self.state = f"{self.goal} {words}", "working"
      return True

  def stop(self) -> None:
    with self._lock:
      self._run += 1
      proc, self._proc, self.state = self._proc, None, ""
    if proc is not None:
      proc.terminate()
      self.on_news("stop", "")

  def _popen(self, *args: str) -> subprocess.Popen:
    return subprocess.Popen(["omarchy", "agent", *args], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                            env={**os.environ, **self.model, "OMARCHY_COMPUTER_LISTINGS": self._listings.name})

  def _windows(self, run: int, apps: list[str]) -> tuple[list[str], str]:
    """The windows of these apps, and the flag for where they are: the person's, or else Omi's own. What is not open is started. Those that are no app are left out."""
    for flag in ("--foreground", "--own"):
      listed = self._popen("computer", "windows", "--json", flag)
      out, _ = listed.communicate(timeout=20)
      windows = json.loads(out)["windows"] if listed.returncode == 0 else []
      open_now = {app: address for app in apps if (address := self._open(app, windows))}
      if open_now:
        break
    flag = "--foreground" if flag == "--foreground" else ""
    for app in apps:
      if app in open_now or not (found := self.find_app(app)):
        continue
      if run != self._run:
        raise RuntimeError("Stopped")
      launched = self._popen("computer", "launch", "--json", *filter(None, [flag]), "--app-id", found[1])
      out, errors = launched.communicate(timeout=30)
      window = json.loads(out).get("window") if launched.returncode == 0 else None
      if not window:
        raise RuntimeError(errors.strip() or f"{found[0]} opened no window.")
      open_now[app] = window["address"]
    return [open_now[app] for app in apps if app in open_now], flag

  def _open(self, app: str, windows: list[dict]) -> str:
    if app == "window":
      return next((window["address"] for window in windows if window["address"] == self.window), "")
    found = self.find_app(app)
    names = {name.casefold().removesuffix(".desktop") for name in (app, *(found or ()))}
    # An app is known by its class: anyone can put its name in a title, such as that of a web page.
    of = "class" if found else "title"
    return next((window["address"] for window in windows if any(re.search(rf"(?<![^\W_]){re.escape(name)}(?![^\W_])", window[of].casefold()) for name in names)), "")

  def _work(self, run: int, goal: str, where: str) -> None:
    failed = ""
    try:
      places = [place.strip() for place in where.split(",") if place.strip()]
      sites = [place for place in places if place == "web" or re.fullmatch(r"https?://\S+|\S+\.\w{2,}\S*", place)]
      apps = [place for place in places if place not in sites]
      windows, flag = self._windows(run, apps) if apps and apps != ["window"] else ([], "")
      if named := [site for site in sites if site != "web" and site not in goal and (apps or len(sites) > 1)]:
        goal += f" (on {', '.join(named)})"
      if windows or apps == ["window"]:
        command = ["computer", "do", goal, "--talk"]
        command += ["--window", windows[0], *filter(None, [flag])] if windows else ["--foreground", *(["--window", self.window] if self.window else [])]  # with none open, it says so itself
        command += ["--also", ",".join(windows[1:])] if windows[1:] else []
        command += ["--web"] if sites else []
      else:
        if apps := [app for app in apps if app != "window"]:  # what is no app may be a site
          goal += f" (on the website {', '.join(apps)})"
        command = ["browser", "do", goal, "--talk", f"--start={sites[0] if sites and sites[0] != 'web' else 'about:blank'}"]
      with self._lock:
        if run != self._run:
          return
        self._proc = proc = self._popen(*command)
        for words in self._early:
          proc.stdin.write(words + "\n")
        proc.stdin.flush()
      for line in proc.stdout:
        self._news(run, json.loads(line))
      failed = "" if proc.wait() == 0 else proc.stderr.read().strip()
    except (OSError, ValueError, RuntimeError, subprocess.TimeoutExpired) as error:
      failed = str(error)
    with self._lock:
      if run != self._run:
        return
      self._proc = None
      failed = failed if self.state == "working" else ""  # what ended after its answer was only no longer waited for
      self.state = ""
      if failed:
        self.on_news("end", failed)

  def _news(self, run: int, news: dict) -> None:
    with self._lock:
      if run != self._run:
        return
      if step := re.sub(r"^(\w+) \d+ ", r"\1 ", news.get("step", "")):  # the number says nothing to a person
        self.steps.append(step)
      if end := news.get("end"):
        self.state, self.answer = "done" if end["done"] else "waiting", end["answer"]
      if step:
        # What a person sees of it, in any language, is what it is about: Country: Norway.
        if about := re.findall(r'"((?:[^"\\]|\\.)*)"', step):
          self.on_news("step", ": ".join(about[:2]))
      elif end:
        self.on_news("end", end["answer"])
      elif "approval" in news.get("note", ""):
        self.on_news("approve", "")
