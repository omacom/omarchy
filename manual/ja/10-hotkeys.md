# ホットキー

これは Omarchy が設定するすべてのホットキーのリファレンスだ。暗記する必要はない。`Super + K` で主要なホットキーがすべて画面に表示される（Tmux 用は `Super + Alt + K`、Herdr 用は `Super + Ctrl + K`）。始めたばかりなら、まず [ウィンドウとワークスペース](08-navigation.md) を読んでほしい。

Super は PC キーボードでは Windows キー、Mac キーボードでは Command キーだ。

## ホットキーの配置の仕組み

すべてのホットキーは、その修飾キーで決まるプレーンの上に置かれ、各プレーンには1つの役割がある。だからホットキー同士が混ざり合わず、たいていはどこに何があるか推測できる。

| プレーン | そこに置かれるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム。ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` 全画面 |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディタ |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない。

- `Super + Shift + B` はブラウザを開く。`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く。`Super + Shift + Alt + E` は新規メールを開始する
- `Super + F` は全画面になる。`Super + Alt + F` は全幅になる
- `Super + Ctrl + C` はキャプチャメニューを開く。`Super + Ctrl + Alt + C` はメニューを省略してスクリーンショットを撮る

ホットキーを追加するときは次のようにする。

1. それが何をするかでプレーンを選び、次にキーを選ぶ。
2. 場所を作るために既存のホットキーを動かさない。適切なプレーンで空いているキーを探す。
3. `Alt` は、それがないホットキーのバリエーションにだけ使う。

便利だからという理由でこれらのルールを破っているホットキーがいくつかある。矢印や `Tab` と組み合わせた `Shift` はアプリを開くのではなく移動や逆方向への操作を行い、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作する。これらは例外であって、真似すべきパターンではない。

デフォルトが合わない場合（例えば Windows のようにスクリーンショットに `Super + Shift + S` を使いたい場合）は、Omarchy メニューの _Setup > Keyboard > Keybindings_ で割り当てを変更できる。

## ナビゲーション

これらの操作の手順については [ウィンドウとワークスペース](08-navigation.md) を参照してほしい。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchy メニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + D` | Omi との会話を開始または停止（終了するには "stop" と言う） |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピュータをロック |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmux のホットキーを表示 |
| `Super + Ctrl + K` | herdr のホットキーを表示 |
| `Super + I` | 入力言語を切り替え（複数のレイアウトまたは入力方式がある場合） |
| `Super + Shift + I` | 入力言語を逆方向に切り替え |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` または `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T` | ウィンドウのタイル表示／フローティングを切り替え |
| `Super + J` | ウィンドウの位置を切り替え（水平／垂直） |
| `Super + O` | ウィンドウを sticky'n'floating に飛び出させる切り替え |
| `Super + F` | 全画面にする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内で全画面にする |
| `Super + Arrow` | 矢印の方向にあるウィンドウにフォーカスを移動。画面の端ではその側にあるモニターへ渡る |
| `Super + Shift + Arrow` | 矢印の方向にある別のウィンドウと入れ替え。その側のモニターにあるウィンドウも含む |
| `Super + Left Mouse` | ウィンドウをドラッグして移動 |
| `Super + Right Mouse` | ウィンドウのサイズを変更 |
| `Alt + Tab` | アクティブなワークスペース上のウィンドウを前方へ循環 |
| `Alt + Shift + Tab` | アクティブなワークスペース上のウィンドウを後方へ循環 |

### レイアウト

| ホットキー | 機能 |
| --- | --- |
| `Super + L` | dwindle、floating、scrolling レイアウトを循環 |
| `Super + Alt + L` | レイアウトを逆方向に循環 |

### ワークスペース

