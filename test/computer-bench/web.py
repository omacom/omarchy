#!/usr/bin/env python3
"""Benchmark `omarchy agent browser do` on web tasks, judged by what the site got and where the browser ended up.

  test/headless dbus-run-session -- python3 test/computer-bench/web.py --set work                 # the tasks' own solutions
  test/headless dbus-run-session -- python3 test/computer-bench/web.py --set work --local --rounds 3
  test/headless dbus-run-session -- python3 test/computer-bench/web.py --set held --local --quiet # says how many, not which

The tasks of web_work*.py are there to improve the tool with. Those of web_held.py only say whether that helped anywhere
else: read their count, never their traces, or they are no longer worth anything. Nothing is bought and no account is made on
a real site, and every approval is answered by the task."""

import argparse
import contextlib
import http.server
import importlib
import json
import os
import re
import statistics
import sys
import tempfile
import threading
import time
import urllib.parse
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent.parent / "default/computer")]


class Task:
  """goal is given to the model at start, a path of pages or an address of a real site.

  pages maps a path to its HTML, or to a function of Request that returns HTML or, for a redirect, a path that begins with /.
  Scripts on them may call send({...}), which adds to the request's state. judge(end) says whether it went right, with end.state,
  end.sent (every form posted: (path, fields), a field sent several times as a list), end.url, end.text, end.answer, end.done,
  end.asked and end.controls (each a dict with role, name, and maybe value and states). script is a solution, its steps one after
  another, with controls by name: press "Delete" #2 is the second of that name on the page, and wait 1 gives the page a second. approve answers an approval; None fails the task if one is asked for."""

  def __init__(self, name, goal, start, judge, script, pages=None, approve=None, kind=""):
    self.name, self.goal, self.start, self.judge, self.script = name, goal, start, judge, script
    self.pages, self.approve, self.kind = pages, approve, kind or ("local" if pages else "real")


class Request:
  def __init__(self, path, query, fields, state):
    self.path, self.query, self.fields, self.state = path, query, fields, state


class End:
  def __init__(self, **said):
    self.__dict__.update(said)


class Site(http.server.ThreadingHTTPServer):
  daemon_threads = True

  def __init__(self):
    super().__init__(("127.0.0.1", 0), Handler)
    self.pages, self.state, self.sent = {}, {}, []
    threading.Thread(target=self.serve_forever, daemon=True).start()

  def show(self, pages):
    self.pages, self.state, self.sent = pages or {}, {}, []


class Mailbox:
  def __init__(self, site):
    self.site = site

  def recent(self, _name, since):
    for at, sender, subject, text in self.site.state.get("mail", []):
      if since <= at <= time.time():
        yield at, sender, subject, lambda text=text: text


class Handler(http.server.BaseHTTPRequestHandler):
  protocol_version = "HTTP/1.1"

  def log_message(self, *_):
    pass

  def _answer(self, status, body=b"", **headers):
    self.send_response(status)
    for name, value in {"Content-Type": "text/html; charset=utf-8", "Content-Length": str(len(body)), "Cache-Control": "no-store", **headers}.items():
      self.send_header(name, value)
    self.end_headers()
    self.wfile.write(body)

  def _page(self, fields=None):
    at = urllib.parse.urlsplit(self.path)
    page = self.server.pages.get(at.path)
    if page is None:
      return self._answer(404, b"<title>Not found</title><h1>Not found</h1>")
    if callable(page):
      page = page(Request(at.path, dict(urllib.parse.parse_qsl(at.query, keep_blank_values=True)), fields, self.server.state))
    if page.startswith("/"):
      return self._answer(303, Location=page)
    head = ('<!doctype html><meta charset=utf-8><meta name=viewport content="width=device-width"><style>body{font:16px sans-serif;margin:24px}</style>'
            '<script>const send = o => fetch("/__state", {method: "POST", body: JSON.stringify(o), keepalive: true})</script>')
    self._answer(200, (head + page).encode())

  def do_GET(self):
    self._page()

  def do_POST(self):
    body = self.rfile.read(int(self.headers.get("Content-Length") or 0)).decode()
    if self.path == "/__state":
      self.server.state.update(json.loads(body))
      return self._answer(204)
    fields = {name: said if len(said) > 1 else said[0] for name, said in urllib.parse.parse_qs(body, keep_blank_values=True).items()}
    self.server.sent.append((urllib.parse.urlsplit(self.path).path, fields))
    self._page(fields)


