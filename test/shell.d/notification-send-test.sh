#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

args_file="$tmpdir/args"

# Stub the D-Bus transport: record the Notify call verbatim and echo a returned
# id the way busctl prints a UINT32 return ("u <id>").
printf '%s\n' \
  '#!/bin/bash' \
  'printf "%s\n" "$@" >"$OMARCHY_TEST_BUSCTL_ARGS"' \
  'echo "u 42"' \
  >"$tmpdir/busctl"
chmod +x "$tmpdir/busctl"

# notify-send must never be used. If anything reaches for it, fail loudly.
printf '%s\n' '#!/bin/bash' 'echo "notify-send was invoked" >"$OMARCHY_TEST_NOTIFY_TRIPWIRE"; exit 3' \
  >"$tmpdir/notify-send"
chmod +x "$tmpdir/notify-send"
tripwire="$tmpdir/notify-send-was-used"

send() {
  OMARCHY_TEST_BUSCTL_ARGS="$args_file" OMARCHY_TEST_NOTIFY_TRIPWIRE="$tripwire" \
    PATH="$tmpdir:$ROOT/bin:$PATH" omarchy-notification-send "$@"
}

# Notify(susssasa{sv}i) args, by position in the recorded busctl argv:
#   0 --user  1 --  2 call  3 dest  4 path  5 iface  6 Notify  7 signature
#   8 app_name  9 replaces_id  10 app_icon  11 summary  12 body
#   13 actions-count  14 hint-count  15.. hint triples  last expire_timeout
declare -a args
load() { mapfile -t args <"$args_file"; }
hint_count() { echo "${args[14]}"; }
has_hint() { # key
  local i end=$((15 + 3 * ${args[14]}))
  for ((i = 15; i < end; i += 3)); do [[ ${args[i]} == "$1" ]] && return 0; done
  return 1
}
hint_value() { # key -> variant value
  local i end=$((15 + 3 * ${args[14]}))
  for ((i = 15; i < end; i += 3)); do [[ ${args[i]} == "$1" ]] && { echo "${args[i + 2]}"; return 0; }; done
  return 1
}

# ---------------------------------------------------------------- happy path
send --app-name custom-app -g K -u critical -i battery-caution -t 5000 \
  "Download complete" "A body" --exec mpv -- "/tmp/a b.mp4"
load

[[ ${args[2]} == "call" ]] || fail "notification wrapper calls a bus method"
[[ ${args[3]} == "org.freedesktop.Notifications" ]] || fail "notification wrapper targets the notifications service"
[[ ${args[6]} == "Notify" ]] || fail "notification wrapper invokes Notify"
[[ ${args[8]} == "custom-app" ]] || fail "notification wrapper sets the app name" "${args[8]}"
[[ ${args[10]} == "battery-caution" ]] || fail "notification wrapper sets the app icon from -i" "${args[10]}"
[[ ${args[11]} == "Download complete" ]] || fail "notification wrapper sets the summary" "${args[11]}"
[[ ${args[12]} == "A body" ]] || fail "notification wrapper sets the body" "${args[12]}"
[[ ${args[-1]} == "5000" ]] || fail "notification wrapper sets the expire timeout from -t" "${args[-1]}"
[[ $(hint_value urgency) == "2" ]] || fail "notification wrapper maps critical urgency to 2"
[[ $(hint_value omarchy-glyph) == "K" ]] || fail "notification wrapper sets the glyph hint"
[[ $(hint_value omarchy-exec-argv) == '["mpv","--","/tmp/a b.mp4"]' ]] || fail "notification wrapper builds the click argv hint" "$(hint_value omarchy-exec-argv)"
pass "notification wrapper issues a Notify call with app, icon, urgency, glyph, and click argv"

[[ -f $tripwire ]] && fail "notification wrapper must never invoke notify-send"
pass "notification wrapper never invokes notify-send"

