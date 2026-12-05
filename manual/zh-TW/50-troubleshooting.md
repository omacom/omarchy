# 疑難排解

本章是給東西壞掉的時候看的。在下方找出你的症狀。如果是「我要怎麼…」這類問題，請看[常見問題](51-faq.md)。

如果你的問題不在這裡，請在終端機執行 `omarchy debug`。選擇 _上傳記錄檔_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。如果你在離線狀態，請選擇 _儲存到目前目錄_，等你重新上線後再分享記錄檔。

## 安裝與啟動

### USB 隨身碟無法開機

在用隨身碟開機前，請在 UEFI 設定中（也就是韌體設定畫面，也稱為 BIOS）關閉 **Secure Boot**，但保持 **TPM 2.0** 開啟。安裝程式在 Secure Boot 開啟時無法啟動。等 Omarchy 安裝完成後，你可以再次[設定 Secure Boot](49-security.md#secure-boot)。請看[安裝 Omarchy](02-getting-started.md)。

### 開機時無法輸入磁碟密碼

你大概是在用 Bluetooth 鍵盤。開機時無法用 Bluetooth 鍵盤輸入磁碟密碼，就像在 PC 上不能用 Bluetooth 鍵盤進入 BIOS 一樣。請改用有線鍵盤，或是使用 2.4GHz 接收器的鍵盤。請看[安裝 Omarchy](02-getting-started.md)。

### Windows 從開機選單消失了

執行 `omarchy boot backend` 看看你用的是哪一種開機載入程式。如果是 `systemd-boot`，請在電腦啟動時按住 `Space` 來顯示選單；如果裡面沒有列出 Windows，就改從電腦自己的開機選單選擇 Windows Boot Manager。如果是 `limine`，請執行 `limine-scan` 來加入 Windows。請看[雙重開機](04-dual-boot-install.md#choosing-your-os-at-boot)。

### Windows 要求輸入 BitLocker 修復金鑰

這是因為你從 Omarchy 的開機選單啟動了啟用 BitLocker 的 Windows。請改從電腦自己的開機選單啟動它。請看[雙重開機](04-dual-boot-install.md#turning-bitlocker-back-on)。

### Secure Boot 設定失敗或回報錯誤

請看 [Secure Boot 疑難排解表格](49-security.md#troubleshooting)。

## 更新

### 更新把我的系統弄壞了

回復到更新前剛拍下的快照：請看[系統快照](48-system-snapshots.md)。如果這樣還修不好，請執行 `omarchy debug`、選擇 _上傳記錄檔_，並把連結分享到 [Discord](https://omarchy.org/discord) 的 #omarchy-help。真的沒辦法時，`omarchy reinstall` 會裝回所有預設套件與設定，並覆寫你自己修改的設定。請看[重設回預設值](44-dotfiles.md#resetting-to-the-defaults)。

## 登入

### 我的密碼在登入或 sudo 時被拒絕

你大概是連續輸錯十次，然後被鎖住了。鎖定會在兩分鐘後自動解除。

如果你有另一個管理員帳號，請按 `Ctrl + Alt + F2` 在文字主控台登入那個帳號，並執行 `sudo faillock --reset --user <your-username>`。否則，就等鎖定解除後再試一次。

### 我的密碼被接受了，但我又回到登入畫面

即使密碼正確，損壞的工作階段環境檔案也可能讓桌面無法啟動。如果你剛編輯過 `~/.config/uwsm/env.d/`，這一點尤其值得檢查。

請按 `Ctrl + Alt + F2`，用你平常的使用者名稱與密碼登入，然後檢查目前這次開機的使用者 journal：

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

找找有沒有錯誤指出你的其中一個環境檔案，例如 `bad substitution`，而且位置就在一則說找不到 env output mark 的訊息之前。請先把那個檔案移出 `env.d`，再試著重新登入。例如，如果錯誤指出的是 `99-custom`：

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM，也就是負責啟動桌面的工作階段管理程式，會跳過有語法錯誤的檔案，但像是 `bad substitution` 這種只有在檔案實際執行時才會出現的致命錯誤，仍然可能讓桌面無法啟動。回復系統快照修不好這些檔案，因為 `/home` 不會被回復。

等你能登入之後，請先修好那份儲存的副本，再把它移回去。`sh -n` 可以在不執行檔案的情況下抓出語法錯誤，但抓不到檔案被 source 時發生的所有錯誤。測試變更時，請開著一個能正常運作的終端機。

### 桌面無法啟動，或機器的記憶體不足以跑桌面

Tiny 就是把視窗管理程式以外的東西全部拿掉的 Omarchy。你會得到 Hyprland，以及你的快捷鍵和真正的視窗、一個小小的狀態列（裡面有工作區、時鐘和電池），還有一個在 `Super + Space` 上的小啟動器，可以開啟應用程式，以及重新開機或關機。頂部列、面板、通知和動畫都會關閉。

有兩種情況你會想用它：完整桌面起不來時，用它當作回去的路；或是要在一台記憶體非常少的機器上執行（2 GB 筆記型電腦、Raspberry Pi），或是一台應該把所有記憶體都給單一工作用的機器，像是本機模型。

如果是為了單次開機進去，在桌面壞掉時：

1. 在電腦啟動時叫出開機選單。如果是 systemd-boot，請按住 `Space`。如果是 Limine，請在它一出現時按任意鍵。（以前一切正常時，`omarchy boot backend` 就告訴過你用的是哪一種；如果你不知道，兩種都試試看。）
2. 如果是 systemd-boot，請選 _Tiny Omarchy_。如果是 Limine，請在 Omarchy 項目上按 `e`，並在 kernel 命令列的最後加上 `omarchy.tiny`。
3. 登入、開啟終端機，然後修好壞掉的東西。下一次開機就又是完整桌面了。

如果你想一直留在 Tiny，直到你另行指示為止：

1. 開啟系統選單（`Super + Escape`），按住 `Ctrl`，這時 _重新開機_ 就會變成 _重新開機進入 Tiny_。或者執行 `omarchy system tiny on`。
2. 要回來，請執行 `omarchy system tiny off`，它會重新開機進入完整桌面。

`omarchy system tiny status` 會告訴你目前身在哪一種模式，以及下一次開機將會是哪一種。

在 Tiny 裡有幾件事的運作方式不一樣，因為平常負責做那些事的元件都沒有執行：

- 用 `Super + Ctrl + L` 鎖定、蓋上上蓋，或暫停，都會把你登出並送回登入畫面。機器閒置時不會鎖定任何東西。
- 沒有通知。
- Wi-Fi 和 Bluetooth 要從終端機設定：Wi-Fi 用 `nmtui`，Bluetooth 則要先用 `omarchy bluetooth start` 開啟 Bluetooth，才能使用 `omarchy bluetooth`。
- 任何本來會跳出密碼提示的操作，都改成需要在終端機使用 `sudo`。
- 主題要用 `omarchy theme set` 變更。

## 鍵盤與顯示器

### 我所有的 Super 快捷鍵都失效了

在某些 ASUS ROG 和 TUF 筆記型電腦上，`Fn + Super` 是一個很容易忽略的組合鍵，它會切換韌體的 Windows 鍵鎖定（本來是為了打遊戲設計的，免得你不小心離開遊戲）。它發生時，畫面上不會有任何提示。鎖定開啟時，Super 完全不會送出任何訊號，所以每個用到 Super 的 Omarchy 快捷鍵就全停了，看起來就像 Hyprland 壞掉一樣。

在你開始翻 `~/.config/hypr/` 之前，先按一次 `Fn + Super`；如果 Super 沒有回來，再按一次，免得讓鎖定一直開著。這不是 Fn-lock，Fn-lock 只會改變 F 鍵那一排的行為。

### 某些應用程式在我的顯示器上變得超大

GTK 和 X11 應用程式一開始是照 2x 顯示器繪製的。如果你在 1x 顯示器上，請在顯示面板（`Super + Ctrl + D`）裡為它選 1x，然後重新啟動任何過大的應用程式。請看[顯示器](34-monitors.md#when-some-apps-come-out-oversized)。

如果是 Spotify，你可以用 `Ctrl + Minus` 縮小介面（用 `Ctrl + Plus` 則是放大）。

## 硬體

### 我的硬體全都有正常運作嗎？

在終端機執行 `omarchy rollcall`。它會檢查在新硬體或不尋常硬體上最容易缺失的項目，並針對每一項說明是通過、失敗還是跳過，以及原因：

| 檢查項目 | 通過條件 |
| --- | --- |
| `wifi` | Wi-Fi 網路卡有驅動程式，且 NetworkManager 可以使用它 |
| `bluetooth` | Bluetooth 控制器有驅動程式，且已通電開啟 |
| `audio-output` | 喇叭或耳機可以連接到聲音系統 |
| `audio-input` | 內建麥克風也可以（筆記型電腦） |
| `panel` | 內建螢幕已連接（筆記型電腦） |
| `backlight` | 內建螢幕的亮度可以設定（筆記型電腦） |
| `touchpad` | 已偵測到內建觸控板（筆記型電腦） |
| `graphics` | 桌面是由 GPU 繪製，而不是 CPU |
| `battery` | 可以讀取電池電量與健康狀態 |
| `services` | 沒有系統服務失敗 |

你機器上沒有的硬體會被跳過，你自己關掉的無線電也會被跳過。硬體明明存在卻沒有可用的驅動程式，就算是失敗。

指定檢查名稱可以只跑其中幾項，例如 `omarchy rollcall wifi bluetooth`。它不會變更任何東西，也不需要密碼。

報告會省略任何個人資訊，例如網路名稱、序號和你的使用者名稱，所以你可以直接把它貼到 [GitHub issue](https://github.com/omacom/omarchy/issues) 或 Discord 的 #omarchy-help。

### Wi-Fi、Bluetooth、音訊或觸控板突然停止運作

在你重新開機之前，先試著單獨重新啟動出問題的那一塊。Omarchy 選單（`Super + Space`）裡的 _更新 > 硬體_ 有 Wi-Fi、Bluetooth、Audio 和 Trackpad，重新載入其中一項，就能解決大多數「五分鐘前明明還好好的」情況：Bluetooth 耳機不肯重新連線、觸控板在暫停之後沒反應、拔掉螢幕後聲音消失。

### 我的外接喇叭沒有聲音

大概是因為它們沒有被設為主要輸出。點一下頂部列右側的喇叭圖示，就會開啟音量面板，在那裡你就可以選擇輸出裝置（也可以混合各個應用程式的音量）。

### 我的筆記型電腦喇叭聽起來怪怪的

在某些筆記型電腦上，Omarchy 會自動套用一種喇叭調校，來修正內建喇叭的頻率響應。`omarchy audio tuning status` 會告訴你在你的機器上有沒有正在生效的調校；如果你寧願聽喇叭原始的聲音，可以用 `omarchy audio tuning off` 把它關掉。

### 暫停或休眠運作不穩定

不是所有硬體都睡得好。你可以用 `omarchy toggle suspend` 隱藏暫停，並用 `omarchy hibernation remove` 移除休眠。請看[電源、睡眠與休眠](37-system-sleep.md)。

### 我 Intel Mac 上的相機沒有出現

它的韌體會在 Mac 上線後下載。請看 [FaceTime HD 相機](05-mac-support.md#the-facetime-hd-camera)。

## 應用程式

### 1Password 用於 SSH agent 或 CLI 的授權提示沒有出現

可能有兩個原因：

1. 硬體加速被關閉了。要讓豐富的批准提示出現，1Password 裡的 _Settings > Advanced > Use Hardware Acceleration_ 必須開啟。這個設定需要重新開機才會開始生效。
2. 你開機後還沒有啟動過 1Password。把它啟動起來，提示就會出現。

![1Password 的 Advanced 設定，Use Hardware Acceleration 已勾選](images/troubleshooting-1password.webp)
