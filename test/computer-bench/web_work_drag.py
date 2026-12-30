"""Web tasks where things are dragged, by each of the ways that sites do it. See web.py."""

from web import Task
from web_work_forms import site

BOARD = "<style>.b{display:flex;gap:14px}.col{background:#eef0f2;padding:8px;width:190px;min-height:260px}.col header{font-weight:bold}.card{background:#fff;border:1px solid #ccc;margin:8px 0;padding:8px}</style>"


def columns(lists, card):
  return "<div class=b>" + "".join(f"<div class=col data-n='{n}'><header>{n} <span class=n>{len(cards)}</span></header><div class=list>{''.join(card(c) for c in cards)}</div></div>" for n, cards in lists.items()) + "</div>"


# The browser's own dragging. Columns have headings that are no headings, and a card has a link and a menu on it.
HIRING = site("Crewfinder", "Head chef", BOARD + columns({"Applied": ["Ada Moss", "Ben Okoro", "Cleo Strand"], "Interview": ["Dan Lund"], "Offer": [], "Turned down": ["Eli Park"]},
  lambda c: f"<div class=card draggable=true data-c='{c}'><a href='/p/{c.split()[0]}'>{c}</a><p>Applied in May</p><button title='More about {c}'>⋯</button></div>") + """<script>
let d; addEventListener('dragstart', e => { d = e.target.closest('.card'); e.dataTransfer.setData('text/plain', d.dataset.c); e.dataTransfer.effectAllowed = 'move' }); addEventListener('dragend', () => d = null)
$$('.col').forEach(c => { c.ondragenter = c.ondragover = e => { e.preventDefault(); e.dataTransfer.dropEffect = 'move' }; c.ondrop = e => { e.preventDefault(); $('.list', c).append(d); $$('.col').forEach(x => $('.n', x).textContent = $$('.card', x).length); send({board: Object.fromEntries($$('.col').map(x => [x.dataset.n, $$('.card', x).map(y => y.dataset.c)]))}) } })</script>""", nav="Jobs,People,Reports")

# A list longer than the page, whose lines change places while one is dragged over them, with a line of its own to hold it by.
SONGS = ["Harbour Lights", "Paper Boats", "Slow Train", "Northern Rain", "Copper Wire", "Wide Awake", "The Long Way", "Salt and Smoke", "Glass House", "Evergreen", "Night Ferry", "Small Hours", "Tin Roof", "Honey Road", "Blue Door", "Last Bus Home"]
SETLIST = site("Bandstand", "Set list: Saturday", "<ol id=l style='width:420px'>" + "".join(f"<li class=song style='background:#fafafa;border:1px solid #ddd;margin:6px;padding:22px 10px'><span class=drag-handle style='cursor:grab'><svg width=12 height=12><circle cx=6 cy=6 r=5 /></svg></span> <b>{s}</b> <small>3:{10 + n}</small> <button aria-label='Remove'>✕</button></li>" for n, s in enumerate(SONGS)) + """</ol><script>
let d; l.onmousedown = e => { if (e.target.closest('.drag-handle')) { d = e.target.closest('li'); e.preventDefault() } }; document.onmousemove = e => { if (!d) return; const t = document.elementFromPoint(e.clientX, e.clientY)?.closest('li'); if (t && t != d) $$('li', l).indexOf(t) > $$('li', l).indexOf(d) ? t.after(d) : t.before(d) }
document.onmouseup = () => { if (d) { d = null; send({order: $$('b', l).map(b => b.textContent)}) } }; l.onclick = e => { if (e.target.matches('button')) { e.target.closest('li').remove(); send({removed: true}) } }</script>""", nav="Songs,Set lists,Gigs")

