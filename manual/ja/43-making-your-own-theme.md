# 独自のテーマを作る

テーマは `~/.config/omarchy/themes` の中にあるフォルダだ。その中心は色をまとめた1つのファイル、`colors.toml` で、Omarchy はこれを、テーマ対象のあらゆるアプリに合う設定へ変換する。テーマがそのフォルダの中にある限り、テーマ選択メニューに含まれる。

作り方は3つある:

- **エージェントを使う。** エージェントパネルで _Vibe Studios > Theme_ を選ぶか、アプリランチャーから Theme Studio を開くか、`omarchy studio theme` を実行して、見た目や雰囲気、場所を説明する。Theme Studio は、エージェントが作業する間、テーマをデスクトップとして描画する。デスクトップをクリックするとメニューとパネルが見え、もう一度クリックすると壁紙だけが見える。色や壁紙は自分で変更でき、気に入ったら _Apply theme_ を押す。_A full theme_ にチェックを入れると、テーマが持ちうるすべてを備えたものが得られる: ライトとダーク、ウィンドウの角、ギャップと枠線、アニメーション、半透明のターミナル、メニュー、カーソル、ロゴだ。_In this theme_ はテーマが何を持っているかを示し、足りないものを追加するので、シンプルなものも後から育てられる。
- **手作業で作る。** 既存のテーマの1つをベースとしてコピーし（`/usr/share/omarchy/themes` を見よ）、思う存分調整する。
- **Aether を使う。** 同梱の Aether アプリケーションでは、色で遊び、背景を検索できる素敵な GUI を使って新しいテーマを作成できる。`Super + Alt + Space` のアプリグリッドから起動する。

### colors.toml がテーマするもの

調整する主なファイルは `colors.toml` だ。これが、以下向けの設定を生成するために使われる色のセットを定義する:

- Omarchy シェル全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome とその他の Chromium ブラウザ
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリアイコン、入力メソッド、画面共有ピッカー
- キーボードのバックライト
- いくつかの AI ツール（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作るなら、`colors.toml` の先頭に `mode = "light"` を設定する。そうすれば、すべてのアプリで自動的にライトモードと組み合わされる。（テーマのルートに `light.mode` という空ファイルを置く方法でもよい。）

### 起動画面とログイン画面

起動時にドライブのパスワードを尋ねる画面とログイン画面は、テーマの `background` の上に `accent` 色で Omarchy のロゴを描画し、パスワードフィールドには `foreground` を、パスワードが間違っている場合には `red` を使う。これらのために追加で同梱するものはないが、テーマは次を含むことができる: `splash/unlock.png` がロゴの代わりになり、`splash/shutdown.png` がシャットダウン画面のアイコンの代わりになる。320 x 200 ピクセルまでの小さな画像はピクセルアートとして扱われ、整数倍に拡大される。より大きな画像はフル解像度で滑らかに描画される（ロック解除用は最大 1920 x 1200、シャットダウン用は最大 960 x 540）。動かしたい場合は、次のフレームを `unlock-2.png`、`unlock-3.png` のように（または `shutdown-2.png` のように）横に同じサイズで最大16枚まで追加する: ロック解除の画像はドライブのロックが解除される間再生され、シャットダウンの画像はマシンの電源が切れるまで再生される。`colors.toml` の横にある `unlock.png` や `preview-unlock.png` は使われない。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目のままになる。

### 起動音

テーマは、ログイン時に音で迎えることができる。約2秒の `startup.mp3`、`startup.ogg`、または `startup.wav` をテーマのルートに追加する。2.5秒を超えた部分は切り捨てられる。起動音は、_Appearance > Sounds > Startup_ でオンにするまでオフのままだ。そこでは現在のテーマの音も再生されるので、聞いて確認できる。もう一度聞きたい場合は、`omarchy theme startup sound play` を実行する。

### アイコン、カーソル、スクリーンセーバー、フォント

テーマは色を超えて、それぞれ独自のものを持ち込むことができる。それらはテーマが有効な間表示され、人々が自分で選んでいたものは次のテーマで戻ってくる:

