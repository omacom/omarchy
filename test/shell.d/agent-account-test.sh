#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agents-core.sh"

require_command jq
require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
notifications="$test_tmp/notifications"
mkdir -p "$mock_bin" "$test_tmp/home/.claude" "$test_tmp/home/.codex"

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_NOTIFICATIONS"
SH

# Guard against any real package install during sign-in tests.
pkg_bin="$test_tmp/pkg-bin"
export OMARCHY_TEST_PKG_LOG="$test_tmp/pkg-log"
mkdir -p "$pkg_bin"
printf '#!/bin/bash\necho "pkexec $*" >>"$OMARCHY_TEST_PKG_LOG"\n' >"$pkg_bin/pkexec"
printf '#!/bin/bash\necho "pkg-add $*" >>"$OMARCHY_TEST_PKG_LOG"\n' >"$pkg_bin/omarchy-pkg-add"
printf '#!/bin/bash\nexit 1\n' >"$pkg_bin/omarchy-pkg-present"
printf '#!/bin/bash\nexit 0\n' >"$pkg_bin/omarchy-region-global"
printf '#!/bin/bash\n[[ $1 != -Si || -z ${OMARCHY_TEST_NOT_BUILT:-} ]]\n' >"$pkg_bin/pacman"
chmod +x "$pkg_bin"/*

# The CLIs report which home they were started in, and a login writes the
# identity a real one would into whichever home it was given.
cat >"$mock_bin/claude" <<'SH'
#!/bin/bash
if [[ ${1:-} == "auth" && ${2:-} == "login" ]]; then
  "${BROWSER:-omarchy-test-default-browser}" "https://claude.com/oauth/authorize"
  if [[ -n ${OMARCHY_TEST_LOGIN_HANGS:-} ]]; then
    echo $$ >"$OMARCHY_TEST_LOGIN_HANGS"
    exec sleep 30
  fi
  [[ -n ${OMARCHY_TEST_LOGIN_UUID:-} ]] || exit 1
  home=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
  account_file="$home/.claude.json"
  [[ -z ${CLAUDE_CONFIG_DIR:-} ]] && account_file="$HOME/.claude.json"
  printf '{"oauthAccount":{"accountUuid":"%s","emailAddress":"%s","organizationName":"Work"}}\n' \
    "$OMARCHY_TEST_LOGIN_UUID" "$OMARCHY_TEST_LOGIN_EMAIL" >"$account_file"
  printf '{"claudeAiOauth":{"refreshToken":"%s","rateLimitTier":"default_claude_max_5x","subscriptionType":"max"}}\n' "$OMARCHY_TEST_LOGIN_UUID-$$-$RANDOM" >"$home/.credentials.json"
  exit 0
fi
if [[ -n ${OMARCHY_TEST_SHOW_PATH:-} ]]; then
  echo "$PATH"
  exit 0
fi
echo "claude home=${CLAUDE_CONFIG_DIR:-default} args=$*"
SH

cat >"$mock_bin/codex" <<'SH'
#!/bin/bash
# A session started as the primary, naming no home.
if [[ ${1:-} == "--hold" ]]; then
  sleep 30 &
  trap 'kill $! 2>/dev/null || true' TERM EXIT
  wait $!
  exit 0
fi
if [[ ${1:-} == "login" ]]; then
  "${BROWSER:-omarchy-test-default-browser}" "https://auth.openai.com/oauth/authorize"
  claims=$(printf '{"email":"%s","https://api.openai.com/auth":{"chatgpt_plan_type":"pro"}}' "$OMARCHY_TEST_LOGIN_EMAIL" | base64 -w0 | tr '+/' '-_' | tr -d '=')
  printf '{"auth_mode":"chatgpt","tokens":{"account_id":"%s","id_token":"h.%s.s"}}\n' "$OMARCHY_TEST_LOGIN_UUID" "$claims" >"${CODEX_HOME:-$HOME/.codex}/auth.json"
  exit 0
fi
echo "codex home=${CODEX_HOME:-default} args=$*"
SH

# Grok keys its login by issuer and keeps the plan in the settings it caches,
# as a JSON string inside that file.
cat >"$mock_bin/grok" <<'SH'
#!/bin/bash
if [[ ${1:-} == "login" ]]; then
  "${BROWSER:-omarchy-test-default-browser}" "https://auth.x.ai/oauth/authorize"
  home=${GROK_HOME:-$HOME/.grok}
  mkdir -p "$home"
  printf '{"https://auth.x.ai::client":{"key":"t","user_id":"%s","email":"%s"}}\n' \
    "${OMARCHY_TEST_LOGIN_UUID:-u-grok}" "${OMARCHY_TEST_LOGIN_EMAIL:-me@example.com}" >"$home/auth.json"
  printf '{"payload":"{\\"settings\\":{\\"subscription_tier_display\\":\\"SuperGrok\\"}}"}\n' >"$home/settings_cache.json"
  exit 0
fi
echo "grok home=${GROK_HOME:-default} args=$*"
SH

cat >"$mock_bin/omarchy-test-default-browser" <<'SH'
#!/bin/bash
printf 'default %s\n' "$*" >>"$OMARCHY_TEST_BROWSER_LOG"
SH

cat >"$mock_bin/omarchy-agent-usage-update" <<'SH'
#!/bin/bash
SH

cat >"$mock_bin/omarchy-install-chromium-claude" <<'SH'
#!/bin/bash
echo "$(basename "$0") $*" >>"$OMARCHY_TEST_EXTENSION_LOG"
SH

cat >"$mock_bin/omarchy-default-agent" <<'SH'
#!/bin/bash
echo "${OMARCHY_TEST_DEFAULT_AGENT-claude}"
SH

# Removing a sign-in hides the agent through the running shell and signs out
# through the CLIs and the keyring, none of which a test may reach.
cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
echo "$*" >>"$OMARCHY_TEST_BAR_LOG"
SH
printf '#!/bin/bash\necho "$(basename "$0") $*" >>"$OMARCHY_TEST_LOGOUTS"\n' >"$mock_bin/cursor-agent"
cp "$mock_bin/cursor-agent" "$mock_bin/muse"
# The keyring holds an entry while its file exists, and can be made to refuse
# or to be unreachable, which it says on stderr as the real one does.
# The keyring holds an entry per username while its file exists, and can be
# made unreachable or to keep what it's told to clear, saying so as the real
# one does. Like the real one, it's out of reach with the session bus disabled.
cat >"$mock_bin/secret-tool" <<'SH'
#!/bin/bash
if [[ -e $OMARCHY_TEST_KEYRING.broken || ${DBUS_SESSION_BUS_ADDRESS:-} == "disabled:" ]]; then
  echo "secret-tool: Cannot autolaunch D-Bus without X11 \$DISPLAY" >&2
  exit 1
fi
cmd=$1
shift
user=""
while (( $# > 1 )); do
  [[ $1 == "username" ]] && user=$2
  shift
done
slot="$OMARCHY_TEST_KEYRING.${user:-default}"
# "<pass> <fail>" in .flaky lets that many lookups through, then fails that
# many more, then the keyring recovers.
if [[ $cmd == "lookup" && -s $OMARCHY_TEST_KEYRING.flaky ]]; then
  read -r pass left <"$OMARCHY_TEST_KEYRING.flaky"
  if (( pass > 0 )); then
    echo "$((pass - 1)) $left" >"$OMARCHY_TEST_KEYRING.flaky"
  elif (( left > 0 )); then
    echo "0 $((left - 1))" >"$OMARCHY_TEST_KEYRING.flaky"
    echo "secret-tool: Timeout was reached" >&2
    exit 1
  fi
fi
case $cmd in
lookup) [[ -e $slot ]] && cat "$slot" ;;
store) cat >"$slot" ;;
clear) [[ -e $OMARCHY_TEST_KEYRING.stuck ]] || rm -f "$slot" ;;
esac
SH

cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash
(( $# == 13 )) && [[ ${*:1:10} == "--user --json=short call org.freedesktop.secrets /org/freedesktop/secrets org.freedesktop.Secret.Service SearchItems a{ss} 2 service" ]] || exit 2
case "${11} ${12} ${13}" in
"cursor-credentials account cursor-user") entry=$OMARCHY_TEST_CURSOR_KEYRING ;;
*) exit 2 ;;
esac
if [[ -e $entry ]]; then
  printf '%s\n' '{"type":"aoao","data":[[],["/org/freedesktop/secrets/test"]]}'
else
  printf '%s\n' '{"type":"aoao","data":[[],[]]}'
fi
SH

# agy signs in to the keyring when it can reach one, else to a file in its
# HOME, opening its page through xdg-open as the real one does, and writes
# what agy 1.6 does: the account's email beside its token, no id_token.
cat >"$mock_bin/xdg-open" <<'SH'
#!/bin/bash
printf 'unexpected xdg-open %s\n' "$*" >>"$OMARCHY_TEST_BROWSER_LOG"
exit 1
SH

cat >"$mock_bin/agy" <<'SH'
#!/bin/bash
[[ $1 == "login" ]] || exit 0
# Real agy invokes xdg-open directly rather than $BROWSER.
[[ ${DBUS_SESSION_BUS_ADDRESS:-} == "disabled:" ]] && xdg-open "https://accounts.google.com/o/oauth2/auth"
[[ -n ${OMARCHY_TEST_LOGIN_UUID:-} ]] || exit 1
payload=$(printf '{"auth_method":"consumer","id_token_email":"%s","token":{"access_token":"at-%s","refresh_token":"rt-%s"}}' "${OMARCHY_TEST_LOGIN_EMAIL:-agy@example.com}" "$OMARCHY_TEST_LOGIN_UUID" "$OMARCHY_TEST_LOGIN_UUID")
# Like agy 1.6, it saves to a file of its own name, beside the older one.
if ! printf '%s' "$payload" | secret-tool store --label="Antigravity CLI OAuth" service gemini username antigravity 2>/dev/null; then
  mkdir -p "$HOME/.gemini/antigravity-cli"
  printf '%s' "$payload" >"$HOME/.gemini/antigravity-cli/antigravity-oauth-token-unified"
fi
SH

cat >"$mock_bin/omarchy-launch-browser" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_BROWSER_LOG"
printf '%s\n' "$HOME" >>"$OMARCHY_TEST_BROWSER_LOG.home"
SH

chmod +x "$mock_bin"/*

export HOME="$test_tmp/home"
export XDG_STATE_HOME="$test_tmp/state"
# No test reaches the running shell, whatever PATH it runs with.
export XDG_RUNTIME_DIR="$test_tmp/runtime"
mkdir -p "$XDG_RUNTIME_DIR"
export PATH="$pkg_bin:$mock_bin:$ROOT/cmd/omarchy-agents/build:$ROOT/bin:$PATH"
export OMARCHY_PATH="$ROOT"
export OMARCHY_TEST_NOTIFICATIONS="$notifications"
export OMARCHY_TEST_BROWSER_LOG="$test_tmp/browser"
export OMARCHY_TEST_EXTENSION_LOG="$test_tmp/extension"
export OMARCHY_TEST_BAR_LOG="$test_tmp/bar" OMARCHY_TEST_LOGOUTS="$test_tmp/logouts" OMARCHY_TEST_KEYRING="$test_tmp/keyring"
# A session started by an account launch pins its home through these, and
# a run from inside one (an agent working on Omarchy) must not inherit it.
unset CLAUDE_CONFIG_DIR CODEX_HOME GROK_HOME BROWSER
unset OMARCHY_AGENT_CLAUDE_HOME OMARCHY_AGENT_CODEX_HOME OMARCHY_AGENT_GROK_HOME

accounts="$XDG_STATE_HOME/omarchy/agents/accounts"

echo '{"oauthAccount":{"accountUuid":"u-main","emailAddress":"me@example.com","organizationName":"Me"},"mcpServers":{"docs":{"command":"docs-mcp"}}}' >"$HOME/.claude.json"
echo '{"claudeAiOauth":{"rateLimitTier":"default_claude_max_20x","subscriptionType":"max"}}' >"$HOME/.claude/.credentials.json"
echo '{"theme":"custom:omarchy"}' >"$HOME/.claude/settings.json"

# ---------------------------------------------------------------- single account

[[ -z $(omarchy-agent-account-home claude) ]] || fail "a machine with one account routes nowhere"
[[ ! -e $accounts/claude.json ]] || fail "reading the active home never creates a registry"
pass "a machine with one account launches exactly as before"

list=$(omarchy-agent-account-list claude --json)
[[ $(jq -c '.[0].accounts | map({id, label, plan, email, active, primary})' <<<"$list") == '[{"id":"main","label":"Main","plan":"Max 20x","email":"me@example.com","active":true,"primary":true}]' ]] ||
  fail "the existing login is listed as the primary account" "$list"
pass "the existing login is listed as the primary account"

# ------------------------------------------------------------------------- add

# A shared folder can be the person's own symlink that points nowhere yet, such
# as a dotfiles link whose target hasn't synced. Adding an account must leave it
# alone rather than fail on it.
ln -s "$test_tmp/dotfiles/claude-skills" "$HOME/.claude/skills"

OMARCHY_TEST_LOGIN_UUID=u-work OMARCHY_TEST_LOGIN_EMAIL=work@example.com \
  omarchy-agent-account-add claude Work </dev/null >"$test_tmp/add-output" 2>&1 ||
  fail "adding an account works when a shared folder is a dangling symlink" "$(cat "$test_tmp/add-output")"
grep -q "Added Work (work@example.com)" "$test_tmp/add-output" || fail "adding an account reports who signed in" "$(cat "$test_tmp/add-output")"
grep -q "private window that opens" "$test_tmp/add-output" || fail "adding an account says to sign in within the private window"
[[ $(head -1 "$OMARCHY_TEST_BROWSER_LOG") == "--private https://claude.com/oauth/authorize" ]] ||
  fail "a Claude login opens in a private window" "$(cat "$OMARCHY_TEST_BROWSER_LOG")"
[[ $(cat "$OMARCHY_TEST_EXTENSION_LOG") == "omarchy-install-chromium-claude " ]] ||
  fail "signing in to Claude installs the Claude browser extension" "$(cat "$OMARCHY_TEST_EXTENSION_LOG" 2>/dev/null)"
pass "adding an account signs in through the CLI's own login"
pass "signing in to Claude installs the Claude browser extension"

work="$accounts/claude/work"
parked="$accounts/claude/.primary"
# Adding an account switches to it, and every Claude session runs in
# ~/.claude, so its login moved there and Main's waits in a home of its own.
[[ $(jq -r .oauthAccount.accountUuid "$HOME/.claude.json") == u-work && $(jq -r .claudeAiOauth.rateLimitTier "$HOME/.claude/.credentials.json") == default_claude_max_5x ]] ||
  fail "an added account's login moves into ~/.claude" "$(cat "$HOME/.claude.json")"
[[ ! -e $work/.credentials.json ]] || fail "a moved login leaves no copy behind, since a refresh token works once"
[[ $(jq -r .claudeAiOauth.rateLimitTier "$parked/.credentials.json") == default_claude_max_20x && $(jq -r .oauthAccount.accountUuid "$parked/.claude.json") == u-main ]] ||
  fail "Main's login waits in its own home"
[[ $(jq -c .mcpServers "$HOME/.claude.json") == '{"docs":{"command":"docs-mcp"}}' && $(jq -c .mcpServers "$parked/.claude.json") == '{"docs":{"command":"docs-mcp"}}' ]] ||
  fail "moving logins keeps the rest of ~/.claude.json, and Main's home carries its settings"
[[ $(stat -c %a "$HOME/.claude/.credentials.json") == 600 && $(stat -c %a "$parked/.credentials.json") == 600 ]] || fail "moved logins stay private"
[[ $(readlink "$work/projects") == "$HOME/.claude/projects" ]] || fail "an added account shares conversation history with the primary"
[[ $(readlink "$work/settings.json") == "$HOME/.claude/settings.json" ]] || fail "an added account shares settings with the primary"
[[ $(readlink "$work/CLAUDE.md") == "$HOME/.claude/CLAUDE.md" && ! -e $HOME/.claude/CLAUDE.md ]] ||
  fail "a shared file the primary doesn't have yet is linked, so it's written there when it is"
[[ $(jq -c .mcpServers "$work/.claude.json") == '{"docs":{"command":"docs-mcp"}}' ]] || fail "an added account carries the primary's MCP servers"
[[ $(stat -c %a "$work") == 700 && $(stat -c %a "$accounts/claude.json") == 600 ]] || fail "account homes and the registry are private"
[[ $(readlink "$HOME/.claude/skills") == "$test_tmp/dotfiles/claude-skills" && $(readlink "$work/skills") == "$HOME/.claude/skills" ]] ||
  fail "a dangling shared symlink is left alone and still shared"
[[ -z $(find "$accounts/claude/.pending" -mindepth 1 -print -quit 2>/dev/null) ]] || fail "adding an account leaves no pending login behind"
pass "an added account shares everything but its login with the primary"

# A shared folder that isn't a folder at all (here a regular file) is still an
# error, and the half-made login home is cleaned up rather than left behind.
mv "$HOME/.claude/commands" "$test_tmp/commands-dir" 2>/dev/null || true
touch "$HOME/.claude/commands"
if OMARCHY_TEST_LOGIN_UUID=u-broken OMARCHY_TEST_LOGIN_EMAIL=broken@example.com \
  omarchy-agent-account-add claude Broken </dev/null >"$test_tmp/broken-output" 2>&1; then
  fail "a shared folder that is a file stops the add"
fi
grep -Fq "Couldn't set up a home for the new account." "$test_tmp/broken-output" ||
  fail "the failed add reports the shared-folder setup error" "$(cat "$test_tmp/broken-output")"
[[ -z $(find "$accounts/claude/.pending" -mindepth 1 -print -quit 2>/dev/null) ]] ||
  fail "a failed account setup leaves no pending login behind" "$(ls -A "$accounts/claude/.pending")"
rm "$HOME/.claude/commands"
if [[ -d $test_tmp/commands-dir ]]; then
  mv "$test_tmp/commands-dir" "$HOME/.claude/commands"
fi
pass "a failed account setup is refused and cleans up after itself"

if OMARCHY_TEST_LOGIN_UUID=u-work OMARCHY_TEST_LOGIN_EMAIL=work@example.com \
  omarchy-agent-account-add claude Again </dev/null >"$test_tmp/dup-output" 2>&1; then
  fail "adding the same account twice fails"
fi
grep -q "That's Work" "$test_tmp/dup-output" || fail "a duplicate login names the account it already is" "$(cat "$test_tmp/dup-output")"
[[ -z $(ls -A "$accounts/claude/.pending") ]] || fail "a duplicate login leaves no scratch home behind"
pass "adding an account that's already there is refused"

# ~/.claude was signed in to another account by hand since the registry was
# made; adding that login again is still the account seated there.
jq '.oauthAccount.accountUuid = "u-relogged"' "$HOME/.claude.json" >"$test_tmp/relogged.json"
cp "$HOME/.claude.json" "$test_tmp/original.json"
mv "$test_tmp/relogged.json" "$HOME/.claude.json"
if OMARCHY_TEST_LOGIN_UUID=u-relogged OMARCHY_TEST_LOGIN_EMAIL=me@example.com \
  omarchy-agent-account-add claude Twin </dev/null >"$test_tmp/twin-output" 2>&1; then
  fail "a login matching ~/.claude's current sign-in is refused"
fi
grep -q "That's Work" "$test_tmp/twin-output" || fail "a login matching ~/.claude's current sign-in names the account seated there" "$(cat "$test_tmp/twin-output")"
mv "$test_tmp/original.json" "$HOME/.claude.json"
pass "duplicates are judged by who each home is signed in as now"

if OMARCHY_TEST_LOGIN_UUID="" omarchy-agent-account-add claude Nope </dev/null >/dev/null 2>&1; then
  fail "an abandoned login adds nothing"
fi
[[ $(omarchy-agent-account-list claude --json | jq '.[0].accounts | length') == 2 ]] || fail "an abandoned login adds nothing"
pass "an abandoned login adds nothing"

OMARCHY_TEST_LOGIN_UUID=u-next OMARCHY_TEST_LOGIN_EMAIL=next@example.com \
  omarchy-agent-account-add claude Next </dev/null >/dev/null
[[ $(omarchy-agent-account-list claude --json | jq -r '.[0].accounts[] | select(.label == "Next") | .id') == "next-2" ]] ||
  fail "an account label can't take an id that routing already answers to"
pass "account ids stay clear of routing keywords"

# Its login is the one in ~/.claude now, so removing it hands sessions to the
# primary first rather than signing them out.
omarchy-agent-account-remove claude next-2 </dev/null >/dev/null
[[ $(jq -r .oauthAccount.accountUuid "$HOME/.claude.json") == u-main && $(jq -r '.seated + " " + .active' "$accounts/claude.json") == "main main" && ! -e $accounts/claude/next-2 ]] ||
  fail "removing the seated account moves sessions to the primary, then forgets it" "$(cat "$accounts/claude.json")"
pass "removing the account sessions use hands them to another first"

: >"$OMARCHY_TEST_EXTENSION_LOG"
OMARCHY_TEST_LOGIN_UUID=acct-1 OMARCHY_TEST_LOGIN_EMAIL=me@example.com \
  omarchy-agent-account-add codex </dev/null >"$test_tmp/first-codex"
[[ ! -s $OMARCHY_TEST_EXTENSION_LOG ]] ||
  fail "only Claude sign-ins install the Claude browser extension" "$(cat "$OMARCHY_TEST_EXTENSION_LOG")"
[[ -f $HOME/.codex/auth.json && ! -d $accounts/codex ]] || fail "the first Codex account signs in to ~/.codex itself"
grep -qx "default https://auth.openai.com/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" ||
  fail "the first Codex account signs in through the normal browser" "$(cat "$OMARCHY_TEST_BROWSER_LOG")"
[[ ! -e $HOME/.config/omarchy/defaults/agent ]] || fail "a first sign-in leaves an existing default agent alone"
pass "the first account of a provider signs in to its own home in the normal browser"

OMARCHY_TEST_LOGIN_UUID=acct-2 OMARCHY_TEST_LOGIN_EMAIL=side@example.com \
  omarchy-agent-account-add codex Side </dev/null >/dev/null
[[ $(omarchy-agent-account-list codex --json | jq -c '.[0].accounts[1] | {id, email, plan}') == '{"id":"side","email":"side@example.com","plan":"Pro"}' ]] ||
  fail "a Codex account reads its identity from the login's token claims"
[[ $(readlink "$accounts/codex/side/sessions") == "$HOME/.codex/sessions" ]] || fail "a Codex account shares sessions with the primary"
grep -qx -- "--private https://auth.openai.com/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" ||
  fail "a Codex login opens in a private window" "$(cat "$OMARCHY_TEST_BROWSER_LOG")"
[[ $(omarchy-agent-account-exec codex) == "codex home=$accounts/codex/side args=" ]] ||
  fail "an added account becomes the one new sessions use" "$(omarchy-agent-account-exec codex)"
omarchy-agent-account-use codex main >/dev/null
pass "Codex accounts are added the same way"

OMARCHY_TEST_DEFAULT_AGENT="" omarchy-agent-account-add grok </dev/null >/dev/null
[[ $(cat "$HOME/.config/omarchy/defaults/agent") == "grok" ]] ||
  fail "the first agent signed in on a machine with no default becomes the default"
[[ -s $HOME/.grok/auth.json ]] && grep -qx "default https://auth.x.ai/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" ||
  fail "a first Grok sign-in lands in ~/.grok through the normal browser"
pass "Grok signs in its first account"

OMARCHY_TEST_LOGIN_UUID=u-grok-2 OMARCHY_TEST_LOGIN_EMAIL=side@example.com \
  omarchy-agent-account-add grok Side </dev/null >/dev/null
[[ $(omarchy-agent-account-list grok --json | jq -c '.[0].accounts[1] | {id, email, plan}') == '{"id":"side","email":"side@example.com","plan":"SuperGrok"}' ]] ||
  fail "a Grok account reads its identity and plan from its own home" "$(omarchy-agent-account-list grok --json)"
[[ $(readlink "$accounts/grok/side/sessions") == "$HOME/.grok/sessions" ]] ||
  fail "a Grok account shares sessions with the primary"
grep -qx -- "--private https://auth.x.ai/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" ||
  fail "a second Grok login opens in a private window" "$(cat "$OMARCHY_TEST_BROWSER_LOG")"
omarchy-agent-account-use grok side >/dev/null
[[ $(omarchy-agent-account-exec grok --version) == "grok home=$accounts/grok/side args=--version" ]] || fail "grok starts as the active Grok account" "$(omarchy-agent-account-exec grok --version)"
omarchy-agent-account-use grok main >/dev/null
pass "Grok accounts are added and used like the others"

# ---------------------------------------------------------------------- routing

claude_account() { jq -r .oauthAccount.accountUuid "$HOME/.claude.json"; }

omarchy-agent-account-use claude main >/dev/null
[[ $(claude_account) == u-main && $(jq -r .claudeAiOauth.rateLimitTier "$work/.credentials.json") == default_claude_max_5x && ! -e $parked/.credentials.json ]] ||
  fail "switching back puts Main's login in ~/.claude and Work's back in its own home"
use_output=$(omarchy-agent-account-use claude work)
[[ -z $(omarchy-agent-account-home claude) && $(claude_account) == u-work ]] || fail "Claude sessions start in ~/.claude, signed in as the account chosen"
[[ $use_output == "Claude sessions now use Work (Max 5x), running ones included." ]] || fail "use says running sessions follow" "$use_output"
grep -q "Claude sessions now use Work Running sessions use it too." "$notifications" || fail "switching says running sessions follow" "$(cat "$notifications")"
pass "use moves the chosen login into ~/.claude, so running sessions follow"

[[ $(omarchy-agent-account-exec claude --version) == "claude home=default args=--version" ]] || fail "claude at a prompt starts in ~/.claude"
[[ $(CLAUDE_CONFIG_DIR=/elsewhere omarchy-agent-account-exec claude) == "claude home=/elsewhere args=" ]] || fail "an explicit CLAUDE_CONFIG_DIR wins over the active account"
[[ $(omarchy-agent-account-exec codex) == "codex home=default args=" ]] || fail "codex stays on its primary until switched"
# A dispatcher exists only while its CLI is installed: no claude command before
# Claude Code is.
dispatchers="$HOME/.local/state/omarchy/agent-accounts/bin"
# Only the mocks, never a real agent CLI the machine running the test has: its
# own commands come from a copy of /usr/bin without them.
system_bin="$test_tmp/system-bin"
mkdir -p "$system_bin"
ln -s /usr/bin/* "$system_bin/"
rm -f "$system_bin/claude" "$system_bin/codex" "$system_bin/grok"
cli_only_path="$mock_bin:$ROOT/cmd/omarchy-agents/build:$ROOT/bin:$system_bin"
mv "$mock_bin/grok" "$test_tmp/grok-aside"
PATH=$cli_only_path omarchy-agent-account-dispatch
[[ -x $dispatchers/claude && -x $dispatchers/codex && ! -e $dispatchers/grok ]] ||
  fail "only an installed CLI gets a dispatcher" "$(ls "$dispatchers")"
# One left by a CLI removed outside Omarchy goes the first time it runs.
printf '#!/bin/bash\nexec omarchy-agent-account-exec grok "$@"\n' >"$dispatchers/grok"
chmod +x "$dispatchers/grok"
if PATH="$dispatchers:$cli_only_path" "$dispatchers/grok" 2>"$test_tmp/grok-missing"; then
  fail "a dispatcher without its CLI fails"
fi
[[ ! -e $dispatchers/grok && $(<"$test_tmp/grok-missing") == "grok: command not found" ]] ||
  fail "a dispatcher without its CLI removes itself and answers as a shell would" "$(<"$test_tmp/grok-missing")"
mv "$test_tmp/grok-aside" "$mock_bin/grok"
PATH=$cli_only_path omarchy-agent-account-dispatch grok
[[ -x $dispatchers/grok ]] || fail "installing a CLI gives it a dispatcher"
pass "a dispatcher exists only while its CLI is installed"

# An install upgraded from Omarchy 3 has ~/.local/share/omarchy as a link into
# root's package tree, so dispatchers stay out of it.
mkdir -p "$test_tmp/package-tree" "$HOME/.local/share"
ln -sT "$test_tmp/package-tree" "$HOME/.local/share/omarchy"
PATH=$cli_only_path omarchy-agent-account-dispatch
[[ -z $(ls -A "$test_tmp/package-tree") ]] ||
  fail "dispatchers stay out of the linked package tree" "$(ls -A "$test_tmp/package-tree")"
rm "$HOME/.local/share/omarchy"
pass "dispatchers stay out of the linked package tree"

# Started through its dispatcher, the CLI is the one past it on PATH, and the
# dispatchers stay first for whatever the agent runs, once.
[[ $(PATH="$dispatchers:$PATH" "$dispatchers/claude" --version) == "claude home=default args=--version" ]] ||
  fail "the claude dispatcher runs the real CLI as the active account"
agent_path=$(PATH="$dispatchers:$PATH:$dispatchers" OMARCHY_TEST_SHOW_PATH=1 "$dispatchers/claude")
[[ $agent_path == "$dispatchers:"* && :${agent_path#"$dispatchers:"}: != *":$dispatchers:"* ]] ||
  fail "an agent's own subprocesses dispatch too" "$agent_path"
pass "account dispatch follows the active account"

# Another home's dispatchers on PATH, its name ending in a slash or not, are
# never taken for the CLI.
foreign="$test_tmp/other-home/.local/share/omarchy/agent-accounts/bin"
mkdir -p "$foreign"
cp "$dispatchers"/{claude,grok} "$foreign/"
[[ $(PATH="$foreign/:$foreign:$cli_only_path" timeout 10 "$foreign/claude" --version) == "claude home=default args=--version" ]] ||
  fail "another home's dispatcher runs the real CLI"
mv "$mock_bin/grok" "$test_tmp/grok-aside"
if PATH="$foreign/:$foreign:$cli_only_path" omarchy-install-ai-cli --check grok; then
  fail "another home's dispatcher doesn't make its CLI installed"
fi
# Nor is a shim mise has no active version for.
mkdir -p "$test_tmp/mise/shims"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/mise/shims/mise"
chmod +x "$test_tmp/mise/shims/mise"
ln -s mise "$test_tmp/mise/shims/grok"
if PATH="$test_tmp/mise/shims:$cli_only_path" omarchy-install-ai-cli --check grok; then
  fail "a dead mise shim doesn't make its CLI installed"
fi
PATH="$foreign/:$foreign:$cli_only_path" omarchy-agent-account-dispatch grok
[[ ! -e $dispatchers/grok ]] || fail "another home's dispatcher doesn't get a CLI a dispatcher"
mv "$test_tmp/grok-aside" "$mock_bin/grok"
PATH=$cli_only_path omarchy-agent-account-dispatch grok
pass "another home's dispatchers are never taken for the CLI"

[[ $(OMARCHY_TEST_DEFAULT_AGENT=claude omarchy-agent --inline) == "claude home=default args=--permission-mode auto" ]] ||
  fail "omarchy-agent starts Claude in ~/.claude"
omarchy-agent-account-use codex side >/dev/null
[[ $(OMARCHY_TEST_DEFAULT_AGENT=codex omarchy-agent --inline) == "codex home=$accounts/codex/side args=--approve-for-me" ]] ||
  fail "omarchy-agent starts Codex as the active account"
pass "omarchy-agent follows the active account"

omarchy-agent-account-use claude next >/dev/null
[[ $(claude_account) == u-main ]] || fail "next cycles back to the primary"
pass "next cycles through accounts"

# With Claude as the default agent, the provider can be left out.
OMARCHY_TEST_DEFAULT_AGENT=claude omarchy-agent-account-use work >/dev/null
[[ $(claude_account) == u-work ]] || fail "use without a provider picks the default agent's account"
OMARCHY_TEST_DEFAULT_AGENT=claude omarchy-agent-account-use main >/dev/null
[[ $(claude_account) == u-main ]] || fail "use without a provider switches back to Main"
OMARCHY_TEST_DEFAULT_AGENT=codex omarchy-agent-account-use main >/dev/null
[[ -z $(omarchy-agent-account-home codex) ]] || fail "the default agent decides which provider a short use means"
if OMARCHY_TEST_DEFAULT_AGENT=pi omarchy-agent-account-use work >/dev/null 2>&1; then
  fail "a default agent with no accounts still needs the provider named"
fi
pass "the provider defaults to your default agent"

# ----------------------------------------------------------------------- rename

omarchy-agent-account-use claude work >/dev/null
rename_output=$(omarchy-agent-account-rename claude work Day job)
# The suggested command names the provider, so it works whatever the default agent is.
[[ $rename_output == *"Switch to it with: omarchy agent account use claude day-job" ]] ||
  fail "rename suggests a use command that names the provider" "$rename_output"
[[ $(omarchy-agent-account-list claude --json | jq -c '.[0] | {active, renamed: (.accounts[] | select(.id == "day-job") | .label)}') == '{"active":"day-job","renamed":"Day job"}' ]] ||
  fail "renaming changes the label and the id it answers to, and the active account follows"
[[ $(jq -r .seated "$accounts/claude.json") == day-job && $(claude_account) == u-work && -d $work ]] ||
  fail "renaming leaves the account's login and home where they are"
OMARCHY_TEST_DEFAULT_AGENT=claude omarchy-agent-account-rename day-job Work >/dev/null
[[ $(jq -r .seated "$accounts/claude.json") == work ]] || fail "a renamed account can be renamed back"
omarchy-agent-account-rename claude main Personal >/dev/null
[[ $(omarchy-agent-account-list claude --json | jq -r '.[0].accounts[] | select(.primary) | "\(.id) \(.home)"') == "personal $parked" ]] ||
  fail "the primary account can be renamed and keeps its login where it is"
omarchy-agent-account-rename claude personal Main >/dev/null
# `primary` reaches the first login whatever it's called, as the manual says.
omarchy-agent-account-rename claude primary Hey >/dev/null ||
  fail "primary names the primary account"
omarchy-agent-account-rename claude primary Main >/dev/null
[[ $(omarchy-agent-account-list claude --json | jq -r '.[0].accounts[] | select(.primary) | .id') == "main" ]] ||
  fail "primary still reaches the primary account after a rename"
if omarchy-agent-account-rename claude work "" >/dev/null 2>&1; then
  fail "an account can't be renamed to nothing"
fi
pass "rename relabels an account without moving it"

# ------------------------------------------------------ running sessions follow

[[ $(jq -r '.accounts[] | select(.id == "work") | .login' "$accounts/claude.json") == "$HOME/.claude" && $(jq -r '.accounts[] | select(.primary) | .login' "$accounts/claude.json") == "$parked" ]] ||
  fail "the registry says where each login is, for the usage collector" "$(cat "$accounts/claude.json")"

# A session started in Work's own home before logins moved still holds its
# token there, so the login stays put until that session quits.
omarchy-agent-account-use claude main >/dev/null
CLAUDE_CONFIG_DIR="$work" sleep 30 &
legacy=$!
use_output=$(omarchy-agent-account-use claude work)
[[ $(omarchy-agent-account-home claude) == "$work" && $(claude_account) == u-main && -f $work/.credentials.json ]] ||
  fail "a login a running session holds stays put, and new sessions start beside it"
[[ $use_output == *"Running sessions stay on Main."* && $use_output == *"(pid $legacy)"* ]] || fail "use names the sessions holding the login" "$use_output"
kill "$legacy"
wait "$legacy" 2>/dev/null || true
: >"$notifications"
omarchy-agent-account-state alert claude >/dev/null
[[ -z $(omarchy-agent-account-home claude) && $(claude_account) == u-work && ! -e $work/.credentials.json ]] ||
  fail "once those sessions quit, the next check moves the login into ~/.claude"
grep -q "Running sessions on Main moved over too." "$notifications" || fail "catching up says running sessions moved" "$(cat "$notifications")"
pass "a switch waits for sessions holding the login, then catches up"

# Claude's own refresh lock: one a crashed session left is taken over, and a
# live one is waited out, so a session never refreshes mid-move.
mkdir "$HOME/.claude/.oauth_refresh.lock"
touch -d '2 minutes ago' "$HOME/.claude/.oauth_refresh.lock"
omarchy-agent-account-use claude main >/dev/null
[[ $(claude_account) == u-main && ! -e $HOME/.claude/.oauth_refresh.lock ]] || fail "a stale refresh lock is taken over and released"
mkdir "$HOME/.claude/.oauth_refresh.lock"
(
  sleep 0.5
  claude_account >"$test_tmp/during-refresh"
  rmdir "$HOME/.claude/.oauth_refresh.lock"
) &
omarchy-agent-account-use claude work >/dev/null
wait
[[ $(cat "$test_tmp/during-refresh") == u-main && $(claude_account) == u-work ]] || fail "a move waits for a session renewing its sign-in"
pass "logins move under Claude's own locks"

# A move cut short can leave a copy behind, or the registry naming the wrong
# account; the next refresh puts both right from who ~/.claude is.
cp "$HOME/.claude/.credentials.json" "$work/.credentials.json"
jq '.seated = "main"' "$accounts/claude.json" >"$test_tmp/registry" && mv "$test_tmp/registry" "$accounts/claude.json"
omarchy-agent-account-state refresh claude
[[ $(jq -r .seated "$accounts/claude.json") == work && ! -e $work/.credentials.json && -f $parked/.credentials.json ]] ||
  fail "refresh seats whoever ~/.claude is signed in as and drops the copy" "$(cat "$accounts/claude.json")"
pass "an interrupted move is put right"

# Killed between writing Work's token into ~/.claude and its profile, the
# move leaves Main's profile beside Work's token. Only the token says who it
# is, so Main's parked login is kept and ~/.claude takes Work's profile.
omarchy-agent-account-use claude main >/dev/null
echo '{"claudeAiOauth":{"refreshToken":"main-token"}}' >"$HOME/.claude/.credentials.json"
echo '{"claudeAiOauth":{"refreshToken":"work-token"}}' >"$work/.credentials.json"
cp "$HOME/.claude/.credentials.json" "$parked/.credentials.json"
cp "$work/.credentials.json" "$HOME/.claude/.credentials.json"
omarchy-agent-account-state refresh claude
[[ $(jq -r .claudeAiOauth.refreshToken "$parked/.credentials.json") == main-token && $(jq -r .seated "$accounts/claude.json") == work ]] ||
  fail "a half-made move never costs the parked login" "$(cat "$accounts/claude.json")"
[[ ! -e $work/.credentials.json && $(claude_account) == u-work ]] || fail "a half-made move is finished from the token's side"
pass "a move killed halfway keeps every login"

# Putting a half-made move right is saved before its copy goes, even when the
# command that noticed it then fails.
omarchy-agent-account-use claude main >/dev/null
cp "$HOME/.claude/.credentials.json" "$parked/.credentials.json"
cp "$work/.credentials.json" "$HOME/.claude/.credentials.json"
if omarchy-agent-account-use claude nobody >/dev/null 2>&1; then
  fail "using an unknown account fails"
fi
[[ $(jq -r .seated "$accounts/claude.json") == work && ! -e $work/.credentials.json ]] ||
  fail "a failed command still keeps what settle put right" "$(cat "$accounts/claude.json")"
omarchy-agent-account-use claude main >/dev/null
pass "a correction survives the command that made it failing"

# ------------------------------------------------------- threshold and remove

OMARCHY_TEST_DEFAULT_AGENT=claude omarchy-agent-account-threshold 90 >/dev/null
[[ $(jq -r .threshold "$accounts/claude.json") == 90 ]] || fail "threshold sets when an account is announced"
if omarchy-agent-account-threshold claude soon >/dev/null 2>&1; then
  fail "threshold refuses anything but a percentage"
fi
check_threshold_help() {
  local default_agent=$1
  shift
  OMARCHY_TEST_DEFAULT_AGENT=$default_agent omarchy-agent-account-threshold "$@" >"$test_tmp/threshold.out" 2>"$test_tmp/threshold.err" ||
    fail "threshold $* exits 0 (default=${default_agent:-none})" "exit $? stderr=$(cat "$test_tmp/threshold.err")"
  [[ $(<"$test_tmp/threshold.out") == "Usage: omarchy-agent-account-threshold [claude|codex|grok|agy] [percent]" && ! -s $test_tmp/threshold.err ]] ||
    fail "threshold $* prints usage to stdout (default=${default_agent:-none})" "out=$(cat "$test_tmp/threshold.out") err=$(cat "$test_tmp/threshold.err")"
}
check_threshold_help "" --help
check_threshold_help "" -h
check_threshold_help claude --help
check_threshold_help claude claude --help
check_threshold_help claude claude 80 --help
[[ $(jq -r .threshold "$accounts/claude.json") == 90 ]] || fail "threshold help leaves the configured threshold unchanged"
if omarchy-agent-account-threshold claude -- --help >/dev/null 2>&1; then
  fail "threshold stops looking for help at --"
fi
pass "threshold sets when an account is announced"

omarchy-agent-account-use claude main >/dev/null
# A session still running in the account keeps its login until it quits.
CLAUDE_CONFIG_DIR="$work" sleep 30 &
session=$!
if omarchy-agent-account-remove claude work </dev/null >/dev/null 2>"$test_tmp/in-use"; then
  fail "an account a running session uses can't be removed"
fi
[[ -d $work ]] && grep -q "Quit it first" "$test_tmp/in-use" || fail "removing an account in use leaves it and says why" "$(cat "$test_tmp/in-use")"
kill "$session"; wait "$session" 2>/dev/null || true
omarchy-agent-account-remove claude work </dev/null >/dev/null
[[ ! -e $work && -d $HOME/.claude/projects && -f $HOME/.claude/settings.json ]] || fail "removing an account deletes its home and nothing it links to"
[[ -z $(omarchy-agent-account-home claude) && $(claude_account) == u-main ]] || fail "removing an account leaves ~/.claude as it was"
pass "remove forgets an added account without touching shared files"

# A registry that can't be saved leaves the new login pending for recovery,
# rather than in a home nothing can manage.
run_agents_go_test ./accounts '^TestRegisterRollbackAndRecovery$' "a failed registration rolls the new home back to pending"

# A settings cache whose settings aren't an object costs only the plan.
(
  odd_home="$test_tmp/grok-odd-home"
  odd_state="$test_tmp/grok-odd-state"
  mkdir -p "$odd_home/.grok" "$odd_state"
  printf '{"https://auth.x.ai::client":{"user_id":"u-odd","email":"odd@example.com"}}\n' >"$odd_home/.grok/auth.json"
  printf '{"payload":"{\\"settings\\":\\"x\\"}"}\n' >"$odd_home/.grok/settings_cache.json"
  found=$(HOME="$odd_home" XDG_STATE_HOME="$odd_state" omarchy-agent-account-state list grok)
  [[ $(jq -r '.[0].accounts[0] | "\(.plan)|\(.email)"' <<<"$found") == "|odd@example.com" ]] ||
    fail "a Grok settings cache of the wrong shape reads as no plan" "$found"
)
pass "a Grok settings cache of the wrong shape reads as no plan"

# ------------------------------------------------------------ panel add flow

check=$(omarchy-agent-account-add --check)
[[ $check == $'claude additional\ncodex additional\ngrok additional\n'* && $'\n'$check$'\n' == *$'\nfireworks first\n'* ]] ||
  fail "--check says what adding would mean for each provider" "$check"
pass "--check says what adding would mean for each provider"

# Pay-as-you-go providers sign in with a pasted API key: checked first, then
# imported into OpenCode, without ever being a command argument.
fireworks_bin="$test_tmp/fireworks-bin"
mkdir -p "$fireworks_bin"
cat >"$fireworks_bin/omarchy-agent-usage-fireworks" <<SH
#!/bin/bash
echo "\$*" >>"$test_tmp/fireworks-check-args"
SH
cat >>"$fireworks_bin/omarchy-agent-usage-fireworks" <<'SH'
# A key saved elsewhere, as Z.ai's config file can hold one, would vouch for
# any key it was checked beside.
if [[ -f ${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/agents/fireworks.json ]]; then
  echo '{"usageStatusText":""}'
  exit
fi
case $FIREWORKS_API_KEY in
fw_good) echo '{"usageStatusText":""}' ;;
fw_offline) echo '{"usageStatusText":"Fireworks unavailable"}' ;;
*) echo '{"usageStatusText":"Sign-in expired"}' ;;
esac
SH
cat >"$fireworks_bin/mise" <<'SH'
#!/bin/bash
[[ $* == "where opencode" ]]
SH
cat >"$fireworks_bin/opencode" <<SH
#!/bin/bash
echo "\$* \$([[ \$2 == "import" ]] && jq -r '.[0].value.key')" >>"$test_tmp/fireworks-opencode"
SH
chmod +x "$fireworks_bin"/*

if PATH="$fireworks_bin:$PATH" omarchy-agent-account-add --events fireworks <<<"fw_bad" >"$test_tmp/fireworks-refused" 2>&1 ||
  [[ -e $test_tmp/fireworks-opencode ]] ||
  ! grep -qx "@@omarchy error Fireworks didn't accept that key." "$test_tmp/fireworks-refused"; then
  fail "a key Fireworks refuses is not saved, and says so" "$(cat "$test_tmp/fireworks-refused")"
fi
pass "a key Fireworks refuses is not saved, and says so"

# The check sees only the pasted key, not one saved elsewhere.
mkdir -p "$HOME/.config/omarchy/agents"
echo '{"apiKey":"fw_saved"}' >"$HOME/.config/omarchy/agents/fireworks.json"
if PATH="$fireworks_bin:$PATH" omarchy-agent-account-add --events fireworks <<<"fw_bad" >/dev/null 2>&1 || [[ -e $test_tmp/fireworks-opencode ]]; then
  fail "a saved key can't vouch for a pasted one"
fi
rm "$HOME/.config/omarchy/agents/fireworks.json"
pass "a saved key can't vouch for a pasted one"

# A key Fireworks couldn't be asked about isn't saved either, and says to retry.
if PATH="$fireworks_bin:$PATH" omarchy-agent-account-add --events fireworks <<<"fw_offline" >"$test_tmp/fireworks-unchecked" 2>&1 ||
  [[ -e $test_tmp/fireworks-opencode ]] ||
  ! grep -qx "@@omarchy error Couldn't reach Fireworks to check that key. Try again in a moment." "$test_tmp/fireworks-unchecked"; then
  fail "a key that couldn't be checked is not saved" "$(cat "$test_tmp/fireworks-unchecked")"
fi
pass "a key that couldn't be checked is not saved"

: >"$notifications"
: >"$test_tmp/fireworks-check-args"
PATH="$fireworks_bin:$PATH" omarchy-agent-account-add --events fireworks <<<"fw_good" >"$test_tmp/fireworks-output"
[[ ! -e $HOME/.pi/agent/auth.json ]] || fail "a Fireworks key is not saved for pi"
grep -q "^auth import fw_good$" "$test_tmp/fireworks-opencode" && grep -q "^auth switch fireworks-ai omarchy-" "$test_tmp/fireworks-opencode" ||
  fail "a Fireworks key is made opencode's active one" "$(cat "$test_tmp/fireworks-opencode")"
grep -q "^@@omarchy key " "$test_tmp/fireworks-output" && grep -qx "@@omarchy done Signed in to Fireworks." "$test_tmp/fireworks-output" ||
  fail "the panel is asked for the key and told the result" "$(cat "$test_tmp/fireworks-output")"
key_line=$(grep -n "^@@omarchy key " "$test_tmp/fireworks-output" | cut -d: -f1 | head -1)
status_line=$(grep -n "^@@omarchy status " "$test_tmp/fireworks-output" | cut -d: -f1 | tail -1)
(( key_line < status_line )) ||
  fail "key mode arrives before the sign-in status so the panel never flashes the browser prompt" "$(cat "$test_tmp/fireworks-output")"
[[ $(head -1 "$test_tmp/fireworks-check-args") == "--check-key" ]] ||
  fail "a Fireworks key is only checked, not read for its usage" "$(cat "$test_tmp/fireworks-check-args")"
grep -q "Fireworks is ready" "$notifications" && ! grep -q "OpenCode is ready" "$notifications" ||
  fail "a key's sign-in says the provider is ready, not OpenCode" "$(cat "$notifications")"
pass "a Fireworks key is saved in OpenCode"

# Removing a key's sign-in logs out each of the provider's OpenCode
# credentials, and only those.
remove_bin="$test_tmp/remove-bin"
mkdir -p "$remove_bin"
cat >"$remove_bin/opencode" <<SH
#!/bin/bash
case "\$1 \$2" in
"auth export") echo '[{"id":"omarchy-1","integrationID":"fireworks-ai","value":{"type":"key","key":"fw_secret"}},{"id":"or-1","integrationID":"openrouter","value":{"type":"key","key":"or_secret"}},{"id":"mm-cn","integrationID":"minimax-cn","value":{"type":"key","key":"mm_secret"}}]' ;;
"auth logout") echo "\$*" >>"$test_tmp/opencode-logout" ;;
esac
SH
chmod +x "$remove_bin"/*
PATH="$remove_bin:$PATH" omarchy-agent-account-remove fireworks </dev/null >"$test_tmp/fireworks-removed" 2>&1 ||
  fail "removing Fireworks works" "$(cat "$test_tmp/fireworks-removed")"
[[ $(cat "$test_tmp/opencode-logout") == "auth logout fireworks-ai omarchy-1" ]] && ! grep -q secret "$test_tmp/fireworks-removed" ||
  fail "removing Fireworks logs out its OpenCode key alone, printing no key" "$(cat "$test_tmp/opencode-logout" "$test_tmp/fireworks-removed")"
# MiniMax's usage is read from its regional and coding-plan ids too.
: >"$test_tmp/opencode-logout"
PATH="$remove_bin:$PATH" omarchy-agent-account-remove minimax </dev/null >/dev/null
[[ $(cat "$test_tmp/opencode-logout") == "auth logout minimax-cn mm-cn" ]] ||
  fail "removing MiniMax logs out a key under any id its usage is read from" "$(cat "$test_tmp/opencode-logout")"

grep -qx 'omarchy.agents showAgent fireworks false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Fireworks hides it, so a key read elsewhere doesn't bring it back" "$(cat "$OMARCHY_TEST_BAR_LOG")"

# Gemini has no logout, so its sign-in is cleared where agy keeps it, and a
# keyring that won't let it go fails the removal, hiding nothing.
mkdir -p "$HOME/.gemini/antigravity-cli"
echo '{}' >"$HOME/.gemini/antigravity-cli/antigravity-oauth-token"
echo '{}' >"$OMARCHY_TEST_KEYRING.antigravity"
touch "$OMARCHY_TEST_KEYRING.stuck"
: >"$OMARCHY_TEST_BAR_LOG"
if omarchy-agent-account-remove gemini </dev/null >/dev/null 2>&1 || grep -q " false$" "$OMARCHY_TEST_BAR_LOG"; then
  fail "a keyring that keeps Gemini's sign-in fails the removal and hides nothing"
fi
rm "$OMARCHY_TEST_KEYRING.stuck"
# A keyring that can't be asked isn't one without the sign-in.
touch "$OMARCHY_TEST_KEYRING.broken"
if omarchy-agent-account-remove gemini </dev/null >/dev/null 2>&1 || grep -q " false$" "$OMARCHY_TEST_BAR_LOG" ||
  [[ ! -e $HOME/.gemini/antigravity-cli/antigravity-oauth-token ]]; then
  fail "a keyring that can't be asked fails the Gemini removal and touches nothing"
fi
rm "$OMARCHY_TEST_KEYRING.broken"
omarchy-agent-account-remove gemini </dev/null >/dev/null
[[ ! -e $HOME/.gemini/antigravity-cli/antigravity-oauth-token && ! -e $OMARCHY_TEST_KEYRING.antigravity ]] ||
  fail "removing Gemini clears agy's keyring entry and token file"
pass "removing a sign-in without accounts forgets it where its CLI keeps it"

no_cli_bin="$test_tmp/no-cli-bin"
cursor_keyring_bin="$test_tmp/cursor-keyring-bin"
mkdir -p "$no_cli_bin" "$cursor_keyring_bin" "$test_tmp/config/cursor" "$test_tmp/config/muse"
ln -s "$(type -P rm)" "$no_cli_bin/rm"
ln -s "$(type -P jq)" "$no_cli_bin/jq"
for helper in busctl omarchy-default-agent omarchy-shell omarchy-agent-usage-update; do
  ln -s "$mock_bin/$helper" "$no_cli_bin/$helper"
done
cat >"$no_cli_bin/gum" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_GUM_LOG"
(( ${OMARCHY_TEST_GUM_CONFIRM:-0} == 0 ))
SH
cat >"$cursor_keyring_bin/secret-tool" <<'SH'
#!/bin/bash
if [[ -e $OMARCHY_TEST_CURSOR_KEYRING.broken ]]; then
  echo "secret-tool: Cannot autolaunch D-Bus without X11 \$DISPLAY" >&2
  exit 1
fi
[[ ${2:-} == "service" && ${3:-} == "cursor-credentials" && ${4:-} == "account" && ${5:-} == "cursor-user" ]] && (( $# == 5 )) || {
  echo "unexpected secret-tool args: $*" >&2
  exit 2
}
case $1 in
lookup)
  [[ -e $OMARCHY_TEST_CURSOR_KEYRING && ! -e $OMARCHY_TEST_CURSOR_KEYRING.locked ]] || exit 1
  printf '{"accessToken":"secret-cursor-token"}\n'
  ;;
clear)
  [[ -e $OMARCHY_TEST_CURSOR_KEYRING.stuck ]] || rm -f "$OMARCHY_TEST_CURSOR_KEYRING"
  ;;
*)
  echo "unexpected secret-tool command: $1" >&2
  exit 2
  ;;
esac
SH
chmod +x "$no_cli_bin/gum" "$cursor_keyring_bin/secret-tool"
export OMARCHY_TEST_CURSOR_KEYRING="$test_tmp/cursor-keyring"
export OMARCHY_TEST_GUM_LOG="$test_tmp/gum-log"

run_in_tty() {
  local out_file=$1
  shift
  /usr/bin/python3 - "$out_file" "$@" <<'PY'
import os, pty, select, subprocess, sys
out_file, cmd = sys.argv[1], sys.argv[2:]
master, slave = pty.openpty()
proc = subprocess.Popen(cmd, stdin=slave, stdout=slave, stderr=slave, close_fds=True)
os.close(slave)
chunks = []
while True:
  ready, _, _ = select.select([master], [], [], 0.1)
  if ready:
    try:
      data = os.read(master, 4096)
    except OSError:
      break
    if not data:
      break
    chunks.append(data)
  elif proc.poll() is not None:
    if select.select([master], [], [], 0)[0]:
      continue
    break
os.close(master)
with open(out_file, "wb") as handle:
  handle.write(b"".join(chunks).replace(b"\r\n", b"\n"))
sys.exit(proc.wait())
PY
}

echo '{"accessToken":"tok"}' >"$test_tmp/config/cursor/auth.json"
: >"$OMARCHY_TEST_BAR_LOG"
XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-removed" 2>&1 ||
  fail "removing Cursor works without cursor-agent installed" "$(cat "$test_tmp/cursor-removed")"
[[ ! -e $test_tmp/config/cursor/auth.json ]] &&
  grep -Fxq 'Forgot Cursor.' "$test_tmp/cursor-removed" &&
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Cursor without cursor-agent deletes auth.json and hides it" "$(cat "$test_tmp/cursor-removed" "$OMARCHY_TEST_BAR_LOG")"

echo '{"accessToken":"tok"}' >"$HOME/cursor\$literal.json"
touch "$OMARCHY_TEST_CURSOR_KEYRING"
: >"$OMARCHY_TEST_BAR_LOG"
literal="wrong" CURSOR_AUTH_PATH='~/cursor$literal.json' PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-custom" 2>&1 ||
  fail "removing Cursor expands ~ in CURSOR_AUTH_PATH without expanding env vars" "$(cat "$test_tmp/cursor-custom")"
[[ ! -e $HOME/cursor\$literal.json && -e $OMARCHY_TEST_CURSOR_KEYRING ]] &&
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "a file-based CURSOR_AUTH_PATH override deletes only that file and leaves the keyring alone" "$(cat "$test_tmp/cursor-custom")"
rm -f "$OMARCHY_TEST_CURSOR_KEYRING"

echo '{"storedIn":"os-secret-store"}' >"$test_tmp/config/cursor/auth.json"
: >"$OMARCHY_TEST_BAR_LOG"
if XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-no-secret-tool" 2>&1 ||
  ! grep -q "Couldn't check the keyring for Cursor's sign-in." "$test_tmp/cursor-no-secret-tool" ||
  [[ ! -e $test_tmp/config/cursor/auth.json ]] ||
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG"; then
  fail "Cursor keyring removal fails without secret-tool and leaves auth.json and visibility untouched" "$(cat "$test_tmp/cursor-no-secret-tool")"
fi

touch "$OMARCHY_TEST_CURSOR_KEYRING" "$OMARCHY_TEST_CURSOR_KEYRING.stuck"
: >"$OMARCHY_TEST_BAR_LOG"
if XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-keyring-stuck" 2>&1 ||
  ! grep -q "Couldn't clear Cursor's sign-in from the keyring." "$test_tmp/cursor-keyring-stuck" ||
  [[ ! -e $test_tmp/config/cursor/auth.json ]] ||
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG"; then
  fail "a stuck keyring fails Cursor removal without deleting auth.json or hiding Cursor" "$(cat "$test_tmp/cursor-keyring-stuck")"
fi
rm -f "$OMARCHY_TEST_CURSOR_KEYRING.stuck"

touch "$OMARCHY_TEST_CURSOR_KEYRING.locked"
: >"$OMARCHY_TEST_BAR_LOG"
if XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-keyring-locked" 2>&1 ||
  ! grep -Fxq "Couldn't access Cursor's sign-in in the keyring." "$test_tmp/cursor-keyring-locked" ||
  [[ ! -e $test_tmp/config/cursor/auth.json || ! -e $OMARCHY_TEST_CURSOR_KEYRING || -s $OMARCHY_TEST_BAR_LOG ]]; then
  fail "a canceled keyring unlock leaves Cursor's marker, sign-in and visibility intact" "$(cat "$test_tmp/cursor-keyring-locked")"
fi
rm -f "$OMARCHY_TEST_CURSOR_KEYRING.locked"

touch "$OMARCHY_TEST_CURSOR_KEYRING.broken"
: >"$OMARCHY_TEST_BAR_LOG"
if XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-keyring-broken" 2>&1 ||
  ! grep -q "Couldn't check the keyring for Cursor's sign-in." "$test_tmp/cursor-keyring-broken" ||
  [[ ! -e $test_tmp/config/cursor/auth.json ]] ||
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG"; then
  fail "an unreachable keyring fails Cursor removal when auth.json points to os-secret-store" "$(cat "$test_tmp/cursor-keyring-broken")"
fi
rm -f "$OMARCHY_TEST_CURSOR_KEYRING.broken"

: >"$OMARCHY_TEST_BAR_LOG"
XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-keyring-ok" 2>&1 ||
  fail "removing Cursor clears its Secret Service entry and auth.json" "$(cat "$test_tmp/cursor-keyring-ok")"
[[ ! -e $OMARCHY_TEST_CURSOR_KEYRING && ! -e $test_tmp/config/cursor/auth.json ]] &&
  ! grep -q "secret-cursor-token" "$test_tmp/cursor-keyring-ok" &&
  grep -Fxq 'Forgot Cursor.' "$test_tmp/cursor-keyring-ok" &&
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Cursor clears the keyring entry and auth.json without printing the secret" "$(cat "$test_tmp/cursor-keyring-ok" "$OMARCHY_TEST_BAR_LOG")"

touch "$OMARCHY_TEST_CURSOR_KEYRING" "$OMARCHY_TEST_CURSOR_KEYRING.stuck"
: >"$OMARCHY_TEST_BAR_LOG"
if XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-leftover-stuck" 2>&1 ||
  ! grep -q "Couldn't clear Cursor's sign-in from the keyring." "$test_tmp/cursor-leftover-stuck" ||
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG"; then
  fail "a stuck leftover Cursor keyring entry fails removal even when auth.json is already gone" "$(cat "$test_tmp/cursor-leftover-stuck")"
fi
rm -f "$OMARCHY_TEST_CURSOR_KEYRING.stuck"

: >"$OMARCHY_TEST_BAR_LOG"
XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="   " PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor-agent </dev/null >"$test_tmp/cursor-leftover-keyring" 2>&1 ||
  fail "removing Cursor clears a leftover keyring entry even when auth.json is already gone" "$(cat "$test_tmp/cursor-leftover-keyring")"
[[ ! -e $OMARCHY_TEST_CURSOR_KEYRING ]] &&
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "cursor-agent alias clears a leftover keyring entry and hides cursor" "$(cat "$test_tmp/cursor-leftover-keyring" "$OMARCHY_TEST_BAR_LOG")"

echo '{"storedIn":"os-secret-store"}' >"$HOME/cursor-custom-keyring.json"
touch "$OMARCHY_TEST_CURSOR_KEYRING"
: >"$OMARCHY_TEST_BAR_LOG"
CURSOR_AUTH_PATH='~/cursor-custom-keyring.json' PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-custom-keyring" 2>&1 ||
  fail "custom CURSOR_AUTH_PATH pointing to os-secret-store clears the keyring and auth file" "$(cat "$test_tmp/cursor-custom-keyring")"
[[ ! -e $OMARCHY_TEST_CURSOR_KEYRING && ! -e $HOME/cursor-custom-keyring.json ]] &&
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "custom CURSOR_AUTH_PATH with os-secret-store clears keyring, deletes auth file, and hides Cursor" "$(cat "$test_tmp/cursor-custom-keyring" "$OMARCHY_TEST_BAR_LOG")"

echo '{"accessToken":"tok"}' >"$test_tmp/config/cursor/auth.json"
touch "$OMARCHY_TEST_CURSOR_KEYRING.broken"
: >"$OMARCHY_TEST_BAR_LOG"
XDG_CONFIG_HOME="$test_tmp/config" CURSOR_AUTH_PATH="" PATH="$cursor_keyring_bin:$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >"$test_tmp/cursor-headless" 2>&1 ||
  fail "an unreachable keyring does not block file-based Cursor removal" "$(cat "$test_tmp/cursor-headless")"
[[ ! -e $test_tmp/config/cursor/auth.json ]] &&
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "file-based Cursor removal succeeds even when the keyring cannot be reached" "$(cat "$test_tmp/cursor-headless")"
rm -f "$OMARCHY_TEST_CURSOR_KEYRING.broken"

mkdir -p "$test_tmp/cursor-dir"
: >"$OMARCHY_TEST_BAR_LOG"
if CURSOR_AUTH_PATH="$test_tmp/cursor-dir" PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent cursor </dev/null >/dev/null 2>&1 ||
  [[ ! -d $test_tmp/cursor-dir ]] ||
  grep -qx 'omarchy.agents showAgent cursor false' "$OMARCHY_TEST_BAR_LOG"; then
  fail "a failing auth file deletion stops removal without hiding Cursor"
fi

echo '{"providers":{"meta":{"access_token":"tok"}}}' >"$HOME/muse-auth.json"
: >"$OMARCHY_TEST_BAR_LOG"
MUSE_AUTH_FILE="muse-auth.json" MUSE_AUTH_PATH='~/$MUSE_AUTH_FILE' PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent muse </dev/null >"$test_tmp/muse-removed" 2>&1 ||
  fail "removing Muse works without muse installed" "$(cat "$test_tmp/muse-removed")"
[[ ! -e $HOME/muse-auth.json ]] &&
  grep -Fxq 'Forgot Muse.' "$test_tmp/muse-removed" &&
  grep -qx 'omarchy.agents showAgent muse false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Muse without muse deletes its auth file and hides it" "$(cat "$test_tmp/muse-removed" "$OMARCHY_TEST_BAR_LOG")"

echo '{"providers":{"meta":{"access_token":"tok"}}}' >"$test_tmp/config/muse/auth.json"
: >"$OMARCHY_TEST_BAR_LOG"
XDG_CONFIG_HOME="$test_tmp/config" MUSE_AUTH_PATH="   " PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent muse </dev/null >"$test_tmp/muse-default" 2>&1 ||
  fail "whitespace-only MUSE_AUTH_PATH falls back to default auth.json" "$(cat "$test_tmp/muse-default")"
[[ ! -e $test_tmp/config/muse/auth.json ]] &&
  grep -qx 'omarchy.agents showAgent muse false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Muse with blank MUSE_AUTH_PATH deletes default auth.json and hides it" "$(cat "$test_tmp/muse-default" "$OMARCHY_TEST_BAR_LOG")"

: >"$OMARCHY_TEST_BAR_LOG"
XDG_CONFIG_HOME="$test_tmp/config" MUSE_AUTH_PATH="" PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent muse </dev/null >"$test_tmp/muse-absent" 2>&1 ||
  fail "removing Muse succeeds when auth.json is already absent" "$(cat "$test_tmp/muse-absent")"
grep -qx 'omarchy.agents showAgent muse false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Muse with no auth.json still hides it" "$(cat "$OMARCHY_TEST_BAR_LOG")"

: >"$OMARCHY_TEST_BAR_LOG"
PATH="$no_cli_bin:$ROOT/bin" \
  omarchy-agent-account-remove --yes --agent copilot </dev/null >"$test_tmp/copilot-removed" 2>&1 ||
  fail "removing Copilot works without copilot installed" "$(cat "$test_tmp/copilot-removed")"
grep -Fxq 'Hid Copilot.' "$test_tmp/copilot-removed" ||
  fail "removing Copilot without its CLI reports that it was hidden" "$(cat "$test_tmp/copilot-removed")"
grep -qx 'omarchy.agents showAgent copilot false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "removing Copilot without copilot hides it" "$(cat "$OMARCHY_TEST_BAR_LOG")"

: >"$OMARCHY_TEST_BAR_LOG"
: >"$OMARCHY_TEST_GUM_LOG"
set +e
OMARCHY_TEST_GUM_CONFIRM=1 PATH="$no_cli_bin:$ROOT/bin" \
  run_in_tty "$test_tmp/copilot-tty-decline" omarchy-agent-account-remove --agent copilot
decline_status=$?
set -e
(( decline_status == 130 )) &&
  grep -Fxq 'confirm Hide Copilot from the Agents panel?' "$OMARCHY_TEST_GUM_LOG" &&
  ! grep -qx 'omarchy.agents showAgent copilot false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "declining interactive Copilot hide exits 130 and hides nothing" "status=$decline_status gum=$(cat "$OMARCHY_TEST_GUM_LOG") bar=$(cat "$OMARCHY_TEST_BAR_LOG")"

: >"$OMARCHY_TEST_BAR_LOG"
: >"$OMARCHY_TEST_GUM_LOG"
OMARCHY_TEST_GUM_CONFIRM=0 PATH="$no_cli_bin:$ROOT/bin" \
  run_in_tty "$test_tmp/copilot-tty-hide" omarchy-agent-account-remove --agent copilot ||
  fail "confirming interactive Copilot hide succeeds" "$(cat "$test_tmp/copilot-tty-hide")"
grep -Fxq 'confirm Hide Copilot from the Agents panel?' "$OMARCHY_TEST_GUM_LOG" &&
  grep -Fxq 'Hid Copilot.' "$test_tmp/copilot-tty-hide" &&
  grep -qx 'omarchy.agents showAgent copilot false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "interactive Copilot hide prompts to hide, prints Hid Copilot., and hides it" "$(cat "$OMARCHY_TEST_GUM_LOG" "$test_tmp/copilot-tty-hide" "$OMARCHY_TEST_BAR_LOG")"

: >"$OMARCHY_TEST_BAR_LOG"
: >"$test_tmp/copilot-logouts"
printf '#!/bin/bash\necho "copilot $*" >>"%s"\n' "$test_tmp/copilot-logouts" >"$no_cli_bin/copilot"
chmod +x "$no_cli_bin/copilot"
if PATH="$no_cli_bin:$ROOT/bin" omarchy-agent-account-remove --yes --agent copilot </dev/null >/dev/null 2>"$test_tmp/copilot-tty" ||
  ! grep -q "in a terminal" "$test_tmp/copilot-tty" ||
  grep -qx 'omarchy.agents showAgent copilot false' "$OMARCHY_TEST_BAR_LOG"; then
  fail "removing Copilot with copilot installed still requires a terminal" "$(cat "$test_tmp/copilot-tty")"
fi

: >"$OMARCHY_TEST_BAR_LOG"
: >"$OMARCHY_TEST_GUM_LOG"
: >"$test_tmp/copilot-logouts"
OMARCHY_TEST_GUM_CONFIRM=0 PATH="$no_cli_bin:$ROOT/bin" \
  run_in_tty "$test_tmp/copilot-tty-logout" omarchy-agent-account-remove --agent copilot ||
  fail "removing Copilot in a terminal with copilot installed succeeds" "$(cat "$test_tmp/copilot-tty-logout")"
grep -Fxq "confirm Forget Copilot? You'd have to sign in again to add it back." "$OMARCHY_TEST_GUM_LOG" &&
  grep -Fxq 'copilot -i /logout' "$test_tmp/copilot-logouts" &&
  grep -Fxq 'Forgot Copilot.' "$test_tmp/copilot-tty-logout" &&
  grep -qx 'omarchy.agents showAgent copilot false' "$OMARCHY_TEST_BAR_LOG" ||
  fail "interactive Copilot logout prompts to forget, runs copilot -i /logout, prints Forgot Copilot., and hides it" "$(cat "$OMARCHY_TEST_GUM_LOG" "$test_tmp/copilot-logouts" "$test_tmp/copilot-tty-logout" "$OMARCHY_TEST_BAR_LOG")"
pass "removing Cursor, Muse, or Copilot without its CLI still forgets and hides it"

: >"$notifications"
OMARCHY_TEST_LOGIN_UUID=u-events OMARCHY_TEST_LOGIN_EMAIL=events@example.com \
  omarchy-agent-account-add --events claude Events </dev/null >"$test_tmp/events-output"
grep -qx "@@omarchy status Sign in as the account you're adding in the private window that opens." "$test_tmp/events-output" ||
  fail "--events reports progress as tagged lines" "$(cat "$test_tmp/events-output")"
grep -qx "@@omarchy done Added Events (events@example.com)." "$test_tmp/events-output" ||
  fail "--events reports the result as a tagged line" "$(cat "$test_tmp/events-output")"
grep -q "Claude Code is ready for more Tokens now flowing from Events account" "$notifications" ||
  fail "--events also notifies, in case the panel closed" "$(cat "$notifications")"
if OMARCHY_TEST_LOGIN_UUID=u-events OMARCHY_TEST_LOGIN_EMAIL=events@example.com \
  omarchy-agent-account-add --events claude Again </dev/null >"$test_tmp/events-dup" 2>&1; then
  fail "--events fails a duplicate"
fi
grep -q "^@@omarchy error That's Events" "$test_tmp/events-dup" || fail "--events reports a failure as a tagged line" "$(cat "$test_tmp/events-dup")"
pass "--events reports progress and results for the panel"

# An account that's added but can't be made active says so, rather than
# claiming tokens now flow from it.
: >"$notifications"
cat >"$mock_bin/omarchy-agent-account-state" <<SH
#!/bin/bash
[[ \$1 == use ]] && exit 1
exec "$ROOT/bin/omarchy-agent-account-state" "\$@"
SH
chmod +x "$mock_bin/omarchy-agent-account-state"
OMARCHY_TEST_LOGIN_UUID=u-stuck OMARCHY_TEST_LOGIN_EMAIL=stuck@example.com \
  omarchy-agent-account-add --events claude Stuck </dev/null >"$test_tmp/stuck-output"
rm "$mock_bin/omarchy-agent-account-state"
grep -qx "@@omarchy done Added Stuck (stuck@example.com), but couldn't switch new sessions to it." "$test_tmp/stuck-output" ||
  fail "an added account that can't be selected says so" "$(cat "$test_tmp/stuck-output")"
! grep -q "ready for more" "$notifications" || fail "an added account that can't be selected isn't announced as ready" "$(cat "$notifications")"
pass "an added account that can't be selected says so"

# A CLI that isn't installed isn't on PATH, though a dispatcher an earlier test
# wrote may be. The package installs before the login, through polkit since the
# panel has no terminal, rather than silently inside it. Only the mocks the add
# needs are on this PATH, not the mock Codex itself.
lazy_data="$test_tmp/lazy-mise"
lazy_bin="$test_tmp/lazy-bin"
lazy_pkexec="$test_tmp/lazy-pkexec"
lazy_path="$lazy_pkexec:$pkg_bin:$HOME/.local/state/omarchy/agent-accounts/bin:$lazy_bin:$ROOT/cmd/omarchy-agents/build:$ROOT/bin:$system_bin"
mkdir -p "$lazy_bin" "$lazy_pkexec"
for helper in omarchy-notification-send omarchy-agent-usage-update omarchy-default-agent omarchy-launch-browser; do
  ln -s "$mock_bin/$helper" "$lazy_bin/$helper"
done
ln -s /usr/bin/true "$lazy_bin/herdr"
cat >"$lazy_bin/mise" <<SH
#!/bin/bash
[[ \${0##*/} == "mise" && \$1 == "which" ]] && exit 0
echo "run codex \$1" >>"$test_tmp/lazy-log"
exec "$mock_bin/codex" "\$@"
SH
cat >"$lazy_pkexec/pkexec" <<SH
#!/bin/bash
echo "pkexec \$*" >>"$test_tmp/lazy-log"
if [[ -n \${OMARCHY_TEST_INSTALL_HANGS:-} ]]; then
  echo \$\$ >"\$OMARCHY_TEST_INSTALL_HANGS"
  exec sleep 30
