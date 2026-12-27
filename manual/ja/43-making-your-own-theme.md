# 独自のテーマを作る

テーマは `~/.config/omarchy/themes` の中にあるフォルダーです。その中心となるのは色を定義した1つのファイル `colors.toml` で、Omarchy はこれを、テーマを適用するすべてのアプリに合った設定へと変換します。テーマがそのフォルダーの中にあれば、テーマ選択メニューに表示されます。

作り方は3通りあります。

- **エージェントを使う。** エージェントパネルで _Vibe Studios > Theme_ を選び、アプリランチャーから Theme Studio を開くか、`omarchy studio theme` を実行して、見た目や雰囲気、場所を説明してください。エージェントが作業している間、Theme Studio はそのテーマをデスクトップとして描画します。デスクトップをクリックするとウィンドウなしで壁紙を確認でき、色や壁紙は自分で変更することもできます。気に入ったら _Apply theme_ を押してください。
- **手作業で作る。** 既存のテーマのどれかをベースとしてコピーし（`/usr/share/omarchy/themes` を見てください）、思う存分調整してください。
- **Aether を使う。** 付属の Aether アプリケーションでは、色で遊んだり背景を探したりできる素敵な GUI を使って新しいテーマを作成できます。`Super + Alt + Space` でアプリグリッドから起動してください。

### colors.toml がテーマを適用する対象

主に調整するファイルは `colors.toml` です。そこでは、以下の設定を生成するために使われる色のセットを定義します。

- Omarchy シェル全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome およびその他の Chromium ブラウザー
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリのアイコン、入力方法、画面共有ピッカー
- キーボードのバックライト
- 複数の AI ツール（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` を設定してください。そうすれば、すべてのアプリで自動的にライトモードと組み合わされます。（テーマのルートに `light.mode` という空のファイルを置く方法でも構いません。）

### 起動画面とログイン画面

起動時にドライブのパスワードを尋ねる画面とログイン画面では、テーマの `background` 上に `accent` の色で Omarchy のロゴを描画し、パスワード欄には `foreground`、パスワードが間違っている場合には `red` を使います。これらのために追加で用意するものは何もありませんし、テーマの `unlock.png` や `preview-unlock.png` は使用されません。Apple Silicon 搭載 Mac では、テーマにかかわらず、ドライブのパスワード画面は Omarchy のデフォルトの見た目のままです。

### Omarchy が対応していないアプリにテーマを適用する

上記のリストにないアプリを使っている場合は、テンプレートを使って、そのアプリにもテーマを適用するよう Omarchy に教えることができます。`~/.config/omarchy/themed/` に、生成する設定ファイルの名前に `.tpl` 拡張子を付けたファイルを置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}` まで、そしてパレットの残りをプレースホルダーとして使って設定を書いてください。テーマを切り替えるたびに、そのテーマの色でファイルが再生成されます。

そのフォルダーには、コピー元となる、すべてにコメントが付いた `alacritty.toml.tpl.sample` があります。そこには使用できるすべての変数が一覧で載っており、色から `#` を取り除きたいアプリ向けの `_strip` 修飾子や、10進数の RGB として色が欲しいアプリ向けの `_rgb` 修飾子も記載されています。自分のテンプレートは Omarchy 自身のテンプレートより優先されるため、これを使って組み込みアプリへのテーマの適用方法を上書きすることもできます。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーにテーマを置いてください。そうすれば、他の人はその URL を使って、Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Install_ からインストールできます。

リポジトリ名を `omarchy-[themename]-theme` と付けると、インストール後にテーマ選択メニューで `[themename]` とだけ正しく表示されます。その `[themename]` がテーマのディレクトリ名になるため、次の規則があります。

- 文字、数字、またはアンダースコアで始まらなければなりません。
- 残りの部分には文字、数字、`.`、`_`、`+`、`-` を含めることができます。
- 大文字は自動的に小文字化されます。
- スペース、引用符、英語以外の文字など、それ以外のものはインストール時に拒否されます。

そのため、`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできます。

[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) にプルリクエストを送ることで、自分のテーマを[追加テーマのページ](https://omarchy.org/themes/)に追加してもらえます。

### インストールされたテーマに含められるもの

誰かのテーマをインストールしても、変わるべきなのはデスクトップの見た目だけで、実行されるものが変わっては決してなりません。そのため Omarchy は2種類のテーマを異なる扱いにしています。

- `~/.config/omarchy/themes` に**自分で書いたテーマ**には、好きなものを何でも含めることができます。あなたのマシンであり、あなたのファイルなのですから、Omarchy はそのすべてを適用します。
- `omarchy theme install` を使って**他の人のリポジトリからインストールしたテーマ**は、色に関するものはすべて保持されますが、あなたのマシンでコードを実行することになる数少ないファイルは失われます。

インストールされたテーマから削除されるものと、その理由:

| ファイル | 削除される理由 |
| --- | --- |
| `.lua` ファイル全般 | テーマの `hyprland.lua` は、ログイン時にコンポジターが実行する Lua です |
| ターミナル設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | ターミナル設定は、ターミナルが起動するプログラムを指定します |
| `vscode.json` | インストールする VSCode 拡張機能を指定します |

テーマに `theme.toml` がない限り、その他のものはすべて、テーマの作者が書いたとおりにそのまま機能します。`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビューはすべて保持されます。削除されたものだけが、あなたのマシン上で `colors.toml` から再生成されます。したがって、テーマを配布する場合は、それらのファイルを中心にテーマを構築しないでください。代わりに、同じ見た目を `theme.toml` に入れてください。そうすれば、インストールしたすべての人に対して機能します。

Omarchy は、テーマの中にそのテーマ自体の git リポジトリがあるかどうかで2種類を見分けます。それは `omarchy theme install` がクローンしたときに残すものです。

## テーマ全体を1つのファイルに

`theme.toml` にはすべてを含めることができます。色、ターミナルの透明度、ウィンドウのレイアウト、隙間、角、影とアニメーション、バー、メニューとパネル、マウスカーソル、そして About のロゴです。そうすれば、その横には画像だけが並び、古いファイルは無視されます。テーマのライト版とダーク版の両方を含めることもできます。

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

`omarchy theme mode light` と `omarchy theme mode dark` で切り替えます。[すべての設定はこちらに一覧で載っています](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
