# Welcome

Welcome is the `omarchy.welcome` plugin of the Quickshell desktop: a focused, animated onboarding tour for first login that can be reopened any time from _Setup > Welcome_ or `omarchy launch welcome`. It is loaded when summoned and unloaded when closed, so an idle shell pays nothing for it.

```bash
omarchy launch welcome          # open the welcome tour
omarchy launch welcome --wait   # return once Welcome is closed
```

`bin/omarchy-launch-welcome` wraps `omarchy-shell shell summon omarchy.welcome` and rejects unknown arguments.

With `--wait` it returns once Welcome has been closed. The payload names a runtime directory under `$XDG_RUNTIME_DIR` for the reply, and Welcome writes marker files there for each screen seen (`seen-keys`, `seen-theme`, `seen-agent` when Ready was shown with Agents available), `replaced` when a second summon superseded the request, and `closed` last; the launcher prints every marker except `closed`, one per line. The directory also identifies the request: Welcome answers only if that request reached the screen, and reports through `omarchy-shell shell call omarchy.welcome state <directory>` whether it still owns the screen (`opening`, `shown`, or `other`). Requests carry an `expires` deadline so one queued while the plugin loads is dropped rather than shown after its caller gave up.

To check navigation separately from the launcher's request state, `omarchy-shell shell call omarchy.welcome currentStep '{}'` reports `splash`, the visible step ID (for example, `keys`), or `ready` on the summary.

## Tour steps in order

Welcome opens on Splash (introducing `Super` as the Windows or Command key) and walks up to five steps before Ready, omitting any step with nothing to offer on this machine:

1. **Four shortcuts to start** (`info`) — previews `Super + Space` (Omarchy menu), `Super + Return` (Terminal), `Super + W` (Close window), and `Super + K` (All hotkeys) in `scenes/KeysScene.qml`.
2. **Workspace Layout** (`choice`) — reads the direct rows of _Appearance > Workspace Layout_ (`Tiling`, `Floating`, `Scrolling`) from `default/omarchy/omarchy-menu.jsonc` and the user's menu extension. Marks `Tiling` as `Default` (and another saved layout as `Current`), draws miniature layout pictograms, and previews the four windows rearranging in `scenes/LayoutScene.qml`.
3. **Theme** (`theme`) — lists available themes via `shell/plugins/welcome/themes.sh` and renders a live 6-column swatch grid. For each folder from `omarchy-theme-list --folders`, Welcome checks the user directory first, then the bundled directory. In each directory, `theme.toml` takes precedence over `colors.toml`. If a Git-installed theme links `theme.toml` to a regular file, staging drops the link and unpacks the bundled `theme.toml` last when present. Welcome reads the selected light or dark palette from `theme.toml` with `omarchy-theme-unpack --colors`. Selections apply immediately through serialized, debounced `setsid --fork --wait omarchy-theme-set` calls so the entire desktop restyles live and an in-flight switch survives closing Welcome (any queued switch hands off detached on close); selecting the active theme leaves the wallpaper alone and a failed switch restores the confirmed selection. Once changed, a quiet `Back to <initial>` link returns to the starting theme. Omitted when fewer than two themes have readable palettes.
4. **Dictation** (`choice`) — reads the direct rows of _Setup > Dictation > Engine_, distinguishing cloud and on-device options in both icon and subtitle, previewed in `scenes/DictationScene.qml`. When **Superwhisper** is selected, a compact processing bar offers **Cloud** (`--dictation-mode cloud`) and **On-device** (`--dictation-mode offline`, letting Superwhisper auto-select `offline_lite` on machines with under 12 GB RAM and using `models prepare` to queue missing models). `WelcomeData.qml` reads Superwhisper's active mode via `superwhisper models show` so unchanged selections stay no-ops and mode-only switches skip reinstalling. If the probe fails, Welcome leaves the current mode alone until the user explicitly chooses one. Selecting On-device again can finish an interrupted model download. Setup checks both the active mode’s missing list and the readiness of its selected models before reporting success. If a switch from Cloud to On-device is interrupted or fails, Welcome restores Cloud. Retrying an existing on-device mode never enables Cloud.
5. **Tailscale** (`toggle`) — reads _Install > Service > Tailscale_ and is omitted once Tailscale is installed (`disabled:` guard true). Explains what Tailscale does in plain language alongside `scenes/TailscaleScene.qml` showing devices on a private network. The installer enables Taildrop for file transfers. SSH requires separate setup.