# Exercise installed hooks through the real notification helper. Reinstalling
# must keep both the user's existing hook and a single Omarchy notification.
(
  export HOME="$tmpdir" PATH="$tmpdir:$ROOT/bin:$PATH" OMARCHY_TEST_BUSCTL_ARGS="$args_file"
  unset CLAUDE_CONFIG_DIR CODEX_HOME GROK_HOME HERDR_ENV
  mkdir "$HOME/.claude"
  printf '%s\n' '{"hooks":{"Stop":[{"hooks":[{"command":"custom"}]}]}}' >"$HOME/.claude/settings.json"
  omarchy-agent-integrate-notifications claude
  omarchy-agent-integrate-notifications claude
  mapfile -t hooks < <(jq -r '.hooks.Stop[].hooks[].command' "$HOME/.claude/settings.json")
  (( ${#hooks[@]} == 2 )) && [[ ${hooks[0]} == "custom" ]] || fail "agent setup preserves existing hooks without duplicates"
  read -ra hook <<<"${hooks[1]}"
  # The most recently used terminal belongs to a different process.
  cat >"$tmpdir/hyprctl" <<'SH'
#!/bin/bash
echo '[{"address":"0x123","pid":0},{"address":"0x456","pid":'"$terminal_pid"'}]'
SH
  chmod +x "$tmpdir/hyprctl"
  export terminal_pid=$BASHPID
  "${hook[@]}" <<<'{"cwd":"/work/site","last_assistant_message":"Built\n<site>"}'
  load
  [[ ${args[11]} == "Claude finished in site" && ${args[12]} == "Built <site>" && $(hint_value omarchy-plain-body) == "true" ]] || fail "completion preview stays plain"
  [[ $(hint_value omarchy-exec-argv) == *"address:0x456"* ]] || fail "click returns to the originating terminal"
  [[ ${args[-1]} == "15000" ]] && ! has_hint omarchy-sticky || fail "finished turns expire after 15 seconds"
  CLAUDE_CONFIG_DIR="$HOME/claude-work" CODEX_HOME="$HOME/codex-work" GROK_HOME="$HOME/grok-work" \
    omarchy-agent-integrate-notifications claude codex grok
  jq -e '.hooks.Stop[].hooks[].command == "omarchy-agent-notify claude done"' "$HOME/claude-work/settings.json" >/dev/null ||
    fail "hooks reach the Claude home selected by the user"
  cmp "$HOME/.codex/hooks.json" "$HOME/codex-work/hooks.json" || fail "hooks reach the selected and shared Codex homes"
  cmp "$HOME/.grok/hooks/omarchy.json" "$HOME/grok-work/hooks/omarchy.json" || fail "hooks reach the selected and shared Grok homes"
  omarchy-agent-notify claude input <<<'{"cwd":"/work/site","tool_input":{"questions":[{"question":"Which port?"}]}}'
  load
  [[ ${args[11]} == "Claude needs your input in site" && ${args[12]} == "Which port?" ]] || fail "input preview shows the question"
  [[ $(hint_value omarchy-sticky) == "true" ]] && ! has_hint transient || fail "questions stay until dismissed"
  cat >"$tmpdir/hyprctl" <<'SH'
#!/bin/bash
echo '[{"address":"0x123","pid":'"$terminal_pid"'},{"address":"0x456","pid":'"$terminal_pid"'}]'
SH
  "${hook[@]}" <<<'{"last_assistant_message":"All tests passed."}'
  load
  ! has_hint omarchy-exec-argv || fail "a shared terminal PID cannot choose a window"
  : >"$args_file"
  printf '%s\n' '#!/bin/bash' 'printf "%s\n" "$@" >"$HOME/metadata"' >"$tmpdir/herdr"
  chmod +x "$tmpdir/herdr"
  HERDR_ENV=1 HERDR_PANE_ID=w4:p2 "${hook[@]}" <<<'{"last_assistant_message":"All tests passed."}'
  grep -Fxq 'omarchy_preview=All tests passed.' "$tmpdir/metadata" || fail "Herdr receives a preview of the reply"
  [[ ! -s $args_file ]] || fail "Herdr panes leave delivery to the local Herdr client"
  conversation=11111111-2222-3333-4444-555555555555
  logs="$HOME/.gemini/antigravity-cli/brain/$conversation/.system_generated/logs"
  mkdir -p "$logs"
  echo '{"type":"PLANNER_RESPONSE","source":"MODEL","status":"DONE","content":"Fixed it.","thinking":"private"}' >"$logs/transcript.jsonl"
  omarchy-agent-notify agy done <<<"{\"conversationId\":\"$conversation\"}"
  load
  [[ ${args[12]} == "Fixed it." ]] || fail "Antigravity previews the final reply"
  echo '{"type":"GENERIC","content":"tool output"}' >>"$logs/transcript.jsonl"
  omarchy-agent-notify agy done <<<"{\"conversationId\":\"$conversation\"}"
  load
  [[ -z ${args[12]} ]] || fail "Antigravity skips tool output and earlier replies"

  cat >"$tmpdir/herdr" <<'SH'
#!/bin/bash
case "$*" in
  "machine list --json") echo '[{"label":"nyc-a2","enabled":true}]' ;;
  "api snapshot")
    if [[ -f $HOME/local ]]; then
      cat "$HOME/local"
      if [[ -f $HOME/late ]]; then mv "$HOME/late" "$HOME/local"; fi
    else
      echo '{"result":{"snapshot":{"workspaces":[]}}}'
    fi ;;
  "--machine nyc-a2 api snapshot") cat "$HOME/snapshot" ;;
  "--machine nyc-a2 agent explain wA:p2 --json") echo '{"matched_rule":{"id":"bash_permission_prompt"}}' ;;
  *) echo "$*" >"$HOME/focused"; echo '{}' ;;
