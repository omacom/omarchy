# ホットキー

これは、Omarchy が設定するすべてのホットキーのリファレンスだ。暗記する必要はない：`Super + K` で主要なホットキーがすべて画面に表示される（Tmux 用は `Super + Alt + K`、Herdr 用は `Super + Ctrl + K`）。始めたばかりなら、まず [ウィンドウとワークスペース](08-navigation.md) を読んでほしい。

Super は、PC キーボードでは Windows キー、Mac では Command キーだ。

## ホットキーの配置の仕組み

すべてのホットキーは、修飾キーで決まるプレーンの上にあり、各プレーンには1つの役割がある。だからホットキーがごちゃ混ぜにならず、たいていはどこに何があるか推測できる。

| プレーン | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム：ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` フルスクリーン |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディタ |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない：

- `Super + Shift + B` はブラウザを開く；`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く；`Super + Shift + Alt + E` は新規メールを開始する
- `Super + F` はフルスクリーンにする；`Super + Alt + F` は全幅にする
- `Super + Ctrl + C` はキャプチャメニューを開く；`Super + Ctrl + Alt + C` はメニューをスキップしてスクリーンショットを撮る

ホットキーを追加するときは：

1. それが何をするかでプレーンを選び、次にキーを選ぶ。
2. 場所を作るために既存のホットキーを動かさないこと。適切なプレーンで空いているキーを探すこと。
3. `Alt` は、それがないホットキーのバリエーションにだけ使うこと。

便利だからという理由で、これらのルールを破るホットキーがいくつかある。矢印キーや `Tab` との `Shift` は、アプリを開く代わりに移動したり逆方向にしたりするし、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもそうであるように動作する。これらは例外であって、真似すべきパターンではない。

デフォルトが合わない場合（たとえば Windows のようにスクリーンショットに `Super + Shift + S` を使いたい場合）は、Omarchy メニューの _Setup > Keyboard > Keybindings_ で割り当て直してほしい。

## 移動

これらの詳しい説明は [ウィンドウとワークスペース](08-navigation.md) を参照。

### メニューとヘルプ

