# 独自のテーマを作る

テーマは `~/.config/omarchy/themes` 内のフォルダーです。その中心は色を定義する1つのファイル `colors.toml` で、Omarchy はこれを、テーマ対応するすべてのアプリ向けの一致した設定に変換します。テーマがそのフォルダーの中にある限り、テーマ選択メニューに含まれます。

作り方は3つあります。

- **agent を使う。** agents panel で _Vibe Studios > Theme_ を選び、app launcher から Theme Studio を開くか、`omarchy studio theme` を実行して、見た目、雰囲気、または場所を説明します。Theme Studio は、agent が作業する間、そのテーマをデスクトップとして描画します。ウィンドウ、メニューとパネル、壁紙のみの間で切り替え、自分で任意の色や壁紙を変更し、気に入ったら _Apply theme_ を押します。ライトとダーク、ウィンドウの角、ギャップと境界線、アニメーション、半透明のターミナル、メニュー、カーソル、ロゴなど、テーマが持ちうるすべてを備えたテーマが欲しい場合は _Full theme_ を選んでください。_Add to this theme_ はテーマに不足しているものを追加するので、シンプルなテーマも後から成長させることができます。
- **手作業で。** 既存のテーマの1つをベースとしてコピーし（`/usr/share/omarchy/themes` を見てください）、好きなだけ微調整します。
- **Aether を使う。** 付属の Aether application を使えば、色で遊んだり背景を検索したりできる素敵な GUI で新しいテーマを作成できます。`Super + Alt + Space` の apps grid から起動します。

### colors.toml がテーマを適用する対象

微調整しなければならない主なファイルは `colors.toml` です。これは、次の対象向けの設定を生成するために使われる色のセットを定義します。

- Omarchy shell 全体（トップバー、メニュー、通知、OSD、ロック画面）と Hyprland
- ターミナル（Foot/Alacritty/Ghostty/Kitty）と btop
- Chrome およびその他の Chromium browsers
- Neovim、Helix、VSCode、Obsidian
- Qt apps、app icons、input method、screen-share picker
- キーボードのバックライト
- 複数の AI tools（Claude、Pi、Hermes、T3 Code、Herdr）

### ライトモード

ライトモードのテーマを作る場合は、`colors.toml` の先頭に `mode = "light"` を設定してください。そうすれば、すべてのアプリ向けにライトモードと自動的に組み合わされます。（テーマのルートに `light.mode` という名前の空ファイルを置く方法でも構いません。）

### 起動画面とログイン画面

起動時にドライブのパスワードを求める画面とログイン画面は、テーマの `background` 上に `accent` 色で Omarchy のロゴを描画し、パスワードフィールドには `foreground` を、パスワードが間違っている場合には `red` を使います。これらのために追加で同梱する必要があるものはありませんが、テーマでは次のこともできます。`splash/unlock.png` がロゴの代わりになり、`splash/shutdown.png` がシャットダウン画面のアイコンの代わりになります。320 x 200 ピクセルまでの小さな画像はピクセルアートとして扱われ、整数倍に拡大されます。より大きな画像はフル解像度で滑らかに描画されます（unlock は最大 1920 x 1200、shutdown は最大 960 x 540）。動かしたい場合は、次のフレームを `unlock-2.png`、`unlock-3.png` のように（または `shutdown-2.png`）横に並べて追加してください。同じサイズで最大16枚まで使えます。unlock の画像はドライブのロック解除中に再生され、shutdown の画像はマシンの電源が切れるまで再生されます。`colors.toml` の横にある `unlock.png` や `preview-unlock.png` は使用されません。Apple Silicon 搭載 Mac では、ドライブのパスワード画面はテーマに関係なく Omarchy のデフォルトの見た目が維持されます。

### 起動音

テーマは、ログイン時に音であなたを迎えることができます。約2秒の `startup.mp3`、`startup.ogg`、または `startup.wav` をテーマのルートに追加してください。2秒半を超えた部分は切り取られます。起動音は、_Appearance > Sounds > Startup_ でオンにするまで無効です。そこでは現在のテーマの音も再生されるので、聞いて確認できます。再び聞きたい場合は、`omarchy theme startup sound play` を実行してください。

### アイコン、カーソル、スクリーンセーバー、フォント

テーマは色を超えて、それぞれ独自のものを持ち込むことができます。それらはあなたのテーマが有効な間表示され、人々が自分で選んでいたものは次のテーマに切り替えると戻ってきます。

- `icons/` は app icons を保持し、[アイコンセット](39-themes.md) のように配置されます。Omarchy がすでに持っているセットを使いたい場合は、代わりに `theme.toml` で名前を指定してください。`[icons]` の下に `name = "Cutout"` と書きます。両方がある場合、あなたのアイコンがそのセットの上に重なります。
- `cursors/` は mouse cursors を保持し、cursor set のように配置されます。
- `screensaver/` はループする `screensaver.mp4`、または GPU が描画する `screensaver.frag` shader を保持します。
- `fonts/` はバー、メニュー、通知用のフォントを保持します。`family` はフォントの名前、`file` はフォルダー内のそのファイルで、1つを選びます。`colors.toml` を持つテーマでは `shell.toml` の `[font]` の下に、`theme.toml` を持つテーマでは `[shell.font]` の下に置きます。`theme.toml` はテーマ全体を保持し、`colors.toml` の代わりになります。ターミナルは人々が選んだフォントを維持します。ただし、`theme.toml` に `[terminal]` の下で `font` が指定されている場合は除きます。

