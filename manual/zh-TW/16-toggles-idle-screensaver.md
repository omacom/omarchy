# 切換開關、閒置與螢幕保護程式

你每天改來改去的很多東西，其實並不算是設定。它們是你打開一小時、之後再關掉的模式：工作到很晚時的夜燈、簡報時的請勿打擾、看東西時保持喚醒。Omarchy 把這些叫做切換開關，它們的運作方式都一樣：一個快捷鍵、一個選單項目、一個指令，全都打中同一個開關。

本章也涵蓋你離開時會發生的事：螢幕保護程式、閒置鎖定，以及鎖定畫面。

### 切換開關選單

`Super + Ctrl + O` 會直接開啟 _Trigger > Toggle_，或者你可以從 Omarchy 選單（`Super + Space`）走過去。控制桌面外觀的開關就坐在它旁邊，位在 _Appearance_ 之下。

從終端機來看，同樣的開關是 `omarchy toggle <thing>`。單獨執行 `omarchy toggle` 就能看到整組開關。

| 切換開關 | 快捷鍵 | 指令 |
| ------ | ------ | ------- |
| 夜燈 | — | `omarchy toggle nightlight` |
| 靜音通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持喚醒（不閒置鎖定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 崩潰擷取 | — | `omarchy toggle crash-capture` |
| 螢幕保護程式 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主題同步 | — | `omarchy toggle theme sync` |
| 頂部列 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全螢幕桌面（無頂部列、無間距） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 動畫、模糊與陰影 | — | `omarchy toggle animations` |
| 觸控板 | `Touchpad Toggle` 鍵 | `omarchy device touchpad` |
| 觸控螢幕 | — | `omarchy device touchscreen` |
| 暫停 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

觸控板、觸控螢幕和混合 GPU 的開關位在 _Trigger > Hardware_（`Super + Ctrl + H`）之下，而不是在 Toggle 之下，因為它們只會在你真的有那種硬體時才會出現。你關掉的觸控板或觸控螢幕，在重新開機後也一樣維持關閉。

_Appearance_ 裡有頂部列（在 _Menu Bar_ 之下）和動畫，另外還有一些不是 `omarchy toggle` 指令、但行為相同的東西：頂部列中的電池百分比、預設的工作區版面配置，以及 _Windows_ 之下的視窗間距（`Super + Shift + Backspace`）和單視窗方形長寬比（`Super + Ctrl + Backspace`）。

當桌面沒有 GPU 可以用來繪圖、必須改用 CPU 繪圖時，例如在 GPU 尚未受到支援的 Mac 上、在大多數虛擬機器裡，或者繪圖驅動程式載入失敗時，Omarchy 會在那次工作階段中關閉動畫、模糊與陰影，並用一則通知告訴你一次。_Appearance > Animations On_ 會把它們帶回來，Omarchy 也會為之後的工作階段記住這個選擇。

若要從腳本檢查一個切換開關，請使用 `omarchy toggle enabled`，它會用結束碼來回答：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多數切換開關都是 `~/.local/state/omarchy/toggles/` 之下的一個旗標檔案。這些旗標是以關閉狀態來命名的（`screensaver-off`、`suspend-off`、`bar-off`），所以它們的存在就表示該功能已停用。

### 頂部列中的指示器

當一個模式開啟時，頂部列中間、在時鐘旁邊會出現一個小圖示。點它就能把該模式關回去。請參見[指示器](09-the-top-bar.md#indicators)，了解每一個各代表什麼，以及如何讓它們一直保持可見。

### 夜燈

夜燈會把螢幕調暖到 4000K，再切換一次則會調回 6500K。你可以從切換開關選單（`Super + Ctrl + O`）翻它，或者用 `omarchy toggle nightlight`。它由一個叫做 hyprsunset 的程式驅動，如果它還沒在執行，這個切換開關會替你啟動它。

在預設情況下，螢幕會維持不動，直到你要求它調暖為止。若你寧願讓它依照時鐘自動切換，請開啟 _Setup > Config > Hyprsunset_，並把設定檔換成時間設定檔：

```
profile {
    time = 20:00
    temperature = 4000
}
```

接著，把 `o.launch_on_start("hyprsunset")` 加到 `~/.config/hypr/autostart.lua`，讓 hyprsunset 在登入時啟動。切換開關用的 4000K/6500K 這一對數值是固定死的，所以如果你想要不同的色溫，_Setup > Config > Hyprsunset_ 也是你要去的地方。

### 請勿打擾

`Super + Ctrl + Alt + ,` 會讓通知靜音，被劃掉的鈴鐺指示器會在開啟期間坐在頂部列裡。什麼都不會不見：被靜音的通知會被先擋下，`Super + Shift + Alt + ,` 會把最後幾則放回螢幕上。請參見[靜音通知](12-notices.md#silencing-notifications)，了解哪些東西仍然能穿透進來。

### 閒置

當你不再使用這台機器時，螢幕保護程式會在兩分半後啟動，螢幕則會在五分鐘後鎖定。這些時間是一個頂層的 `idle` 區塊，位在 `~/.config/omarchy/shell.json` 裡：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

這兩個數字都是從你開始閒置的那一刻起算的秒數，不會彼此接續計算。所以在預設值下，不論螢幕保護程式有沒有跑過，鎖定畫面都會在五分鐘時接管。存檔之後，shell 就會立刻採用新的時間設定。

如果你在鎖定期限之前就關掉螢幕保護程式，那會被算作活動，待定的鎖定也會被取消。你不會因為瞥了機器一眼就被鎖在外面。

若要完全停止閒置鎖定，`Super + Ctrl + I`（或者 `omarchy toggle idle`）會翻開保持喚醒，咖啡杯指示器就會出現在頂部列裡。那就是在長時間簡報或你想盯著看的建置之前該按的那個。再按一次就能回到正常狀態。如果你需要從腳本取得它，`omarchy toggle idle status` 會把目前狀態以 JSON 印出來。

這講的是鎖定和螢幕保護程式，不是電源。暫停和休眠有它們自己的設定，在[系統睡眠](37-system-sleep.md)裡。

### 螢幕保護程式

Omarchy 的螢幕保護程式是 ASCII 藝術，跑過隨機的文字效果，每台螢幕各跑一個執行個體。隨便一個按鍵、點擊、捲動或滑鼠移動，都能把它關掉。

你可以從 _System > Screensaver_ 依需求啟動它（`Super + Esc` 會開啟 System 選單），就算你已經把閒置螢幕保護程式關掉，它也會強制出現。它本身在預設情況下沒有專屬快捷鍵。

`omarchy toggle screensaver` 是關掉閒置那個的指令，前提是你寧願從工作狀態直接進到鎖定狀態。

它畫出來的標誌可以任你更改，位在 _Appearance > Branding > Screensaver_ 之下。上傳一個 png 或 svg，Omarchy 就會把它轉成 ASCII。請參見[品牌識別](42-branding.md)。

### 鎖定畫面

`Super + Ctrl + L` 會鎖定機器。那會執行來自 Omarchy shell 的鎖定畫面、讓顯示器變黑、把你的鍵盤版面配置重設回第一個，這樣你就不會用錯字母系統打出密碼，而且如果你正在執行 1Password，也會在離開時順手把它鎖上。

鎖定畫面接受密碼，等你設定好指紋之後，它也會接受指紋。那件事，以及其他驗證方式，都涵蓋在[硬體驗證](38-hardware-authentication.md)中。
