from common import *

def step(line):
  return pilot.do(line)

# A page is worked as soon as it stands, however long a picture on it takes, but one still empty is waited for; and the
# menu it shares with the page before is told once.
class Slow(http.server.BaseHTTPRequestHandler):
  def log_message(self, *_): pass
  def do_GET(self):
    if self.path == "/picture":
      time.sleep(4)
    menu = "".join(f"<a href=/m{i}>Menu {i}</a> " for i in range(14))
    late = "<script>setTimeout(() => document.body.innerHTML = '<button>Late</button>', 1500)</script>"
    body = ("<title>Empty</title>" + late if self.path == "/empty" else f"<title>{self.path}</title>{menu}<a href=/two>Next {self.path}</a>") + "<img src=/picture>"
    self.send_response(200)
    self.send_header("Content-Type", "text/html")
    self.end_headers()
    with contextlib.suppress(OSError):
      if self.path == "/slowly":
        self.wfile.write(b"<!doctype html><head>" + b" " * 2000)
        self.wfile.flush()
        time.sleep(1)
      self.wfile.write(body.encode())
slow = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Slow)
threading.Thread(target=slow.serve_forever, daemon=True).start()
base = f"http://127.0.0.1:{slow.server_port}"
pilot = WebPilot("Go on")
began = time.monotonic()
pilot.begin(base + "/one")
first, (then, _) = pilot.messages[1]["content"], step('press "Next /one"')
assert time.monotonic() - began < 6 * SLOWER, f"a slow picture held two pages up for {time.monotonic() - began:.1f}s"
assert '"Menu 3"' in first and '"Menu 3"' not in then and '"Next /two"' in then and "14 links" in then, then
assert '"Menu 3"' in step('find "Menu 3"')[0]
html("<title>Long</title><header><input aria-label=Search>" + "".join(f"<a href=#{i}>Menu {i}</a> " for i in range(200)) + "</header><main><button>Add to cart</button></main>")
held = run("controls", "--all", "--limit", "20")
assert held["truncated"] and [c["name"] for c in held["controls"]] == ["Search", "Menu 0", "Menu 1", "Menu 2", "Add to cart"], held
assert run("read", "--limit", "30")["text"].startswith("Add to cart")
html("""<title>Twins</title><div style="position:relative;width:200px;height:80px"><a href="#it" onclick="document.title='Went'" style="position:absolute;inset:0">Tea</a><a href="#it" onclick="document.title='Went'" style="position:absolute;inset:0">Tea</a></div>""")
run("press", str(run("controls")["controls"][0]["n"]))
assert run("read")["title"] == "Went"
html("""<title>Find</title><form onsubmit="document.title = 'Found ' + q.value; return false"><input id=q aria-label=Search></form>""")
pilot = WebPilot("Find tea")
pilot.begin()
step('fill "Search" = "tea"')
told = pilot.do('enter "Search"')
assert run("read")["title"] == "Found tea", told
assert [c["name"] for c in run("open", base + "/empty")["controls"]] == ["Late"]
# One that is written out slowly is not taken for the one before it, which stops loading as this one starts.
run("open", base + "/one")
assert len(run("open", base + "/slowly")["controls"]) == 15
# Nor is a frame a press adds, as a shop's trackers do, the page moving on.
html(f"""<title>Shop</title><button onclick="document.body.append(Object.assign(document.createElement('iframe'), {{src: '{base}/one'}})); document.title = 'Added'">Add</button>""")
began = time.monotonic()
assert not run("press", "Add")["changes"].get("navigated") and time.monotonic() - began < 5 * SLOWER
slow.shutdown()

