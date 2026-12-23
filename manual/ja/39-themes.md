# テーマ

テーマはシステム全体の色と背景を一括で設定します。Omarchy には美しいテーマが23種類付属しています。Omarchy メニューの _外観 > テーマ_ から切り替えたり、`Super + Ctrl + T` でテーマセレクターへ直接移動したりできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザ（Chrome、Chromium、Edge、Brave）、そして Omarchy シェル全体、すなわちトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面のスタイルを設定します。Obsidian の場合は、アプリ内の _外観 > テーマ_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` を使って切り替えられます。自分で追加する方法については [背景](40-backgrounds.md) を参照してください。

さらに多くのテーマは [追加テーマのページ](https://omarchy.org/themes/) で見つけられますし、[自分でテーマを作る](43-making-your-own-theme.md) こともできます。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描かれるため、テーマと一緒に変わります。これらはアイコンセットから取得され、テーマとは別に _外観 > アイコン_ から、各セットのプレビューを見ながら、テーマを選ぶのと同じ方法で選べます。

- _Papercraft_ がデフォルトです。インストールされているすべてのものが、1つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られているアプリは、その形を保ったままテーマの色を取り入れます。
- _Arcade_ は同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描きます。
- _Original_ はすべてのアプリを、作り手が付けたアイコンそのもので表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは _インストール > スタイル > アイコン_（または `omarchy icons install <git url>`）でインストールでき、_削除 > アイコン_ から再び削除できます。_更新 > 追加アイコン_ は、インストール済みのセットの最新版を取得します。

自分で作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置きます。アプリごとに1ファイルとし、アプリの `.desktop` ファイル（そのランチャー項目）の `Icon=` 行に合わせて名前を付けます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルは、テーマの色で描かれます。色を入れる場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書きます。
- セットをピッカーに表示するには `preview.png` を追加します。ない場合、Omarchy はあなたのアイコンからプレビューを描きます。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトのセットは、始めるのに良い場所です。デフォルトセットのアイコンを1つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置きます。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに従います。テーマを切り替えるたびに、その背景、テキスト、アクセント、赤の色を取り込むので、ロック解除用のデザインを別に選ぶ必要はありません。Apple Silicon 搭載 Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保ちます。

![3つのテーマにおけるドライブのパスワード画面。それぞれ、そのテーマの色で Omarchy のロゴとパスワード欄が表示されている](images/themes-login.webp)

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
