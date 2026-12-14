# 鍵盤、滑鼠、觸控板

鍵盤配置與輸入語言可從 Omarchy 選單（`Super + Space`）在 _設定 > 鍵盤_ 下選擇。更細部的設定，例如按鍵重複速度、指標靈敏度、自然捲動與觸控板手勢，則在 _設定 > 輸入_ 下設定，該選項會在你的編輯器中開啟輸入設定。你在那裡設定的任何內容都會取代 Omarchy 的預設值。

## 鍵盤配置

在 _設定 > 鍵盤 > 鍵盤輸入_ 下選擇你打字所用的配置，例如英文與法文。這些選項與安裝程式提供的相同。若有一個以上，按 `Super + I` 可循環切換，按 `Super + Shift + I` 可往回切換，或使用出現在頂部列右側的鍵盤指示器。

## 調整鍵盤、滑鼠與觸控板

Hyprland 讓你能非常細部地設定所有輸入裝置。你可以把鍵盤重複改得快到超音速，或讓觸控板使用自然捲動。以下是可放在 _設定 > 輸入_ 下的範例：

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

### 組合鍵

CapsLock 的作用與一般的 Caps Lock 相同，而 `Shift + CapsLock` 則是組合鍵，也就是用來啟動[快速表情符號](10-hotkeys.md#quick-emojis)與[其他補全功能](10-hotkeys.md#quick-completions)的按鍵。如果你想把組合鍵放在別處，請取代 `kb_options` 中的 `omarchy:shift_caps_compose`。例如，這會把組合鍵移到 Right Alt：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### 使用 Alt 作為 Super

在某些鍵盤上，使用 Windows 鍵或 Cmd 鍵作為 Super 並不方便。你可以用這個變更把它與 Alt 互換：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 功能鍵

筆記型電腦鍵盤的頂部列預設會傳送多媒體鍵（音量、亮度等），按住 `Fn` 則可使用 F1-F12。`Fn + Esc` 會將其鎖定為相反方式，直到你再次按下為止。

大多數鍵盤會自行記住該鎖定狀態。ASUS 筆記型電腦與 Apple 風格的鍵盤則交由 Linux 處理，每次開機時都以多媒體鍵啟動。若要讓它們改以 F1-F12 啟動，請執行 `omarchy device keyboard toprow fnkeys`（並以 `omarchy device keyboard toprow mediakeys` 切換回來）。在某些筆記型電腦上，重新開機後才會生效。Apple Silicon Mac 則保留其自身設定。

## 觸控板手勢

在觸控板上滑動即可在桌面中移動：

| 手勢 | 動作 |
| --- | --- |
| 三指左滑 / 右滑 | 上一個 / 下一個工作區，包括空白工作區 |
| 三指上滑 | 切換 AI 主控台 |
| 三指下滑 | 開啟 Omarchy 選單 |
| 四指左滑 / 右滑 | 將作用中的視窗移到上一個 / 下一個工作區 |
| 四指下滑 | 切換全螢幕 |

若要變更其中一個手勢，請先在 _設定 > 輸入_ 下將其取消設定，再加入你自己的[觸控板手勢](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)，因為 Hyprland 不會接受兩個使用相同手指數量與方向的手勢：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

若要關閉 Omarchy 的所有手勢，請在 `~/.config/hypr/hyprland.lua` 接近頂部、Omarchy 預設值載入之前，設定 `omarchy_default_gestures = false`。

在配備觸覺回饋觸控板的 Dell XPS 筆記型電腦上，你也可以在 _Trigger > Hardware > Touchpad Haptics_ 下將點擊力道設定為低、中或高。

## 輸入中文、日文與韓文

這些語言是透過輸入法輸入的：你在一般鍵盤上輸入發音或筆畫，輸入法會將其轉換為字元。Omarchy 會為你設定好輸入法，並讓每種語言使用相同的切換快速鍵。

### 設定方式

安裝時，當安裝程式詢問你的鍵盤時，請選擇日文、韓文、中文（簡體，拼音）、臺灣（注音）或香港（倉頡）。Omarchy 會自動設定鍵盤與相符的輸入法，包括在離線的首次開機設定期間。

| 安裝程式選項 | 輸入法 |
| --- | --- |
| 日文 | Mozc |
| 日文（US 鍵盤） | Mozc，搭配 US 鍵盤配置 |
| 韓文 | 標準兩式 Hangul |
| 中文（簡體，拼音） | 拼音 |
| 臺灣（注音） | Chewing，採用其標準注音排列 |
| 香港（倉頡） | 倉頡，採用香港字形 |

安裝後，可在 _設定 > 鍵盤 > 輸入法_ 下新增或移除輸入法。如同 _鍵盤輸入_，選擇器會在 Omarchy 選單中開啟，並勾選你目前的選擇。點按或按 `Enter` 即可切換選項，每個變更都會立即套用。取消選取某個輸入法會將其從循環中移除，但不會將其解除安裝，且鍵盤配置仍可使用。

選取輸入語言不會變更桌面語言。反之，在 _設定 > 地區 > 語言_ 下選擇日文、韓文或中文時，若你尚未有任何輸入法，則會加入其輸入法。

### 打字時切換

打字會以拉丁字母模式開始。

| 按鍵 | 作用 |
| --- | --- |
| `Super + I` | 循環切換到下一個輸入法或鍵盤配置 |
| `Super + Shift + I` | 往回循環切換，因此設定了三個時，你可以在相鄰的兩者之間移動 |
| 單獨點按 `Shift` | 從拼音等輸入法跳出到拉丁字母，下一次點按再跳回來，與 Sogou、Microsoft Pinyin 及 macOS 的運作方式一樣。`Shift` 加上字母仍會輸入大寫字母。 |
| 全角/半角（日文鍵盤） | 切換日文輸入 |
| 変換 / 無変換（日文鍵盤） | 開啟 / 關閉日文輸入 |
| 한/영（韓文） | 開啟和關閉 Hangul |
| 한자（韓文） | 轉換為 Hanja |

使用韓文時，不論你的鍵盤有專用鍵，或是如許多筆記型電腦一樣以 Right Alt 與 Right Ctrl 傳送，한/영 與 한자 都能運作。因此在那裡 Right Alt 與 Right Ctrl 不是普通的修飾鍵，而聽寫改以 `Alt + Space` 切換。

一旦你有一個以上的鍵盤配置或輸入法，鍵盤指示器就會出現在頂部列右側。點按它即可切換輸入語言；日文會以 あ 表示平假名。如果你同時有多個鍵盤配置，以右鍵點按該指示器即可循環切換那些配置。

若要在日文字元選項之間選擇，請切換到日文，輸入例如 `nihongo` 的單字，然後按兩下 `Space`。按 `Enter` 接受你的選擇。

### 值得注意

- 即使你以 Dvorak、Colemak 或 AZERTY 輸入拉丁字母，Hangul、注音與倉頡按鍵仍會保持在其標準位置。如果你的沒有，是因為你在舊版 Omarchy 上加入 Hangul 或 Chewing，請在 _設定 > 鍵盤 > 輸入法_ 下取消選取再重新選取它，將其按鍵移到那裡。Omarchy 不會動你已經用來打字的引擎。
- `Ctrl + Space` 仍可供 Tmux 與 Herdr 使用，而 `Shift + CapsLock` 仍是組合鍵。
- `Super + I` 可與你已經在使用的任何 Fcitx 切換鍵同時運作，且你自訂的切換鍵會被保留。你可以在 _設定 > 鍵盤 > 按鍵綁定_ 下覆寫該快速鍵。
- Quick、Boshiamy 與 Array 與倉頡在同一個套件中，並會出現在 _輸入法_ 選擇器中。
- 輸入法與組合鍵都執行於每個工作階段中已在執行的 [Fcitx5](https://fcitx-im.org/) 服務上。如需替代的引擎配置或按鍵，請以 `omarchy pkg add fcitx5-configtool` 安裝其設定工具，並從終端機啟動它。

### 從終端機操作

`omarchy setup keyboard` 與 `omarchy setup input` 會開啟與選單相同的選擇器。若要直接新增一種語言，請使用 `omarchy setup input mozc`、`hangul`、`pinyin`、`chewing` 或 `cangjie5`。
