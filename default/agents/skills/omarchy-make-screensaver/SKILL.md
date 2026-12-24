---
name: omarchy-make-screensaver
description: >
  Make a new screensaver for Omarchy: a QML scene in ~/.config/omarchy/screensavers/<name>/ that the GPU draws on every display, from flying sprites to fragment shaders to demo-style scrollers and copper bars, in the theme's colors. Starts from the closest screensaver Omarchy ships, keeps every moving thing on the GPU or the render thread so it costs next to no CPU, is checked with omarchy agent look screensaver, which measures the CPU it uses, and is then picked as the screensaver. Also covers sharing one as a git repo. Turning the screensaver off, its idle timing, and the branding text belong to the omarchy skill. Triggers: screensaver, make a screensaver, flying toasters, starfield, plasma, matrix rain, demo effect, demoscene, shader screensaver, idle animation.
---

# Making an Omarchy Screensaver

A screensaver is a folder, `~/.config/omarchy/screensavers/<name>/`, holding a `Screensaver.qml` and whatever it draws with: fragment shaders (`*.frag`), images, nothing else. Omarchy makes one of it for each display, at that display's size, and shows it until the first key, click, scroll or mouse movement. It's picked under Appearance > Screensaver, beside Terminal Effects, the screensaver Omarchy starts with.

It runs in a sandbox with no network, no sound and none of the user's files, only the QML, shaders, images and fonts in its own folder, and it gets no input. So it can't do what a shell plugin can. Write plain Qt Quick (`import QtQuick`, and `QtQuick.Shapes` or `QtQuick.Particles` when needed), never `Quickshell` or `qs.*` imports.

## The rule: nothing runs per frame

A screensaver is on for hours while nobody watches, on a laptop on battery as often as not. It has to cost next to nothing, and Omarchy holds it to that: one that runs is limited to a fifth of one CPU core, and `omarchy agent look screensaver` fails one that uses more than a tenth. These are measured at 60 frames a second, as a share of one core:

| How it moves | CPU |
|---|---|
| A fragment shader over the whole screen, its time driven by a `UniformAnimator` | under 1% |
| Thirty items moved by `XAnimator`, `YAnimator`, `ScaleAnimator`, `RotationAnimator`, `OpacityAnimator` | 1–3% |
| Thirty `AnimatedSprite`s flapping from a sprite sheet | 2% |
| `QtQuick.Particles` with an `ImageParticle`, 3,000 particles alive | 3% |
| Sixty `NumberAnimation`s on ordinary properties | 4% |
| A `FrameAnimation` or fast `Timer` recomputing 200 bindings every frame | 5%, and it grows with the display's refresh rate |
| A `Canvas` repainted every frame | over 100% |

The first rows are what a screensaver is built from. An animator runs on the render thread and a shader on the GPU, so once the scene is built, no QML or JavaScript runs at all. The last rows are what to stay away from: never a `Canvas` that repaints, never a `FrameAnimation`, never a `Timer` faster than a few times a second, never JavaScript that places things each frame. A `Timer` every few seconds, to change a color or send something across again, is fine. So is a clock that ticks once a second.

When an effect seems to need per-frame code, it belongs in a shader instead: a starfield, rain, a tunnel, fire, a wave through text are all one fragment shader, where "for every pixel, every frame" is free.

## 1. Settle the screensaver

If the user hasn't said what they want, ask. Then decide what moves, and which of the three techniques below each moving thing is. Pick a short lowercase name of letters, digits and dashes (`aurora`, `night-drive`); it shows in the menu as "Night Drive". If `~/.config/omarchy/screensavers/<name>` exists already, it's the user's own: change it where it is, and ask before replacing it.

## 2. Start from the closest one Omarchy ships

Ten ship in `$OMARCHY_PATH/default/screensavers/`. Three show one technique each. Read those three once, they are short, then copy the closest and change the copy:

```bash
mkdir -p ~/.config/omarchy/screensavers
cp -r "$OMARCHY_PATH/default/screensavers/paper-planes" ~/.config/omarchy/screensavers/<name>
```

