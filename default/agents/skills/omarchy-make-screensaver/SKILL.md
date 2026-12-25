---
name: omarchy-make-screensaver
description: >
  Make a new screensaver for Omarchy: a QML scene in ~/.config/omarchy/screensavers/<name>/ that the GPU draws on every display, from flying sprites to fragment shaders to meshes, in the theme's colors. Starts from the closest of two small examples, draws on the GPU at 30 frames a second or fewer so it costs next to nothing, is checked with omarchy agent look screensaver, which measures the CPU it uses, and is then picked as the screensaver. Also covers sharing one as a git repo. Turning the screensaver off, its idle timing, and the branding text belong to the omarchy skill. Triggers: screensaver, make a screensaver, flying toasters, starfield, plasma, matrix rain, demo effect, demoscene, shader screensaver, idle animation.
---

# Making an Omarchy Screensaver

A screensaver is a folder, `~/.config/omarchy/screensavers/<name>/`, holding a `Screensaver.qml` and whatever it draws with: fragment shaders (`*.frag`), images, nothing else. Omarchy makes one of it for each display, at that display's size, and shows it until the first key, click, scroll or mouse movement. It's picked under Appearance > Screensaver, beside Terminal Effects, the screensaver Omarchy starts with.

It runs in a sandbox with no network, no sound and none of the user's files: it can read the QML, shaders, images and fonts in its own folder and the fonts installed on the machine. It isn't handed any input, so don't build on keys or the pointer. Write plain Qt Quick (`import QtQuick`, and `QtQuick.Shapes` or `QtQuick.Particles` when needed), never `Quickshell` or `qs.*` imports.

## The rule: draw on the GPU, and no more often than it takes

A screensaver is on for hours while nobody watches, on a laptop on battery as often as not. It has to cost next to nothing, and Omarchy holds it to that: one that runs is limited to a fifth of one CPU core, and `omarchy agent look screensaver` fails one that uses more than a tenth.

Declare `property real time: 0` and Omarchy sets it to the seconds since the screensaver was shown, thirty times a second. Everything that moves is worked out from it. The screen is drawn again only when something changes, so that is all the GPU draws, on a display that refreshes at 60 or at 240. Something slow or soft looks as good at 24 or 20: say so with `property int fps: 24`.

An animator (`XAnimator`, `UniformAnimator`), a running `NumberAnimation`, an `AnimatedSprite`, `QtQuick.Particles` or a `FrameAnimation` takes that away: while one runs, everything is drawn at every refresh of the display, two to eight times the work. Use none of them for anything that never stops. A `Canvas` repainted every frame costs a whole CPU core. A `Timer` every few seconds, to change a color or send something across again, is fine. So is a clock that ticks once a second.

What each way of moving things is for:

- **A fragment shader** over the whole screen: a starfield, rain, a tunnel, fire, a wave through text. "For every pixel" is what the GPU does, and the CPU does nothing but pass it the time.
- **Items placed by the time**: up to a hundred or so sprites, each an `x` and a `y` bound to `time`.
- **A mesh shaped by a vertex shader**: something with a body, such as a creature, a flag or a landscape, or thousands of small things at once. The GPU pays only for the pixels it covers.

## 1. Settle the screensaver

If the user hasn't said what they want, ask. Then decide what moves, and which of those three each moving thing is. Pick a short lowercase name of letters, digits and dashes (`aurora`, `night-drive`); it shows in the menu as "Night Drive". If `~/.config/omarchy/screensavers/<name>` exists already, it's the user's own: change it where it is, and ask before replacing it.

## 2. Start from the closest example

Two are in `examples/` beside this file, short enough to read whole. Copy the closest and change the copy:

```bash
mkdir -p ~/.config/omarchy/screensavers
cp -r "$OMARCHY_PATH/default/agents/skills/omarchy-make-screensaver/examples/sprites" ~/.config/omarchy/screensavers/<name>
```