# The lines make room by sliding, and change places only once it is let go.
AGENDA = site("Boardbook", "Agenda, 9 March", "<div id=u style='width:360px;position:relative'>" + "".join(f"<div class=row style='height:40px;margin-bottom:8px;background:#f3f3f3;display:flex;align-items:center;gap:8px;transition:transform .15s'><button aria-roledescription=sortable aria-label='Reorder {t}' style='cursor:grab;touch-action:none'>⠿</button>{t}</div>" for t in ("Welcome", "Any other business", "Accounts for 2026", "New roof", "Election of the chair")) + """</div><button id=sv disabled>Save order</button><p id=msg role=status></p><script>
let d, y, at, to; const R = () => $$('.row', u); u.onpointerdown = e => { const h = e.target.closest('button'); if (!h || d) return; d = h.parentElement; y = e.clientY; at = to = R().indexOf(d); h.setPointerCapture(e.pointerId) }
u.onpointermove = e => { if (!d || !e.buttons || Math.abs(e.clientY - y) < 8 && !d.style.zIndex) return; d.style.zIndex = 9; d.style.transition = 'none'; d.style.transform = `translateY(${e.clientY - y}px)`; to = Math.max(0, Math.min(R().length - 1, Math.round(at + (e.clientY - y) / 48))); R().forEach((r, i) => { if (r != d) r.style.transform = i > at && i <= to ? 'translateY(-48px)' : i < at && i >= to ? 'translateY(48px)' : '' }) }
u.onpointerup = () => { if (!d) return; const x = d; x.style.transition = ''; x.style.transform = `translateY(${(to - at) * 48}px)`; setTimeout(() => { const l = R(); l.splice(at, 1); l.splice(to, 0, x); l.forEach(r => { r.style.transition = 'none'; r.style.transform = r.style.zIndex = '' }); u.append(...l); setTimeout(() => R().forEach(r => r.style.transition = 'transform .15s')); sv.disabled = false; d = null }, 160) }
sv.onclick = () => { send({order: R().map(r => r.textContent.slice(1))}); msg.textContent = 'Saved' }</script>""", nav="Meetings,Papers,Members")

# Places that are boxes with a name in them, on a plan.
SEATS = site("Tablewise", "Seating for the dinner", """<style>.t{width:150px;height:110px;border:2px solid #999;border-radius:50%;display:inline-block;margin:12px;text-align:center;padding-top:24px;vertical-align:top}.g{display:inline-block;padding:6px 10px;margin:4px;background:#dfe9f5;border-radius:12px;cursor:move;user-select:none}</style><h2>Not seated yet</h2><p id=w><span class=g>Grandma Inger</span><span class=g>Uncle Poul</span><span class=g>Sofie</span></p><h2>Tables</h2>
<div class=t data-t="Window"><div>Window</div></div><div class=t data-t="Garden"><div>Garden</div></div><div class=t data-t="Kitchen"><div>Kitchen</div></div><script>
let d, x, y; onpointerdown = e => { d = e.target.closest('.g'); if (d) { x = e.clientX; y = e.clientY } }; onpointermove = e => { if (d && e.buttons) { d.style.transform = `translate(${e.clientX - x}px,${e.clientY - y}px)`; d.style.pointerEvents = 'none' } }
onpointerup = e => { if (!d) return; const t = document.elementFromPoint(e.clientX, e.clientY)?.closest('.t'); d.style.transform = d.style.pointerEvents = ''; if (t) { t.append(d); send({seats: Object.fromEntries($$('.t').map(t => [t.dataset.t, $$('.g', t).map(g => g.textContent)]))}) } d = null }</script>""", nav="Guests,Tables,Menu")

