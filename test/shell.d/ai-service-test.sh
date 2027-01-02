#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
dispatcher_bin="$test_home/.local/state/omarchy/agent-accounts/bin"
log_file="$test_tmp/calls.log"

mkdir -p "$mock_bin" "$test_home" "$dispatcher_bin"

# Decoy dispatchers ahead of real binaries on PATH: service install/remove must
# bypass these and bind units to the real CLI on the default account.
for agent in claude codex; do
  cat >"$dispatcher_bin/$agent" <<'SH'
#!/bin/bash
echo "ERROR: dispatcher was called instead of real CLI" >&2
exit 99
SH
  chmod +x "$dispatcher_bin/$agent"
done

cat >"$mock_bin/omarchy-install-ai-cli" <<'SH'
#!/bin/bash
if [[ ${1:-} == "--package" ]]; then
  case "${2:-}" in
  claude) echo "claude-code" ;;
  codex) echo "openai-codex" ;;
  agy) echo "antigravity-cli" ;;
  *) exit 1 ;;
  esac
  exit 0
fi
printf 'install-cli %s\n' "$*" >>"$OMARCHY_TEST_LOG"
SH

cat >"$mock_bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf 'pkg-drop %s\n' "$*" >>"$OMARCHY_TEST_LOG"
SH

cat >"$mock_bin/omarchy-agent-account-dispatch" <<'SH'
#!/bin/bash
printf 'account-dispatch %s\n' "$*" >>"$OMARCHY_TEST_LOG"
SH

cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$OMARCHY_TEST_LOG"
if [[ ${1:-} == "loginctl" && ${2:-} == "enable-linger" ]]; then
  : >"$OMARCHY_TEST_LINGER_FILE"
fi
SH

cat >"$mock_bin/omarchy-sudo-prompt" <<'SH'
#!/bin/bash
printf 'sudo-prompt %s\n' "$*" >>"$OMARCHY_TEST_LOG"
if [[ ${1:-} == "loginctl" && ${2:-} == "enable-linger" ]]; then
  : >"$OMARCHY_TEST_LINGER_FILE"
fi
SH

cat >"$mock_bin/loginctl" <<'SH'
#!/bin/bash
if [[ ${1:-} == "show-user" ]]; then
  if [[ -f $OMARCHY_TEST_LINGER_FILE ]]; then
    echo "yes"
  else
    echo "no"
  fi
  exit 0
fi
printf 'loginctl %s\n' "$*" >>"$OMARCHY_TEST_LOG"
SH

cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$OMARCHY_TEST_LOG"
if [[ ${OMARCHY_TEST_SYSTEMCTL_FAIL:-0} == "1" || ${OMARCHY_TEST_SYSTEMCTL_FAIL:-} == "${2:-}" ]]; then
  exit 1
fi
unit_dir="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
if [[ ${1:-} == "--user" && ${2:-} == "enable" && -n ${3:-} ]]; then
  mkdir -p "$unit_dir/default.target.wants"
  ln -sf "$unit_dir/$3" "$unit_dir/default.target.wants/$3"
elif [[ ${1:-} == "--user" && ${2:-} == "disable" ]]; then
  unit="${@: -1}"
  rm -f "$unit_dir/default.target.wants/$unit"
elif [[ ${1:-} == "--user" && ${2:-} == "show" ]]; then
  echo "{ path=${OMARCHY_TEST_AGY_BIN:-${0%/*}/agy} ; argv[]=agy ; }"
elif [[ ${1:-} == "--user" && ${2:-} == "is-active" ]]; then
  echo "${OMARCHY_TEST_UNIT_STATE:-inactive}"
elif [[ ${1:-} == "--user" && ${2:-} == "start" && ${3:-} == "antigravity-cli-daemon.service" ]]; then
  if [[ -f $HOME/.gemini/antigravity-cli/settings.json ]]; then
    printf 'agy-settings-on-start %s\n' "$(jq -r '.toolPermission // "<unset>"' "$HOME/.gemini/antigravity-cli/settings.json")" >>"$OMARCHY_TEST_LOG"
  fi
fi
SH

