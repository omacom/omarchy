# Mac 支援

## 適用於 Apple Silicon 的 Omarchy

Omarchy for Apple Silicon 是 Omacom 的官方解決方案，隨 Omarchy 4.5 首次發布。它會安裝在 macOS 旁邊，Mac 啟動時你可以在兩者之間選擇。

收到 Omarchy Mac 的相關通知了嗎？請前往[從 Omarchy Mac 轉移過來](#coming-from-omarchy-mac)。

它可在這些 Mac 上運行：

| Mac | 晶片 |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 及更新的 Mac 尚未支援。M4 支援正在 edge 頻道測試中，接下來就會推出。安裝程式在更改任何內容之前會先檢查你的 Mac。

在任何 Apple Silicon Mac 上，包括 M4 及更新機型，你都可以用 [Try Omarchy](https://github.com/omacom/try-omarchy) 在虛擬機器中運行 Omarchy。

### 你需要什麼

- macOS 15 Sequoia 或更新版本，以及管理員帳戶
- 供 Omarchy 使用的可用磁碟空間。安裝程式會建議一個大小，並讓你更改。
- Mac 的備份、電源和網際網路連線。安裝過程會下載數 GB 的資料。

### 安裝

你從 macOS 安裝。使用 [Homebrew](https://brew.sh) 安裝 Omarchy Installer：

```sh
brew install omacom/mac/omarchy
```

或從 [omarchy.org](https://omarchy.org/#install) 下載 Omarchy Installer 並開啟。

安裝程式會檢查你的 Mac、向你顯示計畫，並透過縮小 macOS 分割區為 Omarchy 騰出空間。macOS 仍會留在磁碟上，且不需要 USB 隨身碟。第一階段完成後，它會引導你在 macOS Recovery 中完成設定：關機、按住電源按鈕直到出現 "Loading startup options"、選擇 Omarchy，然後依照步驟操作。

首次啟動時，Omarchy 會要求你設定一個密碼來加密其磁碟。沒有復原金鑰：如果你忘了密碼，你的 Omarchy 檔案將無法復原。

之後要在 Omarchy 和 macOS 之間切換，請先關機，然後按住電源按鈕直到出現啟動選項，然後選擇其中一個。

### 從 Omarchy Mac 轉移過來

Omarchy Mac 現在是 Omarchy for Apple Silicon 的一部分，所有運行過它的 Mac 都受到支援。你目前的安裝會繼續運行，其系統套件仍會更新，但不會再收到 Omarchy 更新。沒有期限，也沒有就地升級：你要備份、移除舊安裝、全新安裝，然後還原。第 2 步到第 5 步在 macOS 中進行，所以重新啟動之前，請先在手機上開啟此頁面。

1. **從 Omarchy 備份，並備份到 Mac 之外。** 移除舊安裝會將其清除，而且 macOS 無法讀取 Omarchy 磁碟。將你的家目錄複製到外接硬碟或另一台電腦，包括 SSH 和 GPG 金鑰、瀏覽器設定檔和未推送的工作。使用 `pacman -Qqe > ~/packages.txt` 儲存你的套件清單。也請備份 macOS，因為移除和安裝都會調整其磁碟大小。
2. **在 macOS 中啟動你的 Mac。** 關機，按住電源按鈕直到出現啟動選項，然後選擇 macOS。
3. **安裝 Omarchy Installer**，如[安裝](#installing)所示。
4. **移除舊安裝。** 開啟 Omarchy Installer 並選擇 Installation > Remove Omarchy。它會顯示將刪除的內容，並將空間歸還給 macOS。如果它無法辨識你的安裝，它會停止且不更改磁碟。請在 [Discord](https://discord.gg/tXFUdasqhY) 尋求協助，不要手動刪除分割區，因為那可能會清除 macOS。
5. **安裝 Omarchy for Apple Silicon**，使用安裝程式進行安裝。
6. **還原你的檔案。** 一次一點地帶回你的設定，不要將整個 `~/.config` 複製並覆蓋新預設值，因為舊設定可能會覆蓋它們。

### 補充說明

- 在 M1 和 M2 MacBook 上，透過打開上蓋或按下電源按鈕從睡眠喚醒。
- Omarchy for Apple Silicon 和其他所有 Omarchy 機器一樣都有穩定頻道。在 Omarchy 選單的 _Update > Channel_ 下切換。
- 有問題或遇到困難：請在我們的 [Discord](https://discord.gg/tXFUdasqhY) 提問。

[安裝程式的 README](https://github.com/omacom/omarchy-mac-installer#readme) 涵蓋發布頻道、更新安裝程式和移除 Omarchy。

## Intel Mac

在一次簡單測試中，我們僅透過安裝 Omarchy，就在一台 2019 年 MacBook Pro 上獲得了 36% 的效能提升。

 ![macbook-omarchy](images/macbook-omarchy.webp)

### 在 Mac 上安裝 Omarchy

Omarchy 目前僅支援作為**唯一**安裝的作業系統。安裝過程中，硬碟將被清除，macOS 將不再可啟動。

之後你仍可透過 Internet Recovery 還原它，如果你想的話。

在這一部分，我們假設你已經看過[入門指南](02-getting-started.md)並準備好 USB 隨身碟。如果你還沒，現在就去做。

#### 停用 Secure Boot

為了啟動可開機 USB 以及作業系統，必須停用 Apple 的 Secure Boot。要停用它，請執行以下操作：

1. 關閉你的 Mac
2. 開啟它，並_立即_按住 Command-R，直到你看到載入畫面出現
3. 選擇你的使用者並在提示時輸入你的密碼
4. 進入復原畫面後，從選單列選擇 **Utilities > Startup Security Utility**
5. 在提示進行驗證時輸入你的密碼
6. 從 Secure Boot 選項中選擇 "No Security"
7. 從 External Boot 選項中選擇 "Allow booting from external or removable media"

#### 開始安裝

1. 插入 USB 隨身碟
2. 重新啟動你的 Mac，並_立即_按住 Option，直到你看到開機裝置畫面
3. 選擇橘色的 EFI Boot 裝置
4. 依照[平常的安裝方式](02-getting-started.md)繼續

安裝程式會偵測 Mac 硬體並自動套用所需的修正：Broadcom Wi-Fi 驅動程式和韌體、配備 Broadcom 1570 的機器上的 FaceTime HD 相機驅動程式（其韌體會在 Mac 上線後從 Apple 下載，因為安裝程式可離線運作）、需要它的 MacBook 機型上的 SPI 鍵盤驅動程式，以及同樣這些機型的 NVMe 暫停修正。

### 已知限制

社群成員不斷努力解決這些挑戰，所以如果這些對你造成問題，請加入我們 [Discord](https://discord.gg/tXFUdasqhY) 的 #omarchy-on-other，看看是否有任何最新的解決方法。

#### FaceTime HD 相機

如果相機驅動程式在 Mac 休眠時載入，它會讓機器當機，所以會先將其卸載。當應用程式開啟相機時，它無法被卸載，所以休眠會被取消，並透過通知指出該應用程式的名稱：關閉它並再次休眠。這包括在電池電量危急時自動休眠，以及 suspend-then-hibernate，它會在暫停之前就被拒絕。一般的暫停會被驅動程式本身在相機開啟時拒絕，且不會有通知。

相機的韌體會從 Apple 下載，所以相機只有在 Mac 上線後才能運作。下載會在開機時開始，當問題出在網路時，每 15 分鐘重試一次；如果 Apple 的檔案已更改，它會停止並等待 Omarchy 更新。如果相機沒有出現，`journalctl -u facetimehd-firmware-fetcher` 會說明原因，`sudo systemctl restart facetimehd-firmware-fetcher` 會再次嘗試，而重新開機則會在下載已完成但相機仍未出現時載入驅動程式。

#### 配備 T1 晶片的裝置

Apple T1 晶片於 2016 年底推出，僅用於配備 Touch Bar 的第一代 MacBook Pro 機型。
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – 型號：A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – 型號：A1708
- MacBook Pro 15-inch (2016) – 型號：A1707

#### 已知問題

- Touch Bar 無法運作
- 聲音無法運作

#### 配備 T2 晶片的裝置

Apple T2 Security Chip 於 2017 年推出。T2 晶片隨著 2020 年開始轉向 Apple Silicon（M 系列晶片）而停產。

- iMac Pro (2017) – 型號：A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – 型號：A1989
- MacBook Pro 15-inch (2018) – 型號：A1990
- MacBook Air (Retina, 13-inch, 2018) – 型號：A1932
- Mac mini (2018) – 型號：A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – 型號：A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – 型號：A2178
- MacBook Pro 15-inch (2019) – 型號：A1990
- iMac (Retina 5K, 27-inch, 2020) – 型號：A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – 型號：A2265
- MacBook Pro 15-inch (2020) – 型號：A1990

在這些機型上，安裝程式會自動設定修補過的 `linux-t2` 核心、T2 音訊配置、Apple 的 Broadcom Wi-Fi/Bluetooth 韌體，以及透過 `t2fanrd` 進行風扇控制。Touch Bar 運行於核心內建的 Boot Camp 風格支援。

#### iMac Retina 5K (2017)

2017 年 27 吋 iMac 沒有 T2 晶片，所以安裝程式會像其他 Intel Mac 一樣設定它。

- iMac (Retina 5K, 27-inch, 2017) – 型號：A1419

#### 已知問題

- 顯示器無法以其原生 5120×2880 運行：面板由兩個圖塊組成，標準驅動程式僅能啟用其中一個
- 聲音無法運作
- 亮度控制沒有效果
- 睡眠會讓機器當機；只有重新開關機才能復原

適用於此機型的社群修補程式修復了顯示、聲音和亮度：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。
