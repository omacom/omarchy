from common import *

# What only looks like a button is one. What holds buttons, or is a word in one, is not.
html("""<div style="cursor:pointer"><button>Real <span onclick="1">word</span></button></div><span style="cursor:pointer" onclick="document.title='Shut'">x</span><p>Plain</p>""")
assert [c["name"] for c in run("controls")["controls"]] == ["Real word", "x"], run("controls")["controls"]
run("press", "x")
assert run("read")["title"] == "Shut"

# A calendar left open over a button is put away as a person does, by pressing beside it. A dialog is not.
FLOAT = """<body style="height:600px"><button style="margin:80px" onclick="document.title='Saved'">Save</button>
<div id=f %s style="position:absolute;top:60px;left:60px;width:300px;height:90px;background:#ddd">March</div><script>onmousedown = e => f.contains(e.target) || f.remove()</script>"""
html(FLOAT % "")
run("press", "Save")
assert run("read")["title"] == "Saved"
html(FLOAT % "role=dialog")
try:
  run("press", "Save")
  raise AssertionError("a dialog must be answered, not pressed past")
except ComputerError as error:
  assert "covered" in str(error), error

# A list the page draws itself is chosen from in one step.
pilot, _ = told("""<div role=combobox tabindex=0 aria-label=Currency aria-expanded=false onclick="this.setAttribute('aria-expanded', 'true'); setTimeout(() => l.hidden = false, 100)">DKK</div>
<ul role=listbox id=l hidden>""" + "".join(f"<li role=option onclick=\"document.title='{o}'\">{o}</li>" for o in ("DKK", "EUR", "GBP")) + "</ul>")
pilot.do('choose "Currency" = "EUR"')
assert run("read")["title"] == "EUR"

# One that hands its focus on gets no more keys.
html("""<div role=slider tabindex=0 aria-label=One aria-valuenow=1 aria-valuemax=9 onkeydown="this.setAttribute('aria-valuenow', 2); two.focus()">o</div>
<div role=slider tabindex=0 id=two aria-label=Two aria-valuenow=1 aria-valuemax=9 onkeydown="document.title = 'Changed'">o</div>""")
try:
  run("press", "One", "--text", "5")
  raise AssertionError("another slider was moved")
except ComputerError as error:
  assert "moved focus" in str(error) and run("read")["title"] != "Changed", error
# One that taking focus moves is brought back.
html("""<div role=slider tabindex=0 aria-label=Volume aria-valuenow=50 aria-valuemax=99 onfocus="this.setAttribute('aria-valuenow', 48)" onkeydown="this.setAttribute('aria-valuenow', +this.getAttribute('aria-valuenow') + 1)">o</div>""")
run("press", "Volume", "--text", "50")
assert js("document.querySelector('div').getAttribute('aria-valuenow')") == "50"
# A slider drawn by the page is brought to a number, a cell is written in, and a field that empties itself is told of.
pilot, _ = told("""<div role=slider tabindex=0 aria-label=Months aria-valuenow=24 aria-valuemin=6 aria-valuemax=60 onkeydown="this.setAttribute('aria-valuenow', +this.getAttribute('aria-valuenow') + (event.key == 'ArrowRight' ? 6 : -6))">o</div>
<div role=grid><div role=row><div role=gridcell tabindex=-1 onclick="this.focus()" onkeydown="if (event.key == 'Enter' && !this.querySelector('input')) { this.innerHTML = '<input onkeydown=&quot;if (event.key == \\'Enter\\') { event.stopPropagation(); document.title = this.value }&quot;>'; this.firstChild.focus() }">11</div></div></div>
<input aria-label=Town onblur="this.value = ''"><input aria-label=Zip>""")
pilot.do('fill "Months" = "48"')
pilot.do('fill "11" = "14"')
assert run("read")["title"] == "14"
try:
  pilot.do('fill "Months" = "50"')
  raise AssertionError("a slider that has no such place must say so")
except ComputerError as error:
  assert "stands at" in str(error), error
pilot.do('fill "Town" = "Dundee"')
assert "is empty again" in pilot.do('fill "Zip" = "DD1"')[0]
# What a list loads only as it is scrolled is found too.
pilot, _ = told("""<div id=l></div><script>let n = 0; const more = () => { for (let i = 0; i < 40; i++) l.insertAdjacentHTML('beforeend', `<p><a href=/j${++n}>Job ${n}</a></p>`) }; more()
onscroll = () => { if (n < 200 && scrollY + innerHeight > document.documentElement.scrollHeight - 50) setTimeout(more, 200) }</script>""")
assert '"Job 150"' in pilot.do('find "Job 150"')[0]

# So is what a list holds that is scrolled by itself and draws only what it shows.
pilot, _ = told("""<div id=v style="height:200px;overflow:auto"><div id=s style="height:8000px;position:relative"></div></div><script>
const draw = () => { const a = Math.floor(v.scrollTop / 40); s.innerHTML = [...Array(6)].map((_, i) => `<a style="position:absolute;top:${(a + i) * 40}px" href=/r${a + i}>Row ${a + i}</a>`).join('') }; v.onscroll = draw; draw()</script>""")
assert '"Row 60"' in pilot.do('find "Row 60"')[0]
# A box that the page draws anew when it is ticked is still that box.
pilot, _ = told("""<div id=b></div><script>let on = false; const draw = () => { b.innerHTML = `<label><input type=checkbox ${on ? 'checked' : ''}>In stock</label>`; b.querySelector('input').onchange = () => { on = !on; draw() } }; draw()</script>""")
assert "is on" in pilot.do('check "In stock" on')[0]

# Why a form was not sent is said, though the browser shows it in a bubble of its own.
pilot, _ = told("<form><label>Plate <input required pattern='[A-Z0-9]+' title='No spaces'></label><button>Save</button></form>")
pilot.do('fill "Plate" = "ab 12"')
try:
  pilot.do('press "Save"')
  raise AssertionError("a form that was not sent is no step done")
except ComputerError as error:
  assert 'not sent: "Plate" says' in str(error) and "No spaces" in str(error), error
assert "No spaces" in command("press", "Save")[1]
# Also in a component, whose events stay inside it.
pilot, _ = told("""<div id=c></div><script>c.attachShadow({mode: 'open'}).innerHTML = '<form><input aria-label=Plate required><button>Save</button></form>'</script>""")
assert "refused" in run("press", "Save")["changes"]
# A page that checks its form at every letter was not asked to send it.
pilot, _ = told("<form oninput='this.checkValidity()'><input id=p aria-label=Plate pattern='[A-Z]{3}'><button>Save</button></form>")
run("press", "Plate")
assert "refused" not in run("key", "A")["changes"]
assert "refused" not in run("key", "Space")["changes"]
assert run("key", "Enter")["changes"]["refused"]["name"] == "Plate"
# A button that only opens one, with the pointer put in a field that must be filled in, has sent nothing.
pilot, _ = told("""<form><button type=button onclick="f.hidden = false; n.focus()">Edit</button><div id=f hidden><input id=n aria-label=Street required></div></form>""")
assert "not sent" not in pilot.do('press "Edit"')[0]
# What a page asks for by a box of the browser's is written there.
pilot, _ = told("<button onclick=\"document.title = prompt('Name?')\">New</button>")
pilot.do('press "New"')
pilot.do('fill "Answer" = "Receipts"')
pilot.do('press "OK"')
assert run("read")["title"] == "Receipts"
run("quit")
