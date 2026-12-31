# 支援的硬體與虛擬機器

在搭載 Intel 或 AMD 處理器的 PC 上，你可以按照 [安裝 Omarchy](02-getting-started.md) 所述，使用 x86 ISO 安裝 Omarchy。本章涵蓋其餘所有內容：Omarchy 支援的 ARM 機器與 Mac、如何在虛擬機器中試用它，以及將它推得更遠的社群專案。

## 支援的機器

| 機器 | 如何安裝 | 備註 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3，以及 MacBook Neo） | 從 macOS 安裝，與 macOS 並存 | 請參閱 [適用於 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac | x86 ISO | 取代 macOS。請參閱 [Intel Mac](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark 筆電 | ARM ISO | 請參閱[下方](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | 請參閱[下方](#nvidia-dgx-spark) |
| Snapdragon 筆電 | Snapdragon ISO | 請參閱[下方](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 與最高 1440p 的顯示器 |

### NVIDIA RTX Spark 筆電

ASUS ProArt P14 與 Dell XPS 16 Creator Edition 均獲得完整支援。請按照 [安裝 Omarchy](02-getting-started.md) 所述，使用 ARM ISO 安裝。

請先更新筆電的韌體：在預發布版韌體上，NVIDIA GPU 無法啟動，桌面會改由處理器繪製。

### NVIDIA DGX Spark

DGX Spark 能運行完整的 Omarchy 桌面，因此它既可以是你的日常電腦，也可以是運行[本地模型](32-ai.md#local-models)的機器。請使用 ARM ISO 安裝。這台機器已關閉暫停與休眠功能，請參閱[電源、睡眠與休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 筆電

請使用 Snapdragon ISO 安裝。Omarchy 會為你的機型安裝音效、電池與圖形韌體，因此即使是從未安裝過 Windows 的機器也能正常運作。

旗艦首選是 **ASUS Zenbook A14** 與 **Zenbook A16**，**Lenovo Yoga Slim 7x** 緊隨其後。所有已驗證的機型：

| 世代 | 機型 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI；Anduril BlueChip；ASUS Zenbook A14 (UX3407NA) 與 Zenbook A16；HP OmniBook Ultra 14 與 OmniBook X 14 (14-kr1)；Lenovo ThinkPad T14s Gen 7、Yoga Slim 7x Gen 11 (14Q8Y11) 與 IdeaPad Slim 5 (15Q8Y11)；Microsoft Surface Laptop 8（13.8" 與 15"）與 Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI；ASUS Zenbook A14 (UX3407QA/RA)、Zenbook 14 (UX3480QA)、Vivobook S 14、S 15 與 S 16，以及 ProArt PZ13；Dell XPS 13 9345（包含 Googlebook）與 Inspiron 14 5441；HP OmniBook X 14 (14-fe0)、OmniBook 5，以及 OmniBook 3 (14-hz0 與 16-bz0)；Lenovo Yoga Slim 7x (Gen 9, 14Q8X9)、ThinkPad T14s Gen 6、IdeaPad Slim 5x，以及 IdeaCentre Mini；Microsoft Surface Laptop 7（13.8" 與 15"）、Surface Pro 11，以及 Surface Pro 12-inch；Samsung Galaxy Book4 Edge 14" 與 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

更多資訊請參閱 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可透過 ARM ISO 運行 Omarchy，支援 Bluetooth 與最高 1440p 的顯示器。

## 虛擬機器

虛擬機器（VM）讓你能在目前使用的作業系統中試用 Omarchy，無需將任何東西安裝到你的磁碟上。

| 運行環境 | 方法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 可在任何搭載 macOS 15 或更新版本的 Apple Silicon Mac 上，於虛擬機器中運行 Omarchy，無需分割磁碟，也無需在 macOS 旁邊安裝任何東西 |
| VirtualBox | [你也可以在裡面運行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但效能可能不會太好 |
| 在 Windows 11 上使用 VMware Workstation | [也有人成功在裡面安裝 Omarchy](https://github.com/omacom/omarchy/discussions/572) |

你也可以在不安裝的情況下，在實體 PC 上試用 Omarchy：在安裝程式的歡迎畫面上按下 `Space`，如 [安裝 Omarchy](02-getting-started.md) 所述。

## 社群專案

這些是由社群成員製作的，不是 Omarchy 官方本身的作品。

### Steam Deck

Steam Deck 運行的是 Arch，這表示你可以在你的 Steam Deck 上運行 Omarchy。Altynbek Orumbayev 提供了[完整的安裝腳本與做法說明](https://github.com/aorumbayev/deckarchy)。是不是超酷的！

### NixOS

Omarchy 本質上就是 Arch + Hyprland，但 Henry Sipp 已將[這套設定的精髓移植到 NixOS](https://github.com/henrysipp/omarchy-nix)。所以如果你已經被 nix-pilled 了，這會是個不錯的起點。它不一定能一直跟上 Omarchy 的最新變更，但不管怎樣都還是相當酷！

## 其他機型！

如果你想讓 Omarchy 在這裡沒有涵蓋的配置上運行，歡迎加入 [社群 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 頻道。
