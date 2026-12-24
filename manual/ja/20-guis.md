# デスクトップアプリ

これらは Omarchy に付属するグラフィカルアプリで、ターミナルではやりたくないことのためにある。ほとんどは Omarchy メニュー（`Super + Space`、次に名前を入力）から起動し、毎日使うものには専用のホットキーもある。ブラウザには[専用の章](18-browsers.md)があり、[ウェブアプリ](19-web-apps.md) と [ターミナルアプリ](29-tuis.md) も同様だ。

## ファイルとディスク

### Files

Files (Folio) はグラフィカルファイルマネージャーだ。`Super + Shift + F` で開き、`Super + Shift + Alt + F` ではターミナルが今いるディレクトリで開くので、クリックの手間がかなり省ける。`Ctrl + L` でパスを入力でき、任意のファイルで `Space` を押すと、開かずにフルサイズでプレビューできる。

![列表示で Pictures フォルダを表示し、選択した画像のプレビューと詳細を示す Files](images/guis-folio.webp)

USB メモリや SD カードを挿すと自動的にマウントされるので、サイドバーにそのまま表示される。ドライブのフォーマット、SMART の状態チェック、パーティション作成など、もっと本格的な作業には、Omarchy メニュー（`Super + Space`）から _Disks_ を起動する。SMART はドライブ自体の健康レポートだ。

暗号化ドライブは、接続するとパスワードを要求する。自動でロック解除させるには：

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` でキーファイルを追加する。
2. `lsblk -dno UUID /dev/sdX1` で暗号化パーティションの UUID を調べる。
3. キーファイルを `~/.config/omarchy/drive-keys/<UUID>` に置き、自分だけが読めるようにする（`chmod 600`）。

そのキーファイルがない、または拒否されれば、通常どおりパスワードを求められる。

ダブルクリックは賢明なデフォルトに従う：写真、動画、音楽は Omaview で開き、PDF は Document Viewer、Markdown は Omawrite、プレーンテキストはエディタで開く。エディタは _Setup > Defaults > Editor_ で別のものを選ばない限り Plain だ。

#### 他のコンピュータ、ネットワーク共有、電話

[Tailscale](36-networking.md#tailscale) ネットワーク上のマシンは、Files のサイドバーに自動で表示され、SFTP 経由で開く。それが自分のコンピュータにアクセスする一番簡単な方法だ。

Windows 共有や NAS には、まずターミナルでコマンドを1つ実行する必要がある。Omarchy にはマウントに必要なものが付属しているが、Files にはそのためのボタンがない：

```
gio mount smb://nas.local/photos
```

共有が要求すれば、ユーザー名とパスワードを聞かれる。共有はその後 `/run/user/$UID/gvfs/` の下のフォルダとして現れる。`Ctrl + L` を押してそのパスを入力すれば Files で開くことができ、`Ctrl + P` でピン留めすれば次回からワンクリックだ。NFS も `nfs://server/path` で同じように動作する。`gio mount -u smb://nas.local/photos` で切断する。

Android 電話も USB ケーブル経由で同じように動作する。ケーブルの用途を聞かれたら電話を _File transfer_ に設定し、`gio mount -li` を実行してそのアドレスを確認する（`mtp://` で始まる）、`gio mount` でそれをマウントすると、そのストレージが同じフォルダに表示される。

