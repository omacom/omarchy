# Agents

One bar icon and one panel for every AI coding subscription on the machine.
The panel is strictly a display: it watches the usage records that
`omarchy-agent-usage-update` writes to `~/.local/state/omarchy/agents/usage/`
and draws whatever appears there. `Panel.qml` owns the bar button and the
popup; `Main.qml` discovers and watches the records (and handles the optional
cross-device aggregation); `Agent.qml` is the per-record file watcher.

## Panel

Every agent you use on one page, as one list of lines in the order you drag
them into: a line per subscription account, per pay-as-you-go provider, and
per local coding model added.

- **Hero** — the agents robot, and a line that rotates through what the
  token counts add up to across every agent: tokens this week and today, the
  most used model, the busiest day, and today's prompts and sessions. Its
  corner has + to add a subscription and >_ to start the default agent.
- **One line per subscription** — an agent with limits, a balance, a plan,
  or accounts to show gets one; local history alone only feeds the hero's
  line. Its mark, name, and plan (the account name or email on hover when known), then a compact line
  per limit window: its meter and the time until it resets (the exact percentage
  on hover). A model-scoped allowance on the same clock (Claude's Fable weekly
  limit) is a tick on that window's meter rather than a line of its own; the
  row's tooltip names it. A lapsed or missing sign-in of an agent the panel
  can add (see Adding a subscription; all but Copilot, whose limits are asked
  with `gh`'s sign-in)
  shows a _Sign-in required_ link that signs that account in again from the
  panel. Any other trouble — a paused token, another agent's sign-in, an
  endpoint that didn't answer — leaves the last known limits on show, with a
  small info mark whose tooltip says why they aren't current and what to do:
  in the first limit row's empty time-left slot when it has no time to show,
  else beside the name. Each meter's tooltip says how old it is. The name,
  account, and plan stop short of the line's controls and shorten to fit.
- **Accounts** — an agent with more than one subscription account (see
  `omarchy agent account`) gets a line for each, read as the agent's name and
  then the account's beside its plan, Claude Work · Max 20x (the email on
  hover), with its own limits. `Main.qml`'s `accountLines` splits the record
  into these; each is keyed by the account's email, or its id without one,
  so a renamed account keeps its place. Click an account's name to rename it
  in place. Only the account in use can turn the bar icon urgent.
- **Local models** — every coding model set up on this machine (from the add
  screen or the CLI) gets a line, in whatever state, as does each coding model
  added from a paired machine that's online and running, and the one a default
  of "local" opens. The paired models added are kept in
  `~/.local/state/omarchy/agents/local-models.json`. A line shows its
  maker's mark, its name, the machine for a paired one, and its memory,
  speed, and context where a subscription shows limits. While it runs, its
  terminal button opens Pi on it (`omarchy agent --local-model`); until
  then the play button is its only one. A model on this machine has a play or pause button to start
  or stop it (greyed out, saying so, when there isn't the memory to start
  it), the Tailscale mark to share it on the tailnet while it runs, and an
  update button when the catalog has a newer version, and under its name
  the download, load, stop, update, or removal as it goes, an error that
  opens its logs, or why sharing failed. Stopped, it steps back. Delete on
  a model on this machine removes it, download and all
  (`omarchy-models remove`), after asking, and + can set it up again; on a
  paired machine's, it unlinks it from the panel, still running there. The
  default's line hands the default to the highest line that can take it,
  or stays when none can. Pairing is `omarchy models pair`'s; image, video
  and music models aren't shown.
- **Default** — each line that can be the default carries a star, filled on
  the default agent (`omarchy default agent`) and, for an agent with several
  accounts, on the account in use. Any other line's star shows while the line
  is hovered or the keyboard is on it, and makes it the default without
  opening it, through `omarchy default agent --select`: starring an account
  also switches to it, starring a pay-as-you-go provider chooses OpenCode, and
  starring a local model pins it (`omarchy default agent local <model>`),
  which the default then opens instead of the model started last.
- **Make icons** — the line in use also shows a sparkles icon beside its
  terminal button, which opens into a theme and a game icon that
  start that line's agent on the task through `omarchy studio`, as the
  starter tiles do with the default. They fold back when the line is left.
- **Balance** — prepaid agents show a credit ledger instead of limits: a
  meter that fills as the funded credit is spent, and the remaining credit.
