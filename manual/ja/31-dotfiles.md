# ドットファイル

Omarchy は主に `~/.config` にある、いわゆるドットファイルで設定します。それらは、あなたが変更するためのあなたのファイルとみなされます。`/usr/share/omarchy` にあるファイルは Omarchy 自体に属するものなので、手を加えるべきではありません。`/usr/share/omarchy` の何かを変更する必要がある場合は、代わりに `~/.config` で値を上書きすべきです。

重要な設定は、_Setup > Keyboard > Keybindings_、_Setup > Input_、_Setup > Config > [file]_ のように、Omarchy メニュー (`Super + Space`) から直接編集できます。この方法で編集すると、設定編集後に再起動が必要なプロセスは、エディタを閉じた後に自動的に再起動します (新規インストールでは Plain、4.6 より前にインストールしたマシンでは Neovim; _Setup > Defaults > Editor_ で変更できます)。

以下は `~/.config` にある重要なファイルと、それらが制御する内容の一覧です:

| ファイル | 目的 |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprland のメイン設定。Omarchy のデフォルトに加え、下記のあなたの上書きファイルを読み込みます。[Hyprland の設定について詳しく見る](https://wiki.hypr.land/Configuring/)。 |
| `~/.config/hypr/bindings.lua` | 独自のキーバインドと、デフォルトの上書き。 |
| `~/.config/hypr/monitors.lua` | 回転、追加モード、モニターをオフのままにするなど、モニターパネルでカバーできないモニター設定。 |
| `~/.config/hypr/input.lua` | キーボードレイアウト、マウス、トラックパッドの設定を制御します。 |
| `~/.config/hypr/looknfeel.lua` | 隙間、境界線、アニメーション、その他見た目を制御します。 |
| `~/.config/hypr/autostart.lua` | セッションと一緒に起動する追加プロセスを制御します。 |
| `~/.config/omarchy/shell.json` | バーの位置、レイアウト、ウィジェットのほか、スクリーンセーバー、ロック、アイドルのタイミングを含め、Omarchy シェルを制御します。 |
| `~/.config/foot/foot.ini` | ターミナルを制御します (foot がデフォルトです)。 |
| `~/.XCompose` | クイックアクセス絵文字と名前/メール補完を定義します。変更後は必ず `omarchy-restart-xcompose` を実行してください。 |

自分のセットアップを調整するために多くの変更を加えることになったら、これらのドットファイルをすべてバックアップしておくとよいでしょう。[Stow はそのための優れた方法です](https://www.youtube.com/watch?v=NoFiYOqnC4o)。

### セッションと一緒に自分のアプリを起動する

ログインするたびに何かを実行したい場合 — 同期デーモン、チャットアプリ、自作のスクリプトなど — は、`~/.config/hypr/autostart.lua` に入れます:

```lua
o.launch_on_start("my-service")
```

そのコマンドはセッションの一部として起動されるので、ログアウトするときにきちんとクリーンアップされます。

### システムイベントでスクリプトを実行する

Omarchy はいくつかのタイミングでフックを発火させ、そこに自分のスクリプトをぶら下げることができます。それらは `~/.config/omarchy/hooks/<event>.d/` にあり、イベントごとに 1 つのディレクトリがあり、イベントが発生すると、末尾が `.sample` でないその中のすべてのファイルが bash で実行されます:

| イベント | 実行されるタイミング |
| ----- | ------------ |
| `post-boot` | デスクトップが起動した直後 |
| `post-update` | `omarchy update` の終盤、パッケージ、マイグレーション、サービスの再起動の後、mise ツールの更新の前 |
| `pre-refresh-pacman` | `omarchy refresh pacman` がパッケージ設定を再同期した後、パッケージを更新する前; チャンネル切り替え時はその同じリフレッシュ手順の中で実行されます |
| `theme-set` | テーマ変更後 (テーマ名は `$1`) |
| `font-set` | フォント変更後 (フォント名は `$1`) |
| `battery-low` | バッテリーが少なくなったとき (パーセンテージは `$1`) |

`pre-refresh-pacman` フックは、パッケージトランザクションの前に実行されるため、カスタムリポジトリや `IgnorePkg` 行を置く場所です。どちらもあなたのユーザーとして実行されます。`post-update` は `omarchy update` の sudo 認証がまだ有効なうちに実行されるため、`sudo` を使うフックでもパスワードを再度求められません; `pre-refresh-pacman` は、`omarchy refresh pacman` 自体が sudo を使った直後に実行されます。

それらのディレクトリにはそれぞれ、フックの形を示す `.sample` ファイルがすでに入っています — 名前から `.sample` を外せば使えるようになります。別の場所で書いたスクリプトをインストールするには、`omarchy hook install post-boot ~/my-hook` を使います。これによりコピーされ、実行可能になります。

### 独自のメニュー項目を追加する

Omarchy メニュー (`Super + Space`) は、`~/.config/omarchy/extensions/omarchy-menu.jsonc` を編集することで独自の行を追加して拡張できます。項目はドット区切りの id でキー付けされ、その id がツリー内での配置を決めるため、`personal` はルートメニューに表示され、`personal.notes` はその内側に表示されます:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

既存の id を再利用すると、新しい行を追加する代わりにその行を上書きします。このファイルには、利用可能なすべてのフィールドがコメントとして文書化された状態で同梱されています。

### 独自のシェルエクスポート、関数、エイリアスを追加する

Omarchy には使いやすいエイリアスや便利な関数がたくさん同梱されていますが、自分用を追加したくなるのはごく普通のことです。エイリアス、関数、エクスポートはすべて `~/.bashrc` に追加してください。このファイルはアップデートで上書きされません。Omarchy のデフォルトを変更したい場合も、ここに安全に追加できます。

### デスクトップ用の環境変数を設定する

デスクトップセッションのエクスポートは `~/.config/uwsm/env.d/` に置きます。これらのファイルはデスクトップが起動する前に実行されるため、シェルのエラーでログイン画面に戻されてしまうことがあります。編集する間は、動作するターミナルを開いたままにしてください。上書きを無効にするには、`env.d` の外へ移動します。変更によってログインできなくなった場合は [ログインの復旧](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) を参照してください。

### Omarchy の内部ファイルを変更する

いいですか、これはあなたのコンピュータです。何をしても自由ですが、`/usr/share/omarchy` のファイルに直接変更を加えることはおすすめしません。それらは Omarchy の pacman パッケージに属しているため、変更は次のアップデートで単に上書きされてしまいます。代わりに、気に入らないデフォルト値は `~/.config/*` フォルダで上書きするほうがずっと良いです。

その方法で、デフォルトのキーバインドのような、ほぼすべてを変更できます。`~/.config/hypr/bindings.lua` を編集して、たとえば [Obsidian](https://obsidian.md/) を [Joplin](https://joplinapp.org/) に置き換えるだけです (`omarchy-pkg-add joplin-bin` でインストール):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` は既存のバインドを取り除いてから置き換えを追加します。起動ヘルパーやバインドオプションを含め、`o.bind` と同じ引数を取ります。バインドを追加するには `o.bind` を、置き換えずにバインドを削除するには `hl.unbind` を使います。

どうしても Omarchy の内部ファイルをハックしたいなら、_Update > Channel > Dev_ から dev チャンネルに切り替えてください。そうすると Omarchy は `~/omarchy` のソースコードの git チェックアウトにリンクされ、心ゆくまで自由に変更できます。あなたに指図する人間などここにはいません！

### すべての変更をリセットする

設定をぐちゃぐちゃにしてしまったら、Omarchy メニューの _Update > Config_ からいつでもデフォルトに戻すことができます。または `omarchy reinstall configs` を実行すればすべてリセットできます。
