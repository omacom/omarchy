# 入門開始

Omarchy 是使用 ISO 來安裝的。你可以在全磁碟安裝與空閒空間安裝之間選擇，前者會接管整個磁碟機，後者則把 Omarchy 放進磁碟機上未配置的空間——這就是你如何與 Windows 或其他作業系統並存雙重開機（請參閱[雙重開機安裝](50-dual-boot-install.md)——請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪一種，安裝預設都會進行完整加密，而且全磁碟選項會清除所選的磁碟機，所以在用既有磁碟機之前，務必先做好備份！

在 Apple Silicon Mac 上，你改從 macOS 安裝，不需要 ISO 也不需要 USB 隨身碟。請參閱[適用於 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

[先下載 Omarchy ISO](https://omarchy.org/)，把它放進 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

_你必須在 BIOS 中關閉 Secure Boot 和／或 TPM。你必須關閉這些，才能安裝 Omarchy。它們是 Microsoft 為 Windows 以及與 Microsoft 關係密切的 Linux 發行版設計的安全機制。_

然後回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

然後為你的安裝選擇一個磁碟機，接著坐下來看安裝秀開始。在最快的現代機器上，不到一分鐘就能完成，但即使在較舊的電腦上，也不應該花超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在你準備好開始使用 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在啟動時用藍牙鍵盤輸入密碼。就像你沒辦法用藍牙鍵盤在 PC 上進入 BIOS 一樣。你需要一把使用 2.4ghz 接收器或有線連接的鍵盤（無論如何，有線在延遲上也好太多了！）。我個人超愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位擁有者安裝

如果你正在為別人設定一台機器——家人、新員工、買家——你不應該代替他們回答那些個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會改為提供為另一位擁有者準備這台機器的選項。系統會立即安裝，但所有個人設定——鍵盤配置、使用者名稱、密碼——都會延後到機器首次開機時才進行。磁碟機仍然預設加密，而新擁有者在首次開機時選擇的密碼，也會同時成為加密密碼。（你已經用過的機器也可以不用重新安裝就交給別人——請參閱[重設電腦](48-security.md)。）

### 無人值守安裝

ISO 也可以完全自行完成安裝——不需要鍵盤、不需要精靈——當它的設定放在第二個磁碟機上交給它時。這就是把 Omarchy 當作 VM 和機隊機器的基礎映像來對待的方式。請參閱[無人值守安裝](51-unattended-installs.md)。

### 加密

Omarchy 永遠都會以加密方式安裝。對於任何有可能遺失或被偷的電腦來說，這是安全、負責任的選擇。你不會希望任何能碰到你硬體的人都能取得你的資料！

對於一台必須在無人現場輸入磁碟密碼的情況下開機的機器，像是遠端機器，或是你交給一個 agent 的機器，請改為開啟[免密碼登入](48-security.md#passwordless-login)。

### 語言

Omarchy 會說 50 種語言——與 omarchy.org 相同的一組——而英文是預設語言。要切換，請開啟 Omarchy 選單並前往 _Setup > Region > Language_，或在終端機中執行 `omarchy language <code>`（`omarchy language list` 會顯示代碼）。選單、桌面，以及 Omarchy 自己的通知會立即切換語言，而你之後開啟的每個應用程式也會跟著切換。已經開啟的應用程式，會在重新啟動後切換。

要保留語言，但以另一個地區的方式來寫日期、時間、數字、金錢、單位和紙張大小（比方說，英文搭配歐洲日期格式和 24 小時制），請在 _Setup > Region > Formats_ 下選擇一個地區，每個選項都會顯示範例，或執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示代碼）。_Same as language_ 會回到該語言自己的格式。就像切換語言一樣，它會套用到你之後開啟的應用程式。

Omarchy 有兩個版本。中國版有 Omarchy 的中國鏡像站，以及能在中國大陸使用的應用程式來取代被封鎖的應用程式，還有它們的快捷鍵；全球版則是其他所有內容。安裝程式會根據中國大陸的時區來選擇中國版。要切換，請在 _Setup > Region > Edition_ 下選擇 _China_ 或 _Global_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快捷鍵，並從它的鏡像站更新系統；npm、pip 和 Go 等開發者工具則會在下次重新啟動後跟上。在 Apple Silicon 上，Asahi 套件仍然來自 GitHub，所以在那裡更新需要能連上 GitHub。

### 卡住時的求助

如果你卡住了，通常可以在[社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道找到願意幫忙的人。
