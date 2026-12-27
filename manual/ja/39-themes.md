# テーマ

テーマはシステム全体の色と背景を一度に設定します。Omarchy には美しいテーマが23種類付属しています。Omarchy メニュー（`Super + Space`）の _外観 > テーマ > 選択_ から切り替えられるほか、`Super + Ctrl + T` でテーマ選択画面に直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザ（Chrome、Chromium、Edge または Brave）、そしてトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面を含む Omarchy シェル全体のスタイルを決定します。Obsidian の場合は、アプリ内の _外観 > テーマ_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられます。独自の背景を追加する方法については[背景](40-backgrounds.md)を参照してください。

さらに多くのテーマは[追加テーマのページ](https://omarchy.org/themes/)で見つけられるほか、[独自のテーマを作る](43-making-your-own-theme.md)こともできます。

### マウスカーソル

_外観 > カーソル > 選択_ を開くと、現在の色で各セットをプレビューできます。デフォルトの **Kite** は、折り込まれたポインターと回転するリングが特徴です。**Arcade** は、段状のエッジとピクセル風の砂時計を Arcade アイコンと組み合わせています。**Monolith** は落ち着いたデザインで、尾のないくさび形、全体を通して直線的なエッジとシャープな角を持ち、待機中はブロックのリングを表示します。3つとも、テーマを変更すると色が連動します。標準のカーソルに戻すには **Adwaita** を選択してください。

パッケージから、または `~/.local/share/icons` に自分でインストールしたカーソルテーマも、独自のプレビューとともに同じピッカーに表示されます。それらは独自の色を保持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_外観 > カーソル > インストール_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_外観 > カーソル > 削除_ または `omarchy cursors remove <name>` を使います。使用中のセットを削除すると、Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターが表示されたままの場合は、アプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択を子プロセスに引き継ぐことがあります。

### アプリアイコン

アプリランチャーやドックのアイコンはテーマの色で描かれるため、テーマと一緒に変わります。アイコンはアイコンセットから提供され、テーマとは別に _外観 > アイコン > 選択_ から、各セットのプレビューを見ながら、テーマを選ぶのと同じ方法で選択できます。

- _Papercraft_ はデフォルトです。インストールされているすべてのものが、1つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色を取り入れます。
- _Arcade_ は同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描きます。
- _Original_ はすべてのアプリを、その製作者が用意したアイコンで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_外観 > アイコン > インストール_（または `omarchy icons install <git url>`）でインストールでき、_外観 > アイコン > 削除_ から再び削除できます。_外観 > アイコン > 更新_ は、インストール済みのセットの最新版を取得します。

独自のセットを作るには、`~/.config/omarchy/icons/<name>/` にアイコンを配置します。アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャーエントリ）の `Icon=` 行に合わせて名前を付けます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルは、テーマの色で描かれます。色を指定する場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、または `{{ icon_orange }}` と書きます。
- `preview.png` を追加すると、ピッカーに自分のセットを表示できます。これがない場合、Omarchy はあなたのアイコンからプレビューを描きます。

デフォルトのセットである `/usr/share/omarchy/icons/papercraft/` は、出発点として最適です。デフォルトセットのアイコンを1つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に配置します。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに連動します。テーマを切り替えるたびに、その背景、テキスト、アクセント、赤の色が反映されるため、ロック解除用のデザインを別途選ぶ必要はありません。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保持します。

![3つのテーマにおけるドライブのパスワード画面。それぞれ、そのテーマの色で Omarchy ロゴとパスワードフィールドが表示されている](images/themes-login.webp)

### テーマ

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
