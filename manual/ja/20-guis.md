# デスクトップアプリ

これらは Omarchy に付属するグラフィカルアプリで、ターミナルではやりたくないことのためのものだ。ほとんどは Omarchy メニュー（`Super + Space` で開いて名前を入力）から起動し、毎日使うものにはそれぞれ専用のホットキーがある。ブラウザには[専用の章](18-browsers.md)があり、[ウェブアプリ](19-web-apps.md) と [ターミナルアプリ](29-tuis.md) も同様だ。

## ファイルとディスク

### Files

Files (Folio) はグラフィカルなファイルマネージャーだ。`Super + Shift + F` で開き、`Super + Shift + Alt + F` でターミナルが今いるディレクトリで開くので、クリックの手間がかなり省ける。`Ctrl + L` でパスを入力でき、ファイルの上で `Space` を押すと、開かずにフルサイズでプレビューできる。

![Pictures フォルダをカラム表示し、選択した画像のプレビューと詳細を表示している Files](images/guis-folio.webp)

USB メモリや SD カードを差し込むと自動的にマウントされ、サイドバーにそのまま表示される。ドライブのフォーマット、SMART の健全性チェック、パーティションの作成など、もっと踏み込んだ作業には、Omarchy メニュー（`Super + Space`）から _Disks_ を起動する。SMART はドライブ自身の健康診断レポートだ。

暗号化ドライブは、差し込むとパスワードを求める。自動的にロック解除させるには:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` でキーファイルを追加する。
2. `lsblk -dno UUID /dev/sdX1` で暗号化パーティションの UUID を調べる。
3. キーファイルを `~/.config/omarchy/drive-keys/<UUID>` に置き、自分だけが読めるようにする（`chmod 600`）。

そのキーファイルがなかったり拒否されたりした場合は、通常どおりパスワードを求められる。

ダブルクリックはまっとうなデフォルトに従う: 画像、動画、音楽は Omaview で、PDF は Document Viewer で、Markdown は Omawrite で、プレーンテキストはあなたのエディタで開く。_Setup > Defaults > Editor_ で別のものを選ばない限り Plain が使われる。

#### 他のコンピュータ、ネットワーク共有、スマートフォン

[Tailscale](36-networking.md#tailscale) ネットワーク上のマシンは Files のサイドバーに自動的に表示され、SFTP 経由で開く。それが自分のコンピュータにアクセスする一番簡単な方法だ。

Windows 共有や NAS は、まずターミナルでコマンドを 1 つ実行する必要がある。Omarchy にはマウントに必要なものが入っているが、Files にはそのためのボタンがない:

```
gio mount smb://nas.local/photos
```

共有が要求すれば、ユーザー名とパスワードを求められる。その共有は `/run/user/$UID/gvfs/` の下にフォルダとして表示される。これを Files で開くには `Ctrl + L` を押してそのパスを入力し、`Ctrl + P` でピン留めすれば次回からはワンクリックで開ける。NFS も `nfs://server/path` で同じように使える。`gio mount -u smb://nas.local/photos` で切断する。

Android スマートフォンも USB ケーブル経由で同じように使える。ケーブルの用途を聞かれたらスマートフォンを _File transfer_ に設定し、`gio mount -li` を実行してそのアドレスを確認し（`mtp://` で始まる）、`gio mount` でそれをマウントすると、そのストレージが同じフォルダに表示される。

