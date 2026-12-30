# トグル、アイドル、そしてスクリーンセーバー

日常的に変えるものの多くは、本当の意味での設定ではない。1時間だけオンにして、またオフに戻すモードだ。遅くまで作業するときのナイトライト、プレゼン中の通知ミュート、何かを見ている間ずっと起きたままにする、といったものだ。Omarchy はこれらをトグルと呼び、すべて同じように動作する。ホットキー、メニュー項目、コマンドが、すべて同じスイッチを操作する。

この章では、席を離れたときに起きることも扱う。スクリーンセーバー、アイドル時のロック、そしてロック画面だ。

### トグルメニュー

`Super + Ctrl + O` で _Trigger > Toggle_ を直接開く。Omarchy メニュー（`Super + Space`）からたどって行くこともできる。デスクトップの見た目に関するスイッチは、その隣の _Appearance_ にある。

ターミナルからは、同じスイッチを `omarchy toggle <thing>` で操作できる。`omarchy toggle` を単独で実行すると、グループ全体が表示される。

| トグル | ホットキー | コマンド |
| ------ | ------ | ------- |
| ナイトライト | — | `omarchy toggle nightlight` |
| 通知をミュート | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| スリープ防止（アイドル時のロックなし） | `Super + Ctrl + I` | `omarchy toggle idle` |
| クラッシュキャプチャ | — | `omarchy toggle crash-capture` |
| スクリーンセーバー | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) テーマ同期 | — | `omarchy toggle theme sync` |
| トップバー | `Super + Shift + Space` | `omarchy toggle bar` |
| フルスクリーンデスクトップ（バーなし、ギャップなし） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| アニメーション、ぼかし、シャドウ | — | `omarchy toggle animations` |
| タッチパッド | `Touchpad Toggle` キー | `omarchy device touchpad` |
| タッチスクリーン | — | `omarchy device touchscreen` |
| サスペンド | — | `omarchy toggle suspend` |
| ハイブリッド GPU | — | `omarchy device gpu hybrid` |

タッチパッド、タッチスクリーン、ハイブリッド GPU のスイッチは、Toggle ではなく _Trigger > Hardware_（`Super + Ctrl + H`）にある。そのハードウェアが実際に存在する場合にのみ表示されるためだ。オフにしたタッチパッドやタッチスクリーンは、再起動後もオフのままになる。

_Appearance_ にはトップバー（_Menu Bar_ の下）とアニメーションがあり、`omarchy toggle` コマンドではないが同じように動作するものもいくつか入っている。トップバーに表示するバッテリー残量のパーセンテージ、デフォルトのワークスペースレイアウト、そして _Windows_ の下にある、ウィンドウのギャップ（`Super + Shift + Backspace`）と 1ウィンドウ時の正方形のアスペクト比（`Super + Ctrl + Backspace`）だ。

デスクトップに描画に使える GPU がなく、代わりに CPU で描画しなければならない場合、たとえばまだ GPU がサポートされていない Mac、ほとんどの仮想マシン、グラフィックドライバーが読み込めなかった場合などには、Omarchy はそのセッションではアニメーション、ぼかし、シャドウをオフにし、通知で一度だけそのことを知らせる。_Appearance > Animations On_ で元に戻すことができ、Omarchy は後のセッションでもそれを覚えている。

スクリプトからトグルを確認するには、`omarchy toggle enabled` を使う。これは終了コードで答える。

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

ほとんどのトグルは、`~/.local/state/omarchy/toggles/` の下にあるフラグファイルだ。フラグはオフの状態にちなんで名付けられている（`screensaver-off`、`suspend-off`、`bar-off`）ため、ファイルが存在することは、その機能が無効になっていることを意味する。

### トップバーのインジケーター