iPhone はケーブル経由ではサポートされていない。代わりに [LocalSend](#localsend) を使う。同じ Wi-Fi 上のどの電話でも動作し、ケーブルはまったく要らない。

#### ファイルを別のアプリで開く

1つのファイルをデフォルト以外のもので開くには、Files でそれを右クリックする（または `Alt + Enter` を押す）して、別のアプリで開くことを選ぶ。

ブラウザ、ターミナル、エディタは Omarchy メニューの _Setup > Defaults_ で選び、すべてのアプリがその選択に従う。

他の種類のファイルについては、ターミナルからデフォルトを変更する。たとえば PDF を Document Viewer ではなく Chrome で開きたい場合：

1. ファイルの種類を調べる：`xdg-mime query filetype ~/Documents/report.pdf` は `application/pdf` と答える。
2. アプリの名前を調べる：`ls /usr/share/applications ~/.local/share/applications` はすべてのアプリを `.desktop` ファイルとして一覧表示し、Chrome のものは `google-chrome.desktop` だ。
3. 2つを組み合わせる：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` は現在何が設定されているかを表示する。

### Disktree

ドライブがいっぱいになったのに何が食っているのか見当もつかないときは、Omarchy メニュー（`Super + Space`）から [Disktree](https://github.com/tobi/disktree) を起動する。ホームディレクトリのグラフィカルなツリーマップを表示する。大きいブロックほど容量を占めている。キーボードやマウスでディレクトリの中に入り、削除すべきものをマークし、何かを削除する前に選択内容を確認する。ディスク全体をスキャンするには `disktree --disk` を実行する。

## 執筆とオフィス

### Plain

[Plain](https://github.com/omacom/plain) は Omarchy 独自の非常にシンプルなテキストエディタで、設定ファイル用であり、`Ctrl + S`、`Ctrl + Z`、`Ctrl + F` のような通常のキーが使える。新規インストールではデフォルトのエディタなので、_Setup > Defaults > Editor_ で別のものを選ばない限り、設定ファイルやテキストファイルはこれで開く。

![サイドバーにファイルリストを表示して Lua 設定ファイルを編集している Plain](images/guis-plain.webp)

Plain は `Super + Shift + N` で起動するか、Omarchy メニュー（`Super + Space`）から _Text Editor_ として起動する。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) は Omarchy 独自の非常にシンプルな Markdown 執筆アプリだ。ヴォルトもプラグインもない。あなたと言葉だけだ。

Omawrite は `Super + Shift + W` で起動する。

### Obsidian

[Obsidian](https://obsidian.md/) は無料で拡張性の高いノートアプリで、保存にはシンプルな Markdown ファイルを使う。

Obsidian は個人、商用、非営利を含むすべての用途で無料だ。iOS と Android のモバイルアプリとの同期のための[商用アドオン](https://obsidian.md/sync)も提供している（[料金](https://obsidian.md/pricing)参照）。

Obsidian は `Super + Shift + O` で起動する。Omarchy テーマに合わせるには、アプリ内の _Appearance > Themes_ から Omarchy テーマを選択する。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) は完全なオフィスパッケージで、ワードプロセッサ、表計算、プレゼンテーション、描画アプリなどが入っている。Microsoft Office のファイルと互換性があるので、あの Word ドキュメントを開けるようにする素晴らしい方法だ。

LibreOffice は Omarchy メニュー（`Super + Space`）から起動する。

### Hype

[Hype](https://github.com/omacom/hype) は Omarchy 独自のプレゼンテーションアプリだ。デッキは単一の Markdown ファイルで、画像や動画はその隣に置く：ライブプレビューの下で各スライドを書き、スライドをドラッグして順序を決め、フルスクリーンでプレゼンするか、PDF や PowerPoint にエクスポートする。Omarchy テーマも反映される。

![左にスライドのサムネイル、プレビューの下にスライドの Markdown を表示してスライドを編集している Hype](images/guis-hype.webp)

Hype は Omarchy メニュー（`Super + Space`）から起動する。中で `?` を押すとすべてのホットキーが見られる。

### Signed

[Signed](https://github.com/omacom/signed) は Omarchy 独自の、PDF に署名して記入する方法だ。保存した署名、テキスト、今日の日付をページ上の任意の場所に置き、元のファイルの隣に署名済みコピーを保存する。方法は [PDF への記入](21-filling-out-pdfs.md) を参照。

![日付と署名が記入された賃貸契約書を表示している Signed](images/guis-signed.webp)

Signed は Omarchy メニュー（`Super + Space`）から起動するか、ファイルマネージャーから PDF をこれで開く。

## 写真、動画、音楽

### Omaview

[Omaview](https://github.com/omacom/omaview) は Omarchy 独自の画像ビューア兼メディアプレイヤーだ：写真、動画、音楽のための1つのウィンドウだ。写真を開くと矢印キーでそのフォルダの残りを移動でき、`N` と `P` は何でも同じことをし、`Ctrl + M` はフォルダ全体をグリッドで表示する。HEIC、AVIF、JPEG XL の写真も表示し、長いものでも前回中断した場所から再開する。

![写真のフォルダをサムネイルのグリッドとして表示している Omaview](images/guis-omaview.webp)

`F` でフルスクリーン、`E` で写真を Omasnap で編集するか動画を Omacut でトリミングし、`Ctrl + P` で写真を印刷し、`Delete` でファイルを Trash に移動する（`Ctrl + Z` で戻せる）。中で `?` を押すとすべてのホットキーが見られる。

Omaview は Omarchy メニュー（`Super + Space`）から _Media Viewer_ として起動するか、ファイルマネージャーで写真、動画、曲をダブルクリックするだけでも開く。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) は Omarchy 独自の動画トリマーだ。クリップの最初と最後を切り取るだけでいいとき、本格的な動画エディタを起動するよりずっとましだ。

Omacut は Omarchy メニュー（`Super + Space`）から起動する。

### Monologue

[Monologue](https://github.com/omacom/monologue) は Omarchy 独自のウェブカメラレコーダーだ。カメラとマイクを一度選んだら、`Space` を押して録画し、もう一度押して同じテイクを一時停止したり再開したりする。カメラの最高解像度で常に録画し、ライブのマイクメーターがあるので、開始前にレベルを確認できる。

テイクを止めると、内蔵エディタですぐに開く。クリップをダブルクリックして分割し、ハンドルをドラッグして各ピースをトリミングし、不要な部分を削除する。そして MP4 として保存する。元の録画は破棄するまで残されるので、いつでも戻って違った切り方ができる。

Monologue は Omarchy メニュー（`Super + Space`）から起動する。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) は Omarchy の[ローカルモデル](32-ai.md#local-models)を使って、自分のマシン上で写真、動画クリップ、曲を作る。写真を説明すると目の前に現れるのを見られ、その後、何を変えるべきかを言って変更できる。

![生成された画像と、側面に並ぶ過去の結果を表示している Fantasi](images/guis-fantasi.webp)

Fantasi は Omarchy メニュー（`Super + Space`）から起動する。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) は、選んだジャンルの終わりのない音楽を再生する。自分のマシン上でローカル音楽モデルが作ったものだ。

![lo-fi の曲を波形と再生コントロールとともに再生している Flowtunes](images/guis-flowtunes.webp)

Flowtunes は Omarchy メニュー（`Super + Space`）から起動する。

## 共有とメッセージ

### LocalSend

[LocalSend](https://localsend.org/) を使うと、同じネットワーク上でアプリを実行している他のデバイスにファイルを送れる。Apple の AirDrop のようなものだ。ただしクロスプラットフォームなので、Windows、macOS、Android、iOS、そしてもちろん Linux との間でファイルを送れる。

共有メニューは `Super + Ctrl + S` で開くか、Omarchy メニューの _Trigger > Share_ から開く。4つの選択肢がある：

- **Clipboard** はコピーしたものを何でもテキストファイルとして送る。自分にメールしなくてもリンクやスニペットを電話に送れるので素晴らしい。
- **File** はファイルピッカーを開き、一度に複数選択できる。
- **Folder** はディレクトリ全体を送る。
- **Receive** は LocalSend 本体を開き、別のデバイスから何かを送ってもらえるようにする。

ターミナルからも同じことが `omarchy share clipboard`、`omarchy share file [path]`、`omarchy share folder [path]` でできる。パスを省略するとピッカーが表示される。

ファイルマネージャーから直接送ることもできる：Files で選択項目を右クリックして LocalSend で共有する。

Omarchy のファイアウォールは LocalSend のポートを除いてデフォルトで閉じられているので、新規インストールでもそのまま動作する。[セキュリティ](49-security.md) を参照。

### Signal

[Signal](https://signal.org/) はエンドツーエンド暗号化メッセージングのパイオニアで、大手テックコングロマリットの一つを通したくない人にとって素晴らしいコミュニケーションの選択肢だ。

Signal は `Super + Shift + G` で起動する。ベースインストールには含まれていないので、初めてそれを押すと、Omarchy がインストールを提案する（Omarchy メニューの _Install > Service_ からも利用できる）。

## ユーティリティとゲーム

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) は Omarchy 独自の電卓で、フローティングウィンドウで開く。

Omacalc は `Super + Shift + Q` で起動する（キーボードに電卓キーがあればそれでもいい）。

### Aether

[Aether](https://github.com/bjarneo/aether) はテーマ作成アプリで、背景画像から色を抽出して完全でまとまりのあるテーマに変えられる。[独自のテーマを作る](43-making-your-own-theme.md)一番簡単な方法だ。

Aether は Omarchy メニュー（`Super + Space`）から起動する。

### Game Vibes

Game Vibes は Omarchy メニュー（`Super + Space`）にあり、Omarchy の小さなゲームたちが住む場所だ。各ゲームはテーマに追従する単一のウェブページだ：

![Cards が選択され、右に他のゲームが並ぶ Game Vibes ランチャー](images/guis-game-vibes.webp)

- **Checkmate** は友人や内蔵の対戦相手と対戦する 3D チェスゲームだ。
- **Cards** は Klondike ソリティアだ。
- **Death Wish** はトゲとノコギリでいっぱいの10部屋からなるピクセル単位で正確なプラットフォーマーだ。
- **Neon Swarm** はアーケードシューターだ。

Game Vibes はフルスクリーンで開く：`Super + F` でウィンドウ化し、`Super + W` で閉じる。

| キー | 機能 |
| --- | --- |
| 矢印キーと `Return` | ゲームを選ぶ |
| ゲームのタイトル画面で `Esc`、または一時停止中に `Q` | リストに戻る |
| リストで `N` | [エージェント](32-ai.md) と新しいゲームを始める |
| リストで `T` | ランチャーのテーマを切り替える：Cracktro、Synthwave、Arcade、Terminal |
| ゲームで `V` | エージェントチャットを横に表示して開き、ライブで作業を続ける |

エージェントと作ったゲームもここに表示される：エージェントパネルで _Make something cool > Game_ を選び、ゲームを説明するか、Game Vibes に既にあるゲームの名前を挙げて作業を続ける。エージェントはそれを `~/Games/vibes` にコピーし、そこでは自由に変更でき、完了したら開く。そのコピーは `omarchy games vibes copy <game>` で自分で作ることもできる。

誰かが共有したゲームはテーマのようにインストールする：_Install > Gaming > Game Vibes_ を選んでその git アドレスを貼り付けるか、`omarchy games vibes install <git-repo-url>` を実行する。_Remove > Gaming_ で再度取り除き、_Update > Game Vibes Games_ で新しいバージョンを取得する。ゲームは Omarchy に付属する three.js のコピーを使うので、接続なしでプレイできる。