| ホットキー | 機能 |
| --- | --- |
| `Super + 1…9/0` | フォーカス中のモニター上の特定のワークスペースへジャンプ（0 は 10） |
| `Super + Tab` | フォーカス中のモニター上の次のワークスペースへジャンプ |
| `Super + Shift + Tab` | フォーカス中のモニター上の前のワークスペースへジャンプ |
| `Super + Ctrl + Tab` | フォーカス中のモニター上の以前のワークスペースへジャンプ |
| `Super + Shift + 1…9/0` | ウィンドウをフォーカス中のモニター上のワークスペースへ移動 |
| `Super + Shift + Alt + 1…9/0` | ウィンドウをフォーカス中のモニター上のワークスペースへ移動するが、追随しない |
| `Super + Scroll Wheel` | フォーカス中のモニター上のワークスペースをスクロール |
| `Super + S` | フルスクラッチパッドを切り替え |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + U` | エージェント用ワークスペースを表示または非表示。エージェントが邪魔にならない場所で作業する場所 |
| `Super + the key above Tab` (grave on US layouts) | Quake コンソールを切り替え |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウを Quake コンソールへ移動 |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールの表示ができる。ジェスチャーについては [キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md) を参照してほしい。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | ウィンドウをその方向にあるモニターへ移動 |
| `Super + Shift + Alt + Arrows` | ワークスペースをその方向にあるモニターへ移動 |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを前方へ循環 |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを後方へ循環 |
| `Super + /` | モニターのスケーリング選択肢を前方へ進む |
| `Super + Alt + /` | モニターのスケーリング選択肢を後方へ進む |
| `Super + Ctrl + Z` | 画面を拡大（繰り返すとさらに拡大） |
| `Super + Ctrl + Alt + Z` | 画面を完全に縮小 |

### ウィンドウのサイズ変更

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左へ拡大 |
| `Super + Equal` | ウィンドウを左へ縮小 |
| `Super + Shift + Minus` | ウィンドウを上へ縮小 |
| `Super + Shift + Equal` | ウィンドウを下へ拡大 |
| `Super + Alt + Minus/Equal` | より小さなステップで同じサイズ変更 |
| `Super + Ctrl + Minus/Equal` | より大きなステップで同じサイズ変更 |
| `Super + Alt + Home` | ウィンドウの幅を保存 |
| `Super + Home` | 保存したウィンドウの幅を復元 |

サイズ変更では 0 の右にある2つのキーを使う。キーボードに何と印字されているかは関係ない。US キーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語（JIS）では `-` と `^` だ。`Super + K` では、自分のキーボードに印字されているとおりに表示される。JIS では、`Super + ^` が `Super + Equal` で、`Super + Shift + -`（`=` と入力される）は `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように Shift と組み合わせてのみ `/` と入力できるレイアウトでは、代わりに右 Shift の左にあるキーを使う（デンマーク語とドイツ語では `-`）。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグループ化を切り替え |
| `Super + Alt + G` | ウィンドウをグループ化から外す |
| `Super + Alt + Tab` | グループ内のウィンドウを循環 |
| `Super + Alt + Shift + Tab` | グループ内のウィンドウを逆方向に循環 |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを循環 |
| `Super + Alt + 1/2/3/4/5` | グループ内の特定のウィンドウへジャンプ |
| `Super + Alt + Arrow` | 矢印の方向へウィンドウをグループに入れる。その側のモニターにあるウィンドウも含む |
| `Super + Ctrl + Left/Right` | タイル表示グループ内のウィンドウ間を移動 |

## システムコントロール

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | オーディオパネル    |
| `Super + Ctrl + B`           | Bluetooth パネル    |
| `Super + Ctrl + N`           | Wi-Fi／ネットワークパネル    |
| `Super + Ctrl + D`           | ディスプレイパネル    |
| `Super + Ctrl + P`           | 電源パネル    |
| `Super + Ctrl + X`           | エージェントパネル    |
| `Super + Ctrl + Alt + D`           | カレンダーパネル    |
| `Super + Ctrl + Alt + E`           | 世界時計パネル    |
| `Super + Ctrl + 1-9`           | 位置でバーパネルを切り替え    |
| `Super + Ctrl + S` | 共有メニュー（LocalSend 経由） |
| `Super + Ctrl + C` | キャプチャメニュー（スクリーンショット、録画、カラーピッカー） |
| `Super + Ctrl + O` | 切り替えメニュー |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコード |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを開始 |
| `Power` key | システムメニュー |
| `Super + Shift + Copilot` key | Omarchy メニュー |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の輝度を最大にする |
| `Shift + Brightness Down` | 画面の輝度を最小にする |
| `Alt + Brightness Up/Down` | 1% 単位で正確に輝度を変更 |
| `Alt + Volume Up/Down` | 1% 単位で正確に音量を変更 |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく／暗くする |
| `Keyboard Backlight` | キーボードバックライトのレベルを循環 |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードでキーボードバックライトを明るく／暗くする |
| `Mic Mute` | マイクをミュート |
| `Shift + Mute` | オーディオ出力を切り替え |
| `Touchpad Toggle` | タッチパッドのオン／オフを切り替え |
| `Display` key | ワークスペースレイアウトを循環 |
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
| `Super + Shift + W`           | ライティング（Omawrite）  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X（新規投稿） |
| `Super + Shift + Y`           | YouTube |

ホットキーの変更や追加は _Setup > Keyboard > Keybindings_ で行う。

