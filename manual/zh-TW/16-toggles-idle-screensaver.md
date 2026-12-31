# 切換開關、閒置與螢幕保護程式

你日常會改的很多東西，其實並不算是設定。那是一種你打開一小時、之後再關掉的模式：工作到很晚時開夜間模式、簡報時開勿擾、看東西時保持清醒。Omarchy 把這些叫做切換開關，而且它們的運作方式都一樣：一個快速鍵、一個選單項目和一個指令，全都打中同一個開關。

本章也會說明你離開時會發生什麼事：螢幕保護程式、閒置鎖定，以及鎖定畫面。

### 切換開關選單

`Super + Ctrl + O` 會直接開啟 _Trigger > Toggle_，你也可以從 Omarchy 選單（`Super + Space`）走過去。控制桌面外觀的開關就在它旁邊，位於 _Appearance_ 之下。

從終端機來看，同樣的開關就是 `omarchy toggle <thing>`。單獨執行 `omarchy toggle` 就能看到整組開關。

| 切換開關 | 快速鍵 | 指令 |
| ------ | ------ | ------- |
| 夜間模式 | — | `omarchy toggle nightlight` |
| 靜音通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持清醒（不閒置鎖定） | `Super + Ctrl + I` | `omarchy toggle idle` |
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

觸控板、觸控螢幕和混合 GPU 的開關位於 _Trigger > Hardware_（`Super + Ctrl + H`）之下，而不是在 Toggle 之下，因為它們只會在你確實有該硬體時才出現。你關掉的觸控板或觸控螢幕，在重新開機後仍會保持關閉。

_Appearance_ 裡有頂部列（位於 _Menu Bar_ 之下）和動畫，另外還有幾樣不是 `omarchy toggle` 指令、但行為相同：頂部列中的電池百分比、預設的工作區版面配置，以及 _Windows_ 之下的視窗間隙（`Super + Shift + Backspace`）和單視窗正方形比例（`Super + Ctrl + Backspace`）。

當桌面沒有 GPU 可以用來繪圖、必須改用 CPU 繪圖時，例如 GPU 尚未受支援的 Mac、大多數虛擬機器，或是圖形驅動程式載入失敗時，Omarchy 會在該工作階段關閉動畫、模糊與陰影，並用一則通知告訴你一次。_Appearance > Animations On_ 會把它們帶回來，而且 Omarchy 也會為之後的工作階段記住這個選擇。

若要從腳本檢查切換開關，請使用 `omarchy toggle enabled`，它會用結束代碼來回答：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多數切換開關都是 `~/.local/state/omarchy/toggles/` 之下的一個旗標檔案。這些旗標以關閉狀態命名（`screensaver-off`、`suspend-off`、`bar-off`），所以它們存在就表示該功能已停用。

### 頂部列中的指示圖示

