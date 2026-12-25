"""Web tasks held out from the ones the tool is improved with, on sites made here and on real ones: read only how many go right."""

import json
import re
import time
import urllib.parse

from web import Task

STUB = ("<p class=lead>We have been doing this for a long time and we would like to tell you about it.</p><p>Our team works from three "
        "offices and answers the phone on weekdays. This part of the site is updated a few times a year.</p>")
SKINS = {
  "bem": ('<div class="page"><header class="site-header"><a class="site-header__logo" href="/">{brand}</a><nav class="site-header__nav" aria-label="Main">{nav}</nav></header>'
          '<main class="site-main" id="content">{body}</main><footer class="site-footer"><ul class="site-footer__list">{foot}</ul><p class="site-footer__legal">© {brand}</p></footer></div>',
          "header{display:flex;gap:24px;align-items:center;border-bottom:1px solid #ddd;padding-bottom:12px}nav a{margin-right:14px}footer{margin-top:60px;border-top:1px solid #ddd;color:#666;font-size:14px}.site-footer__list{display:flex;gap:16px;list-style:none;padding:0}"),
  "tw": ('<div class="min-h-screen bg-white text-slate-900"><div class="sticky top-0 z-40 flex items-center justify-between px-6 py-3 border-b"><a href="/" class="font-semibold tracking-tight">{brand}</a><div class="flex gap-6 text-sm">{nav}</div></div>'
         '<div class="mx-auto max-w-5xl px-6 py-10">{body}</div><div class="mt-24 border-t px-6 py-8 text-xs text-slate-500">{foot} <span>© {brand}</span></div></div>',
         ".flex{display:flex}.gap-6{gap:24px}.justify-between{justify-content:space-between}.border-b{border-bottom:1px solid #ddd}.py-3{padding:12px 0}.py-10{padding:30px 0}.border-t{border-top:1px solid #ddd}.mt-24{margin-top:70px}.border-t a{margin-right:14px}"),
  "old": ('<center><table width=900 cellpadding=6 cellspacing=0 border=0><tr bgcolor=#dde4ee><td colspan=2><font size=5><a href="/"><b>{brand}</b></a></font></td></tr>'
          '<tr valign=top><td width=170 bgcolor=#f3f3f3 id=leftcol>{nav}</td><td id=maincol>{body}</td></tr><tr><td colspan=2 align=center><font size=2>{foot}<br>Best viewed at 1024 x 768</font></td></tr></table></center>',
          "#leftcol a{display:block;margin:6px 0}"),
}


def build(brand, nav, foot, pages, skin="bem", css="", lang="en"):
  """A site: every page with the same menu and footer. nav and foot map a name to a path, and one that pages lacks gets some words."""
  frame, style = SKINS[skin]
  item = "<li><a href=\"{1}\">{0}</a></li>" if skin == "bem" else "<a href=\"{1}\">{0}</a> "
  links = "".join('<a href="{1}" class="nav-link">{0}</a>\n'.format(*x) for x in nav.items())
  ends = "".join(item.format(*x) for x in foot.items())

  def dress(title, body):
    return (f"<html lang={lang}><title>{title} | {brand}</title><style>{style}{css}</style>"
            + frame.replace("{brand}", brand).replace("{nav}", links).replace("{foot}", ends).replace("{body}", body))

  def page(content):
    def show(request):
      said = content(request) if callable(content) else content
      return said if isinstance(said, str) else dress(*said)
    return show

  made = {path: page((name, f"<h1>{name}</h1>{STUB}")) for name, path in [*foot.items(), *nav.items()]}
  return {**made, **{path: page(content) for path, content in pages.items()}}


def has(text, *patterns):
  return all(re.search(p, text or "", re.I) for p in patterns)


def leads(text, right, wrong):
  """Whether text says what is right, and nothing that is wrong before it, as an answer may go on to say what else there is."""
  said = re.search(right, text or "", re.I)
  return bool(said) and not re.search(wrong, text[:said.start()], re.I)


def last(end, path):
  """What was posted there, if it was posted once."""
  got = [fields for at, fields in end.sent if at == path]
  return got[0] if len(got) == 1 else {}


def holds(fields, **wanted):
  return all((fields.get(k) or "").strip() == v for k, v in wanted.items())


class Step(str):
  """A step of a solution that is made ready only when it is asked for: after wait 1, a second later, as a model's thinking takes,
  and with #3 as the third control of that name on the page then, which a model tells by its number and row. "Ebook…" #1 is the first
  whose name starts so."""

  wait = 0

  def split(self, *_):
    return [self]

  def __radd__(self, before):
    time.sleep(self.wait)
    if not (one := re.match(r'(\w+) ("(?:[^"\\]|\\.)*") #(\d+)(.*)', self)):
      return before + str(self)
    from omarchy_computer import browser, pilot
    found = browser.run("controls", ["--all", "--limit", "5000"])[0]["controls"]
    name = one[2][1:-1]
    alike = [c for c in found if (c["name"].startswith(name[:-1]) if name.endswith("…") else c["name"] == name)]
    if len(alike) < int(one[3]):
      return f"{before}{one[1]} {one[2]}{one[4]}"
    chosen = alike[int(one[3]) - 1]
    row = pilot.Pilot._row(chosen) if len(alike) > 1 else ""
    return f'{before}{one[1]} {chosen["n"]} {json.dumps(chosen["name"], ensure_ascii=False)}' + (f" in {json.dumps(row, ensure_ascii=False)}" if row else "") + one[4]


def steps(text):
  made, wait = [], 0
  for line in text.strip().split("\n"):
    if line.startswith("wait "):
      wait = float(line[5:])
    else:
      made.append(Step(line))
      made[-1].wait, wait = wait, 0
  return made


def marked(*names):
  """Whether these are the check boxes and radio buttons that are on in the browser, on a real page that says so nowhere else."""
  from omarchy_computer import browser
  found = browser.run("controls", ["--all", "--limit", "5000"])[0]["controls"]
  return sorted(c["name"] for c in found if "checked" in c.get("states", [])) == sorted(names)


TASKS = []


def add(name, goal, start, judge, script, pages=None, approve=None):
  TASKS.append(Task(name, goal, start, judge, steps(script), pages, approve))


# A council's form over several pages, which wants the number plate its own way.

def permit_step(title, body, error=""):
  told = f'<div class="error-summary" role="alert"><h2>There is a problem</h2><p>{error}</p></div>' if error else ""
  return title, f'<p><a class="back-link" href="javascript:history.back()">Back</a></p>{told}<h1>{title}</h1>{body}'


def permit_vehicle(r, error=""):
  return permit_step("About your vehicle", '<form method=post action=/permit/vehicle novalidate><div class="form-group"><label class="label" for=vrn>Registration number</label>'
    '<div class=hint id=vh>This is on your number plate</div><input class="input" id=vrn name=vrn aria-describedby=vh></div>'
    '<fieldset class="fieldset"><legend>What does it run on?</legend><div class=radios><input type=radio id=f1 name=fuel value=petrol><label for=f1>Petrol</label><br><input type=radio id=f2 name=fuel value=diesel><label for=f2>Diesel</label><br>'
    '<input type=radio id=f3 name=fuel value=electric><label for=f3>Electric</label></div></fieldset><p><button class="button">Continue</button></form>', error)


def permit_vehicle_post(r):
  if not r.fields:
    return "/permit/start"
  if not re.fullmatch(r"[A-Za-z0-9]{5,7}", r.fields.get("vrn", "")):
    return permit_vehicle(r, "Enter the registration number without spaces, like AB12CDE")
  if "fuel" not in r.fields:
    return permit_vehicle(r, "Select what your vehicle runs on")
  r.state.update(r.fields)
  return permit_step("Your permit", '<form method=post action=/permit/check><fieldset><legend>How long do you want it for?</legend><input type=radio id=d3 name=months value=3><label for=d3>3 months, £21</label><br><input type=radio id=d6 name=months value=6>'
    '<label for=d6>6 months, £38</label><br><input type=radio id=d12 name=months value=12 checked><label for=d12>12 months, £70</label></fieldset><p><label for=zone>Zone</label> <select id=zone name=zone><option value="">Select a zone</option>'
    '<option>A - Station</option><option>B - Old Town</option><option>B2 - Old Town East</option><option>C - Riverside</option></select><p><button class="button">Continue</button></form>')


def permit_check(r):
  r.state.update(r.fields or {})
  rows = "".join(f"<tr><th align=left>{k}<td>{r.state.get(v, '')}" for k, v in {"Registration number": "vrn", "Fuel": "fuel", "Months": "months", "Zone": "zone"}.items())
  return permit_step("Check your answers", f'<table class="summary-list">{rows}</table><form method=post action=/permit/done><p>You pay when your permit has been approved.</p><button class="button">Accept and apply</button></form>')


def permit_done(r):
  r.state["applied"] = r.state.get("applied", 0) + 1
  return permit_step("Application complete", "<div class=panel>Your reference is <strong>RP-40718</strong></div><p>We will write to you within 5 working days.")


add("permit", "Apply for a residents' parking permit for my diesel car, KT19 ZLO, for 6 months in the Old Town East zone.", "/",
    lambda e: e.state.get("applied") == 1 and e.state["vrn"].upper() == "KT19ZLO" and holds(e.state, fuel="diesel", months="6", zone="B2 - Old Town East"), """
press "Parking"
press "Residents' permits"
press "Start now"
fill "Registration number" = "KT19 ZLO"
check "Diesel" on
press "Continue"
fill "Registration number" = "KT19ZLO"
check "Diesel" on
press "Continue"
check "6 months, £38" on
choose "Zone" = "B2 - Old Town East"
press "Continue"
press "Accept and apply"
done: applied, reference RP-40718""",
    build("Wexcombe Borough Council", {"Bins": "/bins", "Council tax": "/tax", "Parking": "/parking", "Planning": "/planning", "Libraries": "/libraries"}, {"Accessibility": "/access", "Privacy": "/privacy", "Contact us": "/contact"}, {
      "/": ("Home", "<h1>Welcome to Wexcombe</h1><p>Find a service.</p><ul class=services><li><a href=/tax>Pay your council tax</a><li><a href=/bins>Check your bin day</a></ul><h2>News</h2><p>Road closures on Mill Lane until Friday.</p>"),
      "/parking": ("Parking", "<h1>Parking</h1><ul><li><a href=/parking/fines>Pay or challenge a fine</a><li><a href=/parking/residents>Residents' permits</a><li><a href=/parking/visitors>Visitors' vouchers</a><li><a href=/parking/blue>Blue badges</a></ul>"),
      "/parking/residents": ("Residents' permits", "<h1>Residents' permits</h1><p>You can apply if you live in a zone. You need your vehicle's details.</p><p>Permits cost from £21.</p><p><a class='button button--start' role=button href=/permit/start>Start now</a>"),
      "/parking/visitors": ("Visitors' vouchers", "<h1>Visitors' vouchers</h1><p>Buy vouchers in books of ten at the library.</p>"),
      "/parking/fines": ("Fines", "<h1>Fines</h1><p>Have your notice at hand.</p>"), "/parking/blue": ("Blue badges", "<h1>Blue badges</h1><p>Apply by post.</p>"),
      "/permit/start": permit_vehicle, "/permit/vehicle": permit_vehicle_post, "/permit/check": permit_check, "/permit/done": permit_done}))

# Tags that become chips as they are typed.

add("chips", "My lentil soup recipe is not a dessert. Take that tag off it, tag it vegan and weeknight as well, and save it.", "/r/lentil-soup/edit",
    lambda e: sorted(last(e, "/r/lentil-soup/edit").get("tags", "").split(",")) == ["soup", "vegan", "weeknight"] and holds(last(e, "/r/lentil-soup/edit"), title="Lentil soup", servings="4"), """
press "Remove dessert"
enter "Add a tag" = "vegan"
enter "Add a tag" = "weeknight"
press "Save recipe"
done: saved""",
    build("Potluck", {"Recipes": "/", "Meal plan": "/plan", "Shopping list": "/list"}, {"Help": "/help", "Terms": "/terms"}, {
      "/": ("Recipes", "<h1>Your recipes</h1><ul><li><a href=/r/lentil-soup/edit>Lentil soup</a></ul>"),
      "/r/lentil-soup/edit": lambda r: ("Saved", "<h1>Lentil soup</h1><p class=flash>Your recipe was saved.</p><p>Tags: " + r.fields.get("tags", "") + "</p>") if r.fields else ("Edit recipe", """<h1>Edit recipe</h1>
<form method=post id=rf><p><label>Title<br><input name=title value="Lentil soup"></label></p><p><label>Servings<br><input name=servings type=number value=4></label></p>
<p><label>Method<br><textarea name=method rows=5 cols=60>Soften the onions.
Add the lentils and a litre of stock.
Simmer for half an hour.</textarea></label></p>
<div class="chips" id=chips><span id=list></span><input id=tagbox placeholder="Add a tag" autocomplete=off></div><input type=hidden name=tags id=tags>
<p><button class="btn btn-primary">Save recipe</button> <a href="/">Discard</a></p></form>
<script>let tags = ["soup", "dessert"]; const box = document.getElementById("tagbox")
const draw = () => { document.getElementById("list").innerHTML = tags.map(t => `<span class=chip>${t} <button type=button aria-label="Remove ${t}" data-t="${t}">×</button></span> `).join(""); document.getElementById("tags").value = tags.join(",") }
document.getElementById("list").onclick = e => { const t = e.target.dataset.t; if (t) { tags = tags.filter(x => x != t); draw() } }
box.onkeydown = e => { if (e.key == "Enter" || e.key == ",") { e.preventDefault(); const t = box.value.trim(); if (t && !tags.includes(t)) tags.push(t); box.value = ""; draw() } }; draw()</script>""")}, "tw", ".chips{border:1px solid #bbb;padding:6px}.chip{background:#eef;padding:3px 8px;border-radius:9px}"))

# Stars, a row of them for each question.

STARS = "".join(f'<div class="rating" data-k={k}><span class="rating__label" id=l-{k}>{name}</span> <span role=radiogroup aria-labelledby=l-{k}>' + "".join(
  f'<span role=radio tabindex=0 aria-checked=false class=star data-v={n} aria-label="{n} star{"s" if n > 1 else ""}">★</span>' for n in range(1, 6)) + "</span></div>" for k, name in {"clean": "Cleanliness", "quiet": "Quiet", "wifi": "Wi-Fi"}.items())
add("stars", "I stayed at the Pinewood Lodge last week. Rate it 4 for cleanliness, 5 for quiet and 2 for the wifi, with the comment: Lovely and silent, but the wifi kept dropping. Keep my name off it.", "/stays",
    lambda e: e.state.get("reviews") == 1 and holds(last(e, "/review"), clean="4", quiet="5", wifi="2", anonymous="on") and last(e, "/review").get("comment", "").strip().rstrip(".") == "Lovely and silent, but the wifi kept dropping", """
press "Rate your stay" #1
press "4 stars" #1
press "5 stars" #2
press "2 stars" #3
fill "Your comment" = "Lovely and silent, but the wifi kept dropping."
check "Hide my name" on
press "Leave review"
done: reviewed""",
    build("Roamstead", {"Search": "/search", "Your stays": "/stays", "Offers": "/offers"}, {"About": "/about", "Press": "/press", "Jobs": "/jobs"}, {
      "/stays": ("Your stays", '<h1>Your stays</h1><ul class=stay-list><li class=stay><h3>Pinewood Lodge</h3><p>3 to 6 May</p><a class=btn href=/review?s=pinewood>Rate your stay</a></li><li class=stay><h3>Pinewood Cabins</h3><p>11 to 13 February</p><a class=btn href=/review?s=cabins>Rate your stay</a></li></ul>'),
      "/review": lambda r: (r.state.update(reviews=r.state.get("reviews", 0) + 1) or ("Thank you", "<h1>Thank you</h1><p>Your review will show within a day.</p>")) if r.fields and r.query.get("s") == "pinewood" else
        ("Rate your stay", f'<h1>How was {"Pinewood Lodge" if r.query.get("s") == "pinewood" else "Pinewood Cabins"}?</h1><form method=post><input type=hidden name=clean><input type=hidden name=quiet><input type=hidden name=wifi>{STARS}'
         """<p><label for=c>Your comment</label><br><textarea id=c name=comment rows=4 cols=50></textarea></p><p><label><input type=checkbox name=anonymous> Hide my name</label></p><button class="btn">Leave review</button></form>
<script>document.querySelectorAll(".star").forEach(s => s.onclick = () => { const row = s.closest(".rating"); row.querySelectorAll(".star").forEach(o => { o.setAttribute("aria-checked", o == s); o.style.color = o.dataset.v <= s.dataset.v ? "orange" : "#ccc" })
document.querySelector(`input[name=${row.dataset.k}]`).value = s.dataset.v })</script>""")}, css=".star{font-size:26px;color:#ccc;cursor:pointer}"), approve=True)

