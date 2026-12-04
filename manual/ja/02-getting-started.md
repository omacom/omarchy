# はじめに

Omarchy は ISO を使ってインストールします。全ディスクインストール（ドライブ全体を使用します）と、空き領域インストール（ドライブの未割り当て領域に Omarchy を入れます）のどちらかを選べます。後者は Windows や他の OS と並べてデュアルブートする方法です（[デュアルブートインストール](50-dual-boot-install.md) を参照してください。なお、Windows で先に BitLocker をオフにする必要があります）。どちらを選んでもインストールは常時完全暗号化され、全ディスクオプションでは選択したドライブが消去されるため、既存のドライブを使う前に必ずバックアップを取ってください！

Apple Silicon Mac では、ISO や USB メモリは使わず、macOS からインストールします。[Apple Silicon 向け Omarchy](44-mac-support.md#omarchy-for-apple-silicon) を参照してください。

まず [Omarchy ISO をダウンロード](https://omarchy.org/) し、USB メモリに入れて（Windows では [Rufus](https://rufus.ie/)、Mac では [balenaEtcher](https://etcher.balena.io/)、Linux では [caligula](https://github.com/ifd3f/caligula) を使ってください）、そのメモリから起動してください。

ISO は 3 種類あるので、自分のマシンに合ったものを選んでください：

- **x86** は Intel または AMD プロセッサ搭載 PC 向けです。
- **ARM** は NVIDIA DGX Spark、ASUS および Dell の RTX Spark ノート PC、Raspberry Pi 4 向けです。
- **Snapdragon** は Qualcomm Snapdragon プロセッサ搭載ノート PC 向けです。

中国本土では、代わりに [omarchy.cn](https://omarchy.cn/) から China edition の ISO をダウンロードしてください。

Omarchy は Secure Boot に対応しており、Omarchy のインストール後に [セットアップ](48-security.md#secure-boot) します。USB メモリ自体はまだ Secure Boot がオンの状態では起動できないため、メモリから起動する前に UEFI 設定で **Secure Boot** をオフにしてください。ただし **TPM 2.0** はオンのままにしてください。

まだインストールする準備ができていませんか？インストーラーのウェルカム画面で `Space` を押すと、ディスクには一切触れずに Omarchy デスクトップ全体を試せます。そのセッション用にマシンのハードウェアとドライバーがセットアップされるので、Wi-Fi、サウンド、テーマ、アプリを実際にテストできます。

次に設定に関する質問に答え、次のように確認してください：

 ![install-config](images/install-config.webp)

次にインストール先のドライブを選択し、あとはリラックスしてインストールショーを眺めてください。最速の最新マシンなら 1 分未満で完了しますが、古いコンピューターでも 5 分を超えることはないはずです。

 ![install-done](images/install-done.webp)

これで Omarchy を始める準備ができました！

### 有線または 2.4ghz キーボードを使ってください！

フルディスク暗号化では、起動時に Bluetooth キーボードからパスワードを入力できません。PC の BIOS に Bluetooth キーボードで入れないのと同じです。2.4ghz ドングルを使うキーボードか、ケーブル接続のキーボードが必要です（そもそもレイテンシーの面でもずっと快適です！）。私自身は [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) が大好きです！

### 他の所有者のためにインストールする

家族、新しい従業員、買い手など、他の人のためにマシンをセットアップする場合、その人の個人的な質問に代わりに答えるべきではありません。インストーラーの一番最初の画面（キーボード選択）で `Ctrl + C` を押すと、Omarchy が代わりにマシンを他の所有者向けに準備することを提案します。システムはすぐにインストールされますが、キーボードレイアウト、ユーザー名、パスワードといった個人的なセットアップはすべて、マシンが初めて起動するまで延期されます。ドライブは引き続き暗号化され、新しい所有者がその初回起動時に選んだパスワードが、そのまま暗号化パスワードにもなります。（すでに使っているマシンも、再インストールなしで引き渡せます。[コンピューターのリセット](48-security.md) を参照してください。）

### 無人インストール

ISO は、2 台目のドライブで設定を渡されれば、キーボードもウィザードもなしに、完全に単独でインストールすることもできます。それが Omarchy を VM やフリートマシン向けのベースイメージとして扱う方法です。[無人インストール](51-unattended-installs.md) を参照してください。

### 暗号化

Omarchy は常に暗号化された状態でインストールされます。紛失や盗難の可能性があるコンピューターにとって、それが安全で責任ある選択です。ハードウェアにアクセスできる人に、自分のデータを見られたくはないはずです！

リモートマシンや agent に渡したマシンのように、ディスクパスワードを入力する人がいない状態で起動しなければならないマシンについては、代わりに [パスワードなしログイン](48-security.md#passwordless-login) をオンにしてください。

### 言語

Omarchy は 50 言語に対応しています。omarchy.org と同じセットで、デフォルトは英語です。切り替えるには、Omarchy メニューを開いて _Setup > Region > Language_ に移動するか、ターミナルで `omarchy language <code>` を実行してください（`omarchy language list` でコードの一覧が表示されます）。メニュー、デスクトップ、Omarchy 自体の通知はすぐに言語が切り替わり、その後に開くすべてのアプリケーションもそれに従います。すでに開いているアプリは、再起動すると切り替わります。

言語はそのままに、日付、時刻、数値、お金、単位、紙のサイズの書き方を別の地域の形式にしたい場合（たとえば英語のままヨーロッパ式の日付と 24 時間時計にする場合）は、_Setup > Region > Formats_ で地域を選んでください。各選択肢にはサンプルが表示されます。または `omarchy region formats <code>` を実行してください（`omarchy region formats list` でコードの一覧が表示されます）。_Same as language_ を選ぶと言語自体の形式に戻ります。言語の切り替えと同様、その後に開くアプリに適用されます。

Omarchy には 2 つのエディションがあります。China edition には Omarchy の中国ミラーと、中国本土でブロックされているアプリの代わりに機能するアプリ（およびそのホットキー）が含まれ、global edition はそれ以外すべてです。インストーラーは中国本土のタイムゾーンから China edition を選択します。切り替えるには、_Setup > Region > Edition_ で _China_ または _Global_ を選ぶか、`omarchy region set cn` または `omarchy region set global` を実行してください。エディションのアプリとホットキーが追加され、そのミラーからシステムがすぐに更新されます。npm、pip、Go などの開発者ツールは、次回の再起動後に従います。

### 困ったときのヘルプ

困ったときは、通常 [コミュニティ Discord](https://omarchy.org/discord) の _#omarchy-help_ チャンネルで、助けてくれる人が見つかります。
