# 疑難排解

這一章是給出問題的時候用的。在下面找你的症狀。「如何做……」之類的問題，請看[常見問題](51-faq.md)。

如果你的問題不在這裡，在終端機執行 `omarchy debug`。選擇 _Upload log_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。如果你離線，選擇 _Save in current directory_，等恢復上線後再分享日誌。

## 安裝與開機啟動

### USB 隨身碟無法開機

在用隨身碟開機之前，請在你的 UEFI 設定（韌體設定畫面，也稱為 BIOS）中關閉 **Secure Boot**，但保持 **TPM 2.0** 開啟。Secure Boot 開著時，安裝程式無法啟動。Omarchy 安裝完成後，你可以再[重新設定 Secure Boot](49-security.md#secure-boot)。請參閱[安裝 Omarchy](02-getting-started.md)。

### 開機時無法輸入磁碟密碼

你大概是用 Bluetooth 鍵盤。開機時無法用它輸入磁碟密碼，就像在 PC 上你無法用 Bluetooth 鍵盤進 BIOS 一樣。請用有線鍵盤，或用帶 2.4GHz 接收器的鍵盤。請參閱[安裝 Omarchy](02-getting-started.md)。

### Windows 從開機選單消失了

執行 `omarchy boot backend` 查看你用的是哪個開機載入程式。使用 `systemd-boot` 時，在電腦啟動時按住 `Space` 顯示選單，如果 Windows 沒有列在裡面，改從電腦自己的開機選單選擇 Windows Boot Manager。使用 `limine` 時，執行 `limine-scan` 加入 Windows。請參閱[雙重開機](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求 BitLocker 修復金鑰

這是從 Omarchy 的開機選單啟動有 BitLocker 的 Windows 時會發生的情況。改從電腦自己的開機選單啟動它。請參閱[雙重開機](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 設定失敗或回報錯誤

請參閱 [Secure Boot 疑難排解表](49-security.md#troubleshooting)。

## 更新

### 更新把我的系統弄壞了

回復到更新前剛拍下的快照：請參閱[系統快照](48-system-snapshots.md)。如果這樣還修不好，執行 `omarchy debug`，選擇 _Upload log_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。最後手段是 `omarchy reinstall`，它會把所有預設套件和設定裝回來，並覆寫你自己的設定變更。請參閱[重設回預設值](44-dotfiles.md#resetting-to-the-defaults)。

## 登入

### 登入或 sudo 時我的密碼被拒絕

你大概是連續輸錯十次，然後被鎖住了。鎖定會在兩分鐘後自行解除。

如果你有另一個管理員帳號，按 `Ctrl + Alt + F2` 在文字主控台登入那個帳號，並執行 `sudo faillock --reset --user <your-username>`。否則，等鎖定解除後再試一次。

### 我的密碼被接受了，但我又回到登入畫面

損壞的工作階段環境檔案可能讓桌面無法啟動，即使你的密碼是正確的。編輯過 `~/.config/uwsm/env.d/` 之後，這一點特別值得檢查。

按 `Ctrl + Alt + F2`，用你平常的使用者名稱和密碼登入，並檢查本次開機的使用者日誌：

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

找找是否有錯誤指名你的某個環境檔案，例如 `bad substitution`，且位置就在一則說找不到 env 輸出標記的訊息之前。再次嘗試登入之前，把該檔案移出 `env.d`。例如，如果錯誤指名的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM 是啟動桌面的工作階段管理員，它會跳過有語法錯誤的檔案，但像 `bad substitution` 這種只有在檔案執行時才會出現的致命錯誤，仍然可能讓桌面無法啟動。系統快照回復修不好這些檔案，因為 `/home` 不會被回復。

等你可以登入後，先修好保存的副本再把它移回去。`sh -n` 不執行檔案就能抓出語法錯誤，但無法抓出檔案被 source 時發生的所有錯誤。測試變更時，請保持一個能用的終端機開著。

### 桌面無法啟動，或這台機器記憶體太少跑不動桌面

Tiny 是拿掉視窗管理員以外一切東西的 Omarchy。你會得到帶有你的快捷鍵和真正視窗的 Hyprland、一個有工作區、時鐘和電池的小型狀態列，以及用 `Super + Space` 開啟的小型啟動器，它能開啟應用程式，也能重新開機或關機。頂部列、面板、通知和動畫都會保持關閉。

你會想用它有兩種情況：完整桌面起不來時用它找回去，或在記憶體非常少的機器上運行（一台 2 GB 的筆電、一台 Raspberry Pi），或在一台應該把所有記憶體都給單一工作的機器上運行，例如本地模型。

桌面壞掉時，只進去這一次開機：

1. 在電腦啟動時叫出開機選單。在 systemd-boot 上按住 `Space`。在 Limine 上，它一出現就按任意鍵。（以前一切正常時，`omarchy boot backend` 已經告訴你你用的是哪一個；如果你不知道，兩個都試。）
2. 在 systemd-boot 上選擇 _Tiny Omarchy_。在 Limine 上，在 Omarchy 項目上按 `e`，並在 kernel 指令列末尾加上 `omarchy.tiny`。
3. 登入、開啟終端機，並修好壞掉的東西。下一次開機就會回到完整桌面。

一直留在 Tiny，直到你說要離開為止：

1. 開啟系統選單（`Super + Escape`），按住 `Ctrl`，_Reboot_ 就會變成 _Reboot into Tiny_。或執行 `omarchy system tiny on`。
2. 要回來，執行 `omarchy system tiny off`，它會重新開機進入完整桌面。

`omarchy system tiny status` 會告訴你你現在在哪一個，以及下一次開機會是哪一個。

在 Tiny 裡有幾件事運作方式不同，因為平常做這些事的部件沒有在運行：

- 用 `Super + Ctrl + L` 鎖定、闔上上蓋，或暫停，都會把你登出到登入畫面。機器閒置時不會有任何東西鎖定，但在筆電上，十分鐘沒有打字或移動指標後螢幕會關閉（僅捲動、點擊或觸碰不算），按任意鍵就會重新開啟。影片和遊戲會讓它保持開啟。
- 沒有通知。
- Wi-Fi 和 Bluetooth 從終端機設定：Wi-Fi 用 `nmtui`，在使用 `omarchy bluetooth` 之前用 `omarchy bluetooth start` 開啟 Bluetooth。
- 任何本來會跳出密碼提示的東西，改成需要在終端機裡用 `sudo`。
- 主題用 `omarchy theme set` 變更。

## 鍵盤與顯示器

### 我的 Super 快捷鍵全都失效了

在某些 ASUS ROG 和 TUF 筆電上，`Fn + Super` 是一個很容易忽略的組合鍵，它會切換韌體的 Windows 鍵鎖定（本來是為了打遊戲，讓你不會不小心離開遊戲）。畫面上沒有任何東西會告訴你它發生了。鎖定開啟時，Super 完全不發出任何東西，所以每個用到 Super 的 Omarchy 快捷鍵就直接失效，看起來就像 Hyprland 壞了。

在你深入翻 `~/.config/hypr/` 之前，先按一次 `Fn + Super`，如果這樣沒有讓 Super 回來，再按一次，才不會把鎖定留在開啟狀態。這不是 Fn-lock，Fn-lock 只會改變 F 鍵列的行為。

### 有些應用程式在我的顯示器上大得離譜

GTK 和 X11 應用程式一開始是按 2x 顯示器繪製的。如果你用的是 1x 顯示器，在顯示器面板（`Super + Ctrl + D`）裡為它選 1x，然後重新啟動任何過大的應用程式。請參閱[顯示器](34-monitors.md#when-some-apps-come-out-oversized)。

對 Spotify，你可以用 `Ctrl + Minus` 縮小 UI（用 `Ctrl + Plus` 放大）。

## 硬體

### 我的硬體全都正常運作嗎？

在終端機執行 `omarchy rollcall`。它會檢查在新硬體或不尋常硬體上容易缺失的東西，並對每一項說明 pass、fail 或 skip，以及原因：

| 檢查項目 | 通過條件 |
| --- | --- |
| `wifi` | Wi-Fi 網卡有驅動程式，且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驅動程式，且已通電 |
| `audio-output` | 喇叭或耳機可以接入聲音系統 |
| `audio-input` | 內建麥克風也可以（筆電） |
| `panel` | 內建螢幕已連接（筆電） |
| `backlight` | 內建螢幕的亮度可以設定（筆電） |
| `touchpad` | 已偵測到內建觸控板（筆電） |
| `graphics` | 桌面由 GPU 繪製，而不是 CPU |
| `battery` | 可以讀取電池電量和健康狀態 |
| `services` | 沒有系統服務失敗 |

你的機器沒有的硬體會被跳過，你自己關掉的無線裝置也會被跳過。硬體在那裡卻沒有可用的驅動程式，就是失敗。

指名要執行的檢查就只跑那些，例如 `omarchy rollcall wifi bluetooth`。它不會改變任何東西，也不需要密碼。

這份報告會省略任何個人資訊，例如網路名稱、序號和你的使用者名稱，所以你可以把它直接貼到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help。

### Wi-Fi、Bluetooth、音訊或觸控板突然罷工了

重新開機之前，先試著單獨重新啟動出問題的那一塊。Omarchy 選單（`Super + Space`）裡的 _Update > Hardware_ 有 Wi-Fi、Bluetooth、Audio 和 Trackpad，重新載入其中之一就能解決大多數「五分鐘前還好好的」情況：Bluetooth 耳機不肯重新連接、暫停後觸控板沒反應、拔掉顯示器時聲音消失。

### 我的外接喇叭沒有聲音

大概是因為它們沒有被設為主要輸出。點擊頂部列右側的喇叭圖示，它會開啟音量面板，你可以在那裡選擇輸出裝置（也可以混各個應用程式的音量）。

### 我的筆電喇叭聽起來怪怪的

在某些筆電上，Omarchy 會自動套用一種喇叭調校，校正內建喇叭的頻率響應。`omarchy audio tuning status` 會告訴你你的機器上是否有一個正在生效，`omarchy audio tuning off` 則會在你寧願聽喇叭原始聲音時把它關掉。

### 暫停或休眠運作不可靠

不是所有硬體都睡得好。你可以用 `omarchy toggle suspend` 隱藏暫停，用 `omarchy hibernation remove` 移除休眠。請參閱[電源、睡眠與休眠](37-system-sleep.md)。

### 我 Intel Mac 上的相機沒有出現

它的韌體在 Mac 上線後就會下載一次。請參閱 [FaceTime HD 相機](05-mac-support.md#the-facetime-hd-camera)。

## 應用程式

### 1Password 針對 SSH agent 或 CLI 的授權提示沒有出現

有兩個可能的原因：

1. 硬體加速被關掉了。要讓豐富的批准提示出現，1Password 中的 _Settings > Advanced > Use Hardware Acceleration_ 必須開啟。這需要重新開機才會開始生效。
2. 你開機後還沒有啟動過 1Password。啟動它，提示就會出現。

![1Password 的進階設定，已勾選 Use Hardware Acceleration](images/troubleshooting-1password.webp)