fi
[[ -z \${OMARCHY_TEST_INSTALL_FAILS:-} ]] || exit 1
ln -s "$lazy_bin/mise" "$lazy_bin/codex"
SH
# The package is there once the mock install has put Codex on PATH.
cat >"$lazy_pkexec/omarchy-pkg-present" <<SH
#!/bin/bash
[[ -e $lazy_bin/codex ]]
SH
chmod +x "$lazy_bin/mise" "$lazy_pkexec/pkexec" "$lazy_pkexec/omarchy-pkg-present"

add_lazy() {
  PATH="$lazy_path" MISE_DATA_DIR="$lazy_data" omarchy-agent-account-add --events codex "$@" </dev/null
}

if OMARCHY_TEST_INSTALL_FAILS=1 add_lazy Lazy >"$test_tmp/lazy-failed" 2>&1; then
  fail "a CLI install that fails stops the add"
fi
grep -qx "@@omarchy error Installing the Codex CLI didn't finish." "$test_tmp/lazy-failed" ||
  fail "a failed CLI install is reported as a tagged error" "$(cat "$test_tmp/lazy-failed")"
grep -q "^run codex" "$test_tmp/lazy-log" && fail "a failed CLI install never starts the login" "$(cat "$test_tmp/lazy-log")"

OMARCHY_TEST_INSTALL_HANGS="$test_tmp/install.pid" PATH="$lazy_path" MISE_DATA_DIR="$lazy_data" \
  omarchy-agent-account-add --events codex Slow </dev/null >/dev/null 2>&1 &
