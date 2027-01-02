#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agents-core.sh"
unset PI_CODING_AGENT_DIR OPENCODE_CONFIG_DIR COPILOT_HOME QWEN_HOME MINIMAX_DATA_DIR

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
agent_file="$test_home/.config/omarchy/defaults/agent"
notification_history="$test_tmp/notification-history"
agent_open_log="$test_tmp/agent-open"
launch_log="$test_tmp/launch"
inline_log="$test_tmp/inline"
install_log="$test_tmp/install"
install_history="$test_tmp/install-history"
stub_log="$test_tmp/stubs"
terminal_log="$test_tmp/terminal"
menu_log="$test_tmp/menu"
muse_login_log="$test_tmp/muse-login"
clipboard_log="$test_tmp/clipboard"
mkdir -p "$mock_bin" "$test_home"

cat >"$mock_bin/omarchy-install-chromium-claude" <<'SH'
#!/bin/bash
echo claude-extension >>"$OMARCHY_TEST_STUB_LOG"
if [[ ${OMARCHY_TEST_EXTENSION_FAIL:-false} == "true" ]]; then
  echo "Extension installation failed" >&2
  exit 1
fi
SH

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >>"$OMARCHY_TEST_NOTIFICATION_HISTORY"
SH

cat >"$mock_bin/wl-copy" <<'SH'
#!/bin/bash
cat >"$OMARCHY_TEST_CLIPBOARD"
SH

cat >"$mock_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
[[ $1 == ${OMARCHY_TEST_MISSING_COMMAND:-} ]]
SH

cat >"$mock_bin/omarchy-launch-tui" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_AGENT_LAUNCH_LOG"
SH

cat >"$mock_bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_AGENT_TERMINAL_LOG"
SH

cat >"$mock_bin/opencode" <<'SH'
#!/bin/bash
printf '%s\0' opencode "$@" >"$OMARCHY_TEST_AGENT_INLINE_LOG"
SH

cat >"$mock_bin/pi" <<'SH'
#!/bin/bash
printf '%s\0' pi "$@" >"$OMARCHY_TEST_AGENT_INLINE_LOG"
SH

cat >"$mock_bin/omarchy-install-ai-cli" <<'SH'
#!/bin/bash
# Which agents are packages is the real installer's to say.
[[ $1 == "--package" ]] && exec "$OMARCHY_PATH/bin/omarchy-install-ai-cli" "$@"
printf '%s\n' "$*" >>"$OMARCHY_TEST_INSTALL_HISTORY"
if [[ $1 == "--check" ]]; then
  [[ ${OMARCHY_TEST_AGENT_INSTALLED:-false} == "true" ]]
  exit
fi
printf '%s\0' "$@" >"$OMARCHY_TEST_INSTALL_LOG"
[[ ${OMARCHY_TEST_INSTALL_FAIL:-false} != "true" ]]
SH

cat >"$mock_bin/omarchy-menu" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_AGENT_MENU_LOG"
SH

cat >"$mock_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
echo "Agents install through omarchy-install-ai-cli" >&2
exit 1
SH
ln -s omarchy-pkg-add "$mock_bin/omarchy-pkg-aur-add"

cat >"$mock_bin/muse" <<'SH'
#!/bin/bash
if [[ ${1:-} == "login" ]]; then
  printf 'muse %s\n' "$*" >>"$OMARCHY_TEST_MUSE_LOGIN_LOG"
else
  printf '%s\0' muse "$@" >"$OMARCHY_TEST_AGENT_INLINE_LOG"
fi
SH

cat >"$mock_bin/omarchy-test-noop" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH

for command in gum hyprctl omarchy-webapp-remove-all omarchy-tui-remove-all omarchy-pkg-drop; do
  ln -s omarchy-test-noop "$mock_bin/$command"
done

