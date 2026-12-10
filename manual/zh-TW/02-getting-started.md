# 安裝 Omarchy

在 Apple Silicon Mac 上，你改從 macOS 安裝，不需要 ISO 或 USB 隨身碟。請參閱 [適用於 Apple Silicon 的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon)。

在其他支援的機器上，Omarchy 從 USB 隨身碟安裝，在最快的現代機器上不到一分鐘，即使是較舊的電腦也不超過 5 分鐘。安裝一律完全加密，而且全磁碟安裝會清空所選磁碟，所以使用現有磁碟前，務必先備份！

1. 為你的機器[下載 Omarchy ISO](https://omarchy.org/)（請見下方的[該選哪個 ISO](#which-iso)）。
2. 把它寫入 USB 隨身碟。Windows 上使用 [Rufus](https://rufus.ie/)，Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，Linux 上使用 [caligula](https://github.com/ifd3f/caligula)。
3. 在 UEFI 設定（舊 PC 稱為 BIOS 的韌體畫面）中關閉 **Secure Boot**，但保持 **TPM 2.0** 開啟。Omarchy 支援 Secure Boot，但 USB 隨身碟本身目前還無法在開啟它的情況下啟動，所以你要等 Omarchy 安裝完成後再[進行設定](49-security.md#secure-boot)。
4. 從隨身碟開機。
5. 回答設定問題，並像這樣確認：

![安裝程式列出你的回答的檢視表格，下方有 Yes 和「No, change it」](images/install-config.webp)

6. 選擇要安裝的磁碟，然後坐下來欣賞安裝秀。

![安裝程式回報 Omarchy 已在 2.51 秒內安裝完成，並有一個 Reboot Now 按鈕](images/install-done.webp)

現在你準備好上 Omarchy 了！

還不想安裝？在安裝程式的歡迎畫面上按下 `Space`，即可在不碰到磁碟的情況下試用完整的 Omarchy 桌面。你的機器硬體與驅動程式會為這次工作階段設定好，所以你可以實際測試 Wi-Fi、聲音、主題和應用程式。

### 該選哪個 ISO

共有三種 ISO，請依你的機器挑選：

- **x86** 適用於搭載 Intel 或 AMD 處理器的 PC。
- **ARM** 適用於 NVIDIA DGX Spark、ASUS 和 Dell 的 RTX Spark 筆電，以及 Raspberry Pi 4。
- **Snapdragon** 適用於搭載 Qualcomm Snapdragon 處理器的筆電。

在中國大陸，請改從 [omarchy.cn](https://omarchy.cn/) 下載中國版的 ISO。

### 全磁碟或雙重開機

安裝程式提供兩種安裝方式：

- **全磁碟安裝**會接管整顆磁碟並將其清空。
- **可用空間安裝**會把 Omarchy 放在磁碟上未配置的空間中。這就是與 Windows 或其他作業系統並存雙重開機的做法。你需要先在 Windows 中關閉 BitLocker。請參閱[雙重開機安裝](04-dual-boot-install.md)。

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在啟動時用藍牙鍵盤輸入密碼，就像你無法用藍牙鍵盤在 PC 上進入 BIOS 一樣。你需要一把使用 2.4ghz 接收器或有線連接的鍵盤（反正延遲表現也好得多！）。我個人超愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位使用者安裝

如果你正在為別人（家人、新員工、買家）設定一台機器，你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會改為提供為另一位使用者準備機器的選項。

系統會立即安裝，但所有個人設定（鍵盤配置、使用者名稱、密碼）都會延後到機器第一次開機時才進行。磁碟仍然會加密，而新使用者在第一次開機時選定的密碼，也會同時成為加密密碼。

已經使用過的機器也可以不重新安裝就交接。請參閱[重設電腦](49-security.md)。

### 無人值守安裝

ISO 也可以在被交給它第二顆磁碟上的設定後，完全自行安裝，不需要鍵盤，也不需要精靈。這就是把 Omarchy 當作 VM 和機隊機器基礎映像的做法。請參閱[無人值守安裝](06-unattended-installs.md)。

### 加密

沒有不安裝加密的選項。對於任何可能遺失或被竊的電腦，這是安全、負責任的選擇。你不會希望任何能拿到你硬體的人都能取得你的資料！

對於必須在沒人在場輸入磁碟密碼時開機的機器，例如遠端機器或你交給 agent 的機器，請改開啟[無密碼登入](49-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言，與 omarchy.org 相同的一組語言，預設為英文。要切換，請打開 Omarchy 選單並前往 _Setup > Region > Language_，或在終端機執行 `omarchy language <code>`（`omarchy language list` 會列出代碼）。選單、桌面和 Omarchy 自己的通知會立即切換語言，之後打開的每個應用程式也會跟著切換。已經打開的應用程式則會在你重新啟動它們後切換。

![Omarchy 選單在英文、加泰隆尼亞語、希臘語、波蘭語和僧伽羅語之間切換](images/language-menu.webp)

如果你想保留語言，但以另一個地區的方式寫日期、時間、數字、金額、單位和紙張大小（例如英文配歐洲日期格式和 24 小時制），請在 _Setup > Region > Formats_ 下選擇一個地區，該處每個選項都會顯示範例，或執行 `omarchy region formats <code>`（`omarchy region formats list` 會列出代碼）。_Same as language_ 會回到該語言自己的格式。與切換語言一樣，它會套用到你之後打開的應用程式。

Omarchy 有兩個版本。中國版具有 Omarchy 的中國鏡像站（更新下載所用的伺服器），以及可在中國大陸使用的應用程式，來取代被封鎖的應用程式，並附有它們的快捷鍵。全球版則是其他所有內容。安裝程式會根據中國大陸的時區挑選中國版。

要切換，請在 _Setup > Region > Edition_ 下選擇 _China_ 或 _Global_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快捷鍵，並從其鏡像站更新系統；npm、pip 和 Go 等開發工具則會在你下次重新啟動後跟進。

### 卡住時求助

如果你卡住了，通常可以在 [社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道找到願意幫忙的人。
