# 游戏

Omarchy 不只是为了 _pRoDUcTiVItY_，也是为了娱乐，还有什么比玩游戏更快乐呢？多亏了 Valve 在 [Proton 兼容层](https://en.wikipedia.org/wiki/Proton_(software)) 上令人难以置信的工作，它让 Windows 游戏能在 Linux 上运行，现在这里有数以万计可玩的现代游戏。哦，你知道吗，[Steam Deck](https://store.steampowered.com/steamdeck/) 实际上运行的是 Arch！

每个游戏安装程序都位于 Omarchy 菜单（`Super + Space`）的 _Install > Gaming_ 下，而 _Remove > Gaming_ 可以卸载其中任何一个。安装完成后，你只需在那里输入它的名称即可启动它，和其他任何应用一样。

| 安装程序 | 用途 | 机器 |
| --- | --- | --- |
| [Steam](#steam) | 你的 Steam 游戏库，Windows 游戏通过 Proton 运行 | 全部 |
| [Epic Games](#epic-games) | Epic Games Launcher，包括 Fortnite | 仅 x86 |
| [Battle.net](#battlenet) | Diablo、Starcraft、World of Warcraft | 仅 x86 |
| [Lutris](#lutris-windows-games) | 来自 EA 和 Ubisoft Connect 等商店的 Windows 游戏 | 仅 x86 |
| [Heroic Launcher](#heroic-launcher) | GOG、Amazon Prime Gaming 以及你的 Epic 游戏库 | 仅 x86 |
| [RetroArch](#retroarch) | 经典系统的模拟 | 全部 |
| [Minecraft](#minecraft) | Minecraft | 仅 x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | 来自 Microsoft 的云串流 | 全部 |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | 来自 NVIDIA 的云串流 | 仅 x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | 从你自己的游戏 PC 串流 | 全部 |
| [Xbox Controllers](#xbox-controllers) | 修复无法配对的无线手柄 | 全部 |

当游戏处于焦点状态时，鼠标光标会让开：静止几秒钟后它会隐藏，当你移动鼠标时又会回来。用手柄玩时很方便。

## Steam

通过 _Install > Gaming > Steam_ 安装 [Steam](https://store.steampowered.com/)。

请注意，Steam 可能需要 10-20 秒才能启动，而且它不会提供任何正在加载的视觉反馈。

![在 Omarchy 上运行的 Steam 商店](images/gaming-steam.webp)

## Epic Games

通过 _Install > Gaming > Epic Games_ 安装 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 在 Epic 的 Linux 测试版中可在 Omarchy 上运行，适用于已设置 Secure Boot 的 Intel 和 AMD PC：

1. 设置 [Secure Boot](49-security.md#secure-boot)。
2. 安装 Epic Games Launcher，登录，然后安装 Fortnite。
3. 启动 Fortnite，并按照任何 Easy Anti-Cheat 提示操作。

锦标赛在 Linux 测试版中尚不可用。请参阅 [Epic 的 Linux 测试版 FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## Battle.net

通过 _Install > Gaming > Battle.net_ 安装 [Battle.net](https://eu.shop.battle.net/en-us)。这让你可以获得 Diablo、Starcraft 和 World of Warcraft 等游戏，作为在 GE-Proton（Proton 的社区构建版）下运行的独立安装，因此不需要 Steam、Lutris 或 Heroic。

![通过 Battle.net 运行的 StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

通过 _Install > Gaming > Lutris_ 安装 [Lutris](https://lutris.net/)。Lutris 是游玩来自 EA 和 Ubisoft Connect 等商店的 Windows 游戏的方式，这些商店在这里没有自己的安装程序。

安装过程有点粗糙，有时看起来像是什么都没发生。耐心一点，它正在后台工作。

## Heroic Launcher

通过 _Install > Gaming > Heroic Launcher_ 安装 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一个开源启动器，用于来自 GOG 和 Amazon Prime Gaming 的游戏，它也可以运行你的 Epic Games 游戏库。

和 Lutris 一样，它在安装游戏时可能感觉缓慢而粗糙。给它一点时间。

## RetroArch

通过 _Install > Gaming > RetroArch_ 安装 [RetroArch](https://www.retroarch.com/)。它附带了完整的 libretro 核心集（模拟器本身），因此涵盖了所有经典系统。

RetroArch 已完全预配置了精美的 CRT Royale 着色器，带来完美的复古外观。它的菜单是像素艺术风格的日落，覆盖在霓虹网格之上，以你当前主题的颜色绘制，一旦你扫描了 ROM，每个游戏旁边就会有盒装封面图。切换主题后，下次启动 RetroArch 时菜单会随之变化。

开始使用：

1. 将你的 BIOS 文件放入 `~/Games/bios`，将你的 ROM 放入 `~/Games/roms`。
2. 按 `Super + Space` 并输入 `retro` 来启动 RetroArch。
3. 扫描 `~/Games/roms` 目录，你就可以开始玩了。

你还可以通过 _Install > Gaming > RetroArch Game Launcher_ 为喜欢的游戏在 Omarchy 菜单中创建自己的条目，它让你选择一个核心和一个 ROM，并直接从 `Super + Space` 进入游戏。

![在 RetroArch 中运行并带有 CRT 滤镜的街机游戏](images/gaming-retroarch.webp)

## Minecraft

通过 _Install > Gaming > Minecraft_ 安装 Minecraft。

和 Steam 一样，登录或启动后可能需要一段时间才会出现下一个屏幕，而且在等待期间你不会得到任何反馈。

![Minecraft 启动器](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

通过 _Install > Gaming > Xbox Cloud Gaming_ 安装 Xbox Cloud Gaming Web 应用。它“只是”该服务的一个 Web 应用，但启动很快，在 1080p 下运行出色。

在提供该服务的地区，Fortnite 可使用 Microsoft 帐户免费串流，而带有云游戏功能的 Game Pass 套餐则开放了其余的游戏目录。

![Xbox Cloud Gaming 游戏库](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

通过 _Install > Gaming > NVIDIA GeForce NOW_ 安装云游戏服务 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。这是游玩那些无法在 Linux 上原生运行的游戏的另一个好方法。

![NVIDIA GeForce NOW 游戏库](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

通过 _Install > Gaming > Moonlight_ 安装 [Moonlight 客户端](https://github.com/moonlight-stream/moonlight-qt)，你可以从运行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流游戏。

如果两台机器都使用有线连接，串流感觉就像在本地一样。设置原生分辨率、120Hz 和最高比特率，你就可以从 Omarchy 桌面游玩 Valorant 或 Call of Duty 等仅限 Windows 的游戏。

你还可以通过运行 `omarchy install service sunshine` 将一台 Omarchy 机器变成主机，它会安装 Sunshine，并为你的 LAN 和 Tailscale 打开 Moonlight 串流端口。

## 配备双 GPU 的笔记本电脑

一些游戏笔记本电脑，如 ASUS ROG Zephyrus G14，同时配备了省电的集成 GPU 和用于游戏的独立 GPU。在这些机器上，Omarchy 菜单在 _Trigger > Hardware_（`Super + Ctrl + H`）下有一个开关：

- _Switch to iGPU_ 仅使用集成 GPU，并保持独立 GPU 关闭。这是适合电池续航的选项。
- _Switch to dGPU_ 返回混合模式，其中独立 GPU 可用于游戏。

只会显示你当前未处于的那个模式。选择它会要求你确认，然后重新启动，因为该更改只在全新启动时生效。第一次使用时，它还会安装执行切换的 `supergfxctl` 工具。

从终端运行 `omarchy device gpu hybrid` 效果相同。在只有单个 GPU 的机器上，该条目根本不会出现在菜单中。

## Xbox Controllers

Xbox 手柄开箱即用。用 USB 线缆插入一个，或者通过 Bluetooth 配对（`Super + Ctrl + B`）。

如果无线手柄在配对后持续闪烁，请运行 _Install > Gaming > Xbox Controllers_（如果那里有的话），然后取消记住该手柄并重新配对。其他 Bluetooth 设备可能也需要重新配对。

如果你安装了另一个内核，或者阻止了 Omarchy 内核更新，_Install > Gaming > Xbox Controllers_ 会添加仅在 [Secure Boot](49-security.md#secure-boot) 关闭时才有效的 Bluetooth 支持。要切换到已签名的驱动程序，请恢复为仅使用 Omarchy 的内核，让它更新，然后运行 `omarchy install gaming xbox-controllers`。
