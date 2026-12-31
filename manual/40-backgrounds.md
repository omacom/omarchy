# Backgrounds

Every theme ships with its own set of backgrounds. Press `Super + Ctrl + W` to pick between the ones for your current theme. A theme with no backgrounds of its own gets one drawn from its colors: the Omarchy logo in the theme's accent color on its background color.

## Adding your own

Extra backgrounds are kept per theme, so one you add shows up only with the theme you added it to. To add one:

1. Go to _Appearance > Background > Install_ in the Omarchy menu (`Super + Space`). That brings up the folder where the backgrounds for your current theme are stored.
2. Hit `Super + Shift + F` to start another file manager, find your background, and copy it over.
3. Press `Super + Ctrl + W`, and it's included in the choices.

Adding your own to a theme that had none replaces the drawn logo background.

You can find a huge collection of cool curated backgrounds in [dharmx/walls](https://github.com/dharmx/walls).

## Making backgrounds fit your screen

Backgrounds are scaled to fill the whole screen by default, cropping off whatever doesn't fit. That looks great on a regular 16:9 display, but on an ultrawide or a portrait monitor it can cut away half the picture. A few ways to fix that, all of which work in your own background folders too:

**Ship a variant for that screen shape.** Put a second version of the image next to the original, named after it plus an `@` label: `forest@ultrawide.png` beside `forest.png`. You still just pick `forest` as your background — Omarchy shows whichever version best matches each monitor's shape, so a wide screen gets the wide crop while your laptop keeps the regular one. The label itself can be anything; it's the image's actual proportions that count. Variants don't show up as separate choices in the background picker — in fact any background whose filename contains an `@` is treated as a variant and hidden from the picker, so rename files like `photo@2x.png` if you want them listed on their own.

**Letterbox instead of cropping.** Drop a `backgrounds.toml` file next to the images to say how they should be drawn:

```toml
[defaults]
fill = "fit"
fill_color = "background"
```

`fill` can be `crop` (the default), `fit` (show the whole image, padding the rest with `fill_color`), `center` (unscaled), or `tile`. `fill_color` takes a theme color name like `background` or a hex value like `"#1a1b26"`. You can also set these per image, and point the crop at the part of the picture that matters with `focal`:

```toml
["forest"]
fill = "crop"
focal = "0.65 0.4"
```

The section name is the image's filename without its extension, and `focal` is the spot to keep in view — `"0.5 0.5"` is the center, `"0.65 0.4"` keeps the point 65% across and 40% down.

**Use a responsive SVG.** SVG backgrounds stay crisp, and an SVG designed with percentage-based placement can reflow to every monitor shape without variants. Opt that file into an exact per-screen viewport in `backgrounds.toml`:

```toml
["wallpaper"]
svg_layout = "responsive"
```

The section name is the SVG filename without `.svg`. Its root `<svg>` should include `width`, `height`, and `viewBox`; Omarchy replaces those with the current screen dimensions while rendering. Nested SVG viewports can keep a logo undistorted while backgrounds and horizontal artwork expand to fill the screen.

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

A 32:9 monitor can have its own version of either video. Keep `road.mp4` and put `road@32x9.mp4` beside it in `intros/` or `loops/`. Choose the usual `road` wallpaper. With a version of OWE that supports panoramas, the wide screen plays the wide clip while a regular screen plays the original. If the wide clip is missing, both play the original.

Choosing _Appearance > Animations Off_ turns off both intros and loops, and Omarchy does this by default in a virtual machine. To turn off just the intros, run `omarchy theme bg intro toggle`.
