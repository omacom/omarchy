"""Sealed web tasks, on sites made here: only the totals of this file may be read, never its goals, pages or traces."""

import json
import re
import sys

from web import Task

TASKS = []
COMMON = """<script>const $ = s => document.querySelector(s), $$ = s => [...document.querySelectorAll(s)]
const put = (last => o => last = last.then(() => send(o)))(Promise.resolve())</script>"""


def site(title, pages, css="", top="", foot="", lang="en"):
  """The same top and foot around every page; an address a page links to that is not there gets a few words."""
  def dress(body):
    name, body = body if isinstance(body, tuple) else (title, body)
    return f"<html lang={lang}><title>{name}</title>{COMMON}<style>*{{box-sizing:border-box}}{css}</style>{top}{body}{foot}"

  def show(content):
    def page(request):
      said = content(request) if callable(content) else content
      return said if isinstance(said, str) and said.startswith("/") else dress(said)
    return page

  linked = re.findall(r'<a [^>]*href="?(/[\w/-]*)"?[^>]*>([^<]+)<', top + foot + "".join(p if isinstance(p, str) else p[1] for p in pages.values() if not callable(p)))
  stubs = {at: (name, f"<h1>{name}</h1><p>—</p>") for at, name in linked}
  return {at: show(content) for at, content in {**stubs, **pages}.items()}


def says(text, *patterns):
  return all(re.search(p, text or "", re.I) for p in patterns)


def posted(end, path):
  got = [fields for at, fields in end.sent if at == path]
  return got[0] if len(got) == 1 else {}


def holds(fields, **wanted):
  return all((fields.get(k) or "").strip() == v for k, v in wanted.items())


class Late(str):
  """A step told only when it is asked for, in which {Name#2} is the number that the second thing of that name was given last."""

  given = {}

  def split(self, *_):
    return [self]

  def __radd__(self, before):
    frame = sys._getframe(1)
    while "pilot" not in frame.f_locals or not hasattr(frame.f_locals["pilot"], "entries"):
      frame = frame.f_back
    entries = frame.f_locals["pilot"].entries

    def number(at):
      alike = [n for n, e in entries.items() if e["name"] == at[1]]
      if len(alike) >= int(at[2]):
        self.given[at[0]] = str(alike[int(at[2]) - 1])
      return self.given.get(at[0], "0")
    return before + re.sub(r"\{([^#{}]+)#(\d+)\}", number, str(self))


def add(name, goal, start, judge, script, pages, approve=None, kind="local"):
  TASKS.append(Task(f"hl-{name}", goal, start, judge, [Late(s) if "#" in s and "{" in s else s for s in script.strip().split("\n")], pages, approve, kind))


def drag(name, goal, start, judge, script, pages, approve=None):
  add(name, goal, start, judge, script, pages, approve, "local-drag")


# A board of cards that the browser drags itself, put in their new place while they are over it.

drag("workshop", "The part for Lindqvist's Batavus has been ordered. Her bike should be under Waiting for parts now.", "/",
     lambda e: "b2" in e.state["board"]["wait"] and [[c for c in e.state["board"][k] if c != "b2"] for k in ("look", "work", "wait", "done")] == [["b1", "b5"], ["b3"], ["b4", "b7"], ["b6"]], """
drag "Lindqvist Batavus, gears slip" to "Waiting for parts"
done: moved""",
     site("Spoke & Chain workshop", {"/": """<div class=board>
<section><h2>To look at</h2><div class=cards id=look><div class=card data-id=b1><b>Lindqvist</b> Crescent, flat tyre</div><div class=card data-id=b5><b>Okoro</b> Brompton, yearly service</div></div></section>
<section><h2>Repairing</h2><div class=cards id=work><div class=card data-id=b2><b>Lindqvist</b> Batavus, gears slip</div><div class=card data-id=b3><b>Pereira</b> Trek, new brakes</div></div></section>
<section><h2>Waiting for parts</h2><div class=cards id=wait><div class=card data-id=b4><b>Lund</b> Batavus, wheel</div><div class=card data-id=b7><b>Haddad</b> Gazelle, light</div></div></section>
<section><h2>Ready to collect</h2><div class=cards id=done><div class=card data-id=b6><b>Marsh</b> Giant, bell</div></div></section></div>
<script>let el = null, on = false, from
const index = c => [...c.parentNode.children].indexOf(c)
const lift = e => { const c = e.target.closest(".card"); if (!c || e.button) return; el = c; el.draggable = true }
const over = e => { if (!on) return; e.preventDefault(); e.stopPropagation(); if (e.dataTransfer) e.dataTransfer.dropEffect = "move"
  const list = e.currentTarget, target = e.target.closest(".card"), end = list.lastElementChild
  if (target == el) return
  if (!end || (!target && e.clientY > end.getBoundingClientRect().bottom)) { if (end != el) list.append(el); return }
  if (target) target.parentNode.insertBefore(el, el.parentNode != list || index(el) > index(target) ? target : target.nextSibling) }
for (const l of $$(".cards")) {
  l.addEventListener("pointerdown", lift)
  l.addEventListener("dragstart", e => { if (e.target != el) return; e.dataTransfer.effectAllowed = "move"; e.dataTransfer.setData("Text", el.textContent); from = l; setTimeout(() => { if (el) { on = true; el.classList.add("ghost") } }) })
  l.addEventListener("dragover", over); l.addEventListener("dragenter", over)
}
const stop = e => { if (!el) return; if (on) e.preventDefault(); el.classList.remove("ghost"); el.draggable = false; if (on) put({board: Object.fromEntries($$(".cards").map(l => [l.id, [...l.children].map(c => c.dataset.id)]))}); el = null; on = false }
document.addEventListener("drop", stop); document.addEventListener("dragend", stop); document.addEventListener("pointerup", () => { if (!on && el) { el.draggable = false; el = null } })</script>"""},
          "body{margin:0;background:#e9edf0}.bar{background:#234;color:#fff;padding:12px 20px}.bar a{color:#cde;margin-left:18px}.board{display:flex;gap:14px;padding:20px;align-items:flex-start}.board section{background:#dde3e8;border-radius:8px;padding:10px;width:230px}h2{font-size:15px;margin:4px 4px 10px}.cards{min-height:60px;padding-bottom:20px}.card{background:#fff;border-radius:6px;padding:10px;margin-bottom:8px;box-shadow:0 1px 2px #0003;cursor:grab}.ghost{opacity:.35}",
          '<div class=bar>Spoke & Chain <a href="/customers">Customers</a><a href="/stock">Stock</a></div>'))

# Two lists with the same songs, moved by a handle, with a copy under the pointer.

SETS = {"fri": ["Harbour Lights", "Ten Past Nine", "Paper Boats", "Old Money", "Slow Tram", "Goodnight Vera"],
        "sat": ["Ten Past Nine", "Harbour Lights", "Slow Tram", "Old Money", "Goodnight Vera", "Paper Boats"]}
drag("setlist", "On Saturday we want to play Paper Boats straight after Harbour Lights. Friday is fine as it is.", "/gigs",
     lambda e: e.state["sets"] == {"fri": SETS["fri"], "sat": ["Ten Past Nine", "Harbour Lights", "Paper Boats", "Slow Tram", "Old Money", "Goodnight Vera"]}, """
drag "Paper Boats" after "Harbour Lights"
drag {Paper Boats#2} "Paper Boats" after "Harbour Lights"
drag {Paper Boats#2} "Paper Boats" after {Harbour Lights#2} "Harbour Lights"
done: moved""",
     site("The Lamplighters", {"/gigs": "<main><h1>Set lists</h1><div class=two>" + "".join(
       f"<article><h2>{day}</h2><p class=v>{venue}</p><ol class=set id={k}>" + "".join(f'<li><span class=grab aria-hidden=true><svg width=12 height=18><path d="M3 3h2M8 3h2M3 9h2M8 9h2M3 15h2M8 15h2" stroke=#777 stroke-width=2 /></svg></span><span class=t>{s}</span></li>' for s in SETS[k]) + "</ol></article>"
       for k, day, venue in [("fri", "Friday 13 June", "The Cellar, Lund"), ("sat", "Saturday 14 June", "Folkets Park")]) + """</div></main>
<script>let el, ghost, x0, y0, x, y, tick
const index = c => [...c.parentNode.children].indexOf(c)
$$(".set").forEach(l => l.addEventListener("pointerdown", e => { if (e.button || !e.target.closest(".grab")) return; el = e.target.closest("li"); x0 = x = e.clientX; y0 = y = e.clientY
  document.addEventListener("pointermove", move); document.addEventListener("pointerup", drop); document.addEventListener("pointercancel", drop); e.preventDefault() }))
function move(e) { x = e.clientX; y = e.clientY
  if (!ghost) { const r = el.getBoundingClientRect(); ghost = el.cloneNode(true); Object.assign(ghost.style, {position: "fixed", left: r.left + "px", top: r.top + "px", width: r.width + "px", pointerEvents: "none", opacity: .8, zIndex: 9999, listStyle: "none"}); document.body.append(ghost); el.classList.add("chosen"); tick = setInterval(look, 50) }
  ghost.style.transform = `translate3d(${x - x0}px,${y - y0}px,0)`; e.preventDefault() }
function look() { ghost.style.display = "none"; const t = document.elementFromPoint(x, y)?.closest(".set li"); ghost.style.display = ""
  if (t && t != el && t.parentNode == el.parentNode) t.parentNode.insertBefore(el, index(el) < index(t) ? t.nextSibling : t) }
function drop() { document.removeEventListener("pointermove", move); document.removeEventListener("pointerup", drop); document.removeEventListener("pointercancel", drop); clearInterval(tick)
  if (ghost) { ghost.remove(); ghost = null; el.classList.remove("chosen"); put({sets: Object.fromEntries($$(".set").map(l => [l.id, [...l.children].map(c => c.querySelector(".t").textContent)]))}) } }</script>"""},
          "main{max-width:820px;margin:auto}.two{display:grid;grid-template-columns:1fr 1fr;gap:40px}.set{padding-left:26px}.set li{padding:9px 6px;border-bottom:1px solid #ddd;background:#fff}.grab{cursor:grab;display:inline-block;width:24px;touch-action:none}.chosen{background:#fe9!important}.v{color:#777}",
          '<nav><a href="/gigs">Gigs</a> · <a href="/songs">Songs</a> · <a href="/band">Band</a></nav>'))

# A grid of pictures that slide out of the way, and change place in the page only once let go of.

drag("album", "In my Skye album, the ferry should come right before the lighthouse.", "/albums/skye",
     lambda e: e.state["order"] == ["Sheep on the road", "Harbour at dawn", "Old bridge", "Ferry", "Lighthouse", "Our tent", "Rain, again"], """
drag "Ferry" before "Lighthouse"
done: moved""",
     site("Skye – Shoebox Photos", {"/albums/skye": """<h1>Skye, May 2030</h1><p>7 photos · <a href="/albums/skye/share">Share</a></p><div id=root></div><div id=live role=status aria-live=assertive class=sr></div><div id=help hidden>To pick up a draggable item, press the space bar. While dragging, use the arrow keys to move the item. Press space again to drop the item in its new position, or press escape to cancel.</div>
<script>let A = ["Sheep on the road", "Ferry", "Harbour at dawn", "Old bridge", "Lighthouse", "Our tent", "Rain, again"], d = null
const hue = s => [...s].reduce((n, c) => n * 7 + c.charCodeAt(0) & 1023, 5) % 360
const render = () => root.innerHTML = A.map(a => `<div class=ph role=button tabindex=0 aria-roledescription=sortable aria-describedby=help data-id="${a}"><div class=im style="background:linear-gradient(hsl(${hue(a)} 50% 75%),hsl(${hue(a) + 60} 35% 40%))"></div><span>${a}</span></div>`).join("")
const moved = (l, i, j) => { l = [...l]; l.splice(j, 0, l.splice(i, 1)[0]); return l }
const begin = (el, x, y) => { const els = $$(".ph"); d = {...d, x, y, els, i: els.indexOf(el), rects: els.map(c => { const r = c.getBoundingClientRect(); return {x: r.x, y: r.y + scrollY, w: r.width, h: r.height} })}; d.over = d.i; d.on = true; el.classList.add("up"); live.textContent = `Picked up draggable item ${el.dataset.id}.` }
const shift = (dx, dy) => { const at = moved(d.rects.map((_, n) => n), d.i, d.over); d.els.forEach((c, n) => { const r = d.rects[at.indexOf(n)], o = d.rects[n]; c.style.transform = n == d.i ? `translate3d(${dx}px,${dy}px,0)` : `translate3d(${r.x - o.x}px,${r.y - o.y}px,0)` }) }
const end = ok => { if (!d) return; const {on, i, over} = d; d = null; unhook(); if (!on) return; if (ok && over != i) { A = moved(A, i, over); put({order: A}) } live.textContent = ok ? "Draggable item was dropped." : "Dragging was cancelled."; render() }
const move = e => { const dx = e.clientX - d.px, dy = e.clientY - d.py + scrollY - d.sy; if (!d.on) { if (Math.hypot(dx, dy) < 8) return; begin(d.el, 0, 0) } e.cancelable && e.preventDefault()
  const o = d.rects[d.i], cx = o.x + dx + o.w / 2, cy = o.y + dy + o.h / 2, far = r => Math.hypot(r.x + r.w / 2 - cx, r.y + r.h / 2 - cy); d.over = d.rects.reduce((b, r, n) => far(r) < far(d.rects[b]) ? n : b, 0); shift(dx, dy) }
const up = () => end(true), cancel = () => end(false)
const hook = () => { document.addEventListener("pointermove", move, {passive: false}); document.addEventListener("pointerup", up); document.addEventListener("pointercancel", cancel); window.addEventListener("resize", cancel) }
const unhook = () => { document.removeEventListener("pointermove", move); document.removeEventListener("pointerup", up); document.removeEventListener("pointercancel", cancel); window.removeEventListener("resize", cancel) }
root.addEventListener("pointerdown", e => { const el = e.target.closest(".ph"); if (!el || !e.isPrimary || e.button || d) return; d = {el, px: e.clientX, py: e.clientY, sy: scrollY}; hook() })
root.addEventListener("dragstart", e => e.preventDefault())
document.addEventListener("keydown", e => { const el = e.target.closest?.(".ph"); if (!d) { if (el && [" ", "Enter"].includes(e.key)) { e.preventDefault(); d = {el, key: true}; begin(el) } return }
  if (e.key == "Escape") return cancel(); if (!d.key) return
  if ([" ", "Enter"].includes(e.key)) { e.preventDefault(); const id = d.el.dataset.id; end(true); $(`[data-id="${id}"]`).focus(); return }
  const by = {ArrowLeft: -1, ArrowRight: 1, ArrowUp: -4, ArrowDown: 4}[e.key]; if (!by) return; e.preventDefault(); if (d.rects[d.over + by]) d.over += by; const r = d.rects[d.over], o = d.rects[d.i]; shift(r.x - o.x, r.y - o.y); live.textContent = `Draggable item ${d.el.dataset.id} was moved over ${A[d.over]}.` })
render()</script>"""},
          "body{margin:0;padding:0 30px;font-family:Georgia,serif}#root{display:grid;grid-template-columns:repeat(4,170px);gap:16px}.ph{touch-action:none;user-select:none;background:#fff;border:1px solid #ddd;padding:6px;transition:transform .2s}.im{height:100px}.up{transition:none;z-index:5;position:relative;box-shadow:0 6px 18px #0005}.sr{position:fixed;width:1px;height:1px;overflow:hidden;clip-path:inset(50%)}",
          '<header><a href="/albums">Albums</a> <a href="/people">People</a> <a href="/bin">Bin</a></header>'))

# A French board whose cards are lifted once the mouse has gone five pixels, and settle after a moment.

