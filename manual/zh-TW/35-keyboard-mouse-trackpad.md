# 鍵盤、滑鼠、觸控板

鍵盤配置與輸入語言可從 Omarchy 選單（`Super + Space`）中選取，位置在 _設定 > 鍵盤_。更細部的設定，例如按鍵重複速度、指標靈敏度、自然捲動與觸控板手勢，則在 _設定 > 輸入_ 中設定，這會在你的編輯器中開啟輸入設定。你在那裡設定的任何內容，都會取代 Omarchy 的預設值。

## 鍵盤配置

在 _設定 > 鍵盤 > 佈局_ 中，選取你打字所用的配置，例如英文與法文。這些選項與安裝程式提供的選項相同。若有一個以上，按 `Super + I` 往下循環，按 `Super + Shift + I` 往回循環，或使用頂部欄右側出現的鍵盤指示器。

## 調校鍵盤、滑鼠與觸控板

Hyprland 讓你可以非常細部地設定所有輸入裝置。你可以把鍵盤重複設得快如超音速，或讓觸控板使用自然捲動。以下範例示範了要在 _設定 > 輸入_ 中放些什麼：

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

你可以在 Hyprland wiki 上[查看所有輸入選項](https://wiki.hypr.land/Configuring/Basics/Variables/#input)。

### 組字鍵

CapsLock 用作一般的 Caps Lock，而 `Shift + CapsLock` 是組字鍵，也就是啟動[快速 emoji](10-hotkeys.md#quick-emojis)與[其他補全功能](10-hotkeys.md#quick-completions)的按鍵。如果你比較想把組字鍵放在其他位置，請替換 `kb_options` 中的 `omarchy:shift_caps_compose`。例如，這會把組字鍵移到 Right Alt：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### 把 Alt 當作 Super

在某些鍵盤上，用 Windows 或 Cmd 鍵當作 Super 並不方便。你可以用這項變更把它與 Alt 互換：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 功能鍵

筆電鍵盤的最上排預設送出的是媒體鍵（音量、亮度等等），按住 `Fn` 才會得到 F1-F12。`Fn + Esc` 會把這個行為反過來鎖定，直到你再次按下它為止。

大多數鍵盤會自己記住這個鎖定狀態。ASUS 筆電與 Apple 風格的鍵盤則把它交給 Linux，因此每次開機都會從媒體鍵開始。若要讓它們改從 F1-F12 開始，請執行 `omarchy device keyboard toprow fnkeys`（執行 `omarchy device keyboard toprow mediakeys` 則可切回去）。在某些筆電上，這要在重新開機後才會生效。Apple Silicon Mac 會保留它自己的設定。

## 觸控板手勢

在觸控板上滑動，即可在桌面上移動：

| 手勢 | 動作 |
| --- | --- |
| 三指左滑 / 右滑 | 上一個 / 下一個工作區，包括空的工作區 |
| 三指上滑 | 切換 AI 控制台 |
| 三指下滑 | 開啟 Omarchy 選單 |
| 四指左滑 / 右滑 | 把目前視窗移到上一個 / 下一個工作區 |
| 四指下滑 | 切換全螢幕 |

若要變更其中一個手勢，請先在 _設定 > 輸入_ 中取消設定它，再加入你自己的[觸控板手勢](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)，因為 Hyprland 不會接受兩個用相同手指與方向的手勢：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

若要把 Omarchy 的所有手勢都關掉，請在 Omarchy 的預設值載入之前，在 `~/.config/hypr/hyprland.lua` 靠近頂部的位置設定 `omarchy_default_gestures = false`。

在配備觸覺觸控板的 Dell XPS 筆電上，你也可以在 _觸發 > 硬體 > 觸控板觸覺回饋_ 中，把點擊強度設為低、中或高。

## 輸入中文、日文與韓文

這些語言透過輸入法來輸入：你在一般鍵盤上輸入讀音或筆畫，輸入法會把它們轉成字元。Omarchy 會為你設定好輸入法，並讓每種語言使用相同的切換快速鍵。

### 設定方式

安裝時，當安裝程式詢問你的鍵盤時，請選取 Japanese、Korean、Chinese (Simplified, Pinyin)、Taiwan (Zhuyin) 或 Hong Kong (Cangjie)。Omarchy 會自動設定鍵盤與對應的輸入法，包括離線首次開機設定期間也一樣。

| 安裝程式的選項 | 輸入法 |
| --- | --- |
| 日文 | Mozc |
| 日文（US 鍵盤） | Mozc，搭配 US 鍵盤配置 |
| 韓文 | 標準二套式 Hangul |
| 中文（簡體，拼音） | Pinyin |
| 台灣（注音） | Chewing，採用其標準注音排列 |
| 香港（倉頡） | Cangjie，採用香港字形 |

安裝完成後，可在 _設定 > 鍵盤 > 輸入法_ 中新增或移除輸入法。和 _佈局_ 一樣，選取器會在 Omarchy 選單中開啟，並勾選你目前的選項。點按或按 `Enter` 即可切換一個選項，每項變更都會立即生效。取消選取某個輸入法會把它從循環中移除，但不會解除安裝，而且鍵盤配置仍可使用。

選取輸入語言不會改變桌面語言。反過來說，若你在 _設定 > 區域 > 語言_ 中選取日文、韓文或中文，而且你目前還沒有任何輸入法，它會加入對應的輸入法。

### 在打字時切換

輸入一開始會處於拉丁字母模式。

| 按鍵 | 作用 |
| --- | --- |
| `Super + I` | 循環到下一個輸入法或鍵盤配置 |
| `Super + Shift + I` | 往回循環，所以設定了三個時，你可以在相鄰的兩個之間移動 |
| 單獨輕按 `Shift` | 從 Pinyin 之類的輸入法跳出到拉丁字母，下次輕按再跳回去，方式和 Sogou、Microsoft Pinyin 與 macOS 一樣。`Shift` 加上字母仍會打出大寫字母。 |
| 全角/半角（日文鍵盤） | 切換日文輸入 |
| 変換 / 無変換（日文鍵盤） | 開啟 / 關閉日文輸入 |
| 한/영（韓文） | 開啟與關閉 Hangul |
| 한자（韓文） | 轉換為漢字 |

在韓文下，不論你的鍵盤有專用的按鍵，還是像許多筆電一樣用 Right Alt 與 Right Ctrl 來送出這些按鍵，한/영 與 한자 都能運作。因此，Right Alt 與 Right Ctrl 在那裡就不是單純的修飾鍵，而且聽寫改用 `Alt + Space` 來切換。

只要你有一個以上的鍵盤配置或輸入法，鍵盤指示器就會出現在頂部欄右側。點按它即可切換輸入語言；日文會用 あ 來表示平假名。如果你同時有多個鍵盤配置，以右鍵點按該指示器即可在它們之間循環。

若要在日文字元選項之間挑選，請切換到日文，輸入例如 `nihongo` 這樣的詞，然後按兩次 `Space`。按 `Enter` 接受你的選項。

### 值得知道的事

- 即使你用 Dvorak、Colemak 或 AZERTY 輸入拉丁字母，Hangul、注音與倉頡按鍵仍會維持在標準位置。如果你的不在標準位置，因為你是在較舊版本的 Omarchy 上加入 Hangul 或 Chewing，請在 _設定 > 鍵盤 > 輸入法_ 中取消選取再重新選取它，把它的按鍵移到那裡。Omarchy 不會動你已經在用來打字的引擎。
- `Ctrl + Space` 仍保留給 Tmux 與 Herdr，`Shift + CapsLock` 仍是組字鍵。
- `Super + I` 可與你已在使用的任何 Fcitx 切換按鍵並行運作，而且你的自訂切換按鍵會被保留。你可以在 _設定 > 鍵盤 > 按鍵綁定_ 中覆寫這個快速鍵。
- Quick、Boshiamy 與 Array 和 Cangjie 在同一個套件裡，也會出現在 _輸入法_ 選取器中。
- 輸入法與組字鍵都執行在每個工作階段中都已在執行的 [Fcitx5](https://fcitx-im.org/) 服務上。若需要其他引擎配置或按鍵，請用 `omarchy pkg add fcitx5-configtool` 安裝其設定工具，並從終端機啟動它。

### 從終端機

`omarchy setup keyboard` 與 `omarchy setup input` 會開啟和選單相同的選取器。若要直接加入一種語言，請使用 `omarchy setup input mozc`、`hangul`、`pinyin`、`chewing` 或 `cangjie5`。