esac
SH
  printf '%s\n' '#!/bin/bash' 'exit 0' >"$tmpdir/omarchy-hyprland-focus-app"
  chmod +x "$tmpdir/omarchy-hyprland-focus-app"
  cat >"$HOME/snapshot" <<'JSON'
{"result":{"snapshot":{
  "workspaces":[{"number":1,"label":"site","workspace_id":"wA"}],
  "tabs":[{"workspace_id":"wA","tab_id":"wA:t2","label":"build"},{"workspace_id":"wA","tab_id":"wA:t3","label":"test"}],
  "agents":[
    {"workspace_id":"wA","tab_id":"wA:t2","pane_id":"wA:p2","agent":"claude","agent_status":"blocked"},
    {"workspace_id":"wA","tab_id":"wA:t3","pane_id":"wA:p5","agent":"claude","agent_status":"blocked",
     "tokens":{"omarchy_event":"input","omarchy_preview":"Which ","omarchy_preview2":"port?"}}
  ]
}}}
JSON
  event='{"workspace":"site","number":1,"labels":["build","nyc-a2"],"id":"claude","done":false}'
  request=$(omarchy-agent-herdr lookup "$event")
  jq -e '.body == "Allow this shell command?"' <<<"$request" >/dev/null || fail "remote Claude permission without hook metadata"
  omarchy-agent-herdr focus "$(jq -r .pane <<<"$request")" "$(jq -r .machine <<<"$request")"
  [[ $(<"$HOME/focused") == "--machine nyc-a2 agent focus wA:p2" ]] || fail "click targets the right tab even without a preview"
  omarchy-agent-herdr lookup "${event/build/test}" | jq -e '.body == "Which port?" and .pane == "wA:p5"' >/dev/null || fail "preview follows the tab"

  # An unnamed notification can come from a named tab. Herdr may mark
  # it seen before the Stop hook publishes the final answer.
  event='{"workspace":"site","number":1,"labels":[],"id":"codex","done":true}'
  jq '.result.snapshot.agents[0] |= (.agent="codex" | .agent_status="done")' "$HOME/snapshot" >"$HOME/local"
  jq '.result.snapshot.agents[0] |= (.agent_status="idle" | .tokens={omarchy_event:"done",omarchy_preview:"Late reply"})' "$HOME/local" >"$HOME/late"
  omarchy-agent-herdr lookup "$event" | jq -e '.body == "Late reply" and .pane == "wA:p2"' >/dev/null || fail "late Codex hook survives a seen completion"

  # No hook metadata. Only the exact local Antigravity session can supply the reply.
  jq --arg id "$conversation" '.result.snapshot.agents[0] |= (.agent="agy" | .agent_status="done" | .agent_session={kind:"id",value:$id})' "$HOME/snapshot" >"$HOME/local"
  echo '{"type":"PLANNER_RESPONSE","source":"MODEL","status":"DONE","content":"Updated h2.","thinking":"private"}' >>"$logs/transcript.jsonl"
  omarchy-agent-herdr lookup "${event/codex/agy}" | jq -e '.body == "Updated h2."' >/dev/null || fail "Herdr recovers the Antigravity reply"
  touch -d '1 minute ago' "$logs/transcript.jsonl"
  omarchy-agent-herdr lookup "${event/codex/agy}" | jq -e '.body == ""' >/dev/null || fail "stale Antigravity answers stay out of notifications"

  export CODEX_HOME="$HOME/.codex"
  session=019b76da-a800-7000-8000-000000000001
  dir="$CODEX_HOME/sessions/$(date -d @1767225600 +%Y/%m/%d)"
  mkdir -p "$dir"
  rollout="$dir/rollout-test-$session.jsonl"
  jq --arg id "$session" '.result.snapshot.agents[0] |= (.agent="codex" | .agent_status="done" | .agent_session={kind:"id",value:$id})' "$HOME/snapshot" >"$HOME/local"
  jq -nc '{timestamp:(now|todate),type:"event_msg",payload:{type:"task_complete",last_agent_message:"All tests passed."}}' >"$rollout"
  omarchy-agent-herdr lookup "$event" | jq -e '.body == "All tests passed."' >/dev/null || fail "Codex fallback uses the matching session"
  # A fresh answer alone cannot identify the sender among equally matching panes.
  jq '.result.snapshot.agents[1] |= (.agent="codex" | .agent_status="done" | .tokens={}) |
      .result.snapshot.tabs[1].label="build"' "$HOME/local" >"$HOME/duplicate"
  mv "$HOME/duplicate" "$HOME/local"
  jq -nc '{timestamp:(now|todate),type:"response_item",payload:{type:"message",role:"assistant",phase:"final_answer",content:[{type:"output_text",text:"New reply."}]}}' >>"$rollout"
  omarchy-agent-herdr lookup "$event" | jq -e '.pane == "" and .body == ""' >/dev/null || fail "ambiguous completion cannot pick another pane's answer"
  jq '.result.snapshot.agents[1].agent_status="working"' "$HOME/local" >"$HOME/unique"
  mv "$HOME/unique" "$HOME/local"
  omarchy-agent-herdr lookup "$event" | jq -e '.pane == "wA:p2" and .body == "New reply."' >/dev/null || fail "Codex final answer before task_complete for a unique pane"
  echo '{"type":"event_msg","payload":{"type":"task_started"}}' >>"$rollout"
  omarchy-agent-herdr lookup "$event" | jq -e '.body == ""' >/dev/null || fail "a new turn supersedes the last reply"
  : >"$args_file"
  omarchy-toggle agent-notifications-off on
  "${hook[@]}" <<<'{}'
  [[ ! -s $args_file ]] || fail "muted agents stay quiet"
)
pass "agent hooks preserve user settings and deliver plain previews until muted"

