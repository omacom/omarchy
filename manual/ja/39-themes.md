# テーマ

テーマはシステム全体の色と背景を一度に設定します。Omarchy には美しいテーマが28種類用意されています。Omarchy メニュー（`Super + Space`）の _外観 > テーマ > 選択_ から切り替えることも、`Super + Ctrl + T` でテーマセレクターへ直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザ（Chrome、Chromium、Edge、Brave）、そして Omarchy シェル全体、すなわちトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面の見た目を整えます。Obsidian については、アプリ内の _外観 > テーマ_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられます。独自の画像を追加する方法については[背景](40-backgrounds.md)を参照してください。

_Vintage Machines_ は終盤にある専用のカードです。`Enter` を押して開き、_Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_、_Omac OS X_ から選ぶと、デスクトップ全体が別のコンピューターに変わり、専用のアイコン、ポインター、タイトルバー、バー、スクリーンセーバーが適用されます。`Escape` で戻ります。

最後のカード _More themes_ を開くと、[themes.omarchy.org](https://themes.omarchy.org) にあるコミュニティ製のテーマが表示されます。入力して検索し、`Enter` を押すと、選んだテーマをインストールして切り替えます。_外観 > テーマ > 更新_ で最新バージョンを取得できます。[独自のテーマを作成](43-making-your-own-theme.md)することもできます。

### マウスカーソル

_外観 > カーソル > 選択_ を開くと、現在の配色で各セットをプレビューできます。デフォルトの **Kite** は、折りたたまれたポインターと回転するリングを備えています。**Arcade** は、段状の縁とピクセル風の砂時計を Arcade アイコンと組み合わせています。**Monolith** は落ち着いたもので、尾のないくさび形、全体を通した直線的な縁と硬い角、そして待機中を示すブロックのリングが特徴です。3つとも、テーマを変更するとその配色に追従します。標準のカーソルに戻すには **Adwaita** を選んでください。

自分でインストールしたカーソルテーマは、パッケージからでも `~/.local/share/icons` への配置でも、同じピッカーに専用のプレビューとともに表示されます。それらは独自の配色を維持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_外観 > カーソル > インストール_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_外観 > カーソル > 削除_ を使うか、`omarchy cursors remove <name>` を実行します。使用中のセットを削除すると、Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターがまだ表示されている場合は、そのアプリを終了してランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択をその子プロセスに引き継ぐことがあります。

### アプリアイコン

アプリランチャーやドックのアイコンはテーマの配色で描画されるため、テーマと一緒に変わります。これらはアイコンセットによるもので、テーマとは別に _外観 > アイコン > 選択_ から、テーマを選ぶのと同じように各セットのプレビューを見て選べます。

- _Papercraft_ がデフォルトです。インストールされているすべてのものが1つのスタイルで描画されます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形状を保ちながらテーマの配色になります。
- _Arcade_ は、同じアプリを昔のゲーム機のような8ビットピクセルアートで描画します。
- _Original_ は、すべてのアプリを制作者が用意したアイコンのままで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_外観 > アイコン > インストール_（または `omarchy icons install <git url>`）でインストールでき、_外観 > アイコン > 削除_ で再び削除できます。_外観 > アイコン > 更新_ は、インストール済みセットの最新バージョンを取得します。

独自のものを作るには、アイコンを `~/.config/omarchy/icons/<name>/` に配置します。アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャーエントリ）の `Icon=` 行の名前に合わせます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルは、テーマの配色で描画されます。色を指定する場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書きます。
- ピッカーでセットを表示するには `preview.png` を追加します。これがない場合、Omarchy はあなたのアイコンからプレビューを描画します。

デフォルトセットである `/usr/share/omarchy/icons/papercraft/` は、出発点として最適です。デフォルトセットのアイコンを1つ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に配置します。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに追従します。テーマを切り替えるたびに、それらはその背景、テキスト、アクセント、赤色を反映し、テーマに独自の画像があれば Omarchy ロゴの代わりにその画像を使います。そのため、ロック解除専用のデザインを別に選ぶ必要はありません。テーマにはシャットダウン画面用の画像も含めることができます。Apple Silicon 搭載 Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を維持します。

![3つのテーマにおけるドライブパスワード画面。各画面では Omarchy ロゴとパスワード入力欄がそのテーマの配色になっています](images/themes-login.webp)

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
