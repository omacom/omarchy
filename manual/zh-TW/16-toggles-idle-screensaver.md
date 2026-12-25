# 切換開關、閒置與螢幕保護程式

你每天常改的很多東西，其實不算是設定。它是一種你開一小時、之後又關掉的模式：熬夜工作時開夜間模式、簡報時開勿擾、看東西時保持喚醒。Omarchy 把這些叫做切換開關，而且它們的運作方式都一樣：一個快捷鍵、一個選單項目和一個指令，全都指向同一個開關。

本章也會說明你離開時會發生什麼事：螢幕保護程式、閒置鎖定和鎖定畫面。

### 切換開關選單

`Super + Ctrl + O` 會直接開啟 _觸發 > 切換開關_，你也可以從 Omarchy 選單（`Super + Space`）一路點過去。控制桌面外觀的開關就在它旁邊，位於 _外觀_ 之下。

在終端機裡，同樣的開關是 `omarchy toggle <thing>`。單獨執行 `omarchy toggle` 就能看到整組開關。

| 切換開關 | 快捷鍵 | 指令 |
| ------ | ------ | ------- |
| 夜間模式 | — | `omarchy toggle nightlight` |
| 靜音通知 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 保持喚醒（不閒置鎖定） | `Super + Ctrl + I` | `omarchy toggle idle` |
| 當機擷取 | — | `omarchy toggle crash-capture` |
| 螢幕保護程式 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 主題同步 | — | `omarchy toggle theme sync` |
| 頂部列 | `Super + Shift + Space` | `omarchy toggle bar` |
| 全螢幕桌面（無頂部列、無間隙） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 動畫、模糊和陰影 | — | `omarchy toggle animations` |
| 觸控板 | `Touchpad Toggle` key | `omarchy device touchpad` |
| 觸控螢幕 | — | `omarchy device touchscreen` |
| 暫停 | — | `omarchy toggle suspend` |
| 混合 GPU | — | `omarchy device gpu hybrid` |

觸控板、觸控螢幕和混合 GPU 的開關位於 _觸發 > 硬體_（`Super + Ctrl + H`）之下，而不是在切換開關之下，因為它們只有在你真的有那個硬體時才會出現。你關掉的觸控板或觸控螢幕，在重新開機後仍會保持關閉。

_外觀_ 裡有頂部列（在 _選單列_ 之下）和動畫，還有一些不是 `omarchy toggle` 指令、但行為相同的東西：頂部列中的電池百分比、預設的工作區版面配置，以及在 _視窗_ 之下，視窗間隙（`Super + Shift + Backspace`）和 1 個視窗時的正方形比例（`Super + Ctrl + Backspace`）。

當桌面沒有 GPU 可以用來繪圖、必須改用 CPU 繪圖時，例如 GPU 尚未受到支援的 Mac、在大多數虛擬機器裡，或是圖形驅動程式載入失敗時，Omarchy 會為該工作階段關閉動畫、模糊和陰影，並用一則通知告訴你一次。_外觀 > 開啟動畫_ 可以把它們帶回來，而且 Omarchy 也會為之後的工作階段記住這個選擇。

若要從腳本檢查某個切換開關，請使用 `omarchy toggle enabled`，它會以結束代碼回應：

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

大多數切換開關都是 `~/.local/state/omarchy/toggles/` 之下的一個旗標檔案。這些旗標以關閉狀態命名（`screensaver-off`、`suspend-off`、`bar-off`），所以它們存在就表示該功能已停用。

### 頂部列中的指示器

