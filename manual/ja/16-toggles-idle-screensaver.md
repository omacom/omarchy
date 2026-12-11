# トグル、アイドル、スクリーンセーバー

日々変更するものの多くは、実際には設定ではありません。1時間だけオンにして、またオフに戻すモードです。遅くまで作業しているときのナイトライト、プレゼンテーション中の通知ミュート、何かを見ている間にスリープさせない、といったものです。Omarchy はこれらをトグルと呼び、すべて同じ仕組みで動作します。ホットキー、メニュー項目、コマンドが、すべて同じスイッチを操作します。

この章では、席を外したときに起こることも扱います。スクリーンセーバー、アイドルロック、ロック画面です。

### トグルメニュー

`Super + Ctrl + O` で _Trigger > Toggle_ を直接開くか、Omarchy メニュー（`Super + Space`）からたどることもできます。デスクトップの見た目に関するスイッチは、その隣の _Appearance_ にあります。

ターミナルからは、同じスイッチを `omarchy toggle <thing>` で操作できます。`omarchy toggle` を単独で実行すると、グループ全体を確認できます。

| トグル | ホットキー | コマンド |
| ------ | ------ | ------- |
| ナイトライト | — | `omarchy toggle nightlight` |
| 通知をミュート | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| スリープ防止（アイドルロックなし） | `Super + Ctrl + I` | `omarchy toggle idle` |
| クラッシュキャプチャ | — | `omarchy toggle crash-capture` |
| スクリーンセーバー | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) テーマ同期 | — | `omarchy toggle theme sync` |
| トップバー | `Super + Shift + Space` | `omarchy toggle bar` |
| フルスクリーンデスクトップ（バーなし、ギャップなし） | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| アニメーション、ぼかし、影 | — | `omarchy toggle animations` |
| タッチパッド | `Touchpad Toggle` キー | `omarchy device touchpad` |
| タッチスクリーン | — | `omarchy device touchscreen` |
| サスペンド | — | `omarchy toggle suspend` |
| ハイブリッド GPU | — | `omarchy device gpu hybrid` |

タッチパッド、タッチスクリーン、ハイブリッド GPU のスイッチは Toggle ではなく _Trigger > Hardware_（`Super + Ctrl + H`）にあります。対象のハードウェアがある場合にだけ表示されるからです。オフにしたタッチパッドやタッチスクリーンは、再起動後もオフのままになります。

_Appearance_ にはトップバー（_Menu Bar_ の下）とアニメーションに加え、`omarchy toggle` コマンドではないものの同じように動作するいくつかの項目があります。トップバーへのバッテリー残量パーセンテージ表示、デフォルトのワークスペースレイアウト、そして _Windows_ の下にあるウィンドウのギャップ（`Super + Shift + Backspace`）と 1 ウィンドウ時の正方形アスペクト（`Super + Ctrl + Backspace`）です。

描画に使える GPU がデスクトップになく、代わりに CPU で描画しなければならない場合、たとえば GPU がまだサポートされていない Mac、ほとんどの仮想マシン、グラフィックスドライバーが読み込めなかった場合などには、Omarchy はそのセッションのアニメーション、ぼかし、影をオフにし、そのことを一度だけ通知で知らせます。_Appearance > Animations On_ で元に戻せます。Omarchy はそれを以降のセッションでも覚えています。

スクリプトからトグルを確認するには、終了コードで答える `omarchy toggle enabled` を使います。

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

ほとんどのトグルは、`~/.local/state/omarchy/toggles/` の下にあるフラグファイルです。フラグはオフの状態で名付けられているため（`screensaver-off`、`suspend-off`、`bar-off`）、ファイルが存在すれば、その機能は無効になっています。

### トップバーのインジケーター

