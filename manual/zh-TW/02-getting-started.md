# 開始使用

Omarchy 是使用 ISO 進行安裝。你可以選擇整顆磁碟安裝，也就是接管整顆磁碟，或是可用空間安裝，也就是將 Omarchy 放入磁碟上未配置的空間 — 這就是與 Windows 或另一個作業系統並存雙重開機的方式（請參閱[雙重開機安裝](50-dual-boot-install.md) — 請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪種方式，安裝一律完全加密，而且整顆磁碟選項會抹除選定的磁碟，所以在現有的磁碟上使用之前，務必先備份！

在 Apple Silicon Mac 上，你改從 macOS 安裝，不需要 ISO 或 USB 隨身碟。請參閱[適用於 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先[下載 Omarchy ISO](https://omarchy.org/)，將它放入 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

共有三種 ISO，所以請為你的機器挑選合適的一種：

- **x86** 適用於搭載 Intel 或 AMD 處理器的 PC。
- **ARM** 適用於 NVIDIA DGX Spark、ASUS 與 Dell 的 RTX Spark 筆電，以及 Raspberry Pi 4。
- **Snapdragon** 適用於搭載 Qualcomm Snapdragon 處理器的筆電。

在中國大陸，請改從 [omarchy.cn](https://omarchy.cn/) 下載中國版的 ISO。

Omarchy 支援 Secure Boot，而且你要在 Omarchy 安裝完成後再[進行設定](48-security.md#secure-boot)。USB 隨身碟本身還無法在開啟它的情況下啟動，所以在從隨身碟開機之前，請先在你的 UEFI 設定中關閉 **Secure Boot**，但保持 **TPM 2.0** 開啟。

還沒準備好安裝嗎？在安裝程式的歡迎畫面上按下 `Space`，即可在不碰觸磁碟的情況下試用完整的 Omarchy 桌面。你機器的硬體與驅動程式會為該工作階段設定好，所以你可以實際測試 Wi-Fi、音效、主題與應用程式。

接著回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

然後選擇一顆用於安裝的磁碟，然後坐下來欣賞安裝秀。它在最快的現代機器上不到一分鐘就能完成，而且即使在較舊的電腦上，也不應該花超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在你已經準備好迎接 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

整顆磁碟加密不允許你在啟動時從 Bluetooth 鍵盤輸入密碼。就像你無法使用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。你需要一部使用 2.4ghz 接收器或纜線的鍵盤（無論如何，纜線在延遲方面也好得多！）。我個人很愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一個擁有者安裝

如果你正在為別人設定一部機器 — 家人、新員工、買家 — 你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會改為提供為另一個擁有者準備機器的選項。系統會立即安裝，但所有個人設定 — 鍵盤配置、使用者名稱、密碼 — 都會延遲到機器第一次開機時才進行。磁碟仍然是加密的，而且新擁有者在第一次開機時挑選的密碼，也會成為加密密碼。（一部你已經使用過的機器也可以不重新安裝就交接出去 — 請參閱[重設電腦](48-security.md)。）

### 無人值守安裝

ISO 也可以完全自行安裝 — 不需要鍵盤、不需要精靈 — 只要透過第二顆磁碟提供設定給它。這就是將 Omarchy 視為 VM 與機隊機器的基礎映像檔的方式。請參閱[無人值守安裝](51-unattended-installs.md)。

### 加密

Omarchy 一律以加密方式安裝。對於任何可能遺失或被竊的電腦，這是安全、負責任的選擇。你不會希望任何能接觸到你硬體的人，都能取得你的資料！

對於一部必須在沒有人在場輸入磁碟密碼的情況下開機的機器，例如遠端機器，或是你交給某個 agent 的機器，請改為開啟[免密碼登入](48-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言 — 與 omarchy.org 相同的一組 — 而且英文是預設語言。若要切換，請開啟 Omarchy 選單並前往 _設定 > 地區 > 語言_，或在終端機中執行 `omarchy language <code>`（`omarchy language list` 會顯示代碼）。選單、桌面與 Omarchy 自己的通知會立即變更語言，而且你之後開啟的每個應用程式也會跟著變更。已經開啟的應用程式則會在你重新啟動它們之後切換。

若要保留語言，但以另一個地區的方式書寫日期、時間、數字、貨幣、單位與紙張大小（例如英文搭配歐洲日期與 24 小時制），請在 _設定 > 地區 > 格式_ 下挑選一個地區，那裡的每個選項都會顯示一個範例，或執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示代碼）。_與語言相同_ 會回到該語言本身的格式。就像切換語言一樣，它會套用到你之後開啟的應用程式。

Omarchy 有兩個版本。中國版具有 Omarchy 的中國鏡像站，以及可在中國大陸取代被封鎖應用程式的應用程式與其快速鍵；全球版則是其他所有內容。安裝程式會根據中國大陸的時區來挑選中國版。若要切換，請在 _設定 > 地區 > 版本_ 下挑選 _中國版_ 或 _全球版_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式與快速鍵，並從其鏡像站更新系統；npm、pip 與 Go 等開發者工具，則會在你下次重新啟動後跟著切換。

### 如果卡住，可以尋求協助

如果你卡住了，通常可以在[社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道中找到願意協助的人。