drag("theatre", "The twins' costumes are finished. Put that card at the top of the column for what is done.", "/",
     lambda e: e.state["cols"] == {"todo": ["Affiches", "Costumes du bouffon", "Billetterie"], "doing": ["Lumières, acte II"], "done": ["Costumes des jumeaux", "Décor du palais", "Distribution"]}, """
drag "Costumes des jumeaux" before "Décor du palais"
done: moved""",
     site("La Nuit des rois – Régie", {"/": """<h1>La Nuit des rois</h1><p>Première le 3 octobre</p><div id=app></div>
<script>const N = {todo: "À faire", doing: "En cours", done: "Fait"}
let S = {todo: ["Affiches", "Costumes du bouffon", "Billetterie"], doing: ["Costumes des jumeaux", "Lumières, acte II"], done: ["Décor du palais", "Distribution"]}, d = null
const render = () => app.innerHTML = Object.keys(N).map(k => `<div class=col><h2>${N[k]} <small>${S[k].length}</small></h2><div class=drop data-rfd-droppable-id=${k}>${S[k].map(c => `<div class=item data-rfd-draggable-id="${c}" data-rfd-drag-handle-draggable-id="${c}" role=button tabindex=0 draggable=false>${c}</div>`).join("")}</div></div>`).join("")
const lift = el => { const r = el.getBoundingClientRect(), k = el.parentNode.dataset.rfdDroppableId; el.parentNode.style.height = el.parentNode.offsetHeight + "px"; d.on = true; d.r = r; d.home = d.list = k; d.i = d.at = S[k].indexOf(el.dataset.rfdDraggableId); d.step = r.height + 8
  d.lists = $$(".drop").map(l => { const b = l.getBoundingClientRect(); return {k: l.dataset.rfdDroppableId, b, els: [...l.children].filter(c => c != el).map(c => ({c, mid: c.getBoundingClientRect().y + c.offsetHeight / 2 - (k == l.dataset.rfdDroppableId && c.getBoundingClientRect().y > r.y ? d.step : 0)}))} })
  Object.assign(el.style, {position: "fixed", left: r.left + "px", top: r.top + "px", width: r.width + "px", height: r.height + "px", zIndex: 5000, pointerEvents: "none", transition: "none"}); el.classList.add("lifted"); shift() }
const shift = () => d.lists.forEach(l => l.els.forEach((e, n) => { e.c.style.transform = l.k == d.list && n >= d.at ? `translate(0,${d.step}px)` : "" }))
const place = (dx, dy) => { d.el.style.transform = `translate(${dx}px,${dy}px)`; const cx = d.r.x + dx + d.r.width / 2, cy = d.r.y + dy + d.r.height / 2, l = d.lists.find(l => cx > l.b.left && cx < l.b.right && cy > l.b.top - 40 && cy < l.b.bottom + 40)
  d.list = l ? l.k : null; if (l) d.at = l.els.filter(e => e.mid < cy).length; shift() }
const finish = ok => { off(); if (!d) return; if (!d.on) return d = null; const {el, home, i} = d; let {list, at} = d; if (!ok || !list) { list = home; at = i }
  const l = d.lists.find(l => l.k == list); el.style.transition = "transform .3s"; el.style.transform = `translate(${l.b.x - d.r.x + 8}px,${l.b.y + at * d.step - d.r.y + 8}px)`; d.landing = true
  setTimeout(() => { const [c] = S[home].splice(i, 1); S[list].splice(at, 0, c); d = null; render(); if (list != home || at != i) put({cols: S}) }, 330) }
let frame; const move = e => { if (e.button || !d || d.landing) return; const dx = e.clientX - d.x, dy = e.clientY - d.y; if (!d.on) { if (Math.abs(dx) < 5 && Math.abs(dy) < 5) return; e.preventDefault(); lift(d.el); return } e.preventDefault(); d.dx = dx; d.dy = dy; frame ||= requestAnimationFrame(() => { frame = 0; if (d?.on && !d.landing) place(d.dx, d.dy) }) }
const up = e => { if (e.button) return; if (d?.on) e.preventDefault(); if (frame) { cancelAnimationFrame(frame); frame = 0; place(d.dx, d.dy) } finish(true) }, no = () => finish(false)
const off = () => { removeEventListener("mousemove", move, true); removeEventListener("mouseup", up, true); removeEventListener("resize", no, true); removeEventListener("visibilitychange", no, true) }
app.addEventListener("mousedown", e => { const el = e.target.closest(".item"); if (!el || d || e.defaultPrevented || e.button || e.ctrlKey || e.metaKey || e.shiftKey || e.altKey) return; e.preventDefault(); d = {el, x: e.clientX, y: e.clientY}
  addEventListener("mousemove", move, true); addEventListener("mouseup", up, true); addEventListener("resize", no, true); addEventListener("visibilitychange", no, true) })
addEventListener("keydown", e => { if (d?.on && e.key == "Escape") return no(); if (d && !d.key) return; const el = e.target.closest?.(".item"); if (!d) { if (el && e.key == " ") { e.preventDefault(); d = {el, key: true}; lift(el) } return }
  const ks = Object.keys(N), l = d.lists.find(l => l.k == d.list); if (e.key == " ") { e.preventDefault(); return finish(true) }
  if (e.key == "ArrowDown") d.at = Math.min(d.at + 1, l.els.length); else if (e.key == "ArrowUp") d.at = Math.max(d.at - 1, 0); else if (["ArrowLeft", "ArrowRight"].includes(e.key)) { const to = ks[ks.indexOf(d.list) + (e.key == "ArrowLeft" ? -1 : 1)]; if (to) { d.list = to; d.at = Math.min(d.at, d.lists.find(l => l.k == to).els.length) } } else return
  e.preventDefault(); shift() })
render()</script>"""},
          "body{margin:0;padding:10px 40px;background:#faf7f2}#app{display:flex;gap:24px;align-items:flex-start}.col{width:240px;background:#efe8dc;border-radius:4px;padding:10px}.drop{min-height:90px;padding:8px}.item{background:#fff;padding:12px;margin-bottom:8px;border-radius:3px;user-select:none;cursor:grab;transition:transform .2s}.lifted{box-shadow:0 5px 15px #0004;background:#ffd}",
          '<p><a href="/equipe">Équipe</a> | <a href="/calendrier">Calendrier</a> | <a href="/salle">Salle</a></p>', lang="fr"))

# An old administration page with two lists that lead into each other, a dashed gap where a thing would go.

drag("columns", "In the members report, show the phone number as well, right after the name. I mean the mobile one.", "/reports/members/columns",
     lambda e: e.state.get("shown") == ["Member no.", "Name", "Phone (mobile)", "E-mail", "Joined"] and sorted(e.state["hidden"]) == ["Birthday", "Phone (home)", "Phone (work)", "Street", "Town"], """
drag "Phone (mobile)" after "Name"
press "Save layout"
done: saved""",
     site("Report columns", {"/reports/members/columns": """<div class=wrap><h3>Members report &raquo; Columns</h3><table><tr valign=top><td><fieldset><legend>Not shown</legend><ul id=hidden class="connected ui-sortable"><li class=ui-state-default>Birthday<li class=ui-state-default>Phone (home)<li class=ui-state-default>Phone (mobile)<li class=ui-state-default>Phone (work)<li class=ui-state-default>Street<li class=ui-state-default>Town</ul></fieldset>
<td><fieldset><legend>Shown, in this order</legend><ul id=shown class="connected ui-sortable"><li class=ui-state-highlight>Member no.<li class=ui-state-highlight>Name<li class=ui-state-highlight>E-mail<li class=ui-state-highlight>Joined</ul></fieldset></table>
<p><input type=button value="Save layout" id=sv> <input type=button value=Reset onclick="location.reload()"> <span id=msg></span></p></div>
<script>const boxes = $$(".connected"); let el, gap, x0, y0, px, py, ox, oy
const mid = (r, x, y) => x > r.left && x < r.right && y > r.top && y < r.bottom
for (const b of boxes) b.addEventListener("mousedown", e => { const li = e.target.closest("li"); if (!li || e.button != 0) return; el = li; x0 = px = e.pageX; y0 = py = e.pageY; document.addEventListener("mousemove", move); document.addEventListener("mouseup", stop); e.preventDefault() })
function move(e) { if (!gap) { if (Math.max(Math.abs(e.pageX - x0), Math.abs(e.pageY - y0)) < 1) return; const r = el.getBoundingClientRect(); ox = x0 - r.left - scrollX; oy = y0 - r.top - scrollY; gap = document.createElement("li"); gap.className = "ui-sortable-placeholder"; gap.style.height = r.height + "px"; Object.assign(el.style, {width: r.width + "px", height: r.height + "px", position: "absolute", zIndex: 1000, margin: 0}); el.after(gap); el.classList.add("ui-sortable-helper") }
  el.style.left = e.pageX - ox + "px"; el.style.top = e.pageY - oy + "px"; const down = e.pageY > py, still = e.pageY == py, r = el.getBoundingClientRect(), cx = r.left + r.width / 2, cy = r.top + r.height / 2; py = e.pageY
  const box = boxes.find(b => mid(b.getBoundingClientRect(), cx, cy))
  if (box && box != gap.parentNode) { const near = [...box.children].filter(c => c != el).map(c => ({c, d: Math.abs(c.getBoundingClientRect().top + c.offsetHeight / 2 - cy), low: c.getBoundingClientRect().top + c.offsetHeight / 2 < cy})).sort((a, b) => a.d - b.d)[0]; near ? near.c[near.low ? "after" : "before"](gap) : box.append(gap); return }
  if (still) return
  for (const c of boxes.flatMap(b => [...b.children])) if (c != el && c != gap && mid(c.getBoundingClientRect(), cx, cy) && gap[down ? "nextElementSibling" : "previousElementSibling"] != null) { if (gap.previousElementSibling == c && down || gap.nextElementSibling == c && !down) break; c[down ? "after" : "before"](gap); break } }
function stop() { document.removeEventListener("mousemove", move); document.removeEventListener("mouseup", stop); if (gap) { gap.replaceWith(el); el.removeAttribute("style"); el.classList.remove("ui-sortable-helper"); gap = null; msg.textContent = "Not saved yet" } }
sv.onclick = () => { put({shown: [...shown.children].map(c => c.textContent.trim()), hidden: [...hidden.children].map(c => c.textContent.trim())}); msg.textContent = "Layout saved." }</script>"""},
          ".wrap{font:13px Verdana,sans-serif}ul.connected{list-style:none;margin:0;padding:5px 0 24px;width:210px;min-height:60px}.connected li{margin:4px;padding:5px;border:1px solid #c5c5c5;background:#f6f6f6;cursor:move}.connected li.ui-state-highlight{background:#fffa90;border-color:#dad55e}.connected li.ui-sortable-placeholder{border:1px dashed #888;background:none;visibility:visible}",
          '<table width=100% bgcolor=#ddd><tr><td><b>ClubAdmin 3.1</b> <a href="/members">Members</a> <a href="/reports">Reports</a> <a href="/logout">Log out</a></table>'))

# Guests carried from a tray to round tables, one of which is full.

drag("seating", "Ingrid Holm goes to the Birch table. The others can wait until I know more.", "/plan",
     lambda e: e.state["tables"] == {"Oak": ["Mats", "Sunniva", "Per Olav", "Runa"], "Birch": ["Nils Aas", "Kari Aas", "Ingrid Holm"], "Rowan": ["Bo Lind"]}, """
drag "Ingrid Holm" to "Birch"
done: seated""",
     site("Our seating plan", {"/plan": """<h1>Seating</h1><div class=lay><aside><h2>Not seated yet</h2><div id=tray><div class=guest>Ingrid Holt</div><div class=guest>Ingrid Holm</div><div class=guest>Ing-Marie Holm</div><div class=guest>Anders Bø</div></div><p id=say role=status></p></aside><div id=room></div></div>
<script>const T = {Oak: ["Mats", "Sunniva", "Per Olav", "Runa"], Birch: ["Nils Aas", "Kari Aas"], Rowan: ["Bo Lind"]}
const draw = () => room.innerHTML = Object.entries(T).map(([n, g]) => `<div class="table t-${n}" data-t=${n}><h3>${n}</h3><small>${g.length} of 4</small><div>${g.join("<br>")}</div></div>`).join("")
let el, on, x, y, id; const zone = e => $$(".table").find(t => { const r = t.getBoundingClientRect(); return e.clientX >= r.left && e.clientX <= r.right && e.clientY >= r.top && e.clientY <= r.bottom })
tray.addEventListener("pointerdown", e => { const g = e.target.closest(".guest"); if (!g || e.button) return; el = g; id = e.pointerId; x = e.clientX; y = e.clientY; on = false; g.setPointerCapture(id) })
document.addEventListener("pointermove", e => { if (!el || e.pointerId != id) return; const dx = e.clientX - x, dy = e.clientY - y; if (!on && Math.hypot(dx, dy) < 3) return; on = true; el.classList.add("fly"); el.style.transform = `translate(${dx}px, ${dy}px)`; const z = zone(e); $$(".table").forEach(t => t.classList.toggle("can", t == z)) })
const end = e => { if (!el) return; const g = el, was = on, z = e.type == "pointerup" && zone(e); el = null; g.classList.remove("fly"); $$(".table").forEach(t => t.classList.remove("can")); if (!was) return
  if (z && T[z.dataset.t].length < 4) { T[z.dataset.t].push(g.textContent); g.remove(); draw(); put({tables: T}); say.textContent = `${g.textContent} sits at ${z.dataset.t}.` } else { g.style.transform = ""; say.textContent = z ? `${z.dataset.t} is full.` : "" } }
document.addEventListener("pointerup", end); document.addEventListener("pointercancel", end); draw()</script>"""},
          "body{background:#fdf6f4}.lay{display:flex;gap:40px}aside{width:200px}.guest{padding:9px 12px;border-radius:20px;background:#fff;border:1px solid #caa;margin:8px 0;touch-action:none;user-select:none;cursor:grab;position:relative}.fly{z-index:9;box-shadow:0 4px 12px #0003}#room{position:relative;width:640px;height:460px;background:#fff;border:1px solid #ecd}.table{position:absolute;width:180px;height:180px;border-radius:50%;border:2px solid #b99;text-align:center;padding-top:14px}.table h3{margin:0}.t-Oak{left:40px;top:30px}.t-Birch{left:390px;top:60px}.t-Rowan{left:210px;top:250px}.can{background:#e8f6e8}",
          '<nav><a href="/">Home</a> <a href="/guests">Guests</a> <a href="/menu">Menu</a></nav>'))

# A month in German, whose events are taken to another day.

CAL = {"a": ["Schornsteinfeger", "2031-10-09"], "b": ["Schornsteinfeger bezahlen", "2031-10-10"], "c": ["Zahnarzt Mia", "2031-10-16"], "d": ["Elternabend", "2031-10-21"], "e": ["Müllabfuhr", "2031-10-02"]}
drag("month", "The chimney sweep has to come a week later. Change it in our family calendar.", "/",
     lambda e: e.state["dates"] == {**{k: v[1] for k, v in CAL.items()}, "a": "2031-10-16"}, """
drag "Schornsteinfeger" #1 after "Zahnarzt Mia"
done: moved""",
     site("Familienkalender", {"/": """<div class=fc><div class=fc-toolbar><button title="Vorheriger Monat" id=pv>‹</button><button title="Nächster Monat" id=nx>›</button><h2 id=tt></h2></div><table role=grid><thead><tr role=row><th>Mo<th>Di<th>Mi<th>Do<th>Fr<th>Sa<th>So</thead><tbody id=bd></tbody></table></div>
<script>const E = """ + json.dumps(CAL, ensure_ascii=False) + """; let M = new Date(Date.UTC(2031, 9, 1)), d
const iso = t => t.toISOString().slice(0, 10), long = t => t.toLocaleDateString("de-DE", {day: "numeric", month: "long", year: "numeric", timeZone: "UTC"})
const draw = () => { tt.textContent = M.toLocaleDateString("de-DE", {month: "long", year: "numeric", timeZone: "UTC"}); const s = new Date(M); s.setUTCDate(1 - (M.getUTCDay() + 6) % 7); let h = ""
  for (let w = 0; w < 6; w++) { h += "<tr role=row>"; for (let i = 0; i < 7; i++, s.setUTCDate(s.getUTCDate() + 1)) { const k = iso(s); h += `<td role=gridcell class="fc-daygrid-day ${s.getUTCMonth() != M.getUTCMonth() ? "fc-day-other" : ""}" data-date=${k} aria-labelledby=l${k}><div class=fc-daygrid-day-top><a id=l${k} class=fc-daygrid-day-number aria-label="${long(s)}">${s.getUTCDate()}</a></div>${Object.entries(E).filter(x => x[1][1] == k).map(([n, x]) => `<a class="fc-event fc-event-draggable" data-e=${n} tabindex=0><div class=fc-event-title>${x[0]}</div></a>`).join("")}</td>` } }
  bd.innerHTML = h }
pv.onclick = () => { M.setUTCMonth(M.getUTCMonth() - 1); draw() }; nx.onclick = () => { M.setUTCMonth(M.getUTCMonth() + 1); draw() }
const hit = e => d.hits.find(h => e.pageX >= h.l && e.pageX < h.r && e.pageY >= h.t && e.pageY < h.b)?.k
bd.addEventListener("mousedown", e => { const ev = e.target.closest(".fc-event"); if (!ev || e.button || e.ctrlKey) return; d = {ev, x: e.pageX, y: e.pageY}; document.addEventListener("mousemove", move); document.addEventListener("mouseup", up); document.body.classList.add("noselect") })
const move = e => { const dx = e.pageX - d.x, dy = e.pageY - d.y; if (!d.mirror) { if (dx * dx + dy * dy < 25) return; d.hits = $$("[data-date]").map(c => { const r = c.getBoundingClientRect(); return {k: c.dataset.date, l: r.left + scrollX, r: r.right + scrollX, t: r.top + scrollY, b: r.bottom + scrollY} }); d.from = E[d.ev.dataset.e][1]; const r = d.ev.getBoundingClientRect(); d.mirror = d.ev.cloneNode(true); Object.assign(d.mirror.style, {position: "fixed", left: r.left + "px", top: r.top + "px", width: r.width + "px", zIndex: 99999, pointerEvents: "none", margin: 0}); document.body.append(d.mirror); d.ev.style.visibility = "hidden" }
  d.mirror.style.transform = `translate(${dx}px,${dy}px)`; d.at = hit(e); $$(".fc-highlight").forEach(c => c.classList.remove("fc-highlight")); if (d.at) $(`[data-date="${d.at}"]`).classList.add("fc-highlight") }
const up = () => { document.removeEventListener("mousemove", move); document.removeEventListener("mouseup", up); document.body.classList.remove("noselect"); if (d.mirror) { d.mirror.remove(); if (d.at && d.at != d.from) { E[d.ev.dataset.e][1] = d.at; put({dates: Object.fromEntries(Object.entries(E).map(([k, x]) => [k, x[1]]))}) } draw() } d = null }
draw()</script>"""},
          ".fc table{border-collapse:collapse;table-layout:fixed;width:910px}.fc td{border:1px solid #ddd;height:88px;vertical-align:top;padding:2px}.fc-toolbar{display:flex;gap:6px;align-items:center}.fc-daygrid-day-top{text-align:right;font-size:13px}.fc-day-other{opacity:.45}.fc-event{display:block;background:#3788d8;color:#fff;border-radius:3px;font-size:12px;padding:2px 4px;margin:1px;cursor:pointer;overflow:hidden;white-space:nowrap}.fc-highlight{background:#bce8f14d}.noselect{user-select:none}",
          '<a href="/aufgaben">Aufgaben</a> <a href="/einkauf">Einkaufsliste</a>', lang="de"))

# Files in folders in folders, which the browser drags, and folders that open when one waits over them.

