# 游戏

Omarchy 不只是用来搞 _pRoDUcTiVItY_ 的，它也是用来找乐子的，而还有什么比打游戏更快乐？Omarchy 内置了一整套游戏选项——Steam 和 RetroArch 用于原生与复古游戏，Epic Games Launcher、Battle.net、Lutris 和 Heroic 用于非 Steam 商店，Moonlight 用于 PC 串流，Xbox Cloud Gaming + NVIDIA GeForce NOW 用于云游戏，另外还有常青树 Minecraft。

多亏了 Valve 在 [Proton 兼容层](https://en.wikipedia.org/wiki/Proton_(software)) 上了不起的工作，如今 Linux 上已经有数以万计的现代游戏可以玩。哦，你知道吗，[Steam Deck](https://store.steampowered.com/steamdeck/) 实际上运行的就是 Arch！

所有游戏安装程序都位于 Omarchy 菜单（`Super + Space`）的 _安装 > 游戏_ 下。如果你想撤销某个安装，请使用 _移除 > 游戏_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 仅在 x86 机器上提供。

当游戏获得焦点时，鼠标光标会让到一边：静止几秒后它会隐藏，当你移动鼠标时它会重新出现。用手柄玩游戏时这很方便。

## Steam

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Steam_ 来安装 [Steam](https://store.steampowered.com/)。

安装完成后，你就可以用 `Super + Space` 启动 Steam 了。

请注意，Steam 可能需要 10-20 秒才能启动，而且它不会提供任何正在加载的视觉反馈。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Epic Games_ 来安装 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 可在 Omarchy 上通过 Epic 的 Linux beta 运行，适用于已设置 Secure Boot 的 Intel 和 AMD PC：

1. 设置 [Secure Boot](48-security.md#secure-boot)。
2. 安装 Epic Games Launcher，登录，然后安装 Fortnite。
3. 启动 Fortnite，并按照任何 Easy Anti-Cheat 提示操作。

锦标赛目前在 Linux beta 中尚不可用。参见 [Epic 的 Linux beta 常见问题解答](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## RetroArch

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > RetroArch_ 来安装 [RetroArch](https://www.retroarch.com/)。它附带了完整的 libretro 核心集，因此所有经典系统都涵盖了。

RetroArch 已完全预配置了精美的 CRT Royale 着色器，带来完美的复古观感。它的菜单是霓虹网格上的像素艺术日落，采用你当前主题的颜色绘制，扫描 ROM 后，每个游戏旁边都会显示盒装封面图。切换主题后，下次启动 RetroArch 时菜单会随之变化。

开始使用：

1. 将你的 BIOS 文件放入 `~/Games/bios`，将你的 ROM 放入 `~/Games/roms`。
2. 使用 `Super + Space` 并输入 `retro` 来启动 RetroArch。
3. 扫描 `~/Games/roms` 目录，你就可以开始玩了。

你还可以通过 _安装 > 游戏 > RetroArch Game Launcher_ 为喜欢的游戏在应用启动器中创建它自己的条目，它可以让你选择一个核心和一个 ROM，并直接从 `Super + Space` 跳进游戏。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Xbox Cloud Gaming_ 来安装 Xbox Cloud Gaming 网页应用。它“只是”该服务的一个网页应用，但启动很快，在 1080p 下运行效果极佳。

在提供该服务的地区，Fortnite 可使用 Microsoft 账户免费串流，而带有云游戏功能的 Game Pass 方案则可解锁其余的游戏目录。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > NVIDIA GeForce NOW_ 来安装云游戏服务 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。这是游玩那些无法在 Linux 上原生运行的游戏的又一绝佳方式。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Minecraft_ 来安装 Minecraft。

与 Steam 一样，请注意，登录或启动后可能需要一段时间才会出现下一个画面，而且等待期间你不会得到任何反馈。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox 手柄开箱即用。用 USB 线缆插入一个，或者通过 Bluetooth（`Super + Ctrl + B`）配对。

如果无线手柄在配对后一直闪烁，请从 Omarchy 菜单（`Super + Space`）运行 _安装 > 游戏 > Xbox Controllers_（如果那里有的话），然后取消配对手柄并重新配对。其他 Bluetooth 设备可能也需要重新配对。

如果你安装了另一个内核，或者阻止了 Omarchy 内核更新，_安装 > 游戏 > Xbox Controllers_ 会添加 Bluetooth 支持，以便在 Secure Boot 关闭时使用。要切换回已签名的驱动程序，请恢复为仅使用 Omarchy 的内核，让它更新，然后运行 `omarchy install gaming xbox-controllers`。

## 游戏工具

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Gaming Tools_，一次性安装 MangoHud、Gamescope 和 GameMode。在 Steam 或其他启动器中从游戏的启动选项使用它们：`MANGOHUD=1 %command%` 会显示包含 FPS 和帧时间的叠加层，`gamemoderun %command%` 会赋予游戏 CPU 优先级，而 `gamescope -f -- %command%` 会在它自己的微型合成器中运行游戏。安装后请注销并重新登录，以便 GameMode 应用其优先级提升。

## Moonlight（从 PC 串流游戏）

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Moonlight_ 来安装 [Moonlight 客户端](https://github.com/moonlight-stream/moonlight-qt)，你就可以从运行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流游戏了。

如果两台机器都是有线连接，串流感觉就像在本地一样。设置原生分辨率、120Hz 和最高码率，你就能从 Omarchy 桌面游玩 Valorant 或 Call of Duty 这类仅限 Windows 的游戏。

你也可以通过运行 `omarchy install service sunshine` 将一台 Omarchy 机器变成主机，它会安装 Sunshine，并为你的 LAN 和 Tailscale 打开 Moonlight 串流端口。

## Battle.net

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Battle.net_ 来安装 [Battle.net](https://eu.shop.battle.net/en-us)。这能让你以独立安装形式游玩 Diablo、Starcraft 和 World of Warcraft 等游戏，运行于 GE-Proton 之下——无需 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windows 游戏）

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Lutris_ 来安装 [Lutris](https://lutris.net/)。Lutris 是游玩来自 EA 和 Ubisoft Connect 等商店的 Windows 游戏的方式，这些商店在上面没有自己的安装程序。

安装过程有点拉胯，有时看起来像是什么都没在发生——耐心点，它正在后台工作。

## Heroic Launcher

通过从 Omarchy 菜单（`Super + Space`）中选择 _安装 > 游戏 > Heroic Launcher_ 来安装 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一个开源启动器，用于来自 GOG 和 Amazon Prime Gaming 的游戏，它也能运行你的 Epic Games 游戏库。

与 Lutris 一样，它在安装游戏时会感觉缓慢而卡顿。给它一点时间。