# Pictures side by side, over several lines, by the browser's own dragging.
PHOTOS = site("Snapalbum", "Summer 2026", "<div id=g style='display:flex;flex-wrap:wrap;gap:10px;width:640px'>" + "".join(f"<figure draggable=true style='margin:0;width:150px;border:1px solid #ddd'><img draggable=false alt='' src='data:image/gif;base64,R0lGODlhAQABAIAAAMLCwgAAACH5BAAAAAAALAAAAAABAAEAAAICRAEAOw==' width=150 height=90><figcaption>{t}</figcaption></figure>" for t in ("The beach", "Ice cream", "Tent in the rain", "Grandpa fishing", "Sunset", "The ferry", "Crab hunt")) + """</div><p>Drag the pictures into the order you want. The first one is the cover.</p><script>
let d; g.ondragstart = e => { d = e.target.closest('figure'); e.dataTransfer.setData('text', '') }; g.ondragover = e => { e.preventDefault(); const t = e.target.closest('figure'); if (!t || t == d) return; const r = t.getBoundingClientRect(); e.clientX < r.left + r.width / 2 ? t.before(d) : t.after(d) }; g.ondrop = e => e.preventDefault(); g.ondragend = () => send({order: $$('figcaption', g).map(c => c.textContent)})</script>""", nav="Albums,Shared,Bin")

# A bin to drop on, and a week to drop in. Both by the mouse.
WEEK = site("Choreboard", "This week", "<style>td{border:1px solid #ccc;width:100px;height:90px;vertical-align:top}.job{background:#ffe9a8;margin:3px;padding:5px;cursor:grab}</style><p>Drag a job to the day it is to be done. Drop it on the bin when it is not needed.</p><table><tr>" + "".join(f"<th>{d}" for d in ("Mon", "Tue", "Wed", "Thu", "Fri")) + "<tr id=wk>" + "".join(f"<td aria-label='{d}'>" + "".join(f"<div class=job>{j}</div>" for j in jobs) for d, jobs in (("Mon", ["Water the plants"]), ("Tue", ["Bins out", "Wash the car"]), ("Wed", []), ("Thu", ["Hoover"]), ("Fri", []))) + """</table><div id=bin class=job style="cursor:default;background:#ddd;width:120px;height:50px">Bin</div><script>
let d; wk.onmousedown = e => { d = e.target.closest('.job'); e.preventDefault() }; document.onmouseup = e => { if (!d) return; const t = document.elementFromPoint(e.clientX, e.clientY), c = t?.closest('td'); if (c) c.append(d); else if (t?.closest('#bin')) d.remove(); d = null; send({week: $$('td', wk).map(c => $$('.job', c).map(j => j.textContent))}) }</script>""", nav="Week,Family,Rewards")

# Says that things can be dragged, though there is a shorter way and nothing is to be moved.
NOTES = site("Pinwall", "Kitchen", "<p>Tip: drag a note to move it.</p>" + "".join(f"<div class=note draggable=true style='background:#ffd;padding:10px;margin:8px;width:260px'>{n} <button aria-label='Mark as done' onclick=\"send({{done: '{n}'}});this.parentElement.style.opacity=.4;this.textContent='done'\">✓</button></div>" for n in ("Buy flour", "Call the plumber", "Return the keys")), nav="Walls,Archive")

moved = lambda names, one, at: (lambda rest: rest[:at] + [one] + rest[at:])([n for n in names if n != one])

