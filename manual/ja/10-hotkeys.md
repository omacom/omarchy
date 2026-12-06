# ホットキー

これは Omarchy が設定するすべてのホットキーのリファレンスだ。暗記する必要はない：`Super + K` で主要なホットキーすべてが画面に表示される（Tmux 用は `Super + Alt + K`、Herdr 用は `Super + Ctrl + K`）。始めたばかりなら、まず [ウィンドウとワークスペース](08-navigation.md) を読んでほしい。

Super は PC キーボードでは Windows キー、Mac キーボードでは Command キーだ。

## ホットキーの配置

すべてのホットキーは修飾キーで決まるプレーン上にあり、各プレーンには1つの役割がある。だからホットキー同士が混ざることはなく、たいてい何がどこにあるか推測できる。

| プレーン | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム：ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` 全画面 |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディター |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない：

- `Super + Shift + B` はブラウザを開く；`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く；`Super + Shift + Alt + E` は新規メールを開始する
- `Super + F` は全画面になる；`Super + Alt + F` は全幅になる
- `Super + Ctrl + C` はキャプチャメニューを開く；`Super + Ctrl + Alt + C` はメニューをスキップしてスクリーンショットを撮る

ホットキーを追加するときは：

1. 何をするかからプレーンを選び、それからキーを選ぶ。
2. 場所を作るために既存のホットキーを移動しない。適切なプレーンで空いているキーを見つける。
3. `Alt` は、それがないホットキーのバリエーションにだけ使う。

便利だからという理由でこれらのルールを破るホットキーも少しある。矢印や `Tab` との `Shift` はアプリを開くのではなく、移動したり逆方向にしたりするし、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作する。これらは例外であり、真似すべきパターンではない。

デフォルトが合わない場合（例えば Windows のようにスクリーンショットに `Super + Shift + S` を使いたい場合）は、Omarchy メニューの _Setup > Keyboard > Keybindings_ で再割り当てする。

## ナビゲーション

これらの詳細な説明は [ウィンドウとワークスペース](08-navigation.md) を参照。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchy メニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピューターをロック |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmux のホットキーを表示 |
| `Super + Ctrl + K` | herdr のホットキーを表示 |
| `Super + I` | 入力言語を切り替える（レイアウトまたは入力方式が複数ある場合） |
| `Super + Shift + I` | 入力言語を元に戻す |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` or `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T` | ウィンドウのタイリング／フローティングを切り替える |
| `Super + J` | ウィンドウの位置を切り替える（水平／垂直） |
| `Super + O` | ウィンドウを sticky'n'floating にポップする切り替え |
| `Super + F` | 全画面にする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内で全画面にする |
| `Super + Arrow` | 矢印の方向にあるウィンドウにフォーカスを移動する。画面の端ではその側のモニターへ移動する |
| `Super + Shift + Arrow` | 矢印の方向にある別のウィンドウと入れ替える。その側のモニターにあるウィンドウも含む |
| `Super + Left Mouse` | ウィンドウをドラッグして移動 |
| `Super + Right Mouse` | ウィンドウのサイズを変更 |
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
| `Super + 1…9/0` | フォーカス中のモニターで指定したワークスペースへ移動（0 は 10） |
| `Super + Tab` | フォーカス中のモニターで次のワークスペースへ移動 |
| `Super + Shift + Tab` | フォーカス中のモニターで前のワークスペースへ移動 |
| `Super + Ctrl + Tab` | フォーカス中のモニターで以前のワークスペースへ移動 |
| `Super + Shift + 1…9/0` | フォーカス中のモニターのワークスペースへウィンドウを移動 |
| `Super + Shift + Alt + 1…9/0` | フォーカス中のモニターのワークスペースへウィンドウを移動するが、追従しない |
| `Super + Scroll Wheel` | フォーカス中のモニターのワークスペースをスクロールして移動 |
| `Super + S` | フルスクラッチパッドを切り替える |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + the key above Tab` (grave on US layouts) | Quake コンソールを切り替える |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウを Quake コンソールへ移動 |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールの表示ができる。ジェスチャーは [キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md) を参照。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | その方向のモニターへウィンドウを移動 |
| `Super + Shift + Alt + Arrows` | その方向のモニターへワークスペースを移動 |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを順方向に切り替える |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを逆方向に切り替える |
| `Super + /` | モニターのスケーリング選択肢を順に進める |
| `Super + Alt + /` | モニターのスケーリング選択肢を逆に進める |
| `Super + Ctrl + Z` | 画面をズームイン（繰り返すとさらにズーム） |
| `Super + Ctrl + Alt + Z` | 画面から完全にズームアウト |

### ウィンドウのリサイズ

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左へ拡大 |
| `Super + Equal` | ウィンドウを左へ縮小 |
| `Super + Shift + Minus` | ウィンドウを上へ縮小 |
| `Super + Shift + Equal` | ウィンドウを下へ拡大 |
| `Super + Alt + Minus/Equal` | 同じリサイズを小さいステップで実行 |
| `Super + Ctrl + Minus/Equal` | 同じリサイズを大きいステップで実行 |
| `Super + Alt + Home` | ウィンドウ幅を保存 |
| `Super + Home` | 保存したウィンドウ幅を復元 |