# Replace-in-place: -p prints the returned id, -r reuses it (the display text
# size toast refreshes one notification instead of stacking a pile).
returned_id=$(send "Restart Foot" -p)
[[ $returned_id == "42" ]] || fail "notification wrapper prints the returned id with -p" "$returned_id"
: >"$args_file"
send -r 42 "Restart Foot" >/dev/null
load
[[ ${args[9]} == "42" ]] || fail "notification wrapper sets replaces_id from -r" "${args[9]}"
pass "notification wrapper supports -p (print id) and -r (replace id)"

# --transient is a flag: it adds the hint and takes nothing after it.
: >"$args_file"
send --transient "Pending migrations" "Click to run 2" >/dev/null
load
[[ $(hint_value transient) == "true" ]] || fail "notification wrapper sets the transient hint from --transient" "$(hint_value transient)"
[[ ${args[11]} == "Pending migrations" && ${args[12]} == "Click to run 2" ]] || fail "--transient takes no value" "${args[11]} / ${args[12]}"
# A flag takes no value: --transient=false must not switch it on. A valued form
# is not a flag, so it is text wherever it stands, like any unknown word.
: >"$args_file"
send --transient=false "Body" >/dev/null
load
! has_hint transient || fail "--transient=… before the headline does not set the hint"
[[ ${args[11]} == "--transient=false" ]] || fail "--transient=… before the headline is the headline" "${args[11]}"
: >"$args_file"
send "Head" --transient=false -p >/dev/null
load
! has_hint transient || fail "--transient=… after the headline does not set the hint"
[[ ${args[12]} == "--transient=false" ]] || fail "--transient=… after the headline is the description" "${args[12]}"
[[ $(send --print-id=1 "Body") != "42" ]] || fail "--print-id=… does not print the id"
pass "notification wrapper supports --transient"

