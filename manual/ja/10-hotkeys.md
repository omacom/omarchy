# ホットキー

これは Omarchy が設定するすべてのホットキーのリファレンスだ。暗記する必要はない： `Super + K` で主要なホットキーがすべて画面に表示される（`Super + Alt + K` は Tmux 用、`Super + Ctrl + K` は Herdr 用）。始めたばかりなら、まず [ウィンドウとワークスペース](08-navigation.md) を読んでほしい。

Super は PC キーボードでは Windows キー、Mac では Command キーだ。

## ホットキーの配置の仕組み

すべてのホットキーは、修飾キーで決まる平面の上にあり、各平面には1つの役割がある。だからホットキー同士が混ざり合わず、たいていはどこに何があるか推測できる。

| 平面 | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム：ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` フルスクリーン |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディター |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない：

- `Super + Shift + B` はブラウザを開く。`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く。`Super + Shift + Alt + E` は新規メールを開始する
- `Super + F` はフルスクリーンにする。`Super + Alt + F` はフル幅にする
- `Super + Ctrl + C` はキャプチャメニューを開く。`Super + Ctrl + Alt + C` はメニューをスキップしてスクリーンショットを撮る

ホットキーを追加するときは：

1. 何をするかで平面を選び、それからキーを選ぶ。
2. 場所を作るために既存のホットキーを動かさない。適切な平面で空いているキーを探す。
3. `Alt` は、それがないホットキーのバリエーションにだけ使う。

一部のホットキーは便利だからこれらのルールを破っている。矢印や `Tab` との `Shift` はアプリを開く代わりに移動したり逆方向にしたりするし、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作する。これらは例外であり、真似すべきパターンではない。

デフォルトが合わない場合（たとえば Windows のようにスクリーンショットに `Super + Shift + S` を使いたい場合）は、Omarchy メニューの _Setup > Keyboard > Keybindings_ で割り当て直せる。

## ナビゲーション

