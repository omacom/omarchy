#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin"

cat >"$tmp_dir/bin/omarchy-pkg-drop" <<'SCRIPT'
#!/bin/bash
printf 'drop:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-pkg-drop"

# omarchy-remove-ai-claude quits the running app before deleting its state;
# a real pkill here would take the developer's own Claude with it.
cat >"$tmp_dir/bin/pkill" <<'SCRIPT'
#!/bin/bash
printf 'pkill:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
chmod +x "$tmp_dir/bin/pkill"

# omarchy-remove-ai-perplexity asks through gum whether the user's data goes
# too. The stub answers "no" unless a test says otherwise and logs the call: a
# real gum would hang the run, and one that answered "yes" on its own would be
# the data loss the default-no exists to prevent. It logs to its own file
# because the OpenClaw section below greps TEST_LOG to prove gum was never
# reached, and the pty runs here call it on purpose.
cat >"$tmp_dir/bin/gum" <<'SCRIPT'
#!/bin/bash
printf 'gum:%s\n' "$*" >>"$TEST_GUM_LOG"
exit "${TEST_GUM_STATUS:-1}"
SCRIPT
chmod +x "$tmp_dir/bin/gum"

export TEST_GUM_LOG="$tmp_dir/gum-log"
touch "$TEST_GUM_LOG"

export TEST_LOG="$tmp_dir/log"
export PATH="$tmp_dir/bin:$PATH"

fresh_home() {
  rm -rf "$tmp_dir/home"
  mkdir -p "$tmp_dir/home"
  export HOME="$tmp_dir/home"
}

# The Codex CLI ships in its own package and resolves its runtime out of
# ~/.cache/codex-runtimes, so removing the desktop app must not take it.
fresh_home
mkdir -p "$HOME/.config/Codex" "$HOME/.cache/Codex" "$HOME/.cache/codex-runtimes/codex-primary-runtime" "$HOME/.codex"
"$ROOT/bin/omarchy-remove-ai-chatgpt" >/dev/null

[[ ! -e $HOME/.config/Codex ]] || fail "ChatGPT removal deletes the desktop app's config"
pass "ChatGPT removal deletes the desktop app's config"

[[ -d $HOME/.cache/codex-runtimes/codex-primary-runtime ]] || fail "ChatGPT removal keeps the Codex CLI's runtime cache"
pass "ChatGPT removal keeps the Codex CLI's runtime cache"

[[ -d $HOME/.codex ]] || fail "ChatGPT removal keeps the Codex CLI's config"
pass "ChatGPT removal keeps the Codex CLI's config"

# The Claude Code CLI ships in its own package and keeps its state in
# ~/.claude, ~/.claude.json, and ~/.cache/claude-cli-nodejs, so removing the
# desktop app must not take it.
fresh_home
mkdir -p "$HOME/.config/Claude" "$HOME/.cache/Claude" "$HOME/.cache/claude-cli-nodejs" "$HOME/.claude"
touch "$HOME/.claude.json"
"$ROOT/bin/omarchy-remove-ai-claude" >/dev/null

for gone in .config/Claude .cache/Claude; do
  [[ ! -e $HOME/$gone ]] || fail "Claude removal deletes the desktop app's config and caches" "$gone"
done
pass "Claude removal deletes the desktop app's config and caches"

for kept in .claude .claude.json .cache/claude-cli-nodejs; do
  [[ -e $HOME/$kept ]] || fail "Claude removal keeps the Claude Code CLI's state" "$kept"
done
pass "Claude removal keeps the Claude Code CLI's state"

grep -qx 'pkill:-x claude-desktop' "$TEST_LOG" || fail "Claude removal quits the running app before deleting its state"
pass "Claude removal quits the running app before deleting its state"

# LM Studio's models follow a relocatable home, named only by the pointer file.
fresh_home
mkdir -p "$tmp_dir/relocated-models/models"
printf '%s' "$tmp_dir/relocated-models" >"$HOME/.lmstudio-home-pointer"
mkdir -p "$HOME/.config/LM Studio"
"$ROOT/bin/omarchy-remove-ai-lm-studio" >/dev/null

[[ ! -e $tmp_dir/relocated-models ]] || fail "LM Studio removal follows a relocated home pointer"
pass "LM Studio removal follows a relocated home pointer"

