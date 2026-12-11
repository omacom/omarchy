# 支援的硬體與虛擬機器

在搭載 Intel 或 AMD 處理器的 PC 上，你可以按照 [安裝 Omarchy](02-getting-started.md) 的說明，使用 x86 ISO 安裝 Omarchy。本章涵蓋其他所有內容：Omarchy 支援的 ARM 機器與 Mac、如何在虛擬機器中試用它，以及將它更進一步的社群專案。

## 支援的機器

| 機器 | 如何安裝 | 備註 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3 以及 MacBook Neo） | 從 macOS 安裝，與 macOS 並存 | 請參閱 [適用於 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac | x86 ISO | 取代 macOS。請參閱 [Intel Mac](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark 筆電 | ARM ISO | 請參閱[下方](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | 請參閱[下方](#nvidia-dgx-spark) |
| Snapdragon 筆電 | Snapdragon ISO | 請參閱[下方](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 與最高 1440p 的顯示器 |

### NVIDIA RTX Spark 筆電

ASUS ProArt P14 與 Dell XPS 16 Creator Edition 皆受到完整支援。請按照 [安裝 Omarchy](02-getting-started.md) 中的說明，使用 ARM ISO 安裝。

請先更新筆電的韌體：在預發行韌體上，NVIDIA GPU 無法啟動，桌面會改由處理器繪製。

### NVIDIA DGX Spark

DGX Spark 可執行完整的 Omarchy 桌面，因此它既能當作你的日常電腦，也能當作執行[本機模型](32-ai.md#local-models)的主機。請使用 ARM ISO 安裝。這台機器的暫停與休眠功能已關閉，請參閱[電源、睡眠與休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 筆電

請使用 Snapdragon ISO 安裝。Omarchy 會為你的型號安裝音效、電池與顯示韌體，因此即使是從未安裝過 Windows 的機器也能運作。

| 支援程度 | 型號 |
| --- | --- |
| 支援最佳 | ASUS Zenbook A14 與 Zenbook A16 |
| 緊追在後 | Lenovo Yoga Slim 7x |
| 同樣可用 | ASUS Zenbook 14、Vivobook S 15 與 S 16，以及 ProArt PZ13；Lenovo IdeaPad Slim 5x 與 IdeaCentre Mini；Microsoft Surface Laptop 7、Surface Laptop 8 與 Surface Pro 11；HP OmniBook X 14 與 OmniBook 3；Acer Aspire 16 AI；Samsung Galaxy Book4 Edge 14；Anduril BlueChip |

更多資訊請參閱 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可透過 ARM ISO 執行 Omarchy，支援 Bluetooth 與最高 1440p 的顯示器。

## 虛擬機器

虛擬機器（VM）讓你可以在目前使用的作業系統裡試用 Omarchy，無需在硬碟上安裝任何東西。

| 環境 | 做法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 可在任何搭載 macOS 15 或更新版本的 Apple Silicon Mac 上，在虛擬機器中執行 Omarchy，無需分割磁碟，也無需在 macOS 旁額外安裝 |
| VirtualBox | [你也可以在裡面執行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但效能可能不會太好 |
| Windows 11 上的 VMware Workstation | [也有人成功在裡面安裝了 Omarchy](https://github.com/omacom/omarchy/discussions/572) |

你也可以在真實的 PC 上試用 Omarchy 而不實際安裝：在安裝程式的歡迎畫面按下 `Space`，詳情請參閱 [安裝 Omarchy](02-getting-started.md)。

## 社群專案

這些都是由社群成員製作的，不是 Omarchy 本身做的。

### Steam Deck

Steam Deck 執行的是 Arch，也就是說，你可以在你的 Steam Deck 上執行 Omarchy。Altynbek Orumbayev 提供了[完整的安裝腳本與做法說明](https://github.com/aorumbayev/deckarchy)。這有多酷啊！

### NixOS

Omarchy 其實就是 Arch + Hyprland，但 Henry Sipp 已經[把這套設定的精髓移植到了 NixOS](https://github.com/henrysipp/omarchy-nix)。所以如果你已經被 nix 洗腦了，這就是一個很好的起點。它不一定能一直跟上 Omarchy 最新的變更，但仍然相當酷！

## 其他情況！

如果你正試著讓 Omarchy 在本章未涵蓋的設定上執行，歡迎加入[社群 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 頻道。