リサイズには 0 の右にある2つのキーを使う。キーボードに何が印字されているかは関係ない：US キーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語（JIS）では `-` と `^` だ。`Super + K` にはキーボードに印字されている通りに表示される。JIS では、`Super + ^` が `Super + Equal` で、`Super + Shift + -`（`=` が入力される）は `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。Shift と組み合わせないと `/` が入力できないレイアウト（ほとんどのヨーロッパのレイアウトがそうだ）では、代わりに右 Shift の左にあるキー（デンマーク語とドイツ語では `-`）を使う。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグループ化を切り替える |
| `Super + Alt + G` | ウィンドウをグループから出す |
| `Super + Alt + Tab` | グループ内のウィンドウを順に切り替える |
| `Super + Alt + Shift + Tab` | グループ内のウィンドウを逆順に切り替える |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを順に切り替える |
| `Super + Alt + 1/2/3/4/5` | グループ内の指定したウィンドウへ移動 |
| `Super + Alt + Arrow` | 矢印の方向へウィンドウをグループに入れる。その側のモニターにあるものも含む |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動 |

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
| `Super + Ctrl + 1-9`           | 位置ごとにバーパネルを切り替える    |
| `Super + Ctrl + S` | 共有メニュー（LocalSend 経由） |
| `Super + Ctrl + C` | キャプチャメニュー（スクリーンショット、録画、カラーピッカー） |
| `Super + Ctrl + O` | トグルメニュー |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコード |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを起動 |
| `Power` キー | システムメニュー |
| `Super + Shift + Copilot` キー | Omarchy メニュー |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の明るさを最大に |
| `Shift + Brightness Down` | 画面の明るさを最小に |
| `Alt + Brightness Up/Down` | 正確に1%ずつ明るさを変更 |
| `Alt + Volume Up/Down` | 正確に1%ずつ音量を変更 |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく／暗く |
| `Keyboard Backlight` | キーボードバックライトのレベルを順に切り替える |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードでキーボードバックライトを明るく／暗く |
| `Mic Mute` | マイクをミュート |
| `Shift + Mute` | オーディオ出力を切り替える |
| `Touchpad Toggle` | タッチパッドのオン／オフを切り替える |
| `Display` キー | ワークスペースのレイアウトを順に切り替える |
| `Alt + Play` | 次のトラック |
| `Alt + Shift + Play` | 前のトラック |

## アプリの起動

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Return`           | ターミナル    |
| `Super + Alt + Return` | Tmux ターミナル |
| `Super + Ctrl + Return` | Herdr（エージェントマネージャー） |
| `Super + Shift + Return` or `Super + Shift + B`  | ブラウザ    |
| `Super + Shift + Alt + B`           | ブラウザ（プライベート／シークレット）    |
| `Super + Shift + F`           | ファイルマネージャー    |
| `Super + Shift + Alt + F`           | ターミナルの cwd でファイルマネージャー    |
| `Super + Shift + M`           | 音楽 (Spotify)    |
| `Super + Shift + Alt + M`           | 音楽 (cliamp)    |
| `Super + Shift + /`           | パスワードマネージャー (1password)    |
| `Super + Shift + Q` or `Calculator` キー  | 電卓 (Omacalc)    |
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

ホットキーの変更や追加は _Setup > Keyboard > Keybindings_ から行う。

中国版では、本土中国で動作しないサービスのホットキーは現地の代替サービスに充てられる：`Super + Shift + A` は DeepSeek、`Super + Shift + Alt + A` は Qwen、`Super + Shift + Y` は Bilibili、`Super + Shift + S` は Amap、`Super + Shift + X` は Weibo を開く。Spotify、Signal、HEY、WhatsApp、Google Messages、Google Photos のホットキーはそちらでは割り当てられていない。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` に対応するアプリで全選択    |
| `Super + C`           | コピー    |
| `Super + X`           | 切り取り（ターミナルでは不可）    |
| `Super + V`           | ペースト    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これはターミナルを含め、どこでも機能する。[クリップボード](11-unified-clipboard-history.md) を参照。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影、Print Screen キーがないキーボード用） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | 音声なしで画面録画し、メニューをスキップ（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカメラのオーバーレイを小さく |
| `Super + Alt + ]` | 録画中にウェブカメラのオーバーレイを大きく |
| `Alt + Shift + L` | ウェブアプリまたはブラウザから現在の URL をコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` にダウンロード |
| `Alt + Space` | 音声入力を開始／停止（_Setup > Defaults > Dictation_ が必要） |
| `Right Alt` | 押し続けて音声入力（_Setup > Defaults > Dictation_ が必要） |

