# Notices

Notifications land in the top-right corner of the focused display. You can also quickly access the date and time, battery status, and current weather using the hotkey notices.

## Notifications

Notifications from the same app or site stack into a deck, so a chatty Slack channel doesn't push your build failure off the screen. Hover a deck to fan it out; nothing new slides in under your pointer while you're reading. Click a card to jump to where it came from, right-click, middle-click, or hit the ✕ to dismiss it.

Cards offer what they carry: _Copy code_ for verification codes (kept out of [clipboard history](08-unified-clipboard-history.md) and cleared after a minute), plus any buttons the app provides. Links in a notification's text open when clicked.

`Super + ,` dismisses the newest notification, or opens what it points to when it offers that, `Super + Alt + ,` dismisses only the last one, `Super + Shift + ,` dismisses them all, and `Super + Shift + Alt + ,` opens the history. To use them without the mouse, press `Super + Ctrl + ,`. The newest notification is selected and its buttons numbered: press a number to use one, `Enter` to click the notification, `↑` and `↓` to move between notifications, `Delete` to dismiss one, and `Esc` to give the keyboard back. It also lets go on its own after a few idle seconds.

Silencing notifications holds them back, except Omarchy's own confirmations, emergency alerts, and verification codes, which you asked for a moment ago. Notifications are held back the same way while a window is fullscreen on that display, so a game or a video isn't interrupted. Put the last few back on screen, held back or not, with `Super + Shift + Alt + ,`. History is kept for a day.

When an app sends many notifications at once, only the first ten appear right away, followed by one more every few seconds, with one summary card showing how many were held back. The held-back notifications are kept in history, which `Super + Shift + Alt + ,` opens.

## Hotkey notices

### Date & Time

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Weather

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

The location is detected from your IP address, which is usually close enough, but not always. You can pin it down with `omarchy weather location --set Malibu`, or be exact about it by adding coordinates: `omarchy weather location --set Malibu 34.0259,-118.7798`. Run `omarchy weather location` on its own to see where it thinks you are, and `--clear` to go back to auto-detection.

Units follow the pinned place's country when one is saved, and picking a search suggestion saves its country for you. From the CLI, pass a two-letter code: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` keeps Melbourne in °C on an `en_US` session even when wttr.in is unavailable. Without a saved country, units follow wttr.in's reported country, then the session's locale.

### Battery

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