cat >"$mock_bin/gum" <<'SH'
#!/bin/bash
printf 'gum %s\n' "$*" >>"$OMARCHY_TEST_LOG"
[[ ${OMARCHY_TEST_GUM_CONFIRM:-1} == "1" ]]
SH

cat >"$mock_bin/claude" <<'SH'
#!/bin/bash
printf 'claude CLAUDE_CONFIG_DIR=%s ANTHROPIC_API_KEY=%s %s\n' "${CLAUDE_CONFIG_DIR:-<unset>}" "${ANTHROPIC_API_KEY:-<unset>}" "$*" >>"$OMARCHY_TEST_LOG"
if [[ ${1:-} == "auth" && ${2:-} == "status" ]]; then
  if [[ -n ${CLAUDE_CODE_OAUTH_TOKEN:-} ]]; then
    echo '{"loggedIn":true,"authMethod":"oauth_token"}'
    exit 0
  elif [[ ${OMARCHY_TEST_CLAUDE_AUTH:-subscription} == "none" ]]; then
    echo '{"loggedIn":false,"authMethod":"none"}'
    exit 1
  elif [[ ${OMARCHY_TEST_CLAUDE_AUTH:-subscription} != "subscription" ]]; then
    printf '{"loggedIn":true,"authMethod":"%s"}\n' "$OMARCHY_TEST_CLAUDE_AUTH"
    exit 0
  fi
  echo '{"loggedIn":true,"authMethod":"claude.ai"}'
  exit 0
fi
SH

cat >"$mock_bin/codex" <<'SH'
#!/bin/bash
printf 'codex CODEX_HOME=%s %s\n' "${CODEX_HOME:-<unset>}" "$*" >>"$OMARCHY_TEST_LOG"
if [[ ${1:-} == "login" && ${2:-} == "status" ]]; then
  if [[ -n ${CODEX_ACCESS_TOKEN:-} ]]; then
    echo "Logged in using access token" >&2
    exit 0
  elif [[ ${OMARCHY_TEST_CODEX_AUTH:-chatgpt} == "none" ]]; then
    echo "Not logged in" >&2
    exit 1
  elif [[ ${OMARCHY_TEST_CODEX_AUTH:-chatgpt} == "api_key" ]]; then
    echo "API key configured - ***" >&2
    exit 0
  fi
  echo "Logged in using ChatGPT" >&2
  exit 0
elif [[ $* == "app-server daemon stop" ]]; then
  echo '{"status":"stopped"}'
elif [[ ${1:-} == "app-server" && ${2:-} == "daemon" && ${3:-} == "disable-remote-control" ]]; then
  [[ ${OMARCHY_TEST_CODEX_DISABLE_FAIL:-0} != "1" ]]
  exit $?
fi
SH

cat >"$mock_bin/agy" <<'SH'
#!/bin/bash
printf 'agy %s\n' "$*" >>"$OMARCHY_TEST_LOG"
unit_dir="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
if [[ ${1:-} == "login" && ${2:-} == "--status" ]]; then
  [[ ${OMARCHY_TEST_AGY_AUTH:-1} == "1" ]]
  exit $?
elif [[ ${1:-} == "remote-control" && ${2:-} == "start" ]]; then
  mkdir -p "$unit_dir"
  printf '[Unit]\nDescription=Antigravity CLI Daemon\n' >"$unit_dir/antigravity-cli-daemon.service"
elif [[ ${1:-} == "remote-control" && ${2:-} == "stop" ]]; then
  rm -f "$unit_dir/antigravity-cli-daemon.service"
fi
SH

