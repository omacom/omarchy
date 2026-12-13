# 設定ファイル（Dotfiles）

Omarchy のほぼすべてはプレーンテキストファイルで設定されており、自分のセットアップを変更するとは、そのうちの1つを編集することだ。Linux ではこれを dotfiles と呼ぶ。ドットで始まる名前の隠しフォルダの中にあるからだ。知っておくべき場所は2つある:

- `~/.config` にはあなたのファイルがあり、あなたの変更のためのものだ。更新でこれらに手が入ることはない。ただし、まれに更新で設定を元の状態に戻さなければならない場合があり、そのときはあなたのバージョンが `.bak.<timestamp>` ファイルとして隣に残される。
- `/usr/share/omarchy` には Omarchy 自身のデフォルトがある。これらは編集するな: Omarchy パッケージに属するものなので、あなたの変更は次の更新で単に上書きされる。デフォルトを変更するには、代わりに `~/.config` でその値を上書きすること。

最も簡単な入り口は Omarchy メニュー（`Super + Space`）だ: _Setup > Keyboard > Keybindings_、_Setup > Input_、_Setup > Config > [file]_ で、主要な設定をエディタで開ける（新規インストールでは Plain、4.6 より前にインストールしたマシンでは Neovim; _Setup > Defaults > Editor_ で変更できる）。この方法でファイルを編集すると、再起動が必要なものは、エディタを閉じたときに自動で再起動される。

