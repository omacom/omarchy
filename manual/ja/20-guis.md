# デスクトップアプリ

これらは Omarchy に付属するグラフィカルアプリで、ターミナルではやりたくないことのためのものだ。ほとんどは Omarchy メニュー（`Super + Space`、そして名前を入力）から起動し、毎日使うものには専用のホットキーがある。ブラウザには[専用の章](18-browsers.md)があり、[web アプリ](19-web-apps.md) と[ターミナルアプリ](29-tuis.md) にも専用の章がある。

## ファイルとディスク

### Files

Files（Folio）はグラフィカルなファイルマネージャーだ。`Super + Shift + F` で開き、`Super + Shift + Alt + F` でターミナルが今いるディレクトリで開くので、クリックの手間がかなり省ける。`Ctrl + L` でパスを入力でき、ファイル上で `Space` を押すと、開かずにフルサイズでプレビューできる。

![Pictures フォルダをカラム表示し、選択中の画像のプレビューと詳細を表示している Files](images/guis-folio.webp)

USB メモリや SD カードを挿せば自動的にマウントされるので、サイドバーにそのまま表示される。ドライブのフォーマット、SMART の健康状態の確認、パーティションの作成など、もっと本格的な作業には Omarchy メニュー（`Super + Space`）から _Disks_ を起動しよう。SMART はドライブ自身の健康診断レポートだ。

暗号化されたドライブは、接続するとパスワードを求める。自動でロック解除されるようにするには：

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` でキーファイルを追加する。
2. `lsblk -dno UUID /dev/sdX1` で暗号化パーティションの UUID を調べる。
3. キーファイルを `~/.config/omarchy/drive-keys/<UUID>` に置き、自分だけが読めるようにする（`chmod 600`）。

そのキーファイルがない場合や拒否された場合は、いつも通りパスワードを求められる。

ダブルクリックは賢いデフォルトに従う：写真、動画、音楽は Omaview で、PDF は Document Viewer で、Markdown は Omawrite で、プレーンテキストはあなたのエディタで開く。_Setup > Defaults > Editor_ で別のものを選ばない限り Plain だ。

#### 他のコンピュータ、ネットワーク共有、電話

[Tailscale](36-networking.md#tailscale) ネットワーク上のマシンは Files のサイドバーに自動的に表示され、SFTP 経由で開く。これが自分のコンピュータにアクセスする一番簡単な方法だ。

Windows 共有や NAS は、まずターミナルでコマンドを1つ実行する必要がある。Omarchy にはマウントに必要なものが揃っているが、Files にはそのボタンがない：

```
gio mount smb://nas.local/photos
```

共有が要求すれば、ユーザー名とパスワードを求められる。共有はその後 `/run/user/$UID/gvfs/` の下にフォルダとして表示される。これを Files で開くには `Ctrl + L` を押してそのパスを入力し、`Ctrl + P` でピン留めすれば次回からワンクリックだ。NFS も `nfs://server/path` で同じように動作する。`gio mount -u smb://nas.local/photos` で切断する。

Android の電話も USB ケーブル経由で同じように動作する。ケーブルの用途を聞かれたら電話を _File transfer_ に設定し、`gio mount -li` を実行してそのアドレスを確認し（`mtp://` で始まる）、それを `gio mount` でマウントすれば、そのストレージが同じフォルダに表示される。