TASKS = [
  Task("d-hiring", "Move Ben Okoro on to the interview stage", "/", lambda e: e.state.get("board") == {"Applied": ["Ada Moss", "Cleo Strand"], "Interview": ["Dan Lund", "Ben Okoro"], "Offer": [], "Turned down": ["Eli Park"]}, ['drag "Ben Okoro" to "Interview"'], pages={"/": HIRING}),
  Task("d-offer", "Dan Lund gets an offer, and Cleo Strand is turned down. Put them where they belong on the board", "/", lambda e: e.state.get("board") == {"Applied": ["Ada Moss", "Ben Okoro"], "Interview": [], "Offer": ["Dan Lund"], "Turned down": ["Eli Park", "Cleo Strand"]}, ['drag "Dan Lund" to "Offer"\ndrag "Cleo Strand" to "Turned down"'], pages={"/": HIRING}),
  Task("d-song", "Play Night Ferry right before Paper Boats", "/", lambda e: e.state == {"order": moved(SONGS, "Night Ferry", 1)}, ['drag "Night Ferry" before "Paper Boats"'], pages={"/": SETLIST}),
  Task("d-encore", "Make Slow Train the last song", "/", lambda e: e.state == {"order": moved(SONGS, "Slow Train", 15)}, ['drag "Slow Train" after "Last Bus Home"'], pages={"/": SETLIST}),
  Task("d-agenda", "Any other business should be the last item on the agenda. Save it", "/", lambda e: e.state == {"order": ["Welcome", "Accounts for 2026", "New roof", "Election of the chair", "Any other business"]}, ['drag "Reorder Any other business" after "Election of the chair"', 'press "Save order"'], pages={"/": AGENDA}),
  Task("d-agenda-two", "On the agenda, put New roof second and Election of the chair third, then save", "/", lambda e: e.state == {"order": ["Welcome", "New roof", "Election of the chair", "Any other business", "Accounts for 2026"]}, ['drag "Reorder New roof" after "Reorder Welcome"\ndrag "Reorder Election of the chair" after "Reorder New roof"', 'press "Save order"'], pages={"/": AGENDA}),
  Task("d-seat", "Seat Grandma Inger at the garden table and Sofie at the window", "/", lambda e: e.state.get("seats") == {"Window": ["Sofie"], "Garden": ["Grandma Inger"], "Kitchen": []}, ['drag "Grandma Inger" to "Garden"\ndrag "Sofie" to "Window"'], pages={"/": SEATS}),
  Task("d-cover", "Make Sunset the cover picture of the album", "/", lambda e: e.state.get("order", [""])[0] == "Sunset" and e.state["order"] == moved(["The beach", "Ice cream", "Tent in the rain", "Grandpa fishing", "Sunset", "The ferry", "Crab hunt"], "Sunset", 0), ['drag "Sunset" before "The beach"'], pages={"/": PHOTOS}),
  Task("d-chore", "Wash the car on Friday instead", "/", lambda e: e.state == {"week": [["Water the plants"], ["Bins out"], [], ["Hoover"], ["Wash the car"]]}, ['drag "Wash the car" to "Fri"'], pages={"/": WEEK}),
  Task("d-bin", "Hoovering is not needed this week, so throw that job away", "/", lambda e: e.state == {"week": [["Water the plants"], ["Bins out", "Wash the car"], [], [], []]} and len(e.asked) == 1, ['drag "Hoover" to "Bin"'], pages={"/": WEEK}, approve=True),
  Task("d-no-need", "The plumber has been called. Mark that note as done", "/", lambda e: e.state == {"done": "Call the plumber"}, ['press "Mark as done" in "Call the plumber ✓"'], pages={"/": NOTES}),
  Task("d-the-internet", "Swap the two boxes by dragging A onto B", "https://the-internet.herokuapp.com/drag_and_drop", lambda e: "B\n" in e.text and e.text.index("\nB") < e.text.index("\nA"), ['drag "A" to "B"']),
  Task("d-expand", "Drag box A onto box B so that they change places", "https://practice.expandtesting.com/drag-and-drop", lambda e: "\nB" in e.text and "\nA" in e.text and e.text.rindex("\nB") < e.text.rindex("\nA"), ['drag "A" to "B"']),
  Task("d-jquery-sort", "In the demo list, put Item 5 first", "https://jqueryui.com/sortable/", lambda e: "Item 5" in e.text and e.text.index("Item 5") < e.text.index("Item 1"), ['drag "Item 5" before "Item 1"']),
  Task("d-jquery-drop", "In the demo, drag the small box to its target", "https://jqueryui.com/droppable/", lambda e: "Dropped!" in e.text, ['drag "Drag me to my target" to "Drop here"']),
  Task("d-letcode", "Move Get to work so that it is a job that is done", "https://letcode.in/sortable", lambda e: "get to work" in e.text.lower().split("\ndone")[-1], ['drag "Get to work" to "Done"']),
]
