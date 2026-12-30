# Mac 支援

Omarchy 可在兩種 Mac 上執行，但這兩種安裝方式幾乎沒有共通之處：

- **[Apple Silicon Mac](#omarchy-for-apple-silicon)**（M1、M2、M3 和 MacBook Neo）從 macOS 安裝，Omarchy 與 macOS 並存。
- **[Intel Mac](#intel-macs)** 像 PC 一樣從 USB 隨身碟安裝，Omarchy 會取代 macOS。

收到有關 Omarchy Mac 的通知？請前往[從 Omarchy Mac 轉移](#coming-from-omarchy-mac)。

## 適用於 Apple Silicon 的 Omarchy

適用於 Apple Silicon 的 Omarchy 是 Omacom 的官方解決方案。它會安裝在 macOS 旁邊，Mac 啟動時你可以選擇要進入哪一個系統。

它可在下列 Mac 上執行：

| Mac | 晶片 |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 和更新的 Mac 尚未支援。M4 的支援正在 edge 頻道測試中，接下來就會推出。安裝程式在變更任何內容之前，會先檢查你的 Mac。

在任何 Apple Silicon Mac 上，包括 M4 和更新機型，你都可以使用 [Try Omarchy](https://github.com/omacom/try-omarchy) 在虛擬機器中執行 Omarchy。

### 所需條件

- macOS 15 Sequoia 或更新版本，以及管理者帳號
- 供 Omarchy 使用的可用磁碟空間。安裝程式會建議一個大小，並讓你自行變更。
- Mac 的備份、電源和網際網路連線。安裝過程會下載數 GB 的資料。

### 安裝

你從 macOS 進行安裝。macOS 會保留在磁碟上，不需要 USB 隨身碟。

1. 取得 Omarchy Installer。你可以透過 [Homebrew](https://brew.sh) 安裝它：

   ```sh
   brew install omacom/mac/omarchy
   ```

   或者從 [omarchy.org](https://omarchy.org/#install) 下載並開啟它。

2. 執行安裝程式。它會檢查你的 Mac、向你顯示計畫，並透過縮小 macOS 分割區來為 Omarchy 騰出空間。
3. 第一階段完成後，依照安裝程式的引導，在 macOS Recovery 中完成設定：關機、按住電源按鈕，直到出現「正在載入啟動選項」，選擇 Omarchy，然後依照步驟操作。
4. 首次開機時，選擇用來加密 Omarchy 磁碟的密碼。沒有復原金鑰：如果你忘記密碼，你的 Omarchy 檔案將無法復原。

### 在 Omarchy 和 macOS 之間切換

關機，然後按住電源按鈕，直到啟動選項出現，再選擇其中一個。

### 須知事項

- 在 M1 和 M2 MacBook 上，開啟上蓋或按下電源按鈕，即可從睡眠中喚醒。
- 新安裝會從 edge [頻道](47-updates.md#four-channels) 開始。和其他所有 Omarchy 機器一樣，也有穩定頻道：在 Omarchy 選單的 _Update > Channel_ 下切換。
- Apple Silicon Mac 上不提供休眠和 Secure Boot。
- 有疑問或遇到問題：請在 [Discord](https://discord.gg/tXFUdasqhY) 提問。

[安裝程式的 README](https://github.com/omacom/omarchy-mac-installer#readme) 說明了發行頻道、更新安裝程式和移除 Omarchy。

## Intel Mac

在一次簡單測試中，一台 2019 年 MacBook Pro 光是安裝 Omarchy，效能就提升了 36%。

![同一套測試套件在 macOS 上以 396 秒完成，在 Omarchy 上以 253 秒完成](images/macbook-omarchy.webp)

在 Intel Mac 上，Omarchy 必須是唯一安裝的作業系統。安裝過程中，磁碟機會被清除，macOS 將不再能開機。如果你願意，日後仍可透過 Internet Recovery 還原 macOS。

### 在 Intel Mac 上安裝

請先閱讀[安裝 Omarchy](02-getting-started.md)，並準備好裝有 x86 ISO 的 USB 隨身碟。接著有兩個 Mac 特有的部分：讓 Mac 從 USB 開機，以及從隨身碟啟動。

#### 1. 停用 Secure Boot

Apple 的 Secure Boot 必須關閉，才能從 USB 隨身碟和 Omarchy 本身開機：

1. 關閉你的 Mac。
2. 將它開機，並_立即_按住 `Cmd + R`，直到看到載入畫面出現。
3. 選擇你的使用者，並在出現提示時輸入你的密碼。
4. 進入復原畫面後，從選單列選擇 _工具程式 > 啟動安全性工具程式_。
5. 出現提示時，輸入你的密碼進行認證。
6. 從 Secure Boot 選項中選擇**無安全性**。
7. 從外部開機選項中選擇**允許從外部或可卸除式媒體開機**。

#### 2. 開始安裝

1. 插入 USB 隨身碟。
2. 重新啟動你的 Mac，並_立即_按住 `Option`，直到看到開機裝置畫面。
3. 選擇橘色的 EFI Boot 裝置。
4. 依照一般方式繼續[安裝](02-getting-started.md)。

安裝程式會偵測 Mac 硬體，並自動套用所需的修正：

- Broadcom Wi-Fi 驅動程式和韌體。
- 配備 Broadcom 1570 的機器上的 FaceTime HD 相機驅動程式。由於安裝程式在離線狀態下運作，Mac 連上網路後，會從 Apple 下載其韌體。
- 在需要它的 MacBook 機型上的 SPI 鍵盤驅動程式，以及這些相同機型的 NVMe 暫停修正。

### 哪些 Intel Mac 可以使用，效果如何

能否正常運作，主要取決於 Mac 配備哪一種 Apple 安全晶片。

| Mac | 型號 | 晶片 | 預期狀況 |
| --- | --- | --- | --- |
| MacBook Pro 13 吋（2016 年，兩個 Thunderbolt 3 連接埠） | A1706 | T1 | Touch Bar 和聲音無法運作 |
| MacBook Pro 13 吋（2016 年，四個 Thunderbolt 3 連接埠） | A1708 | T1 | Touch Bar 和聲音無法運作 |
| MacBook Pro 15 吋（2016 年） | A1707 | T1 | Touch Bar 和聲音無法運作 |
| iMac（Retina 5K，27 吋，2017 年） | A1419 | 無 | 請見[下方](#imac-retina-5k-2017) |
| iMac Pro（2017 年） | A1862 | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2018 年，四個 Thunderbolt 3 連接埠） | A1989 | T2 | 自動完成設定 |
| MacBook Pro 15 吋（2018 年） | A1990 | T2 | 自動完成設定 |
| MacBook Air（Retina，13 吋，2018 年） | A1932 | T2 | 自動完成設定 |
| Mac mini（2018 年） | A1998 | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2019 年，兩個 Thunderbolt 3 連接埠） | A2159 | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2019 年，四個 Thunderbolt 3 連接埠） | A2178 | T2 | 自動完成設定 |
| MacBook Pro 15 吋（2019 年） | A1990 | T2 | 自動完成設定 |
| iMac（Retina 5K，27 吋，2020 年） | A2115 (iMac20,1 and iMac20,2) | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2020 年，兩個 Thunderbolt 3 連接埠） | A2265 | T2 | 自動完成設定 |
| MacBook Pro 15 吋（2020 年） | A1990 | T2 | 自動完成設定 |

T1 晶片僅用於 2016 年末推出的第一代配備 Touch Bar 的 MacBook Pro 機型。T2 晶片於 2017 年接續推出，一直用到 2020 年轉換到 Apple Silicon 為止。

在 T2 機型上，安裝程式會自動設定修補過的 `linux-t2` 核心、T2 音訊設定、Apple 的 Broadcom Wi-Fi/Bluetooth 韌體，以及透過 `t2fanrd` 進行的風扇控制。Touch Bar 使用核心內建的 Boot Camp 風格支援來運作。

社群持續致力於修補剩下的缺口，所以如果其中某個問題對你造成困擾，請加入 [Discord](https://discord.gg/tXFUdasqhY) 的 #omarchy-on-other，看看是否有最新的修正方法。

#### iMac Retina 5K（2017 年）

2017 年的 27 吋 iMac 沒有 T2 晶片，因此安裝程式會像對待其他 Intel Mac 一樣設定它。它有這些已知問題：

- 顯示器無法以其原生 5120×2880 解析度運作：面板由兩個區塊組成，標準驅動程式只會點亮其中一個。
- 聲音無法運作。
- 亮度控制沒有效果。
- 睡眠會讓機器當機，只能斷電重開才能復原。

適用於此機型的社群修補程式可修正顯示、聲音和亮度：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。

### FaceTime HD 相機

關於 Intel Mac 上的內建相機，有兩件事要知道：

**只有在 Mac 連過網路後才能運作。** 相機的韌體是從 Apple 下載的。下載會在開機時開始，如果問題出在網路上，每 15 分鐘會重試一次；如果 Apple 的檔案已變更，它就會停止並等待 Omarchy 更新。如果相機沒有出現：

| 指令 | 作用 |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | 說明下載失敗的原因 |
| `sudo systemctl restart facetimehd-firmware-fetcher` | 再次嘗試下載 |

如果下載已完成，但相機仍然沒有出現，請重新開機以載入驅動程式。

**休眠前先關閉相機應用程式。** 如果相機驅動程式在 Mac 休眠時已載入，它會讓機器當機，因此 Omarchy 會先將它卸載，而當應用程式正在使用相機時，它無法被卸載。在這種情況下，休眠會被取消，並透過通知指出該應用程式：關閉它，然後再次休眠。這包括在電池電量危急時自動休眠，以及先暫停後休眠，後者會在暫停之前就被拒絕。一般的暫停則是當相機開啟時，由驅動程式本身直接拒絕，不會發出通知。

## 從 Omarchy Mac 轉移

Omarchy Mac，也就是先前適用於 Apple Silicon Mac 的 Omarchy，現在已併入適用於 Apple Silicon 的 Omarchy，所有曾執行它的 Mac 都受到支援。你目前的安裝會繼續運作，其系統套件仍會更新，但不會再收到 Omarchy 更新。

沒有期限，也沒有就地升級：你要備份、移除舊安裝、全新安裝，然後還原。步驟 2 到 5 在 macOS 中進行，因此在重新啟動之前，先在手機上開啟此頁面。

1. **從 Omarchy 備份，並將備份存放在 Mac 之外。** 移除舊安裝會將它抹除，而 macOS 無法讀取 Omarchy 磁碟。將你的家目錄複製到外接磁碟機或另一台電腦，包括 SSH 和 GPG 金鑰、瀏覽器個人檔案和尚未推送的工作。使用 `pacman -Qqe > ~/packages.txt` 儲存你的套件清單。也請備份 macOS，因為移除和安裝都會調整其磁碟大小。
2. **在 macOS 中啟動你的 Mac。** 關機，按住電源按鈕，直到啟動選項出現，然後選擇 macOS。
3. **安裝 Omarchy Installer**，如[安裝](#installing)所示。
4. **移除舊安裝。** 開啟 Omarchy Installer 並選擇 _Installation > Remove Omarchy_。它會顯示將刪除的內容，並將空間歸還給 macOS。如果它無法辨識你的安裝，它會停止，且不變更磁碟。請在 [Discord](https://discord.gg/tXFUdasqhY) 尋求協助，而不是手動刪除分割區，因為那可能會抹除 macOS。
5. **使用安裝程式安裝適用於 Apple Silicon 的 Omarchy**。
6. **還原你的檔案。** 逐項將你的設定帶回來，而不是將 `~/.config` 全部複製並覆蓋新預設值，因為舊設定可能會覆蓋它們。