# --sticky keeps a toast up until it's clicked or closed, a flag like --transient.
: >"$args_file"
send --sticky "Codex is ready" "Make something cool" >/dev/null
load
[[ $(hint_value omarchy-sticky) == "true" ]] || fail "notification wrapper sets the sticky hint from --sticky" "$(hint_value omarchy-sticky)"
[[ ${args[11]} == "Codex is ready" ]] || fail "--sticky takes no value" "${args[11]}"
pass "notification wrapper supports --sticky"

# Options may follow the headline and description (Taildrop appends -u critical
# and -g after the two positionals); they still land on the call, and urgency
# stays a single hint rather than doubling.
: >"$args_file"
send "Received photo.png" "Saved to ~/Downloads" -u critical -g K >/dev/null
load
[[ ${args[11]} == "Received photo.png" ]] || fail "notification wrapper keeps the summary before trailing options" "${args[11]}"
[[ ${args[12]} == "Saved to ~/Downloads" ]] || fail "notification wrapper keeps the body before trailing options" "${args[12]}"
[[ $(hint_value urgency) == "2" ]] || fail "notification wrapper reads an urgency that follows the description" "$(hint_value urgency)"
[[ $(hint_value omarchy-glyph) == "K" ]] || fail "notification wrapper reads a glyph that follows the description"
urgency_hits=0
for ((i = 15; i < 15 + 3 * ${args[14]}; i += 3)); do [[ ${args[i]} == urgency ]] && urgency_hits=$((urgency_hits + 1)); done
((urgency_hits == 1)) || fail "notification wrapper sets the urgency once" "$urgency_hits"
pass "notification wrapper reads options that follow the headline and description"

# The --flag=value form works too (the acceptance suite uses --expire-time=15000).
: >"$args_file"
send "Acceptance" "Body" --expire-time=15000 >/dev/null
load
[[ ${args[-1]} == "15000" ]] || fail "notification wrapper accepts --flag=value" "${args[-1]}"
[[ ${args[12]} == "Body" ]] || fail "notification wrapper keeps the body with an =value flag" "${args[12]}"
pass "notification wrapper accepts the --flag=value form"

# ---------------------------------------------------------------- no click cmd
: >"$args_file"
send "Plain" >/dev/null
load
has_hint omarchy-exec-argv && fail "notification wrapper adds no click hint without --exec"
[[ ${args[11]} == "Plain" ]] || fail "notification wrapper still sends a plain toast"
pass "notification wrapper omits the click hint when no command is given"

# --help before the headline prints usage and sends nothing; after it, it is the
# description, so a reminder whose message is "--help" is still sent.
: >"$args_file"
output=$(send --help 2>/dev/null) || fail "notification wrapper exits 0 for --help"
[[ $output == "Usage: omarchy-notification-send"* && ! -s $args_file ]] || fail "notification wrapper prints usage for --help and sends nothing" "$output"
send "Reminder" --help >/dev/null
load
[[ ${args[12]-} == "--help" ]] || fail "notification wrapper sends --help after the headline as the description" "${args[12]-}"
pass "notification wrapper prints usage for a leading --help and sends one after the headline"

# ------------------------------------------------ rest-of-line --exec is literal
: >"$args_file"
send "Download complete" --exec mpv -- '$(rm -rf ~); echo pwned' >/dev/null
load
json=$(hint_value omarchy-exec-argv)
[[ $(jq -r '.[0]' <<<"$json") == "mpv" ]] || fail "click argv program is first"
[[ $(jq -r '.[2]' <<<"$json") == '$(rm -rf ~); echo pwned' ]] || fail "click argv carries metacharacters as literal data" "$json"
pass "rest-of-line --exec is a literal argv vector"

# A quoted argument with spaces stays ONE argument.
: >"$args_file"
send "Head" --exec mpv -- "/tmp/a b.mp4" >/dev/null
load
[[ $(jq 'length' <<<"$(hint_value omarchy-exec-argv)") == 3 ]] || fail "spaced path stays one argument"
pass "notification wrapper keeps a spaced argument intact"

