# 開始使用

Omarchy 是使用 ISO 來安裝的。你可以選擇全磁碟安裝，也就是接管整顆硬碟；或是可用空間安裝，也就是把 Omarchy 放進硬碟上未配置的空間——這就是你與 Windows 或其他作業系統並存雙重開機的方法（請見 [雙重開機安裝](50-dual-boot-install.md)——請注意，你需要先在 Windows 中關閉 BitLocker）。無論哪一種方式，安裝預設都會全碟加密，而且全磁碟選項會抹除所選的硬碟，所以在使用現有的硬碟之前，務必先做好備份！

在 Apple Silicon Mac 上，你改從 macOS 安裝，不需要 ISO 或 USB 隨身碟。請見 [適用於 Apple Silicon 的 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)。

先 [下載 Omarchy ISO](https://omarchy.org/)，把它放進 USB 隨身碟（在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)），然後從隨身碟開機。

_你必須在 BIOS 中關閉 Secure Boot 和／或 TPM。你必須關閉這些功能，才能安裝 Omarchy。它們是 Microsoft 為 Windows 和與 Microsoft 合作的 Linux 發行版設計的安全機制。_

然後回答設定問題，並像這樣確認：

 ![install-config](images/install-config.webp)

接著為你的安裝選擇一顆硬碟，然後坐下來欣賞安裝表演。在最快的現代機器上，不到一分鐘就能完成，即使是較舊的電腦，也不應該花超過 5 分鐘。

 ![install-done](images/install-done.webp)

現在你已經準備好開始 Omarchy 了！

### 使用有線或 2.4ghz 鍵盤！

全磁碟加密不允許你在開機時從 Bluetooth 鍵盤輸入密碼。就像你不能用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。你需要一把使用 2.4ghz 接收器或有線連接的鍵盤（反正延遲表現也好得多！）。我個人超愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位使用者安裝

如果你正在為別人設定一台機器——家人、新員工、買家——你不應該代替他們回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會提議改為為另一位使用者準備這台機器。系統會立即安裝，但所有個人設定——鍵盤配置、使用者名稱、密碼——都會延後到機器第一次開機時才進行。硬碟仍預設加密，而新使用者在第一次開機時選定的密碼，也會同時成為加密密碼。（已經使用過的機器也可以不重新安裝就交給他人——請見 [重設電腦](48-security.md)。）

### 無人值守安裝

ISO 也可以完全自行安裝——不需要鍵盤，也不需要精靈——只要在第二顆硬碟上提供它的設定給它。這就是把 Omarchy 當作 VM 和機隊機器的基礎映像檔的方式。請見 [無人值守安裝](51-unattended-installs.md)。

### 加密

Omarchy 一律以加密方式安裝。對於任何可能遺失或被偷的電腦來說，這是安全、負責任的選擇。你不會希望任何拿到你硬體的人都能取得你的資料！

對於必須在沒人輸入磁碟密碼的情況下開機的機器，例如遠端機器，或是你交給 agent 的機器，請改開啟 [免密碼登入](48-security.md#passwordless-login)。

### 語言

Omarchy 支援 50 種語言——與 omarchy.org 相同的語言組合——並以英文為預設。若要切換，請開啟 Omarchy 選單，並前往 _設定 > 區域 > 語言_，或在終端機中執行 `omarchy language <code>`（`omarchy language list` 會顯示代碼）。選單、桌面和 Omarchy 自己的通知會立即變更語言，之後開啟的每個應用程式也會跟著切換。已經開啟的應用程式，則在你重新啟動它們之後切換。

若要保留語言，但以另一個區域的方式書寫日期、時間、數字、貨幣、單位和紙張大小（例如英文搭配歐洲日期格式和 24 小時制），請在 _設定 > 區域 > 格式_ 下選擇一個區域，那裡每個選項都會顯示範例，或執行 `omarchy region formats <code>`（`omarchy region formats list` 會顯示代碼）。_與語言相同_ 會回到該語言自己的格式。與切換語言一樣，這也會套用到你之後開啟的應用程式。

### 卡住時求助

如果你卡住了，通常可以在 [社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道中找到願意幫忙的人。