adding=$!
for _ in {1..30}; do
  [[ -s $test_tmp/install.pid ]] && break
  sleep 0.1
done
# Cancel ends the add at once. The install itself runs as root once polkit
# lets it, and pacman is left to finish rather than cut off mid-transaction.
kill -TERM "$adding"
for _ in {1..20}; do
  kill -0 "$adding" 2>/dev/null || break
  sleep 0.1
done
cancelled=true
kill -0 "$adding" 2>/dev/null && cancelled=false
# Left running, the add would outlive the test and reach the real notifier.
kill "$(cat "$test_tmp/install.pid")" "$adding" 2>/dev/null
wait "$adding" 2>/dev/null || true
[[ $cancelled == "true" ]] || fail "cancelling ends the add during a CLI install"
grep -q "^run codex" "$test_tmp/lazy-log" && fail "a cancelled install never starts the login" "$(cat "$test_tmp/lazy-log")"

: >"$test_tmp/lazy-log"
OMARCHY_TEST_LOGIN_UUID=u-lazy OMARCHY_TEST_LOGIN_EMAIL=lazy@example.com add_lazy Lazy >"$test_tmp/lazy-output" 2>&1 ||
  fail "adding an account installs its CLI first" "$(cat "$test_tmp/lazy-output")"
[[ $(grep '^@@omarchy \(status\|install\)' "$test_tmp/lazy-output" | head -2) == "@@omarchy install $(omarchy-i18n agents.installingCli Codex)"$'\n'"@@omarchy status $(omarchy-i18n agents.signInPrivate)" ]] ||
  fail "a CLI install is reported before the sign-in" "$(cat "$test_tmp/lazy-output")"