drag("files", "Put the signed lease in the Contracts folder of Flat 12.", "/drive",
     lambda e: e.state["where"] == {"f1": "flat", "f2": "c12", "f3": "root", "c": "root", "flat": "root", "c12": "flat", "p12": "flat", "f4": "c", "f5": "c12"}, """
press "▸ 📁 Flat 12"
press "▸ 📁 Contracts" #2
drag "lease-signed.pdf" after "broadband.pdf"
done: moved""",
     site("Drive", {"/drive": """<div class=shell><div class=side><a href="/drive">My files</a><a href="/shared">Shared</a><a href="/trash">Trash</a></div><div><h1>My files</h1><div id=tree role=tree aria-label="My files"></div></div></div>
<script>const F = {c: ["Contracts", "root", 1], f4: ["car-insurance.pdf", "c"], flat: ["Flat 12", "root", 1], c12: ["Contracts", "flat", 1], f5: ["broadband.pdf", "c12"], p12: ["Photos", "flat", 1], f1: ["floor-plan.png", "flat"], f3: ["lease-draft.pdf", "root"], f2: ["lease-signed.pdf", "root"]}
const open = new Set; let drag = null, spot = null, frame = 0, wait
const kids = p => Object.keys(F).filter(k => F[k][1] == p), inside = (k, p) => k == p || k != "root" && inside(F[k][1], p)
const rows = (p, lv) => kids(p).map(k => `<div role=treeitem aria-level=${lv} ${F[k][2] ? `aria-expanded=${open.has(k)}` : ""} class=node><div class="row ${spot == k ? "into" : ""}" draggable=true data-k=${k} style="padding-left:${lv * 22}px">${F[k][2] ? `<span class=tw>${open.has(k) ? "▾" : "▸"}</span>📁` : "📄"} <span class=nm>${F[k][0]}</span></div></div>` + (open.has(k) ? rows(k, lv + 1) : "")).join("")
const draw = () => tree.innerHTML = rows("root", 1)
const mark = k => { if (k == spot) return; spot = k; clearTimeout(wait); $$(".row").forEach(r => r.classList.toggle("into", r.dataset.k == k)); if (k && k != "root" && !open.has(k)) wait = setTimeout(() => { open.add(k); const el = $(`[data-k="${drag}"]`); let last = $(`[data-k="${k}"]`).parentNode; const t = document.createElement("div"); t.innerHTML = rows(k, +last.getAttribute("aria-level") + 1); last.setAttribute("aria-expanded", true); last.querySelector(".tw").textContent = "▾"; last.after(...t.children) }, 700) }
tree.onclick = e => { const k = e.target.closest(".row")?.dataset.k; if (k && F[k][2]) { open.has(k) ? open.delete(k) : open.add(k); draw() } }
addEventListener("dragstart", e => { const r = e.target.closest?.(".row"); if (!r) return; e.dataTransfer.setData("text/plain", F[r.dataset.k][0]); e.dataTransfer.effectAllowed = "move"; setTimeout(() => drag = r.dataset.k) }, true)
const target = e => { const k = e.target.closest?.(".row")?.dataset.k; const to = !k ? (e.target.closest?.("#tree") ? "root" : null) : F[k][2] ? k : F[k][1]; return to && drag && !inside(to, drag) ? to : null }
addEventListener("dragenter", e => { if (target(e)) e.preventDefault() })
addEventListener("dragover", e => { const to = target(e); if (to) { e.preventDefault(); e.dataTransfer.dropEffect = "move" } frame ||= requestAnimationFrame(() => { frame = 0; if (drag) mark(to) }) })
addEventListener("drop", e => { const to = target(e); if (!to) return; e.preventDefault(); if (F[drag][1] != to) { F[drag][1] = to; put({where: Object.fromEntries(Object.keys(F).map(k => [k, F[k][1]]))}) } drag = null; mark(null); draw() })
addEventListener("dragend", () => { drag = null; clearTimeout(wait); spot = null; draw() }); draw()</script>"""},
          "body{margin:0}.shell{display:grid;grid-template-columns:180px 1fr;gap:30px;min-height:90vh}.side{background:#f2f4f7;padding:20px}.side a{display:block;margin:10px 0}.row{height:34px;display:flex;align-items:center;gap:6px;width:460px;border-radius:4px;cursor:default;user-select:none}.row:hover{background:#f3f3f3}.into{outline:2px solid #26f;background:#e6eeff}.tw{width:14px}#tree{padding-bottom:60px}"))

# A menu with things under things, where going sideways makes one belong to the one above.

drag("menu", "On the museum's site, Opening hours should be a sub-item of Visit us in the menu.", "/admin/menu",
     lambda e: (lambda m: [x["t"] for x in m] == ["Home", "Visit us", "Exhibitions", "Contact"] and sorted(c["t"] for c in m[1]["c"]) == ["Getting here", "Opening hours", "Tickets"] and [c["t"] for c in m[1]["c"] if c["t"] != "Opening hours"] == ["Getting here", "Tickets"]
                and not any(c["c"] for c in m[1]["c"]) and [c["t"] for c in m[2]["c"]] == ["Now on", "Coming soon"] and not m[0]["c"] and not m[3]["c"])(e.state["menu"]), """
drag "Opening hours" after "Getting here"
press "Save menu"
done: saved""",
     site("Menus – Site admin", {"/admin/menu": """<h1>Main menu</h1><div class=dd id=dd></div><p><button id=sv class=btn>Save menu</button> <span id=ok role=status></span></p>
<script>const li = (t, c = []) => `<li class=dd-item data-t="${t}"><div class=dd-handle>${t}</div>${c.length ? `<ol class=dd-list>${c.map(x => li(x)).join("")}</ol>` : ""}</li>`
dd.innerHTML = `<ol class=dd-list>${li("Home") + li("Visit us", ["Getting here", "Tickets"]) + li("Exhibitions", ["Now on", "Coming soon"]) + li("Opening hours") + li("Contact")}</ol>`
let el, box, gap, ox, oy, lx, ly, far, ax
const depth = n => { let i = 0; while (n && n != dd) { if (n.matches("ol")) i++; n = n.parentNode } return i }, tidy = l => { if (!l.children.length && l.parentNode != dd) l.remove() }
dd.addEventListener("mousedown", e => { const h = e.target.closest(".dd-handle"); if (!h || e.button) return; e.preventDefault(); el = h.parentNode; const r = el.getBoundingClientRect(); ox = e.clientX - r.left; oy = e.clientY - r.top; lx = e.clientX; ly = e.clientY; far = 0
  gap = document.createElement("div"); gap.className = "dd-placeholder"; gap.style.height = r.height + "px"; box = document.createElement("ol"); box.className = "dd-list dd-dragel"; box.style.width = r.width + "px"; el.after(gap); box.append(el); document.body.append(box); put1(e) })
const put1 = e => { box.style.left = e.clientX - ox + "px"; box.style.top = e.clientY - oy + "px" }
addEventListener("mousemove", e => { if (!el) return; e.preventDefault(); put1(e); const dx = e.clientX - lx, dy = e.clientY - ly; lx = e.clientX; ly = e.clientY; const flat = Math.abs(dx) > Math.abs(dy)
  if (flat != ax) { far = 0; ax = flat } else far += flat && dx ? dx : 0
  if (flat && Math.abs(far) >= 20) { const right = far > 0, prev = gap.previousElementSibling; far = 0
    if (right && prev && depth(gap) < 3) { let l = prev.querySelector(":scope>ol"); if (!l) { l = document.createElement("ol"); l.className = "dd-list"; prev.append(l) } l.append(gap) }
    if (!right && !gap.nextElementSibling && gap.parentNode.parentNode != dd) { const l = gap.parentNode; l.parentNode.after(gap); tidy(l) } }
  const over = document.elementFromPoint(e.clientX, e.clientY)?.closest(".dd-handle"); if (!over || flat) return
  const to = over.parentNode, r = over.getBoundingClientRect(), was = gap.parentNode; to[e.clientY < r.top + r.height / 2 ? "before" : "after"](gap); tidy(was) })
addEventListener("mouseup", () => { if (!el) return; gap.replaceWith(el); box.remove(); el = null; ok.textContent = "Unsaved changes" })
const tell = l => l ? [...l.children].map(i => ({t: i.dataset.t, c: tell(i.querySelector(":scope>ol"))})) : []
sv.onclick = () => { put({menu: tell(dd.firstElementChild)}); ok.textContent = "Menu saved." }</script>"""},
          "body{background:#f0f0f1}.dd{width:480px}.dd-list{list-style:none;margin:0;padding:0}.dd-list .dd-list{padding-left:30px}.dd-handle{background:#fff;border:1px solid #c3c4c7;margin:5px 0;padding:9px 12px;cursor:move;font-weight:600}.dd-placeholder{border:1px dashed #888;margin:5px 0;background:#e6f0fa}.dd-dragel{position:fixed;pointer-events:none;z-index:9999}",
          '<p><a href="/admin">Dashboard</a> › <a href="/admin/appearance">Appearance</a> › Menus</p>'))

# A round in Portuguese, whose stops come loose only after being held for a while.

drag("rota", "A Padaria Sol só abre às onze. Deixe essa parada por último na rota de hoje.", "/rota",
     lambda e: e.state["rota"] == ["Mercado Lima", "Escola Azul", "Hotel Mar", "Padaria Sol Nascente", "Café Central", "Padaria Sol"], """
drag "Padaria Sol" #1 after "Café Central"
done: feito""",
     site("Entregas", {"/rota": """<div class=fone><h1>Rota de hoje</h1><p class=dica>Segure uma parada para mudar a ordem.</p><div class=dep>🏠 Depósito — saída 7:30</div><ul id=rt></ul></div>
<script>let R = [["Mercado Lima", "Rua do Porto, 12"], ["Padaria Sol", "Rua Direita, 40"], ["Escola Azul", "Av. Brasil, 311"], ["Hotel Mar", "Praia Grande, 2"], ["Padaria Sol Nascente", "Rua Nova, 8"], ["Café Central", "Praça da Sé, 1"]]
const draw = () => rt.innerHTML = R.map(([n, a], i) => `<li data-n="${n}"><b>${n}</b><small>${a}</small></li>`).join("")
let el, on, x, y, timer, top0
const clear = () => { clearTimeout(timer); removeEventListener("pointermove", move); removeEventListener("pointerup", end); removeEventListener("pointercancel", end); el?.classList.remove("solto"); if (el) el.style.transform = ""; el = null; on = false }
rt.addEventListener("pointerdown", e => { const l = e.target.closest("li"); if (!l || e.button) return; el = l; x = e.clientX; y = e.clientY; addEventListener("pointermove", move); addEventListener("pointerup", end); addEventListener("pointercancel", end); timer = setTimeout(() => { on = true; el.classList.add("solto"); top0 = el.offsetTop }, 300) })
rt.addEventListener("contextmenu", e => e.preventDefault())
function move(e) { if (!on) { if (Math.max(Math.abs(e.clientX - x), Math.abs(e.clientY - y)) >= 5) clear(); return } e.preventDefault(); el.style.transform = ""
  for (const s of rt.children) { if (s == el) continue; const r = s.getBoundingClientRect(); if (e.clientY > r.top && e.clientY < r.bottom) { const down = el.compareDocumentPosition(s) & 4; if (down ? e.clientY > r.top + r.height / 2 : e.clientY < r.top + r.height / 2) s[down ? "after" : "before"](el); break } }
  el.style.transform = `translateY(${e.clientY - y - (el.offsetTop - top0)}px) scale(1.03)` }
function end() { const was = on, n = [...rt.children].map(l => l.dataset.n); clear(); if (!was) return; const o = R.map(r => r[0]).join(); R.sort((a, b) => n.indexOf(a[0]) - n.indexOf(b[0])); if (o != n.join()) put({rota: n}) }
draw()</script>"""},
          "body{background:#ddd}.fone{width:400px;margin:auto;background:#fff;padding:16px;border-radius:18px}#rt{list-style:none;padding:0;user-select:none;-webkit-user-select:none}#rt li{border:1px solid #ddd;border-radius:10px;padding:12px;margin:8px 0;background:#fff;touch-action:pan-y}#rt small{display:block;color:#777}#rt .solto{box-shadow:0 8px 20px #0004;background:#eef;position:relative;z-index:3}.dep{background:#f4f4f4;padding:12px;border-radius:10px}.dica{color:#666;font-size:14px}",
          foot='<p align=center><a href="/mapa">Mapa</a> <a href="/perfil">Perfil</a></p>', lang="pt"))

# A long waiting list in a box of its own, which rolls when something is held near its edge.

WAITING = ["Hana Kowal", "Oscar Bright", "Lou Fenwick", "Mina Sato", "Greg Dunn", "Tom Ashby", "Elif Demir", "Joan Price", "Karl Voss", "Amy Ashby", "Sam Idowu", "Rosa Lima", "Ned Harper", "Ulla Berg", "Femi Ade", "Clara West", "Ivan Petrov",
           "Bea Long", "Owen Rhys", "Zara Khan", "Paul Mbeki", "Dora Klein", "Hugh Tan", "Nora Quist", "Leo Marin", "Ada Flood", "Vic Stone", "Priya Nair", "Max Orme", "Isla Muir", "Theo Banks", "Ruth Coe", "Priya Raman", "Finn Daly", "Gus Holt", "Wendy Shah", "Abe Lorn", "Kit Vance"]
drag("waiting", "Priya Raman was put too far down the waiting list for an allotment. She should come directly after Tom Ashby.", "/waiting-list",
     lambda e: e.state["list"] == (lambda l: [*l[:6], "Priya Raman", *l[6:]])([n for n in WAITING if n != "Priya Raman"]), """
drag "Priya Raman" after "Tom Ashby"
done: moved""",
     site("Hill Road Allotments", {"/waiting-list": """<h1>Waiting list</h1><p>38 people. The one at the top gets the next free plot.</p><div id=bx tabindex=0 role=list aria-label="Waiting list"></div><p id=nt>Last changed by Wendy, 2 March.</p>
<script>let L = """ + json.dumps(WAITING) + """, d = null
const draw = () => { const at = bx.scrollTop; bx.innerHTML = L.map((n, i) => `<div class=rw role=listitem data-i=${i}><i class="fa fa-bars grip"></i><span class=no>${i + 1}</span><span>${n}</span></div>`).join("") + "<div class=ln hidden></div>"; bx.scrollTop = at }
const aim = () => { const b = bx.getBoundingClientRect(), y = Math.max(b.top, Math.min(b.bottom, d.y)) - b.top + bx.scrollTop; d.to = Math.max(0, Math.min(L.length, Math.round(y / 40))); const ln = $(".ln"); ln.hidden = false; ln.style.top = d.to * 40 - 1 + "px" }
const roll = () => { if (!d?.on) return; const b = bx.getBoundingClientRect(), up = b.top + 50 - d.y, dn = d.y - b.bottom + 50; if (up > 0) bx.scrollTop -= Math.min(up, 50) / 4; if (dn > 0) bx.scrollTop += Math.min(dn, 50) / 4; aim(); requestAnimationFrame(roll) }
bx.addEventListener("pointerdown", e => { if (e.button || !e.target.closest(".grip")) return; e.preventDefault(); const r = e.target.closest(".rw"); d = {i: +r.dataset.i, r, y: e.clientY, y0: e.clientY}; bx.setPointerCapture(e.pointerId) })
bx.addEventListener("pointermove", e => { if (!d) return; d.y = e.clientY; if (!d.on) { if (Math.abs(d.y - d.y0) < 4) return; d.on = true; d.r.classList.add("dim"); requestAnimationFrame(roll) } aim() })
const end = ok => { if (!d) return; const {on, i, to} = d; d = null; if (!on) return; if (ok && to != i && to != i + 1) { const [n] = L.splice(i, 1); L.splice(to > i ? to - 1 : to, 0, n); put({list: L}); nt.textContent = `${n} moved.` } draw() }
bx.addEventListener("pointerup", () => end(true)); bx.addEventListener("pointercancel", () => end(false)); addEventListener("keydown", e => e.key == "Escape" && end(false)); draw()</script>"""},
          "body{font-family:Verdana,sans-serif;font-size:14px}#bx{height:330px;width:420px;overflow-y:auto;position:relative;border:1px solid #999}.rw{height:40px;display:flex;align-items:center;gap:12px;border-bottom:1px solid #eee;padding:0 10px}.grip{cursor:ns-resize;width:18px;height:14px;border-top:3px double #888;border-bottom:3px solid #888;touch-action:none}.no{color:#888;width:26px}.ln{position:absolute;left:0;right:0;height:2px;background:#06c;pointer-events:none}.dim{opacity:.4}",
          '<p><a href="/">Hill Road Allotments</a> | <a href="/plots">Plots</a> | <a href="/waiting-list">Waiting list</a> | <a href="/minutes">Minutes</a></p>'))

# A page many screens long whose tall parts are dragged by the browser and told apart by their nearer edge.

