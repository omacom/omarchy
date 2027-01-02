# 支援的硬體與虛擬機器

在一台搭載 Intel 或 AMD 處理器的 PC 上，你可以按照 [安裝 Omarchy](02-getting-started.md) 的說明，使用 x86 ISO 安裝 Omarchy。本章涵蓋其餘所有情況：Omarchy 支援的 ARM 機器與 Mac，以及如何在虛擬機器中試用它。

## 支援的機器

| 機器 | 安裝方式 | 備註 |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, and the MacBook Neo) | 從 macOS 安裝，與 macOS 並存 | 請參閱 [Apple Silicon 版 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | 會取代 macOS。請參閱 [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptops | ARM ISO | 請參閱[下文](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | 請參閱[下文](#nvidia-dgx-spark) |
| Snapdragon laptops | Snapdragon ISO | 請參閱[下文](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 與最高 1440p 的顯示器 |

### NVIDIA RTX Spark 筆電

ASUS ProArt P14 與 Dell XPS 16 Creator Edition 均獲得完整支援。請使用 ARM ISO 安裝，方法如 [安裝 Omarchy](02-getting-started.md) 所述。我們也正在努力，讓 MSI、Lenovo 與 HP 的 RTX Spark 機器盡快通過認證。

請先更新筆電的韌體：在預發行版韌體上，NVIDIA GPU 無法啟動，桌面會改由處理器繪製。

### NVIDIA DGX Spark

DGX Spark 能執行完整的 Omarchy 桌面，因此它既可以是你的日常電腦，也可以是一台用來執行 [本機模型](32-ai.md#local-models) 的機器。請使用 ARM ISO 安裝。這台機器已停用暫停與休眠功能，請參閱[電源、睡眠與休眠](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)。

### Snapdragon 筆電

請使用 Snapdragon ISO 安裝。Omarchy 會為你的機型安裝音效、電池與圖形韌體，因此就算這台機器從未安裝過 Windows，也能正常運作。

旗艦首選是 **ASUS Zenbook A14** 與 **Zenbook A16**，以及 **Lenovo Yoga Slim 7x**。所有已驗證的機型如下：

| 世代 | 機型 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) 與 Zenbook A16; HP OmniBook Ultra 14 與 OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7、Yoga Slim 7x Gen 11 (14Q8Y11) 與 IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" 與 15") 與 Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA)、Zenbook 14 (UX3480QA)、Vivobook S 14、S 15 與 S 16，以及 ProArt PZ13; Dell XPS 13 9345 (including Googlebook) 與 Inspiron 14 5441; HP OmniBook X 14 (14-fe0)、OmniBook 5 與 OmniBook 3 (14-hz0 與 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9)、ThinkPad T14s Gen 6、IdeaPad Slim 5x 與 IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" 與 15")、Surface Pro 11 與 Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" 與 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

更多資訊請參閱 [Are We ARM Yet?](https://arewearmyet.com/)。

### Raspberry Pi 4

Raspberry Pi 4 Model B 可使用 ARM ISO 執行 Omarchy，支援 Bluetooth 與最高 1440p 的顯示器。

## 虛擬機器

虛擬機器（VM）能讓你在目前使用的作業系統裡試用 Omarchy，不必在磁碟上安裝任何東西。

| 環境 | 做法 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) 能在任何搭載 macOS 15 或更新版本的 Apple Silicon Mac 上，以虛擬機器執行 Omarchy，不需要分割磁碟，也不需要在 macOS 旁邊安裝任何東西 |
| VirtualBox | [你也可以在裡面執行 Omarchy](https://github.com/omacom/omarchy/discussions/176)，但效能可能不會太好 |
| VMware Workstation on Windows 11 | [Omarchy 也曾在裡面成功設定](https://github.com/omacom/omarchy/discussions/572) |

已經在用 Omarchy 了嗎？Omamox 能在裡面執行更多台 Omarchy 機器，很適合拿來試些東西，或是給 agent 一台專屬的電腦。請用 `omarchy pkg add omamox` 安裝，然後執行 `omarchy vm open`。

你也可以在一台真正的 PC 上試用 Omarchy，而不必安裝它：在安裝程式的歡迎畫面上按 `Space`，方法如 [安裝 Omarchy](02-getting-started.md) 所述。

## 其他機型！

如果你正試著在一種這裡未涵蓋的組態上執行 Omarchy，歡迎加入 [社群 Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other 頻道。