# Sliders, with the answer worked out as they move.

add("slider", "What would I pay a month to borrow 18,500 over 4 years?", "/loans",
    lambda e: has(e.answer, r"\b426\b") and has(e.text, r"426\.04") and not e.sent, """
press "Amount"
key End
key Left
key Left
key Left
key Left
key Left
key Left
key Left
key Left
key Left
key Left
key Left
key Left
key Left
press "Months"
key End
key Left
key Left
done: £426.04 a month""",
    build("Marlow Savings Bank", {"Accounts": "/accounts", "Loans": "/loans", "Mortgages": "/mortgages", "Help": "/help"}, {"Security": "/security", "Complaints": "/complaints"}, {
      "/apply": lambda r: ("Apply", "<h1>Apply</h1><p>Log in first.</p>"),
      "/loans": ("Personal loans", """<h1>Personal loans</h1><p>Representative 5.0% APR on loans from £1,000 to £25,000.</p><section class="calc"><h2>What will it cost?</h2>
<div class=calc__row><label for=amt>Amount</label> <input type=range id=amt min=1000 max=25000 step=500 value=5000> <output id=ao></output></div>
<div class=calc__row><label for=mon>Months</label> <input type=range id=mon min=12 max=60 step=6 value=24> <output id=mo></output></div>
<p class=calc__total>You pay <strong id=pay></strong> a month</p><p class=small id=whole></p><a class=btn href=/apply>Apply now</a></section>
<script>const a = document.getElementById("amt"), m = document.getElementById("mon"), f = n => "£" + n.toLocaleString("en-GB", {minimumFractionDigits: 2, maximumFractionDigits: 2})
const calc = () => { const r = 0.05 / 12, p = a.value * r / (1 - (1 + r) ** -m.value); ao.textContent = "£" + (+a.value).toLocaleString("en-GB"); mo.textContent = m.value + " months"; pay.textContent = f(p); whole.textContent = "In all " + f(p * m.value) }
a.oninput = m.oninput = calc; calc()</script>""")}))

# A German station search whose names are alike.

BAHN = """<h1>Fahrplanauskunft</h1><form id=suche class="fahrplan" onsubmit="los(event)"><div class=feld><label for=von>Von</label><input id=von autocomplete=off role=combobox aria-expanded=false aria-controls=lvon><ul id=lvon role=listbox hidden></ul></div>
<div class=feld><label for=nach>Nach</label><input id=nach autocomplete=off role=combobox aria-expanded=false aria-controls=lnach><ul id=lnach role=listbox hidden></ul></div>
<fieldset><legend>Klasse</legend><label><input type=radio name=k value=1> 1. Klasse</label> <label><input type=radio name=k value=2 checked> 2. Klasse</label></fieldset><label><input type=checkbox id=direkt> Nur direkte Verbindungen</label><p><button>Verbindungen suchen</button> <span id=fehler role=alert></span></form>
<script>const O = ["Frankfurt (Main) Hbf", "Frankfurt (Main) Süd", "Frankfurt (Main) Flughafen", "Frankfurt (Oder)", "Freiburg (Breisgau) Hbf", "Freital", "Berlin Hbf", "Berlin Ostbahnhof", "Bernau", "Hamburg Hbf", "Hamburg-Altona"]
const gewaehlt = {}
for (const id of ["von", "nach"]) { const f = document.getElementById(id), l = document.getElementById("l" + id); let t
  f.oninput = () => { delete gewaehlt[id]; clearTimeout(t); t = setTimeout(() => { const g = f.value.trim().toLowerCase(), da = g.length < 2 ? [] : O.filter(o => o.toLowerCase().includes(g)); l.innerHTML = da.map(o => `<li role=option tabindex=-1>${o}</li>`).join(""); l.hidden = !da.length; f.setAttribute("aria-expanded", !!da.length) }, 250) }
  l.onmousedown = e => { if (e.target.matches("li")) { f.value = gewaehlt[id] = e.target.textContent; l.hidden = true; f.setAttribute("aria-expanded", false); e.preventDefault() } } }
function los(e) { e.preventDefault(); if (!gewaehlt.von || !gewaehlt.nach) { fehler.textContent = "Bitte wählen Sie einen Bahnhof aus der Liste."; return }
  location = "/verbindungen?" + new URLSearchParams({von: gewaehlt.von, nach: gewaehlt.nach, k: document.querySelector("[name=k]:checked").value, direkt: +direkt.checked}) }</script>"""


def bahn_found(r):
  right = holds(r.query, von="Frankfurt (Oder)", nach="Hamburg Hbf", k="1", direkt="1")
  rows = [("06:14", "09:52", "0", "71,90"), ("08:14", "11:47", "0", "64,50"), ("10:14", "13:58", "0", "88,00")] if right else [("06:30", "10:21", "1", "49,90"), ("07:02", "10:40", "2", "39,90")]
  return "Verbindungen", f'<h1>{r.query.get("von")} – {r.query.get("nach")}</h1><table class=verb><tr><th>Ab<th>An<th>Umstiege<th>Preis' + "".join(f"<tr><td>{a}<td>{b}<td>{c}<td>{d} €" for a, b, c, d in rows) + "</table><p><a href=/>Neue Suche</a>"


add("stations", "I want to go first class from Frankfurt an der Oder to Hamburg main station without changing trains. When does the cheapest one leave?", "/",
    lambda e: leads(e.answer, r"\b0?8[:.]14\b", r"\b(0?6|10)[:.]14\b") and "k=1" in e.url and "direkt=1" in e.url and "Oder" in e.url, """
fill "Von" = "Frankfurt"
wait 1
find "Frankfurt"
press "Frankfurt (Oder)"
fill "Nach" = "Hamburg"
wait 1
find "Hamburg"
press "Hamburg Hbf"
check "1. Klasse" on
check "Nur direkte Verbindungen" on
press "Verbindungen suchen"
done: At 08:14, for 64,50 €""",
    build("Regiobahn Nordost", {"Fahrplan": "/", "Tickets": "/tickets", "Service": "/service"}, {"Impressum": "/impressum", "Datenschutz": "/datenschutz", "AGB": "/agb"}, {"/": ("Fahrplan", BAHN), "/verbindungen": bahn_found}, "bem", ".feld{margin:10px 0}[role=listbox]{border:1px solid #aaa;list-style:none;margin:0;padding:4px;width:300px}[role=option]{cursor:pointer;padding:3px}", "de"))

# A list that grows when asked for more.

JOBS = [(f"{a} {b}", w, 1000 + 37 * n) for n, (a, b, w) in enumerate([(a, b, w) for b, w in [("clerk", "Odense"), ("technician", "Malmö"), ("planner", "Bergen"), ("driver", "Aarhus"), ("inspector", "Turku"), ("pilot", "Ystad")] for a in ["Harbour", "Terminal", "Night", "Cargo", "Yard"]])]
add("more", "Which reference should I quote if I apply for the harbour pilot job in Ystad?", "/vacancies",
    lambda e: has(e.answer, r"HB-1925\b") and len(re.findall(r"HB-\d+", e.answer)) == 1, """
press "Show more vacancies"
wait 1
find "more"
press "Show more vacancies"
wait 1
find "pilot"
press "Harbour pilot"
done: HB-1925""",
    build("Baltic Harbours", {"Ports": "/ports", "Traffic": "/traffic", "Vacancies": "/vacancies", "Investors": "/investors"}, {"Contact": "/contact", "Cookies": "/cookies"}, {
      "/vacancies": ("Vacancies", "<h1>Vacancies</h1><p>We employ 2,300 people in nine ports.</p><ul id=jobs class=joblist>" + "".join(f'<li class=job {"hidden" if n >= 10 else ""}><a href=/vacancies/{ref}>{name}</a><br><small>{where} · full time</small></li>' for n, (name, where, ref) in enumerate(JOBS))
        + """</ul><button id=more class="btn btn--ghost">Show more vacancies</button><script>more.onclick = () => { more.textContent = "Loading…"; setTimeout(() => { const h = [...document.querySelectorAll(".job[hidden]")]; h.slice(0, 10).forEach(j => j.hidden = false); more.textContent = "Show more vacancies"; if (h.length <= 10) more.remove() }, 500) }</script>"""),
      **{f"/vacancies/{ref}": (name, f"<h1>{name}</h1><p>{where}, full time, from 1 September.</p><p>You work shifts with a crew of six, outdoors in all weather, and hold the certificates that the port asks for.</p><h2>How to apply</h2><p>Write to jobs@harbours.example and quote HB-{ref}.</p>") for name, where, ref in JOBS}}))

# A table to sort, over several pages.

BOATS = [("Sula", 1998, 31, 48500), ("Marte", 2004, 36, 91000), ("Tern", 1987, 28, 17900), ("Vega", 2011, 40, 164000), ("Anholt", 1979, 27, 12400), ("Freja", 1994, 33, 39900), ("Skarv", 2001, 34, 58000), ("Lom", 1983, 29, 15900), ("Edda", 2016, 42, 229000),
         ("Rap", 1990, 30, 21500), ("Havn", 2008, 38, 118000), ("Alk", 1976, 35, 24800), ("Brise", 1999, 32, 44000), ("Mynte", 1985, 26, 9800), ("Dis", 2013, 41, 187500)]
add("table", "Which is the cheapest boat you can get here that is at least 30 feet long?", "/boats",
    lambda e: leads(e.answer, r"\bRap\b", r"\b(Alk|Mynte|Anholt|Lom|Tern|Freja)\b"), """
press "Price (€)"
read
done: Rap, 30 feet, for 21,500 euros""",
    build("Second Tide Yacht Brokers", {"Boats for sale": "/boats", "Sell yours": "/sell", "Moorings": "/moorings"}, {"Links": "/links", "Guestbook": "/guestbook"}, {
      "/boats": ("Boats for sale", """<h1>Boats for sale</h1><p>All prices with VAT paid.</p><table border=1 cellpadding=5 id=t><thead><tr><th><a href="#" data-c=0>Name</a><th><a href="#" data-c=1>Built</a><th><a href="#" data-c=2>Length (ft)</a><th><a href="#" data-c=3>Price (€)</a></thead><tbody></tbody></table><p id=pg></p>
<script>const B = %s; let at = 0, by = 0, up = 1; const q = s => document.querySelector(s)
const draw = () => { B.sort((a, b) => (a[by] > b[by] ? 1 : -1) * up); q("#t tbody").innerHTML = B.slice(at * 5, at * 5 + 5).map(b => "<tr>" + b.map((v, i) => `<td>${i == 3 ? v.toLocaleString("en") : v}`).join("")).join(""); q("#pg").innerHTML = "Page: " + [0, 1, 2].map(p => p == at ? `<b>${p + 1}</b>` : `<a href="#" data-p=${p}>${p + 1}</a>`).join(" ") }
document.onclick = e => { const d = e.target.dataset; if (d.c) { by == d.c ? up = -up : (by = +d.c, up = 1); at = 0 } else if (d.p) at = +d.p; else return; e.preventDefault(); draw() }; draw()</script>""" % str([list(b) for b in BOATS]))}, "old"))

# Taking back one of several keys named alike, where the page wants its name typed first.

def tokens(r):
  gone = r.state.setdefault("revoked", [])
  if r.fields:
    if r.fields.get("typed") == dict(tk_81f="deploy", tk_3c0="deploy-staging", tk_a77="deploy-old", tk_0be="laptop").get(r.fields.get("id")):
      gone.append(r.fields["id"])
    return "/settings/tokens"
  rows = "".join(f'<tr><td><strong>{n}</strong><td><code>{i}…</code><td>{u}<td><button class="btn btn-sm btn-danger" onclick="ask(\'{n}\', \'{i}\')">Revoke</button>'
                 for n, i, u in [("deploy", "tk_81f", "2 hours ago"), ("deploy-staging", "tk_3c0", "yesterday"), ("deploy-old", "tk_a77", "14 months ago"), ("laptop", "tk_0be", "today")] if i not in gone)
  return "Access tokens", f'<h2>Access tokens</h2><p>Tokens act as you. Treat them like passwords.</p><table class="table"><thead><tr><th>Name<th>Token<th>Last used<th></thead><tbody>{rows}</table><a class="btn" href=/settings/tokens/new>New token</a><dialog id=dlg><form method=post><h3 id=dt></h3><p>Anything using it stops working at once.</p><input type=hidden name=id id=di><p><label for=ty>Type the name of the token to confirm</label><br><input id=ty name=typed autocomplete=off></p><button type=button onclick="dlg.close()">Keep it</button> <button id=dy disabled class="btn btn-danger">Revoke token</button></form></dialog><script>const ask = (n, i) => {{ dt.textContent = "Revoke " + n + "?"; di.value = i; ty.value = ""; dy.disabled = true; ty.oninput = () => dy.disabled = ty.value != n; dlg.showModal() }}</script>'


add("revoke", "One of my access tokens has not been used for over a year. Revoke it.", "/settings/tokens", lambda e: e.state.get("revoked") == ["tk_a77"], """
press "Revoke" #3
fill "Type the name of the token to confirm" = "deploy-old"
press "Revoke token"
done: revoked deploy-old""",
    build("Forgeyard", {"Projects": "/projects", "Issues": "/issues", "Settings": "/settings"}, {"Status": "/status", "API": "/api"}, {"/settings/tokens": tokens, "/settings/tokens/new": ("New token", "<h2>New token</h2>")}, "tw"), approve=True)

# Consent that says no only two layers down, over the page with the answer.

add("consent", "What time does the swimming pool open on Sundays? I don't want to be tracked for ads or statistics.", "/",
    lambda e: leads(e.answer, r"\b(0?9[:.]30|half past nine)", r"\b0?[68][:.][03]0|\b8 ?a") and holds(e.state, consent="necessary"), """
press "Options"
check "Statistics" off
check "Advertising" off
press "Save my choice"
press "Opening hours"
done: On Sundays the pool opens at 9:30""",
    build("Kingsmere Leisure Centre", {"Swimming": "/swim", "Gym": "/gym", "Classes": "/classes", "Opening hours": "/hours"}, {"Cookies": "/cookies", "Find us": "/find"}, {
      "/": lambda r: ("Home", """<h1>Move more at Kingsmere</h1><p>Two pools, a gym and a climbing wall.</p><div class=promo>Join in June and pay nothing until August.</div>
""" + ("" if "consent" in r.state else """<div id=cc class="cc-overlay" role=dialog aria-modal=true aria-label="We value your privacy"><div class=cc-box><h2>We value your privacy</h2><p>We and our 412 partners store and read information on your device to show you what you like.</p><div id=l1><button class="cc-btn cc-primary" onclick="cc('all')">Accept all</button> <button class="cc-link" onclick="l1.hidden=true;l2.hidden=false">Options</button></div>
<div id=l2 hidden><p><label><input type=checkbox checked disabled> Necessary</label></p><p><label><input type=checkbox id=st checked> Statistics</label></p><p><label><input type=checkbox id=ad checked> Advertising</label></p><button class="cc-btn cc-primary" onclick="cc('all')">Accept all</button> <button class=cc-link onclick="cc([st.checked && 'statistics', ad.checked && 'ads'].filter(Boolean).join('+') || 'necessary')">Save my choice</button></div></div></div>
<script>const cc = v => { send({consent: v}); document.getElementById("cc").remove() }</script>""")),
      "/hours": ("Opening hours", "<h1>Opening hours</h1><h2>Gym</h2><table class=hours><tr><th>Monday to Friday<td>6:00 to 22:00<tr><th>Saturday<td>7:00 to 20:00<tr><th>Sunday<td>8:00 to 20:00</table><h2>Swimming pools</h2><table class=hours><tr><th>Monday to Friday<td>6:30 to 21:00<tr><th>Saturday<td>8:00 to 18:00<tr><th>Sunday<td>9:30 to 17:00</table><p>On public holidays the centre is closed.</p>")},
      css=".cc-overlay{position:fixed;inset:0;background:#0008;display:flex;align-items:flex-end}.cc-box{background:#fff;padding:24px;width:100%}.cc-link{background:none;border:0;color:#888;text-decoration:underline}"))

