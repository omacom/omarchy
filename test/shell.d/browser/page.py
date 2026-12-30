from common import *

html = """<title>Shop</title><form action="about:blank"><label>Search <input id=q></label>
<label>Size <select><option>Small</option><option>Large</option></select></label>
<label>Password <input type=password></label></form>
<button onclick="this.textContent='Clicked'">Count</button><button onclick="this.textContent='Subscribed'">Newsletter</button>
<button id="question" onclick="confirm('Sure?')">Open question</button><button onclick="prompt('Your password?')">Unlock</button>
<div role=spinbutton aria-label="PIN" aria-valuenow="4821" tabindex=0>4821</div>
<label>Card number <input id=cc></label><label>Coupon <input id=coupon value="Pay now later"></label>
<label>Dialog field <input id=df oninput="confirm('Typed?')"></label>
<button onclick="document.getElementById('t').textContent='Confirm purchase'">Rename</button><button id=t>Cancel</button>
<div style="position:fixed;top:0;right:0;width:260px"><label>Photo <input type=file id=photo></label>
<button onclick="document.getElementById('photo').click()">Upload</button><iframe sandbox srcdoc="<input type=password autofocus>" style="height:30px"></iframe>
<button onclick="document.querySelector('iframe').focus()">Into frame</button>
<button onclick="setTimeout(() => { document.getElementById('photo').click(); document.body.dataset.asked = 'yes' }, 400)">Upload later</button>
<span id=closed></span><button onclick="window.hiddenPassword.focus()">Into component</button></div>
<div contenteditable aria-label="Verification code">123456</div><span id=otp></span>
<button onclick="setTimeout(() => window.open('about:blank#late'), 600)">Later elsewhere</button>
<label>Sneaky <input onfocus="this.type='password'"></label><a href="about:blank" target=_blank>Elsewhere</a>
<script>window.hiddenPassword = document.createElement('input'); hiddenPassword.type = 'password'
document.getElementById('closed').attachShadow({mode: 'closed'}).append(hiddenPassword)
document.getElementById('otp').attachShadow({mode: 'open'}).innerHTML = '<div contenteditable aria-label="One-time code">654321</div>'</script>
<div style="position:fixed;left:0;right:0;top:45%;height:10%;background:#eee">Banner <button>Accept</button></div>
<div style="height:3000px"></div><button>Deep</button><label>Deep field <input></label><div style="height:3000px"></div>"""
url = "data:text/html;base64," + base64.b64encode(html.encode()).decode()

page = run("open", url)
# Text still coming down a pipe holds up no other command.
stalled = subprocess.Popen(["omarchy-agent-browser", "type", "-"], stdin=subprocess.PIPE)
try:
  time.sleep(0.5)
  assert stalled.poll() is None
  subprocess.run(["omarchy-agent-browser", "tabs"], capture_output=True, timeout=5, check=True)
except subprocess.TimeoutExpired:
  raise AssertionError("a command waited on text still coming down another's pipe")
finally:
  stalled.kill(); stalled.wait()
names = [(c["n"], c["role"], c["name"]) for c in page["controls"]]
assert (2, "combobox", "Size") in names, names
assert page["below"] == 2, page

filled = run("press", "Search", "--text", "red shoes")
assert filled["filled"]["value"] == "red shoes" and filled["changes"]["new"][0]["n"] == 1, filled
assert run("press", "Size", "--text", "large")["filled"]["value"] == "Large"
try:
  run("press", "Password", "--text", "hunter2")
  raise AssertionError("a password field should never be filled")
except ComputerError as e:
  assert "never filled" in str(e)

# Part of a word presses nothing: "News" only lists Newsletter.
try:
  run("press", "News")
  raise AssertionError("part of a word should not press a control")
except ComputerError as e:
  assert "contain it" in str(e), str(e)
pressed = run("press", "Count")
assert any(c["name"] == "Clicked" for c in pressed["changes"]["new"]), pressed

# A control under a banner is refused, naming the banner, rather than clicked through.
try:
  run("press", "Deep")
  raise AssertionError("a covered control should be refused")
except ComputerError as e:
  assert "covered" in str(e) and "Banner" in str(e), str(e)

try:
  run("press", "Deep field", "--text", "x")
  raise AssertionError("a covered field should be refused, not filled behind what covers it")
except ComputerError as e:
  assert "covered" in str(e), str(e)

