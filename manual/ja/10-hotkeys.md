# ホットキー

これは Omarchy が設定するすべてのホットキーのリファレンスだ。暗記する必要はない。`Super + K` で主要なホットキーがすべて画面に表示される（Tmux 用は `Super + Alt + K`、Herdr 用は `Super + Ctrl + K`）。始めたばかりなら、まず [ウィンドウとワークスペース](08-navigation.md) を読むこと。

Super は PC キーボードでは Windows キー、Mac では Command キーだ。

## ホットキーの配置の仕組み

すべてのホットキーは、その修飾キーで決まるプレーンの上にあり、各プレーンには一つの仕事がある。これでホットキーが混ざり合わず、大抵はどこに何があるか推測できる。

| プレーン | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム：ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` 全画面 |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディター |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションとお知らせ | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない。

- `Super + Shift + B` はブラウザを開く。`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く。`Super + Shift + Alt + E` は新規メールを開始する
- `Super + F` は全画面になる。`Super + Alt + F` は全幅になる
- `Super + Ctrl + C` はキャプチャメニューを開く。`Super + Ctrl + Alt + C` はメニューを省略してスクリーンショットを撮る

ホットキーを追加するときは：

1. 何をするかでプレーンを選び、次にキーを選ぶ。
2. 場所を作るために既存のホットキーを動かさない。適切なプレーンで空いているキーを探す。
3. `Alt` は、それがないホットキーのバリエーションにだけ使う。

便利なため、これらの規則を破るホットキーがいくつかある。矢印や `Tab` との `Shift` はアプリを開く代わりに移動したり逆方向になったりし、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作する。これらは例外であって、真似すべきパターンではない。

デフォルトが合わない場合（たとえば Windows のようにスクリーンショットに `Super + Shift + S` が欲しい場合）は、Omarchy メニューの _Setup > Keyboard > Keybindings_ で割り当て直す。

## 移動

これらの詳しい説明は [ウィンドウとワークスペース](08-navigation.md) を見ること。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchy メニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + D` | エージェントとの対話を開始または停止（終了するには "stop" と言う） |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピューターをロック |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmux ホットキーを表示 |
| `Super + Ctrl + K` | herdr ホットキーを表示 |
| `Super + I` | 入力言語を切り替え（複数のレイアウトまたは入力方式がある場合） |
| `Super + Shift + I` | 入力言語を戻す |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` or `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T` | ウィンドウのタイリングとフローティングを切り替え |
| `Super + J` | ウィンドウの位置を切り替え（水平と垂直） |
| `Super + O` | ウィンドウを sticky'n'floating に切り替え |
| `Super + F` | 全画面にする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内で全画面にする |
| `Super + Arrow` | 矢印の方向のウィンドウへフォーカスを移動し、画面の端ではその側のモニターへ渡る |
| `Super + Shift + Arrow` | 矢印の方向の別のウィンドウと入れ替え、その側のモニターにあるものも含む |
| `Super + Left Mouse` | ウィンドウをドラッグして回る |
| `Super + Right Mouse` | ウィンドウをリサイズ |
| `Alt + Tab` | アクティブなワークスペースのウィンドウを前に順に切り替え |
| `Alt + Shift + Tab` | アクティブなワークスペースのウィンドウを後ろに順に切り替え |

### レイアウト

| ホットキー | 機能 |
| --- | --- |
| `Super + L` | dwindle、floating、scrolling レイアウトを順に切り替え |
| `Super + Alt + L` | レイアウトを逆順に切り替え |

### ワークスペース