[[ ! -e "$HOME/.config/LM Studio" ]] || fail "LM Studio removal deletes its config"
pass "LM Studio removal deletes its config"

# A pointer that resolves to the home directory itself would take everything.
fresh_home
printf '%s' "$HOME" >"$HOME/.lmstudio-home-pointer"
mkdir -p "$HOME/Documents"
"$ROOT/bin/omarchy-remove-ai-lm-studio" >/dev/null

[[ -d $HOME/Documents ]] || fail "LM Studio removal refuses a pointer aimed at the home directory"
pass "LM Studio removal refuses a pointer aimed at the home directory"

# The manager may load its units from a different config root than the remover.
cat >"$tmp_dir/bin/systemctl" <<'SCRIPT'
#!/bin/bash
case "$2" in
show)
  case "$3" in
  --property=FragmentPath) printf '%s\n' "${TEST_T3_UNIT:-}" ;;
  --property=ActiveState) printf '%s\n' "${TEST_T3_ACTIVE:-inactive}" ;;
  *) exit 2 ;;
  esac
  ;;
disable)
  [[ $* == "--user disable --now t3code.service" ]] || exit 2
  [[ -d $HOME/.t3/runtime && -f $TEST_T3_UNIT ]] || exit 2
  printf 'disabled\n' >>"$TEST_LOG"
  [[ ${TEST_T3_STOP_FAIL:-0} == 0 ]] || exit 1
  rm -f "${TEST_T3_UNIT%/*}/default.target.wants/t3code.service"
  ;;
daemon-reload|reset-failed) ;;
*) exit 2 ;;
esac
SCRIPT
chmod +x "$tmp_dir/bin/systemctl"

# T3 Code bootstraps the agents it drives; their state outlives it.
fresh_home
mkdir -p "$HOME/.config/t3code" "$HOME/.t3" "$HOME/.grok" "$HOME/.local/share/opencode" "$HOME/.npm"
touch "$HOME/.claude.json"
output=$("$ROOT/bin/omarchy-remove-ai-t3-code" 2>&1)

[[ ! -e $HOME/.t3 ]] || fail "T3 Code removal deletes its own data"
[[ $output != *"Note: "* ]] || fail "T3 Code removal omits the deregistration Note when there is no userdata" "$output"
pass "T3 Code removal deletes its own data"

for kept in .grok .claude.json .npm .local/share/opencode; do
  [[ -e $HOME/$kept ]] || fail "T3 Code removal keeps the agent state it bootstrapped" "$kept"
done
pass "T3 Code removal keeps the agent state it bootstrapped"

# The AppImage install leaves its app, launchers, icons, update cache and `t3` link.
fresh_home
: >"$TEST_LOG"
mkdir -p "$HOME/.local/share/t3code" "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/512x512/apps" \
  "$HOME/.cache/t3code-updater" "$HOME/.config/t3code-v2" "$HOME/.t3/bin" "$HOME/.local/bin"
touch "$HOME/.local/share/t3code/T3-Code.AppImage" "$HOME/.local/share/applications/t3code.desktop" \
  "$HOME/.local/share/applications/com.t3tools.T3Code.desktop" "$HOME/.local/share/icons/com.t3tools.T3Code.desktop.png" \
  "$HOME/.local/share/icons/hicolor/512x512/apps/t3code.png" "$HOME/.local/share/applications/other.desktop"
ln -s "$HOME/.t3/bin/t3" "$HOME/.local/bin/t3"
"$ROOT/bin/omarchy-remove-ai-t3-code" >/dev/null

for gone in .local/share/t3code .local/share/applications/t3code.desktop .local/share/applications/com.t3tools.T3Code.desktop \
  .local/share/icons/com.t3tools.T3Code.desktop.png .local/share/icons/hicolor/512x512/apps/t3code.png \
  .cache/t3code-updater .config/t3code-v2 .local/bin/t3; do
  [[ ! -e $HOME/$gone && ! -L $HOME/$gone ]] || fail "T3 Code removal deletes what its app install left" "$gone"
done
[[ -e $HOME/.local/share/applications/other.desktop ]] || fail "T3 Code removal keeps other launchers"
grep -qx 'drop:t3code-bin t3code-nightly-bin' "$TEST_LOG" || fail "T3 Code removal drops either package" "$(cat "$TEST_LOG")"
pass "T3 Code removal deletes the app, its launchers, icons, update cache and t3 link"