# Through the packaged helper when it's installed, pacman itself until then.
[[ $(cat "$test_tmp/lazy-log") == @($'pkexec /usr/bin/omarchy-pkg-add-curated openai-codex\nrun codex login'|$'pkexec /usr/bin/pacman -S --noconfirm --needed -- openai-codex\nrun codex login') ]] ||
  fail "the CLI's package is installed before its login runs" "$(cat "$test_tmp/lazy-log")"
grep -qx "@@omarchy done Added Lazy (lazy@example.com)." "$test_tmp/lazy-output" ||
  fail "a sign-in after an install finishes as usual" "$(cat "$test_tmp/lazy-output")"

# Installed, by Omarchy or some other way: it signs in directly.
: >"$test_tmp/lazy-log"
OMARCHY_TEST_LOGIN_UUID=u-lazy-2 OMARCHY_TEST_LOGIN_EMAIL=lazy2@example.com add_lazy Lazier >"$test_tmp/lazy-again" 2>&1 ||
  fail "an installed CLI signs in directly" "$(cat "$test_tmp/lazy-again")"
rm "$lazy_bin/codex"
# One the user's own mise config asks for counts too.
mkdir -p "$lazy_data/shims"
ln -s "$lazy_bin/mise" "$lazy_data/shims/codex"
OMARCHY_TEST_LOGIN_UUID=u-lazy-3 OMARCHY_TEST_LOGIN_EMAIL=lazy3@example.com \
  PATH="$lazy_path:$lazy_data/shims" MISE_DATA_DIR="$lazy_data" omarchy-agent-account-add --events codex Mised </dev/null >>"$test_tmp/lazy-again" 2>&1 ||
  fail "a CLI from the user's own mise signs in directly" "$(cat "$test_tmp/lazy-again")"
