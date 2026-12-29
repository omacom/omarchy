from common import *

# A card is dragged to a list by its heading, and a line of a list to its place, by the browser's own dragging or the page's.
pilot, seen = told("""<style>section{display:inline-block;vertical-align:top;width:150px;height:200px}</style>""" + "".join(f"<section><h2>{n} (1)</h2><div draggable=true>{c}</div></section>" for n, c in (("Doing", "Badges"), ("Done", "Office")))
  + """<script>let d; ondragstart = e => { d = e.target; e.dataTransfer.setData('text', 'x') }; ondragover = e => e.preventDefault()
  ondrop = e => { const s = e.target.closest('section'); if (s && e.dataTransfer.getData('text') == 'x') { s.append(d); document.title = 'moved' } }</script>""")
assert "[draggable]" in seen and "drag N" in seen, seen
said, sure = pilot.do('drag "Badges" to "Done"')
assert sure and '"Badges" is now in "Done"' in said and "1. Office, 2. Badges" in said and run("read")["title"] == "moved", said
for height in (30, 170):  # all in view, and with a way to scroll
  pilot, seen = told(SORTS.replace("%d", str(height)))
  assert 'such as "One"' in seen, seen
  assert "1. Four, 2. One, 3. Two, 4. Three" in pilot.do('drag "Four" before "One"')[0]
  assert "1. Four, 2. Two, 3. One, 4. Three" in pilot.do('drag "One" after "Two"')[0]
  assert "already" in pilot.do('drag "One" before "Three"')[0]
  assert "1. One, 2. Four" in pilot.do('drag "One" to "top"')[0]
# A place that is not there, whose name only begins as the top of a list does.
try:
  pilot.do('drag "One" to "First draft"')
  raise AssertionError("it was put somewhere else")
except ComputerError:
  assert "One\n" in run("read")["text"].split("Four")[0]
# A line of a table is dragged as one, wherever its cells are pressed, and its order is the one that is seen; what hangs in a
# cell goes to another cell; and a tile that lies wherever it was put goes beside another.
pilot, seen = told("""<table id=t>""" + "".join(f"<tr><td class=grip>=</td><td>{c}</td><td>{n}</td></tr>" for n, c in enumerate(("Teas", "Tins", "Oils"))) + """</table><script>let d; t.onmousedown = e => { if (e.target.matches('.grip')) d = e.target.parentElement; e.preventDefault() }
onmousemove = e => { const o = document.elementFromPoint(e.clientX, e.clientY)?.closest('tr'); if (d && o && o != d) o.rowIndex > d.rowIndex ? o.after(d) : o.before(d) }; onmouseup = () => { d = null }</script>""")
said, _ = pilot.do('drag "Oils" before "Teas"')
assert said.startswith('"Oils') and "1. Oils" in said and "2. Teas" in said, said
pilot, seen = told("""<style>td{width:90px;height:60px;position:relative}.draggable{position:absolute;bottom:0}</style><table><tr><td>1<div class=draggable>Dentist</div><td>2<tr><td>3<td>4</table><script>let d; onmousedown = e => { d = e.target.closest('.draggable'); e.preventDefault() }
onmouseup = e => { const c = document.elementFromPoint(e.clientX, e.clientY)?.closest('td'); if (d && c) c.append(d); d = null }</script>""")
assert "is now in" in pilot.do('drag "Dentist" to "4"')[0] and "4\nDentist" in run("read")["text"], run("read")["text"]
pilot, seen = told("""<style>.tile{position:absolute;width:100px;height:60px;cursor:move}</style>""" + "".join(f"<div class=tile style='left:{x}px;top:{y}px'>{c}</div>" for c, x, y in (("Sales", 0, 0), ("Returns", 220, 0), ("Weather", 0, 80)))
  + """<script>let d, x, y; onmousedown = e => { d = e.target.closest('.tile'); if (d) { x = e.clientX - d.offsetLeft; y = e.clientY - d.offsetTop } e.preventDefault() }; onmousemove = e => { if (d) { d.style.left = e.clientX - x + 'px'; d.style.top = e.clientY - y + 'px' } }; onmouseup = () => { d = null }</script>""")
