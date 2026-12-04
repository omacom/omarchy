# 游戏

Omarchy 不只是为了 _pRoDUcTiVItY_，也是为了玩得开心，而还有什么比打游戏更开心的呢？Omarchy 自带一整套游戏选项——Steam 和 RetroArch 用于原生和复古游戏，Epic Games Launcher、Battle.net、Lutris 和 Heroic 用于非 Steam 商店，Moonlight 用于 PC 串流，Xbox Cloud Gaming + NVIDIA GeForce NOW 用于云游戏，另外还有常青的 Minecraft。

得益于 Valve 在 [Proton 兼容层](https://en.wikipedia.org/wiki/Proton_(software)) 上令人难以置信的工作，现在 Linux 上已经有数万款可玩的现代游戏了。哦，对了，你知道 [Steam Deck](https://store.steampowered.com/steamdeck/) 实际上运行的其实是 Arch 吗！

所有游戏安装程序都位于 Omarchy 菜单（`Super + Space`）的 _Install > Gaming_ 下面。如果你之后想撤销其中任何一个，就使用 _Remove > Gaming_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 仅在 x86 机器上提供。

当游戏获得焦点时，鼠标光标会让开：静止几秒后它就会隐藏，你一移动鼠标它又会回来。用手柄玩的时候特别方便。

## Steam

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Steam_ 来安装 [Steam](https://store.steampowered.com/)。

安装完成后，你就可以用 `Super + Space` 启动 Steam 了。

注意，Steam 启动可能需要 10-20 秒，而且它不会提供任何正在加载的视觉反馈。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Epic Games_ 来安装 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 通过 Epic 的 Linux 测试版在 Omarchy 上运行，适用于已设置 Secure Boot 的 Intel 和 AMD PC：

1. 设置 [Secure Boot](48-security.md#secure-boot)。
2. 安装 Epic Games Launcher，登录，然后安装 Fortnite。
3. 启动 Fortnite，并按照任何 Easy Anti-Cheat 提示进行操作。

锦标赛在 Linux 测试版中暂时还不可用。参见 [Epic 的 Linux 测试版 FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## RetroArch

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > RetroArch_ 来安装 [RetroArch](https://www.retroarch.com/)。它自带全套 libretro 核心，所以所有经典系统都涵盖了。

RetroArch 已经完整预配置了精美的 CRT Royale 着色器，带来完美的复古观感。它的菜单是一幅像素艺术风格的日落，落在霓虹网格之上，以你当前主题的配色绘制；当你扫描完你的 ROM 后，每个游戏旁边都会显示封面图。切换主题后，下次启动 RetroArch 时菜单也会跟着变。

开始使用：

1. 把你的 BIOS 文件放进 `~/Games/bios`，把你的 ROM 放进 `~/Games/roms`。
2. 用 `Super + Space` 并输入 `retro` 来启动 RetroArch。
3. 扫描 `~/Games/roms` 目录，就可以开始玩了。

你还可以用 _Install > Gaming > RetroArch Game Launcher_ 为喜欢的游戏在应用启动器里单独创建一个条目，它可以让你选择一个核心和一个 ROM，并直接从 `Super + Space` 进入游戏。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Xbox Cloud Gaming_ 来安装 Xbox Cloud Gaming 网页应用。它“只是”该服务的一个网页应用，但启动很快，在 1080p 下运行得非常好。

在提供该服务的地区，使用 Microsoft 账户就可以免费串流 Fortnite，而带有云游戏功能的 Game Pass 套餐则能解锁其余的游戏目录。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > NVIDIA GeForce NOW_ 来安装云游戏服务 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。这是玩那些无法在 Linux 上原生运行的游戏的又一种绝佳方式。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Minecraft_ 来安装 Minecraft。

和 Steam 一样，请注意，登录或启动后可能需要等一段时间才会出现下一个画面，而且等待期间你不会得到任何反馈。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox 手柄

Xbox 手柄即插即用。用 USB 线插上，或者通过 Bluetooth（`Super + Ctrl + B`）配对。

如果无线手柄配对后一直闪烁，就运行 Omarchy 菜单（`Super + Space`）中的 _Install > Gaming > Xbox Controllers_（如果那里有的话），然后取消配对该手柄并重新配对。其他 Bluetooth 设备可能也需要重新配对。

如果你安装了另一个内核，或者阻止了 Omarchy 的内核更新，_Install > Gaming > Xbox Controllers_ 会添加在关闭 Secure Boot 时使用的 Bluetooth 支持。要切换到已签名的驱动程序，请恢复为仅使用 Omarchy 的内核，让它更新，然后运行 `omarchy install gaming xbox-controllers`。

## Moonlight（从 PC 串流游戏）

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Moonlight_ 来安装 [Moonlight 客户端](https://github.com/moonlight-stream/moonlight-qt)，你就可以从运行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流游戏了。

如果两台机器都用有线连接，串流的感觉就像在本地玩一样。设置原生分辨率、120Hz 和最高比特率，你就可以在 Omarchy 桌面上玩 Valorant 或 Call of Duty 这类仅限 Windows 的游戏了。

你也可以运行 `omarchy install service sunshine`，把一台 Omarchy 机器变成主机；这会安装 Sunshine，并为你的 LAN 和 Tailscale 打开 Moonlight 串流端口。

## Battle.net

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Battle.net_ 来安装 [Battle.net](https://eu.shop.battle.net/en-us)。这能让你以独立安装的方式玩到 Diablo、Starcraft 和 World of Warcraft 等游戏，它们运行在 GE-Proton 之下——不需要 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windows 游戏）

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Lutris_ 来安装 [Lutris](https://lutris.net/)。对于 EA 和 Ubisoft Connect 这类在上文没有自己安装程序的商店，Lutris 就是玩它们的 Windows 游戏的方法。

安装过程有点卡顿，有时看起来像是什么都没在发生——耐心点就行，它在后台工作着呢。

## Heroic Launcher

通过在 Omarchy 菜单（`Super + Space`）中选择 _Install > Gaming > Heroic Launcher_ 来安装 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一个开源启动器，用于玩 GOG 和 Amazon Prime Gaming 的游戏，它也可以运行你的 Epic Games 游戏库。

和 Lutris 一样，它在安装游戏时可能会感觉又慢又卡。给它点时间。
