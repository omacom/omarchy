"""Web tasks where the place to drag to is the hard part: where a row and a column cross, out of sight, there only while
something is held, or without a name. See web.py."""

from web import Task
from web_work_forms import site

LOOK = """<style>.c{background:#fff;border:1px solid #bbb;padding:6px 8px;margin:4px;user-select:none;cursor:grab;display:inline-block}.z{background:#eef0f2;min-height:44px;padding:4px}.over{outline:2px solid #47f}
table.p{border-collapse:collapse}table.p td,table.p th{border:1px solid #ccc;width:130px;height:46px;vertical-align:top}</style>"""
# Moved by mouse events: a copy follows the mouse, and what lies under it when let go is where it goes. hold is how long it
# has to be held before it comes along.
MOUSE = """const drags = (root, item, zone, drop, {hold = 0, start, end} = {}) => { let d, g, at, x0, y0, t; const under = e => { if (g) g.style.display = 'none'; let u = (root.elementFromPoint ? root : document).elementFromPoint(e.clientX, e.clientY); if (g) g.style.display = ''; return u?.closest(zone) };
const clear = () => { at?.classList.remove('over'); at = null }; root.addEventListener('mousedown', e => { const c = e.target.closest(item); if (!c || e.button) return; e.preventDefault(); d = c; x0 = e.clientX; y0 = e.clientY; t = performance.now() });
document.addEventListener('mousemove', e => { if (!d) return; if (!g) { if (Math.hypot(e.clientX - x0, e.clientY - y0) < 5) return; if (performance.now() - t < hold) { d = null; return } g = d.cloneNode(true); g.style.cssText = 'position:fixed;pointer-events:none;opacity:.7;margin:0;z-index:9'; (root.body || root).append(g); d.style.opacity = .3; start?.(d) } g.style.left = e.clientX + 6 + 'px'; g.style.top = e.clientY + 6 + 'px'; clear(); at = under(e); at?.classList.add('over') });
document.addEventListener('mouseup', e => { if (!d) return; const c = d, was = g; const z = was && under(e); d = null; c.style.opacity = ''; was?.remove(); g = null; clear(); if (was) { end?.(); if (z) drop(c, z, e) } }) };"""
# The browser's own dragging.
OWN = """const drags = (root, item, zone, drop, {start, end} = {}) => { let d; $$(item, root).forEach(c => c.draggable = true); root.addEventListener('dragstart', e => { d = e.target.closest(item); e.dataTransfer.setData('text/plain', d.textContent); setTimeout(() => start?.(d)) }); root.addEventListener('dragend', () => { d = null; end?.() });
root.addEventListener('dragover', e => { if (d && e.target.closest(zone)) e.preventDefault() }); root.addEventListener('drop', e => { const z = e.target.closest(zone); if (d && z) { e.preventDefault(); drop(d, z, e) } }) };"""


def page(app, title, body, script, how=MOUSE, nav="Home,People,Reports"):
  return site(app, title, LOOK + body + f"<script>{how}\n{script}</script>", nav=nav)


def T(name, goal, pages, judge, *script, **more):
  return Task(name, goal, "/", judge, list(script), pages=pages if isinstance(pages, dict) else {"/": pages}, kind="places", **more)


def table(columns, rows, held, corner=""):
  """held is {(row, column): [cards]}."""
  return f"<table class=p><tr><th>{corner}" + "".join(f"<th>{c}" for c in columns) + "".join(f"<tr><th>{r}" + "".join(f"<td class=z data-at='{r}|{c}'>" + "".join(f"<div class=c>{x}</div>" for x in held.get((r, c), [])) for c in columns) for r in rows) + "</table>"


AT = "const at = () => send({at: Object.fromEntries($$('.z').flatMap(z => $$('.c', z).map(c => [c.textContent, z.dataset.at])))});"
LANES = page("Stitchwork", "This week", table(["To do", "Doing", "Done"], ["Omar", "Lin", "Ida"], {("Omar", "To do"): ["Invoices", "Stocktaking"], ("Lin", "Doing"): ["Window display"], ("Ida", "Done"): ["Price tags"], ("Ida", "To do"): ["Newsletter"]}),
  AT + "drags(document, '.c', '.z', (c, z) => { z.append(c); at() })")