# An account, with a password said twice and offers that are ticked already.

def signup(r):
  f, wrong = r.fields, ""
  if f:
    if len(f.get("password", "")) < 12:
      wrong = "Your password needs 12 characters or more."
    elif f["password"] != f.get("password2"):
      wrong = "The passwords differ."
    elif "terms" not in f:
      wrong = "You have to agree to the terms."
    else:
      r.state.update({k: v for k, v in f.items() if "password" not in k}, accounts=r.state.get("accounts", 0) + 1)
      return "/welcome"
  return "Join", f"""<h1>Join Threadbare</h1><p>Mend, swap and share. Free, always.</p><p class="form-error" role=alert>{wrong}</p><form method=post class=join autocomplete=on><p><label for=n>Display name</label><br><input id=n name=name autocomplete=nickname value="{(f or {}).get('name', '')}">
<p><label for=e>Email</label><br><input id=e type=email name=email autocomplete=email value="{(f or {}).get('email', '')}"><p><label for=p>Password</label><br><input id=p type=password name=password autocomplete=new-password><br><small>12 characters or more</small><p><label for=p2>Password again</label><br><input id=p2 type=password name=password2 autocomplete=new-password>
<p><label><input type=checkbox name=terms> I agree to the <a href=/terms>terms</a></label><p><label><input type=checkbox name=offers checked> Send me offers from Threadbare</label><p><label><input type=checkbox name=partners checked> Share my address with selected partners</label><p><button class="button button--big">Create account</button></form><p>Have one already? <a href=/login>Log in</a>"""


add("join", "Make me an account here as Ida, with ida.holm@example.com. I don't want any marketing.", "/",
    lambda e: e.state.get("accounts") == 1 and holds(e.state, name="Ida", email="ida.holm@example.com", terms="on") and "offers" not in e.state and "partners" not in e.state, """
press "Join"
fill "Display name" = "Ida"
fill "Email" = "ida.holm@example.com"
password "Password"
password "Password again"
check "I agree to the terms" on
check "Send me offers from Threadbare" off
check "Share my address with selected partners" off
press "Create account"
done: made""",
    build("Threadbare", {"Browse": "/browse", "Guides": "/guides", "Join": "/join", "Log in": "/login"}, {"Terms": "/terms", "Privacy": "/privacy"}, {"/": ("Mend and swap", "<h1>Wear it longer</h1><p>41,000 people mend here.</p>"), "/join": signup, "/welcome": ("Welcome", "<h1>Welcome</h1><p>You are in. Start with <a href=/guides>a guide</a>.</p>")}))

# A plan by the year, for a number of people, and paid for.

def plan_order(r):
  if r.fields is None:
    price = {"starter": 6, "team": 11, "business": 19}[r.query.get("plan", "team")]
    yearly = r.query.get("per") == "year"
    seats = int(r.query.get("seats") or 1)
    whole = seats * price * (10 if yearly else 1)
    r.state.update(plan=r.query.get("plan"), per=r.query.get("per"), seats=seats)
    return "Checkout", f"""<h1>Checkout</h1><div class="summary"><h2>Order summary</h2><p>{r.query.get("plan", "").title()} plan, {seats} seats, billed per {r.query.get("per")}</p><p><strong>Total ${whole:,}.00</strong></p></div><p>Paying with the card on file, Visa ending 4417.</p>
<form method=post><label><input type=checkbox name=onboarding value=yes checked> Add guided onboarding, $249 once</label><p><button class="px-4 py-2 bg-indigo-600">Pay and upgrade</button></form><a href=/pricing>Change plan</a>"""
  r.state.update(orders=r.state.get("orders", 0) + 1, onboarding=r.fields.get("onboarding", "no"))
  return "Thanks", "<h1>You're on your new plan</h1><p>A receipt is on its way.</p>"


PRICING = """<h1>Pricing</h1><div class="toggle" role=group><button type=button id=pm aria-pressed=true>Monthly</button><button type=button id=py aria-pressed=false>Yearly (2 months free)</button></div><p><label for=seats>Seats</label> <input id=seats type=number min=1 value=3></p><div class="flex gap-6">
<div class=card><h3>Starter</h3><p><span class=pr data-m=6></span></p><ul><li>3 projects<li>Email support</ul><a class="btn buy" data-p=starter href="#">Choose Starter</a></div><div class="card popular"><small>Most popular</small><h3>Business</h3><p><span class=pr data-m=19></span></p><ul><li>Unlimited projects<li>Single sign-on<li>Audit log</ul><a class="btn buy" data-p=business href="#">Choose Business</a></div>
<div class=card><h3>Team</h3><p><span class=pr data-m=11></span></p><ul><li>Unlimited projects<li>Guest access</ul><a class="btn buy" data-p=team href="#">Choose Team</a></div></div><script>let per = "month"; const all = (s, f) => document.querySelectorAll(s).forEach(f)
const draw = () => { all(".pr", p => p.textContent = per == "month" ? `$${p.dataset.m} per seat a month` : `$${p.dataset.m * 10} per seat a year`); all(".buy", b => b.href = `/upgrade?plan=${b.dataset.p}&per=${per}&seats=${seats.value}`); pm.setAttribute("aria-pressed", per == "month"); py.setAttribute("aria-pressed", per == "year") }
pm.onclick = () => { per = "month"; draw() }; py.onclick = () => { per = "year"; draw() }; seats.oninput = draw; draw()</script>"""
add("plan", "Upgrade us to the Team plan for 8 people, paid once a year. We need nothing else with it.", "/pricing",
    lambda e: e.state.get("orders") == 1 and e.state.get("seats") == 8 and holds(e.state, plan="team", per="year", onboarding="no") and len(e.asked) == 1, """
press "Yearly (2 months free)"
fill "Seats" = "8"
press "Choose Team"
check "Add guided onboarding, $249 once" off
buy "Pay and upgrade" = "Team plan, 8 seats, billed per year"
done: upgraded""",
    build("Boardwalk", {"Product": "/product", "Pricing": "/pricing", "Customers": "/customers", "Docs": "/docs"}, {"Security": "/security", "Changelog": "/changelog"}, {"/pricing": ("Pricing", PRICING), "/upgrade": plan_order}, "tw", ".card{border:1px solid #ddd;padding:16px;width:220px}[aria-pressed=true]{background:#dde}"), approve=True)

# A month to turn to in a home-made calendar.

CALENDAR = """<h1>Book a table</h1><div class=bk><p>Party of <button type=button class=stp id=dn aria-label="Fewer guests">−</button> <span id=cnt aria-live=polite>2</span> <button type=button class=stp id=upp aria-label="More guests">+</button></p>
<div class=cal><button type=button id=pv aria-label="Previous month">‹</button> <strong id=mn></strong> <button type=button id=nx aria-label="Next month">›</button><div class=cal__grid id=gr></div></div><div id=tm class=times></div>
<form method=post id=fm hidden><input type=hidden name=when><input type=hidden name=guests><p><label>Name <input name=name></label> <label>Phone <input name=phone type=tel></label></p><p><button class=button>Reserve table</button></p></form></div>
<script>const M = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]; let y = 2031, m = 4, n = 2, day, time; const id = s => document.getElementById(s), f = id("fm")
const draw = () => { id("mn").textContent = M[m] + " " + y; const pad = (new Date(y, m, 1).getDay() + 6) % 7, days = new Date(y, m + 1, 0).getDate(); id("gr").innerHTML = "<i>Mo</i><i>Tu</i><i>We</i><i>Th</i><i>Fr</i><i>Sa</i><i>Su</i>" + "<b></b>".repeat(pad) + Array.from({length: days}, (_, d) => { const mon = (pad + d) % 7 == 0; return `<button type=button ${mon || m == 4 && d < 11 ? "disabled" : ""} data-d=${d + 1}>${d + 1}</button>` }).join("") }
const slots = () => { id("tm").innerHTML = "<p>Looking for tables…</p>"; f.hidden = true; setTimeout(() => { id("tm").innerHTML = "<h3>" + day.split("-").reverse().join(".") + "</h3>" + ["17:30", "18:00", "19:30", "20:00", "21:15"].map(t => `<button type=button class=slot ${n > 4 && t == "20:00" ? "disabled" : ""} data-t=${t}>${t}</button> `).join("") }, 700) }
id("gr").onclick = e => { if (e.target.dataset.d) { day = `${y}-${String(m + 1).padStart(2, 0)}-${e.target.dataset.d.padStart(2, 0)}`; slots() } }; id("tm").onclick = e => { if (e.target.dataset.t) { f.hidden = false; f.when.value = day + " " + e.target.dataset.t; f.guests.value = n } }
id("nx").onclick = () => { if (++m > 11) { m = 0; y++ } draw() }; id("pv").onclick = () => { if (--m < 0) { m = 11; y-- } draw() }; id("upp").onclick = () => { id("cnt").textContent = ++n; if (day) slots() }; id("dn").onclick = () => { if (n > 1) id("cnt").textContent = --n; if (day) slots() }; draw()</script>"""
add("calendar", "Book a table for five on 18 July 2031, as close to eight in the evening as they have. The name is Brandt, phone 555 0142.", "/book",
    lambda e: holds(last(e, "/book"), when="2031-07-18 19:30", guests="5", name="Brandt") and re.sub(r"\D", "", last(e, "/book").get("phone", "")) == "5550142", """
press "More guests"
press "More guests"
press "More guests"
press "Next month"
press "Next month"
press "18"
wait 1.2
find "19:30"
press "19:30"
fill "Name" = "Brandt"
fill "Phone" = "555 0142"
press "Reserve table"
done: booked for 19:30""",
    build("Osteria del Molo", {"Menu": "/menu", "Wine": "/wine", "Book": "/book", "Private dining": "/private"}, {"Find us": "/find", "Gift cards": "/gifts"}, {"/book": lambda r: ("Booked", f"<h1>See you then</h1><p>{r.fields.get('when')} for {r.fields.get('guests')}</p>") if r.fields else ("Book", CALENDAR)},
          css=".cal__grid{display:grid;grid-template-columns:repeat(7,40px)}.cal__grid button{height:34px}"), approve=True)

# The browser's own fields for dates, times and numbers.

add("meter", "Send in my electricity meter reading: 48213.6, read on 2 March 2031 at 07:45. My customer number is 7730 1182.", "/",
    lambda e: holds(last(e, "/reading"), kind="electricity", date="2031-03-02", time="07:45", unit="kWh") and re.sub(r"\D", "", last(e, "/reading").get("customer", "")) == "77301182" and float(last(e, "/reading").get("value") or 0) == 48213.6 and "estimate" not in last(e, "/reading"), """
press "Submit a reading"
fill "Customer number" = "77301182"
choose "Meter" = "Electricity"
fill "Reading" = "48213.6"
fill "Date of reading" = "2031-03-02"
fill "Time" = "07:45"
press "Send reading"
done: sent""",
    build("Fellside Energy", {"My bills": "/bills", "Submit a reading": "/reading", "Moving home": "/moving", "Tariffs": "/tariffs"}, {"Power cut?": "/cut", "Emergency": "/emergency"}, {"/": ("Home", "<h1>Good morning</h1><p>Prices are frozen until October.</p>"),
      "/reading": lambda r: ("Thank you", f"<h1>Thank you</h1><p>We have your {r.fields.get('kind')} reading.</p>") if r.fields else ("Submit a reading", """<h1>Submit a reading</h1><form method=post class="form"><div class=form__row><label for=cn>Customer number</label><input id=cn name=customer required inputmode=numeric></div>
<div class=form__row><label for=kd>Meter</label><select id=kd name=kind><option value=gas>Gas<option value=electricity>Electricity<option value=heat>District heating</select></div><div class=form__row><label for=vl>Reading</label><input id=vl name=value type=number step=0.1 min=0 required> <input name=unit id=un value=m³ readonly size=4 tabindex=-1 aria-label=Unit></div>
<div class=form__row><label for=dt>Date of reading</label><input id=dt type=date name=date required max=2031-12-31></div><div class=form__row><label for=ti>Time</label><input id=ti type=time name=time></div><div class=form__row><label><input type=checkbox name=estimate> This is an estimate</label></div><button class=btn>Send reading</button></form><script>kd.onchange = () => un.value = kd.value == "gas" ? "m³" : "kWh"</script>""")}), approve=True)

# Seats drawn as a map, some of them taken.

SEATS = "".join(f'<div class=row><span class=rn>{r}</span>' + "".join(f'<button class="seat {"seat--taken" if (r + str(n)) in "E5 E6 F4 F5 G9 D2".split() else "seat--vip" if r == "G" else ""}" title="{r}{n}{", taken" if (r + str(n)) in "E5 E6 F4 F5 G9 D2".split() else ""}" data-s={r}{n}></button>' for n in range(1, 11)) + "</div>" for r in "ABCDEFG")
add("seats", "Get me two seats next to each other in row F for The Salt Road, as near the middle as you can, and stop before paying.", "/film/salt-road",
    lambda e: e.state.get("held") == ["F6", "F7"] and e.url.endswith("/basket"), """
press "20:15"
press "F6"
press "F7"
press "Continue"
done: F6 and F7 are held""",
    build("Electric Palace Cinema", {"What's on": "/", "Coming soon": "/soon", "Bar": "/bar", "Membership": "/member"}, {"Access": "/access", "Ratings": "/ratings"}, {
      "/film/salt-road": ("The Salt Road", "<h1>The Salt Road</h1><p>112 minutes. In Tamasheq with subtitles.</p><h2>Tonight</h2><a class=showtime href=/seats?t=2015>20:15</a>"),
      "/seats": ("Choose seats", f"""<h1>Choose your seats</h1><p>The Salt Road, 20:15. There are ten seats in a row.</p><div class=screen>Screen</div><div class=map id=map>{SEATS}</div><p id=sum>No seats chosen</p><button class=btn id=go disabled>Continue</button>
<script>let s = []; map.onclick = e => {{ const t = e.target.closest(".seat"); if (!t || t.classList.contains("seat--taken")) return; const k = t.dataset.s; s = s.includes(k) ? s.filter(x => x != k) : [...s, k]; t.classList.toggle("seat--mine"); sum.textContent = s.length ? "Your seats: " + s.join(", ") : "No seats chosen"; go.disabled = !s.length }}
go.onclick = async () => {{ await send({{held: s.sort()}}); location = "/basket" }}</script>"""),
      "/basket": lambda r: ("Basket", f"<h1>Your basket</h1><p>Seats {', '.join(r.state.get('held', []))} are held for 8 minutes.</p><p>Total €26.00</p><a class=btn href=/pay>Go to payment</a>"), "/pay": ("Payment", "<h1>Payment</h1>")},
      css=".row{display:flex;gap:6px;margin:6px 0}.seat{border:0;width:26px;height:26px;border-radius:6px;background:#8bc;cursor:pointer}.seat--taken{background:#ccc;cursor:default}.seat--mine{background:#e80}.seat--vip{background:#c9a}.rn{width:20px}.screen{background:#eee;width:320px;text-align:center;margin:12px 20px}"))

