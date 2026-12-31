# キーボード、マウス、トラックパッド

キーボードレイアウトと入力言語は、Omarchy メニュー（`Super + Space`）の_セットアップ > キーボード_から選択します。キーリピート速度、ポインターの感度、ナチュラルスクロール、トラックパッドジェスチャーのような細かい設定はすべて、_セットアップ > ハードウェア > 入力_で設定し、これを開くと入力設定がエディターで開きます。そこで設定した内容はすべて、Omarchy のデフォルトを置き換えます。

## キーボードレイアウト

English や French など、自分が入力に使うレイアウトは_セットアップ > キーボード > レイアウト_から選択します。選択肢は、インストーラーで提示されたものと同じです。複数ある場合は、`Super + I` を押して順に切り替え、`Super + Shift + I` を押して逆方向に切り替えるか、トップバーの右側に表示されるキーボードインジケーターを使います。

## キーボード、マウス、トラックパッドの調整

Hyprland では、すべての入力を細かく設定できます。キーボードリピートを超高速にしたり、トラックパッドでナチュラルスクロールを使ったりできます。_セットアップ > ハードウェア > 入力_に書く内容の例を次に示します。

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

CapsLock は通常の Caps Lock として動作し、`Shift + CapsLock` がコンポーズキー、つまり[クイック絵文字](10-hotkeys.md#quick-emojis)や[その他の補完](10-hotkeys.md#quick-completions)を開始するキーになります。コンポーズキーを別の場所に置きたい場合は、`kb_options` の `omarchy:shift_caps_compose` を置き換えます。たとえば、次はコンポーズキーを Right Alt に移動します。

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt を Super として使う

一部のキーボードでは、Windows キーや Cmd キーを Super として使うのが不便です。次の変更で Alt と入れ替えられます。

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### ファンクションキー

ノートパソコンのキーボードの最上段は、デフォルトではメディアキー（音量、明るさなど）を送信し、`Fn` を押しながら使うと F1-F12 になります。`Fn + Esc` を押すとその逆にロックされ、もう一度押すまでその状態が続きます。

ほとんどのキーボードは、そのロックを自分で記憶します。ASUS のノートパソコンや Apple スタイルのキーボードはそれを Linux に任せるため、起動のたびにメディアキーから始まります。代わりに F1-F12 から始めるようにするには、`omarchy device keyboard toprow fnkeys` を実行します（戻すには `omarchy device keyboard toprow mediakeys` を実行します）。一部のノートパソコンでは、再起動後に有効になります。Apple Silicon Mac は独自の設定を保持します。

## トラックパッドジェスチャー

トラックパッドでスワイプしてデスクトップ内を移動します。

| ジェスチャー | アクション |
| --- | --- |
| 3本指で左 / 右 | 前 / 次のワークスペース（空のワークスペースを含む） |
| 3本指で上 | AI コンソールの切り替え |
| 3本指で下 | Omarchy メニューを開く |
| 4本指で左 / 右 | アクティブなウィンドウを前 / 次のワークスペースに移動 |
| 4本指で下 | 全画面表示の切り替え |

1つを変更するには、自分の[タッチパッドジェスチャー](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)を追加する前に、_セットアップ > ハードウェア > 入力_でそれを解除します。Hyprland は同じ指の本数と方向に2つのジェスチャーを受け付けないためです。

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy のジェスチャーをすべてオフにするには、Omarchy のデフォルトが読み込まれる前に、`~/.config/hypr/hyprland.lua` の先頭付近で `omarchy_default_gestures = false` を設定します。

触覚トラックパッドを搭載した Dell XPS ノートパソコンでは、_トリガー > ハードウェア > Touchpad Haptics_でクリックの強さを低、中、高に設定することもできます。

## 中国語、日本語、韓国語での入力

これらの言語はインプットメソッドを通して入力します。通常のキーボードで音や画を入力すると、インプットメソッドがそれを文字に変換します。Omarchy はインプットメソッドをセットアップし、すべての言語に同じ切り替えホットキーを用意します。

### セットアップ

インストール時に、インストーラーがキーボードについて尋ねたら、Japanese、Korean、Chinese (Simplified, Pinyin)、Taiwan (Zhuyin)、または Hong Kong (Cangjie) を選択します。Omarchy は、オフラインの初回起動セットアップ中も含め、キーボードと対応するインプットメソッドを自動で設定します。

| インストーラーの選択 | インプットメソッド |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | US キーボードレイアウトで使う Mozc |
| Korean | 標準の2ボル式ハングル |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing（標準の Zhuyin 配置） |
| Hong Kong (Cangjie) | Cangjie（香港の字形付き） |

インストール後は、_セットアップ > キーボード > インプットメソッド_でインプットメソッドを追加または削除します。_レイアウト_と同様に、このピッカーは Omarchy メニュー内で開き、現在の選択にチェックが付いています。クリックするか `Enter` を押して選択を切り替えると、各変更はすぐに適用されます。インプットメソッドの選択を解除すると、アンインストールすることなく循環から外れ、キーボードレイアウトは引き続き利用できます。

入力言語を選択しても、デスクトップの言語は変わりません。逆に、_セットアップ > 地域 > 言語_で Japanese、Korean、または Chinese を選択すると、まだ何もない場合にそのインプットメソッドが追加されます。

### 入力中の切り替え

入力は Latin モードで始まります。

| キー | 動作 |
| --- | --- |
| `Super + I` | 次のインプットメソッドまたはキーボードレイアウトに循環する |
| `Super + Shift + I` | 逆方向に循環する。そのため、3つ設定している場合でも隣り合う2つの間を移動できる |
| `Shift` を単独でタップ | Pinyin のようなインプットメソッドから Latin 文字へ抜け、次のタップで再び戻る。Sogou、Microsoft Pinyin、macOS と同じ方式。`Shift` と文字を同時に押すと、引き続き大文字が入力される。 |
| 全角/半角 (Japanese keyboards) | 日本語入力を切り替える |
| 変換 / 無変換 (Japanese keyboards) | 日本語入力をオン / オフにする |
| 한/영 (Korean) | ハングルのオンとオフを切り替える |
| 한자 (Korean) | Hanja に変換する |

韓国語では、キーボードに専用キーがある場合でも、多くのノートパソコンのようにそれらの代わりに Right Alt と Right Ctrl を送信する場合でも、한/영 と 한자 が動作します。そのため、Right Alt と Right Ctrl はそこでは単なる修飾キーではなく、代わりに音声入力は `Alt + Space` で切り替えます。

キーボードインジケーターは、キーボードレイアウトまたはインプットメソッドが複数になると、トップバーの右側に表示されます。クリックすると入力言語を切り替えられます。Japanese では、ひらがなに あ と表示されます。複数のキーボードレイアウトもある場合は、インジケーターを右クリックするとそれらを順に切り替えます。

日本語の文字候補から選ぶには、日本語に切り替え、`nihongo` のような単語を入力してから、`Space` を2回押します。`Enter` を押すと選択が確定します。

### 知っておくと便利なこと

- Hangul、Zhuyin、Cangjie のキーは、Dvorak、Colemak、AZERTY で Latin 文字を入力する場合でも、標準の位置に留まります。古いバージョンの Omarchy で Hangul または Chewing を追加したために自分のキーがそうなっていない場合は、_セットアップ > キーボード > インプットメソッド_でいったん選択を解除して再選択し、キーをそこに移動します。Omarchy は、すでに自分が入力に使っているエンジンには手を触れません。
- `Ctrl + Space` は Tmux と Herdr のために引き続き利用でき、`Shift + CapsLock` は引き続きコンポーズキーです。
- `Super + I` は、すでに使っているどの Fcitx 切り替えキーとも併用でき、カスタムの切り替えキーは保持されます。ホットキーは_セットアップ > キーボード > キーバインド_で上書きできます。
- Quick、Boshiamy、Array は Cangjie と同じパッケージに含まれ、_インプットメソッド_ピッカーに表示されます。
- インプットメソッドとコンポーズキーはどちらも、すべてのセッションですでに実行されている [Fcitx5](https://fcitx-im.org/) サービス上で動作します。別のエンジンレイアウトやキーを使うには、`omarchy pkg add fcitx5-configtool` でその設定ツールをインストールし、ターミナルから起動します。

### ターミナルから

`omarchy setup keyboard` と `omarchy setup input` は、メニューと同じピッカーを開きます。1つの言語を直接追加するには、`omarchy setup input mozc`、`hangul`、`pinyin`、`chewing`、または `cangjie5` を使います。
