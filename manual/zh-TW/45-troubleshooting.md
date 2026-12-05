# 疑難排解

### 我更新後把系統搞壞了！

先嘗試將你的系統[還原](47-system-snapshots.md)到最近一次更新前的版本。如果沒用，請使用 `omarchy-debug`，並在 Discord 的 #omarchy-help 分享你的問題。如果這些方法全都失敗，你可以使用 `omarchy-reinstall` 重新安裝預設設定與套件。

### 為什麼有些應用程式在我的顯示器上這麼大？

Omarchy 預設 GTK 與 X11 應用程式使用的是 2x 高解析度顯示器，因此在你於顯示面板（`Super + Ctrl + D`）選擇縮放比例之前，會將 `GDK_SCALE` 設為 2。如果你使用的是 1x 顯示器，而 GTK 或 X11 應用程式顯示得過大，請在顯示面板中為其選擇 1x，或將 `hl.env("GDK_SCALE", "1")` 加入 `~/.config/hypr/monitors.lua`（然後重新啟動任何顯示過大的應用程式）。請參閱[顯示器手冊](33-monitors.md)。

對於 Spotify，你可以使用 `Ctrl + Minus` 縮小 UI（使用 `Ctrl + Plus` 則可放大）。

### 為什麼我所有的 Super 鍵綁定都停止運作了？

在某些 ASUS ROG 與 TUF 筆記型電腦上，`Fn + Super` 是一個很容易忽略的組合鍵，會切換韌體的 Windows 鍵鎖定（設計目的是為了玩遊戲，讓你不會不小心離開遊戲）。畫面上不會有任何提示告訴你這件事已經發生。鎖定開啟時，Super 完全不會發出任何訊號——因此每個使用 Super 的 Omarchy 綁定都會就此停止，看起來就像 Hyprland 壞掉了一樣。

在你深入研究 `~/.config/hypr/` 之前，先按一次 `Fn + Super`，如果這樣沒有讓 Super 恢復，再按一次，以免讓鎖定保持開啟。這不是 Fn-lock，Fn-lock 只會改變 F 鍵列的功能。

### 我的 Wi-Fi、Bluetooth、音訊或觸控板突然不能用了

在重新開機之前，先嘗試單獨重新啟動出問題的子系統。Omarchy 選單中的 _Update > Hardware_ 有 Wi-Fi、Bluetooth、Audio 與 Trackpad，重新載入其中一項，就能解決大多數「五分鐘前還好好的」情況——Bluetooth 耳機無法重新連線、觸控板在暫停後失效，或是拔掉顯示器時聲音消失。

### 為什麼我的外接喇叭沒有聲音？

很可能是因為它們沒有被設為主要輸出。點擊列右側的喇叭圖示，就會開啟音量彈出視窗，你可以在其中選擇輸出裝置（也可以混合各應用程式的音量）。

### 我的筆記型電腦喇叭聽起來怪怪的

在某些筆記型電腦上，Omarchy 會自動套用喇叭調校，校正內建喇叭的頻率響應。`omarchy audio tuning status` 會告訴你你的機器上是否有啟用中的調校，而如果你寧願聽喇叭的原始聲音，`omarchy audio tuning off` 可以將其關閉。

### 為什麼我無法用我的密碼登入或 sudo？

你很可能輸入錯了十次，因此被鎖定。鎖定會在兩分鐘後自行解除。如果你等不了，而且這發生在鎖定畫面上，你可以按 `CTRL + ALT + F2` 啟動新的 TTY，在其中以 root 登入，然後執行 `faillock --reset --user [your-username]`。這樣就會重設鎖定，你就可以繼續了。

### 我的密碼被接受了，但我又回到登入畫面

損壞的工作階段環境檔案可能會阻止桌面啟動，即使你的密碼正確也一樣。在編輯 `~/.config/uwsm/env.d/` 之後，這一點尤其值得檢查。

按 `Ctrl + Alt + F2`，使用你平常的使用者名稱與密碼登入，並檢查目前這次開機的使用者日誌：

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

尋找指出你某個環境檔案名稱的錯誤，例如 `bad substitution`，它就出現在表示找不到 env output mark 的訊息之前。在再次嘗試登入之前，將該檔案移出 `env.d`。例如，如果錯誤指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM 會跳過有語法錯誤的檔案，但像 `bad substitution` 這種只有在檔案執行時才會出現的致命錯誤，仍然可能會阻止桌面啟動。系統快照還原不會修復這些檔案，因為 `/home` 不會被還原。

一旦你可以登入，請先修正儲存的副本，再將它移回去。`sh -n` 可以在不執行檔案的情況下找出語法錯誤，但無法找出檔案被讀入執行時發生的所有錯誤。測試變更時，請保持一個可運作的終端機開啟。

### 為什麼我的 1Password SSH Agent / CLI 的 1Password 授權提示沒有出現？

這可能有 2 個原因：

要讓完整的核准提示出現，Settings > Advanced > Use Hardware Acceleration 必須開啟。_注意：這需要重新開機後才會開始生效。_

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

或是，自開機以來你還沒有啟動過 1Password，提示就不會出現。