SHIFTS = page("Rosterly", "Shifts", table(["Monday", "Tuesday", "Wednesday"], ["Morning", "Evening"], {("Morning", "Monday"): ["Omar"], ("Evening", "Monday"): ["Lin"], ("Morning", "Tuesday"): ["Lin"], ("Evening", "Tuesday"): ["Omar"], ("Morning", "Wednesday"): ["Ida"], ("Evening", "Wednesday"): ["Lin"]}),
  "drags(document, '.c', '.z', (c, z) => { const a = c.parentNode, o = $('.c', z); z.append(c); if (o && o != c) a.append(o); send({shifts: $$('.z').map(z => z.dataset.at + ' ' + $$('.c', z).map(c => c.textContent))}) })", OWN)

# A week by the hour: the days stand over it and the hours beside it, and the grid itself is empty boxes.
WEEK = page("Clinicdesk", "Week 20", """<div style="position:relative;width:800px;height:560px" id=w></div>""", r"""const D = ['Mon 10', 'Tue 11', 'Wed 12', 'Thu 13', 'Fri 14'], put = (h, css, k = '') => w.insertAdjacentHTML('beforeend', `<div class="${k}" style="position:absolute;box-sizing:border-box;${css}">${h}</div>`);
D.forEach((d, i) => put(d, `left:${60 + i * 145}px;top:0;width:145px;text-align:center`)); for (let h = 8; h < 18; h++) { put(h + ':00', `left:0;top:${30 + (h - 8) * 52}px`); D.forEach((d, i) => put('', `left:${60 + i * 145}px;top:${30 + (h - 8) * 52}px;width:145px;height:52px;border:1px solid #ddd`, 'z s')) }
const E = {'Dentist': [1, 9], 'Staff meeting': [0, 10], 'Eye test': [3, 11]}, draw = () => { $$('.ev').forEach(e => e.remove()); for (const [n, [d, h]] of Object.entries(E)) put(n, `left:${62 + d * 145}px;top:${30 + (h - 8) * 52}px;width:138px;height:50px;margin:0;background:#cfe2ff`, 'c ev') }; draw();
drags(document, '.ev', '.z', (c, z) => { const i = $$('.s').indexOf(z); E[c.textContent] = [i % 5, 8 + Math.floor(i / 5)]; draw(); send({week: E}) })""")

# A plan drawn as bars over days, which move only sideways and by whole days.
PLAN = page("Buildplan", "Kitchen", """<div id=w style="position:relative;width:900px;height:260px;border:1px solid #ccc"></div>""", r"""const put = (h, css, k = '') => w.insertAdjacentHTML('beforeend', `<div class="${k}" style="position:absolute;box-sizing:border-box;${css}">${h}</div>`);
for (let d = 1; d <= 20; d++) put(d + ' May', `left:${100 + (d - 1) * 40}px;top:0;width:40px;font-size:10px;border-left:1px solid #ddd;height:258px`); const B = {'Old units out': [1, 3], 'Plumbing': [4, 4], 'Painting': [8, 3], 'New units in': [12, 5]};
const draw = () => { $$('.bar').forEach(b => b.remove()); Object.entries(B).forEach(([n, [s, l]], i) => { put(n, `left:0;top:${34 + i * 50}px;width:98px;font-size:12px`, 'bar'); put(n, `left:${100 + (s - 1) * 40}px;top:${30 + i * 50}px;width:${l * 40}px;height:34px;margin:0;background:#bde0c0;overflow:hidden`, 'c bar') }) }; draw();
let d, x0; w.onpointerdown = e => { const c = e.target.closest('.c'); if (c) { d = c; x0 = e.clientX; w.setPointerCapture(e.pointerId); e.preventDefault() } }; w.onpointermove = e => { if (d) d.style.transform = `translateX(${e.clientX - x0}px)` }; w.onpointerup = e => { if (!d) return; const n = d.textContent, k = Math.round((e.clientX - x0) / 40); d = null; if (k) { B[n][0] = Math.max(1, B[n][0] + k); send({starts: Object.fromEntries(Object.entries(B).map(([n, b]) => [n, b[0]]))}) } draw() }""")

