# 切換開關、閒置與螢幕保護程式

你每天改來改去的很多東西，其實並不算是設定。它們是你開啟一小時、之後再關掉的模式：工作到很晚時的夜間模式、簡報時的請勿打擾、看東西時保持喚醒。Omarchy 把這些叫做切換開關，而且它們全都用同樣的方式運作：一個快捷鍵、一個選單項目和一個指令，全都打中同一個開關。

本章也會說明你離開時會發生什麼事：螢幕保護程式、閒置鎖定，以及鎖定畫面。

### 切換開關選單

`Super + Ctrl + O` 會直接開啟 _Trigger > Toggle_，或者你可以從 Omarchy 選單（`Super + Space`）一路走到那裡。控制桌面外觀的開關就在它旁邊，位於 _Appearance_ 之下。

在終端機裡，同樣的開關是 `omarchy toggle <thing>`。單獨執行 `omarchy toggle` 就可以看到整個群組。

| 切換開關 | 快捷鍵 | 指令 |
| ------ | ------ | ------- |
| 夜間模式 | — | `omarchy toggle nightlight` |
| 將通知靜音 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持喚醒（不進行閒置鎖定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 崩潰擷取 | — | `omarchy toggle crash-capture` |
| 螢幕保護程式 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主題同步 | — | `omarchy toggle theme sync` |
| 頂部列 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全螢幕桌面（無頂部列、無間隙） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 動畫、模糊與陰影 | — | `omarchy toggle animations` |
| 觸控板 | `Touchpad Toggle` 鍵 | `omarchy device touchpad` |
| 觸控螢幕 | — | `omarchy device touchscreen` |
| 暫停 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

觸控板、觸控螢幕和混合 GPU 開關位於 _Trigger > Hardware_（`Super + Ctrl + H`）之下，而不是在 Toggle 之下，因為它們只會在你真的有那種硬體時才出現。你關掉的觸控板或觸控螢幕，在重新開機後仍會保持關閉。

_Appearance_ 裡有頂部列（位於 _Menu Bar_ 之下）和動畫，還有幾項不是 `omarchy toggle` 指令、但行為相同的東西：頂部列中的電池百分比、預設的工作區版面配置，以及位於 _Windows_ 之下、視窗間隙（`Super + Shift + Backspace`）和 1 個視窗的方形長寬比（`Super + Ctrl + Backspace`）。

當桌面沒有 GPU 可以用來繪圖、必須改用 CPU 繪圖時，例如 GPU 尚未受支援的 Mac、在大多數虛擬機器中，或是圖形驅動程式載入失敗時，Omarchy 會在該工作階段關閉動畫、模糊與陰影，並用一則通知告訴你一次。_Appearance > Animations On_ 會把它們帶回來，而且 Omarchy 也會為之後的工作階段記住這個選擇。

若要從腳本檢查某個切換開關，請使用 `omarchy toggle enabled`，它會用結束代碼來回答：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多數切換開關都是 `~/.local/state/omarchy/toggles/` 之下的一個旗標檔案。這些旗標以關閉狀態命名（`screensaver-off`、`suspend-off`、`bar-off`），所以它們的存在就表示該功能已停用。

### 頂部列中的指示圖示

