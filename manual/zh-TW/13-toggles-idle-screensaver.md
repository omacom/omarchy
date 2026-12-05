# 切換開關、閒置與螢幕保護程式

你每天做的許多調整，嚴格來說並不是設定。它們是你開啟一小時、之後又關掉的模式：工作到很晚時開啟夜間光線、簡報時開啟勿擾、看東西時保持喚醒。Omarchy 把這些稱為切換開關，而且它們的運作方式都一樣——熱鍵、選單項目和指令，全都打中同一個開關。

### 切換選單

`Super + Ctrl + O` 會直接開啟 _Trigger > Toggle_，或者你可以從 Omarchy 選單（`Super + Space`）一路走過去。那份清單裡的每一項都是你可以翻動的開關，不必去想狀態到底存在哪裡。控制桌面外觀的開關就在它旁邊，位於 _Appearance_ 之下。

從終端機來看，同樣的開關就是 `omarchy toggle <thing>`。單獨執行 `omarchy toggle` 就能看到整組開關。

| 切換開關 | 熱鍵 | 指令 |
| ------ | ------ | ------- |
| 夜間光線 | — | `omarchy toggle nightlight` |
| 靜音通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持喚醒（無閒置鎖定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 崩潰擷取 | — | `omarchy toggle crash-capture` |
| 螢幕保護程式 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主題同步 | — | `omarchy toggle theme sync` |
| 選單列 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全螢幕桌面（無列、無間距） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 動畫、模糊與陰影 | — | `omarchy toggle animations` |
| 觸控板 | `XF86TouchpadToggle` | `omarchy device touchpad` |
| 觸控螢幕 | — | `omarchy device touchscreen` |
| 暫停 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

觸控板、觸控螢幕和混合 GPU 的開關位於 _Trigger > Hardware_（`Super + Ctrl + H`）之下，而不是在 Toggle 之下，因為它們只會在你真的有那種硬體時才出現。觸控板和觸控螢幕的開關在 Hyprland 重新載入後依然有效——被停用的裝置名稱會存到一個小型狀態檔案裡，Hyprland 啟動時會讀取它，再次將該裝置停用。

_Appearance_ 裡有選單列和動畫，外加幾樣不是 `omarchy toggle` 指令、但行為相同的小東西：列中的電池百分比、預設的工作區版面配置，以及在 _Windows_ 之下的視窗間距（`Super + Shift + Backspace`）和單視窗方形長寬比（`Super + Ctrl + Backspace`）。

當 Hyprland 沒有 GPU 可用來繪圖、改用 CPU 渲染（llvmpipe）時——例如在 GPU 尚未受支援的 Mac 上、在大多數虛擬機器裡，或是圖形驅動程式載入失敗時——Omarchy 會在該次工作階段中關閉動畫、模糊與陰影，並用一則通知告訴你一次。_Appearance > Animations On_ 會把它們帶回來，而且 Omarchy 也會為之後的工作階段記住這個選擇。

這些開關大多只是一個位於 `~/.local/state/omarchy/toggles/` 之下的旗標檔案。如果你想在腳本裡依其中一個開關來分支，`omarchy-toggle-enabled` 會給你一個結束代碼，不必你自己去找：

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

這些旗標是以關閉狀態來命名的——`screensaver-off`、`suspend-off`、`bar-off`——所以它們的存在就表示該功能已被停用。

### 列中的指示圖示

當某個模式開啟時，你會在頂部列中央、時鐘旁邊看到一個小圖形。那就是指示圖示小工具，它承載了螢幕錄影、待處理的提醒、夜間光線、勿擾和保持喚醒，外加在無密碼 sudo 或無密碼登入開啟時、或有人連線到遠端工作階段時的警告。

未啟用的指示圖示會被隱藏。把滑鼠停在啟用的指示圖示旁邊、也就是隱藏圖示本來會待的位置，它們就會淡淡地淡入，讓你可以點一下就開啟它，不必知道它的熱鍵。點一下已啟用的圖示就會把它關回去。如果你寧願隨時都看到全部圖示，把 `~/.config/omarchy/shell.json` 裡 `omarchy.indicators` 項目上的 `alwaysShow` 設為 `true`——關於列小工具如何設定，請見[頂部列](05-the-top-bar.md)。

### 夜間光線