モードがオンになると、時計の隣にあるトップバー中央に小さなグリフが表示される。クリックすると、そのモードをオフに戻せる。各インジケーターの意味と、常時表示させ続ける方法については、[インジケーター](09-the-top-bar.md#indicators) を参照すること。

### ナイトライト

ナイトライトは画面を 4000K まで温かくし、もう一度トグルすると 6500K に戻る。トグルメニュー（`Super + Ctrl + O`）から、または `omarchy toggle nightlight` で切り替える。これは hyprsunset というプログラムが駆動しており、まだ実行されていない場合はトグルが起動してくれる。

デフォルトでは、温かくしてほしいと言うまで画面には手が加わらない。時刻で切り替わる方がいい場合は、_Setup > Config > Hyprsunset_ を開き、プロファイルを時刻プロファイルに置き換える。

```
profile {
    time = 20:00
    temperature = 4000
}
```

そのうえで、`~/.config/hypr/autostart.lua` に `o.launch_on_start("hyprsunset")` を追加して、ログイン時に hyprsunset を起動する。トグルが使う 4000K/6500K の組み合わせは固定されているため、別の温度にしたい場合も _Setup > Config > Hyprsunset_ が設定場所になる。

### 通知ミュート

`Super + Ctrl + Alt + ,` で通知がミュートされ、オンになっている間はトップバーにバツ印の付いたベルインジケーターが表示される。何も失われない。ミュートされた通知は保留され、`Super + Shift + Alt + ,` で直近の数件が再び画面に表示される。何が引き続き通過するかについては、[通知のミュート](12-notices.md#silencing-notifications) を参照すること。

### アイドル

マシンの使用をやめると、2分半後にスクリーンセーバーが始まり、5分後に画面がロックされる。そのタイミングは、`~/.config/omarchy/shell.json` のトップレベルの `idle` ブロックにある。

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

どちらの数値も、アイドル状態になってからの秒数であり、互いを起点とした秒数ではない。そのためデフォルトでは、スクリーンセーバーが実行されたかどうかに関係なく、5分でロック画面が引き継ぐ。ファイルを保存すると、シェルはすぐに新しいタイミングを取り込む。

ロックの期限が来る前にスクリーンセーバーを解除すると、それはアクティビティとして数えられ、保留中だったロックはキャンセルされる。ちょっとマシンをのぞいただけでロックアウトされることはない。

アイドル時のロックを完全に止めるには、`Super + Ctrl + I`（または `omarchy toggle idle`）でスリープ防止をオンに切り替える。するとトップバーにコーヒーカップのインジケーターが現れる。長いプレゼンや、見守りたいビルドの前にはこれを押しておくといい。もう一度押すと通常に戻る。スクリプトから必要な場合は、`omarchy toggle idle status` で現在の状態を JSON として出力できる。

これは電源ではなく、ロックとスクリーンセーバーに関する話だ。サスペンドとハイバネーションには、[システムスリープ](37-system-sleep.md) で別途設定がある。

### スクリーンセーバー

Omarchy のスクリーンセーバーは、ランダムなテキストエフェクトの中を流れる ASCII アートで、モニターごとに 1 インスタンスが動作する。キー、クリック、スクロール、マウスの動きのいずれでも閉じる。

_System > Screensaver_ からオンデマンドで起動でき（`Super + Esc` で System メニューが開く）、アイドル時のスクリーンセーバーをオフにしていても強制的に表示される。デフォルトでは専用のホットキーはない。

`omarchy toggle screensaver` はアイドル時のものをオフにする。作業中から直接ロック状態に移りたい場合に使う。

描かれるロゴは _Appearance > Branding > Screensaver_ で変更できる。png または svg をアップロードすると、Omarchy が ASCII に変換する。[ブランディング](42-branding.md) を参照すること。

その 1 つは Terminal Effects と呼ばれ、デフォルトだが、それだけではない。_Appearance > Screensaver_ で _Medusa_ を選ぶと、テーマの色で、光に向かって泳ぐ半透明のクラゲが表示される。1つを選ぶとすぐに表示される。

リストの下にある _Install_ では、git リポジトリから追加できる（`omarchy screensaver install <url>`）。自分のものをいくつか持つようになると、_Update_ と _Remove_ も表示される。あるいは、エージェントにゼロから作らせることもできる。空飛ぶトースター、星空、懐かしく思い出すものなら何でも頼めば、omarchy-make-screensaver スキルがそこから引き継いでくれる。他の人が作ったスクリーンセーバーは、[プラグイン](46-shell-plugins.md) と同様に、あなたのマシン上で実行されるコードなので、信頼できる人からインストールすること。ほとんどの仮想マシンのように、描画に使える GPU がないマシンでは、Omarchy は何を選んでいても Terminal Effects を表示する。

### ロック画面

`Super + Ctrl + L` でマシンをロックする。これにより Omarchy シェルからロック画面が実行され、ディスプレイが消え、キーボードレイアウトが最初のものにリセットされて間違ったアルファベットでパスワードを入力することがなくなり、実行中の場合は 1Password もついでにロックされる。

ロック画面はパスワードを受け付け、一度設定しておけば指紋も受け付ける。その点や、その他の認証方法については、[ハードウェア認証](38-hardware-authentication.md) で扱っている。

`omarchy lock screen layout` で見た目を選ぶ。パスワード欄のみの `field`、その上に大きな時計を表示する `clock`、隅に小さな時計を表示する `corner`、ドライブのロックを解除するのと同じ画面の `splash` だ。`omarchy lock screen blur off` で壁紙は鮮明なままになり、`omarchy-shell lock preview` でロックせずに結果を表示できる。テーマによっては独自のロック画面を持っているものがあり、次のテーマに切り替えるとあなたのものに戻る。その上に別の見た目を選んだ場合、`omarchy lock screen layout theme` でテーマのものに戻る。