- `icons/` にはアプリアイコンが入り、[アイコンセット](39-themes.md) のように配置される。Omarchy がすでに持っているセットを使いたい場合は、代わりに `theme.toml` で名前を指定する: `[icons]` の下に `name = "Cutout"` と書く。両方ある場合、あなたのアイコンがそのセットの上に重なる。
- `cursors/` にはマウスカーソルが入り、カーソルセットのように配置される。
- `screensaver/` には、ループする `screensaver.mp4`、またはグラフィックスカードが描画する `screensaver.frag` シェーダーが入る。
- `fonts/` には、バー、メニュー、通知用のフォントが入る。`family`（フォントの名前）と `file`（フォルダ内のそのファイル）で1つを選ぶ: `colors.toml` のあるテーマでは `shell.toml` の `[font]` の下に、`theme.toml` のあるテーマでは `[shell.font]` の下に書く。`theme.toml` はテーマ全体を保持し、`colors.toml` の代わりになる。ターミナルは、人々が選んだフォントを保持する。ただし、`theme.toml` の `[terminal]` の下に `font` がある場合は別だ。

### Omarchy がカバーしないアプリのテーマ

上記のリストにないアプリを使っている場合、テンプレートを使って Omarchy に自分でテーマする方法を教えることができる。生成される設定の名前の後に `.tpl` 拡張子を付けたファイルを `~/.config/omarchy/themed/` に置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}`、およびパレットの残りをプレースホルダーとして使って設定を書く。テーマを切り替えるたびに、そのテーマの色でファイルが再生成される。

そのフォルダには、コピー元として使える、すべてにコメントが付いた `alacritty.toml.tpl.sample` がある。そこには使えるすべての変数に加え、`#` なしの色を望むアプリ向けの `_strip` 修飾子と、10進数の RGB としての `_rgb` 修飾子が一覧になっている。あなたのテンプレートは Omarchy 自身のものより優先されるので、これを使って組み込みアプリのテーマ方法を上書きすることもできる。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーに置く。そうすれば、人々は Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Install_ でその URL を使ってインストールできる。

リポジトリ名を `omarchy-[themename]-theme` とすると、テーマはインストール後、テーマ選択メニューにちょうど `[themename]` と正しく表示される。その `[themename]` がテーマのディレクトリ名になるので、ルールがある:

- 文字、数字、アンダースコアのいずれかで始まらなければならない。
- 残りには文字、数字、`.`、`_`、`+`、`-` を含めることができる。
- 大文字は自動的に小文字に変換される。
- スペース、引用符、英語以外の文字など、それ以外はインストール時に拒否される。

したがって、`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできる。

[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) へプルリクエストを送ることで、あなたのテーマを [追加テーマのページ](https://omarchy.org/themes/) に追加してもらうことができる。

### インストールされたテーマが含むことができるもの

誰かのテーマをインストールしても、変わるべきなのはデスクトップの見た目だけで、実行されるものが変わっては決してならない。そこで Omarchy は2種類のテーマを異なる扱いにする:

- `~/.config/omarchy/themes` に**自分で書いたテーマ**は、好きなものを何でも含めることができる。あなたのマシンであり、あなたのファイルであり、Omarchy はそのすべてを適用する。
- `omarchy theme install` で**他人のリポジトリからインストールしたテーマ**は、色に関するすべてを保持し、マシン上でコードを実行することになる一握りのファイルを失う。

インストールされたテーマから削除されるものとその理由:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

テーマに `theme.toml` がない限り、それ以外のすべてはテーマ作者が書いたとおりにそのまま機能する: `btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビュー、あらゆるアイコン、カーソル、スクリーンセーバー、フォントはすべて保持される。削除されたものだけが、あなたのマシン上で `colors.toml` から再生成される。だから、テーマを配布するなら、それらのファイルを中心に構築してはならない。代わりに同じ見た目を `theme.toml` に入れれば、インストールするすべての人で機能する。

Omarchy は、テーマの中に独自の git リポジトリがあるかどうかで2種類を見分ける。これは `omarchy theme install` がクローンしたときに残すものだ。

## テーマ全体を1つのファイルで

`theme.toml` はすべてを保持できる: 色、ターミナルの透明度、ウィンドウのレイアウト、ギャップ、角、影、アニメーション、タイトルバーとピクチャーフレーム、バー、メニューとパネル、マウスカーソル、About のロゴだ。バー、ドック、デスクトップ上のアイコンを配置することもでき、別のテーマに切り替えるとあなたのものが戻ってくる。その場合、横に置かれるのは画像だけで、古いファイルは無視される。テーマのライトバージョンとダークバージョンを保持することもできる:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

`omarchy theme mode light` と `omarchy theme mode dark` で切り替える。[すべての設定はここに一覧がある](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