夜間光線會把螢幕暖化到 4000K，再切換一次就會把它放回 6500K。從切換選單（`Super + Ctrl + O`）翻動它，或用 `omarchy toggle nightlight`。它由 hyprsunset 驅動，如果 hyprsunset 還沒在執行，切換開關會替你啟動它。

依預設，hyprsunset 完全不會對你的螢幕做任何事。`~/.config/hypr/hyprsunset.conf` 附帶一個 identity 設定檔，正是為了讓顯示器在你要求暖色之前保持原封不動。如果你寧願讓它依時鐘切換，就把那個設定換成時間設定檔：

```
profile {
    time = 20:00
    temperature = 4000
}
```

接著，把 `o.launch_on_start("hyprsunset")` 加到 `~/.config/hypr/autostart.lua`，讓 hyprsunset 在登入時啟動。切換開關用的 4000K/6500K 這一對數值是固定的，所以如果你想要不同的色溫，就要去改設定檔。

### 勿擾

`Super + Ctrl + Alt + ,` 會靜音通知。它開啟時不會跳出任何快顯通知，而那個被劃掉的鈴鐺指示圖示會待在列裡，提醒你桌面為什麼安靜了下來。

不過，什麼都不會遺失。被靜音的通知會被擋住：用 `Super + Shift + Alt + ,` 把最近幾則放回螢幕上。其餘內容請見[通知](10-notices.md)。

有三種訊息仍然能穿透：Omarchy 自己針對你剛做的事發出的確認快顯通知（"Theme changed"、"Screenshot saved"）、從命令列送出的重大警示，以及驗證碼。把每一則訊息都標成重大、想硬擠到你面前的聊天應用程式，並不符合資格。

### 閒置

Omarchy shell 掌管閒置行為，而這些時間設定是 `~/.config/omarchy/shell.json` 裡一個頂層的 `idle` 區塊：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

這兩個數字都是從你開始閒置的那一刻起算的秒數——不是彼此相加。所以依預設值，螢幕保護程式會在兩分半後出現，而鎖定畫面會在五分鐘時接手，無論螢幕保護程式有沒有執行過。存檔後，shell 會立刻採用新的時間設定。

如果你在鎖定期限之前關掉螢幕保護程式，那就算是一次活動，待處理的鎖定就會被取消。你不會因為瞥了機器一眼就被鎖在外面。

若要完全停止因閒置而鎖定，`Super + Ctrl + I`——或是 `omarchy toggle idle`——會開啟保持喚醒，咖啡杯指示圖示就會出現在列裡。在長時間簡報之前，或是有個你想盯著看的建置之前，就該按這一個。再按一次就會回到正常狀態。如果你需要從腳本裡取得目前狀態，`omarchy toggle idle status` 會以 JSON 印出它。

這講的是鎖定和螢幕保護程式，不是電源。暫停和休眠有它們自己的設定，請見[系統睡眠](36-system-sleep.md)。

### 螢幕保護程式

Omarchy 的螢幕保護程式是 ASCII 藝術，透過隨機文字效果運行，每個監視器一個實例。任何按鍵或滑鼠移動都會結束它。

你可以從 _System > Screensaver_（`Super + Esc`）依需求啟動它，就算你已經把閒置螢幕保護程式關掉，它也會強制出現。依預設沒有熱鍵綁到它上面。

`omarchy toggle screensaver` 是用來關掉閒置那一個的，如果你寧願從工作直接進入鎖定狀態的話。任何按鍵、點擊、捲動或滑鼠移動都會關掉它。

它繪製的標誌可以由你來改，位於 _Appearance > Branding > Screensaver_ 之下。上傳一張 png 或 svg，Omarchy 就會把它轉換成 ASCII。請見[品牌標誌](41-branding.md)。

### 鎖定畫面

`Super + Ctrl + L` 會鎖定機器。那會運行 Omarchy shell 的鎖定畫面、把顯示器變黑、把你的鍵盤配置重設回第一個，這樣你就不會用錯字母來打密碼，而且——如果你有在運行它——還會在離開時順手鎖定 1Password。

鎖定畫面接受密碼，一旦你設定好指紋，它也會接受指紋。這件事，以及其他驗證方式，都在[硬體驗證](37-hardware-authentication.md)裡說明。