rm "$lazy_data/shims/codex"
grep -q "^@@omarchy install" "$test_tmp/lazy-again" && fail "an installed CLI isn't installed again" "$(cat "$test_tmp/lazy-again")"
grep -q "^pkexec" "$test_tmp/lazy-log" && fail "an installed CLI isn't installed again" "$(cat "$test_tmp/lazy-log")"
pass "a missing CLI is installed, with a way to cancel, before its sign-in"

# ------------------------------------------------------------------- reauth

: >"$OMARCHY_TEST_BROWSER_LOG"
before=$(omarchy-agent-account-list claude --json | jq '.[0].accounts | length')
omarchy-agent-account-use claude main >/dev/null
rm -f "$accounts/claude/events/.credentials.json"
OMARCHY_TEST_LOGIN_UUID=u-events OMARCHY_TEST_LOGIN_EMAIL=events@example.com \
  omarchy-agent-account-add --events --reauth events claude </dev/null >"$test_tmp/reauth-output"
grep -qx "@@omarchy done Signed in to Claude again." "$test_tmp/reauth-output" || fail "--reauth reports the sign-in" "$(cat "$test_tmp/reauth-output")"
grep "ready again" "$notifications" | grep -qv -- "--exec" || fail "--reauth of an account sessions don't use offers no click to start the agent" "$(cat "$notifications")"
[[ -s $accounts/claude/events/.credentials.json ]] || fail "--reauth signs in to the account's own home"
[[ $(omarchy-agent-account-list claude --json | jq '.[0].accounts | length') == "$before" ]] || fail "--reauth adds no account"
grep -qx -- "--private https://claude.com/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" || fail "--reauth of an added account uses a private window"

