# System: Environment, Toggles, Hardware, and Updates

Read this before setting environment variables or changing idle, power, language, network, audio, security, or update behavior.

## Environment Variables and Shell Setup

- Shell aliases, functions, and exports for terminals go in `~/.bashrc`. Updates never overwrite it.
- Variables the whole desktop should see go in a file in `~/.config/uwsm/env.d/` (e.g. `~/.config/uwsm/env.d/20-mine`, with `export NAME=value` lines). They take effect at the next login. These files run before the desktop starts, so a shell error in one sends the user back to the login screen: keep the syntax plain, and tell the user that moving the file out of `env.d` undoes it.
- Omarchy's own session defaults (`TERMINAL=xdg-terminal-exec`, `EDITOR="omarchy-launch-editor --inline"`, and so on) are in `$OMARCHY_PATH/default/uwsm/default`; override them in `env.d` rather than editing `~/.config/uwsm/default`.

## Toggles

```bash
omarchy toggle idle [stay-awake|allow-idle|status]   # Keep the machine awake (Super+Ctrl+I)
omarchy toggle notification silencing                # Do not disturb
omarchy toggle nightlight                            # Warm the screen now
omarchy toggle screensaver                           # Screensaver on idle
omarchy toggle suspend                               # Suspend in the system menu
omarchy toggle crash-capture                         # "Process crashed" notifications
omarchy crash mute <program> [on|off]                # ...for one program only
```

A scheduled night light needs hyprsunset running from login: set the profiles in `~/.config/hypr/hyprsunset.conf`, add `o.launch_on_start("hyprsunset")` to `~/.config/hypr/autostart.lua`, then `omarchy restart hyprsunset` to start it now.

## Language, Region, and Time

```bash
omarchy language [<code>|list]     # Display language of Omarchy and its apps
omarchy region formats [<code>|list|default]  # How dates, times, numbers, and units are written
omarchy menu timezone              # Pick the timezone
omarchy weather location --set <place>
```

## Power and Sleep

```bash
omarchy powerprofiles list
omarchy powerprofiles set [autodetect|ac|battery] [power-saver|balanced|performance]  # Remembered per power source
omarchy hibernation setup          # Or: omarchy hibernation remove
```

Idle and lock timing is in [`shell.md`](shell.md).

## Network, Bluetooth, and Audio

Network and Bluetooth panels are on Super+Ctrl+N and Super+Ctrl+B, and `nmtui` works for anything they don't cover.

```bash
omarchy dns [Cloudflare|Google|DHCP|Custom]
omarchy network band [auto|2.4|5|6]          # Pin the Wi-Fi band
omarchy network password <interface>         # Print the Wi-Fi password
omarchy network speedtest [down|up]
omarchy bluetooth power <on|off|toggle>
omarchy audio output switch                  # Next output, keeping mute
omarchy audio input mute
omarchy restart audio|bluetooth|wifi|trackpad   # When one gets stuck
```

## Security

```bash
omarchy security fingerprint           # Fingerprint for sudo, polkit and the lock screen
omarchy security fido2                 # Security key for sudo and polkit
omarchy security sshd                  # SSH server, firewall, and an authorized key
omarchy security ssh agent             # Make the TPM agent the SSH agent (TPM computers), replacing gcr
omarchy security ssh key               # This computer's TPM-bound SSH public key, created on first use; none without a TPM
omarchy security ssh publish           # Add that key to the user's GitHub account
omarchy security ssh revoke            # Open GitHub's key page to delete this or a lost machine's key
omarchy security ssh sync [GITHUB-USER] # Authorize a GitHub account's keys to log in here, dropping ones removed there
omarchy security sudoless docker
omarchy security passwordless sudo    # On, or off when it is already on
omarchy security passwordless login   # The same, for the disk password at boot and waking from sleep
omarchy security password              # Change the login password, and the system disk's with it
omarchy security secure boot           # Guide through enabling, checking, or disabling UEFI Secure Boot
omarchy drive password                 # Change another encrypted drive's password
```

