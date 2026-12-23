#!/bin/bash

# The Fluence collector's own sources: API key discovery, /v1/key (plan & key
# limits), optional /v1/account (prepaid USD balance with 403 scope fallback),
# optional /v1/usage/summary (30-day rated spend & per-model tokens), --check-key,
# and local fallback scans.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

RESET_AT = iso_in(14 * 86400)
TODAY = datetime.now().astimezone().strftime("%Y-%m-%d")
YESTERDAY = (datetime.now().astimezone() - timedelta(days=1)).strftime("%Y-%m-%d")


def plan_key_answer(_req):
  return {
    "data": {
      "label": "test-key",
      "limit": 31.0,
      "usage": 12.4,
      "limit_remaining": 18.6,
      "limit_reset": "monthly",
      "plan": {
        "id": "plus",
        "interval": "month",
        "status": "active",
        "included_nano": "31000000000",
        "granted_nano": "31000000000",
        "spent_nano": "12400000000",
        "left_nano": "18600000000",
        "used_percent": 40,
        "resets_at": RESET_AT,
      },
    }
  }


def prepaid_key_answer(_req):
  return {
    "data": {
      "label": "payg-key",
      "limit": None,
      "usage": 0,
      "limit_remaining": None,
      "limit_reset": None,
      "plan": None,
    }
  }


def scope_required(_req):
  return 403


def usage_summary_answer(_req):
  return {
    "stats": {
      "days": [
        {
          "day": YESTERDAY,
          "tokens": "1000",
          "charged_nano": "1250000000",
          "models": [{"model_id": "deepseek/deepseek-v4.1-flash-1214", "tokens": "1000", "charged_nano": "1250000000"}],
        },
        {
          "day": TODAY,
          "tokens": "500",
          "charged_nano": "500000000",
          "models": [{"model_id": "qwen/qwen4-35b-a3b-abliterated", "tokens": "500", "charged_nano": "500000000"}],
        },
      ],
      "models": [
        {
          "model_id": "deepseek/deepseek-v4.1-flash-1214",
          "tokens": "1000",
          "input_tokens": "800",
          "cached_tokens": "600",
          "output_tokens": "200",
          "reasoning_tokens": "50",
        },
        {
          "model_id": "qwen/qwen4-35b-a3b-abliterated",
          "tokens": "500",
          "input_tokens": "400",
          "cached_tokens": "100",
          "output_tokens": "100",
          "reasoning_tokens": "20",
        },
      ],
    }
  }


def account_answer(balance_nano="12500000000"):
  return lambda _req: {"balance_nano": balance_nano, "plan_balance_nano": "0", "plan": None}


def write_fluence_pi(tag="m1", tokens=120):
  session = home() / ".pi" / "agent" / "sessions" / "proj" / f"s-{tag}.jsonl"
  session.parent.mkdir(parents=True, exist_ok=True)
  ts = int(time.time() * 1000)
  lines = [
    {"type": "message", "id": f"u-{tag}", "timestamp": ts, "message": {"role": "user", "content": "hi"}},
    {
      "type": "message",
      "id": f"a-{tag}",
      "timestamp": ts + 10,
      "message": {
        "role": "assistant",
        "provider": "fluence",
        "model": f"deepseek/{tag}",
        "usage": {"input": tokens, "output": 10, "cost": {"total": 0.05}},
      },
    },
  ]
  session.write_text("".join(json.dumps(line) + "\n" for line in lines))


def fluence(routes, *args):
  with FakeHttp(routes):
    return collect("fluence", *(args or ("--force",)))


# ----------------------------------------------------------- unused machine

sandbox()
record = fluence({})
expect("unused machine emits empty Fluence record",
       [record["ready"], record["hasLocalStats"], record["tierLabel"], record["usageStatusText"]],
       [False, False, "", ""], record)

# ------------------------------------------------- local usage without key

