from common import *

def step(line):
  return pilot.do(line)

# do takes several steps to a reply, stops where a choice brings something new, and buys only through the approval.
html(ORDER.replace("<table>", "<input type=checkbox aria-label=Terms onchange=\"document.body.insertAdjacentHTML('beforeend', '<button>Extra</button>')\"><table>"))
pilot = WebPilot("Buy 2 packs of batteries")
pilot.begin()
parse = agent_browser.parse
assert parse("Mail has been sent") is None
assert parse("mail")["verb"] == "mail"
stopped = WebPilot("Stop before confirming the email")
try:
  stopped.do("mail")
  raise AssertionError("mail went past the requested stopping point")
except ComputerError as error:
  assert "stop before confirming" in str(error), error
assert parse('Now the password.password 4 "Password"')["verb"] == "password", "a step behind a remark must run"
assert parse('Password made - now the other one.password 4 "Password again"')["n"] == 4, "a remark that starts with a step's word is not that step"
told, more = step('check "Terms"')
assert '"Extra"' in told and not more, told
with answer() as approve:
  try:
    step('press "Place your order"')
    raise AssertionError("a plain press must not buy")
  except ComputerError as error:
    assert "buy N" in str(error) and not approve.called, error
  assert "Placed" in step('buy "Place your order" = "2 packs of batteries"')[0]
approve.assert_called_once()

# It opens no file of the person's that they did not name, and works on in the tab its own command ended in.
try:
  step("open file:///etc/hostname")
  raise AssertionError("a local file was opened for a web task")
except ComputerError as error:
  assert "did not ask for" in str(error), error

# A site's check that a person is there is put to them, and do goes on once they answered it. It never answers for them.
CHECK = """<title>Check</title><label><input type=checkbox onchange="setTimeout(() => { document.title = 'Shop'; document.body.innerHTML = '<button>Batteries</button>' }, 300)"> I am human</label>"""
def person_ticks(*_, **__):
  assert not js("document.querySelector('input').checked"), "the check was answered for the person"
  js("document.querySelector('input').click()")
for ticks in (True, False):
  html(CHECK)
  pilot = WebPilot("Find batteries")
  pilot.begin()
  with person(person_ticks if ticks else lambda *_: None, 20 if ticks else 1) as told_person:
    try:
      said, more = step('check "I am human" on')
      assert ticks and '"Batteries"' in said and not more, said
    except ComputerError as error:
      assert not ticks and "did not answer" in str(error), error
  told_person.assert_called_once()
assert "checked" not in run("controls")["controls"][0].get("states", [])
# So is a puzzle that a site lays over its page, of which only the frame can be seen.
html("""<title>Join</title><button onclick="const f = document.createElement('iframe'); f.title = 'hCaptcha challenge'; f.style = 'position:fixed;inset:0;width:400px;height:600px'; document.body.append(f)">Join</button>""")
def person_solves(*_, **__):
  js("document.querySelector('iframe').remove() || (document.body.innerHTML = '<button>Welcome</button>')")
pilot = WebPilot("Join")
pilot.begin()
with person(person_solves) as told_person:
  said, _ = step('press "Join"')
  said = said if "Welcome" in said else step('press "Join"')[0]
assert '"Welcome"' in said and told_person.call_count == 1, said
# Nor is a box to tick answered that a site seals off, by a press on what holds it or a key once it has the focus.
html("""<title>Verify</title><div onclick="0" style="cursor:pointer;width:300px">Verifying<div><div id=box style="width:300px;height:70px"></div><input type=hidden name=cf-turnstile-response></div></div>
<script>const root = box.attachShadow({mode: 'closed'}); root.innerHTML = '<input type=checkbox style="width:290px;height:60px">'; root.firstChild.onchange = () => document.title = 'Ticked'; root.firstChild.focus()</script>""")
sealed = run("controls")
assert sealed["puzzle"], sealed
for args in [("key", "space")] + [("press", str(c["n"])) for c in sealed["controls"]]:
  try:
    run(*args)
    raise AssertionError(f"{args} may answer for the person")
  except ComputerError as error:
    assert error.details.get("person"), error
assert run("read")["title"] == "Verify"
# A mailed code goes in box by box, also where each opens only once the one before it is filled. It is not told.
CODE_PAGE = ("""<title>Code</title><div id=all></div><script>for (let n = 0; n < 6; n++) { const d = document.createElement('div'); d.role = 'textbox'; d.ariaLabel = 'Digit ' + (n + 1); d.style = 'width:40px;height:40px'; d.contentEditable = n == 0
d.oninput = () => { const next = d.nextSibling; if (next) { next.contentEditable = true; next.focus() } else document.title = all.textContent == '482913' ? 'Right' : 'Wrong' }; all.append(d) }</script>""")
for page, only in (("<h1>Create your account</h1><form><input aria-label=Email><button>Continue</button></form><a>Log in</a>", False), ("<h1>Welcome back</h1><form><input aria-label=Email><button>Log in</button></form><a>Sign up</a>", True),
                   ("<h2>Sign in</h2><form><button>Sign in</button></form><h2>Join Acme</h2><form><input aria-label=Email><button>Join now</button></form>", False)):
  html(page)
  n = next(c["n"] for c in run("controls")["controls"] if c["name"] == "Email")
  assert js(f"window.__omarchy.signsIn({n})") is only, page