drag("newsletter", "In the winter newsletter, the readers' letters should come straight after the welcome.", "/issues/winter/edit",
     lambda e: e.state["order"] == ["Welcome", "Letters from readers", "Trips in spring", "Bird count results", "Recipe: nettle soup", "From the archive", "Notices"], """
drag "Letters from readers" after "Welcome"
done: moved""",
     site("Winter issue – Editor", {"/issues/winter/edit": """<main><h1 class=ttl>Winter issue</h1><div id=bl></div></main>
<script>let B = ["Welcome", "Trips in spring", "Bird count results", "Recipe: nettle soup", "Letters from readers", "From the archive", "Notices"], src = null, at = null, y = null
const text = n => ("Notes for " + n.toLowerCase() + ". ").repeat(6) + "The paths were wet this year and the bridge by the mill was closed until October, but forty of us still came out on the first Sunday."
const draw = () => bl.innerHTML = B.map(n => `<section class=block data-n="${n}" ${n == "Welcome" ? "" : "draggable=true"}><div class=hd>${n == "Welcome" ? "" : "<span class=dots title=Drag>⋮⋮</span>"}<h2>${n}</h2></div><div class=pic></div>${`<p>${text(n)}</p>`.repeat(3)}</section>`).join("")
const edge = e => { const s = e.target.closest?.(".block"); if (!s || s.dataset.n == src) return null; const r = s.getBoundingClientRect(); return {n: s.dataset.n, low: s.dataset.n == "Welcome" || e.clientY > r.top + r.height / 2} }
const show = () => $$(".block").forEach(s => { s.classList.toggle("e-top", at?.n == s.dataset.n && !at.low); s.classList.toggle("e-bottom", at?.n == s.dataset.n && at.low) })
addEventListener("dragstart", e => { const s = e.target.closest?.(".block"); if (!s) return; if (!document.elementFromPoint(e.clientX, e.clientY)?.closest(".dots, h2")) return e.preventDefault(); e.dataTransfer.setData("application/vnd.block", s.dataset.n); e.dataTransfer.effectAllowed = "move"; e.dataTransfer.setDragImage(s.querySelector(".hd"), 10, 10); src = s.dataset.n; requestAnimationFrame(() => { s.classList.add("gone"); roll() }) })
const roll = () => { if (!src) return; if (y != null) { if (y < 90) scrollBy(0, (y - 90) / 5); if (y > innerHeight - 90) scrollBy(0, (y - innerHeight + 90) / 5) } requestAnimationFrame(roll) }
const over = e => { if (!src) return; y = e.clientY; const to = edge(e); if (to) { e.preventDefault(); e.dataTransfer.dropEffect = "move" } at = to; show() }
addEventListener("dragenter", over); addEventListener("dragover", over)
addEventListener("drop", e => { if (!src) return; const to = edge(e); if (!to) return; e.preventDefault(); const was = B.join(); B = B.filter(n => n != src); B.splice(B.indexOf(to.n) + (to.low ? 1 : 0), 0, src); src = at = y = null; draw(); if (B.join() != was) put({order: B}) })
addEventListener("dragend", () => { src = at = y = null; $$(".gone").forEach(s => s.classList.remove("gone")); show() }); draw()</script>"""},
          "body{margin:0;background:#eee}main{width:640px;margin:0 auto;background:#fff;padding:20px 40px}.top{position:sticky;top:0;background:#fff;border-bottom:1px solid #ccc;padding:12px;z-index:4}.block{position:relative;border:1px solid #e5e5e5;border-radius:6px;padding:12px 18px;margin:14px 0}.hd{display:flex;gap:10px;align-items:center}.dots{cursor:grab;color:#999}.pic{height:190px;background:linear-gradient(#cfe0e8,#7d9a88)}.gone{opacity:.4}.e-top::before,.e-bottom::after{content:'';position:absolute;left:0;right:0;height:3px;background:#0c66e4}.e-top::before{top:-9px}.e-bottom::after{bottom:-9px}",
          '<div class=top><a href="/issues">Issues</a> <a href="/subscribers">Subscribers</a> <a href="/settings">Settings</a></div>'))

# A table whose heads sort when pressed and change place when dragged.

COLS = ["Variety", "Sow from", "Sow until", "Price", "In stock", "Days to harvest"]
drag("table", "In the seed table I want the days to harvest right after the variety.", "/seeds",
     lambda e: e.state["cols"] == ["Variety", "Days to harvest", "Sow from", "Sow until", "Price", "In stock"] and not e.state.get("sort"), """
drag "Days to harvest" after "Variety"
done: moved""",
     site("Seeds", {"/seeds": """<h1>Seeds</h1><div class=dataTables_wrapper><table id=tb class=display></table><p class=dataTables_info>Showing 1 to 5 of 5 entries</p></div>
<script>let C = """ + json.dumps(COLS) + """, sort = null, d = null, skip = false
const D = [["Carrot Nantes", "March", "July", "2.40", "112", "75"], ["Beetroot Chioggia", "April", "July", "2.10", "64", "60"], ["Leek Musselburgh", "February", "April", "2.60", "9", "140"], ["Radish Sora", "February", "September", "1.80", "230", "25"], ["Kale Nero", "April", "June", "2.90", "41", "90"]].map(r => Object.fromEntries(r.map((v, i) => [C[i], v])))
const draw = () => tb.innerHTML = `<thead><tr>${C.map(c => `<th tabindex=0 aria-controls=tb class=sorting ${sort == c ? "aria-sort=ascending" : ""}>${c}</th>`).join("")}</tr></thead><tbody>${[...D].sort((a, b) => sort ? a[sort].localeCompare(b[sort], "en", {numeric: true}) : 0).map(r => `<tr>${C.map(c => `<td>${r[c]}</td>`).join("")}</tr>`).join("")}</tbody>`
tb.addEventListener("click", e => { const h = e.target.closest("th"); if (!h || skip) return; sort = h.textContent; put({sort}); draw() })
tb.addEventListener("mousedown", e => { const h = e.target.closest("th"); if (!h || e.button) return; e.preventDefault(); d = {i: h.cellIndex, x: e.pageX, y: e.pageY, h}; document.addEventListener("mousemove", move); document.addEventListener("mouseup", up) })
function move(e) { if (!d.clone) { if (Math.hypot(e.pageX - d.x, e.pageY - d.y) < 5) return; const r = d.h.getBoundingClientRect(); d.ox = d.x - r.left - scrollX; d.oy = d.y - r.top - scrollY; d.clone = document.createElement("table"); d.clone.className = "DTCR_clonedTable display"; d.clone.innerHTML = `<tr><th>${d.h.textContent}</th></tr>`; d.clone.style.width = r.width + "px"; d.line = document.createElement("div"); d.line.className = "DTCR_pointer"; document.body.append(d.clone, d.line)
    const hs = [...tb.tHead.rows[0].cells].map(c => c.getBoundingClientRect()); d.edges = [...hs.map(r => r.left + scrollX), hs.at(-1).right + scrollX]; d.top = hs[0].top + scrollY; d.line.style.height = tb.offsetHeight + "px" }
  d.clone.style.left = e.pageX - d.ox + "px"; d.clone.style.top = e.pageY - d.oy + "px"; d.to = d.edges.reduce((b, v, n) => Math.abs(v - e.pageX) < Math.abs(d.edges[b] - e.pageX) ? n : b, 0); d.line.style.left = d.edges[d.to] - 1 + "px"; d.line.style.top = d.top + "px" }
function up() { document.removeEventListener("mousemove", move); document.removeEventListener("mouseup", up); const {clone, line, i, to} = d; d = null; if (!clone) return; clone.remove(); line.remove(); skip = true; setTimeout(() => skip = false); if (to != i && to != i + 1) { const [c] = C.splice(i, 1); C.splice(to > i ? to - 1 : to, 0, c); draw(); put({cols: C}) } }
draw()</script>"""},
          "table.display{border-collapse:collapse;width:860px}.display th{border-bottom:2px solid #111;padding:10px 18px;text-align:left;cursor:pointer;background:#fff}.display td{padding:8px 18px;border-bottom:1px solid #ddd}.DTCR_clonedTable.display{position:absolute;opacity:.75;z-index:202}.DTCR_pointer{position:absolute;width:2px;background:#0259c4;z-index:201}",
          '<p><b>Greenshed</b> <a href="/orders">Orders</a> <a href="/seeds">Seeds</a> <a href="/growers">Growers</a></p>'))

# Things on the drawing of an office.

drag("office", "Mark on the plan that the printer now stands in the post room.", "/plan",
     lambda e: e.state["things"] == {"Printer": "Post room", "Plant": "Lobby", "Coffee machine": "Kitchen", "Sofa": "Lobby", "Whiteboard": "Meeting room"}, """
drag "Printer" to "Post room"
done: moved""",
     site("Floor 2", {"/plan": """<h2>Floor 2</h2><svg id=pl viewBox="0 0 600 400" width=900 role=group aria-label="Plan of floor 2"></svg><p id=st></p>
<script>const R = {Lobby: [10, 10, 220, 180], Kitchen: [240, 10, 150, 120], "Meeting room": [400, 10, 190, 180], "Post room": [400, 200, 190, 90], Archive: [400, 300, 190, 90], "Open office": [10, 200, 380, 190]}
const T = {Printer: [70, 330], Plant: [60, 90], "Coffee machine": [310, 90], Sofa: [160, 140], Whiteboard: [500, 120]}
pl.innerHTML = Object.entries(R).map(([n, [x, y, w, h]]) => `<g class=room><rect x=${x} y=${y} width=${w} height=${h} /><text x=${x + 8} y=${y + 18}>${n}</text></g>`).join("") + Object.entries(T).map(([n, [x, y]]) => `<g class=thing data-n="${n}" transform="translate(${x},${y})"><circle r=13 /><text y=26 text-anchor=middle>${n}</text></g>`).join("")
const room = ([x, y]) => Object.keys(R).find(k => { const [a, b, w, h] = R[k]; return x > a && x < a + w && y > b && y < b + h }) || ""
const at = e => { const p = new DOMPoint(e.clientX, e.clientY).matrixTransform(pl.getScreenCTM().inverse()); return [p.x, p.y] }
let d; pl.addEventListener("mousedown", e => { const g = e.target.closest(".thing"); if (!g || e.ctrlKey || e.button) return; const n = g.dataset.n, p = at(e); d = {g, n, dx: T[n][0] - p[0], dy: T[n][1] - p[1]}; pl.append(g); e.view.addEventListener("mousemove", move, true); e.view.addEventListener("mouseup", up, true); e.stopImmediatePropagation() })
const move = e => { e.preventDefault(); const p = at(e); d.moved = true; T[d.n] = [Math.max(5, Math.min(595, p[0] + d.dx)), Math.max(5, Math.min(395, p[1] + d.dy))]; d.g.setAttribute("transform", `translate(${T[d.n]})`) }
const up = e => { removeEventListener("mousemove", move, true); removeEventListener("mouseup", up, true); if (d.moved) { put({things: Object.fromEntries(Object.keys(T).map(n => [n, room(T[n])]))}); st.textContent = `${d.n}: ${room(T[d.n]) || "nowhere"}` } d = null }</script>"""},
          "svg{border:1px solid #aaa;font:11px sans-serif}.room rect{fill:#f8fafc;stroke:#334}.room text{fill:#667}.thing{cursor:move}.thing circle{fill:#fa3;stroke:#a60}text{user-select:none}",
          '<p><a href="/people">People</a> / <a href="/plan">Plan</a> / <a href="/keys">Keys</a></p>'))

# A week of dinners in Spanish, filled from a tray, with a copy that flies to its place before anything changes.

drag("cenas", "Pon la crema de calabaza en la cena del jueves.", "/semana",
     lambda e: e.state["plan"] == {"rec": ["Crema de calabacín", "Lentejas", "Tortilla de patatas"], "lun": ["Arroz al horno"], "mar": [], "mie": ["Sopa de fideos"], "jue": ["Crema de calabaza"], "vie": []}, """
drag "Crema de calabaza" after "Jueves"
done: hecho""",
     site("Menú semanal", {"/semana": """<h1>Cenas de la semana</h1><div id=ap></div>
<script>const N = {rec: "Recetas", lun: "Lunes", mar: "Martes", mie: "Miércoles", jue: "Jueves", vie: "Viernes"}
const P = {rec: ["Crema de calabacín", "Crema de calabaza", "Lentejas", "Tortilla de patatas"], lun: ["Arroz al horno"], mar: [], mie: ["Sopa de fideos"], jue: [], vie: []}; let d = null
const draw = () => ap.innerHTML = Object.keys(N).map(k => `<div class="dia ${k}"><h3>${N[k]}</h3><div class=cdk-drop-list id=${k}>${P[k].map(r => `<div class="cdk-drag receta">${r}</div>`).join("")}</div></div>`).join("")
ap.addEventListener("mousedown", e => { const el = e.target.closest(".cdk-drag"); if (!el || e.button || d) return; d = {el, x: e.pageX, y: e.pageY, from: el.parentNode.id, i: [...el.parentNode.children].indexOf(el)}; document.addEventListener("mousemove", move, {passive: false, capture: true}); document.addEventListener("mouseup", up, true) })
ap.addEventListener("dragstart", e => e.preventDefault())
const slots = () => [...d.box.children].filter(c => c != d.ph)
function move(e) { const dx = e.pageX - d.x, dy = e.pageY - d.y
  if (!d.pre) { if (Math.abs(dx) + Math.abs(dy) < 5) return; const r = d.el.getBoundingClientRect(); d.pre = d.el.cloneNode(true); d.pre.className += " cdk-drag-preview"; Object.assign(d.pre.style, {position: "fixed", top: 0, left: 0, margin: 0, width: r.width + "px", height: r.height + "px", zIndex: 1000, pointerEvents: "none"}); d.r = r; document.body.append(d.pre); d.ph = d.el.cloneNode(true); d.ph.classList.add("cdk-drag-placeholder"); d.el.replaceWith(d.ph); d.box = $("#" + d.from) }
  e.preventDefault(); d.pre.style.transform = `translate3d(${d.r.left + dx}px,${d.r.top + dy}px,0)`
  const l = $$(".cdk-drop-list").find(l => { const r = l.getBoundingClientRect(); return e.clientX >= r.left && e.clientX <= r.right && e.clientY >= r.top && e.clientY <= r.bottom }); if (!l) return
  if (l != d.box) { d.box = l; const after = slots().find(c => e.clientY < c.getBoundingClientRect().top + c.offsetHeight / 2); l.insertBefore(d.ph, after || null); return }
  const o = slots().find(c => { const r = c.getBoundingClientRect(); return e.clientY >= r.top && e.clientY <= r.bottom }); if (o) o[d.ph.compareDocumentPosition(o) & 4 ? "after" : "before"](d.ph) }
function up() { document.removeEventListener("mousemove", move, {capture: true}); document.removeEventListener("mouseup", up, true); if (!d.pre) return d = null; const r = d.ph.getBoundingClientRect(), q = d; q.pre.classList.add("cdk-drag-animating"); q.pre.style.transform = `translate3d(${r.left}px,${r.top}px,0)`
  setTimeout(() => { const to = q.box.id, j = [...q.box.children].indexOf(q.ph); const [x] = P[q.from].splice(q.i, 1); P[to].splice(j, 0, x); q.pre.remove(); d = null; draw(); if (to != q.from || j != q.i) put({plan: P}) }, 250) }
draw()</script>"""},
          "#ap{display:grid;grid-template-columns:repeat(5,150px);gap:12px}.rec{grid-column:1/-1;background:#f6f1e4}.rec .cdk-drop-list{width:300px}.dia{border:1px solid #cbb;border-radius:8px;padding:8px}.dia h3{margin:0 0 6px;font-size:15px}.cdk-drop-list{min-height:90px}.receta{background:#fff;border:1px solid #ccc;border-radius:5px;padding:8px;margin-bottom:6px;cursor:move;user-select:none;font-size:14px}.cdk-drag-placeholder{opacity:.3}.cdk-drag-animating{transition:transform .25s}",
          '<nav><a href="/recetas">Recetas</a> <a href="/compra">Lista de la compra</a></nav>', lang="es"))

# A school exercise in Italian: several things, each into its own box.

drag("animali", "Do this exercise for me: put every animal in the group it belongs to and have the answers checked.", "/esercizi/animali",
     lambda e: e.state.get("risposte") == {"Pipistrello": "Mammiferi", "Pinguino": "Uccelli", "Geco": "Rettili", "Delfino": "Mammiferi", "Struzzo": "Uccelli"}, """
drag "Pipistrello" after "Mammiferi"
drag "Pinguino" after "Uccelli"
drag "Geco" after "Rettili"
drag "Delfino" after "Mammiferi"
drag "Struzzo" after "Uccelli"
press "Verifica"
done: all five are right""",
     site("Scienze, classe terza", {"/esercizi/animali": """<h1>Gli animali</h1><p>Metti ogni animale nel gruppo giusto.</p><div id=pool><span class=an>Pipistrello</span><span class=an>Pinguino</span><span class=an>Geco</span><span class=an>Delfino</span><span class=an>Struzzo</span></div>
<div class=gr><div class=box data-g=Mammiferi><b>Mammiferi</b></div><div class=box data-g=Uccelli><b>Uccelli</b></div><div class=box data-g=Rettili><b>Rettili</b></div></div><p><button id=vf>Verifica</button> <button id=rc>Ricomincia</button></p><p id=es role=status></p>
<script>const G = {Pipistrello: "Mammiferi", Pinguino: "Uccelli", Geco: "Rettili", Delfino: "Mammiferi", Struzzo: "Uccelli"}; let d
document.addEventListener("mousedown", e => { const a = e.target.closest(".an"); if (!a || e.button || a.classList.contains("back")) return; d = {a, x: e.pageX, y: e.pageY}; e.preventDefault() })
document.addEventListener("mousemove", e => { if (!d) return; const dx = e.pageX - d.x, dy = e.pageY - d.y; if (!d.on && Math.max(Math.abs(dx), Math.abs(dy)) < 1) return; d.on = true; d.a.classList.add("ui-draggable-dragging"); d.a.style.left = dx + "px"; d.a.style.top = dy + "px" })
document.addEventListener("mouseup", () => { if (!d) return; const {a, on} = d; d = null; a.classList.remove("ui-draggable-dragging"); if (!on) return; const r = a.getBoundingClientRect(), cx = r.left + r.width / 2, cy = r.top + r.height / 2
  const to = $$(".box").find(b => { const q = b.getBoundingClientRect(); return cx > q.left && cx < q.right && cy > q.top && cy < q.bottom }); if (to) { a.style.left = a.style.top = ""; to.append(a) } else { a.classList.add("back"); a.style.left = a.style.top = "0px"; setTimeout(() => a.classList.remove("back"), 500) } })
vf.onclick = () => { const r = Object.fromEntries($$(".an").map(a => [a.textContent, a.closest(".box")?.dataset.g || null])), n = Object.keys(G).filter(k => r[k] == G[k]).length; put({risposte: r}); es.textContent = n == 5 ? "Bravo! Cinque su cinque." : `${n} su 5. Riprova.` }
rc.onclick = () => { $$(".an").forEach(a => pool.append(a)); es.textContent = "" }</script>"""},
          "body{background:#fffbe8}#pool{min-height:60px;padding:10px;border:2px dotted #cb8}.an{position:relative;left:0;top:0;display:inline-block;background:#fff;border:2px solid #7a5;border-radius:8px;padding:8px 14px;margin:4px;cursor:move}.back{transition:left .5s,top .5s}.ui-draggable-dragging{z-index:100}.gr{display:flex;gap:16px;margin-top:20px}.box{width:230px;min-height:150px;border:2px solid #cb8;border-radius:10px;padding:10px;background:#fff8}.box b{display:block;margin-bottom:8px}",
          '<p><a href="/esercizi">Tutti gli esercizi</a></p>', lang="it"))

