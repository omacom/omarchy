# 在……上運行 Omarchy

### Apple Silicon Mac

適用於 Apple Silicon 的 Omarchy 可在 M1、M2 與 M3 Mac 以及 MacBook Neo 上運行，並與 macOS 並存安裝。請參閱 Mac 支援章節中的 [適用於 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

### 在 Mac 上試用 Omarchy

[試用 Omarchy](https://github.com/omacom/try-omarchy) 可在任何搭載 macOS 15 或更新版本的 Apple Silicon Mac 上，以虛擬機器運行 Omarchy，完全不用切割磁碟分割區，也不用在 macOS 旁邊安裝任何東西。

### NVIDIA RTX Spark 筆電

ASUS ProArt P14 與 Dell XPS 16 Creator Edition 均獲完整支援。請依照 [入門指南](02-getting-started.md)，使用 ARM ISO 安裝。請先更新筆電的韌體：若使用預發行版韌體，NVIDIA GPU 無法啟動，桌面會改由處理器繪製。

### NVIDIA DGX Spark

DGX Spark 可運行完整的 Omarchy 桌面，因此它既可以是你的日常電腦，也可以是一台執行 [本機模型](17-ai.md#local-models) 的機器。請使用 ARM ISO 安裝。

### Snapdragon 筆電

請使用 Snapdragon ISO 安裝。支援度最好的是 ASUS Zenbook A14 與 Zenbook A16，緊隨其後的是 Lenovo Yoga Slim 7x。這些也可以：ASUS Zenbook 14、Vivobook S 15 與 S 16，以及 ProArt PZ13；Lenovo IdeaPad Slim 5x 與 IdeaCentre Mini；Microsoft Surface Laptop 7、Surface Laptop 8 與 Surface Pro 11；HP OmniBook X 14 與 OmniBook 3；Acer Aspire 16 AI；Samsung Galaxy Book4 Edge 14；以及 Anduril BlueChip。更多資訊請見 [Are We ARM Yet?](https://arewearmyet.com/)。

Omarchy 會為你的機型安裝音效、電池與顯示韌體，因此即使機器從未安裝過 Windows，也能正常運作。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可透過 ARM ISO 運行 Omarchy，支援 Bluetooth，顯示器最高可達 1440p。

### VirtualBox

VirtualBox 是熱門的 VM 執行工具。[你也可以在裡面運行 Omarchy](https://github.com/omacom/omarchy/discussions/176)。但效能可能不會太好。

### VMware Workstation on Windows 11

這是另一個熱門的 Windows VM 執行工具。[也有人成功在裡面把 Omarchy 裝起來了](https://github.com/omacom/omarchy/discussions/572)。

### Steam Deck

Steam Deck 運行的是 Arch，也就是說，你可以在你的 Steam Deck 上運行 Omarchy。Altynbek Orumbayev 提供了 [完整的安裝腳本與具體做法說明](https://github.com/aorumbayev/deckarchy)。是不是超酷的！

### NixOS

Omarchy 其實就是 Arch + Hyprland，但 Henry Sipp 已將 [這套設定的精髓移植到 NixOS](https://github.com/henrysipp/omarchy-nix)。所以，如果你已經被 nix 洗腦了，這會是一個很好的起點。它不一定會一直跟上 Omarchy 的最新變更，但不管怎樣都相當酷！

### 其他裝置！

如果你正試著讓 Omarchy 在非預設的設定下運行，你應該加入 [我們的社群 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 頻道。