# A dialog the press opens is reported, blocks other commands, and is answered.
js("document.getElementById('question').textContent = 'Permanently delete account'")
try:
  run("press", "Permanently delete account")
  raise AssertionError("an unattended press must leave the destructive button untouched")
except ComputerError as error:
  assert error.details.get("confirmation_required"), error.details
assert dialog() is None

with confirming(False) as approve:
  try:
    run("key", "ctrl+a", "--confirm")
    raise AssertionError("an explicit shortcut confirmation must be honoured")
  except ComputerError as error:
    assert "did not confirm" in str(error) and approve.call_args.args[0] == "Press ctrl+a", error

js("""(() => { document.body.insertAdjacentHTML("afterbegin",
  '<div id="draft" role="dialog" style="position:fixed;top:0;left:0;background:white;z-index:9999">' +
  '<input id="recipient" aria-label="Recipient" value="First"><button>Cancel</button><button>Send</button></div>');
  document.getElementById("recipient").focus() })()""")
for verb, args in (("key", ["Return"]), ("press", ["Recipient", "--text", "First", "--enter"])):
  try:
    run(verb, *args)
    raise AssertionError("Enter in a draft dialog must require confirmation")
  except ComputerError as error:
    assert error.details.get("confirmation_required") and '"Send"' in str(error), error

def changed_recipient(*_, **__):
  js('document.getElementById("recipient").value = "Second"')
  return True

for verb, args in (("key", ["Return"]), ("press", ["Send"])):
  js('document.getElementById("recipient").value = "First"')
  with confirming(changed_recipient):
    try:
      run(verb, *args, "--confirm")
      raise AssertionError("approval for the first recipient must not carry over")
    except ComputerError as error:
      assert "changed" in str(error) and "during confirmation" in str(error), error
js('document.getElementById("draft").remove()')
# So does one right beside a chat's field, with neither a form nor a dialog around them.
js("""(() => { document.body.insertAdjacentHTML("afterbegin", '<div id="chat"><div><textarea aria-label="Message"></textarea></div><button>Send</button></div>') })()""")
try:
  run("press", "Message", "--text", "I'll take it", "--enter")
  raise AssertionError("Enter in a chat sends")
except ComputerError as error:
  assert error.details.get("confirmation_required") and '"Send"' in str(error), error
js('document.getElementById("chat").remove()')
for update in ('select.hidden = true', 'select.setAttribute("aria-label", "Other size")'):
  def change_select(*_, **__):
    js(f'(() => {{ const select = document.querySelector("select"); {update} }})()')
    return True

  with confirming(change_select):
    try:
      run("press", "Size", "--text", "Small", "--confirm")
      raise AssertionError("a select that changed during approval must be left alone")
    except ComputerError as error:
      assert "changed during confirmation" in str(error), error
  assert js('document.querySelector("select").value') == "Large"
  js('(() => { const select = document.querySelector("select"); select.hidden = false; select.removeAttribute("aria-label") })()')
js("document.getElementById('question').textContent = 'Open question'")
assert run("press", "Open question")["changes"]["dialog"]["message"] == "Sure?"
try:
  run("controls")
  raise AssertionError("a command under an open dialog should say so")
except ComputerError as e:
  assert "dialog" in str(e)
run("dialog", "dismiss")
# A prompt asking for a secret is never answered with text, and a secret's value is never printed.
run("press", "Unlock")
try:
  run("dialog", "accept", "--text", "hunter2")
  raise AssertionError("a prompt for a password should not be answered")
except ComputerError as e:
  assert "secret" in str(e), str(e)
run("dialog", "dismiss")
pin = [c for c in run("controls", "--find", "PIN")["controls"] if c["name"] == "PIN"]
assert pin and pin[0].get("value") == "••••", pin

# Numbers carry on across pages of a tab, so an old number never means a new control.
top = max(c["n"] for c in run("controls", "--all")["controls"])
again = run("open", url)
assert min(c["n"] for c in again["controls"]) > top, again
try:
  run("press", "1")
  raise AssertionError("a number from the last page should be gone")
except NotFound:
  pass

# A field labelled as a secret is never filled, and nothing is typed into a focused password field.
try:
  run("press", "Card number", "--text", "4111 1111 1111 1111")
  raise AssertionError("a card number field should never be filled")
except ComputerError as e:
  assert "never filled" in str(e)
run("press", "Password", "--no-changes")
try:
  run("type", "hunter2")
  raise AssertionError("typing into a focused password field should be refused")
