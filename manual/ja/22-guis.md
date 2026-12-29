# GUI

## Files

Files (Folio) はグラフィカルなファイルマネージャーです。`Super + Shift + F` で開き、`Super + Shift + Alt + F` でターミナルが現在いるディレクトリで開くので、クリックの手間がかなり省けます。`Ctrl + L` でパスを入力でき、ファイルの上で `Space` を押すと、開かずにフルサイズでプレビューできます。

USBスティックやSDカードを差し込むと自動でマウントされ、サイドバーにそのまま表示されます。ドライブのフォーマット、SMARTの状態確認、パーティション作成など、もう少し踏み込んだ作業には、アプリランチャー（`Super + Space`）から _Disks_ を起動してください。

暗号化ドライブは、差し込むとパスワードを求めます。自動でロック解除させたい場合は、`sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` でキーファイルを追加し、そのキーファイルを `~/.config/omarchy/drive-keys/<UUID>` に置いてください。名前は、暗号化パーティションについて `lsblk -dno UUID /dev/sdX1` が表示するUUIDで、自分だけが読み取れるようにします（`chmod 600`）。そのキーファイルがない、または拒否された場合は、通常どおりパスワードを求められます。

ダブルクリックは賢明なデフォルトに従います。画像、動画、音楽は Omaview で、PDFは Document Viewer で、Markdownは Omawrite で、プレーンテキストはあなたのエディタで開きます。_Setup > Defaults > Editor_ で別のものを選ばない限り Plain です。

## Disktree

