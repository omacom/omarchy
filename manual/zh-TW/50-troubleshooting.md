# 疑難排解

本章是給東西壞掉的時候用的。在下面找到你的症狀。關於「我該怎麼⋯⋯」這類問題，請看 [常見問題](51-faq.md)。

如果這裡沒有你的問題，在終端機執行 `omarchy debug`。選擇 _Upload log_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。如果你在離線狀態，選擇 _Save in current directory_，等你回到線上時再分享記錄檔。

## 安裝與啟動

### USB 隨身碟無法開機

在從隨身碟開機之前，先在 UEFI 設定（韌體設定畫面，也稱為 BIOS）裡關閉 **Secure Boot**，但讓 **TPM 2.0** 保持開啟。Secure Boot 開著的時候，安裝程式無法啟動。Omarchy 安裝完成後，你可以再次[設定 Secure Boot](49-security.md#secure-boot)。請參閱[安裝 Omarchy](02-getting-started.md)。

### 啟動時無法輸入磁碟密碼

你大概是在用 Bluetooth 鍵盤。啟動時無法用 Bluetooth 鍵盤輸入磁碟密碼，就像你無法用 Bluetooth 鍵盤在 PC 上進入 BIOS 一樣。請改用有線鍵盤，或使用 2.4GHz 接收器的鍵盤。請參閱[安裝 Omarchy](02-getting-started.md)。

### Windows 從開機選單消失了

執行 `omarchy boot backend` 來查看你用的是哪一種開機載入程式。使用 `systemd-boot` 時，在電腦啟動時按住 `Space` 就會顯示選單，如果 Windows 沒有列出來，改從電腦自己的開機選單選擇 Windows Boot Manager。使用 `limine` 時，執行 `limine-scan` 來加入 Windows。請參閱[雙系統安裝](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求 BitLocker 修復金鑰

當啟用了 BitLocker 的 Windows 從 Omarchy 的開機選單啟動時，就會發生這種情況。改從電腦自己的開機選單啟動它。請參閱[雙系統安裝](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 設定失敗或回報錯誤

請參閱 [Secure Boot 疑難排解表格](49-security.md#troubleshooting)。

## 更新

### 更新把我的系統弄壞了

回復到更新前剛拍的快照：請參閱[系統快照](48-system-snapshots.md)。如果這樣無法解決，執行 `omarchy debug`，選擇 _Upload log_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。最後手段是執行 `omarchy reinstall`，它會還原每一個預設套件與設定，並覆寫你自己的設定變更。請參閱[重設為預設值](44-dotfiles.md#resetting-to-the-defaults)。

## 登入

### 我的密碼在登入或 sudo 時被拒絕

你大概是連續打錯十次，然後被鎖住了。鎖定會在兩分鐘後自己解除。

如果你還有另一個管理員帳號，按 `Ctrl + Alt + F2` 在文字主控台登入那個帳號，並執行 `sudo faillock --reset --user <your-username>`。否則，就等鎖定解除後再試一次。

### 我的密碼被接受了，但我又回到登入畫面

即使密碼正確，損壞的工作階段環境檔案也可能讓桌面無法啟動。在編輯 `~/.config/uwsm/env.d/` 之後，這一點特別值得檢查。

按 `Ctrl + Alt + F2`，用你平常的使用者名稱與密碼登入，並檢查目前這次開機的使用者日誌：

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

尋找指出你其中一個環境檔案名稱的錯誤，並在再次嘗試登入之前，把那個檔案移出 `env.d`。例如，如果錯誤指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

覆寫設定執行時發生致命錯誤，也可能讓桌面無法啟動。系統快照回復會讓 `/home` 裡的這些檔案保持原樣。

等你能登入之後，先修正儲存的那份副本，再把它移回去。`bash -n` 能在不執行檔案的情況下抓出語法錯誤。測試變更時，請保持一個能正常運作的終端機開著。

### 桌面無法啟動，或機器的記憶體太少，不足以執行桌面

Tiny 是把 Omarchy 除了視窗管理器以外的東西全都拿掉的版本。你會得到 Hyprland，包含你的快捷鍵與真正的視窗、一個有工作區、時鐘與電池的小狀態列，以及在 `Super + Space` 上的小啟動器，可以開啟應用程式，以及重新開機或關機。頂部列、面板、通知與動畫都會保持關閉。

你會在兩種情況下需要它：一是完整桌面無法啟動時，作為重新進去的方法；二是在記憶體非常少的機器上執行它，例如 2 GB 的筆記型電腦、Raspberry Pi，或是應該把全部記憶體都給單一工作的機器，例如本機模型。

要在桌面壞掉時，只以這種方式開機一次：

1. 在電腦啟動時叫出開機選單。在 systemd-boot 上，按住 `Space`。在 Limine 上，它一出現就按任意鍵。（`omarchy boot backend` 在一切都還正常的時候，早就告訴你你用的是哪一種了；如果你不知道，兩種都試試看。）
2. 在 systemd-boot 上，選擇 _Tiny Omarchy_。在 Limine 上，在 Omarchy 項目上按 `e`，並在核心命令列末尾加入 `omarchy.tiny`。
3. 登入，開啟終端機，並修好壞掉的東西。下一次開機就會回到完整桌面。

要一直留在 Tiny，直到你另行指示為止：

1. 開啟系統選單（`Super + Escape`），按住 `Ctrl`，_Reboot_ 就會變成 _Reboot into Tiny_。或是執行 `omarchy system tiny on`。
2. 要回來，執行 `omarchy system tiny off`，它會重新開機進入完整桌面。

`omarchy system tiny status` 會告訴你目前在哪一個，以及下一次開機將會是哪一個。

在 Tiny 裡，有些東西運作方式不同，因為平常負責處理它們的元件沒有在執行：

- 用 `Super + Ctrl + L` 鎖定、闔上上蓋，或是進入待機，都會把你登出到登入畫面。機器閒置時，不會有任何東西鎖定，但在筆記型電腦上，螢幕會在十分鐘沒有打字或移動指標之後關閉（只有捲動、點按或觸控不算），按任意鍵就會把它重新開啟。影片與遊戲會讓它保持開啟。
- 沒有通知。
- Wi-Fi 與 Bluetooth 從終端機設定：Wi-Fi 用 `nmtui`，而在使用 `omarchy bluetooth` 之前，用 `omarchy bluetooth start` 開啟 Bluetooth。
- 任何本來會跳出密碼提示的操作，改為需要在終端機使用 `sudo`。
- 主題用 `omarchy theme set` 變更。

## 鍵盤與顯示器

### 我的 Super 快捷鍵全部都不能用了

在某些 ASUS ROG 與 TUF 筆記型電腦上，`Fn + Super` 是一個很容易漏看的組合鍵，它會切換韌體的 Windows 鍵鎖定（本來是給遊戲用的，讓你不會不小心離開遊戲）。畫面上不會有任何提示告訴你發生了這件事。鎖定開啟時，Super 完全不會發出任何訊號，所以每一個使用 Super 的 Omarchy 快捷鍵都會直接停止運作，看起來像是 Hyprland 壞掉了。

在你深入翻 `~/.config/hypr/` 之前，先按一次 `Fn + Super`，如果這樣無法讓 Super 回來，再按一次，以免讓鎖定保持開啟。這不是 Fn-lock，Fn-lock 只會改變 F 鍵列的行為。

### 有些應用程式在我的顯示器上變得超大

GTK 與 X11 應用程式一開始是按照 2x 顯示器來繪製的。如果你用的是 1x 顯示器，在顯示器面板（`Super + Ctrl + D`）裡為它選擇 1x，然後重新啟動任何過大的應用程式。請參閱[顯示器](34-monitors.md#when-some-apps-come-out-oversized)。

對於 Spotify，你可以用 `Ctrl + Minus` 縮小 UI（也可以用 `Ctrl + Plus` 把它放大）。

## 硬體

### 我的硬體全都正常運作嗎？

在終端機執行 `omarchy rollcall`。它會檢查在新硬體或不常見硬體上容易缺失的項目，並針對每一項說明通過、失敗或略過，以及原因：

| 檢查項目 | 通過條件 |
| --- | --- |
| `wifi` | Wi-Fi 介面卡有驅動程式，且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驅動程式，且已通電 |
| `audio-output` | 喇叭或耳機可以連接到聲音系統 |
| `audio-input` | 內建麥克風也可以（筆記型電腦） |
| `panel` | 內建螢幕已連接（筆記型電腦） |
| `backlight` | 內建螢幕的亮度可以設定（筆記型電腦） |
| `touchpad` | 已偵測到內建觸控板（筆記型電腦） |
| `graphics` | 桌面由 GPU 繪製，而不是 CPU |
| `battery` | 可以讀取電池電量與健康狀態 |
| `services` | 沒有任何系統服務失敗 |

你的機器上沒有的硬體會被略過，你自己關掉的無線電也會被略過。硬體明明在，卻沒有可運作的驅動程式，就算是失敗。

指定要執行的檢查項目，就只會執行其中一部分，例如 `omarchy rollcall wifi bluetooth`。它不會改變任何東西，也不需要密碼。

這份報告會省略任何個人資訊，例如網路名稱、序號與你的使用者名稱，所以你可以直接把它貼到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help。

### Wi-Fi、Bluetooth、音訊或觸控板突然不能用了

在重新開機之前，先試著單獨重新啟動出問題的那一項。Omarchy 選單（`Super + Space`）裡的 _Update > Hardware_ 有 Wi-Fi、Bluetooth、Audio 與 Trackpad，重新載入其中一項，就能解決大多數「五分鐘前還好好的」情況：無法重新連線的 Bluetooth 耳機、待機之後沒反應的觸控板、拔掉螢幕之後消失的聲音。

### 我的外接喇叭沒有聲音

大概是因為它們沒有被設為主要輸出。點按頂部列右側的喇叭圖示，它會開啟音量面板，你可以在那裡選擇輸出裝置（也可以混音每一個應用程式的音量）。

### 我的筆記型電腦喇叭聽起來怪怪的

在某些筆記型電腦上，Omarchy 會自動套用喇叭調校，來修正內建喇叭的頻率響應。`omarchy audio tuning status` 會告訴你，你的機器上是否有正在作用中的調校，如果你寧願聽喇叭原始的聲音，`omarchy audio tuning off` 會把它關掉。

### 待機或休眠運作不可靠

不是所有硬體都睡得好。你可以用 `omarchy toggle suspend` 隱藏待機，並用 `omarchy hibernation remove` 移除休眠。請參閱[電源、睡眠與休眠](37-system-sleep.md)。

### 我 Intel Mac 上的相機沒有出現

它的韌體會在 Mac 連上網路之後下載。請參閱 [FaceTime HD 相機](05-mac-support.md#the-facetime-hd-camera)。

## 應用程式

### 1Password 針對 SSH agent 或 CLI 的授權提示沒有出現

有兩個可能的原因：

1. 硬體加速被關掉了。要讓豐富的核准提示出現，1Password 裡的 _Settings > Advanced > Use Hardware Acceleration_ 必須開啟。這需要重新開機才會開始生效。
2. 你開機之後還沒有啟動 1Password。啟動它，提示就會出現。

![1Password 的 Advanced 設定，已勾選 Use Hardware Acceleration](images/troubleshooting-1password.webp)