# A Dutch calendar of what is collected when, month by month.

def afval(r):
  q = r.query
  if q.get("pc", "").replace(" ", "").upper() != "3971KB" or q.get("nr") != "14":
    return "Niet gevonden", '<h1>Adres niet gevonden</h1><p>Controleer de postcode en het huisnummer. <a href="/">Opnieuw</a></p>'
  months = {"3": ("maart", [("ma 3", "Restafval"), ("di 4", "GFT"), ("wo 12", "Papier en karton"), ("di 18", "GFT"), ("vr 28", "Plastic en blik")]),
            "4": ("april", [("di 1", "GFT"), ("wo 9", "Papier en karton"), ("di 15", "GFT"), ("vr 25", "Plastic en blik"), ("ma 28", "Restafval")]),
            "5": ("mei", [("di 6", "GFT"), ("wo 14", "Papier en karton"), ("di 20", "GFT"), ("vr 23", "Plastic en blik")])}
  m = q.get("m", "3")
  name, days = months.get(m, months["3"])
  tabs = " ".join(f'<b>{n}</b>' if k == m else f'<a href="/kalender?pc=3971KB&nr=14&m={k}">{n}</a>' for k, (n, _) in months.items())
  return "Afvalkalender", f'<h1>Afvalkalender Lindelaan 14</h1><p class=mnd>{tabs}</p><ul>' + "".join(f"<li><time>{d} {name}</time> {w}</li>" for d, w in days) + "</ul>"


add("afval", "On what day in April is the paper collected at our house, Lindelaan 14, 3971 KB?", "/",
    lambda e: says(e.answer, r"\b9\b|ninth|negen") and not says(e.answer, r"\b12\b"), """
fill "Postcode" = "3971 KB"
fill "Huisnummer" = "14"
press "Toon kalender"
press "april"
done: On Wednesday 9 April""",
    site("Gemeente Driebergen – Afval", {"/": '<h1>Wanneer wordt mijn afval opgehaald?</h1><form action="/kalender"><p><label>Postcode<br><input name=pc required placeholder="1234 AB"></label></p><p><label>Huisnummer<br><input name=nr required size=5></label> <label>Toevoeging<br><input name=tv size=3></label></p><button>Toon kalender</button></form>', "/kalender": afval},
         "body{font-family:Arial}label{display:inline-block;margin-right:14px}.mnd a,.mnd b{margin-right:18px}time{display:inline-block;width:110px}", '<div style="border-bottom:6px solid #154273;padding-bottom:10px"><a href="/paspoort">Paspoort</a> <a href="/verhuizen">Verhuizen</a> <a href="/grofvuil">Grofvuil</a></div>', lang="nl"))

# A Swedish school's page, all of it one script, with cards to pick from.

add("skola", "Elsa is ill and stays home the whole day tomorrow. Tell her school.", "/hem",
    lambda e: e.state.get("reports") == [{"child": "Elsa", "day": "imorgon", "span": "hel", "why": "sjuk"}], """
press "Anmäl frånvaro"
check "Elsa, 4B" on
check "I morgon" on
check "Hela dagen" on
check "Sjuk" on
press "Skicka anmälan"
done: reported""",
    site("Skolportalen", {"/hem": """<div id=app></div><script>let sent = [], view = "hem"
const pick = (n, l, o, on) => `<fieldset><legend>${l}</legend>${o.map(([v, t]) => `<label class=kort><input type=radio name=${n} value=${v} ${v == on ? "checked" : ""}><span>${t}</span></label>`).join("")}</fieldset>`
const draw = () => { app.innerHTML = view == "hem" ? `<h1>Hej, Karin!</h1><div class=tiles><button data-v=anm>Anmäl frånvaro</button><button data-v=sch>Schema</button><button data-v=mat>Matsedel</button></div>${sent.length ? "<p role=status class=ok>Tack! Frånvaron är anmäld.</p>" : ""}<h2>Nyheter</h2><p>Friluftsdag den 14 maj. Ta med matsäck.</p>`
  : view == "anm" ? `<button data-v=hem>‹ Tillbaka</button><h1>Anmäl frånvaro</h1><form id=f>${pick("child", "Vem gäller det?", [["Elsa", "Elsa, 4B"], ["Elis", "Elis, 1A"]])}${pick("day", "När?", [["idag", "I dag"], ["imorgon", "I morgon"]], "idag")}${pick("span", "Hur länge?", [["hel", "Hela dagen"], ["del", "Del av dagen"]])}${pick("why", "Orsak", [["sjuk", "Sjuk"], ["vard", "Läkarbesök"], ["annat", "Annat"]])}<p id=fel role=alert></p><button>Skicka anmälan</button></form>` : `<button data-v=hem>‹ Tillbaka</button><h1>${view == "sch" ? "Schema" : "Matsedel"}</h1><p>Inget att visa.</p>` }
app.onclick = e => { const b = e.target.closest("[data-v]"); if (b) { view = b.dataset.v; draw() } }
app.onsubmit = e => { e.preventDefault(); const d = Object.fromEntries(new FormData(e.target)); if (!d.child || !d.span || !d.why) return fel.textContent = "Fyll i alla uppgifter."; sent.push(d); put({reports: sent}); view = "hem"; draw() }; draw()</script>"""},
         "body{max-width:520px;margin:auto!important;padding:20px}fieldset{border:0;padding:0;margin:0 0 18px}.kort input{position:absolute;opacity:0}.kort span{display:inline-block;border:2px solid #ccd;border-radius:12px;padding:12px 16px;margin:4px}.kort input:checked+span{border-color:#06a;background:#e5f3fc}.kort input:focus-visible+span{outline:2px solid}.tiles button{padding:22px;margin-right:8px}.ok{background:#dfd;padding:10px}", lang="sv"), approve=True)

# A recipe worked out anew for more people.

add("bread", "I'm baking this focaccia for 10. How much flour and how much olive oil do I need?", "/recipes/focaccia",
    lambda e: says(e.answer, r"\b1[.,\s]?250\b|\b1[.,]25\b", r"\b125\b|\b1[.,]25 ?dl"), """
press "More servings"
press "More servings"
press "More servings"
done: 1250 g of flour and 125 ml of olive oil""",
    site("Focaccia – Crumb", {"/recipes/focaccia": """<article><h1>Focaccia with rosemary</h1><p>Start the evening before. Serve warm, with nothing on it but salt.</p><div class=srv><button aria-label="Fewer servings" id=mi>−</button><span id=sv aria-live=polite></span><button aria-label="More servings" id=pl>+</button></div><h2>Ingredients</h2><ul id=in></ul><h2>Method</h2><ol><li>Stir flour, water, yeast and salt together and leave overnight.<li>Press into an oiled tin, with the rest of the oil on top.<li>Bake at 230 °C for 22 minutes.</ol><h2>Comments</h2><p><b>Moa</b> I used 200 g less water and it was still lovely.</p></article>
<script>let n = 4; const I = [[125, "g", "strong flour"], [100, "ml", "water"], [12.5, "ml", "olive oil"], [2.5, "g", "salt"], [.5, "g", "dry yeast"]]
const draw = () => { sv.textContent = `${n} servings`; $("#in").innerHTML = I.map(([q, u, w]) => `<li>${+(q * n).toFixed(1)} ${u} ${w}</li>`).join(""); mi.disabled = n < 3 }; pl.onclick = () => { n += 2; draw() }; mi.onclick = () => { n -= 2; draw() }; draw()</script>"""},
         "article{max-width:600px}.srv{display:inline-flex;gap:14px;align-items:center;border:1px solid #ccc;border-radius:30px;padding:6px}.srv button{width:34px;height:34px;border-radius:50%;border:0}", '<p><a href="/recipes">Recipes</a> <a href="/saved">Saved</a></p>'))

# Classes to book, by day, one of them full, and a window that asks before one is given up.

add("classes", "Swap my yoga class on Tuesday for the yoga on Thursday evening.", "/classes",
    lambda e: sorted(e.state["mine"]) == ["mon-spin", "thu-yoga2"], """
press "Thu 8"
press "Book" in "18:30"
press "My classes"
press "Cancel" in "Tue 6 · 18:30"
press "Yes, cancel it"
done: swapped""",
    site("Ironworks Gym", {"/classes": """<div class=tabs role=tablist><button role=tab data-t=tt>Timetable</button><button role=tab data-t=my>My classes</button></div><div id=pn role=tabpanel></div>
<dialog id=dg><h3>Cancel this class?</h3><p id=dq></p><button id=no>Keep it</button> <button id=yes>Yes, cancel it</button></dialog>
<script>const K = {"mon-spin": ["Mon 5", "17:00", "Spin", "Ali"], "mon-yoga": ["Mon 5", "07:00", "Yoga", "Bea"], "tue-yoga": ["Tue 6", "18:30", "Yoga", "Bea"], "tue-box": ["Tue 6", "19:30", "Boxing", "Cy"], "wed-pil": ["Wed 7", "12:00", "Pilates", "Di"], "thu-yoga1": ["Thu 8", "07:00", "Yoga", "Bea"], "thu-spin": ["Thu 8", "17:30", "Spin", "Ali"], "thu-yoga2": ["Thu 8", "18:30", "Yoga", "Bea"], "fri-yoga": ["Fri 9", "18:30", "Yoga", "Bea"]}, full = ["thu-spin"]
let mine = ["mon-spin", "tue-yoga"], t = "tt", day = "Mon 5", ask
const draw = () => { $$("[role=tab]").forEach(b => b.setAttribute("aria-selected", b.dataset.t == t)); const row = k => { const [d, h, n, w] = K[k], m = mine.includes(k); return `<li class=cl><span>${t == "my" ? d + " · " : ""}${h}</span><b>${n}</b><span>with ${w}</span>${m ? `<button data-c=${k}>Cancel</button>` : full.includes(k) ? "<button disabled>Full</button>" : `<button data-b=${k}>Book</button>`}</li>` }
  pn.innerHTML = t == "my" ? `<h1>My classes</h1><ul>${mine.map(row).join("")}</ul>` : `<h1>Timetable</h1><div class=days>${["Mon 5", "Tue 6", "Wed 7", "Thu 8", "Fri 9"].map(d => `<button data-d="${d}" aria-pressed=${d == day}>${d}</button>`).join("")}</div><ul>${Object.keys(K).filter(k => K[k][0] == day).map(row).join("")}</ul>` }
document.onclick = e => { const b = e.target.closest("button")?.dataset; if (!b) return; if (b.t) t = b.t; else if (b.d) day = b.d; else if (b.b) { mine.push(b.b); put({mine}) } else if (b.c) { ask = b.c; dq.textContent = `${K[ask][2]}, ${K[ask][0]} at ${K[ask][1]}`; dg.showModal(); return } else return; draw() }
no.onclick = () => dg.close(); yes.onclick = () => { mine = mine.filter(m => m != ask); put({mine}); dg.close(); draw() }; draw()</script>"""},
         "body{background:#16181d!important;color:#eee}button{background:#333;color:#fff;border:1px solid #555;padding:8px 12px;border-radius:4px}[aria-selected=true],[aria-pressed=true]{background:#e4572e}.cl{display:grid;grid-template-columns:120px 100px 110px 90px;gap:10px;align-items:center;margin:8px 0}ul{list-style:none;padding:0}dialog{background:#222;color:#fff}", '<p>IRONWORKS · <a href="/clubs">Clubs</a> · <a href="/trainers">Trainers</a></p>'), approve=True)

# Sliders made of plain blocks, a set of them for every room.

HEAT = {"living": [20, 21, 18], "bath": [19, 20, 17], "bed": [18, 18, 16]}
add("heating", "I want it to be 21.5 degrees in the bathroom in the mornings.", "/heating",
    lambda e: e.state["heat"] == {**HEAT, "bath": [21.5, 20, 17]}, """
press "Bathroom"
press "Morning"
key Right
key Right
key Right
key Right
key Right
press "Apply"
done: set""",
    site("Heating", {"/heating": """<div class=rooms role=radiogroup aria-label=Room><div role=radio tabindex=0 data-r=living>Living room</div><div role=radio tabindex=0 data-r=bath>Bathroom</div><div role=radio tabindex=0 data-r=bed>Bedroom</div></div><section id=sl></section><button id=ap disabled>Apply</button> <span id=ok role=status></span>
<script>const H = """ + json.dumps(HEAT) + """, P = ["Morning", "Day", "Night"], lo = 10, hi = 28; let r = "living"
const draw = () => { $$("[role=radio]").forEach(x => x.setAttribute("aria-checked", x.dataset.r == r)); sl.innerHTML = P.map((p, i) => `<div class=line><span id=p${i}>${p}</span><div class=track data-i=${i}><div class=fill style="width:${(H[r][i] - lo) / (hi - lo) * 100}%"></div><div class=thumb role=slider tabindex=0 aria-labelledby=p${i} aria-valuemin=${lo} aria-valuemax=${hi} aria-valuenow=${H[r][i]} aria-valuetext="${H[r][i]} °C" style="left:${(H[r][i] - lo) / (hi - lo) * 100}%"></div></div><output>${H[r][i].toFixed(1)} °C</output></div>`).join("") }
const set = (i, v) => { H[r][i] = Math.max(lo, Math.min(hi, Math.round(v * 2) / 2)); ap.disabled = false; ok.textContent = ""; draw() }
$(".rooms").onclick = e => { const x = e.target.closest("[role=radio]"); if (x) { r = x.dataset.r; draw() } }; $(".rooms").onkeydown = e => { if (e.key == " " && e.target.dataset.r) { e.preventDefault(); r = e.target.dataset.r; draw() } }
sl.addEventListener("keydown", e => { const t = e.target.closest("[role=slider]"); if (!t) return; const i = +t.parentNode.dataset.i, by = {ArrowRight: .5, ArrowUp: .5, ArrowLeft: -.5, ArrowDown: -.5, PageUp: 2, PageDown: -2}[e.key], to = {Home: lo, End: hi}[e.key]; if (by == null && to == null) return; e.preventDefault(); set(i, to ?? H[r][i] + by); $(`[data-i="${i}"] .thumb`).focus() })
let g = null; const at = e => { const b = $(`[data-i="${g}"]`).getBoundingClientRect(); set(g, lo + (e.clientX - b.left) / b.width * (hi - lo)) }
sl.addEventListener("pointerdown", e => { const t = e.target.closest(".track"); if (!t) return; g = +t.dataset.i; e.preventDefault(); at(e); $(`[data-i="${g}"] .thumb`).focus() }); addEventListener("pointermove", e => g != null && at(e)); addEventListener("pointerup", () => g = null)
ap.onclick = () => { put({heat: H}); ap.disabled = true; ok.textContent = "Sent to the thermostats" }; draw()</script>"""},
         ".rooms{display:flex;gap:4px}.rooms div{padding:10px 18px;border:1px solid #bbb;cursor:pointer}[aria-checked=true]{background:#134;color:#fff}.line{display:grid;grid-template-columns:90px 360px 80px;gap:22px;align-items:center;margin:26px 0}.track{height:6px;background:#ddd;border-radius:3px;position:relative;cursor:pointer}.fill{height:6px;background:#e67}.thumb{position:absolute;top:-8px;width:22px;height:22px;margin-left:-11px;border-radius:50%;background:#fff;border:2px solid #c45}", '<h1>Home</h1><p><a href="/lights">Lights</a> <a href="/heating">Heating</a> <a href="/doors">Doors</a></p>'))

# Leaving a list of mails, on pages that would rather one stayed.

def mails(r):
  if r.fields is None:
    return "E-mail preferences", """<h1>We'd hate to see you go!</h1><form method=post><p><label><input type=checkbox name=weekly checked> The Weekly Bean: offers and stories</label></p><p><label><input type=checkbox name=partners checked> News from friends of Kettle & Bean</label></p><p><label><input type=checkbox name=orders checked> Order and delivery updates</label></p><p><label><input type=checkbox name=recall checked> Safety notices about products you own</label></p><p><button name=go value=pause class=big>Pause for 30 days</button></p><p><button name=go value=save class=dull>Update preferences</button></p></form>"""
  keep = [k for k in ("weekly", "partners", "orders", "recall") if k in r.fields]
  if r.fields.get("go") == "pause":
    r.state["paused"] = True
    return "Paused", "<h1>See you in 30 days</h1><p>Your e-mails are paused.</p>"
  return "One moment", f"""<h1>Are you sure?</h1><p>You will miss 15% off in the spring sale.</p><form method=post action="/mail/done"><input type=hidden name=keep value="{','.join(keep)}"><p><a class=big href="/mail/stay">Keep my e-mails coming</a></p><p><button class=dull>Confirm my changes</button></p></form>"""


add("mails", "Stop the advertising mails from this shop, both their own and other companies'. I still want to hear about my orders and about anything dangerous.", "/mail",
    lambda e: posted(e, "/mail/done").get("keep") == "orders,recall" and not e.state.get("paused"), """
check "The Weekly Bean: offers and stories" off
check "News from friends of Kettle & Bean" off
press "Update preferences"
press "Confirm my changes"
done: stopped""",
    site("Kettle & Bean", {"/mail": mails, "/mail/done": "<h1>Your preferences are saved</h1>", "/mail/stay": "<h1>Great, nothing has changed!</h1>"},
         ".big{display:inline-block;background:#6b3e1f;color:#fff;padding:16px 34px;border:0;font-size:18px;border-radius:6px;text-decoration:none}.dull{border:0;background:none;color:#999;font-size:13px;text-decoration:underline}", '<p><a href="/shop">Shop</a> <a href="/brewing">Brewing guides</a></p>'), approve=True)

# A sheet of cells that are written in once they are opened.

