# キーボード、マウス、トラックパッド

キーボードレイアウトと入力言語は、Omarchy メニュー（`Super + Space`）の _Setup > Keyboard_ から選ぶ。キーリピートの速度、ポインターの感度、ナチュラルスクロール、トラックパッドジェスチャーといった細かい設定は、すべて _Setup > Input_ で行う。ここを開くと、エディターで入力設定が開く。そこで設定した内容は、Omarchy のデフォルトをすべて置き換える。

## キーボードレイアウト

英語やフランス語など、自分が入力に使うレイアウトは _Setup > Keyboard > Layouts_ で選ぶ。選択肢は、インストーラーが提示したものと同じだ。複数を選んだ場合は、`Super + I` を押して順に切り替え、`Super + Shift + I` を押して戻る。トップバー右側に表示されるキーボードインジケーターを使うこともできる。

## キーボード、マウス、トラックパッドの調整

Hyprland では、すべての入力デバイスを細かく設定できる。キーボードリピートを超高速にしたり、トラックパッドでナチュラルスクロールを使ったりできる。_Setup > Input_ に記述する内容の例は次のとおりだ：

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

Hyprland wiki で[すべての入力オプションを確認](https://wiki.hypr.land/Configuring/Basics/Variables/#input)できる。

### コンポーズキー

CapsLock は通常の Caps Lock として機能し、`Shift + CapsLock` がコンポーズキーになる。これは、[クイック絵文字](10-hotkeys.md#quick-emojis)や[その他の補完](10-hotkeys.md#quick-completions)を開始するキーだ。コンポーズキーを別の場所に置きたい場合は、`kb_options` の `omarchy:shift_caps_compose` を置き換える。たとえば、次はコンポーズキーを Right Alt に移動する：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt を Super として使う

キーボードによっては、Windows キーや Cmd キーを Super として使うのが不便な場合がある。次を変更すれば、Alt と入れ替えられる：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### ファンクションキー

ノートパソコンのキーボード最上段は、デフォルトではメディアキー（音量、明るさなど）を送信し、`Fn` を押しながら使うと F1-F12 になる。`Fn + Esc` を押すと、その逆にロックされ、もう一度押すまで維持される。

ほとんどのキーボードは、そのロックを自前で覚えている。ASUS のノートパソコンや Apple スタイルのキーボードは Linux に任せており、起動のたびにメディアキーから始まる。代わりに F1-F12 から始まるようにするには、`omarchy device keyboard toprow fnkeys` を実行する（戻すには `omarchy device keyboard toprow mediakeys`）。一部のノートパソコンでは、再起動後に有効になる。Apple Silicon Mac は独自の設定を保持する。

## トラックパッドジェスチャー

トラックパッドでスワイプして、デスクトップ内を移動する：

| ジェスチャー | アクション |
| --- | --- |
| 3本指で左 / 右 | 前 / 次のワークスペース（空のワークスペースを含む） |
| 3本指で上 | AI コンソールを切り替える |
| 3本指で下 | Omarchy メニューを開く |
| 4本指で左 / 右 | アクティブなウィンドウを前 / 次のワークスペースへ移動する |
| 4本指で下 | フルスクリーンを切り替える |

変更したい場合は、_Setup > Input_ でまずそのジェスチャーを解除してから、自分の[トラックパッドジェスチャー](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)を追加する。Hyprland は、同じ指の本数と方向に2つのジェスチャーを受け付けないからだ：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy のジェスチャーをすべて無効にするには、Omarchy のデフォルトが読み込まれる前に、`~/.config/hypr/hyprland.lua` の先頭付近で `omarchy_default_gestures = false` を設定する。

ハプティックタッチパッドを搭載した Dell XPS ノートパソコンでは、_Trigger > Hardware > Touchpad Haptics_ でクリックの強さを low、mid、high のいずれかに設定することもできる。

## 中国語、日本語、韓国語での入力

これらの言語は入力メソッドを通して入力する。通常のキーボードで音や画数を入力すると、入力メソッドがそれを文字に変換する。Omarchy は入力メソッドを用意し、すべての言語で同じ切り替えホットキーを使えるようにしている。

### セットアップ

インストール時に、インストーラーがキーボードについて尋ねたら、日本語、韓国語、中国語（簡体字、Pinyin）、台湾（Zhuyin）、または香港（Cangjie）を選ぶ。Omarchy は、キーボードとそれに合った入力メソッドを自動で設定する。オフラインの初回起動時のセットアップでも同様だ。

| インストーラーでの選択 | 入力メソッド |
| --- | --- |
| 日本語 | Mozc |
| 日本語（US キーボード） | US キーボードレイアウトを使う Mozc |
| 韓国語 | 標準の2ボル式 Hangul |
| 中国語（簡体字、Pinyin） | Pinyin |
| 台湾（Zhuyin） | Chewing（標準の Zhuyin 配置） |
| 香港（Cangjie） | Cangjie（香港の字形を使用） |

インストール後は、_Setup > Keyboard > Input Methods_ で入力メソッドを追加または削除できる。_Layouts_ と同じように、ピッカーは Omarchy メニューの中に開き、現在の選択にチェックが入っている。クリックするか `Enter` を押すと選択が切り替わり、各変更はすぐに適用される。入力メソッドの選択を外すと、アンインストールせずに切り替えサイクルから外れ、キーボードレイアウトは引き続き利用できる。

入力言語を選んでも、デスクトップ言語は変わらない。逆に、_Setup > Region > Language_ で日本語、韓国語、中国語を選ぶと、まだ入力メソッドがない場合に、その入力メソッドが追加される。

### 入力中の切り替え

入力は Latin モードで始まる。

| キー | 動作 |
| --- | --- |
| `Super + I` | 次の入力メソッドまたはキーボードレイアウトへ順に切り替える |
| `Super + Shift + I` | 逆方向へ順に切り替えるため、3つを設定している場合は隣り合う2つの間を行き来できる |
| `Shift` 単独でタップ | Pinyin のような入力メソッドから Latin 文字へ抜け出し、次のタップで戻る。Sogou、Microsoft Pinyin、macOS と同じ方式だ。`Shift` と文字キーを同時に押せば、引き続き大文字が入力される。 |
| 全角/半角（日本語キーボード） | 日本語入力を切り替える |
| 変換 / 無変換（日本語キーボード） | 日本語入力をオン / オフにする |
| 한/영（韓国語） | Hangul のオンとオフを切り替える |
| 한자（韓国語） | Hanja に変換する |

韓国語では、キーボードに専用キーがある場合でも、多くのノートパソコンのように Right Alt と Right Ctrl を送信する場合でも、한/영 と 한자 が機能する。そのため、そこでは Right Alt と Right Ctrl は単なる修飾キーではなく、代わりに音声入力は `Alt + Space` で切り替える。

キーボードレイアウトまたは入力メソッドが複数あると、トップバーの右側にキーボードインジケーターが表示される。クリックすると入力言語を切り替えられる。日本語では、ひらがなに あ と表示される。キーボードレイアウトも複数ある場合は、インジケーターを右クリックすると、それらを順に切り替えられる。

日本語の文字候補を選ぶには、日本語に切り替え、`nihongo` のような単語を入力し、`Space` を2回押す。`Enter` を押すと、選択が確定する。

### 知っておくとよいこと

- Dvorak、Colemak、AZERTY で Latin 文字を入力する場合でも、Hangul、Zhuyin、Cangjie のキーは標準の位置のままになる。そうならない場合は、古いバージョンの Omarchy で Hangul または Chewing を追加したことが原因かもしれない。その場合は、_Setup > Keyboard > Input Methods_ で一度選択を外して再選択すれば、キーが標準の位置へ移動する。Omarchy は、すでに自分が入力に使っているエンジンには手を加えない。
- `Ctrl + Space` は Tmux と Herdr 用に引き続き利用でき、`Shift + CapsLock` は引き続きコンポーズキーだ。
- `Super + I` は、すでに使っている Fcitx の切り替えキーがあっても併用でき、カスタムの切り替えキーは保持される。ホットキーは _Setup > Keyboard > Keybindings_ で上書きできる。
- Quick、Boshiamy、Array は Cangjie と同じパッケージに含まれており、_Input Methods_ ピッカーに表示される。
- 入力メソッドとコンポーズキーはどちらも、すべてのセッションですでに動作している [Fcitx5](https://fcitx-im.org/) サービス上で動作する。別のエンジンレイアウトやキーを使いたい場合は、`omarchy pkg add fcitx5-configtool` でその設定ツールをインストールし、ターミナルから起動する。

### ターミナルから

`omarchy setup keyboard` と `omarchy setup input` は、メニューと同じピッカーを開く。1つの言語を直接追加するには、`omarchy setup input mozc`、`hangul`、`pinyin`、`chewing`、または `cangjie5` を使う。