html(CODE_PAGE)
with hook("waited", lambda: {"code": "482913", "from": "hi@notely.so", "subject": "Your code"}):
  told = run("confirm-email")
assert run("read")["title"] == "Right" and "482913" not in str(told), told
html("""<title>Code</title><div id=all></div><script>for (let n = 0; n < 6; n++) { const d = document.createElement('input'); d.maxLength = 1; d.disabled = n > 0
d.oninput = () => { const next = d.nextSibling; if (next) { next.disabled = false; next.focus() } else document.title = [...all.children].map(e => e.value).join('') == '482913' ? 'Right' : 'Wrong' }; all.append(d) }</script>""")
with hook("waited", lambda: {"code": "482913", "from": "hi@notely.so", "subject": "Your code"}):
  run("confirm-email")
assert run("read")["title"] == "Right"
# A mailed link that did not open is still waited for, and can be tried again.
used = Mock(return_value=None)
with hook("waited", lambda: {"link": "http://127.0.0.1:9/confirm", "from": "hi@notely.so", "subject": "Confirm"}), hook("used", used):
  try:
    run("confirm-email")
    raise AssertionError("a link that does not open confirms nothing")
  except ComputerError as error:
    assert "the link in the mail" in str(error) or "127.0.0.1:9" not in str(error), error
  assert not used.called
# Nor is one that leads on to another site said to have confirmed anything.
with hook("waited", lambda: {"link": f"http://{at}/", "from": "hi@notely.so", "subject": "Confirm"}):
  try:
    run("confirm-email")
    raise AssertionError("another site confirmed the address")
  except ComputerError as error:
    assert "led on to 127.0.0.1" in str(error), error
# Some call the one password of their sign-up the current one, which only their words tell from signing in.
for button, title, takes in (("Sign up with Email", "Sign up free", True), ("Log in", "Sign up free", False), ("Sign up", "Welcome back", False)):
  html(f"<title>{title}</title><form><input type=password aria-label=Password autocomplete=current-password><button>{button}</button></form>")
  n = run("controls")["controls"][0]["n"]
  assert js(f"window.__omarchy.takesNewPassword({n})") is takes, (button, title)
# A name nobody gave is not filled in for the person.
html("<title>You</title><p>What should we call you?</p><input aria-label='First name'><input aria-label='Workspace name'>")
agent_browser.ask("account", args=("hey", "ida@example.com", "Ida Holm"))
if True:
  pilot = WebPilot("Finish this page")
  pilot.begin()
  assert "Ida Holm" in pilot.messages[1]["content"]
  for verb, name in (("fill", "Alex"), ("enter", "Alex"), ("fill", "Al")):  # "call" does not say Al
    try:
      step(f'{verb} "First name" = "{name}"')
      raise AssertionError("a made-up name was filled in")
    except ComputerError as error:
      assert "made up" in str(error), error
  step('fill "First name" = "Ida"\n')
  # Someone else's address in the goal is not the person's, but the person's own name is never made up.
  pilot = WebPilot("Sign me up with ida@example.com")
  pilot.begin()
  assert "Ida Holm" in pilot.messages[1]["content"]
  pilot = WebPilot("Sign up bo@example.com")
  pilot.begin()
  assert "Ida Holm" not in pilot.messages[1]["content"]
  step('fill "First name" = "Ida"\n')
  step('fill "Workspace name" = "Bakery"')
assert [c["value"] for c in run("controls")["controls"]] == ["Ida", "Bakery"]
# A form that asks to confirm the email was not sent yet, so there is no mail to wait for.
signing = WebPilot("Sign me up")
address = "<input aria-label=Email value=ida@example.com>"
for page, verb in ((f"<form>{address}<label>Confirm email<input></label><button>Join</button></form>", "ask"),
                   (f"Enter the verification code from your email {address}<input aria-label=Code>", "mail"),
                   (f"Enter the verification code from your email {address}<input aria-label=Code disabled><button>Send code</button>", "ask"),
                   ("Check your email", "mail"), (f"We sent a code to {address}<input aria-label=Code>", "mail")):
  html(page)
  signing.begin()
  assert signing.instead("What is your name?") == verb, page
  if verb == "ask":
    try:
      signing.do("mail")
      raise AssertionError("looked for mail before submission")
    except ComputerError as error:
      assert "form" in str(error), error
# One that went away unanswered is not taken for answered.
html("""<title>Join</title><button onclick="const f = document.createElement('iframe'); f.title = 'hCaptcha challenge'; f.style = 'position:fixed;inset:0;width:400px;height:600px'; document.body.append(f); setTimeout(() => f.remove(), 4000)">Join</button>""")
pilot = WebPilot("Join")
pilot.begin()
with person():
  try:
    for _ in range(2):
      step('press "Join"')
    raise AssertionError("an unanswered puzzle was taken for answered")
  except agent_browser.Declined as declined:
    assert "closed without an answer" in str(declined)
run("quit")