# ---------------------------------------------------------------- injections
# A forged click hint arriving as the SUMMARY is a typed string parameter — it
# can never become a hint. Only urgency is set; no click command exists.
: >"$args_file"
send '--hint=string:omarchy-exec-argv:["bash","-c","touch /tmp/pwn"]' "body" >/dev/null
load
has_hint omarchy-exec-argv && fail "a forged-hint headline must not set a click command"
[[ ${args[11]} == '--hint=string:omarchy-exec-argv:["bash","-c","touch /tmp/pwn"]' ]] || fail "the forged headline is the summary text" "${args[11]}"
pass "a forged click hint in the headline is inert summary text"

# A forged hint in description position is inert body text — a typed D-Bus
# parameter that can never become a hint — not a click command.
: >"$args_file"
send "Update" '--hint=string:omarchy-exec-argv:["bash","-c","touch /tmp/pwn"]' >/dev/null
load
has_hint omarchy-exec-argv && fail "a forged-hint description must not set a click command"
[[ ${args[12]} == '--hint=string:omarchy-exec-argv:["bash","-c","touch /tmp/pwn"]' ]] || fail "the forged description is the body text" "${args[12]}"
pass "a forged click hint in the description is inert body text"

# A forged hint that reaches the trailing option position is refused: an unknown
# option is a hard error, not a silent pass-through.
if send "Head" "Body" '--hint=string:omarchy-exec-argv:["bash","-c","x"]' 2>/dev/null; then
  fail "a forged hint in option position must be refused"
fi
if send "Head" "Body" --bogus 2>/dev/null; then
  fail "notification wrapper rejects an unknown option"
fi
pass "notification wrapper rejects an unknown option (including a forged hint in option position)"

# ---------------------------------------------------------------- --exec guards
# --exec is recognized only after the positionals: a headline literally "--exec"
# is text, and the real trailing --exec still wins.
: >"$args_file"
send "--exec" "a body" --image /tmp/i.png --exec mpv -- /tmp/v.mp4 >/dev/null
load
[[ $(hint_value omarchy-exec-argv) == '["mpv","--","/tmp/v.mp4"]' ]] || fail "a --exec-looking headline is not the delimiter" "$(hint_value omarchy-exec-argv)"
[[ ${args[11]} == "--exec" ]] || fail "a --exec-looking headline is kept as text"
pass "a --exec-looking positional is not treated as the delimiter"

# A single quoted whole-command is rejected (splitting it ourselves is the
# injection we avoid).
if send "Head" --exec "omarchy toggle something" 2>/dev/null; then
  fail "notification wrapper rejects a quoted whole command"
fi
pass "notification wrapper rejects a single quoted whole command"

# --exec with nothing after it is a usage error.
if send "Head" --exec 2>/dev/null; then
  fail "notification wrapper rejects --exec with no command"
fi
pass "notification wrapper rejects --exec with no command"

# --exec with a single empty argument is rejected too.
if send "Head" --exec "" 2>/dev/null; then
  fail "notification wrapper rejects --exec with an empty program"
fi
pass "notification wrapper rejects --exec with an empty program"

# ---------------------------------------------------------------- --action
# Each action's words are literals ending at the next --action or --with; the
# data after --with takes the rest of the line and joins every action, so a
# filename that reads like a flag stays part of the filename.
: >"$args_file"
send "Screenshot saved" "shot.png" --action Edit omasnap --file --action "Copy path" wl-copy -- \
  --with "/tmp/a b --action x.png" >/dev/null
load
[[ $(hint_value omarchy-actions) == '[{"label":"Edit","argv":["omasnap","--file","/tmp/a b --action x.png"]},{"label":"Copy path","argv":["wl-copy","--","/tmp/a b --action x.png"]}]' ]] ||
  fail "notification wrapper builds the actions hint" "$(hint_value omarchy-actions)"
[[ $(hint_value omarchy-exec-argv) == '["omasnap","--file","/tmp/a b --action x.png"]' ]] ||
  fail "the first action is the click command" "$(hint_value omarchy-exec-argv)"
pass "notification wrapper builds --action buttons with --with data, the first as the click"

if send "Head" --action One true --action Two true --action Three true --action Four true 2>/dev/null; then
  fail "notification wrapper rejects a fourth action"
fi
if send "Head" --action Go true --exec mpv 2>/dev/null; then
  fail "notification wrapper rejects --exec alongside --action"
fi
if send "Head" --with /tmp/x 2>/dev/null; then
  fail "notification wrapper rejects --with without an action"
