#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq
require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_STATE_HOME="$test_tmp/state"
mkdir -p "$HOME/.config/claude" "$HOME/.config/codex"
export PATH="$ROOT/bin:$PATH"
state=omarchy-agent-account-state

printf 'rules\n' >"$HOME/.config/claude/CLAUDE.md"

# Own environment moves the primary: new accounts link into it, not ~/.claude.
pending=$(CLAUDE_CONFIG_DIR="$HOME/.config/claude" $state begin claude work 0)
[[ -L $pending/CLAUDE.md && $(readlink -f "$pending/CLAUDE.md") == "$HOME/.config/claude/CLAUDE.md" ]] ||
  fail "an added account links the primary named by CLAUDE_CONFIG_DIR" "$(ls -l "$pending")"
[[ ! -e $HOME/.claude ]] || fail "a moved primary leaves ~/.claude alone" "$(ls -la "$HOME/.claude")"
[[ -d $HOME/.config/claude/skills ]] || fail "shared directories are made in the moved primary"
pass "a moved Claude primary is where added accounts link"

[[ $(CLAUDE_CONFIG_DIR='$HOME/.config/claude' $state primary claude) == "$HOME/.config/claude" ]] ||
  fail "the moved primary is expanded"
[[ $(CLAUDE_CONFIG_DIR='.config/claude' $state primary claude) == "$HOME/.config/claude" ]] ||
  fail "a relative home is anchored at the home directory"
[[ $(CODEX_HOME="$HOME/.config/codex" $state primary codex) == "$HOME/.config/codex" ]] ||
  fail "CODEX_HOME moves the Codex primary"
[[ $(GROK_HOME="$HOME/.config/grok" $state primary grok) == "$HOME/.config/grok" ]] ||
  fail "GROK_HOME moves the Grok primary"
pass "every provider's home variable moves its primary"

# A session the wrapper started names its own account in the variable, even
# when the account is Main (empty), so that never reads as the primary.
for pinned in "$HOME/.local/state/omarchy/agents/accounts/claude/work" ""; do
  [[ $(OMARCHY_AGENT_CLAUDE_HOME="$pinned" CLAUDE_CONFIG_DIR="$pinned" $state primary claude) == "$HOME/.claude" ]] ||
    fail "a pinned session keeps ~/.claude as the primary (pin='$pinned')"
done
[[ $(OMARCHY_AGENT_CLAUDE_HOME='' CLAUDE_CONFIG_DIR="$HOME/.config/claude" $state primary claude) == "$HOME/.claude" ]] ||
  fail "an empty pin keeps ~/.claude as the primary"
pass "a pinned session never takes its account's home for the primary"

# Nothing set: what it always was.
[[ $($state primary claude) == "$HOME/.claude" && $($state primary codex) == "$HOME/.codex" && $($state primary grok) == "$HOME/.grok" ]] ||
  fail "without the variables the primary is ~/.<provider>"
[[ $(CLAUDE_CONFIG_DIR= $state primary claude) == "$HOME/.claude" ]] || fail "an empty variable is not a home"
mkdir -p "$HOME/.claude"
printf 'rules\n' >"$HOME/.claude/CLAUDE.md"
pending=$($state begin claude home 0)
[[ $(readlink "$pending/CLAUDE.md") == "$HOME/.claude/CLAUDE.md" ]] || fail "the default primary is linked as before"
pass "the default primary is ~/.<provider>"

# ~/.claude.json belongs to the default home alone: a moved primary keeps its
# profile inside it, as Claude Code does.
python3 -I - "$ROOT/bin/$state" <<'PY'
import importlib.machinery, importlib.util, os, sys
from pathlib import Path

loader = importlib.machinery.SourceFileLoader("state", sys.argv[1])
spec = importlib.util.spec_from_loader(loader.name, loader)
state = importlib.util.module_from_spec(spec)
sys.dont_write_bytecode = True
loader.exec_module(state)
home = Path.home()

assert state.claude_account_file(home / ".claude") == home / ".claude.json"
os.environ["CLAUDE_CONFIG_DIR"] = str(home / ".claude")
assert state.claude_account_file(home / ".claude") == home / ".claude.json"
os.environ["CLAUDE_CONFIG_DIR"] = str(home / ".config/claude")
assert state.claude_account_file(home / ".config/claude") == home / ".config/claude/.claude.json"
assert state.claude_account_file(home / ".claude") == home / ".claude/.claude.json"
os.environ["OMARCHY_AGENT_CLAUDE_HOME"] = ""
assert state.claude_account_file(home / ".claude") == home / ".claude.json"
PY
pass "Claude's account file follows the primary"

# Signed in at the moved primary, adding is an additional account.
rm -rf "$HOME/.claude" "$HOME/.claude.json" "$XDG_STATE_HOME"
printf '{"oauthAccount":{"accountUuid":"u1","emailAddress":"me@example.com"}}\n' >"$HOME/.config/claude/.claude.json"
printf '{"claudeAiOauth":{"refreshToken":"t"}}\n' >"$HOME/.config/claude/.credentials.json"
[[ $(omarchy-agent-account-add --check | grep '^claude ') == "claude first" ]] || fail "nothing is signed in without the variable"
rm -rf "$XDG_STATE_HOME"
[[ $(CLAUDE_CONFIG_DIR="$HOME/.config/claude" omarchy-agent-account-add --check | grep '^claude ') == "claude additional" ]] ||
  fail "a login in the moved primary counts as signed in"
pass "sign-in checks look at the moved primary"