- **`paper-planes`**: many things crossing the screen, each drawn once and then only moved by animators. This is flying toasters, falling leaves, drifting logos, bouncing shapes. Swap the `Shape` for an `Image` or an `AnimatedSprite` to fly a picture.
- **`plasma`**: one fragment shader over the whole screen. This is plasma, fire, tunnels, starfields, rain, fractals, anything where every pixel is computed.
- **`copper`**: a demo in the old style, with both at once: copper bars and stars from a shader, the branding logo swaying over them, and a scroller whose letters ride a sine wave.

Three more are there to read for what a shader can be made to draw: `sunset-drive` (a striped sun over a grid in perspective, kept sharp with `fwidth`), `aurora` (curtains of light, with a reflection made by drawing them again upside down) and `lava-lamp` (blobs that merge, by adding up their pull on each pixel).

To change one of the shipped ones themselves, copy it under its own name: the copy takes its place in the list.

## What a screensaver is given

- **Its size, before it is made.** `width` and `height` are the display's, set before any of the file's bindings run, and they never change: when a display's size does, the screensaver is made again. So lay everything out from `width` and `height` directly, and give animators their `from` and `to` from them. Size things as a share of `height`, never in pixels, so it looks the same at 1080p and 5K.
- **The theme's colors**, when it declares `property var colors: ({})`. Every key of the theme's palette is there as a `#rrggbb` string: `background`, `foreground`, `accent`, `muted`, `red`, `yellow`, `green`, `cyan`, `blue`, `magenta`, `orange`, `brown`, the `bright_` versions, and `mode` (`dark` or `light`). They arrive just after the screensaver is made, so bind to them with a stand-in for that first moment, `color: colors.background ?? "#1a1b26"`, and never read them once in `Component.onCompleted`. Take every color from there, or mixed from there: a screensaver that follows the theme is what makes it Omarchy's.
- **The branding text**, when it declares `property string branding: ""`: the user's ASCII logo from Appearance > Branding > Screensaver, as `copper` shows it. Draw it in `font.family: "monospace"` with `textFormat: Text.PlainText`.

Never name a property `palette`, `state`, `visible`, `enabled`, `width`, `opacity` or anything else an item already has: `property var palette` fails to load.

## Moving things

An animator is given its target, its two ends and its duration, and then runs forever without QML:

```qml
XAnimator { target: plane; from: -plane.width; to: root.width; duration: 20000; loops: Animation.Infinite }
```

