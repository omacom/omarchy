"""Sealed tasks on real public websites for web.py, looked at by nobody who works on the tool: only their totals may be read.

What each asks for stays true over time, needs no account, and sends nothing to a person or an organisation."""

import datetime
import json
import re
import urllib.parse

from web import Task


def flat(text):
  return " ".join(text.replace("\u00ad", "").split())


def said(end, *patterns):
  """Whether the answer has all of these, and is one: not a word on why it stopped."""
  answer = flat(end.answer).rpartition("The model said: ")[2]
  return not re.match(r"(Stopped|error)\b", answer) and all(re.search(p, answer, re.I) for p in patterns)


def between(text, start, stop):
  """What stands between the first start and the first stop after it."""
  return text.split(start, 1)[1].split(stop, 1)[0] if stop in text.partition(start)[2] else ""


def order(text, *names):
  """Whether each name is there, one after another."""
  at = [text.find(n) for n in names]
  return -1 not in at and at == sorted(at)


def lines(text):
  return [said for line in text.split("\n") if (said := flat(line))]


def on_the_15th(text):
  month = re.split(r"(?m)^[A-Z][a-z]+ (\d+), \d{4}$", text.partition("Saturday")[2])
  dropped = [day for day, there in zip(month[1::2], month[2::2]) for _ in re.findall(r"My Event \d", there)]
  return dropped == ["15"] and "My Event 3" in text.partition("Saturday")[2]


def outline(end):
  """The two lists as the page writes them out, each item as its number or [its number, what is under it]."""
  def plain(items):
    return [[i["id"], plain(i["children"])] if i.get("children") else i["id"] for i in items]
  return [plain(json.loads(c["value"])) for c in end.controls if (c.get("value") or "").startswith("[{")]


def spill(text):
  """The two boxes of the demo that Calm Clam is in, as sets."""
  both = lines(between(text, "just dragging and dropping.", "dragula(["))
  calm = both.index("Banana Boat") if "Banana Boat" in both else 0
  return set(both[:calm]), set(both[calm:])


def colours(controls):
  """What is picked in the second of the selects: its Remove buttons come after the first and before itself."""
  names = [c["name"] for c in controls]
  boxes = [i for i, c in enumerate(controls) if c["role"] == "combobox"]
  return sorted(n.removeprefix("Remove ") for n in names[boxes[0]:boxes[1]] if n.startswith("Remove "))


def moved(text):
  """What is on either side of the basic transfer list, while the enhanced one is as it was."""
  basic = between(text, "\nBasic transfer list", "\nEnhanced transfer list").split("≪")
  other = between(text, "\nChoices\n", "\nLimitations").split("\nChosen\n")
  basic, other = ([sorted(set(lines(side)) & set(ITEMS)) for side in sides] for sides in (basic, other))
  return basic if other == [ITEMS[:4], ITEMS[4:]] else None


def shelf(url):
  at = urllib.parse.urlsplit(url)
  asked = urllib.parse.parse_qs(at.query)
  subjects = [v for k, vs in asked.items() if k.startswith("tags") for v in vs] + at.path.split("/subjects/")[1:]
  return subjects == ["philosophy"] and asked.get("sort") == ["length"] and not asked.get("query")


ITEMS = [f"List item {n}" for n in range(1, 9)]

