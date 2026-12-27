# 自分のテーマを作る

テーマは `~/.config/omarchy/themes` の中のフォルダだ。その中心は色をまとめた 1 つのファイル `colors.toml` で、Omarchy はこれを、テーマ対応するすべてのアプリに合う設定へ変換する。そのフォルダの中にテーマがあれば、テーマ選択メニューに含まれる。

作り方は 3 つある:

- **エージェントと一緒に。** エージェントパネルで _Vibe Studios > Theme_ を選び、アプリランチャーから Theme Studio を開くか、`omarchy studio theme` を実行して、見た目や雰囲気、場所を説明する。エージェントが作業している間、Theme Studio はそのテーマをデスクトップとして描く。デスクトップをクリックするとメニューとパネルが見え、もう一度クリックすると壁紙だけが見える。色や壁紙は自分で変更でき、気に入ったら _Apply theme_ を押す。テーマが持ちうるすべてを備えたものが欲しければ _A full theme_ にチェックを入れる: ライトとダーク、ウィンドウの角、ギャップと境界線、アニメーション、半透明のターミナル、メニュー、カーソル、ロゴだ。_In this theme_ はテーマが持っているものを示し、欠けているものを追加するので、シンプルなものも後から育てられる。
- **手作業で。** 既存のテーマの 1 つをベースとしてコピーし (`/usr/share/omarchy/themes` を見よ)、好きなだけ微調整する。
- **Aether で。** 付属の Aether アプリケーションを使えば、色で遊んだり背景を検索したりできる素敵な GUI で新しいテーマを作成できる。`Super + Alt + Space` でアプリグリッドから起動する。

### colors.toml がテーマを適用する対象

微調整しなければならない主なファイルは `colors.toml` だ。これは、以下向けの設定を生成するために使われる色のセットを定義する:

- Omarchy シェル全体 (トップバー、メニュー、通知、OSD、ロック画面) と Hyprland
- ターミナル (Foot/Alacritty/Ghostty/Kitty) と btop
- Chrome とその他の Chromium ブラウザ
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリアイコン、入力メソッド、画面共有ピッカー
- キーボードのバックライト
- いくつかの AI ツール (Claude、Pi、Hermes、T3 Code、Herdr)

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` を設定する。そうすれば、すべてのアプリで自動的にライトモードと組み合わされる。(テーマのルートに `light.mode` という空のファイルを置く方法でもよい。)

### 起動画面とログイン画面

起動時にドライブのパスワードを求める画面とログイン画面は、テーマの `background` の上に `accent` 色で Omarchy ロゴを描き、パスワードフィールドには `foreground` を、パスワードが間違っている場合には `red` を使う。これらのために追加で同梱するものはないが、テーマには含められるものがある: `splash/unlock.png` がロゴの代わりになり、`splash/shutdown.png` がシャットダウン画面のアイコンの代わりになる。最大で 320×200 ピクセル、16 色のピクセルアートとして描くこと。それより大きいものはそのサイズに縮小される。`colors.toml` の隣にある `unlock.png` や `preview-unlock.png` は使われない。Apple Silicon 搭載 Mac では、ドライブのパスワード画面はテーマが何であれ Omarchy のデフォルトの見た目を保つ。

### 起動音

テーマは、ログイン時に音で挨拶することもできる。2 秒程度の `startup.mp3`、`startup.ogg`、または `startup.wav` をテーマのルートに追加する。2 秒半を超えた部分は切り捨てられる。起動音は、_Appearance > Sounds > Startup_ でオンにするまで無効だ。そこでは現在のテーマの音も再生されるので、聞いて確認できる。もう一度聞くには、`omarchy theme startup sound play` を実行する。

### アイコン、カーソル、スクリーンセーバー、フォント

テーマは色を超えて、それぞれについて独自のものを持ち込むこともできる。それらはテーマが有効な間表示され、ユーザーが自分で選んでいたものは次のテーマで戻ってくる:

- `icons/` にはアプリアイコンが入り、[アイコンセット](39-themes.md) のように配置する。
- `cursors/` にはマウスカーソルが入り、カーソルセットのように配置する。
- `screensaver/` には、ループ再生される `screensaver.mp4`、またはグラフィックカードが描画する `screensaver.frag` シェーダーが入る。
- `fonts/` には、バー、メニュー、通知用のフォントが入る。フォントは、`family` つまりフォント名と、`file` つまりフォルダ内のそのファイルで指定する: `colors.toml` のあるテーマでは `shell.toml` の `[font]` の下に、`theme.toml` のあるテーマでは `[shell.font]` の下に書く。`theme.toml` はテーマ全体を保持し、`colors.toml` の代わりになる。ターミナルはユーザーが選んだフォントを保持する。

### Omarchy がカバーしないアプリのテーマ適用

上記のリストにないアプリを使っている場合は、テンプレートを使って、自分で Omarchy にそのアプリへのテーマ適用を教えることができる。`~/.config/omarchy/themed/` に、生成する設定ファイルの名前に `.tpl` 拡張子を付けたファイルを置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}` まで、そしてパレットの残りをプレースホルダーとして使って設定を書く。テーマを切り替えるたびに、そのファイルはそのテーマの色で再生成される。

