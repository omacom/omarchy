# テーマ

テーマは、システム全体の色と背景を一度に設定します。Omarchy には美しいテーマが30種類付属しています。Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Choose_ から選択できるほか、`Super + Ctrl + T` でテーマセレクターへ直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザ（Chrome、Chromium、Edge、Brave）、そしてトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面を含む Omarchy シェル全体のスタイルを決めます。Obsidian では、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられます。独自の画像を追加する方法は[背景](40-backgrounds.md)を参照してください。

_Vintage Machines_ は、終盤にある専用のカードです。`Enter` を押して開き、_Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_、_Omac OS X_ から選ぶと、デスクトップ全体が別のコンピューターに変わり、独自のアイコン、ポインター、タイトルバー、バー、スクリーンセーバー、ロック画面が適用されます。`Escape` で戻ります。

最後のカード _More themes_ を開くと、[themes.omarchy.org](https://themes.omarchy.org) にあるコミュニティ製のテーマが表示されます。入力して検索し、`Enter` を押すと、選んだテーマをインストールして切り替えます。_Appearance > Theme > Update_ でそれらの最新バージョンを取得できます。[独自のテーマを作る](43-making-your-own-theme.md)こともできます。

### マウスカーソル

_Appearance > Cursors > Choose_ を開くと、現在の色でセットをプレビューできます。デフォルトの **Kite** は、折りたたまれたポインターと回転するリングを備えています。**Arcade** は、段状の縁とピクセル風の砂時計を Arcade アイコンと組み合わせています。**Monolith** は落ち着いたデザインで、尾のないくさび形、全体を通した直線的な縁と硬い角、そして待機中を示すブロックのリングが特徴です。3つとも、テーマを変更するとその色に追従します。標準のカーソルに戻すには **Adwaita** を選択してください。

パッケージから、または `~/.local/share/icons` に自分でインストールしたカーソルテーマも、独自のプレビュー付きで同じピッカーに表示されます。それらは独自の色を維持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_Appearance > Cursors > Install_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_Appearance > Cursors > Remove_ を使うか、`omarchy cursors remove <name>` を実行します。使用中のセットを削除すると、Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターが表示されたままの場合は、アプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択をその子プロセスに引き継ぐことがあります。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描かれるため、テーマと一緒に変わります。アイコンはアイコンセットに由来し、テーマとは別に _Appearance > Icons > Choose_ から、各セットのプレビューを見て、テーマを選ぶのと同じ方法で選択します：

- _Papercraft_ がデフォルトです。インストールされているすべてのものが、1つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色を取り入れます。
- _Arcade_ は、同じアプリを、昔のゲーム機のような8-bitピクセルアートで描きます。
- _Cutout_ は、紙の縁を持つ大胆な手切りプリントとして描きます。_Bound_ に付属するセットです。
- _Original_ は、すべてのアプリを作り手が付けたアイコンで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_Appearance > Icons > Install_（または `omarchy icons install <git url>`）でインストールでき、_Appearance > Icons > Remove_ から再び削除できます。_Appearance > Icons > Update_ は、インストールしたセットの最新バージョンを取得します。

独自に作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置き、アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャー項目）の `Icon=` 行にちなんで名前を付けます：

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルは、テーマの色で描かれます。色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書いてください。
- セットをピッカーに表示するには `preview.png` を追加します。なければ、Omarchy がアイコンからプレビューを描きます。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトセットが出発点として適しています。デフォルトセットのアイコンを1つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置いてください。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに追従します。テーマを切り替えるたびに、それらはテーマの背景、テキスト、アクセント、赤の色を取り入れ、テーマに独自の画像があれば Omarchy ロゴの代わりにそれを表示するため、ロック解除用のデザインを別途選ぶ必要はありません。テーマには、シャットダウン画面用の画像を持たせることもできます。Apple Silicon Mac では、ドライブのパスワード画面はどのテーマでも Omarchy のデフォルトの見た目を保ちます。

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
