#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq
require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

wait_for_ready() {
  local label="$1"
  shift
  local i ready f
  for (( i = 0; i < 200; i++ )); do
    ready=true
    for f in "$@"; do
      if [[ ! -s $f ]]; then
        ready=false
        break
      fi
    done
    if [[ $ready == "true" ]]; then
      return 0
    fi
    sleep 0.05
  done
  fail "timed out waiting for $label readiness file(s): $*"
}

mock_bin="$test_tmp/bin"
notifications="$test_tmp/notifications"
mkdir -p "$mock_bin" "$test_tmp/home/.claude" "$test_tmp/home/.codex"

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_NOTIFICATIONS"
SH

# Guard against any package install during sign-in, ahead of every PATH the
# tests use, so nothing real installs and we can assert the log stays empty.
pkg_bin="$test_tmp/pkg-bin"
export OMARCHY_TEST_PKG_LOG="$test_tmp/pkg-log"
mkdir -p "$pkg_bin"
printf '#!/bin/bash\necho "pkexec $*" >>"$OMARCHY_TEST_PKG_LOG"\n' >"$pkg_bin/pkexec"
printf '#!/bin/bash\necho "pkg-add $*" >>"$OMARCHY_TEST_PKG_LOG"\n' >"$pkg_bin/omarchy-pkg-add"
printf '#!/bin/bash\nexit 1\n' >"$pkg_bin/omarchy-pkg-present"
printf '#!/bin/bash\nexit 0\n' >"$pkg_bin/omarchy-region-global"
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

cat >"$mock_bin/agy" <<'SH'
#!/bin/bash
if [[ -n ${OMARCHY_TEST_AGY_HOLD_PID:-} ]]; then
  echo $$ >"$OMARCHY_TEST_AGY_HOLD_PID"
  sleep 30 &
  trap 'kill $! 2>/dev/null || true' TERM EXIT
  wait $!
  exit 0
fi
if [[ ${1:-} == "--hold" ]]; then
  if [[ -n ${2:-} ]]; then
    echo $$ >"$2"
  fi
  sleep 30 &
  trap 'kill $! 2>/dev/null || true' TERM EXIT
  wait $!
  exit 0
fi
if [[ ${1:-} == "acp" && ${2:-} == "--login" ]]; then
  if [[ -n ${OMARCHY_TEST_LOGIN_HANGS:-} ]]; then
    echo $$ >"$OMARCHY_TEST_LOGIN_HANGS"
    exec sleep 30
  fi
  if [[ -n ${OMARCHY_TEST_AGY_BREAK_ON_LOGIN:-} ]]; then
    touch "$OMARCHY_TEST_KEYRING.fail-store"
    exit 1
  fi
  # Real agy opens its sign-in page through $BROWSER.
  [[ -n ${BROWSER:-} ]] && "$BROWSER" "https://accounts.google.com/o/oauth2/auth"
  [[ -n ${OMARCHY_TEST_LOGIN_UUID:-} ]] || exit 1
  claims=$(printf '{"sub":"%s","email":"%s"}' "$OMARCHY_TEST_LOGIN_UUID" "${OMARCHY_TEST_LOGIN_EMAIL:-agy@example.com}" | base64 -w0 | tr '+/' '-_' | tr -d '=')
  payload=$(printf '{"auth_method":"consumer","user_tier":"Google AI Pro","id_token":"h.%s.s","token":{"access_token":"at-%s","refresh_token":"rt-%s","expiry":%s}}\n' \
    "$claims" "$OMARCHY_TEST_LOGIN_UUID" "$OMARCHY_TEST_LOGIN_UUID" "${OMARCHY_TEST_TOKEN_EXPIRY:-1893456000}")
  if [[ -n ${OMARCHY_TEST_AGY_FILE_ONLY:-} ]]; then
    dir="$HOME/.gemini/antigravity-cli"
    mkdir -p "$dir"
    printf '%s\n' "$payload" >"$dir/antigravity-oauth-token"
  else
    printf '%s\n' "$payload" | secret-tool store --label="Antigravity CLI OAuth" service gemini username "${OMARCHY_TEST_AGY_KEYRING_USER:-antigravity-unified}"
  fi
  exit 0
fi
echo "agy dir=${AGY_DIR:-default} args=$*"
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
# The keyring holds an entry per username while its file exists, and can be
# made to refuse or to be unreachable, which it says on stderr as the real one does.
cat >"$mock_bin/secret-tool" <<'SH'
#!/bin/bash
if [[ -e $OMARCHY_TEST_KEYRING.broken ]]; then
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
case $cmd in
lookup) [[ -e $slot ]] && cat "$slot" ;;
store)
  if [[ -e $OMARCHY_TEST_KEYRING.fail-store ]]; then
    echo "secret-tool: keyring store failed" >&2
    exit 1
  fi
  if [[ -e $OMARCHY_TEST_KEYRING.noop-store ]]; then
    cat >/dev/null
    exit 0
  fi
  cat >"$slot"
  ;;
clear) [[ -e $OMARCHY_TEST_KEYRING.stuck ]] || rm -f "$slot" ;;
esac
SH

cat >"$mock_bin/omarchy-launch-browser" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_BROWSER_LOG"
SH