- **Terminal and desktop app buttons** — at the end of a line, the panel shows
  whichever launch mode that account used last, saved per account in
  `~/.local/state/omarchy/agents/launch-modes.json` and defaulting to GUI on
  new setups and newly added accounts; the other mode reveals beside it when
  the line is hovered or focused. Interactive default-agent launches
  (`Super + Shift + Ctrl + A`, bar right-click, dock `Agent`, sign-in ready
  notifications, and Make tasks for themes, plugins, and apps) follow the
  active account's preference, while the Quake console, `--inline`, and
  terminal `omarchy agent prompt` launches stay in a terminal. The monitor
  button opens each subscription's desktop app through
  `omarchy agent desktop` (Claude, ChatGPT for Codex,
  Antigravity, Grok Build's agents window for Grok, Cursor, Grok Bot, Hermes, OpenCode), passing Make prompts via
  deep link (`claude://code/new`, `codex://threads/new`, `antigravity://open`,
  `opencode://new-session`)
  pre-filled in the composer. The terminal button opens the harness made for
  that subscription, switching to an account first when it isn't the one in use
  (pay-as-you-go providers open OpenCode through `omarchy agent --provider` on
  the model last used there, else most used, else first listed). Claude,
  ChatGPT, and Antigravity (outside China) and OpenCode (everywhere) install
  passwordlessly alongside the CLI on first sign-in, and on demand if ever
  missing when clicked, in the same notification as an install from the menu. A first sign-in also pins
  the subscription's desktop app to the dock when it's installed. The panel closes while any
  agent installs, and comes back for the ones that show a code or take a key;
  the rest of the desktop apps appear once installed. With several
  accounts, added Claude and Codex accounts launch in isolated `--user-data-dir`
  profiles under `~/.local/state/omarchy/agents/accounts/<provider>/.desktop/`
  (plus `CODEX_HOME` for Codex) so multiple accounts can stay open side by side
  without ever overwriting `~/.config/Claude` or `~/.config/Codex`, and
  opening one leaves the active account alone, while
  Antigravity reads the seated keyring entry and restarts cleanly onto the
  chosen account when already open on another.
- **Spend** — pay-as-you-go agents show what the account spent in the last
  30 days, a bar a day, or, against a monthly cap when there is one, this
  month's spend as a meter. Hovering a bar lights it up and names its day,
  what it cost, and the tokens it took when they're among the last week's the
  record keeps. Days are the ones the record dates them by (`spend.through`):
  Fireworks counts in UTC days (`spend.utc`), which aren't paired with the
  local days tokens are counted in. Fireworks and OpenRouter with a management key
  report the account's own figures; DeepSeek, Kimchi, Ollama Cloud, and
  OpenRouter without a management key add up the costs pi and opencode wrote
  beside each reply on this machine, and mark the amount ≈ as an estimate.
  A section with a balance shows the balance alone, without the spend.
- **Vibe Studios** — a new theme or game, side by side, through
  `omarchy studio`.
  Themes open in Theme Studio and games in Game Vibes Studio, for the agents those run.
- **Adding a subscription** — the + in the hero's corner swaps the page for
  three blocks: _Use a subscription_ (Claude, Codex, Grok, Gemini,
  signed in through Antigravity, Muse, Cursor, Copilot, and More: the
  coding plans: OpenCode Go, on the OpenCode sign-in, and MiniMax, Synthetic,
  and Z.ai, which sign in with a key),
  _Use pay as you go_ (Fireworks, OpenCode Zen and Go, and OpenRouter, all
  run in OpenCode, and More: DeepSeek, then OpenCode's own sign-in for any
  other provider; every key is checked like Fireworks'), each a
  large mark four across — on mainland China installs (`/etc/omarchy/region` is
  `cn`), _Use a subscription_ offers MiniMax, Z.ai, and Kimi (signing in
  through `kimi login` in a terminal) and _Use pay as you go_ offers DeepSeek,
  without the More tiles — then _Use a network model_: a line for each coding model not added yet
  that a paired, online machine is running, then one for each a machine on
  the tailnet shares but isn't paired with yet, and _Use a local model_: the
  recommended coding model first (marked Recommended when more than one local
  model is offered), then any others set up on this machine and not added or in
  the local models catalog that fit this computer, then another DGX Spark cabled
  to this one, which
  sets both up in a terminal (`omarchy models link setup`). The first one is
  focused and the hero reads Add an agent. A model on this machine the
  memory free now can't start, set up or not, is dimmed, says so (what it
  needs and what's free, from `/proc/meminfo` read as the add screen opens),
  and can't be chosen, so one that couldn't run is never downloaded.
  Choosing a model adds it. One that's running steps straight back to the
  panel; one stopped starts, and one to set up is set up, staying on the add screen
  with its installing, download, and loading under it until it runs and the
  add screen steps back to the panel. One not paired yet is paired with in
  the background the same way, its row saying so, or why pairing failed, and
  choosing it again retries. With no default agent yet, the local
  model becomes it once the chosen model is ready, as the first sign-in does. Copilot, Cursor, and Muse are added with `omarchy
  agent account add`, and a lapsed sign-in of theirs still gets its link here. The + becomes
  the X that goes back. A further Claude, Codex, Grok, or Gemini account asks for a
  name first, and Enter signs it in; the others keep one sign-in each, which
  signing in again replaces. The
  panel then runs `omarchy-agent-account-add --events` and follows it: the
  status, the code Grok, Muse, or OpenCode asks you to confirm in the browser,
  a field to paste back the code Claude's page shows, if it shows one
  instead of finishing, and a link to
  reopen the sign-in page. Fireworks and OpenRouter have no login and open
  no browser: the panel asks for an API key, which is checked against the
  provider, then saved in OpenCode, which is installed first if it's missing. Esc or the X stops the login. The browser taking focus may close the panel; the sign-in
  carries on and its result arrives as a notification. Signing in to an
  agent that was hidden from the panel shows it again.
- **Deleting** — Delete (or X) on a line forgets its sign-in through `omarchy agent account remove`, then hides the agent, so a key it still reads from the environment, pi, or omp doesn't bring it back. One of several Claude, Codex, Grok, or Gemini accounts is only forgotten, its sessions moving to another account first when it's the one in use; the last Gemini account's sign-in is cleared from the keyring and agy's token file. Cursor and Muse run their own logout, a key is logged out of OpenCode, and Copilot opens a terminal on its own `/logout`. An agent with no sign-in of its own is only hidden.

The icon is always in the bar. On a machine with no agent yet, the panel is
the blank slate for setting one up: it opens on the same choice of agents,
and the first one signed in that has a harness of its own becomes the default agent if
none was picked. An agent appears once it is enabled in settings and has
recorded usage, on this machine or a synced one; a CLI installed
mid-session shows up at the next refresh. Drop the widget with
`omarchy plugin disable omarchy.agents`.

## Data

Each agent is one JSON record in `~/.local/state/omarchy/agents/usage/`,
written by `omarchy-agent-usage-update`. That command runs one
`omarchy-agent-usage-<agent>` collector per agent; the widget invokes it
on its refresh timer and whenever you ask for a refresh, and picks up any
record that lands in the directory regardless of who wrote it.

Adding an agent needs no QML changes: add a built-in collector to the Go core in [`cmd/omarchy-agents/usage/`](../../../cmd/omarchy-agents/usage/) (with `agent_claude.go` as the reference) plus a thin `bin/omarchy-agent-usage-<id>` wrapper, or ship any standalone executable `bin/omarchy-agent-usage-<id>` following the contract in [`docs/agent-usage-collectors.md`](../../../docs/agent-usage-collectors.md), and the panel gains a section. An `assets/<id>.svg` mark is optional, with an `assets/<id>-light.svg` twin if the mark needs a dark variant for light surfaces; the bar glyph stands in when there is none.

| Collector | Limits | Local stats |
|---|---|---|
| `claude` | Anthropic's OAuth usage endpoint (5-hour session, 7-day weekly, and any model-scoped windows) | `~/.claude/projects` transcripts, pi/omp sessions and opencode sessions on an Anthropic provider, plus `stats-cache.json` and `history.jsonl` as fallback |
| `codex` | The Codex app-server's `account/rateLimits/read`, every bucket (general windows plus any model's own), plus an individual spend cap and its reported reset time when present | native Codex CLI session files on the built-in `openai` provider, pi/omp sessions on `openai-codex`, and opencode sessions on the `openai` provider |
| `grok` | The credits endpoint behind Grok's `/usage` view (the billing period's included usage), plus the monthly included quota of a unified-billing account | Each session's `usage.json` (the ledger `grok usage` prints: tokens by model per finished turn, one turn per typed prompt, a fork's copied turns counted once), plus `summary.json` for sessions |
| `kimi` | Kimi Code quotas (5-hour session, weekly, and monthly allowances) | Kimi Code's per-agent `wire.jsonl` session logs under its home on Kimi's routes, pi, omp, and opencode sessions on the Kimi Code plan (`kimi-coding`, `kimi-code`, `kimi-code-plan-global`, `kimi-code-plan-cn`) or Moonshot's API (`moonshotai`, `moonshotai-cn`, `moonshot`), plus Claude Code turns sent to Kimi's or Moonshot's API or answered by a `kimi-*` or `moonshot*` model |
| `cursor` | Cursor's dashboard RPCs: the included total for the billing month, with the auto-model, named-model, and on-demand meters attached to it | the same dashboard RPCs, one call per day for the last week |
| `grokbot` | Grok Bot's weekly included usage from Cursor's `GetSandUsageStatus` RPC, asked as the Cursor sign-in | none; limit only |
| `copilot` | Account-wide AI credit allowance (GitHub quota endpoint, or estimated locally) | the Copilot CLI session store's `assistant_usage_events`, with `~/.copilot/session-state` transcripts as fallback |
| `muse` | The client's key endpoint (session + weekly percents), else local metering only — never estimated | native `muse` CLI session files, with prompt and session counts from its `session-index.db`, plus pi/omp and opencode sessions on the `meta` provider and omp's `muse-code` |
| `agy` | `agy -p /usage --output-format json` only (5-hour and weekly Gemini windows plus any touched Claude/GPT allowance), per account: an added account is asked with `HOME` set to a copy of its own home, the keyring out of reach, and `--no-server`. No token is sent anywhere by the collector, and no other harness's sign-in is read | `history.jsonl`, `conversation_summaries.db`, and each conversation's `transcript.jsonl` under `~/.gemini/antigravity-cli/` (`AGY_DIR`), plus pi, omp, and OpenClaw sessions on the `google-antigravity` provider and opencode's `antigravity-` models |
| `kimchi` | The plan, prepaid credits, and any spend budgets from the gateway's `/v1/credits` and `/v1/budget`, the endpoints Kimchi's own status line reads | Kimchi's pi session files under `~/.config/kimchi/harness/sessions` (`KIMCHI_CODING_AGENT_DIR`): tokens by model per assistant reply on Kimchi's own `kimchi` and `kimchi-dev` routes; a session `--provider openrouter` is OpenRouter's, and one on a custom provider counts nowhere. Also pi/omp sessions and opencode replies on those provider ids, and Claude Code turns and Codex rollouts sent to Kimchi's gateway (`llm.kimchi.dev`, `llm.eu.kimchi.dev`), as `kimchi claudecode` and `kimchi codex` set them up |
| `hermes` | None (Hermes has no subscription of its own) | `state.db` in Hermes' home and in each named profile under its root's `profiles/`, read-only, scanned once per refresh window: the sessions Nous Portal billed, and those from before Hermes kept the route |
| `devin` | The daily and weekly quota (plus credit buckets on credit plans) from the GetUserStatus answer the Devin CLI caches in `$XDG_CACHE_HOME/devin/cli/user_status.*.bin`; no network call | the CLI's `$XDG_DATA_HOME/devin/cli/sessions.db` (per-message metrics and `prompt_history`), plus pi/omp and opencode sessions on the `devin` provider |
| `droid` | Factory's `/api/billing/limits` Standard and Core 5-hour, weekly, and monthly windows grouped by pool, funded Extra Usage balance, and the plan from `/api/app/auth/me` | `~/.factory/sessions/**/*.jsonl` and sibling `.settings.json` own token totals, including archived sessions; child tokens roll into root session counts, copied prompt IDs count once |
| `vibe` | None (Mistral publishes no usage limits) | Vibe's Unified Harness store under `~/.vibe/logs/session/unified` and older releases' per-session `meta.json` under `~/.vibe/logs/session` (`VIBE_HOME`), only sessions on a Mistral-served model, plus pi/omp and opencode sessions on the `mistral` provider |
| `qwen` | None (neither Qwen Code nor Alibaba publishes a way to read a Coding Plan or Token Plan quota) | Session transcripts under `~/.qwen/projects/*/chats` (`QWEN_HOME`, `QWEN_RUNTIME_DIR`, `advanced.runtimeOutputDir`): billed API responses on Alibaba's routes and typed prompts, plus pi, omp, and opencode sessions on Alibaba's Coding Plan, Token Plan, and Qwen OAuth providers |
| `opencode` | OpenCode Go's usage endpoint (rolling + weekly + monthly), with an API key or the Console session; a key without a Go plan shows local usage alone | pi and omp sessions (profiles included) on the Zen and Go providers, plus opencode's own `message` and `session_message` stores |
| `zai` | Z.ai's coding-plan monitor endpoint (5-hour session + 7-day weekly), for keys that carry a GLM Coding Plan | pi, omp, and opencode sessions on Z.ai's and Zhipu's providers (`zai`, `zhipu`, pi's `zai-coding-cn`, omp's `zhipu-coding-plan`, opencode's `zhipuai`, `zai-coding-plan` and `zhipuai-coding-plan`; `glm-*` models), plus Claude Code turns sent to Z.ai or answered by a `glm-*` model |
| `ollama` | Ollama Cloud's balance endpoint (5-hour session + 7-day weekly on a legacy plan, or the monthly included credits), plus any purchased credits left as a balance | pi, omp, and opencode sessions on the `ollama-cloud` provider, plus cloud-tagged models reached through the local daemon's `ollama` provider (Codex `--oss` rollouts included), Codex rollouts on a `model_providers` entry at ollama.com, and Claude Code turns sent to ollama.com or answered by a cloud-tagged model |
| `minimax` | MiniMax Token Plan API (5-hour session + 7-day weekly) | MiniMax Code's session files under `~/.minimax/v2/sessions`, plus pi, omp, and opencode sessions on a MiniMax provider, and Claude Code turns sent to MiniMax or answered by a `MiniMax-*` model |
| `openrouter` | Prepaid balance from `/credits`, key-limit meter from `/key`, each kept stale past a failed check | opencode and pi/omp sessions on the OpenRouter provider, Kimchi sessions run with `--provider openrouter`, DeepSeek Harness's `openrouter` route, MiniMax Code custom providers at openrouter.ai, and Claude Code turns sent to OpenRouter, with or without a key, or the `/activity` billing API with a management key |
| `deepseek` | Live prepaid balance from `GET https://api.deepseek.com/user/balance`, kept stale past a failed check, and the last 30 days' spend from the costs pi and opencode wrote beside each reply (an estimate, this machine only) | pi/omp session files (profiles included) whose assistant messages ran on the deepseek provider, opencode sessions on a deepseek provider, DeepSeek Harness (`dsh`) session logs on its DeepSeek routes, and Claude Code turns sent to DeepSeek or answered by a `deepseek-*` model |
| `fireworks` | The last 30 days' spend, a bar a day, or this month's against the monthly cap when the account's tier sets one, and the rate-limit tier as the plan; kept stale past a failed check | Fireworks billing API, grouped by day and model for the last 30 days, cached per key and account |
| `synthetic` | Synthetic's `GET /v2/quotas`: rolling five-hour requests, weekly credits, hourly search, free tool calls | pi/omp sessions and opencode messages on the `synthetic` provider; Claude Code, MiniMax Code and Codex sent to `api.synthetic.new`, and Claude Code replies by `hf:`/`syn:` models with no override |
| `local` | None (self-hosted work has no meter) | Codex rollouts, pi/omp sessions and opencode messages on a local runtime, a provider named in `local.json`, or a Codex provider whose `base_url` is on the LAN, never a provider id another collector counts, plus Claude Code turns while `ANTHROPIC_BASE_URL` is self-hosted (not Claude models or cloud-tagged ones), and Kimi Code, Qwen Code, Hermes and Mistral Vibe requests sent to a self-hosted base URL |