sandbox()
write_fluence_pi("deepseek-v4.1-flash-1214", 200)
record = fluence({})
expect("local Fluence sessions without a key wait for auth and report estimated spend",
       [record["ready"], record["hasLocalStats"], record["usageStatusText"],
        record["modelUsage"]["deepseek-v4.1-flash-1214"]["inputTokens"],
        record["spend"]["estimated"], record["spend"]["amount"]],
       [True, True, "Waiting for auth", 200, True, 0.05], record)

# ------------------------------------------------------- contract checks

sandbox()
PLAN_ROUTES = {
  "api.fluence.cloud/v1/key": plan_key_answer,
  "api.fluence.cloud/v1/account": scope_required,
  "api.fluence.cloud/v1/usage/summary": scope_required,
}


def plant_key():
  os.environ["FLUENCE_API_KEY"] = "fl_test_plan_key"


def add_local():
  add_local.n = getattr(add_local, "n", 0) + 1
  write_fluence_pi(f"grow-{add_local.n}", 100)


adapter = Adapter("fluence", plant=plant_key, answer=PLAN_ROUTES, requests_per_probe=3, grow=add_local)
fresh = check_limits_contract(adapter)
expect("Fluence plan limits read plan tier and monthly allowance from /v1/key",
       [fresh["tierLabel"], fresh["limits"][0]["label"], fresh["limits"][0]["percent"], bool(fresh["limits"][0]["resetsAt"])],
       ["Plus", "Monthly", 0.4, True], fresh)
check_scan_cache(adapter)

# ------------------------------- PAYG key with usage:read and 403 account:read

sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_test_usage_key"
record = fluence({
  "api.fluence.cloud/v1/key": prepaid_key_answer,
  "api.fluence.cloud/v1/account": scope_required,
  "api.fluence.cloud/v1/usage/summary": usage_summary_answer,
})
expect("PAYG key with usage:read reports account-scoped exact 30-day spend without double-counting cached tokens",
       [record["ready"], record["tierLabel"], record["usageStatusText"], record["limitsStale"],
        record["scope"], record["hasPromptStats"],
        record["spend"]["estimated"], record["spend"]["amount"],
        record["todayTotalTokens"],
        record["modelUsage"]["deepseek-v4.1-flash-1214"]["inputTokens"],
        record["modelUsage"]["deepseek-v4.1-flash-1214"]["cacheReadInputTokens"],
        record["modelUsage"]["deepseek-v4.1-flash-1214"]["outputTokens"]],
       [True, "Prepaid", "", False, "account", False, False, 1.75, 500, 200, 600, 200], record)

# ------------------------------- PAYG key with account:read balance & zero balance

sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_test_acct_key"
record = fluence({
  "api.fluence.cloud/v1/key": prepaid_key_answer,
  "api.fluence.cloud/v1/account": account_answer("12500000000"),
  "api.fluence.cloud/v1/usage/summary": scope_required,
})
expect("account:read reports live prepaid USD balance",
       [record["balance"]["remaining"], record["balance"]["currency"], record["usageStatusText"]],
       [12.5, "USD", ""], record)

sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_test_empty_key"
record = fluence({
  "api.fluence.cloud/v1/key": prepaid_key_answer,
  "api.fluence.cloud/v1/account": account_answer("0"),
  "api.fluence.cloud/v1/usage/summary": scope_required,
})
expect("zero prepaid balance reports Out of credits",
       [record["balance"]["remaining"], record["usageStatusText"]],
       [0.0, "Out of credits"], record)

# ------------------------------- separate managementKey (like OpenRouter)

sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_inf_only"
write_json(config_home() / "omarchy" / "agents" / "fluence.json", {"managementKey": "fl_mgmt_key"})


def bearer(req):
  return req.get_header("Authorization").split(" ", 1)[1]


record = fluence({
  "api.fluence.cloud/v1/key": lambda req: prepaid_key_answer(req) if bearer(req) == "fl_inf_only" else 401,
  "api.fluence.cloud/v1/account": lambda req: account_answer("42000000000")(req) if bearer(req) == "fl_mgmt_key" else 403,
  "api.fluence.cloud/v1/usage/summary": lambda req: usage_summary_answer(req) if bearer(req) == "fl_mgmt_key" else 403,
})
expect("managementKey reads live balance and 30-day usage while inference key handles /v1/key",
       [record["balance"]["remaining"], record["spend"]["amount"], record["scope"], record["usageStatusText"]],
       [42.0, 1.75, "account", ""], record)

