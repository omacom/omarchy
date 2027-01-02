# Common Tweaks

These are the small changes people most often make to Omarchy. For where the config files live and how they work, see [configuration files](44-dotfiles.md).

Occasionally a system update has to restore a config to its original condition. If this happens, your changes aren't lost, but put in a `.bak.<timestamp>` file next to the original.

If you screw something up, you can restore an individual config via _Update > Config_ in the Omarchy menu (`Super + Space`). If you _really_ screw everything up, see [resetting to the defaults](44-dotfiles.md#resetting-to-the-defaults).

### Reveal all tray icons all the time

By default, tray icons, like Dropbox, 1Password, or Steam, are hidden behind the tray expander arrow in the top bar, which reveals them when you hover it. If you'd like to have them exposed all the time, right-click the expander arrow to open the tray icon manager, then pin the icons you want to keep visible. You can also hide the ones you never want to see.

### Rounded window corners

Omarchy's default design is one of square corners, but if you like to soften that up a bit, pick _Appearance > Windows > Corners > Rounded_ in the Omarchy menu, or run `omarchy hyprland corners rounded`. _Theme_ goes back to whatever the theme uses.

To pick your own radius, stay on _Theme_ (`omarchy hyprland corners theme`), since Rounded and Sharp load after your config and override it. Then uncomment rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Dim window borders

The focused window's border takes the theme's accent color, and on a tiled desktop it can sit in the same place for hours. If that leaves image retention on your LCD, or you'd rather not risk burn-in on an OLED, pick _Appearance > Windows > Dim Borders On_ in the Omarchy menu, or run `omarchy hyprland window borders dim toggle`. The border keeps the theme's color at 70% of the brightness, and follows along when you switch themes.

### Remove window gaps

On laptop displays, some people prefer not to waste any pixels on window gaps (or even a top bar, which you can toggle off with `Super + Shift + Space`). Turn all gaps and borders off with _Appearance > Windows > Gaps Off_ in the Omarchy menu, or `Super + Shift + Backspace`. They stay off until you turn them back on.

### Making things easier to see

Omarchy has a handful of settings for when the screen is hard to read or too busy:

- **Zoom the whole screen.** `Super + Ctrl + Z` zooms in on where the pointer is, and the view follows the pointer as you move. Press it again for more, and `Super + Ctrl + Alt + Z` to zoom all the way back out.
- **Bigger text everywhere.** The display panel in the top bar has a text size setting that scales text in Omarchy's own menus and panels, in apps, and in terminals, without making everything else bigger. `omarchy display text size 16` does it from a terminal, and `omarchy display text size reset` goes back.
- **Bigger everything.** `Super + /` steps the display scaling up and `Super + Alt + /` steps it down. See [monitors](34-monitors.md).
- **No motion.** _Appearance > Animations Off_ in the Omarchy menu turns off animations, blur, and shadows.
- **Solid windows.** _Appearance > Windows > Opacity > Opaque_ stops anything showing through behind what you're reading.
- **Dictation instead of typing.** Hold `Right Alt` and talk. See [dictation](15-text-extraction-dictation.md).

Omarchy doesn't come with a screen reader, an on-screen keyboard, or sticky keys.

### Language and region

Omarchy speaks 50 languages, the same set as omarchy.org, and English is the default. To switch, open the Omarchy menu and go to _Setup > Region > Language_, or run `omarchy language <code>` in a terminal (`omarchy language list` shows the codes). The menu, desktop, and Omarchy's own notifications change language immediately, and every app you open afterwards follows too. Apps that were already open switch once you restart them.

![The Omarchy menu switching between English, Catalan, Greek, Polish, and Sinhala](images/language-menu.webp)

To keep the language but write dates, times, numbers, money, units and paper sizes the way another region does (English with European dates and a 24-hour clock, say), pick a region under _Setup > Region > Formats_, where each choice shows a sample, or run `omarchy region formats <code>` (`omarchy region formats list` shows the codes). _Same as language_ goes back to the language's own formats. Like a language switch, it reaches the apps you open afterwards.

Omarchy comes in two editions. The China edition has Omarchy's China mirrors (the servers updates download from), and apps that work in mainland China in place of blocked ones, with their hotkeys. The global edition is everything else. The installer picks the China edition from a mainland China timezone.

To switch, pick _China_ or _Global_ under _Setup > Region > Edition_, or run `omarchy region set cn` or `omarchy region set global`. It adds the edition's apps and hotkeys and updates the system from its mirrors straight away; developer tools such as npm, pip and Go follow after your next restart.