これらの詳しい説明は [ウィンドウとワークスペース](08-navigation.md) を参照。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchy メニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + D` | Omi との会話を開始／停止する（終了するには「stop」と言う） |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピューターをロックする |
| `Super + K` | すべてのホットキーを表示する |
| `Super + Alt + K` | tmux のホットキーを表示する |
| `Super + Ctrl + K` | herdr のホットキーを表示する |
| `Super + I` | 入力言語を切り替える（レイアウトや入力方式が複数ある場合） |
| `Super + Shift + I` | 入力言語を元に戻す |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` または `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化する |
| `Super + T` | ウィンドウのタイリング／フローティングを切り替える |
| `Super + J` | ウィンドウの位置を切り替える（横／縦） |
| `Super + O` | ウィンドウを sticky'n'floating にポップする／しないを切り替える |
| `Super + F` | フルスクリーンにする |
| `Super + Alt + F` | フル幅にする |
| `Super + Ctrl + F` | ウィンドウ内でフルスクリーンにする |
| `Super + Arrow` | 矢印の方向にあるウィンドウへフォーカスを移す。画面の端ではその側のモニターへ渡る |
| `Super + Shift + Arrow` | 矢印の方向にある別のウィンドウと入れ替える。その側のモニターにあるものも含む |
| `Super + Left Mouse` | ウィンドウをドラッグして移動する |
| `Super + Right Mouse` | ウィンドウのサイズを変更する |
| `Alt + Tab` | アクティブなワークスペースのウィンドウを順方向に切り替える |
| `Alt + Shift + Tab` | アクティブなワークスペースのウィンドウを逆方向に切り替える |

### レイアウト

| ホットキー | 機能 |
| --- | --- |
| `Super + L` | dwindle、floating、scrolling レイアウトを順に切り替える |
| `Super + Alt + L` | レイアウトを逆順に切り替える |

### ワークスペース

| ホットキー | 機能 |
| --- | --- |
| `Super + 1…9/0` | フォーカス中のモニターで特定のワークスペースへ移動する（0 は 10） |
| `Super + Tab` | フォーカス中のモニターで次のワークスペースへ移動する |
| `Super + Shift + Tab` | フォーカス中のモニターで前のワークスペースへ移動する |
| `Super + Ctrl + Tab` | フォーカス中のモニターで以前のワークスペースへ移動する |
| `Super + Shift + 1…9/0` | フォーカス中のモニターのワークスペースへウィンドウを移動する |
| `Super + Shift + Alt + 1…9/0` | 追従せずに、フォーカス中のモニターのワークスペースへウィンドウを移動する |
| `Super + Scroll Wheel` | フォーカス中のモニターでワークスペースをスクロールする |
| `Super + S` | フルスクラッチパッドを切り替える |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動する |
| `Super + U` | エージェントワークスペースを表示／非表示にする。エージェントが邪魔にならない場所で作業する場所だ |
| `Super + the key above Tab` (grave on US layouts) | Quake コンソールを切り替える |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウを Quake コンソールへ移動する |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールの表示ができる。ジェスチャーは [キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md) を参照。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | その方向のモニターへウィンドウを移動する |
| `Super + Shift + Alt + Arrows` | その方向のモニターへワークスペースを移動する |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを順方向に切り替える |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを逆方向に切り替える |
| `Super + /` | モニターのスケーリングオプションを順に進める |
| `Super + Alt + /` | モニターのスケーリングオプションを逆に進める |
| `Super + Ctrl + Z` | 画面をズームインする（繰り返すとさらにズームする） |
| `Super + Ctrl + Alt + Z` | 画面を完全にズームアウトする |

### ウィンドウのリサイズ

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左へ広げる |
| `Super + Equal` | ウィンドウを左へ縮める |
| `Super + Shift + Minus` | ウィンドウを上へ縮める |
| `Super + Shift + Equal` | ウィンドウを下へ広げる |
| `Super + Alt + Minus/Equal` | 小さいステップで同じリサイズを行う |
| `Super + Ctrl + Minus/Equal` | 大きいステップで同じリサイズを行う |
| `Super + Alt + Home` | ウィンドウ幅を保存する |
| `Super + Home` | 保存したウィンドウ幅を復元する |

リサイズには 0 の右にある2つのキーを使う。キーボードに何が印字されているかは関係ない：US キーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語（JIS）では `-` と `^` だ。`Super + K` では、あなたのキーボードに印字されているとおりに表示される。JIS では、`Super + ^` が `Super + Equal` であり、`Super + Shift + -`（`=` を入力する）は `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように、Shift と組み合わせてしか `/` を入力できないレイアウトでは、代わりに右 Shift の左にあるキーを使う（デンマーク語とドイツ語では `-`）。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグルーピングを切り替える |
| `Super + Alt + G` | ウィンドウをグルーピングから外す |
| `Super + Alt + Tab` | グルーピング内のウィンドウを順に切り替える |
| `Super + Alt + Shift + Tab` | グルーピング内のウィンドウを逆方向に切り替える |
| `Super + Alt + Scroll Wheel` | グルーピング内のウィンドウを順に切り替える |
| `Super + Alt + 1/2/3/4/5` | グルーピング内の特定のウィンドウへ移動する |
| `Super + Alt + Arrow` | 矢印の方向へウィンドウをグルーピングに入れる。その側のモニターにあるものも含む |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動する |