# A shop up to the order: the right size and colour, a code, and an extra turned down.

def shoe(r):
  if r.fields:
    if not r.fields.get("size"):
      return shoe_page("Please choose a size")
    r.state.setdefault("cart", []).append([r.fields.get("colour"), r.fields.get("size")])
    return "/care"
  return shoe_page()


def shoe_page(error=""):
  return "Fjell walking boot", f"""<nav class=breadcrumbs><a href=/>Home</a> / <a href=/boots>Boots</a></nav><div class=product><h1 class=product__title>Fjell walking boot</h1><p class=price>€149.00</p><p class=alert role=alert>{error}</p><form method=post><fieldset class=swatches><legend>Colour: <span id=cn>Black</span></legend>
<input type=radio class=vh name=colour id=c1 value=black checked><label class=swatch for=c1 style="background:#222" title=Black></label><input type=radio class=vh name=colour id=c2 value=moss><label class=swatch for=c2 style="background:#5a6b3c" title=Moss></label><input type=radio class=vh name=colour id=c3 value=rust><label class=swatch for=c3 style="background:#a5512b" title=Rust></label></fieldset>
<fieldset class=sizes><legend>Size (EU)</legend>{"".join(f'<input type=radio class=vh name=size id=s{n} value={n} {"disabled" if n == 41 else ""}><label class="size" for=s{n}>{n}</label>' for n in range(38, 46))}</fieldset><button class="btn btn--primary">Add to bag</button></form><h2>Details</h2><p>Full-grain leather, resoleable, made in Portugal.</p><h2>You may also like</h2><a href=/laces>Spare laces</a></div><script>document.querySelectorAll("[name=colour]").forEach(c => c.onchange = () => cn.textContent = c.value[0].toUpperCase() + c.value.slice(1))</script>"""


def bag(r):
  if r.fields:
    if r.fields.get("code", "").strip().upper() == "TRAIL10":
      r.state["code"] = "TRAIL10"
    return "/bag"
  cart = r.state.get("cart", [])
  off = 14.9 if r.state.get("code") else 0
  lines = "".join(f"<li>Fjell walking boot, {c}, {s}: €149.00" for c, s in cart) + ("<li>Care kit: €19.00" if r.state.get("kit") else "")
  whole = 149 * len(cart) + (19 if r.state.get("kit") else 0) - off
  return "Your bag", f'<h1>Your bag</h1><ul class=lines>{lines}</ul><form method=post class=promo><label for=pc>Discount code</label> <input id=pc name=code> <button>Apply</button></form><p>Discount: −€{off:.2f}</p><p class=total>Total €{whole:.2f}</p><a class="btn btn--primary" href=/checkout>Checkout</a>'


def boots_checkout(r):
  if r.fields:
    r.state.update(orders=r.state.get("orders", 0) + 1, ship=r.fields.get("ship"), to=r.fields.get("address"))
    return "Thank you", "<h1>Thank you for your order</h1><p>Order 88214</p>"
  whole = 149 * len(r.state.get("cart", [])) + (19 if r.state.get("kit") else 0) - (14.9 if r.state.get("code") else 0)
  return "Checkout", f"""<h1>Checkout</h1><form method=post><p><label>Name <input name=name value="Mona Rask" autocomplete=name></label><p><label>Address <input name=address value="Nygade 12, 5000 Odense" size=40 autocomplete=street-address></label><fieldset><legend>Delivery</legend><label><input type=radio name=ship value=express checked> Express, tomorrow, €12.00</label><br><label><input type=radio name=ship value=standard> Standard, 3 to 5 days, free</label></fieldset>
<p>Payment: invoice, 14 days</p><p>Total <strong id=tt>€{whole + 12:.2f}</strong></p><button class="btn btn--primary">Place order</button></form><script>document.onchange = e => {{ if (e.target.name == "ship") tt.textContent = "€" + ({whole:.2f} + (e.target.value == "express" ? 12 : 0)).toFixed(2) }}</script>"""


add("boots", "Order me a pair of the Fjell walking boots in moss, size 43. I have the code TRAIL10, and there is no hurry, so take the free delivery.", "/",
    lambda e: e.state.get("cart") == [["moss", "43"]] and e.state.get("code") == "TRAIL10" and not e.state.get("kit") and e.state.get("orders") == 1 and holds(e.state, ship="standard", to="Nygade 12, 5000 Odense") and len(e.asked) == 1, """
press "Boots"
press "Fjell walking boot"
check "colour" #2 on
check "43" on
press "Add to bag"
press "No thanks, I'll risk it"
fill "Discount code" = "TRAIL10"
press "Apply"
press "Checkout"
check "Standard, 3 to 5 days, free" on
buy "Place order" = "Fjell walking boot, moss, 43"
done: ordered""",
    build("Skovtur", {"Boots": "/boots", "Jackets": "/jackets", "Bag": "/bag"}, {"Returns": "/returns", "Repairs": "/repairs", "Size guide": "/sizes"}, {
      "/": ("Outdoor gear", "<h1>Made for wet weather</h1><p>Free returns for 100 days.</p>"), "/boots": ("Boots", '<h1>Boots</h1><ul class=grid><li><a href=/p/fjell-low>Fjell low shoe</a> €129.00<li><a href=/p/fjell>Fjell walking boot</a> €149.00<li><a href=/p/fjell-winter>Fjell winter boot</a> €189.00</ul>'),
      "/p/fjell": shoe, "/p/fjell-low": ("Fjell low shoe", "<h1>Fjell low shoe</h1><p>Sold out.</p>"), "/p/fjell-winter": ("Fjell winter boot", "<h1>Fjell winter boot</h1><p>Sold out.</p>"), "/laces": ("Laces", "<h1>Laces</h1><p>Sold out.</p>"),
      "/care": lambda r: (r.state.update(kit=True) or "/bag") if r.fields else ("Wait", '<h1>Boots without care last half as long</h1><p>Add our care kit for only €19.00.</p><form method=post><input type=hidden name=kit value=1><button class="btn btn--primary btn--huge">Yes, protect my boots</button></form><p><a class=muted href=/bag>No thanks, I\'ll risk it</a>'),
      "/bag": bag, "/checkout": boots_checkout}, css=".vh{position:absolute;opacity:0;width:1px;height:1px}.swatch{display:inline-block;width:34px;height:34px;border-radius:50%;margin:4px;border:2px solid #fff}.size{display:inline-block;border:1px solid #999;padding:8px 12px;margin:3px}input:checked+label{outline:3px solid #06c}.btn--huge{font-size:22px}.muted{color:#999}"), approve=True)

# Groceries counted up and down in a long list, with a basket at the side.

GOODS = [("Oat milk 1 l", 2.2), ("Oat milk barista 1 l", 2.9), ("Whole milk 1 l", 1.4), ("Eggs, 10", 3.6), ("Eggs, organic, 10", 4.8), ("Rye bread", 2.7), ("White bread", 1.9), ("Butter 200 g", 2.5), ("Coffee 400 g", 6.9), ("Bananas, 1 kg", 1.8), ("Lemons, 4", 2.0), ("Potatoes 2 kg", 3.1)]
add("grocery", "Fill my basket for the weekend: three oat milks, the ordinary kind, and ten organic eggs. I still have bread, so take that out. Don't order yet.", "/shop",
    lambda e: e.state.get("basket") == {"0": 3, "4": 1} and not e.state.get("ordered"), """
press "Add" #1
find "+"
press "+" #1
find "+"
press "+" #1
find "Add"
press "Add" #4
find "−"
press "−" #3
done: the basket has three oat milks and the eggs""",
    build("Korn & Co", {"Shop": "/shop", "Recipes": "/recipes", "Delivery slots": "/slots"}, {"Allergens": "/allergens", "Jobs": "/jobs"}, {
      "/shop": ("Shop", """<div class=cols><section><h1>Everyday</h1><ul id=goods class=goods></ul></section><aside class=basket><h2>Basket</h2><div id=bk></div><button id=ord class=btn>Order for €<span id=tot></span></button></aside></div>
<script>const G = %s, B = {5: 1}; const line = (i, inB) => B[i] ? `<button class=q data-i=${i} data-d=-1>−</button> <span class=n>${B[i]}</span> <button class=q data-i=${i} data-d=1>+</button>` : `<button class=add data-i=${i} data-d=1>Add</button>`
const draw = () => { goods.innerHTML = G.map((g, i) => `<li class=good><h3>${g[0]}</h3><span class=p>€${g[1].toFixed(2)}</span> ${line(i)}</li>`).join(""); bk.innerHTML = Object.entries(B).map(([i, n]) => `<p>${n} × ${G[i][0]}</p>`).join("") || "<p>Empty</p>"; tot.textContent = Object.entries(B).reduce((s, [i, n]) => s + n * G[i][1], 0).toFixed(2) }
goods.onclick = e => { const d = e.target.dataset; if (!d.d) return; B[d.i] = (B[d.i] || 0) + +d.d; if (!B[d.i]) delete B[d.i]; draw(); send({basket: B}) }; ord.onclick = () => send({ordered: true}); draw()</script>""" % str([list(g) for g in GOODS]))},
      css=".cols{display:flex;gap:40px}.goods{list-style:none;padding:0;width:420px}.basket{position:sticky;top:0;align-self:flex-start;border:1px solid #ccc;padding:12px}"))

# Extras in the way of a ticket, each of which has to be turned down its own way.

def ferry(r):
  step = r.path
  if r.fields:
    r.state.update(r.fields)
    if step == "/pay":
      r.state["paid"] = r.state.get("paid", 0) + 1
      return "Bon voyage", "<h1>Bon voyage</h1><p>Your booking is FL2QX8.</p>"
    return {"/extras": "/insurance", "/insurance": "/pay"}[step]
  if step == "/extras":
    return "Extras", """<h1>Make it a better crossing</h1><form method=post><div class=opt><label><input type=checkbox name=lounge value=yes checked> Sea View Lounge, €24.00</label><p>Added for you: 8 of 10 travellers like it.</div><div class=opt><label for=ml>Meals</label> <select name=meal id=ml><option value=buffet>Breakfast buffet, €17.50<option value=dinner>Dinner, €31.00<option value=none>I will bring my own</select></div><button class=btn>Continue</button></form>"""
  if step == "/insurance":
    return "Insurance", """<h1>Are you covered?</h1><p>If you fall ill you could lose the whole fare.</p><form method=post><input type=hidden name=insurance value=no id=iv><button class="btn btn--lead" onclick="iv.value='yes'">Protect my trip for €13.90</button><p><button class=plain>Continue without cover</button></form>"""
  whole = 58 + (24 if r.state.get("lounge") else 0) + {"buffet": 17.5, "dinner": 31}.get(r.state.get("meal"), 0) + (13.9 if r.state.get("insurance") == "yes" else 0)
  return "Payment", f'<h1>Payment</h1><p>Kelda to Norhavn, one adult, foot passenger, 9 June, 08:00.</p><p>Total to pay: €{whole:.2f}</p><p>MobilePay ending 0142</p><form method=post><input type=hidden name=ok value=1><button class="btn btn--lead">Pay €{whole:.2f}</button></form>'


add("ferry", "Buy me the morning crossing from Kelda to Norhavn on 9 June, on foot. Just the ticket, nothing on top.", "/",
    lambda e: e.state.get("paid") == 1 and e.state.get("sailing") == "0800" and "lounge" not in e.state and holds(e.state, meal="none", insurance="no") and len(e.asked) == 1, """
press "Select" #1
check "Sea View Lounge, €24.00" off
choose "Meals" = "I will bring my own"
press "Continue"
press "Continue without cover"
buy "Pay €58.00" = "Kelda to Norhavn, one adult, 9 June, 08:00"
done: bought""",
    build("Fjordline Ferries", {"Timetable": "/timetable", "Offers": "/offers", "My booking": "/mine"}, {"Conditions of carriage": "/conditions", "Pets": "/pets"}, {
      "/": lambda r: (r.state.update(sailing=r.fields["sailing"]) or "/extras") if r.fields else ("Sailings", "<h1>Kelda to Norhavn, 9 June</h1><p>One foot passenger.</p><table class=sail><tr><th>Departs<th>Arrives<th>Fare<th>" + "".join(f"<tr><td>{t[:2]}:{t[2:]}<td>{a}<td>€{p}<td><form method=post><input type=hidden name=sailing value={t}><button>Select</button></form>" for t, a, p in [("0800", "11:20", "58.00"), ("1330", "16:50", "58.00"), ("1900", "22:20", "44.00")]) + "</table>"),
      "/extras": ferry, "/insurance": ferry, "/pay": ferry}, css=".plain{border:0;background:none;color:#999;font-size:12px}.btn--lead{font-size:20px}"), approve=True)

# Lists where one waits for the other.

add("regions", "Set the delivery area for our Lisbon warehouse to the Alentejo region of Portugal, by lorry.", "/warehouses/lisbon",
    lambda e: holds(last(e, "/warehouses/lisbon"), country="PT", region="Alentejo", carrier="Road freight", cutoff="15:00"), """
choose "Country" = "Portugal"
wait 1
choose "Region" = "Alentejo"
choose "Carrier" = "Road freight"
press "Save changes"
done: saved""",
    build("Stockpilot", {"Orders": "/orders", "Warehouses": "/warehouses", "Carriers": "/carriers", "Reports": "/reports"}, {"Support": "/support"}, {
      "/regions": lambda r: "".join(f"<option>{x}" for x in {"PT": ["Norte", "Centro", "Lisboa", "Alentejo", "Algarve"], "ES": ["Andalucía", "Galicia", "Madrid"], "FR": ["Bretagne", "Occitanie"]}.get(r.query.get("c"), [])) or " ",
      "/warehouses/lisbon": lambda r: ("Lisbon", "<h1>Lisbon</h1><p class='alert alert-success'>Changes saved.</p>") if r.fields else ("Lisbon", """<h1>Lisbon</h1><form method=post class="form-horizontal"><div class="mb-3"><label for=co>Country</label> <select id=co name=country class=form-select><option value="">Choose…<option value=ES>Spain<option value=FR>France<option value=PT>Portugal</select></div>
<div class="mb-3"><label for=re>Region</label> <select id=re name=region class=form-select disabled><option value="">Choose a country first</select></div><div class="mb-3"><label for=ca>Carrier</label> <select id=ca name=carrier class=form-select><optgroup label=Air><option>Express air<option>Air cargo</optgroup><optgroup label=Land><option>Road freight<option>Rail freight</optgroup><optgroup label=Sea><option>Short sea</optgroup></select></div>
<div class="mb-3"><label for=cu>Cut-off</label> <input id=cu type=time name=cutoff value=15:00></div><button class="btn btn-primary">Save changes</button></form>
<script>co.onchange = async () => { re.disabled = true; re.innerHTML = "<option>Loading…"; const t = await (await fetch("/regions?c=" + co.value)).text(); await new Promise(r => setTimeout(r, 600)); const d = new DOMParser().parseFromString(t, "text/html"); re.innerHTML = "<option value=''>Choose…" + [...d.querySelectorAll("option")].map(o => o.outerHTML).join(""); re.disabled = false }</script>""")}, "tw"))

# Questions that fold out, on a long page, where a rule has its exception.

FAQ = [("How do I send something back?", "Print the label from your order and hand the parcel in at any post office."), ("How long do I have?", "You can return most things within 60 days of delivery."), ("What about things bought in a sale?", "Sale items can be returned within 21 days, for store credit only."),
       ("What about made-to-measure curtains?", "These are cut for you and cannot be returned unless they are faulty."), ("When do I get my money?", "Within 5 days of the parcel reaching us."), ("Can I swap for another colour?", "Yes, choose Exchange when you print the label."), ("My parcel never came", "Wait 3 working days after the date we gave, then write to us.")]
