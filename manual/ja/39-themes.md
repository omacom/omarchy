# テーマ

テーマはシステム全体の色と背景を一度に設定します。Omarchy には美しいテーマが28種類付属しています。Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Choose_ から選択できるほか、`Super + Ctrl + T` でテーマセレクターへ直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザ（Chrome、Chromium、Edge、Brave）、そして Omarchy シェル全体にスタイルを適用します。対象はトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面です。Obsidian については、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられます。独自の画像を追加する方法については[背景](40-backgrounds.md)を参照してください。

_Vintage Machines_ は、末尾近くにある専用のカードです。`Enter` を押して開き、_Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_、_Omac OS X_ から選べます。これらを選ぶと、デスクトップ全体が別のコンピューターへと姿を変え、専用のアイコン、ポインター、タイトルバー、バー、スクリーンセーバー、ロック画面が用意されています。`Escape` で戻ります。

最後のカード _More themes_ を開くと、[themes.omarchy.org](https://themes.omarchy.org) にあるコミュニティ製のテーマが表示されます。入力して検索し、`Enter` を押すと、選んだテーマをインストールしてそれに切り替えます。_Appearance > Theme > Update_ で最新バージョンを取得できます。[独自のテーマを作る](43-making-your-own-theme.md)こともできます。

### マウスカーソル

_Appearance > Cursors > Choose_ を開くと、現在の色で各セットをプレビューできます。デフォルトの **Kite** は、折りたたまれたポインターと回転するリングを備えています。**Arcade** は、段状の縁とピクセル風の砂時計を Arcade アイコンと組み合わせます。**Monolith** は落ち着いたデザインです。尾のない楔形、真っすぐな縁と鋭い角を全体に用い、待機中はブロックのリングを表示します。3つとも、テーマを変更すると色がそれに合わせて変わります。標準のカーソルに戻すには **Adwaita** を選んでください。

パッケージから、または `~/.local/share/icons` に入れて自分でインストールしたカーソルテーマも、同じピッカーに専用のプレビューとともに表示されます。それらは独自の色を保持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_Appearance > Cursors > Install_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_Appearance > Cursors > Remove_ を使うか、`omarchy cursors remove <name>` を実行します。使用中のセットを削除すると Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターが表示されたままの場合は、そのアプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak のアプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択をその子プロセスに引き継ぐことがあります。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描かれるため、テーマと一緒に変わります。これらはアイコンセットによるもので、テーマとは別に _Appearance > Icons > Choose_ から、各セットのプレビューを見ながら、テーマを選ぶのと同じ方法で選択します。

- _Papercraft_ がデフォルトです。インストールされているすべてのものが、統一されたスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色を取り入れます。
- _Arcade_ は、同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描きます。
- _Original_ は、すべてのアプリを、その制作者が用意したアイコンで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_Appearance > Icons > Install_（または `omarchy icons install <git url>`）でインストールでき、_Appearance > Icons > Remove_ で再び削除できます。_Appearance > Icons > Update_ は、インストール済みのセットの最新バージョンを取得します。

独自のセットを作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置きます。アプリごとに1ファイルとし、アプリの `.desktop` ファイル（ランチャーのエントリ）の `Icon=` 行に合わせた名前を付けます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルは、テーマの色で描かれます。色を指定する場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書きます。
- `preview.png` を追加すると、ピッカーに自分のセットが表示されます。ない場合は、Omarchy がアイコンからプレビューを描きます。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトのセットは、出発点として最適です。デフォルトセットのアイコンを1つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置きます。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに従います。テーマを切り替えるたびに、それらはテーマの背景、文字、アクセント、赤の各色を取り入れ、テーマに独自の画像があれば Omarchy ロゴの代わりにそれを表示します。そのため、ロック解除用のデザインを別に選ぶ必要はありません。テーマにはシャットダウン画面用の画像を持たせることもできます。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保ちます。

![3つのテーマにおけるドライブのパスワード画面。各テーマの色で表示された Omarchy ロゴとパスワードフィールド](images/themes-login.webp)

### テーマ一覧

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