`shell/plugins/welcome/WelcomeModel.js` is the pure logic (loaded by Node in `test/shell.d/welcome-test.sh`). `WelcomeData.qml` evaluates one compact bash guard batch covering only the layout, dictation, and Tailscale rows and their ancestor submenus, plus `themes.sh`, `~/.local/state/omarchy/current/theme.name` (`watchChanges: true`), the default agent file, and `superwhisper models show`. Unanswered `when:` or `disabled:` guards on a partial batch hide the affected row rather than guessing; an unanswered `checked:` stays unknown. If no offered option on a choice step matches the machine's saved setting, the step starts unstaged with a quiet _Keep current setting_ action so pressing Enter changes nothing.

## Controls and scenes

- **Splash** brings in the Omarchy wordmark (`Wordmark.qml` from `logo.svg`) over a living grid-snapped pixel field (`PixelField.qml`), presents **Get started** and **Skip**, and carries the `Super` key legend at the bottom.
- **Navigation** supports arrow keys and `h`/`j`/`k`/`l`, `Tab`/`Shift+Tab` focus cycling, `Backspace`/`PageUp` back, and `Enter` to continue (`Space` toggles on toggle steps and does not advance on choice/info/theme steps). On the footer, Left and Right move between buttons. Up returns to the choices or staged rows.
- **Discard guard:** With nothing staged, `Esc` or _Skip tour_ closes immediately. With staged changes, the first `Esc` or _Skip tour_ arms confirmation (`Esc again discards your choices` / _Discard & close_); a second press closes, and holding the key does not count as a second press. Any other key, pick, or step change disarms it. Theme switches apply live and are never reverted by `Esc`.
- Scenes build on `scenes/Desk.qml`, `scenes/Win.qml`, `scenes/Tile.qml`, `scenes/Way.qml`, and `scenes/Keycap.qml`. They never mirror for RTL languages, pass every animation duration through `Style.duration()`, and rest on an informative finished frame under reduced motion.

## Ready, apply, and handoff

Other than live theme previews, nothing changes until **Ready** confirms. When no default agent is set and `omarchy.agents` has a live IPC handler (sampled once as Welcome leaves Splash), Ready surfaces an informational **Set up your agent** card and offers **Apply & set up agent** beside **Apply & finish**. With nothing staged the buttons read **Set up your agent** and **Start using Omarchy**. Only the footer buttons confirm. Click a summary row or reach it with `Tab` and press `Enter` to edit that choice.

Confirming runs one command:

```bash
omarchy-welcome-apply --layout scrolling --dictation superwhisper --dictation-mode offline --tailscale --agent
```

`omarchy-welcome-apply` switches workspace layout immediately. When installs are staged, they run sequentially in one floating presentation terminal via `omarchy-launch-floating-terminal-with-presentation` (dictation first, then Tailscale). Only installs and model downloads wait for internet access. If NetworkManager cannot confirm connectivity over HTTP, Welcome checks `https://ping.omacom.io/nm-check.txt` with a five-second timeout. Only a successful `204` response passes this check. Sign-in pages and redirects leave the prompt open. Press `Enter` to try the install if the network blocks both checks, or `Ctrl+C` to skip the remaining installs. A local mode switch can run offline. Pressing `Ctrl+C` during an install skips that step cleanly without failing completed steps or dropping the post-close Agents handoff. When `--agent` is combined with installs, the presentation launcher's `--after` hook waits via `waitpid` until the user acknowledges the Done prompt and the terminal closes before opening `omarchy.agents`; closing the terminal early or cancelling before acknowledgement leaves Agents closed.

## First run

`install/user/first-run/welcome-tour.sh` runs `omarchy-launch-welcome --first-run` once from `omarchy-provision-first-run`. If another launch replaces Welcome, first login waits for the overlay to close and collects the screens seen across all openings. Each ordinary `--wait` still reports only its own opening. Only the current request can cancel the overlay. Closing Welcome marks `welcome-tour` done and maps reply markers to fallback-toast done markers:

- `seen-keys` → `welcome-keybindings` (suppresses the keybindings toast in `welcome.sh`)
- `seen-theme` → `welcome-theme` (suppresses the theme toast in `welcome.sh`)
- `seen-agent` → `agent-setup-invitation` (suppresses the agent toast in `wifi.sh`)

Skipping on Splash leaves all fallback toasts eligible. The theme tip appears above the keybindings tip. On machines with enough memory (`omarchy-voice available`), the invitation to take the voice-guided tour with Omi appears at the bottom of the stack. Viewing Keys and Theme leaves that invitation available. When a disk recovery key needs saving, `wifi.sh` sends its reminder last so it stays on top.

Images that must suppress first-run Welcome (kiosks, acceptance VM runs) create `~/.local/state/omarchy/done/welcome-tour`; `test/acceptance` also hides any already-open `omarchy.welcome` overlay until first run completes.