# The account sessions use signs in again in ~/.claude, where its login is,
# and still in a private window: the normal browser is the primary's.
omarchy-agent-account-use claude events >/dev/null
: >"$OMARCHY_TEST_BROWSER_LOG"
rm -f "$HOME/.claude/.credentials.json"
OMARCHY_TEST_LOGIN_UUID=u-events OMARCHY_TEST_LOGIN_EMAIL=events@example.com \
  omarchy-agent-account-add --reauth events claude </dev/null >/dev/null
[[ -s $HOME/.claude/.credentials.json && $(claude_account) == u-events && $(jq -c .mcpServers "$HOME/.claude.json") != null && ! -e $HOME/.claude/.claude.json && ! -e $accounts/claude/events/.credentials.json ]] ||
  fail "--reauth of the seated account signs in to ~/.claude itself"
grep -qx -- "--private https://claude.com/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" || fail "--reauth of a seated added account still uses a private window"
[[ -z $(ls -A "$accounts/claude/.pending") ]] || fail "--reauth leaves no scratch home behind"

# Whoever signs in in the private window would become every running session's
# account, so it has to be the account being signed in again.
if OMARCHY_TEST_LOGIN_UUID=u-stranger OMARCHY_TEST_LOGIN_EMAIL=stranger@example.com \
  omarchy-agent-account-add --reauth events claude </dev/null >"$test_tmp/wrong-reauth" 2>&1; then
  fail "--reauth as another account is refused"
fi
grep -q "That's stranger@example.com, not Events" "$test_tmp/wrong-reauth" && [[ $(claude_account) == u-events ]] ||
  fail "--reauth as another account says so and leaves ~/.claude alone" "$(cat "$test_tmp/wrong-reauth")"

# --reauth without an account is a mistake, not a request to add one.
: >"$OMARCHY_TEST_BROWSER_LOG"
before=$(omarchy-agent-account-list claude --json | jq '.[0].accounts | length')
for args in "--reauth" "--reauth --events"; do
  # shellcheck disable=SC2086
  if OMARCHY_TEST_LOGIN_UUID=u-stray OMARCHY_TEST_LOGIN_EMAIL=stray@example.com \
    omarchy-agent-account-add $args </dev/null >/dev/null 2>&1; then
    fail "--reauth needs an account: $args"
  fi
done
[[ $(omarchy-agent-account-list claude --json | jq '.[0].accounts | length') == "$before" && ! -s $OMARCHY_TEST_BROWSER_LOG ]] ||
  fail "--reauth without an account adds nothing and opens no sign-in"
pass "--reauth without an account is refused"

: >"$OMARCHY_TEST_BROWSER_LOG"
OMARCHY_TEST_LOGIN_UUID=u-main OMARCHY_TEST_LOGIN_EMAIL=me@example.com \
  omarchy-agent-account-add --reauth main claude </dev/null >/dev/null
grep -qx "default https://claude.com/oauth/authorize" "$OMARCHY_TEST_BROWSER_LOG" || fail "--reauth of the primary uses the normal browser"
[[ $(jq -r .oauthAccount.accountUuid "$parked/.claude.json") == u-main && $(claude_account) == u-events ]] ||
  fail "--reauth of the primary signs in where its login waits, leaving ~/.claude alone"

if omarchy-agent-account-add --reauth nobody claude </dev/null >/dev/null 2>&1; then
  fail "--reauth of an unknown account fails"
fi
pass "--reauth signs an existing account in again where it lives"

# ------------------------------------------------------------------- cancel

# Cancelling from the panel stops a login that's waiting on the browser, right
# away, and leaves no half-made account behind.
OMARCHY_TEST_LOGIN_HANGS="$test_tmp/login.pid" omarchy-agent-account-add --events claude Slow </dev/null >/dev/null 2>&1 &
adding=$!
for _ in {1..40}; do
  [[ -s $test_tmp/login.pid ]] && break
  sleep 0.05
done
started=$(date +%s)
kill -TERM "$adding"
wait "$adding" || true
(( $(date +%s) - started < 3 )) || fail "cancelling stops a waiting login at once"
login_pid=$(cat "$test_tmp/login.pid")
for _ in {1..20}; do
  kill -0 "$login_pid" 2>/dev/null || break
  sleep 0.1
done
if kill -0 "$login_pid" 2>/dev/null; then
  kill "$login_pid"
  fail "cancelling stops the login itself"
fi
[[ -z $(ls -A "$accounts/claude/.pending") ]] || fail "cancelling leaves no half-made account"
pass "cancelling a sign-in stops the login and cleans up"

# ------------------------------------------------------- Claude's two sign-ins

# The desktop app needs a sign-in of its own, so a first one says so up front
# and its card becomes the way on to the app. An app that's already signed in
# is only offered, and a sign-in that fails takes its own down.
two="$test_tmp/two"
mkdir -p "$two/bin"
printf '#!/bin/bash\nexit 0\n' >"$two/bin/omarchy-pkg-present"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$OMARCHY_TEST_NOTIFICATIONS"\n[[ $1 != -p ]] || echo 7\n' >"$two/bin/omarchy-notification-send"
printf '#!/bin/bash\nprintf "shell %%s\\n" "$*" >>"$OMARCHY_TEST_NOTIFICATIONS"\n' >"$two/bin/omarchy-shell"
chmod +x "$two/bin/"*
first_sign_in() {
  : >"$notifications"
  mkdir -p "$two/$1/.claude" "$two/$1/.config/Claude"
  [[ -z ${3:-} ]] || sqlite3 "$two/$1/.config/Claude/Cookies" "CREATE TABLE cookies (name TEXT); INSERT INTO cookies VALUES ('$3')"
  env -u XDG_CONFIG_HOME HOME="$two/$1" XDG_STATE_HOME="$two/$1/state" PATH="$two/bin:$PATH" OMARCHY_TEST_LOGIN_UUID="$2" \
    OMARCHY_TEST_LOGIN_EMAIL=two@example.com omarchy-agent-account-add --events claude </dev/null >/dev/null 2>&1
}
first_sign_in out u-two ajs_anonymous_id || fail "a first Claude sign-in with the app signed out finishes"
[[ $(head -1 "$notifications") == "-p "* ]] && grep -q -- "^-r 7 .*--action .* omarchy-agent-desktop claude --action .* --cli$" "$notifications" ||
  fail "the first sign-in's card becomes the way on to the desktop app" "$(cat "$notifications")"
first_sign_in in u-two sessionKey || fail "a first Claude sign-in with the app signed in finishes"
if grep -qE -- "^-p |^-r 7 " "$notifications"; then
  fail "a desktop app that's signed in needs no second step" "$(cat "$notifications")"
fi
grep -q -- "^--sticky .*--action .* omarchy-agent-desktop claude --action .* --cli$" "$notifications" ||
  fail "a signed-in desktop app is still offered beside the CLI" "$(cat "$notifications")"
if first_sign_in failed ""; then fail "a sign-in that doesn't finish fails"; fi
grep -q "^shell -q notifications dismissId 7$" "$notifications" || fail "a failed sign-in takes its card down" "$(cat "$notifications")"
pass "a first Claude sign-in leads on to the desktop app's"

# Grok has two apps, each with a sign-in of its own. The card offers the
# ones still signed out, and opening one leaves a card for the other.
grok_sign_in() {
  : >"$notifications"
  env -u XDG_CONFIG_HOME HOME="$two/$1" XDG_STATE_HOME="$two/$1/state" PATH="$two/bin:$PATH" \
    omarchy-agent-account-add --events grok </dev/null >/dev/null 2>&1
}
build_signed_in() {
  mkdir -p "$two/$1/.config/Cursor/User/globalStorage"
  sqlite3 "$two/$1/.config/Cursor/User/globalStorage/state.vscdb" \
    "CREATE TABLE ItemTable (key TEXT, value BLOB); INSERT INTO ItemTable VALUES ('cursorAuth/accessToken', 'token')"
}
bot_account() {
  mkdir -p "$two/$1/.config/Grok Bot"
  jq -n --argjson active "$2" '{"cursor-accounts": ({active: $active, accounts: {}} | tojson)}' >"$two/$1/.config/Grok Bot/sand-secrets.json"
}
mkdir -p "$two"/grok-{out,build,in}
bot_account grok-out null
grok_sign_in grok-out || fail "a first Grok sign-in with both apps signed out finishes"
grep -q -- "^-r 7 .* omarchy-agent-grok-step cursor grok-bot --action .* omarchy-agent-grok-step grok-bot cursor --action .* --cli$" "$notifications" ||
  fail "a first Grok sign-in leads on to both apps" "$(cat "$notifications")"
build_signed_in grok-build
grok_sign_in grok-build || fail "a first Grok sign-in with Grok Build signed in finishes"
! grep -q "grok-step cursor" "$notifications" &&
  grep -q -- "^-r 7 .* omarchy-agent-grok-step grok-bot --action .* --cli$" "$notifications" ||
  fail "a Grok app that's signed in isn't offered" "$(cat "$notifications")"
build_signed_in grok-in
bot_account grok-in '"me"'
grok_sign_in grok-in || fail "a first Grok sign-in with both apps signed in finishes"
if grep -qE -- "^-p |^-r 7 " "$notifications"; then
  fail "Grok apps that are signed in need no more steps" "$(cat "$notifications")"
fi
pass "a first Grok sign-in leads on to the apps still signed out"

printf '#!/bin/bash\n[[ $1 != -p ]] || exit 1\necho "$*" >>"$OMARCHY_TEST_NOTIFICATIONS"\n' >"$two/bin/omarchy-notification-send"
grok_sign_in grok-retry && grep -q -- "^--sticky .*grok-step cursor grok-bot --action .*grok-step grok-bot cursor" "$notifications" ||
  fail "a missed first notification still offers both Grok apps" "$(cat "$notifications")"
