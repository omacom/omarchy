# テーマ

テーマはシステム全体の色と背景を一度に設定します。Omarchy には美しいテーマが23種類付属しています。Omarchy メニュー (`Super + Space`) の _Appearance > Theme > Choose_ から選択できますし、`Super + Ctrl + T` でテーマセレクターに直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザ (Chrome、Chromium、Edge または Brave)、そして Omarchy シェル全体 (トップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面) のスタイルを設定します。Obsidian については、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられます。自前のものを追加する方法は [背景](40-backgrounds.md) を参照してください。

さらに多くのテーマは [追加テーマのページ](https://omarchy.org/themes/) で見つけられますし、[自分でテーマを作る](43-making-your-own-theme.md) こともできます。

### マウスカーソル

_Appearance > Cursors > Choose_ を開くと、現在の色でセットをプレビューできます。デフォルトの **Kite** は、折れたポインターと回転するリングを持っています。**Arcade** は、階段状の縁とピクセルの砂時計を Arcade アイコンと組み合わせています。どちらもテーマを変更するとその色に追従します。標準のカーソルに戻すには **Adwaita** を選んでください。

自分でインストールしたカーソルテーマは、パッケージからでも `~/.local/share/icons` への配置でも、同じピッカーに独自のプレビューとともに表示されます。それらは独自の色を保持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには _Appearance > Cursors > Install_ を使うか、`omarchy cursors install <git-url>` を実行してください。削除するには _Appearance > Cursors > Remove_ を使うか、`omarchy cursors remove <name>` を実行してください。使用中のセットを削除すると Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウが前のポインターを表示し続ける場合は、アプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを保持することがあります。すでに開いているターミナルは、前の選択を子プロセスに渡すことがあります。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描画されるため、テーマと一緒に変わります。これらはアイコンセットから来ており、テーマとは別に _Appearance > Icons > Choose_ で、各セットのプレビューから、テーマを選ぶのと同じ方法で選べます。

- _Papercraft_ がデフォルトです。インストールされているすべてのものがひとつのスタイルで描画されます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色を取り込みます。
- _Arcade_ は同じアプリを、古いゲーム機がそうするように、8ビットのピクセルアートとして描画します。
- _Original_ はすべてのアプリを、その作者が与えたアイコンで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは _Appearance > Icons > Install_ (または `omarchy icons install <git url>`) でインストールでき、_Appearance > Icons > Remove_ で再び削除できます。_Appearance > Icons > Update_ は、インストール済みのセットの最新版を取得します。

自分で作るには、`~/.config/omarchy/icons/<name>/` にアイコンを配置してください。アプリごとに1ファイルとし、アプリの `.desktop` ファイル (そのランチャーエントリ) の `Icon=` 行に合わせた名前にします。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルはテーマの色で描画されます。色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` または `{{ icon_orange }}` と書いてください。
- `preview.png` を追加すると、ピッカーであなたのセットを表示できます。これがない場合、Omarchy はあなたのアイコンからプレビューを描画します。

`/usr/share/omarchy/icons/papercraft/` のデフォルトセットは、良い出発点です。デフォルトセットのアイコンを1つ変更するには、自前のバージョンを `~/.config/omarchy/icons/papercraft/` に配置してください。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを尋ねる画面と、ログイン画面もテーマに追従します。テーマを切り替えるたびに、その背景、テキスト、アクセント、そして赤い色を取り込むため、アンロック用のデザインを別に選ぶ必要はありません。Apple Silicon Mac では、ドライブパスワード画面はテーマが何であれ Omarchy のデフォルトの外観を維持します。

![3つのテーマでのドライブパスワード画面。それぞれ、そのテーマの色で Omarchy ロゴとパスワードフィールドが表示されている](images/themes-login.webp)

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
