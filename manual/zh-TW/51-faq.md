# 常見問答

針對人們在最初幾週常問的問題提供簡短答案，並附上完整說明的章節連結。如果是東西壞了，而不是不知道怎麼做，請參閱[疑難排解](50-troubleshooting.md)。

## 第一天

### 我要如何開啟選單或啟動應用程式？

按下 `Super + Space`。這會開啟 Omarchy 選單，它同時也是應用程式啟動器：開始輸入應用程式的名稱，然後按下 `Enter`。`Super + Alt + Space` 會以格狀方式顯示所有應用程式。請參閱[視窗與工作區](08-navigation.md)。

### 我要如何關閉視窗？

`Super + W`。有關移動、調整大小及其他操作，請參閱[視窗與工作區](08-navigation.md)。

### 我要如何查看所有快捷鍵？

`Super + K` 會在畫面上顯示所有主要的快捷鍵。完整參考請參閱[快捷鍵](10-hotkeys.md)。

### 我要如何安裝應用程式？

在 Omarchy 選單中選擇 _Install > Package_，然後輸入它的名稱。如果那裡沒有，請試試 _Install > AUR_。請參閱[安裝與移除軟體](17-other-packages.md)。

### 我要如何移除所有額外軟體？

如果你不想要 Obsidian、LibreOffice 或其他任何預先安裝的東西之類的程式，你可以非常輕鬆地將它移除：

- **一次移除一個套件：** 執行 _Remove > Package_ 即可查看所有已安裝的套件。用 `Tab` 選取任何你想要移除的套件，然後用 `Return` 移除你選取的所有套件。
- **Web 應用程式：** 使用 _Remove > Web App_ 來移除任何你不想要的預先安裝 Web 應用程式。
- **一次全部移除：** 執行 _Remove > Preinstalls_，一次清掉所有預先安裝的額外項目（Web 應用程式、TUI 和選用應用程式）。啟動它們的快捷鍵也會隨之消失，所以你會得到一份乾淨的綁定清單，可以在 _Setup > Keyboard > Keybindings_ 下填入你自己的綁定。

### 我要如何還原一次出問題的更新？

開機回到 Omarchy 在更新前拍攝的快照。請參閱[系統快照](48-system-snapshots.md)。

### 我要如何變更我的密碼？

Omarchy 選單中的 _Update > Password_ 會同時變更你的登入密碼和磁碟密碼。請參閱[安全性](49-security.md#changing-your-passwords)。

### 我要如何讓 Omarchy 與 Windows 並存運行？

請參閱[與 Windows 雙重開機](04-dual-boot-install.md)。若要在 Omarchy 內運行 Windows，請參閱 [Windows VM](24-windows-vm.md)。

## 鍵盤、時鐘與地區

### 我要如何在鍵盤配置之間切換？

在 Omarchy 選單的 _Setup > Keyboard > Keyboard Inputs_ 下挑選你想要的配置，然後按下 `Super + I` 循環切換，按下 `Super + Shift + I` 往回切換。當你有超過一個配置時，頂部欄會顯示你目前的配置，你也可以點選它來切換。請參閱[鍵盤、滑鼠、觸控板](35-keyboard-mouse-trackpad.md)。

### 我要如何將時鐘格式改為 12 小時制？

在頂部欄的時鐘上按右鍵，即可循環切換常見格式，包括 12 小時制格式。你也可以直接設定格式：

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

這會顯示星期日 10:55 AM。

### 我要如何變更我的時區？

在 Omarchy 選單中執行 _Setup > Region > Timezone_，然後從清單中挑選。如果時區正確，但時鐘本身漂移了，_Update > Time_ 會為你重新啟動時間同步。

## 網路與磁碟

### 我要如何變更我的 DNS、分享我的 Wi-Fi，或檢查我的連線速度？

DNS 位於 _Setup > Network > DNS_ 下，_Setup > Network > QR Code_ 會顯示一個手機可以掃描以加入你的 Wi-Fi 的 QR Code，而 _Trigger > Speed Test > Network Speed Test_ 會測量你的連線。請參閱[網路](36-networking.md)。

### 我要如何檢查我的磁碟有多快？

_Trigger > Speed Test > Disk Speed Test_ 會測量你磁碟機的即時讀寫速度，或從終端機執行 `omarchy disk speedtest`。

## 印表機與顯示器

### 我要如何新增印表機？

列印功能開箱即用，已經設定好並正在運行，但網路上的印表機不會自行出現，所以你要自己新增每一台：

1. 從應用程式格狀檢視（`Super + Alt + Space`）開啟 _Print Settings_。
2. 選擇 _Add_，給它一點時間搜尋。透過 USB 連接的印表機，以及大多數網路印表機，都會為你找到。
3. 如果你的印表機不在清單中，請選擇 _Network Printer > Internet Printing Protocol (ipp)_ 並輸入它的位址。印表機自己的顯示器或它的網頁會告訴你那是什麼，通常像 `192.168.1.50` 這樣，佇列為 `ipp/print`。
4. 選擇 _Forward_ 並挑選一個驅動程式。現代印表機最適合使用無驅動程式的 _IPP Everywhere_ 設定檔，較舊的則需要該型號自己的驅動程式。

在印表機上按右鍵並選擇 _Set as Default_，即可挑選你的應用程式優先使用哪一台，選擇 _Properties_ 則可設定紙張大小、雙面列印和品質。

完全不需要任何印表機，也可以列印成 PDF 檔案。

### 我要如何讓我的 Apple Studio Display 上的喇叭 + 網路攝影機正常運作？

你可能會以為只要插上 USB-C 就應該全部能運作，但不幸的是並非如此。我找到能讓它可靠運作的解決方案，是使用 [WJESOG DisplayPort + USB-A => USB-C 連接線](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)。然後喇叭和網路攝影機就能運作得非常順暢。

Apple 顯示器（Studio 和 XDR 兩者）的亮度控制是內建的，使用一般的鍵盤亮度鍵即可。請參閱[顯示器](34-monitors.md#apple-displays)。

## 檔案

### 我要如何變更螢幕截圖或螢幕錄影的儲存位置？

儲存的螢幕截圖預設會放在 `~/Pictures/Screenshots`。若要使用其他目錄，請將以下內容加入 `~/.config/uwsm/env.d/` 下的一個檔案（例如 `~/.config/uwsm/env.d/capture`）：

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

你可以對螢幕錄影做相同的事情，使用 `OMARCHY_SCREENRECORD_DIR`。

Omasnap 這個螢幕截圖工具會自動建立它的螢幕截圖目錄。螢幕錄影目錄要由你自己建立，然後重新啟動 Omarchy，任一變更才會生效。
