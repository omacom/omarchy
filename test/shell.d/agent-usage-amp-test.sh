#!/bin/bash

# The Amp collector's own source: the report `amp usage` prints, read for a
# paid tier's agent dollars and orb hours, Amp Free's allowance, and prepaid
# credits, and what the CLI says when the sign-in is refused or Amp can't be
# reached. The unused-machine record is held centrally by the partition test,
# and the limits cache by the contract checks.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from datetime import date, timedelta

from agent_usage_fixtures import *

PERIOD_START = (date.today() - timedelta(days=17)).isoformat()
PERIOD_END = (date.today() + timedelta(days=13)).isoformat()

# As Amp 2026-12 prints it for a paid tier with prepaid credits beside it.
PAID = f"""Signed in as me@example.com
**Amp Gigawatt Tier:** agent usage $68.35 of $200.00 remaining (34%), orb usage 908.2h of 1,000h a1.xxlarge orb hours remaining (91%) - period {PERIOD_START} to {PERIOD_END}, resets upon renewal in 13 days
**Individual credits:** $26.49 remaining (set up auto-reload to avoid running out) - https://ampcode.com/settings
**Workspace example:** $0.00 remaining - https://ampcode.com/workspaces/example
**Claude Subscription:** 5-hour limit 69% remaining, resets in 2 hours; weekly limit 23% remaining, resets in 2 days - https://ampcode.com/settings/model-routing
**All-time orbs started:** 620

## How Usage Is Charged

- Models served by Amp: the token list price.
"""

# What the CLI prints in each mode the contract checks put the service in;
# a mode it isn't given (the report) comes from $HOME/amp-report.
SAID = {
  "500": (1, "Error: Internal server error"),
  "cut": (0, "Signed in as me@example.com"),
  "garbage": (0, "<html>Bad gateway</html>"),
  "down": (1, "Error: Cannot reach Amp servers. Are you offline?"),
  "401": (1, "Error: Invalid or missing API key. Run 'amp login' to authenticate."),
}


def install_amp():
  write_json(data_home() / "amp" / "accounts.json", {"version": 1, "active": {"https://ampcode.com/": "user_me"}, "accounts": [
    {"userID": "user_me", "email": "me@example.com", "serverURL": "https://ampcode.com/"},
    {"userID": "user_other", "email": "other@example.com", "serverURL": "https://ampcode.com/"},
  ]})
  stub = home() / "bin" / "amp"
  stub.parent.mkdir(parents=True, exist_ok=True)
  stub.write_text("""#!/bin/bash
printf 'x\\n' >>"$HOME/amp-starts"
mode=$(<"$HOME/amp-mode")
if [[ -f $HOME/amp-said-$mode ]]; then
  printf '%s\\n' "$(<"$HOME/amp-said-$mode")"
  exit "$(<"$HOME/amp-exit-$mode")"
fi
printf '%s' "$(<"$HOME/amp-report")"
""")
  stub.chmod(0o755)
  for mode, (code, text) in SAID.items():
    (home() / f"amp-said-{mode}").write_text(text)
    (home() / f"amp-exit-{mode}").write_text(str(code))
  (home() / "amp-report").write_text(PAID)
  (home() / "amp-mode").write_text("up")
  os.environ["PATH"] = str(stub.parent)


@contextlib.contextmanager
def serve(mode):
  (home() / "amp-mode").write_text(str(mode))
  yield


def starts():
  path = home() / "amp-starts"
  return len(path.read_text().splitlines()) if path.exists() else 0


def amp(report=None):
  if report is not None:
    (home() / "amp-report").write_text(report)
  (home() / "amp-mode").write_text("up")
  return collect("amp", "--force")


# ---------------------------------------------------------------- contract

# The CLI says it can't reach Amp, which covers no network; a CLI that hangs
# is the same timeout as any subprocess and isn't Amp's to test.
sandbox()
adapter = Adapter("amp", plant=install_amp, serve=serve, count=starts, retry_modes=("down",))
fresh = check_limits_contract(adapter)

expect("a paid tier's agent dollars and orb hours are meters that reset when the period ends",
       [(w["title"], round(w["percent"], 4), w["resetsAt"]) for w in fresh["limits"]],
       [("Monthly", round(1 - 68.35 / 200, 4), PERIOD_END + "T00:00:00+00:00"),
        ("Orb hours", round(1 - 908.2 / 1000, 4), PERIOD_END + "T00:00:00+00:00")], fresh)
expect("the tier is the plan, the signed-in account its name, and individual credits the balance",
       [fresh["tierLabel"], fresh.get("accountName"), fresh.get("balance", {}).get("remaining")],
       ["Gigawatt", "me@example.com", 26.49], fresh)

# ---------------------------------------------------------------- Amp Free

sandbox()
install_amp()
record = amp("Signed in as me@example.com\nAmp Free: $7.50/$10.00 remaining (replenishes +$0.42/hour)\n")
expect("Amp Free in dollars is an allowance that refills with no reset time, and the plan reads Free",
       [record["tierLabel"], [(w["title"], w["percent"], w["resetsAt"]) for w in record["limits"]], "balance" in record],
       ["Free", [("Amp Free", 0.25, "")], False], record)

record = amp("Signed in as me@example.com\nAmp Free: 60% remaining\n")
expect("Amp Free as a share remaining is read the same way",
       [(w["title"], round(w["percent"], 2)) for w in record["limits"]], [("Amp Free", 0.4)], record)

# ------------------------------------------------------- account switches

# The CLI picks the active account itself, so a switch while it starts gives
# a report for another account than the one read before it. That report is
# that account's, never filed under the account this run began with.
sandbox()
install_amp()
amp()
record = amp(PAID.replace("me@example.com", "other@example.com").replace("$68.35 of", "$10.00 of"))
expect("a report for another account than the active one shows as that account's",
       [record.get("accountName"), round(record["limits"][0]["percent"], 2)], ["other@example.com", 0.95], record)
(home() / "amp-mode").write_text("500")
record = collect("amp", "--force")
expect("and the active account's kept usage is still its own",
       [record["limitsStale"], record.get("accountName"), round(record["limits"][0]["percent"], 4)],
       [True, "me@example.com", round(1 - 68.35 / 200, 4)], record)

# ------------------------------------------------------------ the sign-in

sandbox()
install_amp()
(data_home() / "amp" / "accounts.json").unlink()
record = amp()
expect("an Amp CLI with no account signed in waits for one without starting it",
       [record["ready"], record["usageStatusText"], starts()], [False, "Waiting for auth", 0], record)
PY
