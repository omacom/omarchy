# 独自テーマを作る

テーマとは、`~/.config/omarchy/themes` の中にあるフォルダのことだ。その中心は色を定義する1つのファイル `colors.toml` で、Omarchy はこれを、テーマを適用するすべてのアプリに合った設定へと変換する。そのフォルダの中にテーマが入ってさえいれば、テーマ選択メニューに表示される。

作り方は3つある:

- **エージェントを使う。** エージェントパネルで _Vibe Studios > テーマ_ を選ぶか、アプリランチャーから Theme Studio を開くか、`omarchy studio theme` を実行して、見た目、雰囲気、場所などを説明する。エージェントが作業している間、Theme Studio はそのテーマをデスクトップとして描き出す。デスクトップをクリックするとウィンドウのない状態で壁紙を確認でき、色や壁紙は自分で変更することもできる。気に入ったら _テーマを適用_ を押す。
- **手作業で作る。** 既存のテーマの1つをベースとしてコピーし（`/usr/share/omarchy/themes` を見よ）、あとは思う存分調整する。
- **Aether を使う。** 付属の Aether アプリケーションを使えば、色をいじったり背景を探したりできる素敵な GUI で新しいテーマを作成できる。`Super + Alt + Space` でアプリグリッドから起動する。

### `colors.toml` がテーマを適用する対象

調整しなければならない主なファイルは `colors.toml` だ。これは、次の対象の設定を生成するために使われる色のセットを定義する:

- Omarchy シェル全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome およびその他の Chromium ブラウザ
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリアイコン、入力メソッド、画面共有ピッカー
- キーボードのバックライト
- いくつかの AI ツール（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` を設定する。すると、すべてのアプリで自動的にライトモードと組み合わされる。（テーマのルートに `light.mode` という空のファイルを置いてもよい。）

### 起動画面とログイン画面

起動時にドライブのパスワードを求める画面とログイン画面は、テーマの `background` の上に `accent` 色で Omarchy のロゴを描き、パスワード欄は `foreground` で、パスワードが間違っている場合は `red` で表示する。これらのために追加で用意するものは何もなく、テーマの `unlock.png` や `preview-unlock.png` は使われない。Apple Silicon 搭載 Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を維持する。

### 起動音

テーマはログイン時にサウンドで出迎えることができる。約2秒の `startup.mp3`、`startup.ogg`、または `startup.wav` をテーマのルートに追加する。2.5秒を超えた部分は切り捨てられる。起動音は _外観 > サウンド > 起動音_ でオンにするまでオフのままで、そこでは現在のテーマのサウンドも再生して確認できる。もう一度聞くには、`omarchy theme startup sound play` を実行する。

### Omarchy がカバーしないアプリにテーマを適用する

上のリストにないアプリを使っている場合は、テンプレートを使って Omarchy にそのアプリへのテーマ適用方法を自分で教えることができる。`~/.config/omarchy/themed/` に、生成する設定ファイルの名前に `.tpl` 拡張子を付けたファイルを置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}` まで、そしてパレットの残りをプレースホルダとして使って設定を書く。テーマを切り替えるたびに、そのテーマの色でファイルが再生成される。

そのフォルダにはコメントがすべて付いた `alacritty.toml.tpl.sample` があるので、それをコピーの元にできる。使用できるすべての変数が記載されており、`#` なしの色や10進数の RGB として色を求めるアプリ向けの `_strip` 修飾子と `_rgb` 修飾子についても説明されている。自分のテンプレートは Omarchy 自身のものより優先されるため、組み込みアプリへのテーマ適用方法を上書きするためにもこれを使える。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーに置く。そうすれば、Omarchy メニュー（`Super + Space`）の _外観 > テーマ > インストール_ から、その URL を使って人々がインストールできるようになる。

リポジトリ名を `omarchy-[themename]-theme` とすると、インストール後、テーマ選択メニューには `[themename]` だけが正しく表示される。その `[themename]` がテーマのディレクトリ名になるため、次のルールがある:

- 文字、数字、アンダースコアのいずれかで始まらなければならない。
- 残りの部分には、文字、数字、`.`, `_`, `+`, `-` を含めることができる。
- 大文字は自動で小文字に変換される。
- スペース、引用符、英語以外の文字など、それ以外はインストール時に拒否される。

したがって、`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできる。

[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) へ pull request を送れば、自分のテーマを[追加テーマのページ](https://omarchy.org/themes/)に追加してもらえる。

### インストールされたテーマに含めることができるもの

誰かのテーマをインストールしても変わるべきなのはデスクトップの見た目だけで、実行されるものが変わってはならない。そこで Omarchy は2種類のテーマを異なる方法で扱う:

- `~/.config/omarchy/themes` に置いた**自分で書いたテーマ**は、好きなものを何でも含めることができる。自分のマシンであり、自分のファイルであり、Omarchy はそのすべてを適用する。
- `omarchy theme install` で**他人のリポジトリからインストールしたテーマ**は、色に関するものはすべて保持するが、自分のマシンでコードを実行することになる一握りのファイルを失う。

インストールされたテーマから削除されるものとその理由:

| ファイル | 削除される理由 |
| --- | --- |
| 任意の `.lua` ファイル | テーマの `hyprland.lua` は、ログイン時にコンポジタが実行する Lua だ |
| ターミナル設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | ターミナル設定は、ターミナルが起動するプログラムを指定する |
| `vscode.json` | インストールする VSCode 拡張機能を指定する |

テーマに `theme.toml` がない限り、その他のものはすべてテーマ作者が書いたとおりに動作する: `btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビューはすべて保持される。削除されたものだけが、自分のマシンで `colors.toml` から再生成される。だからテーマを配布する場合は、それらのファイルを中心にテーマを構築してはならない。代わりに同じ見た目を `theme.toml` に入れれば、インストールするすべての人にも機能する。

Omarchy は、テーマの中にそのテーマ自身の git リポジトリがあるかどうかで2種類を見分ける。これは `omarchy theme install` が clone した際に残すものだ。

## テーマ全体を1つのファイルで

`theme.toml` 1つにすべてを収めることができる: 色、ターミナルの透明度、ウィンドウのレイアウト、隙間、角、影とアニメーション、バー、メニューとパネル、マウスカーソル、そして About のロゴだ。あとは画像だけをその横に置けばよく、古いファイルは無視される。テーマのライト版とダーク版の両方を収めることもできる:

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
