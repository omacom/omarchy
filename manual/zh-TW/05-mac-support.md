# Mac 支援

Omarchy 可在兩種 Mac 上運作，但這兩種安裝方式幾乎沒有共通之處：

- **[Apple Silicon Mac](#omarchy-for-apple-silicon)**（M1、M2、M3 與 MacBook Neo）從 macOS 安裝，Omarchy 會與 macOS 並存。
- **[Intel Mac](#intel-macs)** 像 PC 一樣從 USB 隨身碟安裝，Omarchy 會取代 macOS。

收到有關 Omarchy Mac 的通知？請前往[從 Omarchy Mac 轉移](#coming-from-omarchy-mac)。

## Apple Silicon 版 Omarchy

Omarchy for Apple Silicon 是 Omacom 的官方解決方案。它會與 macOS 並存安裝，你可以在 Mac 啟動時選擇要使用哪一個。

它可在以下 Mac 上運作：

| Mac | 晶片 |
| --- | --- |
| MacBook Air | M1、M2、M3 |
| MacBook Pro | M1、M1 Pro、M1 Max、M2、M2 Pro、M2 Max、M3、M3 Pro、M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1、M2、M2 Pro |
| Mac Studio | M1 Max、M1 Ultra、M2 Max、M2 Ultra |
| iMac | M1、M3 |
| Mac Pro | M2 Ultra |

M4 與較新的 Mac 尚未支援。M4 支援目前正在 edge 頻道測試，接下來就會推出。安裝程式在變更任何內容之前會先檢查你的 Mac。

在任何 Apple Silicon Mac 上，包括 M4 與較新機型，你都可以用 [Try Omarchy](https://github.com/omacom/try-omarchy) 在虛擬機器中執行 Omarchy。

### 你需要的東西

- macOS 15 Sequoia 或更新版本，以及一個管理員帳戶
- 供 Omarchy 使用的可用磁碟空間。安裝程式會建議一個大小，並讓你自行變更。
- 你的 Mac 的備份、電源，以及網際網路連線。安裝過程會下載數 GB 的資料。

### 安裝

你從 macOS 進行安裝。macOS 會保留在磁碟上，不需要 USB 隨身碟。

1. 取得 Omarchy Installer。你可以用 [Homebrew](https://brew.sh) 安裝它：

   ```sh
   brew install omacom/mac/omarchy
   ```

   或從 [omarchy.org](https://omarchy.org/#install) 下載並開啟它。

2. 執行安裝程式。它會檢查你的 Mac、向你顯示計畫，並透過縮小 macOS 分割區來為 Omarchy 騰出空間。
3. 第一階段完成後，請依安裝程式的引導，在 macOS Recovery 中完成設定：關機，按住電源按鈕直到出現「Loading startup options」，選擇 Omarchy，並依照步驟操作。
4. 首次開機時，設定用來加密 Omarchy 磁碟的密碼。沒有復原金鑰：如果你忘記密碼，你的 Omarchy 檔案將無法復原。

### 在 Omarchy 與 macOS 之間切換

關機，然後按住電源按鈕直到啟動選項出現，並選擇其中一個。

### 須知

- 在 M1 與 M2 MacBook 上，掀開上蓋或按下電源按鈕即可從睡眠中喚醒。
- 新的安裝會從 edge [頻道](47-updates.md#four-channels)開始。與其他所有 Omarchy 機器一樣，也有 stable 頻道：在 Omarchy 選單的 _Update > Channel_ 下切換。
- Apple Silicon Mac 上不提供休眠與 Secure Boot。
- 有問題或遇到狀況：在 [Discord](https://discord.gg/tXFUdasqhY) 提問。

[安裝程式的 README](https://github.com/omacom/omarchy-mac-installer#readme) 說明了發行頻道、更新安裝程式以及移除 Omarchy。

## Intel Mac

在一項簡單測試中，一台 2019 年的 MacBook Pro 光是安裝 Omarchy，效能就提升了 36%。

![同一套測試在 macOS 上以 396 秒完成，在 Omarchy 上以 253 秒完成](images/macbook-omarchy.webp)

在 Intel Mac 上，Omarchy 必須是安裝的**唯一**作業系統。安裝過程中，磁碟機會被清除，macOS 將不再能開機。如果你想，日後仍可透過 Internet Recovery 還原 macOS。

### 在 Intel Mac 上安裝

請先閱讀[安裝 Omarchy](02-getting-started.md)，並準備好裝有 x86 ISO 的 USB 隨身碟。接著有兩個 Mac 特有的部分：讓 Mac 從 USB 開機，以及從隨身碟啟動。

#### 1. 停用 Secure Boot

必須關閉 Apple 的 Secure Boot，才能從 USB 隨身碟開機，也才能啟動 Omarchy 本身：

1. 關閉你的 Mac。
2. 將它開機，並_立刻_按住 `Cmd + R`，直到看到載入畫面出現。
3. 選擇你的使用者，並在出現提示時輸入你的密碼。
4. 進入復原畫面後，從選單列選擇 _Utilities > Startup Security Utility_。
5. 在出現提示時輸入你的密碼進行驗證。
6. 從 Secure Boot 選項中選擇 **No Security**。
7. 從 External Boot 選項中選擇 **Allow booting from external or removable media**。

#### 2. 開始安裝

1. 插入 USB 隨身碟。
2. 重新啟動你的 Mac，並_立刻_按住 `Option`，直到看到開機裝置畫面。
3. 選擇橘色的 EFI Boot 裝置。
4. 依照 [install as normal](02-getting-started.md) 繼續進行安裝。

安裝程式會偵測 Mac 硬體，並自動套用所需的修正：

- Broadcom Wi-Fi 驅動程式與韌體。
- 配備 Broadcom 1570 的機器上的 FaceTime HD 相機驅動程式。由於安裝程式是離線運作的，其韌體會在 Mac 連上網路後從 Apple 下載。
- 需要它的 MacBook 機型上的 SPI 鍵盤驅動程式，以及針對相同機型的 NVMe 暫停修正。

### 哪些 Intel Mac 可以用，效果如何

能否運作主要取決於 Mac 配備哪一款 Apple 安全晶片。

| Mac | 機型 | 晶片 | 預期狀況 |
| --- | --- | --- | --- |
| MacBook Pro 13 吋（2011） | A1278 (MacBookPro8,1) | 無 | 自動完成設定 |
| MacBook Pro 13 吋（2016，兩個 Thunderbolt 3 連接埠） | A1706 | T1 | Touch Bar 與聲音無法運作 |
| MacBook Pro 13 吋（2016，四個 Thunderbolt 3 連接埠） | A1708 | T1 | Touch Bar 與聲音無法運作 |
| MacBook Pro 15 吋（2016） | A1707 | T1 | Touch Bar 與聲音無法運作 |
| iMac (Retina 5K, 27 吋, 2017) | A1419 | 無 | 請見[下方](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2018，四個 Thunderbolt 3 連接埠） | A1989 | T2 | 自動完成設定 |
| MacBook Pro 15 吋（2018） | A1990 | T2 | 自動完成設定 |
| MacBook Air (Retina, 13 吋, 2018) | A1932 | T2 | 自動完成設定 |
| Mac mini (2018) | A1998 | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2019，兩個 Thunderbolt 3 連接埠） | A2159 | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2019，四個 Thunderbolt 3 連接埠） | A2178 | T2 | 自動完成設定 |
| MacBook Pro 15 吋（2019） | A1990 | T2 | 自動完成設定 |
| iMac (Retina 5K, 27 吋, 2020) | A2115 (iMac20,1 與 iMac20,2) | T2 | 自動完成設定 |
| MacBook Pro 13 吋（2020，兩個 Thunderbolt 3 連接埠） | A2265 | T2 | 自動完成設定 |
| MacBook Pro 15 吋（2020） | A1990 | T2 | 自動完成設定 |

T1 晶片僅用於 2016 年末的第一代配備 Touch Bar 的 MacBook Pro 機型。T2 晶片隨後於 2017 年推出，並一直使用到 2020 年轉向 Apple Silicon 為止。

在 T2 機型上，安裝程式會自動設定修補過的 `linux-t2` 核心、T2 音訊設定、Apple 的 Broadcom Wi-Fi/Bluetooth 韌體，以及透過 `t2fanrd` 進行的風扇控制。Touch Bar 則依靠核心內建的 Boot Camp 風格支援運作。

社群持續在處理剩餘的缺口，所以如果其中某個問題困擾著你，請加入 [Discord](https://discord.gg/tXFUdasqhY) 上的 #omarchy-on-other，看看是否有最新的修正方法。

#### iMac Retina 5K (2017)

2017 年的 27 吋 iMac 沒有 T2 晶片，因此安裝程式會像設定其他 Intel Mac 一樣設定它。它有以下已知問題：

- 顯示器無法以其原生 5120×2880 運作：面板由兩個區塊組成，而內建驅動程式只點亮其中一個。
- 聲音無法運作。
- 亮度控制沒有作用。
- 睡眠會讓機器卡死，只能重新開關機才能復原。

針對此機型的社群修補程式修復了顯示器、聲音與亮度：[omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3)。

### FaceTime HD 相機

關於 Intel Mac 的內建相機，有兩件事要知道：

**它要等 Mac 連上網路後才能運作。** 相機的韌體會從 Apple 下載。下載會在開機時開始，只要問題出在網路，就會每 15 分鐘重試一次；如果 Apple 的檔案已變更，它就會停止並等待 Omarchy 更新。如果相機沒有出現：

| 指令 | 作用 |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | 說明下載失敗的原因 |
| `sudo systemctl restart facetimehd-firmware-fetcher` | 再次嘗試下載 |

如果下載已完成，但相機仍未出現，請重新開機以載入驅動程式。

**休眠前請關閉相機應用程式。** 如果 Mac 休眠時相機驅動程式已載入，它會讓機器卡死，因此 Omarchy 會先將其卸載，而當有應用程式開啟相機時，它無法被卸載。在這種情況下，休眠會被取消，並會有一則通知指出是哪個應用程式：關閉它，然後再次休眠。這包括電池電量危急時的自動休眠，以及 suspend-then-hibernate，後者會在暫停之前就被拒絕。一般的暫停則會在相機開啟時被驅動程式本身拒絕，且不會發送通知。

## 從 Omarchy Mac 轉移

Omarchy Mac，也就是先前針對 Apple Silicon Mac 的 Omarchy，現在已成為 Omarchy for Apple Silicon 的一部分，所有曾執行它的 Mac 都受到支援。你目前的安裝會繼續運作，其系統套件仍會更新，但它不會再收到 Omarchy 更新。

沒有期限，也沒有就地升級：你要備份、移除舊安裝、全新安裝，然後還原。步驟 2 到 5 在 macOS 中進行，所以重新啟動前請先在手機上開啟此頁面。

1. **從 Omarchy 備份，並備份到 Mac 之外。** 移除舊安裝會將其清除，而且 macOS 無法讀取 Omarchy 磁碟。將你的家目錄複製到外接硬碟或另一台電腦，包括 SSH 與 GPG 金鑰、瀏覽器設定檔以及未推送的工作。使用 `pacman -Qqe > ~/packages.txt` 儲存你的套件清單。也請備份 macOS，因為移除與安裝都會調整其磁碟大小。
2. **以 macOS 啟動你的 Mac。** 關機，按住電源按鈕直到啟動選項出現，然後選擇 macOS。
3. **安裝 Omarchy Installer**，如[安裝](#installing)所示。
4. **移除舊安裝。** 開啟 Omarchy Installer 並選擇 _Installation > Remove Omarchy_。它會顯示將刪除的內容，並將空間歸還給 macOS。如果它無法辨識你的安裝，它會停止且不會變更磁碟。請在 [Discord](https://discord.gg/tXFUdasqhY) 尋求協助，不要手動刪除分割區，那可能會清除 macOS。
5. **安裝 Omarchy for Apple Silicon**，使用安裝程式。
6. **還原你的檔案。** 一次一點地將你的設定帶回來，不要將整個 `~/.config` 複製覆蓋新的預設值，因為舊設定可能會覆蓋它們。