Every collector follows the same rules, so the same situation reads the same for every agent: a recent answer is reused for 15 seconds unless refresh is pressed, each credential or account keeps its own last good answer, a failed check keeps it with its age on hover and windows that have since reset back at zero, an endpoint that can't be reached is retried soon, and an agent the machine doesn't use stays out of the panel. Tokens are counted once, under the provider that bills them: pi, omp, and opencode sessions are split by provider into the matching collector. A pi compaction's usage counts, but omp records only the context's size before and after one, not what its summary request used, so omp's compactions are missing from the tokens. pi and omp sessions are read from every profile, and from `PI_CODING_AGENT_DIR`, `PI_CODING_AGENT_SESSION_DIR`, and a `settings.json` `sessionDir` as well as the defaults when set, a forked session's copied messages once; opencode is read from both its `message` and V2 `session_message` stores in the database `OPENCODE_DB` names, a message migrated into both once and a fork's copied history not at all. A machine with none of an agent's home, CLI, or usage prints an empty record the panel skips; one that has them but no sign-in says it is waiting for one. The sections below cover where each agent's sign-in and data come from.

When `~/.local/state/omarchy/agents/accounts/<claude|codex|grok>.json` registers more than one account, the `claude`, `codex`, and `grok` records also carry `accounts: [{ id, label, email, plan, active, primary, limits, stale, fetchedAt, retryAdvised, usageStatusText, authHelpText }]`, each account probed with its own sign-in (each account caches its own last limits; Codex runs one app-server per account home), and `accountSwitch: { threshold }`. The record's top-level `limits` and `tierLabel` keep describing the active account, and local stats stay one set, since every account shares the primary home's history. After each run, `omarchy-agent-usage-update` hands the fresh limits to `omarchy-agent-account-state alert`, which notifies when the active account crosses its threshold and offers the switch as the notification's click.

### Claude Code

Limits come from Anthropic's OAuth usage endpoint, asked with the access token the Claude Code CLI keeps in `.credentials.json` under `CLAUDE_CONFIG_DIR` (default `~/.claude`); the plan comes from the CLI's profile, else the credentials. Only the CLI refreshes that token, so one left to lapse reads "Limits paused" and keeps the last numbers until Claude Code runs again; a lapsed refresh token reads "Sign-in expired". Without credentials the panel says so and falls back to local stats only.

Local stats come from the CLI's transcripts under `projects/`, falling back to `stats-cache.json` and `history.jsonl` (the cache's days are UTC dates that stop at yesterday, so its daily tokens are approximate and rarely cover today), plus pi and omp sessions (honouring `PI_CODING_AGENT_DIR` and `PI_CODING_AGENT_SESSION_DIR`) and opencode sessions on the `anthropic` provider.

Only what Anthropic served counts here, and the collector that bills the rest counts it by the same rule (`ClaudeCodeOwner` in `cmd/omarchy-agents/usage/claude_store.go`), with the prompts it answered. Claude Code sends to whatever `ANTHROPIC_BASE_URL` names, and Z.ai, Ollama, MiniMax, DeepSeek, Kimi, OpenRouter, Alibaba's Model Studio ([Qwen](#qwen-code)), [Synthetic](#synthetic) and [Kimchi](#kimchi) (`kimchi claudecode`) document pointing it at their own APIs. A transcript doesn't record where it was sent, so while the `env` in `settings.json` (else the environment) points `ANTHROPIC_BASE_URL` at one of those providers' hosts, every reply is that provider's, earlier ones included. Otherwise the model that answered decides: a Claude model is Claude's (through a proxy or a local gateway too), an Ollama `:cloud` tag is Ollama Cloud's, a self-hosted base URL (Ollama's `localhost:11434`) makes any other model the `local` collector's, and with no override `glm-*` is Z.ai's, `MiniMax-*` MiniMax's, `deepseek-*` DeepSeek's, `kimi-*` and `moonshot*` Kimi's, and `hf:*` and `syn:*` Synthetic's. Any other model with no override (`qwen3-coder`), and any non-Claude model behind a host that can't be placed, counts nowhere. The `stats-cache.json` fallback drops non-Claude models the same way; the other collectors read only the transcripts.

A reply counts once by its message and request ids, across the transcripts a resume or fork copies it into; a `/btw` side question's sidechain replay of its parent's message, a whole copy under a new request id, counts under the parent, while a subagent's own reply counts even when a gateway gave it its parent's message id. A prompt is one a person sent: a main-thread user line that isn't a tool's result, Claude Code's own meta line, a compaction summary, a task notification, a local command's output, or a built-in that runs locally (`/model`, `/clear`, `/compact`, `/exit`, any command Claude Code answers with a `local-command-stdout` or `-stderr` line), plus a prompt typed mid-turn, which Claude Code queues as a `queued_command` attachment; a custom slash command or skill asks the model, and counts. Each counts once by its uuid, which a resumed or forked transcript keeps, so a tool loop's API requests are tokens, not prompts. Some requests have no reply line: a compaction (a `compact_boundary` line records only the context's size), the session title, and side queries such as Haiku's. Some replies are understated: a subagent's reply can be written with only its `message_start` usage (`stop_reason` null, a few output tokens), and its real output never is. Claude Code 2.1.278 and later write `cost-state` lines in some sessions, not all, the running totals per model of a process's cost lineage (its `startTime`, which a resume or `--fork-session` carries on), and what those hold beyond the replies of the lineage's sessions (subagents included) counts too, once per lineage, under the collector that bills that model, on the day of the cost-state that first holds it, not the day of the requests it makes up for. A process still running counts that usage when it next saves its cost, and a session with no cost-state, as every one before 2.1.278 is, has its compactions and understated subagent replies missing from the tokens.

Every collector reading the transcripts shares one index of them, which one brings up to date at a time while the others wait for it and then read it; an index that already holds every transcript as it is is read without waiting.

### Codex

