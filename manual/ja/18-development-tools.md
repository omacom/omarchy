# 開発ツール

## 代替エディタ

Omarchy では、新規インストール時のデフォルトエディタとして Plain が付属し、[Neovim](https://neovim.io/) もプリインストールされていますが、もう少し一般的で馴染みのあるものがよければ、Omarchy Menu（`Super + Space`）を開いて _Install > Editor_ の選択肢を見てみてください。VSCode、Cursor、Zed、Sublime Text、Helix、Vim、Emacs が並んでいます。目的のものが見つからなければ _Install > Package_ を確認して Arch パッケージにないか探し、なければ _Install > AUR_ で AUR を確認してください。

オリジナルの `vi` エディタも最初から使えます。ターミナルでファイルを編集するには `vi filename` を実行します。

テーマの一致は `VSCode`、`Cursor`、`VSCodium`、`Helix` で提供されます。

システム全体のデフォルトエディタは `Setup > Defaults > Editor` で設定できます。

## 開発環境

Omarchy では、Omarchy Menu（`Super + Space`）の _Install > Development_ セクションから、実にさまざまな開発環境をセットアップできます。当然 _Ruby on Rails_ もありますし、JavaScript の主要な 3 つのランタイム（Node.js、Bun、Deno）や、Laravel や Symfony のような人気の PHP フレームワークもあります。そう、Go、Rust、Python、Java、Elixir（Phoenix 付き）、.NET、OCaml、Zig、Clojure、Scala もあります。実に幅広いラインナップです！

これらの環境の大半は [Mise](https://mise.jdx.dev/) で管理されます。同じマシンにプログラミング言語の複数バージョンをインストールして実行できるようにするツールです。Ruby 用の rbenv や rvm、Python 用の virtualenv のようなものですが、さまざまな環境で使えます。

例えば Ruby をインストールするには `mise use -g ruby` を実行します。これで Ruby のインストールとグローバルデフォルトへの設定の両方が行えます。または、プロジェクトに .ruby-version ファイルがある場合は、そのプロジェクトのルートで `mise i` を実行するだけです。

## インストール済みの CLI ツール

`uv`、Node.js、（インストール済みの Chrome を使ってエージェントがブラウザを操作するための）`playwright-cli` はパッケージとしてインストールされており、`omarchy update` でシステムの他の部分と一緒に最新状態に保たれます。[Hunk](https://github.com/modem-dev/hunk) と GitHub、Basecamp、Cloudflare、HEY の CLI は _Install > CLI_ で選んでインストールでき、[コーディングエージェント](17-ai.md) は _Install > AI > CLI_ にあります。

mise が管理するのは _Install > Development_ からセットアップしたランタイムだけです。Omarchy が勝手に mise 経由で何かをインストールすることはありません。`omarchy update` を実行すれば、Omarchy の他の部分と一緒にそれらも更新されます。`mup` エイリアスは mise が管理するツールだけを更新します。自分の設定に別のツールを追加するには `mise use -g <tool>` を使います。

## Docker

[Docker](https://www.docker.com/) については、改めて紹介するまでもないでしょう。隔離されたコンテナを実行できるもので、Omarchy には Docker 自体や [Docker Compose](https://docs.docker.com/compose/) を含め、それをうまく動かすのに必要なものがすべてインストールされます。

デフォルトでは、あなたのユーザーは `docker` グループに *入っていません*。そのグループは実質的にパスワードなしの root です。そのグループに属するものは何でも `docker run -v /:/host` を実行してマシンを乗っ取れるため、あなたとして実行されている不正なスクリプトや依存関係が 1 つあるだけで、あと 1 コマンドで root になれてしまうのです。そこで、コマンドラインでは Docker を `sudo` 付きで実行し（`sudo docker ps`、`sudo docker compose up`）、デーモンと通信するグラフィカルツール —— Windows VM —— は必要なときに認証を求めます。トレードオフを理解した上で、グループなしの手軽さを取り戻したい場合は、**Setup > Security > Sudoless Docker** から有効にする（または `omarchy-setup-security-sudoless-docker` を実行する）と、警告の後であなたが `docker` グループに追加されます。そうすれば、素の `docker` と `d` エイリアスが再び `sudo` なしで使えるようになります。

Omarchy メニューの _Install > Development > Docker DB_ を使えば、ローカル開発用の一般的なデータベースを Docker でセットアップできます。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) とは `gh` のことで、ターミナルからリポジトリ、issue、pull request を扱うためのものです。_Setup > Git_ では、そこで GitHub にサインインすることを選ぶとインストールされます。これを選ぶと、コンピュータの名前と適切なスコープが入力済みの状態で GitHub の新しいトークンページが開くので、あとはトークンを生成して貼り戻すだけです。単独でインストールする場合は _Install > CLI > GitHub_ からどうぞ。その後、`gh repo clone org/repo` でリポジトリをクローンできます。コマンドを調べるには `gh --help` を実行してください。

Git 自体を扱うための [Lazygit](https://github.com/jesseduffield/lazygit) はプリインストールされています。
