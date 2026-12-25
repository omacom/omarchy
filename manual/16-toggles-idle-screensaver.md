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
| Screensaver | — | `omarchy toggle screensaver` |
| Reopen windows after logout or reboot (off by default) | — | `omarchy toggle reopen-windows` |
| [Herdr](https://herdr.dev) theme sync | — | `omarchy toggle theme sync` |
| Top bar | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen desktop (no bar, no gaps) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, blur and shadows | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

The touchpad, touchscreen, and hybrid GPU switches live under _Trigger > Hardware_ (`Super + Ctrl + H`) rather than under Toggle, since they only show up when you actually have that hardware. A touchpad or touchscreen you turn off stays off after a restart.

### Reopen windows

Omarchy can reopen your windows at the next login, the way macOS does. It's off until you ask for it, in one of two ways:

- _System > Reboot & Reopen Windows_ in the Omarchy menu reboots once and brings everything back
- `omarchy toggle reopen-windows` (or _Trigger > Toggle_) turns it on for every logout, reboot, and shutdown from the Omarchy menu

Omarchy notes which apps are open and on which workspace, then opens them again on the same workspaces and brings each monitor back to the workspace it was showing. Terminals reopen in the folder their shell was in. A Claude Code or Grok session running in a terminal, or in a [Herdr](https://herdr.dev) Desktop pane, picks up where it left off, and the shell stays open when you quit the agent. Apps bring back their own content the way they always do, so a browser restores its tabs only if its own "continue where you left off" setting is on.

Firefox reopens all its windows only when it quits as a whole, so turn off `browser.warnOnQuitShortcut` in `about:config` and Omarchy quits it with Ctrl+Q before closing windows. With that setting on, Firefox may come back with one window.

It only reopens apps. Anything unsaved in an app that doesn't restore itself is gone, and any other command that was running in a terminal does not run again.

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

That one is called Terminal Effects, and it's the default, but it isn't the only one. Pick _Medusa_ under _Appearance > Screensaver_ for translucent jellyfish swimming toward the light, in your theme's colors. Picking one shows it straight away.

_Install_ below the list adds one from a git repository (`omarchy screensaver install <url>`), and _Update_ and _Remove_ show up once you have some of your own. Or have your agent make one from scratch: ask for flying toasters, a starfield, or whatever you remember fondly, and the omarchy-make-screensaver skill takes it from there. A screensaver someone else made is code running on your machine, like a [plugin](46-shell-plugins.md), so install from people you trust. On a machine with no GPU to draw with, like most virtual machines, Omarchy shows Terminal Effects whatever you picked.

### The lock screen

`Super + Ctrl + L` locks the machine. That runs the lock screen from the Omarchy shell, blanks the display, resets your keyboard layout to the first one so you're not typing your password in the wrong alphabet, and, if you have it running, locks 1Password on the way out.

The lock screen takes a password, and it'll take a fingerprint too once you've set one up. That, and the other ways to authenticate, are covered in [hardware authentication](38-hardware-authentication.md).