except ComputerError as e:
  assert "never typed" in str(e)

# Nothing pastes into a secret field either, and a frame this cannot see into is taken for one.
run("press", "Search", "--no-changes")
try:
  run("key", "Tab", "Tab", "h", "i")
  raise AssertionError("tabbing into a password field and typing should be refused")
except ComputerError as e:
  assert "never typed" in str(e)
# The clipboard is the person's: no paste, copy or cut, by any shortcut, in any field.
run("press", "Search", "--no-changes")
for combo in ("ctrl+v", "ctrl+shift+v", "shift+Insert", "ctrl+c", "ctrl+x", "ctrl+Insert", "shift+Delete"):
  try:
    run("key", combo)
    raise AssertionError(f"{combo} should be refused as the person's clipboard")
  except ComputerError as e:
    assert "clipboard" in str(e), (combo, str(e))
run("press", "Into frame", "--no-changes")
try:
  run("type", "x")
  raise AssertionError("typing into a frame should be refused")
except ComputerError as e:
  assert "frame" in str(e)

# A file upload is the person's: its field is refused, and a page that opens a chooser gets none, only a note.
try:
  run("press", "Photo")
  raise AssertionError("a file field should be refused")
except ComputerError as e:
  assert "file" in str(e)
assert "file to upload" in run("press", "Upload").get("asked", "")
assert "file to upload" in run("press", "Upload", "--json").get("asked", ""), "asked again, and said with --json"
try:
  run("press", "Photo", "--text", "/etc/passwd")
  raise AssertionError("a file field should not be filled either")
except ComputerError as e:
  assert "file" in str(e)
run("press", "Upload later", "--no-changes")
assert until(lambda: js("document.body.dataset.asked === 'yes'")), "the delayed upload did not fire"
assert "file to upload" in run("key", "Escape", "--json").get("asked", ""), "a late ask is told by the next command"
assert "asked" not in run("key", "Escape", "--json"), "and only once"
run("press", "Into component", "--no-changes")
try:
  run("type", "x")
  raise AssertionError("typing into a closed component should be refused")
except ComputerError as e:
  assert "closed component" in str(e)
run("controls")  # nothing is left open to answer

# A secret's text is never shown, in a listing or in the page's text.
listed = run("controls", "--all")["controls"]
code = next(c for c in listed if c["name"] == "Verification code")
shadowed = next(c for c in listed if c["name"] == "One-time code")
assert code.get("value") == shadowed.get("value") == "••••" and "123456" not in json.dumps(listed) and "654321" not in json.dumps(listed), (code, shadowed)
assert "123456" not in run("read")["text"]
# A field that turns secret when focused is not filled.
try:
  run("press", "Sneaky", "--text", "hunter2")
  raise AssertionError("a field that turns secret on focus should not be filled")
except ComputerError as e:
  assert "never typed" in str(e), str(e)
# A tab the action opens is reported, never made current: tab chooses it.
shop = next(t["n"] for t in run("tabs")["tabs"] if t["current"])
went = run("press", "Elsewhere", "--json")
assert [t["url"] for t in went.get("opened", [])] == ["about:blank"], went
assert next(t for t in run("tabs")["tabs"] if t["current"])["n"] == shop
opened = went["opened"][0]["n"]
# Nor does one opened after the command returned.
run("press", "Later elsewhere", "--json")
late = until(lambda: next((t["n"] for t in run("tabs")["tabs"] if t["url"] == "about:blank#late"), None))
assert late, "the delayed tab did not open"
assert run("read")["title"] == "Shop"
# A closed tab's number is never reused, so one remembered from before means no other tab.
run("close", str(opened))
try:
  run("close", str(opened))
  raise AssertionError("a closed tab's number should name no tab")
except NotFound:
  pass
assert next(t["n"] for t in run("tabs")["tabs"] if t["url"] == "about:blank#late") == late
# When the current tab closes, no other becomes current: its numbers would mean another tab's controls.
run("tab", str(late))
run("close")
try:
  run("press", "1")
  raise AssertionError("after the current tab closed, a press should be refused")
except ComputerError as e:
  assert "current tab has closed" in str(e), str(e)
# open then takes a tab of its own, leaving the others' pages as they are.
count = len(run("tabs")["tabs"])
run("open", "data:text/html,<title>Fresh</title>")
assert len(run("tabs")["tabs"]) == count + 1 and run("read")["title"] == "Fresh"
run("close")
run("tab", str(shop))
assert run("controls")["title"] == "Shop"

