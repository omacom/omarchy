# 支持的硬件与虚拟机

在搭载 Intel 或 AMD 处理器的 PC 上，你可以按照 [安装 Omarchy](02-getting-started.md) 中的说明，使用 x86 ISO 安装 Omarchy。本章介绍其余所有内容：Omarchy 支持的 ARM 机器和 Mac，以及如何在虚拟机中试用它。

## 支持的机器

| 机器 | 安装方式 | 备注 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3 和 MacBook Neo） | 从 macOS 安装，与 macOS 并存 | 参阅 [适用于 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac | x86 ISO | 替换 macOS。参阅 [Intel Mac](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark 笔记本电脑 | ARM ISO | 参阅[下文](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | 参阅[下文](#nvidia-dgx-spark) |
| Snapdragon 笔记本电脑 | Snapdragon ISO | 参阅[下文](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 和最高 1440p 的显示器 |

### NVIDIA RTX Spark 笔记本电脑

ASUS ProArt P14 和 Dell XPS 16 Creator Edition 已获得完整支持。按照 [安装 Omarchy](02-getting-started.md) 中的说明，使用 ARM ISO 安装。我们正在努力，争取尽快让 MSI、Lenovo 和 HP 的 RTX Spark 机器也获得认证。

先更新笔记本电脑的固件：在预发布固件上，NVIDIA GPU 无法启动，桌面会改由处理器绘制。

### NVIDIA DGX Spark

DGX Spark 可以运行完整的 Omarchy 桌面，因此它既能用作你的日常电脑，也能用作运行[本地模型](32-ai.md#local-models)的机器。使用 ARM ISO 安装。这台机器上已关闭挂起和休眠，参阅[电源、睡眠和休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 笔记本电脑

使用 Snapdragon ISO 安装。Omarchy 会为你的型号安装声音、电池和图形固件，因此即使在一台从未安装过 Windows 的机器上也能正常工作。

旗舰之选是 **ASUS Zenbook A14** 和 **Zenbook A16**，以及 **Lenovo Yoga Slim 7x**。所有已验证型号：

| 代系 | 型号 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI；Anduril BlueChip；ASUS Zenbook A14 (UX3407NA) 和 Zenbook A16；HP OmniBook Ultra 14 和 OmniBook X 14 (14-kr1)；Lenovo ThinkPad T14s Gen 7、Yoga Slim 7x Gen 11 (14Q8Y11) 和 IdeaPad Slim 5 (15Q8Y11)；Microsoft Surface Laptop 8 (13.8" 和 15") 和 Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI；ASUS Zenbook A14 (UX3407QA/RA)、Zenbook 14 (UX3480QA)、Vivobook S 14、S 15 和 S 16，以及 ProArt PZ13；Dell XPS 13 9345（包括 Googlebook）和 Inspiron 14 5441；HP OmniBook X 14 (14-fe0)、OmniBook 5 和 OmniBook 3 (14-hz0 和 16-bz0)；Lenovo Yoga Slim 7x (Gen 9, 14Q8X9)、ThinkPad T14s Gen 6、IdeaPad Slim 5x 和 IdeaCentre Mini；Microsoft Surface Laptop 7 (13.8" 和 15")、Surface Pro 11 和 Surface Pro 12-inch；Samsung Galaxy Book4 Edge 14" 和 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

更多信息参阅 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可通过 ARM ISO 运行 Omarchy，支持 Bluetooth 和最高 1440p 的显示器。

## 虚拟机

虚拟机（VM）让你可以在当前运行的操作系统内试用 Omarchy，无需在磁盘上安装任何东西。

| 在哪里 | 方法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 可在任何运行 macOS 15 或更高版本的 Apple Silicon Mac 上，在虚拟机中运行 Omarchy，无需分区，也无需在 macOS 旁边安装任何东西 |
| VirtualBox | [你也可以在里面运行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但性能可能不会太好 |
| Windows 11 上的 VMware Workstation | [也有人在里面成功设置了 Omarchy](https://github.com/omacom/omarchy/discussions/572) |

已经在用 Omarchy 了？Omamox 可以在其中运行更多 Omarchy 机器，无论是试用新东西，还是给 agent 一台属于它自己的电脑，都很方便。使用 `omarchy pkg add omamox` 安装它，然后运行 `omarchy vm open`。

你也可以不安装就在真实 PC 上试用 Omarchy：在安装程序的欢迎界面按 `Space`，具体如 [安装 Omarchy](02-getting-started.md) 中所述。

## 其他情况！

如果你正试图让 Omarchy 在这里未涵盖的配置上运行，请加入[社区 Discord](https://discord.gg/tXFUdasqhY)上的 #omarchy-on-other 频道。
