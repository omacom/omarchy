echo "Install coding agents and CLI tools as packages instead of mise tools"

# The settings package drops every mise declaration. Until it has, stay
# pending: the declarations would only install the tools through mise again.
if [[ -n $(omarchy-mise-default-tools list) ]]; then
  echo "Waiting for the omarchy-settings package that drops the default mise tools" >&2
  exit 75
fi

# Wrappers older releases wrote in ~/.local/bin run `mise use -g`, and would
# count as the user's own install of the agent. Only an exact copy goes.
omarchy-mise-install npm:@moonshot-ai/kimi-code kimi
omarchy-mise-install cursor-agent
omarchy-mise-install "http:muse[url=https://api.meta.ai/muse-launcher.sh,bin=muse,version_list_url=https://api.meta.ai/muse-code/channels/muse-stable,version_json_path=.version]" muse

mise_path=$(command -v mise || true)

# A copy mise installed for Omarchy's declaration goes. One a mise config of
# the user's own asks for is theirs and stays. Without mise there is nothing
# to retire, so nothing is from Omarchy.
from_omarchy() {
  [[ -n $mise_path ]] || return 1
  mise ls "$1" --json 2>/dev/null | jq -e 'length > 0 and all(.[]; .source == null)' >/dev/null
}
installed_version() {
  mise ls "$1" --json | jq -r 'map(.version) | last'
}

# Everyone gets these. gh comes with Setup > Git, Hunk, Basecamp, HEY and
# Cloudflare from Install > CLI, and each coding agent from Install > AI > CLI.
# Optional CLIs and the user's configured default agent become packages when in
# use, while other legacy coding agents require explicit interactive opt-in so
# unused mise leftovers are never installed silently. The lists are read first
# and installed in one go, with the terminal still on stdin for sudo.
packages=(playwright-cli uv)
# A Node already there, like the nodejs-lts-jod bitwarden-cli needs, serves as
# well, and the nodejs package would conflict with it.
if omarchy-pkg-missing nodejs; then
  packages+=(nodejs)
fi
retired=(playwright uv)
while read -r tool package; do
  if from_omarchy "$tool"; then
    packages+=("$package")
    retired+=("$tool")
  fi
done <<'EOF'
gh github-cli
hunk hunk
basecamp basecamp-cli
hey-cli hey-cli
npm:cf cloudflare-cli
EOF

default_agent=""
if [[ -f $HOME/.config/omarchy/defaults/agent ]]; then
  read -r default_agent <"$HOME/.config/omarchy/defaults/agent" || true
fi

declare -A agent_tools=()
declare -A agent_packages=()
agent_candidates=()
agent_options=()
skipped_agents=()
while read -r tool agent; do
  if from_omarchy "$tool"; then
    # The AUR Grok Build packages already supply grok and conflict with
    # grok-cli. Keep the user's package and retire only Omarchy's mise copy.
    if [[ $agent == "grok" ]]; then
      for aur_package in grok-build grok-build-bin grok-build-git; do
        if omarchy-pkg-present "$aur_package"; then
          echo "Keeping $aur_package instead of installing grok-cli"
          retired+=("$tool")
          continue 2
        fi
      done
    fi
    package=$(omarchy-install-ai-cli --package "$agent")
    # Already installed as a system package: retire only the stale mise copy.
    if omarchy-pkg-present "$package"; then
      retired+=("$tool")
      continue
    fi
    # The user's configured default agent was explicitly chosen; migrate it to
    # its package so reshimming never silently disables it.
    if [[ -n $default_agent && $agent == "$default_agent" ]]; then
      echo "Migrating default coding agent $agent to package $package"
      packages+=("$package")
      retired+=("$tool")
      continue
    fi
    agent_tools["$agent"]=$tool
    agent_packages["$agent"]=$package
    agent_candidates+=("$agent")
    agent_options+=("$agent ($package)"$'\t'"$agent")
  fi
done <<'EOF'
amp amp
antigravity-cli agy
claude claude
codex codex
copilot copilot
crush crush
cursor-agent cursor-agent
grok grok
http:devin devin
muse muse
npm:@deepseek-ai/dsh dsh
npm:@kilocode/cli kilo
npm:@minimax-ai/code mcode
npm:@moonshot-ai/kimi-code kimi
npm:freebuff freebuff
oh-my-pi omp
opencode opencode
ori ori
qwen qwen
EOF

