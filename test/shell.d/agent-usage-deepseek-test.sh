#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

mod = load_collector("deepseek")
dsh = home() / ".dsh"
dsh.mkdir()
(dsh / ".credentials.yaml").write_text(
  "DEEPSEEK_API_KEY\n"
  "DEEPSEEK_API_KEY: # empty top-level\n"
  "refs:\n"
  "  DEEPSEEK_API_KEY: '  '\n"
  "  DEEPSEEK_API_KEY: sk-from-refs\t# trailing tab comment\n"
)
expect("DeepSeek skips malformed and blank YAML entries", mod.api_key(), "sk-from-refs")

(dsh / ".credentials.yaml").unlink()
(dsh / ".env").write_text(
  "DEEPSEEK_API_KEY=\n"
  "export DEEPSEEK_API_KEY=sk-from-dotenv\t# inline comment\n"
)
expect("DeepSeek skips empty dotenv assignments", mod.api_key(), "sk-from-dotenv")

(dsh / ".env").write_text("DEEPSEEK_API_KEY=old\nDEEPSEEK_API_KEY=new\nDEEPSEEK_API_KEY='  '\n")
expect("DeepSeek uses the last nonblank dotenv key", mod.api_key(), "new")

os.environ["DEEPSEEK_API_BASE_URL"] = " "
with FakeHttp() as http:
  run_main(mod, "--force")
expect("A blank override uses the DeepSeek balance endpoint", [r["url"] for r in http.requests], ["https://api.deepseek.com/user/balance"])
PY