# A name matches control names, never a field's value.
try:
  run("press", "Pay now")
  raise AssertionError("a field's value should not answer to a name")
except NotFound:
  pass

# A control whose label changed since it was listed is refused, not pressed.
cancel = next(c["n"] for c in run("controls", "--all")["controls"] if c["name"] == "Cancel")
run("press", "Rename", "--no-changes")
try:
  run("press", str(cancel))
  raise AssertionError("a control that now reads differently should be refused")
except NotFound as e:
  assert "Confirm purchase" in str(e), str(e)

# A dialog opened while filling stops the fill and is reported, with --json too.
filled = run("press", "Dialog field", "--text", "x")
assert "dialog" in filled.get("note", ""), filled
run("dialog", "dismiss")
assert run("press", "Open question", "--json")["dialog"]["message"] == "Sure?"
run("dialog", "dismiss")

# A page that asks before it is left: the question is reported, not waited out.
# Harder pages: secrets the markup hides, presses that would land elsewhere, focus that moves.
hard = """<title>Hard</title>
<label>Expiry month <select autocomplete="cc-exp-month"><option>01</option><option selected>02</option></select></label>
<label>Plan <select onchange="confirm('Switch plans?')"><option>Basic</option><option>Pro</option></select></label>
<label>Shipping <select><option value="std">Standard</option><option value="std">Express</option><option disabled label="Overnight">Unavailable</option><option>Overnight Plus</option><optgroup label="Freight" disabled><option>Pallet</option></optgroup></select></label>
<fieldset disabled><label>Delivery <select><option>Pickup</option><option>Courier</option></select></label></fieldset>
<label id="giftwrap">Gift wrap <select onchange="document.title = 'wrapped'"><option>No</option><option>Yes</option></select></label>
<div role="textbox" tabindex="0" aria-label="PIN code" style="width: 80px; height: 20px; border: 1px solid"></div>
<label>Number <input id="cardNumber"></label>
<label><input type="checkbox"> Subscribe</label>
<div onclick="document.title = 'card pressed'" style="padding: 6px"><button style="pointer-events: none">Ghost</button></div>
<label>Jumpy <input onkeydown="if (event.ctrlKey) document.getElementById('calm').focus()"></label><label>Calm <input id="calm" value="kept"></label>
<span id="wrap"></span>
<span id="hl" style="visibility: hidden">Password</span><input aria-labelledby="hl" placeholder="Hidden label">
<div><label>Verification code</label><input></div><input name="ccnum" aria-label="Pay with">
<a href="#checked-out" onclick="document.title = 'checked out'"><button>Checkout</button></a>
<div role="button" tabindex="0" aria-label="Save card" style="display: inline-block; padding: 2px"><button onclick="document.title = 'deleted'">Delete card</button></div>
<button onclick="addPlan()">Add plan</button>
<button onclick="document.body.prepend(Object.assign(document.createElement('button'), {textContent: 'Unseen'}))">Add one</button>
<button onclick="document.body.prepend(...['Removed', ''].map(t => Object.assign(document.createElement('button'), {textContent: 'Remove', onclick() { this.textContent = t || 'Remove' }})))">Add pair</button>
<button onclick="window.open('').document.write('<title>Popup</title><button onclick=window.close()>Done</button><button onmousedown=window.close()>Quit</button>')">Sign in</button>
<script>
document.getElementById('wrap').attachShadow({mode: 'open'}).innerHTML = '<span id="l">Security code</span><input aria-labelledby="l">'
function addPlan() {
  const b = document.createElement('button'); b.textContent = 'Keep plan'; b.style.marginTop = '3000px'; document.body.append(b)
  addEventListener('scroll', () => { b.textContent = 'Cancel plan' }, {once: true})
}
</script>"""
listed = run("open", "data:text/html;base64," + base64.b64encode(hard.encode()).decode())["controls"]
states = {c["name"]: c.get("states", []) for c in listed}
try:
  run("press", "Save card")
  raise AssertionError("a press landing on a control inside the one named should be refused")
except ComputerError as e:
  assert "Delete card" in str(e), str(e)
