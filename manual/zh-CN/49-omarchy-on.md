# Omarchy 在……上运行

### Apple Silicon Mac

适用于 Apple Silicon 的 Omarchy 可在搭载 M1、M2 和 M3 的 Mac 以及 MacBook Neo 上运行，并可与 macOS 并存安装。请参阅 Mac 支持章节中的 [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon)。

### 在 Mac 上试用 Omarchy

[Try Omarchy](https://github.com/omacom/try-omarchy) 可在任何运行 macOS 15 或更高版本的 Apple Silicon Mac 上，在虚拟机中运行 Omarchy，无需分区，也无需在 macOS 旁边安装。

### NVIDIA RTX Spark 笔记本电脑

ASUS ProArt P14 和 Dell XPS 16 Creator Edition 均获得完整支持。请使用 ARM ISO 安装，方法见[入门指南](02-getting-started.md)。请先更新笔记本电脑的固件：在预发布固件上，NVIDIA GPU 无法启动，桌面将改由处理器绘制。

### NVIDIA DGX Spark

DGX Spark 可运行完整的 Omarchy 桌面，因此它既可以作为你的日常电脑，也可以作为运行[本地模型](17-ai.md#local-models)的盒子。请使用 ARM ISO 安装。

### Snapdragon 笔记本电脑

请使用 Snapdragon ISO 安装。ASUS Zenbook A14 和 Zenbook A16 支持得最好，Lenovo Yoga Slim 7x 紧随其后。这些也可以运行：ASUS Zenbook 14、Vivobook S 15 和 S 16 以及 ProArt PZ13；Lenovo IdeaPad Slim 5x 和 IdeaCentre Mini；Microsoft Surface Laptop 7、Surface Laptop 8 和 Surface Pro 11；HP OmniBook X 14 和 OmniBook 3；Acer Aspire 16 AI；Samsung Galaxy Book4 Edge 14；以及 Anduril BlueChip。更多信息请参阅 [Are We ARM Yet?](https://arewearmyet.com/)。

Omarchy 会为你的机型安装声音、电池和图形固件，因此即使是从未安装过 Windows 的机器也能正常工作。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可通过 ARM ISO 运行 Omarchy，支持 Bluetooth 和最高 1440p 的显示屏。

### VirtualBox

VirtualBox 是一款流行的 VM 运行工具。[你也可以在里面运行 Omarchy](https://github.com/omacom/omarchy/discussions/176)。但性能可能不会太好。

### Windows 11 上的 VMware Workstation

另一款流行的 Windows VM 运行工具。[也有人已经在里面成功安装了 Omarchy](https://github.com/omacom/omarchy/discussions/572)。

### Steam Deck

Steam Deck 基于 Arch 运行，这意味着你可以在你的 Steam Deck 上运行 Omarchy。Altynbek Orumbayev 提供了[完整的设置脚本和操作方法说明](https://github.com/aorumbayev/deckarchy)。这也太酷了！

### NixOS

Omarchy 本质上就是 Arch + Hyprland，但 Henry Sipp 已经[将这套配置的精髓移植到了 NixOS](https://github.com/henrysipp/omarchy-nix)。所以如果你已经被 nix 俘获了，这是一个很好的起点。它可能会也可能不会跟上 Omarchy 的最新变化，但不管怎样都挺酷的！

### 其他设备！

如果你想让 Omarchy 在非默认配置上运行，你应该加入[我们的社区 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 频道。