- **`sprites`**: many things crossing the screen, each drawn once and then only moved. This is flying toasters, falling leaves, drifting logos. Swap the `Shape` for an `Image` to fly a picture.
- **`shader`**: one fragment shader over the whole screen. This is plasma, fire, tunnels, starfields, rain, fractals, anything where every pixel is computed.

For a mesh, read `medusa`, the one Omarchy ships, in `$OMARCHY_PATH/default/screensavers/`: jellyfish that are each a still picture on a mesh its vertex shader bends, water whose light is worked out at the corners of a coarse mesh, and hundreds of specks in a single one. To change `medusa` itself, copy it under its own name: the copy takes its place in the list.

## What a screensaver is given

- **Its size, before it is made.** `width` and `height` are the display's, set before any of the file's bindings run, and they never change: when a display's size does, the screensaver is made again. So lay everything out from `width` and `height` directly. Size things as a share of `height`, never in pixels, so it looks the same at 1080p and 5K.
- **The time**, when it declares `property real time: 0`: the seconds since it was shown, thirty times a second, or as often as `property int fps` says, up to 60.
- **The theme's colors**, when it declares `property var colors: ({})`. Every key of the theme's palette is there as a `#rrggbb` string: `background`, `foreground`, `accent`, `muted`, `red`, `yellow`, `green`, `cyan`, `blue`, `magenta`, `orange`, `brown`, the `bright_` versions, and `mode` (`dark` or `light`). They arrive just after the screensaver is made, so bind to them with a stand-in for that first moment, `color: colors.background ?? "#1a1b26"`, and never read them once in `Component.onCompleted`. Take every color from there, or mixed from there: a screensaver that follows the theme is what makes it Omarchy's.
- **The branding text**, when it declares `property string branding: ""`: the user's ASCII logo from Appearance > Branding > Screensaver. Draw it in `font.family: "monospace"` with `textFormat: Text.PlainText`.

Never name a property `palette`, `state`, `visible`, `enabled`, `width`, `opacity` or anything else an item already has: `property var palette` fails to load.

## Moving things

- Work out where a thing is from `time` alone, never by adding to where it was, and it moves at one speed whatever the frame rate: `x: (root.width + width) * ((start + root.time / 26) % 1) - width`.
- Start things partway through, as `sprites` does with its `head`, so the screen is full from its first frame and nothing moves in step.
- A wave, a wobble or a bounce is a `Math.sin` of the time, and many things out of step are the same one with a different number added for each.
- Scatter things with a formula of their `index`, as `sprites` does, or with `Math.random()` once as each is made. Never per frame.
- Keep what is bound to `time` to positions, rotation, scale and opacity. Changing a size, a text or a path makes Qt build it again every frame.

## Shaders

A shader is a `.frag` file beside the QML, written in Vulkan-style GLSL. Omarchy compiles it for whatever the machine draws with, each time the file changes, and the QML names the compiled file by adding `.qsb`:

```qml
ShaderEffect {
  property color tint: colors.accent ?? "#7aa2f7"
  property real time: root.time
  blending: false
  fragmentShader: "aurora.frag.qsb"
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

- The uniform block starts with `qt_Matrix` and `qt_Opacity`, always. After them, each uniform is a property of the `ShaderEffect` with the same name: a `color` is a `vec4`, a `real` a `float` (never an `int`, which arrives as nonsense), a `point` or `size` a `vec2`. Put the `vec4`s before the `float`s. A uniform with no property of its name is zero, which is the first thing to check when a shader draws black.
- `qt_TexCoord0` runs from 0 to 1 both ways, so multiply `x` by the aspect ratio (a `property real aspect: width / height`) to keep circles round.
- The time grows for as long as the screensaver is up, which can be days. Put it inside a `sin` or a `fract` before multiplying it by anything large, or the motion turns coarse.
- `blending: false` on a shader that fills the screen saves mixing it with what is under it.
- A mesh is `mesh: GridMesh { resolution: Qt.size(64, 48) }` with a `vertexShader: "name.vert.qsb"`, whose uniform block is the same as the fragment shader's.
- A picture comes in as `property variant source: Image { source: "stars.png"; visible: false }` and `layout(binding = 1) uniform sampler2D source;`.
- A shader that doesn't compile stops the screensaver from running, and `omarchy agent look screensaver` prints the compiler's error with its line.

The GPU's work counts too, and it is what a battery feels, but the check can't see it. Keep a full-screen shader to a few dozen operations a pixel: sums of sines, a noise lookup or two, not a hundred-step raymarch. Then:

- **Work soft things out at corners.** Clouds, glows, water and haze change so little from one pixel to the next that a vertex shader can compute them at the corners of a `GridMesh` and leave the GPU to blend between, as `medusa` does with its light.
- **Draw small things as small things.** A shader that has every pixel ask whether it is in a star or a raindrop pays for the whole screen. One mesh of a few hundred tiny squares, as the specks in `medusa` are, pays for the specks.
- **Draw still things once.** A background that never changes is a `ShaderEffectSource` with `live: false`, read back as a picture from then on. Never a live one, or a `layer`, for something that moves: each change to it has Qt draw a second frame, which doubles the cost.
- **Lower `fps`** before giving up detail. A third fewer frames is a third less work.

## 3. Check it, then look at it

```bash
omarchy agent look screensaver <name>
```

This runs the screensaver for eight seconds in a window that doesn't take the focus, in its sandbox and the current theme, and prints two pictures (one early, one late), the frames it drew a second, which should be its `fps`, the share of one CPU core it used, and what QML logged: every warning, and every `console.log`. `--seconds 20` runs it longer, for something slow. Fix every warning first: a QML warning is nearly always something not showing.

Open both pictures with your tool for viewing images; reading the path is not looking. For each, answer these, fix every no, and look again:

- Does it fill the screen, with nothing bunched in a corner or cut off? Things in the top left corner were placed before they knew the size: lay them out from `width` and `height`.
- Has it moved between the two pictures?
- Is it full from the early picture, or does it start empty and fill up?
- Does it look like what was asked for, and is it something to look at for a minute, not three shapes on black?
- Are its colors the theme's?

Then the number. Under 5% is where a screensaver should be. (On a machine with no GPU, a virtual machine for one, everything is drawn on the CPU and the check says so instead of judging; Omarchy shows Terminal Effects there.) If the check fails as over budget, the CPU is drawing or placing too much: find the `Canvas`, the text or path that changes, or the hundreds of bindings, and move it into a shader. If it draws more frames than its `fps`, an animation is still running somewhere, or a live `ShaderEffectSource` or `layer` is asking for second ones.

Check it yourself; the user sees the screensaver once, when it's done.

## 4. Pick it

```bash
omarchy screensaver set <name>
```

This makes it the screensaver and shows it on every display at once, as picking it under Appearance > Screensaver does. Do this once, at the end. Tell the user it's showing and that any key dismisses it, that it's under Appearance > Screensaver with the others, where Terminal Effects brings back the default, and where the folder is. System > Screensaver shows it again.

## Sharing a screensaver

A screensaver is shared as a git repository with its `Screensaver.qml` at the root, named `omarchy-<name>-screensaver` so it installs as `<name>`. Compiled `.qsb` files stay out of it; each machine compiles its own. When the user asks to share one, run `git init` in `~/.config/omarchy/screensavers/<name>`, commit its files, and push to the remote they give. Anyone on Omarchy then installs it from the menu (Appearance > Screensaver > Install) or with:

```bash
omarchy screensaver install <git-repo-url>
```

One someone else made runs in the same sandbox, cut off from the network and the user's files. That limits it; it does not make a stranger's code safe, so install only from an author the user trusts, as with a plugin.
