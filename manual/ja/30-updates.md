# アップデート

Omarchy とパッケージは、Omarchy メニュー (`Super + Space`) の _Update > Omarchy_ から最新の状態に保ちます。

Omarchy 自体は [Omarchy パッケージリポジトリ](https://github.com/omacom-io/omarchy-pkgs) から通常の pacman パッケージとしてインストールされるため、アップデートでは [最新の Omarchy リリース](https://github.com/omacom/omarchy/releases) がインストールされ、保留中の移行処理がすべて実行されてシステムが最新版と同期し、[Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) と [AUR](https://aur.archlinux.org/) (AUR パッケージをインストールしている場合) からすべてのシステムパッケージが更新されます。

新しいリリースが公開されると、時計の右側に円形の矢印アイコンが表示されます。クリックすると更新処理が始まります。

![update-available](images/update-available.webp)

### 4つのチャンネル

Omarchy は stable、RC、edge、dev の4つのチャンネルで更新されます。新規インストールは stable チャンネルから始まります (Apple Silicon では edge で、_Update > Channel_ で stable を選択できます)。stable は [公式リリース](https://github.com/omacom/omarchy/releases/) を追跡し、さらに最新から1か月遅れで運用されている [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) も利用します。これにより、設定変更が必要な新しい非互換性が、人々に問題を引き起こす前に検出できます。

しかし、そうした潜在的な問題の発見に協力したいなら、edge チャンネルで運用できます。これにより Omarchy パッケージは最新の開発ビルドを追跡し、Arch パッケージも利用可能になり次第すぐに最新版へ更新できます。Linux に精通し、問題が発生したシステムを復旧する方法を知っている場合にのみ行ってください。

主要な新リリースの前には、RC チャンネルを使って最終検証を行います。最終仕上げに協力したい方は、Discord の #omarchy-release-candidates にぜひお越しください。

最後に dev チャンネルがあります。これは `~/omarchy` にあるソースコードの git チェックアウトに Omarchy を直接リンクし、edge パッケージと組み合わせるものです。このチャンネルは、Linux の経験豊富なユーザーで、Omarchy の開発に直接取り組んでおり、破損を許容できる場合にのみ使用してください。

チャンネルの切り替えは Omarchy メニューの _Update > Channel_ からできます (ターミナルでは `omarchy channel set <stable|rc|edge|dev>`、現在のチャンネル確認は `omarchy channel current`)。

### カーネルの切り替え

Omarchy は独自の `linux-omarchy` カーネルで起動しますが、標準の Arch `linux` カーネルやテスト中の実験的ビルドなど、他のカーネルも並べてインストールしておけます。複数のカーネルがある場合、Omarchy メニューの _Update > Kernel_ に一覧が表示され、デフォルトで起動するものにチェックが付きます。別のものを選び、パスワードを一度入力すれば、次回再起動後からそれで起動します。他のカーネルはブートメニューに残るため、新しいデフォルトで問題が起きても手動で選択できます。ターミナルでは、現在のデフォルト確認は `omarchy kernel`、インストール済み一覧は `omarchy kernel list`、切り替えは `omarchy kernel set <kernel>` です。

### ファームウェアのアップデート

古くなるのはパッケージだけではありません。多くのノートパソコンや周辺機器は、Linux Vendor Firmware Service を通じて BIOS、SSD、ドックのファームウェアを配信しており、Omarchy メニューの _Update > Firmware_ で、ハードウェア向けに待機中のものをすべて取得してインストールできます。初回実行時に `fwupd` がインストールされます。多くのファームウェアは再起動中にしか書き込めないため、再起動を求められても驚かないでください。

BIOS 自体の設定を変更する必要がある場合は、システムメニュー (`Super + Escape`) で `Alt` を押しながら操作すると、_Reboot_ が _Reboot to BIOS_ に変わり、起動時に適切なキーを押すタイミングを狙うことなく、ファームウェア設定画面へ直接再起動できます。ターミナルでは `omarchy system firmware` です。

### pacman/yay で直接更新することへの警告

Arch にすでに慣れていると、つい自分で `pacman -Syu` や `yay -Syu` を実行したくなるかもしれませんが、そうすると Omarchy が新しいパッケージと一緒に実行するスナップショット、移行処理、設定の更新を見逃してしまいます。そのため Omarchy は直接のシステムアップグレードを実際に停止し、代わりに `omarchy update` へ誘導します。(本当に自分で分かってやっている場合、ガードが1回のトランザクションだけ回避する方法を教えてくれます。)

### 問題のあるアップデートのロールバック

アップデート後に問題が発生した場合は、アップデート前に取られたスナップショットへシステムをロールバックできます。新規インストールでは、Omarchy メニューの _System > Snapshots_ を選ぶか、マシンの起動中に `Space` を押し続け、アップデート前のスナップショットを選択してください。Limine で起動する古いインストールでは、Limine の起動時に任意のキーを押し、そこでスナップショットを選んでください。スナップショットを再び自分のシステムにする方法については [システムスナップショット](47-system-snapshots.md) を参照してください。

![bootloader](images/bootloader.webp)

設定ファイルが何らかの理由で破損した場合、ターミナルで `omarchy reinstall` を使って Omarchy を再インストールすることもできます。これにより、すべてのデフォルトの Omarchy パッケージが再インストールされ、stable (Apple Silicon では edge) になり、新しすぎるパッケージはダウングレードされ、すべての設定ファイルがリセットされます。これを行うと、Omarchy のデフォルトに対するユーザー設定の変更はすべて上書きされるので注意してください！