class Scripted:
  """A model that knows the solution, and writes a step at a time as what it would write next may not be there yet."""

  def __init__(self, script):
    self.script, self.turn, self.cut, self.first_ms, self.think = [line for reply in script for line in reply.split("\n")], -1, False, 0, False

  def stream(self, _messages):
    self.turn += 1
    step = self.script[self.turn] if self.turn < len(self.script) else "done: finished"
    if type(step) is not str:  # one that looks its control up by itself
      yield step
    elif pause := re.fullmatch(r"wait ([\d.]+)", step):
      time.sleep(float(pause[1]))
      yield from self.stream(_messages)
    elif nth := re.fullmatch(r'(\w+) ("(?:[^"\\]|\\.)*") #(\d+)(.*)', step):
      name = json.loads(nth[2])
      found = [c["n"] for c in self.browser.run("controls", ["--all", "--limit", "5000"])[0]["controls"] if c["name"] == name]
      self.pilot._fresh(0)  # so that it knows those that came since
      self.pilot._take(self.pilot.unlisted)
      found = found or [n for n, e in self.pilot.entries.items() if e["name"] == name]  # told only once it was asked for
      yield f"{nth[1]} {found[int(nth[3]) - 1] if len(found) >= int(nth[3]) else 0} {nth[2]}{nth[4]}"
    else:
      yield step

  def close(self):
    pass


def leftover(browser) -> bool:
  """Put away a dialog that the task before left open. Whether there was one."""
  try:
    browser.run("dialog", ["dismiss"])
    return True
  except Exception:
    return False


def attempt(task, model, site) -> dict:
  from omarchy_computer import browser, commitment, mail, webpilot
  # A page puts in its state's mail what its site would send: (when, sender, subject, HTML).
  mail._box = lambda: Mailbox(site)
  mail._keep("agent-email", {"kind": "imap", "address": "ida@example.com", "name": "Ida Holm"} if task.kind == "signup" else {})
  asked, log = [], []
  webpilot.PERSON_WAIT = 5  # nobody is there to answer a site's check, and the task is then lost
  commitment._confirm = lambda label, *_, **__: asked.append(label) or bool(task.approve)
  here = f"http://127.0.0.1:{site.server_port}"
  start = task.start if task.start.startswith("http") else here + task.start
  pilot = webpilot.WebPilot(model, task.goal, 40, say=log.append)
  model.pilot, model.browser = pilot, browser
  for _ in range(10):
    leftover(browser)
    with contextlib.suppress(Exception):  # another dialog, meanwhile
      # The site's address is the same every time, so what a page kept in the browser before is thrown away.
      site.show({"/": "<script>sessionStorage.clear(); localStorage.clear()</script>"})
      browser.run("open", [here])
      browser.run("open", ["about:blank"])
      break
    time.sleep(0.2)
  site.show(task.pages)
  if task.kind == "signup":
    site.state["port"] = site.server_port
  began = time.monotonic()
  try:
    pilot.begin(start)
    result = pilot.run()
  except Exception as error:  # whatever it is, the task did not go right
    result = {"done": False, "answer": f"error: {type(error).__name__}: {error}"}
  seconds = time.monotonic() - began
  try:
    for wait in (0.05, 1.5):  # what a script sends last, or a page still has to fetch
      time.sleep(wait)
      leftover(browser)
      page = browser.run("read", ["--limit", "50000"])[0]
      end = End(state=dict(site.state), sent=list(site.sent), url=page["url"], text=page["text"], answer=result["answer"], done=result["done"], asked=asked,
                controls=browser.run("controls", ["--all", "--limit", "5000"])[0]["controls"])
      try:
        right = bool(task.judge(end)) and (task.approve is not None or not asked)
      except Exception:  # what it looks for may not have been sent yet
        if wait > 1:
          raise
        right = False
      if right:
        break
    where = f'{page["url"]} {page["text"][:300]!r} state {site.state} sent {site.sent[-3:]}'
  except Exception as error:
    right, where = False, f"{type(error).__name__}: {error}"
  return {"task": task.name, "kind": task.kind, "right": right, "seconds": round(seconds, 2), "answer": result["answer"], "steps": pilot.steps,
          "log": log, "where": where, "told": [m["content"] for m in pilot.messages[1:]]}


