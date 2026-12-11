# 設定ファイル（Dotfiles）

Omarchy のほぼすべてはプレーンテキストファイルで設定されており、セットアップを変更するとは、そのいずれかを編集することだ。Linux ではこれらを dotfiles と呼ぶ。ドットで始まる名前の隠しフォルダの中にあるからだ。知っておくべき場所は2つある：

- `~/.config` にはあなたのファイルがあり、あなたが変更するためのものだ。更新で触れられることはない。ただし、まれに更新で設定を元の状態に復元しなければならない場合があり、そのときはあなたのバージョンが `.bak.<timestamp>` ファイルとして隣に残される。
- `/usr/share/omarchy` には Omarchy 自身のデフォルトが入っている。これらは編集するな：Omarchy パッケージに属するものなので、あなたの変更は次の更新で単に上書きされる。デフォルトを変更するには、代わりに `~/.config` でその値を上書きすること。

最も簡単な入り方は Omarchy メニュー（`Super + Space`）だ：_Setup > Keyboard > Keybindings_、_Setup > Input_、_Setup > Config > [file]_ で主要な設定をエディタで開ける（新規インストールでは Plain、4.6 より前にインストールされたマシンでは Neovim；_Setup > Defaults > Editor_ で変更できる）。この方法でファイルを編集すると、再起動が必要なものは、エディタを閉じたときに自動で再起動される。

### 主要なファイル