當某個模式開啟時，你會在頂部列中間、時鐘旁邊看到一個小圖形。點一下它就能把該模式關掉。請參閱[指示圖示](09-the-top-bar.md#indicators)了解每個圖形的意思，以及如何讓它們一直顯示。

### 夜間模式

夜間模式會把螢幕暖化到 4000K，再切換一次就會恢復到 6500K。從切換開關選單（`Super + Ctrl + O`）或用 `omarchy toggle nightlight` 來切換它。它由一個叫做 hyprsunset 的程式驅動，如果它還沒在執行，切換開關會為你啟動它。

預設情況下，螢幕會保持原樣，直到你要求暖色為止。如果你比較希望它依照時鐘切換，請開啟 _Setup > Config > Hyprsunset_，並把設定檔換成時間設定檔：

```
profile {
    time = 20:00
    temperature = 4000
}
```

接著，透過把 `o.launch_on_start("hyprsunset")` 加入 `~/.config/hypr/autostart.lua`，讓 hyprsunset 在登入時啟動。切換開關使用的 4000K/6500K 組合是固定的，所以如果你想要不同的色溫，_Setup > Config > Hyprsunset_ 也是你要去的地方。

### 請勿打擾

`Super + Ctrl + Alt + ,` 會將通知靜音，而被劃掉的鈴鐺指示圖示會在它開啟時出現在頂部列。什麼都不會遺失：被靜音的通知會被暫時擋下，而 `Super + Shift + Alt + ,` 會把最後幾則放回螢幕上。請參閱[將通知靜音](12-notices.md#silencing-notifications)了解哪些通知仍能通過。

### 閒置

當你停止使用機器時，螢幕保護程式會在兩分半鐘後啟動，螢幕則會在五分鐘後鎖定。這些時間是 `~/.config/omarchy/shell.json` 中一個頂層的 `idle` 區塊：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

這兩個數字都是從你開始閒置的那一刻起算的秒數，而不是彼此相對計算。所以依照預設值，鎖定畫面會在五分鐘時接手，不管螢幕保護程式有沒有執行過。儲存檔案後，shell 會立刻採用新的時間設定。

如果你在鎖定期限之前關掉螢幕保護程式，那會算作一次活動，而待定的鎖定就會被取消。你不會因為瞥一眼機器就被鎖在外面。

若要完全停止閒置鎖定，`Super + Ctrl + I`（或 `omarchy toggle idle`）會開啟保持喚醒，而咖啡杯指示圖示會出現在頂部列。在長時間的簡報、或是你想盯著看的建置之前，就該按這個。再按一次就會回到正常狀態。如果你需要從腳本取得它，`omarchy toggle idle status` 會以 JSON 印出目前狀態。

這裡講的是鎖定和螢幕保護程式，不是電源。暫停和休眠在[系統睡眠](37-system-sleep.md)中有它們自己的設定。

### 螢幕保護程式

Omarchy 的螢幕保護程式是 ASCII 藝術，透過隨機文字效果呈現，每個螢幕各執行一個實例。任何按鍵、點按、捲動或滑鼠移動都會關閉它。

你可以從 _System > Screensaver_ 隨需啟動它（`Super + Esc` 會開啟 System 選單），就算你已關閉閒置螢幕保護程式，它也會強制顯示。它預設沒有自己的快捷鍵。

如果你比較希望直接從工作狀態進入鎖定，`omarchy toggle screensaver` 就是用來關閉閒置螢幕保護程式的開關。

它繪製的標誌可以由你來改，位於 _Appearance > Branding > Screensaver_ 之下。上傳一個 png 或 svg，Omarchy 就會把它轉換成 ASCII。請參閱[品牌識別](42-branding.md)。

那一款叫做 Terminal Effects，而且是預設款，但它不是唯一的一款。在 _Appearance > Screensaver_ 之下選取 _Medusa_，就能看到半透明的水母朝著光游去，而且使用的是你主題的顏色。選取其中一款就會立刻顯示它。

清單下方的 _Install_ 會從一個 git 儲存庫加入一款（`omarchy screensaver install <url>`），而一旦你有了自己的幾款，_Update_ 和 _Remove_ 就會出現。或者讓你的 agent 從零做一款：要求飛天烤麵包機、星空，或任何你懷念的東西，而 omarchy-make-screensaver 技能會從那裡接手。別人做的螢幕保護程式是會在你機器上執行的程式碼，就像[外掛程式](46-shell-plugins.md)，所以只從你信任的人那裡安裝。在沒有 GPU 可以用來繪圖的機器上，例如大多數虛擬機器，不論你選了哪一款，Omarchy 都會顯示 Terminal Effects。

### 鎖定畫面

`Super + Ctrl + L` 會鎖定機器。那會執行 Omarchy shell 的鎖定畫面、讓顯示器變黑、把你的鍵盤版面配置重設為第一個，讓你不會用錯字母系統輸入密碼，而且如果你有在執行它，還會在離開時鎖定 1Password。

鎖定畫面接受密碼，而且一旦你設定好指紋，它也會接受指紋。那一點，以及其他驗證方式，都在[硬體驗證](38-hardware-authentication.md)中說明。

`omarchy lock screen layout` 決定它的外觀：`field` 是只有密碼欄位，`clock` 是在它上方有一個大時鐘，`corner` 是在角落有一個小時鐘，而 `splash` 則是和解鎖磁碟相同的畫面。`omarchy lock screen blur off` 會讓桌布保持銳利，而 `omarchy-shell lock preview` 會在不鎖定的情況下顯示結果。有些主題會帶來它們自己的鎖定畫面，而當你切換到下一個主題時，你的鎖定畫面就會回來。
