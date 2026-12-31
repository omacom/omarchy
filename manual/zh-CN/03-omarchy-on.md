# 支持的硬件与虚拟机

在搭载 Intel 或 AMD 处理器的 PC 上，你可以按照 [安装 Omarchy](02-getting-started.md) 中的说明使用 x86 ISO 安装 Omarchy。本章介绍其他所有情况：Omarchy 支持的 ARM 机器和 Mac、如何在虚拟机中试用它，以及将它推向更远的社区项目。

## 支持的机器

| 机器 | 如何安装 | 备注 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3 和 MacBook Neo） | 从 macOS 安装，与 macOS 并存 | 参见 [适用于 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac | x86 ISO | 替换 macOS。参见 [Intel Mac](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark 笔记本电脑 | ARM ISO | 参见[下文](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | 参见[下文](#nvidia-dgx-spark) |
| Snapdragon 笔记本电脑 | Snapdragon ISO | 参见[下文](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | 支持 Bluetooth 和最高 1440p 的显示器 |

### NVIDIA RTX Spark 笔记本电脑

ASUS ProArt P14 和 Dell XPS 16 Creator Edition 均得到完整支持。按照 [安装 Omarchy](02-getting-started.md) 中的说明使用 ARM ISO 安装。

请先更新笔记本电脑的固件：在预发布固件上，NVIDIA GPU 无法启动，桌面将改由处理器绘制。

### NVIDIA DGX Spark

DGX Spark 可以运行完整的 Omarchy 桌面，因此它既可以作为你的日常电脑，也可以作为运行[本地模型](32-ai.md#local-models) 的机器。使用 ARM ISO 安装。此机器上已关闭挂起和休眠，参见 [电源、睡眠与休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 笔记本电脑

使用 Snapdragon ISO 安装。Omarchy 会为你的机型安装声音、电池和图形固件，因此即使在一台从未安装过 Windows 的机器上也能正常工作。

旗舰之选是 **ASUS Zenbook A14** 和 **Zenbook A16**，紧随其后的是 **Lenovo Yoga Slim 7x**。所有已验证的机型：

| 代际 | 机型 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI；Anduril BlueChip；ASUS Zenbook A14 (UX3407NA) 和 Zenbook A16；HP OmniBook Ultra 14 和 OmniBook X 14 (14-kr1)；Lenovo ThinkPad T14s Gen 7 和 Yoga Slim 7 (14Q8Y11)；Microsoft Surface Laptop 8（13.8" 和 15"）和 Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI；ASUS Zenbook A14 (UX3407QA/RA)、Zenbook 14 (UX3480QA)、Vivobook S 14、S 15 和 S 16，以及 ProArt PZ13；Dell XPS 13 9345（包括 Googlebook）和 Inspiron 14 5441；HP OmniBook X 14 (14-fe0)、OmniBook 5 和 OmniBook 3；Lenovo Yoga Slim 7x、ThinkPad T14s Gen 6、IdeaPad Slim 5x 和 IdeaCentre Mini；Microsoft Surface Laptop 7（13.8" 和 15"）、Surface Pro 11 和 Surface Pro 12-inch；Samsung Galaxy Book4 Edge 14" 和 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

更多信息参见 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可以通过 ARM ISO 运行 Omarchy，支持 Bluetooth 和最高 1440p 的显示器。

## 虚拟机

虚拟机 (VM) 让你可以在已经运行的操作系统内试用 Omarchy，而无需向磁盘安装任何内容。

| 环境 | 方法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 可在任何运行 macOS 15 或更新版本的 Apple Silicon Mac 上，在虚拟机中运行 Omarchy，无需分区，也无需在 macOS 旁安装任何内容 |
| VirtualBox | [你也可以在里面运行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但性能可能不会太好 |
| Windows 11 上的 VMware Workstation | [Omarchy 也曾在里面成功设置](https://github.com/omacom/omarchy/discussions/572) |

你也可以在一台真实的 PC 上试用 Omarchy 而无需安装它：在安装程序的欢迎屏幕上按 `Space`，如 [安装 Omarchy](02-getting-started.md) 中所述。

## 社区项目

这些项目由社区成员制作，并非由 Omarchy 本身制作。

### Steam Deck

Steam Deck 运行在 Arch 上，这意味着你可以在 Steam Deck 上运行 Omarchy。Altynbek Orumbayev 提供了一份[完整的设置脚本和操作方法说明](https://github.com/aorumbayev/deckarchy)。这也太酷了！

### NixOS

Omarchy 本质上是 Arch + Hyprland，但 Henry Sipp 已经[将这套配置的精髓移植到了 NixOS](https://github.com/henrysipp/omarchy-nix)。所以如果你已经被 nix 洗脑了，这是一个很好的起点。它可能会也可能不会与 Omarchy 的最新变化保持同步，但无论如何都相当酷！

## 其他情况！

如果你正在尝试在本文未涵盖的配置上运行 Omarchy，请加入[社区 Discord](https://discord.gg/tXFUdasqhY) 中的 #omarchy-on-other 频道。
