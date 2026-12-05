# テーマ

Omarchy には 23 種類の美しいテーマが用意されている。Omarchy Menu (`Super + Space`) の _Appearance > Theme_ で切り替えられるほか、`Super + Ctrl + T` でテーマセレクターに直接移動できる。

各テーマは、デスクトップ、ターミナル、neovim、アクティビティ画面 (btop)、ブラウザ (Chrome、Chromium、Edge、Brave)、そして Omarchy シェル全体 (トップバー、メニュー、通知、OSD、ロック画面) のスタイルを変更する。(Obsidian の場合は、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要がある)。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられる。

さらに多くのテーマは [追加テーマページ](https://omarchy.org/themes/) で見つけられるほか、[独自のテーマを作成](43-making-your-own-theme.md) することもできる。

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### アプリアイコン

アプリランチャーやドックのアイコンはテーマの色で描画されるため、テーマと一緒に変わる。これらはアイコンセットによるもので、_Appearance > Icons_ から各セットのプレビューで、テーマを選ぶのと同じようにテーマとは別に選べる:

- _Papercraft_ がデフォルト。インストールされているすべてのアプリを一つのスタイルで描く。Chrome、HEY、YouTube のようにロゴで認識されるアプリは、その形状を保ったままテーマの色を取り入れる。
- _Arcade_ は、同じアプリを昔のゲーム機のような 8 ビットのピクセルアートで描く。
- _Original_ は、すべてのアプリを開発者が付けたアイコンで表示する。

他の人が作ったアイコンセットは _Install > Style > Icons_ (または `omarchy icons install <git url>`) でインストールでき、_Remove > Icons_ で再度削除できる。_Update > Extra Icons_ で、インストールしたセットの最新版を取得できる。

独自に作る場合は、アイコンを `~/.config/omarchy/icons/<name>/` に置き、アプリごとに一ファイル、アプリの `.desktop` ファイルの `Icon=` 行の名前にする。`.svg` で終わるファイルはそのまま表示される。`.svg.tpl` で終わるファイルはテーマの色で描かれる。色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書く。`/usr/share/omarchy/icons/papercraft/` にあるデフォルトセットが出発点として最適だ。ピッカーに自分のセットを表示するには `preview.png` を追加する。なければ、Omarchy がアイコンからプレビューを描く。デフォルトセットのアイコンを一つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置く。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面とログイン画面もテーマに従う。テーマを切り替えるたびに、その背景、テキスト、アクセント、赤の色を取り込むため、アンロック用のデザインを別に選ぶ必要はない。Apple Silicon Mac では、ドライブのパスワード画面はテーマに関わらず Omarchy のデフォルトの外観を保つ。
