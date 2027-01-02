# FAQ

Short answers to the questions people ask in their first weeks, with a link to the chapter that has the full story. If something is broken rather than unknown, see [Troubleshooting](50-troubleshooting.md).

## First day

### How do I open the menu or start an app?

Press `Super + Space`. That opens the Omarchy menu, which is also the app launcher: start typing the name of an app and hit `Enter`. `Super + Alt + Space` shows every app as a grid. See [windows and workspaces](08-navigation.md).

### How do I close a window?

`Super + W`. See [windows and workspaces](08-navigation.md) for moving, resizing, and the rest.

### How do I see all the hotkeys?

`Super + K` shows all the main ones on screen. See [hotkeys](10-hotkeys.md) for the full reference.

### How do I install an app?

Pick _Install > Package_ in the Omarchy menu and type its name. If it isn't there, try _Install > AUR_. See [installing and removing software](17-other-packages.md).

### How do I get rid of all the extra software?

If you don't want programs like Obsidian or LibreOffice or any of the other preinstalled stuff, you can very easily remove it:

- **One package at a time:** run _Remove > Package_ to see every package that's installed. Select any you'd like to remove with `Tab`, then remove everything you've selected with `Return`.
- **Web apps:** use _Remove > Web App_ to remove any of the preinstalled web apps you don't want.
- **Everything at once:** run _Remove > Preinstalls_ to sweep out all the preinstalled extras (web apps, TUIs, and optional applications) in one go. The hotkeys that launched them go away with them, so you're left with a clean slate of bindings to fill with your own under _Setup > Keyboard > Keybindings_.

### How do I undo an update that went wrong?

Boot back into the snapshot Omarchy took before the update. See [system snapshots](48-system-snapshots.md).

### How do I change my password?

_Update > Password_ in the Omarchy menu changes your login password and the disk password together. See [security](49-security.md#changing-your-passwords).

### How do I run Omarchy next to Windows?

See [dual boot with Windows](04-dual-boot-install.md). To run Windows inside Omarchy instead, see [Windows VM](24-windows-vm.md).

## Keyboard, clock, and region

### How do I switch between keyboard layouts?

Pick the layouts you want under _Setup > Keyboard > Layouts_ in the Omarchy menu, then press `Super + I` to cycle through them, and `Super + Shift + I` to go back. The top bar shows your current layout once you have more than one, and you can click it to switch too. See [Keyboard, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### How do I change the clock format to 12-hour?

Right-click the clock in the top bar to cycle through the common formats, including the 12-hour ones. You can also set the format directly:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

This will display Sunday 10:55 AM.

### How do I change my timezone?

Run _Setup > Region > Timezone_ in the Omarchy menu and pick from the list. When you travel, Omarchy notices that the local time is different and offers to switch. If the timezone is right but the clock itself has drifted, _Update > Time_ restarts the time synchronization for you.

## Network and disks

### How do I change my DNS, share my Wi-Fi, or check my connection speed?

DNS is under _Setup > Network > DNS_, _Setup > Network > QR Code_ shows a code a phone can scan to join your Wi-Fi, and _Trigger > Speed Test > Network_ measures your connection. See [networking](36-networking.md).

### How do I check how fast my disk is?

_Trigger > Speed Test > Disk_ measures live read and write speed on your drive, or `omarchy disk speedtest` from the terminal.

## Printers and displays

### How do I add a printer?

Printing is set up and running out of the box, but printers on the network don't appear on their own, so you add each one yourself:

1. Open _Print Settings_ from the apps grid (`Super + Alt + Space`).
2. Choose _Add_, and give it a moment to look. A printer plugged in over USB, and most network printers, are found for you.
3. If yours isn't in the list, pick _Network Printer > Internet Printing Protocol (ipp)_ and enter its address. The printer's own display or its web page will tell you what that is, usually something like `192.168.1.50` with a queue of `ipp/print`.
4. Choose _Forward_ and pick a driver. A modern printer works best on the driverless _IPP Everywhere_ profile, and an older one wants the model's own driver.

If _Print Settings_ asks you to unlock printer administration, use a local administrator account on your Omarchy computer, not the printer's own login.

If a discovered network printer fails to add with a CUPS error, make sure the printer is awake and try its direct device URI instead of the discovered entry. In _Add_, choose _Enter URI_ and paste the printer's full address into the _Enter device URI_ field. Prefer a hostname that resolves, such as `printer.local`, over a numeric address that might change.

Keep `ipps://` when it works. If the printer's `ipps://` endpoint fails but you have confirmed that it also offers a working `ipp://` endpoint, you can use the latter on a trusted local network. Plain IPP does not guarantee encryption. If the wizard keeps selecting the failing discovered endpoint, you can add a modern IPP Everywhere printer directly from a terminal:

```bash
sudo lpadmin -p Office_Printer -E -v ipp://printer.local:631/ipp/print -m everywhere
```

Replace the example URI with the printer's actual URI and use a name that is not already in _Print Settings_. Reusing a name changes that queue. Once the new queue appears, print a test page to check that it works.

Right-click a printer and choose _Set as Default_ to pick which one your apps reach for first, and _Properties_ to set paper size, duplex and quality.

Printing to a PDF file works without any printer at all.

### How do I get the speakers + webcam working on my Apple Studio Display?

You'd think that it should all work just plugging in USB-C, but unfortunately that isn't the case. The solution I've found to make it work reliably is using [the WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Then speakers and webcam work like a charm.

Brightness control for Apple displays (both Studio and XDR) is built in, on the regular keyboard brightness keys. See [monitors](34-monitors.md#apple-displays).

## Files

### How do I change where screenshots or screenrecordings are saved?

Saved screenshots go to `~/Pictures/Screenshots` by default. To use another directory, add this to a file under `~/.config/uwsm/env.d/` (like `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

You can do the same for screenrecordings using `OMARCHY_SCREENRECORD_DIR`.

Omasnap, the screenshot tool, creates its screenshot directory automatically. Create the screenrecording directory yourself, then restart Omarchy for either change to take effect.