fresh_home
mkdir -p "$HOME/.local/bin"
echo "#!/bin/sh" >"$HOME/.local/bin/t3"
"$ROOT/bin/omarchy-remove-ai-t3-code" >/dev/null
[[ -f $HOME/.local/bin/t3 ]] || fail "T3 Code removal keeps a t3 the user put there"
pass "T3 Code removal keeps a t3 the user put there"

# T3 Code's own unit uses the versioned runtime that removal deletes.
unset XDG_CONFIG_HOME

seed_t3_service() {
  fresh_home
  : >"$TEST_LOG"
  export TEST_T3_UNIT="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/t3code.service"
  mkdir -p "${TEST_T3_UNIT%/*}/default.target.wants" "$HOME/.t3/"{bin,runtime,userdata}
  printf '[Unit]\nDescription=T3 Code server\n[Service]\nEnvironment=T3CODE_HOME=%s\nExecStart=%s/runtime/versions/0.1.14/t3 __service-launcher\n[Install]\nWantedBy=default.target\n' \
    "$1" "$1" >"$TEST_T3_UNIT"
  ln -s ../t3code.service "${TEST_T3_UNIT%/*}/default.target.wants/t3code.service"
}

seed_t3_service "$tmp_dir/home/.t3"
cat >"$HOME/.t3/bin/t3" <<'SCRIPT'
#!/bin/bash
[[ -d $HOME/.t3/userdata && -L ${TEST_T3_UNIT%/*}/default.target.wants/t3code.service ]] || exit 2
printf 't3:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
chmod +x "$HOME/.t3/bin/t3"
output=$("$ROOT/bin/omarchy-remove-ai-t3-code" 2>&1)
[[ ! -e $TEST_T3_UNIT && ! -L ${TEST_T3_UNIT%/*}/default.target.wants/t3code.service && ! -e $HOME/.t3 ]] ||
  fail "T3 Code removal takes its background service out of startup before deleting its runtime"
[[ $(cat "$TEST_LOG") == "$(printf 't3:connect unlink --base-dir %s/.t3\ndisabled\ndrop:t3code-bin t3code-nightly-bin' "$HOME")" ]] ||
  fail "T3 Code removal unlinks Connect while the service and runtime still exist"
[[ $output != *"Note: "* ]] ||
  fail "T3 Code removal omits the deregistration Note when Connect unlink succeeds" "$output"
pass "T3 Code removal unlinks Connect and removes the service before deleting the runtime"

seed_t3_service "$tmp_dir/home/.t3"
printf '#!/bin/bash\necho "unlink error" >&2\nexit 1\n' >"$HOME/.t3/bin/t3"
chmod +x "$HOME/.t3/bin/t3"
output=$("$ROOT/bin/omarchy-remove-ai-t3-code" 2>&1)
[[ ! -e $TEST_T3_UNIT && ! -L ${TEST_T3_UNIT%/*}/default.target.wants/t3code.service && ! -e $HOME/.t3 ]] ||
  fail "T3 Code removal still finishes when Connect unlink fails"
[[ $(tail -n 1 <<<"$output") == "Note: "*"deregister it from your T3 Connect account"* ]] ||
  fail "T3 Code removal ends with a Note when Connect unlink fails" "$output"
pass "T3 Code removal ends with a deregistration Note when Connect unlink fails"

export XDG_CONFIG_HOME="$tmp_dir/config home"
seed_t3_service "$tmp_dir/home/.t3"
output=$(XDG_CONFIG_HOME="$tmp_dir/remover config" "$ROOT/bin/omarchy-remove-ai-t3-code" 2>&1)
[[ ! -e $TEST_T3_UNIT && ! -L ${TEST_T3_UNIT%/*}/default.target.wants/t3code.service && ! -e $HOME/.t3 ]] ||
  fail "T3 Code removal follows the manager's unit file when the remover uses a different XDG config root"
[[ $(tail -n 1 <<<"$output") == "Note: "*"deregister it from your T3 Connect account"* ]] ||
  fail "T3 Code removal tells the user how to deregister if the CLI is missing" "$output"
unset XDG_CONFIG_HOME
pass "T3 Code removal follows the manager's unit file and works without a CLI"

seed_t3_service "$tmp_dir/home/.t3"
mv "$HOME/.t3" "$tmp_dir/linked-t3-home"
ln -s "$tmp_dir/linked-t3-home" "$HOME/.t3"
printf '#!/bin/bash\nprintf "linked-cli\\n" >>"$TEST_LOG"\n' >"$HOME/.t3/bin/t3"
chmod +x "$HOME/.t3/bin/t3"
output=$("$ROOT/bin/omarchy-remove-ai-t3-code" 2>&1)
[[ ! -e $TEST_T3_UNIT && ! -L $HOME/.t3 && -d $tmp_dir/linked-t3-home/runtime ]] ||
  fail "T3 Code removal stops a service using a symlinked home and keeps the link target"
[[ $(tail -n 1 <<<"$output") == "Note: "*"deregister it from your T3 Connect account"* ]] &&
  ! grep -qx 'linked-cli' "$TEST_LOG" ||
  fail "T3 Code removal tells the user how to deregister without running the CLI in the linked home" "$output"
pass "T3 Code removal stops a service using a symlinked home and keeps the link target"

seed_t3_service "$tmp_dir/home/.t3"
rm -f "$TEST_T3_UNIT"
TEST_T3_ACTIVE=active "$ROOT/bin/omarchy-remove-ai-t3-code" >/dev/null 2>&1 &&
  fail "T3 Code removal must stop if its active service has no unit file"
[[ -d $HOME/.t3/runtime && ! -s $TEST_LOG ]] ||
  fail "T3 Code removal preserves the runtime when it cannot inspect the active unit"
pass "T3 Code removal keeps the runtime when its active unit file is missing"

seed_t3_service "$tmp_dir/home/.t3"
TEST_T3_STOP_FAIL=1 "$ROOT/bin/omarchy-remove-ai-t3-code" >/dev/null 2>&1 &&
  fail "T3 Code removal must stop if it cannot stop the service"
[[ -f $TEST_T3_UNIT && -d $HOME/.t3/runtime ]] ||
  fail "T3 Code removal keeps the service and runtime when the stop fails"
pass "T3 Code removal keeps the runtime when it cannot stop the service"

seed_t3_service "$tmp_dir/home/another-t3"
mkdir -p "$HOME/another-t3/runtime"
"$ROOT/bin/omarchy-remove-ai-t3-code" >/dev/null 2>&1
[[ -f $TEST_T3_UNIT && -L ${TEST_T3_UNIT%/*}/default.target.wants/t3code.service && -d $HOME/another-t3/runtime ]] ||
  fail "T3 Code removal does not disable a service for another T3 home"
pass "T3 Code removal keeps an independent T3 home and service"

# Perplexity's other products (the CLI, Comet) share the perplexity-* prefix;
# the desktop app owns only its rpc-server runtime and Electron caches. The
# logins, vault, and flags are the user's and only go when a terminal said so.
seed_perplexity() {
  fresh_home
  mkdir -p "$HOME/.config/Perplexity" "$HOME/.cache/Perplexity" \
    "$HOME/.cache/perplexity-rpc-server" "$HOME/.local/share/perplexity-rpc-server" \
    "$HOME/.local/state/perplexity" "$HOME/.cache/perplexity-personal-computer-poc"
  touch "$HOME/.config/perplexity-flags.conf"
}

# </dev/null pins stdin off a terminal, so this run exercises the
# non-interactive path no matter where the suite itself is running.
seed_perplexity
"$ROOT/bin/omarchy-remove-ai-perplexity" </dev/null >/dev/null

for gone in .cache/Perplexity .cache/perplexity-rpc-server .local/share/perplexity-rpc-server; do
  [[ ! -e $HOME/$gone ]] || fail "Perplexity removal deletes the app's runtime and caches" "$gone"
done
pass "Perplexity removal deletes the app's runtime and caches"

for kept in .config/Perplexity .local/state/perplexity .config/perplexity-flags.conf .cache/perplexity-personal-computer-poc; do
  [[ -e $HOME/$kept ]] || fail "Perplexity removal keeps the user's data and other products' caches" "$kept"
done
pass "Perplexity removal keeps the user's data and other products' caches"

grep -qx 'drop:perplexity' "$TEST_LOG" || fail "Perplexity removal drops the perplexity package"
pass "Perplexity removal drops the perplexity package"

# Without a terminal there is nobody to ask, so gum must not even be reached:
# one that answered "yes" on its own would be a data loss.
! grep -q '^gum:' "$TEST_GUM_LOG" || fail "Perplexity removal keeps the user's data unasked when there is no terminal"
pass "Perplexity removal keeps the user's data unasked when there is no terminal"

# script(1) puts the remover on a pty, the only way -t 0 answers true in a
# test; the stubbed gum then supplies the answer.
seed_perplexity
script -qec "'$ROOT/bin/omarchy-remove-ai-perplexity'" /dev/null >/dev/null 2>&1

[[ -d $HOME/.config/Perplexity && -d $HOME/.local/state/perplexity && -f $HOME/.config/perplexity-flags.conf ]] ||
  fail "Perplexity removal keeps the user's data when the answer is no"
pass "Perplexity removal keeps the user's data when the answer is no"

# The stub answers "no" on its own, so only the logged arguments prove the
# real gum would not default to yes on a bare Enter.
grep -q '^gum:confirm --default=false ' "$TEST_GUM_LOG" ||
  fail "Perplexity removal asks with the destructive answer defaulted off"
pass "Perplexity removal asks with the destructive answer defaulted off"

# A partial install has no user data to measure; du failing must not abort
# the removal between the package and the prompt.
seed_perplexity
rm -rf "$HOME/.config/Perplexity" "$HOME/.local/state/perplexity"
script -qec "'$ROOT/bin/omarchy-remove-ai-perplexity'" /dev/null >/dev/null 2>&1 ||
  fail "Perplexity removal survives user-data directories that are already gone"
pass "Perplexity removal survives user-data directories that are already gone"

# gum draws its prompt on stderr; with stderr redirected the question would be
# invisible, so the remover must keep the data instead of blocking on it.
seed_perplexity
gum_calls_before=$(wc -l <"$TEST_GUM_LOG")
script -qec "'$ROOT/bin/omarchy-remove-ai-perplexity' 2>/dev/null" /dev/null >/dev/null 2>&1 ||
  fail "Perplexity removal completes when stderr is not a terminal"
[[ -d $HOME/.config/Perplexity ]] && (( $(wc -l <"$TEST_GUM_LOG") == gum_calls_before )) ||
  fail "Perplexity removal keeps the user's data unasked when stderr is not a terminal"
pass "Perplexity removal keeps the user's data unasked when stderr is not a terminal"

seed_perplexity
TEST_GUM_STATUS=0 script -qec "'$ROOT/bin/omarchy-remove-ai-perplexity'" /dev/null >/dev/null 2>&1

for gone in .config/Perplexity .local/state/perplexity .config/perplexity-flags.conf; do
  [[ ! -e $HOME/$gone ]] || fail "Perplexity removal deletes the user's data on an explicit yes" "$gone"
done
pass "Perplexity removal deletes the user's data on an explicit yes"

# Without HOME the rm -rf paths would degrade to /-rooted ones; -u makes that a
# refusal instead.
if env -u HOME "$ROOT/bin/omarchy-remove-ai-perplexity" </dev/null >/dev/null 2>&1; then
  fail "Perplexity removal refuses to run without HOME"
fi
pass "Perplexity removal refuses to run without HOME"

# ~/.grok belongs to the Grok CLI that omarchy-default-agent installs.
fresh_home
mkdir -p "$HOME/.config/Grok Bot" "$HOME/.grokbot" "$HOME/.grok"
"$ROOT/bin/omarchy-remove-ai-grok-bot" >/dev/null

[[ ! -e $HOME/.grokbot ]] || fail "Grok Bot removal deletes its own data"
pass "Grok Bot removal deletes its own data"

[[ -d $HOME/.grok ]] || fail "Grok Bot removal keeps the Grok CLI's state"
pass "Grok Bot removal keeps the Grok CLI's state"

# Every acceleration variant depends on the base package, so package presence is
# the test the remover can actually act on; the command alone is also provided by
# builds omarchy-pkg-drop will not touch.
ollama_row=$(grep '^  "remove.ai.cli.ollama":' "$ROOT/default/omarchy/omarchy-menu.jsonc")
[[ $ollama_row == *'"when":"omarchy-pkg-present ollama"'* ]] ||
  fail "Ollama removal is offered only where the package is installed" "$ollama_row"
pass "Ollama removal is offered only where the package is installed"

# OpenClaw's gateway unit and web app launcher are the app's own; the agent
# state in ~/.openclaw is the user's. systemctl and openclaw are stubbed so the
# sandbox never reaches the real user manager or a real gateway.
cat >"$tmp_dir/bin/systemctl" <<'SCRIPT'
#!/bin/bash
printf 'systemctl:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
chmod +x "$tmp_dir/bin/systemctl"

# Default openclaw stub: the packaged CLI predates `gateway uninstall`, so the
# remover has to fall back to its manual systemd path.
cat >"$tmp_dir/bin/openclaw" <<'SCRIPT'
#!/bin/bash
printf 'openclaw:%s\n' "$*" >>"$TEST_LOG"
exit 1
SCRIPT
chmod +x "$tmp_dir/bin/openclaw"

fresh_openclaw_home() {
  fresh_home
  mkdir -p "$HOME/.config/systemd/user/default.target.wants" "$HOME/.openclaw" \
    "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/256x256/apps" \
    "$HOME/.local/state/omarchy/openclaw-stopped"
  touch "$HOME/.config/systemd/user/openclaw-gateway.service" \
    "$HOME/.config/systemd/user/openclaw-gateway.service.bak" \
    "$HOME/.config/systemd/user/openclaw-gateway.service.reconcile-0f1e.bak" \
    "$HOME/.config/systemd/user/openclaw-gateway.service.reconcile-0f1e.receipt.bak" \
    "$HOME/.config/systemd/user/openclaw-node.service" \
    "$HOME/.openclaw/openclaw.json" \
    "$HOME/.local/share/applications/OpenClaw.desktop" \
    "$HOME/.local/share/icons/hicolor/256x256/apps/openclaw.png" \
    "$HOME/.local/state/omarchy/openclaw-stopped/gateway"
  ln -s ../openclaw-gateway.service \
    "$HOME/.config/systemd/user/default.target.wants/openclaw-gateway.service"
  ln -s ../openclaw-node.service \
    "$HOME/.config/systemd/user/default.target.wants/openclaw-node.service"
}

# gum would ask about ~/.openclaw; the tests never run on a terminal, so it
# must not even be reached. Logging it proves that.
cat >"$tmp_dir/bin/gum" <<'SCRIPT'
#!/bin/bash
printf 'gum:%s\n' "$*" >>"$TEST_LOG"
exit 0
SCRIPT
chmod +x "$tmp_dir/bin/gum"

fresh_openclaw_home
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null

for gone in .config/systemd/user/openclaw-gateway.service \
  .config/systemd/user/openclaw-gateway.service.bak \
  .config/systemd/user/openclaw-gateway.service.reconcile-0f1e.bak \
  .config/systemd/user/openclaw-gateway.service.reconcile-0f1e.receipt.bak \
  .config/systemd/user/default.target.wants/openclaw-gateway.service \
  .config/systemd/user/openclaw-node.service \
  .config/systemd/user/default.target.wants/openclaw-node.service \
  .local/share/applications/OpenClaw.desktop \
  .local/share/icons/hicolor/256x256/apps/openclaw.png \
  .local/state/omarchy/openclaw-stopped; do
  [[ ! -e $HOME/$gone && ! -L $HOME/$gone ]] || fail "OpenClaw removal deletes the service and launcher it installed" "$gone"
done
pass "OpenClaw removal deletes the service and launcher it installed"

grep -q '^systemctl:--user disable --now openclaw-gateway.service$' "$TEST_LOG" ||
  fail "OpenClaw removal stops the gateway service"
grep -q '^systemctl:--user disable --now openclaw-node.service$' "$TEST_LOG" ||
  fail "OpenClaw removal stops the gateway service" "node host service left running"
for unit in openclaw-gateway.service openclaw-node.service; do
  grep -q "^systemctl:--user reset-failed $unit\$" "$TEST_LOG" ||
    fail "OpenClaw removal stops the gateway service" "$unit left in systemd's failed list"
done
pass "OpenClaw removal stops the gateway service"

# Without a terminal there is nobody to ask, so the state stays and gum is
# never invoked (a gum that answered "yes" on its own would be a data loss).
[[ -f $HOME/.openclaw/openclaw.json ]] || fail "OpenClaw removal keeps the user's agent state"
! grep -q '^gum:' "$TEST_LOG" ||
  fail "OpenClaw removal keeps the user's agent state" "asked about ~/.openclaw without a terminal"
pass "OpenClaw removal keeps the user's agent state"

# The command on PATH goes; the OpenClaw it pointed at stays with the state,
# since only that copy is sure to open it. A link somewhere else is not Omarchy's.
fresh_openclaw_home
mkdir -p "$HOME/.openclaw/bin" "$HOME/.openclaw/tools/node-v24.19.0/lib" "$HOME/.local/bin"
printf '#!/usr/bin/env bash\n' >"$HOME/.openclaw/bin/openclaw"
ln -s "$HOME/.openclaw/bin/openclaw" "$HOME/.local/bin/openclaw"
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null
[[ ! -e $HOME/.local/bin/openclaw && ! -L $HOME/.local/bin/openclaw ]] || fail "OpenClaw removal takes openclaw off PATH"
[[ -f $HOME/.openclaw/bin/openclaw && -d $HOME/.openclaw/tools && -f $HOME/.openclaw/openclaw.json ]] ||
  fail "OpenClaw removal keeps the OpenClaw that can open the state"

fresh_openclaw_home
mkdir -p "$HOME/.local/bin"
ln -s /opt/openclaw/openclaw "$HOME/.local/bin/openclaw"
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null
[[ -L $HOME/.local/bin/openclaw ]] || fail "OpenClaw removal takes openclaw off PATH" "someone else's link went with it"
pass "OpenClaw removal takes openclaw off PATH and keeps the copy that can open the state"

# A CLI that knows `gateway uninstall` owns the teardown; the manual systemd
# fallback must not run.
cat >"$tmp_dir/bin/openclaw" <<'SCRIPT'
#!/bin/bash
printf 'openclaw:%s\n' "$*" >>"$TEST_LOG"
rm -f "$HOME/.config/systemd/user/openclaw-$1.service" \
  "$HOME/.config/systemd/user/default.target.wants/openclaw-$1.service"
SCRIPT
chmod +x "$tmp_dir/bin/openclaw"

: >"$TEST_LOG"
fresh_openclaw_home
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null

grep -q '^openclaw:gateway uninstall$' "$TEST_LOG" ||
  fail "OpenClaw removal prefers upstream's own gateway teardown"
grep -q '^openclaw:node uninstall$' "$TEST_LOG" ||
  fail "OpenClaw removal prefers upstream's own gateway teardown" "node host not handed to upstream"
! grep -q '^systemctl:--user disable' "$TEST_LOG" ||
  fail "OpenClaw removal prefers upstream's own gateway teardown" "manual disable ran too"
pass "OpenClaw removal prefers upstream's own gateway teardown"

# Without the unit file there is nothing of ours registered, so systemd stays untouched.
systemctl_calls_before=$(grep -c '^systemctl:' "$TEST_LOG" || true)
fresh_home
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null
systemctl_calls_after=$(grep -c '^systemctl:' "$TEST_LOG" || true)

[[ $systemctl_calls_before == "$systemctl_calls_after" ]] ||
  fail "OpenClaw removal leaves systemd alone when onboarding never ran"
pass "OpenClaw removal leaves systemd alone when onboarding never ran"

# A gateway that will not stop aborts the removal before the package drop:
# pacman would otherwise strand the live process on deleted code.
cat >"$tmp_dir/bin/openclaw" <<'SCRIPT'
#!/bin/bash
printf 'openclaw:%s\n' "$*" >>"$TEST_LOG"
exit 1
SCRIPT
chmod +x "$tmp_dir/bin/openclaw"
cat >"$tmp_dir/bin/systemctl" <<'SCRIPT'
#!/bin/bash
printf 'systemctl:%s\n' "$*" >>"$TEST_LOG"
[[ $2 == disable ]] && exit 1
[[ $2 == is-active ]] && exit 0
exit 0
SCRIPT
chmod +x "$tmp_dir/bin/systemctl"

drop_calls_before=$(grep -c '^drop:openclaw$' "$TEST_LOG" || true)
fresh_openclaw_home
rc=0
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null 2>&1 || rc=$?
drop_calls_after=$(grep -c '^drop:openclaw$' "$TEST_LOG" || true)

[[ $rc != 0 ]] || fail "OpenClaw removal aborts when the gateway cannot be stopped"
[[ -f $HOME/.config/systemd/user/openclaw-gateway.service ]] ||
  fail "OpenClaw removal aborts when the gateway cannot be stopped" "unit file deleted"
[[ $drop_calls_before == "$drop_calls_after" ]] ||
  fail "OpenClaw removal aborts when the gateway cannot be stopped" "package dropped anyway"
pass "OpenClaw removal aborts when the gateway cannot be stopped"

# An unreachable user manager is not a stopped gateway: every probe failing
# with no answer must still abort, not read as "confirmed inactive".
cat >"$tmp_dir/bin/systemctl" <<'SCRIPT'
#!/bin/bash
printf 'systemctl:%s\n' "$*" >>"$TEST_LOG"
echo "Failed to connect to user scope bus" >&2
exit 1
SCRIPT
chmod +x "$tmp_dir/bin/systemctl"

: >"$TEST_LOG"
fresh_openclaw_home
rc=0
"$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null 2>&1 || rc=$?

[[ $rc != 0 ]] || fail "OpenClaw removal aborts when systemd cannot be reached"
[[ -f $HOME/.config/systemd/user/openclaw-gateway.service ]] ||
  fail "OpenClaw removal aborts when systemd cannot be reached" "unit file deleted"
! grep -q '^drop:openclaw$' "$TEST_LOG" ||
  fail "OpenClaw removal aborts when systemd cannot be reached" "package dropped anyway"
pass "OpenClaw removal aborts when systemd cannot be reached"

# A removal that fails after taking a service down still drops that service's
# restart record, so nothing later tries to start a unit that is gone.
fresh_openclaw_home
cat >"$tmp_dir/bin/systemctl" <<'SCRIPT'
#!/bin/bash
printf 'systemctl:%s\n' "$*" >>"$TEST_LOG"
SCRIPT
chmod +x "$tmp_dir/bin/systemctl"
mv "$tmp_dir/bin/omarchy-pkg-drop" "$tmp_dir/omarchy-pkg-drop.real"
printf '#!/bin/bash\nexit 1\n' >"$tmp_dir/bin/omarchy-pkg-drop"
chmod +x "$tmp_dir/bin/omarchy-pkg-drop"
if "$ROOT/bin/omarchy-remove-ai-openclaw" >/dev/null 2>&1; then
  fail "OpenClaw removal fails when the package cannot be dropped"
fi
[[ ! -e $HOME/.local/state/omarchy/openclaw-stopped/gateway ]] ||
  fail "OpenClaw removal drops a service's restart record with the service, before anything else can fail"
mv "$tmp_dir/omarchy-pkg-drop.real" "$tmp_dir/bin/omarchy-pkg-drop"
pass "OpenClaw removal drops a service's restart record with the service, before anything else can fail"

# Antigravity CLI (agy) state and shared skills live under ~/.gemini, while
# the desktop app keeps its Electron state in ~/.config/Antigravity.
: >"$TEST_LOG"
fresh_home
mkdir -p "$HOME/.config/Antigravity" "$HOME/.cache/antigravity-updater" \
  "$HOME/.gemini/antigravity" "$HOME/.gemini/antigravity-cli" "$HOME/.gemini/config"
"$ROOT/bin/omarchy-remove-ai-antigravity" >/dev/null

for gone in .config/Antigravity .cache/antigravity-updater; do
  [[ ! -e $HOME/$gone ]] || fail "Antigravity removal deletes the desktop app's config and caches" "$gone"
done
pass "Antigravity removal deletes the desktop app's config and caches"

for kept in .gemini/antigravity .gemini/antigravity-cli .gemini/config; do
  [[ -d $HOME/$kept ]] || fail "Antigravity removal keeps ~/.gemini CLI and shared data" "$kept"
done
pass "Antigravity removal keeps ~/.gemini CLI and shared data"

grep -qx 'pkill:-x antigravity' "$TEST_LOG" || fail "Antigravity removal quits the running app before deleting its state"
pass "Antigravity removal quits the running app before deleting its state"

grep -qx 'drop:antigravity' "$TEST_LOG" || fail "Antigravity removal drops the antigravity package"
pass "Antigravity removal drops the antigravity package"
