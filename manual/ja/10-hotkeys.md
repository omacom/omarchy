# ホットキー

これは、Omarchyが設定するすべてのホットキーのリファレンスです。暗記する必要はありません: `Super + K` を押すと画面に主要なホットキーの一覧が表示されます（Tmux用は `Super + Alt + K`、Herdr用は `Super + Ctrl + K`）。始めたばかりなら、まず[ウィンドウとワークスペース](08-navigation.md)を読んでください。

SuperはPCキーボードのWindowsキー、Macの場合はCommandキーです。

## ホットキーの配置の仕方

すべてのホットキーは、修飾キーで決まる平面の上にあり、各平面には1つの役割があります。それがホットキーが混ざり合わない理由で、だいたい何がどこにあるか推測できます。

| 平面 | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム: ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchyメニュー、`Super + W` ウィンドウを閉じる、`Super + F` フルスクリーン |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディタ |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリアントになります。決して無関係なものにはなりません:

- `Super + Shift + B` はブラウザを開きます。`Super + Shift + Alt + B` はプライベートウィンドウを開きます
- `Super + Shift + E` はメールを開きます。`Super + Shift + Alt + E` は新規メールを開始します
- `Super + F` はフルスクリーンにします。`Super + Alt + F` は全幅にします
- `Super + Ctrl + C` はキャプチャメニューを開きます。`Super + Ctrl + Alt + C` はメニューを省略してスクリーンショットを撮ります

ホットキーを追加するときは:

1. それが何をするかで平面を選び、次にキーを選びます。
2. 場所を作るために既存のホットキーを動かしてはいけません。適切な平面で空いているキーを探してください。
3. `Alt` は、それがないホットキーのバリアントの場合にだけ使います。

いくつかのホットキーは便利なのでこうしたルールを破ります。矢印や `Tab` と組み合わせた `Shift` はアプリを開かずに移動したり逆方向にしたりしますし、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作します。これらは例外であり、真似すべきパターンではありません。

デフォルトが合わない場合は（たとえばWindowsのようにスクリーンショットに `Super + Shift + S` を使いたい場合）、Omarchyメニューの _Setup > Keyboard > Keybindings_ で割り当て直してください。

## 操作

これらの解説は[ウィンドウとワークスペース](08-navigation.md)を参照してください。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchyメニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + D` | Omavoiceとの会話を開始または停止（終了するには "stop" と言います） |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピュータをロック |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmuxのホットキーを表示 |
| `Super + Ctrl + K` | herdrのホットキーを表示 |
| `Super + I` | 入力言語を切り替え（レイアウトや入力方法が複数ある場合） |
| `Super + Shift + I` | 入力言語を元に戻す |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` or `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T` | ウィンドウのタイリング／フローティングを切り替え |
| `Super + J` | ウィンドウの配置を切り替え（水平／垂直） |
| `Super + O` | ウィンドウをsticky'n'floatingにポップする切り替え |
| `Super + F` | フルスクリーンにする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内でフルスクリーンにする |
| `Super + Arrow` | 矢印の方向のウィンドウにフォーカスを移動。画面の端ではその側のモニターへ渡ります |
| `Super + Shift + Arrow` | 矢印の方向の別のウィンドウと入れ替え。その側のモニターにあるウィンドウも含みます |
| `Super + Left Mouse` | ウィンドウをドラッグして移動 |
| `Super + Right Mouse` | ウィンドウのサイズを変更 |
| `Alt + Tab` | アクティブなワークスペース上のウィンドウを順方向に循環 |
| `Alt + Shift + Tab` | アクティブなワークスペース上のウィンドウを逆方向に循環 |

### レイアウト

| ホットキー | 機能 |
| --- | --- |
| `Super + L` | dwindle、floating、scrollingレイアウトを順に切り替え |
| `Super + Alt + L` | レイアウトを逆順に切り替え |

### ワークスペース