iPhone はケーブル経由ではサポートされていない。代わりに [LocalSend](#localsend) を使おう。同じ Wi-Fi 上のどの電話とも動作し、ケーブルはまったく不要だ。

#### ファイルを別のアプリで開く

1つのファイルをデフォルト以外のもので開くには、Files で右クリックする（または `Alt + Enter` を押す）かして、別のアプリで開くことを選ぶ。

ブラウザ、ターミナル、エディタは Omarchy メニューの _Setup > Defaults_ で選び、すべてのアプリがその選択に従う。

その他の種類のファイルについては、ターミナルからデフォルトを変更する。たとえば PDF を Document Viewer の代わりに Chrome で開きたい場合：

1. それがどんな種類のファイルか確認する：`xdg-mime query filetype ~/Documents/report.pdf` は `application/pdf` と答える。
2. アプリの名前を調べる：`ls /usr/share/applications ~/.local/share/applications` はすべてのアプリを `.desktop` ファイルとして一覧表示し、Chrome のものは `google-chrome.desktop` だ。
3. 2つを組み合わせる：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` は現在何が設定されているかを表示する。

### Disktree

ドライブが満杯になって何が食っているのかまったく分からなくなったら、Omarchy メニュー（`Super + Space`）から [Disktree](https://github.com/tobi/disktree) を起動しよう。ホームディレクトリのグラフィカルなツリーマップを表示する。大きなブロックほど多くの容量を占めている。キーボードやマウスでディレクトリに入り、削除すべきものをマークし、何も削除する前に選択内容を確認しよう。`disktree --disk` を実行すればディスク全体をスキャンできる。

## 執筆とオフィス

### Plain

[Plain](https://github.com/omacom/plain) は Omarchy 独自の死ぬほどシンプルな設定ファイル用テキストエディタで、`Ctrl + S`、`Ctrl + Z`、`Ctrl + F` のような普通のキーが使える。新規インストールではデフォルトのエディタなので、_Setup > Defaults > Editor_ で別のものを選ばない限り、設定ファイルやテキストファイルはこれで開く。

![サイドバーにファイルリストを表示して Lua 設定ファイルを編集している Plain](images/guis-plain.webp)

Plain は `Super + Shift + N` で起動するか、Omarchy メニュー（`Super + Space`）から _Text Editor_ として起動する。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) は Omarchy 独自の死ぬほどシンプルな Markdown 執筆アプリだ。vault もプラグインもない。あなたと文章だけだ。

Omawrite は `Super + Shift + W` で起動する。

### Obsidian

[Obsidian](https://obsidian.md/) は無料で高度に拡張可能なノートアプリで、保存にはシンプルな Markdown ファイルを使う。

Obsidian は個人利用、商用利用、非営利利用を含むすべての目的で無料だ。iOS と Android のモバイルアプリとの[同期用商用アドオン](https://obsidian.md/sync)も提供している（[pricing](https://obsidian.md/pricing) を参照）。

Obsidian は `Super + Shift + O` で起動する。Omarchy のテーマに従わせるには、アプリ内で _Appearance > Themes_ から Omarchy テーマを選ぶ。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) はワードプロセッサ、表計算、プレゼンテーション、描画アプリなどを備えた完全なオフィスパッケージだ。Microsoft Office のファイルと互換性があるので、あの Word ドキュメントを開けるようにする素晴らしい方法だ。

LibreOffice は Omarchy メニュー（`Super + Space`）から起動する。

### Hype

[Hype](https://github.com/omacom/hype) は Omarchy 独自のプレゼンテーションアプリだ。あなたのデッキは単一の Markdown ファイルで、その画像と動画は隣に置かれる：ライブプレビューの下で各スライドを書き、スライドをドラッグして順序を決め、それから全画面でプレゼンするか、PDF と PowerPoint にエクスポートしよう。Omarchy のテーマも拾ってくれる。

![左にスライドのサムネイル、その下にスライドの Markdown を表示して、プレビューの下でスライドを編集している Hype](images/guis-hype.webp)

Hype は Omarchy メニュー（`Super + Space`）から起動する。中で `?` を押せばすべてのホットキーが見られる。

### Signed

[Signed](https://github.com/omacom/signed) は Omarchy 独自の PDF への署名と入力の方法だ。保存した署名、テキスト、今日の日付をページ上の任意の場所に置き、それから署名済みコピーを元のファイルの隣に保存しよう。方法は [Filling out PDFs](21-filling-out-pdfs.md) を参照。

![日付と署名を入力した賃貸契約書を表示している Signed](images/guis-signed.webp)

Signed は Omarchy メニュー（`Super + Space`）から起動するか、ファイルマネージャーから PDF をこれで開く。

## 写真、動画、音楽

### Omaview

[Omaview](https://github.com/omacom/omaview) は Omarchy 独自の画像ビューア兼メディアプレイヤーだ：写真、動画、音楽のための1つのウィンドウだ。写真を開くと矢印キーでそのフォルダの残りを順に進め、`N` と `P` はあらゆるものでそれを行い、`Ctrl + M` はフォルダ全体をグリッドとして表示する。HEIC、AVIF、JPEG XL の写真も表示し、長いものでは中断したところから再開する。

![写真のフォルダをサムネイルのグリッドとして表示している Omaview](images/guis-omaview.webp)

`F` で全画面、`E` で写真を Omasnap で編集するか動画を Omacut でトリミングし、`Ctrl + P` で写真を印刷し、`Delete` でファイルを Trash に移動する（`Ctrl + Z` で戻せる）。中で `?` を押せばすべてのホットキーが見られる。

Omaview は Omarchy メニュー（`Super + Space`）から _Media Viewer_ として起動するか、ファイルマネージャーで写真、動画、曲をダブルクリックするだけだ。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) は Omarchy 独自の動画トリマーだ。クリップの最初と最後を切り取るだけでいいなら、本格的な動画エディタを起動するよりずっといい。

Omacut は Omarchy メニュー（`Super + Space`）から起動する。

### Monologue

[Monologue](https://github.com/omacom/monologue) は Omarchy 独自の webcam レコーダーだ。カメラとマイクを一度選んだら、`Space` を押して録画し、もう一度押して同じテイクを一時停止・再開する。常にカメラの最高解像度で録画し、ライブのマイクメーターがあるので開始前にレベルを確認できる。

テイクを停止すると、内蔵エディタですぐに開く。クリップをダブルクリックして分割し、ハンドルをドラッグして各部分をトリミングし、不要な部分を取り除こう。それから MP4 として保存する。元の録画は破棄するまで保持されるので、いつでも戻って別の切り方を試せる。

Monologue は Omarchy メニュー（`Super + Space`）から起動する。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) は Omarchy の[ローカルモデル](32-ai.md#local-models)を使って、自分のマシン上で写真、動画クリップ、曲を作る。写真を説明すれば現れるのを見ていられ、それから何を変えるべきかを言って変更できる。

![生成された画像と、側面に並ぶ過去の結果を表示している Fantasi](images/guis-fantasi.webp)

Fantasi は Omarchy メニュー（`Super + Space`）から起動する。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) は、あなたが選んだジャンルの終わりのない音楽を再生する。その音楽はローカルの音楽モデルによって自分のマシン上で作られる。

![波形と再生コントロールとともに lo-fi な曲を再生している Flowtunes](images/guis-flowtunes.webp)

Flowtunes は Omarchy メニュー（`Super + Space`）から起動する。

## 共有とメッセージ

### LocalSend

[LocalSend](https://localsend.org/) を使えば、同じネットワーク上でアプリを実行している他のデバイスにファイルを送れる。Apple の AirDrop のようなものだ。ただしクロスプラットフォームなので、Windows、macOS、Android、iOS、そしてもちろん Linux との間でファイルを送れる。

Share メニューは `Super + Ctrl + S` で開くか、Omarchy メニューの _Trigger > Share_ から開ける。4つの選択肢がある：

- **Clipboard** はコピーしたものを何でもテキストファイルとして送る。自分にメールせずにリンクやスニペットを電話に送るのに最適だ。
- **File** はファイルピッカーを開き、一度に複数選べる。
- **Folder** はディレクトリ全体を送る。
- **Receive** は LocalSend 本体を開き、別のデバイスがあなたに何かを送れるようにする。

同じことはターミナルから `omarchy share clipboard`、`omarchy share file [path]`、`omarchy share folder [path]` でもできる。パスを省略すればピッカーが表示される。

ファイルマネージャーから直接送ることもできる：Files で任意の選択を右クリックし、LocalSend で共有する。

Omarchy のファイアウォールは LocalSend のポートを除いてデフォルトで閉じられているので、これは新規インストールでもそのまま動作する。[セキュリティ](49-security.md) を参照。

### Signal

[Signal](https://signal.org/) はエンドツーエンド暗号化メッセージングのパイオニアで、巨大テック conglomerates のどれかを経由したくない人にとって素晴らしいコミュニケーションの選択肢だ。

Signal は `Super + Shift + G` で起動する。ベースインストールには含まれていないので、初めてそれを押したとき、Omarchy がインストールを提案してくれる（Omarchy メニューの _Install > Service_ にもある）。

## ユーティリティとゲーム

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) は Omarchy 独自の電卓で、フローティングウィンドウで開く。

Omacalc は `Super + Shift + Q` で起動する（キーボードに電卓キーがある場合はそれでもいい）。

### Aether

[Aether](https://github.com/bjarneo/aether) はテーマ作成アプリで、背景画像から色を抽出し、完全で統一感のあるテーマに変えることができる。[自分のテーマを作る](43-making-your-own-theme.md)一番簡単な方法だ。

Aether は Omarchy メニュー（`Super + Space`）から起動する。

### Game Vibes

Omarchy メニュー（`Super + Space`）にある Game Vibes は、Omarchy の小さなゲームが住む場所だ。各ゲームはあなたのテーマに従う単一の web ページだ：

![Cards が選択され、右に他のゲームが並ぶ Game Vibes ランチャー](images/guis-game-vibes.webp)

- **Checkmate** は友人または内蔵の対戦相手と対戦する 3D チェスゲームだ。
- **Cards** は Klondike ソリティアだ。
- **Death Wish** はトゲとノコギリでいっぱいの10部屋からなるピクセル単位で精密なプラットフォーマーだ。
- **Neon Swarm** はアーケードシューターだ。

Game Vibes は全画面で開く：`Super + F` でウィンドウにし、`Super + W` で閉じる。

| キー | 機能 |
| --- | --- |
| 矢印キーと `Return` | ゲームを選ぶ |
| ゲームのタイトル画面で `Esc`、または一時停止中に `Q` | リストに戻る |
| リストで `N` | [agent](32-ai.md) と新しいゲームを始める |
| ゲーム上で `V` | agent チャットを横に開いてそのゲームを開き、ライブで作業を続ける |

agent で作ったゲームもここに表示される：agents パネルで _Make something cool > Game_ を選び、作りたいものを説明するか、Game Vibes にすでに存在するゲームの名前を挙げて作業を続けよう。agent はそれを `~/Games/vibes` にコピーし、そこではあなたが自由に変更でき、完了したら開いてくれる。そのコピーは `omarchy games vibes copy <game>` で自分でも作れる。

誰かが共有したゲームはテーマのようにインストールする：_Install > Gaming > Game Vibes_ を選び、その git アドレスを貼り付けるか、`omarchy games vibes install <git-repo-url>` を実行する。_Remove > Gaming_ で再び取り除き、_Update > Game Vibes Games_ で新しいバージョンを取得する。ゲームは Omarchy に付属する three.js のコピーを使うので、接続なしでプレイできる。