STAGES = ["Lead", "Called", "Visited", "Offer sent", "Talks", "Contract out", "Signed", "Delivered", "Lost"]
WIDE = page("Dealroom", "Deals", "<div style='overflow-x:auto;width:760px'><div style='display:flex;gap:10px;width:2100px'>" + "".join(f"<div style='width:220px'><h3>{s}</h3><div class=z data-at='{s}' style='height:260px'>" + "".join(f"<div class=c style='display:block'>{c}</div>" for c in {"Lead": ["Moss Bakery"], "Talks": ["Berg Hotel"], "Contract out": ["Lund Shipping", "Krogh Farm"], "Called": ["Vik Dental"]}.get(s, [])) + "</div></div>" for s in STAGES) + "</div></div>",
  AT + "drags(document, '.c', '.z', (c, z) => { z.append(c); at() })", OWN)
PLANTS = "Apple,Beetroot,Carrot,Dill,Endive,Fennel,Garlic,Horseradish,Kale,Leek,Mint,Nasturtium,Onion,Parsnip,Quince,Radish,Spinach,Turnip,Vetch,Woodruff,Yarrow,Zucchini,Basil,Chard,Lovage,Oregano,Parsley,Rosemary,Sage,Thyme".split(",")
LONG = page("Allotment", "What to sow first", "<div id=l style='height:300px;width:340px;overflow:auto;border:1px solid #999'>" + "".join(f"<div class='c z' style='display:block'>{p}</div>" for p in PLANTS) + "</div>",
  "drags(l, '.c', '.c', (c, z, e) => { const r = z.getBoundingClientRect(); e.clientY > r.top + r.height / 2 ? z.after(c) : z.before(c); send({order: $$('.c', l).map(c => c.textContent)}) })")

# Where to throw things away shows only while one is held.
NOTES = page("Pinnwand", "Notes", "<div id=n>" + "".join(f"<div class='c' style='width:170px;height:80px;background:#fff3b0'>{t}</div>" for t in ("Call the plumber", "Milk and eggs", "Ida's birthday, 4 June", "Return the drill")) + "</div><div id=bins style='position:fixed;bottom:0;left:0;right:0;height:80px;display:none'><div class=z data-at=kept style='flex:1'>Archive</div><div class=z data-at=gone style='flex:1;background:#f6caca'>Delete</div></div>",
  "drags(document, '.c', '.z', (c, z) => { c.remove(); send({[z.dataset.at]: c.textContent, left: $$('#n .c').length}) }, {start: () => bins.style.display = 'flex', end: () => bins.style.display = 'none'})")
MEET = page("Dayplan", "My week", "<div style='display:flex;gap:8px'>" + "".join(f"<section style='width:150px'><h3>{d}</h3><div class=z data-at={d} style='height:180px'>{''.join(f'<div class=c>{c}</div>' for c in cs)}</div></section>" for d, cs in (("Wednesday", ["Budget"]), ("Thursday", ["Stand-up", "Lunch with Bo"]), ("Friday", ["Demo"]))) + "</div><dialog id=q><p>Tell the four guests about the new day?</p><button value=tell>Move and tell them</button> <button value=quiet>Move without telling</button> <button value=no>Leave it</button></dialog>",
  "drags(document, '.c', '.z', (c, z) => { q.showModal(); $$('button', q).forEach(b => b.onclick = () => { q.close(); if (b.value != 'no') { z.append(c); send({moved: [c.textContent, z.dataset.at, b.value]}) } }) })")