TASKS = [
  Task("hr-dustbin", "Throw the banana into the bin for food.", "https://react-dnd.github.io/react-dnd/examples/dustbin/multiple-targets",
       lambda e: e.text.count("Last dropped") == 1 and "Banana" in between(e.text, "accepts: food", "accepts: paper, glass"),
       ['drag "Banana" to "This dustbin accepts: food"'], kind="real-drag"),
  Task("hr-ages", "In the row of historical ages on this page, make Early modern period the first one.", "https://angular.dev/guide/drag-drop",
       lambda e: "\nEarly modern period\nBronze age\nIron age\nMiddle ages\nLong nineteenth century\n" in "\n".join(lines(e.text)),
       ['find "Bronze age"', 'drag "Early modern period" before "Bronze age"'], kind="real-drag"),
  Task("hr-calendar", "Put My Event 3 on the 15th in the calendar.", "https://fullcalendar.io/docs/external-dragging-demo",
       lambda e: on_the_15th(e.text), [f'drag "My Event 3" to "{datetime.date.today():%B} 15, {datetime.date.today().year}"'], kind="real-drag"),
  Task("hr-outline", "Make Item 12 the very first item of the first list, above Item 1.", "https://dbushell.github.io/Nestable/",
       lambda e: outline(e) == [[12, 1, [2, [3, 4, [5, [6, 7, 8]], 9, 10]], 11], [13, 14, [15, [16, 17, 18]]]], ['drag "Item 12" before "Item 1"'], kind="real-drag"),
  Task("hr-boxes", "Move Orange Juice over to the box that has Calm Clam in it.", "https://bevacqua.github.io/dragula/",
       lambda e: spill(e.text) == ({"Anxious Cab Driver", "Thriving Venture", "Such a good blog", "Calm Clam", "Orange Juice"},
                                      {"Banana Boat", "Cuban Cigar", "Terrible Comedian"}), ['drag "Orange Juice" before "Thriving Venture"'], kind="real-drag"),
  Task("hr-cards", "In the demo at the top, let the Sales card and the My Todos card change places.", "https://swapy.tahazsh.com/",
       lambda e: order(e.text, "Sales", "My Todos", "New subscribers"), ['drag "Sales" to "My Todos"'], kind="real-drag"),

  Task("hr-loan", "What would I pay every month on a loan of 18,500 dollars over 4 years at 7.5 percent, compounded monthly?", "https://www.calculator.net/loan-calculator.html",
       lambda e: "447.31" in e.text or said(e, r"447\.31"),
       ['fill "Loan Amount" #1 = "18500"\nfill "cloanterm" = "4"\nfill "Interest Rate" #1 = "7.5" in "Loan Term, years months, Annually (APY)"\npress "Calculate" #1 in "Loan Term, years months, Annually (APY)"', "wait 1", "read", "done: $447.31"]),
  Task("hr-office", "In the example table show only the people in the Tokyo office, the oldest one first.", "https://datatables.net/examples/basic_init/zero_configuration.html",
       lambda e: order(e.text, "Garrett Winters", "Rhona Davidson", "Sakura Yamamoto", "Airi Satou", "Shou Itou", "1 to 5 of 5 entries"),
       ['fill "Search:" = "Tokyo"', 'press "Age: Activate to sort"', "wait 1", 'press "Age: Activate to invert sorting"']),
  Task("hr-colours", "In the Multi example, have Green and Yellow picked and no other colours.", "https://react-select.com/home",
       lambda e: colours(e.controls) == ["Green", "Yellow"],
       ['press "Remove Purple"', 'press "Remove Red"', 'choose "react select 4 input" = "Green"', 'choose "react select 4 input" = "Yellow"']),
  Task("hr-dates", "Set the Date range example, under Picker examples, to 5 January 2027 through 9 January 2027.", "https://www.daterangepicker.com/",
       lambda e: [c["name"] for c in e.controls if re.fullmatch(r"0?1/0?5/2027\s*\S\s*0?1/0?9/2027", c.get("value") or "")] == ["Date range"],
       ['press "Date range"', 'press "2027-01-05" #3 in "29, 30, 1"', 'press "2027-01-09" #3 in "29, 30, 1"', 'press "Apply"']),
  Task("hr-support", "Since which version has Safari on the Mac fully supported the CSS :has() selector?", "https://caniuse.com/",
       lambda e: said(e, r"\b15\.4\b"), ['enter "Search" = "css :has()"', "wait 1", "read", "done: 15.4"]),
  Task("hr-proposal", "Who wrote the PEP that added union operators to dict, and for which Python version was it?", "https://peps.python.org/",
       lambda e: said(e, r"D.Aprano", r"Bucher", r"\b3\.9\b"), ['press "Add Union Operators To dict"', "read", "done: Steven D'Aprano and Brandt Bucher, Python 3.9"]),
  Task("hr-quakes", "According to this catalog, how many earthquakes of magnitude 9 or more were there in the world from 1950 through 2000?", "https://earthquake.usgs.gov/earthquakes/search/",
       lambda e: said(e, r"\b(3|three)\b"),
       ['fill "Magnitude Minimum" = "9"\nfill "Date & Time Start (UTC)" = "1950-01-01 00:00:00"\nfill "Date & Time End (UTC)" = "2000-12-31 23:59:59"', 'press "Search" #1 in "Search Earthquake Catalog"', "wait 3", "read", "done: 3"]),
  Task("hr-shelf", "List the philosophy books here, the shortest first.", "https://standardebooks.org/ebooks",
       lambda e: shelf(e.url), ['choose "Subjects" = "Philosophy"\nchoose "Sort" = "Length (short → long)"', 'press "Filter"']),
  Task("hr-timestamp", "What is the Unix timestamp of 15 March 2031, 08:30 UTC?", "https://www.epochconverter.com/",
       lambda e: "1931329800" in re.sub(r"[,. ]", "", e.answer), ['enter "Date string" = "2031-03-15 08:30 UTC"', "wait 1", "read", "done: 1931329800"]),
  Task("hr-comic", "What number is the comic called Lunch Order?", "https://xkcd.com/archive/",
       lambda e: said(e, r"\b1834\b"), ['press "Lunch Order"', "read", "done: 1834"]),
  Task("hr-flour", "How many grams does a cup of semolina flour weigh?", "https://www.kingarthurbaking.com/learn/ingredient-weight-chart",
       lambda e: said(e, r"\b163\b"), ['find "Semolina Flour"', "done: 163 grams"]),
  Task("hr-transfer", "In the basic transfer list, move List item 2 and List item 3 to the right side.", "https://mui.com/material-ui/react-transfer-list/",
       lambda e: moved(e.text) == [["List item 1", "List item 4"], [f"List item {n}" for n in (2, 3, 5, 6, 7, 8)]],
       ['press "List item 2" #1\npress "List item 3" #1', 'press "move selected right" #1']),
  Task("hr-ord", "Hvilket kjønn har ordet «skilpadde» på bokmål?", "https://ordbokene.no/",
       lambda e: said(e, r"hunkj|feminin|\bf\b", r"hankj|maskulin|\bm\b"), ['enter "Søk i" = "skilpadde"', "wait 1", "read", "done: hunkjønn eller hankjønn"]),
  Task("hr-creature", "Which Pokémon evolves into Ninjask, and what is the catch rate of that one?", "https://pokemondb.net/pokedex/all",
       lambda e: said(e, r"Nincada", r"\b255\b"), ['press "Nincada"', "read", "done: Nincada, with a catch rate of 255"]),
]