Limits and the plan come from the Codex CLI's own app-server (`codex app-server`, `account/rateLimits/read`), started in each account's home (`CODEX_HOME`, default `~/.codex`) so it answers for that login and refreshes its tokens there. Every rate-limit bucket is read: the general windows, and any model's own allowance shown beside the window of the same span. An individual spend cap, such as a Business seat's, is its own "Spend limit" meter, the share of the cap spent with the reset time the app-server reports, since it names no period; it can come without any rate window. The plan reads as Codex's own `/status` names it (`pro` is Pro 200, `promax` Pro 500, `team` Business), and a plan newer than that table keeps its wire name. A home with no `auth.json` under the file store and no `CODEX_ACCESS_TOKEN` reads "Waiting for auth" without starting the app-server. An API-key login (`auth_mode` `apikey` in `auth.json`, or, with no `auth_mode`, an `OPENAI_API_KEY` there, ChatGPT tokens beside it or not, as Codex itself reads it) has no plan limits to read, so it starts no app-server either and shows local stats alone, with nothing to sign in to.

Each login keeps its last good limits, keyed by the workspace and user in `auth.json` (or the access token); a keyring login can't be told apart and keeps none. A stalled app-server, or one that couldn't reach OpenAI, is retried soon.

Local stats come from native session files on the built-in `openai` provider, pi and omp sessions on `openai-codex` (honouring `PI_CODING_AGENT_DIR` and `PI_CODING_AGENT_SESSION_DIR`), and opencode sessions on `openai`, from both of opencode's message stores and the database `OPENCODE_DB` names. A native session's tokens are its responses: one `token_usage_record` line each from Codex 0.163 on, a remote compaction's included, and before that each `token_count` event's last request. The thread-title requests interactive Codex sends are written to no rollout, so their (small) tokens are missing; `codex exec` sends none. A native session's prompts are the ones typed (a `UserMessage` item, or a legacy rollout's `user_message` event), not the requests that answered them, and a subagent's or guardian's thread types none and starts no session: its tokens count under the session that started it (its `session_id`, else its `parent_thread_id`).

