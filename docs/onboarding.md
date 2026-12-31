# Onboarding

Onboarding is the first thing a new user sees: a welcome page (get online, update, find the shortcuts, pick an agent), an optional hands-on tour of the keys, and a card to share at the end. It is the `omarchy.onboarding` overlay plugin in `shell/plugins/onboarding/`, driven by `omarchy-onboarding`. Nothing in it is staged: the drills open real apps and react to what the user really does.

## When it starts

- **First login:** `omarchy-provision-first-run` runs `omarchy-onboarding login`. If it opens, the theme, keybindings, Wi-Fi and agent notifications are not sent, because the welcome page covers them. If it can't open, they are sent as before. The disk recovery key and fingerprint notifications are sent either way.
- **Later logins:** `omarchy-provision-first-run` runs at these too, and once first run is done it runs `omarchy-onboarding login` only when a state file exists, which resumes an unfinished run and does nothing for a finished or dismissed one. Someone who had Omarchy before onboarding shipped has no state file, so an update never springs it on them.
- **Shell restarts:** `omarchy-restart-shell` does the same, so a run survives the restart at the end of the update that the welcome page offers.
- **On demand:** `omarchy onboarding`, or Learn > Onboarding in the menu. A finished run starts over from the welcome page.

`omarchy-onboarding login --decide` prints what login would do without doing it.

## State

The run is saved after every change in `~/.local/state/omarchy/onboarding.json` (`status`, the current step, and each step's outcome), with a log beside it. Finishing also sets the `onboarding` marker in `~/.local/state/omarchy/done/`. An unreadable state file is moved aside and the run starts fresh.

## Layout

- `Onboarding.qml` does the wiring: it loads the state, listens to Hyprland, runs probes and actions, and owns the two windows (centered and corner card).
- `lib/` holds the logic in plain JS that Node can load without a shell: `Engine.js` is the state machine, `Drills.js` the trackers that tick sub-tasks, `Ui.js` the view helpers, `Copy.js` the text. Put logic there, not in QML.
- `steps.json` lists the steps, their sub-tasks, key names and required commands. Its text comes from `Copy.js`, through the `onboarding.*` keys in `default/i18n/en/shell.json`.
- `ui/` holds the views. Text goes through `ui/Words.qml` at one of its levels, never at a size of its own.
- `omi/` is a copy of the Omi mascot from [Meet Omi](https://github.com/tahayvr/meet-omi); `omi/SOURCE` names the commit. Fix it there, not here.
- The `*.sh` scripts are the probes and helpers the overlay runs.

## Contracts worth knowing

- The keys mean the same on every card: Enter presses the highlighted button, Esc leaves what's on screen (from a lesson it asks first, and Esc again quits), and the arrows are Back and Skip. The lessons take them with Ctrl, as Hyprland binds (`binds.sh`), because the apps have the keyboard. Keep to this when adding a card or a button.
- Binds are matched by description in `hyprctl binds -j`, because a Lua bind doesn't say what it runs. Renaming the "Keybindings" bind breaks the shortcuts step.
- Super + K and the menu both open the `omarchy-menu` layer. `binds.sh` adds a second, non-consuming bind on the Keybindings keys while onboarding is open, to tell the two apart, and removes only its own binds afterwards.
- `togglesplit` and workspace layout changes send no Hyprland event, so the drills that need them poll, and only while they are showing.
- The clipboard sample's window class must stay under `org.omarchy.`, or Omarchy doesn't tag it as a terminal and Super + C and Super + V don't work in it.
- Onboarding closes only the windows its drills asked for, by address, and leaves a terminal that is running something.
- `facts.sh` recognises the running update by the command line of its terminal. Changing how `omarchy-launch-floating-terminal-with-presentation` starts a command means changing the pattern there.

## Testing

`bash test/shell.d/onboarding-test.sh` covers the logic, and replays recorded walkthroughs from `test/shell.d/fixtures/onboarding/`. `bash test/shell.d/onboarding-open-test.sh` opens it in a scratch shell.

To try it by hand without touching your own state or running an update, use a throwaway state file, which also makes it a dry run:

```bash
omarchy onboarding --state /tmp/onboarding.json
```

`--facts` pins what the welcome page detects, for example `--facts '{"online":false}'`. The panels it opens are real even in a dry run.
