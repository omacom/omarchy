# 自分だけのテーマを作る

テーマは `~/.config/omarchy/themes` の中にあるフォルダーだ。その中心は色をまとめた1つのファイル、`colors.toml` で、Omarchy はこれをもとに、テーマ対応のすべてのアプリに合う設定を生成する。テーマがそのフォルダーの中にある限り、テーマ選択メニューに表示される。

作り方は3つある:

- **エージェントで作る。** エージェントパネルで _Vibe Studios > Theme_ を選ぶか、アプリランチャーから Theme Studio を開くか、`omarchy studio theme` を実行して、見た目、雰囲気、場所などを伝える。Theme Studio は、エージェントが作業する間、テーマをデスクトップとして描画する。デスクトップをクリックするとメニューとパネルが見え、もう一度クリックすると壁紙だけが見える。色や壁紙は自分で変更することもでき、気に入ったら _Apply theme_ を押す。_A full theme_ にチェックを入れると、テーマに含められるすべてを備えたものになる: ライトとダーク、ウィンドウの角、隙間と枠線、アニメーション、半透明のターミナル、メニュー、カーソル、ロゴだ。_In this theme_ はテーマに何が含まれているかを表示し、足りないものを追加するので、シンプルなテーマも後から育てられる。
- **手作業で作る。** 既存のテーマの1つをベースとしてコピーし（`/usr/share/omarchy/themes` を見よ）、存分に調整する。
- **Aether で作る。** 付属の Aether アプリケーションを使えば、色で遊んだり背景を探したりできる素敵な GUI で新しいテーマを作成できる。`Super + Alt + Space` のアプリグリッドから起動する。

### colors.toml がテーマを適用する対象

調整しなければならない主なファイルは `colors.toml` だ。これが定義する色セットを使って、以下に対する設定が生成される:

- Omarchy シェル全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome とその他の Chromium ブラウザ
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリアイコン、入力メソッド、画面共有ピッカー
- キーボードのバックライト
- いくつかの AI ツール（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` を設定する。そうすれば、すべてのアプリで自動的にライトモードと組み合わされる。（テーマのルートに `light.mode` という空のファイルを置く方法でもよい。）

### 起動画面とログイン画面

起動時にドライブのパスワードを求める画面とログイン画面は、テーマの `background` の上に `accent` 色で Omarchy のロゴを描き、パスワード欄には `foreground` を、パスワードが間違っている場合は `red` を使う。これらのために追加で用意するものは何もないが、テーマで変更することもできる: `splash/unlock.png` がロゴの代わりになり、`splash/shutdown.png` がシャットダウン画面のアイコンの代わりになる。最大で幅320、高さ200ピクセル、16色のピクセルアートとして描くこと。それより大きいものはそのサイズに縮小される。`colors.toml` の隣にある `unlock.png` や `preview-unlock.png` は使われない。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目のままになる。

### 起動音

テーマは、ログイン時に音で挨拶することもできる。2秒程度の `startup.mp3`、`startup.ogg`、`startup.wav` のいずれかをテーマのルートに追加する。2秒半を超えた部分は切り捨てられる。起動音は、_Appearance > Sounds > Startup_ でオンにするまで無効だ。そこでは現在のテーマの音も再生されるので、どんな音か確認できる。もう一度聞きたい場合は `omarchy theme startup sound play` を実行する。

### アイコン、カーソル、スクリーンセーバー、フォント

テーマは色を超えて、それぞれ独自のものを持ち込むこともできる。それらはテーマが有効な間だけ表示され、人々が自分で選んでいたものは次のテーマに切り替えると戻ってくる:

- `icons/` にはアプリアイコンが入り、[アイコンセット](39-themes.md) のように配置する。
- `cursors/` にはマウスカーソルが入り、カーソルセットのように配置する。
- `screensaver/` にはループ再生する `screensaver.mp4`、またはグラフィックカードに描画させる `screensaver.frag` シェーダーが入る。
- `fonts/` にはバー、メニュー、通知用のフォントが入る。`family` はフォントの名前、`file` はフォルダー内のそのファイルで、この2つで1つを選ぶ: `colors.toml` のあるテーマでは `shell.toml` の `[font]` の下に、`theme.toml` のあるテーマでは `[shell.font]` の下に置く。`theme.toml` はテーマ全体を保持し、`colors.toml` の代わりになる。ターミナルは人々が選んだフォントのままになるが、`theme.toml` の `[terminal]` の下に `font` がある場合は別だ。

### Omarchy が対応していないアプリにテーマを適用する

上の一覧にないアプリを使っている場合は、テンプレートを使って Omarchy に自分でテーマ適用を教えられる。生成される設定の名前に `.tpl` 拡張子を付けたファイルを `~/.config/omarchy/themed/` に置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}` まで、そしてパレットの残りをプレースホルダーとして使って設定を書く。テーマを切り替えるたびに、そのテーマの色でファイルが再生成される。

