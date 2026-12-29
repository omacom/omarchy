# Browsers

Omarchy ships with [Google Chrome](https://www.google.com/chrome/) as the default browser. `Super + Shift + Return` (or `Super + Shift + B`) opens it, and `Super + Shift + Alt + B` opens a private window. It's themed to match the rest of your system, and it's what every [web app](19-web-apps.md) runs inside.

![Google Chrome in the Omarchy theme showing omarchy.org](images/browsers-chrome.webp)

Chrome opens straight to a browser window: there's no welcome screen or sign-in prompt, usage statistics and crash reports aren't sent to Google, and the ad privacy prompts are switched off. You can still sign in to your Google account from the profile button whenever you want sync.

If Chrome isn't your taste, you're not stuck with it. Under _Install > Browser_ in the Omarchy menu you'll find [Chromium](https://www.chromium.org/) (the plain open-source build Chrome is made from), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), and [Ladybird](https://ladybird.org/) (Edge on x86 machines only). Pick one and Omarchy installs it, sets it up with sensible defaults, and applies your current theme to it.

## Making one the default

Installing a browser doesn't promote it. To switch, go to _Setup > Defaults > Browser_ and pick one. The current default is marked with a check, and picking a browser you don't have yet installs it first.

From the terminal it's:

```bash
omarchy default browser firefox
```

Run it with no argument and it tells you the current default. This sets the default for the whole system, so it's not just Omarchy's hotkeys that follow along. Anything that opens a link, from a chat app to a terminal command, goes to the browser you picked.

## Copy URL and Download Video

The Chromium-family browsers (Chromium itself, Chrome, Edge, Brave, and Brave Origin) come with four Omarchy extensions: two that reach out of the browser and into the rest of your system, one that tidies up WhatsApp, and [Omashade](#omashade), which paints web pages in your theme.

**Copy URL** puts the current tab's address on your clipboard with `Alt + Shift + L`. That's faster than clicking into the address bar and copying, and because it goes through the system clipboard rather than the browser's, you get an Omarchy notification confirming it and the URL is immediately available in [clipboard history](11-unified-clipboard-history.md) and every other app. There's a toolbar button too, if you prefer clicking.

**Download Video** grabs the video playing on the page you're looking at with `Alt + Shift + D`. It hands the URL to [yt-dlp](https://github.com/yt-dlp/yt-dlp), so it works on far more than YouTube, and the download lands in `~/Videos`. A notification follows the download with its name and size, and plays the video when you click it at the end. If the download fails, it says why and offers to try again. Set `OMARCHY_YTDLP_DIR` if you'd rather the files went somewhere else. See the [FAQ](51-faq.md) for where to put environment variables.

Both extensions talk to Omarchy through a small helper that gets installed for you along with the browser. That's the piece that lets a web page's video end up in your home directory and a URL end up in your clipboard history, which a normal extension can't do on its own.

**WhatsApp Slim** makes WhatsApp Web follow your system theme and collapses its chat list when the window is narrow.

These are Chromium-family only. Firefox and Zen don't get them.

## Omashade

**Omashade** repaints web pages in your Omarchy theme. It starts out off, so pages look the way their sites made them until you turn it on. Click its toolbar button (in the puzzle-piece extensions menu until you pin it) and pick a mode under _All sites_:

- **Normal** leaves pages as they are.
- **Dark** gives every page a pitch-black background and keeps the page's own colors for links and highlights.
- **Follow Omarchy** paints pages in your current theme: backgrounds and text take the theme's colors, links its blue, errors its red. Light themes keep pages light. Switch your theme and open tabs repaint within about a second, no reload needed.

The switch below turns Omashade off for the site you're on, so a site that already has a good dark design can stay as it is, and back on again. `Alt + Shift + O` does the same from the keyboard. When _All sites_ is Normal, turning a site on gives it Follow Omarchy. Photos and video keep their colors; the one exception is a light background picture with text right on it, which gets dimmed so the text stays readable.

Like the extensions above, it gets your theme's colors through a small native messaging host, and it's Chromium-family only.

## Firefox and Zen

Firefox and Zen are a different family, so they get different treatment: Omarchy sets them up with sensible defaults and switches them into native Wayland mode (Wayland is the display system Omarchy runs on), which you want for fractional scaling and smooth trackpad scrolling.

They don't get the Chromium extensions above, and they're not themed by Omarchy, so those parts of the experience are yours to set up.

## Ladybird

Ladybird is a browser written from scratch, with its own engine rather than Chromium's or Firefox's. It's still in alpha, so expect sites that don't work yet, and Omarchy installs it as it comes: no extensions, no theme, no policies. It has no private window either, so `Super + Shift + Alt + B` opens it with a temporary profile that's deleted when you close it. [Web apps](19-web-apps.md) keep running in Chrome or Chromium.

## Removing one again

Any of these browsers, Chrome included, can be taken back off under _Remove > Browser_. Links then go to Chrome or Chromium if the other one is still installed.