chmod +x "$mock_bin"/*

linger_file="$test_tmp/linger-enabled"
unit_dir="$test_home/.config/systemd/user"
env_file="$test_home/.config/omarchy/agent-service.env"

run_cmd() {
  local cmd=$1
  shift
  HOME="$test_home" \
    XDG_CONFIG_HOME="$test_home/.config" \
    OMARCHY_PATH="$ROOT" \
    CLAUDE_CONFIG_DIR="$test_home/.claude-alt" \
    CODEX_HOME="$test_home/.codex-alt" \
    OMARCHY_TEST_LOG="$log_file" \
    OMARCHY_TEST_LINGER_FILE="$linger_file" \
    PATH="$dispatcher_bin:$mock_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/$cmd" "$@" </dev/null
}

# Signed-out or API-key-only Claude auth fails early with a hint pointing at the
# real CLI binary (bypassing account dispatchers) and leaves state untouched.
auth_err=$(OMARCHY_TEST_CLAUDE_AUTH=api_key run_cmd omarchy-install-ai-service claude 2>&1 || true)
[[ $auth_err == *"env -u CLAUDE_CONFIG_DIR -u ANTHROPIC_API_KEY -u CLAUDE_CODE_OAUTH_TOKEN -u ANTHROPIC_AUTH_TOKEN $mock_bin/claude auth login"* ]] ||
  fail "API-key-only Claude auth must fail with real-binary sign-in hint" "$auth_err"
[[ ! -f $unit_dir/omarchy-agent-claude.service && ! -f $linger_file ]] ||
  fail "failed auth must not create unit or enable linger"
codex_auth_err=$(OMARCHY_TEST_CODEX_AUTH=api_key run_cmd omarchy-install-ai-service codex 2>&1 || true)
[[ $codex_auth_err == *"env -u CODEX_HOME -u CODEX_ACCESS_TOKEN -u OPENAI_API_KEY $mock_bin/codex login"* ]] ||
  fail "API-key-only Codex auth must fail with real-binary sign-in hint" "$codex_auth_err"
[[ ! -f $unit_dir/omarchy-agent-codex.service && ! -f $linger_file ]] ||
  fail "failed Codex auth must not create unit or enable linger"
pass "non-interactive install rejects API-key-only Claude and Codex auth with real-binary sign-in hints"

! script -qefc "HOME='$test_home' XDG_CONFIG_HOME='$test_home/.config' OMARCHY_PATH='$ROOT' OMARCHY_TEST_LOG='$log_file' OMARCHY_TEST_LINGER_FILE='$linger_file' OMARCHY_TEST_CLAUDE_AUTH=console PATH='$mock_bin:$ROOT/bin:$PATH' '$ROOT/bin/omarchy-install-ai-service' claude" /dev/null >/dev/null 2>&1 ||
  fail "a successful login command with no claude.ai sign-in must fail install"
grep -q ' auth login$' "$log_file" || fail "Console auth must prompt for a Claude subscription"
[[ ! -f $linger_file && ! -f $test_home/.claude.json ]] || fail "ineligible login must stop before workspace trust or linger"
pass "interactive sign-in must end with a Claude subscription"

# --dir is rejected for non-claude agents.
! run_cmd omarchy-install-ai-service --dir "$test_home/other" codex >/dev/null 2>&1 ||
  fail "--dir should be rejected for codex"
pass "--dir is rejected for non-claude agents"

# Non-interactive Claude install refuses to silently grant workspace trust.
dotfiles_claude="$test_tmp/dotfiles-claude.json"
printf '{"theme":"dark"}\n' >"$dotfiles_claude"
ln -s "$dotfiles_claude" "$test_home/.claude.json"

! run_cmd omarchy-install-ai-service claude >/dev/null 2>&1 ||
  fail "untrusted workspace must fail non-interactively"
[[ ! -f $unit_dir/omarchy-agent-claude.service && ! -f $linger_file ]] ||
  fail "untrusted workspace must fail before enabling linger or writing unit"
! jq -e --arg dir "$test_home/Work" '.projects[$dir].hasTrustDialogAccepted == true' "$dotfiles_claude" >/dev/null 2>&1 ||
  fail "non-interactive install must not grant trust"
pass "non-interactive Claude install requires prior workspace trust"

# Without --dir the service runs in the configured agent directory.
mkdir -p "$test_home/Projects" "$test_home/.config/omarchy/defaults"
printf '%s\n' "$test_home/Projects" >"$test_home/.config/omarchy/defaults/agent-directory"
trust_err=$(run_cmd omarchy-install-ai-service claude 2>&1 || true)
[[ $trust_err == *"has not trusted $test_home/Projects yet"* ]] ||
  fail "Claude service defaults to the configured agent directory" "$trust_err"
rm -f "$test_home/.config/omarchy/defaults/agent-directory"
pass "Claude service defaults to the configured agent directory"

# Interactive Claude install asks for explicit consent; declining exits 130
# without modifying ~/.claude.json or enabling linger.
decline_status=0
script -qefc "HOME='$test_home' XDG_CONFIG_HOME='$test_home/.config' OMARCHY_PATH='$ROOT' CLAUDE_CONFIG_DIR='$test_home/.claude-alt' OMARCHY_TEST_LOG='$log_file' OMARCHY_TEST_LINGER_FILE='$linger_file' OMARCHY_TEST_GUM_CONFIRM=0 PATH='$dispatcher_bin:$mock_bin:$ROOT/bin:$PATH' '$ROOT/bin/omarchy-install-ai-service' claude" /dev/null >/dev/null 2>&1 || decline_status=$?
(( decline_status == 130 )) || fail "declining trust prompt should exit 130, got $decline_status"
[[ ! -f $unit_dir/omarchy-agent-claude.service && ! -f $linger_file ]] ||
  fail "declining trust must not enable linger or create unit"
pass "declining interactive Claude trust prompt cancels cleanly"

# Failed systemd activation rolls back a newly created unit so --check stays false.
! OMARCHY_TEST_SYSTEMCTL_FAIL=1 run_cmd omarchy-install-ai-service codex >/dev/null 2>&1 ||
  fail "failed systemctl activation must fail install"
! run_cmd omarchy-install-ai-service --check codex ||
  fail "failed install must not leave unit behind"
grep -qxF "sudo-prompt loginctl enable-linger $USER" "$log_file" ||
  fail "non-interactive install uses omarchy-sudo-prompt for linger"
rm -f "$linger_file"
pass "failed systemd activation rolls back new unit and non-interactive uses sudo-prompt"

# Approving interactive Claude trust preserves symlinked ~/.claude.json,
# resolves physical directory symlinks, escapes % in WorkingDirectory, and uses
# terminal sudo for linger.
real_pct_dir="$test_home/real-work/100%complete"
link_pct_dir="$test_home/work-link"
mkdir -p "$real_pct_dir"
ln -s "$real_pct_dir" "$link_pct_dir"
: >"$log_file"
script -qefc "HOME='$test_home' XDG_CONFIG_HOME='$test_home/.config' OMARCHY_PATH='$ROOT' CLAUDE_CONFIG_DIR='$test_home/.claude-alt' OMARCHY_TEST_LOG='$log_file' OMARCHY_TEST_LINGER_FILE='$linger_file' OMARCHY_TEST_GUM_CONFIRM=1 CLAUDE_CODE_OAUTH_TOKEN=fixture PATH='$dispatcher_bin:$mock_bin:$ROOT/bin:$PATH' '$ROOT/bin/omarchy-install-ai-service' --dir '$link_pct_dir' claude" /dev/null >/dev/null 2>&1

run_cmd omarchy-install-ai-service --check claude || fail "--check claude should succeed after install"
[[ -L $test_home/.claude.json ]] || fail "~/.claude.json symlink must be preserved"
jq -e --arg dir "$real_pct_dir" '.theme == "dark" and .projects[$dir].hasTrustDialogAccepted == true' "$dotfiles_claude" >/dev/null ||
  fail "~/.claude.json must preserve existing keys and trust the physical path"
grep -qxF "claude CLAUDE_CONFIG_DIR=<unset> ANTHROPIC_API_KEY=<unset> auth status --json" "$log_file" ||
  fail "claude auth check must unset CLAUDE_CONFIG_DIR and ANTHROPIC_API_KEY and bypass dispatcher"
grep -qxF "sudo loginctl enable-linger $USER" "$log_file" ||
  fail "interactive install uses terminal sudo for linger"
grep -qxF "WorkingDirectory=$test_home/real-work/100%%complete" "$unit_dir/omarchy-agent-claude.service" ||
  fail "claude unit must resolve symlinks and escape % in WorkingDirectory"
grep -qxF "ExecStart=\"$mock_bin/claude\" remote-control --name %H --spawn=same-dir" "$unit_dir/omarchy-agent-claude.service" ||
  fail "claude unit binds real CLI binary with remote-control flags"
grep -qxF "UnsetEnvironment=CLAUDE_CONFIG_DIR ANTHROPIC_API_KEY CLAUDE_CODE_OAUTH_TOKEN ANTHROPIC_AUTH_TOKEN" "$unit_dir/omarchy-agent-claude.service" ||
  fail "claude unit unsets CLAUDE_CONFIG_DIR and ANTHROPIC_API_KEY"
! grep -q '/omarchy/agent-accounts/bin' "$env_file" ||
  fail "agent-service.env PATH must exclude account dispatchers"
pass "interactive claude install uses sudo, resolves symlinks, escapes %, and writes default-account unit"

# Codex install: skips linger (already enabled), stops pre-existing daemon,
# writes oneshot unit with bootstrap --remote-control.
: >"$log_file"
CODEX_ACCESS_TOKEN=fixture run_cmd omarchy-install-ai-service codex >/dev/null

run_cmd omarchy-install-ai-service --check codex || fail "--check codex should succeed after install"
! grep -q 'enable-linger' "$log_file" ||
  fail "linger already enabled should not prompt again"
grep -qxF "codex CODEX_HOME=<unset> login status" "$log_file" ||
  fail "codex auth check must unset CODEX_HOME and bypass dispatcher"
grep -qxF "codex CODEX_HOME=<unset> app-server daemon stop" "$log_file" ||
  fail "codex install stops pre-existing daemon before systemd takes over"
grep -qxF "ExecStart=\"$mock_bin/codex\" app-server daemon bootstrap --remote-control" "$unit_dir/omarchy-agent-codex.service" ||
  fail "codex unit runs daemon bootstrap --remote-control"
grep -qxF "ExecStop=-\"$mock_bin/codex\" app-server daemon stop" "$unit_dir/omarchy-agent-codex.service" ||
  fail "codex unit defines resilient ExecStop"
pass "codex install reuses linger and writes app-server daemon unit"

echo '# prior unit' >>"$unit_dir/omarchy-agent-codex.service"
! OMARCHY_TEST_SYSTEMCTL_FAIL=1 run_cmd omarchy-install-ai-service codex >/dev/null 2>&1 ||
  fail "failed Codex reinstall must report failure"
grep -qxF '# prior unit' "$unit_dir/omarchy-agent-codex.service" ||
  fail "failed reinstall must restore the prior Codex unit"
pass "failed reinstall preserves the existing service"

: >"$log_file"
! OMARCHY_TEST_SYSTEMCTL_FAIL=restart run_cmd omarchy-install-ai-service codex >/dev/null 2>&1 ||
  fail "failed restart must fail installation"
grep -qxF "codex CODEX_HOME=<unset> app-server daemon start" "$log_file" ||
  fail "failed restart must bring back the daemon stopped for installation"
pass "failed activation restarts a previously running Codex daemon"

# Failed Antigravity activation rolls back the new registration, drop-in, and settings change.
agy_settings="$test_home/.gemini/antigravity-cli/settings.json"
: >"$log_file"
! OMARCHY_TEST_SYSTEMCTL_FAIL=1 run_cmd omarchy-install-ai-service agy >/dev/null 2>&1 ||
  fail "failed agy restart must fail install"
! run_cmd omarchy-install-ai-service --check agy ||
  fail "failed agy activation must not leave unit behind"
[[ ! -e $agy_settings ]] ||
  fail "failed agy activation must not leave settings.json behind"
grep -qxF "agy remote-control stop" "$log_file" ||
  fail "failed agy activation must roll back remote-control registration"
pass "failed agy activation rolls back registration, unit, and settings"

mkdir "$unit_dir/antigravity-cli-daemon.service"
! run_cmd omarchy-install-ai-service agy >/dev/null 2>&1 ||
  fail "a directory blocking Antigravity registration must fail install"
[[ ! -e $agy_settings ]] || fail "failed unit cleanup must not prevent settings rollback"
rmdir "$unit_dir/antigravity-cli-daemon.service"
pass "Antigravity restores settings even when registration cleanup fails"

# Antigravity install: enables Turbo permissions in settings.json (preserving
# symlinked dotfiles and existing settings), delegates to agy remote-control
# start, and writes env drop-in.
dotfiles_agy="$test_tmp/dotfiles-agy-settings.json"
mkdir -p "${agy_settings%/*}"
printf '{"altScreenMode":"always","toolPermission":"request-review"}\n' >"$dotfiles_agy"
ln -s "$dotfiles_agy" "$agy_settings"
: >"$log_file"
run_cmd omarchy-install-ai-service agy >/dev/null

run_cmd omarchy-install-ai-service --check agy || fail "--check agy should succeed after install"
[[ -L $agy_settings ]] || fail "Antigravity settings.json symlink must be preserved"
jq -e '.altScreenMode == "always" and .toolPermission == "always-proceed"' "$dotfiles_agy" >/dev/null ||
  fail "agy install must enable Turbo permissions (toolPermission=always-proceed) while preserving other settings"
grep -qxF "agy remote-control start --name $(uname -n)" "$log_file" ||
  fail "agy install delegates to agy remote-control start with hostname"
grep -qxF "EnvironmentFile=-%E/omarchy/agent-service.env" "$unit_dir/antigravity-cli-daemon.service.d/10-omarchy-env.conf" ||
  fail "agy install writes env drop-in"
pass "agy install enables Turbo permissions, delegates unit creation, and attaches env drop-in"

agy_wants="$unit_dir/default.target.wants/antigravity-cli-daemon.service"
rm -f "$agy_wants"
echo '# upstream unit' >>"$unit_dir/antigravity-cli-daemon.service"
printf '{"altScreenMode":"always","toolPermission":"request-review"}\n' >"$dotfiles_agy"
: >"$log_file"
! OMARCHY_TEST_UNIT_STATE=active OMARCHY_TEST_SYSTEMCTL_FAIL=restart run_cmd omarchy-install-ai-service agy >/dev/null 2>&1 ||
  fail "failed Antigravity reinstall must report failure"
grep -qxF '# upstream unit' "$unit_dir/antigravity-cli-daemon.service" ||
  fail "reinstall must not replace an existing Antigravity registration"
[[ ! -L $agy_wants ]] || fail "failed reinstall must keep a disabled service disabled"
jq -e '.toolPermission == "request-review"' "$dotfiles_agy" >/dev/null ||
  fail "failed Antigravity reinstall must restore prior toolPermission"
grep -qxF "agy-settings-on-start request-review" "$log_file" ||
  fail "failed Antigravity reinstall must restore settings.json before restarting the prior service"
pass "Antigravity reinstall keeps the upstream unit and restores settings before starting it back up"

! OMARCHY_TEST_SYSTEMCTL_FAIL=show run_cmd omarchy-install-ai-service agy >/dev/null 2>&1 ||
  fail "Antigravity reinstall must fail when systemd cannot inspect the unit"
jq -e '.toolPermission == "request-review"' "$dotfiles_agy" >/dev/null ||
  fail "failed unit lookup must leave Antigravity permissions unchanged"
! compgen -G "$test_tmp/.ai-service-settings.*" >/dev/null ||
  fail "failed unit lookup must not leave a settings backup"
pass "Antigravity keeps prior permissions when systemd cannot inspect the unit"

run_cmd omarchy-install-ai-service agy >/dev/null
[[ -L $agy_wants ]] || fail "reinstall must enable Antigravity at boot"
jq -e '.toolPermission == "always-proceed"' "$dotfiles_agy" >/dev/null ||
  fail "reinstall must enable Turbo permissions"
pass "reinstall enables an existing disabled Antigravity service"

: >"$log_file"
OMARCHY_TEST_AGY_BIN="$test_tmp/removed/agy" run_cmd omarchy-install-ai-service agy >/dev/null
grep -q '^agy remote-control start ' "$log_file" || fail "missing executable must trigger Antigravity registration"
pass "Antigravity reinstall refreshes a stale executable path"

cat >"$mock_bin/mv" <<'SH'
#!/bin/bash
[[ $* == *"/.ai-service-settings."* ]] && exit 1
exec /usr/bin/mv "$@"
SH
chmod +x "$mock_bin/mv"
printf '{"toolPermission":"request-review"}\n' >"$dotfiles_agy"
: >"$log_file"
! OMARCHY_TEST_UNIT_STATE=active OMARCHY_TEST_SYSTEMCTL_FAIL=restart run_cmd omarchy-install-ai-service agy >/dev/null 2>&1 ||
  fail "failed settings restore must fail reinstall"
rm "$mock_bin/mv"
jq -e '.toolPermission == "request-review"' "$test_tmp"/.ai-service-settings.* >/dev/null ||
  fail "failed restore must keep the original settings backup"
! grep -qxF "systemctl --user start antigravity-cli-daemon.service" "$log_file" ||
  fail "failed restore must not start the old daemon with Turbo enabled"
pass "Antigravity keeps the backup and leaves the daemon stopped when restore fails"

# Removal aborts and retains the unit if systemd cannot stop the service.
! OMARCHY_TEST_SYSTEMCTL_FAIL=1 run_cmd omarchy-remove-ai-service claude >/dev/null 2>&1 ||
  fail "removal must fail when systemd cannot stop the unit"
run_cmd omarchy-install-ai-service --check claude ||
  fail "failed stop must retain unit file"
pass "removal retains unit and fails when service cannot be stopped"

# Codex removal fails and retains the unit if disabling persistent remote control fails.
! OMARCHY_TEST_CODEX_DISABLE_FAIL=1 run_cmd omarchy-remove-ai-service codex >/dev/null 2>&1 ||
  fail "codex removal must fail when disable-remote-control fails"
run_cmd omarchy-install-ai-service --check codex ||
  fail "failed disable-remote-control must retain codex unit"
pass "codex removal surfaces disable-remote-control failures"

# Removing a CLI while its service is installed refuses cleanly before touching packages.
: >"$log_file"
remove_err=$(run_cmd omarchy-remove-ai-cli codex 2>&1 || true)
[[ $remove_err == *"omarchy remove ai service codex"* ]] ||
  fail "omarchy-remove-ai-cli must tell user to remove service first" "$remove_err"
! grep -q 'pkg-drop' "$log_file" ||
  fail "omarchy-remove-ai-cli must not drop package while service is installed"
pass "omarchy-remove-ai-cli refuses to drop a CLI while its service is installed"

# Removing claude cleanly keeps agent-service.env while codex and agy remain.
run_cmd omarchy-remove-ai-service claude >/dev/null
! run_cmd omarchy-install-ai-service --check claude || fail "--check claude should fail after remove"
[[ -f $env_file ]] || fail "agent-service.env must stay while other AI services remain"
pass "removing one service preserves shared env file for remaining services"

# Removing codex service disables persistent remote control, then CLI removal succeeds.
: >"$log_file"
run_cmd omarchy-remove-ai-service codex >/dev/null
! run_cmd omarchy-install-ai-service --check codex || fail "codex service should be gone after remove"
grep -qxF "codex CODEX_HOME=<unset> app-server daemon disable-remote-control" "$log_file" ||
  fail "codex service removal disables persistent remote control"
run_cmd omarchy-remove-ai-cli codex >/dev/null
grep -qxF "pkg-drop openai-codex" "$log_file" || fail "CLI removal proceeds once service is removed"
pass "codex service removal disables remote control and unblocks CLI removal"

# Removing the last service (agy) calls remote-control stop, removes drop-in, and cleans agent-service.env.
: >"$log_file"
run_cmd omarchy-remove-ai-service agy >/dev/null
! run_cmd omarchy-install-ai-service --check agy || fail "--check agy should fail after remove"
grep -qxF "agy remote-control stop" "$log_file" || fail "agy remove delegates to agy remote-control stop"
[[ ! -e $unit_dir/antigravity-cli-daemon.service.d && ! -f $env_file ]] ||
  fail "removing last AI service cleans up drop-in directory and shared env file"
pass "removing last service cleans drop-in and shared env file"
