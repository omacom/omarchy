# 開発ツール

Omarchy はプログラミングのために作られています。この章では、すでにインストールされているか、Omarchy メニューでひとつ選ぶだけですぐ使えるエディタ、言語環境、Docker、そして Git ツールについて説明します。

## その他のエディタ

Omarchy の新規インストールではデフォルトエディタとして [Plain](20-guis.md#plain) が付属し、[Neovim](30-neovim.md) もプリインストールされていますが、もう少し定番で馴染みのあるものがよければ、Omarchy メニュー (`Super + Space`) を開いて、_Install > Editor_ にある選択肢を見てみてください: VSCode、Grok Build（旧 Cursor）、Zed、Sublime Text、Helix、Vim、そして Emacs です。

探しているものが見つからなければ、_Install > Package_ でその Arch パッケージがあるか確認し、それでもなければ _Install > AUR_ を試して、コミュニティが作成したパッケージのリポジトリである AUR、Arch User Repository を確認してください。[その他のパッケージ](17-other-packages.md) を参照してください。

オリジナルの `vi` エディタもそのまま使えます。ターミナルで `vi filename` を実行すればファイルを編集できます。

`VSCode`、`Grok Build`、`VSCodium`、そして `Helix` ではテーマのマッチングが提供されます。

システム全体のデフォルトエディタは _Setup > Defaults > Editor_ で設定できます。

## 環境

Omarchy は Omarchy メニュー (`Super + Space`) の _Install > Development_ セクションから、非常に多くの開発環境のセットアップに対応しています。もちろん _Ruby on Rails_ がありますし、JavaScript の主要な 3 つのランタイム（Node.js、Bun、Deno）や、Laravel や Symfony といった人気の PHP フレームワークもあります。ああ、それに Go、Rust、Python、Java、Elixir（Phoenix 付き）、.NET、OCaml、Zig、Clojure、そして Scala もあります。実に幅広い選択肢です！

これらの環境の大半は [Mise](https://mise.jdx.dev/) で管理されます。これは、同じマシン上にプログラミング言語の複数のバージョンをインストールして実行できるツールです。Ruby 用の rbenv や rvm、Python 用の virtualenv のようなものですが、さまざまな環境に対応しています。

たとえば Ruby を自分でインストールするには、`mise use -g ruby` を実行します。これで Ruby がインストールされ、グローバルなデフォルトとして設定されます。あるいは、プロジェクトに `.ruby-version` ファイルがある場合は、そのプロジェクトのルートで `mise i` を実行するだけです。

Mise が管理するのは、_Install > Development_ から自分でセットアップしたランタイム、または `mise use` で自分でセットアップしたランタイムだけです。Omarchy が勝手に何かを Mise 経由でインストールすることはありません。`omarchy update` で Omarchy の他の部分と一緒にそれらも更新され、`mup` エイリアスは Mise で管理されるツールだけを更新します。

## プリインストールされた CLI ツール

`uv`、Node.js、そして `playwright-cli`（インストールされている Chrome を使ってエージェントがブラウザを操作するためのもの）はパッケージとしてインストールされており、`omarchy update` でシステムの他の部分と一緒に最新に保たれます。[Hunk](https://github.com/modem-dev/hunk) と GitHub、Basecamp、Cloudflare、HEY の CLI は _Install > CLI_ でひとつ選ぶだけ、[コーディングエージェント](32-ai.md) は _Install > AI > CLI_ でひとつ選ぶだけですぐ使えます。

## Docker

[Docker](https://www.docker.com/) の紹介はほとんど不要でしょう。隔離されたコンテナを実行できるようにするもので、Omarchy は Docker 自体と [Docker Compose](https://docs.docker.com/compose/) を含め、Docker をうまく動かすために必要なものをすべてインストールします。

コマンドラインでは Docker を `sudo` で実行します: `sudo docker ps`、`sudo docker compose up` です。[Windows VM](24-windows-vm.md) のように Docker と通信するグラフィカルツールは、必要なときに認可を求めます。

これは、デフォルトではあなたのユーザーが `docker` グループに*入っていない*ためです。そのグループは事実上、パスワードなしの root です: グループ内のものなら `docker run -v /:/host` を実行してマシンを乗っ取ることができるため、あなたとして実行される不正なスクリプトや依存関係がひとつあるだけで、root まであとコマンドひとつ、ということになりかねません。

`sudo` なしで Docker を実行する便利さがほしいので、そのトレードオフを理解している場合は、_Setup > Security > Sudoless Docker_ から有効にする（または `omarchy security sudoless docker` を実行する）ことで有効化できます。警告の後にあなたが `docker` グループに追加されます。そうすれば、プレーンな `docker` と `d` エイリアスが `sudo` なしで動作します。

ローカル開発でよく使うデータベースは、Omarchy メニューの _Install > Development > Docker DB_ を使って Docker にセットアップできます。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) は `gh` で、ターミナルからリポジトリ、issue、pull request を扱うためのものです。_Setup > Git_ で GitHub にサインインすることを選ぶと、そこからインストールされます: コンピュータの名前と適切なスコープが入力済みの状態で GitHub の新しいトークンページが開くので、トークンを生成して貼り戻すだけで済みます。あるいは、_Install > CLI > GitHub_ から単体でインストールすることもできます。そして `gh repo clone org/repo` でリポジトリを clone できます。そのコマンドを調べるには `gh --help` を実行してください。

Git 自体を扱うための [Lazygit](29-tuis.md#lazygit) はプリインストールされています。
