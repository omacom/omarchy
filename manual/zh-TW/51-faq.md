# 常見問題

針對大家在最初幾週最常問的問題，提供簡短答案，並附上完整說明的章節連結。如果是東西壞了而不是不知道怎麼做，請參閱 [疑難排解](50-troubleshooting.md)。

## 第一天

### 我要怎麼開啟選單或啟動應用程式？

按 `Super + Space`。這會開啟 Omarchy 選單，它同時也是應用程式啟動器：開始輸入應用程式名稱，然後按 `Enter`。`Super + Alt + Space` 會以格狀顯示所有應用程式。請參閱 [視窗與工作區](08-navigation.md)。

### 我要怎麼關閉視窗？

`Super + W`。移動、調整大小以及其他操作請參閱 [視窗與工作區](08-navigation.md)。

### 我要怎麼查看所有快捷鍵？

`Super + K` 會在畫面上顯示所有主要的快捷鍵。完整參考請參閱 [快捷鍵](10-hotkeys.md)。

### 我要怎麼安裝應用程式？

在 Omarchy 選單中選擇 _Install > Package_，然後輸入它的名稱。如果在那裡找不到，請試試 _Install > AUR_。請參閱 [安裝與移除軟體](17-other-packages.md)。

### 我要怎麼移除所有多餘的軟體？

如果你不想要 Obsidian 或 LibreOffice 這類程式，或任何其他預先安裝的東西，你可以非常輕鬆地將它移除：

- **一次一個套件：** 執行 _Remove > Package_ 以查看每個已安裝的套件。使用 `Tab` 選取任何你想移除的項目，然後使用 `Return` 移除你已選取的所有項目。
- **網路應用程式：** 使用 _Remove > Web App_ 移除任何你不想要的預先安裝網路應用程式。
- **一次全部移除：** 執行 _Remove > Preinstalls_，一次清掉所有預先安裝的額外項目（網路應用程式、TUI 和選用應用程式）。啟動它們的快捷鍵會隨之消失，所以你會得到一份乾淨的按鍵綁定清單，可以在 _Setup > Keyboard > Keybindings_ 底下填入你自己的綁定。

### 我要怎麼復原一次出錯的更新？

開機回到 Omarchy 在更新前建立的快照。請參閱 [系統快照](48-system-snapshots.md)。

### 我要怎麼變更我的密碼？

Omarchy 選單中的 _Update > Password_ 會同時變更你的登入密碼和磁碟密碼。請參閱 [安全性](49-security.md#changing-your-passwords)。

### 我要怎麼讓 Omarchy 與 Windows 並存？

請參閱 [與 Windows 雙重開機](04-dual-boot-install.md)。若要在 Omarchy 裡面執行 Windows，請改參閱 [Windows VM](24-windows-vm.md)。

## 鍵盤、時鐘與地區

### 我要怎麼在鍵盤配置之間切換？

在 Omarchy 選單的 _Setup > Keyboard > Layouts_ 底下選取你想要的配置，然後按 `Super + I` 依序切換，按 `Super + Shift + I` 往回切換。當你有不只一種配置時，頂部列會顯示你目前的配置，你也可以點它來切換。請參閱 [鍵盤、滑鼠、觸控板](35-keyboard-mouse-trackpad.md)。

### 我要怎麼將時鐘格式改為 12 小時制？

在頂部列的時鐘上按右鍵，即可依序切換常見格式，包括 12 小時制格式。你也可以直接設定格式：

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

這會顯示為星期日 10:55 AM。

### 我要怎麼變更我的時區？

在 Omarchy 選單中執行 _Setup > Region > Timezone_，然後從清單中選取。如果時區正確但時鐘本身漂移了，_Update > Time_ 會為你重新啟動時間同步。

## 網路與磁碟

### 我要如何變更我的 DNS、分享我的 Wi-Fi，或檢查我的連線速度？

DNS 位於 _Setup > Network > DNS_ 底下，_Setup > Network > QR Code_ 會顯示一個 QR code，手機掃描後即可加入你的 Wi-Fi，而 _Trigger > Speed Test > Network_ 會測量你的連線速度。請參閱 [網路](36-networking.md)。

### 我要如何檢查我的磁碟有多快？

_Trigger > Speed Test > Disk_ 會測量你磁碟機的即時讀取與寫入速度，或從終端機執行 `omarchy disk speedtest`。

## 印表機與顯示器

### 我要如何新增印表機？

列印功能開箱即用，已經設定好並在運作中，但網路上的印表機不會自己出現，所以每一台都要由你自行新增：

1. 從應用程式格狀檢視（`Super + Alt + Space`）開啟 _Print Settings_。
2. 選擇 _Add_，給它一點時間搜尋。透過 USB 連接的印表機和大多數網路印表機都會為你自動找到。
3. 如果你的印表機不在清單中，選擇 _Network Printer > Internet Printing Protocol (ipp)_ 並輸入它的位址。印表機自己的顯示器或其網頁會告訴你那是什麼，通常是像 `192.168.1.50` 這樣的位址，搭配 `ipp/print` 佇列。
4. 選擇 _Forward_ 並選取驅動程式。現代印表機使用無需驅動程式的 _IPP Everywhere_ 設定檔效果最佳，較舊的印表機則需要該型號自己的驅動程式。

在印表機上按右鍵並選擇 _Set as Default_，即可選取你的應用程式優先使用的印表機，並使用 _Properties_ 設定紙張大小、雙面列印和品質。

列印到 PDF 檔案完全不需要任何印表機也能運作。

### 我要如何讓我的 Apple Studio Display 的喇叭 + 網路攝影機正常運作？

你會以為只要接上 USB-C 就應該全部能運作，但很不幸，事實並非如此。我找到能讓它可靠運作的解決方案，是使用 [WJESOG DisplayPort + USB-A => USB-C 纜線](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)。然後喇叭和網路攝影機就能完美運作了。

Apple 顯示器（Studio 和 XDR 兩者）的亮度控制已內建，可使用一般的鍵盤亮度鍵。請參閱 [顯示器](34-monitors.md#apple-displays)。

## 檔案

### 我要如何變更螢幕截圖或螢幕錄影的儲存位置？

儲存的螢幕截圖預設會放在 `~/Pictures/Screenshots`。若要使用另一個目錄，請將以下內容加入 `~/.config/uwsm/env.d/` 底下的一個檔案（例如 `~/.config/uwsm/env.d/capture`）：

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

你也可以對螢幕錄影做相同的事，使用 `OMARCHY_SCREENRECORD_DIR`。

Omasnap，也就是螢幕截圖工具，會自動建立它的螢幕截圖目錄。螢幕錄影目錄請你自行建立，然後重新啟動 Omarchy，任一項變更才會生效。