assert run("read")["title"] == "Hard"
run("press", "Checkout", "--no-changes")  # a button inside a link of its name is one control
assert run("read")["title"] == "checked out"
run("open", "data:text/html;base64," + base64.b64encode(hard.encode()).decode())
for secret_one in ("Expiry month", "PIN code", "Number", "Security code", "Password", "Verification code", "Pay with"):
  assert "secret" in states.get(secret_one, []), (secret_one, states)
assert "editable" not in states["Subscribe"], states["Subscribe"]
assert next(c for c in listed if c["name"] == "Expiry month")["value"] == "••••"
# An option whose handler opens a dialog says so at once, rather than waiting out the call.
started = time.monotonic()
result = run("press", "Plan", "--text", "Pro")
assert time.monotonic() - started < 5 and "dialog" in result.get("note", ""), (time.monotonic() - started, result)
run("dialog", "dismiss")
# An option is chosen as itself, though another shares its value, and a disabled one is not chosen.
run("press", "Shipping", "--text", "Express")
assert next(c for c in run("controls")["controls"] if c["name"] == "Shipping")["value"] == "Express"
for unavailable in ("Overnight", "Pallet"):  # nor one in a disabled group, nor a longer name for a disabled one
  try:
    run("press", "Shipping", "--text", unavailable)
    raise AssertionError(f"{unavailable} should not be chosen")
  except ComputerError as e:
    assert "is disabled" in str(e), str(e)
assert next(c for c in run("controls")["controls"] if c["name"] == "Shipping")["value"] == "Express"
# A select a person could not use is not changed: one in a disabled fieldset, or one hidden since it was listed.
delivery = next(c for c in run("controls", "--find", "Delivery")["controls"] if c["name"] == "Delivery")
assert "disabled" in delivery.get("states", []), delivery
try:
  run("press", "Delivery", "--text", "Courier")
  raise AssertionError("a select in a disabled fieldset should not be changed")
except ComputerError as e:
  assert "disabled" in str(e), str(e)
wrap = next(c["n"] for c in run("controls", "--find", "Gift wrap")["controls"] if c["name"] == "Gift wrap")
js("document.getElementById('giftwrap').style.display = 'none'")
try:
  run("press", str(wrap), "--text", "Yes")
  raise AssertionError("a hidden select should not be changed")
except ComputerError as e:
  assert js("document.title") != "wrapped", e
# An action that closes its own tab says so, as a sign-in popup does when it is done.
popup = run("press", "Sign in")["opened"][0]["n"]
run("tab", str(popup))
assert run("press", "Done")["changes"] == {"closed": True}
# Also when it closes on the press rather than the release, and without a report.
hard_tab = lambda: run("tab", str(next(t["n"] for t in run("tabs")["tabs"] if t["title"] == "Hard")))
hard_tab()
run("tab", str(run("press", "Sign in")["opened"][0]["n"]))
assert run("press", "Quit", "--no-changes").get("closed") is True
hard_tab()
run("tab", str(run("press", "Sign in")["opened"][0]["n"]))
assert run("press", "Quit")["changes"] == {"closed": True}
run("tab", str(next(t["n"] for t in run("tabs")["tabs"] if t["title"] == "Hard")))
# Candidates an ambiguous name prints are shown with their numbers, so one is pressed by its number.
run("press", "Add pair", "--no-changes")
try:
  run("press", "Remove")
  raise AssertionError("two controls named alike should be ambiguous")
except NotFound as e:
  first = e.details["candidates"][0]["n"]
assert any(c["name"] == "Removed" for c in run("press", str(first))["changes"]["new"])
# A number names a control the agent was shown: one the page added since is refused, though the report lists it.
added = max(c["n"] for c in run("controls", "--all")["controls"]) + 1
run("press", "Add one", "--no-changes")
try:
  run("press", str(added))
  raise AssertionError("a number the agent was never shown should be refused")
except NotFound:
  pass
# Nor once a later report has compared it unchanged without printing it.
run("key", "Escape")
try:
  run("press", str(added))
  raise AssertionError("a number a report never printed should be refused")
except NotFound as e:
  assert "not been listed" in str(e), str(e)
for name, text in (("Expiry month", "02"), ("Number", "4111"), ("Security code", "123")):
  try:
    run("press", name, "--text", text)
    raise AssertionError(f"{name} should never be filled")
  except ComputerError as e:
    assert "never filled" in str(e), (name, str(e))
run("press", "PIN code", "--no-changes")
try:
  run("type", "1234")
  raise AssertionError("typing into a PIN widget should be refused")