## システムコントロール

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | オーディオパネル    |
| `Super + Ctrl + B`           | Bluetooth パネル    |
| `Super + Ctrl + N`           | Wifi/ネットワークパネル    |
| `Super + Ctrl + D`           | ディスプレイパネル    |
| `Super + Ctrl + P`           | 電源パネル    |
| `Super + Ctrl + X`           | エージェントパネル    |
| `Super + Ctrl + Alt + D`           | カレンダーパネル    |
| `Super + Ctrl + Alt + E`           | 世界時計パネル    |
| `Super + Ctrl + 1-9`           | 位置でバーパネルを切り替える    |
| `Super + Ctrl + S` | 共有メニュー（LocalSend 経由） |
| `Super + Ctrl + C` | キャプチャメニュー（スクリーンショット、録画、カラーピッカー） |
| `Super + Ctrl + O` | 切り替えメニュー |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコードする |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを起動する |
| `Power` key | システムメニュー |
| `Super + Shift + Copilot` key | Omarchy メニュー |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の明るさを最大にする |
| `Shift + Brightness Down` | 画面の明るさを最小にする |
| `Alt + Brightness Up/Down` | 正確に1%ずつ明るさを変更する |
| `Alt + Volume Up/Down` | 正確に1%ずつ音量を変更する |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく／暗くする |
| `Keyboard Backlight` | キーボードバックライトのレベルを順に切り替える |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードで、キーボードバックライトを明るく／暗くする |
| `Mic Mute` | マイクをミュートする |
| `Shift + Mute` | オーディオ出力を切り替える |
| `Touchpad Toggle` | タッチパッドのオン／オフを切り替える |
| `Display` key | ワークスペースレイアウトを順に切り替える |
| `Alt + Play` | 次のトラック |
| `Alt + Shift + Play` | 前のトラック |