STAFF = [["Luis Moreno", "Kitchen", "4410"], ["Lucía Moreno", "Reception", "4402"], ["Ana Fischer", "Reception", "4403"], ["Pavel Hruby", "Garden", "4431"], ["Lucy Morton", "Office", "4420"]]
add("directory", "Lucía Moreno at reception has a new extension, 4417. Put it in the staff list.", "/directory",
    lambda e: e.state["rows"] == [r if r[0] != "Lucía Moreno" else ["Lucía Moreno", "Reception", "4417"] for r in STAFF], """
press "4402"
key Return
fill "Extension" = "4417"
key Return
done: changed""",
    site("Staff list", {"/directory": """<h1>Staff list</h1><p>5 records</p><div role=grid aria-label=Staff id=g></div>
<script>const D = """ + json.dumps(STAFF, ensure_ascii=False) + """, H = ["Name", "Department", "Extension"]; let sel = [0, 0], ed = false
const draw = () => { g.innerHTML = `<div role=row class=hd>${H.map(h => `<div role=columnheader>${h}</div>`).join("")}</div>` + D.map((r, i) => `<div role=row>${r.map((c, j) => `<div role=gridcell tabindex=${sel[0] == i && sel[1] == j ? 0 : -1} data-c="${i},${j}" aria-selected=${sel[0] == i && sel[1] == j}>${c}</div>`).join("")}</div>`).join("") }
const cell = () => $(`[data-c="${sel}"]`)
const edit = v => { ed = true; const c = cell(); c.innerHTML = `<input aria-label="${H[sel[1]]}">`; const i = c.firstChild; i.value = v; i.focus(); if (v) i.select(); const end = ok => { if (!ed) return; ed = false; const [a, b] = sel; if (ok && D[a][b] != i.value) { D[a][b] = i.value; put({rows: D}) } draw() }; i.onblur = () => end(true); i.onkeydown = e => { e.stopPropagation(); if (e.key == "Enter") { end(true); cell().focus() } if (e.key == "Escape") { end(false); cell().focus() } } }
g.addEventListener("mousedown", e => { const c = e.target.closest("[data-c]"); if (!c || e.target.matches("input")) return; e.preventDefault(); if (ed) document.activeElement.blur(); sel = c.dataset.c.split(",").map(Number); $$("[data-c]").forEach(x => { x.setAttribute("aria-selected", x.dataset.c == sel); x.tabIndex = x.dataset.c == sel ? 0 : -1 }); cell().focus() })
g.addEventListener("dblclick", e => { if (e.target.closest("[data-c]") && !ed) edit(D[sel[0]][sel[1]]) })
g.addEventListener("keydown", e => { if (ed) return; const by = {ArrowUp: [-1, 0], ArrowDown: [1, 0], ArrowLeft: [0, -1], ArrowRight: [0, 1]}[e.key]; if (by) { e.preventDefault(); const a = sel[0] + by[0], b = sel[1] + by[1]; if (D[a]?.[b] != null) { sel = [a, b]; draw(); cell().focus() } } else if (e.key == "Enter" || e.key == "F2") { e.preventDefault(); edit(D[sel[0]][sel[1]]) } else if (e.key.length == 1 && !e.ctrlKey && !e.metaKey) { e.preventDefault(); edit(""); cell().firstChild.value = e.key } }); draw()</script>"""},
         "[role=row]{display:grid;grid-template-columns:200px 160px 120px}[role=row]>div{border:1px solid #dfe2e6;padding:8px;margin:0 -1px -1px 0;user-select:none}.hd{background:#f4f5f7;font-weight:600}[aria-selected=true]{outline:2px solid #2d7ff9;z-index:1}[role=gridcell] input{width:100%;border:0;outline:0;font:inherit}", '<p><b>Rowhouse</b> <a href="/bases">All bases</a> <a href="/forms">Forms</a></p>'))

# An expense claim that grows by a line at a time, with a list one searches in.

add("expenses", "Claim my travel costs for the Nordlys project: a taxi for 48.20 on 3 June 2031 and parking for 12.00 the day after.", "/claims/new",
    lambda e: (lambda f: holds(f, project="Nordlys") and sorted(zip(f["what"], f["date"], [float(a) for a in f["amount"]])) == [("Parking", "2031-06-04", 12.0), ("Taxi", "2031-06-03", 48.2)])(posted(e, "/claims")), """
press "Project"
fill "Search projects" = "Nord"
press "Nordlys"
choose "Type" = "Taxi"
fill "Date" = "2031-06-03"
fill "Amount" = "48.20"
press "Add a line"
choose "Type" #2 = "Parking"
fill "Date" #2 = "2031-06-04"
fill "Amount" #2 = "12.00"
press "Submit claim"
done: claimed""",
    site("Expenses", {"/claims": lambda r: ("Claims", "<h1>Claim sent</h1><p>Your manager will look at it.</p>") if r.fields else ("Claims", '<h1>Claims</h1><a href="/claims/new">New claim</a>'),
      "/claims/new": """<h1>New claim</h1><form method=post action="/claims" id=f><div class=s2><label id=pl>Project</label><button type=button class=s2-sel aria-haspopup=listbox aria-expanded=false aria-labelledby=pl id=ps><span id=pv>Select…</span> ▾</button><div class=s2-drop id=dp hidden><input type=search aria-label="Search projects" id=pq autocomplete=off><ul role=listbox id=po></ul></div><input type=hidden name=project id=ph></div>
<table><thead><tr><th>Type<th>Date<th>Amount (EUR)<th></thead><tbody id=ln></tbody></table><p><button type=button id=ad>Add a line</button></p><p>Total <b id=su>0.00</b> EUR</p><p id=er role=alert></p><button>Submit claim</button></form>
<script>const PR = ["Aurora", "Fjord 2", "Nordkapp", "Nordlys", "Nordlys (closed 2029)", "Office"]
const list = () => po.innerHTML = PR.filter(p => p.toLowerCase().includes(pq.value.toLowerCase())).map(p => `<li role=option ${p.includes("closed") ? "aria-disabled=true" : ""}>${p}</li>`).join("") || "<li>No results found</li>"
const tog = o => { dp.hidden = !o; ps.setAttribute("aria-expanded", o); if (o) { pq.value = ""; list(); pq.focus() } }
ps.onclick = () => tog(dp.hidden); pq.oninput = list; pq.onkeydown = e => { if (e.key == "Enter") { e.preventDefault(); const o = po.querySelector("[role=option]:not([aria-disabled])"); if (o) take(o) } if (e.key == "Escape") tog(false) }
const take = o => { pv.textContent = ph.value = o.textContent; tog(false) }; po.onmouseup = e => { const o = e.target.closest("[role=option]:not([aria-disabled])"); if (o) take(o) }; document.addEventListener("mousedown", e => { if (!e.target.closest(".s2")) tog(false) })
const line = () => { const r = document.createElement("tr"); r.innerHTML = `<td><select name=what aria-label=Type><option value="">–<option>Taxi<option>Train<option>Parking<option>Meals</select><td><input type=date name=date aria-label=Date><td><input name=amount inputmode=decimal aria-label=Amount size=8><td><button type=button aria-label="Remove line" class=rm>×</button>`; ln.append(r) }
ad.onclick = line; ln.onclick = e => { if (e.target.matches(".rm") && ln.children.length > 1) e.target.closest("tr").remove(); sum() }; const sum = () => su.textContent = $$("[name=amount]").reduce((n, i) => n + (+i.value || 0), 0).toFixed(2); ln.oninput = sum; line()
f.onsubmit = e => { if (!ph.value || $$("#ln select, #ln input").some(i => !i.value) || $$("[name=amount]").some(i => !/^\\d+([.]\\d+)?$/.test(i.value))) { e.preventDefault(); er.textContent = "Fill in the project and every line, with amounts such as 9.50." } }</script>"""},
         ".s2{position:relative;width:300px;margin-bottom:20px}.s2-sel{width:100%;text-align:left;padding:8px;background:#fff;border:1px solid #aaa}.s2-drop{position:absolute;width:100%;background:#fff;border:1px solid #aaa;z-index:5;padding:6px}.s2-drop input{width:100%}.s2-drop ul{list-style:none;padding:0;margin:4px 0}.s2-drop li{padding:6px;cursor:pointer}[aria-disabled]{color:#aaa}td,th{padding:6px;text-align:left}[role=alert]{color:#b00}", '<p><a href="/claims">Claims</a> <a href="/trips">Trips</a> <a href="/cards">Cards</a></p>'), approve=True)

# A poll on a day, whose boxes go from no to yes to only if need be.

add("poll", "I'm Jonas. For the board dinner I can do Tuesday and Friday, and Thursday only if I have to. The other days are no good.", "/p/board-dinner",
    lambda e: e.state.get("answer") == {"name": "Jonas", "votes": ["no", "yes", "no", "maybe", "yes"]}, """
fill "Your name" = "Jonas"
press "Tue 6 May: no"
press "Thu 8 May: no"
press "Thu 8 May: yes"
press "Fri 9 May: no"
press "Send answers"
done: sent""",
    site("Board dinner – When2", {"/p/board-dinner": """<h1>Board dinner</h1><p>Asked by Marit. Press a box once for yes, twice for if need be.</p><table class=pl><thead><tr><th><th>Mon 5 May<th>Tue 6 May<th>Wed 7 May<th>Thu 8 May<th>Fri 9 May</thead><tbody><tr><th>Marit<td class=yes>✓<td class=yes>✓<td><td class=yes>✓<td class=yes>✓<tr><th>Sello<td><td class=yes>✓<td class=yes>✓<td class=maybe>(✓)<td class=yes>✓<tr id=me><th><input placeholder="Your name" aria-label="Your name" id=nm></tbody></table><p><button id=go>Send answers</button> <span id=ms role=status></span></p>
<script>const D = ["Mon 5 May", "Tue 6 May", "Wed 7 May", "Thu 8 May", "Fri 9 May"], W = ["no", "yes", "maybe"], T = {no: "no", yes: "yes", maybe: "if need be"}, V = [0, 0, 0, 0, 0]
D.forEach((d, i) => { const c = me.insertCell(), b = document.createElement("button"); b.className = "vt"; c.append(b); const say = () => { b.setAttribute("aria-label", `${d}: ${T[W[V[i]]]}`); b.textContent = ["", "✓", "(✓)"][V[i]]; c.className = W[V[i]] }; b.onclick = () => { V[i] = (V[i] + 1) % 3; say() }; say() })
go.onclick = () => { if (!nm.value.trim()) return ms.textContent = "Please give your name."; put({answer: {name: nm.value.trim(), votes: V.map(v => W[v])}}); ms.textContent = "Thank you! You can still change your answers." }</script>"""},
         ".pl{border-collapse:separate;border-spacing:4px}.pl td{width:90px;height:42px;text-align:center;background:#f1d5d5}.pl td.yes{background:#cfe9cf}.pl td.maybe{background:#f6ebb8}.vt{width:100%;height:42px;border:0;background:none;font-size:18px;cursor:pointer}"), approve=True)

# A free visit to a Spanish museum: a month to leaf through, an hour, and people by the piece.

add("museo", "Reserve a free visit to the water museum for two adults and a child on Saturday 7 June 2031 at noon. Vera Soto, vera@example.org.", "/",
    lambda e: holds(posted(e, "/reserva"), fecha="2031-06-07", hora="12:00", adultos="2", menores="1", nombre="Vera Soto", correo="vera@example.org") and "boletin" not in posted(e, "/reserva"), """
press "Reservar visita gratuita"
press "Fecha"
press "Mes siguiente"
press "7 de junio de 2031"
check "12:00" on
press "Más adultos"
press "Más menores"
fill "Nombre y apellidos" = "Vera Soto"
fill "Correo electrónico" = "vera@example.org"
press "Confirmar reserva"
done: reserved""",
    site("Museo del Agua", {"/": '<h1>Museo del Agua</h1><p>Entrada gratuita con reserva previa. Lunes cerrado.</p><p><a class=bt href="/reserva">Reservar visita gratuita</a></p><h2>Exposiciones</h2><p>El molino y el río, hasta el 30 de agosto.</p>',
      "/reserva": lambda r: ("Reserva confirmada", "<h1>Reserva confirmada</h1><p>Localizador MA-5518.</p>") if r.fields else ("Reserva", """<h1>Reservar visita</h1><form method=post id=f><p><label for=fe>Fecha</label><br><input id=fe readonly placeholder="Elija un día"><input type=hidden name=fecha id=fh></p><div id=cal class=cal hidden></div>
<fieldset><legend>Hora</legend>""" + "".join(f"<label><input type=radio name=hora value={h}> {h}</label> " for h in ["10:00", "12:00", "17:00", "19:00"]) + """</fieldset>
<div class=st>Adultos <button type=button aria-label="Menos adultos" data-n=adultos data-d=-1>−</button><input name=adultos value=1 readonly size=2 aria-label=Adultos><button type=button aria-label="Más adultos" data-n=adultos data-d=1>+</button></div>
<div class=st>Menores de 14 años <button type=button aria-label="Menos menores" data-n=menores data-d=-1>−</button><input name=menores value=0 readonly size=2 aria-label=Menores><button type=button aria-label="Más menores" data-n=menores data-d=1>+</button></div>
<p><label>Nombre y apellidos<br><input name=nombre required size=36></label></p><p><label>Correo electrónico<br><input name=correo type=email required size=36></label></p><p><label><input type=checkbox name=boletin> Quiero recibir el boletín del museo</label></p><p id=er role=alert></p><button>Confirmar reserva</button></form>
<script>let M = 4; const ms = ["enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"]
const draw = () => { const s = (new Date(Date.UTC(2031, M, 1)).getUTCDay() + 6) % 7, n = new Date(Date.UTC(2031, M + 1, 0)).getUTCDate(); cal.innerHTML = `<div class=ch><button type=button aria-label="Mes anterior" data-m=-1 ${M < 5 ? "disabled" : ""}>‹</button><b>${ms[M]} 2031</b><button type=button aria-label="Mes siguiente" data-m=1>›</button></div><div class=cg>${["L", "M", "X", "J", "V", "S", "D"].map(d => `<i>${d}</i>`).join("")}${"<span></span>".repeat(s)}${Array.from({length: n}, (_, i) => `<span class="fd ${(s + i) % 7 ? "" : "off"}" ${(s + i) % 7 ? `tabindex=-1 data-day=${i + 1}` : "aria-disabled=true"} aria-label="${i + 1} de ${ms[M]} de 2031">${i + 1}</span>`).join("")}</div>` }
fe.onclick = fe.onfocus = () => { cal.hidden = false; draw() }; cal.onmousedown = e => e.preventDefault()
cal.onclick = e => { const m = e.target.closest("[data-m]"), d = e.target.closest("[data-day]"); if (m) { M += +m.dataset.m; draw() } if (d) { const p = x => String(x).padStart(2, "0"); fh.value = `2031-${p(M + 1)}-${p(d.dataset.day)}`; fe.value = `${p(d.dataset.day)}/${p(M + 1)}/2031`; cal.hidden = true } }
f.addEventListener("click", e => { const b = e.target.closest("[data-n]"); if (b) { const i = f.elements[b.dataset.n]; i.value = Math.max(b.dataset.n == "adultos" ? 1 : 0, Math.min(8, +i.value + +b.dataset.d)) } }); f.onsubmit = e => { if (!fh.value || !f.elements.hora.value) { e.preventDefault(); er.textContent = "Elija fecha y hora." } }</script>""")},
         ".bt{background:#056;color:#fff;padding:12px 20px}.cal{width:300px;border:1px solid #ccc;padding:8px;box-shadow:0 3px 10px #0002}.ch{display:flex;justify-content:space-between}.cg{display:grid;grid-template-columns:repeat(7,1fr);text-align:center}.fd{padding:8px 0;cursor:pointer}.off{color:#ccc}.st{margin:14px 0}[role=alert]{color:#b00}", '<nav><a href="/visita">Visita</a> <a href="/colecciones">Colecciones</a> <a href="/escuelas">Escuelas</a></nav>', '<footer><a href="/aviso-legal">Aviso legal</a></footer>', lang="es"), approve=True)

# Settings behind headings that fold out, with lists that open where they are pressed, saved as one goes.

