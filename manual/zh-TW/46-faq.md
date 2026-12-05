# 常見問題

### 如何在鍵盤布局之間切換？

在 Omarchy 選單的 _設定 > 鍵盤 > 鍵盤輸入_ 下挑選你想要的布局，然後按 `Super + I` 循環切換，按 `Super + Shift + I` 往回切換。當你有不只一種布局時，列上會顯示目前的布局，你也可以點它來切換。詳情見 [鍵盤、滑鼠、觸控板](34-keyboard-mouse-trackpad.md)。

### 如何把時鐘格式改成 12 小時制？

在列上的時鐘按右鍵，即可循環切換常用格式，包括 12 小時制。你也可以直接設定格式：

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

這會顯示星期日 10:55 AM。

### 如何變更我的時區？

在 Omarchy 選單執行 _設定 > 地區 > 時區_，然後從清單中挑選。如果時區正確，但時鐘本身走偏了，_更新 > 時間_ 會為你重新啟動時間同步。

### 如何變更我的 DNS、分享我的 Wi-Fi，或檢查我的連線速度？

這些全都在 [網路設定](35-networking.md) 裡。

### 如何檢查我的磁碟有多快？

_觸發 > 速度測試 > 磁碟速度測試_ 可測量你的磁碟即時的讀取與寫入速度，或從終端機執行 `omarchy disk speedtest`。

### 如何新增印表機？

列印功能開箱即設定完成並正在執行，你可以從應用程式啟動器（`Super + Alt + Space`）中的 _列印設定_ 自行新增每一台印表機。

選擇 _新增_，稍等它搜尋一下：透過 USB 接上的印表機，以及大多數網路印表機，都會為你找到。如果你的印表機不在清單中，選 _網路印表機 > Internet Printing Protocol (ipp)_ 並輸入它的位址——印表機本身的螢幕或它的網頁會告訴你那是什麼，通常像 `192.168.1.50` 這樣，佇列為 `ipp/print`。接著 _下一步_ 會提供驅動程式；現代印表機在免驅動的 _IPP Everywhere_ 設定檔下效果最好，較舊的機型則需要該型號自己的驅動程式。

在印表機上按右鍵並選擇 _設為預設_，來指定你的應用程式優先使用哪一台，並選擇 _內容_ 來設定紙張大小、雙面列印與品質。

自動探索功能——讓網路上的印表機不需新增就會出現——在重新改造期間暫時關閉，所以上面的第一步才需要你親自動手，而不是自動完成。列印成 PDF 檔案則完全不需要任何印表機就能運作。

### 如何變更螢幕截圖或螢幕錄影的儲存位置？

儲存的螢幕截圖預設會放到 `~/Pictures/Screenshots`。若要改用其他目錄，把下面這行加入 `~/.config/uwsm/env.d/` 下的檔案（例如 `~/.config/uwsm/env.d/capture`）：

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

螢幕錄影也可以用 `OMARCHY_SCREENRECORD_DIR` 做同樣的事。

Omasnap 會自動建立它的螢幕截圖目錄。螢幕錄影目錄請你自己建立，然後重新啟動 Omarchy，任一種環境變更才會生效。

### 如何讓我 Apple Studio Display 的喇叭 + 網路攝影機正常運作？

你大概會以為只要插上 USB C 就該全部能用，但很不幸，事實並非如此。我找到能讓它穩定運作的解法，是使用 [WJESOG DisplayPort + USB-A => USB-C 傳輸線](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/)。這樣喇叭和網路攝影機就運作得完美無缺。

記住，Omarchy 為 Apple Displays（Studio 和 XDR 兩者）內建了亮度控制，使用一般的鍵盤亮度按鈕即可。

### 如何移除所有額外的軟體？

如果你不想要 Obsidian 或 LibreOffice 這類程式，或其他任何預先安裝的東西，你可以非常輕鬆地移除它們。

執行 _移除 > 套件_ 查看每個已安裝的套件。然後你可以用 tab 選取任何想移除的套件，並按 return 開始移除你選取的所有套件。

你也可以使用 Omarchy 選單中的 _移除 > Web App_，來移除任何你不要的預先安裝 web apps。

或者執行 _移除 > 預先安裝項目_，一次清掉所有預先安裝的額外項目——web apps、TUIs 和選用應用程式。啟動它們的快捷鍵也會跟著消失，所以綁定會回到一張乾淨的白紙，讓你在 `~/.config/hypr/bindings.lua` 中填入你自己的設定。

---

如有錯誤和損壞的部分，請見 [疑難排解章節](45-troubleshooting.md)。