そのフォルダには、コピー元にできる、すべてにコメントが付いた `alacritty.toml.tpl.sample` がある。そこには使えるすべての変数が一覧になっており、色を `#` なしで欲しいアプリ向け、または 10 進数 RGB として欲しいアプリ向けの `_strip` 修飾子と `_rgb` 修飾子も載っている。自分のテンプレートは Omarchy 自身のものより優先されるので、これを使って組み込みアプリへのテーマ適用方法を上書きすることもできる。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーに置く。そうすれば、ユーザーは Omarchy メニュー (`Super + Space`) の _Appearance > Theme > Install_ でその URL を使ってインストールできる。

リポジトリ名を `omarchy-[themename]-theme` とすると、インストール後、テーマ選択メニューでテーマは単に `[themename]` として正しく表示される。その `[themename]` がテーマのディレクトリ名になるので、それにはルールがある:

- 文字、数字、またはアンダースコアで始まらなければならない。
- 残りには文字、数字、`.`, `_`, `+`, `-` を含めることができる。
- 大文字は自動的に小文字に変換される。
- スペース、引用符、英語以外の文字など、それ以外のものはインストール時に拒否される。

したがって、`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできる。

[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) にプルリクエストを送ることで、自分のテーマを [追加テーマのページ](https://omarchy.org/themes/) に追加してもらうこともできる。

### インストールしたテーマに含めることができるもの

他人のテーマをインストールしても変わるべきなのはデスクトップの見た目だけで、実行されるものが変わっては決していけない。そこで Omarchy は 2 種類のテーマを異なる扱いにする:

- `~/.config/omarchy/themes` に **自分で書いたテーマ** は、好きなものを何でも含めることができる。あなたのマシンであり、あなたのファイルであり、Omarchy はそのすべてを適用する。
- `omarchy theme install` で **他人のリポジトリからインストールしたテーマ** は、色に関するものはすべて保持し、あなたのマシンでコードを実行することになる少数のファイルを失う。

インストールしたテーマから削除されるものと、その理由:

| ファイル | 削除される理由 |
| --- | --- |
| 任意の `.lua` ファイル | テーマの `hyprland.lua` は、ログイン時にコンポジタが実行する Lua だ |
| ターミナル設定 (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | ターミナル設定は、ターミナルが起動するプログラムを指定する |
| `vscode.json` | VSCode にインストールする拡張機能を指定する |

テーマに `theme.toml` がない限り、それ以外のものはすべてテーマ作者が書いたとおりに動作する: `btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビュー、そしてアイコン、カーソル、スクリーンセーバー、フォントはすべて保持される。削除されたものだけが、あなたのマシンで `colors.toml` から再生成される。だから、テーマを配布するなら、それらのファイルを中心に組み立ててはいけない。代わりに同じ見た目を `theme.toml` に入れれば、インストールする全員にそれらが機能する。

Omarchy は、テーマの中にそのテーマ自身の git リポジトリがあるかどうかで 2 種類を見分ける。これは `omarchy theme install` がクローンしたときに残すものだ。

## テーマ全体を 1 つのファイルで

`theme.toml` はすべてを保持できる: 色、ターミナルの半透明の度合い、ウィンドウのレイアウト、ギャップ、角、影、アニメーション、バー、メニューとパネル、マウスカーソル、そして About のロゴだ。そうなれば隣に置くのは画像だけになり、古いファイルは無視される。テーマのライト版とダーク版の両方を保持することもできる:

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