first_sign_in claude-retry u-two && grep -qF "$(omarchy-i18n agents.appNeedsLogin "Claude Desktop")" "$notifications" ||
  fail "a missed first notification still explains the Claude Desktop login" "$(cat "$notifications")"
pass "desktop sign-in guidance survives a failed first notification"

printf '#!/bin/bash\nexit 1\n' >"$two/bin/omarchy-notification-send"
printf '#!/bin/bash\necho "$*"\n' >"$two/bin/omarchy-launch-app"
chmod +x "$two/bin/omarchy-launch-app"
[[ $(PATH="$two/bin:$PATH" omarchy-agent-grok-step cursor grok-bot) == "-- gtk-launch cursor.desktop" ]] ||
  fail "Grok Build opens even when the Grok Bot notification fails"
pass "a failed follow-up notification still opens the chosen Grok app"

# ------------------------------------------------------------------ one account

# With one account, the usage record keeps its limits at the top level, and
# the list still shows them.
solo="$test_tmp/solo"
mkdir -p "$solo/omarchy/agents/usage"
echo '{"id":"claude","limits":[{"label":"Session (5-hour)","percent":0.4,"resetsAt":""}]}' >"$solo/omarchy/agents/usage/claude.json"
[[ $(XDG_STATE_HOME="$solo" omarchy-agent-account-list claude --json | jq -c '.[0].accounts[0].limits[0].percent') == "0.4" ]] ||
  fail "a single account's limits are listed from the record's top level"
pass "a single account's limits are listed"

# ------------------------------------------------------------- signed out

# A login that's gone is gone, whatever the registry remembered about it.
rm -f "$HOME/.codex/auth.json"
[[ $(omarchy-agent-account-add --check | grep '^codex ') == "codex first" ]] ||
  fail "a signed-out primary counts as a first sign-in again" "$(omarchy-agent-account-add --check)"
pass "a signed-out account no longer counts as signed in"

# --------------------------------------------------------------- refresh

# A home signed in to someone else since it was added is saved as who it is
# now, which is what the usage records name it by.
omarchy-agent-account-use claude main >/dev/null
jq '.oauthAccount.emailAddress = "switched@example.com"' "$accounts/claude/events/.claude.json" >"$test_tmp/switched.json"
mv "$test_tmp/switched.json" "$accounts/claude/events/.claude.json"
omarchy-agent-account-state refresh claude
[[ $(jq -r '.accounts[] | select(.id == "events") | .email' "$accounts/claude.json") == "switched@example.com" ]] ||
  fail "refresh saves who each home is signed in as now"
pass "refresh saves who each home is signed in as now"

# A first sign-in for Claude, Codex, and Gemini installs the desktop app along
# with the CLI, in one transaction followed in the install notification, before
# the browser opens. Where the app isn't built, the CLI installs by itself.
for not_built in "" 1; do
  : >"$test_tmp/lazy-log"
  : >"$notifications"
  rm -f "$lazy_bin/codex"
  cat >"$lazy_pkexec/pkexec" <<SH
#!/bin/bash
echo "pkexec \$*" >>"$test_tmp/lazy-log"
ln -s "$lazy_bin/mise" "$lazy_bin/codex"
SH
  (
    export HOME="$test_tmp/first-home$not_built" XDG_STATE_HOME="$test_tmp/first-state$not_built" OMARCHY_TEST_NOT_BUILT=$not_built
    export XDG_DATA_HOME="$HOME/.local/share" XDG_DATA_DIRS="$test_tmp/no-data"
    mkdir -p "$HOME/.codex" "$XDG_DATA_HOME/applications"
    [[ -n $not_built ]] || touch "$XDG_DATA_HOME/applications/chatgpt.desktop"
    OMARCHY_TEST_LOGIN_UUID=acct-fast OMARCHY_TEST_LOGIN_EMAIL=fast@example.com add_lazy >"$test_tmp/first-output" 2>&1
  ) || fail "a panel first sign-in installs and signs in" "$(cat "$test_tmp/first-output")"
  packages="openai-codex openai-codex-desktop"
  [[ -z $not_built ]] || packages="openai-codex"
  grep '^pkexec' "$test_tmp/lazy-log" | grep -qE -- " $packages\$" && [[ $(grep -c '^pkexec' "$test_tmp/lazy-log") == 1 ]] ||
    fail "a first sign-in installs $packages at once" "$(cat "$test_tmp/lazy-log")"
  grep -qF -- "$(omarchy-i18n install.title Codex)" "$notifications" ||
    fail "a panel install is followed in the install notification" "$(cat "$notifications")"
  [[ $(grep -cF -- "$(omarchy-i18n install.ready Codex)" "$notifications") == 1 ]] || fail "only the sign-in says the agent is ready" "$(cat "$notifications")"
  grep -qx "@@omarchy done $(omarchy-i18n agents.signedIn Codex)" "$test_tmp/first-output" ||
    fail "a panel first sign-in completes after installing" "$(cat "$test_tmp/first-output")"
  pinned=$(HOME="$test_tmp/first-home$not_built" omarchy-dock pinned)
  if [[ -z $not_built ]]; then
    grep -qx "chatgpt" <<<"$pinned" || fail "a first sign-in keeps the desktop app in the dock" "$pinned"
    # Taken out of the dock, it stays out when another account is added.
    (
      export HOME="$test_tmp/first-home" XDG_STATE_HOME="$test_tmp/first-state"
      export XDG_DATA_HOME="$HOME/.local/share" XDG_DATA_DIRS="$test_tmp/no-data"
      omarchy-dock unpin chatgpt
      OMARCHY_TEST_LOGIN_UUID=acct-second OMARCHY_TEST_LOGIN_EMAIL=second@example.com add_lazy Second >"$test_tmp/second-output" 2>&1 ||
        fail "a second account signs in" "$(cat "$test_tmp/second-output")"
      ! omarchy-dock pinned | grep -qx "chatgpt" || fail "a second account leaves the dock alone"
    ) || exit 1
  else
    ! grep -qx "chatgpt" <<<"$pinned" || fail "an app that isn't installed isn't put in the dock" "$pinned"
  fi
done
pass "a first sign-in keeps the desktop app in the dock, and only then"
pass "a first sign-in installs the CLI and desktop app together, in the install notification"

# ------------------------------------------------------------ removing the primary

# In a home of its own, so the accounts above stay as they are.
(
  export HOME="$test_tmp/rm-home" XDG_STATE_HOME="$test_tmp/rm-state"
  accounts="$XDG_STATE_HOME/omarchy/agents/accounts"
  : >"$OMARCHY_TEST_BAR_LOG"
  mkdir -p "$HOME/.claude" "$HOME/.codex"
  echo '{"oauthAccount":{"accountUuid":"u-main","emailAddress":"me@example.com"},"theme":"dark"}' >"$HOME/.claude.json"
  echo '{"claudeAiOauth":{"refreshToken":"main"}}' >"$HOME/.claude/.credentials.json"
  echo '{}' >"$HOME/.claude/settings.json"
  OMARCHY_TEST_LOGIN_UUID=u-side OMARCHY_TEST_LOGIN_EMAIL=side@example.com omarchy-agent-account-add claude Side </dev/null >/dev/null
  # Signing in from a terminal shows an agent a removal hid, as the panel does.
  grep -qx 'omarchy.agents showAgent claude true' "$OMARCHY_TEST_BAR_LOG" ||
    fail "a sign-in from a terminal shows the agent in the panel again" "$(cat "$OMARCHY_TEST_BAR_LOG")"

  # Side is seated, so it takes over as primary where it is, and Main's
  # parked login goes.
  omarchy-agent-account-remove claude main </dev/null >/dev/null
  [[ $(jq -c '[.accounts[] | {id, home, primary}]' "$accounts/claude.json") == '[{"id":"side","home":"","primary":true}]' ]] ||
    fail "removing the primary makes the account in ~/.claude the primary" "$(cat "$accounts/claude.json")"
  [[ $(jq -r .oauthAccount.accountUuid "$HOME/.claude.json") == u-side && ! -e $accounts/claude/.primary && ! -e $accounts/claude/side ]] ||
    fail "removing the primary deletes its login and leaves the new primary's in ~/.claude"
  ! grep -q " false$" "$OMARCHY_TEST_BAR_LOG" || fail "removing one of several accounts keeps the agent on the panel"

  # An account named like another agent is still the default agent's.
  OMARCHY_TEST_LOGIN_UUID=u-cursor OMARCHY_TEST_LOGIN_EMAIL=cursor@example.com omarchy-agent-account-add claude Cursor </dev/null >/dev/null
  # The panel names the agent outright, and means Cursor itself.
  omarchy-agent-account-remove --yes --agent cursor </dev/null >/dev/null
  [[ $(jq -c '[.accounts[].id]' "$accounts/claude.json") == '["side","cursor"]' && $(cat "$OMARCHY_TEST_LOGOUTS") == "cursor-agent logout" ]] ||
    fail "--agent cursor signs Cursor out and leaves the account named cursor" "$(cat "$accounts/claude.json" "$OMARCHY_TEST_LOGOUTS" 2>/dev/null)"
  : >"$OMARCHY_TEST_LOGOUTS"
  : >"$OMARCHY_TEST_BAR_LOG"
  omarchy-agent-account-remove cursor </dev/null >/dev/null
  [[ $(jq -c '[.accounts[].id]' "$accounts/claude.json") == '["side"]' && ! -s $OMARCHY_TEST_LOGOUTS ]] ||
    fail "remove <name> takes the default agent's account by that name before another agent" "$(cat "$accounts/claude.json" "$OMARCHY_TEST_LOGOUTS" 2>/dev/null)"

  # An account file that can't be read stops the sign-out before the login goes.
  cp "$HOME/.claude.json" "$test_tmp/claude-json"
  echo '{' >"$HOME/.claude.json"
  if omarchy-agent-account-remove claude side </dev/null >/dev/null 2>&1 || [[ ! -e $HOME/.claude/.credentials.json ]]; then
    fail "an unreadable ~/.claude.json fails the removal and keeps the login"
  fi
  mv "$test_tmp/claude-json" "$HOME/.claude.json"

  # The only account left is signed out here, and everything else stays.
  omarchy-agent-account-remove claude side </dev/null >/dev/null
  [[ ! -e $HOME/.claude/.credentials.json && $(jq -c '{oauthAccount, theme}' "$HOME/.claude.json") == '{"oauthAccount":null,"theme":"dark"}' && -f $HOME/.claude/settings.json ]] ||
    fail "removing the only account signs ~/.claude out and keeps the rest" "$(cat "$HOME/.claude.json")"
  grep -qx 'omarchy.agents showAgent claude false' "$OMARCHY_TEST_BAR_LOG" ||
    fail "removing the only account hides the agent" "$(cat "$OMARCHY_TEST_BAR_LOG")"

  # Codex keeps every login in its own home, so the new primary's moves in.
  CODEX_HOME="$HOME/.codex" OMARCHY_TEST_LOGIN_UUID=c-main OMARCHY_TEST_LOGIN_EMAIL=me@example.com codex login >/dev/null
  OMARCHY_TEST_LOGIN_UUID=c-side OMARCHY_TEST_LOGIN_EMAIL=side@example.com omarchy-agent-account-add codex Side </dev/null >/dev/null
  # A session started as the primary keeps its login until it quits.
  codex --hold >/dev/null 2>&1 &
  session=$!
  if omarchy-agent-account-remove codex main </dev/null >/dev/null 2>&1 || [[ $(jq -r .tokens.account_id "$HOME/.codex/auth.json") != c-main ]]; then
    fail "a session running as the Codex primary blocks replacing its login"
  fi
  kill "$session"; wait "$session" 2>/dev/null || true

  # A registry that can't be saved leaves the next primary's login in its own
  # home as well, so trying again still finds it.
  run_agents_go_test ./accounts '^TestCodexPromoteSaveFailurePreservesLogin$' "a failed save while promoting keeps the next primary's login"
  omarchy-agent-account-remove codex main </dev/null >/dev/null
  [[ $(jq -r .tokens.account_id "$HOME/.codex/auth.json") == c-side && ! -e $accounts/codex/side ]] ||
    fail "removing the Codex primary moves the next account's login into ~/.codex"
  [[ $(omarchy-agent-account-exec codex) == "codex home=default args=" ]] || fail "Codex sessions start in ~/.codex as the new primary"
)
pass "any account can be removed, the primary handing its role on"

# ------------------------------------------------------------- Gemini (agy)

