# 開始使用

Omarchy 使用 ISO 安裝。你可以選擇全磁碟安裝，接管整台硬碟；或是可用空間安裝，把 Omarchy 裝進硬碟上未配置的空間——這就是與 Windows 或其他作業系統並存雙重開機的方式（請參閱 [dual-boot install](50-dual-boot-install.md)——請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪一種方式，安裝預設都會全碟加密，而全磁碟選項會清除所選硬碟，因此使用現有硬碟前，務必先備份！

在 Apple Silicon Mac 上，你改從 macOS 安裝，不需要 ISO 或 USB 隨身碟。請參閱 [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon)。

先[下載 Omarchy ISO](https://omarchy.org/)，把它放進 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)、在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，或在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

_你必須在 BIOS 中關閉 Secure Boot 和／或 TPM。你必須關閉這些功能，才能安裝 Omarchy。它們是 Microsoft 為 Windows 和與 Microsoft 相關的 Linux 發行版設計的安全機制。_

接著回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

然後選擇要用來安裝的硬碟，坐下來欣賞安裝秀吧。在最快的現代機器上，不到一分鐘就能完成；即使是較舊的電腦，也不應該花超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在你準備好使用 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在開機時用 Bluetooth 鍵盤輸入密碼。就像你不能用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。你需要使用 2.4ghz 接收器的鍵盤，或有線鍵盤（而且就延遲而言，有線好得多！）。我個人很愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位擁有者安裝

如果你是在為別人——家人、新員工、買家——設定機器，你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會提議改為把機器準備給另一位擁有者。系統會立即安裝，但所有個人設定——鍵盤配置、使用者名稱、密碼——都會延後到機器第一次開機時才進行。硬碟仍會預設加密，新擁有者在第一次開機時選擇的密碼也會同時成為加密密碼。（已經使用過的機器也可以不重新安裝就交給別人——請參閱 [resetting the computer](48-security.md)。）

### 無人值守安裝

只要在第二台硬碟上提供其設定，ISO 也可以完全自行安裝——不需要鍵盤，也不需要精靈。這就是把 Omarchy 當作 VMs 和機隊機器的基礎映像檔的方式。請參閱 [unattended installs](51-unattended-installs.md)。

### 加密

Omarchy 安裝時一律會加密。對於任何可能會遺失或被偷的電腦，這是安全且負責任的選擇。你不會希望任何拿到你硬體的人都能取得你的資料！

對於必須在無人輸入硬碟密碼的情況下開機的機器，例如遠端機器，或你已交給 agent 的機器，請改為開啟 [Passwordless login](48-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言——與 omarchy.org 相同的語言集合——預設為 English。若要切換，請開啟 Omarchy 選單並前往 _設定 > 地區 > 語言_，或在終端機執行 `omarchy language <code>`（`omarchy language list` 會顯示代碼）。選單、桌面和 Omarchy 自己的通知會立即變更語言，之後開啟的每個應用程式也會跟著變更。已經開啟的應用程式會在你重新啟動它們後切換。

若要保留語言，但以另一地區的方式書寫日期、時間、數字、貨幣、單位和紙張大小（例如使用歐洲日期格式和 24 小時制的 English），請在 _設定 > 地區 > 格式_ 下選擇地區，每個選項都會顯示範例，或執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示代碼）。_與語言相同_ 會回到該語言自己的格式。與切換語言一樣，它會套用到你之後開啟的應用程式。

Omarchy 有兩個版本。China 版本具有 Omarchy 的 China 鏡像站，以及在中國大陸可用的應用程式來取代被封鎖的應用程式，並附有其快速鍵；global 版本則是其他所有內容。安裝程式會根據中國大陸時區選擇 China 版本。若要切換，請在 _設定 > 地區 > 版本_ 下選擇 _中國_ 或 _全球_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快速鍵，並從其鏡像站更新系統；npm、pip 和 Go 等開發工具會在你下次重新啟動後跟進。在 ARM 機器上，系統套件會繼續從全球鏡像站取得，因為 China 的鏡像站目前只提供 x86 套件。

### 卡住時尋求協助

如果你卡住了，通常可以在 [the community Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道找到願意協助的人。
