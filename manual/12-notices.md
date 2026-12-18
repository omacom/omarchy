# Notifications & Notices

Notifications from apps and from Omarchy itself land in the top-right corner of the focused display, or of one display you choose (see [Choosing the display](#choosing-the-display)). Notices are notifications you ask for with a hotkey: the date and time, battery status, and current weather.

## Notifications

Notifications from the same app or site stack into a deck, so a chatty Slack channel doesn't push your build failure off the screen. Hover a deck to fan it out; nothing new slides in under your pointer while you're reading. Click a card to jump to where it came from. Right-click, middle-click, or hit the ✕ to dismiss it.

Cards offer what they carry: _Copy code_ for verification codes (kept out of [clipboard history](11-unified-clipboard-history.md) and cleared after a minute), plus any buttons the app provides. Links in a notification's text open when clicked.

### Notification hotkeys

| Hotkey | Function |
| --- | --- |
| `Super + ,` | Dismiss the newest notification, or open what it points to when it offers that |
| `Super + Alt + ,` | Dismiss only the last one |
| `Super + Shift + ,` | Dismiss them all |
| `Super + Shift + Alt + ,` | Open the history |
| `Super + Ctrl + ,` | Control notifications with the keyboard |
| `Super + Ctrl + Alt + ,` | Silence notifications, or stop silencing them |

`Super + Ctrl + ,` lets you use notifications without the mouse. The newest notification is selected and its buttons numbered: press a number to use one, `Return` to click the notification, `↑` and `↓` to move between notifications, `Delete` to dismiss one, and `Esc` to give the keyboard back. It also lets go on its own after a few idle seconds.

### Choosing the display

By default notifications follow the focus: they appear on the display you are working on. To always show them on one display, name it in a top-level `notifications` block in `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "notifications": {
    "display": "HDMI-A-1"
  }
}
```

Save the file and the shell picks it up right away; a deck already on screen finishes where it is. A connector like `HDMI-A-1` can change when you move a cable, so you can also give the monitor's model (`DELL S3425DW`) or its full description as `hyprctl monitors` prints it. Two monitors of the same model are told apart by the id or serial at the end of the description. If that display isn't connected, notifications go to the focused one.

### Silencing notifications

`Super + Ctrl + Alt + ,` silences notifications (do not disturb). Nothing pops up while it's on, and the crossed-out bell indicator sits in the top bar to remind you why the desktop has gone quiet. It's also under _Trigger > Toggle_ in the Omarchy menu, with the other [toggles](16-toggles-idle-screensaver.md).

Three kinds of message still get through: Omarchy's own confirmations for something you just did ("Theme changed", "Screenshot saved"), critical alerts sent from the command line, and verification codes. Chat apps that mark everything critical to force their way in front of you don't qualify.

Notifications are held back the same way while a window is fullscreen on that display, so a game or a video isn't interrupted.

Nothing is lost, though. Put the last few back on screen, held back or not, with `Super + Shift + Alt + ,`. History is kept for a day.

## Hotkey notices

### Date & Time

`Super + Ctrl + Alt + T`

![A notice showing the day, time, date, and week number](images/notice-datetime.webp)

### Weather

`Super + Ctrl + Alt + W`

![A weather notice with the current temperature, wind, humidity, and a three-day forecast](images/notice-weather.webp)

The location is detected from your IP address, which is usually close enough, but not always. You can pin it down with `omarchy weather location --set Malibu`, or be exact about it by adding coordinates: `omarchy weather location --set Malibu 34.0259,-118.7798`. Run `omarchy weather location` on its own to see where it thinks you are, and `--clear` to go back to auto-detection.

Units (°C or °F) follow the pinned place's country when one is saved, and picking a search suggestion saves its country for you. From the terminal, pass a two-letter country code: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` keeps Melbourne in °C even when your system language is US English. Without a saved country, units follow the country the weather service reports, then your system's language and formats.

### Battery

`Super + Ctrl + Alt + B`

![A notice showing battery percentage, time to full, and power draw](images/notice-battery.webp)
