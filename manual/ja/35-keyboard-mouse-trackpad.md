# キーボード、マウス、トラックパッド

キーボードレイアウトと入力言語は、Omarchy メニュー（`Super + Space`）の _Setup > Keyboard_ から選択します。キーリピート速度、ポインターの感度、ナチュラルスクロール、トラックパッドジェスチャーのような細かい設定はすべて _Setup > Input_ で行います。ここではエディターで入力設定が開きます。そこで設定した内容はすべて Omarchy のデフォルトを置き換えます。

## キーボードレイアウト

入力に使うレイアウト（英語やフランス語など）は _Setup > Keyboard > Keyboard Inputs_ で選択します。選択肢はインストーラーで提示されたものと同じです。複数ある場合、`Super + I` で順に切り替え、`Super + Shift + I` で逆方向に切り替えるか、トップバーの右側に表示されるキーボードインジケーターを使います。

## キーボード、マウス、トラックパッドの調整

Hyprland ではすべての入力を細かく設定できます。キーボードリピートを超高速にしたり、トラックパッドでナチュラルスクロールを使ったりできます。_Setup > Input_ に記述する内容の例は以下のとおりです：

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

Hyprland wiki で[すべての入力オプションを確認](https://wiki.hypr.land/Configuring/Basics/Variables/#input)できます。

### コンポーズキー

CapsLock は通常の Caps Lock として機能し、`Shift + CapsLock` はコンポーズキーです。これは[クイック絵文字](10-hotkeys.md#quick-emojis)や[その他の補完](10-hotkeys.md#quick-completions)を開始するキーです。コンポーズキーを別の場所にしたい場合は、`kb_options` の `omarchy:shift_caps_compose` を置き換えます。たとえば、以下ではコンポーズキーを Right Alt に移動します：

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt を Super として使う

一部のキーボードでは、Windows キーや Cmd キーを Super として使うのが不便です。以下の変更で Alt と入れ替えることができます：

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### ファンクションキー

ノートPCのキーボード最上段はデフォルトでメディアキー（音量、明るさなど）を送信し、`Fn` を押しながらだと F1-F12 になります。`Fn + Esc` で逆にロックされ、再び押すまで維持されます。

ほとんどのキーボードはそのロックを自ら記憶します。ASUS のノートPCや Apple スタイルのキーボードでは Linux に任されるため、起動のたびにメディアキーから始まります。代わりに F1-F12 から始めるようにするには、`omarchy device keyboard toprow fnkeys` を実行します（戻すには `omarchy device keyboard toprow mediakeys`）。一部のノートPCでは再起動後に有効になります。Apple Silicon Mac は独自の設定を保持します。

## トラックパッドジェスチャー

トラックパッドでスワイプしてデスクトップ内を移動します：

| ジェスチャー | アクション |
| --- | --- |
| 3本指で左 / 右 | 前 / 次のワークスペース（空のものも含む） |
| 3本指で上 | AI コンソールの切り替え |
| 3本指で下 | Omarchy メニューを開く |
| 4本指で左 / 右 | アクティブなウィンドウを前 / 次のワークスペースに移動 |
| 4本指で下 | フルスクリーンの切り替え |

変更するには、Hyprland は同じ指と方向に2つのジェスチャーを受け付けないため、_Setup > Input_ で既存のものを解除してから独自の[トラックパッドジェスチャー](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)を追加します：

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy のジェスチャーをすべてオフにするには、Omarchy のデフォルトが読み込まれる前に、`~/.config/hypr/hyprland.lua` の冒頭付近で `omarchy_default_gestures = false` と設定します。

ハプティックタッチパッドを搭載した Dell XPS ノートPCでは、_Trigger > Hardware > Touchpad Haptics_ でクリックの強さを low、mid、high から設定することもできます。

## 中国語、日本語、韓国語での入力

これらの言語は入力メソッドで入力します。通常のキーボードで音や画をタイプすると、入力メソッドがそれを文字に変換します。Omarchy がそれをセットアップし、すべての言語で同じ切り替えホットキーを使えるようにします。

### セットアップ

インストール時に、インストーラーがキーボードについて尋ねたら Japanese、Korean、Chinese (Simplified, Pinyin)、Taiwan (Zhuyin)、Hong Kong (Cangjie) のいずれかを選択します。Omarchy がキーボードと対応する入力メソッドを自動で設定します。オフラインの初回起動セットアップ中も同様です。

| インストーラーの選択 | 入力メソッド |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc（US キーボードレイアウト付き） |
| Korean | 標準の2セット Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing（標準の Zhuyin 配列） |
| Hong Kong (Cangjie) | Cangjie（Hong Kong の字形付き） |

インストール後、入力メソッドの追加や削除は _Setup > Keyboard > Input Methods_ で行います。_Keyboard Inputs_ と同様、ピッカーは Omarchy メニュー内で開き、現在の選択にチェックが付いています。クリックするか `Enter` を押して選択を切り替えると、各変更はすぐに適用されます。入力メソッドの選択を解除すると、サイクルから外れますがアンインストールはされず、キーボードレイアウトは引き続き利用できます。

入力言語を選択してもデスクトップの言語は変わりません。逆に、_Setup > Region > Language_ で Japanese、Korean、Chinese のいずれかを選ぶと、まだ何もない場合にその入力メソッドが追加されます。

### 入力中の切り替え

入力は Latin モードで開始します。

| キー | 動作 |
| --- | --- |
| `Super + I` | 次の入力メソッドまたはキーボードレイアウトに切り替える |
| `Super + Shift + I` | 逆方向に切り替えるため、3つ設定している場合に2つの隣り合うものの間で移動できる |
| 単独で `Shift` をタップ | Pinyin のような入力メソッドから Latin 文字へ抜け出し、次のタップで戻ります。Sogou、Microsoft Pinyin、macOS と同じ動作です。`Shift` と文字キーの同時押しでは引き続き大文字が入力されます。 |
| 全角/半角 (Japanese keyboards) | 日本語入力の切り替え |
| 変換 / 無変換 (Japanese keyboards) | 日本語入力のオン / オフ |
| 한/영 (Korean) | Hangul のオンとオフの切り替え |
| 한자 (Korean) | Hanja に変換 |

韓国語では、한/영 と 한자 は、専用キーがあるキーボードでも、多くのノートPCのようにそれらとして Right Alt と Right Ctrl を送信するキーボードでも機能します。そのため、そこでは Right Alt と Right Ctrl は単なる修飾キーではなく、音声入力は代わりに `Alt + Space` で切り替えます。

キーボードレイアウトまたは入力メソッドが複数あると、キーボードインジケーターがトップバーの右側に表示されます。クリックすると入力言語を切り替えられます。日本語ではひらがなに あ と表示されます。キーボードレイアウトも複数ある場合は、インジケーターを右クリックしてそちらを切り替えます。

日本語の文字候補から選ぶには、日本語に切り替え、`nihongo` のような単語を入力してから `Space` を2回押します。`Enter` を押すと選択が確定します。

### 知っておくとよいこと

- Hangul、Zhuyin、Cangjie のキーは、Dvorak、Colemak、AZERTY で Latin 文字を入力する場合でも標準の位置に留まります。もしそうならない場合は、古いバージョンの Omarchy で Hangul または Chewing を追加したことが原因です。_Setup > Keyboard > Input Methods_ で一度選択を解除して再選択すると、キーが標準位置に移動します。Omarchy は、すでに使っているエンジンには手を加えません。
- `Ctrl + Space` は Tmux と Herdr 用に引き続き使え、`Shift + CapsLock` はコンポーズキーのままです。
- `Super + I` は、すでに使っている Fcitx の切り替えキーと併用でき、カスタムの切り替えキーも保持されます。ホットキーは _Setup > Keyboard > Keybindings_ で上書きできます。
- Quick、Boshiamy、Array は Cangjie と同じパッケージに含まれており、_Input Methods_ ピッカーに表示されます。
- 入力メソッドとコンポーズキーはどちらも、すべてのセッションですでに動作している [Fcitx5](https://fcitx-im.org/) サービス上で動作します。代替のエンジンレイアウトやキーを使うには、`omarchy pkg add fcitx5-configtool` でその設定ツールをインストールし、ターミナルから起動します。

### ターミナルから

`omarchy setup keyboard` と `omarchy setup input` はメニューと同じピッカーを開きます。言語を直接1つ追加するには、`omarchy setup input mozc`、`hangul`、`pinyin`、`chewing`、または `cangjie5` を使います。