| ホットキー | 機能 |
| --- | --- |
| `Super + 1…9/0` | フォーカス中のモニターで指定したワークスペースへ移動（0は10） |
| `Super + Tab` | フォーカス中のモニターで次のワークスペースへ移動 |
| `Super + Shift + Tab` | フォーカス中のモニターで前のワークスペースへ移動 |
| `Super + Ctrl + Tab` | フォーカス中のモニターで以前のワークスペースへ移動 |
| `Super + Shift + 1…9/0` | ウィンドウをフォーカス中のモニターのワークスペースへ移動 |
| `Super + Shift + Alt + 1…9/0` | ウィンドウをフォーカス中のモニターのワークスペースへ移動（追随しない） |
| `Super + Scroll Wheel` | フォーカス中のモニターでワークスペースをスクロールして切り替え |
| `Super + S` | フルスクラッチパッドを切り替え |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + U` | エージェントがあなたの邪魔にならないように作業するエージェント用ワークスペースを表示または非表示 |
| `Super + the key above Tab` （USレイアウトではグレーブ） | Quakeコンソールを切り替え |
| `Super + Shift + the key above Tab` （USレイアウトではグレーブ） | ウィンドウをQuakeコンソールへ移動 |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューとQuakeコンソールの表示ができます。ジェスチャについては[キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md)を参照してください。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | ウィンドウをその方向のモニターへ移動 |
| `Super + Shift + Alt + Arrows` | ワークスペースをその方向のモニターへ移動 |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを順方向に循環 |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを逆方向に循環 |
| `Super + /` | モニターのスケーリング選択肢を順方向に切り替え |
| `Super + Alt + /` | モニターのスケーリング選択肢を逆方向に切り替え |
| `Super + Ctrl + Z` | 画面をズームイン（繰り返すとさらに拡大） |
| `Super + Ctrl + Alt + Z` | 画面を完全にズームアウト |

### ウィンドウのサイズ変更

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左へ拡大 |
| `Super + Equal` | ウィンドウを左へ縮小 |
| `Super + Shift + Minus` | ウィンドウを上へ縮小 |
| `Super + Shift + Equal` | ウィンドウを下へ拡大 |
| `Super + Alt + Minus/Equal` | 同じサイズ変更を小さなステップで |
| `Super + Ctrl + Minus/Equal` | 同じサイズ変更を大きなステップで |
| `Super + Alt + Home` | ウィンドウの幅を保存 |
| `Super + Home` | 保存したウィンドウの幅を復元 |

サイズ変更には0の右にある2つのキーを使います。キーボードに何が刻印されていてもかまいません: USキーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語（JIS）では `-` と `^` です。`Super + K` では、お使いのキーボードの刻印どおりに表示されます。JISでは、`Super + ^` が `Super + Equal` で、`Super + Shift + -`（`=` が入力されます）が `Super + Shift + Minus` です。モニターのスケーリングとパスワードマネージャーは `/` を使います。ほとんどのヨーロッパのレイアウトのように `/` をShiftでしか入力できないレイアウトでは、代わりに右Shiftの左にあるキーを使います（デンマーク語とドイツ語では `-`）。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグループ化を切り替え |
| `Super + Alt + G` | ウィンドウをグループから外す |
| `Super + Alt + Tab` | グループ内のウィンドウを循環 |
| `Super + Alt + Shift + Tab` | グループ内のウィンドウを逆方向に循環 |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを循環 |
| `Super + Alt + 1/2/3/4/5` | グループ内の指定したウィンドウへ移動 |
| `Super + Alt + Arrow` | 矢印の方向へウィンドウをグループに入れる。その側のモニターにあるものも含みます |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動 |

## システムコントロール

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | オーディオパネル    |
| `Super + Ctrl + B`           | Bluetoothパネル    |
| `Super + Ctrl + N`           | Wifi/ネットワークパネル    |
| `Super + Ctrl + D`           | ディスプレイパネル    |
| `Super + Ctrl + P`           | 電源パネル    |
| `Super + Ctrl + X`           | エージェントパネル    |
| `Super + Ctrl + Alt + D`           | カレンダーパネル    |
| `Super + Ctrl + Alt + E`           | 世界時計パネル    |
| `Super + Ctrl + 1-9`           | 位置で指定してバーパネルを切り替え    |
| `Super + Ctrl + S` | 共有メニュー（LocalSend経由） |
| `Super + Ctrl + C` | キャプチャメニュー（スクリーンショット、録画、カラーピッカー） |
| `Super + Ctrl + O` | 切り替えメニュー |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコード |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを起動 |
| `Power` key | システムメニュー |
| `Super + Shift + Copilot` key | Omarchyメニュー |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の明るさを最大に |
| `Shift + Brightness Down` | 画面の明るさを最小に |
| `Alt + Brightness Up/Down` | 正確な1%刻みの明るさ変更 |
| `Alt + Volume Up/Down` | 正確な1%刻みの音量変更 |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく／暗く |
| `Keyboard Backlight` | キーボードバックライトのレベルを循環 |
| `Ctrl + Brightness Up/Down` | 専用キーのないキーボードでキーボードバックライトを明るく／暗く |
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
| `Super + Shift + Q` or `Calculator` key  | 電卓（Omacalc）    |
| `Super + Shift + D`           | Docker（lazydocker、インストール後）    |
| `Super + Shift + T`           | アクティビティ（btop）    |
| `Super + Shift + N`           | エディタ（Plain、または選択したデフォルト）  |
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
| `Super + Shift + W`           | 執筆（Omawrite）  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X（新規投稿） |
| `Super + Shift + Y`           | YouTube |

ホットキーの変更や追加は _Setup > Keyboard > Keybindings_ で行います。

中国版では、中国本土で動作しないサービス向けのホットキーは現地の代替サービスへつながります: `Super + Shift + A` はDeepSeekを開き、`Super + Shift + Alt + A` はQwen、`Super + Shift + Y` はBilibili、`Super + Shift + S` はAmap、`Super + Shift + X` はWeiboを開きます。Spotify、Signal、HEY、WhatsApp、Google Messages、Google Photosのホットキーは、そこでは未割り当てにされています。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` に対応するアプリですべて選択    |
| `Super + C`           | コピー    |
| `Super + X`           | 切り取り（ターミナルでは不可）    |
| `Super + V`           | 貼り付け    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これらはターミナルを含め、どこでも動作します。[クリップボード](11-unified-clipboard-history.md)を参照してください。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影。Print Screenキーのないキーボード用） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | メニューを省略して音声なしで画面録画（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカメラオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカメラオーバーレイを大きくする |
| `Alt + Shift + L` | ウェブアプリまたはブラウザから現在のURLをコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` にダウンロード |
| `Alt + Space` | ディクテーションを開始／停止（_Setup > Defaults > Dictation_ が必要） |
| `Right Alt` | 押している間ディクテーション（_Setup > Defaults > Dictation_ が必要） |

画面録画では、ホットキーを押すとまず使う音声を尋ねてから録画を開始します。もう一度押すと停止します。詳しくは[スクリーンショットと録画](14-screenshots-recording.md)を参照してください。

すべてのキャプチャオプションは、Omarchyメニュー（`Super + Space`）の _Trigger > Capture_ からも利用できます。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対応: 開くか、唯一のボタンを押すか、選択肢から選ぶか、選択肢がない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知の消音を切り替え  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` も可） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` も可） |
| `Super + Backspace` | ウィンドウの透明度を切り替え |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替え |

独自の背景画像はOmarchyメニューの _Install > Style > Background_ で追加できます。

すべてのスタイルオプションはOmarchyメニューの _Appearance_（`Super + Space`）からも利用できます。

## トグル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替え |
| `Super + Ctrl + Delete` | ノートパソコンのディスプレイのオン／オフを切り替え |
| `Super + Ctrl + Alt + Delete` | ノートパソコンのディスプレイのミラーリングを切り替え |
| `Super + Shift + Space` | トップバーを切り替え  |
| `Shift + Play` | 次のメディアソースへ切り替え |
| `Super + Shift + Backspace` | ウィンドウギャップを切り替え |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替え（トップバー＋ウィンドウギャップ） |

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
| `Super + Ctrl + Alt + W` | 天気の通知表示を切り替え  |

## Tmux

ほとんどのTmuxホットキーはプレフィックスキーから始まります: 押して放し、次に次のキーを押します。プレフィックスは `Ctrl + Space` です（`Ctrl + B` も使えます）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できます。Tmuxについては[ターミナル](25-terminal.md#tmux)を参照してください。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | ペインを横に分割（垂直） |
| `Prefix + h` | ペインを下に分割（水平） |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインのズームを切り替え（フルスクリーン） |
| `Alt + Return` | ペインを下に分割（プレフィックスなし） |
| `Alt + Shift + Return` | ペインを横に分割（プレフィックスなし） |
| `Alt + Escape` | ペインを終了（プレフィックスなし） |
| `Ctrl + Alt + Arrows` | ペイン間を移動 |
| `Ctrl + Alt + Shift + Arrows` | ペインのサイズを変更 |

### ウィンドウ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新しいウィンドウ |
| `Prefix + k` | ウィンドウを終了 |
| `Prefix + r` | ウィンドウの名前を変更 |
| `Alt + 1-9` | 指定したウィンドウへ移動 |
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
| `Prefix + s` | セッションの一覧を表示 |
| `Prefix + d` | セッションからデタッチ |

### コピーモード（viスタイル）

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始（コピーモード中） |
| `y` | 選択範囲をコピー（コピーモード中） |

### 一般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込み |
| `Prefix + ?` | Tmuxのホットキーを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmuxレイアウト関数

これらの関数はTmuxセッション内で実行する必要があります。各関数の見た目については[Tmuxレイアウト関数](25-terminal.md#tmux-layout-functions)を参照してください。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディタ、AI、ターミナルを備えた開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tds` | エディタ、diffウォッチャー、ターミナル、opencodeを備えた開発スクエアを作成 |
| `tsl <count> <command>` | マルチペインのスウォームレイアウトを作成 |