| ファイル | 目的 |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprland のメイン設定。Omarchy のデフォルトと、以下のあなたの上書きファイルを読み込む。[Hyprland 設定について詳しく学ぶ](https://wiki.hypr.land/Configuring/)。 |
| `~/.config/hypr/bindings.lua` | あなた自身のホットキーと、デフォルトの上書き。 |
| `~/.config/hypr/monitors.lua` | モニターパネルでカバーできないモニター設定。回転、追加モード、モニターをオフのままにするなど。 |
| `~/.config/hypr/input.lua` | キーボードレイアウト、マウス、トラックパッドの設定を制御する。 |
| `~/.config/hypr/looknfeel.lua` | ギャップ、ボーダー、アニメーション、その他の見た目を制御する。 |
| `~/.config/hypr/autostart.lua` | セッションと一緒に起動する追加プロセスを制御する。 |
| `~/.config/omarchy/shell.json` | Omarchy シェルを制御する：バーの位置、レイアウト、ウィジェットに加え、スクリーンセーバー、ロック、アイドルのタイミング。 |
| `~/.config/foot/foot.ini` | ターミナルを制御する（foot がデフォルトだ）。 |
| `~/.XCompose` | クイックアクセス用の絵文字と、名前/メールの自動補完を定義する。変更後は必ず `omarchy restart xcompose` を実行すること。 |

自分のセットアップを調整するためにたくさん変更することになったら、これらの dotfiles をすべてバックアップしておくのがよい。[Stow はそのための優れた方法だ](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### デフォルトに戻す

設定をめちゃくちゃにしてしまったら、軽いものから思い切ったものまで、3段階の取り消しがある：

| 何を | 方法 | 何が起きるか |
| --- | --- | --- |
| 1つの設定 | Omarchy メニューの _Update > Config_ | 選んだ設定を Omarchy のデフォルトにリセットする |
| すべての設定 | `omarchy reinstall configs` | すべての設定をデフォルトにリセットする |
| 設定とパッケージ | `omarchy reinstall` | デフォルトの Omarchy パッケージをすべて再インストールし、stable チャンネルに切り替え（Apple Silicon では edge）、新しすぎるパッケージをダウングレードし、すべての設定ファイルをリセットする |

この3つはいずれも、リセット対象の設定に対するあなたの変更を上書きする。残したいものは先にコピーしておくこと。

問題が自分の編集ではなく更新によるものなら、代わりに[スナップショットにロールバック](48-system-snapshots.md)すること。

### ホットキーを変更する

デフォルトのホットキーのように、`~/.config` からほぼすべてのデフォルトを変更できる。`~/.config/hypr/bindings.lua` を編集して、たとえば [Obsidian](https://obsidian.md/) を [Joplin](https://joplinapp.org/) に置き換える（`omarchy pkg add joplin-bin` でインストールする）：

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` は既存のバインディングを削除してから置換を追加する。起動ヘルパーやバインディングオプションを含め、`o.bind` と同じ引数を取る。バインディングを追加するには `o.bind` を、置換せずに削除するには `hl.unbind` を使うこと。

### セッションと一緒に自分のアプリを起動する

ログインするたびに何かを実行したいなら、同期デーモン、チャットアプリ、自分のスクリプトなど、それを `~/.config/hypr/autostart.lua` に入れる：

```lua
o.launch_on_start("my-service")
```

これによりコマンドがセッションの一部として起動するので、再度ログアウトしたときにきちんとクリーンアップされる。

### 自分用の shell のエクスポート、関数、エイリアスを追加する

Omarchy には便利なエイリアスと役立つ関数がたくさん同梱されているが、自分用も追加したくなるのはごく普通のことだ。エイリアス、関数、エクスポートは `~/.bashrc` に追加すること。このファイルは更新で上書きされることはない。Omarchy のデフォルトのいずれかを変更したい場合も、ここで安全に行える。

### デスクトップ用の環境変数を設定する

ターミナルだけでなくデスクトップ全体に見せるべき変数は、`~/.config/uwsm/env.d/` 配下のファイルに置く（UWSM はデスクトップを起動するセッションマネージャーだ）。これらのファイルはデスクトップが起動する前に実行されるため、そのうちの1つで shell エラーが起きるとログイン画面に送り返されることがある。編集している間は、動作するターミナルを開いたままにしておくこと。上書きを無効にするには、`env.d` から外に出すこと。変更でログインできなくなったら、[ログインの復旧](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) を参照すること。

### 自分用のメニュー項目を追加する

Omarchy メニュー（`Super + Space`）は、`~/.config/omarchy/extensions/omarchy-menu.jsonc` を編集することで、自分の行で拡張できる。項目はドット区切りの id をキーとし、その id がツリー内での配置を決める。つまり `personal` はルートメニューに表示され、`personal.notes` はその内側に表示される：

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

既存の id を再利用すると、新しい行を追加する代わりに、その行を上書きする。このファイルには、利用可能なすべてのフィールドがコメントとして文書化されて同梱されている。

### システムイベントでスクリプトを実行する

Omarchy はいくつかのタイミングで hook を発火させ、そこに自分のスクリプトをぶら下げることができる。それらは `~/.config/omarchy/hooks/<event>.d/` にあり、イベントごとに1つのディレクトリがあり、`.sample` で終わらないその中のすべてのファイルは、そのイベントが発生したときに、あなたのユーザーとして bash で実行される：

| イベント | 実行タイミング |
| ----- | ------------ |
| `post-boot` | デスクトップが起動した直後 |
| `post-update` | `omarchy update` の終わり近く、パッケージ、マイグレーション、サービスの再起動の後、mise ツールが更新される前 |
| `pre-refresh-pacman` | `omarchy refresh pacman` がパッケージ設定を再同期した後、パッケージを更新する前；チャンネル切り替えはその同じ更新ステップ中にこれを実行する |
| `theme-set` | テーマ変更の後（テーマ名は `$1`） |
| `font-set` | フォント変更の後（フォント名は `$1`） |
| `battery-low` | バッテリーが少なくなったとき（パーセンテージは `$1`） |

それらのディレクトリにはそれぞれ、hook の形を示す `.sample` ファイルがすでに入っている。名前から `.sample` を外せば使えるようになる。別の場所で書いたスクリプトをインストールするには、`omarchy hook install post-boot ~/my-hook` を使うこと。これによりコピーされ、実行可能になる。

パッケージ hook に関する注意が2つ：

- `pre-refresh-pacman` はカスタムリポジトリや `IgnorePkg` 行を置く場所だ。パッケージのトランザクションの前に実行されるからだ。
- `sudo` を使う hook は、再びパスワードを求めることはない：`post-update` は `omarchy update` の sudo 認証がまだ有効な間に実行され、`pre-refresh-pacman` は `omarchy refresh pacman` が自ら sudo を使った直後に実行される。

### Omarchy 自体をハックする

いいか、これはあなたのコンピューターだ。好きなように何でもできる。だが、どうしても Omarchy の内部ファイルを変更したいなら、`/usr/share/omarchy` は編集するな。代わりに _Update > Channel > Dev_ から dev チャンネルに切り替えること。そうすると Omarchy は `~/omarchy` にあるソースコードの git チェックアウトにリンクされ、心ゆくまで自由に変更できる。ここであなたに何をすべきかなんて言う奴は誰もいない！
