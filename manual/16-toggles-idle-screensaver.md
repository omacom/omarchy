# Toggles, Idle & the Screensaver

A lot of what you change day to day isn't really a setting. It's a mode you flip on for an hour and off again: night light while you're working late, do not disturb while you're presenting, stay awake while you're watching something. Omarchy calls those toggles, and they all work the same way: a hotkey, a menu entry, and a command, all hitting the same switch.

This chapter also covers what happens when you step away: the screensaver, the idle lock, and the lock screen.

### The toggle menu

`Super + Ctrl + O` opens _Trigger > Toggle_ directly, or you can walk there from the Omarchy menu (`Super + Space`). Switches for how the desktop looks sit next to it, under _Appearance_.

From the terminal, the same switches are `omarchy toggle <thing>`. Run `omarchy toggle` on its own to see the whole group.

| Toggle | Hotkey | Command |
| ------ | ------ | ------- |
| Night light | — | `omarchy toggle nightlight` |
| Silence notifications | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Stay awake (no idle lock) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Crash capture | — | `omarchy toggle crash-capture` |
| Memory watchdog | — | `omarchy toggle memory-watch` |
| Screensaver | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) theme sync | — | `omarchy toggle theme sync` |
| Top bar | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen desktop (no bar, no gaps) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, blur and shadows | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

The touchpad, touchscreen, and hybrid GPU switches live under _Trigger > Hardware_ (`Super + Ctrl + H`) rather than under Toggle, since they only show up when you actually have that hardware. A touchpad or touchscreen you turn off stays off after a restart.

_Appearance_ holds the top bar (under _Menu Bar_) and animations, plus a few things that aren't `omarchy toggle` commands but behave the same: battery percentage in the top bar, the default workspace layout, and under _Windows_, window gaps (`Super + Shift + Backspace`) and the 1-window square aspect (`Super + Ctrl + Backspace`).

When the desktop has no GPU to draw with and has to draw on the CPU instead, as on Macs whose GPU isn't supported yet, in most virtual machines, or when a graphics driver fails to load, Omarchy turns off animations, blur and shadows for that session and tells you so once with a notification. _Appearance > Animations On_ brings them back, and Omarchy remembers that for later sessions too.

To check a toggle from a script, use `omarchy toggle enabled`, which answers with its exit code:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Most toggles are a flag file under `~/.local/state/omarchy/toggles/`. The flags are named for the off state (`screensaver-off`, `suspend-off`, `bar-off`), so their presence means the feature is disabled.

### Indicators in the top bar