| ホットキー | 機能 |
| --- | --- |
| `Super + Space` | Omarchy メニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + D` | Omavoice との会話を開始または停止する（終了するには「stop」と言う） |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピュータをロックする |
| `Super + K` | すべてのホットキーを表示する |
| `Super + Alt + K` | tmux のホットキーを表示する |
| `Super + Ctrl + K` | herdr のホットキーを表示する |
| `Super + I` | 入力言語を切り替える（レイアウトや入力方式が複数ある場合） |
| `Super + Shift + I` | 入力言語を元に戻す |

### ウィンドウとフォーカス

| ホットキー | 機能 |
| --- | --- |
| `Super + W` or `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + M` | ウィンドウをドックに最小化する |
| `Super + T` | ウィンドウのタイリング／フローティングを切り替える |
| `Super + J` | ウィンドウの位置を切り替える（水平／垂直） |
| `Super + O` | ウィンドウを sticky'n'floating にポップするのを切り替える |
| `Super + F` | フルスクリーンにする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内でフルスクリーンにする |
| `Super + Arrow` | 矢印の方向にあるウィンドウにフォーカスを移動する。画面の端ではその側にあるモニターへ渡る |
| `Super + Shift + Arrow` | 矢印の方向にある別のウィンドウと入れ替える。その側のモニター上にあるものも含む |
| `Super + Left Mouse` | ウィンドウをドラッグして移動する |
| `Super + Right Mouse` | ウィンドウのサイズを変更する |
| `Alt + Tab` | アクティブなワークスペース上のウィンドウを前方に循環する |
| `Alt + Shift + Tab` | アクティブなワークスペース上のウィンドウを後方に循環する |

### レイアウト

| ホットキー | 機能 |
| --- | --- |
| `Super + L` | dwindle、floating、scrolling レイアウトを順に切り替える |
| `Super + Alt + L` | レイアウトを逆順に切り替える |

### ワークスペース

| ホットキー | 機能 |
| --- | --- |
| `Super + 1…9/0` | フォーカスされているモニター上の特定のワークスペースへ移動する（0 は 10） |
| `Super + Tab` | フォーカスされているモニター上の次のワークスペースへ移動する |
| `Super + Shift + Tab` | フォーカスされているモニター上の前のワークスペースへ移動する |
| `Super + Ctrl + Tab` | フォーカスされているモニター上の以前のワークスペースへ移動する |
| `Super + Shift + 1…9/0` | ウィンドウをフォーカスされているモニター上のワークスペースへ移動する |
| `Super + Shift + Alt + 1…9/0` | ウィンドウをフォーカスされているモニター上のワークスペースへ移動するが、ついていかない |
| `Super + Scroll Wheel` | フォーカスされているモニター上のワークスペースをスクロールして切り替える |
| `Super + S` | フルスクラッチパッドの表示／非表示を切り替える |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動する |
| `Super + U` | エージェント用ワークスペースを表示または非表示にする。エージェントはそこではあなたの邪魔をしない |
| `Super + the key above Tab` (grave on US layouts) | Quake コンソールの表示／非表示を切り替える |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウを Quake コンソールへ移動する |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールを開くことができる。ジェスチャについては [キーボード、マウス、トラックパッド](35-keyboard-mouse-trackpad.md) を参照。

### モニターとズーム

| ホットキー | 機能 |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | ウィンドウをその方向にあるモニターへ移動する |
| `Super + Shift + Alt + Arrows` | ワークスペースをその方向にあるモニターへ移動する |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを前方に循環する |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを後方に循環する |
| `Super + /` | モニターのスケーリング選択肢を前方に進める |
| `Super + Alt + /` | モニターのスケーリング選択肢を後方に進める |
| `Super + Ctrl + Z` | 画面をズームインする（繰り返すとさらにズームする） |
| `Super + Ctrl + Alt + Z` | 画面を完全にズームアウトする |

### ウィンドウのリサイズ

| ホットキー | 機能 |
| --- | --- |
| `Super + Minus` | ウィンドウを左に広げる |
| `Super + Equal` | ウィンドウを左に縮める |
| `Super + Shift + Minus` | ウィンドウを上に縮める |
| `Super + Shift + Equal` | ウィンドウを下に広げる |
| `Super + Alt + Minus/Equal` | 同じリサイズをより小さいステップで行う |
| `Super + Ctrl + Minus/Equal` | 同じリサイズをより大きいステップで行う |
| `Super + Alt + Home` | ウィンドウの幅を保存する |
| `Super + Home` | 保存したウィンドウの幅を復元する |

リサイズには 0 の右にある2つのキーを使う。キーボードに何が印字されているかは関係ない：US キーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語（JIS）では `-` と `^` だ。`Super + K` では、自分のキーボードに印字されている通りに表示される。JIS では、`Super + ^` は `Super + Equal` で、`Super + Shift + -`（`=` を入力する）は `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように、Shift を押したときだけ `/` を入力するレイアウトでは、代わりに右 Shift の左にあるキーを使う（デンマーク語とドイツ語では `-`）。

### ウィンドウグループ