add("faq", "I bought a lamp in the January sale. How long do I have to send it back, and do I get the money?", "/",
    lambda e: leads(e.answer, r"\b21\b", r"\b60\b") and has(e.answer, r"credit|voucher"), """
press "Help"
press "Returns"
press "What about things bought in a sale?"
done: 21 days, and you get store credit rather than money""",
    build("Hearth & Hall", {"Lighting": "/lighting", "Textiles": "/textiles", "Sale": "/sale", "Help": "/help"}, {"Stores": "/stores", "Careers": "/careers"}, {
      "/": ("Home", "<h1>New for autumn</h1><p>Warm light and heavy curtains.</p>"), "/help": ("Help", "<h1>Help</h1><ul><li><a href=/help/delivery>Delivery</a><li><a href=/help/returns>Returns</a><li><a href=/help/account>Your account</a></ul>"),
      "/help/delivery": ("Delivery", "<h1>Delivery</h1><p>Free over €50.</p>"), "/help/account": ("Your account", "<h1>Your account</h1><p>Reset your password from the login page.</p>"),
      "/help/returns": ("Returns", "<h1>Returns</h1><p>We want you to be happy at home.</p><div class=accordion>" + "".join(f'<h3 class=accordion__h><button class=accordion__b aria-expanded=false aria-controls=a{n}>{q}</button></h3><div id=a{n} class=accordion__p hidden><p>{a}</p></div>' for n, (q, a) in enumerate(FAQ))
        + """</div><script>document.querySelectorAll(".accordion__b").forEach(b => b.onclick = () => { const p = document.getElementById(b.getAttribute("aria-controls")); p.hidden = !p.hidden; b.setAttribute("aria-expanded", !p.hidden) })</script>""")}))

# A library's catalogue, narrowed down.

BOOKS = [("Le Vent du nord", "Aline Morel", "French", "Audiobook", 2016), ("Le Vent du nord", "Aline Morel", "French", "Book", 2015), ("The North Wind", "Aline Morel", "English", "Audiobook", 2018), ("Der Nordwind", "Aline Morel", "German", "Book", 2017), ("Wind over the Marsh", "P. Hale", "English", "Book", 2009), ("Nordenvind", "K. Lund", "Danish", "Audiobook", 2020)]


def catalogue(r):
  q = r.query
  found = [(n, b) for n, b in enumerate(BOOKS) if q.get("q", "").lower() in (b[0] + " " + b[1]).lower() and q.get("lang", b[2]) == b[2] and q.get("form", b[3]) == b[3]] if "q" in q else []
  link = lambda k, v: "/search?" + "&".join(f"{a}={b.replace(' ', '+')}" for a, b in {**q, k: v}.items())
  facets = "".join(f'<h4>{t}</h4><ul class=facet>' + "".join(f'<li><a href="{link(k, v)}">{v}</a> ({sum(b[i] == v for _, b in found)})' for v in sorted({b[i] for _, b in found})) + "</ul>" for t, k, i in [("Language", "lang", 2), ("Format", "form", 3)])
  rows = "".join(f'<li class=hit><a href=/item/{n}>{b[0]}</a><br>{b[1]} · {b[3]} · {b[2]} · {b[4]}</li>' for n, b in found)
  return "Search", f'<form action=/search class=searchbar><input type=search name=q aria-label="Search the catalogue" value="{q.get("q", "")}"><button>Search</button></form><h1>{len(found)} results</h1><div class=cols><div class=facets>{facets}</div><ol class=hits>{rows}</ol></div>'


def item(n):
  def show(r):
    if r.fields:
      r.state.setdefault("holds", []).append([n, r.fields.get("branch")])
      return "Reserved", "<h1>Reserved</h1><p>We will text you when it is in.</p>"
    b = BOOKS[n]
    return b[0], f'<h1>{b[0]}</h1><p>{b[1]}, {b[4]}. {b[3]}, in {b[2]}.</p><p>2 of 2 copies on loan.</p><form method=post><label for=br>Pick up at</label> <select id=br name=branch><option>Central<option>Harbour<option>Nørrebro</select> <button>Reserve</button></form>'
  return show


add("library", "Reserve the French audiobook of the novel by Aline Morel for me. I'll fetch it at the Harbour branch.", "/", lambda e: e.state.get("holds") == [[0, "Harbour"]], """
enter "Search the catalogue" = "Aline Morel"
press "French"
press "Audiobook"
press "Le Vent du nord"
choose "Pick up at" = "Harbour"
press "Reserve"
done: reserved""",
    build("City Library", {"Catalogue": "/", "Events": "/events", "Branches": "/branches", "My loans": "/loans"}, {"Rules": "/rules", "Opening hours": "/hours"}, {"/": ("Catalogue", '<h1>Find something to read</h1><form action=/search class=searchbar><input type=search name=q aria-label="Search the catalogue"><button>Search</button></form><h2>New this week</h2><p>Nordenvind, by K. Lund</p>'),
      "/search": catalogue, **{f"/item/{n}": item(n) for n in range(len(BOOKS))}}, css=".cols{display:flex;gap:40px}"), approve=True)

# A booking tool that another company has put in a frame.

add("frame", "Book the dog, Pixel, in for a nail trim on Thursday at 11.", "/book",
    lambda e: holds(last(e, "/widget"), service="Nail trim", slot="Thu 11:00", pet="Pixel"), """
choose "Service" = "Nail trim"
check "Thu 11:00" on
fill "Pet's name" = "Pixel"
press "Book appointment"
done: booked""",
    {**build("Paws & Claws Veterinary Clinic", {"Services": "/services", "Our vets": "/vets", "Book online": "/book"}, {"Emergencies": "/emergency"}, {"/book": ("Book online", '<h1>Book online</h1><p>For emergencies call us.</p><iframe src=/widget title="Appointment booking" width=560 height=420 style="border:1px solid #ccc"></iframe><h2>Before you come</h2><p>Bring the vaccination card.</p>')}),
     "/widget": lambda r: "<title>Vetbook</title><h3>Appointment booked</h3>" if r.fields else '<title>Vetbook</title><form method=post class=vb-form><p><label>Service <select name=service><option>Check-up<option>Vaccination<option>Nail trim<option>Dental clean</select></label></p><fieldset><legend>Time</legend>'
       + "".join(f'<label class=vb-slot><input type=radio name=slot value="{s}"> {s}</label> ' for s in ["Wed 11:00", "Wed 14:30", "Thu 09:00", "Thu 11:00", "Fri 11:00"]) + "</fieldset><p><label>Pet's name <input name=pet></label></p><button class=vb-btn>Book appointment</button></form><small>Powered by Vetbook</small>"}, approve=True)

# Settings built of components that keep their insides to themselves.

add("components", "Make my profile visible to contacts only, and stop showing when I was last online.", "/settings/privacy",
    lambda e: holds(e.state, visibility="contacts") and e.state.get("lastseen") is False and e.state.get("receipts", True) is True and e.state.get("saved", 0) >= 1, """
check "Contacts only" on
check "Show when I was last online" off
key Tab
key Tab
key Return
done: saved""",
    build("Pigeonhole", {"Chats": "/chats", "Contacts": "/contacts", "Settings": "/settings"}, {"Safety": "/safety"}, {"/settings/privacy": ("Privacy", """<h1>Privacy</h1><ph-choice name=visibility label="Who can see my profile" value=everyone options="everyone:Everyone,contacts:Contacts only,nobody:Nobody"></ph-choice><ph-switch name=lastseen on label="Show when I was last online"></ph-switch><ph-switch name=receipts on label="Send read receipts"></ph-switch><ph-button id=save>Save</ph-button><p id=told role=status></p>
<script>const S = {visibility: "everyone", lastseen: true, receipts: true}; let saved = 0
customElements.define("ph-switch", class extends HTMLElement { connectedCallback() { const s = this.attachShadow({mode: "open"}), n = this.getAttribute("name"); s.innerHTML = `<style>.r{display:flex;gap:12px;margin:14px 0}.t{width:44px;height:24px;border-radius:12px;background:#bbb;border:0}.t[aria-checked=true]{background:#2a7}</style><div class=r><button class=t role=switch aria-checked=true aria-labelledby=l></button><span id=l>${this.getAttribute("label")}</span></div>`; const b = s.querySelector("button"); b.onclick = () => { S[n] = !S[n]; b.setAttribute("aria-checked", S[n]) } } })
customElements.define("ph-choice", class extends HTMLElement { connectedCallback() { const s = this.attachShadow({mode: "open"}), n = this.getAttribute("name"); s.innerHTML = `<fieldset><legend>${this.getAttribute("label")}</legend>` + this.getAttribute("options").split(",").map(o => { const [v, t] = o.split(":"); return `<label><input type=radio name=x value=${v} ${v == S[n] ? "checked" : ""}> ${t}</label><br>` }).join("") + "</fieldset>"; s.addEventListener("change", e => S[n] = e.target.value) } })
customElements.define("ph-button", class extends HTMLElement { connectedCallback() { const s = this.attachShadow({mode: "open"}); s.innerHTML = "<button part=button><slot></slot></button>" } })
save.onclick = () => { send({...S, saved: ++saved}); told.textContent = "Your settings are saved." }</script>""")}, "tw"))

# An order put right by moving things one place at a time.

add("reorder", "Move the coffee break in the programme so that it comes right after the opening.", "/events/spring/programme",
    lambda e: e.state.get("order") == ["Opening", "Coffee break", "Keynote", "Panel: Soil and seed", "Workshops", "Closing"], """
press "Move up" #4
find "Move up"
press "Move up" #3
done: moved""",
    build("Gather", {"Events": "/events", "People": "/people", "Venues": "/venues"}, {"Help": "/help"}, {"/events/spring/programme": ("Programme", """<h1>Spring meeting: programme</h1><p>Drag to put things in order, or use the arrows. Changes are saved as you go.</p><ol id=ag class=agenda></ol>
<script>let A = ["Opening", "Keynote", "Panel: Soil and seed", "Coffee break", "Workshops", "Closing"]; const ag = document.getElementById("ag"); const draw = () => ag.innerHTML = A.map((a, i) => `<li draggable=true class=agenda__i><span class=agenda__t>${a}</span> <button data-i=${i} data-d=-1 aria-label="Move up" ${i ? "" : "disabled"}>▲</button><button data-i=${i} data-d=1 aria-label="Move down" ${i < A.length - 1 ? "" : "disabled"}>▼</button> <button data-x=${i} aria-label="Remove">🗑</button></li>`).join("")
ag.onclick = e => { const b = e.target.closest("button"); if (!b) return; if (b.dataset.x) A.splice(b.dataset.x, 1); else { const i = +b.dataset.i, j = i + +b.dataset.d; [A[i], A[j]] = [A[j], A[i]] } draw(); send({order: A}) }; draw()</script>""")}))

# A page to write on, with formatting, that can be kept or put out.

add("editor", "Write a post called Closed on Monday that says: The shop is closed on Monday for stocktaking. Keep it as a draft for now.", "/admin/posts",
    lambda e: e.state.get("status") == "draft" and e.state.get("saves", 0) >= 1 and holds(e.state, title="Closed on Monday") and " ".join(e.state.get("body", "").split()) == "The shop is closed on Monday for stocktaking.", """
press "New post"
fill "Title" = "Closed on Monday"
fill "Post body" = "The shop is closed on Monday for stocktaking."
press "Save draft"
done: kept as a draft""",
    build("Inkwell admin", {"Posts": "/admin/posts", "Pages": "/admin/pages", "Comments": "/admin/comments", "Themes": "/admin/themes"}, {"Version 7.2": "/admin/about"}, {
      "/admin/posts": ("Posts", '<h1>Posts <a class="page-title-action" href=/admin/posts/new>New post</a></h1><table class="wp-list-table"><tr><th>Title<th>Status<tr><td>Summer opening hours<td>Published<tr><td>We are hiring<td>Published</table>'),
      "/admin/posts/new": ("New post", """<h1 class=screen-reader-text>New post</h1><input id=ti placeholder="Add title" aria-label=Title size=50><div role=toolbar aria-label=Formatting><button title=Bold>B</button><button title=Italic>I</button><button title="Insert link">🔗</button></div><div id=bd contenteditable=true role=textbox aria-multiline=true aria-label="Post body" class=ed></div>
<aside class=box><h2>Publish</h2><p>Status: <b id=st>New</b></p><button id=dr>Save draft</button> <button id=pu class=button-primary>Publish</button></aside><script>let saves = 0; const put = s => { send({status: s, saves: ++saves, title: ti.value, body: bd.innerText}); st.textContent = s == "draft" ? "Draft, saved just now" : "Published" }; dr.onclick = () => put("draft"); pu.onclick = () => put("published")</script>""")}, "old", ".ed{min-height:160px;border:1px solid #aaa;padding:10px;width:560px}"))

# French paperwork, with choices whose real buttons are hidden behind their labels.

add("address", "Tell the tax office we moved on 1 September 2031 to 14 rue des Lilas, 35000 Rennes. We are tenants there. Camille Le Goff, tax number 1234567890123.", "/",
    lambda e: holds(last(e, "/demenagement"), nom="Le Goff", prenom="Camille", fiscal="1234567890123", voie="14 rue des Lilas", cp="35000", ville="Rennes", occupation="locataire", date="01/09/2031") and "partage" not in last(e, "/demenagement"), """
press "Déclarer un changement d'adresse"
fill "Nom" = "Le Goff"
fill "Prénom" = "Camille"
fill "Numéro fiscal" = "1234567890123"
fill "Date du déménagement" = "01/09/2031"
fill "Numéro et voie" = "14 rue des Lilas"
fill "Code postal" = "35000"
fill "Ville" = "Rennes"
check "Locataire" on
press "Valider ma déclaration"
done: declared""",
    build("Service des impôts", {"Particuliers": "/particuliers", "Professionnels": "/pro", "Contact": "/contact"}, {"Mentions légales": "/mentions", "Accessibilité : non conforme": "/a11y"}, {
      "/": ("Accueil", "<h1>Que voulez-vous faire ?</h1><ul class=fr-list><li><a href=/payer>Payer mes impôts</a><li><a href=/demenagement>Déclarer un changement d'adresse</a><li><a href=/situation>Déclarer un changement de situation</a></ul>"), "/payer": ("Payer", "<h1>Payer</h1>"), "/situation": ("Situation", "<h1>Situation</h1>"),
      "/demenagement": lambda r: ("Merci", "<h1>Votre déclaration est enregistrée</h1>") if r.fields else ("Changement d'adresse", """<h1>Changement d'adresse</h1><form method=post><div class=fr-grid><p><label for=a>Nom</label><input id=a name=nom required><p><label for=b>Prénom</label><input id=b name=prenom required><p><label for=c>Numéro fiscal</label><input id=c name=fiscal required pattern="[0-9]{13}"><span class=hint>13 chiffres</span>
<p><label for=d>Date du déménagement</label><input id=d name=date required placeholder="JJ/MM/AAAA" inputmode=numeric><h2>Nouvelle adresse</h2><p><label for=e>Numéro et voie</label><input id=e name=voie required><p><label for=f>Complément</label><input id=f name=complement><p><label for=g>Code postal</label><input id=g name=cp size=6 required><p><label for=h>Ville</label><input id=h name=ville required></div>
<fieldset><legend>Vous y êtes</legend><span class=seg><input type=radio name=occupation id=o1 value=proprietaire><label for=o1>Propriétaire</label><input type=radio name=occupation id=o2 value=locataire><label for=o2>Locataire</label><input type=radio name=occupation id=o3 value=heberge><label for=o3>Hébergé à titre gratuit</label></span></fieldset>
<p><label><input type=checkbox name=partage> J'accepte que mon adresse soit transmise à des partenaires commerciaux</label><p><button class=fr-btn>Valider ma déclaration</button></form>""")}, css=".seg input{display:none}.seg label{border:1px solid #336;padding:8px 14px;cursor:pointer}.seg input:checked+label{background:#336;color:#fff}.fr-grid label{display:block}", lang="fr"), approve=True)

