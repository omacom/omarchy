# テーマ

テーマは、システム全体の色と背景を一度に設定する。Omarchy には二十三の美しいテーマが付属している。Omarchy メニュー（`Super + Space`）の _Appearance > Theme_ から切り替えられるほか、`Super + Ctrl + T` でテーマセレクターに直接移動することもできる。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザ（Chrome、Chromium、Edge、Brave）、そしてトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面を含む Omarchy シェル全体のスタイルを決める。Obsidian については、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択しなければならない。

テーマには背景画像のセットが用意されており、`Super + Ctrl + W` でその中から選べる。独自のものを追加する方法については[背景](40-backgrounds.md)を参照のこと。

[追加テーマのページ](https://omarchy.org/themes/)でさらに多くのテーマを見つけたり、[独自のテーマを作成](43-making-your-own-theme.md)したりすることもできる。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描画されるため、テーマと一緒に変わる。これらはアイコンセットから来ており、テーマとは別に _Appearance > Icons_ から、各セットのプレビューを見ながら、テーマを選ぶのと同じ方法で選ぶ：

- _Papercraft_ がデフォルトだ：インストールされているすべてのものが、1つのスタイルで描かれる。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ち、テーマの色を取り入れる。
- _Arcade_ は同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描く。
- _Original_ はすべてのアプリを、その製作者が用意したアイコンで表示する。

#### アイコンセットのインストールと作成

誰かが作ったアイコンセットは _Install > Style > Icons_（または `omarchy icons install <git url>`）でインストールでき、_Remove > Icons_ から再び削除できる。_Update > Extra Icons_ は、インストールしたセットの最新バージョンを取得する。

独自のものを作るには、アイコンを `~/.config/omarchy/icons/<name>/` に入れ、アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャーエントリー）の `Icon=` 行にちなんで名前を付ける：

- `.svg` で終わるファイルは、そのまま表示される。
- `.svg.tpl` で終わるファイルは、テーマの色で描画される：色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` または `{{ icon_orange }}` と書く。
- セットをピッカーに表示するには `preview.png` を追加する。それがない場合、Omarchy はアイコンからプレビューを描画する。

デフォルトのセットである `/usr/share/omarchy/icons/papercraft/` は、始めるのに良い場所だ。デフォルトセットの1つのアイコンを変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置く。

### 起動とログイン

コンピュータの起動時にドライブのパスワードを求める画面とログイン画面も、テーマに従う。テーマを切り替えるたびに、それらはテーマの背景、テキスト、アクセント、赤の色を取り入れるため、別途選ぶべきロック解除のデザインはない。Apple Silicon Mac では、ドライブパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保つ。

![3つのテーマにおけるドライブパスワード画面。それぞれのテーマの色で Omarchy ロゴとパスワードフィールドが表示されている](images/themes-login.webp)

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
