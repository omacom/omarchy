# テーマ

テーマは、システム全体の色と背景を一度に決めます。Omarchy には美しいテーマが二十三種類付属しています。Omarchy メニュー（`Super + Space`）の _外観 > テーマ > 選択_ から切り替えられますし、`Super + Ctrl + T` でテーマセレクターへ直接移動することもできます。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor（btop）、ブラウザー（Chrome、Chromium、Edge または Brave）、そして Omarchy シェル全体（トップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面）のスタイルを決めます。Obsidian については、アプリ内の _外観 > テーマ_ で Omarchy テーマを手動で選択する必要があります。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えることができます。自分の画像を追加する方法については、[背景](40-backgrounds.md) を参照してください。

最後のカード _More themes_ を開くと、[themes.omarchy.org](https://themes.omarchy.org) にあるコミュニティ製のテーマが表示されます。入力して検索し、選んだテーマで `Enter` を押すと、そのテーマがインストールされて切り替わります。_外観 > テーマ > 更新_ でそれらの最新版を取得できます。[独自のテーマを作成する](43-making-your-own-theme.md) こともできます。

### マウスカーソル

_外観 > カーソル > 選択_ を開くと、現在の色でセットをプレビューできます。**Kite** はデフォルトで、折りたたまれたポインターと回転するリングを備えています。**Arcade** は段のある縁とピクセル風の砂時計を Arcade アイコンと組み合わせます。**Monolith** は落ち着いたものです。尾のない楔形、直線的な縁と全体にわたる硬い角、そして待機中にはブロックの輪を表示します。この 3 つはどれも、テーマを変更するとあなたの色に従います。標準のカーソルに戻すには **Adwaita** を選びます。

自分でインストールしたカーソルテーマは、パッケージからでも `~/.local/share/icons` へ入れたものでも、同じピッカーに独自のプレビュー付きで表示されます。それらは独自の色を保持します。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできます。Git リポジトリからセットをインストールするには、_外観 > カーソル > インストール_ を使うか、`omarchy cursors install <git-url>` を実行します。削除するには、_外観 > カーソル > 削除_ を使うか、`omarchy cursors remove <name>` を実行します。使用中のセットを削除すると、Kite に戻ります。

デスクトップのポインターはすぐに変わります。ウィンドウに以前のポインターがまだ表示される場合は、そのアプリを終了し、ランチャーから開き直してください。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを保持し続けることがあります。すでに開いていたターミナルは、以前の選択を子プロセスに引き継ぐことがあります。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描画されるため、テーマと一緒に変わります。これらはアイコンセットから来ており、テーマとは別に _外観 > アイコン > 選択_ から選びます。各セットのプレビューから、テーマを選ぶのと同じ方法で選びます。

- _Papercraft_ はデフォルトです。インストールされているものすべてが、1 つのスタイルで描かれます。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色になります。
- _Arcade_ は同じアプリを、昔のゲームコンソールのような 8-bit ピクセルアートで描きます。
- _Original_ はすべてのアプリを、その製作者が与えたアイコンで表示します。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは、_外観 > アイコン > インストール_（または `omarchy icons install <git url>`）でインストールでき、_外観 > アイコン > 削除_ で再び削除できます。_外観 > アイコン > 更新_ は、インストール済みのセットの最新版を取得します。

独自のセットを作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置きます。アプリごとに 1 ファイルとし、そのアプリの `.desktop` ファイル（ランチャーエントリ）の `Icon=` 行に合わせた名前を付けます。

- `.svg` で終わるファイルは、そのまま表示されます。
- `.svg.tpl` で終わるファイルはテーマの色で描画されます。色が入る場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}` または `{{ icon_orange }}` と書きます。
- ピッカーでセットを表示するには、`preview.png` を追加します。なければ、Omarchy があなたのアイコンからプレビューを描画します。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトのセットは、始めるのに適した出発点です。デフォルトセットのアイコンを 1 つだけ変更するには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置きます。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに従います。テーマを切り替えるたびに、それらはテーマの背景、文字、アクセント、赤色を取り込み、テーマに独自の画像があれば Omarchy ロゴの代わりにその画像を使います。そのため、ロック解除用のデザインを別に選ぶ必要はありません。テーマにはシャットダウン画面用の画像も含めることができます。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの外観を保ちます。

![3 つのテーマにおけるドライブのパスワード画面。各テーマの色の Omarchy ロゴとパスワード欄を備える](images/themes-login.webp)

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
