from common import *

# A check box or radio button kept invisible under a label drawn for it is listed and pressed by that label.
html("""<title>Plans</title><style>input{position:absolute;opacity:0}label{display:block;padding:9px}</style>
<input type=radio name=p id=a><label for=a>Free</label><input type=radio name=p id=b checked><label for=b>Pro</label>""")
run("press", "Free")
assert {c["name"]: "checked" in c.get("states", []) for c in run("controls")["controls"]} == {"Free": True, "Pro": False}

# A page that says it is busy is waited for, however long it stands still first.
html("""<title>Steps</title><button onclick="document.documentElement.setAttribute('aria-busy', 'true');
setTimeout(() => { document.body.innerHTML = '<input aria-label=Name>'; document.documentElement.removeAttribute('aria-busy') }, 900)">Start</button>""")
assert [c["name"] for c in run("press", "Start")["changes"]["new"]] == ["Name"]

# An order is approved with the page's own total beside what the agent says it buys, and only as it stood then.
html(ORDER)
for args, words in ((["--confirm"], "--about"), ([], "needs your confirmation")):
  with answer() as approve:
    try:
      run("press", "Place your order", *args)
      raise AssertionError("an order must not go through without saying what is bought")
    except ComputerError as error:
      assert words in str(error) and error.details["purchase"] and not approve.called, error
buy = ("press", "Place your order", "--confirm", "--about", "2 packs of batteries")
for script, yes, words in (("", False, "did not confirm"), ("document.getElementById('sum').innerText = '$84.38'", True, "changed")):
  with answer(script, yes) as approve:
    try:
      run(*buy)
      raise AssertionError("a declined or changed order must not go through")
    except ComputerError as error:
      assert words in str(error), error
  assert approve.call_args.kwargs["purchase"] == {"site": "", "shop": "", "total": "Order total: $48.38", "about": "2 packs of batteries"}, approve.call_args
  assert "Placed" not in run("read")["text"]
with answer("document.getElementById('left').innerText = 'Order within 2 hrs 9 mins'"):
  run(*buy)
assert "Placed" in run("read")["text"]
# Something swapped at the same price is another order, and so is another time of day, or terms that nobody was shown.
html(ORDER.replace("<table>", "<p id=item>Batteries AA</p><p id=when>Departure 10:30</p><p>Ship to</p><p id=ship>1 Elm St</p><p>Bill to</p><p id=bill>2 Oak St</p><table>"))
for script in ("document.getElementById('item').innerText = 'Batteries AAA'", "document.getElementById('when').innerText = 'Departure 18:45'",
               "document.getElementById('ship').innerText = '2 Oak St', document.getElementById('bill').innerText = '1 Elm St'",
               "document.getElementById('when').insertAdjacentHTML('afterend', '<p>Renews at $30/month</p>')",
               "document.getElementById('when').insertAdjacentHTML('afterend', '<p>Billed\\u200d monthly\\u200d</p>')"):
  with answer(script):
    try:
      run(*buy)
      raise AssertionError("another order must not go through on this one's approval")
    except ComputerError as error:
      assert "changed" in str(error), error
# Enter where it would order is the button's press, and wants the same said of the order.
html(ORDER.replace("<button", "<form onsubmit='return false'><input aria-label=Coupon><button").replace("</button>", "</button></form>"))
run("press", "Coupon")
for confirm in ([], ["--confirm"]):
  with answer() as approve:
    try:
      run("key", "Enter", *confirm)
      raise AssertionError("an order went through by Enter")
    except ComputerError as error:
      assert error.details.get("purchase") and not approve.called, error
# An OK is shown to the person with what it answers.
html("<div role=dialog><p>Permanently delete account A?</p><button>OK</button></div>")
with answer() as approve:
  run("press", "OK", "--confirm")
assert approve.call_args.args[0] == "Permanently delete account A? OK", approve.call_args
# Nor is it pressed where what it answers cannot be read.
html("<form role=dialog onsubmit='return false'><p>Permanently delete account A?</p><input name=elements><button onclick=\"document.title = 'Gone'\">OK</button></form>")
try:
  run("press", "OK")
  raise AssertionError("an OK was pressed that nobody knows the question of")
except ComputerError:
  assert run("read")["title"] != "Gone"
# What is chosen on the page is not deleted by a key without asking, and letters in a field are.
html("<title>Files</title><ul onkeydown=\"document.title = 'Gone'\"><li tabindex=0 id=f role=option aria-label=Taxes>Taxes</ul><input aria-label=Name value=ab>")
run("press", "Taxes")
try:
  run("key", "Delete")
  raise AssertionError("a file was deleted without asking")
except ComputerError as error:
  assert error.details.get("confirmation_required") and run("read")["title"] == "Files", error
run("press", "Name")
run("key", "Backspace")
for page, total in (("<p>Amount due today: $10</p><p>Total: $1,000</p>", "Amount due today: $10 · Total: $1,000"), ("<p>Subtotal $5</p>", ""), ("<b>Total</b> <i>1.299,00 kr.</i>", "Total 1.299,00 kr."),
                    ("<p>Total savings $9</p><p>Total $20</p>", "Total $20")):
  html(page)
  assert js("window.__omarchy.order()")["total"] == total, (page, js("window.__omarchy.order()"))

