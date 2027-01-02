# ホットキー

これはOmarchyが設定するすべてのホットキーのリファレンスだ。暗記する必要はない：`Super + K` で主要なホットキーがすべて画面に表示される（Tmux用は `Super + Alt + K`、Herdr用は `Super + Ctrl + K`）。始めたばかりなら、まず[ウィンドウとワークスペース](08-navigation.md)を読んでほしい。

Superは、PCキーボードではWindowsキー、MacキーボードではCommandキーだ。

## ホットキーの配置の仕組み

すべてのホットキーは修飾キーで決まる平面の上にあり、各平面には1つの役割がある。だからホットキーがごちゃ混ぜにならず、たいていはどこに何があるか推測できる。

| 平面 | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム：ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchyメニュー、`Super + W` ウィンドウを閉じる、`Super + F` 全画面 |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディター |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない：

- `Super + Shift + B` はブラウザを開く。`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く。`Super + Shift + Alt + E` は新しいメールを開始する
- `Super + F` は全画面になる。`Super + Alt + F` は全幅になる
- `Super + Ctrl + C` はキャプチャメニューを開く。`Super + Ctrl + Alt + C` はメニューをスキップしてスクリーンショットを撮る

ホットキーを追加するときは：

1. 何をするかから平面を選び、次にキーを選ぶ。
2. 場所を作るために既存のホットキーを移動させるな。適切な平面で空いているキーを探せ。
3. `Alt` は、それがないホットキーのバリエーションにだけ使え。

便利だからという理由で、これらのルールを破るホットキーがいくつかある。矢印や `Tab` と組み合わせた `Shift` は、アプリを開くのではなく移動や逆転を行い、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作する。これらは例外であって、真似すべきパターンではない。

デフォルトが合わない場合（たとえばWindowsのようにスクリーンショットに `Super + Shift + S` を使いたい場合）は、Omarchyメニューの _Setup > Keyboard > Keybindings_ で割り当て直せる。

## ナビゲーション

詳しい解説は[ウィンドウとワークスペース](08-navigation.md)を見てほしい。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchyメニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + D` | Omiとの会話を開始または停止（終了するには「stop」と言う） |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピューターをロック |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmuxのホットキーを表示 |
| `Super + Ctrl + K` | herdrのホットキーを表示 |
| `Super + I` | 入力言語を切り替え（レイアウトまたは入力方式が複数ある場合） |
| `Super + Shift + I` | 入力言語を逆方向に切り替え |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` or `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T` | ウィンドウのタイリング／フローティングを切り替え |
| `Super + J` | ウィンドウの位置を切り替え（水平／垂直） |
| `Super + O` | ウィンドウをsticky'n'floatingにポップする切り替え |
| `Super + F` | 全画面にする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内で全画面にする |
| `Super + Arrow` | 矢印の方向にあるウィンドウにフォーカスを移動（画面の端ではその側のモニターへ渡る） |
| `Super + Shift + Arrow` | 矢印の方向にある別のウィンドウと入れ替え（その側のモニターにあるものも含む） |
| `Super + Left Mouse` | ウィンドウをドラッグで移動 |
| `Super + Right Mouse` | ウィンドウをリサイズ |
| `Alt + Tab` | アクティブなワークスペース上のウィンドウを前方に循環 |
| `Alt + Shift + Tab` | アクティブなワークスペース上のウィンドウを後方に循環 |

### レイアウト

| ホットキー | 機能 |
| --- | --- |
| `Super + L` | dwindle、floating、scrollingレイアウトを循環 |
| `Super + Alt + L` | レイアウトを逆方向に循環 |

### ワークスペース

| ホットキー | 機能 |
| --- | --- |
| `Super + 1…9/0` | フォーカス中のモニターで特定のワークスペースへ移動（0は10） |
| `Super + Tab` | フォーカス中のモニターで次のワークスペースへ移動 |
| `Super + Shift + Tab` | フォーカス中のモニターで前のワークスペースへ移動 |
| `Super + Ctrl + Tab` | フォーカス中のモニターで以前のワークスペースへ移動 |
| `Super + Shift + 1…9/0` | ウィンドウをフォーカス中のモニターのワークスペースへ移動 |
| `Super + Shift + Alt + 1…9/0` | ウィンドウをフォーカス中のモニターのワークスペースへ追従せずに移動 |
| `Super + Scroll Wheel` | フォーカス中のモニターでワークスペースをスクロール |
| `Super + S` | フルスクラッチパッドを切り替え |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + U` | エージェントが邪魔にならない場所で作業するエージェント用ワークスペースを表示または非表示 |
| `Super + the key above Tab` (grave on US layouts) | Quakeコンソールを切り替え |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウをQuakeコンソールへ移動 |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューとQuakeコンソールの表示ができる。ジェスチャーについては[キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md)を見てほしい。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | ウィンドウをその方向のモニターへ移動 |
| `Super + Shift + Alt + Arrows` | ワークスペースをその方向のモニターへ移動 |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを前方に循環 |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを後方に循環 |
| `Super + /` | モニターのスケーリング選択肢を前方に進む |
| `Super + Alt + /` | モニターのスケーリング選択肢を後方に戻る |
| `Super + Ctrl + Z` | 画面をズームイン（繰り返すとさらに拡大） |
| `Super + Ctrl + Alt + Z` | 画面を完全にズームアウト |

