# Monitors

Almost everything about your screens is set in one place: the display panel in the top bar, which you open by clicking the display icon or pressing `Super + Ctrl + D`. It sets each monitor's scale, brightness, resolution, refresh rate, rotation, and position, plus the text size for the whole desktop. This chapter covers the panel, the hotkeys that go with it, and the config file for the few things the panel doesn't reach.

![The display panel with a text size slider, scale buttons from 1x to 4x, and a layout of two monitors](images/monitors-display-panel.webp)

### Scaling

Scale is how big everything is drawn. Omarchy lets Hyprland pick a scale for each monitor, so a lower-density display isn't forced to 2x. If the pick isn't to your taste, say on a 27" or 32" 4K, change it:

- Pick a scale in the display panel (`Super + Ctrl + D`), or
- Step through the major ones (1x, 1.25x, 1.5x, 2x, 3x, 4x) with `Super + /` to go higher and `Super + Alt + /` to go lower.

Either way, the change applies only to the monitor you're focused on, so a laptop screen and an external display can each have their own scale.

Your choices in the panel are saved per physical monitor in `~/.local/state/omarchy/monitors/settings`, so they persist past a reboot and follow the monitor to whichever port or dock it's plugged into next.

#### When some apps come out oversized

GTK and X11 apps are the exception to per-monitor scaling. They share one scale for all screens, set by an environment variable called `GDK_SCALE`, and they start out drawn for a 2x display until you choose a scale in the display panel. So on a 1080p or 1440p display they can come out oversized.

The fix is to pick 1x for that monitor in the panel, then quit and reopen the oversized apps, since the change only reaches applications started after it. (You can close all windows at once with `Ctrl + Alt + Del`!)

Once you've chosen a scale, `GDK_SCALE` follows the monitor with the lowest scale, so with two different screens, these apps come out a little small on the denser one rather than oversized on the other.

### Making text bigger or smaller

Monitor scaling changes the size of everything. If all you want is bigger or smaller _text_, use the text size slider in the display panel, or the command behind it:

```
omarchy display text size 14
```

That takes a pixel size between 9 and 20, and moves the Omarchy shell, GTK applications, and your terminal together, so the whole desktop stays in proportion. Run it without an argument to see where you're at, and `omarchy display text size reset` to go back to the default. Foot is the one straggler: it has no way to reload its config, so running terminals keep their old size until you open a new one.

### Recovering a monitor that loses power

Most monitors drop their hotplug signal when they lose power, and Hyprland removes the output by itself. Some monitors keep the signal high, so Hyprland keeps treating the dark screen as an active display and windows disappear onto it.

If your monitor supports DDC/CI power reporting, Omarchy can poll its power state, move windows back to another active display when it goes dark, and restore the saved layout when it returns. This is opt-in because it has to poll DDC/CI; enable it with:

```
omarchy toggle monitor-power-guard on
```

Turn it off with `omarchy toggle monitor-power-guard off`. The guard only runs while an external display is active and the session is awake. It polls every 5 seconds by default; to check more often, set `MONITOR_POWER_GUARD_INTERVAL=2` in a systemd drop-in for the user service. A failed DDC read is inconclusive unless DDC has worked before and the monitor stays unreachable for a sustained window (20 seconds by default, adjustable with `MONITOR_POWER_GUARD_UNREACHABLE_WINDOW`); those failures are treated as a power loss. Timeout fallback also waits through a resume grace period so a waking monitor is not disabled while its DDC bus is still coming up. If DDC/CI has never worked for a display, the guard leaves it alone and notifies you once instead of guessing.

The guard uses the monitor's EDID and Hyprland description to recognize it after an outage. An unreadable EDID or a changed description does not let a replacement monitor inherit the old display's layout or DDC history. A replacement display on the same port is released with the safe layout, even if it has no DDC/CI support.

The guard never disables the last active display. If no other display is active, for example in external-only mode with the laptop panel disabled, it leaves the monitor alone rather than guessing at a fallback. Turning the guard off restores any display it disabled; if an enabled display cannot be restored yet, the saved state and opt-in flag stay in place so you can retry. A monitor that is simply absent is released.

This doesn't help a monitor that drops its hotplug signal, because Hyprland already handles that case.

### Controlling brightness