### Omarchy がカバーしないアプリのテーマ適用

上記のリストにないアプリを使っている場合は、template を使って Omarchy に自分でテーマ適用を教えることができます。生成される設定の名前に `.tpl` 拡張子を付けたファイルを `~/.config/omarchy/themed/` に置き、`{{ background }}`、`{{ foreground }}`、`{{ accent }}`、`{{ red }}`、`{{ color0 }}` から `{{ color15 }}`、およびパレットの残りを placeholder として使って設定を書いてください。テーマを切り替えるたびに、そのテーマの色でファイルが再生成されます。

そのフォルダーには、完全にコメントされた `alacritty.toml.tpl.sample` があるので、それをコピーして使うことができます。そこには使用できるすべての変数が一覧されており、`#` なしの色や10進数の RGB を求めるアプリ向けの `_strip` および `_rgb` 修飾子もあります。あなたの template は Omarchy 自身のものより優先されるので、これを使って組み込みアプリへのテーマ適用方法を上書きすることもできます。

### テーマを配布する

テーマを共有するには、GitHub のような公開 git server に置いてください。そうすれば、人々は Omarchy menu（`Super + Space`）の _Appearance > Theme > Install_ を使って、その URL でインストールできます。

リポジトリ名を `omarchy-[themename]-theme` とすると、インストール後、テーマはテーマ選択メニューで `[themename]` とだけ正しく表示されます。その `[themename]` がテーマのディレクトリ名になるので、次のルールがあります。

- 文字、数字、またはアンダースコアで始まらなければなりません。
- 残りの部分には文字、数字、`.`、`_`、`+`、`-` を含めることができます。
- 大文字は自動的に小文字に変換されます。
- スペース、引用符、英語以外の文字など、それ以外のものはインストール時に拒否されます。

したがって、`omarchy-tokyo-night-theme`、`omarchy-flexoki_light-theme`、`omarchy-c++-theme` はすべて問題なくインストールできます。

[omarchy-site リポジトリ](https://github.com/omacom-io/omarchy-site) に pull request を送ることで、あなたのテーマを[追加テーマのページ](https://omarchy.org/themes/) に追加してもらうことができます。

### インストールされたテーマに含めることができるもの

誰かのテーマをインストールしても、変わるべきなのはデスクトップの見た目だけであり、実行されるものが変わってはなりません。そこで Omarchy は2種類のテーマを異なる方法で扱います。

- `~/.config/omarchy/themes` に**自分で書いたテーマ**は、好きなものを何でも含めることができます。あなたのマシンであり、あなたのファイルなので、Omarchy はそのすべてを適用します。
- `omarchy theme install` で**他人のリポジトリからインストールしたテーマ**は、色に関するものはすべて保持しますが、あなたのマシン上でコードを実行することになる、ごく一部のファイルを失います。

インストールされたテーマから削除されるものと、その理由は次のとおりです。

| File | Why it's dropped |
| --- | --- |
| 任意の `.lua` file | テーマの `hyprland.lua` は、ログイン時にコンポジターが実行する Lua です |
| ターミナル設定（`alacritty.toml`、`foot.ini`、`ghostty.conf`、`kitty.conf`） | ターミナル設定は、ターミナルが起動するプログラムを指定します |
| `vscode.json` | インストールする VSCode 拡張機能を指定します |

テーマに `theme.toml` がない限り、それ以外のものはすべて、テーマの作者が書いたとおりに正確に動作します。`btop.theme`、`chromium.theme`、`helix.toml`、`shell.toml`、背景、プレビュー、あらゆるアイコン、カーソル、スクリーンセーバー、フォントはすべて保持されます。削除されたものだけが、あなたのマシン上で `colors.toml` から再生成されます。したがって、テーマを配布する場合は、それらのファイルを中心に構築しないでください。代わりに同じ見た目を `theme.toml` に入れてください。そうすれば、インストールするすべての人にとって動作します。

Omarchy は、テーマ自身の中に git リポジトリがあるかどうかで2種類を見分けます。これは、`omarchy theme install` がクローンしたときに残すものです。

## テーマ全体を1つのファイルで

`theme.toml` はすべてを保持できます。色、ターミナルの半透明の度合い、ウィンドウのレイアウト、ギャップ、角、影、アニメーション、タイトルバーとピクチャーフレーム、バー、メニューとパネル、mouse cursors、About のロゴです。バー、ドック、デスクトップ上のアイコンを配置することもでき、別のテーマに切り替えるとあなたのものが戻ってきます。その場合、その横に置かれるのは画像だけであり、古いファイルは無視されます。テーマのライト版とダーク版を保持することもできます。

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

`omarchy theme mode light` と `omarchy theme mode dark` で切り替えてください。[すべての設定はこちらに一覧があります](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)。
