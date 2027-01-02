# The Top Bar

The strip along the top of your screen is the top bar. It shows your workspaces, the clock, and the state of sound, network, battery and the rest, and every icon on it opens a panel where you change those things. It's the one piece of the desktop that's always on screen, so it's worth knowing what all those little glyphs do.

The top bar is part of the Omarchy shell, the single program that also draws the menu, the notifications, the volume and brightness popups, and the lock screen. That's why it themes perfectly with everything else and why a panel opens instantly instead of starting a new app.

## What's on it by default

The top bar has three sections:

- **Left:** the Omarchy logo (which opens the Omarchy menu) and the workspace indicators.
- **Center:** the status [indicators](#indicators), the clock, Elsewhen (a world clock), the weather, and an Omarchy update badge.
- **Right:** the system tray (icons from running apps), the keyboard layout, agents, bluetooth, audio, network, display, and power. When several people [share the computer](49-security.md#sharing-a-computer), there is an icon for switching between them at the end.

![The left of the top bar: the Omarchy logo and the workspace numbers](images/top-bar-left.webp)
![The center of the top bar: status indicators, the clock, the world clock, and the weather](images/top-bar-center.webp)

![The right of the top bar: the tray, then agents, bluetooth, audio, display, network, and power](images/top-bar-right.webp)

A few of those only show up when they have something to say:

- The keyboard layout appears only if you've configured more than one layout or input method.
- The update badge appears only when there's an Omarchy update waiting.
- A camera widget appears on the right while your webcam is in use, with gamma, contrast, and saturation for its picture.
- A Shure MV7+ widget appears on the right while that microphone is plugged in.

## Clicking around

Nearly every widget does something on left, right, and middle click, and several respond to scrolling. This is the part people miss: the right and middle buttons are where a lot of the good stuff hides.

| Widget | Left | Right | Middle / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | New terminal | — |
| Workspaces | Focus that workspace on this monitor | — | Scroll: next/previous workspace |
| Clock | Calendar popup | Cycle the label format | Middle: timezone picker |
| World clock | World clock panel | Refresh | Middle: refresh |
| Weather | Forecast popup | Full weather as a notification | Middle: refresh |
| Audio | Audio panel | Mute | Middle: panel · scroll: volume |
| Microphone | Mute the mic | — | Middle: audio panel · scroll: input volume |
| Network | Network panel | — | — |
| Bluetooth | Bluetooth panel | Toggle the radio | — |
| Display | Display panel | — | Scroll: brightness |
| Power | Power panel | Toggle the battery percentage | — |
| Notification history | Read recent notifications | Toggle Do Not Disturb | Scroll through the open panel |
| Media | Play/pause | Cover-art popup | Middle: next · scroll: prev/next |
| Agents | Agents panel | Launch your agent | Middle: refresh usage |
| Tray | Hover to reveal the drawer | Right on the chevron to manage | — |
| Omarchy update | Run the update | — | — |

Not everything in that table is on your top bar out of the box. The media widget (what's playing now, with a scrolling track and artist) and the microphone widget are both built in but off by default. Add them if you want them, as described under [rearranging the bar](#rearranging-the-bar).

To put a notification bell beside the battery, run `omarchy bar put omarchy.notification-history --after omarchy.power`. The bell shows app and browser notifications. Copy and screenshot confirmations still pop up but stay out of the list. The number counts messages that timed out or were silenced by Do Not Disturb or a fullscreen window. Opening the bell marks those notifications as read.

The history groups up to 100 notifications from the past day by app, with the most recently active app first. Each heading shows the app’s icon and message count. If the icon is missing, the app’s initial takes its place. Click the heading to collapse or expand it. With the keyboard, select a heading and press **Enter**, or use **Left** to collapse and **Right** to expand. Browser messages show the site name when available.

Click a message or press **Enter** to open its app or the site shown on a browser notification. This dismisses just that message and closes the bell. If the bell can't find a destination, the message stays in the list. An expired notification may only have the site address or app name, so it may take you to the home page or app instead of a specific conversation.

Use the small arrow beside a long message or press **Right** to expand it and **Left** to collapse it. Click **×** beside a timestamp to dismiss just that entry, or select a message with the arrow keys and press **Delete** or **X**. Click **Clear all** once to clear every app group, including collapsed ones. Live popups stay on screen.

## The panels

Clicking an icon on the top bar opens a panel, which is a proper popup with sliders, lists, and keyboard navigation rather than a tooltip. Each one also has a hotkey, so you never have to aim at a 16-pixel glyph:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display, and Power are also in the Omarchy menu under _Setup > Hardware_, and Wi-Fi under _Setup > Network_, each for as long as its icon is on the bar.

The panels aren't read-outs. They're where you actually do the thing:

- **Audio** has a master volume slider, an output-device picker, and a per-app mixer, so you can turn down that one browser tab without touching everything else.
- **Network** scans for Wi-Fi, shows signal strength, connects, and lets you pick a DNS provider.
- **Bluetooth** lists your devices with connect/disconnect and battery levels. Pairing a new one is covered under [sound and Bluetooth](#sound-and-bluetooth).
- **Power** shows your battery's charge, size, and health, and how much battery the last sleep used. It charts the last 24 hours of battery level and time on power (hover an hour to see what it used) alongside your screen-on time. It also limits charging to spare the battery (with a one-time top-up to 100% for when you travel), and switches power profiles (it remembers a separate choice for battery and AC).
- **Display** shows one display at a time, with its brightness, text size, scale, resolution, and refresh rate. With more than one screen, a map below shows them all at their relative sizes: drag one next to another to arrange them, right-click one to rotate it, or switch the whole setup between Extend and Mirror. See [monitors](34-monitors.md) for more.
- **Clock** opens a month grid with ISO week numbers and month stepping.
- **World clock** keeps a row per city, with its weather and how its day is going. Search finds towns as well as time zones, so Fort Lauderdale is Fort Lauderdale and not New York. If the line at the top names the wrong city, click it and say where you are. Pick somewhere on another time zone and the system clock moves there too, which is handy when you travel. Hover a city and click the person button to say who lives there: plain names, or `@` GitHub handles to bring their faces along.

Every panel takes the keyboard as well as the mouse: the arrows move, `Return` activates, `Tab` steps to the neighbouring panel, and `Esc` closes.

`Super + Ctrl + 1-9` counts panels left to right in the right section, skipping the tray since it has no panel of its own. So the number matches the icon you'd point at.

### Tailscale and Dropbox

Two more widgets appear on the top bar only once you install the matching service from _Install > Service_, and both do more than report status. See [commercial apps & services](22-commercial-apps-services.md) for the services themselves.

The **Tailscale** panel connects and disconnects your tailnet (the private network Tailscale makes of your machines), switches between accounts, and picks an exit node, a machine your internet traffic leaves through (your own machines and Mullvad regions both show up in that list).

It also browses your machines. With one selected, `s` sends files to it over Taildrop, Tailscale's file transfer, which is the fastest way to move a file to your phone or another laptop. `c` copies the machine's IP, `n` its name, and `d` its full DNS name. There's a send button on each machine row too, if you'd rather click. The same thing from the terminal is `omarchy tailscale send <machine> [file...]`. See [networking](36-networking.md) for more.

The **Dropbox** panel handles login, shows how much storage you've used, and lists recently synced files.

Removing either service takes its widget back off the top bar.

## Sound and Bluetooth

Two panels cover everything about what you hear and what hears you: Audio on `Super + Ctrl + A` and Bluetooth on `Super + Ctrl + B`. Both also open from their icons in the top bar.

### Connecting Bluetooth headphones, speakers, mice, and keyboards

1. Put the device in pairing mode. That's usually a long press on its power or Bluetooth button until a light blinks.
2. Open the Bluetooth panel with `Super + Ctrl + B`. It scans as soon as it opens. If Bluetooth is off, turn it on in the panel first.
3. Find the device under _AVAILABLE_ and hit _Pair_.

That's it. The device moves up to _CONNECTED_, and from then on it reconnects by itself when it's switched on nearby. It stays in the panel under _PAIRED_ while it's away, where you can _Connect_ it by hand, _Disconnect_ it, or _Forget_ it to start over.

If sound keeps coming out of the laptop after headphones connect, pick them as the output in the Audio panel.

### Picking where sound comes out and goes in

The Audio panel has three parts:

- _OUTPUT_ has the volume, and every place sound can go: laptop speakers, headphones, a monitor over HDMI, a Bluetooth speaker. Click one to send everything there, including what's already playing. AirPods with noise cancelling also show their battery and three listening modes here: _Noiseless_ blocks out the world, _Adaptive_ adjusts to it, and _Transparent_ lets it in.
- _INPUT_ does the same for microphones.
- _SOURCES_ lists each app that's making sound right now with a volume of its own, so you can turn down one browser tab or a game without touching the rest. It only shows up while something is playing.

On the keyboard, the volume and mute keys do what you'd expect, and `Alt` with volume up or down moves in finer steps. `Shift + Mute` jumps to the next output, which is the quick way to flip between speakers and headphones. The microphone mute key mutes the mic.

### From the terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Whether Bluetooth is on, and what's connected |
| `omarchy bluetooth on`, `off`, `toggle` | The Bluetooth radio, remembered across reboots |
| `omarchy bluetooth scan` | Look for nearby devices |
| `omarchy bluetooth pair "AirPods Pro"` | Pair, trust, and connect a device, by name or address |
| `omarchy bluetooth connect`, `disconnect`, `forget` | The same as the panel's buttons |
| `omarchy audio output switch` | Jump to the next output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, or `+1` and `-1` for fine steps |
| `omarchy audio input mute` | Mute or unmute the microphone |

If sound or Bluetooth stops working altogether, see [troubleshooting](50-troubleshooting.md).

## Indicators

The little cluster in the center is the indicators widget. These are status glyphs for modes you've turned on: do not disturb, night light, a queued [reminder](13-reminders.md), an active screen recording, and stay awake, plus warnings, red in most themes, while passwordless sudo or [passwordless login](49-security.md#passwordless-login) is on. They light up when the mode is active and otherwise stay out of the way. Hover just beside them, where the inactive ones would sit, and those fade in dimmed, so you can click one to turn it on without knowing its hotkey. Clicking an active one turns it back off. One more is status only: a remote session lights up red while someone is connected to this machine through gliff. The modes themselves are covered in [toggles](16-toggles-idle-screensaver.md).

While [Omarchy Dictation](15-text-extraction-dictation.md) is listening, a microphone appears in the bar. Click it to stop recording and paste the text.

If you'd rather they were always visible, set `alwaysShow` to `true` on the `omarchy.indicators` entry in [the config file](#the-config-file). And if you only care about some of them, list the ones you want in `items`: `["Dnd", "Reminder", "NightLight"]`. You can have more than one indicators widget, so different sections can show different subsets.

## Rearranging the bar

You don't have to open a config file to move things. You do it with the mouse:

- **Move the bar.** Grab an empty patch of the bar around the center and drag it toward another screen edge, and the bar moves there. Left, right, top, or bottom all work, and every widget adapts (vertical bars fall back to compact icon-only forms). A click-and-hold starts the same drag.
- **Change its background.** Double-left-click that same empty space to cycle the bar background from clear to glassy to opaque.
- **Move a widget.** Drag any widget to reorder it or throw it into another section. The other widgets slide apart to make room where it will land.

The middle of the bar is a box: whatever is in it stays centered as one group, and the widgets either side of it hang off its edges. While you drag a widget the box shows as an outline, or a line across the bar when it's empty, and you can drop into it or beside it. When a drop would land in the box, the box grows to take the widget in.

A widget you want around but not always in view can go in the tray's drawer: drag it onto the tray, and the drawer opens to take it. It sits there after the app icons, shows up whenever the drawer does, and keeps its drawer open while its panel is up. Drag it back out onto the bar to put it back.

If you'd rather pick from a menu, _Appearance > Menu Bar_ has the position, and _Background_ picks how the bar is drawn: _Opaque_, _Glassy_ (see-through, with what's behind it blurred), or _Clear_.

The same things have commands, which is what you want for a [dotfiles](44-dotfiles.md) setup:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

To add or remove a widget entirely, use the plugin commands. `omarchy plugin list` prints every widget the shell knows about with its id, and then:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### A taskbar or a menu bar

Three more widgets are built in and off by default, for a bar that works like the one on the computer you came from. They show on a bar along the top or bottom.

| Widget | What it is | Turn it on |
| --- | --- | --- |
| Window list | The workspace's windows by icon and title. Click one to focus it, or to minimize the one you're in; middle-click closes it | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menus for the app you're in and its windows, and one for the system when the Omarchy menu isn't on the bar | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | The Omarchy version and the memory that's free | `omarchy plugin enable omarchy.screen-title` |

The window list and the menu bar also bring minimized windows back. Without either, a dock that's off comes out while a window is minimized.

The Omarchy menu can carry a word beside its logo, such as Start:

```bash
omarchy bar set omarchy.menu label Start
```

The menu opens in the middle of the screen. To have it open against its button instead, as a start menu does:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Hiding the bar

`Super + Shift + Space` toggles the bar off and back on. Panels and hotkeys keep working, you just get the pixels back. It's also in the menu under _Appearance > Menu Bar > Hide_.

## The config file

All of it is stored in `~/.config/omarchy/shell.json`, under the `bar` key. Here's a trimmed version:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Every widget is one entry in one of the five layout arrays, and its settings sit inline on that entry. There's no separate settings file and no `config` sub-object. The clock's `format`, `formatAlt` (what right-click cycles to), and `verticalFormat` all live right there on `{ "id": "omarchy.clock" }`.

`center` is the box in the middle of the bar: everything in it is centered on the screen as one group. `centerBegin` and `centerEnd` hang off either side of the box, which is how the clock stays dead center even as the weather and update badge come and go. Put more than one widget in `center` and they're centered together; leave it empty and `centerBegin` and `centerEnd` meet in the middle of the bar.

One rule worth internalizing: **once you have your own `shell.json`, it's the one that counts**. Until you customize anything, the shell reads Omarchy's default file. The moment you drag a widget, run `omarchy bar`, or edit the file yourself, you own it. Omarchy doesn't merge its defaults into your file, so new default widgets in future Omarchy releases won't appear on your bar automatically. `omarchy bar defaults` puts the shipped layout back whenever you want a clean slate.

The same file also holds your idle timings at the top level, outside the `bar` key. See [idle](16-toggles-idle-screensaver.md#idle).
