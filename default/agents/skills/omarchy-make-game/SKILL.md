---
name: omarchy-make-game
description: >
  Build a browser game or interactive 3D toy as a single HTML file with three.js, saved in ~/Games/vibes/<name>/ and played from Game Vibes in the app launcher: arcade games, endless runners, board and card games, puzzles, visual toys, small simulations. Starts from a working template, and covers what makes a game good (feel, fairness, clarity, polish), the three.js traps older examples walk into, checking it in a headless browser, and adding it to Game Vibes. Triggers: game, make me a game, three.js, WebGL, HTML game, browser game, canvas, arcade, 3D toy, snake, asteroids, breakout, pinball, platformer, runner, maze, puzzle, chess, solitaire, minesweeper.
---

# Building a Web Game

A game is one file, `~/Games/vibes/<name>/index.html` (unless the user asked for it somewhere else): three.js from the `../three.min.js` Game Vibes keeps beside the games, everything else written in the file — shapes from three.js geometry, sound synthesized with Web Audio, text in HTML over the canvas. It's listed in Game Vibes, one launcher for every game made this way, and opens in the desktop's current theme, plays from the keyboard (and the mouse, where that's natural), and keeps its best score.

Every game starts from `template.html` beside this file: a complete, working game (dodge the falling blocks) with what every game needs already done — title screen, pause on Esc, game over, restart, help, sound, a saved best score, a fixed-step loop that survives slow frames, seeded randomness, mouse picking, a camera fit, and lights that show the theme's colours true. You replace the game inside it, not the frame around it. Below, `SKILL_DIR` is the directory you read this file from (such as `~/.agents/skills/omarchy-make-game`).

## Keeping on with a game in Game Vibes

A game in `~/Games/vibes/<name>` is the user's own: change it where it is. A game that isn't there is one Omarchy ships, read-only in `$OMARCHY_PATH/default/games/vibes`, so copy it first and change the copy, which takes its place in Game Vibes:

```bash
omarchy-games-vibes-copy <game>
```

Give a second name (`omarchy-games-vibes-copy <game> <new-name>`) only when the user wants a variant beside the original, of a shipped game or their own, and then give it its own `NAME`, `<title>` and title screen so its saved scores and its tile are its own. Either way, skip to the step the change needs: the game section for a new rule, step 3 for polish, and always step 4 to check it and step 5 to open it. These games are already built on the template.

## 1. Settle the game

If the user hasn't said what game they want, ask whether it's a new game or one in Game Vibes to keep working on. Then decide, in one sentence each, before writing code:

- **Goal**: what the player is trying to do.
- **Controls**: which keys, and what each does. Arrow keys and WASD both, Space for the main action. Board and card games move a cursor with the arrows and also take the mouse.
- **Losing**: what ends the round.
- **Score or winning**: what is counted, whether more is better (points) or less (a time, a move count), and whether the round can be won (a maze, a level) or only survived (a runner, asteroids).
- **Getting harder**: what changes over time so it stays interesting.

One mechanic done well beats three done badly, but give it enough to play for a few minutes: a maze has many turns and dead ends, a shooter more than one kind of enemy, a runner obstacles that need different moves. Pick a short lowercase name of letters, digits and dashes (`snake`, `tilt-maze`).

## 2. Start from the template

If `~/Games/vibes/<name>` already holds a game, ask before replacing it. Otherwise:

```bash
mkdir -p ~/Games/vibes/<name>
cp "$SKILL_DIR/template.html" ~/Games/vibes/<name>/index.html
cp "$OMARCHY_PATH/default/games/vibes/three.min.js" ~/Games/vibes/
```

The second copy is three.js, which the game loads from `../three.min.js`; Game Vibes puts it there too, but only once it has opened.

Read the whole template once, then edit that copy in place, section by section. Never write the file from scratch or rewrite the frame.

1. **SETTINGS**: set `NAME`. Leave `PALETTE` as it is: Game Vibes hands every game the desktop's theme as it opens, and those colours only stand in without one. Set `BEST_IS` to `'lower'` for a time or a move count, `formatScore` to show it (`m:ss` for times), and `KEY_REPEAT` to `true` for a cursor game.
2. **THE GAME**: replace that whole section with your game. `build()` once for everything reused, `resized()` to fit the camera, `reset()` to start a round, `update(dt)` for every rule, `draw(dt)` for animation that changes no rules (it runs on every screen, so effects keep moving after a loss), `screenInput(code)` for choices on the title and end screens, and `endRound(won, { title, detail })` when the round ends — the title and detail are what the end screen says (`'CHECKMATE'`, `'Cleared in 1:42'`). Set `score` as the game goes.
3. **The screens** in the HTML: the `<title>` and the description meta (a few words Game Vibes shows under the name), the title screen's name, one line saying the goal, a line of controls, and the help table. Keep the element ids; add your own elements freely.
4. **ACTIONS**, if the game needs more keys than move, action, pause, mute and help.

Leave the two parts marked THE FRAME alone apart from ACTIONS, the camera, the lights, the fog and, for bloom, the one `renderer.render` call: they make pause, restart, theming and the way back to Game Vibes work. Names starting with `_` are the frame's own.

**The rule every game keeps: the player can always get back to Game Vibes.** `Esc` on the title and end screens and `Q` on the pause screen go back to the list, and `Esc` pauses a round, so there's a way out from anywhere, mid-round included. Never take `Esc`, `P` or `Q` for something else, never keep `Esc` from reaching the frame (a game may use it first to drop a held piece, as long as the next press pauses), and keep the pause screen's line that says `Q` goes back. A game copied from before this rule gets the frame's `leave` action and that line.

**Save in-progress state when the game benefits from it.** Guard every round-save read, write, and removal with `!FIXED_SEED` so a seeded playthrough leaves the player's round alone. Restore saved progress inside `reset()` and save it with `saved.set('state', ...)` after a move, turn, or checkpoint. Give players a clear choice to start a fresh run when saved progress exists. In an unseeded run, call `saved.remove('state')` before starting fresh or calling `endRound(...)`, using the same key the game restores. Use the existing round key and equivalent helpers in older copies, and bring any missing `saved` methods or seed detection over from `template.html`. For short arcade rounds, the frame's best score is enough.

## 3. Make it good

A plain version that plays comes first; check it (step 4), then add these in one or two passes, checking after each:

- **Craft**: give the game a distinct silhouette and world, not bare boxes on an empty plane. Sculpt recognizable multi-part forms (`LatheGeometry`, `ExtrudeGeometry`, `TubeGeometry`, beveled shapes), draw crisp procedural `CanvasTexture` surfaces (grain, tiles, markings, felt, panels) so lighting catches them, and layer atmospheric depth (ambient particles, animated props, landmarks, subtle rim or accent lighting).
- **Feel**: the player responds the moment a key goes down. Movement eases rather than snapping (`THREE.MathUtils.damp` in `draw`). The camera follows with a lag and shakes briefly on a hit (`shake = 0.4`). Every hit, pickup and death has a sound and something visible: a flash, a burst of particles (`THREE.Points`), a squash, the score popping. `noise()` makes knocks, thuds and explosions, `sound()` tones — vary pitch with combos, layer chords for wins or milestones, and fire each once at the moment it happens, never on every step while two things touch.
- **Fairness**: the first ten seconds are easy and it gets harder steadily, with obstacles in patterns (gaps to thread, walls with one opening) rather than at random, so a run has rhythm. A loss is the player's mistake, never something they couldn't see coming: hazards appear far enough away to react, and no single key press ends the round by surprise (a snake ignores a turn straight back into itself; a ball starts on the paddle; a first reveal is never a mine).
- **Clarity**: one player, big enough to find at a glance and the most vivid thing on screen, never a dot. The score is always visible. `fitCamera()` from `resized()` keeps the whole play area in view at any window shape.
- **Colour**: every colour comes from `PALETTE`, mixed from its colours, or lightened or darkened toward white or black (`new THREE.Color(PALETTE.green).lerp(new THREE.Color(PALETTE.background), 0.4)`). Never a hex written for one theme. Tell things apart by brightness and size as well as hue, since some themes are nearly monochrome.
- **Glow**: in a dark theme (`PALETTE.mode === 'dark'`), emissive materials on what matters and bloom (`EffectComposer`, `RenderPass`, `UnrealBloomPass` and, last, `OutputPass`, which puts the colours right, all on `THREE`) make it come alive: build the composer once and call `composer.render()` where the frame calls `renderer.render(scene, camera)`, resizing it in `resized()`. Leave bloom off in a light theme, where it washes everything out.
- **Polish**: the end screen says what happened and whether it was a new best; a game that can be won or drawn says so in `endRound`'s title.

## 4. Check it, then look at it

`omarchy agent look page` renders the page headless in real time on the GPU, presses keys as a player would, and prints a screenshot and the page's console errors. Fix every error first. Then look at a round in progress, pressing keys that exercise the game's main mechanic, and at the same round in a light theme:

```bash
omarchy agent look page ~/Games/vibes/<name>/index.html#seed=1 --keys "Space ArrowLeft ArrowLeft" --after 3000
omarchy agent look page ~/Games/vibes/<name>/index.html#seed=1 --keys "Space ArrowLeft ArrowLeft" --after 8000
omarchy agent look page ~/Games/vibes/<name>/index.html#seed=1 --keys "Space ArrowLeft" --theme catppuccin-latte
```

`#seed=1` starts each launch with the same random seed. The frame can still update the best score and mute preference. In a game that runs on its own, the world should have moved between the first two shots, and the score risen if your keys did what scores; in a turn-based one, the shots should show the moves your keys made. If the round is already over, or nothing changed, find out why before adding anything else. Without `--theme` a game shows in the template's stand-in colours.

Keys go a quarter of a second apart. To steer, put a wait between them, `+600` for 600ms, and hold a key down with `ArrowLeft:800`, as a player would: `--keys "Space +900 ArrowUp +600 ArrowLeft"` turns up after almost a second and left a little later. A round that keeps ending against a wall because the keys came too early needs waits, not a change to the game. When you need to win, lose or reach some state to look at it, don't hunt for the right key sequence: make it happen at once in a scratch copy (below).

Then check the way back, from the list as a player comes in, mid-round: start a round, pause it, and leave. The shot must show the Game Vibes list, not the game.

```bash
omarchy agent look page "$(omarchy-games-vibes-launch --url <name>)" --keys "Space Escape KeyQ" --after 1500
```

Open every screenshot with your tool for viewing images; reading the path is not looking. For each, write one line answering each of these, then fix every no and look again:

- Does the play area fill most of the window, with the player and everything it needs fully on screen and nothing cut off at the edges?
- Is the player — or the cursor, in a board or card game — big and obvious, and is everything else told apart?
- Does it look like the game you set out to make, with enough in it to be worth playing, not a few shapes on an empty field?
- In the light theme, is it as readable and as good-looking?

Look at your losing and winning moments too. Force each one in `~/Games/vibes/<name>/scratch.html`, where the copy still finds `../three.min.js` and stays out of the Game Vibes list. Before opening any test copy, give it a unique `NAME` and prefix any fixed storage keys it reads, writes, or clears with that unique name. Delete the scratch copy when done.

When a fixed key sequence isn't enough, play it step by step with `playwright-cli`: one headless Chrome session that stays open between commands, so you can press, click, read the game's state and look again. It writes its screenshots and logs under `.playwright-cli/` in the current directory, and opens local files only when told to:

```bash
cd ~/Games/vibes/<name>
PLAYWRIGHT_MCP_ALLOW_UNRESTRICTED_FILE_ACCESS=1 playwright-cli open "file://$PWD/index.html#seed=1"
playwright-cli press Space
playwright-cli keydown ArrowLeft         # Hold a direction until keyup
playwright-cli keyup ArrowLeft
playwright-cli click <ref>                # refs come from playwright-cli snapshot
playwright-cli eval "() => document.querySelector('#score').textContent"
playwright-cli screenshot --filename=shot.png
playwright-cli console error              # console errors and uncaught exceptions
playwright-cli reload                     # after editing the file
playwright-cli close
```

Before delivery, play from the title through the main mechanic, a score or state change, and the round ending. Start again and check that the round resets. Repeat the affected actions after gameplay changes.

For games that save rounds, close the seeded Playwright session and test a temporary copy in Game Vibes Studio. Give the copy isolated storage keys as above, a unique folder name, and a distinct title. When running inside Studio (`OMARCHY_GAME_VIBES_STUDIO=1`), leave its window and current game alone. Never run `omarchy-games-vibes-launch` or open a browser window from Studio. Report any Studio save checks you cannot perform as pending. From outside Studio, confirm that it is closed or showing the game list before adding the copy and before each time you open it with `omarchy-games-vibes-launch <folder-name>`. If you cannot confirm either state, wait for the list or report the save check as pending. Make a move or reach a checkpoint, leave with the game's controls, then reopen and resume to confirm the saved state returns.

In the browser's DevTools Console, select the game iframe's JavaScript context. Check that `localStorage.getItem('omarchy-game:<copy-NAME>:state')` returns the saved value before finishing the round and `null` after it ends, before reopening or choosing Fresh Run. Substitute the copy's actual storage key for older games. If you cannot inspect the iframe, report save removal as pending. Start another round, save progress, leave, reopen, and choose Fresh Run. Confirm the starting board, score, and progress reset where applicable. Leave and reopen once more to confirm the discarded round stays gone. Leave the temporary game before removing the copy.

Close any Playwright session you opened and delete `.playwright-cli/` when done.

## 5. Give it an icon and open it in Game Vibes

Write `~/Games/vibes/<name>/icon.svg`: a 256×256 square with a rounded tile filling it (`rx="56"`) in one strong colour, and on it one bold, simple picture of the game in a contrasting colour — a snake's coil, a chess knight, a flag on a mine — from a few flat shapes. No text, no tiny detail, no more than three colours: it has to read small in the Game Vibes list. Render it and look at it, large and small:

```bash
magick -background none ~/Games/vibes/<name>/icon.svg -resize 256x256 /tmp/<name>-icon.png
magick /tmp/<name>-icon.png -resize 32x32 /tmp/<name>-icon-32.png
```

When running inside Studio (`OMARCHY_GAME_VIBES_STUDIO=1`), finish your reply with what you built or changed and the controls. Studio opens a new game after your turn ends and hot-reloads edits to the game already open. Leave the launch and switch to Studio.

From outside Studio, open the delivered game once verification is complete. If Studio already shows the delivered game, leave it open. If it shows another game or you cannot see what it shows, wait for the list or get permission to switch. Run this once when Studio is closed or showing the list, or when the user gives permission to switch.

```bash
omarchy-games-vibes-launch <name>
```

Game Vibes refreshes its list each time it opens, so later edits and a changed title need nothing more. Confirm the delivered game is open, then tell the user it's in Game Vibes in the app launcher (Super + Space), where the file is, and the controls.

## Sharing a game

A game is shared as a git repository with its `index.html` and `icon.svg` at the root, named `omarchy-<name>-game` so it installs as `<name>`. When the user asks to share one, run `git init` in `~/Games/vibes/<name>`, commit those files, and push to the remote they give. Anyone on Omarchy then installs it from the menu (Install > Gaming > Game Vibes) or with:

```bash
omarchy games vibes install <git-repo-url>
```

## three.js and the page

The template pins three.js 0.180. Much of what you remember is for older versions:

- three.js is the global `THREE` from the template's `<script src="../three.min.js">`: no importmap, no `import`, and nothing from a CDN, so a game plays offline. Its addons are the bloom passes alone (`THREE.EffectComposer`, `THREE.RenderPass`, `THREE.UnrealBloomPass`, `THREE.OutputPass`). A game kept outside `~/Games/vibes` needs a copy of `~/Games/vibes/three.min.js` in the folder above it. Never `examples/js/`, `THREE.Geometry`, `THREE.Face3`, `THREE.Math` (it's `THREE.MathUtils`), `*BufferGeometry` names (it's `BoxGeometry`), `renderer.outputEncoding` (it's `outputColorSpace`), or `physicallyCorrectLights`. `THREE.Clock` has `getDelta()` and `getElapsedTime()` and nothing else. When unsure of an API, read `https://threejs.org/docs/` or the module source at the pinned version.
- Lights use physical units. Keep the template's hemisphere and sun, which show the palette true. A `PointLight` or `SpotLight` needs an intensity in the tens to hundreds to be seen a few units away, or `decay: 0`. A floor that should match the page is `MeshBasicMaterial`, with a `ShadowMaterial` plane over it for shadows, as the template does.
- One file, with nothing fetched: a page opened from a file can't `fetch` or `import` its neighbours, and an image from a path can't become a WebGL texture, so no `TextureLoader`, `GLTFLoader` or font files. (An `<img>` or a CSS background from a file beside the page does work, for a backdrop behind the canvas.) Build shapes from geometry (`LatheGeometry` turns a profile into a chess piece), draw textures on a `<canvas>` with `THREE.CanvasTexture` (card faces, numbers), and put text in the HTML. No symbol glyphs such as ♛ ♠, which can draw as empty boxes; draw them.
- Collisions are your own arithmetic in `update()`, in world coordinates: use `getWorldPosition()` for meshes inside a group. Fast things move less than their own size per step or they pass through walls: split a step into substeps for a ball against flippers.
- Make geometries and materials once in `build()` and share them; never `new` one inside the loop. Reuse objects (a pool of obstacles moved back ahead of the player), and put hundreds of the same thing in one `InstancedMesh` or `Points`.
- Place the camera in code, with `fitCamera()` or by hand. Not `OrbitControls`.
- The mouse: `pick(meshes)` is what's under the pointer, `pickPlane(y)` the point on the ground, and `wasClicked(0)` works like `wasPressed`, inside `update()`. Clicks on the title and end screens start a round; give a choice there a `<button>`.
- Use the template's `random()`, never `Math.random()`, so `#seed=1` replays a round.
- Heavy work — a chess engine's search, pathfinding, generating a level — must not stall a frame. Do a slice of a few milliseconds per frame from `draw` (a generator you resume is the easy way), never from `update`, which can run a dozen times in one frame.
- The template's `setAnimationLoop` is already running. Don't start another loop, and don't add event listeners in `reset()`.
