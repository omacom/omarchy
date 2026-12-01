# 開始使用

Omarchy 使用 ISO 來安裝。你可以在全磁碟安裝和可用空間安裝之間選擇：全磁碟安裝會佔用整顆硬碟；可用空間安裝則會將 Omarchy 放入硬碟上未配置的空間——這就是與 Windows 或其他作業系統雙重開機的做法（請參閱[雙重開機安裝](50-dual-boot-install.md)——請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪種方式，安裝預設都會全碟加密，而且全磁碟選項會清除所選硬碟，因此使用現有硬碟前，務必先備份！

在 Apple Silicon Mac 上，你改從 macOS 安裝，不需要 ISO 或 USB 隨身碟。請參閱 [Apple Silicon 上的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先[下載 Omarchy ISO](https://omarchy.org/)，將它放入 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)、在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，或在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

_你必須在 BIOS 中關閉 Secure Boot 和/或 TPM。你必須關閉這些功能才能安裝 Omarchy。它們是 Microsoft 為 Windows 和與 Microsoft 關係密切的 Linux 發行版設計的安全機制。_

接著回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

接著選擇安裝用的硬碟，然後坐下來欣賞安裝秀。它在最快的現代機器上不到一分鐘就能完成，即使在較舊的電腦上也不應該超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在，你準備好 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在開機時從 Bluetooth 鍵盤輸入密碼。就像你無法使用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。你需要一把使用 2.4ghz 接收器或有線連接的鍵盤（而且有線的延遲表現也好得多！）。我個人很愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位擁有者安裝

如果你是在為別人設定一台機器——家人、新員工、買家——你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會改為提供為另一位擁有者準備機器的選項。系統會立即安裝，但所有個人設定——鍵盤配置、使用者名稱、密碼——都會延遲到機器首次開機時才進行。硬碟仍然會加密，而新擁有者在首次開機時選擇的密碼也會成為加密密碼。（你已經在使用中的機器也可以不用重新安裝就交接——請參閱[重設電腦](48-security.md)。）

### 無人參與的安裝

只要在第二顆硬碟上提供設定，ISO 也可以完全自行安裝——不需要鍵盤，也不需要精靈。這是把 Omarchy 當作 VM 與大量部署機器的基礎映像來使用的方式。請參閱[無人參與的安裝](51-unattended-installs.md)。

### 加密

Omarchy 永遠都會加密安裝。對於任何可能遺失或被偷的電腦來說，這是安全、負責任的選擇。你不會希望任何能碰到你硬體的人都能取得你的資料！

對於必須在沒人在場輸入磁碟密碼的情況下開機的機器，例如遠端機器，或你已交給 agent 的機器，請改為啟用[無密碼登入](48-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言——與 omarchy.org 相同的組合——且預設為 English。若要切換，請開啟 Omarchy 選單並前往 _Setup > Region > Language_，或在終端機中執行 `omarchy language <code>`（`omarchy language list` 會顯示代碼）。選單、桌面和 Omarchy 自己的通知會立即變更語言，之後開啟的每個應用程式也會跟著變更。已經開啟的應用程式則會在你重新啟動它們後切換。

若要保留語言，但以另一個地區的方式書寫日期、時間、數字、金錢、單位和紙張大小（例如 English 配上歐洲日期格式和 24 小時制），請在 _Setup > Region > Formats_ 下選擇一個地區，每個選項都會顯示範例，或執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示代碼）。_Same as language_ 會回到該語言自己的格式。與切換語言一樣，它會套用到你之後開啟的應用程式。

Omarchy 有兩個版本。China 版本包含 Omarchy 的 China 鏡像站，以及可在中國大陸使用的應用程式（連同其快捷鍵），用以取代被封鎖的應用程式；global 版本則是其他所有內容。安裝程式會根據中國大陸時區選擇 China 版本。若要切換，請在 _Setup > Region > Edition_ 下選擇 _China_ 或 _Global_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快捷鍵，並從其鏡像站更新系統；npm、pip 和 Go 等開發者工具則會在你下次重新啟動後跟上。

### 卡住時的求助

如果你卡住了，通常可以在[社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道中找到願意幫忙的人。