- An animator animates only what it is named for (`x`, `y`, `scale`, `rotation`, `opacity`, and a shader's uniforms). Anything else, a color or a width, is a `NumberAnimation` or `ColorAnimation`: fine for a few items that change slowly, and to be measured for many.
- While an animator runs, the property it moves isn't updated in QML, so nothing may bind to it. Don't hang one item's position off another's animated `x`.
- Keep animators in groups of their own. A `NumberAnimation` or `ScriptAction` in the same `SequentialAnimation` or `ParallelAnimation` takes the whole group off the render thread.
- Start things partway through, as `paper-planes` does with a first short crossing before the endless one, so the screen is full from its first frame and nothing moves in step.
- A wave, a wobble or a bounce is two animators in a `SequentialAnimation` with `easing.type: Easing.InOutSine`, and many things out of step are the same animation behind a `PauseAnimation` of a different length each, as the letters in `copper` are.
- Scatter things with a formula of their `index`, as `paper-planes` does, or with `Math.random()` once as each is made. Never per frame.
- Flap a wing or spin a coin with an `AnimatedSprite` over a sprite sheet (frames side by side in one image), at a `frameRate` of 6 to 12.

## Shaders

A shader is a `.frag` file beside the QML, written in Vulkan-style GLSL. Omarchy compiles it for whatever the machine draws with, each time the file changes, and the QML names the compiled file by adding `.qsb`:

```qml
ShaderEffect {
  property color tint: colors.accent ?? "#7aa2f7"
  property real time
  fragmentShader: "aurora.frag.qsb"
  UniformAnimator on time { from: 0; to: 3600; duration: 3600000; loops: Animation.Infinite }
}
```

```glsl
#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
  mat4 qt_Matrix;
  float qt_Opacity;
  vec4 tint;
  float time;
};

void main() {
  fragColor = vec4(tint.rgb * (0.5 + 0.5 * sin(qt_TexCoord0.x * 10.0 + time)), 1.0) * qt_Opacity;
}
```

- The uniform block starts with `qt_Matrix` and `qt_Opacity`, always. After them, each uniform is a property of the `ShaderEffect` with the same name: a `color` is a `vec4`, a `real` a `float`, a `point` or `size` a `vec2`. Put the `vec4`s before the `float`s. A uniform with no property of its name is zero, which is the first thing to check when a shader draws black.
- `qt_TexCoord0` runs from 0 to 1 both ways, so multiply `x` by the aspect ratio (a `property real aspect: width / height`) to keep circles round.
- Time counts in seconds through a `UniformAnimator`, over an hour, so it jumps back to the start once an hour and not more. Never a property a `Timer` or `FrameAnimation` advances.
- A picture comes in as `property variant source: Image { source: "stars.png"; visible: false }` and `layout(binding = 1) uniform sampler2D source;`.
- A shader that doesn't compile stops the screensaver from running, and `omarchy agent look screensaver` prints the compiler's error with its line.

The GPU's work counts too, and the CPU measurement can't see it. Keep a full-screen shader to a few dozen operations a pixel: sums of sines, a few noise lookups, a short loop of eight steps, not a hundred-step raymarch. One that has to be heavy is drawn at half size and stretched, which costs a quarter and is rarely noticed on something soft:

```qml
ShaderEffect {
  width: root.width / 2
  height: root.height / 2
  scale: 2
  transformOrigin: Item.TopLeft
  layer.enabled: true
  layer.smooth: true
}
```

## 3. Check it, then look at it

```bash
omarchy agent look screensaver <name>
```

This runs the screensaver for eight seconds in a window that doesn't take the focus, in its sandbox and the current theme, and prints two pictures (one early, one late), the frames it drew a second, the share of one CPU core it used, and what QML logged: every warning, and every `console.log`. `--seconds 20` runs it longer, for something slow. Fix every warning first: a QML warning is nearly always something not showing.

Open both pictures with your tool for viewing images; reading the path is not looking. For each, answer these, fix every no, and look again:

- Does it fill the screen, with nothing bunched in a corner or cut off? Things in the top left corner were placed before they knew the size: lay them out from `width` and `height`.
- Has it moved between the two pictures?
- Is it full from the early picture, or does it start empty and fill up?
- Does it look like what was asked for, and is it something to look at for a minute, not three shapes on black?
- Are its colors the theme's?

Then the number. Under 5% is where a screensaver should be. (On a machine with no GPU, a virtual machine for one, everything is drawn on the CPU and the check says so instead of judging; Omarchy shows Terminal Effects there.) If the check fails as over budget, something runs per frame: find the `Canvas`, `FrameAnimation`, fast `Timer` or per-frame binding and move it into an animator or the shader. Never work around the check by drawing less often or making things smaller until it passes.

Check it yourself; the user sees the screensaver once, when it's done.

## 4. Pick it

```bash
omarchy screensaver set <name>
```

This makes it the screensaver and shows it on every display at once, as picking it under Appearance > Screensaver does. Do this once, at the end. Tell the user it's showing and that any key dismisses it, that it's under Appearance > Screensaver with the others, where Terminal Effects brings back the default, and where the folder is. System > Screensaver shows it again.

## A WebAssembly one instead

QML and a shader are the first choice: the GPU draws them for next to nothing. The other format is a `screensaver.wasm` in place of the `Screensaver.qml`, and it's for two things a shader can't do. One is a picture that grows out of the one before it: fire, falling sand, a maze that draws itself, Life, a classic pipes or bouncing-ball saver in chunky pixels. The other is being shared with strangers, since a module can reach nothing but its own memory.

A module imports nothing, not even WASI, and exports its `memory` and these functions, all taking and returning `i32`:

| Export | |
|---|---|
| `init(width, height, seed)` | Called once, after the ones below, with the size to draw at |
| `frame(milliseconds)` | Returns the address of `width * height` pixels, each a little-endian `0x00RRGGBB`, row by row from the top |
| `size()` | Optional. Pixels along the display's shorter side, 60 to 720. 360 without it |
| `fps()` | Optional. Pictures a second, 1 to 60. 30 without it |
| `colors()` | Optional. The address of room for twelve pixels, which Omarchy fills with the theme's `background`, `foreground`, `accent`, `muted`, `red`, `yellow`, `green`, `cyan`, `blue`, `magenta`, `orange` and `brown` |
| `branding(length)` | Optional. The address of room for that many bytes, which Omarchy fills with the branding text in UTF-8, or 0 for no room |

Omarchy keeps the pixels square and enlarges them to fill the display, so draw small: a `size()` of 200 to 360 looks right for anything in pixels. The module is drawn on the CPU, on every display, so its work is what costs. Anything that compiles to WebAssembly will do. This is a whole one in Rust:

```rust
#![no_std]

const ROOM: usize = 1280 * 720;

static mut COLORS: [u32; 12] = [0; 12];
static mut PIXELS: [u32; ROOM] = [0; ROOM];
static mut SIZE: (usize, usize) = (0, 0);

#[unsafe(no_mangle)]
pub extern "C" fn colors() -> *mut u32 {
    (&raw mut COLORS).cast()
}

#[unsafe(no_mangle)]
pub extern "C" fn init(width: i32, height: i32, _seed: i32) {
    unsafe { SIZE = (width as usize, height as usize) }
}

#[unsafe(no_mangle)]
pub extern "C" fn frame(milliseconds: i32) -> *const u32 {
    let (width, height) = unsafe { SIZE };
    let (colors, pixels) = unsafe { (&*(&raw const COLORS), &mut *(&raw mut PIXELS)) };
    let slide = milliseconds as usize / 30;
    for (at, pixel) in pixels[..width * height].iter_mut().enumerate() {
        let (x, y) = (at % width, at / width);
        *pixel = colors[if (x + y + slide) / 16 % 2 == 0 { 0 } else { 2 }];
    }
    pixels.as_ptr()
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! {
    core::arch::wasm32::unreachable()
}
```

```bash
rustup target add wasm32-unknown-unknown
rustc --edition 2024 --target wasm32-unknown-unknown --crate-type cdylib -O -C panic=abort -C lto=fat -C strip=symbols screensaver.rs -o screensaver.wasm
```

`modules/embers.rs` in https://github.com/omacom/omarchy-screensaver is a full one, the branding text on fire. A `static` that starts as anything but zero is written into the file in full, so start big ones at zero and fill them in `init`.

Check it, pick it and share it as the sections around this one say. The check reads the same: under 5% is where it should be, and over 10% it fails, with fewer pixels, fewer frames or less work for each as the ways down. A module that takes more than a second over a picture, three to load, more than 64 MB of memory, or that crashes, gives way to Terminal Effects. Keep the source beside the `.wasm` in the folder, and in the repository when it's shared.

## Sharing a screensaver

A screensaver is shared as a git repository with its `Screensaver.qml` or `screensaver.wasm` at the root, named `omarchy-<name>-screensaver` so it installs as `<name>`. Compiled `.qsb` files stay out of it; each machine compiles its own. When the user asks to share one, run `git init` in `~/.config/omarchy/screensavers/<name>`, commit its files, and push to the remote they give. Anyone on Omarchy then installs it from the menu (Appearance > Screensaver > Install) or with:

```bash
omarchy screensaver install <git-repo-url>
```

A QML one someone else made runs in the same sandbox, cut off from the network and the user's files. That limits it; it does not make a stranger's code safe, so install only from an author the user trusts, as with a plugin. A WebAssembly one is given no way to reach anything, so it asks for far less trust.