iPhone はケーブル経由ではサポートされていない。代わりに [LocalSend](#localsend) を使うこと。同じ Wi-Fi に接続しているスマートフォンならどれでも使え、ケーブルはまったく要らない。

#### ファイルを別のアプリで開く

1 つのファイルをデフォルト以外のもので開くには、Files でそのファイルを右クリックする（または `Alt + Enter` を押す）かして、別のアプリで開くことを選ぶ。

ブラウザ、ターミナル、エディタは Omarchy メニューの _Setup > Defaults_ で選び、すべてのアプリがその選択に従う。

その他の種類のファイルについては、ターミナルからデフォルトを変更する。たとえば PDF を Document Viewer の代わりに Chrome で開きたいとしよう:

1. どんな種類のファイルか確認する: `xdg-mime query filetype ~/Documents/report.pdf` は `application/pdf` と答える。
2. アプリの名前を探す: `ls /usr/share/applications ~/.local/share/applications` はすべてのアプリを `.desktop` ファイルとして一覧表示し、Chrome のものは `google-chrome.desktop` だ。
3. その 2 つを組み合わせる: `xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` は現在何が設定されているかを表示する。

### Disktree

ドライブが満杯になったのに何が食っているのかさっぱり分からないときは、Omarchy メニュー（`Super + Space`）から [Disktree](https://github.com/tobi/disktree) を起動する。ホームディレクトリのグラフィカルなツリーマップを表示する。ブロックが大きいほど容量を占めている。キーボードやマウスでディレクトリの中へ入っていき、消すべきものに印を付け、何かを削除する前に選択内容を確認する。ディスク全体をスキャンするには `disktree --disk` を実行する。

## 執筆とオフィス

### Plain

[Plain](https://github.com/omacom/plain) は Omarchy 独自の非常にシンプルなテキストエディタで、設定ファイル用であり、`Ctrl + S`、`Ctrl + Z`、`Ctrl + F` のような通常のキーが使える。新規インストール時のデフォルトエディタなので、_Setup > Defaults > Editor_ で別のものを選ばない限り、設定ファイルやテキストファイルはこれで開く。

![サイドバーにファイル一覧を表示し、Lua 設定ファイルを編集している Plain](images/guis-plain.webp)

Plain は `Super + Shift + N` で起動するか、Omarchy メニュー（`Super + Space`）から _Text Editor_ として起動する。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) は Omarchy 独自の非常にシンプルな Markdown 執筆アプリだ。ボルトもプラグインもない。ただあなたと文章があるだけだ。

Omawrite は `Super + Shift + W` で起動する。

### Obsidian

[Obsidian](https://obsidian.md/) は無料で拡張性の非常に高いノートアプリで、ストレージにはシンプルな Markdown ファイルを使う。

Obsidian は、個人、商用、非営利を含むあらゆる用途で無料だ。iOS と Android のモバイルアプリとの同期のための[商用アドオン](https://obsidian.md/sync)も提供している（[料金](https://obsidian.md/pricing) を参照）。

Obsidian は `Super + Shift + O` で起動する。Omarchy テーマに合わせるには、アプリ内の _Appearance > Themes_ で Omarchy テーマを選択する。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) は完全なオフィスパッケージで、ワープロ、表計算、プレゼンテーション、描画アプリケーションなどが含まれる。Microsoft Office のファイルと互換性があるので、あの Word 文書を開けるようにするのに最適な方法だ。

LibreOffice は Omarchy メニュー（`Super + Space`）から起動する。

### Hype

[Hype](https://github.com/omacom/hype) は Omarchy 独自のプレゼンテーションアプリだ。デッキは単一の Markdown ファイルで、その画像や動画は横に置く: 各スライドをライブプレビューの下で書き、スライドを順番にドラッグし、全画面でプレゼンするか、PDF や PowerPoint にエクスポートする。Omarchy テーマも拾ってくれる。

![スライドを編集している Hype。左にスライドのサムネイル、プレビューの下にスライドの Markdown がある](images/guis-hype.webp)

Hype は Omarchy メニュー（`Super + Space`）から起動する。内部で `?` を押すとすべてのホットキーが表示される。

### Signed

[Signed](https://github.com/omacom/signed) は Omarchy 独自の、PDF に署名して記入する方法だ。保存した署名、テキスト、今日の日付をページ上のどこにでも置き、署名済みコピーを元のファイルの横に保存する。方法については [PDF への記入](21-filling-out-pdfs.md) を参照のこと。

![日付と署名を記入した賃貸契約書を表示している Signed](images/guis-signed.webp)

Signed は Omarchy メニュー（`Super + Space`）から起動するか、ファイルマネージャーから PDF をこれで開く。

## 画像、動画、音楽

### Omaview

[Omaview](https://github.com/omacom/omaview) は Omarchy 独自の画像ビューア兼メディアプレイヤーで、写真、動画、音楽を 1 つのウィンドウで扱う。写真を開くと矢印キーでそのフォルダの残りを順に進め、`N` と `P` はあらゆるものに対してそれを行い、`Ctrl + M` はフォルダ全体をグリッドとして表示する。HEIC、AVIF、JPEG XL の写真も表示し、長いものでは前回終了したところから再開する。

![写真のフォルダをサムネイルのグリッドとして表示している Omaview](images/guis-omaview.webp)

`F` で全画面表示、`E` で写真を Omasnap で編集するか動画を Omacut でトリミングし、`Ctrl + P` で写真を印刷し、`Delete` でファイルを Trash へ移動する（`Ctrl + Z` で戻す）。内部で `?` を押すとすべてのホットキーが表示される。

Omaview は Omarchy メニュー（`Super + Space`）から _Media Viewer_ として起動するか、ファイルマネージャーで写真、動画、曲をダブルクリックするだけで起動する。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) は Omarchy 独自の動画トリマーだ。クリップの最初と最後を切り落とすだけで済むなら、本格的な動画エディタを起動するよりずっとましだ。

Omacut は Omarchy メニュー（`Super + Space`）から起動する。

### Monologue

[Monologue](https://github.com/omacom/monologue) は Omarchy 独自のウェブカムレコーダだ。カメラとマイクを一度選んだら、`Space` を押して録画し、もう一度押して同じテイクを一時停止したり再開したりする。常にカメラの最高解像度で録画し、ライブのマイクメーターがあるので、開始前にレベルを確認できる。

テイクを停止すると内蔵エディタで直ちに開く。クリップをダブルクリックして分割し、ハンドルをドラッグして各部分をトリミングし、不要な部分を削除する。その後 MP4 として保存する。元の録画は破棄するまで保持されるので、いつでも戻って別の切り方をすることができる。

Monologue は Omarchy メニュー（`Super + Space`）から起動する。

### Pinta

[Pinta](https://www.pinta-project.com/) は基本的な画像編集ツールで、切り抜き、リサイズ、その他の基本的な操作に最適だ。ただ Photoshop の代わりだと期待しないこと。でも Magic Wand とレイヤーはちゃんとある！

Pinta は Omarchy メニュー（`Super + Space`）から起動する。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) は、Omarchy の[ローカルモデル](32-ai.md#local-models)を使い、自分のマシン上で画像、動画クリップ、曲を作る。画像を説明すると目の前に現れるのを見守り、何を変更すべきかを言うことで変更する。

![生成された画像を表示し、側面に過去の結果が並んでいる Fantasi](images/guis-fantasi.webp)

Fantasi は Omarchy メニュー（`Super + Space`）から起動する。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) は、選んだジャンルの終わりのない音楽を再生し、それはローカル音楽モデルによって自分のマシン上で作られる。

![波形と再生コントロールとともに lo-fi の曲を再生している Flowtunes](images/guis-flowtunes.webp)

Flowtunes は Omarchy メニュー（`Super + Space`）から起動する。

## 共有とメッセージ

### LocalSend

[LocalSend](https://localsend.org/) を使うと、同じネットワーク上でアプリを実行している他のデバイスにファイルを送信でき、Apple の AirDrop のようなものだ。ただしクロスプラットフォームなので、Windows、macOS、Android、iOS、そしてもちろん Linux との間でファイルを送受信できる。

Share メニューは `Super + Ctrl + S` で、または Omarchy メニューの _Trigger > Share_ で開ける。4 つの選択肢が表示される:

- **Clipboard** はコピーしたものを何でもテキストファイルとして送信する。自分にメールを送らずにリンクやスニペットをスマートフォンに送るのに最適だ。
- **File** はファイルピッカーを開き、一度に複数選択できる。
- **Folder** はディレクトリ全体を送信する。
- **Receive** は LocalSend そのものを開き、別のデバイスから何かを送信してもらえるようにする。

ターミナルでも `omarchy share clipboard`、`omarchy share file [path]`、`omarchy share folder [path]` で同じことができる。パスを省略するとピッカーが表示される。

ファイルマネージャーから直接送信することもできる: Files で任意の選択範囲を右クリックし、LocalSend で共有する。

Omarchy のファイアウォールはデフォルトで LocalSend のポート以外は閉じているので、これは新規インストールでもそのまま動作する。[セキュリティ](49-security.md) を参照のこと。

### Signal

[Signal](https://signal.org/) はエンドツーエンド暗号化メッセージングの先駆者であり、大手テック conglomerates のいずれかを経由したくない人にとっては素晴らしい通信の選択肢だ。

Signal は `Super + Shift + G` で起動する。ベースインストールには含まれていないので、初めてそのキーを押すと、Omarchy がインストールを提案する（Omarchy メニューの _Install > Service_ の下にもある）。

## ユーティリティとゲーム

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) は Omarchy 独自の電卓で、フローティングウィンドウで開く。

Omacalc は `Super + Shift + Q` で起動する（キーボードに電卓キーがある場合はそれでもよい）。

### Aether

[Aether](https://github.com/bjarneo/aether) はテーマ作成アプリケーションで、背景画像から色を抽出し、完全で統一感のあるテーマに変えることができる。[自分でテーマを作る](43-making-your-own-theme.md)ための一番簡単な方法だ。

Aether は Omarchy メニュー（`Super + Space`）から起動する。

### Game Vibes

Omarchy メニュー（`Super + Space`）にある Game Vibes は、Omarchy の小さなゲームが住む場所だ。どれもテーマに従う単一のウェブページだ:

![Cards が選択され、右側に他のゲームが並んでいる Game Vibes ランチャー](images/guis-game-vibes.webp)

- **Checkmate** は友人または内蔵の対戦相手と対戦する 3D チェスゲームだ。
- **Cards** は Klondike ソリティアだ。
- **Death Wish** は、トゲと鋸でいっぱいの 10 部屋からなるピクセル単位で精密なプラットフォーマーだ。
- **Neon Swarm** はアーケードシューティングだ。

Game Vibes は全画面で開く: `Super + F` でウィンドウになり、`Super + W` で閉じる。

| キー | 機能 |
| --- | --- |
| 矢印キーと `Return` | ゲームを選ぶ |
| ゲームのタイトル画面で `Esc`、または一時停止中に `Q` | 一覧に戻る |
| 一覧で `N` | [エージェント](32-ai.md)で新しいゲームを始める |
| ゲームの上で `V` | 横にエージェントチャットを開いてそのまま作業を続ける |

エージェントで作ったゲームもここに表示される: エージェントパネルで _Make something cool > Game_ を選択して 1 つ説明するか、すでに Game Vibes にあるゲームの名前を挙げて作業を続ける。エージェントはそれを `~/Games/vibes` にコピーし、そこでは自由に変更でき、完成すると開く。そのコピーは `omarchy games vibes copy <game>` で自分で作ることもできる。

他の誰かが共有したゲームはテーマのようにインストールする: _Install > Gaming > Game Vibes_ を選択してその git アドレスを貼り付けるか、`omarchy games vibes install <git-repo-url>` を実行する。_Remove > Gaming_ で再び削除し、_Update > Game Vibes Games_ で新しいバージョンを取得する。ゲームは Omarchy に付属する three.js のコピーを使うので、接続なしでもプレイできる。