`fingerprint`, `fido2`, `sshd`, `sudoless docker`, `passwordless sudo`, and `passwordless login` take `--disable` to turn them off and `--active` to check them (exit 0 when on).

`ssh agent --active` checks the TPM agent. Use `ssh agent --gcr` to check the older gcr agent and `ssh agent --disable-gcr` (or its legacy alias `--disable`) to disable it. `ssh sync --active` checks whether any GitHub accounts are managed.

These are interactive: run them in a terminal the user can see.

## Updates, Snapshots, and Recovery

Always update with `omarchy update`, never `pacman -Syu` or `yay -Syu`: Omarchy's update takes a snapshot first and runs its migrations and config updates with the new packages, and Omarchy blocks a direct system upgrade.

```bash
omarchy update                        # Snapshot, packages, migrations, config updates
omarchy snapshot create               # Or: omarchy snapshot restore
omarchy channel set <stable|rc|edge>  # Which Omarchy release stream to follow
omarchy kernel [list|set <kernel>]    # Kernel Limine boots by default
omarchy update firmware
omarchy setup factory reset           # Back to a fresh install (destructive; confirm with the user first)
```

## AI Agents and Dictation

- `omarchy default agent <name>` picks the coding agent that `omarchy agent` and the bar's agents panel use. Personal rules for every agent go in `~/.agents/AGENTS.md` (`omarchy agent instructions --edit`).
- `omarchy agent desktop <agent> [--account <id>]` opens an agent's desktop app. Claude and ChatGPT can have a window open per account, without changing the active one.
- `omarchy agent account list|add|use` manages Claude, Codex and Grok subscription accounts; `omarchy models use best <text|image|video|music>` runs the recommended open model of that kind on this machine.
- `omarchy agent resume set [--agent <name>] [--gui|--cli] [--local-model <recipe>|--provider <id>] [--profile <hermes-profile>] [--model <hermes-model>] [--session <id>|--continue] [--dir <path>] [--prompt <text>|--prompt-file <path>] [--app-id=<id>] [--every-login]` arms a resume that reopens the coding agent on the next login and disarms itself automatically, or on every login with `--every-login` until `off` (`status` inspects it, `off` cancels it). Pass `--session <id>` when you know your current CLI session/conversation ID, `--continue` to rejoin the latest CLI session in `--dir` (supported for `agy`, `claude`, `codex`, `hermes`, `pi`, `opencode`, and `kilo`), or omit both with a concrete handoff `--prompt` to follow the agent's GUI/CLI launch preference. Use `--gui` to request the desktop app. Resumes fall back to a terminal when the agent has no desktop app or the app cannot take a prompt. Claude, Codex and OpenCode can receive the folder with a prompt. Use `--cli` when the exact working directory matters. If the agent needs another reboot, arm it again.
  For Hermes, `--profile` selects the profile now. A profile or model override requires a terminal and cannot be combined with `--gui`. At login, `--continue` (or `--session latest`) looks for the latest CLI conversation in that profile and folder, defaulting to the directory where you armed the resume. A named session keeps its own folder unless you pass `--dir`. Use `--model` and `--provider` for new chats only; resumed chats keep their original settings. On encrypted disks, unattended reboots also need Passwordless Login (`omarchy-security-passwordless-login --active` checks it; never enable it without the user's go-ahead).
- Dictation is Alt+Space, or hold Right Alt to talk; `omarchy default dictation <superwhisper|dictate>` picks the backend. `dictate` is Omarchy Dictation, which runs entirely on this computer and types when you stop; `omarchy dictation live [on|off]` toggles typing as you speak, and `~/.config/omarchy-dictation/words` lists names and terms it should get right, one to a line (`omarchy dictation words` opens it). It also gets the names in the focused window right, read from a picture of it on this computer. Superwhisper installs a `superwhisper` skill of its own for its settings.