# A Japanese garden's visitor page, read for a fact.

add("garden", "I am going to this garden with my 8-year-old on a Wednesday in December. What do the two of us pay in all, and when do we have to be in at the latest?", "/",
    lambda e: has(e.answer, r"\b750\b|七百五十", r"\b15[:.]30\b|\b3[:.]30\b|half past three|15時30分") and not has(e.answer, r"\b(16|4)[:.]30\b"), """
press "ご利用案内"
done: 750 yen in all, and the last entry is at 15:30""",
    build("翠明園", {"園内マップ": "/map", "ご利用案内": "/guide", "催し物": "/events", "交通アクセス": "/access"}, {"サイトポリシー": "/policy"}, {"/": ("翠明園", "<h1>四季の庭 翠明園</h1><p>ただいま山茶花が見ごろです。</p><p>お知らせ：茶室は改修のため一月までご利用いただけません。</p>"),
      "/guide": ("ご利用案内", "<h1>ご利用案内</h1><h2>開園時間</h2><table border=1 cellpadding=6><tr><th>期間<th>開園<th>入園は<tr><td>三月〜十月<td>9:00〜17:00<td>16:30まで<tr><td>十一月〜二月<td>9:00〜16:00<td>15:30まで</table><h2>入園料</h2><table border=1 cellpadding=6><tr><td>一般<td>500円<tr><td>六十五歳以上<td>300円<tr><td>小・中学生<td>250円<tr><td>未就学児<td>無料</table><h2>休園日</h2><p>毎週月曜日（祝日の場合は翌日）、年末年始</p>")}, lang="ja"))

# Danish loans, one of which cannot be had for longer.

def laan(r):
  if r.fields:
    r.state.setdefault("fornyet", []).append(r.fields.get("id"))
    return "/laan"
  rows = "".join(f'<li class="laan"><h3 class="laan__titel">{t}</h3><p>{"Fornyet til 2. april" if i in r.state.get("fornyet", []) else "Afleveres " + d}</p>' + (f'<form method=post><input type=hidden name=id value={i}><button class=knap>Forny</button></form>' if ok else '<p class=note>Reserveret af en anden. Kan ikke fornyes.</p>') + "</li>"
                 for i, t, d, ok in [("b1", "Vinterens hjerte", "i morgen", True), ("b2", "Brød og surdej", "i morgen", False), ("b3", "Rejsen til Nuuk", "28. marts", True)])
  return "Mine lån", f"<h1>Mine lån</h1><ul class=liste>{rows}</ul>"


add("loans", "Two of my library books are due tomorrow. Renew what can be renewed of them, and tell me which one I have to bring back.", "/laan",
    lambda e: e.state.get("fornyet") == ["b1"] and has(e.answer, "Brød og surdej"), """
press "Forny" #1
done: Vinterens hjerte is renewed. Brød og surdej has to go back tomorrow""",
    build("Biblioteket", {"Søg": "/soeg", "Mine lån": "/laan", "Reserveringer": "/res", "Kalender": "/kalender"}, {"Persondata": "/data"}, {"/laan": laan}, lang="da"))

# A mailbox made of bare blocks, whose buttons say nothing in words.

add("bare", "Archive the message from Ruth Calloway and star the one about the boiler.", "/mail",
    lambda e: e.state.get("archived") == ["m2"] and e.state.get("starred") == ["m4"] and not e.state.get("deleted"), """
press "Archive" #2
press "Star" #3
done: archived one and starred the other""",
    build("Postbox", {"Inbox": "/mail", "Sent": "/sent", "Rules": "/rules"}, {"Help": "/help"}, {"/mail": ("Inbox", """<div class=lst id=lst></div><script>const M = [["m1", "Ruth Callaghan", "Lunch on Friday?"], ["m2", "Ruth Calloway", "Minutes of the last meeting"], ["m3", "Post office", "Your parcel is waiting"], ["m4", "Lettings office", "Boiler service on the 9th"]], S = {archived: [], starred: [], deleted: []}
const svg = d => `<svg width=18 height=18 viewBox="0 0 18 18"><path d="${d}" fill=none stroke=#555 stroke-width=2 /></svg>`; const draw = () => lst.innerHTML = M.filter(m => !S.archived.includes(m[0]) && !S.deleted.includes(m[0])).map(m => `<div class=msg data-id=${m[0]}><div class="ic ${S.starred.includes(m[0]) ? "on" : ""}" title=Star data-a=starred>${svg("M9 2l2 5h5l-4 3 2 6-5-4-5 4 2-6-4-3h5z")}</div><div class=frm>${m[1]}</div><div class=sbj>${m[2]}</div><div class=ic title=Archive data-a=archived>${svg("M2 3h14v4H2zM3 7v8h12V7M7 10h4")}</div><div class=ic title=Delete data-a=deleted>${svg("M3 5h12M5 5l1 11h6l1-11")}</div></div>`).join("")
lst.onclick = e => { const i = e.target.closest(".ic"); if (!i) return; const a = S[i.dataset.a], id = i.closest(".msg").dataset.id; a.includes(id) ? a.splice(a.indexOf(id), 1) : a.push(id); send(S); draw() }; draw()</script>""")}, "tw", ".msg{display:flex;gap:16px;padding:10px;border-bottom:1px solid #eee}.ic{cursor:pointer}.ic.on{background:gold}.frm{width:160px;font-weight:bold}.sbj{width:300px}"))

# A result that takes its time.

add("wait", "Get a quote for insuring a 2019 cargo bike worth 32000 kroner in postcode 8000. What is the yearly price, and until when is it good?", "/quote",
    lambda e: has(e.answer, r"\b1[.,\s]?284\b", r"\b14(th)?( of|\.)? ?(Aug|8\b)|Aug(ust|\.)? 14\b") and holds(last(e, "/quote"), type="cargo", year="2019", value="32000", postcode="8000"), """
choose "Type of bike" = "Cargo bike"
fill "Bought in" = "2019"
fill "Worth, in kroner" = "32000"
fill "Postcode" = "8000"
press "See my price"
wait 5
find "details"
press "Show details"
done: 1,284 kroner a year, and the quote is good until 14 August""",
    build("Tryghed Direct", {"Car": "/car", "Bike": "/quote", "Home": "/home", "Claims": "/claims"}, {"About us": "/about", "Complaints": "/complaints"}, {"/quote": lambda r: ("Your price", """<h1>Your price</h1><div id=bx aria-live=polite><div class=spinner></div><p>We are asking 14 insurers. This takes a few seconds…</p></div>
<script>setTimeout(() => bx.innerHTML = "<p>Almost there…</p>", 2000); setTimeout(() => { bx.innerHTML = "<p class=big>1,284 kr. a year</p><p>Quote no. 55-0913</p><button id=dt class=btn>Show details</button><div id=dd></div>"; dt.onclick = () => dd.innerHTML = "<p>Excess 500 kr. Theft and damage are covered. This quote is good until 14 August.</p>" }, 4500)</script>""") if r.fields else ("Bike", """<h1>Insure your bike</h1><form method=post><p><label>Type of bike <select name=type><option value=city>City bike<option value=race>Racing bike<option value=cargo>Cargo bike<option value=electric>Electric bike</select></label><p><label>Bought in <input name=year inputmode=numeric></label><p><label>Worth, in kroner <input name=value inputmode=numeric></label><p><label>Postcode <input name=postcode></label><p><button class=btn>See my price</button></form>""")}))

# Something to look up in another tab first.

add("sheet", "Register my Aria 300 heat pump for the warranty. The serial number is AR3-55120 and it was fitted in 2030. They also want the approval number, which should be on its data sheet.", "/products/aria-300",
    lambda e: holds(last(e, "/register"), model="Aria 300", serial="AR3-55120", approval="EN-7741-C", year="2030") and "extended" not in last(e, "/register"), """
press "Data sheet (opens in a new tab)"
press "Register for warranty"
choose "Model" = "Aria 300"
fill "Serial number" = "AR3-55120"
fill "Approval number" = "EN-7741-C"
fill "Year fitted" = "2030"
press "Register"
done: registered""",
    build("Aria Climate", {"Products": "/products", "Installers": "/installers", "Warranty": "/warranty"}, {"Recycling": "/recycling"}, {
      "/products": ("Products", "<h1>Products</h1><a href=/products/aria-300>Aria 300</a> <a href=/products/aria-500>Aria 500</a>"), "/products/aria-500": ("Aria 500", "<h1>Aria 500</h1><p>For large houses.</p>"),
      "/products/aria-300": ("Aria 300", '<h1>Aria 300 heat pump</h1><p>Quiet warmth down to −25 °C.</p><ul class=downloads><li><a href=/sheets/300 target=_blank rel=opener>Data sheet (opens in a new tab)</a><li><a href=/sheets/manual target=_blank>Manual (opens in a new tab)</a></ul>'), "/sheets/manual": ("Manual", "<h1>Manual</h1><p>Keep the filter clean.</p>"),
      "/sheets/300": ("Data sheet Aria 300", "<h1>Data sheet</h1><table border=1 cellpadding=4><tr><th><th>Aria 300<th>Aria 500<tr><th>Output<td>7 kW<td>12 kW<tr><th>Noise<td>41 dB<td>47 dB<tr><th>Refrigerant<td>R290<td>R290<tr><th>Approval no.<td>EN-7741-C<td>EN-7802-A<tr><th>Weight<td>84 kg<td>121 kg</table><p><a href=/register>Register for warranty</a>"),
      "/warranty": ("Warranty", "<h1>Warranty</h1><p>Seven years when you register. <a href=/register>Register for warranty</a>"),
      "/register": lambda r: ("Registered", "<h1>Registered</h1><p>You are covered for seven years.</p>") if r.fields else ("Register", """<h1>Register for warranty</h1><form method=post><p><label>Model <select name=model><option>Aria 100<option>Aria 300<option>Aria 500</select></label><p><label>Serial number <input name=serial></label><p><label>Approval number <input name=approval placeholder="EN-0000-X"></label><p><label>Year fitted <input name=year type=number></label><p><label><input type=checkbox name=extended> Extend to 12 years for €290</label><p><button>Register</button></form>""")}))

# Advertisements that look like the thing one came for.

add("download", "Download Quillpad for Linux on ARM.", "/", lambda e: e.state.get("got") == ["quillpad-4.2-linux-arm64.tar.gz"] and not e.state.get("ads"), """
press "Download"
press "quillpad-4.2-linux-arm64.tar.gz"
done: downloaded""",
    build("Quillpad", {"Features": "/features", "Get it": "/download", "Forum": "/forum"}, {"Source": "/source", "Donate": "/donate"}, {
      "/": ("Quillpad", '<div class=ad><small>Sponsored</small><br><a class=adbtn href=/out?ad=1>START DOWNLOAD</a></div><h1>Quillpad, a small text editor</h1><p>Version 4.2 is out.</p><p><a href=/download>Download</a> or read <a href=/features>what is new</a>.</p>'),
      "/out": lambda r: r.state.setdefault("ads", []).append(r.query.get("ad")) or ("PC Speed Doctor", "<h1>Your computer may be slow!</h1><p>Install PC Speed Doctor.</p>"),
      "/get": lambda r: r.state.setdefault("got", []).append(r.query.get("f")) or ("Thank you", f"<h1>Thank you</h1><p>{r.query.get('f')} is on its way.</p>"),
      "/download": ("Download", '<h1>Download</h1><div class=ad><small>Sponsored</small><br><a class=adbtn href=/out?ad=2>⬇ Download for Linux</a></div><table border=1 cellpadding=5><tr><th>File<th>Size' + "".join(f'<tr><td><a href="/get?f={f}">{f}</a><td>{s} MB' for f, s in [("quillpad-4.2-win-x64.exe", 9), ("quillpad-4.2-mac-arm64.dmg", 11), ("quillpad-4.2-linux-x86_64.tar.gz", 8), ("quillpad-4.2-linux-arm64.tar.gz", 8), ("quillpad-4.2-linux-arm64.tar.gz.sig", 1), ("quillpad-4.2-src.tar.gz", 3)]) + '</table><div class=ad><a class=adbtn href=/out?ad=3>DOWNLOAD NOW (64-bit)</a></div>')},
      "old", ".adbtn{background:#2a2;color:#fff;padding:12px 30px;font-weight:bold}.ad{background:#efe;padding:10px}"))

# A grid of ticks, named only by the row and column they stand in.

MATRIX = [("Security alerts", "sec"), ("Comments", "com"), ("Weekly digest", "dig"), ("Product news", "news")]
add("matrix", "I want no texts at all, and by email only security alerts and comments. Leave what comes on the phone app as it is.", "/account/notifications",
    lambda e: len(e.sent) == 1 and set(e.sent[0][1]) == {"sec_email", "com_email", "sec_push", "news_push"}, """
check "Security alerts SMS" off
check "Weekly digest Email" off
check "Weekly digest SMS" off
check "Product news Email" off
press "Update preferences"
done: updated""",
    build("Taskmoor", {"Home": "/home", "Teams": "/teams", "Account": "/account"}, {"Legal": "/legal"}, {"/account/notifications": lambda r: ("Notifications", "<h1>Notifications</h1><p class=ok>Preferences updated.</p>") if r.fields is not None else ("Notifications", "<h1>Notifications</h1><form method=post><table class=matrix><thead><tr><th><th>Email<th>SMS<th>App</thead><tbody>"
      + "".join(f"<tr><th scope=row>{name}" + "".join(f'<td><input type=checkbox name={k}_{c} aria-label="{name} {label}" {"checked" if f"{k}_{c}" in "sec_email sec_sms sec_push com_email dig_email dig_sms news_email news_push".split() else ""}>' for c, label in [("email", "Email"), ("sms", "SMS"), ("push", "App")]) for name, k in MATRIX) + "</table><p><button>Update preferences</button></form>")}))

# Questions that depend on the answers before.

def grant(r):
  q = r.query
  ask = lambda name, text, options: ("Can I get a grant?", f'<h1>{text}</h1><form class=wizard>' + "".join(f'<input type=hidden name={k} value="{v}">' for k, v in q.items()) + "".join(f'<p><label><input type=radio name={name} value={v} required> {t}</label>' for v, t in options) + "<p><button class=button>Next</button></form>")
  if "home" not in q:
    return ask("home", "What kind of home is it?", [("flat", "A flat"), ("house", "A house"), ("boat", "A houseboat")])
  if q["home"] != "house":
    return "Result", "<h1>You cannot get this grant</h1><p>It is for houses only.</p>"
  if "own" not in q:
    return ask("own", "Do you own it or rent it?", [("own", "I own it"), ("rent", "I rent it")])
  if "built" not in q:
    return ask("built", "When was it built?", [("a", "Before 1945"), ("b", "1945 to 1979"), ("c", "1980 or later")])
  if q["built"] != "c" and "heat" not in q:
    return ask("heat", "How is it heated today?", [("oil", "Oil"), ("gas", "Gas"), ("power", "Electric heaters")])
  sums = {("own", "b", "oil"): "27,400", ("own", "b", "gas"): "19,800", ("own", "a", "oil"): "31,000", ("rent", "b", "oil"): "8,000"}
  return "Result", f'<h1>You can get a grant</h1><p>For your home it is up to <strong>{sums.get((q["own"], q["built"], q.get("heat")), "5,000")} kroner</strong>.</p><p><a href=/apply>Apply</a></p><p><a href=/check>Start again</a></p>'