モードがオンになると、時計の隣、トップバーの中央に小さなグリフが表示されます。クリックすると、そのモードをオフに戻せます。各インジケーターの意味と、常時表示し続ける方法については、[インジケーター](09-the-top-bar.md#indicators) を参照してください。

### ナイトライト

ナイトライトは画面を 4000K まで暖かくし、もう一度トグルすると 6500K に戻します。トグルメニュー（`Super + Ctrl + O`）から切り替えるか、`omarchy toggle nightlight` を使います。これは hyprsunset というプログラムで駆動されており、まだ実行されていない場合はトグルが起動します。

デフォルトでは、暖かくしてほしいと言うまで画面はそのままです。時計に合わせて切り替えたい場合は、_Setup > Config > Hyprsunset_ を開き、プロファイルを時間プロファイルに置き換えます。

```
profile {
    time = 20:00
    temperature = 4000
}
```

次に、`~/.config/hypr/autostart.lua` に `o.launch_on_start("hyprsunset")` を追加して、ログイン時に hyprsunset を起動します。トグルで使われる 4000K/6500K のペアは固定されているため、別の色温度にしたい場合も _Setup > Config > Hyprsunset_ で設定します。

### 通知ミュート

`Super + Ctrl + Alt + ,` で通知をミュートでき、オンの間はトップバーに取り消し線の入ったベルのインジケーターが表示されます。何も失われません。ミュートされた通知は保留され、`Super + Shift + Alt + ,` で直近の数件を画面に戻せます。何が引き続き表示されるかについては、[通知のミュート](12-notices.md#silencing-notifications) を参照してください。

### アイドル

マシンを使わなくなると、2 分半後にスクリーンセーバーが起動し、5 分後に画面がロックされます。このタイミングは、`~/.config/omarchy/shell.json` の最上位にある `idle` ブロックで設定します。

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

どちらの数値も、アイドルになってからの秒数であり、お互いからの秒数ではありません。そのためデフォルトでは、スクリーンセーバーが実行されたかどうかに関係なく、5 分でロック画面に切り替わります。ファイルを保存すると、シェルはすぐに新しいタイミングを反映します。

ロックの期限前にスクリーンセーバーを解除すると、それは操作として扱われ、保留中のロックはキャンセルされます。ちらっとマシンを見ただけでロックされることはありません。

アイドル時のロックを完全に停止するには、`Super + Ctrl + I`（または `omarchy toggle idle`）でスリープ防止をオンにします。トップバーにコーヒーカップのインジケーターが表示されます。長いプレゼンテーションの前や、見守りたいビルドの前に押すのはこれです。もう一度押すと通常に戻ります。スクリプトで必要な場合は、`omarchy toggle idle status` が現在の状態を JSON で出力します。

これは電源ではなく、ロックとスクリーンセーバーについてです。サスペンドとハイバネーションには、[システムスリープ](37-system-sleep.md) で説明する専用の設定があります。

### スクリーンセーバー

Omarchy のスクリーンセーバーは、ランダムなテキストエフェクトをかけた ASCII アートを、モニターごとに 1 インスタンスずつ実行します。キー、クリック、スクロール、マウスの動きのいずれかで閉じます。

_System > Screensaver_ からオンデマンドで起動できます（`Super + Esc` で System メニューを開きます）。アイドル時のスクリーンセーバーをオフにしていても、強制的に表示されます。デフォルトでは専用のホットキーはありません。

アイドル時のスクリーンセーバーをオフにして、作業中から直接ロック状態に移りたい場合は、`omarchy toggle screensaver` を使います。

描画されるロゴは、_Appearance > Branding > Screensaver_ で自由に変更できます。png または svg をアップロードすると、Omarchy が ASCII に変換します。[ブランディング](42-branding.md) を参照してください。

### ロック画面

`Super + Ctrl + L` でマシンをロックします。これにより Omarchy シェルのロック画面が実行され、ディスプレイが消灯し、間違った文字体系でパスワードを入力しないようキーボードレイアウトが最初のものにリセットされ、実行中の場合はその過程で 1Password もロックされます。

ロック画面ではパスワードを受け付け、指紋を設定済みであれば指紋でも認証できます。その詳細やその他の認証方法については、[ハードウェア認証](38-hardware-authentication.md) で説明しています。
