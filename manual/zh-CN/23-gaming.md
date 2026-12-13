# 游戏

Omarchy 不只是为了 _pRoDUcTiVItY_，也是为了娱乐，而还有什么比玩游戏更快乐呢？得益于 Valve 在 [Proton 兼容层](https://en.wikipedia.org/wiki/Proton_(software)) 上的出色工作，它让 Windows 游戏能在 Linux 上运行，现在这里有数以万计可玩的现代游戏。哦，你知道吗，[Steam Deck](https://store.steampowered.com/steamdeck/) 实际上运行的是 Arch！

所有游戏安装程序都位于 Omarchy 菜单（`Super + Space`）的 _安装 > 游戏_ 下，而 _移除 > 游戏_ 可以撤销其中任何一个。安装完成后，你只需像启动其他应用一样，在那里输入它的名称即可启动。

| 安装程序 | 用途 | 设备 |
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
| [游戏工具](#gaming-tools) | MangoHud、Gamescope 和 GameMode | 全部 |
| [Xbox 手柄](#xbox-controllers) | 修复无法配对的无线手柄 | 全部 |

当游戏获得焦点时，鼠标光标会让开：静止几秒钟后它会隐藏，当你移动鼠标时又会回来。用手柄玩游戏时很方便。

## Steam

通过 _安装 > 游戏 > Steam_ 安装 [Steam](https://store.steampowered.com/)。

请注意，Steam 启动可能需要 10-20 秒，而且它不会提供任何正在加载的视觉反馈。

![在 Omarchy 上运行的 Steam 商店](images/gaming-steam.webp)

## Epic Games

通过 _安装 > 游戏 > Epic Games_ 安装 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

在已设置 Secure Boot 的 Intel 和 AMD PC 上，Fortnite 可通过 Epic 的 Linux 测试版在 Omarchy 上运行：

1. 设置 [Secure Boot](49-security.md#secure-boot)。
2. 安装 Epic Games Launcher，登录，然后安装 Fortnite。
3. 启动 Fortnite，并按照任何 Easy Anti-Cheat 提示操作。

Linux 测试版暂时还不支持锦标赛。参见 [Epic 的 Linux 测试版常见问题解答](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## Battle.net

通过 _安装 > 游戏 > Battle.net_ 安装 [Battle.net](https://eu.shop.battle.net/en-us)。这会为你提供 Diablo、Starcraft 和 World of Warcraft 等游戏，作为在 GE-Proton（Proton 的社区构建版本）下运行的独立安装，因此不需要 Steam、Lutris 或 Heroic。

![通过 Battle.net 运行的 StarCraft](images/gaming-starcraft.webp)

## Lutris（Windows 游戏）

通过 _安装 > 游戏 > Lutris_ 安装 [Lutris](https://lutris.net/)。Lutris 是游玩来自 EA 和 Ubisoft Connect 等商店的 Windows 游戏的方式，这些商店在这里没有自己的安装程序。

安装过程有点粗糙，有时看起来像是什么都没发生。耐心一点，它正在后台工作。

## Heroic Launcher

通过 _安装 > 游戏 > Heroic Launcher_ 安装 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一个开源启动器，用于游玩来自 GOG 和 Amazon Prime Gaming 的游戏，它也可以运行你的 Epic Games 游戏库。

和 Lutris 一样，它在安装游戏时可能会感觉缓慢而粗糙。给它一点时间。

## RetroArch

通过 _安装 > 游戏 > RetroArch_ 安装 [RetroArch](https://www.retroarch.com/)。它附带完整的 libretro 核心集（即模拟器本身），因此涵盖了所有经典系统。

RetroArch 已完全预配置了精美的 CRT Royale 着色器，带来完美的复古外观。它的菜单是霓虹网格之上的像素艺术日落，采用你当前主题的颜色绘制，一旦你扫描了你的 ROM，每个游戏旁边都会显示封面图。切换主题后，下次启动 RetroArch 时菜单会随之变化。

开始使用：

1. 将你的 BIOS 文件放入 `~/Games/bios`，将你的 ROM 放入 `~/Games/roms`。
2. 按 `Super + Space` 并输入 `retro` 来启动 RetroArch。
3. 扫描 `~/Games/roms` 目录，你就可以开始玩了。

你还可以通过 _安装 > 游戏 > RetroArch Game Launcher_ 为喜欢的游戏在 Omarchy 菜单中添加专属条目，它让你选择一个核心和一个 ROM，并从 `Super + Space` 直接进入游戏。

![在 RetroArch 中运行并带有 CRT 滤镜的街机游戏](images/gaming-retroarch.webp)

## Minecraft

通过 _安装 > 游戏 > Minecraft_ 安装 Minecraft。

和 Steam 一样，登录或启动后可能需要一段时间才会出现下一个画面，而且等待期间你不会得到任何反馈。

![Minecraft 启动器](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

通过 _安装 > 游戏 > Xbox Cloud Gaming_ 安装 Xbox Cloud Gaming 网页应用。它“只是”该服务的一个网页应用，但启动迅速，并且在 1080p 下运行出色。

在提供该服务的地区，使用 Microsoft 账户可以免费串流 Fortnite，而带有云游戏功能的 Game Pass 方案则可解锁目录中的其余游戏。

![Xbox Cloud Gaming 游戏库](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

通过 _安装 > 游戏 > NVIDIA GeForce NOW_ 安装云游戏服务 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。这是游玩那些无法在 Linux 上原生运行的游戏的另一种绝佳方式。

![NVIDIA GeForce NOW 游戏库](images/gaming-geforce-now.webp)

## Moonlight（从 PC 串流游戏）

通过 _安装 > 游戏 > Moonlight_ 安装 [Moonlight 客户端](https://github.com/moonlight-stream/moonlight-qt)，你就可以从运行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流游戏。

如果两台机器都使用有线连接，串流感觉就像在本地一样。设置原生分辨率、120Hz 和最高比特率，你就可以从你的 Omarchy 桌面游玩 Valorant 或 Call of Duty 等仅限 Windows 的游戏。

你还可以通过运行 `omarchy install service sunshine` 将一台 Omarchy 机器变成主机，该命令会安装 Sunshine，并为你的 LAN 和 Tailscale 打开 Moonlight 串流端口。

## 游戏工具

通过 _安装 > 游戏 > 游戏工具_ 一次安装 MangoHud、Gamescope 和 GameMode。你可以在 Steam 或其他启动器中从游戏的启动选项使用它们：

| 启动选项 | 作用 |
| --- | --- |
| `MANGOHUD=1 %command%` | 显示带有 FPS 和帧时间的覆盖层 |
| `gamemoderun %command%` | 给予游戏 CPU 优先级 |
| `gamescope -f -- %command%` | 在其自己的小型合成器中全屏运行游戏，与桌面隔离 |

安装后注销并重新登录，以便 GameMode 应用其优先级提升。

## 配备双 GPU 的笔记本电脑

一些游戏笔记本电脑，如 ASUS ROG Zephyrus G14，同时配备省电的集成 GPU 和专用于游戏的独立 GPU。在这些机器上，Omarchy 菜单在 _触发 > 硬件_（`Super + Ctrl + H`）下有一个开关：

- _切换到 iGPU_ 仅使用集成 GPU，并保持独立 GPU 关闭。这是注重电池续航的选项。
- _切换到 dGPU_ 则回到混合模式，在该模式下独立 GPU 可用于游戏。

只会显示你当前不在的那个模式。选择它时，系统会要求你确认，然后重启，因为该更改只有在重新启动后才会生效。第一次使用时，它还会安装执行切换的 `supergfxctl` 工具。

在终端中，`omarchy device gpu hybrid` 具有相同作用。在只有一块 GPU 的机器上，该条目根本不会出现在菜单中。

## Xbox 手柄

Xbox 手柄开箱即用。用 USB 线缆插入一个，或者通过 Bluetooth（`Super + Ctrl + B`）配对。

如果无线手柄在配对后持续闪烁，如果 _安装 > 游戏 > Xbox 手柄_ 条目存在，就运行它，然后忘记该手柄并重新配对。其他 Bluetooth 设备可能也需要重新配对。

如果你安装了另一个内核，或者阻止了 Omarchy 的内核更新，_安装 > 游戏 > Xbox 手柄_ 会添加仅在关闭 [Secure Boot](49-security.md#secure-boot) 时才有效的 Bluetooth 支持。要切换到已签名的驱动程序，请恢复为仅使用 Omarchy 的内核，让它更新，然后运行 `omarchy install gaming xbox-controllers`。
