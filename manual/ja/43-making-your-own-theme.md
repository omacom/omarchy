# 自分だけのテーマを作る

テーマは `~/.config/omarchy/themes` にあるフォルダーです。その中心は色をまとめた1つのファイル `colors.toml` で、Omarchy はこれを、テーマ対応するすべてのアプリに合った設定に変換します。そのフォルダーの中にテーマが入ってさえいれば、テーマ選択メニューに表示されます。

作り方は3つあります：

- **エージェントと一緒に。** agents パネルの _Vibe Studios > Theme_ を選び、app launcher から Theme Studio を開くか、`omarchy studio theme` を実行して、見た目や雰囲気、場所を説明してください。Theme Studio は、エージェントが作業する間、テーマをデスクトップとして描画します。デスクトップをクリックするとメニューとパネルが見え、もう一度クリックすると壁紙だけが見えます。色や壁紙は自分で変更できます。気に入ったら _Apply theme_ を押してください。_A full theme_ にチェックを入れると、テーマが持てるすべてを備えたテーマが得られます：light と dark、ウィンドウの角、gaps と borders、animations、透けたターミナル、メニュー、カーソル、ロゴです。_In this theme_ はテーマが持っているものを示し、足りないものを追加するので、シンプルなテーマも後から育てられます。
- **手作業で。** 既存のテーマの1つをベースとしてコピーし（`/usr/share/omarchy/themes` を見てください）、後は好きなだけ微調整してください。
- **Aether で。** 同梱の Aether アプリケーションでは、色で遊び、背景を検索できる素敵な GUI を使って新しいテーマを作れます。`Super + Alt + Space` の apps grid から起動してください。

### `colors.toml` がテーマを適用する対象

主に微調整するファイルは `colors.toml` です。これは、以下の設定を生成するために使われる色のセットを定義します：

- Omarchy シェル全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome とその他の Chromium ブラウザー
- Neovim、Helix、VSCode、Obsidian
- Qt アプリ、アプリのアイコン、入力メソッド、画面共有ピッカー
- キーボードのバックライト
- いくつかの AI ツール（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` と設定してください。そうすれば、すべてのアプリで自動的にライトモードと組み合わされます。（テーマのルートに `light.mode` という空のファイルを置く方法でも構いません。）

### 起動画面とログイン画面

ドライブのパスワードを起動時に尋ねる画面とログイン画面は、テーマの `background` 上に `accent` 色で Omarchy ロゴを描き、パスワードフィールドは `foreground`、間違ったパスワードは `red` で描きます。これらのために追加で用意するものはありませんが、テーマでは次のこともできます：`splash/unlock.png` がロゴの代わりになり、`splash/shutdown.png` がシャットダウン画面のアイコンの代わりになります。320×200ピクセルまでの小さい画像はピクセルアートとして扱われ、整数倍に拡大されます。それより大きい画像はフル解像度で滑らかにレンダリングされます（unlock は最大1920×1200、shutdown は最大960×540）。`colors.toml` の隣にある `unlock.png` や `preview-unlock.png` は使われません。Apple Silicon Mac では、ドライブのパスワード画面はテーマに関係なく Omarchy のデフォルトの見た目のままです。

### スタートアップサウンド

テーマはログイン時に音で迎えることができます。約2秒の `startup.mp3`、`startup.ogg`、または `startup.wav` をテーマのルートに追加してください。2.5秒を超えた部分は切り捨てられます。スタートアップサウンドは、_Appearance > Sounds > Startup_ でオンにするまで無効です。そこでは現在のテーマの音も再生されるので、聞いて確認できます。もう一度聞きたい場合は、`omarchy theme startup sound play` を実行してください。

### アイコン、カーソル、スクリーンセーバー、フォント

テーマは色を超えて、それぞれ独自のものを持ち込むこともできます。自分のテーマが有効な間はそれらが表示され、次のテーマに切り替えると、ユーザーが自分で選んでいたものに戻ります：

- `icons/` にはアプリのアイコンが入り、[アイコンセット](39-themes.md) のように配置します。
- `cursors/` にはマウスカーソルが入り、カーソルセットのように配置します。
- `screensaver/` にはループする `screensaver.mp4`、またはグラフィックスカードが描画する `screensaver.frag` シェーダーが入ります。
- `fonts/` にはバー、メニュー、通知用のフォントが入ります。`family`（フォント名）と `file`（そのフォルダー内のファイル）で1つを選びます：`colors.toml` があるテーマでは `shell.toml` の `[font]` の下に置き、`theme.toml` があるテーマでは `[shell.font]` の下に置きます。`theme.toml` はテーマ全体を保持し、`colors.toml` の代わりになります。ターミナルはユーザーが選んだフォントを使い続けますが、`theme.toml` の `[terminal]` の下に `font` がある場合はその限りではありません。

### Omarchy がカバーしないアプリのテーマ適用

上記リストにないアプリを使っている場合、テンプレートを使って Omarchy にそのアプリのテーマ適用方法を自分で教えることができます。生成される設定ファイルの名前に `.tpl` 拡張子を付けたファイルを `~/.config/omarchy/themed/` に置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}`、そしてパレットの残りをプレースホルダーとして使って設定を書いてください。テーマを切り替えるたびに、そのテーマの色でファイルが再生成されます。