# Gemini keeps one sign-in per machine, in the keyring. An added account signs
# in with HOME set to its own home and the keyring out of reach, through the
# normal browser opened as the person; switching moves sign-ins in and out of
# the keyring and agy's file, and only while no agy runs.
(
  export HOME="$test_tmp/agy-home" XDG_STATE_HOME="$test_tmp/agy-state" OMARCHY_TEST_KEYRING="$test_tmp/agy-keyring"
  mkdir -p "$HOME"
  accounts="$XDG_STATE_HOME/omarchy/agents/accounts"
  live_file="$HOME/.gemini/antigravity-cli/antigravity-oauth-token"
  keyring="$OMARCHY_TEST_KEYRING.antigravity"
  : >"$OMARCHY_TEST_BROWSER_LOG"
  : >"$OMARCHY_TEST_BROWSER_LOG.home"

  [[ $(omarchy-agent-account-add --check | grep '^agy ') == "agy first" ]] || fail "a machine without Gemini adds its first account"
  OMARCHY_TEST_LOGIN_UUID=g-main OMARCHY_TEST_LOGIN_EMAIL=main@example.com omarchy-agent-account-add agy </dev/null >/dev/null
  grep -q at-g-main "$keyring" && [[ ! -s $OMARCHY_TEST_BROWSER_LOG ]] || fail "the first Gemini account signs in to the keyring, in the normal browser"
  [[ $(omarchy-agent-account-add --check | grep '^agy ') == "agy additional" ]] || fail "a signed-in Gemini adds another account next"
  pass "the first Gemini account signs in where agy always looks"

  OMARCHY_TEST_LOGIN_UUID=g-work OMARCHY_TEST_LOGIN_EMAIL=work@example.com omarchy-agent-account-add agy Work </dev/null >"$test_tmp/agy-add" 2>&1 ||
    fail "adding a second Gemini account" "$(cat "$test_tmp/agy-add")"
  grep -qx -- "https://accounts.google.com/o/oauth2/auth" "$OMARCHY_TEST_BROWSER_LOG" && grep -qx "$HOME" "$OMARCHY_TEST_BROWSER_LOG.home" ||
    fail "an added Gemini account signs in through the normal browser opened as the person" "$(cat "$OMARCHY_TEST_BROWSER_LOG" "$OMARCHY_TEST_BROWSER_LOG.home")"
  # Like any added account, it's the one agy uses next.
  grep -q at-g-work "$keyring" && grep -q at-g-work "$live_file" || fail "the added Gemini account is seated in the keyring and agy's file"
  grep -q at-g-main "$accounts/agy/.primary/.gemini/antigravity-cli/antigravity-oauth-token" && ! compgen -G "$accounts/agy/work/.gemini/antigravity-cli/antigravity-oauth-token*" >/dev/null ||
    fail "Main waits in its own home while Work is seated, and Work's sign-in is kept in one place"
  grep -qx "Gemini now uses Work." "$test_tmp/agy-add" || fail "adding says agy now uses the new account" "$(cat "$test_tmp/agy-add")"
  [[ $(omarchy-agent-account-list agy --json | jq -r '.[0].accounts | map(.label + "=" + .email) | join(",")') == "Main=main@example.com,Work=work@example.com" ]] ||
    fail "both Gemini accounts are listed" "$(omarchy-agent-account-list agy --json)"
  [[ -z $(omarchy-agent-account-state home agy) && ! -e $OMARCHY_TEST_KEYRING.antigravity-unified ]] ||
    fail "agy still starts in the person's own HOME, and no keyring entry agy doesn't use appears"
  pass "an added Gemini account signs in through the normal browser and becomes the one agy uses"

  : >"$OMARCHY_TEST_BROWSER_LOG"
  : >"$OMARCHY_TEST_BROWSER_LOG.home"
  OMARCHY_TEST_LOGIN_UUID=g-main OMARCHY_TEST_LOGIN_EMAIL=main@example.com omarchy-agent-account-add --reauth :primary agy </dev/null >/dev/null
  grep -qx -- "https://accounts.google.com/o/oauth2/auth" "$OMARCHY_TEST_BROWSER_LOG" && grep -qx "$HOME" "$OMARCHY_TEST_BROWSER_LOG.home" ||
    fail "renewing the primary Gemini account signs in through the normal browser opened as the person" "$(cat "$OMARCHY_TEST_BROWSER_LOG" "$OMARCHY_TEST_BROWSER_LOG.home")"
  grep -q at-g-work "$keyring" || fail "renewing the primary Gemini account leaves the seated account alone"
  pass "renewing the primary Gemini account opens the normal browser"

  if OMARCHY_TEST_LOGIN_UUID=g-work OMARCHY_TEST_LOGIN_EMAIL=work@example.com omarchy-agent-account-add agy Again </dev/null >/dev/null 2>&1; then
    fail "the same Google account isn't added twice"
  fi
  grep -q at-g-work "$keyring" || fail "a refused duplicate leaves the seated sign-in alone"
  pass "the same Google account isn't added twice"

  # A running agy read its sign-in when it started and keeps it, so the switch
  # goes ahead, but the account it may still be on can't be removed under it.
  (exec -a agy sleep 30) &
  running=$!
  # Ready once the child runs as agy, not after a guess at how long that takes.
  for _ in {1..100}; do
    [[ $(tr '\0' ' ' </proc/$running/cmdline 2>/dev/null) == agy* ]] && break
    sleep 0.05
  done
  [[ $(tr '\0' ' ' </proc/$running/cmdline) == agy* ]] || fail "the stand-in agy never started"
  said=$(omarchy-agent-account-use agy main 2>&1) || fail "a running agy doesn't hold a Gemini switch back: $said"
  [[ $said == *"$(jq -r '."agents.runningKeepTheirs"' "$OMARCHY_PATH/default/i18n/en/cli.json")"* ]] || fail "a switch past a running agy says running sessions keep their account"
  for gone in main work; do
    if omarchy-agent-account-remove agy "$gone" </dev/null >/dev/null 2>&1; then
      fail "no Gemini account is removed while an agy may still use it ($gone)"
    fi
  done
  kill "$running" 2>/dev/null; wait "$running" 2>/dev/null || true
  [[ $(omarchy-agent-account-state registry agy | jq '.accounts | length') == 2 ]] || fail "a refused removal keeps the account"
  pass "a running agy lets a Gemini switch through, but no removal of an account it may be on"

  grep -q at-g-main "$keyring" && grep -q at-g-main "$live_file" && grep -q at-g-work "$accounts/agy/work/.gemini/antigravity-cli/antigravity-oauth-token" ||
    fail "switching seats Main in the keyring and agy's file, and parks Work in its own home"
  omarchy-agent-account-use agy work >/dev/null
  grep -q at-g-work "$keyring" || fail "switching back seats Work"
  pass "switching Gemini accounts moves sign-ins in and out of agy's one place"

  # A keyring that can't be asked, or that holds two different sign-ins, says
  # nothing sure about the seated one, so no switch overwrites it.
  # With no file beside it, a keyring that times out and then recovers must
  # not read as no sign-in.
  mv "$live_file" "$test_tmp/agy-live-file"
  for flaky in "0 1" "1 1"; do
    echo "$flaky" >"$OMARCHY_TEST_KEYRING.flaky"
    if omarchy-agent-account-use agy main >/dev/null 2>&1; then
      fail "a keyring that can't be asked stops a Gemini switch ($flaky)"
    fi
  done
  rm -f "$OMARCHY_TEST_KEYRING.flaky"
  mv "$test_tmp/agy-live-file" "$live_file"
  echo '{"token":{"refresh_token":"rt-other"}}' >"$OMARCHY_TEST_KEYRING.antigravity-unified"
  if omarchy-agent-account-use agy main >/dev/null 2>&1; then
    fail "two different Gemini sign-ins in the keyring stop a switch"
  fi
  rm "$OMARCHY_TEST_KEYRING.antigravity-unified"
  grep -q at-g-work "$keyring" && grep -q at-g-main "$accounts/agy/.primary/.gemini/antigravity-cli/antigravity-oauth-token" ||
    fail "a stopped Gemini switch keeps both sign-ins"
  pass "a keyring that can't be read surely stops a Gemini switch, losing nothing"

  # Entries agy's two versions signed in to the same account each, with their
  # own tokens, are one account: the switch goes ahead and keeps the fresher.
  jq -c '.token.refresh_token = "rt-g-work-again" | .token.access_token = "at-g-work-fresh" | .token.expiry = 4102444800 | .tier_display_name = "Google AI Ultra"' "$keyring" >"$OMARCHY_TEST_KEYRING.antigravity-unified"
  [[ $(omarchy-agent-account-list agy --json | jq -r '.[0].accounts[] | select(.active) | .email + " " + .plan') == "work@example.com Ultra" ]] ||
    fail "both entries for one account read as that account, with the plan agy names" "$(omarchy-agent-account-list agy --json)"
  omarchy-agent-account-use agy main >/dev/null || fail "two entries for the same Gemini account don't stop a switch"
  grep -q at-g-work-fresh "$accounts/agy/work/.gemini/antigravity-cli/antigravity-oauth-token" ||
    fail "the fresher of two entries for the same account is the one kept"
  omarchy-agent-account-use agy work >/dev/null
  pass "two entries for the same Gemini account switch as one, keeping the fresher"

  # A Claude account named agy before Gemini had accounts is still the one
  # `remove agy` means while Claude is the default.
  mkdir -p "$accounts/claude/agy"
  jq -n --arg home "$accounts/claude/agy" '{active: "main", accounts: [{id: "main", label: "Main", home: "", primary: true}, {id: "agy", label: "Agy", home: $home, primary: false}]}' >"$accounts/claude.json"
  OMARCHY_TEST_DEFAULT_AGENT=claude omarchy-agent-account-remove agy </dev/null >/dev/null
  [[ ! -e $accounts/claude/agy ]] && [[ $(omarchy-agent-account-state registry agy | jq '.accounts | length') == 2 ]] ||
    fail "remove agy forgets the default agent's account of that name, not Gemini's"
  pass "an account named agy is still removed by its name"

  # Removing the seated account seats the other first.
  omarchy-agent-account-remove agy work </dev/null >/dev/null
  [[ ! -e $accounts/agy/work ]] && grep -q at-g-main "$keyring" || fail "removing the seated Gemini account seats the other first"
  omarchy-agent-account-remove agy </dev/null >/dev/null
  [[ ! -e $keyring && ! -e $live_file ]] || fail "removing the last Gemini account signs agy out here"
  pass "Gemini accounts are removed like any other"

  # Multi-account desktop profile metadata, in-use guard, and promotion.
  export XDG_CONFIG_HOME="$HOME/.config"
  mkdir -p "$HOME/.claude" "$XDG_CONFIG_HOME/Claude" "$accounts/claude/work" "$accounts/claude/.desktop/work"
  echo '{"oauthAccount":{"accountUuid":"u-main","emailAddress":"main@example.com"}}' >"$HOME/.claude.json"
  echo '{"claudeAiOauth":{"refreshToken":"main"}}' >"$HOME/.claude/.credentials.json"
  echo '{"oauthAccount":{"accountUuid":"u-work","emailAddress":"work@example.com"}}' >"$accounts/claude/work/.claude.json"
  echo '{"claudeAiOauth":{"refreshToken":"work"}}' >"$accounts/claude/work/.credentials.json"
  echo "main-profile" >"$XDG_CONFIG_HOME/Claude/marker"
  echo "work-profile" >"$accounts/claude/.desktop/work/marker"
  jq -n --arg home "$accounts/claude/work" \
    '{active:"work", seated:"main", accounts:[{id:"main",label:"Main",home:"",primary:true,email:"main@example.com"},{id:"work",label:"Work",home:$home,primary:false,email:"work@example.com"}]}' \
    >"$accounts/claude.json"

  [[ $(omarchy-agent-account-state desktop claude main | jq -r '.desktopDir') == "" ]] ||
    fail "primary Claude account uses the app's default desktop profile"
  [[ $(omarchy-agent-account-state desktop claude work | jq -r '.desktopDir') == "$accounts/claude/.desktop/work" ]] ||
    fail "added Claude account gets its own desktop profile under .desktop/"

  python3 -c 'import time; time.sleep(30)' "--user-data-dir=$accounts/claude/.desktop/work" &
  desktop_holder=$!
  if omarchy-agent-account-remove claude work </dev/null >/dev/null 2>&1; then
    kill "$desktop_holder" 2>/dev/null || true
    fail "removing an account whose desktop profile is open is refused"
  fi
  kill "$desktop_holder" 2>/dev/null || true
  wait "$desktop_holder" 2>/dev/null || true

  # Claude's real process joins its command line into one string.
  (exec -a "claude-desktop --user-data-dir=$accounts/claude/.desktop/work" sleep 30) &
  desktop_holder=$!
  sleep 0.2
  if omarchy-agent-account-remove claude work </dev/null >/dev/null 2>&1; then
    kill "$desktop_holder" 2>/dev/null || true
    fail "removing an account is refused while its desktop app has a joined command line"
  fi
  kill "$desktop_holder" 2>/dev/null || true
  wait "$desktop_holder" 2>/dev/null || true

  # Renaming pins the desktop profile and migrates per-account launch mode keys.
  # Promoting Day to primary keeps its own isolated desktop profile intact and
  # never deletes or overwrites ~/.config/Claude.
  printf '{"claude/main":"cli","claude/work":"cli"}\n' >"$XDG_STATE_HOME/omarchy/agents/launch-modes.json"
  omarchy-agent-account-rename claude work Day >/dev/null
  [[ $(omarchy-agent-account-state desktop claude day | jq -r '.desktopDir') == "$accounts/claude/.desktop/work" ]] ||
    fail "renaming an account preserves its desktop profile path"
  [[ $(jq -c '.' "$XDG_STATE_HOME/omarchy/agents/launch-modes.json") == '{"claude/main":"cli","claude/day":"cli"}' ]] ||
    fail "renaming an account migrates its per-account launch mode" "$(cat "$XDG_STATE_HOME/omarchy/agents/launch-modes.json")"
  omarchy-agent-account-use claude day >/dev/null
  ln -s "localhost-$$" "$XDG_CONFIG_HOME/Claude/SingletonLock"
  if omarchy-agent-account-remove claude main </dev/null >/dev/null 2>&1; then
    fail "removing primary refuses while its default desktop profile is open"
  fi
  rm -f "$XDG_CONFIG_HOME/Claude/SingletonLock"
  omarchy-agent-account-remove claude main </dev/null >/dev/null
  [[ $(<"$XDG_CONFIG_HOME/Claude/marker") == "main-profile" && $(omarchy-agent-account-state desktop claude day | jq -r '.desktopDir') == "$accounts/claude/.desktop/work" && $(<"$accounts/claude/.desktop/work/marker") == "work-profile" ]] ||
    fail "promoting an account preserves ~/.config/Claude and keeps the successor on its own desktop profile"
  [[ $(jq -c '.' "$XDG_STATE_HOME/omarchy/agents/launch-modes.json") == '{"claude/main":"cli"}' ]] ||
    fail "removing down to one account migrates its launch mode back to the single-account key" "$(cat "$XDG_STATE_HOME/omarchy/agents/launch-modes.json")"

  mv "$accounts/claude/.desktop/work" "$test_tmp/parked-work-profile"
  OMARCHY_TEST_LOGIN_UUID=u-new-work OMARCHY_TEST_LOGIN_EMAIL=new-work@example.com \
    omarchy-agent-account-add claude Work </dev/null >/dev/null
  new_work=$(omarchy-agent-account-state registry claude | jq -r '.accounts[] | select(.label == "Work") | .id')
  new_work_profile=$(omarchy-agent-account-state desktop claude "$new_work" | jq -r '.desktopDir')
  [[ -n $new_work && -n $new_work_profile && $new_work_profile != "$accounts/claude/.desktop/work" ]] ||
    fail "reusing a renamed account's original label gets a separate desktop profile"
  omarchy-agent-account-remove claude "$new_work" </dev/null >/dev/null
  mv "$test_tmp/parked-work-profile" "$accounts/claude/.desktop/work"

  # Removing the last account removes its Omarchy-managed desktop profile, or
  # isolates a default-profile account so a future sign-in never inherits the
  # forgotten account's ~/.config/Claude while keeping ~/.config/Claude intact.
  omarchy-agent-account-remove claude day </dev/null >/dev/null
  [[ ! -e $accounts/claude/.desktop/work ]] ||
    fail "removing the last account removes its Omarchy-managed desktop profile"
  [[ $(jq -c '.' "$XDG_STATE_HOME/omarchy/agents/launch-modes.json") == '{}' ]] ||
    fail "removing the last renamed account clears the single-account launch mode"
  jq -n '{active:"main", seated:"main", accounts:[{id:"main",label:"Main",home:"",primary:true,email:"main@example.com"}]}' >"$accounts/claude.json"
  echo '{"oauthAccount":{"accountUuid":"u-main","emailAddress":"main@example.com"}}' >"$HOME/.claude.json"
  echo '{"claudeAiOauth":{"refreshToken":"main"}}' >"$HOME/.claude/.credentials.json"
  omarchy-agent-account-remove claude main </dev/null >/dev/null
  [[ $(<"$XDG_CONFIG_HOME/Claude/marker") == "main-profile" && -n $(omarchy-agent-account-state desktop claude main | jq -r '.desktopDir') ]] ||
    fail "forgetting the last default-profile account preserves ~/.config/Claude and detaches future sign-ins to a fresh isolated profile"
  pass "desktop profile metadata, in-use guard, launch mode migration, and primary promotion work for multi-account GUIs"
)