# A usage-only management key (403 on /v1/account, 200 on /v1/usage/summary)
# must still supply account-wide history without reporting Sign-in expired.
sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_inf_only"
write_json(config_home() / "omarchy" / "agents" / "fluence.json", {"managementKey": "fl_usage_only"})
record = fluence({
  "api.fluence.cloud/v1/key": lambda req: prepaid_key_answer(req) if bearer(req) == "fl_inf_only" else 401,
  "api.fluence.cloud/v1/account": 403,
  "api.fluence.cloud/v1/usage/summary": lambda req: usage_summary_answer(req) if bearer(req) == "fl_usage_only" else 403,
})
expect("usage-only managementKey still reads account history without Sign-in expired",
       [record.get("balance"), record["spend"]["amount"], record["spend"]["estimated"], record.get("scope"), record["usageStatusText"], record["limitsStale"]],
       [None, 1.75, False, "account", "", False], record)

# A management key lacking both account:read and usage:read still flags Sign-in expired.
sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_inf_only"
write_json(config_home() / "omarchy" / "agents" / "fluence.json", {"managementKey": "fl_no_scopes"})
record = fluence({
  "api.fluence.cloud/v1/key": lambda req: prepaid_key_answer(req) if bearer(req) == "fl_inf_only" else 401,
  "api.fluence.cloud/v1/account": 403,
  "api.fluence.cloud/v1/usage/summary": 403,
})
expect("managementKey lacking both account:read and usage:read reports Sign-in expired",
       [record["usageStatusText"], "management key" in record["authHelpText"], record["limitsStale"]],
       ["Sign-in expired", True, True], record)

# Granting usage:read (or account:read) after a 403 and forcing a refresh must
# clear the cached refusal so the next normal refresh keeps account history / balance.
sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_upgraded_key"
write_fluence_pi("deepseek-v4.1-flash-1214", 200)
first = fluence({
  "api.fluence.cloud/v1/key": prepaid_key_answer,
  "api.fluence.cloud/v1/account": 403,
  "api.fluence.cloud/v1/usage/summary": 403,
})
expect("before scope grant, key falls back to local estimated spend",
       [first.get("balance"), first["spend"]["estimated"], first.get("scope")],
       [None, True, None], first)

upgraded_routes = {
  "api.fluence.cloud/v1/key": prepaid_key_answer,
  "api.fluence.cloud/v1/account": account_answer("24000000000"),
  "api.fluence.cloud/v1/usage/summary": usage_summary_answer,
}
forced = fluence(upgraded_routes, "--force")
expect("forced refresh after granting scopes picks up balance and account history",
       [forced["balance"]["remaining"], forced["spend"]["amount"], forced["spend"]["estimated"], forced["scope"]],
       [24.0, 1.75, False, "account"], forced)

with FakeHttp(upgraded_routes):
  normal = collect("fluence")
expect("subsequent normal refresh keeps balance and account history instead of hitting stale 403 refusal",
       [normal["balance"]["remaining"], normal["spend"]["amount"], normal["spend"]["estimated"], normal["scope"]],
       [24.0, 1.75, False, "account"], normal)

# ----------------------------------------------------------- --check-key

sandbox()
os.environ["FLUENCE_API_KEY"] = "fl_valid_key"
ok_check = fluence({"api.fluence.cloud/v1/key": prepaid_key_answer}, "--check-key")
expect("--check-key accepts a valid key", ok_check["usageStatusText"], "", ok_check)

bad_check = fluence({"api.fluence.cloud/v1/key": 401}, "--check-key")
expect("--check-key reports Sign-in expired on 401", bad_check["usageStatusText"], "Sign-in expired", bad_check)
PY