# A control listed before a script update still takes a press by number, without listing it again.
html("""<button onclick="document.title='Here'">Show</button>""")
shown = run("controls")["controls"][0]["n"]
agent_browser.ask("page-script", "updated")
run("press", str(shown))
assert run("read")["title"] == "Here"

# A new password goes to the keyring first and is told to nobody, and no other secret field gets one.
class Form(http.server.BaseHTTPRequestHandler):
  def log_message(self, *_): pass
  def do_GET(self):
    body = b"""<title>Join</title><input type=password aria-label=Password id=p><input type=password aria-label=Again id=q oninput="this.type='text'">
<input type=password aria-label="Current autocomplete" autocomplete=current-password><input type=password aria-label="Current password"><input aria-label="Card number">
<form><input type=password aria-label=Pass><button>Sign in</button></form><input type=password aria-label=Hops onfocus="setTimeout(() => p.focus())">"""
    self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(body)
site = http.server.HTTPServer(("127.0.0.1", 0), Form)
threading.Thread(target=site.serve_forever, daemon=True).start()
(tools / "secret-tool").write_text(f'#!/bin/bash\nif [[ $1 == store ]]; then cat >{tools}/kept; else cat {tools}/kept 2>/dev/null; fi\n')
(tools / "secret-tool").chmod(0o755)
with tools_first():
  run("open", f"http://127.0.0.1:{site.server_port}/")
  told = [run("press", field, "--new-password") for field in ("Password", "Again")]
  kept = (tools / "kept").read_text()
  assert len(kept) > 15 and kept not in json.dumps(told), "the password was told"
  assert js("document.getElementById('p').value === document.getElementById('q').value && document.getElementById('p').value") == kept
  assert js("getComputedStyle(document.getElementById('q')).webkitTextSecurity") == "disc", "a screenshot would show it"
  js("delete window.__omarchy.said")
  agent_browser.ask("page-script", "updated again")
  assert kept not in json.dumps(run("controls")), "a page script update lost the password mark"
  assert js("typeof window.__omarchy.said") == "function"
  for field in ("Current autocomplete", "Current password", "Pass", "Card number"):
    try:
      run("press", field, "--new-password")
      raise AssertionError(f"{field} must be left to the person")
    except ComputerError as error:
      assert "the person has to fill it in" in str(error), error
  assert kept not in json.dumps([run("controls"), run("read")]), "a field the page turned readable was told"
  (tools / "secret-tool").write_text("#!/bin/bash\necho locked >&2\nexit 1\n")
  run("reload")
  for page, field, takes in (("<h1>Welcome</h1><form><input type=password aria-label=Password><button>Continue</button></form>", "Password", False),
                             ("<h1>Create your account</h1><form><input type=password aria-label=Password><button>Continue</button></form>", "Password", True),
                             ("<h1>Create your account</h1><form><input type=password aria-label=Password><button>Continue</button><button type=button>Log in instead</button></form>", "Password", True),
                             ("<h1>Welcome</h1><form><input type=password aria-label=Password><button>Log in</button><button>Sign up</button></form>", "Password", False),
                             ("<h1>Welcome</h1><form><input type=password aria-label=Password><button aria-label='Create account'></button></form>", "Password", True),
                             ("<h1>Creative Cloud</h1><form><input type=password aria-label=Password><button>Continue</button></form>", "Password", False),
                             ("<h1>New here? Join</h1><form><input type=password aria-label=Password><a>Forgot password?</a><button>Continue</button></form>", "Password", False),
                             ("<h1>Change password</h1><input type=password aria-label=Now autocomplete='section-new-password current-password'>", "Now", False)):
    js(f"document.title = 'Site', document.body.innerHTML = {json.dumps(page)}")
    n = next(c["n"] for c in run("controls")["controls"] if c["name"] == field)
    assert js(f"window.__omarchy.takesNewPassword({n})") is takes, page
  js("""document.body.innerHTML = '<iframe srcdoc="<input type=password aria-label=Framed autocomplete=new-password>"></iframe>'""")
  assert until(lambda: any(c["name"] == "Framed" for c in run("controls")["controls"]))
  n = next(c["n"] for c in run("controls")["controls"] if c["name"] == "Framed")
  assert js(f"window.__omarchy.putSecret({n}, 'abc')") and js(f"window.__omarchy.holds({n}, 'abc')"), "a field in a frame took no password"
  run("reload")
  try:
    run("press", "Password", "--new-password")
    raise AssertionError("a password that could not be saved must not be used")
  except ComputerError as error:
    assert "could not be read" in str(error), error

# A check that a person is there is left to the person.
html("<title>Check</title><label><input type=checkbox> I am human</label>")
try:
  run("press", "I am human")
  raise AssertionError("a human check must be left to the person")
except ComputerError as error:
  assert error.details.get("person"), error
try:
  run("key", "Tab", "Space")
  raise AssertionError("nor is it ticked with the keys")
except ComputerError as error:
  assert error.details.get("person"), error
assert "checked" not in run("controls")["controls"][0].get("states", [])
run("quit")