When a mode is on, you get a small glyph in the middle of the top bar next to the clock. Click it to turn the mode back off. See [indicators](09-the-top-bar.md#indicators) for what each one means and how to keep them always visible.

### Night light

Night light warms the screen to 4000K, and toggling it again puts it back to 6500K. Flip it from the toggle menu (`Super + Ctrl + O`) or with `omarchy toggle nightlight`. It's driven by a program called hyprsunset, which the toggle starts for you if it isn't already running.

By default, the screen stays untouched until you ask for warmth. If you'd rather have it switch by the clock, open _Setup > Config > Hyprsunset_ and replace the profile with a time profile:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Then start hyprsunset at login by adding `o.launch_on_start("hyprsunset")` to `~/.config/hypr/autostart.lua`. The 4000K/6500K pair used by the toggle is fixed, so _Setup > Config > Hyprsunset_ is also where you go if you want a different temperature.

### Do not disturb

`Super + Ctrl + Alt + ,` silences notifications, and the crossed-out bell indicator sits in the top bar while it's on. Nothing is lost: silenced notifications are held back, and `Super + Shift + Alt + ,` puts the last few back on screen. See [silencing notifications](12-notices.md#silencing-notifications) for what still gets through.

### Memory watchdog

When memory runs out, systemd-oomd kills an app to save the session. It picks only among the apps you launched, never the compositor or the desktop itself, and always takes the whole app: a terminal goes with every shell and build running in it. It does that once RAM and swap are both more than 90% full, or once your apps have spent 60% of their time waiting on memory for 10 seconds, and nothing on the desktop says it is coming.

The memory watchdog says so. It is off by default; turn it on under _Trigger > Toggle > Memory Watch On_ (or with `omarchy toggle memory-watch`, which also takes `on` or `off`). Once any of these holds, you get a critical notification naming the largest process, while there is still time to close something:

- Swap is half full while RAM is 80% full.
- RAM is 90% full and your apps are stalling on it.
- Your apps are stalling on memory a quarter of the time, however full RAM is (oomd's stall line has no RAM condition either).

It waits for two readings in a row, two seconds apart, so a passing spike says nothing, and it says it at most once every five minutes. If oomd does kill an app, another notification names it and says why.

If memory keeps climbing, to swap 75% full while RAM is 85% full, RAM 97% full with apps stalling on it, or apps stalling on memory 40% of the time for six seconds however full RAM is, the watchdog pauses the largest runaway itself, short of oomd's lines, and tells you which. If the watchdog is stopped or restarted at the very moment it pauses something, it says nothing; turning it off resumes what it paused, and after a restart `omarchy memory resume` brings it back.

It only pauses something using at least 1 GiB. Largest is by resident memory plus swap, which is approximate: memory several processes share counts once for each of them. A pause stops the runaway taking more, but frees nothing; that memory comes back only once the paused program is closed. Swap alone never sets it off: oomd's own swap line needs RAM past 90% too, and swap stays in use long after RAM frees up, so it says little about now.

Paused processes are stopped, not killed, and nothing is lost: `omarchy memory resume` brings them all back, and `omarchy memory resume <name>` just the ones matching a name. It pauses one thing at a time, and nothing else while that one is still paused.

- It never pauses the compositor, the shell, audio, D-Bus or terminals.
- It never pauses games it can recognise either, nor anything they started: games run through Steam, gamescope, Wine or Proton, and whatever Lutris, Heroic or RetroArch launches. A game started any other way is not recognised; name it in `OMARCHY_MEMORY_PROTECT` (below) to keep it running.
- It also never pauses a job running in the foreground of a terminal, such as a build you started there and are watching, because the shell would take the terminal back and leave the job in the background; if that build is the runaway, only oomd's own lines stand in its way.

The watchdog can still pause something the compositor, the shell or a terminal started, such as a runaway the compositor launched directly, which oomd would never pick.

A job you stopped yourself in a terminal with `Ctrl + Z` is not the watchdog's: type `fg` in that terminal to bring it back. Nor is any process you stopped yourself some other way: the brake leaves it out of what it pauses, so `omarchy memory resume` never starts it again. Resuming does not free anything, so the brake leaves whatever you resumed alone for five minutes, time to save your work and close it; if memory is still past its lines, it may pause something else meanwhile, and the resumed program again once the five minutes are up.

`omarchy memory top` shows what is using memory, by process group, with the systemd unit each one runs in. The thresholds are environment variables (`OMARCHY_MEMORY_WARN_*`, `OMARCHY_MEMORY_BRAKE_*` and `OMARCHY_MEMORY_RESUME_HOLDOFF`, listed at the top of `omarchy-memory-watch`); set them with `systemctl --user edit omarchy-memory-watch`. The same drop-in takes `OMARCHY_MEMORY_PROTECT`, a regular expression on process names the brake must never pause, on top of its own list. A process name is at most 15 characters, as `omarchy memory top` shows it, and protecting a process does not protect what it starts. For example:

```ini
[Service]
Environment="OMARCHY_MEMORY_PROTECT=^(blender|obs|MyGame-Linux)$"
```

An invalid expression is ignored, with a line in the log saying so, and the brake keeps its own list. The toggle copies the watchdog's unit into `~/.config/systemd/user` when it turns it on, so after an Omarchy update changes that unit, turn the watchdog off and on again to pick it up. Its log is `~/.local/state/omarchy/memory-watch/watch.log`.

### Idle

When you stop using the machine, the screensaver starts after two and a half minutes and the screen locks after five. The timings are a top-level `idle` block in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Both numbers are seconds counted from the moment you went idle, not from each other. So with the defaults, the lock screen takes over at five minutes, whether or not the screensaver ran. Save the file and the shell picks up the new timings right away.

If you dismiss the screensaver before the lock deadline, that counts as activity and the pending lock is cancelled. You don't get locked out for glancing at your machine.

To stop locking on idle entirely, `Super + Ctrl + I` (or `omarchy toggle idle`) flips stay awake on, and the coffee cup indicator appears in the top bar. That's the one to hit before a long presentation or a build you want to watch. Hit it again to go back to normal. `omarchy toggle idle status` prints the current state as JSON if you need it from a script.

This is about locking and the screensaver, not power. Suspend and hibernation have their own setup in [system sleep](37-system-sleep.md).

### The screensaver

Omarchy's screensaver is ASCII art running through random text effects, one instance per monitor. Any key, click, scroll or mouse movement closes it.

You can start it on demand from _System > Screensaver_ (`Super + Esc` opens the System menu), which forces it up even if you've turned the idle screensaver off. It has no hotkey of its own by default.

`omarchy toggle screensaver` is what turns the idle one off, if you'd rather go straight from working to locked.

The logo it draws is yours to change, under _Appearance > Branding > Screensaver_. Upload a png or svg and Omarchy converts it to ASCII. See [branding](42-branding.md).

### The lock screen

`Super + Ctrl + L` locks the machine. That runs the lock screen from the Omarchy shell, blanks the display, resets your keyboard layout to the first one so you're not typing your password in the wrong alphabet, and, if you have it running, locks 1Password on the way out.

The lock screen takes a password, and it'll take a fingerprint too once you've set one up. That, and the other ways to authenticate, are covered in [hardware authentication](38-hardware-authentication.md).