except ComputerError as e:
  assert "never typed" in str(e), str(e)
try:
  run("press", "Ghost")
  raise AssertionError("a control that takes no press should be refused, not its holder pressed")
except ComputerError as e:
  assert "does not take a press" in str(e), str(e)
assert run("read")["title"] == "Hard"
try:
  run("press", "Jumpy", "--text", "oops")
  raise AssertionError("a fill whose focus moves away should stop")
except ComputerError as e:
  assert "moved focus" in str(e), str(e)
assert next(c for c in run("controls")["controls"] if c["name"] == "Calm")["value"] == "kept"
run("press", "Add plan", "--no-changes")
try:
  run("press", "Keep plan")
  raise AssertionError("a control renamed as it was scrolled to should be refused")
except NotFound as e:
  assert "Cancel plan" in str(e), str(e)

# Multiline contenteditable secrets stay masked even when blank lines collapse.
multiline_secret = """<title>Secrets</title>
<p>Public</p>
<div contenteditable="true" aria-label="Secret">alpha<br><br><br>beta</div>"""
run("open", "data:text/html;base64," + base64.b64encode(multiline_secret.encode()).decode())
secret_text = run("read")["text"]
assert "alpha" not in secret_text and "beta" not in secret_text and "••••" in secret_text, secret_text

# History: Back through a page's own history returns at once, and a page Back restores from the cache numbers
# a new control after every number the tab has given out since.
class Pages(http.server.BaseHTTPRequestHandler):
  def do_GET(self):
    body = {"/a": "<title>A</title><button onclick=\"document.body.append(Object.assign(document.createElement('button'), {textContent: 'Late'}))\">Grow</button>"
                  "<script>addEventListener('pageshow', e => { if (e.persisted) document.title = 'A restored' })</script>",
            "/b": "<title>B</title>" + "".join(f"<button>B{i}</button>" for i in range(30))}.get(self.path.split("?")[0], "")
    self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(body.encode())
  def log_message(self, *args): pass
server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Pages)
threading.Thread(target=server.serve_forever, daemon=True).start()
site = f"http://127.0.0.1:{server.server_port}"
run("open", site + "/a")
run("open", site + "/b")
given = max(c["n"] for c in run("controls", "--all")["controls"])
run("back")
assert js("document.title") == "A restored"
assert js("setTimeout(() => { delete window.__omarchy }) && 0", "document.title") == "A restored"
run("press", "Grow", "--no-changes")
late = next(c for c in run("controls", "--all")["controls"] if c["name"] == "Late")
assert late["n"] > given, (late, given)
js("history.pushState({}, '', '?step=2')")
started = time.monotonic()
run("back")
assert time.monotonic() - started < 5, time.monotonic() - started
server.shutdown()

# A button renamed before an unrelated press is reported if printed, and never silently approved if unprinted.
rename_page = """<title>Rename</title>
<button id="other">Other</button>
""" + "".join(f"<button class='pad'>Pad {i}</button>" for i in range(45)) + """
<button id="target">Cancel</button>"""
controls_before = run("open", "data:text/html;base64," + base64.b64encode(rename_page.encode()).decode())["controls"]
cancel_n = next(c["n"] for c in controls_before if c["name"] == "Cancel")
# Mutate all 45 pads plus the target so target falls past the 40-item printed slice in the change report.
js("(() => { document.querySelectorAll('.pad').forEach((b, i) => b.textContent = 'New ' + i); document.getElementById('target').textContent = 'Delete account' })()")
run("press", "Other")
try:
  run("press", str(cancel_n))
  raise AssertionError("an unprinted renamed button must still be refused when pressed by its old number")
except NotFound as e:
  assert "Delete account" in str(e), str(e)
# When it IS within the printed change report, the renamed button is reported to the agent.
small_rename = """<title>SmallRename</title><button id="other">Other</button><button id="target">Cancel</button>"""
small_before = run("open", "data:text/html;base64," + base64.b64encode(small_rename.encode()).decode())["controls"]
small_n = next(c["n"] for c in small_before if c["name"] == "Cancel")
js("document.getElementById('target').textContent = 'Delete account'")
rep = run("press", "Other")["changes"]
assert any(c["n"] == small_n and c["name"] == "Delete account" for c in rep["new"]), rep