# A product is found in every shop at once. Signed in to Shop, it is bought there on the person's approval of the very
# order, once; otherwise its filled checkout opens.
(tools / "shop").write_text(f"""#!/usr/bin/python3
import json, pathlib, sys
at = pathlib.Path({str(tools)!r}); how = (at / "how").read_text(); verb = " ".join(sys.argv[1:3]); given = sys.stdin.read() if "-" in sys.argv else ""
with open(at / "asked", "a") as asked: asked.write(verb + " " + given + chr(10))
def say(data):  # and exits with a pipe still full, as Shop's own does
  import os; os.set_blocking(1, False)
  os.write(1, json.dumps({{"ok": True, "v": 1, "data": {{**data, "more": "x" * 100000}}}}).encode()); sys.exit()
def order(total=1796, status="ready_for_complete", **more):
  say({{"id": "gid://shopify/Checkout/c1", "currency": "USD", "status": status, "continue_url": "https://shop.example/c1", "checkout_summary": "Batteries for $17.96 to Elm Street.",
       "line_items": [{{"id": "l1", "item": {{"id": "v1"}}, "quantity": 2}}], "totals": [{{"type": "subtotal", "amount": 1000}}, {{"type": "total", "amount": total}}],
       "fulfillment": {{"methods": [{{"selected_destination_id": "home", "groups": [{{"selected_option_id": "saver"}}]}}]}},
       "payment": {{"instruments": [{{"id": "i1", "handler_id": "shop_pay", "type": "shop_pay", "display": {{"last_digits": "4242"}}}}]}}, **more}})
if verb.startswith("search"):
  one = lambda id, stock: {{"title": "AA  batteries\\n8 pack", "variants": [{{"id": id, "title": "Default Title", "price": {{"amount": 897, "currency": "USD"}}, "availability": {{"available": stock}},
    "seller": {{"name": "Parts", "url": "https://www.shop.example", "domain": "p.myshopify.com"}}, "checkout_url": "https://shop.example/buy/1:1?x=1",
    "fulfillment": {{"methods": [{{"options": [{{"title": "Saver", "total": {{"amount": 899, "currency": "USD"}}}}]}}]}}}}]}}
  say({{"products": [one("v0", False), one("v1", True)]}})
if verb == "account":
  if how == "out": print(json.dumps({{"ok": False, "error": {{"code": "auth_required", "message": "Not signed in"}}}})); sys.exit(3)
  say({{"addresses": [{{"id": "home", "street_address": "1 Elm Street"}}, {{"id": "work"}}], "preferred_address_id": "home"}})
if verb == "checkout create": order(**({{"status": "incomplete"}} if how == "incomplete" else {{}}))
if verb == "checkout get": order(total=2796 if how == "dearer" else 1796)
if verb == "checkout complete":
  if how == "unsure": sys.exit(1)
  order(status="completed", order={{"id": "gid://shopify/Order/77"}})
""")
(tools / "shop").chmod(0o755)
with tools_first():
  for how, yes in (("out", True), ("incomplete", True), ("in", True), ("in", False), ("dearer", True), ("unsure", True)):
    (tools / "how").write_text(how); (tools / "asked").write_text("")
    run("open", "about:blank")
    pilot = WebPilot("Buy batteries")
    pilot.begin()
    assert "first step is shop" in pilot.messages[1]["content"]
    assert step('shop "AA batteries"')[0].split("\n")[0] == 'offer 1 "AA batteries 8 pack" $8.97 at Parts (shop.example), delivery from $8.99 Saver'
    opened = []
    with hook("address", lambda url: opened.append(url) or "data:text/html,<title>Checkout</title><button>Pay now</button>"), \
         confirming(yes) as approve:
      try:
        told = step("order 1 x 2")[0]
      except ComputerError as error:
        told = str(error)
      asked = (tools / "asked").read_text()
      if how in ("out", "incomplete"):
        assert opened == ["https://shop.example/buy/1:2?x=1" if how == "out" else "https://shop.example/c1"] and '"Pay now"' in told and not approve.called, (how, opened, told)
      else:
        shown = approve.call_args.kwargs["purchase"]
        assert not opened and shown["total"] == "Total: $17.96" and shown["about"] == "2 \u00d7 AA batteries 8 pack" and shown["card"] == "4242" and shown["summary"].endswith("Elm Street."), shown
        assert asked.count("checkout complete") == (1 if how in ("in", "unsure") and yes else 0), (how, yes, asked)
        assert {"in": "order placed" if yes else "did not confirm", "dearer": "changed while", "unsure": "may have been placed"}[how] in told, (how, told)
      if how == "unsure":
        step('shop "AA batteries"')
        try:
          step("order 1 x 2")
          raise AssertionError("ordered again after one nobody confirmed")
        except ComputerError as error:
          assert "order nothing more" in str(error)
        html(ORDER)
        try:
          pilot.look()
          step('buy "Place your order" = "batteries"')
          raise AssertionError("bought elsewhere after an order nobody confirmed")
        except ComputerError as error:
          assert "order nothing more" in str(error), error
  # While one approval waits, another order takes that offer and a new search lists the same product again.
  (tools / "how").write_text("in")
  order = ("shop", "--order", "1", "--quantity", "2", "--confirm")
  def order_first(*args, **kwargs):
    with confirming():
      run(*order)
    run("shop", "AA batteries")
    return True
  pilot = WebPilot("Buy batteries")
  pilot.begin()
  for submit in (lambda: run(*order), lambda: step("order 1 x 2")):
    (tools / "asked").write_text("")
    run("shop", "AA batteries")
    with confirming(order_first):
      try:
        submit()
        raise AssertionError("accepted a replaced offer")
      except ComputerError as error:
        assert "search again" in str(error).lower(), error
    assert (tools / "asked").read_text().count("checkout complete") == 1, "the old offer was bought twice"
run("quit")
