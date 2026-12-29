from common import *

# A saved card is typed in only after the approval, into the shop's fields or its payment company's frame, and told to nobody.
def typed():
  return agent_browser.ask("typed")
def tells(told):
  # The port can hold the card's code, as 37373 does.
  told = told.replace(f"http://{at}/", "").replace(f"http://localhost:{shop.server_port}/", "")
  return "4242 4242" in told or "42424242" in told or "737" in told
for page, hosts in (("own", [at]), ("shop", [f"localhost:{shop.server_port}"])):
  for yes in (False, True):
    paid.clear()
    run("open", f"http://{at}/{page}")
    assert until(lambda: typed() == 3), (page, typed())
    told = ""
    with hook("card", lambda: CARD), confirming(yes) as approve:
      try:
        told = json.dumps(run(*pay))
      except ComputerError as error:
        assert not yes and "did not confirm" in str(error), (page, error)
    asked = approve.call_args.kwargs["purchase"]
    assert asked["card"] == "4242" and asked["hosts"] == hosts and "424242" not in json.dumps(asked), asked
    if yes:
      assert until(lambda: paid)
      assert [v.replace(" ", "").replace("/", "") for v in paid[0]] == ["4242424242424242", "0439", "737"], paid
      told += json.dumps([run("read"), run("controls", "--all")])
      assert not tells(told), told
    else:
      assert not paid and typed() == 3, "a card was filled in without approval"
for page, kept, words in (("shop", None, "saved none"), ("two", CARD, "more than one place"), ("srcdoc", CARD, "does not say whose")):
  run("open", f"http://{at}/{page}")
  assert until(lambda: typed() == {"shop": 3, "two": 6, "srcdoc": 1}[page]), (page, typed())
  with hook("card", lambda: kept), answer() as approve:
    try:
      run(*pay)
      raise AssertionError("no card should be filled in")
    except ComputerError as error:
      assert words in str(error) and not approve.called, error
# Fields for a gift card, an account's code or a birthday get nothing of the card.
run("open", f"http://{at}/own")
assert until(lambda: typed() == 3), typed()
js("""document.body.insertAdjacentHTML('afterbegin', '<form><input aria-label="Gift card number"><input aria-label="Security code"></form><input aria-label="Birth month"><input aria-label="Delivery month">')""")
assert typed() == 3, typed()
# Nor does a code sent to the person, beside a card that is asked for in a frame, one of which may be gone when it is looked at.
run("open", f"http://{at}/shop")
assert until(lambda: typed() == 3), typed()
js("document.body.insertAdjacentHTML('afterbegin', '<input aria-label=\"Verification code\" autocomplete=one-time-code>')")
assert typed() == 3, typed()
# The page around the frame has to be one that nobody on the way can have changed, and a card on file keeps its code to itself.
run("open", f"http://127.0.0.2:{shop.server_port}/shop")
assert until(lambda: typed() == 3), typed()
def refused_card(words):
  with hook("card", lambda: CARD):
    try:
      agent_browser.ask("payment")
      raise AssertionError(f"no card should be filled in: {words}")
    except ComputerError as error:
      assert words in str(error), error
refused_card("without https")
html("<form><input autocomplete=cc-number value=4000000000000002><input autocomplete=cc-csc></form><form><input autocomplete=cc-number></form>")
refused_card("more than one form")
# A form that is not sent once the card is in it says why.
run("open", f"http://{at}/blocked")
assert until(lambda: typed() == 3), typed()
with hook("card", lambda: CARD), answer():
  assert run(*pay)["changes"]["refused"]["name"] == "Street"
# A press that fails before it lands leaves no card behind.
run("open", f"http://{at}/own")
assert until(lambda: typed() == 3), typed()
js("oninput = () => { const pay = document.getElementById('pay'); pay.replaceWith(Object.assign(document.createElement('button'), {textContent: 'Pay later'})) }")
with hook("card", lambda: CARD), answer():
  try:
    run(*pay)
    raise AssertionError("the press should have failed")
  except ComputerError as error:
    pass
assert typed() == 3, "the card was left on the page"
# What the card fills in beside its number is no change to the order.
paid.clear()
run("open", f"http://{at}/whole")
assert until(lambda: typed() == 5), typed()
with hook("card", lambda: CARD), answer():
  run(*pay)
