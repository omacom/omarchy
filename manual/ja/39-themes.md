# テーマ

テーマはシステム全体の色と背景を一度に設定します。Omarchy には美しいテーマが23種類付属しています。Omarchy メニューの _外観 > テーマ_（`Super + Space`）から選択できるほか、`Super + Ctrl + T` でテーマセレクターへ直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザ（Chrome、Chromium、Edge または Brave）、そして Omarchy シェル全体、すなわちトップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面のスタイルを設定します。Obsidian の場合は、アプリ内の _外観 > テーマ_ から Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えることができます。自分の背景を追加する方法については、[背景](40-backgrounds.md) を参照してください。

さらに多くのテーマは[追加テーマのページ](https://omarchy.org/themes/)で見つけることができ、[自分でテーマを作る](43-making-your-own-theme.md)こともできます。

### マウスカーソル

_外観 > カーソル_ を開くと、現在の色で各セットをプレビューできます。**Kite** は折りたたまれたポインターと回転するリングが特徴です。**Arcade** は段状の縁とピクセルの砂時計を Arcade アイコンと組み合わせています。どちらもテーマを変更すると、あなたの色に追従します。標準カーソルに戻すには **Adwaita** を選んでください。

自分でインストールしたカーソルテーマは、パッケージからでも `~/.local/share/icons` への配置でも、同じピッカーに独自のプレビュー付きで表示されます。それらは独自の色を保持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_インストール > スタイル > カーソル_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_削除 > カーソル_ を使うか、`omarchy cursors remove <name>` を実行します。使用中のセットを削除すると Adwaita に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターが表示されたままの場合は、アプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがあります。すでに開いていたターミナルは、以前の選択をその子プロセスに引き継ぐことがあります。

### アプリのアイコン

アプリランチャーとドックのアイコンはあなたのテーマの色で描かれるため、テーマと一緒に変わります。これらはアイコンセットによるもので、テーマとは別に _外観 > アイコン_ から、テーマを選ぶのと同じように各セットのプレビューを見て選べます。

- _Papercraft_ がデフォルトです。インストールされているすべてのものが1つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色になります。
- _Arcade_ は同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描きます。
- _Original_ はすべてのアプリを、その制作者が用意したアイコンで表示します。

#### アイコンセットのインストールと作成

誰かが作ったアイコンセットは、_インストール > スタイル > アイコン_（または `omarchy icons install <git url>`）でインストールでき、_削除 > アイコン_ で再び削除できます。_更新 > 追加アイコン_ は、インストール済みのセットの最新版を取得します。

自分で作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置きます。アプリごとに1ファイルで、アプリの `.desktop` ファイル（そのランチャーエントリ）の `Icon=` 行にちなんで名前を付けます。

- `.svg` で終わるファイルはそのまま表示されます。
- `.svg.tpl` で終わるファイルはテーマの色で描かれます。色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書いてください。
- `preview.png` を追加すると、あなたのセットをピッカーに表示できます。なければ、Omarchy があなたのアイコンからプレビューを描きます。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトのセットは、始めるのに良い場所です。デフォルトのセットのアイコンを1つだけ変えるには、あなたのバージョンを `~/.config/omarchy/icons/papercraft/` に置いてください。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面とログイン画面も、テーマに追従します。テーマを切り替えるたびに、それらはその背景、テキスト、アクセント、赤の色を取り込むため、ロック解除用のデザインを別に選ぶ必要はありません。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保ちます。

![3つのテーマにおけるドライブのパスワード画面。それぞれ、そのテーマの色で Omarchy ロゴとパスワードフィールドを表示](images/themes-login.webp)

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