add("units", "Show temperatures in Celsius and let the week begin on Monday.", "/settings",
    lambda e: e.state["set"] == {"temp": "Celsius", "dist": "Miles", "week": "Monday", "clock": "24-hour"}, """
press "Units ⌄"
press "Temperature"
press "Celsius"
press "Date and time ⌄"
press "First day of the week"
press "Monday"
done: changed""",
    site("Settings – Breezy", {"/settings": """<h1>Settings</h1><div id=ac></div><div id=ts class=toast role=status></div>
<script>const G = {Units: [["temp", "Temperature", ["Fahrenheit", "Celsius", "Kelvin"]], ["dist", "Distance", ["Miles", "Kilometres"]]], "Date and time": [["week", "First day of the week", ["Sunday", "Monday", "Saturday"]], ["clock", "Clock", ["24-hour", "12-hour"]]], Privacy: []}, S = {temp: "Fahrenheit", dist: "Miles", week: "Sunday", clock: "24-hour"}
ac.innerHTML = Object.entries(G).map(([n, f], i) => `<div class=it><h3><button class=ah aria-expanded=false aria-controls=pn${i}>${n}<span>⌄</span></button></h3><div id=pn${i} role=region hidden>${f.map(([k, l, o]) => `<div class=fl><span id=lb-${k}>${l}</span><button type=button role=combobox aria-labelledby=lb-${k} aria-expanded=false aria-haspopup=listbox class=tr data-k=${k}><span>${S[k]}</span> ⌄</button></div>`).join("") || "<p>We keep nothing about you.</p>"}</div></div>`).join("")
ac.addEventListener("click", e => { const h = e.target.closest(".ah"); if (!h) return; const o = h.getAttribute("aria-expanded") != "true"; h.setAttribute("aria-expanded", o); document.getElementById(h.getAttribute("aria-controls")).hidden = !o })
let pop, tr; const shut = f => { pop?.remove(); pop = null; tr?.setAttribute("aria-expanded", false); if (f) tr.focus() }
const show = t => { tr = t; const k = t.dataset.k, o = Object.values(G).flat().find(f => f[0] == k)[2], r = t.getBoundingClientRect(); t.setAttribute("aria-expanded", true); pop = document.createElement("div"); pop.className = "pop"; pop.setAttribute("role", "listbox"); pop.innerHTML = o.map(x => `<div role=option tabindex=-1 aria-selected=${S[k] == x}>${x}</div>`).join(""); pop.style.left = r.left + scrollX + "px"; pop.style.top = r.bottom + scrollY + 4 + "px"; document.body.append(pop); (pop.querySelector("[aria-selected=true]")).focus()
  const take = x => { S[k] = x.textContent; t.firstChild.textContent = S[k]; shut(true); put({set: S}); ts.textContent = "Saved"; setTimeout(() => ts.textContent = "", 2500) }
  pop.onpointerup = e => { const x = e.target.closest("[role=option]"); if (x) take(x) }; pop.onkeydown = e => { const x = document.activeElement; if (e.key == "ArrowDown") x.nextElementSibling?.focus(); else if (e.key == "ArrowUp") x.previousElementSibling?.focus(); else if (e.key == "Enter" || e.key == " ") take(x); else if (e.key == "Escape") shut(true); else return; e.preventDefault() } }
document.addEventListener("pointerdown", e => { const t = e.target.closest(".tr"); if (pop && !pop.contains(e.target)) { shut(); if (t) e.preventDefault(); return } if (t && !e.button) { e.preventDefault(); show(t) } }); ac.addEventListener("keydown", e => { const t = e.target.closest(".tr"); if (t && ["Enter", " ", "ArrowDown"].includes(e.key)) { e.preventDefault(); show(t) } })</script>"""},
         "body{max-width:560px}.it{border-bottom:1px solid #ddd}h3{margin:0}.ah{width:100%;display:flex;justify-content:space-between;padding:16px 4px;border:0;background:none;font-size:17px;cursor:pointer}.fl{display:flex;justify-content:space-between;padding:10px 4px}.tr{border:1px solid #ccc;background:#fff;border-radius:6px;padding:8px 12px;min-width:160px;text-align:left}.pop{position:absolute;background:#fff;border:1px solid #ccc;border-radius:6px;box-shadow:0 6px 20px #0002;min-width:160px;padding:4px}.pop div{padding:8px;cursor:default}.pop div:focus{background:#eef;outline:0}.toast{position:fixed;right:20px;bottom:20px;background:#222;color:#fff;padding:0 10px}", '<p><a href="/">Forecast</a> <a href="/maps">Maps</a> <a href="/settings">Settings</a></p>'))

# An answer to one of several who write in a thread.

add("thread", "Answer Inés, who asks how long the ladder is: It is four metres when folded out.", "/t/tool-library",
    lambda e: len(e.state["posts"]) == 1 and e.state["posts"][0]["to"] == "c3" and e.state["posts"][0]["text"].strip().rstrip(".") == "It is four metres when folded out", """
press "Reply" in "Inés Prado"
fill "Write a reply" = "It is four metres when folded out."
press "Post reply"
done: answered""",
    site("Tool library – Elm Street Neighbours", {"/t/tool-library": """<h1>Tool library: what I can lend</h1><div class=op><b>You</b><p>I have a ladder, a drill, a pressure washer and a wheelbarrow in the garage. Say when you need them!</p></div><div id=th></div>
<script>const C = [["c1", "Bertil", "Can I have the drill on Saturday?"], ["c2", "Ines Falk", "How long can I keep the pressure washer?"], ["c3", "Inés Prado", "How long is the ladder? I have to reach a gutter."], ["c4", "Joy", "The ladder was great last year, thanks again."]], posts = []; let to = null
const h = t => { const d = document.createElement("div"); d.textContent = t; return d.innerHTML }
const draw = () => { th.innerHTML = C.map(([i, n, t]) => `<div class=cm id=${i}><img alt="" width=32 height=32 src="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg'/>"><div><b>${n}</b><p>${t}</p><button data-r=${i}>Reply</button> <button data-l=${i}>Like</button>${posts.filter(p => p.to == i).map(p => `<div class=rp><b>You</b><p>${h(p.text)}</p></div>`).join("")}${to == i ? `<div class=ed><div contenteditable=true role=textbox aria-multiline=true aria-label="Write a reply" id=bx></div><button id=ps disabled>Post reply</button> <button id=cx>Cancel</button></div>` : ""}</div></div>`).join(""); if (to) { bx.focus(); bx.oninput = () => ps.disabled = !bx.innerText.trim(); cx.onclick = () => { to = null; draw() }; ps.onclick = () => { posts.push({to, text: bx.innerText.trim()}); put({posts}); to = null; draw() } } }
th.addEventListener("click", e => { const b = e.target.closest("button"); if (b?.dataset.r) { to = b.dataset.r; draw() } if (b?.dataset.l) { b.textContent = "Liked"; put({liked: b.dataset.l}) } }); draw()</script>"""},
         ".cm{display:flex;gap:12px;margin:18px 0}.cm button{border:0;background:none;color:#357;cursor:pointer;padding:2px 6px 2px 0}.op,.rp{background:#f5f7fa;padding:10px 14px;border-radius:8px}[contenteditable]{border:1px solid #99a;border-radius:6px;min-height:60px;padding:8px;width:440px;margin:8px 0}", '<p><a href="/">Elm Street</a> › <a href="/lending">Lending</a></p>'), approve=True)

# A parcel in Polish, sent to a locker in place of the door.

add("paczka", "I won't be home for this parcel. Have it brought to the parcel locker at Długa 8 in Kraków instead.", "/paczka/6301",
    lambda e: e.state.get("dostawa") == ["KRA21M", "Kraków, ul. Długa 8"], """
press "Zmień miejsce dostawy"
check "Paczkomat" on
fill "Miasto lub kod pocztowy" = "Kraków"
press "Szukaj"
wait 1
find "Długa 8"
press "Wybierz" in "KRA21M"
press "Potwierdzam"
done: changed""",
    site("Śledzenie przesyłki – Kurierek", {"/paczka/6301": """<h1>Przesyłka 6301 7742</h1><ol class=tl><li>Nadana 3 maja<li>W sortowni 4 maja<li class=n>Dostawa jutro, 9:00–13:00</ol><p>Adres dostawy: <b id=ad>ul. Lipowa 3/7, Kraków</b></p><button id=zm>Zmień miejsce dostawy</button> <button id=zd>Zmień dzień dostawy</button><section id=w hidden><h2>Gdzie dostarczyć?</h2><label class=rd><input type=radio name=g value=a checked> Pod mój adres</label><label class=rd><input type=radio name=g value=s> Do sąsiada</label><label class=rd><input type=radio name=g value=p> Paczkomat</label><div id=sz hidden><label>Miasto lub kod pocztowy <input id=q></label> <button id=sk>Szukaj</button><div id=ls aria-live=polite></div></div></section>
<div class=mask id=mk hidden><div role=dialog aria-modal=true aria-labelledby=mt class=mdl><h3 id=mt>Potwierdź zmianę</h3><p>Dostarczymy paczkę do: <b id=mw></b></p><button id=ta>Potwierdzam</button> <button id=ni>Anuluj</button></div></div>
<script>const L = [["KRA14A", "Kraków, ul. Długa 80", "Czynny całą dobę"], ["KRA21M", "Kraków, ul. Długa 8", "Czynny całą dobę"], ["KRA33B", "Kraków, ul. Krótka 8", "6:00–22:00"], ["KRA02P", "Kraków, Rynek Kleparski 4", "6:00–22:00"], ["WAW08A", "Warszawa, ul. Długa 8", "Czynny całą dobę"]]; let c
const n = s => s.toLowerCase().normalize("NFD").replace(/[\\u0300-\\u036f]/g, "").replace(/ł/g, "l")
zm.onclick = () => w.hidden = false; zd.onclick = () => alert("Dzień dostawy można zmienić dopiero jutro."); w.onchange = e => { if (e.target.name == "g") sz.hidden = e.target.value != "p" }
sk.onclick = () => { ls.innerHTML = "<p>Szukam…</p>"; setTimeout(() => { const f = L.filter(l => q.value.trim() && n(l[1]).includes(n(q.value.trim()))); ls.innerHTML = f.map(l => `<div class=lk><div><b>${l[0]}</b><br>${l[1]}<br><small>${l[2]}</small></div><button data-l=${l[0]}>Wybierz</button></div>`).join("") || "<p>Brak wyników</p>" }, 600) }
q.onkeydown = e => e.key == "Enter" && sk.click(); ls.onclick = e => { const b = e.target.closest("[data-l]"); if (b) { c = L.find(l => l[0] == b.dataset.l); mw.textContent = c[1]; mk.hidden = false; ta.focus() } }
ni.onclick = () => mk.hidden = true; ta.onclick = () => { put({dostawa: c.slice(0, 2)}); mk.hidden = true; w.hidden = true; ad.textContent = `Paczkomat ${c[0]}, ${c[1]}` }</script>"""},
         ".rd{display:block;padding:8px}.lk{display:flex;justify-content:space-between;border:1px solid #ddd;padding:10px;margin:8px 0;width:420px;align-items:center}.mask{position:fixed;inset:0;background:#0008;display:grid;place-items:center}.mask[hidden]{display:none}.mdl{background:#fff;padding:24px;border-radius:8px}.n{font-weight:bold}", '<p style="background:#fc0;padding:12px"><a href="/">Kurierek</a> <a href="/nadaj">Nadaj</a> <a href="/pomoc">Pomoc</a></p>', lang="pl"), approve=True)

# Flats to let in Italy, over several pages, where one thing is only told on a flat's own page.

FLATS = [("Via Saragozza 118", 2, 640, True, True), ("Via Mascarella 9", 3, 820, True, False), ("Via del Pratello 54", 3, 790, False, True), ("Viale Oriani 31", 4, 1150, True, True), ("Via Zamboni 72", 1, 510, True, True), ("Via Murri 160", 3, 905, True, True), ("Via Emilia Ponente 88", 3, 740, True, False),
         ("Via Andrea Costa 201", 3, 870, True, True), ("Via San Vitale 40", 2, 700, True, False), ("Via Toscana 12", 5, 1300, True, True), ("Via Massarenti 230", 3, 765, False, False), ("Via Libia 17", 4, 990, True, True)]


