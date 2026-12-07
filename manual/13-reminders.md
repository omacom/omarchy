# Reminders

A reminder is a countdown timer with a message: set one for a number of minutes, and you get a notification when the time is up.

| Hotkey | Function |
| --- | --- |
| `Super + Ctrl + R` | Set a reminder |
| `Super + Ctrl + Alt + R` | See all reminders |
| `Super + Ctrl + Shift + R` | Clear all reminders |

Everything is also accessible via _Trigger > Reminder_ in the Omarchy menu. From the terminal, `omarchy reminder 7 'Tea ready'` sets one for seven minutes. The prompt and the CLI also accept a clock time instead of minutes: `omarchy reminder 14:30 'Standup'` or `omarchy reminder 2:30pm 'Pick up kids'`. A time that already passed today rolls over to tomorrow.

A queued reminder shows as an indicator in [the top bar](09-the-top-bar.md#indicators).

![Setting a reminder in minutes, then the notifications that confirm, list, and clear it](images/reminders.webp)