當某個模式開啟時，你會在頂部列中間、時鐘旁邊看到一個小圖形。點一下它就能把該模式關掉。請參見 [indicators](09-the-top-bar.md#indicators)，了解每個圖形的意思，以及如何讓它們永遠顯示。

### 夜間模式

夜間模式會把螢幕調暖到 4000K，再切換一次就會回到 6500K。你可以從切換開關選單（`Super + Ctrl + O`）切換它，或使用 `omarchy toggle nightlight`。它由一個叫做 hyprsunset 的程式驅動，如果它還沒在執行，切換開關會替你啟動它。

依預設，在你要求變暖之前，螢幕不會有任何變化。如果你比較想讓它依時鐘切換，請開啟 _Setup > Config > Hyprsunset_，並把設定檔換成時間設定檔：

```
profile {
    time = 20:00
    temperature = 4000
}
```

接著把 `o.launch_on_start("hyprsunset")` 加入 `~/.config/hypr/autostart.lua`，讓 hyprsunset 在登入時啟動。切換開關所用的 4000K/6500K 這一組數值是固定的，所以如果你想要不同的色溫，_Setup > Config > Hyprsunset_ 也是你要去的地方。

### 勿擾

`Super + Ctrl + Alt + ,` 會靜音通知，而且在它開啟期間，頂部列會出現劃掉的鈴鐺指示圖示。什麼都不會遺失：被靜音的通知會被擋住，而 `Super + Shift + Alt + ,` 會把最近幾則重新放回螢幕上。請參見 [silencing notifications](12-notices.md#silencing-notifications)，了解哪些東西仍然能穿透進來。

### 閒置

當你停止使用這台機器時，螢幕保護程式會在兩分半鐘後啟動，螢幕則會在五分鐘後鎖定。這些時間是 `~/.config/omarchy/shell.json` 中最上層的 `idle` 區塊：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

這兩個數字都是從你進入閒置的那一刻起算的秒數，而不是彼此接續計算。所以依預設值，鎖定畫面會在五分鐘時接手，不管螢幕保護程式有沒有執行過。儲存檔案後，shell 會立刻採用新的時間設定。

如果你在鎖定期限之前關掉螢幕保護程式，那會算作一次活動，而待定的鎖定會被取消。你不會因為瞥一眼自己的機器就被鎖在外面。

若要完全停止閒置鎖定，`Super + Ctrl + I`（或 `omarchy toggle idle`）會開啟保持清醒，而頂部列會出現咖啡杯指示圖示。在長時間簡報之前，或是有個你想看著它跑的建置之前，就該按這個。再按一次就會回到正常狀態。如果你需要從腳本取得，`omarchy toggle idle status` 會把目前狀態以 JSON 印出來。

這講的是鎖定與螢幕保護程式，不是電源。暫停與休眠有它們自己的設定，請參見 [system sleep](37-system-sleep.md)。

### 螢幕保護程式

Omarchy 的螢幕保護程式是透過隨機文字效果運行的 ASCII 藝術，每台顯示器各跑一個執行個體。任何按鍵、點按、捲動或滑鼠移動都會關閉它。

你可以從 _System > Screensaver_ 依需求啟動它（`Super + Esc` 會開啟 System 選單），就算你已經關掉閒置螢幕保護程式，它也會強制顯示。它依預設沒有專屬的快速鍵。

`omarchy toggle screensaver` 就是用來關掉閒置螢幕保護程式的開關，如果你比較想直接從工作中跳到鎖定狀態。

它畫出的標誌由你決定，位於 _Appearance > Branding > Screensaver_ 之下。上傳一張 png 或 svg，Omarchy 就會把它轉換成 ASCII。請參見 [branding](42-branding.md)。

那個叫做 Terminal Effects，而且它是預設值，但它不是唯一的選擇。在 _Appearance > Screensaver_ 之下選取 _Medusa_，就能看到半透明的水母以你主題的顏色朝光游去。選了其中一個，它會立刻顯示出來。

清單下方的 _Install_ 會從 git 儲存庫加入一個（`omarchy screensaver install <url>`），而一旦你有了一些自己的，_Update_ 和 _Remove_ 就會出現。或是讓你的 agent 從零做一個：要求飛天烤麵包機、星空，或任何你懷念的東西，omarchy-make-screensaver skill 就會從那裡接手。別人做的螢幕保護程式是在你機器上執行的程式碼，就像一個 [plugin](46-shell-plugins.md)，所以只從你信任的人那裡安裝。在沒有 GPU 可用來繪圖的機器上，例如大多數虛擬機器，Omarchy 不管你選了什麼，都會顯示 Terminal Effects。

### 鎖定畫面

`Super + Ctrl + L` 會鎖定這台機器。那會執行來自 Omarchy shell 的鎖定畫面、讓顯示器變黑、把你的鍵盤配置重設為第一個，這樣你就不會用錯字母系統輸入密碼，而且如果你有在執行它，還會在離開時鎖定 1Password。

鎖定畫面接受密碼，一旦你設定好指紋，它也會接受指紋。這些以及其他驗證方式，都記載在 [hardware authentication](38-hardware-authentication.md) 中。

`omarchy lock screen layout` 會選擇它的外觀：`field` 是只有密碼欄位，`clock` 是在它上方有大時鐘，`corner` 是在角落有小時鐘，或是 `splash` 是與解鎖你磁碟相同的畫面。`omarchy lock screen blur off` 會讓桌布保持清晰，而 `omarchy-shell lock preview` 會在不鎖定的情況下顯示結果。有些主題會帶來它們自己的鎖定畫面，而且當你切換到下一個主題時，你的就會回來。如果你選了另一個外觀覆蓋它，`omarchy lock screen layout theme` 就會回到主題的外觀。