| ホットキー | 機能 |
| --- | --- |
| `Super + G` | ウィンドウのグループ化を切り替える |
| `Super + Alt + G` | ウィンドウをグループから外す |
| `Super + Alt + Tab` | グループ内のウィンドウを循環する |
| `Super + Alt + Shift + Tab` | グループ内のウィンドウを逆方向に循環する |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを循環する |
| `Super + Alt + 1/2/3/4/5` | グループ内の特定のウィンドウへ移動する |
| `Super + Alt + Arrow` | 矢印の方向にウィンドウをグループへ移動する。その側のモニター上にあるものも含む |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動する |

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
| `Super + Ctrl + 1-9`           | 位置によってバーパネルを切り替える    |
| `Super + Ctrl + S` | 共有メニュー（LocalSend 経由） |
| `Super + Ctrl + C` | キャプチャメニュー（スクリーンショット、録画、カラーピッカー） |
| `Super + Ctrl + O` | トグルメニュー |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコードする |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを開始する |
| `Power` key | システムメニュー |
| `Super + Shift + Copilot` key | Omarchy メニュー |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の明るさを最大にする |
| `Shift + Brightness Down` | 画面の明るさを最小にする |
| `Alt + Brightness Up/Down` | 明るさを正確に 1% ずつ変更する |
| `Alt + Volume Up/Down` | 音量を正確に 1% ずつ変更する |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく／暗くする |
| `Keyboard Backlight` | キーボードバックライトのレベルを循環する |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードで、キーボードバックライトを明るく／暗くする |
| `Mic Mute` | マイクをミュートする |
| `Shift + Mute` | オーディオ出力を切り替える |
| `Touchpad Toggle` | タッチパッドのオン／オフを切り替える |
| `Display` key | ワークスペースレイアウトを循環する |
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
| `Super + Shift + Alt + F`           | ターミナルの cwd でファイルマネージャーを開く    |
| `Super + Shift + M`           | 音楽（Spotify）    |
| `Super + Shift + Alt + M`           | 音楽（cliamp）    |
| `Super + Shift + /`           | パスワードマネージャー（1password）    |
| `Super + Shift + Q` or `Calculator` key  | 計算機（Omacalc）    |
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

ホットキーは _Setup > Keyboard > Keybindings_ で変更または追加できる。

中国版では、中国本土で動作しないサービス用のホットキーは、現地の代替サービスへつながる：`Super + Shift + A` は DeepSeek を開き、`Super + Shift + Alt + A` は Qwen、`Super + Shift + Y` は Bilibili、`Super + Shift + S` は Amap、`Super + Shift + X` は Weibo を開く。Spotify、Signal、HEY、WhatsApp、Google Messages、Google Photos のホットキーは、そちらでは割り当てられていない。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` をサポートするアプリで全選択する    |
| `Super + C`           | コピー    |
| `Super + X`           | 切り取り（ターミナルでは不可）    |
| `Super + V`           | 貼り付け    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

これらはターミナルを含め、どこでも動作する。[クリップボード](11-unified-clipboard-history.md) を参照。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット（同じ撮影、Print Screen キーがないキーボード用） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | 音声なしで画面録画する。メニューをスキップする（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキスト抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカメラのオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカメラのオーバーレイを大きくする |
| `Alt + Shift + L` | ウェブアプリまたはブラウザから現在の URL をコピーする |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` にダウンロードする |
| `Alt + Space` | ディクテーションを開始／停止する（_Setup > Defaults > Dictation_ が必要） |
| `Right Alt` | 押している間ディクテーションする（_Setup > Defaults > Dictation_ が必要） |

画面録画では、ホットキーはまずどの音声が欲しいか尋ね、それから録画を開始する。もう一度押すと停止する。詳細は [スクリーンショットと録画](14-screenshots-recording.md) を参照。

すべてのキャプチャオプションは、Omarchy メニュー（`Super + Space`）の _Trigger > Capture_ からもアクセスできる。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対して操作する：それを開くか、唯一のボタンを押すか、選択肢から選ぶか、どれもなければ閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作する  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知のサイレントを切り替える  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` でも可） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` でも可） |
| `Super + Backspace` | ウィンドウの透明度を切り替える |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替える |

Omarchy メニューの _Appearance > Background > Install_ で、自分の背景画像を追加できる。

すべてのスタイルオプションは、Omarchy メニュー（`Super + Space`）の _Appearance_ からもアクセスできる。

