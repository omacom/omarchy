# Gaming

Omarchy isn't just for _pRoDUcTiVItY_, it's also for having fun, and what's more fun than gaming? Omarchy ships with a whole suite of gaming options — Steam and RetroArch for native and retro play, the Epic Games Launcher, Battle.net, Lutris, and Heroic for non-Steam stores, Moonlight for PC streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW for cloud, plus the evergreen Minecraft.

Thanks to Valve's incredible work on [the proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), there are now tens of thousands of playable modern games on Linux. Oh, and did you know that the [Steam Deck](https://store.steampowered.com/steamdeck/) actually runs Arch!

All gaming installers live under _Install > Gaming_ in the Omarchy menu (`Super + Space`). If you ever want to undo one, use _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, and Heroic are offered on x86 machines only.

While a game has focus, the mouse cursor gets out of the way: it hides after a couple of seconds of sitting still, and comes back when you move the mouse. Handy when you play with a controller.

## Steam

Install [Steam](https://store.steampowered.com/) by selecting _Install > Gaming > Steam_ from the Omarchy menu (`Super + Space`).

After you've installed it, you'll be able to launch Steam with `Super + Space`.

Note that Steam can take 10-20 seconds to start up, and it's not going to provide any visual feedback that it's loading.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Install the [Epic Games Launcher](https://launcher.epicgames.com/) by selecting _Install > Gaming > Epic Games_ from the Omarchy menu (`Super + Space`).

### Fortnite

Fortnite runs on Omarchy in Epic's Linux beta, on Intel and AMD PCs with Secure Boot set up:

1. Set up [Secure Boot](48-security.md#secure-boot).
2. Install the Epic Games Launcher, sign in, and install Fortnite.
3. Start Fortnite and follow any Easy Anti-Cheat prompts.

Tournaments aren't available in the Linux beta yet. See [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Install [RetroArch](https://www.retroarch.com/) by selecting _Install > Gaming > RetroArch_ from the Omarchy menu (`Super + Space`). It comes with the full set of libretro cores, so all the classic systems are covered.

RetroArch is fully preconfigured with the beautiful CRT Royale shader for that perfect retro look. Its menu is a pixel-art sunset over a neon grid, drawn in the colors of your current theme, with box art next to each game once you've scanned your ROMs. Switch themes and the menu follows the next time you start RetroArch.

To get going:

1. Drop your BIOS files into `~/Games/bios` and your ROMs into `~/Games/roms`.
2. Launch RetroArch with `Super + Space` and typing `retro`.
3. Scan the `~/Games/roms` directory and you're ready to play.

You can also give a favorite game its own entry in the app launcher with _Install > Gaming > RetroArch Game Launcher_, which lets you pick a core and a ROM, and jump straight into the game from `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Install the Xbox Cloud Gaming web app by selecting _Install > Gaming > Xbox Cloud Gaming_ from the Omarchy menu (`Super + Space`). It's "just" a web app for the service, but it's quick to start and runs great at 1080p.

Where the service is available, Fortnite streams for free with a Microsoft account, and Game Pass plans with cloud play open up the rest of the catalog.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Install the cloud-gaming service [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) by selecting _Install > Gaming > NVIDIA GeForce NOW_ from the Omarchy menu (`Super + Space`). Another great way to play titles that aren't available natively on Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Install Minecraft by selecting _Install > Gaming > Minecraft_ from the Omarchy menu (`Super + Space`).

Like Steam, note that it can take a while after logging in or starting up for the next screen to appear, and you're not going to get any feedback while you're waiting.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox controllers just work. Plug one in with a USB cable, or pair it over Bluetooth (`Super + Ctrl + B`).

If a wireless controller keeps flashing after pairing, run _Install > Gaming > Xbox Controllers_ from the Omarchy menu (`Super + Space`) if it's there, then forget the controller and pair it again. Other Bluetooth devices may need pairing again too.

If you've installed another kernel or held Omarchy's kernel back from updates, _Install > Gaming > Xbox Controllers_ adds Bluetooth support for use with Secure Boot off. To switch to the signed driver, go back to just Omarchy's kernel, let it update, then run `omarchy install gaming xbox-controllers`.

## Gaming Tools

Install MangoHud, Gamescope, and GameMode in one go by selecting _Install > Gaming > Gaming Tools_ from the Omarchy menu (`Super + Space`). Use them from a game's launch options in Steam or another launcher: `MANGOHUD=1 %command%` shows an overlay with FPS and frame times, `gamemoderun %command%` gives the game CPU priority, and `gamescope -f -- %command%` runs it in its own micro-compositor. Log out and back in after installing so GameMode can apply its priority boosts.

## Moonlight (Game streaming from a PC)

Install the [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) by selecting _Install > Gaming > Moonlight_ from the Omarchy menu (`Super + Space`), and you can stream games from a Windows PC running [Sunshine](https://app.lizardbyte.dev/Sunshine/).

If both machines are wired, the stream feels local. Set native resolution, 120Hz, and maximum bitrate, and you can play Windows-only games like Valorant or Call of Duty from your Omarchy desktop.

You can also turn an Omarchy machine into the host by running `omarchy install service sunshine`, which installs Sunshine and opens the Moonlight streaming ports for your LAN and Tailscale.

## Battle.net

Install [Battle.net](https://eu.shop.battle.net/en-us) by selecting _Install > Gaming > Battle.net_ from the Omarchy menu (`Super + Space`). This gives you titles like Diablo, Starcraft, and World of Warcraft as a standalone install running under GE-Proton — no Steam, Lutris, or Heroic needed.

Battle.net sizes itself to the scale of the monitor it's launched on. Wine only picks that up on a fresh start, so after changing your display scale or moving to a different monitor, exit Battle.net and launch it again.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Install [Lutris](https://lutris.net/) by selecting _Install > Gaming > Lutris_ from the Omarchy menu (`Super + Space`). Lutris is the way to play Windows games from stores like EA and Ubisoft Connect that don't have their own installer above.

Installation is a little janky and looks like nothing is happening at times — just be patient, it's working in the background.

## Heroic Launcher

Install the [Heroic Launcher](https://heroicgameslauncher.com/) by selecting _Install > Gaming > Heroic Launcher_ from the Omarchy menu (`Super + Space`). Heroic is an open-source launcher for games from GOG and Amazon Prime Gaming, and it can run your Epic Games library too.

Like Lutris, it can feel slow and janky while installing games. Give it time.
