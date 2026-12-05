# Gaming

Omarchy isn't just for _pRoDUcTiVItY_, it's also for having fun, and what's more fun than gaming? Thanks to Valve's incredible work on [the Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)), which lets Windows games run on Linux, there are now tens of thousands of playable modern games here. Oh, and did you know that the [Steam Deck](https://store.steampowered.com/steamdeck/) actually runs Arch!

Every gaming installer lives under _Install > Gaming_ in the Omarchy menu (`Super + Space`), and _Remove > Gaming_ undoes any of them. Once installed, you start each one by typing its name there, like any other app.

| Installer | What it's for | Machines |
| --- | --- | --- |
| [Steam](#steam) | Your Steam library, with Windows games running through Proton | All |
| [Epic Games](#epic-games) | The Epic Games Launcher, including Fortnite | x86 only |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 only |
| [Lutris](#lutris-windows-games) | Windows games from stores like EA and Ubisoft Connect | x86 only |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, and your Epic library | x86 only |
| [RetroArch](#retroarch) | Emulation of the classic systems | All |
| [Minecraft](#minecraft) | Minecraft | x86 only |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloud streaming from Microsoft | All |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloud streaming from NVIDIA | x86 only |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming from your own gaming PC | All |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, and GameMode | All |
| [Xbox Controllers](#xbox-controllers) | A fix for wireless controllers that won't pair | All |

While a game has focus, the mouse cursor gets out of the way: it hides after a couple of seconds of sitting still, and comes back when you move the mouse. Handy when you play with a controller.

## Steam

Install [Steam](https://store.steampowered.com/) with _Install > Gaming > Steam_.

Note that Steam can take 10-20 seconds to start up, and it's not going to provide any visual feedback that it's loading.

![The Steam store running on Omarchy](images/gaming-steam.webp)

## Epic Games

Install the [Epic Games Launcher](https://launcher.epicgames.com/) with _Install > Gaming > Epic Games_.

### Fortnite

Fortnite runs on Omarchy in Epic's Linux beta, on Intel and AMD PCs with Secure Boot set up:

1. Set up [Secure Boot](49-security.md#secure-boot).
2. Install the Epic Games Launcher, sign in, and install Fortnite.
3. Start Fortnite and follow any Easy Anti-Cheat prompts.

Tournaments aren't available in the Linux beta yet. See [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Install [Battle.net](https://eu.shop.battle.net/en-us) with _Install > Gaming > Battle.net_. This gives you titles like Diablo, Starcraft, and World of Warcraft as a standalone install running under GE-Proton (a community build of Proton), so no Steam, Lutris, or Heroic is needed.

![StarCraft running through Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows games)

Install [Lutris](https://lutris.net/) with _Install > Gaming > Lutris_. Lutris is the way to play Windows games from stores like EA and Ubisoft Connect that don't have their own installer here.

Installation is a little janky and looks like nothing is happening at times. Just be patient, it's working in the background.

## Heroic Launcher

Install the [Heroic Launcher](https://heroicgameslauncher.com/) with _Install > Gaming > Heroic Launcher_. Heroic is an open-source launcher for games from GOG and Amazon Prime Gaming, and it can run your Epic Games library too.

Like Lutris, it can feel slow and janky while installing games. Give it time.

## RetroArch

Install [RetroArch](https://www.retroarch.com/) with _Install > Gaming > RetroArch_. It comes with the full set of libretro cores (the emulators themselves), so all the classic systems are covered.

RetroArch is fully preconfigured with the beautiful CRT Royale shader for that perfect retro look. Its menu is a pixel-art sunset over a neon grid, drawn in the colors of your current theme, with box art next to each game once you've scanned your ROMs. Switch themes and the menu follows the next time you start RetroArch.

To get going:

1. Drop your BIOS files into `~/Games/bios` and your ROMs into `~/Games/roms`.
2. Launch RetroArch by pressing `Super + Space` and typing `retro`.
3. Scan the `~/Games/roms` directory and you're ready to play.

You can also give a favorite game its own entry in the Omarchy menu with _Install > Gaming > RetroArch Game Launcher_, which lets you pick a core and a ROM, and jump straight into the game from `Super + Space`.

![An arcade game running in RetroArch with a CRT filter](images/gaming-retroarch.webp)

## Minecraft

Install Minecraft with _Install > Gaming > Minecraft_.

Like Steam, it can take a while after logging in or starting up for the next screen to appear, and you're not going to get any feedback while you're waiting.

![The Minecraft launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Install the Xbox Cloud Gaming web app with _Install > Gaming > Xbox Cloud Gaming_. It's "just" a web app for the service, but it's quick to start and runs great at 1080p.

Where the service is available, Fortnite streams for free with a Microsoft account, and Game Pass plans with cloud play open up the rest of the catalog.

![The Xbox Cloud Gaming library](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Install the cloud-gaming service [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) with _Install > Gaming > NVIDIA GeForce NOW_. Another great way to play titles that aren't available natively on Linux.

![The NVIDIA GeForce NOW game library](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

Install the [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) with _Install > Gaming > Moonlight_, and you can stream games from a Windows PC running [Sunshine](https://app.lizardbyte.dev/Sunshine/).

If both machines are wired, the stream feels local. Set native resolution, 120Hz, and maximum bitrate, and you can play Windows-only games like Valorant or Call of Duty from your Omarchy desktop.

You can also turn an Omarchy machine into the host by running `omarchy install service sunshine`, which installs Sunshine and opens the Moonlight streaming ports for your LAN and Tailscale.

## Gaming Tools

Install MangoHud, Gamescope, and GameMode in one go with _Install > Gaming > Gaming Tools_. You use them from a game's launch options in Steam or another launcher:

| Launch option | What it does |
| --- | --- |
| `MANGOHUD=1 %command%` | Shows an overlay with FPS and frame times |
| `gamemoderun %command%` | Gives the game CPU priority |
| `gamescope -f -- %command%` | Runs the game full screen in its own small compositor, isolated from the desktop |

Log out and back in after installing so GameMode can apply its priority boosts.

## Laptops with two GPUs

Some gaming laptops, like the ASUS ROG Zephyrus G14, have both a power-sipping integrated GPU and a dedicated one for games. On those, the Omarchy menu has a switch under _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ uses the integrated GPU only, and keeps the dedicated one off. That's the one for battery life.
- _Switch to dGPU_ goes back to hybrid mode, where the dedicated GPU is available for games.

Only the one you're not in is shown. Picking it asks you to confirm, then reboots, since the change only takes effect on a fresh start. The first time, it also installs the `supergfxctl` tool that does the switching.

From a terminal, `omarchy device gpu hybrid` does the same. On a machine with one GPU, the entry isn't in the menu at all.

## Xbox Controllers

Xbox controllers just work. Plug one in with a USB cable, or pair it over Bluetooth (`Super + Ctrl + B`).

Note that installing _Install > Gaming > Xbox Controllers_ turns on Bluetooth device privacy and restarts the Bluetooth service. Any Bluetooth devices you've already paired — a mouse, headphones, a keyboard — may stop connecting until you forget and pair them again.

If a wireless controller keeps flashing after pairing, run _Install > Gaming > Xbox Controllers_ if it's there, then forget the controller and pair it again.

If you've installed another kernel or held Omarchy's kernel back from updates, _Install > Gaming > Xbox Controllers_ adds Bluetooth support that only works with [Secure Boot](49-security.md#secure-boot) off. To switch to the signed driver, go back to just Omarchy's kernel, let it update, then run `omarchy install gaming xbox-controllers`.