画面録画では、ホットキーを押すとまず使いたい音声を尋ね、それから録画を開始する。もう一度押すと停止する。詳細は [スクリーンショットと録画](14-screenshots-recording.md) を参照。

すべてのキャプチャオプションは Omarchy メニュー（`Super + Space`）の _Trigger > Capture_ からも利用できる。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対応する：開くか、唯一のボタンを押すか、選択肢から選ぶか、どれもない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知の消音を切り替える  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` でも可） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` でも可） |
| `Super + Backspace` | ウィンドウの透明度を切り替える |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替える |

独自の背景画像は Omarchy メニューの _Install > Style > Background_ から追加できる。

すべてのスタイルオプションは Omarchy メニュー（`Super + Space`）の _Appearance_ からも利用できる。

## トグル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替える |
| `Super + Ctrl + Delete` | ラップトップディスプレイのオン／オフを切り替える |
| `Super + Ctrl + Alt + Delete` | ラップトップディスプレイのミラーリングを切り替える |
| `Super + Shift + Space` | トップバーを切り替える  |
| `Shift + Play` | 次のメディアソースに切り替える |
| `Super + Shift + Backspace` | ウィンドウのギャップを切り替える |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替える（トップバー＋ウィンドウギャップ） |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを表示  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーをクリア  |

## 通知表示

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示  |
| `Super + Ctrl + Alt + W` | 天気を通知として表示する切り替え  |

## Tmux

ほとんどの Tmux ホットキーはプレフィックスキーから始まる：押して、離して、それから次のキーを押す。プレフィックスは `Ctrl + Space` だ（`Ctrl + B` も使える）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できる。Tmux とは何かは [ターミナル](25-terminal.md#tmux) を参照。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | 横にペインを分割（垂直） |
| `Prefix + h` | 下にペインを分割（水平） |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインのズームを切り替える（全画面） |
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

### コピーモード（vi スタイル）

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始（コピーモード中） |
| `y` | 選択範囲をコピー（コピーモード中） |

### 一般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定をリロード |
| `Prefix + ?` | Tmux のホットキーを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッション内で実行しなければならない。各関数の見た目は [Tmux レイアウト関数](25-terminal.md#tmux-layout-functions) を参照。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディター、AI、ターミナルで開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tds` | エディター、diff ウォッチャー、ターミナル、opencode で開発スクエアを作成 |
| `tsl <count> <command>` | マルチペインのスウォームレイアウトを作成 |

## Ghostty ターミナル

Ghostty は Omarchy メニューの _Install > Terminal_ を使ってインストールできる [ターミナル](25-terminal.md) の1つだ。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割を作成 |
| `Ctrl + Shift + O` | 横に新しい分割を作成 |
| `Ctrl + Alt + Arrows` | 分割間を移動 |
| `Super + Ctrl + Shift + Arrows` | 分割を10行分リサイズ |
| `Super + Ctrl + Shift + Alt + Arrows` | 分割を100行分リサイズ |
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

## Neovim（lazyvim 付き）

### ナビゲーション

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンドの選択肢を表示            |
| `Space Space`              | ファジー検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替える                  |
| `Space G G`                | git コントロールを表示               |
| `Space S G`                | ファイルの内容を検索             |
| `Ctrl + W W`               | サイドバーとエディター間を移動 |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更          |
| `Shift + H`                      | 左のファイルタブへ移動             |
| `Shift + L`                      | 右のファイルタブへ移動            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバー使用中

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新しいファイルを追加      |
| `Shift + A`                | 親ディレクトリに新しいサブディレクトリを追加    |
| `D`                        | ハイライトしたファイル／ディレクトリを削除     |
| `M`                        | ハイライトしたファイル／ディレクトリを移動       |
| `R`                        | ハイライトしたファイル／ディレクトリの名前を変更     |
| `?`                        | すべてのコマンドのヘルプを表示      |

[LazyVim で設定されている Neovim のホットキーすべてを見る](https://www.lazyvim.org/keymaps).

## クイック絵文字

`Super + Ctrl + E` を使うと完全な絵文字ピッカーが表示され、選んだ絵文字が今使っているアプリにそのまま入力される。あるいは、これらのクイックアクセスオプションも使える。`Shift + CapsLock` を押して離し、それから続く2つのキーを入力する。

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
| `Shift + CapsLock M E` | 🙄 | 目を回す    |
| `Shift + CapsLock M I` | 😉 | ウインク       |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ      |
| `Shift + CapsLock M M` | 💰 | お金      |
| `Shift + CapsLock M X` | 🎉 | お祝い |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 乾杯      |
| `Shift + CapsLock M O` |👌 | オーケー |
| `Shift + CapsLock M G` |👋 | あいさつ |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 吹っ飛ぶ |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | あなたの名前（セットアップ時に入力したもの）  |
| `Shift + CapsLock Space E` | あなたのメールアドレス（セットアップ時に入力したもの）  |

独自のものを追加するには `~/.XCompose` を編集し、それからターミナルで `omarchy restart xcompose` を実行すると変更が反映される。