## アプリの起動

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Return`           | ターミナル    |
| `Super + Alt + Return` | Tmux ターミナル |
| `Super + Ctrl + Return` | Herdr（エージェントマネージャー） |
| `Super + Shift + Return` または `Super + Shift + B`  | ブラウザ    |
| `Super + Shift + Alt + B`           | ブラウザ（プライベート／シークレット）    |
| `Super + Shift + F`           | ファイルマネージャー    |
| `Super + Shift + Alt + F`           | ターミナルの cwd でファイルマネージャーを開く    |
| `Super + Shift + M`           | 音楽（Spotify）    |
| `Super + Shift + Alt + M`           | 音楽（cliamp）    |
| `Super + Shift + /`           | パスワードマネージャー（1password）    |
| `Super + Shift + Q` または `Calculator` key  | 電卓（Omacalc）    |
| `Super + Shift + D`           | Docker（lazydocker、インストール後）    |
| `Super + Shift + T`           | アクティビティ（btop）    |
| `Super + Shift + N`           | エディター（Plain、または選択したデフォルト）  |
| `Super + Shift + C`           | カレンダー（[HEY](https://hey.com/)）  |
| `Super + Shift + E`           | メール（[HEY](https://hey.com/)）  |
| `Super + Shift + Alt + E`           | 新規メール（[HEY](https://hey.com/)）  |
| `Super + Shift + A`           | AI（ChatGPT）  |
| `Super + Shift + Alt + A`           | AI（Grok）  |
| `Super + Shift + G`           | メッセンジャー（Signal）  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | メッセンジャー（WhatsApp）  |
| `Super + Shift + Ctrl + G`           | メッセンジャー（Google）  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | ライティング（Omawrite）  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X（新規投稿） |
| `Super + Shift + Y`           | YouTube |

ホットキーの変更や追加は _Setup > Keyboard > Keybindings_ で行う。

中国版では、中国本土で動作しないサービスのホットキーは現地の代替サービスにつながる： `Super + Shift + A` は DeepSeek を開き、`Super + Shift + Alt + A` は Qwen、`Super + Shift + Y` は Bilibili、`Super + Shift + S` は Amap、`Super + Shift + X` は Weibo を開く。Spotify、Signal、HEY、WhatsApp、Google Messages、Google Photos のホットキーはそちらでは未割り当てのままになっている。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` に対応するアプリですべて選択する    |
| `Super + C`           | コピー    |
| `Super + X`           | 切り取り（ターミナルでは不可）    |
| `Super + V`           | 貼り付け    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これらはターミナルを含め、どこでも機能する。[クリップボード](11-unified-clipboard-history.md) を参照。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影。Print Screen キーがないキーボード用） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | メニューをスキップして音声なしで画面録画する（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへコピーする |
| `Super + Alt + [` | 録画中にウェブカメラのオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカメラのオーバーレイを大きくする |
| `Alt + Shift + L` | Webアプリまたはブラウザから現在の URL をコピーする |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` へダウンロードする |
| `Alt + Space` | ディクテーションを開始／停止する（_Setup > Defaults > Dictation_ が必要） |
| `Right Alt` | 押している間ディクテーションする（_Setup > Defaults > Dictation_ が必要） |

画面録画では、そのホットキーを押すとまずどの音声を使うか尋ねられ、それから録画が始まる。もう一度押すと停止する。詳細は [スクリーンショットと録画](14-screenshots-recording.md) を参照。

すべてのキャプチャオプションは、Omarchy メニュー（`Super + Space`）の _Trigger > Capture_ からも利用できる。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に作用する：開くか、その唯一のボタンを押すか、その選択肢から選ぶか、選択肢がない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作する  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知のサイレンスを切り替える  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` も可） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` も可） |
| `Super + Backspace` | ウィンドウの透明度を切り替える |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替える |

自分の背景画像は、Omarchy メニューの _Appearance > Background > Install_ で追加できる。

すべてのスタイルオプションは、Omarchy メニュー（`Super + Space`）の _Appearance_ からも利用できる。

## 切り替え

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替える |
| `Super + Ctrl + Delete` | ラップトップのディスプレイのオン／オフを切り替える |
| `Super + Ctrl + Alt + Delete` | ラップトップのディスプレイのミラーリングを切り替える |
| `Super + Shift + Space` | トップバーを切り替える  |
| `Shift + Play` | 次のメディアソースへ切り替える |
| `Super + Shift + Backspace` | ウィンドウのギャップを切り替える |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替える（トップバー＋ウィンドウギャップ） |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定する  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを見る  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーを消去する  |

## お知らせ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示する  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示する  |
| `Super + Ctrl + Alt + W` | 天気を通知として表示する／しないを切り替える  |

## Tmux

ほとんどの Tmux ホットキーはプレフィックスキーから始まる：それを押し、離してから、次のキーを押す。プレフィックスは `Ctrl + Space` だ（`Ctrl + B` も機能する）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できる。Tmux とは何かは [ターミナル](25-terminal.md#tmux) を参照。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | ペインを横に分割する（垂直） |
| `Prefix + h` | ペインを下に分割する（水平） |
| `Prefix + x` | ペインを終了する |
| `Prefix + z` | ペインのズームを切り替える（フルスクリーン） |
| `Alt + Return` | ペインを下に分割する（プレフィックスなし） |
| `Alt + Shift + Return` | ペインを横に分割する（プレフィックスなし） |
| `Alt + Escape` | ペインを終了する（プレフィックスなし） |
| `Ctrl + Alt + Arrows` | ペイン間を移動する |
| `Ctrl + Alt + Shift + Arrows` | ペインのサイズを変更する |

### ウィンドウ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新しいウィンドウ |
| `Prefix + k` | ウィンドウを終了する |
| `Prefix + r` | ウィンドウの名前を変更する |
| `Alt + 1-9` | 特定のウィンドウへ移動する |
| `Alt + Arrow Left/Right` | ウィンドウ間を移動する |
| `Alt + Shift + Arrow Left/Right` | ウィンドウを左／右へ移動する |

### セッション

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新しいセッション |
| `Prefix + K` | セッションを終了する |
| `Prefix + R` | セッションの名前を変更する |
| `Prefix + N` | 次のセッション |
| `Prefix + P` | 前のセッション |
| `Alt + Arrow Up/Down` | セッション間を移動する |
| `Prefix + s` | セッションを一覧表示する |
| `Prefix + d` | セッションからデタッチする |

### コピーモード（vi スタイル）

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始する（コピーモード内） |
| `y` | 選択範囲をコピーする（コピーモード内） |

### 一般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込みする |
| `Prefix + ?` | Tmux のホットキーを表示する |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッションの中で実行しなければならない。各関数がどのようなものかは [Tmux レイアウト関数](25-terminal.md#tmux-layout-functions) を参照。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディター、AI、ターミナルで開発レイアウトを作成する |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成する |
| `tds` | エディター、diff ウォッチャー、ターミナル、opencode で開発用スクエアを作成する |
| `tsl <count> <command>` | マルチペインの swarm レイアウトを作成する |

## Ghostty ターミナル

Ghostty は、Omarchy メニューの _Install > Terminal_ でインストールできる[ターミナル](25-terminal.md)の1つだ。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割を作成する |
| `Ctrl + Shift + O` | 横に新しい分割を作成する |
| `Ctrl + Alt + Arrows` | 分割間を移動する |
| `Super + Ctrl + Shift + Arrows` | 分割を10行分リサイズする |
| `Super + Ctrl + Shift + Alt + Arrows` | 分割を100行分リサイズする |
| `Ctrl + Shift + T` | 新しいタブ  |
| `Ctrl + Shift + Arrows` | タブ間を移動する |
| `Alt + Numbers` | 特定のタブへ移動する |
| `Shift + Pg Up/Down` | 履歴をスクロールする |
| `Ctrl + Left mouse` | リンクをブラウザで開く |

## ファイルマネージャー

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | パスへ移動する                     |
| `Space`               | ファイルをプレビューする（矢印で移動） |
| `Alt + Up`       | 親フォルダへ上がる        |

## Neovim (w/ lazyvim)

### ナビゲーション

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンドオプションを表示する            |
| `Space Space`              | ファジー検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替える                  |
| `Space G G`                | git コントロールを表示する               |
| `Space S G`                | ファイルの内容を検索する             |
| `Ctrl + W W`               | サイドバーとエディター間を移動する |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更する          |
| `Shift + H`                      | 左のファイルタブへ移動する             |
| `Shift + L`                      | 右のファイルタブへ移動する            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバーでの操作

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新しいファイルを追加する      |
| `Shift + A`                | 親ディレクトリに新しいサブディレクトリを追加する    |
| `D`                        | 強調表示されたファイル／ディレクトリを削除する     |
| `M`                        | 強調表示されたファイル／ディレクトリを移動する       |
| `R`                        | 強調表示されたファイル／ディレクトリの名前を変更する     |
| `?`                        | すべてのコマンドのヘルプを表示する      |

[LazyVim が設定する Neovim のホットキーをすべて見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと、今いるアプリに選択したものをそのまま入力する完全な絵文字ピッカーを表示できる。あるいは、これらのクイックアクセスオプションも使える。`Shift + CapsLock` を押し、離してから、続く2つのキーを入力する。

| ホットキー       | EM | ヒント       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 笑顔      |
| `Shift + CapsLock M C` | 😂 | 泣く        |
| `Shift + CapsLock M L` | 😍 | 愛       |
| `Shift + CapsLock M V` | ✌️ | 勝利    |
| `Shift + CapsLock M H` | ❤️ | ハート      |
| `Shift + CapsLock M Y` | 👍 | はい        |
| `Shift + CapsLock M N` | 👎 | いいえ         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | 願い       |
| `Shift + CapsLock M R` | 🤘 | ロック       |
| `Shift + CapsLock M K` | 😘 | キス       |
| `Shift + CapsLock M E` | 🙄 | 白目    |
| `Shift + CapsLock M I` | 😉 | ウインク       |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ      |
| `Shift + CapsLock M M` | 💰 | お金      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 乾杯      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | あいさつ |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 吹き飛ぶ |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | あなたの名前（セットアップ時に入力したもの）  |
| `Shift + CapsLock Space E` | あなたのメールアドレス（セットアップ時に入力したもの）  |

`~/.XCompose` を編集すれば、自分のものをさらに追加できる。その後、ターミナルで `omarchy restart xcompose` を実行すると変更が反映される。