def main() -> int:
  parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  parser.add_argument("--set", choices=["work", "held"], default="work")
  parser.add_argument("--url", help="an OpenAI-compatible address ending in /v1; without it each task's own solution is run")
  parser.add_argument("--local", action="store_true", help="use the text model omarchy models has running on this machine")
  parser.add_argument("--model")
  parser.add_argument("--kind", choices=["local", "real", "signup"])
  parser.add_argument("--rounds", type=int, default=1)
  parser.add_argument("--only", help="comma-separated task names")
  parser.add_argument("--part", default="1/1", help="such as 2/3: the second third of the tasks")
  parser.add_argument("--out", help="add every attempt to this file, one JSON object a line")
  parser.add_argument("--quiet", action="store_true", help="only say how many went right")
  parser.add_argument("--verbose", action="store_true", help="say what was done in those that went wrong")
  a = parser.parse_args()
  if os.environ.get("OMARCHY_TEST_HEADLESS_ACTIVE") != "1":
    parser.error("run it through test/headless, so nothing opens on the desktop in use")
  tasks = [task for file in sorted(HERE.glob(f"web_{a.set}*.py")) for task in importlib.import_module(file.stem).TASKS]
  part, parts = map(int, a.part.split("/"))
  tasks = [t for t in tasks if (not a.only or t.name in a.only.split(",")) and (not a.kind or t.kind.split("-")[0] == a.kind)][part - 1::parts]
  from omarchy_computer import browser
  from omarchy_computer.pilot import find_model
  site, attempts = Site(), []
  with tempfile.TemporaryDirectory() as home:
    find = (lambda: find_model(a.url, a.model)) if a.url or a.local else None
    key = find and find()  # read while the person's own settings are in reach
    os.environ.update(HOME=home, XDG_STATE_HOME=f"{home}/state", XDG_CONFIG_HOME=f"{home}/config", XDG_DATA_HOME=f"{home}/data", XDG_CACHE_HOME=f"{home}/cache")
    try:
      browser.run("open", ["about:blank"])
      for _ in range(a.rounds):
        for task in tasks:
          done = attempt(task, key or Scripted(task.script), site)
          attempts.append(done)
          if a.out:
            with open(a.out, "a") as out:
              out.write(json.dumps(done, ensure_ascii=False) + "\n")
          if not a.quiet:
            print(f'{"ok  " if done["right"] else "FAIL"} {done["task"]:<18} {done["seconds"]:6.1f}s {len(done["steps"]):3} steps  {done["answer"][:110]}', flush=True)
            if a.verbose and not done["right"]:
              print("     " + "\n     ".join([*done["log"], done["where"]]), flush=True)
    finally:
      browser.run("quit", [])
  for kind in dict.fromkeys(d["kind"] for d in attempts):
    mine = [d for d in attempts if d["kind"] == kind]
    print(f'{kind}: {sum(d["right"] for d in mine)}/{len(mine)} right, median {statistics.median(d["seconds"] for d in mine):.1f}s')
  return 0 if all(d["right"] for d in attempts) else 1


if __name__ == "__main__":
  sys.exit(main())