chmod +x "$mock_bin"/*

export HOME="$test_tmp/home"
export XDG_STATE_HOME="$test_tmp/state"
# No test reaches the running shell, whatever PATH it runs with.
export XDG_RUNTIME_DIR="$test_tmp/runtime"
mkdir -p "$XDG_RUNTIME_DIR"
export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
export PATH="$pkg_bin:$mock_bin:$ROOT/bin:$PATH"
export OMARCHY_PATH="$ROOT"
export OMARCHY_TEST_NOTIFICATIONS="$notifications"
export OMARCHY_TEST_BROWSER_LOG="$test_tmp/browser"
export OMARCHY_TEST_EXTENSION_LOG="$test_tmp/extension"
export OMARCHY_TEST_BAR_LOG="$test_tmp/bar" OMARCHY_TEST_LOGOUTS="$test_tmp/logouts" OMARCHY_TEST_KEYRING="$test_tmp/keyring"
# A session started by an account launch pins its home through these, and
# a run from inside one (an agent working on Omarchy) must not inherit it.
unset CLAUDE_CONFIG_DIR CODEX_HOME GROK_HOME AGY_DIR BROWSER
unset OMARCHY_AGENT_CLAUDE_HOME OMARCHY_AGENT_CODEX_HOME OMARCHY_AGENT_GROK_HOME OMARCHY_AGENT_AGY_HOME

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
rm -f "$system_bin/claude" "$system_bin/codex" "$system_bin/grok" "$system_bin/agy"
cli_only_path="$mock_bin:$ROOT/bin:$system_bin"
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
STATE="$ROOT/bin/omarchy-agent-account-state" python3 - <<'PY' || fail "a failed registration rolls the new home back to pending"
import importlib.machinery, importlib.util, json, os, sys
loader = importlib.machinery.SourceFileLoader("state", os.environ["STATE"])
spec = importlib.util.spec_from_loader(loader.name, loader)
state = importlib.util.module_from_spec(spec)
loader.exec_module(state)

pending = state.begin("claude")
(pending / ".claude.json").write_text(json.dumps({"oauthAccount": {"accountUuid": "u-stranded", "emailAddress": "stranded@example.com"}}))
(pending / ".credentials.json").write_text(json.dumps({"claudeAiOauth": {"accessToken": "test-token"}}))

def broken_save(provider, registry):
  raise OSError("disk full")
state.save = broken_save

try:
  state.register("claude", "Stranded", pending)
except OSError:
  pass
else:
  sys.exit("register should fail when the registry can't be saved")
assert pending.is_dir(), "the login goes back to pending"
assert not (state.accounts_root() / "claude" / "stranded").exists(), "no home is left outside the registry"
# Remove the recoverable fixture before later tests.
import shutil
shutil.rmtree(pending)
PY
pass "a failed registration rolls the new home back to pending"

# A settings cache whose settings aren't an object costs only the plan.
STATE="$ROOT/bin/omarchy-agent-account-state" python3 - <<'PY' || fail "a Grok settings cache of the wrong shape reads as no plan"
import importlib.machinery, importlib.util, json, os, tempfile
from pathlib import Path
loader = importlib.machinery.SourceFileLoader("state", os.environ["STATE"])
spec = importlib.util.spec_from_loader(loader.name, loader)
state = importlib.util.module_from_spec(spec)
loader.exec_module(state)

home = Path(tempfile.mkdtemp(dir=os.environ["HOME"]))
(home / "auth.json").write_text(json.dumps({"https://auth.x.ai::client": {"user_id": "u-odd", "email": "odd@example.com"}}))
(home / "settings_cache.json").write_text(json.dumps({"payload": json.dumps({"settings": "x"})}))
found = state.grok_identity(home)
assert found["plan"] == "" and found["email"] == "odd@example.com", found
PY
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
touch "$OMARCHY_TEST_KEYRING.antigravity" "$OMARCHY_TEST_KEYRING.antigravity-unified" "$OMARCHY_TEST_KEYRING.stuck"
: >"$OMARCHY_TEST_BAR_LOG"
if omarchy-agent-account-remove gemini primary </dev/null >/dev/null 2>&1 || grep -q " false$" "$OMARCHY_TEST_BAR_LOG"; then
  fail "a keyring that keeps Gemini's sign-in fails the removal and hides nothing"
fi
rm "$OMARCHY_TEST_KEYRING.stuck"
# A keyring that can't be asked isn't one without the sign-in.
touch "$OMARCHY_TEST_KEYRING.broken"
if omarchy-agent-account-remove gemini primary </dev/null >/dev/null 2>&1 || grep -q " false$" "$OMARCHY_TEST_BAR_LOG" ||
  [[ ! -e $HOME/.gemini/antigravity-cli/antigravity-oauth-token ]]; then
  fail "a keyring that can't be asked fails the Gemini removal and touches nothing"
fi
rm "$OMARCHY_TEST_KEYRING.broken"
omarchy-agent-account-remove gemini primary </dev/null >/dev/null
[[ ! -e $HOME/.gemini/antigravity-cli/antigravity-oauth-token && ! -e $OMARCHY_TEST_KEYRING.antigravity && ! -e $OMARCHY_TEST_KEYRING.antigravity-unified ]] ||
  fail "removing Gemini clears both agy keyring entries and the token file"
pass "removing a sign-in without accounts forgets it where its CLI keeps it"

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
lazy_path="$lazy_pkexec:$pkg_bin:$HOME/.local/state/omarchy/agent-accounts/bin:$lazy_bin:$ROOT/bin:$system_bin"
mkdir -p "$lazy_bin" "$lazy_pkexec"
for helper in omarchy-notification-send omarchy-agent-usage-update omarchy-default-agent omarchy-launch-browser; do
  ln -s "$mock_bin/$helper" "$lazy_bin/$helper"
done
ln -s /usr/bin/true "$lazy_bin/herdr"
cat >"$lazy_bin/mise" <<SH
#!/bin/bash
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
[[ $(grep '^@@omarchy \(status\|progress\)' "$test_tmp/lazy-output" | head -3) == $'@@omarchy status Installing the Codex CLI…\n@@omarchy progress 0 0 0\n@@omarchy status Sign in as the account you\'re adding in the private window that opens.' ]] ||
  fail "a CLI install is reported before the sign-in" "$(cat "$test_tmp/lazy-output")"
# Through the packaged helper when it's installed, pacman itself until then.
[[ $(cat "$test_tmp/lazy-log") == @($'pkexec /usr/bin/omarchy-pkg-add-curated openai-codex\nrun codex login'|$'pkexec /usr/bin/pacman -S --noconfirm --needed -- openai-codex\nrun codex login') ]] ||
  fail "the CLI's package is installed before its login runs" "$(cat "$test_tmp/lazy-log")"
grep -qx "@@omarchy done Added Lazy (lazy@example.com)." "$test_tmp/lazy-output" ||
  fail "a sign-in after an install finishes as usual" "$(cat "$test_tmp/lazy-output")"

# When pacman draws progress bars on the stdout PTY, install_cli translates
# downloading, verification, extraction, and hooks into monotonic progress
# events while keeping stdin off the terminal for graphical polkit.
rm -f "$lazy_bin/codex"
cat >"$lazy_pkexec/pkexec" <<SH
#!/bin/bash
if [[ -t 0 || ! -t 1 ]]; then
  echo "expected stdin non-tty and stdout tty" >&2
  exit 2
fi
printf ':: Retrieving packages...\r\n'
printf ' openai-codex-0.172.0-1-x86_64.pkg.tar.zst.sig   119.0 B   1.2 KiB/s 00:00 [######] 100%%\r\n'
printf ' openai-codex-0.172.0-1-x86_64   45.0 MiB  18.0 MiB/s 00:05 [---C      ]  25%%\r'
sleep 0.1
printf ' openai-codex-0.172.0-1-x86_64  180.0 MiB  20.0 MiB/s 00:00 [##########] 100%%\r\n'
printf 'checking keys in keyring          [##########] 100%%\r\n'
printf 'checking package integrity        [#####-----]  50%%\r'
sleep 0.1
printf 'checking package integrity        [##########] 100%%\r\n'
printf ':: Processing package changes...\r\n'
printf '(1/1) installing openai-codex     [#####-----]  50%%\r'
sleep 0.1
printf '(1/1) installing openai-codex     [##########] 100%%\r\n'
printf ':: Running post-transaction hooks...\r\n'
printf '(1/2) Updating desktop file MIME type database...\r\n'
printf '(2/2) Updating icon theme caches...\r\n'
ln -s "$lazy_bin/mise" "$lazy_bin/codex"
SH
chmod +x "$lazy_pkexec/pkexec"
OMARCHY_TEST_LOGIN_UUID=u-prog OMARCHY_TEST_LOGIN_EMAIL=prog@example.com add_lazy Prog >"$test_tmp/lazy-progress" 2>&1 ||
  fail "a CLI install streams pacman progress over a stdout PTY" "$(cat "$test_tmp/lazy-progress")"
python3 - "$test_tmp/lazy-progress" <<'PY' || fail "pacman progress lines map to downloading, verifying, and installing events" "$(cat "$test_tmp/lazy-progress")"
import sys
events = []
for line in open(sys.argv[1]):
  if line.startswith("@@omarchy progress "):
    parts = line.strip().split()
    events.append((int(parts[2]), int(parts[3]), int(parts[4]), parts[5] if len(parts) > 5 else ""))
dl = [e for e in events if e[3] == "downloading"]
ver = [e for e in events if e[3] == "verifying"]
inst = [e for e in events if e[3] == "installing"]
assert len(dl) >= 2, f"expected download updates: {events}"
assert dl[0][0] < dl[0][1] and dl[0][2] > 15_000_000, f"expected partial download with rate (ignoring .sig): {dl}"
assert dl[-1][0] == dl[-1][1] and dl[-1][0] > dl[0][0], f"expected download completion: {dl}"
assert ver and ver[-1][0] > ver[0][0] and ver[-1][2] == 0, f"expected verifying progress: {ver}"
assert inst and inst[-1][0] > inst[0][0] and inst[-1][0] >= 95, f"expected extraction + hooks progress: {inst}"
PY
pass "a CLI install streams real download, verification, and install progress"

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
grep -q "^@@omarchy progress" "$test_tmp/lazy-again" && fail "an installed CLI isn't installed again" "$(cat "$test_tmp/lazy-again")"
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

# Signing in never installs desktop apps on its own, whether from a terminal
# or from the panel (--events).
(
  export HOME="$test_tmp/events-first-home" XDG_STATE_HOME="$test_tmp/events-first-state"
  mkdir -p "$HOME/.codex"
  OMARCHY_TEST_LOGIN_UUID=acct-fast OMARCHY_TEST_LOGIN_EMAIL=fast@example.com \
    omarchy-agent-account-add --events codex </dev/null >"$test_tmp/events-first-output"
  grep -qx "@@omarchy done Signed in to Codex." "$test_tmp/events-first-output" ||
    fail "a panel first sign-in reports done" "$(cat "$test_tmp/events-first-output")"
)
[[ ! -s $OMARCHY_TEST_PKG_LOG ]] ||
  fail "signing in does not install desktop apps" "$(cat "$OMARCHY_TEST_PKG_LOG" 2>/dev/null)"
pass "signing in does not install desktop apps"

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

  # Another HOME can have its own login or link back to the primary's.
  other="$test_tmp/other-home"
  mkdir -p "$other/.codex"
  ln -s "$HOME/.codex/auth.json" "$other/.codex/auth.json"
  HOME="$other" codex --hold >/dev/null 2>&1 &
  session=$!
  trap 'kill "$session" 2>/dev/null || true; wait "$session" 2>/dev/null || true' EXIT
  if omarchy-agent-account-remove codex main </dev/null >/dev/null 2>&1; then
    fail "a session sharing the primary login through a symlink blocks replacing it"
  fi
  unlink "$other/.codex/auth.json"
  echo '{}' >"$other/.codex/auth.json"

  # A registry that can't be saved leaves the next primary's login in its own
  # home as well, so trying again still finds it.
  STATE="$ROOT/bin/omarchy-agent-account-state" python3 - <<'PY' || fail "a failed save while promoting keeps the next primary's login"
import importlib.machinery, importlib.util, json, os
loader = importlib.machinery.SourceFileLoader("state", os.environ["STATE"])
spec = importlib.util.spec_from_loader(loader.name, loader)
state = importlib.util.module_from_spec(spec)
loader.exec_module(state)

def broken_save(provider, registry):
  raise OSError("disk full")
state.save = broken_save
try:
  state.remove("codex", "main")
except OSError:
  pass
else:
  raise SystemExit("remove should fail when the registry can't be saved")
side = state.accounts_root() / "codex" / "side" / "auth.json"
assert side.is_file(), "the next primary's own home keeps its login"
assert json.loads(side.read_text())["tokens"]["account_id"] == "c-side"
PY
  # An unrelated script under a directory named codex does not count as a
  # running Codex session.
  mkdir -p "$test_tmp/codex"
  cat >"$test_tmp/codex/x.sh" <<'SH'
#!/bin/bash
echo $$ >"$1"
sleep 30 &
trap 'kill $! 2>/dev/null || true' TERM EXIT
wait $!
SH
  rm -f "$test_tmp/unrelated-codex.pid"
  bash "$test_tmp/codex/x.sh" "$test_tmp/unrelated-codex.pid" >/dev/null 2>&1 &
  unrelated_codex=$!
  wait_for_ready "unrelated codex script" "$test_tmp/unrelated-codex.pid"
  omarchy-agent-account-remove codex main </dev/null >/dev/null || {
    kill "$unrelated_codex" 2>/dev/null || true
    fail "bash .../codex/x.sh must not block removing the Codex primary"
  }
  kill "$unrelated_codex"; wait "$unrelated_codex" 2>/dev/null || true
  [[ $(jq -r .tokens.account_id "$HOME/.codex/auth.json") == c-side && ! -e $accounts/codex/side ]] ||
    fail "removing the Codex primary moves the next account's login into ~/.codex"
  [[ $(omarchy-agent-account-exec codex) == "codex home=default args=" ]] || fail "Codex sessions start in ~/.codex as the new primary"

  # refresh still creates a non-agy provider's registry when accounts/<provider>/ exists.
  rm -f "$accounts/codex.json"
  mkdir -p "$accounts/codex"
  omarchy-agent-account-state refresh codex
  [[ -f $accounts/codex.json ]] || fail "refresh creates codex.json when accounts/codex/ exists"
)
pass "any account can be removed, the primary handing its role on"

# Corrupt .claude.json in a parked Claude home must not break refresh, alert,
# use, register, or remove.
(
  export HOME="$test_tmp/claude-corrupt-home" XDG_STATE_HOME="$test_tmp/claude-corrupt-state"
  accounts="$XDG_STATE_HOME/omarchy/agents/accounts"
  mkdir -p "$HOME/.claude"
  echo '{"oauthAccount":{"accountUuid":"u-cmain","emailAddress":"cmain@example.com"},"theme":"dark"}' >"$HOME/.claude.json"
  echo '{"claudeAiOauth":{"refreshToken":"cmain-rt"}}' >"$HOME/.claude/.credentials.json"
  echo '{}' >"$HOME/.claude/settings.json"
  OMARCHY_TEST_LOGIN_UUID=u-cwork OMARCHY_TEST_LOGIN_EMAIL=cwork@example.com \
    omarchy-agent-account-add claude Work </dev/null >/dev/null
  omarchy-agent-account-use claude main >/dev/null
  echo '{corrupt' >"$accounts/claude/work/.claude.json"
  omarchy-agent-account-state refresh claude || fail "corrupt parked .claude.json broke refresh"
  omarchy-agent-account-state alert claude || fail "corrupt parked .claude.json broke alert"
  OMARCHY_TEST_LOGIN_UUID=u-cthird OMARCHY_TEST_LOGIN_EMAIL=cthird@example.com \
    omarchy-agent-account-add claude Third </dev/null >/dev/null || fail "corrupt parked .claude.json broke register"
  omarchy-agent-account-use claude main >/dev/null || fail "corrupt parked .claude.json broke use"
  omarchy-agent-account-remove claude work </dev/null >/dev/null || fail "corrupt parked .claude.json broke remove"
)
pass "corrupt .claude.json in a parked Claude home does not break refresh, alert, use, register, or remove"

# ----------------------------------------------------------- antigravity (agy)

(
  export HOME="$test_tmp/agy-home" XDG_STATE_HOME="$test_tmp/agy-state" OMARCHY_TEST_KEYRING="$test_tmp/agy-keyring"
  accounts="$XDG_STATE_HOME/omarchy/agents/accounts"
  live_file="$HOME/.gemini/antigravity-cli/antigravity-oauth-token"
  k_old="$OMARCHY_TEST_KEYRING.antigravity"
  k_new="$OMARCHY_TEST_KEYRING.antigravity-unified"
  mkdir -p "$HOME"
  : >"$OMARCHY_TEST_BAR_LOG"
  : >"$notifications"

  # The live slot holds a login when the token file and every keyring entry
  # agy keeps (at least one) carry it.
  agy_live_has() {
    [[ -e $k_old || -e $k_new ]] && grep -q "$1" "$live_file" || return 1
    [[ ! -e $k_old ]] || grep -q "$1" "$k_old" || return 1
    [[ ! -e $k_new ]] || grep -q "$1" "$k_new"
  }

  [[ $(omarchy-agent-account-add --check | grep '^agy ') == "agy first" ]] ||
    fail "unsigned agy reports first" "$(omarchy-agent-account-add --check)"

  OMARCHY_TEST_AGY_KEYRING_USER=antigravity OMARCHY_TEST_LOGIN_UUID=agy-1 OMARCHY_TEST_LOGIN_EMAIL=main@example.com \
    omarchy-agent-account-add agy </dev/null >/dev/null
  [[ -s $k_old && ! -e $accounts/agy.json ]] || fail "first agy sign-in stays single-account"
  [[ $(omarchy-agent-account-add --check | grep '^agy ') == "agy additional" ]] ||
    fail "signed-in agy reports additional" "$(omarchy-agent-account-add --check)"
  pass "first agy sign-in behaves as before and reports additional"

  : >"$OMARCHY_TEST_BROWSER_LOG"
  OMARCHY_TEST_AGY_KEYRING_USER=antigravity-unified OMARCHY_TEST_LOGIN_UUID=agy-2 OMARCHY_TEST_LOGIN_EMAIL=work@example.com \
    omarchy-agent-account-add --events agy Work </dev/null >"$test_tmp/agy-add-events"
  grep -q '^--private https://accounts.google.com/' "$OMARCHY_TEST_BROWSER_LOG" ||
    fail "an added agy account signs in through a private window" "$(cat "$OMARCHY_TEST_BROWSER_LOG")"
  pass "an added agy account signs in through a private window"
  grep -q "^@@omarchy paste " "$test_tmp/agy-add-events" && grep -qx "@@omarchy done Added Work (work@example.com)." "$test_tmp/agy-add-events" ||
    fail "adding agy with --events emits paste hint and done" "$(cat "$test_tmp/agy-add-events")"
  agy_live_has "at-agy-2" || fail "seating Work writes the keyring and the token file"
  grep -q "at-agy-1" "$accounts/agy/.primary/antigravity-oauth-token" && [[ ! -e $accounts/agy/work/antigravity-oauth-token ]] ||
    fail "Main waits in .primary and seated Work leaves no duplicate in its store home"
  [[ $(stat -c %a "$live_file") == 600 && $(stat -c %a "$accounts/agy/.primary/antigravity-oauth-token") == 600 && -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "agy token files are private and leave no pending home"
  pass "adding a second agy account parks Main and seats Work into keyring and token file"

  if OMARCHY_TEST_LOGIN_UUID=agy-2 OMARCHY_TEST_LOGIN_EMAIL=work@example.com \
    omarchy-agent-account-add agy Dup </dev/null >"$test_tmp/agy-dup" 2>&1; then
    fail "duplicate agy account is refused"
  fi
  grep -q "That's Work" "$test_tmp/agy-dup" && agy_live_has "at-agy-2" ||
    fail "duplicate agy login keeps Work seated" "$(cat "$test_tmp/agy-dup")"

  if OMARCHY_TEST_LOGIN_UUID="" omarchy-agent-account-add agy Fail </dev/null >/dev/null 2>&1; then
    fail "failed agy login exits non-zero"
  fi
  agy_live_has "at-agy-2" && [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "failed agy login restores seated Work in the keyring and token file"

  OMARCHY_TEST_LOGIN_HANGS="$test_tmp/agy-hang.pid" omarchy-agent-account-add --events agy Slow </dev/null >/dev/null 2>&1 &
  adding=$!
  wait_for_ready "hanging agy login" "$test_tmp/agy-hang.pid"
  kill -TERM "$adding"; wait "$adding" 2>/dev/null || true
  agy_live_has "at-agy-2" && [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "cancelled agy login restores seated Work and cleans up pending dir"
  pass "duplicate, failed, and cancelled agy logins keep the seated account intact"

  sed 's/at-agy-2/at-agy-2-fresh/; s/1893456000/1999999999/' "$k_new" >"$k_new.tmp" && mv "$k_new.tmp" "$k_new"
  use_out=$(omarchy-agent-account-use agy main)
  [[ $use_out == "New Gemini sessions now use Main (Pro). Running sessions stay on Work." ]] ||
    fail "use agy reports new sessions switch and running stay" "$use_out"
  agy_live_has "at-agy-1" && grep -q "at-agy-2-fresh" "$accounts/agy/work/antigravity-oauth-token" ||
    fail "use agy swaps keyring and token file and preserves newer antigravity-unified token"
  [[ -z $(omarchy-agent-account-home agy) ]] || fail "agy never prints a per-account home"
  omarchy-agent-account-dispatch agy
  [[ ! -e $HOME/.local/state/omarchy/agent-accounts/bin/agy ]] || fail "agy never gets a dispatcher shim"
  omarchy-agent-account-rename agy work Side >/dev/null
  omarchy-agent-account-threshold agy 90 >/dev/null
  [[ $(omarchy-agent-account-list agy --json | jq -r '.[0] | "\(.threshold) " + ([.accounts[].id] | join(","))') == "90 main,side" ]] ||
    fail "rename, threshold, and list work for agy"
  pass "use swaps agy keyring and token file, prefers newer expiry, and leaves AGY_DIR unset"

  OMARCHY_TEST_LOGIN_UUID=agy-2 OMARCHY_TEST_LOGIN_EMAIL=work@example.com OMARCHY_TEST_TOKEN_EXPIRY=2050000000 \
    omarchy-agent-account-add --reauth side agy </dev/null >/dev/null
  grep -q "2050000000" "$accounts/agy/work/antigravity-oauth-token" && agy_live_has "at-agy-1" ||
    fail "--reauth updates parked agy store without disturbing seated Main"
  if OMARCHY_TEST_LOGIN_UUID=agy-stranger OMARCHY_TEST_LOGIN_EMAIL=other@example.com \
    omarchy-agent-account-add --reauth side agy </dev/null >/dev/null 2>&1; then
    fail "--reauth as wrong agy account fails"
  fi
  agy_live_has "at-agy-1" && grep -q "2050000000" "$accounts/agy/work/antigravity-oauth-token" ||
    fail "wrong-account --reauth leaves both seated and target agy accounts intact"
  pass "--reauth refreshes agy accounts and rejects wrong-account sign-in"

  mkdir -p "$XDG_STATE_HOME/omarchy/agents/usage"
  later=$(date -u -d '+2 hours' +%Y-%m-%dT%H:%M:%SZ)
  for pct in 0.40 0.96; do
    jq -nc --arg later "$later" --argjson pct "$pct" '{id:"agy",accounts:[{id:"main",limits:[{label:"Session (5-hour)",percent:$pct,resetsAt:$later}]},{id:"side",limits:[{label:"Session (5-hour)",percent:0.20,resetsAt:$later}]}]}' \
      >"$XDG_STATE_HOME/omarchy/agents/usage/agy.json"
    : >"$notifications"
    omarchy-agent-account-state alert agy
  done
  grep -q "Main is at 96% of a Gemini limit" "$notifications" && [[ $(jq -r .active "$accounts/agy.json") == "main" ]] ||
    fail "agy threshold alert notifies without autoswitching" "$(cat "$notifications")"
  pass "agy threshold alert notifies without switching automatically"

  omarchy-agent-account-remove agy side </dev/null >/dev/null
  [[ ! -d $accounts/agy/work ]] && agy_live_has "at-agy-1" || fail "removing non-seated agy forgets only its store home"
  OMARCHY_TEST_LOGIN_UUID=agy-3 OMARCHY_TEST_LOGIN_EMAIL=third@example.com omarchy-agent-account-add agy Third </dev/null >/dev/null
  omarchy-agent-account-remove agy third </dev/null >/dev/null
  [[ ! -d $accounts/agy/third && $(jq -r .seated "$accounts/agy.json") == "main" ]] && agy_live_has "at-agy-1" ||
    fail "removing seated agy seats Main first"

  # Running agy process blocks use, add, remove of seated account, and reauth;
  # includes the running-session refresh repro and asserts Work's token survives.
  OMARCHY_TEST_LOGIN_UUID=agy-work OMARCHY_TEST_LOGIN_EMAIL=work2@example.com \
    omarchy-agent-account-add agy Work </dev/null >/dev/null
  omarchy-agent-account-use agy main >/dev/null
  rm -f "$test_tmp/agy-hold.pid"
  agy --hold "$test_tmp/agy-hold.pid" >/dev/null 2>&1 &
  agy_holder=$!
  wait_for_ready "agy holder" "$test_tmp/agy-hold.pid"

  if omarchy-agent-account-use agy work >"$test_tmp/agy-busy-use" 2>&1; then
    kill "$agy_holder" 2>/dev/null || true
    fail "running agy must block use"
  fi
  grep -Fq "Quit running Gemini sessions first, then switch." "$test_tmp/agy-busy-use" ||
    fail "blocked use reports plain message" "$(cat "$test_tmp/agy-busy-use")"
  [[ $(jq -r '.active + " " + .seated' "$accounts/agy.json") == "main main" ]] ||
    fail "blocked use leaves active and seated unchanged"

  if OMARCHY_TEST_LOGIN_UUID=agy-extra OMARCHY_TEST_LOGIN_EMAIL=extra@example.com \
    omarchy-agent-account-add agy Extra </dev/null >"$test_tmp/agy-busy-add" 2>&1; then
    kill "$agy_holder" 2>/dev/null || true
    fail "running agy must block add"
  fi
  grep -Fq "Quit running Gemini sessions first, then add an account." "$test_tmp/agy-busy-add" ||
    fail "blocked add reports plain message" "$(cat "$test_tmp/agy-busy-add")"

  if OMARCHY_TEST_LOGIN_UUID=agy-1 OMARCHY_TEST_LOGIN_EMAIL=main@example.com \
    omarchy-agent-account-add --reauth main agy </dev/null >"$test_tmp/agy-busy-reauth" 2>&1; then
    kill "$agy_holder" 2>/dev/null || true
    fail "running agy must block reauth"
  fi
  grep -Fq "Quit running Gemini sessions first, then sign in again." "$test_tmp/agy-busy-reauth" ||
    fail "blocked reauth reports plain message" "$(cat "$test_tmp/agy-busy-reauth")"

  if omarchy-agent-account-remove agy main </dev/null >"$test_tmp/agy-busy-remove" 2>&1; then
    kill "$agy_holder" 2>/dev/null || true
    fail "running agy must block removing seated account"
  fi
  grep -Fq "Quit running Gemini sessions first, then remove the account." "$test_tmp/agy-busy-remove" ||
    fail "blocked remove reports plain message" "$(cat "$test_tmp/agy-busy-remove")"

  # Running Main session refreshes its token in the keyring; Work's token is
  # untouched and survives switching to Work and back to Main after exit.
  sed 's/at-agy-1/at-agy-1-refreshed/; s/1893456000/2060000000/' "$k_new" >"$k_new.tmp" && mv "$k_new.tmp" "$k_new"
  omarchy-agent-account-state refresh agy
  kill "$agy_holder"; wait "$agy_holder" 2>/dev/null || true

  omarchy-agent-account-use agy work >/dev/null || fail "use works once running agy exits"
  agy_live_has "at-agy-work" && grep -q "at-agy-1-refreshed" "$accounts/agy/.primary/antigravity-oauth-token" ||
    fail "switching to Work after agy exits seats Work and parks Main's refreshed token"
  omarchy-agent-account-use agy main >/dev/null || fail "switching back to Main works"
  agy_live_has "at-agy-1-refreshed" && grep -q "at-agy-work" "$accounts/agy/work/antigravity-oauth-token" ||
    fail "Work's token survives Main's refresh and switching back"
  pass "running agy blocks use, add, reauth, and seated remove, preserving Work's token"

  # Isolated agy acp --gemini-dir <other> processes (such as T3 Code) do not
  # block use, add, or remove; --gemini-dir pointing at the primary .gemini
  # directory still blocks.
  iso_pids=()
  for spec in \
    "1:--gemini-dir:$test_tmp/isolated-gemini-1" \
    "2:--gemini-dir=$test_tmp/isolated-gemini-2" \
    "3:--gemini_dir:$test_tmp/isolated-gemini-3" \
    "4:--gemini_dir=$test_tmp/isolated-gemini-4"; do
    idx=${spec%%:*}
    rest=${spec#*:}
    pidfile="$test_tmp/agy-iso-$idx.pid"
    rm -f "$pidfile"
    if [[ $rest == *:* ]]; then
      OMARCHY_TEST_AGY_HOLD_PID="$pidfile" agy acp "${rest%%:*}" "${rest#*:}" --app-data-dir antigravity-acp >/dev/null 2>&1 &
    else
      OMARCHY_TEST_AGY_HOLD_PID="$pidfile" agy acp "$rest" --app-data-dir antigravity-acp >/dev/null 2>&1 &
    fi
    iso_pids+=($!)
    wait_for_ready "isolated agy acp ($idx)" "$pidfile"
  done

  omarchy-agent-account-use agy work >/dev/null || {
    kill "${iso_pids[@]}" 2>/dev/null || true
    fail "isolated agy --gemini-dir processes must not block use"
  }
  OMARCHY_TEST_LOGIN_UUID=agy-iso OMARCHY_TEST_LOGIN_EMAIL=iso@example.com \
    omarchy-agent-account-add agy Iso </dev/null >/dev/null || {
    kill "${iso_pids[@]}" 2>/dev/null || true
    fail "isolated agy --gemini-dir processes must not block add"
  }
  omarchy-agent-account-remove agy iso </dev/null >/dev/null || {
    kill "${iso_pids[@]}" 2>/dev/null || true
    fail "isolated agy --gemini-dir processes must not block seated remove"
  }
  omarchy-agent-account-use agy main >/dev/null || {
    kill "${iso_pids[@]}" 2>/dev/null || true
    fail "switching back to Main works while isolated agy --gemini-dir processes run"
  }
  kill "${iso_pids[@]}" 2>/dev/null || true
  wait "${iso_pids[@]}" 2>/dev/null || true

  rm -f "$test_tmp/agy-same-dir.pid"
  OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-same-dir.pid" \
    agy acp --gemini-dir "$HOME/.gemini" --app-data-dir antigravity-cli >/dev/null 2>&1 &
  same_dir_holder=$!
  wait_for_ready "same-dir agy acp" "$test_tmp/agy-same-dir.pid"
  if omarchy-agent-account-use agy work >/dev/null 2>&1; then
    kill "$same_dir_holder" 2>/dev/null || true
    fail "agy acp --gemini-dir pointing at the primary .gemini dir must still block use"
  fi
  kill "$same_dir_holder"; wait "$same_dir_holder" 2>/dev/null || true
  pass "isolated agy --gemini-dir processes do not block use, add, or remove"

  # An agy process with unset HOME or a different AGY_DIR still blocks switching
  # (real agy ignores AGY_DIR); only another HOME or --gemini-dir isolates it.
  rm -f "$test_tmp/agy-no-home.pid"
  env -u HOME OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-no-home.pid" agy >/dev/null 2>&1 &
  no_home_holder=$!
  wait_for_ready "unset-HOME agy" "$test_tmp/agy-no-home.pid"
  if omarchy-agent-account-use agy work >"$test_tmp/agy-no-home-use" 2>&1; then
    kill "$no_home_holder" 2>/dev/null || true
    fail "agy with unset HOME must block use"
  fi
  grep -Fq "Quit running Gemini sessions first, then switch." "$test_tmp/agy-no-home-use" ||
    fail "blocked unset-HOME use reports plain message" "$(cat "$test_tmp/agy-no-home-use")"
  kill "$no_home_holder"; wait "$no_home_holder" 2>/dev/null || true

  rm -f "$test_tmp/agy-other-dir.pid"
  AGY_DIR="$test_tmp/other-agy-dir" OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-other-dir.pid" agy >/dev/null 2>&1 &
  other_dir_holder=$!
  wait_for_ready "other-AGY_DIR agy" "$test_tmp/agy-other-dir.pid"
  if omarchy-agent-account-use agy work >"$test_tmp/agy-other-dir-use" 2>&1; then
    kill "$other_dir_holder" 2>/dev/null || true
    fail "agy with a different AGY_DIR must still block use"
  fi
  grep -Fq "Quit running Gemini sessions first, then switch." "$test_tmp/agy-other-dir-use" ||
    fail "blocked AGY_DIR use reports plain message" "$(cat "$test_tmp/agy-other-dir-use")"
  kill "$other_dir_holder"; wait "$other_dir_holder" 2>/dev/null || true

  # Another HOME still shares the desktop keyring unless keyring access is
  # isolated too (as parked usage probes do). Same HOME with isolated keyring
  # still blocks because it shares the live token file.
  rm -f "$test_tmp/agy-other-home.pid"
  HOME="$test_tmp/other-agy-home" OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-other-home.pid" agy >/dev/null 2>&1 &
  other_home_holder=$!
  wait_for_ready "other-HOME agy" "$test_tmp/agy-other-home.pid"
  if omarchy-agent-account-use agy work >"$test_tmp/agy-other-home-use" 2>&1; then
    kill "$other_home_holder" 2>/dev/null || true
    fail "agy in another HOME sharing the session bus must block use"
  fi
  grep -Fq "Quit running Gemini sessions first, then switch." "$test_tmp/agy-other-home-use" ||
    fail "blocked other-HOME keyring-sharing use reports plain message" "$(cat "$test_tmp/agy-other-home-use")"
  kill "$other_home_holder"; wait "$other_home_holder" 2>/dev/null || true

  rm -f "$test_tmp/agy-isolated-probe.pid" "$test_tmp/agy-isolated-dbus.pid"
  HOME="$test_tmp/other-agy-home" AGY_CLI_FORCE_FILE_TOKEN_STORAGE=1 DBUS_SESSION_BUS_ADDRESS=disabled: \
    OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-isolated-probe.pid" agy >/dev/null 2>&1 &
  iso_probe_holder=$!
  HOME="$test_tmp/other-agy-home" DBUS_SESSION_BUS_ADDRESS=disabled: \
    OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-isolated-dbus.pid" agy >/dev/null 2>&1 &
  iso_dbus_holder=$!
  wait_for_ready "isolated other-HOME agy" "$test_tmp/agy-isolated-probe.pid" "$test_tmp/agy-isolated-dbus.pid"
  omarchy-agent-account-use agy work >/dev/null && omarchy-agent-account-use agy main >/dev/null || {
    kill "$iso_probe_holder" "$iso_dbus_holder" 2>/dev/null || true
    fail "agy in another HOME with isolated keyring access must not block use"
  }
  kill "$iso_probe_holder" "$iso_dbus_holder" 2>/dev/null || true
  wait "$iso_probe_holder" "$iso_dbus_holder" 2>/dev/null || true

  rm -f "$test_tmp/agy-same-home-file-only.pid"
  AGY_CLI_FORCE_FILE_TOKEN_STORAGE=1 DBUS_SESSION_BUS_ADDRESS=disabled: \
    OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-same-home-file-only.pid" agy >/dev/null 2>&1 &
  same_home_file_holder=$!
  wait_for_ready "same-HOME file-only agy" "$test_tmp/agy-same-home-file-only.pid"
  if omarchy-agent-account-use agy work >/dev/null 2>&1; then
    kill "$same_home_file_holder" 2>/dev/null || true
    fail "file-only agy in the primary HOME must still block use"
  fi
  kill "$same_home_file_holder"; wait "$same_home_file_holder" 2>/dev/null || true
  pass "agy blocks when sharing the session keyring or primary HOME, and allows isolated other-HOME probes"

  # Unrelated scripts inside an agy/ directory do not block switching; a script
  # whose own stem is agy still blocks.
  mkdir -p "$test_tmp/agy" "$test_tmp/other-script"
  cat >"$test_tmp/agy/watch.sh" <<'SH'
#!/bin/bash
echo $$ >"$1"
sleep 30 &
trap 'kill $! 2>/dev/null || true' TERM EXIT
wait $!
SH
  cat >"$test_tmp/agy/watch.py" <<'PY'
import os, sys, time
open(sys.argv[1], "w").write(f"{os.getpid()}\n")
time.sleep(30)
PY
  cp "$test_tmp/agy/watch.sh" "$test_tmp/other-script/agy.sh"
  rm -f "$test_tmp/agy-watch-sh.pid" "$test_tmp/agy-watch-py.pid" "$test_tmp/agy-script.pid"
  bash "$test_tmp/agy/watch.sh" "$test_tmp/agy-watch-sh.pid" >/dev/null 2>&1 &
  watch_sh=$!
  python3 "$test_tmp/agy/watch.py" "$test_tmp/agy-watch-py.pid" >/dev/null 2>&1 &
  watch_py=$!
  wait_for_ready "unrelated agy/ scripts" "$test_tmp/agy-watch-sh.pid" "$test_tmp/agy-watch-py.pid"
  omarchy-agent-account-use agy work >/dev/null && omarchy-agent-account-use agy main >/dev/null || {
    kill "$watch_sh" "$watch_py" 2>/dev/null || true
    fail "unrelated scripts under an agy/ directory must not block switching"
  }
  kill "$watch_sh" "$watch_py" 2>/dev/null || true
  wait "$watch_sh" "$watch_py" 2>/dev/null || true

  bash "$test_tmp/other-script/agy.sh" "$test_tmp/agy-script.pid" >/dev/null 2>&1 &
  agy_script=$!
  wait_for_ready "agy.sh script" "$test_tmp/agy-script.pid"
  if omarchy-agent-account-use agy work >/dev/null 2>&1; then
    kill "$agy_script" 2>/dev/null || true
    fail "a script whose stem is agy must still block switching"
  fi
  kill "$agy_script"; wait "$agy_script" 2>/dev/null || true
  pass "unrelated scripts in an agy/ directory do not block switching while agy scripts still do"

  # Concurrent commands while a login is parked: second add refused, switching
  # refused, and background refresh does not blank the seated accountId.
  rm -f "$test_tmp/agy-park-hang.pid"
  OMARCHY_TEST_LOGIN_HANGS="$test_tmp/agy-park-hang.pid" omarchy-agent-account-add --events agy Parked </dev/null >/dev/null 2>&1 &
  parked_add=$!
  wait_for_ready "parked agy login" "$test_tmp/agy-park-hang.pid"

  if OMARCHY_TEST_LOGIN_UUID=agy-race OMARCHY_TEST_LOGIN_EMAIL=race@example.com \
    omarchy-agent-account-add agy Race </dev/null >"$test_tmp/agy-parked-add" 2>&1; then
    kill -TERM "$parked_add" 2>/dev/null || true
    fail "second add while one is parked must be refused"
  fi
  grep -Fq "Another Gemini sign-in is in progress. Finish or cancel it first." "$test_tmp/agy-parked-add" ||
    fail "second parked add reports plain message" "$(cat "$test_tmp/agy-parked-add")"

  if omarchy-agent-account-use agy work >"$test_tmp/agy-parked-use" 2>&1; then
    kill -TERM "$parked_add" 2>/dev/null || true
    fail "switching while a login is parked must be refused"
  fi
  grep -Fq "Another Gemini sign-in is in progress. Finish or cancel it first." "$test_tmp/agy-parked-use" ||
    fail "switching while parked reports plain message" "$(cat "$test_tmp/agy-parked-use")"

  if omarchy-agent-account-transfer export agy >"$test_tmp/agy-parked-export" 2>&1; then
    kill -TERM "$parked_add" 2>/dev/null || true
    fail "exporting agy while a login is parked must be refused"
  fi
  grep -Fq "Another Gemini sign-in is in progress. Finish it before copying accounts." "$test_tmp/agy-parked-export" ||
    fail "exporting while parked reports plain message" "$(cat "$test_tmp/agy-parked-export")"

  omarchy-agent-account-state refresh agy
  [[ $(jq -r '.accounts[] | select(.id == "main") | .accountId' "$accounts/agy.json") == "agy-1" ]] ||
    fail "refresh while parked must not blank seated accountId" "$(cat "$accounts/agy.json")"

  kill -TERM "$parked_add"; wait "$parked_add" 2>/dev/null || true
  agy_live_has "at-agy-1-refreshed" && [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "cancelling parked add restores Main cleanly"
  pass "concurrent add, switch, export, and refresh stay safe while a login is parked"

  # Exporting agy reclaims a dead parked login so the seated account is not skipped.
  if OMARCHY_TEST_AGY_BREAK_ON_LOGIN=1 omarchy-agent-account-add agy DeadExport </dev/null >/dev/null 2>&1; then
    fail "failed restore fixture for export must exit non-zero"
  fi
  rm -f "$OMARCHY_TEST_KEYRING.fail-store"
  exported_agy=$(omarchy-agent-account-transfer export agy) ||
    fail "exporting agy must reclaim a dead parked login and succeed"
  [[ $(jq -rc '[.providers.agy.accounts[].id] | sort | join(",")' <<<"$exported_agy") == "main,work" ]] &&
    [[ -z $(ls -A "$accounts/agy/.pending") ]] && agy_live_has "at-agy-1-refreshed" ||
    fail "export reclaimed dead parked login and included seated account" "$exported_agy"
  pass "exporting agy reclaims dead parked logins instead of skipping the seated account"

  # Failed restore keeps .omarchy-parked-login and a later recover restores it.
  if OMARCHY_TEST_AGY_BREAK_ON_LOGIN=1 omarchy-agent-account-add agy BadRestore </dev/null >"$test_tmp/agy-bad-restore" 2>&1; then
    fail "add with failed restore must exit non-zero"
  fi
  grep -Fq "saved and will be restored" "$test_tmp/agy-bad-restore" ||
    fail "failed restore tells the user the parked login is saved" "$(cat "$test_tmp/agy-bad-restore")"
  [[ -n $(find "$accounts/agy/.pending" -maxdepth 2 -name .omarchy-parked-login -print -quit) ]] ||
    fail "failed restore keeps .omarchy-parked-login"
  rm -f "$OMARCHY_TEST_KEYRING.fail-store"
  omarchy-agent-account-state recover agy >/dev/null
  agy_live_has "at-agy-1-refreshed" && [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "later recover restores the parked login and cleans up pending"
  pass "failed restore preserves .omarchy-parked-login and later recover restores it"

  # If an add dies after agy writes the new credentials but before capture()
  # copies them out, recover preserves and registers the completed sign-in while
  # restoring the previously parked account; a crashed reauth does not add one.
  bash -c 'exit 0' &
  dead_add_pid=$!
  wait "$dead_add_pid"
  crashed_add=$(omarchy-agent-account-state begin agy Third "$dead_add_pid")
  omarchy-agent-account-state park agy "$crashed_add" add
  OMARCHY_TEST_LOGIN_UUID=agy-3 OMARCHY_TEST_LOGIN_EMAIL=third@example.com agy acp --login >/dev/null
  recovered_add=$(omarchy-agent-account-state recover agy)
  [[ $(jq -r '.[0].id' <<<"$recovered_add") == "third" && $(jq -r '.[0].email' <<<"$recovered_add") == "third@example.com" ]] &&
    agy_live_has "at-agy-1-refreshed" &&
    grep -q '"access_token":"at-agy-3"' "$accounts/agy/third/antigravity-oauth-token" &&
    [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "recover must register a completed parked add and restore the previous live account" "$recovered_add"
  omarchy-agent-account-remove agy third </dev/null >/dev/null

  # If capture() already saved the new token and restored the previous live
  # account before dying prior to deleting .omarchy-parked-login, recover must
  # preserve the pending token instead of overwriting it with the live account.
  partial_capture=$(omarchy-agent-account-state begin agy Third "$dead_add_pid")
  omarchy-agent-account-state park agy "$partial_capture" add
  cp "$partial_capture/.omarchy-parked-login" "$test_tmp/parked-copy.json"
  OMARCHY_TEST_LOGIN_UUID=agy-3 OMARCHY_TEST_LOGIN_EMAIL=third@example.com agy acp --login >/dev/null
  omarchy-agent-account-state capture agy "$partial_capture"
  cp "$test_tmp/parked-copy.json" "$partial_capture/.omarchy-parked-login"
  recovered_partial=$(omarchy-agent-account-state recover agy)
  [[ $(jq -r '.[0].id' <<<"$recovered_partial") == "third" && $(jq -r '.[0].email' <<<"$recovered_partial") == "third@example.com" ]] &&
    agy_live_has "at-agy-1-refreshed" &&
    grep -q '"access_token":"at-agy-3"' "$accounts/agy/third/antigravity-oauth-token" &&
    [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "recover must preserve an already-saved pending token when .omarchy-parked-login remains" "$recovered_partial"
  omarchy-agent-account-remove agy third </dev/null >/dev/null

  crashed_reauth=$(omarchy-agent-account-state begin agy "" "$dead_add_pid")
  omarchy-agent-account-state park agy "$crashed_reauth" reauth
  OMARCHY_TEST_LOGIN_UUID=agy-4 OMARCHY_TEST_LOGIN_EMAIL=fourth@example.com agy acp --login >/dev/null
  recovered_reauth=$(omarchy-agent-account-state recover agy)
  [[ $recovered_reauth == "[]" ]] && agy_live_has "at-agy-1-refreshed" &&
    [[ -z $(ls -A "$accounts/agy/.pending") ]] &&
    [[ $(jq -rc '[.accounts[].id] | sort | join(",")' "$accounts/agy.json") == "main,work" ]] ||
    fail "recover on a crashed reauth must restore without registering a new account" "$recovered_reauth"
  pass "recover preserves a completed add after a pre-capture crash and restores crashed reauth cleanly"

  # A dead parked login does not freeze refresh when the live slot is signed in,
  # and does not blank the seated accountId if a running agy blocks restore.
  dead_pending="$accounts/agy/.pending/login-dead"
  mkdir -p "$dead_pending"
  jq -nc --arg raw "$(cat "$k_new")" --argjson data "$(cat "$k_new")" '{blob:{raw:$raw,data:$data}}' >"$dead_pending/.omarchy-parked-login"
  sed 's/Google AI Pro/Google AI Ultra/' "$k_new" >"$k_new.tmp" && mv "$k_new.tmp" "$k_new"
  omarchy-agent-account-state refresh agy
  [[ $(jq -r '.accounts[] | select(.id == "main") | .plan' "$accounts/agy.json") == "Ultra" ]] ||
    fail "refresh updates seated account from live slot when a dead parked login has no live owner" "$(cat "$accounts/agy.json")"
  sed 's/Google AI Ultra/Google AI Pro/' "$k_new" >"$k_new.tmp" && mv "$k_new.tmp" "$k_new"
  omarchy-agent-account-state refresh agy
  rm -rf "$dead_pending"

  if OMARCHY_TEST_AGY_BREAK_ON_LOGIN=1 omarchy-agent-account-add agy DeadHold </dev/null >/dev/null 2>&1; then
    fail "failed restore fixture must exit non-zero"
  fi
  rm -f "$OMARCHY_TEST_KEYRING.fail-store" "$test_tmp/agy-dead-hold.pid"
  OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-dead-hold.pid" agy >/dev/null 2>&1 &
  dead_holder=$!
  wait_for_ready "dead-parked agy holder" "$test_tmp/agy-dead-hold.pid"
  omarchy-agent-account-state refresh agy 2>/dev/null
  [[ $(jq -r '.accounts[] | select(.id == "main") | .accountId' "$accounts/agy.json") == "agy-1" ]] || {
    kill "$dead_holder" 2>/dev/null || true
    fail "refresh keeps seated accountId while a running agy blocks restoring a dead parked login" "$(cat "$accounts/agy.json")"
  }
  kill "$dead_holder"; wait "$dead_holder" 2>/dev/null || true
  omarchy-agent-account-state refresh agy
  agy_live_has "at-agy-1-refreshed" && [[ -z $(ls -A "$accounts/agy/.pending") ]] ||
    fail "refresh reclaims dead parked login once running agy exits"
  pass "refresh ignores dead parked owners when live login is present and preserves identity until reclaim"

  # Keyring lookup error, store error, and silent no-op store all abort with no
  # change to the token file or registry.
  before_file=$(cat "$live_file")
  before_reg=$(cat "$accounts/agy.json")

  touch "$OMARCHY_TEST_KEYRING.broken"
  if omarchy-agent-account-use agy work >/dev/null 2>&1; then
    fail "secret-tool lookup error must abort use"
  fi
  [[ $(cat "$live_file") == "$before_file" && $(cat "$accounts/agy.json") == "$before_reg" ]] ||
    fail "secret-tool lookup error must leave token file and registry unchanged"
  rm -f "$OMARCHY_TEST_KEYRING.broken"

  touch "$OMARCHY_TEST_KEYRING.fail-store"
  if omarchy-agent-account-use agy work >/dev/null 2>&1; then
    fail "secret-tool store failure must abort use"
  fi
  [[ $(cat "$live_file") == "$before_file" && $(cat "$accounts/agy.json") == "$before_reg" ]] ||
    fail "secret-tool store failure must leave token file and registry unchanged"
  rm -f "$OMARCHY_TEST_KEYRING.fail-store"

  touch "$OMARCHY_TEST_KEYRING.noop-store"
  if omarchy-agent-account-use agy work >/dev/null 2>&1; then
    fail "unverified keyring write must abort use"
  fi
  [[ $(cat "$live_file") == "$before_file" && $(cat "$accounts/agy.json") == "$before_reg" ]] ||
    fail "unverified keyring write must leave token file and registry unchanged"
  rm -f "$OMARCHY_TEST_KEYRING.noop-store"
  pass "keyring lookup error, store failure, and readback mismatch abort without touching token file or registry"

  # use on a signed-out agy account fails and leaves active unchanged.
  cp "$accounts/agy/work/antigravity-oauth-token" "$test_tmp/work-token.bak"
  rm -f "$accounts/agy/work/antigravity-oauth-token"
  if omarchy-agent-account-use agy work >"$test_tmp/agy-unsigned-use" 2>&1; then
    fail "use on signed-out agy account must fail"
  fi
  grep -Fq "Work isn't signed in. Sign it in again first." "$test_tmp/agy-unsigned-use" &&
    [[ $(jq -r '.active + " " + .seated' "$accounts/agy.json") == "main main" ]] ||
    fail "use on signed-out agy account reports error and leaves active unchanged" "$(cat "$test_tmp/agy-unsigned-use" "$accounts/agy.json")"
  mv "$test_tmp/work-token.bak" "$accounts/agy/work/antigravity-oauth-token"
  pass "use on a signed-out agy account fails and leaves active unchanged"

  # Interrupted-switch repair matches agy logins by refresh_token and keeps the
  # newer live token instead of downgrading to the stale store copy.
  mkdir -p "$accounts/agy/.primary"
  cp "$live_file" "$accounts/agy/.primary/antigravity-oauth-token"
  sed 's/at-agy-1-refreshed/at-agy-1-newest/; s/2060000000/2090000000/' "$k_new" >"$k_new.tmp" && mv "$k_new.tmp" "$k_new"
  jq '.seated = "work"' "$accounts/agy.json" >"$test_tmp/agy-reg.tmp" && mv "$test_tmp/agy-reg.tmp" "$accounts/agy.json"
  omarchy-agent-account-state refresh agy
  [[ $(jq -r .seated "$accounts/agy.json") == "main" && ! -e $accounts/agy/.primary/antigravity-oauth-token ]] && agy_live_has "at-agy-1-newest" ||
    fail "settle matches agy by refresh_token and keeps the newer live token" "$(cat "$accounts/agy.json")"
  pass "settle repairs interrupted agy switch by refresh_token without downgrading"

  # Refresh-token fallback identity is hashed; raw tokens never enter the registry.
  STATE="$ROOT/bin/omarchy-agent-account-state" python3 - <<'PY' || fail "refresh_token fallback must be hashed"
import importlib.machinery, importlib.util, os
loader = importlib.machinery.SourceFileLoader("state", os.environ["STATE"])
spec = importlib.util.spec_from_loader(loader.name, loader)
state = importlib.util.module_from_spec(spec)
loader.exec_module(state)
ident = state.agy_identity_from_data({"token": {"access_token": "at-secret", "refresh_token": "rt-super-secret"}})
assert ident["accountId"].startswith("sha256:"), ident
assert "rt-super-secret" not in ident["accountId"] and "at-secret" not in ident["accountId"], ident
PY
  pass "agy fallback identity hashes refresh_token and never stores raw tokens"

  # AGY_DIR is ignored for agy live tokens, process detection, switching, and
  # removal: real agy always keeps its file token under ~/.gemini/antigravity-cli.
  (
    export HOME="$test_tmp/agy-dir-home" XDG_STATE_HOME="$test_tmp/agy-dir-state"
    export OMARCHY_TEST_KEYRING="$test_tmp/agy-dir-keyring"
    export AGY_DIR="$test_tmp/custom-agy-dir"
    custom_accounts="$XDG_STATE_HOME/omarchy/agents/accounts"
    custom_live="$HOME/.gemini/antigravity-cli/antigravity-oauth-token"
    mkdir -p "$HOME"

    OMARCHY_TEST_AGY_FILE_ONLY=1 OMARCHY_TEST_LOGIN_UUID=agy-custom-main OMARCHY_TEST_LOGIN_EMAIL=custom-main@example.com \
      omarchy-agent-account-add agy </dev/null >/dev/null
    [[ -f $custom_live && ! -e $AGY_DIR ]] && grep -q "at-agy-custom-main" "$custom_live" ||
      fail "add ignores AGY_DIR and reads/writes ~/.gemini/antigravity-cli/antigravity-oauth-token"
    [[ $(omarchy-agent-account-add --check | grep '^agy ') == "agy additional" ]] ||
      fail "--check ignores AGY_DIR and reads ~/.gemini/antigravity-cli/antigravity-oauth-token"

    OMARCHY_TEST_AGY_FILE_ONLY=1 OMARCHY_TEST_LOGIN_UUID=agy-custom-work OMARCHY_TEST_LOGIN_EMAIL=custom-work@example.com \
      omarchy-agent-account-add agy Work </dev/null >/dev/null
    [[ -f $custom_live && ! -e $AGY_DIR ]] && grep -q "at-agy-custom-work" "$custom_live" ||
      fail "adding a second agy account ignores AGY_DIR"

    omarchy-agent-account-state use agy main >/dev/null
    rm -f "$OMARCHY_TEST_KEYRING".*
    omarchy-agent-account-state use agy work >/dev/null
    grep -q "at-agy-custom-work" "$custom_live" &&
      grep -q "at-agy-custom-main" "$custom_accounts/agy/.primary/antigravity-oauth-token" &&
      [[ ! -e $AGY_DIR ]] ||
      fail "file-only use agy work updates ~/.gemini/antigravity-cli/antigravity-oauth-token and never writes AGY_DIR"

    rm -f "$test_tmp/agy-custom-dir-hold.pid"
    env -u AGY_DIR OMARCHY_TEST_AGY_HOLD_PID="$test_tmp/agy-custom-dir-hold.pid" agy >/dev/null 2>&1 &
    custom_holder=$!
    wait_for_ready "caller-AGY_DIR agy holder" "$test_tmp/agy-custom-dir-hold.pid"
    if omarchy-agent-account-state use agy main >"$test_tmp/agy-custom-dir-use" 2>&1; then
      kill "$custom_holder" 2>/dev/null || true
      wait "$custom_holder" 2>/dev/null || true
      fail "running agy must still block use when caller has AGY_DIR set"
    fi
    grep -Fq "Quit running Gemini sessions first, then switch." "$test_tmp/agy-custom-dir-use" || {
      kill "$custom_holder" 2>/dev/null || true
      wait "$custom_holder" 2>/dev/null || true
      fail "blocked caller-AGY_DIR use reports plain message" "$(cat "$test_tmp/agy-custom-dir-use")"
    }
    kill "$custom_holder"; wait "$custom_holder" 2>/dev/null || true

    omarchy-agent-account-remove agy work </dev/null >/dev/null
    rm -f "$OMARCHY_TEST_KEYRING".*
    omarchy-agent-account-remove agy main </dev/null >/dev/null
    [[ ! -e $custom_live && ! -e $AGY_DIR ]] &&
      [[ $(omarchy-agent-account-add --check | grep '^agy ') == "agy first" ]] ||
      fail "remove clears ~/.gemini/antigravity-cli/antigravity-oauth-token when AGY_DIR is set"
  )
  pass "AGY_DIR is ignored for agy add, check, file-only use, process detection, and remove"

  omarchy-agent-account-remove agy work </dev/null >/dev/null
  omarchy-agent-account-remove agy main </dev/null >/dev/null
  [[ ! -e $live_file && ! -e $k_old && ! -e $k_new ]] && grep -qx 'omarchy.agents showAgent agy false' "$OMARCHY_TEST_BAR_LOG" ||
    fail "removing last agy account clears both keyring entries, token file, and hides agy"
  pass "remove handles non-seated, seated, and last agy accounts"
)

# An agy that keeps its sign-in under one keyring username only ever sees that
# one: switching accounts updates it and never adds the other, and a keyring
# write that fails during a switch leaves the previous account everywhere.
(
  export HOME="$test_tmp/agy1-home" XDG_STATE_HOME="$test_tmp/agy1-state" OMARCHY_TEST_KEYRING="$test_tmp/agy1-keyring"
  export OMARCHY_TEST_AGY_KEYRING_USER=antigravity
  k_old="$OMARCHY_TEST_KEYRING.antigravity"
  k_new="$OMARCHY_TEST_KEYRING.antigravity-unified"
  live_file="$HOME/.gemini/antigravity-cli/antigravity-oauth-token"
  mkdir -p "$HOME"

  OMARCHY_TEST_LOGIN_UUID=one-1 OMARCHY_TEST_LOGIN_EMAIL=main@example.com omarchy-agent-account-add agy </dev/null >/dev/null
  OMARCHY_TEST_LOGIN_UUID=one-2 OMARCHY_TEST_LOGIN_EMAIL=work@example.com omarchy-agent-account-add agy Work </dev/null >/dev/null
  omarchy-agent-account-use agy main >/dev/null
  grep -q "at-one-1" "$k_old" && grep -q "at-one-1" "$live_file" && [[ ! -e $k_new ]] ||
    fail "switching agy accounts keeps to the keyring username agy uses" "$(ls "$test_tmp" | grep agy1-keyring)"
  omarchy-agent-account-use agy work >/dev/null
  grep -q "at-one-2" "$k_old" && [[ ! -e $k_new ]] ||
    fail "switching back keeps to the keyring username agy uses"
  pass "switching agy accounts never adds a keyring entry agy doesn't use"

  # Both names in use, and the second store fails: the first is put back.
  cp "$k_old" "$k_new"
  mkdir -p "$test_tmp/agy1-bin"
  cat >"$test_tmp/agy1-bin/secret-tool" <<'SH'
#!/bin/bash
if [[ $1 == "store" && " $* " == *" antigravity "* ]]; then
  cat >/dev/null
  echo "secret-tool: keyring store failed" >&2
  exit 1
fi
exec "$OMARCHY_TEST_REAL_SECRET_TOOL" "$@"
SH
  chmod +x "$test_tmp/agy1-bin/secret-tool"
  if OMARCHY_TEST_REAL_SECRET_TOOL="$(command -v secret-tool)" PATH="$test_tmp/agy1-bin:$PATH" \
    omarchy-agent-account-use agy main >"$test_tmp/agy1-partial" 2>&1; then
    fail "a failed keyring write refuses the switch"
  fi
  grep -q "at-one-2" "$k_new" && grep -q "at-one-2" "$k_old" ||
    fail "a keyring write that fails during a switch leaves the previous account in both entries" "$(cat "$test_tmp/agy1-partial")"
  pass "a keyring write that fails during a switch leaves the previous account in both entries"
)
