# FAQ

### How do I switch between keyboard layouts?

Edit your `~/.config/hypr/input.lua` file and add this to switch between layouts on `Left Alt + Right Alt`:

```
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,fr",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",
  },
})
```

The bar will automatically show your current keyboard layout once you have multiple layouts configured (and you can click it to switch too).

### How do I change the clock format to 12-hour?

Right-click the clock in the bar to cycle through the common formats, including the 12-hour ones. You can also set the format directly:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

This will display Sunday 10:55 AM.

### How do I change my timezone?

Run _Setup > Region > Timezone_ in the Omarchy menu and pick from the list. If the timezone is right but the clock itself has drifted, _Update > Time_ restarts the time synchronization for you.

### How do I change my DNS, share my Wi-Fi, or check my connection speed?

Those all live in [networking](35-networking.md).

### How do I check how fast my disk is?

_Trigger > Speed Test > Disk Speed Test_ measures live read and write speed on your drive, or `omarchy disk speedtest` from the terminal.

### How do I add a printer?

Printing is set up and running out of the box, and you add each printer yourself from _Print Settings_ in the app launcher (`Super + Alt + Space`).

If _Print Settings_ asks you to unlock printer administration, use a local administrator account on your Omarchy computer, not the printer's own login.

Choose _Add_, and give it a moment to look: a printer plugged in over USB, and most network printers, are found for you. If yours isn't in the list, pick _Network Printer > Internet Printing Protocol (ipp)_ and enter its address — the printer's own display or its web page will tell you what that is, usually something like `192.168.1.50` with a queue of `ipp/print`. _Forward_ then offers a driver, where a modern printer works best on the driverless _IPP Everywhere_ profile and an older one wants the model's own driver.

If a discovered network printer fails to add with a CUPS error, make sure the printer is awake and try its direct device URI instead of the discovered entry. In _Add_, choose _Enter device URI_ and enter the protocol, hostname, port and queue path the printer advertises. Prefer a hostname that resolves, such as `printer.local`, over a numeric address that might change.

Keep `ipps://` when it works. If the printer's `ipps://` endpoint fails but you have confirmed that it also offers a working `ipp://` endpoint, you can use the latter on a trusted local network. Plain IPP does not guarantee encryption. If the wizard keeps selecting the failing discovered endpoint, you can add a modern IPP Everywhere printer directly from a terminal:

```bash
sudo lpadmin -p Office_Printer -E -v ipp://printer.local:631/ipp/print -m everywhere
```

Replace the example URI with the printer's actual URI and use a name that is not already in _Print Settings_. Reusing a name changes that queue. Once the new queue appears, print a test page to check that it works.

Right-click a printer and choose _Set as Default_ to pick which one your apps reach for first, and _Properties_ to set paper size, duplex and quality.

Automatic discovery, where printers on the network appear without being added, is temporarily switched off while it's reworked, which is why the first step above is yours rather than automatic. Printing to a PDF file works without any printer at all.

### How do I change where screenshots or screenrecordings are saved?

Saved screenshots go to `~/Pictures/Screenshots` by default. To use another directory, add this to a file under `~/.config/uwsm/env.d/` (like `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

You can do the same for screenrecordings using `OMARCHY_SCREENRECORD_DIR`.

Omasnap creates its screenshot directory automatically. Create the screenrecording directory yourself, then restart Omarchy for either environment change to take effect.

### How do I get the speakers + webcam working on my Apple Studio Display?

You'd think that it should all work just plugging in USB C, but unfortunately that isn't the case. The solution I've found to make it work reliably is using [the WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Then speakers and webcam work like a charm.

Remember that you have built-in brightness control in Omarchy for the Apple Displays (both Studio and XDR) using the regular keyboard brightness buttons.

### How do I get rid of all the extra software?

If you don't want programs like Obsidian or LibreOffice or any of the other preinstalled stuff, you can very easily remove it.

Run _Remove > Package_ to see every package that's installed. Then you can select any package you'd like to remove with tab, and start removing everything you've selected with return.

And you can use _Remove > Web App_ from the Omarchy menu to remove any of the preinstalled web apps you don't want.

Or run _Remove > Preinstalls_ to sweep out all the preinstalled extras — web apps, TUIs, and optional applications — in one go. The hotkeys that launched them go away with them, so you're left with a clean slate of bindings to fill with your own in `~/.config/hypr/bindings.lua`.

---

For errors and broken bits, see [the Troubleshooting section](45-troubleshooting.md).
