# 開発ツール

## 代替エディター

Omarchy の新規インストールでは Plain がデフォルトのエディターとして同梱され、[Neovim](https://neovim.io/) がプリインストールされていますが、もう少し主流で馴染みのあるものがよければ、Omarchy Menu（`Super + Space`）を開いて、_Install > Editor_ の下にある選択肢を見てみてください。VSCode、Grok Build（旧 Cursor）、Zed、Sublime Text、Helix、Vim、Emacs が並んでいます。お探しのものが見つからなければ、_Install > Package_ を確認して、Arch パッケージにないか見てみてください（なければ、_Install > AUR_ で AUR を確認してみてください）。

オリジナルの `vi` エディターも、すぐに使える状態で入っています。ターミナルでファイルを編集するには `vi filename` を実行してください。

`VSCode`、`Grok Build`、`VSCodium`、`Helix` については、テーマのマッチングが提供されています。

システム全体のデフォルトのエディターは `Setup > Defaults > Editor` で設定できます。

## 環境

Omarchy では、Omarchy Menu（`Super + Space`）の _Install > Development_ セクションから、実にさまざまな開発環境をセットアップできます。もちろん _Ruby on Rails_ がありますし、JavaScript の主要な 3 つのランタイム（Node.js、Bun、Deno）もありますし、Laravel や Symfony といった人気のある PHP フレームワークもあります。ああ、それに Go、Rust、Python、Java、Elixir（Phoenix 付き）、.NET、OCaml、Zig、Clojure、Scala もあります。実に幅広いラインナップです！

これらの環境の大半は [Mise](https://mise.jdx.dev/) で管理されています。これは、同じマシン上にプログラミング言語の複数のバージョンをインストールして実行できるツールです。Ruby 用の rbenv や rvm、Python 用の virtualenv のようなものですが、さまざまな環境に対応しています。

たとえば Ruby をインストールするには `mise use -g ruby` を実行します。これで Ruby をインストールすると同時に、グローバルのデフォルトとして設定されます。あるいは、プロジェクトに .ruby-version ファイルがあれば、そのプロジェクトのルートで `mise i` を実行するだけでもかまいません。

## プリインストールされた CLI ツール

`uv`、Node.js、`playwright-cli`（インストール済みの Chrome を使ってエージェントがブラウザーを操作するためのもの）はパッケージとしてインストールされており、`omarchy update` でシステムの他部分と一緒に最新の状態に保たれます。[Hunk](https://github.com/modem-dev/hunk) と GitHub、Basecamp、Cloudflare、HEY の CLI は _Install > CLI_ で選ぶだけですぐに入手でき、[コーディングエージェント](17-ai.md) は _Install > AI > CLI_ の下にあります。

mise が管理するのは、_Install > Development_ からあなたがセットアップしたランタイムだけです。Omarchy が mise 経由で勝手に何かをインストールすることはありません。`omarchy update` を実行すれば、Omarchy の他部分と一緒にそれらも更新されます。`mup` エイリアスは mise 管理下のツールだけを更新します。自分の設定に別のツールを追加するには、`mise use -g <tool>` を使ってください。

## Docker

[Docker](https://www.docker.com/) の紹介はほとんど不要でしょう。隔離されたコンテナーを実行できるもので、Omarchy には Docker 本体や [Docker Compose](https://docs.docker.com/compose/) を含め、それをうまく動かすのに必要なものがすべてインストールされています。

デフォルトでは、あなたのユーザーは `docker` グループに*入っていません*。そのグループは事実上、パスワードなしの root です。そのグループに入っているものは何でも `docker run -v /:/host` を実行してマシンを乗っ取れます。そのため、そうでなければ、あなたとして実行されている悪意のあるスクリプトや依存関係が一つあるだけで、あとコマンド一つで root になってしまいます。ですからコマンドラインでは Docker を `sudo` で実行し（`sudo docker ps`、`sudo docker compose up`）、デーモンと通信するグラフィカルツール ― Windows VM など ― は必要なときに認証を求めます。グループに入らないセットアップの便利さを戻したい、そのトレードオフを理解しているという場合は、**Setup > Security > Sudoless Docker** から有効化してください（または `omarchy-setup-security-sudoless-docker` を実行してください）。警告が表示されたうえで、あなたが `docker` グループに追加されます。そうすれば、素の `docker` と `d` エイリアスが再び `sudo` なしで使えるようになります。

ローカル開発向けのよくあるデータベースを Docker でセットアップするには、Omarchy メニューの _Install > Development > Docker DB_ を使ってください。

## GitHub CLI

[GitHub CLI](https://cli.github.com/) は `gh` のことで、ターミナルからリポジトリー、issue、プルリクエストを扱うためのものです。_Setup > Git_ で GitHub にサインインを選ぶと、そこでインストールされます。GitHub の新しいトークンページが開いて、あなたのコンピューター名と適切なスコープがあらかじめ入力されているので、あとはトークンを生成して貼り戻すだけです。あるいは _Install > CLI > GitHub_ から単独でインストールすることもできます。そうしたら `gh repo clone org/repo` でリポジトリーをクローンできます。コマンドを調べるには `gh --help` を実行してください。

[Lazygit](https://github.com/jesseduffield/lazygit) は、Git 自体を扱うためにプリインストールされています。
