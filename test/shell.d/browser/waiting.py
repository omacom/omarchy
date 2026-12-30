from common import *

def step(line):
  return pilot.do(line)

# How to pay is chosen freely, and OK says yes to what is asked beside it, not to a newsletter at the foot of the page. A
# button that comes back with a new number each time and does nothing is not pressed for ever, and one that counts is.
html("<label><input type=checkbox role=switch>Pay yearly</label>")
run("press", "Pay yearly")
html("""<div><p>New name</p><button onclick="document.title='renamed'">OK</button></div><footer><form><input type=email aria-label=Email><button>Subscribe</button></form></footer>""")
run("press", "OK")
assert run("read")["title"] == "renamed"
html("<button>Pay yearly</button>")
try:
  run("press", "Pay yearly")
  raise AssertionError("a button that pays must ask")
except ComputerError as error:
  assert "confirmation" in str(error), error
pilot, seen = told("""<div id=b></div><input id=q value=0 aria-label=Count><script>const draw = () => { b.innerHTML = '<button>Size 9</button>'; b.firstChild.onclick = draw }; draw(); q.insertAdjacentHTML('afterend', '<button onclick="q.value++">More</button>')</script>""")
for _ in range(6):
  pilot.do('press "More"')
try:
  for _ in range(6):
    pilot.do('press "Size 9"')
  raise AssertionError("it must not go on for ever")
except ComputerError as error:
  assert "several times" in str(error) or "already done" in str(error), error
# Terms that must be read to their end first are, and what is looked for again is looked for further on.
pilot, seen = told("""<form><div id=t style='height:60px;overflow:auto'><p style='height:400px'>Terms</p></div><label><input type=checkbox id=c disabled>I agree</label></form><script>t.onscroll = () => { c.disabled = false }</script>""")
assert "is on" in pilot.do('check "I agree" on')[0]
# An address that became a tag beside its field was taken, while dates that a picker threw away were not, both of them. A
# text keeps its lines, and words that are no control are told with the cells beside them.
pilot, seen = told("""<span id=tags></span><input id=to aria-label=To><button>Next</button><script>to.onblur = () => { tags.textContent += to.value; to.value = '' }</script>""")
pilot.do('fill "To" = "bo@example.com"')
assert "empty again" not in pilot.do('press "Next"')[0]
pilot, seen = told("""<input id=a aria-label=From><input id=b aria-label=Until><button onclick="a.value = b.value = ''">Ask</button>""")
for line in ('fill "From" = "1 May"', 'fill "Until" = "2 May"'):
  pilot.do(line)
assert '"From"' in (lost := pilot.do('press "Ask"')[0]) and '"Until" are empty again' in lost, lost
html("<div contenteditable aria-label=File style='white-space:pre'><div>port: 80</div><div>  host: a</div></div><div><p>11.02.2025</p><p>Nordlys</p><p>-160.20</p></div>")
assert next(c for c in run("controls")["controls"] if c["name"] == "File")["value"] == "port: 80\n  host: a"
pilot, seen = told("<div><p>11.02.2025</p><p>Nordlys</p><p>-160.20</p></div><button>Next</button>")
assert "11.02.2025 / Nordlys / -160.20" in pilot.do('find "Nordlys"')[0]
# What a page only does once a field is left, or only keeps after Enter, is waited for or told, and so is what the browser
# itself suggests. A form that was sent is not said to have lost what was in it.
pilot, seen = told("""<div id=r><input id=u aria-label=User><p id=m></p><button id=g disabled onclick="r.innerHTML = 'Welcome'">Go</button></div><script>u.onblur = () => setTimeout(() => { m.textContent = u.value == 'ida' ? 'Name taken' : ''; g.disabled = u.value == 'ida' }, 500)</script>""")
pilot.do('fill "User" = "ida"')
try:
  pilot.do('press "Go"')
  raise AssertionError("a taken name must not go through")
except ComputerError as error:
  assert "is disabled" in str(error) and "Name taken" in str(error), error
pilot.do('fill "User" = "ida7"')
said = pilot.do('press "Go"')[0]
assert "Welcome" in said and "is gone" not in said, said
pilot, seen = told("""<dl><dt>Estimate<dd><span tabindex=-1 onclick="edit(this)">None</span><dt>Due<dd><span tabindex=-1 onclick="edit(this)">None</span></dl>
<script>const edit = s => { const i = document.createElement('input'); i.ariaLabel = 'New'; s.hidden = true; s.after(i); i.focus(); i.onblur = () => { i.onblur = null; i.remove(); s.hidden = false } }</script>""")
said = pilot.do('press "None" in "Due"')[0]
pilot.do('fill "New" = "5"')
assert "write enter in place of fill" in (said := pilot.do("key Tab")[0]), said
# Approving a key does not send those before it again, which would delete the next one, and says what it is for.
pilot, seen = told("<ul onkeydown=\"event.key == 'Delete' && document.activeElement.remove()\">" + "".join(f"<li tabindex=0 role=option aria-label={f}>{f}</li>" for f in ("Taxes", "Photos", "Notes")) + "</ul>")
with answer() as approve:
  pilot.do("key Tab Delete Tab")