### ウィンドウのリサイズ

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左に拡大 |
| `Super + Equal` | ウィンドウを左に縮小 |
| `Super + Shift + Minus` | ウィンドウを上に縮小 |
| `Super + Shift + Equal` | ウィンドウを下に拡大 |
| `Super + Alt + Minus/Equal` | 同じリサイズをより細かいステップで |
| `Super + Ctrl + Minus/Equal` | 同じリサイズをより大きいステップで |
| `Super + Alt + Home` | ウィンドウ幅を保存 |
| `Super + Home` | 保存したウィンドウ幅を復元 |

リサイズには0の右にある2つのキーを使う。キーボードに何が印字されているかは関係ない：USキーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語（JIS）では `-` と `^` だ。`Super + K` では、自分のキーボードに印字されている通りに表示される。JISでは、`Super + ^` は `Super + Equal` であり、`Super + Shift + -`（`=` が入力される）は `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように、Shiftと組み合わせてのみ `/` が入力できるレイアウトでは、代わりに右Shiftの左にあるキーを使う（デンマーク語とドイツ語では `-`）。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグルーピングを切り替え |
| `Super + Alt + G` | ウィンドウをグルーピングから出す |
| `Super + Alt + Tab` | グルーピング内のウィンドウを循環 |
| `Super + Alt + Shift + Tab` | グルーピング内のウィンドウを後方に循環 |
| `Super + Alt + Scroll Wheel` | グルーピング内のウィンドウを循環 |
| `Super + Alt + 1/2/3/4/5` | グルーピング内の特定のウィンドウへ移動 |
| `Super + Alt + Arrow` | 矢印の方向にあるグルーピングへウィンドウを移動（その側のモニターにあるものも含む） |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動 |

## システムコントロール

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | オーディオパネル    |
| `Super + Ctrl + B`           | Bluetoothパネル    |
| `Super + Ctrl + N`           | Wi-Fi／ネットワークパネル    |
| `Super + Ctrl + D`           | ディスプレイパネル    |
| `Super + Ctrl + P`           | 電源パネル    |
| `Super + Ctrl + X`           | エージェントパネル    |
| `Super + Ctrl + Alt + D`           | カレンダーパネル    |
| `Super + Ctrl + Alt + E`           | 世界時計パネル    |
| `Super + Ctrl + 1-9`           | 位置でバーパネルを切り替え    |
| `Super + Ctrl + S` | 共有メニュー（LocalSend経由） |
| `Super + Ctrl + C` | キャプチャメニュー（スクリーンショット、録画、カラーピッカー） |
| `Super + Ctrl + O` | トグルメニュー |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコード |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを開始 |
| `Power` key | システムメニュー |
| `Copilot` key | Omiとの会話を開始または停止 |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の輝度を最大に |
| `Shift + Brightness Down` | 画面の輝度を最小に |
| `Alt + Brightness Up/Down` | 1%単位の正確な輝度変更 |
| `Alt + Volume Up/Down` | 1%単位の正確な音量変更 |
| `Keyboard Brightness Up/Down` | キーボードのバックライトを明るく／暗く |
| `Keyboard Backlight` | キーボードのバックライトレベルを循環 |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードでキーボードのバックライトを明るく／暗く |
| `Mic Mute` | マイクをミュート |
| `Shift + Mute` | オーディオ出力を切り替え |
| `Touchpad Toggle` | タッチパッドのオン／オフを切り替え |
| `Display` key | ワークスペースのレイアウトを循環 |
| `Alt + Play` | 次のトラック |
| `Alt + Shift + Play` | 前のトラック |

## アプリの起動

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Return`           | ターミナル    |
| `Super + Alt + Return` | Tmuxターミナル |
| `Super + Ctrl + Return` | Herdr（エージェントマネージャー） |
| `Super + Shift + Return` or `Super + Shift + B`  | ブラウザ    |
| `Super + Shift + Alt + B`           | ブラウザ（プライベート／シークレット）    |
| `Super + Shift + F`           | ファイルマネージャー    |
| `Super + Shift + Alt + F`           | ターミナルのcwdでファイルマネージャー    |
| `Super + Shift + M`           | 音楽（Spotify）    |
| `Super + Shift + Alt + M`           | 音楽（cliamp）    |
| `Super + Shift + /`           | パスワードマネージャー（1password）    |
| `Super + Shift + Q` or `Calculator` key  | 計算機（Omacalc）    |
| `Super + Shift + D`           | Docker（lazydocker、インストール後）    |
| `Super + Shift + T`           | アクティビティ（btop）    |
| `Super + Shift + N`           | エディター（Plain、または選択したデフォルト）  |
| `Super + Shift + C`           | カレンダー（[HEY](https://hey.com/)）  |
| `Super + Shift + E`           | メール（[HEY](https://hey.com/)）  |
| `Super + Shift + Alt + E`           | 新しいメール（[HEY](https://hey.com/)）  |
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
| `Super + Shift + Alt + X`           | X（新しい投稿） |
| `Super + Shift + Y`           | YouTube |

ホットキーの変更や追加は _Setup > Keyboard > Keybindings_ で行う。

中国版では、中国本土で動作しないサービスのホットキーは現地の代替サービスへつながる：`Super + Shift + A` でDeepSeek、`Super + Shift + Alt + A` でQwen、`Super + Shift + Y` でBilibili、`Super + Shift + S` でAmap、`Super + Shift + X` でWeiboが開く。そこではSpotify、Signal、HEY、WhatsApp、Google Messages、Google Photosのホットキーは未割り当てのままになっている。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` に対応するアプリですべて選択    |
| `Super + C`           | コピー    |
| `Super + X`           | 切り取り（ターミナルでは不可）    |
| `Super + V`           | 貼り付け    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これらはターミナルを含め、どこでも動作する。[クリップボード](11-unified-clipboard-history.md)を見てほしい。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影、Print Screenキーがないキーボード用） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | メニューをスキップして音声なしで画面録画（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカムのオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカムのオーバーレイを大きくする |
| `Alt + Shift + L` | ウェブアプリまたはブラウザから現在のURLをコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` へダウンロード |
| `Alt + Space` | ディクテーションを開始／停止（_Setup > Dictation > Engine_ が必要） |
| `Right Alt` | 押している間ディクテーション（_Setup > Dictation > Engine_ が必要） |

画面録画では、ホットキーを押すとまず使いたい音声を尋ね、それから録画が始まる。もう一度押すと停止する。詳しくは[スクリーンショットと録画](14-screenshots-recording.md)を見てほしい。

すべてのキャプチャオプションは、Omarchyメニュー（`Super + Space`）の _Trigger > Capture_ からも利用できる。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対応する：開くか、唯一のボタンを押すか、選択肢から選ぶか、選択肢がない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知のサイレンスを切り替え  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` でも可） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` でも可） |
| `Super + Backspace` | ウィンドウの透明度を切り替え |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替え |

自分の背景画像は、Omarchyメニューの _Appearance > Background > Install_ で追加できる。

すべてのスタイルオプションは、Omarchyメニュー（`Super + Space`）の _Appearance_ からも利用できる。

## トグル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替え |
| `Super + Ctrl + Delete` | ノートパソコンのディスプレイのオン／オフを切り替え |
| `Super + Ctrl + Alt + Delete` | ノートパソコンのディスプレイのミラーリングを切り替え |
| `Super + Shift + Space` | トップバーを切り替え  |
| `Shift + Play` | 次のメディアソースへ切り替え |
| `Super + Shift + Backspace` | ウィンドウのギャップを切り替え |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替え（トップバー＋ウィンドウのギャップ） |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを表示  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーを消去  |

## お知らせ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示  |
| `Super + Ctrl + Alt + W` | 天気を通知として表示する切り替え  |

## Tmux

ほとんどのTmuxホットキーはプレフィックスキーから始まる：押して、離して、それから次のキーを押す。プレフィックスは `Ctrl + Space` だ（`Ctrl + B` も動作する）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できる。Tmuxとは何かについては[ターミナル](25-terminal.md#tmux)を見てほしい。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | 横にペインを分割（垂直） |
| `Prefix + h` | 下にペインを分割（水平） |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインのズームを切り替え（全画面） |
| `Alt + Return` | 下にペインを分割（プレフィックスなし） |
| `Alt + Shift + Return` | 横にペインを分割（プレフィックスなし） |
| `Alt + Escape` | ペインを終了（プレフィックスなし） |
| `Ctrl + Alt + Arrows` | ペイン間を移動 |
| `Ctrl + Alt + Shift + Arrows` | ペインをリサイズ |

### ウィンドウ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新しいウィンドウ |
| `Prefix + k` | ウィンドウを終了 |
| `Prefix + r` | ウィンドウの名前を変更 |
| `Alt + 1-9` | 特定のウィンドウへ移動 |
| `Alt + Arrow Left/Right` | ウィンドウ間を移動 |
| `Alt + Shift + Arrow Left/Right` | ウィンドウを左／右へ移動 |

### セッション

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新しいセッション |
| `Prefix + K` | セッションを終了 |
| `Prefix + R` | セッションの名前を変更 |
| `Prefix + N` | 次のセッション |
| `Prefix + P` | 前のセッション |
| `Alt + Arrow Up/Down` | セッション間を移動 |
| `Prefix + s` | セッションを一覧表示 |
| `Prefix + d` | セッションからデタッチ |

### コピーモード（viスタイル）

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始（コピーモード中） |
| `y` | 選択をコピー（コピーモード中） |

### 全般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込み |
| `Prefix + ?` | Tmuxのホットキーを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmuxレイアウト関数

これらの関数はTmuxセッションの中で実行しなければならない。各関数がどのようなものかは[Tmuxレイアウト関数](25-terminal.md#tmux-layout-functions)を見てほしい。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディター、AI、ターミナルで開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tds` | エディター、diffウォッチャー、ターミナル、opencodeで開発スクエアを作成 |
| `tsl <count> <command>` | マルチペインのスウォームレイアウトを作成 |

## Ghosttyターミナル

Ghosttyは、Omarchyメニューの _Install > Terminal_ でインストールできる[ターミナル](25-terminal.md)の1つだ。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割を作成 |
| `Ctrl + Shift + O` | 横に新しい分割を作成 |
| `Ctrl + Alt + Arrows` | 分割間を移動 |
| `Super + Ctrl + Shift + Arrows` | 分割を10行分リサイズ |
| `Super + Ctrl + Shift + Alt + Arrows` | 分割を100行分リサイズ |
| `Ctrl + Shift + T` | 新しいタブ  |
| `Ctrl + Shift + Arrows` | タブ間を移動 |
| `Alt + Numbers` | 特定のタブへ移動 |
| `Shift + Pg Up/Down` | 履歴をスクロール |
| `Ctrl + Left mouse` | リンクをブラウザで開く |

## ファイルマネージャー

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | パスへ移動                     |
| `Space`               | ファイルをプレビュー（矢印で移動） |
| `Alt + Up`       | 親フォルダへ上がる        |

## Neovim（lazyvim使用）

### ナビゲーション

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンドオプションを表示            |
| `Space Space`              | ファジー検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替え                  |
| `Space G G`                | gitコントロールを表示               |
| `Space S G`                | ファイルの内容を検索             |
| `Ctrl + W W`               | サイドバーとエディター間を移動 |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更          |
| `Shift + H`                      | 左のファイルタブへ移動             |
| `Shift + L`                      | 右のファイルタブへ移動            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバーにいる間

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新しいファイルを追加      |
| `Shift + A`                | 親ディレクトリに新しいサブディレクトリを追加    |
| `D`                        | ハイライトされたファイル／ディレクトリを削除     |
| `M`                        | ハイライトされたファイル／ディレクトリを移動       |
| `R`                        | ハイライトされたファイル／ディレクトリの名前を変更     |
| `?`                        | すべてのコマンドのヘルプを表示      |

[LazyVimで設定されたNeovimのホットキーをすべて見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと、今いるアプリに選択したものをそのまま入力する完全な絵文字ピッカーを表示できる。あるいは、これらのクイックアクセスオプションを使うこともできる。`Shift + CapsLock` を押して離し、それから続く2つのキーを入力する。

| ホットキー       | EM | ヒント       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 笑顔      |
| `Shift + CapsLock M C` | 😂 | 泣く        |
| `Shift + CapsLock M L` | 😍 | 愛       |
| `Shift + CapsLock M V` | ✌️ | 勝利    |
| `Shift + CapsLock M H` | ❤️ | ハート      |
| `Shift + CapsLock M Y` | 👍 | はい        |
| `Shift + CapsLock M N` | 👎 | いいえ         |
| `Shift + CapsLock M F` | 🖕 | ファック       |
| `Shift + CapsLock M W` | 🤞 | 願い       |
| `Shift + CapsLock M R` | 🤘 | ロック       |
| `Shift + CapsLock M K` | 😘 | キス       |
| `Shift + CapsLock M E` | 🙄 | 目をぐるり    |
| `Shift + CapsLock M I` | 😉 | ウィンク       |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ      |
| `Shift + CapsLock M M` | 💰 | お金      |
| `Shift + CapsLock M X` | 🎉 | お祝い |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 乾杯      |
| `Shift + CapsLock M O` |👌 | オーケー |
| `Shift + CapsLock M G` |👋 | 挨拶 |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 頭が爆発 |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | —（エムダッシュ）   |
| `Shift + CapsLock Space N` | 自分の名前（セットアップ時に入力したもの）  |
| `Shift + CapsLock Space E` | 自分のメールアドレス（セットアップ時に入力したもの）  |

自分のものをさらに追加するには `~/.XCompose` を編集し、それからターミナルで `omarchy restart xcompose` を実行して変更を反映させる。