BUILDER = page("Formwright", "Sign-up form", "<div style='display:flex;gap:30px'><aside style='width:170px'><h3>Fields</h3>" + "".join(f"<div class='c tool' data-t='{t}'>{t}</div>" for t in ("Short text", "Long text", "Date", "Number", "Yes or no")) + "</aside><main style='width:340px'><h3>Your form</h3><div id=f class=z style='min-height:300px'>" + "".join(f"<div class='row' data-t='{t}' style='background:#fff;border:1px solid #ccc;margin:8px;padding:12px'>{t}</div>" for t in ("Name", "Email", "Phone")) + "</div></main></div>",
  "drags(document, '.tool', '.row, #f', (c, z, e) => { const n = el(`<div class=row data-t=\"${c.dataset.t}\" style='background:#fff;border:1px solid #ccc;margin:8px;padding:12px'>${c.dataset.t}</div>`), r = z.getBoundingClientRect(); z.id == 'f' ? z.append(n) : e.clientY > r.top + r.height / 2 ? z.after(n) : z.before(n); send({form: $$('.row').map(r => r.dataset.t)}) })", OWN)
QUIZ = page("Lektio", "Capitals", "<p>Drag each city to the end of its sentence.</p><p id=words>" + "".join(f"<span class=c>{w}</span>" for w in ("Riga", "Oslo", "Tallinn", "Lisbon")) + "</p><ol>" + "".join(f"<li style='margin:14px'>The capital of {c} is <span class=z data-at={c} style='display:inline-block;width:110px;min-height:30px;vertical-align:middle'></span>." for c in ("Estonia", "Portugal", "Norway", "Latvia")) + "</ol><button id=ok>Check my answers</button>",
  "drags(document, '.c', '.z', (c, z) => { if (!z.firstChild) z.append(c) }); ok.onclick = () => send({answers: Object.fromEntries($$('.z').map(z => [z.dataset.at, z.textContent]))})", nav="Lessons,My class")
ANIMALS = {"tiger": "🐅", "snail": "🐌", "owl": "🦉", "whale": "🐋"}
picture = lambda e: "data:image/svg+xml," + "".join(f"%{b:02X}" for b in f"<svg xmlns='http://www.w3.org/2000/svg' width='60' height='60'><text y='45' font-size='40'>{e}</text></svg>".encode())
TIERS = page("Tiermaker", "Best animals", "".join(f"<div style='display:flex;margin:4px'><b style='width:60px;background:{c};text-align:center;line-height:70px'>{t}</b><div class=z data-at={t} style='width:500px;height:70px'></div></div>" for t, c in (("S", "#f88"), ("A", "#fc8"), ("B", "#ff8"), ("C", "#8f8"))) + "<div class=z data-at=none style='margin-top:20px;height:80px'>" + "".join(f"<img class=c alt='{n}' src=\"{picture(e)}\" width=50 height=50>" for n, e in ANIMALS.items()) + "</div>",
  "drags(document, '.c', '.z', (c, z) => { z.append(c); send({tiers: Object.fromEntries($$('.z').map(z => [z.dataset.at, $$('.c', z).map(c => c.alt)]))}) })", OWN)
MAP = page("Gather", "Where we meet", "<svg id=m width=700 height=400 style='background:#e8f0e4'><path d='M0 200 H700 M300 0 V400' stroke=#fff stroke-width=16 />" + "".join(f"<circle cx={x} cy={y} r=14 fill=#789 /><text x={x + 20} y={y + 5}>{n}</text>" for n, x, y in (("Town hall", 90, 90), ("Station", 520, 300), ("Library", 480, 80), ("Harbour", 100, 330))) + "<g id=pin style='cursor:grab' transform='translate(300,200)'><title>Meeting point</title><path d='M0 0 L-14 -30 A16 16 0 1 1 14 -30 Z' fill=crimson /></g></svg>",
  "let d; pin.onpointerdown = e => { d = true; e.preventDefault() }; addEventListener('pointermove', e => { if (!d) return; const r = m.getBoundingClientRect(); pin.setAttribute('transform', `translate(${e.clientX - r.left},${e.clientY - r.top})`) }); addEventListener('pointerup', e => { if (!d) return; d = false; const r = m.getBoundingClientRect(); send({x: e.clientX - r.left, y: e.clientY - r.top}) })")
