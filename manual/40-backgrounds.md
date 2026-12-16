# Backgrounds

Every theme ships with its own set of backgrounds. Press `Super + Ctrl + W` to pick between the ones for your current theme. A theme with no backgrounds of its own gets one drawn from its colors: the Omarchy logo in the theme's accent color on its background color.

## Adding your own

Extra backgrounds are kept per theme, so one you add shows up only with the theme you added it to. To add one:

1. Go to _Install > Style > Background_ in the Omarchy menu (`Super + Space`). That brings up the folder where the backgrounds for your current theme are stored.
2. Hit `Super + Shift + F` to start another file manager, find your background, and copy it over.
3. Press `Super + Ctrl + W`, and it's included in the choices.

Adding your own to a theme that had none replaces the drawn logo background.

You can find a huge collection of cool curated backgrounds in [dharmx/walls](https://github.com/dharmx/walls).

## Video backgrounds

Backgrounds can be videos as well as stills. Drop an `mp4`, `m4v`, `mov`, `webm`, `mkv`, or `avi` file in the same folder and it appears alongside the images.

Videos are played by the OWE wallpaper engine. It decodes the video once for all monitors, plays its sound through the default audio output, and stops playback whenever nothing can see it. A video wallpaper still costs far more power than a still one.

The lock screen shows a still frame of a video background, the same way it shows a still frame of an animated GIF.

## Intros and loops

A theme can give a still background two kinds of companion video. Neither shows up in the background picker.

| | Intro | Loop |
| --- | --- | --- |
| What it is | A short video that plays once, then returns to the still | A quiet version of the same picture that keeps moving, shown in the still's place |
| File for `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| When it plays | At boot, when switching to a theme with that background selected, and when choosing that background. Not when refreshing a theme. | All the time, after the intro if there is one. On battery, the still shows instead, and the loop comes back once you plug in. |

Choosing _Appearance > Animations Off_ turns off both intros and loops, and Omarchy does this by default in a virtual machine. To turn off just the intros, run `omarchy theme bg intro toggle`.

## Using your own wallpaper program

Omarchy draws its own background, and each time the shell restarts, which it does after every update, that background lands on top of a wallpaper another program is showing, like one from `mpvpaper`. To let your own program keep the wallpaper, turn the Omarchy background off with `omarchy plugin disable omarchy.background`, or under _Setup > Plugins > Disable Plugin_ in the Omarchy menu (`Super + Space`).

The lock screen still shows the theme's background. Double-clicking the desktop no longer opens the background and theme pickers, so use their hotkeys, and a theme's intros still play over your wallpaper until you turn them off with `omarchy theme bg intro toggle`. `omarchy plugin enable omarchy.background` brings the Omarchy background back.
