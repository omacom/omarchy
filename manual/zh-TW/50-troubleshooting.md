# 疑難排解

本章是寫給有東西壞掉的時候看的。在下面找出你的症狀。如果是「我要怎麼……」這類問題，請看[常見問題](51-faq.md)。

如果你的問題不在這裡，在終端機執行 `omarchy debug`。選擇_上傳記錄_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。如果你離線，選擇_儲存在目前目錄_，等你重新上線後再分享記錄。

## 安裝與開機

### USB 隨身碟無法開機

在從隨身碟開機之前，先在 UEFI 設定（韌體設定畫面，也稱為 BIOS）中關閉 **Secure Boot**，但保持 **TPM 2.0** 開啟。Secure Boot 開著時，安裝程式無法啟動。Omarchy 安裝完成後，你可以再[設定 Secure Boot](49-security.md#secure-boot)。請參閱[安裝 Omarchy](02-getting-started.md)。

### 開機時無法輸入磁碟密碼

你很可能在用 Bluetooth 鍵盤。開機時無法用 Bluetooth 鍵盤輸入磁碟密碼，就像你無法用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。請使用有線鍵盤，或使用 2.4GHz 接收器的鍵盤。請參閱[安裝 Omarchy](02-getting-started.md)。

### Windows 從開機選單中消失了

執行 `omarchy boot backend` 來查看你用的是哪個開機載入程式。使用 `systemd-boot` 時，在電腦開機時按住 `Space` 來顯示選單，如果 Windows 沒有列出，請改從電腦自己的開機選單中選擇 Windows Boot Manager。使用 `limine` 時，執行 `limine-scan` 來新增 Windows。請參閱[雙重開機](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求提供 BitLocker 修復金鑰

這在從 Omarchy 的開機選單啟動有 BitLocker 的 Windows 時會發生。請改從電腦自己的開機選單啟動它。請參閱[雙重開機](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 設定失敗或回報錯誤

請參閱 [Secure Boot 疑難排解表格](49-security.md#troubleshooting)。

## 更新

### 某次更新把我的系統弄壞了

回復到更新前剛拍攝的快照：請參閱[系統快照](48-system-snapshots.md)。如果這樣無法修復，執行 `omarchy debug`，選擇_上傳記錄_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。作為最後手段，`omarchy reinstall` 會將所有預設套件與設定放回來，並覆寫你自己的設定變更。請參閱[重設為預設值](44-dotfiles.md#resetting-to-the-defaults)。

## 登入

### 我的密碼在登入或 sudo 時被拒絕

你很可能打錯十次，然後被鎖住了。鎖定會在兩分鐘後自行解除。

如果你有另一個管理員帳戶，按 `Ctrl + Alt + F2` 在文字主控台登入該帳戶，並執行 `sudo faillock --reset --user <your-username>`。否則，等鎖定解除後再試一次。

### 我的密碼被接受了，但我又回到登入畫面

損壞的工作階段環境檔案可能使桌面無法啟動，即使你的密碼正確也一樣。在編輯 `~/.config/uwsm/env.d/` 後，這尤其值得檢查。

按 `Ctrl + Alt + F2`，用你平常的使用者名稱和密碼登入，並檢查目前這次開機的使用者日誌：

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

尋找有指出你其中一個環境檔案名稱的錯誤，並在再次嘗試登入之前，將該檔案移出 `env.d`。例如，如果錯誤指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

覆寫設定執行時的致命錯誤可能使桌面無法啟動。系統快照回復會讓這些在 `/home` 中的檔案保持原樣。

一旦你可以登入，在移回去之前先修復儲存的副本。`bash -n` 可以在不執行檔案的情況下找出語法錯誤。測試變更時，請保持一個能正常運作的終端機開啟。

### 桌面無法啟動，或是機器的記憶體不足以執行桌面

Tiny 就是把視窗管理員以外的東西都拿掉的 Omarchy。你會得到具有你的快捷鍵與真實視窗的 Hyprland、一個有工作區、時鐘和電池的小型狀態列，以及一個在 `Super + Space` 上開啟應用程式並重新開機或關機的小型啟動器。頂端列、面板、通知和動畫都會保持關閉。

你會想用它的情況有兩種：當完整桌面起不來時，作為回來的路；或是用在一台記憶體非常少的機器上（2 GB 的筆記型電腦、Raspberry Pi），或是應該把所有記憶體都給一份工作的機器上，例如本機模型。

若要在桌面壞掉時只進入一次：

1. 電腦開機時叫出開機選單。在 systemd-boot 上，按住 `Space`。在 Limine 上，它一出現就按任意鍵。（`omarchy boot backend` 在一切還正常時就告訴你你用的是哪一個；如果你不知道，兩種都試試。）
2. 在 systemd-boot 上，選擇 _Tiny Omarchy_。在 Limine 上，在 Omarchy 項目上按 `e`，並將 `omarchy.tiny` 加到核心命令列的末尾。
3. 登入、開啟終端機，並修復壞掉的東西。下一次開機就會回到完整桌面。

若要一直停留在 Tiny，直到你另有指示：

1. 開啟系統選單（`Super + Escape`），按住 `Ctrl`，_重新開機_就會變成_重新開機進入 Tiny_。或是執行 `omarchy system tiny on`。
2. 若要回來，執行 `omarchy system tiny off`，它會重新開機進入完整桌面。

`omarchy system tiny status` 會告訴你你現在在哪一個，以及下一次開機將會是哪一個。

在 Tiny 中，有幾件事的運作方式不同，因為通常負責它們的部件並未執行：

- 用 `Super + Ctrl + L` 鎖定、闔上上蓋，或是暫停，都會將你登出到登入畫面。機器閒置時沒有任何東西會被鎖定，但在筆記型電腦上，螢幕會在十分鐘沒有打字或移動指標後關閉（光是捲動、點按或觸碰不算），而且任何按鍵都會把它再打開。影片和遊戲會讓它保持開啟。
- 沒有通知。
- Wi-Fi 與 Bluetooth 要從終端機設定：Wi-Fi 用 `nmtui`，在使用 `omarchy bluetooth` 之前用 `omarchy bluetooth start` 開啟 Bluetooth。
- 任何本來會跳出密碼提示的東西，改而需要在終端機中用 `sudo`。
- 主題用 `omarchy theme set` 變更。

## 鍵盤與顯示器

### 我所有的 Super 快捷鍵都停止運作了

在某些 ASUS ROG 與 TUF 筆記型電腦上，`Fn + Super` 是一個容易被忽略的組合鍵，可切換韌體的 Windows 鍵鎖定（本來是為了打遊戲，這樣你就不會意外離開遊戲）。畫面上沒有任何東西會告訴你它發生了。鎖定開啟時，Super 完全不發出任何東西，所以每個用到 Super 的 Omarchy 快捷鍵就會直接停止，看起來像是 Hyprland 壞了。

在深入研究 `~/.config/hypr/` 之前，先按一次 `Fn + Super`，如果這樣沒有讓 Super 回來，再按一次，這樣你就不會讓鎖定保持開啟。這不是 Fn-lock，Fn-lock 只會改變 F 鍵列的功能。

### 有些應用程式在我的顯示器上太大或太小

GTK 與 X11 應用程式在所有顯示器之間共用一個縮放比例。當連接了多個螢幕時，應用程式在密度較高的那個螢幕上可能看起來很小。如果應用程式過大，請檢查 `~/.config/hypr/monitors.lua` 中是否有 `GDK_SCALE` 覆寫。在顯示器面板（`Super + Ctrl + D`）中為你的顯示器挑一個縮放比例，並重新啟動受影響的應用程式。請參閱[顯示器](34-monitors.md#when-some-apps-come-out-oversized)。

對於 Spotify，你可以用 `Ctrl + Minus` 來縮小 UI（用 `Ctrl + Plus` 來放大）。

## 硬體

### 我所有的硬體都能正常運作嗎？

在終端機執行 `omarchy rollcall`。它會檢查在新硬體或不常見的硬體上容易缺失的東西，並針對每一項說明通過、失敗或跳過，以及原因：

| 檢查 | 通過的條件 |
| --- | --- |
| `wifi` | Wi-Fi 介面卡有驅動程式，且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驅動程式，且已通電 |
| `audio-output` | 喇叭或耳機可連通到聲音系統 |
| `audio-input` | 內建麥克風也可以（筆記型電腦） |
| `panel` | 內建螢幕已連接（筆記型電腦） |
| `backlight` | 內建螢幕的亮度可以設定（筆記型電腦） |
| `touchpad` | 偵測到內建觸控板（筆記型電腦） |
| `graphics` | 桌面由 GPU 而非 CPU 繪製 |
| `battery` | 可以讀取電池電量與健康狀態 |
| `services` | 沒有系統服務失敗 |

你機器沒有的硬體就會跳過，你自己關閉的無線電也會跳過。有硬體在那裡但沒有能運作的驅動程式，就是失敗。

指定要執行的檢查就只跑其中一些，例如 `omarchy rollcall wifi bluetooth`。它不會改變任何東西，也不需要密碼。

報告會省略任何個人資訊，例如網路名稱、序號和你的使用者名稱，所以你可以把它直接貼到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help 中。

### Wi-Fi、Bluetooth、音訊或觸控板突然停止運作了

在重新開機之前，先試著單獨重新啟動出問題的那一塊。Omarchy 選單（`Super + Space`）中的_更新 > 硬體_有 Wi-Fi、Bluetooth、Audio 和 Trackpad，重新載入其中一個就可以解決大多數「五分鐘前還好好的」情況：一個無法重新連線的 Bluetooth 耳機、一個在暫停後死掉的觸控板、當你拔掉顯示器時消失的聲音。

### 我的外接喇叭沒有在播放

很可能是因為它們沒有被設為主要輸出。點按頂端列右側的喇叭圖示，它會開啟音量面板，你可以在其中選擇輸出裝置（並且也可以混合每個應用程式的音量）。

### 我的筆記型電腦喇叭聽起來不對勁

在某些筆記型電腦上，Omarchy 會自動套用一項喇叭調校，校正內建喇叭的頻率響應。`omarchy audio tuning status` 會告訴你你的機器上是否啟用了這項功能，而 `omarchy audio tuning off` 則能在你更想聽喇叭原聲的時候將它關閉。

### 暫停或休眠無法可靠地運作

並非所有硬體都能好好睡眠。你可以用 `omarchy toggle suspend` 隱藏暫停，並用 `omarchy hibernation remove` 移除休眠。請參閱[電源、睡眠與休眠](37-system-sleep.md)。

### 我的 Intel Mac 上的相機沒有出現

它的韌體會在 Mac 上線後下載。請參閱 [FaceTime HD 相機](05-mac-support.md#the-facetime-hd-camera)。

## 應用程式

### 1Password 對 SSH agent 或 CLI 的授權提示沒有出現

可能的原因有兩個：

1. 硬體加速已關閉。為了讓豐富的核准提示出現，必須在 1Password 中開啟_設定 > 進階 > 使用硬體加速_。這需要重新開機後才會開始運作。
2. 你自開機後還沒有啟動 1Password。啟動它，提示就會出現。

![1Password 的進階設定，「使用硬體加速」已勾選](images/troubleshooting-1password.webp)