Monitor brightness is controlled by the dedicated function keys for brightness up/down. Hold `Shift` while pressing them to go to maximum or minimum brightness. The keys control the display you're focused on, so external monitors are adjusted the same way as the laptop screen, either through a kernel backlight the monitor exposes or over DDC/CI (the standard for controlling a monitor over its cable).

### Extending and mirroring laptop displays

When you connect an external screen to your laptop, the display is automatically extended. You can change that to mirroring instead with _Extend_ | _Mirror_ in the display panel, _Trigger > Hardware_ in the Omarchy menu, or `Super + Ctrl + Alt + Delete`. This is especially helpful if that external screen is a projector, and you want to show something while working.

When you're extending, closing the lid on the laptop automatically turns off the internal screen, and opening the lid turns it back on. You can also control this manually using _Trigger > Hardware_ in the Omarchy menu or `Super + Ctrl + Delete`.

What closing the lid does depends on power and screens:

| Situation | Closing the lid |
| --- | --- |
| Plugged in, external screen attached | The laptop stays awake, even if the external screen briefly disconnects |
| Plugged in, no external screen | The laptop locks, but doesn't sleep |
| On battery | The laptop suspends as usual |

### Arranging multiple screens

The display panel draws your screens where they sit: drag one against the side of another to move it there, and the arrangement is saved with each monitor's other settings.

For anything the panel doesn't cover, add `hl.monitor` entries to `~/.config/hypr/monitors.lua`. The file ships with commented examples for keeping a monitor off, modes the panel doesn't offer, 10-bit color, and variable refresh rate, and [the Hyprland monitor documentation](https://wiki.hypr.land/Configuring/Basics/Monitors/) has the rest. You can also check out [Hyprmon](https://github.com/erans/hyprmon/), if you'd like a TUI to help you with the positioning of multiple screens.

Omarchy never edits `monitors.lua`, and choices made in the panel take precedence over any rule for the same monitor in it. If you'd rather set your monitors entirely in that file, add `omarchy_monitor_panel_settings = false` to it, and the panel's changes will last only until Hyprland reloads.

### Moving between screens

The arrow keys work across monitors that share an edge in your layout. Screens that only touch at a corner, or that have a gap between them, aren't neighbors, so use `Ctrl + Alt + Tab` to get between them.

| Hotkey | Across monitors |
| --- | --- |
| `Super + Arrow` | Moves focus to the monitor on that side once there's no window left in that direction |
| `Super + Shift + Arrow` | Swaps with a window on the monitor on that side |
| `Super + Alt + Arrow` | Moves the window into a group on the monitor on that side |
| `Super + Shift + Ctrl + Arrow` | Moves the window to the monitor on that side, onto the workspace it's showing |
| `Super + Shift + Alt + Arrow` | Moves the workspace to the monitor on that side, keeping its number if it's free |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Moves focus to the next or previous monitor, whatever the layout |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Stay on the monitor you're on |

### Workspaces on each monitor

Every monitor has workspaces 1 through 10 of its own, so `Super + 1` always means the first workspace of the monitor you're on.

You only need the rest of this if you write Hyprland [workspace rules](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) or window rules for a specific monitor. Behind the scenes, Hyprland still numbers workspaces across all monitors: your laptop screen (or first monitor) gets 1–10, the next monitor 11–20, and so on, and each monitor keeps its block every time you plug it in. Use those numbers in your rules, so workspace 12 is the second workspace of your second monitor. `~/.local/state/omarchy/monitors/workspaces` lists which block each monitor has.

### Apple displays

If you're using an Apple display, the regular keyboard brightness keys also work automatically when you're focused on it. This is done through the kernel backlight when the display exposes one, and through the `asdcontrol` command otherwise.

On Intel machines, connect to Apple displays using a regular Thunderbolt cable. On other machines without Thunderbolt, you'll typically have to use a [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) to make it work. That cable is also what gets the speakers and webcam of a Studio Display working reliably.

If you're using an Apple 6K XDR display, you may see a phantom screen in your `hyprctl monitors` listing. You can turn this off with something like `hl.monitor({ output = "DP-2", disabled = true })` in `~/.config/hypr/monitors.lua`.

### Which monitor to buy

Omarchy is at its best on a 2x-capable retina-class display. This is what you need to get those nice, crisp programmer fonts, and it's what almost all new premium laptops with high-resolution screens are optimized for. On the desktop, that means a 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) or a 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
