# テーマ

テーマは、システム全体の色と背景を一度に設定します。Omarchy には美しいテーマが 23 種類用意されています。Omarchy メニュー (`Super + Space`) の _Appearance > Theme > Choose_ から選択できるほか、`Super + Ctrl + T` でテーマセレクターに直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザー (Chrome、Chromium、Edge または Brave)、そしてトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面を含む Omarchy シェル全体のスタイルを決めます。Obsidian の場合は、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられます。自分で用意したものを追加する方法については、[背景](40-backgrounds.md) を参照してください。

さらに多くのテーマは[追加テーマのページ](https://omarchy.org/themes/)で見つけることができますし、[自分でテーマを作る](43-making-your-own-theme.md)こともできます。

### マウスカーソル

_Appearance > Cursors > Choose_ を開くと、現在の色で各セットをプレビューできます。デフォルトの **Kite** は、折りたたまれたポインターと回転するリングです。**Arcade** は、段状の縁とピクセル画の砂時計を Arcade アイコンと組み合わせます。**Monolith** は地味な方で、尾のないくさび形、全体を通してまっすぐな縁と角張った角を備え、待機中はブロックの輪を表示します。3 つとも、テーマを切り替えるとあなたの色に追従します。標準のカーソルに戻すには **Adwaita** を選んでください。

パッケージからでも `~/.local/share/icons` へ入れても、自分でインストールしたカーソルテーマは同じピッカーに独自のプレビュー付きで表示されます。そうしたテーマは独自の色を保ちます。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_Appearance > Cursors > Install_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_Appearance > Cursors > Remove_ を使うか、`omarchy cursors remove <name>` を実行します。使用中のセットを削除すると、Kite に戻ります。

デスクトップ上のポインターはすぐに変わります。ウィンドウに以前のポインターがまだ表示されている場合は、そのアプリを終了してランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択をその子プロセスに渡すことがあります。

### アプリアイコン

アプリランチャーやドックのアイコンはあなたのテーマの色で描かれるため、テーマと一緒に変わります。アイコンはアイコンセットから来ており、テーマとは別に、テーマを選ぶのと同じように各セットのプレビューから _Appearance > Icons > Choose_ で選びます。

- _Papercraft_ がデフォルトです。インストールされているすべてのものが 1 つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られているアプリは、その形を保ちながらテーマの色になります。
- _Arcade_ は、同じアプリを昔のゲーム機のように 8 ビットのピクセルアートで描きます。
- _Original_ は、すべてのアプリを制作者が付けたアイコンで表示します。

#### アイコンセットのインストールと作成

他の誰かが作ったアイコンセットは、_Appearance > Icons > Install_（または `omarchy icons install <git url>`）でインストールでき、_Appearance > Icons > Remove_ で再び削除できます。_Appearance > Icons > Update_ は、インストール済みのセットの最新版を取得します。

自分で作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置き、アプリごとに 1 ファイルを用意して、そのアプリの `.desktop` ファイル（ランチャーエントリ）の `Icon=` 行に合わせて名前を付けます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルはテーマの色で描かれます。色を入れる場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書いてください。
- ピッカーで自分のセットを表示するには `preview.png` を追加します。なければ、Omarchy があなたのアイコンからプレビューを描きます。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトセットが、出発点として最適です。デフォルトセットのアイコンを 1 つだけ変えるには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置いてください。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを尋ねる画面とログイン画面もテーマに従います。テーマを切り替えるたびに、その背景、テキスト、アクセント、赤の各色が反映され、テーマに独自の画像があれば Omarchy ロゴの代わりにそれが使われるため、ロック解除用のデザインを別途選ぶ必要はありません。テーマにはシャットダウン画面用の画像も含めることができます。Apple Silicon Mac では、ドライブのパスワード画面はどのテーマでも Omarchy のデフォルトの見た目を保ちます。

![3 つのテーマで表示したドライブのパスワード画面。各テーマの色で Omarchy ロゴとパスワード入力欄が表示されている](images/themes-login.webp)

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
