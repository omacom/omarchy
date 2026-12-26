# デスクトップアプリ

ターミナルではやりたくないことのために、Omarchy に付属するグラフィカルなアプリだ。ほとんどは Omarchy メニュー（`Super + Space` を押して名前を入力）から起動し、毎日使うものには専用のホットキーがある。ブラウザには[専用の章](18-browsers.md)があり、[Web アプリ](19-web-apps.md)や[ターミナルアプリ](29-tuis.md)も同様だ。

## ファイルとディスク

### Files

Files（Folio）はグラフィカルなファイルマネージャーだ。`Super + Shift + F` で開き、`Super + Shift + Alt + F` ではターミナルが今いるディレクトリで開くので、クリックの手間がかなり省ける。`Ctrl + L` でパスを入力でき、任意のファイルで `Space` を押すと、開かずにフルサイズでプレビューできる。

![Pictures フォルダをカラム表示し、選択した画像のプレビューと詳細を表示している Files](images/guis-folio.webp)

USB スティックや SD カードを挿すと自動的にマウントされるので、サイドバーにそのまま表示される。ドライブのフォーマット、SMART の健康状態の確認、パーティションの作成など、もっと本格的な作業には Omarchy メニュー（`Super + Space`）から _Disks_ を起動する。SMART はドライブ自体の健康レポートだ。

暗号化ドライブは、接続したときにパスワードを求める。自動でロックを解除させるには:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` でキーファイルを追加する。
2. `lsblk -dno UUID /dev/sdX1` で暗号化パーティションの UUID を調べる。
3. キーファイルを `~/.config/omarchy/drive-keys/<UUID>` に置き、自分だけが読めるようにする（`chmod 600`）。

そのキーファイルがなかったり拒否されたりした場合は、通常どおりパスワードを求められる。

ダブルクリックは分別のあるデフォルトに従う。写真、動画、音楽は Omaview で開き、PDF は Document Viewer、Markdown は Omawrite、プレーンテキストはエディタで開く。エディタは _Setup > Defaults > Editor_ で別のものを選ばない限り Plain だ。

#### 他のコンピュータ、ネットワーク共有、スマートフォン

[Tailscale](36-networking.md#tailscale) ネットワーク上のマシンは Files のサイドバーに自動で表示され、SFTP 経由で開く。これが自分のコンピュータにアクセスする一番簡単な方法だ。

Windows 共有や NAS には、まずターミナルで 1 つコマンドが必要だ。Omarchy にはマウントに必要なものが入っているが、Files にはそのためのボタンがない:

```
gio mount smb://nas.local/photos
```

共有が要求すれば、ユーザー名とパスワードを求められる。共有はその後 `/run/user/$UID/gvfs/` の下のフォルダとして表示される。`Ctrl + L` を押してそのパスを入力すれば Files で開くことができ、`Ctrl + P` でピン留めすれば次回からはワンクリックで開ける。NFS も `nfs://server/path` で同じように動作する。`gio mount -u smb://nas.local/photos` で切断する。

Android スマートフォンも USB ケーブル経由で同じように動作する。ケーブルの用途を聞かれたらスマートフォンを _File transfer_ に設定し、`gio mount -li` を実行してそのアドレスを確認し（`mtp://` で始まる）、`gio mount` でそれをマウントすると、そのストレージが同じフォルダに表示される。

