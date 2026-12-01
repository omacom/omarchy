# 開始使用

Omarchy 使用 ISO 進行安裝。你可以選擇整顆磁碟安裝，將整顆硬碟完全接管；或是可用空間安裝，將 Omarchy 裝進磁碟上未配置的空間中——這就是與 Windows 或其他作業系統雙重開機的做法（請參閱[雙重開機安裝](50-dual-boot-install.md)——請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪種方式，安裝預設都會進行完整加密，而整顆磁碟安裝選項會清除所選磁碟，因此在用現有磁碟之前，務必先做好備份！

在 Apple Silicon Mac 上，你改為從 macOS 中安裝，不需要 ISO 或 USB 隨身碟。請參閱 [適用於 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

請先[下載 Omarchy ISO](https://omarchy.org/)，將它寫入 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，或在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

_你必須在 BIOS 中關閉 Secure Boot 和／或 TPM。你必須關閉這些功能，才能安裝 Omarchy。它們是 Microsoft 的安全機制，是為 Windows 和與 Microsoft 相關的 Linux 發行版設計的。_

接著回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

然後選擇要安裝的磁碟，接著坐下來欣賞安裝好戲上演。在最快的現代機器上，不到一分鐘就能完成；即使是較舊的電腦，也不應該花超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在你準備好開始使用 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在開機時從 Bluetooth 鍵盤輸入密碼。就像你無法使用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。你需要一把使用 2.4ghz 接收器或傳輸線的鍵盤（傳輸線在延遲方面也好得多！）。我個人超愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為其他擁有人安裝

如果你是在為別人設定機器——家人、新員工、買家——你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會改為提供為另一位擁有人準備機器的選項。系統會立即安裝，但所有個人設定——鍵盤配置、使用者名稱、密碼——都會延後到機器首次開機時才進行。磁碟預設仍會加密，而新擁有人在首次開機時選擇的密碼，也會同時成為加密密碼。（已經使用過一段時間的機器，也可以不重新安裝就交給別人——請參閱[重設電腦](48-security.md)。）

### 無人值守安裝

ISO 也能完全自行完成安裝——不需要鍵盤、不需要精靈——只要透過第二顆磁碟將設定交給它即可。這就是將 Omarchy 視為 VM 與大批機器的基礎映像檔的做法。請參閱[無人值守安裝](51-unattended-installs.md)。

### 加密

Omarchy 安裝時一律會加密。對於任何可能遺失或被偷的電腦，這都是安全、負責任的選擇。你絕對不想讓任何能接觸到你硬體的人取得你的資料！

對於必須在沒人在場輸入磁碟密碼的情況下開機的機器，例如遠端機器，或是你交給 agent 的機器，請改為開啟[免密碼登入](48-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言——與 omarchy.org 相同的語言集合——且英文為預設語言。若要切換，請開啟 Omarchy 選單，前往 _設定 > 地區 > 語言_，或在終端機中執行 `omarchy language <code>`（`omarchy language list` 會顯示代碼）。選單、桌面和 Omarchy 自己的通知會立即切換語言，之後你開啟的每個應用程式也會跟著切換。已經開啟的應用程式，重新啟動後就會切換。

如果你想保留語言，但以另一個地區的方式呈現日期、時間、數字、貨幣金額、單位和紙張尺寸（例如使用英文，但採用歐洲日期格式和 24 小時制），請在 _設定 > 地區 > 格式_ 下選擇地區，每個選項都會顯示範例，或者執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示代碼）。_與語言相同_ 可回到語言本身的格式。與切換語言一樣，它會套用到你之後開啟的應用程式。

Omarchy 有兩個版本。中國版包含 Omarchy 的中國鏡像站，以及在中國大陸可正常使用、用來取代被封鎖應用程式的應用程式及其快捷鍵；全球版則是其他所有內容。安裝程式會根據中國大陸時區選擇中國版。若要切換，請在 _設定 > 地區 > 版本_ 下選擇 _中國_ 或 _全球_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快捷鍵，並從其鏡像站更新系統；npm、pip 和 Go 等開發者工具則會在你下次重新啟動後跟著切換。

### 遇到困難時尋求協助

如果你卡住了，通常可以在 [社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道找到願意協助的人。