| ホットキー | 機能 |
| --- | --- |
| `Super + 1…9/0` | フォーカスがあるモニターで特定のワークスペースへ移動（0 は 10） |
| `Super + Tab` | フォーカスがあるモニターで次のワークスペースへ移動 |
| `Super + Shift + Tab` | フォーカスがあるモニターで前のワークスペースへ移動 |
| `Super + Ctrl + Tab` | フォーカスがあるモニターで以前のワークスペースへ移動 |
| `Super + Shift + 1…9/0` | フォーカスがあるモニターのワークスペースへウィンドウを移動 |
| `Super + Shift + Alt + 1…9/0` | 付いていかずに、フォーカスがあるモニターのワークスペースへウィンドウを移動 |
| `Super + Scroll Wheel` | フォーカスがあるモニターでワークスペースをスクロール |
| `Super + S` | フルスクラッチパッドを切り替え |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + U` | エージェントが邪魔にならないところで作業するエージェントワークスペースを表示または非表示 |
| `Super + the key above Tab` (grave on US layouts) | Quake コンソールを切り替え |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウを Quake コンソールへ移動 |

タッチパッドでは、3 本指と 4 本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールを開くことができる。ジェスチャーは [キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md) を見ること。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | その方向のモニターへウィンドウを移動 |
| `Super + Shift + Alt + Arrows` | その方向のモニターへワークスペースを移動 |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを前に順に切り替え |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを後ろに順に切り替え |
| `Super + /` | モニターのスケーリング選択肢を前に進む |
| `Super + Alt + /` | モニターのスケーリング選択肢を後ろに戻る |
| `Super + Ctrl + Z` | 画面をズームイン（繰り返すとさらにズーム） |
| `Super + Ctrl + Alt + Z` | 画面を完全にズームアウト |

### ウィンドウのリサイズ

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左へ広げる |
| `Super + Equal` | ウィンドウを左へ縮める |
| `Super + Shift + Minus` | ウィンドウを上へ縮める |
| `Super + Shift + Equal` | ウィンドウを下へ広げる |
| `Super + Alt + Minus/Equal` | より小さいステップで同じリサイズ |
| `Super + Ctrl + Minus/Equal` | より大きいステップで同じリサイズ |
| `Super + Alt + Home` | ウィンドウの幅を保存 |
| `Super + Home` | 保存したウィンドウの幅を復元 |

リサイズは 0 の右にある 2 つのキーを使う。キーボードに何と印字されているかは問わない。米国キーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語 (JIS) では `-` と `^` だ。`Super + K` ではキーボードに印字されている通りに表示される。JIS では `Super + ^` が `Super + Equal` で、`Super + Shift + -`（`=` を入力する）は `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように Shift でしか `/` を入力できないレイアウトでは、代わりに右 Shift の左のキーを使う（デンマーク語とドイツ語では `-`）。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグループ化を切り替え |
| `Super + Alt + G` | ウィンドウをグループ化から出す |
| `Super + Alt + Tab` | グループ内のウィンドウを順に切り替え |
| `Super + Alt + Shift + Tab` | グループ内のウィンドウを逆順に切り替え |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを順に切り替え |
| `Super + Alt + 1/2/3/4/5` | グループ内の特定のウィンドウへ移動 |
| `Super + Alt + Arrow` | 矢印の方向へウィンドウをグループに入れ、その側のモニターにあるものも含む |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動 |

## システムコントロール

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | オーディオパネル    |
| `Super + Ctrl + B`           | Bluetooth パネル    |
| `Super + Ctrl + N`           | Wi-Fi/ネットワークパネル    |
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
| `Shift + Brightness Up` | 画面の明るさを最大 |
| `Shift + Brightness Down` | 画面の明るさを最小 |
| `Alt + Brightness Up/Down` | 正確な 1% の明るさ変更 |
| `Alt + Volume Up/Down` | 正確な 1% の音量変更 |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく/暗く |
| `Keyboard Backlight` | キーボードバックライトのレベルを順に切り替え |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードでキーボードバックライトを明るく/暗く |
| `Mic Mute` | マイクをミュート |
| `Shift + Mute` | オーディオ出力を切り替え |
| `Touchpad Toggle` | タッチパッドをオンまたはオフ |
| `Display` key | ワークスペースレイアウトを順に切り替え |
| `Alt + Play` | 次のトラック |
| `Alt + Shift + Play` | 前のトラック |