## トグル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替える |
| `Super + Ctrl + Delete` | ノートパソコンのディスプレイのオン／オフを切り替える |
| `Super + Ctrl + Alt + Delete` | ノートパソコンのディスプレイのミラーリングを切り替える |
| `Super + Shift + Space` | トップバーを切り替える  |
| `Shift + Play` | 次のメディアソースに切り替える |
| `Super + Shift + Backspace` | ウィンドウのギャップを切り替える |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替える（トップバー＋ウィンドウのギャップ） |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定する  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを表示する  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーをクリアする  |

## お知らせ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示する  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示する  |
| `Super + Ctrl + Alt + W` | 天気を通知として表示／非表示を切り替える  |

## Tmux

ほとんどの Tmux ホットキーはプレフィックスキーから始まる：それを押し、離してから、次のキーを押す。プレフィックスは `Ctrl + Space` だ（`Ctrl + B` も使える）。これらのホットキーは `~/.config/tmux/tmux.conf` で変更できる。Tmux が何かについては [ターミナル](25-terminal.md#tmux) を参照。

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
| `Alt + Shift + Arrow Left/Right` | ウィンドウを左／右に移動する |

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

### 全般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込みする |
| `Prefix + ?` | Tmux のホットキーを表示する |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッション内で実行しなければならない。各関数がどんな見た目かは [Tmux レイアウト関数](25-terminal.md#tmux-layout-functions) を参照。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディタ、AI、ターミナルで開発レイアウトを作成する |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成する |
| `tds` | エディタ、diff ウォッチャー、ターミナル、opencode で開発用スクエアを作成する |
| `tsl <count> <command>` | マルチペインの swarm レイアウトを作成する |

## Ghostty ターミナル

Ghostty は、Omarchy メニューの _Install > Terminal_ でインストールできる[ターミナル](25-terminal.md)の1つだ。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割を作成する |
| `Ctrl + Shift + O` | 横に新しい分割を作成する |
| `Ctrl + Alt + Arrows` | 分割間を移動する |
| `Super + Ctrl + Shift + Arrows` | 分割を 10 行分リサイズする |
| `Super + Ctrl + Shift + Alt + Arrows` | 分割を 100 行分リサイズする |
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
| `Ctrl + W W`               | サイドバーとエディタ間を移動する |
| `Ctrl + Left/right arrow`  | サイドバーのサイズを変更する          |
| `Shift + H`                      | 左のファイルタブへ移動する             |
| `Shift + L`                      | 右のファイルタブへ移動する            |
| `Space B D`                | ファイルタブを閉じる                  |

### サイドバー内では

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `A`                        | 親ディレクトリに新しいファイルを追加する      |
| `Shift + A`                | 親ディレクトリに新しいサブディレクトリを追加する    |
| `D`                        | ハイライトされたファイル／ディレクトリを削除する     |
| `M`                        | ハイライトされたファイル／ディレクトリを移動する       |
| `R`                        | ハイライトされたファイル／ディレクトリの名前を変更する     |
| `?`                        | すべてのコマンドのヘルプを表示する      |

[LazyVim が設定するすべての Neovim ホットキーを見る](https://www.lazyvim.org/keymaps)

## クイック絵文字

`Super + Ctrl + E` を使うと完全な絵文字ピッカーが表示され、選んだものを今使っているアプリに直接入力できるし、これらのクイックアクセスオプションも使える。`Shift + CapsLock` を押し、離してから、続く2つのキーを入力する。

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
| `Shift + CapsLock M W` | 🤞 | 願う       |
| `Shift + CapsLock M R` | 🤘 | ロック       |
| `Shift + CapsLock M K` | 😘 | キス       |
| `Shift + CapsLock M E` | 🙄 | 白目    |
| `Shift + CapsLock M I` | 😉 | ウインク       |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ      |
| `Shift + CapsLock M M` | 💰 | お金      |
| `Shift + CapsLock M X` | 🎉 | お祝い |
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

`~/.XCompose` を編集すれば、自分のものをさらに追加できる。その後、ターミナルで `omarchy restart xcompose` を実行すると、変更が反映される。