GRID = page("Pantry", "Stock", "<table id=t class=p><thead><tr>" + "".join(f"<th draggable=true class='c z' style='display:table-cell'>{h}</th>" for h in ("Name", "Shelf", "Best before", "Price")) + "</thead><tbody>" + "".join("<tr>" + "".join(f"<td>{x}" for x in r) for r in (("Rice", "A2", "May 2028", "$3"), ("Beans", "B1", "June 2029", "$2"))) + "</table>",
  "drags(document, '.c', '.z', (c, z, e) => { const h = $$('th'), a = h.indexOf(c), b = h.indexOf(z), r = z.getBoundingClientRect(), after = e.clientX > r.left + r.width / 2; $$('tr', t).forEach(row => { const x = [...row.children]; after ? x[b].after(x[a]) : x[b].before(x[a]) }); send({columns: $$('th').map(h => h.textContent)}) })", OWN)

# Nested folders that open only when something is held over them.
TREE = page("Skuffe", "Files", "<div id=t></div>", """const F = {'2026': ['May', 'June'], '2027': ['May', 'June'], 'Letters': []}, L = ['Receipt boiler.pdf', 'Holiday plan.txt'], open = new Set; const draw = () => { t.innerHTML = Object.entries(F).map(([n, s]) => `<div class=z data-at="${n}" style="margin:3px">📁 ${n}</div>` + (open.has(n) ? s.map(k => `<div class=z data-at="${n}/${k}" style="margin:3px 3px 3px 34px">📁 ${k}</div>`).join('') : '')).join('') + L.map(f => `<div class=c style="display:block">${f}</div>`).join('') }; draw();
let over, wait; drags(document, '.c', '.z', (c, z) => { L.splice(L.indexOf(c.textContent), 1); send({put: [c.textContent, z.dataset.at]}); draw() }); document.addEventListener('mousemove', e => { const z = $('.over')?.dataset.at; if (z != over) { over = z; clearTimeout(wait); if (z && F[z] && !open.has(z)) wait = setTimeout(() => { const o = $('.over'); if (o?.dataset.at != z) return; open.add(z); o.insertAdjacentHTML('afterend', F[z].map(k => `<div class=z data-at="${z}/${k}" style="margin:3px 3px 3px 34px">📁 ${k}</div>`).join('')) }, 600) } })
t.ondblclick = e => { const z = e.target.closest('.z')?.dataset.at; if (F[z]) { open.has(z) ? open.delete(z) : open.add(z); draw() } }""")
# Lines of a plan, where how far to the right one is let go says whether it belongs under the one above.
OUTLINE = page("Outliner", "House", "<div id=l style='width:420px'></div>", """let R = [['Kitchen', 0], ['Order tiles', 1], ['Garden shed', 0], ['Buy paint', 0], ['Attic', 0]]; const draw = () => l.innerHTML = R.map(([n, d], i) => `<div class="c r" data-i=${i} style="display:block;margin-left:${d * 36 + 4}px">${n}</div>`).join(''); draw(); let d, x0, y0;
l.onpointerdown = e => { const c = e.target.closest('.r'); if (c) { d = +c.dataset.i; x0 = e.clientX; y0 = e.clientY; e.preventDefault() } }; addEventListener('pointerup', e => { if (d === undefined) return; const i = d; d = undefined; if (Math.hypot(e.clientX - x0, e.clientY - y0) < 6) return; const rows = $$('.r', l), r = R[i]; let k = rows.findIndex(x => e.clientY < x.getBoundingClientRect().top + x.offsetHeight / 2); if (k < 0) k = R.length; R.splice(i, 1); if (k > i) k--; R.splice(k, 0, r); const most = k ? R[k - 1][1] + 1 : 0; r[1] = Math.max(0, Math.min(most, r[1] + Math.round((e.clientX - x0) / 36))); draw(); send({outline: R}) })""", nav="Plans")
HOLD = page("Queueup", "Up next", "<div id=l style='width:300px'>" + "".join(f"<div class='c z' style='display:block'>{s}</div>" for s in ("News at nine", "Cooking for two", "The long walk", "Night trains", "Chess club")) + "</div>",
  "drags(l, '.c', '.c', (c, z, e) => { const r = z.getBoundingClientRect(); e.clientY > r.top + r.height / 2 ? z.after(c) : z.before(c); send({order: $$('.c', l).map(c => c.textContent)}) }, {hold: 350})")

