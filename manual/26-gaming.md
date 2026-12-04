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

Install the [Epic Games Launcher](https://launcher.epicgames.com/) from _Install > Gaming > Epic Games_ in the Omarchy menu (`Super + Space`), or run `omarchy install gaming epic`. The native Linux launcher is in preview and sets up Proton automatically the first time a Windows game needs it. Fortnite's Linux beta works on supported x86_64 systems running Omarchy 4.6 or later with [Secure Boot](48-security.md#secure-boot) enabled.

### Fortnite

To install and play Fortnite on Omarchy:

1. Enable [Secure Boot](48-security.md#secure-boot) and confirm that `sudo omarchy boot secure status` passes all 14 checks.
2. Install the Epic Games Launcher from _Install > Gaming > Epic Games_ (or run `omarchy install gaming epic`), sign in, and install Fortnite.
3. Launch Fortnite and follow any Easy Anti-Cheat setup prompts. Easy Anti-Cheat Linux v2 uses a system service that runs only while Fortnite is open and installs no kernel module.

The Linux beta does not support tournaments. See [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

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

You can stream Fortnite with a free Microsoft account in supported regions, or stream titles from the cloud catalog with an eligible Game Pass subscription.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Install the cloud-gaming service [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) by selecting _Install > Gaming > NVIDIA GeForce NOW_ from the Omarchy menu (`Super + Space`). Another great way to play titles that aren't available natively on Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Install Minecraft by selecting _Install > Gaming > Minecraft_ from the Omarchy menu (`Super + Space`).

Like Steam, note that it can take a while after logging in or starting up for the next screen to appear, and you're not going to get any feedback while you're waiting.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox controllers work out of the box. Plug one in with a USB cable, or pair a wireless one in Bluetooth settings (`Super + Ctrl + B`), and games will pick it up. The Bluetooth driver comes prebuilt and signed for the `linux-omarchy` kernel (`linux-omarchy-xpadneo`), so it keeps working with [Secure Boot](48-security.md#secure-boot) on.

If a wireless controller keeps flashing after pairing, run _Install > Gaming > Xbox Controllers_ from the Omarchy menu (`Super + Space`) if it's available, then forget the controller and pair it again. That turns on the Bluetooth setting these controllers need to keep their pairing. It restarts Bluetooth, so connected devices drop for a moment, and other Bluetooth LE devices may need pairing again.

If you run another kernel instead of or beside `linux-omarchy`, or hold `linux-omarchy` back with `IgnorePkg`, _Install > Gaming > Xbox Controllers_ sets up the Bluetooth driver with DKMS instead, which Secure Boot can't load. Once `linux-omarchy` is your only kernel and nothing holds it back, run `omarchy install gaming xbox-controllers` to switch to the signed driver.

## Moonlight (Game streaming from a PC)

Install the [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) by selecting _Install > Gaming > Moonlight_ from the Omarchy menu (`Super + Space`), and you can stream games from a Windows PC running [Sunshine](https://app.lizardbyte.dev/Sunshine/).

If both your Omarchy machine and the remote gaming PC use wired Ethernet, the stream feels local. Set native resolution, 120Hz refresh, and maximum bitrate to play Windows-only anti-cheat games such as Valorant or Call of Duty from your Omarchy desktop.

You can also turn an Omarchy machine into the host by running `omarchy install service sunshine`, which installs Sunshine and opens the Moonlight streaming ports for your LAN and Tailscale.

## Battle.net

Install [Battle.net](https://eu.shop.battle.net/en-us) by selecting _Install > Gaming > Battle.net_ from the Omarchy menu (`Super + Space`). This gives you titles like Diablo, Starcraft, and World of Warcraft as a standalone install running under GE-Proton — no Steam, Lutris, or Heroic needed.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Install [Lutris](https://lutris.net/) by selecting _Install > Gaming > Lutris_ from the Omarchy menu (`Super + Space`). Lutris is the way to play Windows games from stores like EA and Ubisoft Connect that don't have their own installer above.

Installation is a little janky and looks like nothing is happening at times — just be patient, it's working in the background.

## Heroic Launcher

Install the [Heroic Launcher](https://heroicgameslauncher.com/) by selecting _Install > Gaming > Heroic Launcher_ from the Omarchy menu (`Super + Space`). Heroic is an open-source launcher for games from GOG and Amazon Prime Gaming, and it can run your Epic Games library too.

Like Lutris, it can feel slow and janky while installing games. Give it time.