iPhone はケーブル経由ではサポートされていない。代わりに [LocalSend](#localsend) を使う。同じ Wi-Fi 上のどのスマートフォンとも動作し、ケーブルはまったく不要だ。

#### 別のアプリでファイルを開く

1 つのファイルをデフォルト以外のもので開くには、Files で右クリックする（または `Alt + Enter` を押す）かして、別のアプリで開くことを選ぶ。

ブラウザ、ターミナル、エディタは Omarchy メニューの _Setup > Defaults_ で選ばれ、すべてのアプリがその選択に従う。

それ以外の種類のファイルについては、ターミナルからデフォルトを変更する。たとえば PDF を Document Viewer の代わりに Chrome で開きたいとする:

1. ファイルの種類を調べる: `xdg-mime query filetype ~/Documents/report.pdf` は `application/pdf` と答える。
2. アプリの名前を調べる: `ls /usr/share/applications ~/.local/share/applications` はすべてのアプリを `.desktop` ファイルとして一覧表示し、Chrome のものは `google-chrome.desktop` だ。
3. 2 つを組み合わせる: `xdg-mime default google-chrome.desktop application/pdf`

`xdg-mime query default application/pdf` で、現在何が設定されているか表示できる。

### Disktree

ドライブがいっぱいになり、何が食っているのかさっぱり分からないときは、Omarchy メニュー（`Super + Space`）から [Disktree](https://github.com/tobi/disktree) を起動する。ホームディレクトリのグラフィカルなツリーマップを表示する。大きいブロックほど多くの容量を使う。キーボードやマウスでディレクトリに入り、削除すべきものをマークし、何かを削除する前に選択内容を確認する。ディスク全体をスキャンするには `disktree --disk` を実行する。

## 文章作成とオフィス

### Plain

[Plain](https://github.com/omacom/plain) は Omarchy 独自の実にシンプルなテキストエディタで、設定ファイル用であり、`Ctrl + S`、`Ctrl + Z`、`Ctrl + F` などの普通のキーが使える。新規インストールではデフォルトのエディタなので、_Setup > Defaults > Editor_ で別のものを選ばない限り、設定ファイルやテキストファイルはこれで開く。

![サイドバーにファイル一覧を表示し、Lua の設定ファイルを編集している Plain](images/guis-plain.webp)

Plain は `Super + Shift + N` で起動するか、Omarchy メニュー（`Super + Space`）から _Text Editor_ として起動する。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) は Omarchy 独自の実にシンプルな Markdown ライティングアプリだ。ボルトもプラグインもなく、あなたと文章だけがある。

Omawrite は `Super + Shift + W` で起動する。

### Obsidian

[Obsidian](https://obsidian.md/) は、ストレージにシンプルな Markdown ファイルを使う、無料で拡張性の高いノート作成アプリケーションだ。

Obsidian は個人、商用、非営利を含むあらゆる用途で無料だ。iOS と Android のモバイルアプリとの同期のための[商用アドオン](https://obsidian.md/sync)も提供している（[価格](https://obsidian.md/pricing)を参照）。

Obsidian は `Super + Shift + O` で起動する。Omarchy テーマに合わせるには、アプリ内で _Appearance > Themes_ から Omarchy テーマを選ぶ。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) は、ワードプロセッサ、表計算、プレゼンテーション、描画アプリケーションなどを備えた完全なオフィスパッケージだ。Microsoft Office のファイルと互換性があるので、Word ドキュメントを開くには最適な方法だ。

LibreOffice は Omarchy メニュー（`Super + Space`）から起動する。

### Hype

[Hype](https://github.com/omacom/hype) は Omarchy 独自のプレゼンテーションアプリだ。デッキは単一の Markdown ファイルで、その画像と動画は隣に置かれる。各スライドをライブプレビューの下に書き、スライドをドラッグして順序を入れ替え、フルスクリーンでプレゼンするか、PDF や PowerPoint にエクスポートする。Omarchy テーマも拾ってくれる。

![左にスライドのサムネイルを表示し、プレビューの下にスライドの Markdown を表示してスライドを編集している Hype](images/guis-hype.webp)

Hype は Omarchy メニュー（`Super + Space`）から起動する。すべてのホットキーを見るには、アプリ内で `?` を押す。

### Signed

[Signed](https://github.com/omacom/signed) は Omarchy 独自の PDF への署名と入力の方法だ。保存した署名、テキスト、今日の日付をページの任意の場所に置き、元のファイルの隣に署名済みのコピーを保存する。やり方は [Filling out PDFs](21-filling-out-pdfs.md) を参照のこと。

![日付と署名を入力した賃貸契約書を表示している Signed](images/guis-signed.webp)

Signed は Omarchy メニュー（`Super + Space`）から起動するか、ファイルマネージャーから PDF をこれで開く。

## 写真、動画、音楽

### Omaview

[Omaview](https://github.com/omacom/omaview) は Omarchy 独自の画像ビューア兼メディアプレイヤーで、写真、動画、音楽を 1 つのウィンドウで扱う。写真を開くと矢印キーでそのフォルダの残りを次々表示でき、`N` と `P` はあらゆるものでそれを行い、`Ctrl + M` はフォルダ全体をグリッドとして表示する。HEIC、AVIF、JPEG XL の写真も表示し、長いものでは前回止めたところから再開する。

![写真のフォルダをサムネイルのグリッドとして表示している Omaview](images/guis-omaview.webp)

`F` でフルスクリーン、`E` で Omasnap で写真を編集するか Omacut で動画をトリミングし、`Ctrl + P` で写真を印刷し、`Delete` でファイルをゴミ箱へ移動する（`Ctrl + Z` で元に戻る）。すべてのホットキーを見るには、アプリ内で `?` を押す。

Omaview は Omarchy メニュー（`Super + Space`）から _Media Viewer_ として起動するか、ファイルマネージャーで写真、動画、曲をダブルクリックするだけで起動する。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) は Omarchy 独自の動画トリマーだ。クリップの最初と最後を切り取るだけでいいなら、本格的な動画エディタを起動するよりずっと勝る。

Omacut は Omarchy メニュー（`Super + Space`）から起動する。

### Monologue

[Monologue](https://github.com/omacom/monologue) は Omarchy 独自の Web カメラレコーダーだ。カメラとマイクを一度選べば、`Space` を押して録画し、もう一度押して同じテイクを一時停止したり再開したりできる。常にカメラの最高解像度で録画し、ライブのマイクメーターがあるので開始前にレベルを確認できる。

テイクを停止すると、内蔵エディタですぐに開く。クリップをダブルクリックして分割し、ハンドルをドラッグして各部分をトリミングし、不要な部分を取り除く。そして MP4 として保存する。元の録画は破棄するまで保持されるので、いつでも戻って別の切り方をできる。

Monologue は Omarchy メニュー（`Super + Space`）から起動する。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) は Omarchy の[ローカルモデル](32-ai.md#local-models)を使って、自分のマシン上で写真、動画クリップ、曲を作る。画像を説明すると目の前に現れるのを見守り、何を変えるべきか伝えて変更する。

![生成した画像を表示し、以前の結果を側面に並べている Fantasi](images/guis-fantasi.webp)

Fantasi は Omarchy メニュー（`Super + Space`）から起動する。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) は、選んだジャンルの終わりのない音楽を再生する。その音楽はローカルの音楽モデルによって自分のマシン上で作られる。

![波形と再生コントロールを表示して lo-fi な曲を再生している Flowtunes](images/guis-flowtunes.webp)

Flowtunes は Omarchy メニュー（`Super + Space`）から起動する。

## 共有とメッセージ

### LocalSend

[LocalSend](https://localsend.org/) は、Apple の AirDrop のように、アプリを実行している同じネットワーク上の他のデバイスへファイルを送れる。ただしクロスプラットフォームなので、Windows、macOS、Android、iOS、そしてもちろん Linux との間でファイルを送れる。

Share メニューは `Super + Ctrl + S` で開くか、Omarchy メニューの _Trigger > Share_ から開く。4 つのオプションがある:

- **Clipboard** はコピーしたものを何でもテキストファイルとして送る。リンクやスニペットを、自分宛てにメールせずにスマートフォンへ渡すのに最適だ。
- **File** はファイルピッカーを開き、複数を一度に選べる。
- **Folder** はディレクトリ全体を送る。
- **Receive** は LocalSend 本体を開き、別のデバイスから何かを送ってもらえるようにする。

同じことはターミナルから `omarchy share clipboard`、`omarchy share file [path]`、`omarchy share folder [path]` でもできる。パスを省略するとピッカーが表示される。

ファイルマネージャーから直接送ることもできる。Files で任意の選択範囲を右クリックし、LocalSend で共有する。

Omarchy のファイアウォールはデフォルトで閉じており、LocalSend のポートだけが例外なので、これは新規インストールでもそのまま動作する。[セキュリティ](49-security.md)を参照のこと。

### Signal

[Signal](https://signal.org/) はエンドツーエンド暗号化メッセージの先駆者であり、大手テック conglomerates を経由したくない人にとって優れたコミュニケーションの選択肢だ。

Signal は `Super + Shift + G` で起動する。ベースインストールには含まれていないので、初めてそのキーを押すと Omarchy がインストールを提案する（Omarchy メニューの _Install > Service_ にもある）。

## ユーティリティとゲーム

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) は Omarchy 独自の電卓で、フローティングウィンドウで開く。

Omacalc は `Super + Shift + Q` で起動する（キーボードに電卓キーがある場合はそれでもよい）。

### Aether

[Aether](https://github.com/bjarneo/aether) は、背景画像から色を抽出し、それらを完全で統一感のあるテーマに変換できるテーマ作成アプリケーションだ。[独自のテーマを作る](43-making-your-own-theme.md)一番簡単な方法だ。

Aether は Omarchy メニュー（`Super + Space`）から起動する。

### Game Vibes

Omarchy メニュー（`Super + Space`）にある Game Vibes は、Omarchy の小さなゲームたちが住む場所だ。どれもテーマに従う単一の Web ページだ:

![Cards が選択され、右に他のゲームが並んでいる Game Vibes ランチャー](images/guis-game-vibes.webp)

- **Checkmate** は友人や内蔵の相手と対戦する 3D チェスゲームだ。
- **Cards** は Klondike ソリティアだ。
- **Death Wish** はトゲとノコギリでいっぱいの 10 部屋からなる、ピクセル単位の精度が求められるプラットフォーマーだ。
- **Neon Swarm** はアーケードシューターだ。

Game Vibes はフルスクリーンで開く。`Super + F` でウィンドウにし、`Super + W` で閉じる。

| Key | Function |
| --- | --- |
| Arrows and `Return` | Pick a game |
| `Esc` from a game's title screen, or `Q` while it's paused | Come back to the list |
| `N` in the list | Start a new game with your [agent](32-ai.md) |
| `T` in the list | Switch the launcher's theme: Cracktro, Synthwave, Arcade, or Terminal |
| `V` on a game | Open it with the agent chat beside it and keep working on it live |

エージェントで作ったゲームもここに表示される。エージェントパネルで _Vibe Studios > Game_ を選んで 1 つ説明するか、Game Vibes にすでにあるゲームの名前を挙げて作業を続ける。エージェントはそれを `~/Games/vibes` にコピーし、そこでは自由に変更でき、完成すると開く。そのコピーは `omarchy games vibes copy <game>` で自分でも作れる。

誰か他の人が共有したゲームは、テーマのようにインストールする。_Install > Gaming > Game Vibes_ を選んでその git アドレスを貼り付けるか、`omarchy games vibes install <git-repo-url>` を実行する。_Remove > Gaming_ で再び取り除き、_Update > Game Vibes Games_ で新しいバージョンを取得する。ゲームは Omarchy に付属する three.js のコピーを使うので、接続なしでプレイできる。