當某個模式開啟時，你會在頂部列中間、時鐘旁邊看到一個小圖示。點一下它就能把該模式關回去。請參閱 [指示器](09-the-top-bar.md#indicators)，了解每個指示器的意思，以及如何讓它們一直顯示。

### 夜間模式

夜間模式會把螢幕調暖到 4000K，再切換一次就會回到 6500K。你可以從切換開關選單（`Super + Ctrl + O`）切換它，或使用 `omarchy toggle nightlight`。它由一個叫 hyprsunset 的程式驅動；如果它還沒在執行，切換開關會幫你啟動它。

預設情況下，螢幕會保持不變，直到你要求調暖為止。如果你比較希望它依照時間切換，請開啟 _設定 > 設定檔 > Hyprsunset_，並把設定檔換成時間設定檔：

```
profile {
    time = 20:00
    temperature = 4000
}
```

接著，在登入時啟動 hyprsunset，方法是把 `o.launch_on_start("hyprsunset")` 加到 `~/.config/hypr/autostart.lua`。切換開關使用的 4000K/6500K 這一組數值是固定的，所以如果你想要不同的色溫，_設定 > 設定檔 > Hyprsunset_ 也是你要去的地方。

### 勿擾

`Super + Ctrl + Alt + ,` 會靜音通知，開啟期間，被劃掉的鈴鐺指示器會出現在頂部列。什麼都不會遺失：被靜音的通知會被暫時擋下，而 `Super + Shift + Alt + ,` 會把最近幾則重新顯示到螢幕上。請參閱 [靜音通知](12-notices.md#silencing-notifications)，了解哪些通知仍然會通過。

### 閒置

當你停止使用這台機器時，螢幕保護程式會在兩分半後啟動，螢幕則會在五分鐘後鎖定。這些時間設定是 `~/.config/omarchy/shell.json` 裡最上層的一個 `idle` 區塊：

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

這兩個數字都是秒數，從你進入閒置的那一刻起算，而不是從彼此起算。所以使用預設值時，不管螢幕保護程式有沒有執行，鎖定畫面都會在五分鐘時接管。存檔後，shell 會立刻採用新的時間設定。

如果你在鎖定期限前關掉螢幕保護程式，那就算作一次活動，待定的鎖定就會取消。你不會因為瞄一眼機器就被鎖在外面。

若要完全停止閒置時鎖定，`Super + Ctrl + I`（或 `omarchy toggle idle`）會開啟保持喚醒，咖啡杯指示器也會出現在頂部列。在長時間的簡報之前，或是有個你想盯著看的建置之前，就該按這個。再按一次就會回到正常狀態。如果你需要從腳本取得它，`omarchy toggle idle status` 會以 JSON 印出目前狀態。

這講的是鎖定和螢幕保護程式，不是電源。暫停和休眠有它們自己的設定，請見 [系統睡眠](37-system-sleep.md)。

### 螢幕保護程式

Omarchy 的螢幕保護程式是 ASCII 藝術，透過隨機文字效果呈現，每個螢幕各執行一個實例。隨便按一個鍵、點一下、捲動或移動滑鼠，都能關掉它。

你可以從 _系統 > 螢幕保護程式_ 隨需啟動它（`Super + Esc` 會開啟系統選單），即使你已經關掉閒置螢幕保護程式，它也會強制出現。預設情況下，它沒有自己的快捷鍵。

如果你比較想直接從工作狀態進入鎖定，`omarchy toggle screensaver` 就是用來關掉閒置螢幕保護程式的。

它畫出的標誌你可以自己改，位置在 _外觀 > 品牌 > 螢幕保護程式_。上傳一個 png 或 svg，Omarchy 就會把它轉成 ASCII。請參閱 [品牌](42-branding.md)。

那個叫做 Terminal Effects，它是預設的，但不是唯一一個。在 _外觀 > 螢幕保護程式_ 之下選 _Medusa_，就能看到半透明的水母游向光處，顏色是你主題的顏色。選了一個就會立刻顯示它。

清單下方的 _安裝_ 可以從一個 git 儲存庫新增一個（`omarchy screensaver install <url>`），而當你有了自己的之後，_更新_ 和 _移除_ 就會出現。或者讓你的 agent 從零做一個：要求飛天烤麵包機、星空，或任何你懷念的東西，omarchy-make-screensaver 技能會從那裡接手。別人做的螢幕保護程式，就是在你機器上執行的程式碼，跟 [外掛](46-shell-plugins.md) 一樣，所以只從你信任的人那裡安裝。在沒有 GPU 可以用來繪圖的機器上，例如大多數虛擬機器，Omarchy 不管你選了什麼，都會顯示 Terminal Effects。

### 鎖定畫面

`Super + Ctrl + L` 會鎖定這台機器。這會執行 Omarchy shell 的鎖定畫面、讓顯示器變黑、把你的鍵盤配置重設為第一個，讓你不會用錯字母輸入密碼，而且如果你正在執行 1Password，它還會在離開時順便鎖定它。

鎖定畫面接受密碼，一旦你設定了指紋，它也會接受指紋。這個部分以及其他驗證方式，都在 [硬體驗證](38-hardware-authentication.md) 裡說明。