そのフォルダーには、コピー元にできる、すべてにコメントが付いた `alacritty.toml.tpl.sample` がある。使用できるすべての変数に加え、`#` なしの色や10進数の RGB を求めるアプリ向けの `_strip` 修飾子と `_rgb` 修飾子の一覧も載っている。自分のテンプレートは Omarchy 自身のものより優先されるので、組み込みアプリへのテーマ適用方法を上書きするためにも使える。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーに置く。そうすれば、人々は Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Install_ から、その URL を使ってインストールできる。

リポジトリ名を `omarchy-[themename]-theme` とすると、インストール後にテーマ選択メニューで正しく `[themename]` だけとして表示される。その `[themename]` がテーマのディレクトリ名になるので、ルールがある:

- 先頭は英字、数字、アンダースコアのいずれかでなければならない。
- 残りには英字、数字、`.`、`_`、`+`、`-` を含められる。
- 大文字は自動的に小文字に変換される。
- スペース、引用符、英語以外の文字など、それ以外はインストール時に拒否される。

だから `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はどれも問題なくインストールできる。

テーマを[追加テーマのページ](https://omarchy.org/themes/)に追加してもらうには、[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site)へのプルリクエストを送る。

### インストールしたテーマに含められるもの

誰かのテーマをインストールしても、変わるべきなのはデスクトップの見た目だけで、実行されるものが変わってはならない。だから Omarchy は2種類のテーマを異なる扱いにする:

- **自分で書いたテーマ**は `~/.config/omarchy/themes` にあり、何を含めてもよい。あなたのマシンで、あなたのファイルだ。Omarchy はそのすべてを適用する。
- **他人のリポジトリからインストールしたテーマ**は、`omarchy theme install` でインストールされ、色に関するものはすべて保持するが、マシン上でコードを実行する少数のファイルは失う。

インストールしたテーマから削除されるものと、その理由:

| ファイル | 削除される理由 |
| --- | --- |
| 任意の `.lua` ファイル | テーマの `hyprland.lua` は、ログイン時にコンポジタが実行する Lua だ |
| ターミナル設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | ターミナル設定は、ターミナルが起動するプログラムを指定する |
| `vscode.json` | インストールする VSCode 拡張機能を指定する |

テーマに `theme.toml` がない限り、それ以外はテーマ作者が書いたとおりにそのまま機能する: `btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビュー、アイコン、カーソル、スクリーンセーバー、フォントはすべて保持される。削除されたものだけが、あなたのマシン上で `colors.toml` から再生成される。だからテーマを配布するなら、それらのファイルを中心に作ってはいけない。代わりに同じ見た目を `theme.toml` に入れれば、インストールするすべての人で機能する。

Omarchy は、テーマの中に独自の git リポジトリがあるかどうかで2種類を見分ける。それが、`omarchy theme install` がクローンしたときに残すものだ。

## テーマ全体を1つのファイルで

`theme.toml` はすべてを保持できる: 色、ターミナルの透明度、ウィンドウのレイアウト、隙間、角、影、アニメーション、タイトルバーとピクチャーフレーム、バー、メニューとパネル、マウスカーソル、About のロゴだ。バー、ドック、デスクトップ上のアイコンを配置することもでき、別のテーマに切り替えるとあなたのものに戻る。その場合、隣に置くのは画像だけで、古いファイルは無視される。テーマのライト版とダーク版の両方を保持することもできる:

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

`omarchy theme mode light` と `omarchy theme mode dark` で切り替える。[すべての設定の一覧はこちら](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
