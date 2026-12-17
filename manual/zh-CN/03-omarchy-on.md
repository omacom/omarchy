# 支持的硬件与虚拟机

在配备 Intel 或 AMD 处理器的 PC 上，你可以按照 [安装 Omarchy](02-getting-started.md) 中的说明，使用 x86 ISO 安装 Omarchy。本章介绍其他所有情况：Omarchy 支持的 ARM 机器和 Mac、如何在虚拟机中试用它，以及将它推向更远的社区项目。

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

ASUS ProArt P14 和 Dell XPS 16 Creator Edition 均受完整支持。按照 [安装 Omarchy](02-getting-started.md) 中的说明，使用 ARM ISO 安装。

先更新笔记本电脑的固件：在预发布版固件上，NVIDIA GPU 无法启动，桌面会改由处理器绘制。

### NVIDIA DGX Spark

DGX Spark 可以运行完整的 Omarchy 桌面，因此它既可以作为你的日常电脑，也可以作为运行[本地模型](32-ai.md#local-models) 的机器。使用 ARM ISO 安装。这台机器上已关闭挂起和休眠，参见[电源、睡眠和休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 笔记本电脑

使用 Snapdragon ISO 安装。Omarchy 会为你的机型安装声音、电池和图形固件，因此即使是一台从未安装过 Windows 的机器，它也能正常工作。

| 支持程度 | 机型 |
| --- | --- |
| 支持最好 | ASUS Zenbook A14 和 Zenbook A16 |
| 紧随其后 | Lenovo Yoga Slim 7x |
| 同样可用 | ASUS Zenbook 14、Vivobook S 15 和 S 16，以及 ProArt PZ13；Lenovo IdeaPad Slim 5x 和 IdeaCentre Mini；Microsoft Surface Laptop 7、Surface Laptop 8 和 Surface Pro 11；HP OmniBook X 14 和 OmniBook 3；Acer Aspire 16 AI；Samsung Galaxy Book4 Edge 14；Anduril BlueChip |

更多信息参见 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可以通过 ARM ISO 运行 Omarchy，支持 Bluetooth 和最高 1440p 的显示器。

## 虚拟机

虚拟机（VM）让你可以在已经运行的操作系统里面试用 Omarchy，无需向你的磁盘安装任何东西。

| 在哪里 | 如何操作 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 可以在任何运行 macOS 15 或更新版本的 Apple Silicon Mac 上，在虚拟机中运行 Omarchy，无需分区，也无需在 macOS 旁边安装任何东西 |
| VirtualBox | [你也可以在里面运行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但性能大概不会很好 |
| Windows 11 上的 VMware Workstation | [也有人已经在里面成功设置了 Omarchy](https://github.com/omacom/omarchy/discussions/572) |

你也可以在一台真正的 PC 上试用 Omarchy 而不安装它：在安装程序的欢迎屏幕上按 `Space`，如 [安装 Omarchy](02-getting-started.md) 中所述。

## 社区项目

这些项目由社区成员制作，而不是由 Omarchy 本身制作。

### Steam Deck

Steam Deck 运行在 Arch 上，这意味着你可以在你的 Steam Deck 上运行 Omarchy。Altynbek Orumbayev 有[一份完整的设置脚本和操作方法说明](https://github.com/aorumbayev/deckarchy)。这也太酷了吧！

### NixOS

Omarchy 本质上就是 Arch + Hyprland，但 Henry Sipp 已经[将这套配置的精髓移植到了 NixOS](https://github.com/henrysipp/omarchy-nix)。所以，如果你已经被 Nix 洗脑了，这里是一个很好的起点。它可能会、也可能不会跟上 Omarchy 最新的变化，但无论如何，它都相当酷！

## 还有其他情况！

如果你正试图在本文未涵盖的配置上运行 Omarchy，请加入[社区 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 频道。