中国版では、中国本土で動作しないサービス用のホットキーは現地の代替サービスへ向かう。`Super + Shift + A` は DeepSeek を開き、`Super + Shift + Alt + A` は Qwen、`Super + Shift + Y` は Bilibili、`Super + Shift + S` は Amap、`Super + Shift + X` は Weibo を開く。Spotify、Signal、HEY、WhatsApp、Google Messages、Google Photos のホットキーはそこでは未割り当てになっている。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` をサポートするアプリですべて選択    |
| `Super + C`           | コピー    |
| `Super + X`           | 切り取り（ターミナルでは不可）    |
| `Super + V`           | 貼り付け    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これらはターミナルを含め、どこでも動作する。[クリップボード](11-unified-clipboard-history.md) を参照してほしい。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影。Print Screen キーがないキーボード用） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | メニューを省略して音声なしで画面録画（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへ |
| `Super + Alt + [` | 録画中に Web カメラのオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中に Web カメラのオーバーレイを大きくする |
| `Alt + Shift + L` | Web アプリまたはブラウザから現在の URL をコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` へダウンロード |
| `Alt + Space` | ディクテーションを開始／停止（_Setup > Dictation > Engine_ が必要） |
| `Right Alt` | 押している間ディクテーション（_Setup > Dictation > Engine_ が必要） |

画面録画では、ホットキーを押すとまずどの音声を使うか尋ねられ、それから録画が開始される。もう一度押すと停止する。詳細は [スクリーンショットと録画](14-screenshots-recording.md) を参照してほしい。

すべてのキャプチャオプションは、Omarchy メニュー（`Super + Space`）の _Trigger > Capture_ からも利用できる。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対して操作する。開く、その唯一のボタンを押す、その選択肢から選ぶ、または何もない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作 |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知のサイレンスを切り替え  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` も可） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` も可） |
| `Super + Backspace` | ウィンドウの透明度を切り替え |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替え |

自分の背景画像を追加するには、Omarchy メニューの _Appearance > Background > Install_ を使う。

すべてのスタイルオプションは、Omarchy メニュー（`Super + Space`）の _Appearance_ からも利用できる。

## トグル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替え |
| `Super + Ctrl + Delete` | ノート PC ディスプレイのオン／オフを切り替え |
| `Super + Ctrl + Alt + Delete` | ノート PC ディスプレイのミラーリングを切り替え |
| `Super + Shift + Space` | トップバーを切り替え  |
| `Shift + Play` | 次のメディアソースへ切り替え |
| `Super + Shift + Backspace` | ウィンドウの隙間を切り替え |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替え（トップバー＋ウィンドウの隙間） |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを表示  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーをクリア  |

## お知らせ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示  |
| `Super + Ctrl + Alt + W` | 天気を通知として切り替え  |

## Tmux

ほとんどの Tmux ホットキーはプレフィックスキーから始まる。押して、離して、それから次のキーを押す。プレフィックスは `Ctrl + Space` だ（`Ctrl + B` も動作する）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できる。Tmux とは何かについては [ターミナル](25-terminal.md#tmux) を参照してほしい。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | ペインを横に分割（垂直） |
| `Prefix + h` | ペインを下に分割（水平） |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインのズームを切り替え（全画面） |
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

### コピーモード（vi スタイル）

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始（コピーモード内） |
| `y` | 選択範囲をコピー（コピーモード内） |

### 全般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込み |
| `Prefix + ?` | Tmux のホットキーを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッション内で実行しなければならない。各関数がどのようなものかについては [Tmux レイアウト関数](25-terminal.md#tmux-layout-functions) を参照してほしい。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディタ、AI、ターミナルで開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tds` | エディタ、diff ウォッチャー、ターミナル、opencode で開発用スクエアを作成 |
| `tsl <count> <command>` | 複数ペインのスウォームレイアウトを作成 |

## Ghostty ターミナル

Ghostty は、Omarchy メニューの _Install > Terminal_ でインストールできる [ターミナル](25-terminal.md) の1つだ。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割 |
| `Ctrl + Shift + O` | 横に新しい分割 |
| `Ctrl + Alt + Arrows` | 分割間を移動 |
| `Super + Ctrl + Shift + Arrows` | 分割を10行分サイズ変更 |
| `Super + Ctrl + Shift + Alt + Arrows` | 分割を100行分サイズ変更 |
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

## Neovim（lazyvim 付き）

### ナビゲーション

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンドオプションを表示            |
| `Space Space`              | ファジー検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替え                  |
| `Space G G`                | git コントロールを表示               |
| `Space S G`                | ファイル内容を検索             |
| `Ctrl + W W`               | サイドバーとエディタ間をジャンプ |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更          |
| `Shift + H`                      | 左のファイルタブへ移動             |
| `Shift + L`                      | 右のファイルタブへ移動            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバー内

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新しいファイルを追加      |
| `Shift + A`                | 親ディレクトリに新しいサブディレクトリを追加    |
| `D`                        | ハイライトされたファイル／ディレクトリを削除     |
| `M`                        | ハイライトされたファイル／ディレクトリを移動       |
| `R`                        | ハイライトされたファイル／ディレクトリの名前を変更     |
| `?`                        | すべてのコマンドのヘルプを表示      |

[LazyVim が設定する Neovim のホットキーをすべて見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと、使っているアプリに選択した絵文字をそのまま入力する完全な絵文字ピッカーを表示できる。または、これらのクイックアクセスオプションも使える。`Shift + CapsLock` を押して離し、それから続く2つのキーを入力する。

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
| `Shift + CapsLock M G` |👋 | 挨拶 |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 衝撃 |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | あなたの名前（セットアップ時に入力したもの）  |
| `Shift + CapsLock Space E` | あなたのメールアドレス（セットアップ時に入力したもの）  |

`~/.XCompose` を編集して自分のものを追加でき、それからターミナルで `omarchy restart xcompose` を実行すると変更が反映される。