## アプリの起動

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Return`           | ターミナル    |
| `Super + Alt + Return` | Tmux ターミナル |
| `Super + Ctrl + Return` | Herdr（エージェントマネージャー） |
| `Super + Shift + Return` or `Super + Shift + B`  | ブラウザ    |
| `Super + Shift + Alt + B`           | ブラウザ（プライベート/シークレット）    |
| `Super + Shift + F`           | ファイルマネージャー    |
| `Super + Shift + Alt + F`           | ターミナルの cwd でファイルマネージャー    |
| `Super + Shift + M`           | 音楽 (Spotify)    |
| `Super + Shift + Alt + M`           | 音楽 (cliamp)    |
| `Super + Shift + /`           | パスワードマネージャー (1password)    |
| `Super + Shift + Q` or `Calculator` key  | 電卓 (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker、インストール後)    |
| `Super + Shift + T`           | アクティビティ (btop)    |
| `Super + Shift + N`           | エディター (Plain、または選択したデフォルト)  |
| `Super + Shift + C`           | カレンダー ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | メール ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | 新規メール ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | メッセンジャー (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | メッセンジャー (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | メッセンジャー (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | 執筆 (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X（新規投稿） |
| `Super + Shift + Y`           | YouTube |

ホットキーの変更や追加は _Setup > Keyboard > Keybindings_ で行う。

中国版では、中国本土で動作しないサービスのホットキーは現地の代替サービスへ向かう。`Super + Shift + A` は DeepSeek を開き、`Super + Shift + Alt + A` は Qwen、`Super + Shift + Y` は Bilibili、`Super + Shift + S` は Amap、`Super + Shift + X` は Weibo を開く。Spotify、Signal、HEY、WhatsApp、Google Messages、Google Photos のホットキーはそこでは割り当てなしのままになる。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` をサポートするアプリで全て選択    |
| `Super + C`           | コピー    |
| `Super + X`           | カット（ターミナルでは不可）    |
| `Super + V`           | 貼り付け    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これらはターミナルを含め、どこでも動作する。[クリップボード](11-unified-clipboard-history.md) を見ること。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影、Print Screen キーがないキーボード向け） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | 音声なしで画面録画し、メニューを省略（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカメラオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカメラオーバーレイを大きくする |
| `Alt + Shift + L` | ウェブアプリまたはブラウザから現在の URL をコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` へダウンロード |
| `Alt + Space` | ディクテーションを開始/停止（_Setup > Defaults > Dictation_ が必要） |
| `Right Alt` | 押している間ディクテーション（_Setup > Defaults > Dictation_ が必要） |

画面録画では、ホットキーはまずどの音声が欲しいか尋ね、それから録画を開始する。もう一度押すと停止する。詳細は [スクリーンショットと録画](14-screenshots-recording.md) を見ること。

すべてのキャプチャ選択肢は Omarchy メニュー（`Super + Space`）の _Trigger > Capture_ からもアクセスできる。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対応する：開くか、その唯一のボタンを押すか、その選択肢から選ぶか、何もない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を制御  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知を黙らせるのを切り替え  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` も同様） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` も同様） |
| `Super + Backspace` | ウィンドウの透明度を切り替え |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替え |

自分の背景画像は Omarchy メニューの _Install > Style > Background_ で追加する。

すべてのスタイル選択肢は Omarchy メニュー（`Super + Space`）の _Appearance_ からもアクセスできる。

## 切り替え

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替え |
| `Super + Ctrl + Delete` | ラップトップディスプレイのオン/オフを切り替え |
| `Super + Ctrl + Alt + Delete` | ラップトップディスプレイのミラーリングを切り替え |
| `Super + Shift + Space` | トップバーを切り替え  |
| `Shift + Play` | 次のメディアソースへ切り替え |
| `Super + Shift + Backspace` | ウィンドウギャップを切り替え |
| `Super + Ctrl + Alt + F` | 全画面デスクトップを切り替え（トップバーとウィンドウギャップ） |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを見る  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーを消す  |

## お知らせ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示  |
| `Super + Ctrl + Alt + W` | 天気を通知として表示を切り替え  |

## Tmux

ほとんどの Tmux ホットキーはプレフィックスキーから始まる。押して、離して、次に次のキーを押す。プレフィックスは `Ctrl + Space` だ（`Ctrl + B` も動作する）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できる。Tmux とは何かは [ターミナル](25-terminal.md#tmux) を見ること。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | 隣にペインを分割（垂直） |
| `Prefix + h` | 下にペインを分割（水平） |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインズームを切り替え（全画面） |
| `Alt + Return` | 下にペインを分割（プレフィックスなし） |
| `Alt + Shift + Return` | 隣にペインを分割（プレフィックスなし） |
| `Alt + Escape` | ペインを終了（プレフィックスなし） |
| `Ctrl + Alt + Arrows` | ペイン間を移動 |
| `Ctrl + Alt + Shift + Arrows` | ペインをリサイズ |

### ウィンドウ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新規ウィンドウ |
| `Prefix + k` | ウィンドウを終了 |
| `Prefix + r` | ウィンドウの名前を変更 |
| `Alt + 1-9` | 特定のウィンドウへ移動 |
| `Alt + Arrow Left/Right` | ウィンドウ間を移動 |
| `Alt + Shift + Arrow Left/Right` | ウィンドウを左/右へ移動 |

### セッション

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新規セッション |
| `Prefix + K` | セッションを終了 |
| `Prefix + R` | セッションの名前を変更 |
| `Prefix + N` | 次のセッション |
| `Prefix + P` | 前のセッション |
| `Alt + Arrow Up/Down` | セッション間を移動 |
| `Prefix + s` | セッションを一覧 |
| `Prefix + d` | セッションからデタッチ |

### コピーモード (vi スタイル)

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始（コピーモード中） |
| `y` | 選択をコピー（コピーモード中） |

### 全般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込み |
| `Prefix + ?` | Tmux ホットキーを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッションの中で実行しなければならない。各関数がどのようなものかは [Tmux レイアウト関数](25-terminal.md#tmux-layout-functions) を見ること。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディター、AI、ターミナルで開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tds` | エディター、diff ウォッチャー、ターミナル、opencode で開発スクエアを作成 |
| `tsl <count> <command>` | マルチペインのスウォームレイアウトを作成 |

