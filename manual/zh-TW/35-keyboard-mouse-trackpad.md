# 鍵盤、滑鼠、觸控板

鍵盤配置與輸入語言可從 Omarchy 選單（`Super + Space`）的 _Setup > Keyboard_ 中選取。更細部的設定，例如按鍵重複速度、指標靈敏度、自然捲動與觸控板手勢，則可在 _Setup > Hardware > Input_ 中設定，該項目會在你的編輯器中開啟輸入設定。你在那裡設定的任何內容都會取代 Omarchy 的預設值。

## 鍵盤配置

在 _Setup > Keyboard > Layouts_ 中，挑選你打字時使用的配置，例如 English 與 French。這些選項與安裝程式提供的選項相同。如果有多個配置，按 `Super + I` 可循環切換至下一個，按 `Super + Shift + I` 可切換回上一個，或使用出現在頂部列右側的鍵盤指示器。

## 調整鍵盤、滑鼠與觸控板

Hyprland 可讓你以極為細緻的方式設定所有輸入裝置。你可把鍵盤重複速度調到快如超音速，或讓觸控板使用自然捲動。以下為可在 _Setup > Hardware > Input_ 中加入的範例：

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

### Compose 鍵

CapsLock 作為一般的 Caps Lock 使用，而 `Shift + CapsLock` 則是 Compose 鍵，也就是啟動[快速表情符號](10-hotkeys.md#quick-emojis)與[其他快速補全](10-hotkeys.md#quick-completions)的按鍵。如果你想把 Compose 鍵改到其他位置，請在 `kb_options` 中取代 `omarchy:shift_caps_compose`。例如，以下設定會把 Compose 鍵移到 Right Alt：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### 使用 Alt 作為 Super

在某些鍵盤上，使用 Windows 或 Cmd 鍵作為 Super 並不方便。你可以使用以下變更，將它與 Alt 互換：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 功能鍵

筆記型電腦鍵盤的最上排預設會傳送媒體鍵（音量、亮度等），按住 `Fn` 時則會傳送 F1-F12。`Fn + Esc` 會將它以相反方式鎖定，直到你再次按下為止。

大多數鍵盤會自行記住該鎖定狀態。ASUS 筆記型電腦與 Apple 風格的鍵盤則將此交由 Linux 處理，因此每次開機時都會從媒體鍵開始。若要讓它們改為從 F1-F12 開始，請執行 `omarchy device keyboard toprow fnkeys`（若要切換回來，則執行 `omarchy device keyboard toprow mediakeys`）。在某些筆記型電腦上，此設定會在重新開機後生效。Apple Silicon Mac 則保留其自身的設定。

## 觸控板手勢

在觸控板上滑動即可在桌面中移動：

| 手勢 | 動作 |
| --- | --- |
| 三指向左 / 向右滑動 | 上一個 / 下一個工作區，包括空白工作區 |
| 三指向上滑動 | 切換 AI 主控台 |
| 三指向下滑動 | 開啟 Omarchy 選單 |
| 四指向左 / 向右滑動 | 將作用中的視窗移到上一個 / 下一個工作區 |
| 四指向下滑動 | 切換全螢幕 |

若要變更某個手勢，請先在 _Setup > Hardware > Input_ 中將它取消設定，再加入你自己的[觸控板手勢](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)，因為 Hyprland 不會接受相同手指数與方向的兩個手勢：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

若要關閉 Omarchy 的所有手勢，請在 `~/.config/hypr/hyprland.lua` 頂部附近、在 Omarchy 的預設值載入之前，設定 `omarchy_default_gestures = false`。

在配備觸覺觸控板的 Dell XPS 筆記型電腦上，你也可以在 _Trigger > Hardware > Touchpad Haptics_ 中，將點擊強度設定為 low、mid 或 high。

## 以中文、日文與韓文輸入

這些語言透過輸入法輸入：你在一般鍵盤上輸入發音或筆畫，輸入法會將它們轉換成字元。Omarchy 會為你設定好輸入法，並讓每種語言使用相同的切換快速鍵。

### 設定方式

在安裝時，當安裝程式詢問你的鍵盤時，選取 Japanese、Korean、Chinese (Simplified, Pinyin)、Taiwan (Zhuyin) 或 Hong Kong (Cangjie)。Omarchy 會自動設定鍵盤與對應的輸入法，包括在離線的首次開機設定期間。

| 安裝程式的選項 | 輸入法 |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc，搭配 US 鍵盤配置 |
| Korean | 標準兩組式 Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing，採用其標準注音排列 |
| Hong Kong (Cangjie) | Cangjie，採用香港字形 |

安裝後，可在 _Setup > Keyboard > Input Methods_ 中新增或移除輸入法。與 _Layouts_ 相同，選擇器會在 Omarchy 選單內開啟，並勾選你目前的選項。按一下或按 `Enter` 即可切換某個選項，且每項變更都會立即套用。取消選取某個輸入法會將它從循環中移除，但不會將其解除安裝，且鍵盤配置仍可使用。

選取輸入語言並不會改變桌面語言。反過來說，在 _Setup > Region > Language_ 中選取 Japanese、Korean 或 Chinese 時，如果你尚未有任何輸入法，系統會新增其輸入法。

### 在打字時切換

打字會以拉丁字母模式開始。

| 按鍵 | 功能 |
| --- | --- |
| `Super + I` | 循環切換至下一個輸入法或鍵盤配置 |
| `Super + Shift + I` | 向反方向循環切換，因此當你設定了三個選項時，可以在相鄰的兩個選項之間來回移動 |
| 單獨輕按 `Shift` | 從 Pinyin 等輸入法切出至拉丁字母，再次輕按則切換回來，就像 Sogou、Microsoft Pinyin 與 macOS 的運作方式一樣。`Shift` 加上字母仍會輸入大寫字母。 |
| 全角/半角（日文鍵盤） | 切換日文輸入 |
| 変換 / 無変換（日文鍵盤） | 開啟 / 關閉日文輸入 |
| 한/영（韓文） | 開啟與關閉 Hangul |
| 한자（韓文） | 轉換為 Hanja |

使用 Korean 時，無論你的鍵盤具有專用按鍵，或如許多筆記型電腦那樣，透過 Right Alt 與 Right Ctrl 傳送這些按鍵，한/영 與 한자 都能運作。因此，在該情況下，Right Alt 與 Right Ctrl 並非單純的修飾鍵，且聽寫功能改以 `Alt + Space` 切換。

當你有多個鍵盤配置或輸入法時，鍵盤指示器會出現在頂部列右側。按一下它即可切換輸入語言；Japanese 會以 あ 表示平假名。如果你同時有多個鍵盤配置，以滑鼠右鍵按一下指示器即可循環切換這些配置。

若要在日文字元選項之間挑選，請切換至 Japanese，輸入例如 `nihongo` 的單字，然後按兩次 `Space`。按 `Enter` 即可接受你的選擇。

### 須知事項

- 即使你使用 Dvorak、Colemak 或 AZERTY 輸入拉丁字母，Hangul、Zhuyin 與 Cangjie 按鍵仍會維持在它們的標準位置。如果你的按鍵並非如此，因為你是在舊版 Omarchy 上新增 Hangul 或 Chewing，請在 _Setup > Keyboard > Input Methods_ 中取消選取再重新選取它，以將其按鍵移到這些位置。Omarchy 會保留你已在使用輸入的引擎，不做更動。
- `Ctrl + Space` 仍可供 Tmux 與 Herdr 使用，且 `Shift + CapsLock` 仍是 Compose 鍵。
- `Super + I` 可與你已在使用的任何 Fcitx 切換按鍵並行運作，且你自訂的切換按鍵會被保留。你可以在 _Setup > Keyboard > Keybindings_ 中覆寫該快速鍵。
- Quick、Boshiamy 與 Array 與 Cangjie 包含在同一個套件中，並會出現在 _Input Methods_ 選擇器中。
- 輸入法與 Compose 鍵都執行於每個工作階段中已在執行的 [Fcitx5](https://fcitx-im.org/) 服務上。如需替代的引擎配置或按鍵，請以 `omarchy pkg add fcitx5-configtool` 安裝其設定工具，並從終端機啟動它。

### 從終端機操作

`omarchy setup keyboard` 與 `omarchy setup input` 會開啟與選單相同的選擇器。若要直接新增一種語言，請使用 `omarchy setup input mozc`、`hangul`、`pinyin`、`chewing` 或 `cangjie5`。