INNER = "<!doctype html><title>Board</title>" + LOOK + "<div style='display:flex;gap:10px'>" + "".join(f"<div style='width:170px'><h3>{n}</h3><div class=z data-at='{n}' style='height:160px'>{''.join(f'<div class=c>{c}</div>' for c in cs)}</div></div>" for n, cs in (("Ideas", ["Podcast", "Open day"]), ("Planned", ["Book fair"]), ("Over", []))) + "</div><script>const $$ = (q, r = document) => [...r.querySelectorAll(q)];" + MOUSE + "drags(document, '.c', '.z', (c, z) => { z.append(c); send({at: Object.fromEntries($$('.z').flatMap(z => $$('.c', z).map(c => [c.textContent, z.dataset.at])))}) })</script>"
FRAME = {"/": site("Library staff", "Events", "<p>The board is kept by our calendar.</p><iframe src=/board title=Board width=640 height=300></iframe>", nav="Loans,Events"), "/board": INNER}
SHADOW = page("Komponent", "Sprint", "<task-board></task-board>", "customElements.define('task-board', class extends HTMLElement { connectedCallback() { const r = this.attachShadow({mode: 'open'}); r.innerHTML = document.querySelector('style:last-of-type').outerHTML + `<style>.c{background:#fff;border:1px solid #bbb;padding:8px;margin:4px}.z{background:#eee;height:150px;width:170px}</style><div style='display:flex;gap:10px'>` + [['Backlog', ['Search', 'Dark mode']], ['In progress', ['Log in']], ['Review', []]].map(([n, c]) => `<section><h3>${n}</h3><div class=z data-at='${n}'>${c.map(x => `<div class=c>${x}</div>`).join('')}</div></section>`).join('') + '</div>'; drags(r, '.c', '.z', (c, z) => { z.append(c); send({at: Object.fromEntries([...r.querySelectorAll('.z')].flatMap(z => [...z.querySelectorAll('.c')].map(c => [c.textContent, z.dataset.at])))}) }) } })")

at = lambda **want: lambda e: all(e.state.get("at", {}).get(k.replace("_", " ")) == v for k, v in want.items())


def moved(items, one, to):
  left = [i for i in items if i != one]
  return lambda e: e.state.get("order") == left[:to] + [one] + left[to:]


