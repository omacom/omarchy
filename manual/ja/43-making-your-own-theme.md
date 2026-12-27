# 自分だけのテーマを作る

テーマとは `~/.config/omarchy/themes` 内のフォルダだ。その心臓部は1つの色ファイル `colors.toml` で、Omarchy はこれをテーマ対象のすべてのアプリに合う設定へ変換する。テーマがそのフォルダの中にある限り、テーマ選択メニューに含まれる。

作り方は3つある:

- **エージェントで作る。** エージェントパネルで _Vibe Studios > Theme_ を選ぶか、アプリランチャーから Theme Studio を開くか、`omarchy studio theme` を実行して、見た目や雰囲気、場所を説明する。エージェントが作業する間、Theme Studio はテーマをデスクトップとして描く。デスクトップをクリックするとメニューとパネルが見え、もう一度クリックすると壁紙だけが見える。色や壁紙は自分でどれでも変更でき、気に入ったら _Apply theme_ を押す。_A full theme_ にチェックを入れると、テーマが持てるすべてを備えたテーマが得られる: ライトとダーク、ウィンドウの角、隙間と枠線、アニメーション、半透明のターミナル、メニュー、カーソル、ロゴだ。_In this theme_ はテーマが持っているものを表示し、不足しているものを追加するので、シンプルなテーマも後で成長させられる。
- **手作業で作る。** 既存のテーマの1つをベースとしてコピーし（`/usr/share/omarchy/themes` を見よ）、存分に調整する。
- **Aether で作る。** 同梱の Aether アプリケーションを使えば、色で遊んだり背景を検索したりできる素敵な GUI で新しいテーマを作成できる。`Super + Alt + Space` のアプリグリッドから起動する。

### colors.toml がテーマを適用する先

調整しなければならない主なファイルは `colors.toml` だ。これは以下の設定を生成するために使われる色のセットを定義する:

- Omarchy シェル全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome とその他の Chromium ブラウザ
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリのアイコン、入力方式、画面共有ピッカー
- キーボードのバックライト
- いくつかの AI ツール（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` を設定する。そうすれば、すべてのアプリで自動的にライトモードと組み合わされる。（テーマのルートに `light.mode` という名前の空ファイルを置く方法でもよい。）

### 起動画面とログイン画面

起動時にドライブのパスワードを求める画面とログイン画面は、テーマの `background` の上にテーマの `accent` 色で Omarchy のロゴを描き、パスワードフィールドには `foreground` を使い、パスワードが間違っている場合は `red` を使う。これらのために追加で同梱するものは何もなく、テーマの `unlock.png` や `preview-unlock.png` は使われない。Apple Silicon 搭載 Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目のままになる。

### 起動サウンド

テーマはログイン時にサウンドで出迎えることができる。テーマのルートに約2秒の `startup.mp3`、`startup.ogg`、または `startup.wav` を追加する。2秒半を超えた部分は切り捨てられる。起動サウンドは _Appearance > Sounds > Startup_ でオンにするまで無効で、そこでは現在のテーマのサウンドも再生して聞くことができる。もう一度聞くには `omarchy theme startup sound play` を実行する。

### Omarchy がカバーしないアプリへのテーマ適用

上記のリストにないアプリを使う場合は、テンプレートで Omarchy にテーマの適用方法を自分で教えることができる。`~/.config/omarchy/themed/` に、生成する設定の名前プラス `.tpl` 拡張子という名前のファイルを置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}`、そしてパレットの残りをプレースホルダーとして使って設定を書く。テーマを切り替えるたびに、そのテーマの色でファイルが再生成される。

そのフォルダには、コピー元にできる、すべてにコメントが付いた `alacritty.toml.tpl.sample` がある。そこには使えるすべての変数が一覧になっており、さらに `#` なしの色や10進数の RGB としての色を必要とするアプリのための `_strip` 修飾子と `_rgb` 修飾子も記載されている。自分のテンプレートは Omarchy 自身のテンプレートより優先されるので、これを使って組み込みアプリへのテーマ適用方法を上書きすることもできる。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーに置く。そうすれば、人はその URL を使って Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Install_ でインストールできる。

リポジトリに `omarchy-[themename]-theme` と名前を付けると、インストール後にテーマ選択メニューでテーマが正しく `[themename]` とだけ表示される。その `[themename]` がテーマのディレクトリ名になるので、ルールがある:

- 文字、数字、アンダースコアのいずれかで始まらなければならない。
- 残りには文字、数字、`.`、`_`、`+`、`-` を含めることができる。
- 大文字は自動的に小文字に変換される。
- スペース、引用符、英語以外の文字など、それ以外はインストール時に拒否される。

だから `omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできる。

[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) にプルリクエストを送ることで、自分のテーマを[追加テーマのページ](https://omarchy.org/themes/) に追加してもらうことができる。

### インストールしたテーマに含められるもの

誰かのテーマをインストールしても変わるのはデスクトップの見た目だけで、実行されるものが変わってはならない。だから Omarchy は2種類のテーマを異なる扱いをする:

- **`~/.config/omarchy/themes` に自分で書くテーマ** には好きなものを何でも含めることができる。自分のマシンであり自分のファイルであり、Omarchy はそのすべてを適用する。
- **`omarchy theme install` で誰か別の人のリポジトリからインストールしたテーマ** は色に関するものをすべて保持し、マシン上でコードを実行する少数のファイルを失う。

インストールしたテーマから削除されるものとその理由:

| ファイル | 削除される理由 |
| --- | --- |
| `.lua` ファイルすべて | テーマの `hyprland.lua` は、ログイン時にコンポジタが実行する Lua だ |
| ターミナル設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | ターミナル設定は、ターミナルが起動するプログラムを指定する |
| `vscode.json` | インストールする VSCode 拡張機能を指定する |

テーマに `theme.toml` がない限り、それ以外はすべてテーマの作者が書いたとおりに正確に動作する: `btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビューはすべて保持される。削除されたものだけが、自分のマシン上で `colors.toml` から再生成される。だからテーマを配布するなら、それらのファイルを中心に構築してはならない。代わりに同じ見た目を `theme.toml` に入れれば、インストールするすべての人で動作する。

Omarchy は、テーマの中にそれ自身の git リポジトリがあるかどうかで2種類を見分ける。これは `omarchy theme install` がクローンしたときに残すものだ。

## テーマ全体を1ファイルに

`theme.toml` にはすべてを収めることができる: 色、ターミナルの半透明の度合い、ウィンドウのレイアウト、隙間、角、影とアニメーション、バー、メニューとパネル、マウスカーソル、About のロゴだ。その場合、隣に置かれるのは画像だけで、古いファイルは無視される。テーマのライト版とダーク版を収めることもできる:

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