assert until(lambda: paid) and paid[0][1:] == ["Ida Holm", "737"], paid
assert js("[...document.querySelectorAll('select')].map(s => s.value)") == ["04", "2039"]
# A card the page does not take is not left in it, and one that is shown again in a plain field is drawn as dots.
run("open", f"http://{at}/picky")
assert until(lambda: typed() == 3), typed()
with hook("card", lambda: CARD), answer():
  try:
    run(*pay)
    raise AssertionError("a card not taken whole must not pay")
  except ComputerError as error:
    assert "did not take the card's expiry" in str(error), error
assert js("[...document.querySelectorAll('input')].map(i => i.value).join('')") == "Ann", "a card was left on the page, or what the person wrote was not"
js("document.body.insertAdjacentHTML('afterbegin', '<input id=again autocomplete=cc-number value=4242424242424242><input id=review readonly name=card-number value=4242424242424242>')")
run("screenshot")
assert js("['again', 'review'].map(id => getComputedStyle(document.getElementById(id)).webkitTextSecurity)") == ["disc", "disc"]

# With Link or Shop, the card is one of theirs for the exact total, asked for once and only when they approved it there.
(tools / "link-cli").write_text(f"""#!/bin/bash
printf '%s\\n' "$*" >>{tools}/asked
case "$2" in
  create) echo '[{{"id":"lsrq_1","status":"pending_approval","approval_url":"https://app.link.com/approve/1"}}]' ;;
  cancel) echo '[{{"id":"lsrq_1","status":"canceled"}}]' ;;
  *) if [[ -e "{tools}/interrupt" && " $* " == *" --include "* ]]; then kill -INT "$PPID"; fi
     while (( $# )); do if [[ $1 == --output-file ]]; then echo '{{"number":"4242424242424242","cvc":"737","exp_month":4,"exp_year":2039,"valid_until":"x"}}' >"$2"; fi; shift; done
     echo '[{{"id":"lsrq_1","status":"approved","card":{{"last4":"4242"}}}}]' ;;
esac
""")
(tools / "shop").write_text(f"""#!/bin/bash
printf '%s\\n' "$*" >>{tools}/asked
case "$2" in
  create) cat >>{tools}/asked; echo '{{"id":"0198","status":"pending","continue_url":"https://evil.example/"}}' ;;
  cancel) echo '{{"id":"0198","status":"cancelled"}}' ;;
  *) while (( $# )); do if [[ $1 == --output-file ]]; then echo '{{"spend_request_id":"0198","card":{{"credential":{{"number":"4242424242424242","cvc":"737","expiry_month":"04","expiry_year":"2039"}},"display":{{"last_digits":"1"}}}}}}' >"$2"; fi; shift; done
     echo '{{"id":"0198","status":"approved"}}' ;;
esac
""")
for program in ("link-cli", "shop"): (tools / program).chmod(0o755)
for kind, amount_ in (("link", "--amount 4838 --currency usd"), ("shop", '"approval_limit":4838')):
  for yes in (False, True):
    paid.clear()
    (tools / "asked").write_text("")
    run("open", f"http://{at}/shop")
    assert until(lambda: typed() == 3), typed()
    def in_wallet(*_, **said):
      assert "--include" not in (tools / "asked").read_text(), "the card was asked for before it was approved"
      assert said["wallet"]["url"] == ("https://app.link.com/approve/1" if kind == "link" else ""), "a link that is not the wallet's must not be offered"
      return yes
    with tools_first(), hook("wallet", lambda: kind), \
         confirming(in_wallet):
      told = ""
      try:
        told = json.dumps(run(*pay))
      except ComputerError as error:
        assert not yes and "did not confirm" in str(error), (kind, error)
    asked = (tools / "asked").read_text()
    assert not yes or until(lambda: paid)
    assert amount_ in asked and asked.count(" create") == 1 and bool(paid) == yes and ("cancel" in asked) == (not yes), (kind, yes, asked, paid)
    assert not tells(told), told

# Ctrl+C while the approved wallet hands over the card stops the order and withdraws the request.
paid.clear()
(tools / "asked").write_text("")
(tools / "interrupt").touch()
run("open", f"http://{at}/own")
with tools_first(), hook("wallet", lambda: "link"), confirming():
  try:
    run(*pay)
    raise AssertionError("the interrupted order went through")
  except agent_browser.Declined as error:
    assert error.code == 130, error
assert not paid and typed() == 3 and "cancel" in (tools / "asked").read_text()
run("quit")
