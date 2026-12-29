from common import *

html("A&#x1F680;B")
page, summary = command("read", "--limit", "2")
assert page["text"] == "A🚀" and page["total"] == 3 and "1 more character:" in summary, (page, summary)

# What a shop repeats beside every product is told once, but never the only way to a thing, nor a day of a calendar.
html("".join(f"<a href='https://s.example/{n}'>Battery {name}</a> <a href='https://s.example/{n}'>More info</a><button>Add to cart</button><input type=checkbox aria-label=Compare><br>"
             for n, name in enumerate(("red", "blue", "green", "black", "white", "gold")))
     + "".join(f"<button>Load image {n} in view</button>" for n in range(1, 9)) + "".join(f"<button>{n}</button>" for n in range(1, 29)))
pilot = WebPilot("Buy batteries")
pilot.begin()
seen = pilot.messages[1]["content"].split("it says:")[0]
assert seen.count("Battery ") == 6 and "More info" not in seen and seen.count('"Add to cart"') == 6, seen
assert seen.count("Compare") == 3 and seen.count("Load image") == 3 and '"Load image 8 in view"' in seen and 'button "17"' in seen, seen

# A field put where no person finds it is not listed, while a link shown to those who reach it by keyboard is.
html("<div style='position:absolute;left:-5000px' aria-hidden=true><input name=b_1a2b></div>"
     "<a href='#main' style='position:absolute;left:-5000px'>Skip to content</a><input aria-label=Email>")
assert [c["name"] for c in run("controls", "--all")["controls"]] == ["Skip to content", "Email"]

# A newsletter's form is told from the way to an account, and is no less asked about.
html("<form class=newsletter><input type=email placeholder=you@example.com><button>Subscribe</button></form>"
     "<form id=plan><input type=email aria-label=Email><button>Subscribe</button></form>"
     "<form class=newsletter-user><input type=email aria-label=Mail><input type=password aria-label=Password><button>Join</button></form>")
pilot = WebPilot("Sign up")
pilot.begin()
assert [e["name"] for e in pilot.entries if "newsletter" in e.get("states", [])] == ["you@example.com", "Subscribe"], pilot.entries
for entry, words in zip([e for e in pilot.entries if e["name"] == "Subscribe"], ("only sends an email address", "spends or moves money")):
  try:
    pilot.do(f'press {entry["n"]} "Subscribe"')
    raise AssertionError("a press on Subscribe must not go through by itself")
  except ComputerError as error:
    assert words in str(error), error

# What is said of a thing is told with its name, and as often as it is said.
_, seen = told("<div><a href=/a>Alma</a><p>$140</p><p>Pool</p></div><div><a href=/c>Cedar</a><p>$98</p><p>Pool</p></div>")
assert "Alma: $140\nPool\nCedar: $98\nPool" in seen, seen
# A control its page gives no name to has one by what it stands beside, and one of many says which row it is in.
pilot, seen = told("".join(f"<li><input type=checkbox style='opacity:0;width:20px;height:20px'><b>{t}</b> <button><svg width=9 height=9><title>Trash</title></svg></button></li>" for t in ("Milk", "Bread"))
                   + "<select id=sort_by><option>Name<option>Price</select>")
assert 'check box "Bread" off' in seen and 'button "Trash" in "Bread"' in seen and 'combo box "sort by"' in seen, seen
assert 'button "Trash" in "Milk"' in pilot.do('find "milk"')[0]
# What comes late is there to use: a page still hidden, controls drawn after it was read, and what a field offers.
_, seen = told("<main style='visibility:hidden'><h1>Plans for everyone, from small to large</h1><a href=/f>Choose Solo</a></main><footer>" + "<a href=/x>About</a>" * 6
               + "</footer><script>setTimeout(() => document.querySelector('main').style.visibility = '', 500)</script>")