## Ghosttyターミナル

Ghosttyは、Omarchyメニューの _Install > Terminal_ からインストールできる[ターミナル](25-terminal.md)の1つです。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しいスプリット |
| `Ctrl + Shift + O` | 横に新しいスプリット |
| `Ctrl + Alt + Arrows` | スプリット間を移動 |
| `Super + Ctrl + Shift + Arrows` | スプリットを10行分サイズ変更 |
| `Super + Ctrl + Shift + Alt + Arrows` | スプリットを100行分サイズ変更 |
| `Ctrl + Shift + T` | 新しいタブ  |
| `Ctrl + Shift + Arrows` | タブ間を移動 |
| `Alt + Numbers` | 指定したタブへ移動 |
| `Shift + Pg Up/Down` | 履歴をスクロール |
| `Ctrl + Left mouse` | リンクをブラウザで開く |

## ファイルマネージャー

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | パスへ移動                     |
| `Space`               | ファイルをプレビュー（矢印で移動） |
| `Alt + Up`       | 親フォルダへ上がる        |

## Neovim (w/ lazyvim)

### ナビゲーション

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンドオプションを表示            |
| `Space Space`              | ファジー検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替え                  |
| `Space G G`                | gitコントロールを表示               |
| `Space S G`                | ファイルの内容を検索             |
| `Ctrl + W W`               | サイドバーとエディタ間を移動 |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更          |
| `Shift + H`                      | 左のファイルタブへ移動             |
| `Shift + L`                      | 右のファイルタブへ移動            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバー使用中

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新しいファイルを追加      |
| `Shift + A`                | 親ディレクトリに新しいサブディレクトリを追加    |
| `D`                        | ハイライトされたファイル／ディレクトリを削除     |
| `M`                        | ハイライトされたファイル／ディレクトリを移動       |
| `R`                        | ハイライトされたファイル／ディレクトリの名前を変更     |
| `?`                        | すべてのコマンドのヘルプを表示      |