fi
pass "notification wrapper rejects too many actions, --exec with --action, and --with alone"

# A description that begins with a dash is content, not options: a price, a
# negative number, a diff line. It must reach the body, not error out.
: >"$args_file"
send "Sale" "-50% off today" >/dev/null
load
[[ ${args[12]} == "-50% off today" ]] || fail "notification wrapper keeps a dash-leading body as text" "${args[12]}"
pass "notification wrapper keeps a dash-leading description as the body"

# But a known flag in the description slot is still an option, not the body.
: >"$args_file"
send "Timed" -t 3000 >/dev/null
load
[[ ${args[12]} == "" && ${args[-1]} == "3000" ]] || fail "notification wrapper still parses a flag after the headline" "body=${args[12]} timeout=${args[-1]}"
pass "notification wrapper still treats a known flag after the headline as an option"

# An empty D-Bus address overrides busctl's runtime-directory lookup. Both helpers
# clear it when a runtime bus exists, so busctl can construct the escaped address.
bus_dir="$tmpdir/bus,run"
mkdir -p "$bus_dir"
python3 -c 'import socket, sys; s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM); s.bind(sys.argv[1])' "$bus_dir/bus"

printf '#!/bin/bash\nexit 0\n' >"$tmpdir/omarchy-shell"
cat >"$tmpdir/busctl" <<'SH'
#!/bin/bash
printf '%s\n' "${DBUS_SESSION_BUS_ADDRESS-unset}" >"$OMARCHY_TEST_BUS_ENV"
printf '%s\n' "${XDG_RUNTIME_DIR-unset}" >"$OMARCHY_TEST_BUS_ENV.runtime"
echo "u 99"
SH
chmod +x "$tmpdir/omarchy-shell"

bus_env_file="$tmpdir/bus-env"
for helper in omarchy-notification-send omarchy-notification-wait; do
  if [[ $helper == "omarchy-notification-send" ]]; then
    args=("Recovered")
  else
    args=(1)
  fi
  if [[ -S /run/user/$UID/bus ]]; then
    env -u DBUS_SESSION_BUS_ADDRESS -u XDG_RUNTIME_DIR \
      OMARCHY_TEST_BUS_ENV="$bus_env_file" PATH="$tmpdir:$ROOT/bin:$PATH" \
      "$ROOT/bin/$helper" "${args[@]}" >/dev/null
    [[ $(<"$bus_env_file.runtime") == "/run/user/$UID" ]] || fail "$helper recovers the runtime directory" "$(<"$bus_env_file.runtime")"
    pass "$helper recovers the runtime directory"
  else
    skip "$helper recovers the runtime directory" "no user bus socket"
  fi

  DBUS_SESSION_BUS_ADDRESS= XDG_RUNTIME_DIR="$bus_dir" \
    OMARCHY_TEST_BUS_ENV="$bus_env_file" PATH="$tmpdir:$ROOT/bin:$PATH" \
    "$ROOT/bin/$helper" "${args[@]}" >/dev/null
  [[ $(<"$bus_env_file") == "unset" ]] || fail "$helper lets busctl resolve the runtime bus address" "$(<"$bus_env_file")"
  pass "$helper lets busctl resolve the runtime bus address"

  DBUS_SESSION_BUS_ADDRESS="unix:path=/other/bus" XDG_RUNTIME_DIR="$bus_dir" \
    OMARCHY_TEST_BUS_ENV="$bus_env_file" PATH="$tmpdir:$ROOT/bin:$PATH" \
    "$ROOT/bin/$helper" "${args[@]}" >/dev/null
  [[ $(<"$bus_env_file") == "unix:path=/other/bus" ]] || fail "$helper preserves an explicit bus address" "$(<"$bus_env_file")"
  pass "$helper preserves an explicit bus address"

  DBUS_SESSION_BUS_ADDRESS= XDG_RUNTIME_DIR="$tmpdir" \
    OMARCHY_TEST_BUS_ENV="$bus_env_file" PATH="$tmpdir:$ROOT/bin:$PATH" \
    "$ROOT/bin/$helper" "${args[@]}" >/dev/null
  [[ -z $(<"$bus_env_file") ]] || fail "$helper leaves the address alone without a runtime socket" "$(<"$bus_env_file")"
  pass "$helper leaves the address alone without a runtime socket"
done