そのフォルダーには、コピー元にできる、すべてコメント付きの `alacritty.toml.tpl.sample` があります。使えるすべての変数が列挙されているほか、`#` なしの色や10進数 RGB が必要なアプリ向けの `_strip` と `_rgb` 修飾子も記載されています。自分のテンプレートは Omarchy 自身のものより優先されるため、組み込みアプリのテーマ適用方法を上書きするためにも使えます。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git サーバーに置いてください。そうすれば、Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Install_ でその URL を使ってインストールできます。

リポジトリ名を `omarchy-[themename]-theme` と付けると、インストール後にテーマ選択メニューでは `[themename]` とだけ正しく表示されます。その `[themename]` がテーマのディレクトリ名になるので、次のルールがあります：

- 文字、数字、アンダースコアのいずれかで始まらなければなりません。
- 残りには文字、数字、`.`、`_`、`+`、`-` を含めることができます。
- 大文字は自動で小文字に変換されます。
- スペース、引用符、英語以外の文字など、それ以外はインストール時に拒否されます。

したがって、`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできます。

[追加テーマのページ](https://omarchy.org/themes/) に自分のテーマを載せてもらうには、[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) にプルリクエストを送ってください。

### インストールされたテーマに含められるもの

他人のテーマをインストールしても変わるのはデスクトップの見た目だけで、実行されるものが変わってはいけません。そこで Omarchy は2種類のテーマを異なる扱いにしています：

- **`~/.config/omarchy/themes` に自分で書くテーマ** には好きなものを何でも含められます。自分のマシンと自分のファイルなので、Omarchy はすべてを適用します。
- **`omarchy theme install` で他人のリポジトリからインストールしたテーマ** は色に関するすべてを保持しますが、マシン上でコードを実行する少数のファイルを失います。

インストールされたテーマから削除されるものとその理由：

| File | Why it's dropped |
| --- | --- |
| あらゆる `.lua` ファイル | テーマの `hyprland.lua` はログイン時にコンポジターが実行する Lua です |
| ターミナルの設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | ターミナルの設定はターミナルが起動するプログラムを指定します |
| `vscode.json` | インストールする VSCode 拡張機能を指定します |

テーマに `theme.toml` がない限り、その他のすべてはテーマの作者が書いた通りに動作します：`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビュー、アイコン、カーソル、スクリーンセーバー、フォントはすべて保持されます。削除されたものだけが、自分のマシン上で `colors.toml` から再生成されます。ですから、テーマを配布するなら、それらのファイルを中心に構築しないでください。同じ見た目を代わりに `theme.toml` に入れておけば、インストールする全員に届きます。

Omarchy は、テーマの中に独自の git リポジトリがあるかどうかで2種類を区別します。これは `omarchy theme install` がクローンした際に残すものです。

## テーマ全体を1つのファイルに

`theme.toml` はすべてを保持できます：色、ターミナルの透明度、ウィンドウのレイアウト、gaps、角、影、animations、タイトルバーとピクチャーフレーム、バー、メニューとパネル、マウスカーソル、About のロゴです。バー、ドック、デスクトップ上のアイコンも配置でき、別のテーマに切り替えると自分の配置に戻ります。その場合、隣に置くのは画像だけになり、古いファイルは無視されます。テーマの light バージョンと dark バージョンの両方を保持することもできます：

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

`omarchy theme mode light` と `omarchy theme mode dark` で切り替えます。[すべての設定はこちらに列挙されています](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