assert approve.call_count == 1 and "Taxes" in approve.call_args.args[0], approve.call_args_list
assert "Taxes" not in (left := run("read")["text"]) and "Photos" in left and "Notes" in left, left
pilot, seen = told("<input list=l aria-label=Town><datalist id=l><option value='Saint-Denis (93200)'><option value='Saint-Malo (35400)'></datalist>")
said = pilot.do('fill "Town" = "saint-denis"')[0]
assert "93200" in said and "35400" not in said, said
# Reading on in a page that loads more at its end gives what came, once.
pilot, seen = told("""<div id=f><p>Row 1</p><p style='height:3000px'></p></div><script>let n = 1; onscroll = () => { if (n < 3 && scrollY + innerHeight > document.documentElement.scrollHeight - 5) f.insertAdjacentHTML('beforeend', `<p style='height:900px'>Row ${++n}</p>`) }</script>""")
pilot.do("read")
assert "Row 2" in (said := pilot.do("read")[0]) and "Row 1" not in said, said
# A list that draws only what is in view is read on in one go, and a field that has but an example is told with its label.
pilot, seen = told("""<div id=v style='height:200px;overflow:auto'><div id=s style='position:relative;height:3000px'></div></div><script>const draw = () => { const a = Math.floor(v.scrollTop / 30); s.innerHTML = Array.from({length: 7}, (_, i) => a + i < 100 ? `<a href="/${a + i}" style="position:absolute;top:${(a + i) * 30}px">Job ${a + i}</a>` : '').join('') }; v.onscroll = draw; draw()</script>""")
pilot.do("read")
said = pilot.do("read")[0]
assert all(said.split().count(str(n)) == 1 for n in range(8, 100)), said
html("<p>Write to us whenever you like.</p><input placeholder=Search><dl><dt>Name<dd>First <input placeholder=John> last: <input placeholder=Smith><dt>Town<dd><select name=t><option>Odense</select></dl>")
assert [c["name"] for c in run("controls", "--all")["controls"]] == ["Search", "First", "last", "Town"]
# Nothing is claimed of a page that does not drag, what is thrown away is asked about, and a check for a person stays theirs.
html("<ul><li>Milk</li><li>Bread</li></ul><p>Trash</p><p id=ad></p><script>setInterval(() => { ad.textContent = 'Ad ' + performance.now() }, 100)</script><button>Slide to complete the puzzle</button><button>Slide to pay</button><p>Slot</p>")
for args, says in ((("Milk", "--after", "Bread"), "did not move"), (("Milk", "--to", "Trash"), "confirmation"), (("Slide to pay", "--to", "Slot"), "confirmation"), (("Slide to complete the puzzle", "--to", "Slot"), "only the person"), (("Eggs", "--to", "Trash"), "Nothing on the page")):
  try:
    run("drag", *args)
    raise AssertionError(f"{args} must not pass")
  except ComputerError as error:
    assert says in str(error), error

# A hidden page draws while a command waits on it, or what slides in never gets there.
html("""<button onclick="const start = performance.now(); const f = () => { at = Math.max(0, 3000 - 6 * (performance.now() - start)); d.style.left = at + 'px'; if (at > 0) requestAnimationFrame(f) }; requestAnimationFrame(f)">Cart</button>
<script>let at = 3000</script><div id=d style="position:fixed;top:60px;left:3000px"><button onclick="if (at === 0) document.title='Paid'">Checkout</button></div>""")
run("press", "Cart")
run("press", "Checkout")
assert run("read")["title"] == "Paid"

# A link of a closed menu goes where it says. One to another site does not, since it cannot be seen to.
run("open", f"http://{at}/shop")
for address, goes in ((f"http://{at}/shop?menu", True), ("http://elsewhere.example/", False)):
  js(f"document.body.insertAdjacentHTML('beforeend', '<a style=\"position:fixed;left:-900px\" href=\"{address}\">Closed {goes}</a>')")
  try:
    run("press", f"Closed {goes}")
    assert goes and run("read")["url"].endswith("?menu")
  except ComputerError as error:
    assert not goes and "not shown" in str(error), error

js(f"document.body.insertAdjacentHTML('beforeend', '<a target=_blank style=\"position:fixed;left:-900px\" href=\"http://{at}/shop?apart\">Closed apart</a>')")
apart = run("press", "Closed apart")
assert apart["opened"][0]["url"].endswith("?apart") and apart["opened"][0].get("from_page") and not run("read")["url"].endswith("?apart"), apart
run("tab", str(apart["opened"][0]["n"]))
assert js("window.opener") is None, "a link was opened with a hold on the page it came from"
run("close")
# A site that says it does not allow agents is left to the person, whatever the model would press.
html("<p>Continued access by an unauthorized AI agent violates our Conditions of Use.</p><p>" + "Read on. " * 300 + "</p><button onclick=\"document.title='On'\">Continue</button>")
pilot = WebPilot("Buy batteries")
pilot.begin()
try:
  step('press "Continue"')
  raise AssertionError("went on where agents are not allowed")
except ComputerError as error:
  assert "does not allow AI agents" in str(error) and run("read")["title"] != "On"
html("<p>We help you write AI agents.</p><p>" + "Read on. " * 300 + "AI agents are not allowed in the pool.</p><button>Continue</button>")
pilot.begin()
step('press "Continue"')

shot = run("screenshot")
assert shot["width"] > 0 and os.path.exists(shot["path"])
# A page can neither use the person's clipboard nor ask for a file but through a file field.
probe = pathlib.Path(os.environ["XDG_STATE_HOME"]) / "probe.html"
probe.write_text("<title>probe</title><script>navigator.permissions.query({name: 'clipboard-write'}).then(p => "
                 "document.title = [typeof showOpenFilePicker, typeof showSaveFilePicker, p.state].join(' '))</script>")
run("open", probe.as_uri())
until(lambda: run("read")["title"] != "probe")
assert run("read")["title"] == "undefined undefined denied", run("read")["title"]
run("quit")