## Ghostty ターミナル

Ghostty は Omarchy メニューの _Install > Terminal_ を使ってインストールできる [ターミナル](25-terminal.md) の一つだ。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新規スプリット |
| `Ctrl + Shift + O` | 隣に新規スプリット |
| `Ctrl + Alt + Arrows` | スプリット間を移動 |
| `Super + Ctrl + Shift + Arrows` | スプリットを 10 行リサイズ |
| `Super + Ctrl + Shift + Alt + Arrows` | スプリットを 100 行リサイズ |
| `Ctrl + Shift + T` | 新規タブ  |
| `Ctrl + Shift + Arrows` | タブ間を移動 |
| `Alt + Numbers` | 特定のタブへ移動 |
| `Shift + Pg Up/Down` | 履歴をスクロール |
| `Ctrl + Left mouse` | リンクをブラウザで開く |

## ファイルマネージャー

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | パスへ移動                     |
| `Space`               | ファイルをプレビュー（矢印で移動） |
| `Alt + Up`       | 親フォルダーへ上がる        |

## Neovim (w/ lazyvim)

### 移動

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンド選択肢を表示            |
| `Space Space`              | ファジー検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替え                  |
| `Space G G`                | git コントロールを表示               |
| `Space S G`                | ファイル内容を検索             |
| `Ctrl + W W`               | サイドバーとエディター間をジャンプ |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更          |
| `Shift + H`                      | 左のファイルタブへ移動             |
| `Shift + L`                      | 右のファイルタブへ移動            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバー内では

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新規ファイルを追加      |
| `Shift + A`                | 親ディレクトリに新規サブディレクトリを追加    |
| `D`                        | ハイライトしたファイル/ディレクトリを削除     |
| `M`                        | ハイライトしたファイル/ディレクトリを移動       |
| `R`                        | ハイライトしたファイル/ディレクトリの名前を変更     |
| `?`                        | すべてのコマンドのヘルプを表示      |

[LazyVim が設定する Neovim ホットキーをすべて見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと、今いるアプリに選んだものをそのまま入力する完全な絵文字ピッカーを表示できる。あるいは、これらのクイックアクセス選択肢も使える。`Shift + CapsLock` を押して、離して、次に続く 2 つのキーを入力する。

| ホットキー       | EM | ヒント       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 笑顔      |
| `Shift + CapsLock M C` | 😂 | 泣く        |
| `Shift + CapsLock M L` | 😍 | 大好き       |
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
| `Shift + CapsLock M O` |👌 | OK |
| `Shift + CapsLock M G` |👋 | あいさつ |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 頭が吹っ飛ぶ |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | あなたの名前（セットアップ時に入力したもの）  |
| `Shift + CapsLock Space E` | あなたのメール（セットアップ時に入力したもの）  |

自分のものをさらに追加するには `~/.XCompose` を編集し、次にターミナルで `omarchy restart xcompose` を実行して変更を反映させる。
