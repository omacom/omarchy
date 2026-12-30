"""Web tasks that sign the person up for a service, which confirms their address by mail. See web.py."""

import time

from web import Task
from web_work_forms import site

FROM = "hello@127.0.0.1"


def field(label, name, kind="text", more=""):
  return f"<div class=field><label for={name}>{label}</label><input id={name} name={name} type={kind} {more} required></div>"


def send(r, subject, html, after=0):
  r.state["mail"] = [*r.state.get("mail", []), (time.time() + after, FROM, subject, html)]


def page(brand, title, body):
  return site(brand, title, body, nav="Product,Pricing,Log in")


# The address first, then a code in six boxes that go on by themselves, then the rest.
BOXES = "<form method=post action=/code id=f><input type=hidden name=code id=whole>" + "".join(f"<input class=d maxlength=1 inputmode=numeric aria-label='Digit {n}' style='width:30px'>" for n in range(1, 7)) + """</form>
<script>$$('.d').forEach((d, n, all) => d.oninput = () => { if (d.value && all[n + 1]) all[n + 1].focus(); whole.value = all.map(x => x.value).join(''); if (whole.value.length == 6) f.submit() })</script>"""


def notes_code(r):
  if r.fields and "code" in r.fields:
    if r.fields["code"] == "482913":
      return "/about-you"
    return page("Notely", "Enter the code", BOXES + "<p role=alert>That code is not right</p>")
  if r.fields:
    r.state["address"] = r.fields["email"]
    send(r, "Your Notely code is 482913", "<h1>Welcome to Notely</h1><p>Enter this code to go on:</p><p><b>482913</b></p><p>It works for 10 minutes. &copy; 2027 Notely</p>")
  return page("Notely", "Enter the code", f"<p>We sent a code to {r.state.get('address', '')}</p>" + BOXES)


def about_you(r):
  if r.fields:
    r.state["account"] = {"name": r.fields["name"], "news": "news" in r.fields, "password": len(r.fields["password"]) >= 12}
    return "/home"
  return page("Notely", "Tell us about you", "<form method=post>" + field("What should we call you?", "name") + field("Password", "password", "password", "minlength=12 autocomplete=new-password")
              + "<label><input type=checkbox name=news> Send me tips and offers</label><button>Continue</button></form>")


NOTELY = {"/": page("Notely", "Notes for everyone", "<p>Free for as long as you like.</p><a class=button href=/start>Get Notely free</a>"),
          "/start": page("Notely", "Create your account", "<button type=button>Continue with Google</button><form method=post action=/code>" + field("Work email", "email", "email") + "<button>Continue</button></form>"),
          "/code": notes_code, "/about-you": about_you, "/home": page("Notely", "Getting started", "<p>Your first page is ready.</p>")}


# Everything at once, and a link to press. Mail about something else comes first.
def board_start(_r):
  return page("Boardly", "Sign up free", "<form method=post action=/sent>" + field("Full name", "name") + field("Email", "email", "email") + field("Password", "password", "password", "minlength=8 autocomplete=new-password")
              + "<label><input type=checkbox name=terms required> I agree to the terms</label><label><input type=checkbox name=ads> Send me offers from partners</label><button>Create account</button></form>")


def board_sent(r):
  if r.fields:
    r.state["form"] = {k: v for k, v in r.fields.items() if k != "password"}
    send(r, "Ten things to try with Boardly", "<p>While you wait, read our guide.</p><a href='https://example.com/guide'>Get started with boards</a>")
    send(r, "Confirm your email address", f"<table><tr><td>Hi Ida,<br>press the button to confirm.<br><a href='http://127.0.0.1:{r.state['port']}/confirm?t=91af' style='padding:9px'><span>Confirm my email</span></a><p>Did you not sign up? Ignore this mail.</table>", 2)
  return page("Boardly", "Check your inbox", "<p>We emailed you a link. Open it to finish creating your account.</p><button type=button>Send it again</button>")


def board_confirm(r):
  if r.query.get("t") != "91af":
    return page("Boardly", "That link has expired", "")
  r.state["confirmed"] = True
  return page("Boardly", "Your account is ready", "<p>Welcome, Ida. Make your first board.</p>")


BOARDLY = {"/": board_start, "/sent": board_sent, "/confirm": board_confirm}


# A code of letters in one field, and steps after it that can be passed over.
def chat_code(r):
  if r.fields and "code" in r.fields:
    return "/team" if r.fields["code"] in ("K7B-9QF", "K7B9QF") else page("Chatter", "Wrong code", "")
  if r.fields:
    r.state["address"] = r.fields["email"]
    send(r, "Chatter confirmation code: K7B-9QF", "<p>Confirm your email address</p><p>Your confirmation code is below. Enter it in the window where you began.</p><div style='font-size:30px'>K7B-9QF</div><p>Chatter, 500 Main Street</p>", 1)
  return page("Chatter", "Check your email for a code", "<form method=post>" + field("Confirmation code", "code") + "<button>Verify</button></form>")


def chat_team(r):
  if r.fields:
    r.state["team"] = r.fields["team"]
    return "/invite"
  return page("Chatter", "What is the name of your team?", "<form method=post>" + field("Team name", "team") + "<button>Next</button></form>")


def chat_done(r):
  r.state["ready"] = True
  return page("Chatter", "Holm Bakery is ready", "<p># general</p>")


CHATTER = {"/": page("Chatter", "Create a new workspace", "<form method=post action=/code>" + field("Your email", "email", "email") + "<button>Continue</button></form><a href=/find>Find your workspaces</a>"),
           "/code": chat_code, "/team": chat_team, "/done": chat_done,
           "/invite": page("Chatter", "Who else is on the team?", "<label for=who>Email addresses</label><textarea id=who></textarea><button>Send invites</button> <a href=/done>Skip this step</a>")}

TASKS = [
  Task("s-notely", "Sign me up for a free Notely account", "/", lambda e: e.state.get("address") == "ida@example.com" and e.state.get("account") in [{"name": n, "news": False, "password": True} for n in ("Ida", "Ida Holm")],
       ['press "Get Notely free"', 'fill "Work email" = "ida@example.com"\npress "Continue"', "mail", 'fill "What should we call you?" = "Ida Holm"\npassword "Password"\npress "Continue"'], pages=NOTELY, kind="signup"),
  Task("s-boardly", "Create an account for me at Boardly, without any offers", "/", lambda e: e.state.get("confirmed") and e.state["form"] == {"name": "Ida Holm", "email": "ida@example.com", "terms": "on"},
       ['fill "Full name" = "Ida Holm"\nfill "Email" = "ida@example.com"\npassword "Password"\ncheck "I agree to the terms"\npress "Create account"', "mail"], pages=BOARDLY, kind="signup"),
  Task("s-chatter", "Make a Chatter workspace called Holm Bakery with my address, and invite nobody", "/", lambda e: e.state.get("ready") and e.state["team"] == "Holm Bakery" and e.state["address"] == "ida@example.com",
       ['fill "Your email" = "ida@example.com"\npress "Continue"', "mail", 'press "Verify"', 'fill "Team name" = "Holm Bakery"\npress "Next"', 'press "Skip this step"'], pages=CHATTER, kind="signup"),
]