if (( ${#agent_candidates[@]} > 0 )); then
  declare -A chosen_agents=()
  if [[ ! -f $HOME/.local/state/omarchy/preinstalls-removed ]] &&
    ! omarchy-mise-default-tools opted-out &&
    [[ ${OMARCHY_UPDATE_UNATTENDED:-0} != "1" && -t 0 && -t 2 ]]; then
    echo "Legacy Omarchy mise installs were found for coding agents: ${agent_candidates[*]}." >&2
    echo "Omarchy no longer declares these tools in mise; unselected agents will lose their mise shims after reshimming and will no longer be on PATH." >&2
    echo "Existing settings and sign-ins are preserved; restore any skipped agent later via Install > AI > CLI (omarchy install ai cli <agent>) or your own mise config." >&2
    selected=$(gum choose --no-limit --label-delimiter $'\t' \
      --header "Select coding agents to install as packages (Tab or x to toggle, Enter to confirm):" \
      "${agent_options[@]}" || true)
    while IFS= read -r agent; do
      [[ -n $agent && -n ${agent_packages[$agent]:-} ]] || continue
      chosen_agents["$agent"]=1
    done <<<"$selected"
  fi

  for agent in "${agent_candidates[@]}"; do
    if [[ -n ${chosen_agents[$agent]:-} ]]; then
      packages+=("${agent_packages[$agent]}")
      retired+=("${agent_tools[$agent]}")
    else
      skipped_agents+=("$agent")
    fi
  done
fi

omarchy-pkg-add "${packages[@]}" || exit 1
for tool in "${retired[@]}"; do
  if from_omarchy "$tool"; then
    mise uninstall --all "$tool"
  fi
done

# Node is a runtime projects build on, so one in use stays, at the version it
# was, in the user's own config, as Install > Development > Node.js sets it up.
# ghui is no longer shipped by Omarchy, so a copy in use stays the same way.
for tool in node ghui; do
  if from_omarchy "$tool"; then
    version=$(installed_version "$tool")
    spec=$tool
    # Older ghui installs use the full npm identifier as the install key.
    if [[ $tool == "ghui" ]] && ! MISE_OFFLINE=1 mise where "$tool@$version" >/dev/null 2>&1; then
      spec="npm:@kitlangton/ghui"
    fi
    MISE_OFFLINE=1 mise use -g --quiet "$spec@$version"
  fi
done

# Command Code's and Kiro CLI's terms don't allow Omarchy to ship them, so they
# are no longer Omarchy's agents. A copy in use moves to the user's own mise
# config at the version it was, and a launcher or default pointing at one goes.
while read -r tool agent spec name <&3; do
  if from_omarchy "$tool"; then
    MISE_OFFLINE=1 mise use -g --quiet "$spec@$(installed_version "$tool")" 3<&-
    echo "$name is no longer one of Omarchy's agents; it stays installed through your own mise config"
  fi
  rm -f "$HOME/.local/share/applications/omarchy-agent-$agent.desktop"
  if [[ -f $HOME/.config/omarchy/defaults/agent ]] && grep -qx "$agent" "$HOME/.config/omarchy/defaults/agent"; then
    rm -f "$HOME/.config/omarchy/defaults/agent"
  fi
done 3<<'EOF'
npm:command-code commandcode npm:command-code Command Code
http:kiro-cli kiro-cli http:kiro-cli[platforms_linux_x64_url=https://prod.download.cli.kiro.dev/stable/{{version}}/kirocli-x86_64-linux.tar.gz,platforms_linux_arm64_url=https://prod.download.cli.kiro.dev/stable/{{version}}/kirocli-aarch64-linux.tar.gz,version_list_url=https://prod.download.cli.kiro.dev/stable/latest/manifest.json,version_json_path=.version] Kiro CLI
EOF

# Account switching for claude, codex and grok is Omarchy's own dispatchers
# now, not mise's command wrappers, so the wrappers mise built for it go.
wrappers="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/command-wrappers/bin"
if [[ -n $mise_path ]]; then
  for command in claude codex grok; do
    if [[ -L $wrappers/$command && $(readlink -f "$wrappers/$command") == "$(readlink -f "$mise_path")" ]]; then
      rm -f "$wrappers/$command"
    fi
  done
fi
rmdir "$wrappers" "${wrappers%/bin}" 2>/dev/null || true

# SSH commands that run no shell take PATH from PAM, so the dispatchers lead
# Omarchy's line there too. Only the exact line Omarchy wrote is changed.
pam_env=/etc/security/pam_env.conf
old_path='PATH DEFAULT=/usr/local/sbin:/usr/local/bin:/usr/bin:@{HOME}/.local/share/mise/shims:@{HOME}/.local/bin'
new_path='PATH DEFAULT=@{HOME}/.local/share/omarchy/agent-accounts/bin:/usr/local/sbin:/usr/local/bin:/usr/bin:@{HOME}/.local/share/mise/shims:@{HOME}/.local/bin'
if grep -qxF "$old_path" "$pam_env"; then
  sudo sed -i "s|^${old_path//./\\.}\$|${new_path}|" "$pam_env"
fi

# The shims of what mise no longer has go first, so only a CLI really there
# gets an account dispatcher. Without mise there is nothing to reshim.
if [[ -n $mise_path ]]; then
  mise reshim
fi
omarchy-agent-account-dispatch

if (( ${#skipped_agents[@]} > 0 )); then
  echo "Skipped coding agent packages: ${skipped_agents[*]}. Omarchy's default mise declarations were removed and mise reshim dropped their shims, so these commands are no longer on PATH (unless installed separately). Existing settings and sign-ins are preserved; restore any later via Install > AI > CLI (omarchy install ai cli <agent>) or your own mise config." >&2
fi
