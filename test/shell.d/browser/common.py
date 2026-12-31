"""What the parts of the live browser test share: who answers for the person, and the pages more than one of them opens."""

import base64, contextlib, http.server, json, os, pathlib, subprocess, sys, threading, time
from unittest.mock import Mock
sys.path.insert(0, os.path.join(os.environ["ROOT"], "test/lib"))
import agent_browser
from agent_browser import ComputerError, NotFound, WebPilot, dialog, hook, js, run, told as command

def confirming(answer=True):
  """The person's answer to an approval, or a function that gives it, and what they were shown."""
  shown = Mock(side_effect=answer if callable(answer) else lambda *_, **__: answer)
  asked = lambda said: bool(shown(said["label"], said["loss"], purchase=said.get("order"), wallet=said.get("wallet")))
  @contextlib.contextmanager
  def answering():
    with hook("confirm", asked):
      yield shown
  return answering()

@contextlib.contextmanager
def person(does=lambda *_: None, wait=20):
  """The person when a site wants one, for so many seconds."""
  told, dismissed = Mock(side_effect=does), Mock()
  agent_browser.ask("wait", most=wait)
  with hook("person", lambda *said: told(*said) and None), hook("dismissed", lambda: dismissed() and None):
    yield told
  assert dismissed.call_count == told.call_count

@contextlib.contextmanager
def tools_first():
  """The programs of the test before the machine's own."""
  agent_browser.ask("path", f"{tools}:{os.environ['PATH']}")
  try:
    yield
  finally:
    agent_browser.ask("path", os.environ["PATH"])

SLOWER = int(os.environ["SPEED_PERCENT"]) / 100
def until(ready):
  """Wait for what a page does a moment after it opened, however slow the machine."""
  deadline = time.monotonic() + 5 * SLOWER
  while not (is_ := ready()) and time.monotonic() < deadline: time.sleep(0.05)
  return is_

def html(text):
  run("open", "data:text/html;base64," + base64.b64encode(text.encode()).decode())
def told(page):
  html(page)
  seen = WebPilot("x")
  seen.begin()
  return seen, seen.messages[1]["content"]
def answer(script="", yes=True):
  def person(*_, **__):
    script and js(script)
    return yes
  return confirming(person)
tools = pathlib.Path(os.environ["XDG_STATE_HOME"]) / "tools"
tools.mkdir()

ORDER = """<title>Review</title><table><tr><td>Items:<td>$39.98<tr><td>Total before tax:<td>$43.98<tr><td>Order total:<td id=sum>$48.38</table>
<p id=left>Order within 2 hrs 13 mins</p><p id=said></p><button onclick="document.getElementById('said').innerText='Placed'">Place your order</button>"""
CARD = {"number": "4242424242424242", "month": "04", "year": "39", "code": "737", "name": "Ida Holm"}
paid = []
class Shop(http.server.BaseHTTPRequestHandler):
  def log_message(self, *_): pass
  def do_GET(self):
    port = self.server.server_port
    fields = """<input autocomplete=cc-number oninput="this.value=this.value.replace(/\\D/g,'').replace(/(.{4})(?=.)/g,'$1 ')"><input autocomplete=cc-exp placeholder="MM / YY"
<input autocomplete=cc-csc aria-label=CVC>""".replace('"MM / YY"\n', '"MM / YY">\n')
    tell = """<script>oninput = () => { const v = [...document.querySelectorAll('input')].map(i => i.value); (parent === window ? window : parent).postMessage(v, '*') }</script>"""
    pay = """<p>Order total: $48.38</p><button id=pay disabled onclick="fetch('/paid?' + encodeURIComponent(JSON.stringify(got))).then(() => document.title = 'Paid')">Pay now</button>
<script>let got = []; onmessage = e => { got = e.data; document.getElementById('pay').disabled = !got.every(Boolean) }</script>"""
    if self.path.startswith("/paid"):
      from urllib.parse import unquote
      paid.append(json.loads(unquote(self.path.split("?", 1)[1])))
    body = {"/own": "<title>Shop</title>" + fields + tell + pay, "/frame": fields + tell,
            "/shop": f"<title>Shop</title><iframe src='http://localhost:{port}/frame'></iframe>" + pay,
            "/srcdoc": "<title>S</title><iframe srcdoc='<input autocomplete=cc-number>'></iframe>" + pay,
            "/picky": "<title>Picky</title>" + fields.replace('placeholder="MM / YY"', "oninput=\"this.value=''\"") + "<input autocomplete=cc-name value=Ann>" + tell + pay,
            "/whole": "<title>Whole</title><form onsubmit='return false'>" + fields.replace("autocomplete=cc-exp", "autocomplete=cc-name") + "<select autocomplete=cc-exp-month><option>Month<option>03<option>04</select><select autocomplete=cc-exp-year><option>Year<option>2039</select>" + tell + pay + "</form>",
            "/blocked": "<title>Blocked</title><form onsubmit='return false'><p>Order total: $48.38</p>" + fields + "<input aria-label=Street required><button>Pay now</button></form>",
            "/two": "<title>Two</title>" + fields + f"<iframe src='http://localhost:{port}/frame'></iframe>" + pay}.get(self.path, "")
    self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(("<!doctype html>" + body).encode())
shop = http.server.ThreadingHTTPServer(("0.0.0.0", 0), Shop)
threading.Thread(target=shop.serve_forever, daemon=True).start()
pay = ("press", "Pay now", "--confirm", "--about", "2 packs of batteries")
at = f"127.0.0.1:{shop.server_port}"
SORTS = "<ul style='width:200px'>" + "".join(f"<li style='height:%dpx'><i class=handle>::</i> {n}</li>" for n in ("One", "Two", "Three", "Four")) + """</ul><script>let d
  onmousedown = e => { d = e.target.closest('.handle')?.parentElement }; onmouseup = () => { d = null }
  onmousemove = e => { const t = document.elementFromPoint(e.clientX, e.clientY)?.closest('li'), l = [...document.querySelectorAll('li')]; if (d && t && t != d) l.indexOf(t) > l.indexOf(d) ? t.after(d) : t.before(d) }</script>"""
MOVES = """<script>let d, x, y; const own = q => e => { d = e.target.closest(q); x = e.clientX; y = e.clientY; e.preventDefault() }, under = (e, q) => { if (d) d.style.pointerEvents = 'none'; const u = document.elementFromPoint(e.clientX, e.clientY)?.closest(q); if (d) d.style.pointerEvents = ''; return u }
"""