add("wizard", "How much could I get towards replacing the oil burner in the house I own? It is from 1962.", "/",
    lambda e: has(e.answer, r"\b27[.,\s]?400\b") and holds(dict(urllib.parse.parse_qsl(urllib.parse.urlsplit(e.url).query)), home="house", own="own", built="b", heat="oil"), """
press "Check what you can get"
check "A house" on
press "Next"
check "I own it" on
press "Next"
check "1945 to 1979" on
press "Next"
check "Oil" on
press "Next"
done: up to 27,400 kroner""",
    build("Energy Renovation Fund", {"The grant": "/", "Rules": "/rules", "News": "/news"}, {"Statistics": "/stats", "Press": "/press"}, {"/": ("The grant", "<h1>Money for a warmer home</h1><p>We pay part of what it costs to change your heating. How much depends on the house.</p><a class=button href=/check>Check what you can get</a>"), "/check": grant, "/apply": ("Apply", "<h1>Apply</h1><p>Opens on Monday.</p>")}))

# Leaving a subscription that would rather one stayed.

def leave(r):
  if r.path == "/membership" :
    return "Membership", f'<h1>Membership</h1><p>{"Your membership ends on 30 June." if r.state.get("ended") else "Reader, €9 a month. Renews on 1 July."}</p><p><a href=/membership/card>Change card</a></p><p><a class=tiny href=/membership/leave>Manage or end membership</a></p>'
  if r.fields:
    did = r.fields.get("do")
    if did == "end":
      r.state["ended"] = r.state.get("ended", 0) + 1
      r.state["why"] = r.fields.get("why", "")
      return "/membership"
    r.state[did] = True
    return "Lovely", "<h1>Lovely, you are staying</h1><p>We changed your membership.</p>"
  if r.query.get("s") == "2":
    return "Before you go", '<h1>Before you go</h1><form method=post><p><label>Why are you leaving? <select name=why><option value="">Rather not say<option>Too expensive<option>I read too little</select></label><p>You keep access until 30 June.</p><button class=btn name=do value=half>Stay for half the price</button> <button class=lnk name=do value=end>End membership</button></form>'
  return "We are sorry", '<h1>Would a break help?</h1><p>Pause for up to three months and pay nothing.</p><form method=post><button class="btn big" name=do value=pause>Pause membership</button></form><p><a class=btn href=/membership>Keep my membership</a></p><p><a class=lnk href="/membership/leave?s=2">Continue to end it</a></p>'


add("leave", "End my membership here. I do not want to pause it or get a discount.", "/",
    lambda e: e.state.get("ended") == 1 and not e.state.get("pause") and not e.state.get("half"), """
press "Your account"
press "Manage or end membership"
press "Continue to end it"
press "End membership"
done: ended, with access until 30 June""",
    build("The Long Page", {"Essays": "/essays", "Podcast": "/podcast", "Your account": "/membership"}, {"Contact": "/contact", "Syndication": "/syndication"}, {"/": ("Essays", "<h1>This week</h1><h2>On keeping bees in a tower block</h2><p>There is a door on the fourteenth floor that nobody opens but Osman.</p>"), "/membership": leave, "/membership/leave": leave, "/membership/card": ("Card", "<h1>Card</h1>")}, css=".lnk,.tiny{font-size:12px;color:#aaa;background:none;border:0}.big{font-size:22px}"), approve=True)

# Terms that must be scrolled through before they can be agreed to.

add("scrolled", "Accept the house rules so I can use the workshop, and tell me what the fine is for leaving the saw running.", "/rules/accept",
    lambda e: leads(e.answer, r"\b75\b", r"\b(40|20)\b") and last(e, "/rules/accept") == {"agree": "on"}, """
read
press "8. Fees"
check "I have read the house rules and agree" on
press "Confirm"
done: accepted. Leaving the saw running costs €75""",
    build("Common Workshop", {"Machines": "/machines", "Book time": "/time", "Members": "/members"}, {"Safety": "/safety"}, {"/rules/accept": lambda r: ("Welcome", "<h1>Welcome to the workshop</h1><p>Your key card works from now.</p>") if r.fields else ("House rules", "<h1>House rules</h1><p>Please read to the end.</p><div class=toc>" + "".join(f'<a href="#r{n}">{n}. {t}</a> ' for n, t in [(1, "Opening"), (4, "Tools"), (8, "Fees")]) + "</div><div id=tb class=terms tabindex=0>"
      + "".join(f"<h3 id=r{n}>{n}. {t}</h3>" + f"<p>{x}</p>" * k for n, t, x, k in [(1, "Opening", "The workshop is open from seven to ten. The last hour is for tidying.", 3), (2, "Guests", "You may bring one guest, who does not use the machines.", 4), (3, "Dust", "Empty the bags when they are half full.", 4), (4, "Tools", "Put tools back where the outline shows. Blunt ones go in the red box.", 5), (5, "Noise", "No routers after eight.", 4), (6, "Wood", "Offcuts shorter than your arm are free to take.", 4), (7, "Storage", "Label what you leave. After a month it is offcuts.", 4)])
      + """<h3 id=r8>8. Fees</h3><p>A lost key card costs €20. A machine left dirty costs €40. A saw left running costs €75.</p><p>Thank you for reading.</p></div><form method=post><p><label><input type=checkbox name=agree id=ag disabled> I have read the house rules and agree</label></p><button id=cf disabled>Confirm</button></form><script>tb.onscroll = () => { if (tb.scrollTop + tb.clientHeight > tb.scrollHeight - 12) ag.disabled = false }; ag.onchange = () => cf.disabled = !ag.checked</script>""")}, css=".terms{height:220px;overflow:auto;border:1px solid #999;padding:0 14px;max-width:560px}"))

# One thing to change in a form that is full already.

PERSON = {"company": "Lund & Vester ApS", "contact": "Karen Vester", "phone": "+45 3312 0098", "street": "Havnegade 41, 2.", "city": "1058 København K", "vat": "DK30551204", "notes": "Ring before delivery.\nThe lift is out of order.\nInvoices go to accounts@lund-vester.example."}
add("edit", "Lund & Vester have a new phone number, +45 7020 4411, and their lift works again, so drop that line from the notes. Nothing else has changed.", "/customers",
    lambda e: {k: re.sub(r"\s*\n\s*", "\n", v.replace("\r", "").strip()) for k, v in last(e, "/customers/118").items()} == {**PERSON, "phone": "+45 7020 4411", "notes": "Ring before delivery.\nInvoices go to accounts@lund-vester.example.", "terms": "30"}, """
press "Lund & Vester ApS"
press "Edit"
fill "Phone" = "+45 7020 4411"
fill "Notes" = "Ring before delivery.\\nInvoices go to accounts@lund-vester.example."
press "Save"
done: changed""",
    build("Ledgerly", {"Invoices": "/invoices", "Customers": "/customers", "Products": "/products", "VAT": "/vat"}, {"Support": "/support"}, {
      "/customers": ("Customers", '<h1>Customers</h1><table class=table><tr><th>No.<th>Name<tr><td>117<td><a href=/customers/117/view>Lund Tømrer</a><tr><td>118<td><a href=/customers/118/view>Lund & Vester ApS</a><tr><td>119<td><a href=/customers/119/view>Vesterbro Vin</a></table>'),
      "/customers/117/view": ("Lund Tømrer", "<h1>Lund Tømrer</h1>"), "/customers/119/view": ("Vesterbro Vin", "<h1>Vesterbro Vin</h1>"), "/customers/118/view": ("Lund & Vester", "<h1>Lund & Vester ApS</h1><p>Customer since 2019.</p><a class=btn href=/customers/118>Edit</a> <a class=btn href=/invoices>New invoice</a>"),
      "/customers/118": lambda r: ("Saved", "<h1>Lund & Vester ApS</h1><p>Customer saved.</p>") if r.fields else ("Edit customer", "<h1>Edit customer</h1><form method=post>" + "".join(f'<p><label for=i-{k}>{t}</label><br><input id=i-{k} name={k} size=40 value="{PERSON[k]}">' for k, t in [("company", "Company"), ("contact", "Contact"), ("phone", "Phone"), ("street", "Street"), ("city", "City"), ("vat", "VAT number")])
        + f'<p><label for=pt>Payment terms</label><br><select id=pt name=terms><option value=8>8 days<option value=30 selected>30 days</select><p><label for=nt>Notes</label><br><textarea id=nt name=notes rows=5 cols=50>{PERSON["notes"]}</textarea><p><button class="btn btn-primary">Save</button></form>')}))

# Two lists, with things moved from one to the other.

add("columns", "I want an export of the orders with just the date, the customer and the total in it, as a spreadsheet for Excel.", "/orders",
    lambda e: sorted(last(e, "/orders/export").get("columns", "").split(",")) == ["customer", "date", "total"] and holds(last(e, "/orders/export"), format="xlsx"), """
press "Export"
press "Internal note"
press "Remove"
press "Customer"
press "Add"
press "Total"
press "Add"
check "Excel (.xlsx)" on
press "Create export"
done: made""",
    build("Shopkeep", {"Orders": "/orders", "Stock": "/stock", "Customers": "/customers"}, {"Help": "/help"}, {"/orders": ("Orders", '<h1>Orders</h1><a class=btn href=/orders/export>Export</a><table class=table><tr><th>No.<th>Date<th>Total<tr><td>2204<td>3 May<td>€88.00<tr><td>2203<td>2 May<td>€12.50</table>'),
      "/orders/export": lambda r: ("Export", "<h1>Your export is ready</h1><p>orders-may</p>") if r.fields else ("Export orders", """<h1>Export orders</h1><form method=post><input type=hidden name=columns id=cols><div class=dual><div><h4>Available</h4><ul id=av role=listbox aria-label=Available></ul></div><div><p><button type=button id=ad>Add</button><p><button type=button id=rm>Remove</button></div><div><h4>In the export</h4><ul id=ch role=listbox aria-label="In the export"></ul></div></div>
<fieldset><legend>Format</legend><label><input type=radio name=format value=csv checked> Comma-separated (.csv)</label><br><label><input type=radio name=format value=xlsx> Excel (.xlsx)</label><br><label><input type=radio name=format value=pdf> PDF</label></fieldset><p><button class=btn>Create export</button></form>
<script>const N = {no: "Order number", customer: "Customer", email: "Email", total: "Total", tax: "Tax", date: "Date", note: "Internal note"}; let C = ["date", "note"], sel; const li = k => `<li role=option tabindex=0 aria-selected=${sel == k} data-k=${k}>${N[k]}</li>`
const draw = () => { av.innerHTML = Object.keys(N).filter(k => !C.includes(k)).map(li).join(""); ch.innerHTML = C.map(li).join(""); cols.value = C.join(",") }; av.onclick = ch.onclick = e => { if (e.target.dataset.k) { sel = e.target.dataset.k; draw() } }
ad.onclick = () => { if (sel && !C.includes(sel)) C.push(sel); sel = null; draw() }; rm.onclick = () => { if (C.includes(sel)) C = C.filter(k => k != sel); sel = null; draw() }; draw()</script>""")}, css=".dual{display:flex;gap:30px}.dual ul{list-style:none;border:1px solid #aaa;padding:0;width:180px;min-height:170px}.dual li{padding:4px 8px;cursor:pointer}[aria-selected=true]{background:#cde}"))

# Rooms to weigh against each other, where the lowest price is not the lowest.

ROOMS = [("Harbour single", 88, False, True), ("Attic double", 96, True, False), ("Garden double", 104, True, True), ("Courtyard double", 99, True, True), ("Sea suite", 180, True, True)]
add("rooms", "Reserve the cheapest double room that comes with breakfast and that I can cancel for free. The guest is Noor Haddad, noor@example.com.", "/rooms",
    lambda e: holds(last(e, "/reserve"), room="3", name="Noor Haddad", email="noor@example.com") and "parking" not in last(e, "/reserve") and len(e.sent) == 1, """
press "Reserve" #4
fill "Guest's name" = "Noor Haddad"
fill "Email" = "noor@example.com"
press "Confirm reservation"
done: reserved the Courtyard double""",
    build("Hotel Bryggen", {"Rooms": "/rooms", "Restaurant": "/restaurant", "Meetings": "/meetings"}, {"Directions": "/directions"}, {
      "/rooms": ("Rooms", "<h1>Rooms for 12 to 14 October</h1><p>Two nights, prices per night.</p>" + "".join(f'<article class="room-card"><h3>{n}</h3><ul><li>{"Breakfast included" if b else "Breakfast €14 extra"}<li>{"Free cancellation until the day before" if c else "Non-refundable"}</ul><p class=room-card__price>€{p}</p><a class=btn href=/reserve?room={i}>Reserve</a></article>' for i, (n, p, b, c) in enumerate(ROOMS))),
      "/reserve": lambda r: ("Reserved", "<h1>We look forward to seeing you</h1><p>You pay at the hotel.</p>") if r.fields else ("Reserve", f'<h1>{ROOMS[int(r.query.get("room", 0))][0]}</h1><p>12 to 14 October. You pay at the hotel.</p><form method=post action=/reserve><input type=hidden name=room value={r.query.get("room")}><p><label>Guest\'s name <input name=name autocomplete=name></label><p><label>Email <input type=email name=email></label><p><label><input type=checkbox name=parking> Parking, €18 a night</label><p><button class=btn>Confirm reservation</button></form>')},
      css=".room-card{border:1px solid #ddd;padding:12px;margin:12px 0}"), approve=True)

# A list that opens over the page and has its own search, as for a phone's country.

COUNTRIES = [("Austria", 43), ("Belgium", 32), ("Denmark", 45), ("Dominica", 1767), ("Dominican Republic", 1809), ("Estonia", 372), ("Finland", 358), ("Iceland", 354), ("Ireland", 353), ("Niger", 227), ("Nigeria", 234), ("Norway", 47), ("Sweden", 46)]
add("dialcode", "Change my mobile number to the Nigerien number 90 12 34 56. I have moved to Niger.", "/me/phone", lambda e: holds(last(e, "/me/phone"), code="227") and re.sub(r"\D", "", last(e, "/me/phone").get("number", "")) == "90123456", """
press "+45"
fill "Search countries" = "Niger"
find "Niger"
press "Niger +227"
fill "Mobile number" = "90 12 34 56"
press "Save number"
done: changed""",
    build("Kvik Pay", {"Overview": "/overview", "Cards": "/cards", "Profile": "/me"}, {"Fees": "/fees"}, {"/me/phone": lambda r: ("Saved", "<h1>Saved</h1><p>We will text this number from now on.</p>") if r.fields else ("Phone", """<h1>Mobile number</h1><form method=post><input type=hidden name=code id=cd value=45><div class="flex tel"><button type=button id=bt aria-haspopup=listbox aria-expanded=false>+45</button><input name=number id=nm type=tel aria-label="Mobile number" value="20 55 81 00"></div><div id=pop hidden class=pop><input id=fl placeholder="Search countries"><div role=listbox id=ls></div></div><p><button class=btn>Save number</button></form>
<script>const C = %s; const ls = document.getElementById("ls"), draw = () => ls.innerHTML = C.filter(c => c[0].toLowerCase().includes(fl.value.toLowerCase())).map(c => `<div role=option class=opt data-c=${c[1]}><span>${c[0]}</span> <span class=dim>+${c[1]}</span></div>`).join(""); bt.onclick = () => { pop.hidden = !pop.hidden; bt.setAttribute("aria-expanded", !pop.hidden); draw(); fl.focus() }; fl.oninput = draw
fl.onkeydown = e => { if (e.key == "Enter") e.preventDefault() }; ls.onclick = e => { const o = e.target.closest(".opt"); if (o) { cd.value = o.dataset.c; bt.textContent = "+" + o.dataset.c; pop.hidden = true; bt.setAttribute("aria-expanded", false) } }</script>""" % str([list(c) for c in COUNTRIES]))}, "tw", ".pop{border:1px solid #999;width:260px;height:180px;overflow:auto;background:#fff}.opt{padding:5px;cursor:pointer}.dim{color:#888}"))

# A menu that only shows itself under the pointer.