assert 'now below "Returns"' in pilot.do('drag "Weather" below "Returns"')[0]
# Where a thing lies in a table or on a calendar is told, and it goes to where a row and a column cross, starting there. What shows
# only while something is held is found then, and told of when it is not what was asked for. What a form is built from leaves a copy, once.
pilot, seen = told("<style>td, th{width:90px;height:40px} td div{cursor:grab}</style><table><tr><th><th>To do<th>Done<tr><th>Omar<td><div>Invoices</div><td><tr><th>Lin<td><td><div>Stock</div></table>" + MOVES
  + "onmousedown = own('td div'); onmouseup = e => { const c = under(e, 'td'); if (d && c) c.append(d); d = null }</script>")
assert '"Invoices" in "Omar, To do"' in seen, seen
assert "is now in" in pilot.do('drag "Invoices" to "Lin, To do"')[0] and "Lin Invoices Stock" in " ".join(run("read")["text"].split()), run("read")["text"]
pilot, seen = told("<style>main div{position:absolute;box-sizing:border-box} .e{width:140px;height:90px;cursor:grab;background:#cde}</style><main style='position:relative;height:420px'>" + "".join(f"<div style='left:{60 + n * 100}px;top:0'>{c}</div>" for n, c in enumerate(("Mon", "Tue", "Wed", "Thu")))
  + "".join(f"<div style='left:0;top:{30 + n * 50}px'>{9 + n}:00</div>" for n in range(6)) + "<div class=e style='left:160px;top:80px'>Dentist</div><div class=e style='left:60px;top:230px'>Lunch</div></main>" + MOVES
  + "onmousedown = own('.e'); onmousemove = e => { if (d) { d.style.left = d.offsetLeft + e.clientX - x + 'px'; d.style.top = d.offsetTop + e.clientY - y + 'px'; x = e.clientX; y = e.clientY } }; onmouseup = () => { if (d) document.title = [Math.round((d.offsetLeft - 60) / 100), Math.round((d.offsetTop - 30) / 50)]; d = null }</script>")
assert '"Dentist" in "Tue, 10:00"' in seen and '"Lunch" in "Mon, 13:00"' in seen, seen
for place, lies in (("Wed, 12:00", "2,3"), ("Thu", "3,3")):
  said, _ = pilot.do(f'drag "Dentist" to "{place}"')
  assert "is now in" in said and run("read")["title"] == lies, (said, run("read")["title"])
pilot, seen = told("<style>.c{cursor:grab;width:200px}</style><div class=c>Old note</div><div class=c>Milk</div><div id=b style='display:none'><p>Keep</p><p>Attic</p></div>" + MOVES
  + "onmousedown = own('.c'); onmousemove = () => { if (d) b.style.display = 'block' }; onmouseup = e => { const c = under(e, '#b p'); if (d && c) { document.title = d.textContent + ' ' + c.textContent; d.remove() } d = null; b.style.display = 'none' }</script>")
try:
  pilot.do('drag "Old note" to "Cellar"')
  raise AssertionError("there is no such place")
except ComputerError as error:
  assert "it also shows" in str(error) and "Attic" in str(error) and "Old note" in run("read")["text"], error
pilot.do('drag "Old note" to "Attic"')
assert run("read")["title"] == "Old note Attic"
pilot, seen = told("<aside><p class=t draggable=true>Date</p><p class=t draggable=true>Text</p></aside><div id=f><section>Name</section><section>Phone</section></div>" + MOVES
  + "ondragstart = e => { d = e.target; e.dataTransfer.setData('text', 'x') }; ondragover = e => e.preventDefault(); ondrop = e => { const s = e.target.closest('section'), n = document.createElement('section'); n.textContent = 'New ' + d.textContent; if (s) e.offsetY > s.offsetHeight / 2 ? s.after(n) : s.before(n) }</script>")
pilot.do('drag "Date" before "Phone"')
assert "Name New Date Phone" in " ".join(run("read")["text"].split()), run("read")["text"]
# A picture is dragged by its name, into the one gap of a line; and a line that does nothing on another goes under it, further in.
pilot, seen = told("<style>span{display:inline-block;width:60px;height:30px}img{cursor:grab}</style><p><img alt=Owl width=30 height=30 src='data:image/svg+xml,<svg xmlns=\"http://www.w3.org/2000/svg\"/>'></p><p>It hoots: <span></span> at night</p>" + MOVES
  + "onmousedown = own('img'); onmouseup = e => { const c = under(e, 'span'); if (d && c) { c.append(d); document.title = 'filled' } d = null }</script>")