Codex CLI will front any OpenAI-compatible backend — `--oss`, or a custom `model_provider` in `config.toml` aimed at Ollama, LM Studio, or a gateway — and those rollouts sit in the same sessions directory as OpenAI-backed ones. The Codex collector skips a rollout whose first `session_meta.model_provider` names anything but the built-in `openai` provider. Rollouts written before Codex recorded that field carry no provider and still count. A skipped rollout on a `model_providers` entry whose `base_url` is a provider's API (Z.ai, OpenRouter, DeepSeek, Moonshot or Kimi, Alibaba's Model Studio, MiniMax, ollama.com, [Synthetic](#synthetic), [Kimchi](#kimchi)'s gateway as `kimchi codex` sets it up) counts under that provider's collector, whatever the entry's id; one on your own hardware under Local models; and one behind a gateway nothing can place nowhere.

Codex also sends the built-in `openai` provider wherever `openai_base_url` in `/etc/codex/config.toml` or `config.toml` says (`OPENAI_BASE_URL` in the environment does nothing), and those rollouts still name only `openai`. While that `openai_base_url` names a provider's API, every built-in rollout counts under that provider's collector instead, earlier ones included. A profile's `<name>.config.toml` applies only to a run given `--profile`, so its `openai_base_url` decides only for the model it sets, when that is neither an OpenAI model nor the one `config.toml` sets: a profile naming a provider's API moves only that model's rollouts. Behind any other base URL OpenAI's own models (`gpt-*` but `gpt-oss`, `*codex*`, `o3`) still count here, since a proxy may forward them to OpenAI; any other model counts under Local models when the URL is self-hosted and nowhere when it is a gateway nothing can place. The current config decides; once the key goes, every built-in rollout is Codex's again.

### Grok

The plan comes from the settings Grok caches in its home (`GROK_HOME`, default `~/.grok`), and the limit from the credits endpoint its own `/usage` view reads, asked with each account's sign-in from `auth.json`. A lapsed access token with a live refresh token is routine: Grok renews it when it starts, so until then the limits read "Limits paused" with the last credits kept stale. A refused sign-in, or one past Grok's 30 days, reads "Sign-in expired". Local stats come from each session's `usage.json` and `summary.json`: a turn is a typed prompt, except in a subagent's session, and the turns a fork copies from its source count once; sessions on disk count Grok as in use even without a sign-in.

### Kimi

Kimi reads `KIMI_API_KEY` first, then `credentials/kimi-code.json` under an explicit `KIMI_CODE_HOME`. Without that override it prefers `~/.kimi-code/credentials/kimi-code.json`, with the legacy kimi-cli's `credentials/kimi-code.json` under `KIMI_SHARE_DIR` (else `~/.kimi`) as a compatibility fallback. An explicit home never borrows another home's sign-in. Kimi counts as in use when it has a credential or a Kimi home; a home without a sign-in waits for one, and a machine with neither stays hidden.

Local stats come from the log Kimi Code 2.x keeps for each agent of a session, subagents included, at `sessions/<workspace>/<session>/agents/<agent>/wire.jsonl` under its home (`KIMI_CODE_HOME`, else `~/.kimi-code`): every `usage.record` is one billed model request, compactions included, and every `turn.prompt` or `turn.steer` someone typed, slash commands included, is a prompt. A fork copies its source's log before marking it forked, so the copies count once, under the source's session. A request counts here when Kimi billed it: its model alias resolves through `config.toml` (`[models.<alias>]`'s provider, its `base_url` or the `*_BASE_URL` in its `env` table, or the model's own `base_url`), and Kimi's or Moonshot's API, a `kimi` provider with no `base_url`, or an alias the config doesn't name is Kimi's. A request on a server you run counts under Local models, and one on Anthropic's, OpenAI's or Google's API or a gateway nowhere. Each prompt goes with the next request sent for it, answered or not, else with the alias its agent was bound to, so a prompt a server you run refused counts under Local models too. The log records only the alias, so the current `config.toml` decides for every earlier request too. The legacy kimi-cli's own session logs aren't read. pi, omp, and opencode sessions on the Kimi Code plan count too: pi's own `kimi-coding` provider and omp's `kimi-code` (the plan's `api.kimi.com/coding/v1`) and models.dev's `kimi-code-plan-global` and `kimi-code-plan-cn`; Moonshot's pay-as-you-go API (`moonshotai`, `moonshotai-cn`, omp's `moonshot`) counts here too, although these limits don't meter it. Claude Code turns sent to `api.kimi.com`, `api.kimi.ai` or `api.moonshot.*`, or answered by a `kimi-*` or `moonshot*` model with no `ANTHROPIC_BASE_URL`, count here too, by the [Claude Code](#claude-code) rule, and that usage alone puts Kimi in use.

Expired tokens are refreshed under the current CLI's renewable directory lock at `<home>/oauth/kimi-code.lock`; legacy credentials use their sibling file lock. The rotated token pair is flushed and published atomically with private permissions. Credentials are reread after the exchange so a sign-in or logout completed during the request takes precedence. A failed lock prevents refresh, and credentials are sent only to trusted Kimi HTTPS hosts without following redirects. A refused token or refresh reads as Sign-in expired: run `kimi login`, or update or unset an overriding `KIMI_API_KEY`. Cache identity follows the token used by the request, and a refresh this collector performs carries the same account's previous limits forward. Different credentials or endpoints never share cached quota.

### Cursor

Cursor keeps no token counts on disk, so everything comes from the dashboard RPCs the Cursor CLI itself calls, asked with `CURSOR_AUTH_TOKEN`, else, with `CURSOR_API_KEY` exported, the access token the CLI traded that key for (the key itself is never sent), else the sign-in `cursor-agent login` stores in `~/.config/cursor/auth.json`, else the editor's in `~/.config/Cursor/User/globalStorage/state.vscdb` (read-only); `CURSOR_API_ENDPOINT` moves the endpoint, over https only (plain http only to this machine). A sign-in that has lapsed gives way to the next one that hasn't; with all of them lapsed the limits read "Limits paused" until the CLI or editor renews its token. A machine with Cursor installed but signed in nowhere says it is waiting for a sign-in; one without Cursor stays out of the panel.

The week of tokens is reused for 20 seconds (15 minutes on a near-limit refresh). A failed check keeps the account's last good meters, plan, and week of tokens. Tokens by day and by model cover the last seven local days, one aggregation call per day.

The meters are Cursor's own percentages, so they always agree with the Cursor dashboard. The included total is the Monthly row; the auto-bucket and named model meters and the on-demand budget run on the same billing cycle and show in its tooltip. Spend is never divided into an allowance here: bonus usage the model providers hand out is spend with no allowance behind it, so dollars over the plan limit read far past 100% while Cursor's own meters do not. The on-demand meter is the exception and is a real ratio: dollars spent against the on-demand limit the account sets.

### Grok Bot

Grok Bot runs on a Cursor account, but its weekly allowance is metered apart from Cursor's plan: the dashboard's `GetSandUsageStatus` RPC says how much of this week's included usage is gone, when it resets, and the Grok plan. It is asked as the same account the Cursor collector reads, found the same way (`CURSOR_AUTH_TOKEN`, the token traded for `CURSOR_API_KEY`, then the CLI's `auth.json`, then the editor's `state.vscdb`, read-only). Grok Bot keeps nothing countable on disk, so the record carries the limit alone, and an account without a Grok Bot allowance, or a machine without a Cursor sign-in, stays out of the panel.

### Copilot

GitHub exposes no supported personal-account usage API — its Copilot REST endpoints are organization- or enterprise-scoped — so the token sections come from what the Copilot CLI keeps under `~/.copilot` (or `COPILOT_HOME`). Its session store (`session-store.db`) records every billed request in an `assistant_usage_events` table: day, model, session, the token split, and the cost in nano AI units (1e9 nano units = 1 AI credit ≈ $0.01). A row is a billed request rather than a prompt; a current CLI marks the ones a typed prompt started (`initiator` "user", the agent's own follow-up calls "agent"), and those are the prompts, while an older store's counts stay out of the panel's prompt totals. A request sent to a custom provider (BYOK, `COPILOT_PROVIDER_BASE_URL`) carries no GitHub usage report and isn't Copilot's to count; the store doesn't say where it went, so it counts nowhere. CLI versions whose store predates it are served by the session transcripts under `session-state` instead, whose `session.shutdown` events carry the same per-model token split and cost.

The monthly meter is the account-wide allowance of AI credits from GitHub's internal quota endpoint (the same one the editor plugins ask), which counts every machine, IDE, and agent on the entitlement and names the plan and the reset date. It needs a token from `COPILOT_QUOTA_TOKEN`, `GH_TOKEN`, `GITHUB_TOKEN`, or `gh auth token`, and only runs where the Copilot CLI has been used, so a machine with `gh` signed in but no Copilot stays out of the panel. Each account keeps its own last answer, `gh`'s keyed by the user its `hosts.yml` names, so a reused answer doesn't run `gh` at all. Without any token the section says it is waiting for a sign-in. When the endpoint can't be asked at all, a budget in `~/.config/omarchy/agents/copilot.json` gives a meter labeled "(est.)" from this machine's CLI spend alone:

```json
{
  "monthlyCredits": 1500,
  "remote": true
}
```

`remote` set to `false` turns the quota probe off (and the sign-in reminder with it), and `true` runs it even without a Copilot CLI home. The estimated window resets on the 1st of each month at 00:00 UTC, GitHub's own boundary.

### Muse

Muse reads native CLI sessions from `$XDG_DATA_HOME/muse/sessions` (defaulting to `~/.local/share/muse/sessions`, and overridable via `MUSE_DATA_DIR`), with the real prompt and session counts from the CLI's `session-index.db` beside them (completions stand in when it is missing, and for a session it has no row for yet; since the index keeps each session's running prompt count, today's prompts are what each count grew by since the last scan before today), plus pi, omp, and opencode sessions on the `meta` provider and omp's `muse-code` (its Muse Code sign-in). Muse Spark through the OpenCode Zen gateway counts in the `opencode` record instead. The OAuth token comes from `MUSE_AUTH_PATH` when set, otherwise from `~/.config/muse/auth.json` (which `muse login` creates); the file is only ever read, never refreshed or rewritten. A Muse CLI set up on the machine without a login waits for one.

A session's subagent logs roll up into it. Every billed call a child agent made counts too: most children keep a log of their own, and one that doesn't (a skill reminder) is counted from the `goal_usage_attribution` record the session's log keeps for it, on the session's model, answering no prompt.

The collector asks the client's own key endpoint for the subscription's session and weekly percents with reset times — the same figures the TUI's `/usage` overlay shows. Minting is idempotent (the same Model API key comes back every call), so polling is safe; the token travels only in the `Authorization` header and neither it nor the returned key is persisted. `MUSE_KEY_ENDPOINT` moves the endpoint, over https only (plain http only to this machine). Pay-as-you-go accounts have no subscription windows and no plan name, so the tab shows measured local usage with no meters — never estimated, never zeroed. An active plan that returns no `subs_usage` (Muse Code Power Usage answers this way on every probe) behaves the same way, except the tab keeps the plan name.

### Gemini

The panel names the section for the subscription, Gemini; Antigravity is the harness that codes on it. The record's id is `agy`, the name the default agent knows it by. agy keeps one sign-in per machine, in the Secret Service keyring under service `gemini` (username `antigravity`, or `antigravity-unified` in newer releases), or in `~/.gemini/antigravity-cli/antigravity-oauth-token` or `antigravity-oauth-token-unified` without one. Limits come only from `agy -p /usage --output-format json`, so the official CLI handles auth, token refresh, and Google's API itself: Antigravity's terms keep its sign-in inside the Antigravity runtime, so the collector never sends a token anywhere and never reads omp's, pi's, or opencode's Antigravity sign-ins. agy doesn't report the plan, so the line shows one only when the sign-in names its tier. Each Google account keeps its own last answer, so another account's limits never stand in.

Several Gemini accounts work as Claude's do, seated: the account in use has its sign-in where agy looks, and every other waits in its own home under `accounts/agy/<id>/`, laid out as a `HOME`. An added account signs in with `HOME` set to that home and the session bus disabled, so agy writes its sign-in to a file there and never touches the seated one. Each is probed the same way, from a scratch copy. Switching moves sign-ins in and out of the keyring and agy's file. A running agy read its sign-in when it started and keeps that account until it's restarted; when its token runs out it renews it in memory and never writes it over the sign-in that replaced it.

Local stats count `agy`'s history prompts, its conversations (a subagent's conversation counts toward the one that spawned it), and the tokens each transcript step reports, under the model the step or the last Model Selection names. Antigravity answers that pi, omp, OpenClaw (`OPENCLAW_STATE_DIR`), and opencode's plugin recorded count too, a forked copy once. No other collector counts these.

### Kimchi

Kimchi reads `KIMCHI_API_KEY` first, then the key in `~/.config/kimchi/config.json`, and asks the gateway its region names (or `KIMCHI_BASE_URL`), which for a self-hosted login is `<selfHostedUrl>/llm` (or `KIMCHI_SELF_HOSTED_URL`), and with no host saved is nowhere: that key is never sent to the public gateway; its sessions follow `KIMCHI_CODING_AGENT_DIR`. The credits answer says how much remains but not how much was bought, so the balance shows the remaining figure without a funded meter; a spend budget's cap is what may be spent, not what was bought, so it never stands in. Every budget is a limit line that resets when its period ends, titled Monthly or Weekly when the period is one, with each capped provider inside it a tick on that line (or a line of its own in a period of another length). Each endpoint falls back on its own: when one can't be reached, its last answer stays up beside the other's fresh one. A rejected key reads as Sign-in expired; sign in again through Kimchi's own CLI. Sessions on disk without a key wait for one. Only sessions on Kimchi's own gateway routes count here; one run with `--provider openrouter` counts under OpenRouter, and one on a custom provider in `harness/models.json` counts nowhere. Usage other agents send through Kimchi's gateway counts here too: pi and omp sessions and opencode replies on the `kimchi`, `kimchi-dev` or `kimchi-experimental` provider, and Claude Code and Codex as `kimchi claudecode` and `kimchi codex` configure them, whatever the model, Claude and Kimi ones included. `kimchi claude` points only the Claude Code it starts at the gateway, through its environment, so those transcripts can't be told apart and count by their model's name (a `kimi-*` reply under Kimi, say); run `kimchi claudecode` once to have them count here. A self-hosted Kimchi gateway's host isn't recognized as Kimchi's, so Claude Code or Codex sent there counts as through any other gateway. An account out of credits keeps its balance shown and reads as Out of credits in the urgent color, with its help saying the gateway is rate limiting it until it has credits again.

### Hermes

Hermes Agent keeps its sessions in `state.db` in its home (`HERMES_HOME` with `~` and `$VAR`s expanded, else `~/.hermes` plus `HERMES_DATA_DIR_SUFFIX`) and in each named profile under its root's `profiles/`. The root is the default home unless `HERMES_HOME` lies outside it: then a `<root>/profiles/<name>` home makes `<root>` the root, and any other home is its own. The root is the default profile, so its own `state.db` counts even while `HERMES_HOME` points at a named profile. The default home `~/.hermes` is read as well, whole: its own `state.db` beside its `profiles/`. The collector reads them read-only: sessions, user prompts, and per-session, per-model token usage, including chats that arrived over messaging gateways. A session's tokens land on the day it started. Hermes records the provider and base URL each session and request was billed through, so the tab counts those Nous Portal billed, and those from before Hermes kept the route (a session with none goes where its first request did); a server you run counts under Local models, and any other provider, Hermes' `custom` gateways included, nowhere. Hermes has no subscription, so the tab shows local stats only. Without any `state.db` the tab stays hidden; a database that can't be read shows "Hermes unavailable" with the file and error on hover, while the other profiles still count.

### Devin

Devin's quota comes from the cache the Devin CLI writes each time it starts, `$XDG_CACHE_HOME/devin/cli/user_status.*.bin` (`DEVIN_CACHE_DIR`): the GetUserStatus answer it fetched, the same numbers its `/usage` command shows. The collector never makes a request of its own. Of the caches fetched since `credentials.toml` was last written, the newest wins, so a sign-in to another account never shows the last one's quota; until the CLI runs again after a sign-in, the panel says so. A cache more than fifteen minutes old still shows, marked stale with its age, and a window that reset since reads zero. The daily and weekly windows show unless the plan hides them, and a credit plan's prompt, flow and flex credits show as meters that reset when the plan period ends.

Local stats come from the CLI's `$XDG_DATA_HOME/devin/cli/sessions.db` (`DEVIN_DATA_DIR`), read-only: tokens by model from each assistant message's metrics, prompts and sessions from `prompt_history`. Builds that kept `cli_sessions.db` or `sessions.db` straight under `$XDG_DATA_HOME/devin` are read only when the CLI's own database is absent; they keep one lifetime total per session, which lands on its last active day. pi, omp, and opencode sessions on the `devin` provider count too.

### Mistral Vibe

Vibe saves sessions under `~/.vibe/logs/session` (moved by `VIBE_HOME`, or by `session_logging.save_dir` in Vibe's `config.toml`). Current Vibe runs every session on its Unified Harness, which keeps each one under `unified/<session id>/`: the running token totals are in the public state of the generation `CURRENT` names, with its journal folded in, and the session's `meta.json` names the model's alias, resolved against `config.toml`'s models and providers over Vibe's built-in default. Older releases wrote a `session_*` folder per session whose `meta.json` holds the running totals and the whole config it ran with, and those still count. Vibe drives other providers too, a local llama.cpp server out of the box, so a session only counts when the model it resolved to is served by Mistral's API: a provider with Vibe's `mistral` backend or a mistral.ai host. A session on a self-hosted `api_base` counts under Local models, and one on another provider's host or a gateway nowhere; a Unified Harness session's provider comes from the current `config.toml`, so it decides for earlier sessions too, while an older folder keeps the config it ran with. Totals are booked on the day a session started, a subagent's on the session that spawned it, and prompts are the user messages Vibe didn't inject itself (in a fork, not the history it copied). pi, omp, and opencode sessions on the `mistral` provider count here too. The plan is the one Vibe last cached from Mistral's whoami answer in `whoami_cache.json`, named as Vibe names it. Mistral publishes no usage limits, so the section shows local stats only.

### Qwen Code

Qwen Code writes each session to `projects/<project>/chats/<session>.jsonl` under `~/.qwen` (`QWEN_HOME`), or under `QWEN_RUNTIME_DIR` or the `advanced.runtimeOutputDir` setting when either moves it. Every billed API response is a telemetry line there with the model and the provider's token counts, the same lines Qwen Code's own usage statistics are rebuilt from, read by the same rules: the prompt count includes its cached part, and thinking is added to output only where the provider counts it apart. Typed prompts come from the user lines, and a branched session's repeated lines count once. A reply counts here when Alibaba billed it: Qwen Code records only its auth type, so its model's `baseUrl` in `settings.json`'s `modelProviders` says where it went, else the base URL Qwen Code resolves from the environment (`OPENAI_BASE_URL`, or `ANTHROPIC_BASE_URL` for its Anthropic auth type, read from `QWEN_HOME/.env`, `~/.qwen/.env` or `~/.env` and `settings.json`'s `env`, a project's own `.env` and the `--openai-base-url` flag being out of reach), Alibaba's hosts (`*.aliyuncs.com`, `*.alibabacloud.com`, `qwen.ai`) and a Qwen OAuth reply being Qwen's. A reply on a server you run counts under Local models; one on Anthropic's, Gemini's or Vertex AI's API, another provider's host or a gateway counts nowhere, and so does an OpenAI-compatible reply with no base URL in reach, which Qwen Code sends to OpenAI's API by default: an `OPENAI_BASE_URL` exported only from a shell profile is out of reach, so set it in one of those files for its replies to count. Each prompt goes with the next request sent for it, answered or not, else with the model `settings.json` selects (`security.auth.selectedType` and `model.name`), so a prompt a server you run refused counts under Local models too. The current settings and `.env` files decide for every earlier reply too.

pi, omp, and opencode turns that Alibaba's Qwen plans bill count here too, on exact provider ids: the Model Studio Coding Plan as `alibaba-coding-plan` (opencode and omp) and `alibaba-coding-plan-cn` (opencode's mainland-China one), the Token Plan as `alibaba-token-plan` (opencode and omp), `alibaba-token-plan-cn` (opencode), or `qwen-token-plan`, `qwen-token-plan-cn`, and `qwen-token-plan-individual` (pi), and omp's Qwen OAuth sign-in as `qwen-portal`. Alibaba's pay-as-you-go `alibaba` and `alibaba-cn` keys carry no plan and stay out. Claude Code sent to Model Studio's Anthropic-compatible endpoint (an Alibaba host in `ANTHROPIC_BASE_URL`) counts here as well, by the [Claude Code](#claude-code) rule.

There is no meter. Alibaba shows a Coding Plan's 5-hour, weekly, and monthly request quotas only on its console page and documents no API to read them, and Qwen Code reads none of its own, so nothing waits on a credential and the tab shows sessions and tokens alone.

### OpenCode

One record covers the OpenCode subscription, Zen and Go together: usage on the `opencode` and `opencode-go` providers. opencode sessions on an Anthropic or OpenAI provider stay in the `claude` and `codex` records, so nothing counts twice. Both of opencode's message stores are read (`message` and V2's `session_message`, deduplicated by message id, leaving out the copies a fork makes), from the database `OPENCODE_DB` names when set.

The Go meters read `OPENCODE_API_KEY` or `OPENCODE_GO_API_KEY` first, then the keys opencode keeps in its database and `auth.json`, then pi's (under `PI_CODING_AGENT_DIR` when set), then omp's, and last the OpenCode Console session, which asks Console's own endpoint with its workspace id. A refused credential hands over to the next one, and when every one is refused the record asks for a new sign-in. A rate-limited window reads as full. A key without a Go plan (Zen pay-as-you-go) is no trouble: the panel shows local token usage alone, and that key isn't asked again for an hour. Without any key, local usage shows the same way.

### Z.ai

Z.ai limits need a key that carries a GLM Coding Plan. A pay-as-you-go key reports "no coding plan", which is no trouble: the panel shows local stats alone, and that key is asked again only hourly, a failed recheck staying quiet. The key comes from `~/.config/omarchy/agents/zai.json`, then `ZAI_API_KEY` / `ZHIPU_API_KEY` in the environment, then pi/omp's `.env`, then the key pi or omp saved in `auth.json`. Set `platform` to `"zhipu"` in the config for the China (`open.bigmodel.cn`) host. Local stats count pi, omp, and opencode sessions on Z.ai's and Zhipu's providers (`zai`, `zhipu`, `zai-coding-cn`, `zhipu-coding-plan`, `zhipuai`, `zai-coding-plan`, `zhipuai-coding-plan`), and Claude Code turns sent to `api.z.ai` or `open.bigmodel.cn`, or answered by a `glm-*` model with no `ANTHROPIC_BASE_URL`, by the [Claude Code](#claude-code) rule, and MiniMax Code replies on a custom provider (its Z.AI preset) at those hosts.

### Ollama Cloud

Ollama Cloud reads `OLLAMA_API_KEY` first, then `apiKey` in `~/.config/omarchy/agents/ollama.json`, then the key pi or omp signed in with in `~/.pi/agent/auth.json` (or under `PI_CODING_AGENT_DIR`) or `~/.omp/agent/auth.json`. Each key keeps its own last good limits and plan.

Ollama's balance endpoint (`/api/balance`) reports a legacy plan's session and weekly windows as the percent remaining with their reset times, and a current plan's included credits as a balance against the monthly allowance, shown as an Included credits meter that resets when the period ends. Credits bought on top of the plan (`purchased.balance_usd`, the unexpired ones left) show as a balance of what remains; the answer says nothing of how much was bought, so it raises no low-balance alarm. The limits cover the whole account — every model the key can reach — while the local stats count pi, omp, and opencode sessions on the `ollama-cloud` provider, and cloud-tagged models (`glm-4.6:cloud`, `gpt-oss:120b-cloud`) reached through the local daemon's `ollama` provider, which run on Ollama's servers too, from Codex's `--oss` rollouts as well (with the prompts typed in them, and any model on a Codex provider named `ollama-cloud`), and Claude Code turns sent to `ollama.com` or answered by a cloud-tagged model, by the [Claude Code](#claude-code) rule. To count only the Claude models Ollama Cloud serves, set a model prefix in `~/.config/omarchy/agents/ollama.json`:

```json
{
  "modelPrefix": "claude",
  "apiKey": ""
}
```

`modelPrefix` restricts the local stats to models whose name starts with the prefix (empty means every model); `apiKey` is a key of its own, used when `OLLAMA_API_KEY` is unset.

### MiniMax

MiniMax reads `MINIMAX_API_KEY` first, then the API key or OAuth session saved by MiniMax's own `mmx` CLI if you use it, then the key opencode, pi, or omp stores when MiniMax is signed in there. A key is only ever read from MiniMax's own provider ids, never a look-alike such as a custom gateway. The host follows where the key came from: `mmx`'s own key uses the host `mmx` itself asks (its `base_url`, then its OAuth resource URL, then its region, which `MINIMAX_REGION` overrides), an opencode, pi, or omp key on a `minimax-cn` provider uses the China host, and anything else uses the global `https://api.minimax.io`; `MINIMAX_BASE_URL` overrides them all. The quota request never follows a redirect, so the key stays with MiniMax's host. The windows are the `general` quota's (or the first non-media model's), skipping any model mmx would call not in plan; a window MiniMax marks exhausted reads as full whatever percentage it still carries, and an unlimited one shows no meter. Local stats count MiniMax Code's own sessions under `MINIMAX_DATA_DIR`, `MAVIS_DATA_DIR`, or `~/.minimax` (user messages as prompts, assistant replies as tokens), only replies on MiniMax's own routes (`minimax` and `minimax_api`) and the prompts they answered; a reply on one of MiniMax Code's custom providers (`custom_provider:<name>`, its Z.AI and OpenRouter presets included) is billed by whoever runs that provider's `options.baseURL` in `config.yaml`, so it counts here at MiniMax's own host, under Z.ai, Ollama Cloud, DeepSeek, Kimi or OpenRouter at theirs, under Local models on this machine or the LAN, and nowhere for a gateway that can't be placed or a provider gone from the config (the current config decides for every earlier reply too). pi, omp, and opencode sessions on a MiniMax provider count too. Without a key the panel still shows that local usage and waits for one to show the limits.

### OpenRouter

OpenRouter reads `OPENROUTER_API_KEY` first, then the key opencode stores in `~/.local/share/opencode/auth.json`, then the key pi (`~/.pi/agent/auth.json`, honoring `PI_CODING_AGENT_DIR`) or omp (`~/.omp/agent/auth.json`) saved when OpenRouter is signed in there, then `apiKey` in `~/.config/omarchy/agents/openrouter.json`. Without any key, the local pi, omp, and opencode usage on the OpenRouter provider still shows, and the panel waits for a key to show the balance and meter. A management key in `OPENROUTER_MANAGEMENT_KEY` (or `managementKey` in that file, from `openrouter.ai/settings/management-keys`) switches the token history from the local scan to the account-global `/activity` API; on its own it also reads the balance, with no key-limit meter. OpenRouter documents `/credits` as management-key only, so an inference key it answers with 403 shows its key-limit meter without a balance and is no sign-in to redo; with a management key as well, that key reads the balance instead.

The collector reads the prepaid ledger from `GET /api/v1/credits` (`remaining = total_credits - total_usage`) and reports it as a live, non-estimated balance. OpenRouter documents that endpoint as management-key only, so it is asked once per refresh, with the management key when there is one; an inference key alone asks until OpenRouter refuses it that way, which shows no balance rather than a refused key, and then isn't asked again for a day. A key with a credit limit additionally gets a draining key-limit meter from `GET /api/v1/key`, labeled with how often the limit starts over. Each key keeps its own last good meter and balance.

Token history comes in two tiers, selected automatically by key type:

```json
{
  "apiKey": "",
  "managementKey": ""
}
```

Without a management key, tokens come from the local opencode database (`providerID == "openrouter"`, read-only), from pi/omp sessions whose assistant messages ran on the `openrouter` provider (and Kimchi's harness sessions run with `--provider openrouter`), from DeepSeek Harness attempts on its pi-ai `openrouter` route, from MiniMax Code replies on a custom provider at `openrouter.ai`, and from Claude Code turns while `ANTHROPIC_BASE_URL` points at `openrouter.ai`, by the [Claude Code](#claude-code) rule. With `OPENROUTER_MANAGEMENT_KEY` (or `managementKey` in `~/.config/omarchy/agents/openrouter.json`), the last 30 days come from `GET /api/v1/activity` instead: account-global per-day/per-model tokens that cover every machine and client. That record carries `"scope": "account"` and `hasPromptStats: false`, like Fireworks, so synced aggregation merges it by widest value instead of summing it.

### DeepSeek

DeepSeek reads `DEEPSEEK_API_KEY` first, then the key pi stores in `~/.pi/agent/auth.json` (under `PI_CODING_AGENT_DIR` when set), then omp's `~/.omp/agent/auth.json`, never a `!command` or `$VAR` entry, then the key opencode stores in its own `auth.json` when DeepSeek is signed in there, and last the key DeepSeek Harness keeps in `$DSH_HOME/.credentials.yaml` (or the `.env` beside it; `$DSH_HOME` defaults to `~/.dsh`). Each key keeps its own last balance. DeepSeek answers one balance per currency (CNY or USD), and the panel shows the one holding credit, or the first when none does. When DeepSeek says the balance no longer covers API calls (`is_available` false), or it is spent, the status reads Out of credits in the urgent color. Local usage also counts dsh's own session logs under `$DSH_HOME/sessions` on its DeepSeek routes (`deepseek-official`, `deepseek-account`, and its pi-ai adapter's `deepseek` route), leaving out the history a forked session inherits, and Claude Code turns sent to `api.deepseek.com` or answered by a `deepseek-*` model, by the [Claude Code](#claude-code) rule. dsh's other pi-ai routes are billed by that provider: its `openrouter` route counts under OpenRouter, and a hand-declared gateway counts nowhere. DeepSeek says what is left but never what was bought, so the balance shows the remaining credit without a meter.

### Fireworks

Fireworks reads `FIREWORKS_API_KEY` and `FIREWORKS_ACCOUNT_ID` first, then `~/.fireworks/auth.ini` (which `firectl set-api-key` creates), then the key pi stores in `~/.pi/agent/auth.json` when Fireworks is signed in there (honoring `PI_CODING_AGENT_DIR`, and pi's literal and `$ENV_VAR` key forms), and finally the key opencode stores in `~/.local/share/opencode/auth.json`.

Everything comes from the key alone, with nothing to configure. The plan is the account's rate-limit tier (Tier 2, say). The section shows what the account spent in each of the last 30 days, scaled to the busiest, from `usageCosts:query` grouped by day (UTC days, the only kind it offers), with their total. When the tier caps monthly spend, the row is this month's spend instead, from the `monthly-spend-usd` quota Fireworks keeps for every account, as a meter against that cap, alarming from 90%; an uncapped account carries the quota's 9999999 placeholder, and a key refused the quota shows the 30 days uncapped. Fireworks bills pay-as-you-go by default, and the prepaid ledger behind `:getBalance` refuses every console-issued API key, so there is no balance to show. `FIREWORKS_ACCOUNT_ID` only matters when one API key can access several accounts.

Each API key keeps its account's last good usage rows and spend; another key or account never shows them. Usage is re-read at most every 20 seconds (15 minutes on the panel's near-limit refresh). A rejected key reads as an expired sign-in; with no key anywhere the tab stays hidden. Its stats come from the account's billing API, so they already include this machine's pi and opencode use, and no local scan adds them again.

### Synthetic

Synthetic reads `SYNTHETIC_API_KEY` first, then the key pi stores in `~/.pi/agent/auth.json` (honoring `PI_CODING_AGENT_DIR` and `$ENV_VAR` keys), then omp's `~/.omp/agent/auth.json`, then opencode's `auth.json`. The collector asks the documented `GET https://api.synthetic.new/v2/quotas`, which doesn't count against the quotas. The rolling five-hour request limit and the weekly credits regenerate a little at a time, so they show how much is used with no reset time; hourly search and free tool calls reset when Synthetic says they renew. An account without the credit system shows the documented subscription request bucket instead. Local stats count pi and omp sessions and opencode messages on the `synthetic` provider, and through `ScanRouted()` the Claude Code, MiniMax Code and Codex usage sent to Synthetic's API at `api.synthetic.new` (its Anthropic-compatible `/anthropic` and OpenAI-compatible `/openai/v1`, as its guides set them up), plus Claude Code replies by an `hf:` or `syn:` model with no `ANTHROPIC_BASE_URL` override.

### Factory Droid

Droid reads `FACTORY_API_KEY` first, otherwise the CLI's AES-256-GCM encrypted login in `~/.factory/auth.v2.keyring`, using the `Factory CLI` / `auth-encryption-key` entry in the Secret Service keyring through `secret-tool`. The CLI's file-key fallback (`auth.v2.file` with the base64 key in `auth.v2.key`) is also read. Credentials are read-only: the collector never refreshes tokens or changes Droid's stores. A lapsed access token pauses limits until `droid` next runs, keeping the last numbers stale.

Limits come from `GET https://api.factory.ai/api/billing/limits`, using the bearer credential and the stored login's active organization. `FACTORY_API_BASE_URL` may override the base over HTTPS or loopback HTTP. When both Standard and Core pools are present, their 5-hour, weekly, and monthly windows render as separate grouped sections (`Standard` and `Core`) with aligned meters and independent reset clocks; when only one pool is present, its windows show ungrouped. A funded Extra Usage balance shows its remaining dollars when extra usage is enabled. Missing windows are skipped, and not-started or elapsed windows show zero with no reset. Plans without standard limits are healthy. Each API base, user, and active organization, or API key, keeps its own last good limits, plan, and balance.

The plan comes from `GET /api/app/auth/me`: the billing plan's name first, then `factoryTier`. If the account answer is unavailable, the collector reads `~/.factory/org-managed-settings.cache.json` (`factoryTier`), using Factory's own names: `team` is Pro, `team_annual` Pro Annual, `pro_plus` Plus, `max` Max, `ultra` Ultra, and `teams` Teams. Other or unreadable values show no plan label. Without a plan, balance, or limits, local history only feeds the panel summary. An unused machine prints an empty record.

Local stats read `~/.factory/sessions/<encoded-project>/<session-id>.jsonl` transcripts and their sibling `<session-id>.settings.json` files, recursively including archives. No home override or token-to-dollar conversion is used.

The settings' `tokenUsage` is the session's own input, output, cache-read, and cache-creation totals. Cache counts are separate from input; thinking tokens are already part of output. `inclusiveTokenUsage`, `childInclusiveTokenUsageBySessionId`, and `lastCallTokenUsage` are never summed. Sessions spawned by `callingSessionId` contribute their own tokens but no typed prompts, and count under their root session. Forks (`parent`) remain separate sessions with their own counters, while replayed prompts count once by message ID. Moved or archived copies of one session ID count once.

Prompts are visible user text from `cli_tui`, `desktop`, or `web`, plus older user text with no source. Hidden messages, tool results, agent or orchestrator senders, compaction copies, and unknown injected sources are excluded. Prompts retain their actual local dates. Droid stores no per-message usage, so all own token totals are attributed to the session's last dated message, falling back to its start timestamp when present, or lifetime-only when no date is known. Daily token totals and active-day counts are therefore approximate and can move when a session resumes. There are no fabricated per-call figures. A session with exactly one observed assistant model gets that model's bucket; mixed, missing, or unsafe model history goes to `Droid (unallocated)`, never the latest settings pin.

The summary counts unallocated tokens toward usage totals, but does not name them as a model. It skips the most-used-model phrase when assigning those tokens to another model could tie or overtake the known leader.

Only aggregate display statistics are cached, with the normal 20-second scan reuse, 900 seconds for `--limits-only`, and no reuse for `--force`. Missing, unreadable, malformed, or partially written sources prevent that scan from being cached; diagnostics contain no transcript text or project paths.

### Local models

The `local` record counts work that ran on hardware you own: Codex rollouts, pi and omp sessions, and opencode messages whose provider is a well-known local runtime (Ollama, LM Studio, llama.cpp, vLLM, ...), a provider named in `~/.config/omarchy/agents/local.json`, or a Codex `model_providers` entry whose `base_url` is on a loopback, private, link-local or LAN address:

```json
{ "providers": ["homelab", "my-gateway"] }
```

A Codex rollout records its provider's id but not the URL it reached, so the collector remembers each `model_providers` endpoint it has seen in `/etc/codex/config.toml`, `config.toml` or a profile's `<name>.config.toml` (in `~/.local/state/omarchy/agents/local-codex-providers.json`), and a provider's history stays local after it leaves the config. Every provider collector reads the same map, so an entry at a provider's API counts there instead, after it leaves the config too. A provider only ever given with `codex -c model_providers...` or in a project's `.codex/config.toml` is never seen there, so name it in `local.json`.

It is the exact complement of the provider collectors: a provider id another collector counts is never counted here, whatever `local.json` says (that collector counts it, once), but for a Codex `model_providers` entry, whose `base_url` decides whatever its id, so one under a claimed id on your own hardware (a self-hosted Kimchi gateway's `kimchi codex` setup) counts here; and the Codex collector keeps every rollout on the built-in `openai` provider, but for the models of one that a self-hosted `openai_base_url` served (see [Codex](#codex)). Two providers are claimed only for some models, and only those rows are left out: Ollama's cloud models (a `:cloud` or `-cloud` tag) run on Ollama's servers even through the local daemon, so they count under Ollama Cloud instead, and opencode's Antigravity plugin records a `google` provider with `antigravity-` models, which the Antigravity collector counts. A Codex rollout's prompts are the ones typed, and a subagent's or guardian's thread starts no session, read as the Codex collector reads them. Claude Code counts here while `ANTHROPIC_BASE_URL` is self-hosted (Ollama's `http://localhost:11434`, a LAN box), for every model but a Claude one, which a local gateway forwards on to Anthropic, and a cloud-tagged one, by the [Claude Code](#claude-code) rule; so do MiniMax Code replies on a custom provider whose `baseURL` is self-hosted, and, by the same rule, Kimi Code, Qwen Code, Hermes and Mistral Vibe requests whose recorded base URL is self-hosted, read by each one's own collector. There are no limits or balance.

## Interactions

- Bar icon: left = panel, right = launch agent, middle = refresh. It turns
  urgent when any account new sessions use is at 90% of one of its rows, or
  a prepaid balance is down to its last 10%. A model-scoped allowance drawn
  as a tick on a row (Antigravity's Claude/GPT Weekly) never lights it.
- Panel: the arrows (or `h`/`j`/`k`/`l`) walk a cursor over everything that
  does something, row by row: the hero's button, each line's star, a local
  model's update, share, and play or pause, sparkles (or make icons once
  opened), desktop app, and terminal button, a local model's error link,
  and the starter tiles, or the agents to add.
  Up and Down land on a line's terminal button, so Down then Enter starts the
  next one. Ctrl+Up/Down (or Ctrl+`k`/`j`) moves the line the cursor is in up
  or down the page; dragging a line by its mark does the same, lighting the
  line it will land on. The order is kept by line in
  `~/.local/state/omarchy/agents/order.json`. Hovering moves the same cursor.
  Enter acts on it, or refreshes when nothing is lit; `1`–`9` jump to that
  line, `r` refreshes, Tab moves to the neighboring bar panel, Esc closes.
- Accounts: while an agent with several accounts has its active one within
  15 points of its alert threshold (80% at the default), the limits refresh
  every three minutes.
- IPC: `omarchy-shell omarchy.agents <open|close|toggle|refresh>`.

## Settings

Settings live in the widget's entry in `~/.config/omarchy/shell.json`. The
top-level keys can be set with
`omarchy bar set omarchy.agents <key> <value>`:

| Key | Default | What it does |
|---|---|---|
| `refreshIntervalSec` | `900` | How often the usage records regenerate |
| `syncMode` | `"Off"` | `"On"` writes this machine's snapshot and merges the others |
| `syncDir` | `""` | A folder synced by Syncthing, Dropbox, rsync, … |
| `syncFileName` | `<hostname>.json` | This machine's snapshot file |
| `syncDeviceId` | hostname | Stable device name inside the snapshot |

Numbers need `--json`, or they land in `shell.json` as strings:

```bash
omarchy bar set omarchy.agents refreshIntervalSec 300 --json
omarchy bar set omarchy.agents syncDir '~/Sync/agent-usage'
```

Per-agent enablement is nested, and `set` writes its key literally rather
than walking a dotted path — so pass the whole `providers` object as JSON (or
edit `shell.json` directly):

```bash
omarchy bar set omarchy.agents providers '{
  "claude": { "enabled": true },
  "codex": { "enabled": false },
  "fireworks": { "enabled": true },
  "kimchi": { "enabled": true }
}' --json
```

`enabled` defaults to `true` for every discovered agent; set it to `false` to
hide a subscription that is installed. Disabled agents are also skipped when
the records regenerate.

With `syncMode` on, every `*.json` snapshot in `syncDir` is merged, so today,
the last 7 days, and the all-time totals cover every machine you code on —
active days are unioned by date rather than summed. Rate limits stay
per-account and are never merged. A record may declare `"scope": "account"`
when its stats are account-global rather than machine-local (Fireworks'
billing API); those merge by taking the widest value instead of summing, so
the same account synced from two machines is not counted twice.

One caveat on "all-time": the Codex collector only reads native session files
touched in the last 30 days, and Fireworks requests the last 30 days from its
billing API, so their totals and day counts cover that window. Claude's and
Muse's cover every session still on disk.