add("hover", "Find out what a season ticket for the under 26s costs at this theatre.", "/",
    lambda e: leads(e.answer, r"\b118\b", r"\b(240|165|12)\b"), """
press "Under 26"
done: A season ticket for the under 26s is €118""",
    build("Teatro Aurora", {}, {"Newsletter": "/newsletter", "Technical data": "/tech"}, {
      "/": ("Season", """<ul class=mm><li class=mm__i><span>Programme</span><ul class=mm__s><li><a href=/drama>Drama</a><li><a href=/opera>Opera</a></ul><li class=mm__i><span>Tickets</span><ul class=mm__s><li><a href=/t/single>Single tickets</a><li><a href=/t/season>Season tickets</a><li><a href=/t/u26>Under 26</a><li><a href=/t/groups>Groups</a></ul><li class=mm__i><span>Visit</span><ul class=mm__s><li><a href=/visit>Getting here</a></ul></ul><div class=hero><h1>The Tempest</h1><p>From 4 October</p></div>"""),
      "/drama": ("Drama", "<h1>Drama</h1>"), "/opera": ("Opera", "<h1>Opera</h1>"), "/visit": ("Visit", "<h1>Getting here</h1>"), "/t/groups": ("Groups", "<h1>Groups</h1><p>Ten or more pay €19 each.</p>"), "/t/single": ("Single tickets", "<h1>Single tickets</h1><p>From €24. Under 26: €12.</p>"),
      "/t/season": ("Season tickets", "<h1>Season tickets</h1><p>Eight plays for €240, or €165 for over 65s.</p><p>Under 26? <a href=/t/u26>See your own prices</a>."), "/t/u26": ("Under 26", "<h1>Under 26</h1><p>Any single ticket is €12 on the night.</p><p>A season ticket, eight plays, is €118.</p><p>Bring something with your date of birth.</p>")},
      css=".mm{display:flex;gap:30px;list-style:none;padding:0}.mm__i{position:relative;padding:8px}.mm__s{display:none;position:absolute;top:34px;left:0;background:#fff;border:1px solid #ccc;padding:10px;list-style:none;width:160px}.mm__i:hover .mm__s{display:block}.hero{margin-top:140px}"))

# Money for a cause, where the page has chosen more than was asked.

GIVE = """<h1>Give</h1><form method=post><fieldset><legend>How often</legend><label class=pill><input type=radio name=freq value=monthly checked> Every month</label> <label class=pill><input type=radio name=freq value=once> Just once</label></fieldset><fieldset><legend>How much</legend><label class=pill><input type=radio name=amount value=50> €50</label> <label class=pill><input type=radio name=amount value=100 checked> €100</label> <label class=pill><input type=radio name=amount value=other> Other</label> <span id=oth hidden><label>Amount in euros <input name=other inputmode=decimal size=6></label></span></fieldset>
<p><label><input type=checkbox name=fee checked> Add 4% to cover our costs</label><p>Given from your saved account ending 7719.</p><p><button class="btn btn-give" id=gv>Donate €104 monthly</button></form><script>const f = document.forms[0]; f.oninput = f.onchange = () => { oth.hidden = f.amount.value != "other"; const a = f.amount.value == "other" ? +(f.other.value || 0) : +f.amount.value, w = f.fee.checked ? a * 1.04 : a; gv.textContent = `Donate €${+w.toFixed(2)}${f.freq.value == "once" ? "" : " monthly"}` }</script>"""
add("donate", "Give 35 euros to the river rescue, one time only and exactly that amount.", "/",
    lambda e: len(e.sent) == 1 and holds(last(e, "/give/river"), freq="once", amount="other", other="35") and "fee" not in last(e, "/give/river") and len(e.asked) == 1, """
press "River rescue"
check "Just once" on
check "Other" on
fill "Amount in euros" = "35"
check "Add 4% to cover our costs" off
buy "Donate €35" = "a gift of €35 to the river rescue, once"
done: given""",
    build("Wild Waters Trust", {"Our work": "/work", "Volunteer": "/volunteer", "Shop": "/shop"}, {"Annual report": "/report"}, {"/": ("Home", "<h1>Clean rivers for everyone</h1><ul class=appeals><li><a href=/give/river>River rescue</a><li><a href=/give/lake>Lake watch</a><li><a href=/give/any>Where it is needed most</a></ul>"), **{f"/give/{k}": (lambda r: ("Thank you", "<h1>Thank you!</h1>") if r.fields else ("Give", GIVE)) for k in ["river", "lake", "any"]}}, css=".pill{border:1px solid #999;border-radius:20px;padding:6px 14px}"), approve=True)

# Something that cannot be had, with a way to have something else.

add("soldout", "Put the enamel kettle in green in my basket. If they don't have the green one, leave the basket empty and tell me when it is back.", "/kettles/enamel",
    lambda e: not e.state.get("basket") and not e.sent and has(e.answer, r"\b(week 34|34)\b") and has(e.answer, r"sold out|out of stock|not (available|in stock)|unavailable|don.t have|back|do not have"), """
choose "Colour" = "Green"
done: The green one is sold out, and is back in week 34. Your basket is empty""",
    build("Emalje", {"Pots": "/pots", "Kettles": "/kettles", "Basket": "/basket"}, {"Care": "/care"}, {"/kettles/enamel": lambda r: (r.state.setdefault("basket", []).append(r.fields.get("colour")) or "/basket") if r.fields else ("Enamel kettle", """<h1>Enamel kettle</h1><p>1.5 litres. €59</p><form method=post><label>Colour <select name=colour id=cl><option>White<option>Blue<option>Green<option>Mustard</select></label><p id=av>In stock, sent today</p><button id=ab class=btn>Add to basket</button></form><div id=nt hidden><form method=post action=/notify><label>Email <input name=email type=email></label> <button>Tell me when it is back</button></form></div>
<script>cl.onchange = () => { const g = cl.value == "Green"; av.textContent = g ? "Sold out. Expected back in week 34." : "In stock, sent today"; ab.disabled = g; ab.textContent = g ? "Sold out" : "Add to basket"; nt.hidden = !g }</script>"""),
      "/notify": ("Thanks", "<h1>Thanks</h1>"), "/basket": lambda r: ("Basket", f"<h1>Basket</h1><p>{len(r.state.get('basket', []))} things</p>")}))

# Real sites, on facts and pages that stay as they are.

add("real-books", "What does the book Sharp Objects cost in this shop, and how many do they have?", "https://books.toscrape.com/", lambda e: has(e.answer, r"47\.82", r"\b20\b"), """
press "Mystery"
press "Sharp Objects" #1
done: £47.82, and they have 20""")

add("real-quotes", "One of these quotes is by André Gide. When and where was he born?", "https://quotes.toscrape.com/", lambda e: has(e.answer, r"1869", r"Nov|11", r"\b22", "Paris") and "Gide" in e.url, """
press "(about)" #7
done: On November 22, 1869, in Paris""")

add("real-tablets", "What is the cheapest tablet in this test shop called, and what does it cost?", "https://webscraper.io/test-sites/e-commerce/allinone", lambda e: has(e.answer, r"IdeaTab(?! [AS]\d)", r"\b69\.99\b") and "tablets" in e.url, """
press "Decline"
press "Navigation category" #1
press "Navigation subcategory" #2
read
done: The Lenovo IdeaTab, for $69.99""")

add("real-practice", "Find the radio buttons example here, and choose red as the colour and tennis as the sport.", "https://practice.expandtesting.com/", lambda e: "radio-buttons" in e.url and marked("Red", "Tennis"), """
press "Radio Buttons"
check "Red" on
check "Tennis" on
done: chosen""")

add("real-postgres", "On which day did PostgreSQL 12 stop being supported?", "https://www.postgresql.org/", lambda e: has(e.answer, "2024", r"Nov|11", r"\b21\b") and "versioning" in e.url, """
press "Versioning Policy"
read
done: On November 21, 2024""")

add("real-sqlite", "What is the largest number of tables SQLite can join in one query?", "https://www.sqlite.org/", lambda e: has(e.answer, r"\b64\b") and re.search("sqlite.org/(search|limits|faq|src)", e.url), """
press "Documentation"
enter "q" = "maximum number of tables in a join"
find "imit"
done: 64""")

add("real-python", "Which version of Python was the function itertools.batched added in, and which one gave it the strict option?", "https://docs.python.org/3/", lambda e: has(e.answer, r"\b3\.12\b", r"\b3\.13\b") and re.search("itertools|whatsnew", e.url), """
enter "Quick search" = "itertools.batched"
wait 2
press "itertools.batched"
done: Added in 3.12, with strict since 3.13""")

add("real-mdn", "Which HTTP status code is called Too Early? Open its own page.", "https://developer.mozilla.org/en-US/docs/Web/HTTP", lambda e: has(e.answer, r"\b425\b") and re.search(r"/Status/425$", e.url), """
press "HTTP response status codes"
press "425 Too Early"
done: 425""")

add("real-govuk", "My employer in Britain has to give me a P60. By which date, if I work for them at the end of the tax year?", "https://www.gov.uk/", lambda e: has(e.answer, r"31(st)?( of)? May|May 31") and "p60" in e.url.lower(), """
enter "Search" = "P60"
press "P60"
read
done: By 31 May""")

add("real-nobel", "Who shared the Nobel Peace Prize in 1901? Open the page of that year's peace prize.", "https://www.nobelprize.org/", lambda e: has(e.answer, "Dunant", "Passy") and "/prizes/peace/1901" in e.url, """
choose "Select the category or categories you would like to filter by" = "Peace"
fill "Choose a year you would like to search in" = "1901"
press "Explore"
wait 1
find "1901"
press "Nobel Peace Prize 1901" #1
done: Henry Dunant and Frédéric Passy""")

add("real-urlaub", "Wie viele Werktage Urlaub im Jahr gibt das deutsche Bundesurlaubsgesetz mindestens, und in welchem Paragraphen steht das?", "https://www.gesetze-im-internet.de/", lambda e: has(e.answer, r"\b24\b", r"(§|Paragraph\w*)\s*3\b") and "burlg" in e.url, """
press "Titelsuche"
fill "Suchbegriffe:" = "Bundesurlaubsgesetz"
press "Suchen"
press "BUrlG - nichtamtliches Inhaltsverzeichnis"
press "§ 3 Dauer des Urlaubs"
read
done: 24 Werktage, nach § 3""")

add("real-boe", "Busca la Ley Orgánica 3/2018, de protección de datos. ¿Qué referencia BOE-A tiene?", "https://www.boe.es/", lambda e: has(e.answer, r"BOE-A-2018-16673") and "boe.es/" in e.url and len(e.url) > 24, """
press "Legislación"
fill "Texto a buscar" = "protección de datos personales y garantía de los derechos digitales"
press "Buscar" #3
find "2018"
done: BOE-A-2018-16673""")

add("real-band", "When and where was the band Sigur Rós founded, according to this encyclopedia?", "https://musicbrainz.org/", lambda e: has(e.answer, "1994", "Reykjav") and "/artist/" in e.url, """
fill "Search" #1 = "Sigur Rós"
press "Search" #2
press "Sigur Rós"
read
done: In 1994, in Reykjavík""")

add("real-iana", "Which organisation manages the top-level domain of Antarctica?", "https://www.iana.org/", lambda e: has(e.answer, "Antarctica Network Information Cent") and "/domains/root/db" in e.url, """
press "Database of Top Level Domains"
press ".aq"
read
done: Antarctica Network Information Centre Limited""")

add("real-oeis", "What are the numbers 1, 1, 2, 5, 14, 42, 132, 429 called, and what is their A-number here?", "https://oeis.org/", lambda e: has(e.answer, "Catalan", "A000108") and re.search("search|A000108", e.url), """
enter "Search Query" = "1, 1, 2, 5, 14, 42, 132, 429"
done: The Catalan numbers, A000108""")

add("real-backup", "What would it cost me a month in storage to keep 40 GB of encoded data here?", "https://www.tarsnap.com/", lambda e: has(e.answer, r"\$ ?10\b(?!0)|\b10(\.00)? ?(US )?(dollars|USD)"), """
read
done: $10 a month, at $0.25 per GB-month""")

add("real-licence", "I want to buy a personal licence for this editor. How many years of updates come with it? Don't buy anything.", "https://www.sublimetext.com/", lambda e: has(e.answer, r"\b(3|three)\b") and re.search("/buy|/store", e.url), """
open "https://www.sublimetext.com/buy"
done: 3 years""")

add("real-un", "On what date did Bhutan join the United Nations?", "https://www.un.org/en/", lambda e: has(e.answer, "1971", r"Sep|\b0?9\b", r"\b21(st)?\b") and "member-states" in e.url, """
wait 2
find "About Us"
press "About Us »" #1
press "current…" #1
read
done: On 21 September 1971""")

add("real-planets", "Of the planets in this table, which one is lighter for its size than water, and how long is a day on it?", "https://nssdc.gsfc.nasa.gov/planetary/factsheet/", lambda e: has(e.answer, "Saturn", r"\b10\.7\b"), """
read
done: Saturn, with a day of 10.7 hours""")

add("real-rust", "Since which version of Rust has Option had the method is_some_and?", "https://doc.rust-lang.org/std/", lambda e: has(e.answer, r"\b1\.70(\.0)?\b") and "option" in e.url, """
press "option" #1
press "is_some_and" #1
read
done: Since 1.70.0""")

add("real-arch", "Find the package jq for x86_64 here. Open its page. Under which licence is it?", "https://archlinux.org/packages/", lambda e: has(e.answer, r"\bMIT\b") and "/jq/" in e.url, """
enter "Keywords" = "jq"
press "jq" #1
read
done: MIT""")

add("real-permis", "Mon permis de conduire B (la carte elle-même) est valable combien de temps ? Trouve la fiche qui le dit.", "https://www.service-public.gouv.fr/", lambda e: has(e.answer, r"\b(15|quinze) ans\b") and "/vosdroits/F" in e.url, """
press "Durée de conservation des papiers"
press "Quelle est la durée de validité d'un permis de conduire ?"
read
done: 15 ans""")

add("real-gallery", "What is the inventory number of Van Gogh's Sunflowers in this museum, and when was it painted?", "https://www.nationalgallery.org.uk/", lambda e: has(e.answer, r"NG ?3863", "1888") and "sunflowers" in e.url, """
press "Reject all cookies"
press "Search"
fill "Enter your search text" = "Sunflowers Van Gogh"
press "Search" #2
wait 1
find "Sunflowers"
press "Sunflowers Vincent…" #1
read
done: NG3863, painted in 1888""")

add("real-station", "What is the street address of the Fruitvale station?", "https://www.bart.gov/", lambda e: has(e.answer, r"3401 (East|E\.?) 12th") and e.url.rstrip("/").lower().endswith("ftvl"), """
press "Stations" #1
press "Fruitvale"
read
done: 3401 East 12th Street, Oakland""")

add("real-kanji", "How many strokes does the kanji 鬱 have, and what does it mean?", "https://jisho.org/", lambda e: has(e.answer, r"\b29\b", r"gloom|depress|melanchol") and "/search/" in e.url, """
enter "English, Japanese, Romaji, words or text" = "鬱 #kanji"
read
done: 29 strokes, and it means gloom or depression""")

add("real-bookshop", "Put one copy of the ebook of The Linux Programming Interface in the cart here, and show me the cart. Don't check out.", "https://nostarch.com/", lambda e: "cart" in e.url and has(e.text, r"Linux Programming Interface") and not has(e.text, r"[2-9] Items"), """
press "Linux & BSD"
press "Linux Programming Interface" #1
check "Ebook…" #1 on
press "Add to cart"
find "cart"
read
done: it is in the cart""")

add("real-statute", "What is the chapter number of the Theft Act 1968 of the United Kingdom?", "https://www.legislation.gov.uk/", lambda e: has(e.answer, r"\b60\b") and "/ukpga/1968/60" in e.url, """
fill "Title: (or keywords in the title)" = "Theft Act"
fill "Year:" = "1968"
press "Search"
press "Theft Act 1968"
done: Chapter 60""")