ドライブがいっぱいになり、何が容量を食っているのかまったく見当がつかないときは、アプリランチャー（`Super + Space`）から [Disktree](https://github.com/tobi/disktree) を起動してください。ホームディレクトリのグラフィカルなツリーマップを表示します。大きいブロックほど多くの容量を占めます。キーボードやマウスでディレクトリの中に入り、削除すべきものに印を付け、何も削除する前に選択内容を確認してください。ディスク全体をスキャンするには `disktree --disk` を実行します。

## Obsidian

[Obsidian](https://obsidian.md/) は、ストレージにシンプルな Markdown ファイルを使う、無料で拡張性の高いノートアプリです。

Obsidian は、個人、商用、非営利を含むすべての用途で無料です。

Obsidian は、iOS と Android のモバイルアプリと同期するための[商用アドオン](https://obsidian.md/sync)も提供しています。(https://obsidian.md/pricing)。

Obsidian は `Super + Shift + O` で起動します。テーマ同期を使うには、設定で `Omarchy` テーマを選ぶ必要があります。

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) は、Omarchy 独自の、驚くほどシンプルな Markdown ライティングアプリです。Vault もプラグインもありません。あなたと文章だけです。

Omawrite は `Super + Shift + W` で起動します。

## Plain

[Plain](https://github.com/omacom/plain) は、Omarchy 独自の、驚くほどシンプルな設定ファイル向けテキストエディタで、`Ctrl + S`、`Ctrl + Z`、`Ctrl + F` のような通常のキーが使えます。新規インストールではデフォルトのエディタなので、_Setup > Defaults > Editor_ で別のものを選ばない限り、設定ファイルやテキストファイルはこれで開きます。

Plain は `Super + Shift + N` で起動するか、アプリランチャー（`Super + Space`）から _Text Editor_ として起動します。

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) は、Omarchy の[ローカルモデル](17-ai.md#local-models)を使って、自分のマシンで画像、動画クリップ、曲を作ります。画像を言葉で説明すると目の前に現れ、次に何を変えるか言うことで変更できます。

Fantasi はアプリランチャー（`Super + Space`）から起動します。

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) は、選んだジャンルの音楽をエンドレスに再生し、その音楽はローカルの音楽モデルが自分のマシンで作ります。

Flowtunes はアプリランチャー（`Super + Space`）から起動します。

## Pinta

[Pinta](https://www.pinta-project.com/) は、切り抜き、リサイズ、その他の基本的な操作に最適な基本的な画像編集ツールです。Photoshop の代替になるとは思わないでください。でも、Magic Wand とレイヤーはあります！

Pinta はアプリランチャー（`Super + Space`）から起動します。

## Aether

[Aether](https://github.com/bjarneo/aether) は、背景画像から色を抽出し、まとまりのある完全なテーマに変えられるテーマ作成アプリです。[独自のテーマを作る](43-making-your-own-theme.md)一番簡単な方法です。

Aether はアプリランチャー（`Super + Space`）から起動します。

## LocalSend

[LocalSend](https://localsend.org/) を使うと、Apple の AirDrop のように、同じネットワークでアプリを実行している他のデバイスにファイルを送れます。ただしクロスプラットフォームなので、Windows、macOS、Android、iOS、そしてもちろん Linux との間でファイルを送れます。

共有メニューは `Super + Ctrl + S` で、または Omarchy メニューで _Trigger > Share_ から開けます。4つの選択肢があります。

- **Clipboard** は、コピーしたものをテキストファイルとして送ります。自分にメールせずに、リンクやスニペットをスマホに送るのに最適です。
- **File** は、一度に複数選べるファイルピッカーを開きます。
- **Folder** は、ディレクトリ全体を送ります。
- **Receive** は、他のデバイスから何かを送ってもらえるよう、LocalSend 本体を開きます。

同じことはターミナルでも `omarchy share clipboard`、`omarchy share file [path]`、`omarchy share folder [path]` でできます。パスを省略するとピッカーが表示されます。

ファイルマネージャーから直接送ることもできます。Files で選択範囲を右クリックし、LocalSend で共有してください。

Omarchy のファイアウォールは、LocalSend のポートを除いてデフォルトで閉じているので、新規インストールでもそのまま使えます。[セキュリティ](48-security.md)を参照してください。

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) は、ワープロ、表計算、プレゼンテーション、描画アプリなどを備えた完全なオフィスパッケージです。Microsoft Office のファイルと互換性があるので、あの Word 文書を開けるようにするのに最適な方法です。

LibreOffice はアプリランチャー（`Super + Space`）から起動します。

## Hype

[Hype](https://github.com/omacom/hype) は、Omarchy 独自の、驚くほどシンプルなプレゼンテーションアプリです。デッキは単一の Markdown ファイルで、画像と動画はその横に置きます。各スライドをライブプレビューの下に書き、スライドをドラッグして並べ替え、全画面でプレゼンするか、PDF や PowerPoint に書き出します。Omarchy のテーマも拾ってくれます。

Hype はアプリランチャー（`Super + Space`）から起動します。アプリ内で `?` を押すと、すべてのショートカットが見られます。

## Signed

[Signed](https://github.com/omacom/signed) は、Omarchy 独自の、驚くほどシンプルな PDF への署名と記入の方法です。保存した署名、テキスト、今日の日付をページ上の任意の場所に置き、署名済みのコピーを元のファイルの横に保存します。方法は[PDFへの記入](27-filling-out-pdfs.md)を参照してください。

Signed はアプリランチャー（`Super + Space`）から起動するか、ファイルマネージャーから PDF をこれで開きます。

## Game Vibes

Game Vibes は、アプリランチャー（`Super + Space`）の中にあり、Omarchy の小さなゲームが集まっている場所です。Checkmate は、友達や内蔵の対戦相手と対戦する 3D チェスゲームです。Cards は Klondike ソリティア、Death Wish は棘と鋸だらけの10部屋を進むピクセル単位の精度が求められるプラットフォームゲーム、Neon Swarm はアーケードシューターです。どれもテーマに沿った単一の Web ページです。矢印キーと `Enter` で1つ選び、ゲームのタイトル画面で `Esc` を、ポーズ中は `Q` を押すと一覧に戻ります。全画面で開きます。`Super + F` でウィンドウにし、`Super + W` で閉じます。一覧で `N` を押すとエージェントと新しいゲームを始められ、ゲームの上で `V` を押すとエージェントチャットを横に開いて、ライブで作業を続けられます。

エージェントと作ったゲームもここに表示されます。エージェントパネルで _Make something cool → Game_ を選んで説明するか、Game Vibes にすでにあるゲームの名前を挙げて作業を続けてください。エージェントはそれを `~/Games/vibes` にコピーし、そこでは自由に変更でき、完成すると開きます。そのコピーは `omarchy games vibes copy <game>` で自分でも作れます。他の人が共有したゲームはテーマのようにインストールします。_Install > Gaming > Game Vibes_ を選んでその git アドレスを貼るか、`omarchy games vibes install <git-repo-url>` を実行してください。_Remove > Gaming_ で再び削除でき、_Update > Game Vibes Games_ で新しいバージョンを取得します。ゲームは Omarchy に付属する three.js のコピーを使うので、接続なしでもプレイできます。

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) は、Omarchy 独自の、驚くほどシンプルな電卓で、フローティングウィンドウで開きます。

Omacalc は `Super + Shift + Q`（またはキーボードに電卓キーがある場合はそれ）で起動します。

## Signal

[Signal](https://signal.org/) は E2E 暗号化メッセージングの先駆者で、大手テクノロジーコングロマリットを経由したくない人にとって優れたコミュニケーションの選択肢です。

Signal は `Super + Shift + G` で起動します。ベースインストールには含まれていないので、そのキーを初めて押すと、Omarchy がインストールを提案します（Omarchy メニューの _Install > Service_ にもあります）。

## Omaview

[Omaview](https://github.com/omacom/omaview) は、Omarchy 独自の、驚くほどシンプルな画像ビューア兼メディアプレイヤーです。写真、動画、音楽を1つのウィンドウで扱います。写真を開くと矢印キーでそのフォルダの残りを順に表示でき、`N` と `P` はあらゆるものでそれを行い、`Ctrl + M` はフォルダ全体をグリッドで表示します。HEIC、AVIF、JPEG XL の写真も表示し、長いものでは前回終了した場所から再開します。

`F` で全画面、`E` で写真を Omasnap で編集するか動画を Omacut でトリミングし、`Ctrl + P` で写真を印刷し、`Delete` でファイルをゴミ箱に移動します（`Ctrl + Z` で元に戻ります）。アプリ内で `?` を押すと、すべてのショートカットが見られます。

Omaview はアプリランチャー（`Super + Space`）から _Media Viewer_ として起動するか、ファイルマネージャーで画像、動画、曲をダブルクリックするだけです。

## Omacut

[Omacut](https://github.com/omacom-io/omacut) は、Omarchy 独自の、驚くほどシンプルな動画トリマーです。クリップの最初と最後を切り取るだけでいいなら、本格的な動画エディタを起動するより優れています。

Omacut はアプリランチャー（`Super + Space`）から起動します。

## Monologue

[Monologue](https://github.com/omacom/monologue) は、Omarchy 独自の、驚くほどシンプルな Web カメラレコーダーです。カメラとマイクを一度選んだら、`Space` を押して録画し、もう一度押して同じテイクを一時停止・再開します。常にカメラの最高解像度で録画し、ライブのマイクメーターがあるので、開始前にレベルを確認できます。

テイクを止めると、内蔵エディタですぐに開きます。クリップをダブルクリックして分割し、ハンドルをドラッグして各ピースをトリミングし、不要な部分を削除します。次に MP4 として保存します。元の録画は破棄するまで残るので、いつでも戻って別の切り方をできます。

Monologue はアプリランチャー（`Super + Space`）から起動します。