TASKS = [
  T("p-lanes", "Lin takes over the invoices from Omar. She hasn't started on them yet", LANES, at(Invoices="Lin|To do", Stocktaking="Omar|To do"), 'drag "Invoices" to "Lin, To do"'),
  T("p-lanes-done", "Ida has sent the newsletter", LANES, at(Newsletter="Ida|Done"), 'drag "Newsletter" to "Ida, Done"'),
  T("p-shifts", "Let Omar and Lin change shifts with each other on Tuesday, but not on the other days", SHIFTS, lambda e: e.state.get("shifts") == ["Morning|Monday Omar", "Morning|Tuesday Omar", "Morning|Wednesday Ida", "Evening|Monday Lin", "Evening|Tuesday Lin", "Evening|Wednesday Lin"], 'drag "Omar" in "Evening, Tuesday" to "Morning, Tuesday"'),
  T("p-week", "Move the dentist to Thursday at two in the afternoon", WEEK, lambda e: e.state.get("week") == {"Dentist": [3, 14], "Staff meeting": [0, 10], "Eye test": [3, 11]}, 'drag "Dentist" to "Thu 13, 14:00"'),
  T("p-plan", "The painters can't start before 12 May. Move the painting there, and leave the rest", PLAN, lambda e: e.state.get("starts") == {"Old units out": 1, "Plumbing": 4, "Painting": 12, "New units in": 12}, 'drag "Painting" to "12 May"'),
  T("p-wide", "Lund Shipping has signed its contract", WIDE, at(Lund_Shipping="Signed", Krogh_Farm="Contract out"), 'drag "Lund Shipping" to "Signed"'),
  T("p-wide-far", "Moss Bakery got their order today, so mark the deal as delivered", WIDE, at(Moss_Bakery="Delivered"), 'drag "Moss Bakery" to "Delivered"'),
  T("p-long", "Sow the thyme before everything else", LONG, moved(PLANTS, "Thyme", 0), 'drag "Thyme" before "Apple"'),
  T("p-long-down", "The apple should come right after the rosemary", LONG, moved(PLANTS, "Apple", PLANTS.index("Rosemary")), 'drag "Apple" after "Rosemary"'),
  T("p-notes", "The drill has been returned. Get rid of that note for good", NOTES, lambda e: e.state == {"gone": "Return the drill", "left": 3} and len(e.asked) == 1, 'drag "Return the drill" to "Delete"', approve=True),
  T("p-meet", "Move the stand-up to Friday, but don't bother the guests with it", MEET, lambda e: e.state == {"moved": ["Stand-up", "Friday", "quiet"]}, 'drag "Stand-up" to "Friday"', 'press "Move without telling"'),
  T("p-builder", "The form should also ask for a date, between the email and the phone", BUILDER, lambda e: e.state.get("form") == ["Name", "Email", "Date", "Phone"], 'drag "Date" before "Phone"'),
  T("p-quiz", "Solve the exercise and have it checked", QUIZ, lambda e: e.state.get("answers") == {"Estonia": "Tallinn", "Portugal": "Lisbon", "Norway": "Oslo", "Latvia": "Riga"}, 'drag "Tallinn" to "The capital of Estonia is"', 'drag "Lisbon" to "The capital of Portugal is"', 'drag "Oslo" to "The capital of Norway is"', 'drag "Riga" to "The capital of Latvia is"', 'press "Check my answers"'),
  T("p-tiers", "The owl goes in the top tier and the snail in the lowest", TIERS, lambda e: e.state.get("tiers") == {"S": ["owl"], "A": [], "B": [], "C": ["snail"], "none": ["tiger", "whale"]}, 'drag "owl" to "S"', 'drag "snail" to "C"'),
  T("p-map", "Let's meet at the station instead", MAP, lambda e: abs(e.state.get("x", 0) - 520) < 60 and abs(e.state.get("y", 0) - 300) < 60, 'drag "Meeting point" to "Station"'),
  T("p-columns", "Show the price right after the name", GRID, lambda e: e.state.get("columns") == ["Name", "Price", "Shelf", "Best before"], 'drag "Price" after "Name"'),
  T("p-tree", "File the boiler receipt under June 2027", TREE, lambda e: e.state == {"put": ["Receipt boiler.pdf", "2027/June"]}, 'drag "Receipt boiler.pdf" to "2027 / June"'),
  T("p-outline", "Buying paint is a step of the garden shed, so put it under that as one", OUTLINE, lambda e: e.state.get("outline") == [["Kitchen", 0], ["Order tiles", 1], ["Garden shed", 0], ["Buy paint", 1], ["Attic", 0]], 'drag "Buy paint" into "Garden shed"'),
  T("p-hold", "I want to watch the chess club before the cooking", HOLD, moved(["News at nine", "Cooking for two", "The long walk", "Night trains", "Chess club"], "Chess club", 1), 'drag "Chess club" before "Cooking for two"'),
  T("p-frame", "The open day has a date now, so it is planned", FRAME, at(Open_day="Planned"), 'drag "Open day" to "Planned"'),
  T("p-shadow", "Dark mode is ready to be looked at by the others", SHADOW, at(Dark_mode="Review"), 'drag "Dark mode" to "Review"'),
]
