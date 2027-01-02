# テーマ

テーマはシステム全体の色と背景を一度に設定する。Omarchy には美しいテーマが30種類付属している。Omarchy メニュー（`Super + Space`）の _Appearance > Theme > Choose_ から切り替えられるほか、`Super + Ctrl + T` でテーマセレクターに直接移動することもできる。

各テーマは、デスクトップ、ターミナル、Neovim、Activity Monitor (btop)、ブラウザー（Chrome、Chromium、Edge、Brave）、そして Omarchy シェル全体（トップバー、メニュー、通知、音量と明るさのポップアップ、ロック画面）のスタイルを決める。Obsidian では、アプリ内の _Appearance > Themes_ から Omarchy テーマを手動で選択する必要がある。

テーマには背景画像のセットがあり、`Super + Ctrl + W` で切り替えられる。自分の画像を追加する方法は[背景](40-backgrounds.md)を参照。

_Vintage Machines_ は終盤にある専用のカードだ。`Enter` を押して開き、_Omarchy 95_、_Omadore 64_、_Omiga Workbench_、_Omac OS 9_、_Omac OS X_、_Omarchy XP_ から選べる。これらを選ぶとデスクトップ全体が別のコンピューターに変わり、専用のアイコン、ポインター、タイトルバー、バー、スクリーンセーバー、ロック画面になる。`Escape` で戻る。

最後のカード _More themes_ を開くと、[themes.omarchy.org](https://themes.omarchy.org) でコミュニティが作ったテーマが表示される。入力して検索し、`Enter` を押すと、選んだテーマをインストールして切り替えられる。_Appearance > Theme > Update_ で最新バージョンを取得できる。[自分でテーマを作る](43-making-your-own-theme.md)こともできる。

### マウスカーソル

_Appearance > Cursors > Choose_ を開くと、現在の色でセットをプレビューできる。デフォルトの **Kite** は、折りたたまれたようなポインターと回転するリングを備えている。**Arcade** は、階段状のエッジとピクセル風の砂時計を Arcade アイコンと組み合わせたものだ。**Monolith** は落ち着いたデザインで、尾のないくさび形、全体を通して直線的なエッジと硬い角を持ち、待機中はブロックのリングを表示する。3つとも、テーマを変えるとその色に追随する。標準のカーソルに戻すには **Adwaita** を選ぶ。

パッケージから、または `~/.local/share/icons` に自分でインストールしたカーソルテーマも、独自のプレビューとともに同じピッカーに表示される。それらは独自の色を保つ。

`omarchy cursors list`、`omarchy cursors current`、`omarchy cursors set Kite` を実行することもできる。Git リポジトリからセットをインストールするには _Appearance > Cursors > Install_ を使うか、`omarchy cursors install <git-url>` を実行する。削除するには _Appearance > Cursors > Remove_ を使うか、`omarchy cursors remove <name>` を実行する。使用中のセットを削除すると Kite に戻る。

デスクトップのポインターはすぐに変わる。ウィンドウに以前のポインターが残っている場合は、アプリを終了してランチャーから開き直す。Qt、Electron、XWayland、Flatpak アプリは、起動時に読み込んだカーソルを使い続けることがある。すでに開いていたターミナルは、以前の選択を子プロセスに引き継ぐことがある。

### アプリアイコン

アプリランチャーとドックのアイコンはテーマの色で描かれるため、テーマと一緒に変わる。アイコンはアイコンセットから来ており、テーマとは別に _Appearance > Icons > Choose_ で、各セットのプレビューからテーマと同じように選べる：

- _Papercraft_ はデフォルト：インストールされているものすべてが、1つのスタイルで描かれる。Chrome、HEY、YouTube のようにロゴで知られるアプリは、その形を保ちながらテーマの色になる。
- _Arcade_ は同じアプリを、昔のゲーム機のような8ビットのピクセルアートで描く。
- _Cutout_ は、紙の縁がある大胆な手切りプリントとして描く。_Bound_ に付属するセットだ。
- _Original_ は、すべてのアプリを作り手が付けたアイコンそのままで表示する。

#### アイコンセットのインストールと作成

他の人が作ったアイコンセットは _Appearance > Icons > Install_（または `omarchy icons install <git url>`）でインストールでき、_Appearance > Icons > Remove_ で削除できる。_Appearance > Icons > Update_ は、インストール済みセットの最新バージョンを取得する。

自分で作るには、アイコンを `~/.config/omarchy/icons/<name>/` に置き、アプリごとに1ファイルとし、アプリの `.desktop` ファイル（ランチャーエントリー）の `Icon=` 行に合わせて名前を付ける：

- `.svg` で終わるファイルは、そのまま表示される。
- `.svg.tpl` で終わるファイルは、テーマの色で描かれる：色を入れる場所に `{{ icon_main }}`、`{{ icon_mark }}`、`{{ icon_paper }}`、`{{ icon_body }}`、`{{ icon_edge }}`、`{{ icon_ink }}`、`{{ icon_shadow }}`、`{{ icon_red }}`、`{{ icon_orange }}` のいずれかを書く。
- ピッカーにセットを表示するには `preview.png` を追加する。なければ、Omarchy がアイコンからプレビューを描く。

`/usr/share/omarchy/icons/papercraft/` にあるデフォルトセットは、出発点として最適だ。デフォルトセットのアイコンを1つだけ変えるには、自分のバージョンを `~/.config/omarchy/icons/papercraft/` に置く。

### 起動とログイン

コンピューターの起動時にドライブのパスワードを求める画面と、ログイン画面もテーマに追随する。テーマを切り替えるたびに、その背景、テキスト、アクセント、赤の色を取り込み、テーマ独自の画像があれば Omarchy ロゴの代わりにそれを使うため、ロック解除用のデザインを別に選ぶ必要はない。テーマにはシャットダウン画面用の画像を持たせることもできる。Apple Silicon Mac では、ドライブのパスワード画面はテーマにかかわらず Omarchy のデフォルトの見た目を保つ。

![3つのテーマにおけるドライブのパスワード画面。各テーマの色で表示された Omarchy ロゴとパスワードフィールド](images/themes-login.webp)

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