[LazyVimで設定されたすべてのNeovimホットキーを見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと完全な絵文字ピッカーが表示され、選択したものを今使っているアプリにそのまま入力できます。あるいは、これらのクイックアクセスオプションも使えます。`Shift + CapsLock` を押し、放してから、続く2つのキーを入力してください。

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
| `Shift + CapsLock M W` | 🤞 | 願う       |
| `Shift + CapsLock M R` | 🤘 | ロック       |
| `Shift + CapsLock M K` | 😘 | キス       |
| `Shift + CapsLock M E` | 🙄 | 目をぐるり    |
| `Shift + CapsLock M I` | 😉 | ウィンク       |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ      |
| `Shift + CapsLock M M` | 💰 | お金      |
| `Shift + CapsLock M X` | 🎉 | 祝う |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 乾杯      |
| `Shift + CapsLock M O` |👌 | オーケー |
| `Shift + CapsLock M G` |👋 | あいさつ |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 頭が吹っ飛ぶ |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — （エムダッシュ）   |
| `Shift + CapsLock Space N` | あなたの名前（セットアップ時に入力したもの）  |
| `Shift + CapsLock Space E` | あなたのメールアドレス（セットアップ時に入力したもの）  |

自分用をもっと追加するには `~/.XCompose` を編集し、ターミナルで `omarchy restart xcompose` を実行して変更を反映させてください。
