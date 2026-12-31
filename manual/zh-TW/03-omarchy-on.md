# 支援的硬體與虛擬機器

在搭載 Intel 或 AMD 處理器的 PC 上，你可以使用 x86 ISO 安裝 Omarchy，方法如 [安裝 Omarchy](02-getting-started.md) 所述。本章涵蓋其餘所有內容：Omarchy 支援的 ARM 機器和 Mac、如何在虛擬機器中試用它，以及將它進一步發展的社群專案。

## 支援的機器

| 機器 | 安裝方式 | 備註 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3 和 MacBook Neo） | 從 macOS 安裝，與 macOS 並存 | 請參閱 [適用於 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac | x86 ISO | 取代 macOS。請參閱 [Intel Mac](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark 筆電 | ARM ISO | 請參閱[下方](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | 請參閱[下方](#nvidia-dgx-spark) |
| Snapdragon 筆電 | Snapdragon ISO | 請參閱[下方](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 和最高 1440p 的顯示器 |

### NVIDIA RTX Spark 筆電

ASUS ProArt P14 和 Dell XPS 16 Creator Edition 均獲得完整支援。使用 ARM ISO 安裝，方法如 [安裝 Omarchy](02-getting-started.md) 所述。

先更新筆電的韌體：在預發行版韌體上，NVIDIA GPU 無法啟動，桌面會改由處理器繪製。

### NVIDIA DGX Spark

DGX Spark 能執行完整的 Omarchy 桌面，所以它既可以當你的日常電腦，也可以當作執行[本機模型](32-ai.md#local-models)的機器。使用 ARM ISO 安裝。這台機器已關閉暫停和休眠，請參閱[電源、睡眠與休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 筆電

使用 Snapdragon ISO 安裝。Omarchy 會為你的型號安裝音效、電池和顯示韌體，所以即使在一台從未安裝過 Windows 的機器上也能運作。

旗艦首選是 **ASUS Zenbook A14** 和 **Zenbook A16**，緊追在後的是 **Lenovo Yoga Slim 7x**。所有已驗證的型號：

| 世代 | 型號 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) 和 Zenbook A16; HP OmniBook Ultra 14 和 OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 和 Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" 和 15") 和 Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, 和 S 16, 和 ProArt PZ13; Dell XPS 13 9345 (包含 Googlebook) 和 Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, 和 OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, 和 IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" 和 15"), Surface Pro 11, 和 Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" 和 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

更多資訊請參閱 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可透過 ARM ISO 執行 Omarchy，支援 Bluetooth 和最高 1440p 的顯示器。

## 虛擬機器

虛擬機器 (VM) 讓你可以在目前使用的作業系統裡試用 Omarchy，不必把任何東西安裝到硬碟上。

| 在哪裡 | 方式 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 可在任何搭載 macOS 15 或更新版本的 Apple Silicon Mac 上，在虛擬機器中執行 Omarchy，不需要分割磁碟，也不用在 macOS 旁邊安裝任何東西 |
| VirtualBox | [你也可以在裡面執行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但效能可能不太好 |
| Windows 11 上的 VMware Workstation | [Omarchy 也曾在裡面成功設定](https://github.com/omacom/omarchy/discussions/572) |

你也可以在真實的 PC 上試用 Omarchy 而不用安裝它：在安裝程式的歡迎畫面按下 `Space`，方法如 [安裝 Omarchy](02-getting-started.md) 所述。

## 社群專案

這些是由社群成員製作的，不是 Omarchy 本身製作的。

### Steam Deck

Steam Deck 執行的是 Arch，這表示你可以在你的 Steam Deck 上執行 Omarchy。Altynbek Orumbayev 提供了 [完整的設定腳本和做法說明](https://github.com/aorumbayev/deckarchy)。這是不是超酷！

### NixOS

Omarchy 說到底就是 Arch + Hyprland，但 Henry Sipp 已經 [把這套設定的精髓移植到 NixOS](https://github.com/henrysipp/omarchy-nix)。所以如果你已經被 nix 洗腦了，這裡就是個不錯的起點。它不一定會跟上 Omarchy 最新的變更，但仍然相當酷！

## 其他情況！

如果你正試著在這裡沒有涵蓋的設定上執行 Omarchy，歡迎加入 [社群 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 頻道。
