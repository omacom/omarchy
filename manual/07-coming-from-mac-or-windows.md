# Coming From Mac or Windows

If you've spent years on macOS or Windows, your fingers know a hundred things your brain has forgotten it ever learned. This chapter is the translation layer: where those instincts go in Omarchy. The features themselves are covered in depth elsewhere. This is just the map.

### Super is the center of everything

All the muscle memory you've built around Cmd or the Windows key transfers to one key: Super. That's the Windows key on a PC keyboard, and it's the anchor for nearly every hotkey in Omarchy.

Your Spotlight or Raycast or Start-menu reflex becomes `Super + Space`. That opens the Omarchy menu, which launches apps, changes settings, installs software, captures the screen, and just about everything else. Start typing to filter. `Super + Alt + Space` shows every app on one grid, the way Launchpad does. See [windows & workspaces](08-navigation.md).

### No desktop icons, and the dock stays out of the way

There are no icons to arrange on the desktop. There is a dock, but it hides once a workspace has a window, until you push the pointer to its edge of the screen (the bottom one unless you move it). See [the dock](08-navigation.md#the-dock).

Apps start from a hotkey or from the menu: `Super + Return` for the terminal, `Super + Shift + Return` for the browser, and `Super + K` for a list of everything that's mapped.

The one persistent piece of UI is [the top bar](09-the-top-bar.md), which covers what the menu bar, system tray, and Notification Center did for you before. Nearly every widget on it does something on left, right, and middle click.

### Windows place themselves

The biggest mindset shift: you don't drag windows around or snap them to screen halves. Open a window and it takes the whole screen. Open a second and they split it. You never fish a window out from under another one, because windows don't overlap.

When you genuinely need a floating window, `Super + T` toggles the active one out of the tiling (and back). But give the tiling a real chance first. It's the heart of the whole thing. [Windows & workspaces](08-navigation.md) walks you through it.

Workspaces will feel familiar: they're macOS Spaces or Windows virtual desktops, except you'll actually use them, because `Super + 1/2/3/4` jumps straight to one and `Super + Shift + 1/2/3/4` sends the active window there. No animation delay, just instant jumps. This means that you might not even need multiple monitors, if you were used to that before.

### Copy and paste just work

On the Mac you had Cmd + C everywhere. On Windows you had Ctrl + C everywhere, except the terminal, where it kills your program. Omarchy gives you `Super + C`, `Super + X`, and `Super + V`, and they work everywhere, including the terminal. No separate reflex to learn for the shell.

Windows folks: your Win + V clipboard history lives on `Super + Ctrl + V`, and it holds images as well as text. See [clipboard](11-unified-clipboard-history.md).

### The translation table

| You reach for | In Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, the Omarchy menu |
| AirDrop | LocalSend, via `Super + Ctrl + S`. See [desktop apps](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` or `Print Screen`. See [screenshots & recording](14-screenshots-recording.md) |
| Share screen in a call | Start it from the call, then pick a screen, window, or region. See [screen sharing](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ in the apps grid (`Super + Alt + Space`). See [how do I add a printer?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Notification history on `Super + Shift + Alt + ,` |
| Time Machine (for the system) | Automatic [system snapshots](48-system-snapshots.md) on every update |
| App Store / downloading an installer | _Install_ in the menu, or `omarchy pkg add`. See [other packages](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ in the menu, which edits plain config files. See [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, on `Super + Shift + F`. See [desktop apps](20-guis.md#files) |
| Safari / Edge | Google Chrome on `Super + Shift + Return`; pick another under _Setup > Defaults > Browser_. See [browsers](18-browsers.md) |
| Preview / Photos | Omaview for pictures, video and music, Document Viewer for PDFs. See [desktop apps](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, on `Super + Shift + N`; pick another under _Setup > Defaults > Editor_ |

### Some things really are different

A lot of settings live in text files you edit, not panels you click through. That sounds primitive until you realize it means every tweak can be seen, copied to your next machine, and put in version control. The _Setup_ menu drops you straight into the right file and restarts whatever needs restarting when you're done.

Updates come through one command, _Update > Omarchy_, that updates Omarchy itself and every package on the system, taking a snapshot first. No per-app updaters nagging you at random. See [updates](47-updates.md).

Software comes from a package manager, not from downloaded installers. See [other packages](17-other-packages.md).

And when you close a window, the app actually quits. There's no macOS limbo where the program keeps running with no windows. `Super + W` (or `Super + Q`, if that's the finger memory you arrived with) means gone.

### Plugging in printers, scanners and other devices

Omarchy doesn't install drivers behind your back. When you plug in something that needs software it doesn't have yet — a printer, a scanner, a camera, an iPhone, a smart card reader, a DisplayLink dock — a notification says what it found. Click it and a guide shows what the device needs, offers to install it, and opens the right app afterwards: _Print Settings_ for printers, _Document Scanner_ for scanners. It keeps telling you, each time you plug the device in and at every login, until it's set up. Keyboards, mice, drives, webcams, and anything else that already works stay quiet.

You can get back to those guides any time from _Setup > Devices_ in the Omarchy menu, which lists the devices still waiting to be set up above _Printer_ and _Scanner_ — the place to add a printer on your network, too. _Other_ has the guides for everything else, and lists devices that stay quiet on login, such as unknown USB devices and devices you dismissed. If you don't want reminders for a specific device, choose _Don't remind me_ from its guide. If you connect two identical USB printers that report the same placeholder serial number, open _Print Settings_ directly to add the second queue.

Some makers' drivers aren't in Omarchy's repositories. For those, the guide offers the [AUR](17-other-packages.md) package and links the maker's own download page, so you can pick.

### On Mac hardware

Omarchy runs well on Intel Macs, and on M1, M2 and M3 Macs with Omarchy for Apple Silicon. See [Mac support](05-mac-support.md). And the keyboard is kind to you: Omarchy doesn't remap anything, and Linux treats the Command key as Super, so Super sits right where Cmd always was. Your thumb won't notice the move.

### Give it two weeks

The instincts transfer faster than you'd think. Skim the [hotkeys](10-hotkeys.md) chapter once, and whenever you blank on a binding, hit `Super + K`. It shows you all of them. That's the only hotkey you actually have to memorize.
