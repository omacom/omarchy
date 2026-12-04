# 游戏

Omarchy 不只是用来搞 _pRoDUcTiVItY_ 的，它也能用来找乐子，而还有什么比打游戏更快乐呢？Omarchy 自带一整套游戏选项——Steam 和 RetroArch 用于原生与复古游戏，Epic Games Launcher、Battle.net、Lutris 和 Heroic 用于非 Steam 商店，Moonlight 用于 PC 串流，Xbox Cloud Gaming + NVIDIA GeForce NOW 用于云游戏，还有常青的 Minecraft。

得益于 Valve 在 [Proton 兼容层](https://en.wikipedia.org/wiki/Proton_(software)) 上出色的工作，现在 Linux 上已有数以万计可玩的现代游戏。哦，你知道吗，[Steam Deck](https://store.steampowered.com/steamdeck/) 实际上运行的就是 Arch！

所有游戏安装程序都位于 Omarchy 菜单（`Super + Space`）的 _Install > Gaming_ 下。如果你想撤销某个安装，请使用 _Remove > Gaming_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 仅在 x86 机器上提供。

当游戏获得焦点时，鼠标光标会主动让路：静止几秒后它会隐藏，移动鼠标时又会回来。用手柄玩游戏时非常方便。

## Steam

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Steam_ 来安装 [Steam](https://store.steampowered.com/)。

安装完成后，你就可以用 `Super + Space` 启动 Steam 了。

请注意，Steam 启动可能需要 10-20 秒，而且在加载期间不会提供任何视觉反馈。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Epic Games_ 来安装 [Epic Games Launcher](https://launcher.epicgames.com/)。这是 Epic 自家的原生 Linux 启动器，仍处于预览阶段，首次有 Windows 游戏需要时，它会自行设置 Proton。依赖反作弊的游戏，如 Fortnite，目前还无法在 Linux 上运行。

## RetroArch

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > RetroArch_ 来安装 [RetroArch](https://www.retroarch.com/)。它附带完整的 libretro 核心集，因此所有经典系统都涵盖在内。

RetroArch 已完全预配置了精美的 CRT Royale 着色器，带来完美的复古外观。

开始方法：

1. 将你的 BIOS 文件放入 `~/Games/bios`，将 ROM 放入 `~/Games/roms`。
2. 用 `Super + Space` 并输入 `retro` 启动 RetroArch。
3. 扫描 `~/Games/roms` 目录，你就可以开始玩了。

你还可以用 _Install > Gaming > RetroArch Game Launcher_ 为喜欢的游戏在应用启动器中添加专属条目，它可以让你选择核心和 ROM，并直接从 `Super + Space` 进入游戏。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Xbox Cloud Gaming_ 来安装 Xbox Cloud Gaming 网页应用。它“只是”该服务的一个网页应用，但启动快，在 1080p 下运行出色。

如果你已经有 Xbox Game Pass，这是玩 Fortnite 以及其他无法在 Linux 上原生运行的游戏的好办法。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > NVIDIA GeForce NOW_ 来安装云游戏服务 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。这是玩那些无法在 Linux 上原生获得的游戏的另一个好办法。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Minecraft_ 来安装 Minecraft。

与 Steam 一样，请注意，登录或启动后，下一屏出现可能需要一段时间，等待期间你不会得到任何反馈。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox 手柄

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Xbox Controllers_ 来安装对 Bluetooth Xbox 手柄的支持。通过 Bluetooth（`Super + Ctrl + B`）配对手柄，它们就能在你所有游戏中使用。如果你只是用 USB-C 线缆有线连接手柄，就不需要这个。

## Moonlight (从 PC 串流游戏)

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Moonlight_ 来安装 [Moonlight 客户端](https://github.com/moonlight-stream/moonlight-qt)，你可以从运行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流游戏。

如果你的 Omarchy 机器和远程游戏 PC 都是有线连接，体验与本地游玩无异。将分辨率调到原生，刷新率设为 120Hz，码率拉满——这是 Linux 上玩 Fortnite 等竞技射击游戏的最佳方式。

你还可以运行 `omarchy install service sunshine` 将 Omarchy 机器变成主机，该命令会安装 Sunshine，并为你的 LAN 和 Tailscale 开放 Moonlight 串流端口。

## Battle.net

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Battle.net_ 来安装 [Battle.net](https://eu.shop.battle.net/en-us)。这让你可以独立安装 Diablo、Starcraft 和 World of Warcraft 等游戏，运行于 GE-Proton 之下——无需 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows 游戏)

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Lutris_ 来安装 [Lutris](https://lutris.net/)。Lutris 是玩 EA 和 Ubisoft Connect 等商店的 Windows 游戏的方式，这些商店在上文没有自己的安装程序。

安装过程有点卡顿，有时看起来像是什么都没发生——请耐心等待，它正在后台工作。

## Heroic Launcher

通过从 Omarchy 菜单（`Super + Space`）选择 _Install > Gaming > Heroic Launcher_ 来安装 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是开源启动器，用于 GOG 和 Amazon Prime Gaming 的游戏，它也可以运行你的 Epic Games 游戏库。

与 Lutris 一样，它在安装游戏时可能感觉缓慢又卡顿。给它一点时间。