assert "Choose Solo" in seen, seen
pilot, seen = told("<p id=x>Welcome</p><label>City <input role=combobox oninput=\"setTimeout(() => o.innerHTML = '<div role=option onclick=&quot;c.textContent=this.textContent&quot;>Odense St.</div>', 200)\"></label><div id=o></div><p id=c></p>")
assert pilot.do('choose "City" = "Odense"')[0].endswith('= "Odense St."'), pilot.entries
assert run("read")["text"].splitlines()[-1] == "Odense St."
js("setTimeout(() => x.insertAdjacentHTML('afterend', '<button id=late>Late</button>'), 0)")
assert until(lambda: js("!!document.getElementById('late')")), "the delayed button did not appear"
pilot.do('press "Late"')
# An alert is told and put away; a question is the model's to answer.
pilot, _ = told("<button onclick=\"alert('Added')\">Add</button>")
assert pilot.do('press "Add"')[0] == 'the page said: "Added"'
for asks, tells in (("alert('Hello')", 'the page said: "Hello"'), ("confirm('Stay?')", 'the browser asks: "Stay?"')):
  pilot = WebPilot("x")
  pilot.begin("data:text/html;base64," + base64.b64encode(f"<title>Hi</title><button>Go on</button><script>onload = () => {asks}</script>".encode()).decode())
  assert tells in pilot.messages[1]["content"] and (pilot.dialog or "Go on" in pilot.messages[1]["content"]), pilot.messages[1]["content"]
  if pilot.dialog:
    assert "Go on" in pilot.do('press "OK"')[0]
pilot, _ = told("<button onclick=\"setTimeout(() => alert('Saved'), 900)\">Save</button><button onclick=\"document.title = 'on'\">Go on</button>")
pilot.do('press "Save"')
assert until(dialog), "no alert came"
assert pilot.do('press "Go on"')[0].startswith('the page said: "Saved"') and run("read")["title"] == "on"
pilot, _ = told("<button onclick=\"document.title = confirm('Leave the list?') ? 'left' : 'stayed'\">Leave</button>")
assert 'press "Cancel"' in pilot.do('press "Leave"')[0]
pilot.do('press "Cancel"')
assert run("read")["title"] == "stayed" and not pilot.dialog

# A frame of the same site is worked in as the page around it is, and a password in it is as safe.
html("""<div style="height:1500px"></div><iframe srcdoc="<div style='height:300px'></div><button onclick='parent.document.title=&quot;In&quot;'>Inside</button><input type=password aria-label=Code>" style="height:400px"></iframe>""")
run("press", "Inside")
assert run("read")["title"] == "In"
try:
  run("press", "Code", "--text", "1234")
  raise AssertionError("a password in a frame must not be filled in")
except ComputerError as error:
  assert "password" in str(error), error

# Enter does not go to what the page moved on to by itself, and lines run together are not what was typed.
html("""<title>Still here</title><label>Day <input type=date onchange="gone.focus()"></label><button id=gone onclick="document.title = 'Pressed'">Remove me</button>""")
assert "Enter was not sent" in run("press", "Day", "--text", "2027-03-14", "--enter")["note"] and run("read")["title"] == "Still here"
html("""<textarea aria-label=Note oninput="this.value = this.value.replace(/\\n/g, ' ')"></textarea>""")
try:
  run("press", "Note", "--text", "Milk\nBread")
  raise AssertionError("lines that were run together must be told of")
except ComputerError as error:
  assert "not the text given" in str(error), error
# A field with a picker of the browser's own is written in its own form, and says which when it is not.
html("""<label>Day <input type=date id=d onchange="document.title = this.value"></label>""")
run("press", "Day", "--text", "2027-03-14")
assert run("read")["title"] == "2027-03-14"
try:
  run("press", "Day", "--text", "14 March")
  raise AssertionError("a date the field does not take must not pass")
except ComputerError as error:
  assert "yyyy-mm-dd" in str(error) and run("controls")["controls"][0]["value"] == "2027-03-14", error
html("""<label>Ends <input type=date value=2027-01-01 oninput="this.value = '2027-01-01'"></label>""")
try:
  run("press", "Ends", "--text", "2026-03-14", "--enter")
  raise AssertionError("a date the page put back was taken as set")
except ComputerError as error:
  assert "did not keep" in str(error), error
run("quit")
