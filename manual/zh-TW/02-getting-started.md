# 安裝 Omarchy

在配備 Apple Silicon 的 Mac 上，你改從 macOS 安裝，不需要 ISO 或 USB 隨身碟。請參閱 [Apple Silicon 上的 Omarchy](05-mac-support.md#omarchy-for-apple-silicon)。

在其他受支援的機器上，Omarchy 從 USB 隨身碟安裝，在最快的現代機器上最快只要幾秒鐘，即使是較舊的電腦也不超過 30 秒。安裝永遠都會完整加密，而且完整磁碟安裝會清空所選的磁碟機，所以使用現有磁碟機前，請務必先備份！

1. [下載 Omarchy ISO](https://omarchy.org/) 對應你的機器（請參閱下方的 [該選哪個 ISO](#which-iso)）。
2. 把它寫入 USB 隨身碟。在 Windows 上使用 [Rufus](https://rufus.ie/)，在 Mac 上使用 [balenaEtcher](https://etcher.balena.io/)，或在 Linux 上使用 [caligula](https://github.com/ifd3f/caligula)。
3. 在 UEFI 設定中關閉 **Secure Boot**（較舊的 PC 把這個韌體畫面稱為 BIOS），但讓 **TPM 2.0** 保持開啟。Omarchy 支援 Secure Boot，但 USB 隨身碟本身還無法在開啟它的情況下啟動，所以請在安裝 Omarchy 後再[進行設定](49-security.md#secure-boot)。
4. 從隨身碟開機。
5. 回答設定問題，並像這樣確認你的回答：

   ![安裝程式顯示你所有回答的檢視表格，下方有 Yes 與 "No, change it"](images/install-config.webp)

6. 選擇一台磁碟機進行安裝，然後坐下來欣賞安裝秀吧。

   ![安裝程式回報 Omarchy 已在 2.51 秒內安裝完成，並顯示 Reboot Now 按鈕](images/install-done.webp)

現在你準備好使用 Omarchy 了！

還沒準備好安裝？在安裝程式的歡迎畫面上按下 `Space`，即可在完全不動到磁碟的情況下試用完整的 Omarchy 桌面。你的機器硬體與驅動程式都會為這個工作階段設定好，所以你可以真實測試 Wi-Fi、聲音、主題與應用程式。

### 該選哪個 ISO

一共有三種 ISO，請依你的機器挑選：

- **x86**：適用於搭載 Intel 或 AMD 處理器的 PC。
- **ARM**：適用於 NVIDIA DGX Spark、ASUS 與 Dell 的 RTX Spark 筆電，以及 Raspberry Pi 4。
- **Snapdragon**：適用於搭載 Qualcomm Snapdragon 處理器的筆電。

在中國大陸，請改從 [omarchy.cn](https://omarchy.cn/) 下載中國版的 ISO。

### 完整磁碟或雙重開機

安裝程式提供兩種安裝方式：

- **完整磁碟安裝**會接管整台磁碟機並清空它。
- **可用空間安裝**會把 Omarchy 放入磁碟機上未配置的空間。這就是與 Windows 或其他作業系統雙重開機的做法。你需要先在 Windows 中關閉 BitLocker。請參閱[雙重開機安裝](04-dual-boot-install.md)。

### 使用有線或 2.4ghz 鍵盤！

完整磁碟加密不允許你在開機時從 Bluetooth 鍵盤輸入密碼，就像你無法在 PC 上用 Bluetooth 鍵盤進入 BIOS 一樣。你需要一把使用 2.4ghz 接收器的鍵盤，或是有線鍵盤（而且有線的延遲本來就好得多！）。我個人很愛 [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)！

### 為另一位擁有者安裝

如果你正在為別人（家人、新進員工、買家）設定一台機器，就不該代替對方回答個人問題。在安裝程式的第一個畫面（鍵盤選擇）按下 `Ctrl + C`，Omarchy 就會提議改為另一位擁有者準備這台機器。

系統會立刻安裝，但所有個人設定（鍵盤配置、使用者名稱、密碼）都會延後到機器第一次開機時才進行。磁碟機仍然會加密，而且新擁有者在第一次開機時選擇的密碼，也會同時成為加密密碼。

你已經使用過的機器，也可以不用重新安裝就交給別人。請參閱[重置電腦](49-security.md)。

### 無人參與安裝

把設定放在第二台磁碟機上交給 ISO 時，它也能完全自行安裝，不需要鍵盤，也不需要精靈。這就是把 Omarchy 當作 VM 與大量機器基礎映像檔的做法。請參閱[無人參與安裝](06-unattended-installs.md)。

### 加密

沒有不加密安裝的選項。對任何可能遺失或被偷的電腦來說，這都是安全且負責任的選擇。你不會想讓任何拿到你硬體的人都能取得你的資料！

對於必須在沒人在場輸入磁碟密碼的情況下開機的機器，例如遠端機器，或是你已經交給 agent 操作的機器，請改開啟 [Passwordless login](49-security.md#passwordless-login)。

### 卡住時求助

如果你卡住了，通常可以在[社群 Discord](https://omarchy.org/discord) 的 _#omarchy-help_ 頻道找到願意幫忙的人。
