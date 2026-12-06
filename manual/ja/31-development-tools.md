# 開発ツール

Omarchy はプログラミングのために作られています。この章では、すでにインストールされているか、Omarchy メニューでひとつ選ぶだけですぐ使えるエディタ、言語環境、Docker、Git ツールを扱います。

## 代替エディタ

Omarchy の新規インストールではデフォルトのエディタとして [Plain](20-guis.md#plain) が同梱され、[Neovim](30-neovim.md) もプリインストールされていますが、もう少し一般的で馴染みのあるものがよければ、Omarchy メニュー（`Super + Space`）を開いて _Install > Editor_ の下にある選択肢を見てください。VSCode、Grok Build（旧 Cursor）、Zed、Sublime Text、Helix、Vim、Emacs です。

探しているものが見つからなければ、_Install > Package_ で Arch パッケージがあるか確認し、それでもなければ _Install > AUR_ で AUR（コミュニティ製パッケージの Arch User Repository）を確認してみてください。[その他のパッケージ](17-other-packages.md) を参照してください。

オリジナルの `vi` エディタも最初から利用できます。ターミナルで `vi filename` を実行すればファイルを編集できます。

テーマのマッチングは `VSCode`、`Grok Build`、`VSCodium`、`Helix` に対応しています。

システム全体のデフォルトのエディタは _Setup > Defaults > Editor_ で設定できます。

## 環境

Omarchy は Omarchy メニュー（`Super + Space`）の _Install > Development_ セクションから、数多くの開発環境のセットアップに対応しています。もちろん _Ruby on Rails_ がありますし、JavaScript の主要な 3 つのランタイム（Node.js、Bun、Deno）もありますし、Laravel や Symfony のような人気の PHP フレームワークもあります。ああ、それに Go、Rust、Python、Java、Elixir（Phoenix 付き）、.NET、OCaml、Zig、Clojure、Scala もあります。実に幅広い選択肢です！

これらの環境の大半は [Mise](https://mise.jdx.dev/) で管理されます。これは、同じマシンにプログラミング言語の複数のバージョンをインストールして実行できるようにするツールです。Ruby 用の rbenv や rvm、Python 用の virtualenv のようなものですが、さまざまな環境で使えます。

たとえば Ruby を自分でインストールするには、`mise use -g ruby` を実行します。これで Ruby をインストールしつつ、グローバルなデフォルトとして設定できます。あるいは、プロジェクトに `.ruby-version` ファイルがあれば、そのプロジェクトのルートで `mise i` を実行するだけです。

Mise が管理するのは、_Install > Development_ からセットアップしたランタイム、または自分で `mise use` を使ってセットアップしたランタイムだけです。Omarchy が単独でそれを通じて何かをインストールすることはありません。`omarchy update` が Omarchy 全体と一緒にそれらを更新し、`mup` エイリアスは Mise で管理されるツールだけを更新します。

## プリインストールされた CLI ツール

`uv`、Node.js、`playwright-cli`（インストールされた Chrome を使ってエージェントがブラウザを操作するためのもの）はパッケージとしてインストールされており、`omarchy update` がシステムの他の部分と一緒に最新の状態に保ちます。[Hunk](https://github.com/modem-dev/hunk) と GitHub、Basecamp、Cloudflare、HEY の CLI は _Install > CLI_ でひとつ選ぶだけで使えますし、[コーディングエージェント](32-ai.md) は _Install > AI > CLI_ にあります。

## Docker

[Docker](https://www.docker.com/) については、ほとんど紹介は不要です。隔離されたコンテナを実行できるようにするもので、Omarchy は Docker 自体と [Docker Compose](https://docs.docker.com/compose/) を含め、Docker をうまく動かすために必要なものをすべてインストールします。

コマンドラインでは Docker は `sudo` で実行します。`sudo docker ps`、`sudo docker compose up` です。[Windows VM](24-windows-vm.md) のように Docker と連携するグラフィカルツールは、必要なときに認証を求めます。

それは、デフォルトではあなたのユーザーが `docker` グループに*入っていない*からです。このグループは事実上、パスワードなしの root です。グループ内のものは何でも `docker run -v /:/host` でマシンを乗っ取れてしまいます。そのため、あなたとして実行される悪意あるスクリプトや依存関係がひとつあるだけで、その他では root まであとコマンドひとつという状態になってしまうのです。

`sudo` なしで Docker を実行できる便利さが欲しく、そのトレードオフを理解しているなら、_Setup > Security > Sudoless Docker_ から有効にする（または `omarchy setup security sudoless docker` を実行する）ことで、警告の後に `docker` グループに追加されます。そうすれば、プレーンな `docker` と `d` エイリアスが `sudo` なしで使えるようになります。

Docker でのローカル開発用によく使われるデータベースは、Omarchy メニューの _Install > Development > Docker DB_ からセットアップできます。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) は `gh` です。ターミナルからリポジトリ、issue、pull request を操作するためのものです。_Setup > Git_ は、そこで GitHub にサインインすることを選ぶとこれをインストールします。コンピュータの名前と適切なスコープが入力された状態で GitHub の新しいトークンページを開くので、あとはトークンを生成して貼り戻すだけです。あるいは、_Install > CLI > GitHub_ から単独でインストールすることもできます。その後、`gh repo clone org/repo` でリポジトリをクローンできます。コマンドを調べるには `gh --help` を実行してください。

Git 自体を操作するための [Lazygit](29-tuis.md#lazygit) はプリインストールされています。