### 主要なファイル

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprland のメイン設定。Omarchy のデフォルトと、以下のあなたの上書きファイルを読み込む。[Hyprland の設定について詳しく見る](https://wiki.hypr.land/Configuring/)。  |
| `~/.config/hypr/bindings.lua` | あなた自身のホットキーと、デフォルトの上書き。 |
| `~/.config/hypr/monitors.lua` | 回転、追加のモード、モニタをオフのままにするなど、モニタパネルで扱えないモニタ設定。 |
| `~/.config/hypr/input.lua` | キーボードレイアウト、マウス、トラックパッドの設定を制御する。 |
| `~/.config/hypr/looknfeel.lua` | ギャップ、境界線、アニメーション、その他の見た目を制御する。 |
| `~/.config/hypr/autostart.lua` | セッションと一緒に起動する追加のプロセスを制御する。 |
| `~/.config/omarchy/shell.json` | Omarchy シェルを制御する: バーの位置、レイアウト、ウィジェットに加え、スクリーンセーバー、ロック、アイドルのタイミング。 |
| `~/.config/foot/foot.ini` | ターミナルを制御する（foot がデフォルト）。 |
| `~/.XCompose` | クイックアクセス用の絵文字と、名前とメールアドレスの自動補完を定義する。変更後は必ず `omarchy restart xcompose` を実行すること。 |

最終的に自分のセットアップを調整するために多くの変更を加えるようになったら、これらすべての dotfiles をバックアップしておくのがよい。[Stow はそのための優れた方法だ](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### デフォルトに戻す

設定をめちゃくちゃにしてしまった場合、軽いものから drastic なものまで、3段階の取り消しがある:

| What | How | What it does |
| --- | --- | --- |
| 設定1つ | Omarchy メニューの _Update > Config_ | 選んだ設定を Omarchy のデフォルトに戻す |
| すべての設定 | `omarchy reinstall configs` | すべての設定をデフォルトに戻す |
| 設定とパッケージ | `omarchy reinstall` | デフォルトの Omarchy パッケージをすべて再インストールし、安定チャンネルに戻し（Apple Silicon では edge）、新しすぎるパッケージをダウングレードし、すべての設定ファイルをリセットする |

3つとも、リセット対象の設定に対するあなた自身の変更を上書きするので、残しておきたいものは先にコピーしておくこと。

問題があなた自身の編集ではなく更新に起因する場合は、代わりに[スナップショットへロールバック](48-system-snapshots.md)すること。

### ホットキーを変更する

デフォルトのホットキーのように、`~/.config` からほぼすべてのデフォルトを変更できる。たとえば [Obsidian](https://obsidian.md/) を [Joplin](https://joplinapp.org/) に置き換えるには（`omarchy pkg add joplin-bin` でインストール）、`~/.config/hypr/bindings.lua` を編集する:

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` は、既存のバインディングを削除してから置き換えを追加する。起動ヘルパーやバインディングオプションを含め、`o.bind` と同じ引数を取る。バインディングを追加するには `o.bind` を使い、置き換えずに削除するには `hl.unbind` を使う。

### セッションと一緒に自分のアプリを起動する

同期デーモン、チャットアプリ、自分のスクリプトなど、ログインするたびに実行したいものがある場合は、`~/.config/hypr/autostart.lua` に入れる:

```lua
o.launch_on_start("my-service")
```

これでコマンドがセッションの一部として起動するので、再度ログアウトしたときに適切にクリーンアップされる。

### 自分用のシェルのエクスポート、関数、エイリアスを追加する

Omarchy には人間工学的なエイリアスや便利な関数がたくさん同梱されているが、自分用にも追加したくなることはごく普通だ。エイリアス、関数、エクスポートは `~/.bashrc` に追加する。このファイルは更新で上書きされない。Omarchy のデフォルトのいずれかを変更したい場合も、ここで安全に行える。

### デスクトップ用の環境変数を設定する

グラフィカルアプリを含め、デスクトップ全体から見えるべき変数は、`~/.config/uwsm/env.d/` 配下のファイルに属する。Omarchy のセッションヘルパーは、Hyprland を起動する前にこれらの Bash ファイルを読み込む。編集中は動作するターミナルを開いたままにしておくこと。上書きを無効にするには、`env.d` の外へ移動する。変更によってログインできなくなった場合は、[ログインの復旧](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen)を参照すること。

### 自分用のメニュー項目を追加する

Omarchy メニュー（`Super + Space`）は、`~/.config/omarchy/extensions/omarchy-menu.jsonc` を編集することで、自分の行で拡張できる。項目はドットで区切られた id をキーとし、その id がツリー内での配置を決める。つまり、`personal` はルートメニューに表示され、`personal.notes` はその内側に表示される:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

既存の id を再利用すると、新しい行を追加する代わりにその行を上書きする。このファイルには、利用できるすべてのフィールドがコメントとして文書化されて同梱されている。

### システムイベントでスクリプトを実行する

Omarchy はいくつかのタイミングでフックを発火させ、そこに自分のスクリプトをぶら下げることができる。それらは `~/.config/omarchy/hooks/<event>.d/` にあり、イベントごとに1つのディレクトリがあり、その中にある `.sample` で終わらないすべてのファイルが、イベント発生時に bash で、あなたのユーザーとして実行される:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | デスクトップが起動した直後 |
| `post-update` | `omarchy update` の終わり近く、パッケージ、マイグレーション、サービスの再起動の後、mise ツールが更新される前 |
| `pre-refresh-pacman` | `omarchy refresh pacman` がパッケージ設定を再同期した後、パッケージを更新する前; チャンネル切り替えも同じ更新ステップの中でこれを実行する |
| `theme-set` | テーマ変更の後（テーマ名は `$1`） |
| `font-set` | フォント変更の後（フォント名は `$1`） |
| `battery-low` | バッテリーが少なくなったとき（パーセンテージは `$1`） |

これらのディレクトリにはそれぞれ、フックの形を示す `.sample` ファイルがすでに入っている。名前から `.sample` を外せば、実際に動作するようになる。別の場所で書いたスクリプトをインストールするには、`omarchy hook install post-boot ~/my-hook` を使う。これでコピーされ、実行可能になる。

パッケージフックに関する注意が2つある:

- `pre-refresh-pacman` は、パッケージトランザクションの前に実行されるため、カスタムリポジトリや `IgnorePkg` の行を置く場所だ。
- `sudo` を使うフックでパスワードを再度求められることはない: `post-update` は `omarchy update` の sudo 認証がまだ有効な間に実行され、`pre-refresh-pacman` は `omarchy refresh pacman` が sudo 自体を使った直後に実行される。

### Omarchy 自体をハックする

いいか、これはあなたのコンピュータだ。好きなように何でもできる。だが、どうしても Omarchy の内部ファイルを変更したいなら、`/usr/share/omarchy` を編集するな。代わりに _Update > Channel > Dev_ から dev チャンネルに切り替えること。そうすると Omarchy は `~/omarchy` にあるソースコードの git チェックアウトにリンクされ、心ゆくまで自由に変更できる。ここであなたに指図する者は誰もいない！