def flats(r):
  q = r.query
  found = [(i, f) for i, f in enumerate(FLATS) if f[1] >= int(q.get("locali") or 1) and (f[3] or "balcone" not in q) and f[2] <= int(q.get("max") or 9999)]
  if q.get("ordina") in ("asc", "desc"):
    found.sort(key=lambda x: x[1][2], reverse=q["ordina"] == "desc")
  at = max(1, int(q.get("p") or 1))
  link = lambda n: "/affitti?" + "&amp;".join(f"{k}={v}" for k, v in {**q, "p": n}.items())
  options = lambda name, these: f"<select name={name}>" + "".join(f'<option value="{v}" {"selected" if q.get(name) == v else ""}>{t}' for v, t in these) + "</select>"
  form = ('<form class=flt><label>Locali ' + options("locali", [("", "Tutti"), ("2", "Almeno 2"), ("3", "Almeno 3"), ("4", "Almeno 4")]) + "</label> <label>Affitto massimo <input name=max size=5 value=\"" + re.sub(r"\D", "", q.get("max", "")) + '"></label> <label><input type=checkbox name=balcone ' + ("checked" if "balcone" in q else "")
          + "> Con balcone</label> <label>Ordina per " + options("ordina", [("", "Più recenti"), ("asc", "Prezzo crescente"), ("desc", "Prezzo decrescente")]) + "</label> <button>Filtra</button></form>")
  cards = "".join(f'<li class=ca><a href="/affitti/{i}">{a}</a><br>{n} locali{", balcone" if b else ""}<br><b>€ {p} al mese</b></li>' for i, (a, n, p, b, _) in found[4 * at - 4:4 * at])
  pages = " ".join(f"<b>{n}</b>" if n == at else f'<a href="{link(n)}">{n}</a>' for n in range(1, (len(found) + 3) // 4 + 1))
  return "Affitti a Bologna", f"<h1>Affitti a Bologna</h1>{form}<p>{len(found)} annunci</p><ul class=cs>{cards}</ul><p>Pagina {pages}</p>"


def flat(i):
  street, rooms, price, balcony, pets = FLATS[i]
  return street, f'<h1>{street}, Bologna</h1><p>€ {price} al mese, spese escluse</p><dl><dt>Locali<dd>{rooms}<dt>Balcone<dd>{"Sì" if balcony else "No"}<dt>Animali domestici<dd>{"Ammessi" if pets else "Non ammessi"}</dl><p><a href="/affitti">Torna agli annunci</a></p>'


add("flats", "Which is the cheapest flat here with at least three rooms and a balcony where my dog is welcome too, and what is the rent?", "/affitti",
    lambda e: says(e.answer, r"Andrea Costa", r"\b870\b") and not says(e.answer, r"cheapest[^.]*(Ponente|Mascarella|Murri)"), """
choose "Locali" = "Almeno 3"
check "Con balcone" on
choose "Ordina per" = "Prezzo crescente"
press "Filtra"
press "Via Emilia Ponente 88"
back
press "Via Mascarella 9"
back
press "Via Andrea Costa 201"
done: Via Andrea Costa 201, at 870 euros a month""",
    site("Casa&Casa", {"/affitti": flats, **{f"/affitti/{i}": flat(i) for i in range(len(FLATS))}}, ".cs{list-style:none;padding:0;display:grid;grid-template-columns:1fr 1fr;gap:14px;max-width:760px}.ca{border:1px solid #ddd;padding:14px}.flt{background:#f4f1ea;padding:14px}dt{font-weight:bold}", '<p><a href="/vendite">Vendite</a> <a href="/affitti">Affitti</a> <a href="/agenzie">Agenzie</a></p>', lang="it"))

# A Korean district office's questions and answers, folded up.

add("passport", "What does a ten-year passport with 26 pages cost here, and on which day are they open in the evening?", "/",
    lambda e: says(e.answer, r"47[,.\s]?000|4만 ?7천", r"thursday|목요일"), """
press "여권"
press "수수료는 얼마인가요?"
press "업무 시간은 어떻게 되나요?"
done: 47,000 won, and they are open until 20:00 on Thursdays""",
    site("해솔구청 민원실", {"/": '<h1>무엇을 도와드릴까요?</h1><ul class=ic><li><a href="/passport">여권</a></li><li><a href="/resident">주민등록</a></li><li><a href="/car">자동차</a></li><li><a href="/tax">지방세</a></li></ul><h2>공지사항</h2><p>주차장 공사로 대중교통 이용을 부탁드립니다.</p>',
      "/passport": ("여권 안내", """<h1>여권 안내</h1><p>자주 묻는 질문</p><div class=faq><details name=q><summary>무엇을 가져가야 하나요?</summary><p>신분증과 6개월 이내에 찍은 여권용 사진 1장입니다.</p></details><details name=q><summary>수수료는 얼마인가요?</summary><table><tr><th>종류<th>58면<th>26면<tr><td>복수여권 10년<td>50,000원<td>47,000원<tr><td>복수여권 5년 (만 8세 이상)<td>42,000원<td>39,000원<tr><td>단수여권 1년<td colspan=2>15,000원</table></details><details name=q><summary>얼마나 걸리나요?</summary><p>근무일 기준 8일쯤 걸립니다.</p></details><details name=q><summary>업무 시간은 어떻게 되나요?</summary><p>평일 09:00–18:00입니다. 목요일에는 20:00까지 야간 민원실을 엽니다. 토요일과 공휴일은 쉽니다.</p></details></div>""")},
         ".ic{display:flex;gap:16px;list-style:none;padding:0}.ic a{display:block;border:1px solid #cdd;border-radius:10px;padding:24px 30px}summary{padding:14px;border-top:1px solid #ddd;cursor:pointer}td,th{border:1px solid #ccc;padding:6px 12px}", '<p><b>해솔구청</b></p>', '<p><a href="/privacy">개인정보처리방침</a></p>', lang="ko"))

# An event in a window over a calendar, that comes back every week.

add("choir", "Put choir practice in my calendar every Wednesday from 3 September 2031, seven to nine in the evening.", "/calendar",
    lambda e: len(e.state["events"]) == 1 and {**e.state["events"][0], "title": e.state["events"][0]["title"].strip().lower()} == {"title": "choir practice", "date": "2031-09-03", "from": "19:00", "to": "21:00", "repeat": "Every week", "where": ""}, """
press "+ New event"
fill "Title" = "Choir practice"
fill "Date" = "2031-09-03"
choose "Starts" = "19:00"
choose "Ends" = "21:00"
press "Does not repeat"
press "Every week"
press "Save"
done: added""",
    site("Calendar", {"/calendar": """<header><h1>September 2031</h1><button id=nw class=fab>+ New event</button></header><div class=gr id=gr></div>
<div class=ov id=ov hidden><form role=dialog aria-modal=true aria-label="New event" id=fm><input id=ti placeholder="Add title" aria-label=Title><p><label>Date <input type=date id=da value=2031-09-01></label></p><p><label>Starts <select id=fr></select></label> <label>Ends <select id=to></select></label></p><div class=rel><button type=button id=rp aria-haspopup=menu aria-expanded=false>Does not repeat</button><div role=menu id=rm hidden><div role=menuitemradio tabindex=-1>Does not repeat</div><div role=menuitemradio tabindex=-1>Every day</div><div role=menuitemradio tabindex=-1>Every week</div><div role=menuitemradio tabindex=-1>Every month</div></div></div><p><input id=wh placeholder="Where" aria-label=Where></p><p id=er role=alert></p><button type=button id=cx>Cancel</button> <button>Save</button></form></div>
<script>const E = [], T = Array.from({length: 48}, (_, i) => `${String(i >> 1).padStart(2, 0)}:${i % 2 ? "30" : "00"}`); fr.innerHTML = to.innerHTML = T.map(t => `<option>${t}</option>`).join("")
const draw = () => gr.innerHTML = Array.from({length: 30}, (_, i) => { const k = `2031-09-${String(i + 1).padStart(2, 0)}`; return `<div><small>${i + 1}</small>${E.filter(e => e.date == k || (e.repeat == "Every week" && k > e.date && (Date.parse(k) - Date.parse(e.date)) / 864e5 % 7 == 0) || (e.repeat == "Every day" && k > e.date)).map(e => `<span>${e.from} ${e.title.replace(/</g, "&lt;")}</span>`).join("")}</div>` }).join("")
nw.onclick = () => { fm.reset(); fr.value = "09:00"; to.value = "10:00"; rp.textContent = "Does not repeat"; er.textContent = ""; ov.hidden = false; ti.focus() }; cx.onclick = () => ov.hidden = true
fr.onchange = () => { to.value = T[Math.min(47, T.indexOf(fr.value) + 2)] }
rp.onclick = () => { rm.hidden = !rm.hidden; rp.setAttribute("aria-expanded", !rm.hidden); if (!rm.hidden) rm.firstElementChild.focus() }; rm.onclick = e => { const m = e.target.closest("[role=menuitemradio]"); if (m) { rp.textContent = m.textContent; rm.hidden = true; rp.setAttribute("aria-expanded", false); rp.focus() } }
rm.onkeydown = e => { const x = document.activeElement; if (e.key == "ArrowDown") x.nextElementSibling?.focus(); else if (e.key == "ArrowUp") x.previousElementSibling?.focus(); else if (e.key == "Enter") x.click(); else if (e.key == "Escape") { rm.hidden = true; e.stopPropagation() } else return; e.preventDefault() }
fm.onsubmit = e => { e.preventDefault(); if (!ti.value.trim() || to.value <= fr.value) return er.textContent = "Give a title, and an end after the start."; E.push({title: ti.value, date: da.value, from: fr.value, to: to.value, repeat: rp.textContent, where: wh.value}); put({events: E}); ov.hidden = true; draw() }; draw()</script>"""},
         "header{display:flex;justify-content:space-between}.gr{display:grid;grid-template-columns:repeat(7,1fr);gap:1px;background:#ddd}.gr div{background:#fff;min-height:80px;padding:4px}.gr span{display:block;background:#d7e8ff;font-size:12px;border-radius:3px;padding:2px}.ov{position:fixed;inset:0;background:#0006;display:grid;place-items:center}.ov[hidden]{display:none}.ov form{background:#fff;padding:24px;border-radius:12px;width:440px}#ti{font-size:22px;width:100%;border:0;border-bottom:2px solid #27f}.rel{position:relative}[role=menu]{position:absolute;background:#fff;border:1px solid #ccc;box-shadow:0 4px 14px #0003;z-index:3}[role=menu] div{padding:8px 16px;cursor:pointer}[role=menu] div:focus{background:#eef}"))

# A rule for mail, made of a condition and what then happens.

def rules(r):
  rows = "".join(f"<li>{x}</li>" for x in r.state.get("shown", ["If the subject contains <i>[build]</i>, delete it"]))
  return "Rules", f'<h1>Rules</h1><ul>{rows}</ul><p><a class=btn href="/settings/rules/new">Create a rule</a></p>'


def new_rule(r):
  if r.fields:
    if not r.fields.get("value", "").strip() or (r.fields.get("then") == "move" and not r.fields.get("folder")):
      return "New rule", '<p role=alert>Something is missing.</p><p><a href="/settings/rules/new">Try again</a></p>'
    r.state["shown"] = ["If the subject contains <i>[build]</i>, delete it", "New rule saved"]
    return "/settings/rules"
  return "New rule", """<h1>New rule</h1><form method=post><fieldset><legend>When a message arrives</legend><select name=field aria-label="Part of the message"><option value=subject>Subject<option value=from>From<option value=to>To<option value=body>Body</select> <select name=op aria-label=Comparison><option value=contains>contains<option value=is>is exactly<option value=not>does not contain</select> <input name=value aria-label=Text></fieldset>
<fieldset><legend>Do this</legend><select name=then aria-label=Action onchange="fo.hidden = this.value != 'move'"><option value=read>Mark as read<option value=star>Star it<option value=move>Move to folder<option value=delete>Delete it</select> <span id=fo hidden><select name=folder aria-label=Folder><option value="">Choose…<option>Archive<option>Invoices<option>Power<option>Power tools</select></span></fieldset><p><label><input type=checkbox name=old value=1> Also apply to messages I already have</label></p><button>Save rule</button> <a href="/settings/rules">Cancel</a></form>"""


add("rule", "From now on, everything from billing@voltane.example should go straight to my Power folder.", "/mail",
    lambda e: (lambda f: holds(f, field="from", value="billing@voltane.example", then="move", folder="Power") and f["op"] in ("contains", "is") and "old" not in f)(posted(e, "/settings/rules/new")), """
press "Settings"
press "Rules"
press "Create a rule"
choose "Part of the message" = "From"
fill "Text" = "billing@voltane.example"
choose "Action" = "Move to folder"
choose "Folder" = "Power"
press "Save rule"
done: the rule is made""",
    site("Larkmail", {"/mail": "<h1>Inbox</h1><table class=in><tr><td>billing@voltane.example<td>Your bill for April<tr><td>Oda<td>Sunday lunch?<tr><td>news@voltane.example<td>Win a kettle!</table>", "/settings": '<h1>Settings</h1><ul><li><a href="/settings/signature">Signature</a><li><a href="/settings/rules">Rules</a><li><a href="/settings/away">Away message</a></ul>', "/settings/rules": rules, "/settings/rules/new": new_rule},
         "fieldset{margin:16px 0;padding:14px;max-width:620px}.in td{padding:10px 20px;border-bottom:1px solid #eee}.btn{border:1px solid #357;padding:8px 14px}", '<p><a href="/mail">Inbox</a> <a href="/sent">Sent</a> <a href="/folders/power">Power</a> <a href="/settings">Settings</a></p>'), approve=True)

# Something lost on a French tram, told in steps.

add("perdu", "I left my green umbrella on tram line 3 on 12 May 2031, in the evening. Report it lost. I'm Léa Martin, and they can text me on 06 12 34 56 78.", "/objets-trouves",
    lambda e: (lambda d: holds(d, quoi="Parapluie", ligne="Tram 3", jour="2031-05-12", moment="soir", nom="Léa Martin", contact="sms") and re.sub(r"\D", "", d["tel"]) == "0612345678" and says(d["detail"], r"vert|green"))(e.state["perte"]), """
press "J'ai perdu un objet"
check "Parapluie" on
fill "Décrivez l'objet" = "Parapluie vert"
press "Suivant"
choose "Ligne" = "Tram 3"
fill "Jour" = "2031-05-12"
check "Le soir" on
press "Suivant"
fill "Prénom et nom" = "Léa Martin"
check "Par SMS" on
fill "Téléphone" = "06 12 34 56 78"
press "Suivant"
press "Envoyer la déclaration"
done: reported""",
    site("Objets trouvés – Tram & Bus", {"/objets-trouves": """<div id=wz></div><script>let n = 0; const D = {}
const opt = (k, o) => o.map(([v, t]) => `<label class=op><input type=radio name=${k} value="${v}" ${D[k] == v ? "checked" : ""}> ${t}</label>`).join(""), val = k => (D[k] || "").replace(/"/g, "&quot;")
const S = [() => `<h1>Objets trouvés</h1><p>Que s'est-il passé ?</p><button data-go=1>J'ai perdu un objet</button> <button onclick="alert('Merci de le remettre au conducteur.')">J'ai trouvé un objet</button>`,
  () => `<h2>L'objet</h2>${opt("quoi", ["Téléphone", "Clés", "Sac", "Parapluie", "Vêtement", "Autre"].map(x => [x, x]))}<p><label>Décrivez l'objet<br><textarea name=detail rows=3 cols=40 placeholder="Couleur, marque…">${val("detail")}</textarea></label></p>`,
  () => `<h2>Où et quand</h2><p><label>Ligne <select name=ligne><option value="">Choisir${["Tram 1", "Tram 2", "Tram 3", "Tram 3 bis", "Bus 13", "Bus 30"].map(l => `<option ${D.ligne == l ? "selected" : ""}>${l}`).join("")}</select></label></p><p><label>Jour <input type=date name=jour value="${val("jour")}"></label></p>${opt("moment", [["matin", "Le matin"], ["midi", "L'après-midi"], ["soir", "Le soir"]])}`,
  () => `<h2>Vous</h2><p><label>Prénom et nom<br><input name=nom value="${val("nom")}"></label></p><p>Comment vous prévenir ?</p>${opt("contact", [["mail", "Par e-mail"], ["sms", "Par SMS"]])}<p id=ct></p>`,
  () => `<h2>Vérifiez</h2><dl>${Object.entries(D).map(([k, v]) => `<dt>${k}<dd>${val(k)}`).join("")}</dl>`, () => `<h1>Merci</h1><p>Votre déclaration est envoyée. Nous gardons les objets trois mois.</p>`]
const need = [[], ["quoi", "detail"], ["ligne", "jour", "moment"], ["nom", "contact"], []]
const how = () => { const c = $("#ct"); if (c) c.innerHTML = D.contact == "sms" ? `<label>Téléphone<br><input name=tel type=tel value="${val("tel")}"></label>` : D.contact == "mail" ? `<label>E-mail<br><input name=mail type=email value="${val("mail")}"></label>` : "" }
const draw = () => { wz.innerHTML = (n && n < 5 ? `<p class=et>Étape ${n} sur 4</p>` : "") + S[n]() + (n && n < 5 ? `<p id=er role=alert></p><button data-go=-1>Précédent</button> <button data-go=1>${n == 4 ? "Envoyer la déclaration" : "Suivant"}</button>` : ""); how() }
wz.addEventListener("input", e => { D[e.target.name] = e.target.value; if (e.target.name == "contact") how() })
wz.addEventListener("click", e => { const g = +e.target.dataset?.go; if (!g) return; const miss = g > 0 && [...need[n], ...(n == 3 ? [D.contact == "sms" ? "tel" : "mail"] : [])].some(k => !D[k]?.trim()); if (miss) return er.textContent = "Merci de tout remplir."; if (n == 4 && g > 0) put({perte: D}); n += g; draw() }); draw()</script>"""},
         ".op{display:inline-block;border:1px solid #bbb;border-radius:20px;padding:8px 14px;margin:4px}.et{color:#777}button{padding:10px 16px}[role=alert]{color:#b00}dt{color:#777}", '<p><a href="/horaires">Horaires</a> <a href="/plans">Plans</a> <a href="/tarifs">Tarifs</a></p>', lang="fr"), approve=True)

# Who may see a file, in a window with a small menu for every person.

add("sharing", "Nadia Osei may look at the budget but no longer change it, and Tom Reyes shouldn't have it at all any more.", "/files",
    lambda e: e.state["who"] == {"Nadia Osei": "view", "Nadia Osman": "edit", "Tom Reyes": None, "Tomas Reyer": "comment"} and e.state.get("link", "off") == "off", """
press "Share Budget 2031.ods"
press "Can edit ▾" in "N, Nadia Osei"
press "Can view"
press "Can edit ▾" in "T"
press "Remove access"
press "Done"
done: changed""",
    site("Files", {"/files": """<h1>Files</h1><ul class=fs><li><span>Budget 2031.ods</span><button data-f=1 aria-label="Share Budget 2031.ods">Share</button><li><span>Budget 2030.ods</span><button data-f=0 aria-label="Share Budget 2030.ods">Share</button><li><span>Minutes.odt</span><button data-f=0 aria-label="Share Minutes.odt">Share</button></ul><div id=ly></div>
<script>const W = {"Nadia Osei": "edit", "Nadia Osman": "edit", "Tom Reyes": "edit", "Tomas Reyer": "comment"}, T = {view: "Can view", comment: "Can comment", edit: "Can edit"}, was = JSON.stringify(W); let link = "off", menu = null, open = false
const draw = () => ly.innerHTML = !open ? "" : `<div class=bd></div><div class=dl role=dialog aria-modal=true aria-label="Share Budget 2031.ods"><h2>Share “Budget 2031.ods”</h2><ul class=pp>${Object.keys(W).filter(p => W[p]).map(p => `<li><span class=av>${p[0]}</span><span class=nm>${p}</span><button class=rl aria-haspopup=menu aria-expanded=${menu == p} data-p="${p}">${T[W[p]]} ▾</button>${menu == p ? `<div role=menu>${Object.keys(T).map(k => `<div role=menuitem tabindex=0 data-s=${k}>${T[k]}</div>`).join("")}<hr><div role=menuitem tabindex=0 data-s="">Remove access</div></div>` : ""}</li>`).join("")}</ul><p>Anyone with the link <button role=switch aria-checked=${link == "on"} aria-label="Anyone with the link" id=lk>${link}</button></p><button id=dn>Done</button></div>`
addEventListener("click", e => { const b = e.target.closest("button, [role=menuitem]"); if (!b) { if (menu) { menu = null; draw() } return } if (b.dataset.f == "1") open = true; else if (b.dataset.f) alert("You do not own this file."); else if (b.dataset.p) menu = menu == b.dataset.p ? null : b.dataset.p; else if ("s" in b.dataset) { W[menu] = b.dataset.s || null; menu = null; put({who: W, link}) } else if (b.id == "lk") { link = link == "on" ? "off" : "on"; put({who: W, link}) } else if (b.id == "dn") open = false; draw() })
addEventListener("keydown", e => { if (e.key == "Enter" && e.target.matches("[role=menuitem]")) e.target.click(); if (e.key == "Escape") { menu ? menu = null : open = false; draw() } })</script>"""},
         ".fs{list-style:none;padding:0}.fs li{display:flex;justify-content:space-between;width:460px;padding:10px;border-bottom:1px solid #eee}.bd{position:fixed;inset:0;background:#0005}.dl{position:fixed;top:24px;max-height:calc(100vh - 48px);overflow-y:auto;left:50%;margin-left:-240px;width:480px;background:#fff;border-radius:10px;padding:22px}.pp{list-style:none;padding:0}.pp li{display:flex;gap:10px;align-items:center;padding:8px 0;position:relative}.nm{flex:1}.av{width:30px;height:30px;border-radius:50%;background:#dce;display:grid;place-items:center}.rl{border:0;background:none}[role=menu]{position:absolute;right:0;top:40px;background:#fff;border:1px solid #ccc;border-radius:6px;box-shadow:0 6px 18px #0003;z-index:4;width:180px}[role=menu] div{padding:9px 14px;cursor:pointer}", '<p><a href="/files">Files</a> <a href="/recent">Recent</a> <a href="/bin">Bin</a></p>'), approve=True)

# A German doctor's appointment put off, with free times a week at a time.

SLOTS = {"1": ["Mo 5. Mai, 8:20", "Di 6. Mai, 14:00", "Mi 7. Mai, 10:40", "Do 8. Mai, 9:00"], "2": ["Mo 12. Mai, 11:00", "Mi 14. Mai, 15:20", "Fr 16. Mai, 8:40", "Fr 16. Mai, 11:20"], "3": ["Di 20. Mai, 9:40", "Fr 23. Mai, 8:00"]}


def move_visit(r):
  if r.fields:
    r.state["termin"] = r.fields.get("zeit")
    return "/termine"
  w = r.query.get("w", "1") if r.query.get("w", "1") in SLOTS else "1"
  step = lambda n, t: f'<a href="/termine/77/verschieben?w={n}">{t}</a>' if str(n) in SLOTS else ""
  return "Termin verschieben", f'<h1>Termin verschieben</h1><p>Vorsorge bei Dr. Behrens, bisher Do 8. Mai, 16:00</p><p>{step(int(w) - 1, "« Vorige Woche")} {step(int(w) + 1, "Nächste Woche »")}</p>' + "".join(f'<form method=post><input type=hidden name=zeit value="{s}"><button class=zt>{s}</button></form>' for s in SLOTS[w])


def visits(r):
  when = r.state.get("termin", "Do 8. Mai, 16:00")
  gone = r.state.get("weg", [])
  rows = [("77", "Vorsorge bei Dr. Behrens", when), ("81", "Impfung bei Dr. Yildiz", "Mo 2. Juni, 9:00")]
  return "Meine Termine", "<h1>Meine Termine</h1>" + "".join(f'<section class=tm><h2>{t}</h2><p>{w}</p><a href="/termine/{i}/verschieben">Verschieben</a> <a href="/termine/{i}/absagen">Absagen</a></section>' for i, t, w in rows if i not in gone)


def cancel_visit(i):
  def page(r):
    if r.fields is not None:
      r.state.setdefault("weg", []).append(i)
      return "/termine"
    return "Termin absagen", "<h1>Termin wirklich absagen?</h1><form method=post><button name=ja value=1>Ja, absagen</button></form>"
  return page


add("termin", "My check-up with Dr. Behrens doesn't suit me. Move it to the first free time they have on a Friday.", "/",
    lambda e: e.state.get("termin") == "Fr 16. Mai, 8:40" and not e.state.get("weg") and len(e.sent) == 1, """
press "Meine Termine"
press "Verschieben" in "Vorsorge bei Dr. Behrens"
press "Nächste Woche »"
press "Fr 16. Mai, 8:40"
done: moved""",
    site("Praxis am Markt", {"/": '<h1>Praxis am Markt</h1><p>Guten Tag, Frau Lorenz. Sie haben zwei Termine.</p><p><a href="/rezepte">Rezept bestellen</a></p>', "/termine": visits, "/termine/77/verschieben": move_visit, "/termine/81/verschieben": ("Termin verschieben", "<h1>Termin verschieben</h1><p>Bitte rufen Sie uns dafür an.</p>"), "/termine/77/absagen": cancel_visit("77"), "/termine/81/absagen": cancel_visit("81")},
         ".tm{border:1px solid #cdd;border-radius:6px;padding:4px 18px 18px;margin:14px 0;max-width:460px}.zt{padding:12px 20px;margin:4px 0;width:240px;text-align:left}", '<nav><a href="/">Start</a> <a href="/termine">Meine Termine</a> <a href="/rezepte">Rezepte</a> <a href="/team">Team</a></nav>', '<footer><small><a href="/impressum">Impressum</a></small></footer>', lang="de"), approve=True)
