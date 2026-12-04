# 開始使用

Omarchy 使用 ISO 進行安裝。你可以選擇全磁碟安裝，也就是接管整顆硬碟；或是可用空間安裝，也就是將 Omarchy 安裝到硬碟上未配置的空間——這就是與 Windows 或其他作業系統雙重開機的做法（請參閱[雙重開機安裝](50-dual-boot-install.md)——請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪一種方式，安裝預設都會進行完整加密，而且全磁碟選項會清除所選硬碟的內容，所以如果你使用的是既有的硬碟，請務必先做好備份！

在 Apple Silicon Mac 上，你改為從 macOS 進行安裝，不需要 ISO 或 USB 隨身碟。請參閱[適用於 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先[下載 Omarchy ISO](https://omarchy.org/)，將它寫入 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)、在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，或在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

在從 USB 隨身碟開機之前，請先在 UEFI 設定中關閉 **Secure Boot**，但保持 **TPM 2.0** 開啟。Omarchy 安裝完成後，你可以再[設定 Secure Boot](48-security.md#secure-boot)。

接著回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

然後選擇一顆要安裝的硬碟，坐下來欣賞安裝秀吧。在最快的現代機器上，不到一分鐘即可完成；即使是較舊的電腦，也不應該花超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在你已經準備好開始使用 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在開機時從 Bluetooth 鍵盤輸入密碼。就像你無法使用 Bluetooth 鍵盤進入 PC 的 BIOS 一樣。你需要一把使用 2.4ghz 接收器或有線連接的鍵盤（而且有線連接在延遲方面也好得多！）。我個人很愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位擁有者安裝

如果你是在為別人設定機器——家人、新員工、買家——你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會提議改為將機器準備給另一位擁有者。系統會立即安裝，但所有個人設定——鍵盤配置、使用者名稱、密碼——都會延後到機器第一次開機時才進行。硬碟仍然會加密，新擁有者在第一次開機時選定的密碼也會同時成為加密密碼。（你已經在使用中的機器也可以不重新安裝就交給別人——請參閱[重設電腦](48-security.md)。）

### 無人值守安裝

只要在第二顆硬碟上提供設定，ISO 也可以完全自行安裝——不需要鍵盤、不需要精靈。這就是將 Omarchy 作為 VM 和機隊機器基礎映像檔的做法。請參閱[無人值守安裝](51-unattended-installs.md)。

### 加密

Omarchy 一律會在安裝時進行加密。對於任何可能會遺失或被偷的電腦來說，這是安全又負責任的選擇。你不會希望任何能拿到你硬體的人都能取得你的資料！

對於必須在無人輸入磁碟密碼的情況下開機的機器，例如遠端機器或你交給 agent 的機器，請改為開啟[無密碼登入](48-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言——與 omarchy.org 相同的語言集合——預設為 English。若要切換，請開啟 Omarchy 選單並前往 _設定 > 區域 > 語言_，或在終端機中執行 `omarchy language <code>`（`omarchy language list` 會顯示各語言代碼）。選單、桌面和 Omarchy 自己的通知會立即切換語言，之後開啟的每個應用程式也會跟著切換。已經開啟的應用程式則會在你重新啟動它們後切換。

如果要保留語言，但以另一個區域的方式寫日期、時間、數字、貨幣、單位和紙張大小（例如使用歐洲日期格式和 24 小時制的 English），請在 _設定 > 區域 > 格式_ 下挑選一個區域，那裡的每個選項都會顯示範例；或執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示各區域代碼）。_與語言相同_ 會回到該語言自己的格式。與切換語言一樣，它會套用到你之後開啟的應用程式。

Omarchy 提供兩個版本。中國版包含 Omarchy 的中國鏡像站，以及在中國大陸可以使用的應用程式（連同它們的快速鍵）來取代被封鎖的應用程式；全球版則是其他所有內容。安裝程式會根據中國大陸時區挑選中國版。若要切換，請在 _設定 > 區域 > 版本_ 下選擇 _中國_ 或 _全球_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快速鍵，並從其鏡像站更新系統；npm、pip 和 Go 等開發工具則會在你下次重新開機後跟著切換。

### 卡住時的求助

如果你卡住了，通常可以在[社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道找到願意幫忙的人。
