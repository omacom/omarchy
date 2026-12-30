# テーマ

テーマは、システム全体の色と背景を一度に設定します。Omarchy には29の美しいテーマが付属しています。テーマは、Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Choose_ から選択でき、`Super + Ctrl + T` でテーマセレクターへ直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザ（Chrome、Chromium、Edge または Brave）、そして Omarchy シェル全体、すなわちトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面のスタイルを設定します。Obsidian については、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要があります。

各テーマには、`Super + Ctrl + W` で切り替えられる背景画像のセットがあります。独自の背景を追加する方法については、[背景](40-backgrounds.md) を参照してください。

_Vintage Machines_ は、末尾の近くに置かれた専用のカードです。`Enter` を押して開き、_Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_、_Omac OS X_ から選ぶと、デスクトップ全体が別のコンピューターに変わり、それぞれ独自のアイコン、ポインター、タイトルバー、バー、スクリーンセーバー、ロック画面が用意されています。`Escape` で戻ります。

最後のカード _More themes_ は、[themes.omarchy.org](https://themes.omarchy.org) にあるコミュニティ製テーマを開きます。入力して検索し、`Enter` を押すと、選んだテーマをインストールしてそれに切り替えます。_Appearance > Theme > Update_ で最新バージョンを取得できます。[独自のテーマを作る](43-making-your-own-theme.md) こともできます。

### マウスカーソル

_Appearance > Cursors > Choose_ を開くと、現在の色でカーソルセットをプレビューできます。デフォルトの **Kite** は、折りたたまれたポインターと回転するリングが特徴です。**Arcade** は、段状の縁とピクセル画の砂時計を Arcade アイコンと組み合わせています。**Monolith** は実直なデザインです。尾のないくさび形、全体を通して真っ直ぐな縁と鋭い角を持ち、待機中はブロックのリングを表示します。3つとも、テーマを変更するとその色に追従します。標準カーソルに戻すには **Adwaita** を選んでください。

パッケージから、あるいは `~/.local/share/icons` にインストールしたカーソルテーマも、同じピッカーに独自のプレビュー付きで表示されます。それらのテーマは独自の色を維持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからカーソルセットをインストールするには、_Appearance > Cursors > Install_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_Appearance > Cursors > Remove_ を使うか `omarchy cursors remove <name>` を実行します。使用中のセットを削除すると、Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターが残っている場合は、そのアプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択を子プロセスに引き継ぐことがあります。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描かれるため、テーマと一緒に変化します。アイコンはアイコンセット由来で、テーマとは別に _Appearance > Icons > Choose_ から、各セットのプレビューを見ながら、テーマと同じ方法で選べます。

- _Papercraft_ はデフォルトです。インストールされているすべてのものが、一つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られているアプリは、その形を保ちながらテーマの色を取り入れます。
- _Arcade_ は、同じアプリを昔のゲーム機のように 8-bit ピクセルアートで描きます。
- _Original_ は、すべてのアプリを作り手が用意したアイコンで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_Appearance > Icons > Install_（または `omarchy icons install <git url>`）でインストールでき、_Appearance > Icons > Remove_ で削除できます。_Appearance > Icons > Update_ は、インストール済みセットの最新バージョンを取得します。

独自のアイコンセットを作るには、`~/.config/omarchy/icons/<name>/` にアイコンを置きます。アプリごとに1ファイルを用意し、名前はそのアプリの `.desktop` ファイル（ランチャーのエントリ）の `Icon=` 行に合わせます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルは、テーマの色で描かれます。色を指定する場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書きます。
- セットをピッカーに表示するには `preview.png` を追加します。追加しない場合、Omarchy がアイコンからプレビューを描画します。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトセットは、自作を始める際の良い出発点です。デフォルトセットのアイコンを1つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置きます。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを尋ねる画面とログイン画面も、テーマに追従します。テーマを切り替えるたびに、それらの画面はテーマの背景、文字、アクセント、赤色を取り入れ、テーマに独自の画像があれば Omarchy ロゴの代わりにその画像を使うため、解除画面のデザインを別途選ぶ必要はありません。テーマには、シャットダウン画面用の画像も含めることができます。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの外観を維持します。

![3つのテーマにおけるドライブのパスワード画面。それぞれのテーマの色で Omarchy ロゴとパスワード入力欄が表示されている](images/themes-login.webp)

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