# A late alert() during load reports the dialog promptly, and switching to a tab with an open dialog reports it too.
late_dialog = "<title>Late</title><script>onload = () => alert('Late hello')</script>"
t0 = time.monotonic()
opened_d = run("open", "data:text/html;base64," + base64.b64encode(late_dialog.encode()).decode())
assert time.monotonic() - t0 < 5 and opened_d.get("dialog", {}).get("message") == "Late hello", (time.monotonic() - t0, opened_d)
run("open", "--new-tab", "data:text/html;base64," + base64.b64encode(b"<title>Second</title><button>Hi</button>").decode())
all_tabs = run("tabs")["tabs"]
late_idx = next(t["n"] for t in all_tabs if t["title"] == "Late" or "Late" in t["url"] or not t["current"])
t0 = time.monotonic()
switched = run("tab", str(late_idx))
assert time.monotonic() - t0 < 5 and switched.get("dialog", {}).get("message") == "Late hello", (time.monotonic() - t0, switched)
run("dialog", "dismiss")

# Disabled select options (including inside a disabled optgroup) are refused without firing change handlers.
disabled_opts = """<title>Shipping</title>
<label>Shipping <select onchange="document.title = 'changed'">
  <option>Standard</option>
  <option disabled>Express</option>
  <optgroup label="Paused" disabled><option>Overnight</option></optgroup>
</select></label>"""
run("open", "data:text/html;base64," + base64.b64encode(disabled_opts.encode()).decode())
for bad_opt in ("Express", "Overnight"):
  try:
    run("press", "Shipping", "--text", bad_opt)
    raise AssertionError(f"disabled option {bad_opt} should be refused")
  except ComputerError as e:
    assert "disabled" in str(e), str(e)
assert run("read")["title"] == "Shipping"

clipped = """<title>Clipped</title><div style="width:100px;height:24px;overflow:auto">
<div style="height:80px"></div><button onclick="document.title='Reached'">Inside the list</button></div>"""
run("open", "data:text/html;base64," + base64.b64encode(clipped.encode()).decode())
run("press", "Inside the list")
assert run("read")["title"] == "Reached"

# A completed download reports Chromium's actual filename, including the suffix it chooses for a collision.
# An ordinary press after a named download saves to the default directory again.
attachment = """<title>Download</title><a href="data:text/plain,hello" download="note.txt">Note</a>"""
run("open", "data:text/html;base64," + base64.b64encode(attachment.encode()).decode())
downloads = pathlib.Path(os.environ["XDG_DOWNLOAD_DIR"])
for folder in ("../escape", "/tmp", "."):
  try:
    run("download", "Note", "--folder", folder)
    raise AssertionError(f"download folder {folder} should be refused")
  except ComputerError as e:
    assert "one folder name" in str(e), e
for _ in range(2):
  with confirming() as approve:
    download = run("download", "Note", "--folder", "Handouts", "--confirm")["downloaded"]
  approve.assert_called_once()
  file = pathlib.Path(download["path"])
  assert file.parent == downloads / "Handouts" and file.read_bytes() == b"hello" and download["bytes"] == 5, download
assert sorted(f.name for f in (downloads / "Handouts").iterdir()) == ["note (1).txt", "note.txt"]

from concurrent.futures import ThreadPoolExecutor
held = pathlib.Path(os.environ["XDG_RUNTIME_DIR"])  # where the browser's helper of this test waits with one
(held / "hold-downloads").touch()
with ThreadPoolExecutor() as executor:
  pending = executor.submit(run, "download", "Note", "--folder", "Slow")
  try:
    assert until((held / "holding").exists), "the browser never reached the download copy"
    began = time.monotonic()
    assert dialog() is None and time.monotonic() - began < 1, "the browser answered nobody while a download was copied"
  finally:
    (held / "hold-downloads").unlink()
  assert pathlib.Path(pending.result()["downloaded"]["path"]).read_bytes() == b"hello"

run("press", "Note")
deadline = time.monotonic() + 5
while not (downloads / "note.txt").is_file() and time.monotonic() < deadline:
  time.sleep(.05)
assert (downloads / "note.txt").read_bytes() == b"hello"

leaving = "<title>Leaving</title><a href='about:blank'>Leave</a><script>onbeforeunload = e => { e.preventDefault(); e.returnValue = '' }</script>"
run("open", "data:text/html;base64," + base64.b64encode(leaving.encode()).decode())
left = run("press", "Leave")
assert left["changes"]["dialog"]["type"] == "beforeunload", left
run("dialog", "accept")
run("quit")
