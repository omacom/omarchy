# Backgrounds

Every theme ships with its own set of backgrounds. Press `Super + Ctrl + W` to pick between the ones for your current theme, or open _Appearance > Background > Choose_ in the Omarchy menu (`Super + Space`). A theme with no backgrounds of its own gets one drawn from its colors: the Omarchy logo in the theme's accent color on its background color.

## Adding your own

Extra backgrounds are kept per theme, so one you add shows up only with the theme you added it to. To add one:

1. Go to _Appearance > Background > Install_ in the Omarchy menu (`Super + Space`). That brings up the folder where the backgrounds for your current theme are stored.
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
| File for Ethereal's `backgrounds/1-cosmic.webp` | `backgrounds/intros/1-cosmic.mp4` | `backgrounds/loops/1-cosmic.mp4` |
| When it plays | At boot, when switching to a theme with that background selected, and when choosing that background. Not when refreshing a theme. | After the intro if there is one, while loops are allowed to play. |

Loops default to _Auto_: the loop plays on AC power, and the still shows on battery because decoding a loop costs a laptop several watts. Plug back in and the loop comes back. _On_ keeps the loop playing on battery too. _Off_ always shows the still.

Set this under _Appearance > Background > Loops_, or with `omarchy theme bg loops on`, `omarchy theme bg loops off`, or `omarchy theme bg loops auto`. Intros default to on. Turn them off under _Appearance > Background > Intros_, or with `omarchy theme bg intro disable`.

Choosing _Appearance > Animations Off_ turns off both intros and loops, and Omarchy does this by default in a virtual machine.