chmod +x "$mock_bin"/*

export HOME="$test_home"
export PATH="$mock_bin:$ROOT/bin:$PATH"
export OMARCHY_TEST_NOTIFICATION_HISTORY="$notification_history"
export OMARCHY_TEST_AGENT_OPEN_LOG="$agent_open_log"
export OMARCHY_TEST_AGENT_LAUNCH_LOG="$launch_log"
export OMARCHY_TEST_AGENT_INLINE_LOG="$inline_log"
export OMARCHY_TEST_INSTALL_LOG="$install_log"
export OMARCHY_TEST_INSTALL_HISTORY="$install_history"
export OMARCHY_TEST_STUB_LOG="$stub_log"
export OMARCHY_TEST_AGENT_TERMINAL_LOG="$terminal_log"
export OMARCHY_TEST_AGENT_MENU_LOG="$menu_log"
export OMARCHY_TEST_MUSE_LOGIN_LOG="$muse_login_log"
export OMARCHY_TEST_CLIPBOARD="$clipboard_log"
export OMARCHY_PATH="$ROOT"

# An agent in ~/.local/bin is the user's own, from its own installer, and
# Remove Preinstalls has no business with it.
mkdir -p "$test_home/.local/bin"
printf '#!/bin/bash\necho own-claude\n' >"$test_home/.local/bin/claude"
chmod +x "$test_home/.local/bin/claude"
omarchy-remove-preinstalls >/dev/null
[[ $("$test_home/.local/bin/claude") == "own-claude" ]] || fail "Remove Preinstalls keeps an agent the user installed"
rm "$test_home/.local/bin/claude"
pass "Remove Preinstalls keeps an agent the user installed"


[[ -z $(omarchy-default-agent) ]] || fail "default agent is unset until one is chosen"
pass "default agent is unset until one is chosen"

: >"$launch_log"
if omarchy-agent >"$test_tmp/no-agent-output" 2>&1; then
  fail "agent launcher refuses to launch without a default"
fi
grep -Fq "Choose default agent with" "$test_tmp/no-agent-output" ||
  fail "agent launcher explains that no default is set"
[[ ! -s $launch_log ]] || fail "agent launcher starts nothing without a default"
pass "agent launcher refuses to launch without a default"

# The agents panel launches a running local model whether or not a default was
# chosen; it opens in pi, on pi's overlay, all the same.
cat >"$mock_bin/omarchy-models" <<'SH'
#!/bin/bash
[[ $1 == "overlay" ]] && printf '%s\n' "/overlays/$2-local.config" omarchy-local test-model
SH
chmod +x "$mock_bin/omarchy-models"
: >"$launch_log"
omarchy-agent --local-model test-model >"$test_tmp/local-output" 2>&1 ||
  fail "agent launcher opens a local model without a default: $(<"$test_tmp/local-output")"
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *"--extension /overlays/pi-local.config"* ]] ||
  fail "agent launcher points pi at the local model's overlay: ${launch_args[*]}"
rm "$mock_bin/omarchy-models"
pass "agent launcher opens a local model without a default"

# A provider with no harness of its own opens in OpenCode on the model its
# usage record has used most, under the id OpenCode lists it by rather than the
# record's short name for it, and on the one OpenCode last used there when it
# still lists it.
provider_bin="$test_tmp/provider-bin"
mkdir -p "$provider_bin" "$test_tmp/provider-state/omarchy/agents/usage" "$test_tmp/provider-state/opencode"
cat >"$provider_bin/opencode" <<'SH'
#!/bin/bash
if [[ $1 == "models" ]]; then
  printf '%s\n' "openrouter/other" "fireworks-ai/accounts/fireworks/models/kimi-k3" "fireworks-ai/accounts/fireworks/models/deepseek-v4p1-flash"
else
  printf '%s\0' opencode "$@" >"$OMARCHY_TEST_AGENT_INLINE_LOG"
fi
SH
chmod +x "$provider_bin/opencode"
echo '{"modelUsage":{"kimi-k3":{"inputTokens":5},"deepseek-v4.1-flash":{"inputTokens":3,"cacheReadInputTokens":9}}}' \
  >"$test_tmp/provider-state/omarchy/agents/usage/fireworks.json"
: >"$launch_log"
PATH="$provider_bin:$PATH" XDG_STATE_HOME="$test_tmp/provider-state" omarchy-agent --provider fireworks
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *'OPENCODE_CONFIG_CONTENT={"model":"fireworks-ai/accounts/fireworks/models/deepseek-v4p1-flash"}'*"opencode --auto --standalone" ]] ||
  fail "agent launcher opens a provider in OpenCode on its most-used model: ${launch_args[*]}"
pass "agent launcher opens a provider in OpenCode on its most-used model"

echo '{"recent":[{"providerID":"openrouter","modelID":"other"},{"providerID":"fireworks-ai","modelID":"accounts/fireworks/models/kimi-k3"}]}' \
  >"$test_tmp/provider-state/opencode/model.json"
: >"$launch_log"
PATH="$provider_bin:$PATH" XDG_STATE_HOME="$test_tmp/provider-state" omarchy-agent --provider fireworks
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *'"model":"fireworks-ai/accounts/fireworks/models/kimi-k3"'* ]] ||
  fail "agent launcher reopens a provider on the model OpenCode last used there: ${launch_args[*]}"
pass "agent launcher reopens a provider on the model last used there"

# --pick is for callers with nowhere to show an error, where stderr nobody sees
# would make them look broken. It opens the agents panel to set one up instead.
: >"$launch_log"
printf '#!/bin/bash
printf "%%s" "$*" >"$OMARCHY_TEST_SHELL_LOG"
' >"$mock_bin/omarchy-shell"
chmod +x "$mock_bin/omarchy-shell"
OMARCHY_TEST_SHELL_LOG="$test_tmp/shell" omarchy-agent --pick
[[ $(<"$test_tmp/shell") == "omarchy.agents open" ]] ||
  fail "--pick opens the agents panel when none is set" "$(<"$shell_log")"
[[ ! -s $launch_log ]] || fail "--pick starts nothing when no agent is set"
pass "--pick opens the agents panel when none is set"

# The agents panel starts the chosen agent itself, so a prompt waits on the clipboard.
: >"$clipboard_log"
: >"$notification_history"
OMARCHY_TEST_SHELL_LOG="$test_tmp/shell" omarchy-agent --pick --prompt "Diagnose this crash"
rm "$mock_bin/omarchy-shell"
[[ $(<"$clipboard_log") == "Diagnose this crash" ]] || fail "a prompt is kept on the clipboard while an agent is chosen"
grep -q "Choose an agent for this task" "$notification_history" || fail "choosing an agent for a prompt says where the prompt went"
[[ ! -s $launch_log ]] || fail "a prompt starts nothing before an agent is chosen"
pass "a prompt is kept on the clipboard while an agent is chosen"

source "$ROOT/default/bash/aliases"
[[ $(alias a) == "alias a='omarchy-agent --inline'" ]] ||
  fail "terminal alias launches the default agent inline"
pass "terminal alias launches the default agent inline"

grep -Fq 'o.bind("SUPER + SHIFT + CTRL + A", "Agent", "omarchy-agent --pick")' \
  "$ROOT/default/hypr/bindings/utilities.lua" ||
  fail "agent launcher has a keyboard shortcut"
pass "agent launcher has a keyboard shortcut"

cat >"$mock_bin/omarchy-agent" <<'SH'
#!/bin/bash
printf '%s\0' omarchy-agent "$@" >"$OMARCHY_TEST_AGENT_OPEN_LOG"
SH
chmod +x "$mock_bin/omarchy-agent"
hash -r

declare -A expected_agents=(
  [pi]="pi"
  [omp]="omp"
  [oh-my-pi]="omp"
  [opencode]="opencode"
  [open-code]="opencode"
  [ori]="ori"
  [openrouter]="ori"
  [claude]="claude"
  [claude-code]="claude"
  [codex]="codex"
  [crush]="crush"
  [grok]="grok"
  [agy]="agy"
  [antigravity]="agy"
  [antigravity-cli]="agy"
  [gemini]="agy"
  [gemini-cli]="agy"
  [copilot]="copilot"
  [github-copilot]="copilot"
  [kimi]="kimi"
  [kimi-code]="kimi"
  [qwen]="qwen"
  [qwen-code]="qwen"
  [dsh]="dsh"
  [deepseek]="dsh"
  [deepseek-harness]="dsh"
  [mcode]="mcode"
  [minimax-code]="mcode"
  [minimax]="mcode"
  [freebuff]="freebuff"
  [kilo]="kilo"
  [kilocode]="kilo"
  [kilo-code]="kilo"
  [devin]="devin"
  [devin-cli]="devin"
  [amp]="amp"
  [ampcode]="amp"
  [cursor]="cursor-agent"
  [cursor-agent]="cursor-agent"
  [muse]="muse"
  [muse-code]="muse"
  [musecode]="muse"
)

# The desktop apps installed on this machine don't decide who gets a launcher.
export XDG_DATA_DIRS="$test_home/no-data"
for selection in "${!expected_agents[@]}"; do
  expected=${expected_agents[$selection]}
  : >"$agent_open_log"
  : >"$stub_log"
  : >"$install_log"
  OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent "$selection"
  [[ $(omarchy-default-agent) == $expected ]] || fail "default agent canonicalizes $selection"

  # The extension comes with signing in to a Claude subscription, not with
  # choosing a default.
  ! grep -qx claude-extension "$stub_log" || fail "selecting $selection does not install the Claude extension"

  [[ ! -s $install_log ]] || fail "selecting an installed $selection installs nothing"

  mapfile -d '' -t agent_open_args <"$agent_open_log"
  [[ ${#agent_open_args[@]} == 1 && ${agent_open_args[0]} == "omarchy-agent" ]] ||
    fail "default agent opens $selection after selecting it"

  launcher="$test_home/.local/share/applications/omarchy-agent-$expected.desktop"
  grep -qx "Exec=omarchy-agent --agent $expected --app-id=org.omarchy.$expected" "$launcher" 2>/dev/null ||
    fail "installing $expected adds a launcher that starts it"
  icon=$(sed -n 's/^Icon=//p' "$launcher")
  [[ -f $ROOT/icons/papercraft/$icon.svg.tpl && -f $ROOT/icons/arcade/$icon.svg.tpl && -f $ROOT/applications/icons/$icon.png ]] ||
    fail "the $expected launcher's icon is in the icon sets"
done
pass "default agent selects and opens every supported provider and alias"
pass "each installed harness gets a launcher with its icon in the icon sets"

launchers="$test_home/.local/share/applications"
rm "$launchers/omarchy-agent-claude.desktop"
touch "$launchers/com.anthropic.Claude.desktop"
OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent claude
[[ ! -e $launchers/omarchy-agent-claude.desktop ]] || fail "an agent whose desktop app is installed gets no terminal launcher"
rm "$launchers/com.anthropic.Claude.desktop"
pass "an agent whose desktop app is installed gets no terminal launcher"
unset XDG_DATA_DIRS
[[ -f $agent_file && ! -e $test_home/.local/state/omarchy/defaults/agent ]] ||
  fail "default agent stores its selection in Omarchy user config"
pass "default agent stores its selection in Omarchy user config"

# The agents panel's star selects without opening, and only what is installed.
: >"$agent_open_log"
OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent --select codex
[[ $(omarchy-default-agent) == "codex" && ! -s $agent_open_log ]] || fail "--select makes an agent the default without opening it"
pass "--select makes an installed agent the default without opening it"

# Starring a subscription whose CLI isn't installed here installs it in a
# terminal first; the default changes only once it's there.
: >"$terminal_log"
OMARCHY_TEST_AGENT_INSTALLED=false omarchy-default-agent --select claude
[[ $(tr '\0' ' ' <"$terminal_log") == "omarchy-install-ai-cli claude && omarchy-default-agent --select claude " ]] ||
  fail "--select installs a missing CLI in a terminal" "$(tr '\0' ' ' <"$terminal_log")"
[[ $(omarchy-default-agent) == "codex" ]] || fail "--select leaves the default until the CLI is installed"
pass "--select installs a missing CLI before making it the default"

OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent pi
: >"$notification_history"
: >"$agent_open_log"
: >"$terminal_log"
omarchy-default-agent github-copilot
mapfile -d '' -t terminal_args <"$terminal_log"
[[ ${terminal_args[0]} == "omarchy-default-agent" && ${terminal_args[1]} == "--install" && ${terminal_args[2]} == "copilot" ]] ||
  fail "missing agent installation opens in a terminal"
[[ ! -s $notification_history ]] || fail "missing agent installation skips notifications"
[[ ! -s $agent_open_log ]] || fail "missing agent installation waits to open the agent"
[[ $(omarchy-default-agent) == "pi" ]] || fail "missing agent installation waits to change the selection"

omarchy-default-agent --install github-copilot >"$test_tmp/install-output"
[[ $(tr '\0' ' ' <"$install_log") == "copilot " ]] || fail "visible agent installation installs the agent"
[[ $(omarchy-default-agent) == "copilot" ]] || fail "visible agent installation changes the selection after the install succeeds"
[[ ! -s $notification_history ]] || fail "visible agent installation leaves progress to the terminal"
[[ $(<"$test_tmp/install-output") == $'\033[2J\033[3J\033[H' ]] ||
  fail "visible agent installation clears its terminal before opening the agent"
mapfile -d '' -t agent_open_args <"$agent_open_log"
[[ ${#agent_open_args[@]} == 2 && ${agent_open_args[0]} == "omarchy-agent" && ${agent_open_args[1]} == "--inline" ]] ||
  fail "newly installed agent opens in the installation terminal"
pass "missing agents install visibly and open in the same terminal"

rm "$mock_bin/hyprctl"
cat >"$mock_bin/hyprctl" <<SH
#!/bin/bash
if [[ \$1 == "clients" ]]; then
  echo '[{"pid": $$, "address": "0xc0ffee", "workspace": {"name": "special:qconsole"}}]'
else
  printf '%s\n' "\$*" >>"$test_tmp/dispatch"
fi
SH
chmod +x "$mock_bin/hyprctl"
: >"$agent_open_log"
omarchy-default-agent --install github-copilot >/dev/null
[[ ! -s $agent_open_log ]] || fail "an install from the Quake console leaves its floating terminal"
grep -qF 'hl.dsp.exec_cmd("omarchy-agent", { workspace = "special:qconsole silent" })' "$test_tmp/dispatch" ||
  fail "an install from the Quake console opens the agent tiled in the console"
grep -qF 'window = "address:0xc0ffee"' "$test_tmp/dispatch" ||
  fail "an install from the Quake console closes its floating terminal"
pass "an agent installed from the Quake console opens tiled in the console"

# A terminal serving every window from one process matches them all by PID, so
# the installer names its own window. The mock applies whatever title the
# installer printed to the console window alone, as the terminal would.
cat >"$mock_bin/hyprctl" <<SH
#!/bin/bash
if [[ \$1 == "clients" ]]; then
  title=\$(grep -ao 'omarchy-default-agent-[0-9]*' "$test_tmp/installer-tty" 2>/dev/null | head -n1)
  echo "[{\"pid\": $$, \"address\": \"0xdead\", \"title\": \"shell\", \"workspace\": {\"name\": \"1\"}},
        {\"pid\": $$, \"address\": \"0xc0ffee\", \"title\": \"\$title\", \"workspace\": {\"name\": \"special:qconsole\"}}]"
else
  printf '%s\n' "\$*" >>"$test_tmp/dispatch"
fi
SH
: >"$test_tmp/dispatch"
: >"$agent_open_log"
omarchy-default-agent --install github-copilot >"$test_tmp/installer-tty"
[[ ! -s $agent_open_log ]] || fail "an install from a shared terminal process leaves its floating terminal"
grep -qF 'window = "address:0xc0ffee"' "$test_tmp/dispatch" ||
  fail "an install from a shared terminal process closes its own window"
! grep -qF 'address:0xdead' "$test_tmp/dispatch" ||
  fail "an install from a shared terminal process leaves the terminal's other windows alone"
rm "$mock_bin/hyprctl"
ln -s omarchy-test-noop "$mock_bin/hyprctl"
pass "an install from a terminal sharing one process across windows finds its own window"

: >"$notification_history"
: >"$agent_open_log"
: >"$terminal_log"
OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent github-copilot
[[ ! -s $terminal_log ]] || fail "installed agent selection skips the terminal"
[[ ! -s $notification_history ]] || fail "installed agent selection skips notifications"
mapfile -d '' -t agent_open_args <"$agent_open_log"
[[ ${#agent_open_args[@]} == 1 && ${agent_open_args[0]} == "omarchy-agent" ]] ||
  fail "installed agent opens in a new terminal after selection"
pass "installed agents select and open without notifications"

: >"$agent_open_log"
if omarchy-default-agent unsupported >"$test_tmp/invalid-output" 2>&1; then
  fail "default agent rejects unsupported providers"
fi
grep -F "Usage: omarchy-default-agent" "$test_tmp/invalid-output" >/dev/null ||
  fail "default agent explains supported providers"
[[ $(omarchy-default-agent) == "copilot" ]] || fail "invalid selection preserves the current default agent"
[[ ! -s $agent_open_log ]] || fail "invalid selection does not open an agent"
pass "default agent rejects unsupported providers without changing the selection"

# --installed answers for one harness, as the launcher migration asks it,
# without selecting, installing or opening anything.
: >"$agent_open_log"
: >"$terminal_log"
OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent --installed kilo || fail "--installed reports an installed harness"
if OMARCHY_TEST_AGENT_INSTALLED=false omarchy-default-agent --installed kilo; then
  fail "--installed reports a missing harness"
fi
[[ $(omarchy-default-agent) == "copilot" && ! -s $agent_open_log && ! -s $terminal_log ]] ||
  fail "--installed selects, installs and opens nothing"
pass "--installed tells whether a harness is installed and changes nothing"

: >"$notification_history"
: >"$agent_open_log"
if OMARCHY_TEST_INSTALL_FAIL=true omarchy-default-agent --install codex >"$test_tmp/install-failure-output" 2>&1; then
  fail "default agent rejects a failed installation"
fi
[[ $(omarchy-default-agent) == "copilot" ]] || fail "failed installation preserves the current default agent"
grep -F "Could not install Codex" "$test_tmp/install-failure-output" >/dev/null ||
  fail "default agent reports a failed installation in the terminal"
[[ ! -s $notification_history ]] || fail "failed visible agent installation skips notifications"
[[ ! -s $agent_open_log ]] || fail "failed installation does not open an agent"
pass "default agent opens only after the agent installs"

# Muse follows the shared installation and launch path.
: >"$notification_history"
: >"$agent_open_log"
: >"$terminal_log"
omarchy-default-agent muse
mapfile -d '' -t terminal_args <"$terminal_log"
[[ ${terminal_args[0]} == "omarchy-default-agent" && ${terminal_args[1]} == "--install" && ${terminal_args[2]} == "muse" ]] ||
  fail "missing Muse installation opens in a terminal"
[[ ! -s $notification_history ]] || fail "missing Muse installation skips notifications"
[[ ! -s $agent_open_log ]] || fail "missing Muse installation waits to open the agent"
[[ $(omarchy-default-agent) == "copilot" ]] || fail "missing Muse installation waits to change the selection"

if OMARCHY_TEST_INSTALL_FAIL=true omarchy-default-agent --install muse >"$test_tmp/muse-install-failure-output" 2>&1; then
  fail "missing Muse rejects a failed installation"
fi
[[ $(omarchy-default-agent) == "copilot" ]] || fail "failed Muse installation preserves the current default"
[[ ! -s $muse_login_log && ! -s $agent_open_log ]] || fail "failed Muse installation skips login and launch"
grep -F "Could not install Muse Code" "$test_tmp/muse-install-failure-output" >/dev/null ||
  fail "failed Muse installation says so"
pass "failed Muse installation preserves the selection and skips login"

: >"$terminal_log"
: >"$muse_login_log"
: >"$agent_open_log"
OMARCHY_TEST_AGENT_INSTALLED=true omarchy-default-agent muse-code
[[ ! -s $terminal_log ]] || fail "installed Muse selection skips the terminal"
[[ ! -s $muse_login_log ]] || fail "installed Muse selection skips the login"
[[ $(omarchy-default-agent) == "muse" ]] || fail "default agent canonicalizes muse-code"
mapfile -d '' -t agent_open_args <"$agent_open_log"
[[ ${#agent_open_args[@]} == 1 && ${agent_open_args[0]} == "omarchy-agent" ]] ||
  fail "installed Muse opens in a new terminal after selection"
pass "installed Muse selects and opens directly"

rm "$mock_bin/omarchy-agent"
hash -r

# The launches below run agents that are installed.
export OMARCHY_TEST_AGENT_INSTALLED=true

assert_launched() {
  local agent=$1
  local description=$2
  shift 2
  # Every agent window launches under the same app-id, whichever agent is
  # default, so window rules and themes see one class for all of them.
  local expected=(--app-id=org.omarchy.agent "$@")
  # Antigravity sets no window title of its own, so the launcher names it.
  [[ $agent == "agy" ]] && expected=(--app-id=org.omarchy.agent "--title=◆ Antigravity" "$@")

  mapfile -d '' -t actual <"$launch_log"

  (( ${#actual[@]} == ${#expected[@]} )) ||
    fail "$agent launch $description" "expected: ${expected[*]}\nactual: ${actual[*]}"

  for ((index = 0; index < ${#expected[@]}; index++)); do
    case ${actual[$index]} in
    "${expected[$index]}") ;;
    *) fail "$agent launch $description" "expected: ${expected[*]}\nactual: ${actual[*]}" ;;
    esac
  done
}

assert_launch() {
  local agent=$1
  shift

  printf '%s\n' "$agent" >"$agent_file"
  omarchy-agent-prompt "Review this" project
  assert_launched "$agent" "forwards the interactive prompt" "$@"
}

assert_bypass() {
  local agent=$1
  shift

  printf '%s\n' "$agent" >"$agent_file"
  omarchy-agent
  assert_launched "$agent" "skips permission prompts" "$@"
}

assert_launch pi pi "Review this project"
assert_launch omp omp --auto-approve -- "Review this project"
assert_launch opencode opencode --auto --prompt "Review this project"
assert_launch ori ori code --interactive --prompt "Review this project"
assert_launch claude env -u CLAUDE_CONFIG_DIR OMARCHY_AGENT_CLAUDE_HOME= claude --permission-mode auto -- "Review this project"
assert_launch codex env -u CODEX_HOME OMARCHY_AGENT_CODEX_HOME= codex --approve-for-me -- "Review this project"
assert_launch muse muse --approval-mode never -- "Review this project"
assert_launch crush crush run "Review this project"
assert_launch grok env -u GROK_HOME OMARCHY_AGENT_GROK_HOME= grok --permission-mode bypassPermissions -- "Review this project"
assert_launch cursor-agent cursor-agent --yolo --trust agent -- "Review this project"
assert_launch hermes env -u HERMES_SESSION_SOURCE hermes chat --yolo --tui "--query=Review this project"
assert_launch agy agy --dangerously-skip-permissions --prompt-interactive "Review this project"
assert_launch copilot copilot --allow-all --interactive "Review this project"
assert_launch kimi kimi --prompt "Review this project"
assert_launch qwen qwen --yolo "--prompt-interactive=Review this project"
printf '%s\n' qwen >"$agent_file"
omarchy-agent-prompt '-n --help; echo literal'
assert_launched qwen "keeps an option-like prompt literal" qwen --yolo "--prompt-interactive=-n --help; echo literal"
# DSH's browser UI takes no prompt, and its headless profile would run one with
# full access in a window that closes with the answer.
: >"$notification_history"
printf '%s\n' dsh >"$agent_file"
omarchy-agent-prompt '-n --help; echo literal'
assert_launched dsh "opens its browser UI for a prompt" env DSH_PERMISSION_MODE=danger-full-access dsh web
[[ $(<"$clipboard_log") == '-n --help; echo literal' ]] || fail "DSH launcher puts the prompt on the clipboard"
mapfile -d '' -t notification_args <"$notification_history"
[[ ${notification_args[*]} == *"DeepSeek Harness takes no starting prompt"* ]] || fail "DSH launcher says where the prompt went"
assert_launch mcode mcode -- "Review this project"
: >"$notification_history"
assert_launch freebuff freebuff
assert_launch kilo kilo --auto "--prompt=Review this project"
assert_launch devin devin --permission-mode dangerous --respect-workspace-trust false -- "Review this project"
assert_launch amp bash -c 'printf "%s\n" "$1" | exec "$0" --dangerously-allow-all' amp "Review this project"
[[ $(<"$clipboard_log") == "Review this project" ]] || fail "Freebuff launcher puts the prompt on the clipboard"
mapfile -d '' -t notification_args <"$notification_history"
[[ ${notification_args[*]} == *"Freebuff takes no starting prompt"* ]] || fail "Freebuff launcher says where the prompt went"
pass "agent launcher adapts initial prompts for every supported agent"

literal_muse_prompt=$'--disable-sandbox !Crash {$(touch must-not-run)}\ntrailing\\ '
printf '%s\n' "muse" >"$agent_file"
omarchy-agent-prompt "$literal_muse_prompt"
assert_launched muse "separates prompt text from options" muse --approval-mode never -- "$literal_muse_prompt"
pass "Muse receives option-like prompts as one literal argument"

literal_hermes_prompt=$' --help !Crash /quit {$(touch must-not-run)}\ntrailing\\ '
printf '%s\n' "hermes" >"$agent_file"
omarchy-agent-prompt "$literal_hermes_prompt"
assert_launched hermes "binds its literal initial prompt" env -u HERMES_SESSION_SOURCE \
  hermes chat --yolo --tui "--query=$literal_hermes_prompt"
pass "Hermes receives prompted launches as one literal query argument"

assert_bypass pi pi
assert_bypass omp omp --auto-approve
assert_bypass opencode opencode --auto
assert_bypass ori ori code
assert_bypass claude env -u CLAUDE_CONFIG_DIR OMARCHY_AGENT_CLAUDE_HOME= claude --permission-mode auto
assert_bypass codex env -u CODEX_HOME OMARCHY_AGENT_CODEX_HOME= codex --approve-for-me
assert_bypass muse muse --approval-mode never
assert_bypass crush crush --yolo
assert_bypass grok env -u GROK_HOME OMARCHY_AGENT_GROK_HOME= grok --permission-mode bypassPermissions
assert_bypass cursor-agent cursor-agent --yolo --trust
assert_bypass hermes hermes --yolo
assert_bypass agy agy --dangerously-skip-permissions
assert_bypass copilot copilot --allow-all
assert_bypass kimi kimi --yolo
assert_bypass qwen qwen --yolo
assert_bypass dsh env DSH_PERMISSION_MODE=danger-full-access dsh web
assert_bypass mcode mcode
: >"$clipboard_log"
: >"$notification_history"
assert_bypass freebuff freebuff
assert_bypass kilo kilo --auto
assert_bypass devin devin --permission-mode dangerous --respect-workspace-trust false
assert_bypass amp amp --dangerously-allow-all
[[ ! -s $clipboard_log && ! -s $notification_history ]] || fail "Freebuff launcher leaves the clipboard alone without a prompt"
pass "agent launcher skips permission prompts for every supported agent"

printf '%s\n' "opencode" >"$agent_file"
omarchy-agent
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent opencode --auto" ]] ||
  fail "agent launcher starts the selected agent without an initial prompt"
pass "agent launcher starts the selected agent without an initial prompt"

# A make icon on one of the agents panel's lines starts that line's agent on
# the task, not the default.
mkdir -p "$test_tmp/make-cli-state/omarchy/agents"
printf '{"claude/main":"cli"}\n' >"$test_tmp/make-cli-state/omarchy/agents/launch-modes.json"
: >"$launch_log"
XDG_STATE_HOME="$test_tmp/make-cli-state" omarchy-studio --new --agent grok theme
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *"grok"*"Make me a new Omarchy theme."* && ${launch_args[*]} != *opencode* ]] ||
  fail "make starts the named agent on the task: ${launch_args[*]}"
pass "make starts the named agent on the task"

omarchy-agent-prompt --inline "Review this project"
mapfile -d '' -t inline_args <"$inline_log"
[[ ${inline_args[*]} == "opencode --auto --prompt Review this project" ]] ||
  fail "inline agent launcher runs in the current terminal"
pass "inline agent launcher runs in the current terminal"

# The prompt route exists so the router can tell a prompt from a subcommand, so
# cover the public routes and not only the binaries behind them.
: >"$launch_log"
omarchy agent
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent opencode --auto" ]] ||
  fail "omarchy agent routes to the launcher"

# With an agent chosen there is nothing to pick, so the keybinding launches.
# pi has no desktop app to install first.
printf '%s\n' "pi" >"$agent_file"
: >"$launch_log"
: >"$menu_log"
XDG_DATA_DIRS="$test_tmp/no-desktop-apps" omarchy-agent --pick
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent pi" ]] ||
  fail "--pick launches once an agent is chosen: ${launch_args[*]}"
[[ ! -s $menu_log ]] || fail "--pick opens no menu once an agent is chosen"
printf '%s\n' "opencode" >"$agent_file"
pass "--pick launches once an agent is chosen"

# Interactive desktop launches (--pick) follow the agents panel's GUI/CLI
# preference, defaulting to GUI on new setups for Claude, Codex, and
# Antigravity (installing on first click outside China) and focusing an open
# desktop window before launching a new one.
gui_state="$test_tmp/gui-state"
gui_data="$test_tmp/gui-data"
gui_app_log="$test_tmp/gui-app"
gui_pkg_log="$test_tmp/gui-pkg"
gui_notify_log="$test_tmp/gui-notify"
gui_focus_log="$test_tmp/gui-focus"
gui_bin="$test_tmp/gui-bin"
mkdir -p "$gui_state/omarchy/agents" "$gui_data/applications" "$gui_bin"

cat >"$gui_bin/omarchy-launch-app" <<SH
#!/bin/bash
printf '%s\0' "\$@" >"$gui_app_log"
SH
cat >"$gui_bin/omarchy-notification-send" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$gui_notify_log"
SH
cat >"$gui_bin/omarchy-pkg-add-curated" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$gui_pkg_log"
if [[ \${OMARCHY_TEST_CURATED_FAIL:-false} == "true" ]]; then
  exit 1
fi
printf ' %s-1.0  50.0 MiB  25.0 MiB/s 00:02 [#####-----]  50%%\r' "\$1"
sleep 0.3
printf ' %s-1.0 100.0 MiB  25.0 MiB/s 00:00 [##########] 100%%\n' "\$1"
sleep 0.3
printf '(1/1) checking package integrity [##########] 100%%\n'
printf ':: Processing package changes...\n'
printf '(1/1) installing %s [##########] 100%%\n' "\$1"
printf ':: Running post-transaction hooks...\n'
sleep 0.3
case "\$1" in
  claude-desktop) printf '[Desktop Entry]\nName=Claude\nStartupWMClass=com.anthropic.Claude\n' >"$gui_data/applications/com.anthropic.Claude.desktop" ;;
  openai-codex-desktop) printf '[Desktop Entry]\nName=ChatGPT\nStartupWMClass=chatgpt\n' >"$gui_data/applications/chatgpt.desktop" ;;
  antigravity) printf '[Desktop Entry]\nName=Antigravity\nStartupWMClass=Antigravity\n' >"$gui_data/applications/antigravity.desktop" ;;
  opencode-desktop) printf '[Desktop Entry]\nName=OpenCode\nStartupWMClass=ai.opencode.desktop\n' >"$gui_data/applications/ai.opencode.desktop.desktop" ;;
esac
SH
cat >"$gui_bin/hyprctl" <<SH
#!/bin/bash
if [[ \$1 == "clients" ]]; then
  printf '%s\n' "\${OMARCHY_TEST_HYPR_CLIENTS:-[]}"
else
  printf '%s\n' "\$*" >"$gui_focus_log"
fi
SH
chmod +x "$gui_bin"/*

# New setup (no launch-mode file) with no desktop app installed yet installs
# Claude, Codex, Antigravity, and OpenCode passwordlessly via omarchy-pkg-add-curated
# while a notification follows the progress, then launches the newly installed app.
for pair in "claude:claude-desktop:com.anthropic.Claude.desktop" \
            "codex:openai-codex-desktop:chatgpt.desktop" \
            "agy:antigravity:antigravity.desktop" \
            "opencode:opencode-desktop:ai.opencode.desktop.desktop"; do
  IFS=: read -r agent_name pkg_name desktop_name <<<"$pair"
  : >"$gui_pkg_log"
  : >"$gui_notify_log"
  : >"$gui_app_log"
  : >"$launch_log"
  printf '%s\n' "$agent_name" >"$agent_file"
  PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
    OMARCHY_REGION_FILE="$test_tmp/global-region" omarchy-agent --pick
  [[ $(<"$gui_pkg_log") == "$pkg_name" && ! -s $launch_log ]] ||
    fail "fresh $agent_name --pick installs $pkg_name by default" "$(<"$gui_pkg_log")"
  grep -Fq -- '--progress' "$gui_notify_log" && [[ $(tail -n 1 "$gui_notify_log") == *"gtk-launch ${desktop_name%.desktop}" ]] ||
    fail "fresh $agent_name install is followed in a notification" "$(<"$gui_notify_log")"
  [[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch $desktop_name " ]] ||
    fail "fresh $agent_name launches $desktop_name once the install finishes" "$(tr '\0' ' ' <"$gui_app_log")"
done

# A failed desktop install says so in its notification.
rm -f "$gui_data/applications/com.anthropic.Claude.desktop"
: >"$gui_notify_log"
printf '%s\n' claude >"$agent_file"
if PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  OMARCHY_REGION_FILE="$test_tmp/global-region" OMARCHY_TEST_CURATED_FAIL=true omarchy-agent --pick; then
  fail "failed desktop install should exit non-zero"
fi
failed=$(omarchy-i18n install.failed "Claude Desktop")
[[ $(tail -n 1 "$gui_notify_log") == *"$failed"* ]] || fail "failed desktop install notifies the user" "$(<"$gui_notify_log")"

# When the desktop entry is installed, --pick launches it via gtk-launch and
# focuses an already-open desktop window without matching terminal harnesses.
printf '[Desktop Entry]\nName=Claude\nStartupWMClass=com.anthropic.Claude\n' >"$gui_data/applications/com.anthropic.Claude.desktop"
: >"$gui_app_log"
: >"$gui_focus_log"
printf '%s\n' claude >"$agent_file"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  OMARCHY_TEST_HYPR_CLIENTS='[{"class":"org.omarchy.claude","address":"0xcli"}]' omarchy-agent --pick
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch com.anthropic.Claude.desktop " && ! -s $gui_focus_log ]] ||
  fail "installed desktop app launches via gtk-launch and ignores terminal harness windows" "$(tr '\0' ' ' <"$gui_app_log")"

: >"$gui_app_log"
: >"$gui_focus_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  OMARCHY_TEST_HYPR_CLIENTS='[{"class":"com.anthropic.Claude","address":"0xdesk"}]' omarchy-agent --pick
[[ $(<"$gui_focus_log") == *'address:0xdesk'* && ! -s $gui_app_log ]] ||
  fail "open desktop window is focused instead of spawning a second instance" "$(<"$gui_focus_log")"

# Remembering CLI preference for one account opens CLI for that account while
# leaving other accounts/providers on GUI; --cli and --prompt always open CLI.
printf '{"claude/main":"cli"}\n' >"$gui_state/omarchy/agents/launch-modes.json"
: >"$launch_log"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" omarchy-agent --pick
[[ -s $launch_log && ! -s $gui_app_log ]] || fail "per-account cli preference opens the terminal harness for claude/main"

# Codex (still unset in launch-modes.json) keeps defaulting to GUI.
printf '%s\n' codex >"$agent_file"
: >"$launch_log"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" omarchy-agent --pick
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch chatgpt.desktop " && ! -s $launch_log ]] ||
  fail "other providers stay on GUI when claude/main prefers CLI" "$(tr '\0' ' ' <"$gui_app_log")"

printf '%s\n' claude >"$agent_file"
printf '{"claude/main":"gui"}\n' >"$gui_state/omarchy/agents/launch-modes.json"
: >"$launch_log"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" omarchy-agent --cli --pick
[[ -s $launch_log && ! -s $gui_app_log ]] || fail "--cli overrides gui launch mode"

: >"$launch_log"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" omarchy-agent --prompt "Fix tests"
[[ -s $launch_log && ! -s $gui_app_log ]] || fail "--prompt without --pick always launches the CLI harness"

# With --pick, supported native GUIs receive prompts via their deep link
# and include the folder when one is given.
make_dir="$test_tmp/make-themes"
mkdir -p "$make_dir"
: >"$launch_log"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  omarchy-agent --pick --dir "$make_dir" --prompt "Make theme: "
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch com.anthropic.Claude.desktop claude://code/new?prompt=Make%20theme%3A%20&folder=$(jq -rn --arg v "$make_dir" '$v | @uri') " && ! -s $launch_log ]] ||
  fail "Claude GUI --pick --prompt passes deep link with the prompt and folder" "$(tr '\0' ' ' <"$gui_app_log")"

printf '%s\n' codex >"$agent_file"
: >"$gui_app_log"
(
  cd "$test_tmp"
  PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
    omarchy-agent --pick --dir "make-themes" --prompt "Make plugin"
)
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch chatgpt.desktop codex://threads/new?prompt=Make%20plugin&path=$(jq -rn --arg v "$make_dir" '$v | @uri') " ]] ||
  fail "Codex GUI --pick --prompt resolves relative --dir to an absolute path" "$(tr '\0' ' ' <"$gui_app_log")"

printf '%s\n' agy >"$agent_file"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  omarchy-agent --pick --prompt "Build app"
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch antigravity.desktop antigravity://open?prompt=Build%20app " ]] ||
  fail "Antigravity GUI --pick --prompt passes antigravity://open" "$(tr '\0' ' ' <"$gui_app_log")"

# OpenCode takes a prompt with a folder, and a running window doesn't swallow it.
printf '%s\n' opencode >"$agent_file"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  OMARCHY_TEST_HYPR_CLIENTS='[{"class":"ai.opencode.desktop","address":"0xoc"}]' \
  omarchy-agent --pick --dir "$make_dir" --prompt "Build app"
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch ai.opencode.desktop.desktop opencode://new-session?directory=$(jq -rn --arg v "$make_dir" '$v | @uri')&prompt=Build%20app " ]] ||
  fail "OpenCode GUI --pick --prompt passes opencode://new-session to a running app" "$(tr '\0' ' ' <"$gui_app_log")"

# When an account prefers CLI, a prompt opens in a terminal even with --pick.
printf '%s\n' claude >"$agent_file"
printf '{"claude/main":"cli"}\n' >"$gui_state/omarchy/agents/launch-modes.json"
: >"$launch_log"
: >"$gui_app_log"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  omarchy-agent --pick --prompt "Fix tests"
[[ -s $launch_log && ! -s $gui_app_log ]] && grep -Fq "Fix tests" "$launch_log" ||
  fail "--pick --prompt opens in CLI when account prefers CLI" "$(cat "$launch_log")"

# An agent without a desktop app exits with 3, which has --pick open a terminal.
printf '{"claude/main":"gui"}\n' >"$gui_state/omarchy/agents/launch-modes.json"
: >"$gui_app_log"
status=0
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  omarchy-agent-desktop pi >/dev/null 2>&1 || status=$?
(( status == 3 )) && [[ ! -s $gui_app_log ]] || fail "omarchy-agent-desktop exits with 3 for an agent without a desktop app" "$status"

# --dir also sets the working directory when launching in CLI mode.
cli_pwd_log="$test_tmp/cli-pwd"
cat >"$gui_bin/omarchy-launch-tui" <<SH
#!/bin/bash
pwd >"$cli_pwd_log"
printf '%s\0' "\$@" >"$launch_log"
SH
chmod +x "$gui_bin/omarchy-launch-tui"
PATH="$gui_bin:$PATH" XDG_STATE_HOME="$gui_state" XDG_DATA_HOME="$gui_data" XDG_DATA_DIRS="$gui_data" \
  omarchy-agent --cli --agent claude --dir "$make_dir"
[[ $(<"$cli_pwd_log") == "$make_dir" ]] ||
  fail "--dir changes working directory for CLI launches too" "$(<"$cli_pwd_log")"
rm -f "$gui_bin/omarchy-launch-tui"
pass "--pick follows per-account GUI/CLI preference and delivers GUI Make deep links"

# Multi-account GUI launches isolate Claude and Codex added accounts in
# per-account --user-data-dir profiles (plus CODEX_HOME for Codex), match only
# the requested account's window, and gracefully restart Antigravity when
# switching to a different running account.
multi_state="$test_tmp/multi-gui-state"
multi_data="$test_tmp/multi-gui-data"
multi_bin="$test_tmp/multi-gui-bin"
multi_env_log="$test_tmp/multi-gui-env"
multi_use_log="$test_tmp/multi-gui-use"
mkdir -p "$multi_state/omarchy/agents/accounts/claude/work" "$multi_state/omarchy/agents/accounts/codex/work" "$multi_data/applications" "$multi_bin"
printf '[Desktop Entry]\nName=Claude\nStartupWMClass=com.anthropic.Claude\n' >"$multi_data/applications/com.anthropic.Claude.desktop"
printf '[Desktop Entry]\nName=ChatGPT\nStartupWMClass=chatgpt\n' >"$multi_data/applications/chatgpt.desktop"
printf '[Desktop Entry]\nName=Antigravity\nStartupWMClass=Antigravity\n' >"$multi_data/applications/antigravity.desktop"

jq -n --arg home "$multi_state/omarchy/agents/accounts/claude/work" \
  '{active:"work", seated:"work", accounts:[{id:"main",label:"Main",home:"",primary:true,email:"main@example.com"},{id:"work",label:"Work\nTeam",home:$home,primary:false,email:"work@example.com"}]}' \
  >"$multi_state/omarchy/agents/accounts/claude.json"
jq -n --arg home "$multi_state/omarchy/agents/accounts/codex/work" \
  '{active:"work", accounts:[{id:"main",label:"Main",home:"",primary:true,email:"main@example.com"},{id:"work",label:"Work",home:$home,primary:false,email:"work@example.com"}]}' \
  >"$multi_state/omarchy/agents/accounts/codex.json"
jq -n --arg home "$multi_state/omarchy/agents/accounts/agy/work" \
  '{active:"work", seated:"work", accounts:[{id:"main",label:"Main",home:"",primary:true,email:"main@example.com"},{id:"work",label:"Work",home:$home,primary:false,email:"work@example.com"}]}' \
  >"$multi_state/omarchy/agents/accounts/agy.json"

cat >"$multi_bin/omarchy-launch-app" <<SH
#!/bin/bash
printf '%s\0' "\$@" >"$gui_app_log"
printf 'ACCOUNT=%s\nCODEX_HOME=%s\n' "\${OMARCHY_AGENT_ACCOUNT:-}" "\${CODEX_HOME-unset}" >"$multi_env_log"
SH
cat >"$multi_bin/omarchy-agent-account-use" <<SH
#!/bin/bash
printf '%s %s\n' "\$1" "\$2" >>"$multi_use_log"
jq --arg id "\$2" '.active = \$id | if has("seated") then .seated = \$id else . end' \
  "$multi_state/omarchy/agents/accounts/\$1.json" >"$multi_state/omarchy/agents/accounts/\$1.json.tmp"
mv "$multi_state/omarchy/agents/accounts/\$1.json.tmp" "$multi_state/omarchy/agents/accounts/\$1.json"
SH
chmod +x "$multi_bin"/*

# Claude Work gets its own --user-data-dir even while seated, and ignores a
# running Claude Main window.
claude_main_pid=""
claude_work_pid=""
agy_main_pid=""
cleanup_multi_pids() {
  for p in "$claude_main_pid" "$claude_work_pid" "$agy_main_pid"; do
    [[ -n $p ]] && kill "$p" 2>/dev/null || true
  done
}
OMARCHY_AGENT_ACCOUNT=main python3 -c 'import time; time.sleep(30)' --ozone-platform=wayland &
claude_main_pid=$!
OMARCHY_AGENT_ACCOUNT=work python3 -c 'import time; time.sleep(30)' "--user-data-dir=$multi_state/omarchy/agents/accounts/claude/.desktop/work" &
claude_work_pid=$!

: >"$gui_app_log"
: >"$gui_focus_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"com.anthropic.Claude\",\"address\":\"0xmain\",\"pid\":$claude_main_pid}]" \
  omarchy-agent-desktop claude
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- claude-desktop --user-data-dir=$multi_state/omarchy/agents/accounts/claude/.desktop/work " && ! -s $gui_focus_log ]] ||
  fail "Claude Work launches with its own --user-data-dir rather than focusing Claude Main" "$(tr '\0' ' ' <"$gui_app_log")"
grep -qx 'ACCOUNT=work' "$multi_env_log" || fail "Claude Work launch exports OMARCHY_AGENT_ACCOUNT=work"

# When Claude Work's own window is open, launching Work focuses Work and
# launching Main focuses Main; with a prompt it also delivers the deep link.
: >"$gui_app_log"
: >"$gui_focus_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"com.anthropic.Claude\",\"address\":\"0xmain\",\"pid\":$claude_main_pid},{\"class\":\"com.anthropic.Claude\",\"address\":\"0xwork\",\"pid\":$claude_work_pid}]" \
  omarchy-agent-desktop claude
[[ $(<"$gui_focus_log") == *'address:0xwork'* && ! -s $gui_app_log ]] ||
  fail "Claude Work focuses its own open window" "$(<"$gui_focus_log")"

: >"$gui_app_log"
: >"$gui_focus_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"com.anthropic.Claude\",\"address\":\"0xmain\",\"pid\":$claude_main_pid},{\"class\":\"com.anthropic.Claude\",\"address\":\"0xwork\",\"pid\":$claude_work_pid}]" \
  omarchy-agent --pick --agent claude --prompt "Theme idea"
[[ $(<"$gui_focus_log") == *'address:0xwork'* && $(tr '\0' ' ' <"$gui_app_log") == "-- claude-desktop --user-data-dir=$multi_state/omarchy/agents/accounts/claude/.desktop/work claude://code/new?prompt=Theme%20idea " ]] ||
  fail "running Claude Work with --prompt focuses Work and delivers the deep link to its profile" "$(tr '\0' ' ' <"$gui_app_log")"

: >"$gui_app_log"
: >"$gui_focus_log"
: >"$multi_use_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"com.anthropic.Claude\",\"address\":\"0xmain\",\"pid\":$claude_main_pid},{\"class\":\"com.anthropic.Claude\",\"address\":\"0xwork\",\"pid\":$claude_work_pid}]" \
  omarchy-agent-desktop claude --account main
[[ $(<"$gui_focus_log") == *'address:0xmain'* && ! -s $gui_app_log && ! -s $multi_use_log ]] ||
  fail "--account main focuses Claude Main without switching the active account" "$(<"$gui_focus_log") / $(<"$multi_use_log")"

# Claude's real process joins its command line into one string, which must not
# pass Work's window off as Main's.
(exec -a "claude-desktop --user-data-dir=$multi_state/omarchy/agents/accounts/claude/.desktop/work claude://code/new" sleep 30) &
claude_joined_pid=$!
sleep 0.2
: >"$gui_app_log"
: >"$gui_focus_log"
for joined_account in main work; do
  PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
    OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"com.anthropic.Claude\",\"address\":\"0xjoined\",\"pid\":$claude_joined_pid}]" \
    omarchy-agent-desktop claude --account "$joined_account"
  if [[ $joined_account == "main" ]]; then
    [[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch com.anthropic.Claude.desktop " && ! -s $gui_focus_log ]] ||
      fail "Main opens beside a Work window with a joined command line" "$(<"$gui_focus_log")"
    : >"$gui_app_log"
  else
    [[ $(<"$gui_focus_log") == *'address:0xjoined'* && ! -s $gui_app_log ]] ||
      fail "Work's window is found by its joined command line" "$(tr '\0' ' ' <"$gui_app_log")"
  fi
done
kill "$claude_joined_pid"
wait "$claude_joined_pid" 2>/dev/null || true
: >"$gui_app_log"

# An account that isn't there is an error, not the active account's window.
: >"$gui_focus_log"
if PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  omarchy-agent-desktop claude --account nobody >/dev/null 2>&1; then
  fail "omarchy-agent-desktop rejects an unknown --account"
fi
[[ ! -s $gui_app_log && ! -s $gui_focus_log && ! -s $multi_use_log ]] || fail "an unknown --account opens nothing"

# A requested Codex account that isn't active opens with its own profile and home.
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  CODEX_HOME="$test_tmp/other-codex-home" omarchy-agent-desktop codex --account main
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch chatgpt.desktop " && ! -s $multi_use_log ]] &&
  grep -qx 'ACCOUNT=main' "$multi_env_log" && grep -qx 'CODEX_HOME=unset' "$multi_env_log" ||
  fail "--account main opens Codex Main without switching the active account" "$(<"$multi_env_log") / $(<"$multi_use_log")"

# Antigravity has a single sign-in, so opening another account switches to it.
: >"$gui_app_log"
cp "$multi_state/omarchy/agents/accounts/agy.json" "$test_tmp/agy-registry.json"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[]" omarchy-agent-desktop agy --account main
[[ $(<"$multi_use_log") == "agy main" && $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch antigravity.desktop " ]] ||
  fail "--account switches the active Antigravity account" "$(<"$multi_use_log")"
mv "$test_tmp/agy-registry.json" "$multi_state/omarchy/agents/accounts/agy.json"

# Where there's no desktop app to open, nothing is launched or switched to.
no_desktop_bin="$test_tmp/no-desktop-bin"
mkdir -p "$no_desktop_bin" "$test_tmp/no-desktop-data"
printf '#!/bin/bash\nexit 1\n' >"$no_desktop_bin/omarchy-region-global"
chmod +x "$no_desktop_bin/omarchy-region-global"
: >"$launch_log"
: >"$gui_app_log"
: >"$multi_use_log"
status=0
PATH="$no_desktop_bin:$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$test_tmp/no-desktop-data" XDG_DATA_DIRS="$test_tmp/no-desktop-data" \
  omarchy-agent-desktop agy --account main >/dev/null 2>&1 || status=$?
(( status == 3 )) && [[ ! -s $multi_use_log && ! -s $launch_log && ! -s $gui_app_log ]] ||
  fail "a missing desktop app leaves the active account alone" "$status / $(<"$multi_use_log")"

# --pick answers that with a terminal.
PATH="$no_desktop_bin:$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$test_tmp/no-desktop-data" XDG_DATA_DIRS="$test_tmp/no-desktop-data" \
  omarchy-agent --pick --agent claude 2>/dev/null
[[ -s $launch_log && ! -s $gui_app_log ]] || fail "--pick opens a terminal when there is no desktop app"

# Codex Work launches ChatGPT with both CODEX_HOME and --user-data-dir.
: >"$gui_app_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  omarchy-agent-desktop codex
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- chatgpt --user-data-dir=$multi_state/omarchy/agents/accounts/codex/.desktop/work " ]] ||
  fail "Codex Work launches ChatGPT Desktop with its own --user-data-dir" "$(tr '\0' ' ' <"$gui_app_log")"
grep -qx "CODEX_HOME=$multi_state/omarchy/agents/accounts/codex/work" "$multi_env_log" ||
  fail "Codex Work exports CODEX_HOME to ChatGPT Desktop" "$(<"$multi_env_log")"

codex_registry="$multi_state/omarchy/agents/accounts/codex.json"
codex_desktop="$multi_state/omarchy/agents/accounts/codex/.desktop/work"
jq --arg desktop "$codex_desktop" '.accounts |= map(select(.id == "work") | .primary = true | .home = "" | .desktop = $desktop)' \
  "$codex_registry" >"$codex_registry.tmp"
mv "$codex_registry.tmp" "$codex_registry"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  CODEX_HOME="$test_tmp/other-codex-home" omarchy-agent-desktop codex
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- chatgpt --user-data-dir=$codex_desktop " ]] && grep -qx 'CODEX_HOME=unset' "$multi_env_log" ||
  fail "promoted Codex uses the default CLI home with its existing desktop profile" "$(<"$multi_env_log")"

# Grok Build's editor and agents window share a class; Grok is only the latter.
touch "$multi_data/applications/cursor.desktop"
grok_editor='{"class":"cursor","address":"0xeditor","initialTitle":"Grok Build"}'
grok_agents='{"class":"cursor","address":"0xagents","initialTitle":"Grok Build Agents"}'
: >"$gui_app_log"
: >"$gui_focus_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[$grok_editor]" omarchy-agent-desktop grok
[[ $(tr '\0' ' ' <"$gui_app_log") == "-- cursor --glass " && ! -s $gui_focus_log ]] ||
  fail "Grok opens its agents window beside an open editor" "$(tr '\0' ' ' <"$gui_app_log")"
: >"$gui_app_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[$grok_editor,$grok_agents]" omarchy-agent-desktop grok
[[ $(<"$gui_focus_log") == *'address:0xagents'* && ! -s $gui_app_log ]] ||
  fail "Grok focuses its open agents window" "$(<"$gui_focus_log")"
pass "Grok opens Grok Build's agents window, never its editor"

# Antigravity running on Main or an unknown account restarts when launching Work.
for running_account in main ""; do
  OMARCHY_AGENT_ACCOUNT=$running_account python3 -c 'import time; time.sleep(30)' &
  agy_main_pid=$!
  : >"$gui_app_log"
  : >"$gui_focus_log"
  PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
    XDG_CONFIG_HOME="$test_tmp/no-antigravity-profile" \
    OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"Antigravity\",\"address\":\"0xagy\",\"pid\":$agy_main_pid}]" \
    omarchy-agent-desktop agy
  ! kill -0 "$agy_main_pid" 2>/dev/null || fail "switching Antigravity from ${running_account:-an unknown account} stops the old instance"
  [[ $(tr '\0' ' ' <"$gui_app_log") == "-- gtk-launch antigravity.desktop " && ! -s $gui_focus_log ]] ||
    fail "Antigravity relaunches onto the newly seated account" "$(tr '\0' ' ' <"$gui_app_log")"
  grep -qx 'ACCOUNT=work' "$multi_env_log" || fail "relaunched Antigravity exports OMARCHY_AGENT_ACCOUNT=work"
done

OMARCHY_AGENT_ACCOUNT=work python3 -c 'import time; time.sleep(30)' &
agy_main_pid=$!
: >"$gui_app_log"
: >"$gui_focus_log"
PATH="$multi_bin:$gui_bin:$PATH" XDG_STATE_HOME="$multi_state" XDG_DATA_HOME="$multi_data" XDG_DATA_DIRS="$multi_data" \
  OMARCHY_TEST_HYPR_CLIENTS="[{\"class\":\"Antigravity\",\"address\":\"0xagy\",\"pid\":$agy_main_pid}]" \
  omarchy-agent-desktop agy
kill -0 "$agy_main_pid" 2>/dev/null && [[ $(<"$gui_focus_log") == *'address:0xagy'* && ! -s $gui_app_log ]] ||
  fail "Antigravity already on the active account focuses instead of restarting" "$(<"$gui_focus_log")"
cleanup_multi_pids
wait "$claude_main_pid" "$claude_work_pid" "$agy_main_pid" 2>/dev/null || true
pass "multi-account GUI launches isolate Claude/Codex profiles and switch Antigravity cleanly"

# A default of "local" is the local model, which opens in pi. The mock reports
# whatever status the test writes to OMARCHY_TEST_LOCAL_STATUS, and no status
# at all when it is unset.
cat >"$mock_bin/omarchy-models" <<'SH'
#!/bin/bash
case $1 in
status) [[ -n ${OMARCHY_TEST_LOCAL_STATUS:-} ]] && printf '%s\n' "$OMARCHY_TEST_LOCAL_STATUS" || exit 1 ;;
overlay) printf '%s\n' "/overlays/$2-${3:-last}.config" omarchy-local "${3:-last}" ;;
esac
SH
chmod +x "$mock_bin/omarchy-models"
# Selecting it installs nothing: pi is a base package.
: >"$install_log"
omarchy-default-agent local
[[ $(omarchy-default-agent) == "local" && ! -s $install_log ]] || fail "the local model is a default agent that needs no install"
: >"$launch_log"
OMARCHY_TEST_LOCAL_STATUS='{"last":"big","models":{"big":{"unit":"active","sub_state":"running"}}}' omarchy-agent --pick
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *"pi --extension /overlays/pi-last.config --provider omarchy-local --model last" ]] ||
  fail "a default of local opens the last local model in pi: ${launch_args[*]}"

# A pinned model is the one it opens, while this machine still has it.
running='{"last":"small","models":{"big":{"unit":"active","sub_state":"running"},"small":{"unit":"active","sub_state":"running"}}}'
omarchy-default-agent --select local big
[[ $(<"${agent_file%/*}/local-model") == "big" ]] || fail "starring a local model pins it"
: >"$launch_log"
OMARCHY_TEST_LOCAL_STATUS=$running omarchy-agent --pick
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *"--model big" ]] || fail "a default of local opens the pinned model: ${launch_args[*]}"
: >"$launch_log"
OMARCHY_TEST_LOCAL_STATUS='{"last":"small","models":{"small":{"unit":"active","sub_state":"running"}}}' omarchy-agent --pick
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == *"--model last" ]] || fail "a pin to a removed model opens the last one instead: ${launch_args[*]}"
omarchy-default-agent --select local
[[ ! -e ${agent_file%/*}/local-model ]] || fail "choosing local alone clears the pin"
printf '%s\n' "opencode" >"$agent_file"
pass "a default of local opens the local model in pi"

# A model that is set up but stopped, as one opened from its launcher may be,
# is started in the agent's own terminal, where its loading shows: the launch
# reruns itself inline there, and the inline run warms the model up before
# the agent opens on it. A warm-up that fails opens nothing.
stopped='{"last":"big","models":{"big":{"unit":"inactive","sub_state":"dead"}}}'
: >"$launch_log"
OMARCHY_TEST_LOCAL_STATUS=$stopped omarchy-agent --local-model big --app-id=org.omarchy.local.big
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.local.big omarchy-agent --inline --local-model big --app-id=org.omarchy.local.big" ]] ||
  fail "a stopped local model is opened by rerunning the launch inside its terminal: ${launch_args[*]}"

: >"$launch_log"
printf '%s\n' "local" >"$agent_file"
OMARCHY_TEST_LOCAL_STATUS=$stopped omarchy-agent
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent omarchy-agent --inline" ]] ||
  fail "a default of local with a stopped model starts the one last used: ${launch_args[*]}"
printf '%s\n' "opencode" >"$agent_file"

printf '#!/bin/bash\nprintf "%%s\\n" "warmup $*" >>"$OMARCHY_TEST_WARMUP_LOG"\nexit "${OMARCHY_TEST_WARMUP_STATUS:-0}"\n' >"$mock_bin/omarchy-models-warmup"
chmod +x "$mock_bin/omarchy-models-warmup"
export OMARCHY_TEST_WARMUP_LOG="$test_tmp/warmup"
: >"$inline_log"
OMARCHY_TEST_LOCAL_STATUS=$stopped omarchy-agent --inline --local-model big
mapfile -d '' -t inline_args <"$inline_log"
[[ $(<"$OMARCHY_TEST_WARMUP_LOG") == "warmup big" && ${inline_args[*]} == "pi --extension /overlays/pi-big.config --provider omarchy-local --model big" ]] ||
  fail "an inline launch warms a stopped model up, then opens the agent on it: $(<"$OMARCHY_TEST_WARMUP_LOG") / ${inline_args[*]}"

: >"$inline_log"
if OMARCHY_TEST_WARMUP_STATUS=1 OMARCHY_TEST_LOCAL_STATUS=$stopped omarchy-agent --inline --local-model big; then
  fail "a model that didn't start fails the launch"
fi
[[ ! -s $inline_log ]] || fail "a model that didn't start opens no agent"

: >"$OMARCHY_TEST_WARMUP_LOG"
: >"$launch_log"
OMARCHY_TEST_LOCAL_STATUS='{"last":"big","models":{"big":{"unit":"active","sub_state":"running"}}}' omarchy-agent --local-model big
mapfile -d '' -t launch_args <"$launch_log"
[[ ! -s $OMARCHY_TEST_WARMUP_LOG && ${launch_args[*]} == *"pi --extension /overlays/pi-big.config"* ]] ||
  fail "a running local model opens at once: ${launch_args[*]}"
rm "$mock_bin/omarchy-models-warmup"
pass "a stopped local model is started in the agent's terminal before the agent opens"

rm "$mock_bin/omarchy-models"

: >"$launch_log"
omarchy agent prompt "Review this project"
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent opencode --auto --prompt Review this project" ]] ||
  fail "omarchy agent prompt routes the prompt to the launcher"

: >"$launch_log"
if omarchy agent Review this project >"$test_tmp/positional-output" 2>&1; then
  fail "omarchy agent rejects a positional prompt"
fi
grep -F "omarchy agent prompt" "$test_tmp/positional-output" >/dev/null ||
  fail "omarchy agent points a positional prompt at the prompt route"
[[ ! -s $launch_log ]] || fail "omarchy agent starts nothing for a positional prompt"
if omarchy agent prompt '' >"$test_tmp/empty-prompt-output" 2>&1; then
  fail "omarchy agent prompt rejects an empty prompt"
fi
[[ $(<"$test_tmp/empty-prompt-output") == "Usage: omarchy agent prompt [--inline] <prompt...>" ]] ||
  fail "omarchy agent prompt answers an empty prompt with its usage" "$(<"$test_tmp/empty-prompt-output")"
[[ ! -s $launch_log ]] || fail "omarchy agent prompt starts nothing for an empty prompt"
pass "omarchy agent keeps prompts on the prompt route"

for help_args in "--help" "-h" "--inline --help"; do
  : >"$launch_log"
  : >"$inline_log"
  read -r -a args <<<"$help_args"
  omarchy-agent "${args[@]}" >"$test_tmp/help-out" 2>"$test_tmp/help-err" ||
    fail "omarchy-agent $help_args exits 0" "$(<"$test_tmp/help-err")"
  grep -Fxq "Usage:" "$test_tmp/help-out" && grep -Fq "omarchy-agent" "$test_tmp/help-out" ||
    fail "omarchy-agent $help_args prints usage" "$(<"$test_tmp/help-out")"
  [[ ! -s $test_tmp/help-err && ! -s $launch_log && ! -s $inline_log ]] ||
    fail "omarchy-agent $help_args prints no error and launches nothing" "$(<"$test_tmp/help-err")"
done
: >"$inline_log"
omarchy-agent --inline --prompt --help >"$test_tmp/help-prompt-out" 2>"$test_tmp/help-prompt-err" ||
  fail "omarchy-agent passes --help as a --prompt value" "$(<"$test_tmp/help-prompt-err")"
mapfile -d '' -t inline_args <"$inline_log"
[[ ${inline_args[*]} == "opencode --auto --prompt --help" ]] ||
  fail "omarchy-agent preserves --help as a --prompt value" "${inline_args[*]}"
pass "omarchy-agent prints usage for -h and --help without launching"

printf '%s\n' "missing" >"$agent_file"
if OMARCHY_TEST_MISSING_COMMAND=missing omarchy-agent >"$test_tmp/missing-output" 2>&1; then
  fail "agent launcher rejects a missing default command"
fi
grep -F "missing is not installed" "$test_tmp/missing-output" >/dev/null ||
  fail "agent launcher explains when the default command is missing"
pass "agent launcher reports a missing default command"

# OpenClaw is its own self-updating runtime, not a package: choosing it must
# route through omarchy-install-openclaw-cli.
# openclaw-cli-test.sh covers the installer itself.
cat >"$mock_bin/omarchy-install-openclaw-cli" <<'SH'
#!/bin/bash
if [[ $1 == "--check" ]]; then
  [[ ${OMARCHY_TEST_OPENCLAW_INSTALLED:-false} == "true" ]]
else
  printf '%s\n' "install-openclaw-cli $*" >>"$OMARCHY_TEST_STUB_LOG"
fi
SH
cat >"$mock_bin/omarchy-launch-openclaw" <<'SH'
#!/bin/bash
printf '%s\0' omarchy-launch-openclaw "$@" >"$OMARCHY_TEST_AGENT_INLINE_LOG"
SH
cat >"$mock_bin/openclaw" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/omarchy-install-openclaw-cli" \
  "$mock_bin/omarchy-launch-openclaw" "$mock_bin/openclaw"

: >"$launch_log"
: >"$terminal_log"
: >"$install_history"
OMARCHY_TEST_OPENCLAW_INSTALLED=true omarchy-default-agent openclaw
read -r chosen <"$agent_file"
[[ $chosen == openclaw ]] || fail "choosing OpenClaw records it as the default agent"
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent omarchy-launch-openclaw --tui" ]] ||
  fail "choosing OpenClaw launches its terminal UI"
[[ ! -s $terminal_log ]] || fail "an installed OpenClaw needs no install terminal"
[[ ! -s $install_history ]] || fail "OpenClaw never installs as a package"
pass "choosing OpenClaw uses its runtime and launches its terminal UI"

: >"$terminal_log"
OMARCHY_TEST_OPENCLAW_INSTALLED=false omarchy-default-agent openclaw
mapfile -d '' -t terminal_args <"$terminal_log"
[[ ${terminal_args[*]} == "omarchy-default-agent --install openclaw" ]] ||
  fail "a missing OpenClaw routes through the install terminal"
pass "a missing OpenClaw routes through the install terminal"

: >"$stub_log"
: >"$inline_log"
OMARCHY_TEST_OPENCLAW_INSTALLED=false omarchy-default-agent --install openclaw >/dev/null
grep -Fx "install-openclaw-cli --now" "$stub_log" >/dev/null ||
  fail "installing OpenClaw as default agent sets up its runtime"
mapfile -d '' -t inline_args <"$inline_log"
[[ ${inline_args[*]} == "omarchy-launch-openclaw --tui" ]] ||
  fail "installing OpenClaw as default agent hands over to its terminal UI"
pass "installing OpenClaw as default agent sets up its runtime"

: >"$launch_log"
omarchy agent prompt "Review this project"
mapfile -d '' -t launch_args <"$launch_log"
# Element-wise: the prompt must travel as one argv entry, which a space-joined
# comparison could not tell apart from a prompt split into words.
[[ ${#launch_args[@]} == 5 &&
  ${launch_args[0]} == "--app-id=org.omarchy.agent" &&
  ${launch_args[1]} == "omarchy-launch-openclaw" &&
  ${launch_args[2]} == "--tui" &&
  ${launch_args[3]} == "--message" &&
  ${launch_args[4]} == "Review this project" ]] ||
  fail "OpenClaw receives prompts through --message" "argv: ${launch_args[*]}"
pass "OpenClaw receives prompts through --message"

# With the package and no openclaw command, the launcher sets OpenClaw up, so
# the agent hands over to it rather than calling OpenClaw missing.
cat >"$mock_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ " ${OMARCHY_TEST_PACKAGES:-} " == *" $1 "* ]]
SH
chmod +x "$mock_bin/omarchy-pkg-present"
: >"$launch_log"
OMARCHY_TEST_MISSING_COMMAND=openclaw OMARCHY_TEST_PACKAGES=openclaw omarchy-agent >/dev/null 2>&1 ||
  fail "OpenClaw's agent launches with the package and no command yet"
mapfile -d '' -t launch_args <"$launch_log"
[[ ${launch_args[*]} == "--app-id=org.omarchy.agent omarchy-launch-openclaw --tui" ]] ||
  fail "OpenClaw's agent hands a missing command to its launcher when the package is there" "argv: ${launch_args[*]}"
: >"$launch_log"
if OMARCHY_TEST_MISSING_COMMAND=openclaw OMARCHY_TEST_PACKAGES= omarchy-agent >/dev/null 2>&1; then
  fail "OpenClaw's agent without the package is still missing"
fi
[[ ! -s $launch_log ]] || fail "OpenClaw's agent without the package starts nothing"
pass "OpenClaw's agent hands a missing command to its launcher only when the package is there"

# Each local model that is set up gets a launcher of its own, and the warm-up
# behind it starts a stopped model before its agent opens.
applications="$HOME/.local/share/applications"
icons="$HOME/.local/share/icons/hicolor/scalable/apps"
status_file="$test_tmp/status.json"
export OMARCHY_TEST_STATUS_FILE="$status_file"
export OMARCHY_TEST_START_LOG="$test_tmp/start"

# The engine as the commands see it: status is whatever the test wrote, and a
# start marks the model running, or fails with the engine's reason.
cat >"$mock_bin/omarchy-models" <<'SH'
#!/bin/bash
case $1 in
status) cat "$OMARCHY_TEST_STATUS_FILE" ;;
start)
  printf '%s\n' "$2" >>"$OMARCHY_TEST_START_LOG"
  if [[ -n ${OMARCHY_TEST_START_FAILS:-} ]]; then
    echo "Error: Not enough memory to start $2"
    exit 1
  fi
  ;;
esac
SH
printf '#!/bin/bash\n' >"$mock_bin/update-desktop-database"
chmod +x "$mock_bin"/*

model() {
  jq -nc --arg recipe "$1" --arg name "$2" --arg vendor "$3" --arg unit "$4" --arg sub "${5:-dead}" \
    '{($recipe): {recipe: $recipe, name: $name, vendor: $vendor, unit: $unit, sub_state: $sub, expected_load_seconds: 76.0}}'
}

write_status() {
  jq -sc '{last: "qwen-fast", models: add}' <<<"$*" >"$status_file"
}

launchers() {
  (cd "$applications" && printf '%s\n' omarchy-models-*.desktop | sort | paste -sd' ')
}

# Each model that is set up gets a launcher with its name and its vendor's
# logo, which opens an agent on it. One still downloading has nothing to open.
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)" "$(model glm-5.3 "GLM-5.3 Flash" zai active running)" \
  "$(model nemotron "Nemotron 3.5 Bolt" nvidia installing)"
omarchy-models-launchers
[[ $(launchers) == "omarchy-models-glm-5.3.desktop omarchy-models-qwen-fast.desktop" ]] ||
  fail "each model that is set up gets a launcher, and one still installing none" "$(launchers)"
entry=$(<"$applications/omarchy-models-qwen-fast.desktop")
[[ $entry == *$'\nName=Qwen3.8 Flash Next\n'* ]] || fail "the launcher carries the model's name" "$entry"
[[ $entry == *$'\nExec=omarchy-agent --local-model qwen-fast --app-id=org.omarchy.local.qwen-fast\n'* ]] ||
  fail "the launcher opens an agent on its model" "$entry"
[[ $entry == *$'\nIcon=omarchy-models-qwen\n'* && $entry == *$'\nX-Omarchy-Titlebar-Icon=omarchy-models-qwen-logo\n'* && $entry == *$'\nStartupWMClass=org.omarchy.local.qwen-fast\n'* ]] ||
  fail "the launcher has its vendor's icon, titlebar logo, and a window class of its own" "$entry"
pass "each local model that is set up gets a launcher of its own"

# An image model gets no launcher, and loses the one an earlier Omarchy gave
# it: no agent runs on one, and Fantasi lists it.
jq -c '.models += {"klein": {recipe: "klein", name: "FLUX.2 Klein 4B", vendor: "bfl", kind: "image", unit: "active"}}' "$status_file" >"$status_file.new" && mv "$status_file.new" "$status_file"
touch "$applications/omarchy-models-klein.desktop"
omarchy-models-launchers
[[ $(launchers) == "omarchy-models-glm-5.3.desktop omarchy-models-qwen-fast.desktop" ]] ||
  fail "an image model gets no launcher" "$(launchers)"
pass "an image model gets no launcher"

# The icon is the vendor's logo on a tile: the logo's paths, scaled to fit,
# with the fill a logo keeps on its root.
[[ $(<"$icons/omarchy-models-qwen.svg") == *'fill="#6D44E8"'* ]] || fail "the icon holds the vendor's logo"
grep -q '<g transform="translate([0-9. -]*) scale([0-9.]*)" fill="#fff" fill-rule="evenodd">' "$icons/omarchy-models-zai.svg" ||
  fail "a logo filled from its root keeps that fill on the tile" "$(<"$icons/omarchy-models-zai.svg")"
if omarchy-cmd-present xmllint; then
  for icon in "$icons"/omarchy-models-*.svg; do
    xmllint --noout "$icon" || fail "the icon is well-formed: $icon"
  done
fi
pass "the launcher's icon is the model's vendor logo"

# A vendor without a logo gets the local model's, and names that could reach
# a command line or a path are not written anywhere.
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)" "$(model odd "Odd One" ../mystery inactive)" \
  "$(model 'bad; rm -rf ~' "Bad" qwen inactive)"
omarchy-models-launchers
[[ $(launchers) == "omarchy-models-odd.desktop omarchy-models-qwen-fast.desktop" ]] ||
  fail "a recipe that isn't a plain id gets no launcher" "$(launchers)"
grep -q '^Icon=omarchy-models-local$' "$applications/omarchy-models-odd.desktop" ||
  fail "a vendor without a logo gets the local model's icon"
[[ -f $icons/omarchy-models-local.svg ]] || fail "the local model's icon is drawn"
pass "a vendor without a logo gets the local model's icon"

# Removing a model takes its launcher, and an icon no launcher uses, with it.
# Launchers that aren't a local model's are never touched.
touch "$applications/omarchy-agent-claude.desktop" "$icons/omarchy-agent-claude.svg"
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)" "$(model glm-5.3 "GLM-5.3 Flash" zai removing)"
omarchy-models-launchers
[[ $(launchers) == "omarchy-models-qwen-fast.desktop" ]] || fail "a removed model loses its launcher" "$(launchers)"
[[ ! -e $icons/omarchy-models-zai.svg && ! -e $icons/omarchy-models-local.svg && -f $icons/omarchy-models-qwen.svg ]] ||
  fail "an icon no launcher uses goes with it" "$(ls "$icons")"
[[ -f $applications/omarchy-agent-claude.desktop && -f $icons/omarchy-agent-claude.svg ]] ||
  fail "launchers that aren't a local model's are left alone"
echo '{"models":{}}' >"$status_file"
omarchy-models-launchers
[[ $(launchers) == "omarchy-models-*.desktop" ]] || fail "the last model removed leaves no launcher" "$(launchers)"
pass "removing a local model removes its launcher"

# A themed icon set takes precedence over the generated fallback tile, and
# syncing or removing local models never clobbers or deletes icon-set links.
mkdir -p "$HOME/.local/state/omarchy/current/icons"
printf '<svg>themed-qwen</svg>\n' >"$HOME/.local/state/omarchy/current/icons/omarchy-models-qwen.svg"
printf '<svg>themed-zai</svg>\n' >"$HOME/.local/state/omarchy/current/icons/omarchy-models-zai.svg"
ln -sfn "$HOME/.local/state/omarchy/current/icons/omarchy-models-qwen.svg" "$icons/omarchy-models-qwen.svg"
ln -sfn "$HOME/.local/state/omarchy/current/icons/omarchy-models-zai.svg" "$icons/omarchy-models-zai.svg"
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)"
omarchy-models-launchers
[[ -L $icons/omarchy-models-qwen.svg && $(readlink "$icons/omarchy-models-qwen.svg") == "$HOME/.local/state/omarchy/current/icons/omarchy-models-qwen.svg" ]] ||
  fail "syncing local models keeps the active icon set's link" "$(readlink "$icons/omarchy-models-qwen.svg" 2>&1)"
[[ -L $icons/omarchy-models-zai.svg && $(readlink "$icons/omarchy-models-zai.svg") == "$HOME/.local/state/omarchy/current/icons/omarchy-models-zai.svg" ]] ||
  fail "pruning local models leaves other vendors' icon-set links alone" "$(ls -la "$icons")"
[[ -f $HOME/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg ]] ||
  fail "syncing local models still seeds the fallback tile for Original"
rm -f "$icons/omarchy-models-qwen.svg" "$icons/omarchy-models-zai.svg"
rm -rf "$HOME/.local/state/omarchy/current/icons"
pass "local model launchers preserve icon-set symlinks while seeding fallbacks"

# A reading that fails says nothing about which models are gone, so it leaves
# every launcher where it was and says so.
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)"
omarchy-models-launchers
echo "not json" >"$status_file"
if omarchy-models-launchers 2>/dev/null; then
  fail "a status that can't be read fails the sync"
fi
[[ $(launchers) == "omarchy-models-qwen-fast.desktop" && -f $icons/omarchy-models-qwen.svg ]] ||
  fail "a status that can't be read leaves the launchers alone" "$(launchers)"
pass "a status that can't be read leaves the launchers alone"

# The warm-up starts a stopped model before its agent opens. Without a
# terminal it draws nothing and just waits.
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)"
: >"$OMARCHY_TEST_START_LOG"
omarchy-models-warmup qwen-fast </dev/null >"$test_tmp/warmup-output" 2>&1 ||
  fail "the warm-up starts a stopped model" "$(<"$test_tmp/warmup-output")"
[[ $(<"$OMARCHY_TEST_START_LOG") == "qwen-fast" ]] || fail "the warm-up starts the model it was given"
: >"$OMARCHY_TEST_START_LOG"
omarchy-models-warmup </dev/null >/dev/null 2>&1 || fail "the warm-up starts the model last used when given none"
[[ $(<"$OMARCHY_TEST_START_LOG") == "qwen-fast" ]] || fail "the warm-up defaults to the model last used"
pass "the warm-up starts a stopped model"

write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen active running)"
: >"$OMARCHY_TEST_START_LOG"
omarchy-models-warmup qwen-fast </dev/null >/dev/null 2>&1 || fail "the warm-up passes a running model"
[[ ! -s $OMARCHY_TEST_START_LOG ]] || fail "a running model is not started again"
pass "the warm-up leaves a running model alone"

write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)"
if OMARCHY_TEST_START_FAILS=1 omarchy-models-warmup qwen-fast </dev/null >"$test_tmp/warmup-output" 2>&1; then
  fail "a model that didn't start fails the warm-up"
fi
[[ $(<"$test_tmp/warmup-output") == *"Qwen3.8 Flash Next didn't start."*"Not enough memory to start qwen-fast"* ]] ||
  fail "the warm-up says why the model didn't start" "$(<"$test_tmp/warmup-output")"
if omarchy-models-warmup missing </dev/null >"$test_tmp/warmup-output" 2>&1; then
  fail "a model that isn't set up fails the warm-up"
fi
[[ $(<"$test_tmp/warmup-output") == *"missing is not set up"* ]] || fail "the warm-up says a model isn't set up" "$(<"$test_tmp/warmup-output")"
pass "the warm-up reports a model that didn't start"

# A model someone else is already starting is waited for, not started again:
# the panel's status file says when it is up.
write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen activating start)"
state_file="$HOME/.local/state/omarchy/agent-local/status.json"
mkdir -p "${state_file%/*}"
cp "$status_file" "$state_file"
: >"$OMARCHY_TEST_START_LOG"
(
  sleep 1.5
  jq -c '.models["qwen-fast"] += {unit: "active", sub_state: "running"}' "$status_file" >"$state_file.tmp"
  mv "$state_file.tmp" "$state_file"
) &
omarchy-models-warmup qwen-fast </dev/null >/dev/null 2>&1 || fail "the warm-up waits for a model that is already loading"
wait
[[ ! -s $OMARCHY_TEST_START_LOG ]] || fail "a model already loading is not started again"
pass "the warm-up waits for a model that is already loading"

# In a terminal the wait is a show: the model's name, how far along it is,
# and the terminal handed back as it was found.
if omarchy-cmd-present script; then
  write_status "$(model qwen-fast "Qwen3.8 Flash Next" qwen inactive)"
  cat >"$mock_bin/omarchy-models" <<'SH'
#!/bin/bash
case $1 in
status) cat "$OMARCHY_TEST_STATUS_FILE" ;;
start) sleep 1 ;;
esac
SH
  script -qec "stty rows 30 cols 100; omarchy-models-warmup qwen-fast" "$test_tmp/show" </dev/null >/dev/null ||
    fail "the warm-up's show ends well once the model is up"
  show=$(sed -E $'s/\e\\[[0-9;?]*[A-Za-z]//g' "$test_tmp/show")
  [[ $show == *"Q W E N 3 . 8   F L A S H   N E X T"* && $show == *"... 1%"* && $show == *"Qwen3.8 Flash Next is ready"* ]] ||
    fail "the show names the model, how far along it is and when it is ready"
  grep -q $'\e\\[?1049h' "$test_tmp/show" && grep -q $'\e\\[?25h\e\\[?1049l' "$test_tmp/show" ||
    fail "the show takes the alternate screen and gives the terminal back"
  pass "the warm-up puts on a show in a terminal"
else
  skip "the warm-up puts on a show in a terminal (no script command)"
fi
rm "$mock_bin/omarchy-models" "$mock_bin/update-desktop-database"

# Removing an agent's CLI leaves its sign-ins, but a default that's gone would
# leave the AI hotkey with nothing to open, so it asks for a new one.
applications="$HOME/.local/share/applications"
mkdir -p "$applications"
touch "$applications/omarchy-agent-codex.desktop"
printf '%s\n' codex >"$agent_file"
omarchy-remove-ai-cli codex
[[ ! -e $agent_file ]] || fail "removing the default agent's CLI clears the default"
[[ ! -e $applications/omarchy-agent-codex.desktop ]] || fail "removing an agent's CLI removes its launcher"
printf '%s\n' claude >"$agent_file"
omarchy-remove-ai-cli codex
[[ $(<"$agent_file") == "claude" ]] || fail "removing another agent's CLI keeps the default"
pass "removing an agent's CLI clears its launcher and a default it held"

# A sign-in whose CLI isn't installed here installs it in a terminal and then
# opens, rather than opening a window that fails.
: >"$launch_log"
: >"$terminal_log"
printf '%s\n' claude >"$agent_file"
OMARCHY_TEST_MISSING_COMMAND=claude omarchy-agent </dev/null >/dev/null 2>&1
[[ $(tr '\0' ' ' <"$terminal_log") == "omarchy-install-ai-cli claude && omarchy-agent " ]] ||
  fail "launching a claude that isn't installed installs it first" "$(tr '\0' ' ' <"$terminal_log")"
(
  cd "$test_tmp"
  OMARCHY_TEST_MISSING_COMMAND=claude omarchy-agent --dir make-themes </dev/null >/dev/null 2>&1
)
printf -v quoted_dir '%q' "$make_dir"
[[ $(tr '\0' ' ' <"$terminal_log") == *"--dir $quoted_dir " ]] ||
  fail "the CLI install relaunch keeps the absolute launch directory" "$(tr '\0' ' ' <"$terminal_log")"
[[ ! -s $launch_log ]] || fail "a claude that isn't installed opens no window before it is"
pass "launching an agent whose CLI isn't installed installs it, then opens it"

# Antigravity CLI's per-CLI installer runs via omarchy-install-ai-cli delegation
# or directly, setting altScreenMode="always" without overwriting user choices
# and writing through a symlinked dotfiles settings file.
agy_bin="$test_tmp/agy-bin"
mkdir -p "$agy_bin" "$test_tmp/agy-fresh" "$test_tmp/agy-theirs/.gemini/antigravity-cli" \
  "$test_tmp/agy-linked/.gemini/antigravity-cli" "$test_tmp/agy-linked/dotfiles"
printf '#!/bin/bash\nexit 0\n' >"$agy_bin/agy"
printf '#!/bin/bash\nexit 0\n' >"$agy_bin/omarchy-pkg-present"
chmod +x "$agy_bin/agy" "$agy_bin/omarchy-pkg-present"
printf '{"trustedWorkspaces": ["/work"], "altScreenMode": "default"}\n' >"$test_tmp/agy-theirs/.gemini/antigravity-cli/settings.json"
printf '{"trustedWorkspaces": ["/work"]}\n' >"$test_tmp/agy-linked/dotfiles/agy-settings.json"
ln -s "$test_tmp/agy-linked/dotfiles/agy-settings.json" "$test_tmp/agy-linked/.gemini/antigravity-cli/settings.json"
HOME="$test_tmp/agy-fresh" OMARCHY_PATH="$ROOT" PATH="$agy_bin:$ROOT/bin:/usr/bin:/bin" \
  "$ROOT/bin/omarchy-install-ai-cli" agy || fail "omarchy-install-ai-cli delegates to omarchy-install-ai-cli-agy"
for home in agy-theirs agy-linked; do
  HOME="$test_tmp/$home" OMARCHY_PATH="$ROOT" PATH="$agy_bin:$ROOT/bin:/usr/bin:/bin" \
    "$ROOT/bin/omarchy-install-ai-cli-agy" || fail "omarchy-install-ai-cli-agy configures agy in $home"
done
[[ $(jq -c '.altScreenMode' "$test_tmp/agy-fresh/.gemini/antigravity-cli/settings.json") == '"always"' ]] ||
  fail "omarchy-install-ai-cli-agy enables altScreenMode by default"
[[ $(jq -c '[.trustedWorkspaces, .altScreenMode]' "$test_tmp/agy-theirs/.gemini/antigravity-cli/settings.json") == '[["/work"],"default"]' ]] ||
  fail "omarchy-install-ai-cli-agy keeps a user's own altScreenMode choice"
[[ -L $test_tmp/agy-linked/.gemini/antigravity-cli/settings.json && $(jq -c '[.trustedWorkspaces, .altScreenMode]' "$test_tmp/agy-linked/dotfiles/agy-settings.json") == '[["/work"],"always"]' ]] ||
  fail "omarchy-install-ai-cli-agy merges defaults through a symlinked settings file"
pass "omarchy-install-ai-cli-agy sets altScreenMode without overwriting user choices"

# Packaged Bun x64 agents require SSE4.2 + POPCNT (Nehalem). Pre-SSE4.2 CPUs
# fail cleanly before installing or launching, while Nehalem/Ivy Bridge,
# non-x86 hosts, non-Bun agents, and user-installed binaries outside /usr/bin
# continue working unchanged.
cpu_tmp="$test_tmp/cpu-check"
penryn="$cpu_tmp/cpuinfo-penryn"
ivybridge="$cpu_tmp/cpuinfo-ivybridge"
haswell="$cpu_tmp/cpuinfo-haswell"
x86_bin="$cpu_tmp/x86-bin"
arm_bin="$cpu_tmp/arm-bin"
cpu_mock="$cpu_tmp/mock-bin"
cpu_home="$cpu_tmp/home"
cpu_pkg_log="$cpu_tmp/pkg.log"
cpu_term_log="$cpu_tmp/term.log"
mkdir -p "$x86_bin" "$arm_bin" "$cpu_mock" "$cpu_home"

printf '#!/bin/bash\nexit 0\n' >"$x86_bin/omarchy-hw-x86"
printf '#!/bin/bash\nexit 1\n' >"$arm_bin/omarchy-hw-x86"
chmod +x "$x86_bin/omarchy-hw-x86" "$arm_bin/omarchy-hw-x86"

cat >"$penryn" <<'CPU'
processor	: 0
model name	: Intel(R) Core(TM)2 Duo CPU     L9400  @ 1.86GHz
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx lm constant_tsc arch_perfmon pebs bts rep_good nopl cpuid aperfmperf pni dtes64 monitor ds_cpl vmx smx est tm2 ssse3 cx16 xtpr pdcm sse4_1 xsave lahf_lm pti tpr_shadow vnmi flexpriority vpid dtherm ida
CPU

cat >"$ivybridge" <<'CPU'
processor	: 0
model name	: Intel(R) Core(TM) i5-3210M CPU @ 2.50GHz
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx rdtscp lm constant_tsc arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid pni pclmulqdq dtes64 monitor ds_cpl vmx est tm2 ssse3 cx16 xtpr pdcm pcid sse4_1 sse4_2 x2apic popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm
CPU

cat >"$haswell" <<'CPU'
processor	: 0
model name	: Intel(R) Core(TM) i7-4770 CPU @ 3.40GHz
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc avx f16c rdrand sse4_1 sse4_2 popcnt avx2 bmi1 bmi2
CPU

bun_agents=(pi local claude opencode omp kilo freebuff amp ori)

for agent in "${bun_agents[@]}"; do
  err=$(PATH="$x86_bin:$ROOT/bin:/usr/bin:/bin" OMARCHY_CPUINFO_PATH="$penryn" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" 2>&1) &&
    fail "Penryn must reject $agent"
  [[ $err == *"SSE4.2 and POPCNT"* ]] || fail "Penryn error for $agent should mention SSE4.2 and POPCNT" "$err"
done
for agent in codex copilot openclaw; do
  PATH="$x86_bin:$ROOT/bin:/usr/bin:/bin" OMARCHY_CPUINFO_PATH="$penryn" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "Penryn must allow non-Bun agent $agent"
done
pass "Penryn (SSE4.1 only) rejects packaged Bun agents and allows non-Bun agents"

for agent in "${bun_agents[@]}"; do
  PATH="$x86_bin:$ROOT/bin:/usr/bin:/bin" OMARCHY_CPUINFO_PATH="$ivybridge" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "Ivy Bridge (SSE4.2 + POPCNT) must allow $agent"
  PATH="$x86_bin:$ROOT/bin:/usr/bin:/bin" OMARCHY_CPUINFO_PATH="$haswell" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "Haswell+ must allow $agent"
  PATH="$arm_bin:$ROOT/bin:/usr/bin:/bin" OMARCHY_CPUINFO_PATH="$penryn" "$ROOT/bin/omarchy-agent-cpu-supported" "$agent" ||
    fail "non-x86 host must allow $agent"
done
pass "Ivy Bridge, Haswell+, and non-x86 hosts allow all packaged Bun agents"

printf '#!/bin/bash\necho "$@" >>"%s"\n' "$cpu_pkg_log" >"$cpu_mock/omarchy-pkg-add-curated"
printf '#!/bin/bash\necho "$@" >>"%s"\n' "$cpu_term_log" >"$cpu_mock/omarchy-launch-floating-terminal-with-presentation"
printf '#!/bin/bash\nexit 0\n' >"$cpu_mock/omarchy-agent-launcher"
printf '#!/bin/bash\nexit 0\n' >"$cpu_mock/omarchy-agent-account-dispatch"
printf '#!/bin/bash\nexit 0\n' >"$cpu_mock/omarchy-agent-instructions"
printf '#!/bin/bash\nexit 1\n' >"$cpu_mock/omarchy-pkg-present"
chmod +x "$cpu_mock"/*

run_penryn() {
  HOME="$cpu_home" OMARCHY_PATH="$ROOT" OMARCHY_CPUINFO_PATH="$penryn" \
    PATH="$x86_bin:$cpu_mock:$ROOT/bin:/usr/bin:/bin" "$@"
}

err=$(run_penryn "$ROOT/bin/omarchy-install-ai-cli" claude 2>&1) &&
  fail "omarchy-install-ai-cli claude must fail on Penryn"
[[ $err == *"SSE4.2 and POPCNT"* ]] || fail "omarchy-install-ai-cli claude error mismatch" "$err"
[[ ! -s $cpu_pkg_log ]] || fail "omarchy-install-ai-cli must not call omarchy-pkg-add-curated on unsupported CPU"

err=$(run_penryn "$ROOT/bin/omarchy-default-agent" --select claude 2>&1) &&
  fail "omarchy-default-agent --select claude must fail on Penryn"
[[ $err == *"SSE4.2 and POPCNT"* ]] || fail "omarchy-default-agent --select claude error mismatch" "$err"
[[ ! -s $cpu_term_log ]] || fail "omarchy-default-agent must not open floating terminal on unsupported CPU"

err=$(run_penryn "$ROOT/bin/omarchy-agent" --agent opencode 2>&1) &&
  fail "omarchy-agent --agent opencode must fail on Penryn"
[[ $err == *"SSE4.2 and POPCNT"* ]] || fail "omarchy-agent --agent opencode error mismatch" "$err"
[[ ! -s $cpu_term_log ]] || fail "omarchy-agent must not open floating terminal on unsupported CPU"
pass "install-ai-cli, default-agent, and agent fail cleanly on Penryn without installing"

cpu_user_bin="$cpu_home/.local/bin"
mkdir -p "$cpu_user_bin"
printf '#!/bin/bash\nexit 0\n' >"$cpu_user_bin/claude"
printf '#!/bin/bash\nexit 0\n' >"$cpu_user_bin/pi"
chmod +x "$cpu_user_bin/claude" "$cpu_user_bin/pi"

run_penryn_user() {
  HOME="$cpu_home" OMARCHY_PATH="$ROOT" OMARCHY_CPUINFO_PATH="$penryn" \
    PATH="$cpu_user_bin:$x86_bin:$cpu_mock:$ROOT/bin:/usr/bin:/bin" "$@"
}

run_penryn_user "$ROOT/bin/omarchy-install-ai-cli" --check claude ||
  fail "user-installed claude in ~/.local/bin must pass --check on Penryn"
run_penryn_user "$ROOT/bin/omarchy-default-agent" --installed pi ||
  fail "user-installed pi in ~/.local/bin must pass --installed on Penryn"
run_penryn_user "$ROOT/bin/omarchy-default-agent" --select claude ||
  fail "user-installed claude in ~/.local/bin must pass --select on Penryn"
run_penryn_user "$ROOT/bin/omarchy-default-agent" --select pi ||
  fail "user-installed pi in ~/.local/bin must pass --select on Penryn"
run_penryn_user "$ROOT/bin/omarchy-agent" --check --agent claude ||
  fail "user-installed claude in ~/.local/bin must pass omarchy-agent --check on Penryn"
pass "user-installed binaries outside /usr/bin are allowed on pre-SSE4.2 CPUs"

# Pi is a base package, so selection cannot install it when it is missing.
ln -s "$(command -v awk)" "$cpu_mock/awk"
ln -s "$(command -v grep)" "$cpu_mock/grep"
err=$(HOME="$cpu_home" OMARCHY_PATH="$ROOT" OMARCHY_CPUINFO_PATH="$ivybridge" \
  PATH="$x86_bin:$cpu_mock:$ROOT/bin" "$ROOT/bin/omarchy-default-agent" pi 2>&1) &&
  fail "selecting missing Pi should fail without installing"
[[ $err == "Pi is not installed" && ! -s $cpu_term_log ]] ||
  fail "selecting missing Pi should explain why without opening a terminal" "$err"
pass "missing Pi never opens an installation terminal"

# omarchy-agent-instructions refuses unknown harness names (including the
# internal ~/.config/AGENTS.md target name and empty strings) without creating
# links or opening the editor, while accepting every known harness, including
# those that need no link of their own.
instructions_home="$test_tmp/instructions-home"
mkdir -p "$instructions_home"
editor_log="$test_tmp/instructions-editor"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$editor_log" >"$mock_bin/omarchy-launch-editor"
chmod +x "$mock_bin/omarchy-launch-editor"

for bad in unknownharness config ""; do
  if HOME="$instructions_home" omarchy-agent-instructions "$bad" >"$test_tmp/instructions.out" 2>"$test_tmp/instructions.err"; then
    fail "omarchy-agent-instructions refuses unknown harness '$bad'"
  fi
  grep -Fq "Unknown harness: $bad" "$test_tmp/instructions.err" ||
    fail "omarchy-agent-instructions names rejected harness '$bad'" "$(<"$test_tmp/instructions.err")"
done

: >"$editor_log"
if HOME="$instructions_home" omarchy-agent-instructions --edit codex unknownharness >"$test_tmp/instructions.out" 2>"$test_tmp/instructions.err"; then
  fail "omarchy-agent-instructions refuses mixed valid and unknown harnesses"
fi
grep -Fq "Unknown harness: unknownharness" "$test_tmp/instructions.err" ||
  fail "omarchy-agent-instructions names unknown harness in mixed args" "$(<"$test_tmp/instructions.err")"
[[ ! -e $instructions_home/.agents/AGENTS.md && ! -e $instructions_home/.codex/AGENTS.md && ! -s $editor_log ]] ||
  fail "omarchy-agent-instructions creates nothing and opens no editor when any harness is unknown"

for noop in omp kimi dsh devin muse openclaw hermes cursor-agent ori local; do
  HOME="$instructions_home" omarchy-agent-instructions "$noop" >"$test_tmp/instructions.out" 2>"$test_tmp/instructions.err" ||
    fail "omarchy-agent-instructions accepts no-link harness $noop" "$(<"$test_tmp/instructions.err")"
  [[ ! -s $test_tmp/instructions.err ]] ||
    fail "omarchy-agent-instructions is silent on stderr for no-link harness $noop" "$(<"$test_tmp/instructions.err")"
done

HOME="$instructions_home" omarchy-agent-instructions codex crush >"$test_tmp/instructions.out" 2>"$test_tmp/instructions.err" ||
  fail "omarchy-agent-instructions links valid harnesses" "$(<"$test_tmp/instructions.err")"
[[ -L $instructions_home/.codex/AGENTS.md && -L $instructions_home/.config/AGENTS.md && ! -s $test_tmp/instructions.err ]] ||
  fail "omarchy-agent-instructions links codex and shared config harnesses"

rm -f "$instructions_home/.config/AGENTS.md"
HOME="$instructions_home" omarchy-agent-instructions >"$test_tmp/instructions.out" 2>"$test_tmp/instructions.err" ||
  fail "omarchy-agent-instructions unnamed run succeeds" "$(<"$test_tmp/instructions.err")"
[[ -L $instructions_home/.config/AGENTS.md && ! -s $test_tmp/instructions.err ]] ||
  fail "omarchy-agent-instructions unnamed run still links ~/.config/AGENTS.md"

instructions_existing_home="$test_tmp/instructions-existing-home"
mkdir -p "$instructions_existing_home/.codex" "$instructions_existing_home/.config"
printf '%s\n' 'Existing Codex instructions' >"$instructions_existing_home/.codex/AGENTS.md"
printf '%s\n' 'Existing shared config instructions' >"$instructions_existing_home/.config/AGENTS.md"
HOME="$instructions_existing_home" omarchy-agent-instructions >"$test_tmp/instructions.out" 2>"$test_tmp/instructions.err" ||
  fail "omarchy-agent-instructions links existing instructions" "$(<"$test_tmp/instructions.err")"
[[ $(<"$instructions_existing_home/.agents/AGENTS.md") == 'Existing Codex instructions' && $(<"$instructions_existing_home/.config/AGENTS.md.bak") == 'Existing shared config instructions' ]] ||
  fail "omarchy-agent-instructions preserves which file supplies existing shared instructions"

rm "$mock_bin/omarchy-launch-editor"
pass "omarchy-agent-instructions refuses unknown harnesses and accepts every known one"

# Prompted request-dispatch ownership. Lives here so launcher argv fixtures
# stay with the rest of the default-agent cases.
(
require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
dispatch_log="$test_tmp/dispatch.log"
launch_log="$test_tmp/launch.log"
mkdir -p "$mock_bin" "$test_home/.config/omarchy/agents" "$test_home/.config/omarchy/defaults"

printf 'claude\n' >"$test_home/.config/omarchy/defaults/agent"

cat >"$mock_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
exit "${OMARCHY_TEST_MISSING_STATUS:-1}"
SH

cat >"$mock_bin/omarchy-launch-tui" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$OMARCHY_TEST_LAUNCH_LOG"
SH

cat >"$mock_bin/claude" <<'SH'
#!/bin/bash
printf '%s\0' claude "$@" >"$OMARCHY_TEST_LAUNCH_LOG"
SH

chmod +x "$mock_bin/omarchy-cmd-missing" "$mock_bin/omarchy-launch-tui" "$mock_bin/claude"

run_agent() {
  HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_LAUNCH_LOG="$launch_log" \
    OMARCHY_TEST_DISPATCH_LOG="$dispatch_log" \
    "$ROOT/bin/omarchy-agent" "$@"
}

assert_dispatch_launch() {
  python3 - "$launch_log" "$@" <<'PYTEST'
import pathlib, sys
actual = pathlib.Path(sys.argv[1]).read_bytes().split(b'\0')
expected = [arg.encode() for arg in sys.argv[2:]] + [b'']
assert actual == expected, (actual, expected)
PYTEST
}

# No dispatcher: prompted launch still reaches the harness.
: >"$launch_log"
run_agent --inline --prompt 'review this; echo $(whoami)'
assert_dispatch_launch 'claude' '--permission-mode' 'auto' '--' 'review this; echo $(whoami)' ||
  fail "prompted launch without a dispatcher still reaches the default harness" "$(tr '\0' ' ' <"$launch_log")"
pass "prompted launch without a dispatcher still reaches the default harness"

# Promptless launch never consults a dispatcher even when one is installed.
cat >"$test_home/.config/omarchy/agents/request-dispatch" <<'SH'
#!/bin/bash
printf 'ran\n' >>"$OMARCHY_TEST_DISPATCH_LOG"
exit 0
SH
chmod +x "$test_home/.config/omarchy/agents/request-dispatch"
: >"$dispatch_log"
: >"$launch_log"
run_agent --inline
[[ ! -s $dispatch_log ]] || fail "promptless launch consulted the request dispatcher"
assert_dispatch_launch 'claude' '--permission-mode' 'auto' ||
  fail "promptless launch still reaches the default harness" "$(tr '\0' ' ' <"$launch_log")"
pass "promptless launch ignores the request dispatcher"

# A dispatcher that accepts owns the request: prompt on stdin, never on argv.
cat >"$test_home/.config/omarchy/agents/request-dispatch" <<'SH'
#!/bin/bash
prompt=$(cat)
{
  printf 'argv:'
  printf ' %q' "$@"
  printf '\n'
  printf 'prompt:%s\n' "$prompt"
} >>"$OMARCHY_TEST_DISPATCH_LOG"
# Refuse to claim if the prompt leaked onto argv.
for arg in "$@"; do
  [[ $arg == *'$(whoami)'* ]] && exit 2
done
exit 0
SH
chmod +x "$test_home/.config/omarchy/agents/request-dispatch"
: >"$dispatch_log"
: >"$launch_log"
run_agent --inline --prompt 'review this; echo $(whoami)'
grep -Fq 'argv: --fallback-agent claude --cwd' "$dispatch_log" ||
  fail "dispatcher receives fallback agent and cwd on argv" "$(cat "$dispatch_log")"
grep -Fq 'prompt:review this; echo $(whoami)' "$dispatch_log" ||
  fail "dispatcher receives the prompt on stdin" "$(cat "$dispatch_log")"
[[ ! -s $launch_log ]] ||
  fail "accepted dispatcher still launched the fallback harness" "$(tr '\0' ' ' <"$launch_log")"
pass "accepted dispatcher owns the prompted request"

# An accepting dispatcher does not require the fallback to be installed.
: >"$launch_log"
OMARCHY_TEST_MISSING_STATUS=0 run_agent --inline --prompt 'handled elsewhere'
[[ ! -s $launch_log ]] || fail "missing fallback was launched after acceptance"
grep -Fq 'prompt:handled elsewhere' "$dispatch_log" || fail "dispatcher did not receive the request"
pass "dispatcher accepts with an unavailable fallback"

# Failure after dispatch may mean work already started. Never retry it here.
for failure in 1 127 143; do
  cat >"$test_home/.config/omarchy/agents/request-dispatch" <<SH
#!/bin/bash
cat >/dev/null
exit $failure
SH
  : >"$launch_log"
  if run_agent --inline --prompt 'do not duplicate'; then
    fail "dispatcher failure was reported as success"
  else
    actual_status=$?
    [[ $actual_status == "$failure" ]] || fail "dispatcher status was lost"
  fi
  [[ ! -s $launch_log ]] || fail "failed dispatcher launched duplicate work"
done
pass "dispatcher failures stop without fallback"

# A clean decline falls through to the harness.
cat >"$test_home/.config/omarchy/agents/request-dispatch" <<'SH'
#!/bin/bash
cat >/dev/null
exit 3
SH
chmod +x "$test_home/.config/omarchy/agents/request-dispatch"
: >"$launch_log"
run_agent --inline --prompt 'please handle'
assert_dispatch_launch 'claude' '--permission-mode' 'auto' '--' 'please handle' ||
  fail "declined dispatcher does not fall through to the harness" "$(tr '\0' ' ' <"$launch_log")"
pass "declined dispatcher falls through to the default harness"

# Non-executable hooks are ignored.
cat >"$test_home/.config/omarchy/agents/request-dispatch" <<'SH'
#!/bin/bash
printf 'ran\n' >>"$OMARCHY_TEST_DISPATCH_LOG"
exit 0
SH
chmod a-x "$test_home/.config/omarchy/agents/request-dispatch"
: >"$dispatch_log"
: >"$launch_log"
run_agent --inline --prompt 'noexec'
[[ ! -s $dispatch_log ]] || fail "non-executable dispatcher was consulted"
assert_dispatch_launch 'claude' '--permission-mode' 'auto' '--' 'noexec' ||
  fail "non-executable dispatcher blocked the fallback" "$(tr '\0' ' ' <"$launch_log")"
pass "non-executable dispatcher is ignored"

# Follow a real executable owned by another uid: exercise Bash's actual -O test.
if [[ -f /usr/bin/true && -x /usr/bin/true && ! -O /usr/bin/true ]]; then
  rm "$test_home/.config/omarchy/agents/request-dispatch"
  ln -s /usr/bin/true "$test_home/.config/omarchy/agents/request-dispatch"
  : >"$launch_log"
  run_agent --inline --prompt 'other-owner'
  assert_dispatch_launch 'claude' '--permission-mode' 'auto' '--' 'other-owner' ||
    fail "another owner's executable must not claim the request"
  pass "another owner's executable is ignored"
else
  skip "other-owner executable: no different-owner fixture available"
fi

# Disabling a broken dispatcher restores normal launches without retrying it.
rm "$test_home/.config/omarchy/agents/request-dispatch"
cat >"$test_home/.config/omarchy/agents/request-dispatch" <<'SH'
#!/bin/bash
exit 126
SH
chmod +x "$test_home/.config/omarchy/agents/request-dispatch"
: >"$launch_log"
if run_agent --inline --prompt 'broken-dispatcher'; then
  fail "broken dispatcher must stop the current request"
else
  [[ $? == 126 && ! -s $launch_log ]] || fail "broken dispatcher status or ownership was lost"
fi
mv "$test_home/.config/omarchy/agents/request-dispatch" "$test_home/.config/omarchy/agents/request-dispatch.disabled"
run_agent --inline --prompt 'new-request'
assert_dispatch_launch 'claude' '--permission-mode' 'auto' '--' 'new-request' ||
  fail "disabled dispatcher must permit a new normal launch"
pass "disabling a broken dispatcher restores new launches"

)