assert '"Owl" [draggable]' in seen, seen
pilot.do('drag "Owl" to "It hoots: at night"')
assert run("read")["title"] == "filled"
pilot, seen = told("<style>.r{cursor:grab;width:200px;padding:6px}</style><div class=r>Shed</div><div class=r>Paint</div><div class=r>Attic</div>" + MOVES
  + "onmousedown = own('.r'); onmouseup = e => { if (d && e.clientX - x > 20) d.style.marginLeft = '36px'; d = null }</script>")
assert "is now in" in pilot.do('drag "Paint" into "Shed"')[0]
# What a component of the page draws by itself is told and dragged too, a press on what only drags says so, and the question a
# page asks about a drop is not taken for something in its way.
pilot, seen = told("<task-list></task-list><dialog id=q>Tell the guests?<button>Yes</button></dialog><script>customElements.define('task-list', class extends HTMLElement { connectedCallback() { const r = this.attachShadow({mode: 'open'}); let d; "
  + "r.innerHTML = '<h3>Now</h3><div style=\"height:60px\"><p>Dark mode</p><p>Search</p></div><h3>Later</h3><div style=\"height:60px\"><p>Export</p></div>'; r.addEventListener('mousedown', e => { d = e.target.closest('p'); e.preventDefault() }); r.addEventListener('mouseup', e => { const c = r.elementFromPoint(e.clientX, e.clientY).closest('div'); if (d && c && c != d.parentNode) q.showModal(); d = null }) } })</script>")
assert "Dark mode" in seen and "drag" in seen, seen
assert "Tell the guests?" in pilot.do('drag "Dark mode" to "Later"')[0]
pilot, seen = told("<p draggable=true>Old note</p>")
assert "to be dragged" in pilot.do('press "Old note"')[0]
# Two that change places do not change back when the same is asked again, and of a line dropped on another it is said on which side it is.
pilot, seen = told("<div><p>Mail</p></div><div><p>Music</p></div>" + MOVES + "onmousedown = own('p'); onmouseup = e => { const c = under(e, 'p'); if (d && c && c != d) { const a = d.parentNode; c.parentNode.append(d); a.append(c) } d = null }</script>")
said, _ = pilot.do('drag "Mail" to "Music"')
assert "is now" in said and run("read")["text"].split() == ["Music", "Mail"], (said, run("read")["text"])
try:
  pilot.do('drag "Mail" to "Music"')
  raise AssertionError("they would change back")
except ComputerError as error:
  assert "not done again" in str(error) and run("read")["text"].split() == ["Music", "Mail"], error
pilot, seen = told(SORTS.replace("%d", "30"))
assert '"Four" is now right before "Two"' in pilot.do('drag "Four" to "Two"')[0]
assert "1. Four, 2. One" in pilot.do('drag "Four" to "before" "One"')[0]
# Where nothing shows that a list can be dragged, it is told of by what the list listens for, and its place can be a number.
pilot, seen = told(SORTS.replace("%d", "30").replace("<i class=handle>::</i> ", "").replace(".closest('.handle')?.parentElement", ".closest('li')").replace("onmousedown = e =>", "document.querySelector('ul').onmousedown = e =>"))
assert 'such as "One"' in seen, seen
assert "1. One, 2. Four, 3. Two" in pilot.do('drag "Four" to "2"')[0]
run("drag", "Four", "--to", "1")  # nor is it taken for a control's number where the page has none
assert run("read")["text"].split()[:2] == ["Four", "One"], run("read")["text"]
# Whichever way it is dragged, --confirm asks the person first.
with answer(yes=False) as approve:
  try:
    run("drag", "Four", "--after", "One", "--confirm")
    raise AssertionError("a drag that was not confirmed must not happen")
  except ComputerError as error:
    assert approve.called and run("read")["text"].split()[0] == "Four", error
# What was approved is done once, though the page shows nothing for it.
html("<p id=a draggable=true>Slide to pay</p><div id=b style='height:60px'>Pay here</div><script>let n = 0; b.ondragover = e => e.preventDefault(); b.ondrop = () => { document.documentElement.dataset.drops = ++n }</script>")
with answer():
  try:
    run("drag", "Slide to pay", "--to", "Pay here", "--confirm")
  except ComputerError:
    pass
drops = js("document.documentElement.dataset.drops")
assert drops == "1", drops
run("quit")
