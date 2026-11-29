# ホットキー

主なキーボードバインドはすべて `Super + K` で確認できる (Tmux のバインドは `Super + Alt + K`、Herdr のバインドは `Super + Ctrl + K`)。

## ホットキーの配置の仕組み

すべてのホットキーは、修飾キーで決まるプレーンの上に置かれ、各プレーンには1つの役割がある。だからホットキー同士が混ざり合わず、たいていはどこに何があるか推測できる。

| プレーン | そこに置かれるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム: ウィンドウ、ワークスペース、レイアウト、中核メニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` 全画面 |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディター |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションと通知表示 | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を加えると、同じもののバリエーションになる。決して無関係なものにはならない:

- `Super + Shift + B` はブラウザを開く。`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く。`Super + Shift + Alt + E` は新規メールを開始する
- `Super + F` は全画面になる。`Super + Alt + F` は全幅になる
- `Super + Ctrl + C` はキャプチャメニューを開く。`Super + Ctrl + Alt + C` はメニューをスキップしてスクリーンショットを撮る

ホットキーを追加するときは:

1. 何をするかでプレーンを選び、それからキーを選ぶ。
2. 場所を作るために既存のホットキーを移動させるな。正しいプレーンで空いているキーを探せ。
3. `Alt` は、それがないホットキーのバリエーションにだけ使え。

便利だからという理由で、これらのルールを破るホットキーがいくつかある。矢印や `Tab` と組み合わせた `Shift` はアプリを開く代わりに移動や逆転を行い、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもと同じように動作する。これらは例外であって、真似すべきパターンではない。

デフォルトが合わないなら (例えば Windows のようにスクリーンショットに `Super + Shift + S` を使いたいなら)、`~/.config/hypr/bindings.lua` で再割り当てすればいい。

## ナビゲーション

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Space`           | Omarchy メニュー (アプリとその他すべて)    |
| `Super + Alt + Space` | アプリグリッド |
| `Super + Escape` | システムメニュー (サスペンド、再起動など)  |
| `Super + Ctrl + L` | コンピューターをロック |
| `Super + W` または `Super + Q` | ウィンドウを閉じる             |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmux のホットキーを表示 |
| `Super + Ctrl + K` | herdr のホットキーを表示 |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T`               | ウィンドウのタイリング/フローティングを切り替え             |
| `Super + J` | ウィンドウ位置を切り替え (水平/垂直) |
| `Super + O`               | sticky'n'floating へのウィンドウのポップを切り替え |
| `Super + L`               | dwindle、floating、scrolling レイアウトを循環 |
| `Super + Alt + L`         | レイアウトを逆方向に循環 |
| `Super + F`                 | 全画面にする              |
| `Super + Alt + F`                 | 全幅にする              |
| `Super + Ctrl + F`                 | ウィンドウ内で全画面にする              |
| `Super + 1…9/0`         | フォーカス中のモニターで特定のワークスペースへ移動 (0 は 10) |
| `Super + Tab` | フォーカス中のモニターで次のワークスペースへ移動 |
| `Super + Shift + Tab` | フォーカス中のモニターで前のワークスペースへ移動 |
| `Super + Ctrl + Tab` | フォーカス中のモニターで以前のワークスペースへ移動 |
| `Super + Shift + 1…9/0` | ウィンドウをフォーカス中のモニターのワークスペースへ移動 |
| `Super + Shift + Alt + 1…9/0` | 追従せずにウィンドウをフォーカス中のモニターのワークスペースへ移動 |
| `Super + S` | フルスクラッチパッドを切り替え |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + the key above Tab` (米国レイアウトでは grave) | Quake コンソールを切り替え |
| `Super + Shift + the key above Tab` (米国レイアウトでは grave) | ウィンドウを Quake コンソールへ移動 |
| `Super + Shift + Ctrl + Arrows` | ウィンドウをその方向のモニターへ移動 |
| `Super + Shift + Alt + Arrows` | ワークスペースをその方向のモニターへ移動 |
| `Super + Arrow`  | 矢印の方向のウィンドウへフォーカスを移動し、画面の端ではその側のモニターへ渡る |
| `Super + Shift + Arrow`  | 矢印の方向の別のウィンドウと入れ替え、その側のモニターにあるものも含む |
| `Super + Minus` | ウィンドウを左へ広げる |
| `Super + Equal` | ウィンドウを左へ縮める |
| `Super + Shift + Minus` | ウィンドウを上へ縮める |
| `Super + Shift + Equal` | ウィンドウを下へ広げる |
| `Super + Alt + Minus/Equal` | 同じリサイズをより小さいステップで |
| `Super + Ctrl + Minus/Equal` | 同じリサイズをより大きいステップで |
| `Super + Alt + Home` | ウィンドウの幅を保存 |
| `Super + Home` | 保存したウィンドウの幅を復元 |
| `Super + Left Mouse` | ウィンドウをドラッグして移動 |
| `Super + Right Mouse` | ウィンドウをリサイズ |
| `Super + Scroll Wheel` | フォーカス中のモニターでワークスペースをスクロール |
| `Super + G`               | ウィンドウのグループ化を切り替え      |
| `Super + Alt + G`               | ウィンドウをグループ化から出す      |
| `Super + Alt + Tab`               | グループ内のウィンドウを循環      |
| `Super + Alt + Shift + Tab`               | グループ内のウィンドウを逆方向に循環      |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを循環 |
| `Super + Alt + 1/2/3/4/5`               | グループ内の特定のウィンドウへ移動      |
| `Super + Alt + Arrow`  | 矢印の方向へウィンドウをグループに入れ、その側のモニターにあるものも含む |
| `Super + Ctrl + Left/Right`  | タイリンググループ内のウィンドウ間を移動 |
| `Super + Ctrl + Z` | 画面をズームイン (繰り返すとさらにズーム) |
| `Super + Ctrl + Alt + Z` | 画面から完全にズームアウト |
| `Super + /` | モニターのスケーリング選択肢を順に進む |
| `Super + Alt + /` | モニターのスケーリング選択肢を逆に進む |
| `Alt + Tab` | アクティブなワークスペースのウィンドウを順方向に循環 |
| `Alt + Shift + Tab` | アクティブなワークスペースのウィンドウを逆方向に循環 |
| `Ctrl + Alt + Tab`| モニター間を順方向にフォーカス循環 |
| `Ctrl + Alt + Shift + Tab`| モニター間を逆方向にフォーカス循環 |
| `Super + I` | 入力言語を切り替え (レイアウトまたは入力方式が複数ある場合) |
| `Super + Shift + I` | 入力言語を元に切り替え |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールの表示ができる。ジェスチャーについては [キーボード、マウス、トラックパッド](34-keyboard-mouse-trackpad.md) を見よ。

リサイズには 0 の右にある2つのキーを使う。キーボードに何が印字されているかは関係ない: 米国キーボードでは `-` と `=`、デンマーク語とスウェーデン語では `+` と `´`、ノルウェー語では `+` と `\`、ドイツ語では `ß` と `´`、スペイン語では `'` と `¡`、日本語 (JIS) では `-` と `^` だ。`Super + K` では、キーボードに印字されている通りに表示される。JIS では `Super + ^` が `Super + Equal` で、`Super + Shift + -` (`=` を入力する) が `Super + Shift + Minus` だ。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように、Shift と組み合わせてしか `/` を入力できないレイアウトでは、代わりに右 Shift の左にあるキーを使う (デンマーク語とドイツ語では `-`)。

## システムコントロール

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | オーディオパネル    |
| `Super + Ctrl + B`           | Bluetooth パネル    |
| `Super + Ctrl + N`           | Wi-Fi/ネットワークパネル    |
| `Super + Ctrl + D`           | ディスプレイパネル    |
| `Super + Ctrl + P`           | 電源パネル    |
| `Super + Ctrl + X`           | Agents パネル    |
| `Super + Ctrl + Alt + D`           | カレンダーパネル    |
| `Super + Ctrl + Alt + E`           | 世界時計パネル    |
| `Super + Ctrl + 1-9`           | バーパネルを位置で切り替え    |
| `Super + Ctrl + S` | 共有メニュー (LocalSend 経由) |
| `Super + Ctrl + C` | キャプチャコントロール (スクリーンショット/録画/ピッカー) |
| `Super + Ctrl + O` | メニューを切り替え |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコード |
| `Super + Shift + Ctrl + A` | デフォルトのエージェントを開始 |
| `Power` キー | システムメニュー |
| `Super + Shift + Copilot` キー | Omarchy メニュー |

## 調整

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の明るさを最大に |
| `Shift + Brightness Down` | 画面の明るさを最小に |
| `Alt + Brightness Up/Down` | 明るさを正確に1%ずつ変更 |
| `Alt + Volume Up/Down` | 音量を正確に1%ずつ変更 |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく/暗く |
| `Keyboard Backlight` | キーボードバックライトのレベルを循環 |
| `Ctrl + Brightness Up/Down` | 専用キーがないキーボードでキーボードバックライトを明るく/暗く |
| `Mic Mute` | マイクをミュート |
| `Shift + Mute` | オーディオ出力を切り替え |
| `Touchpad Toggle` | タッチパッドのオン/オフを切り替え |
| `Display` キー | ワークスペースレイアウトを循環 |
| `Alt + Play` | 次のトラック |
| `Alt + Shift + Play` | 前のトラック |

## アプリの起動

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Return`           | ターミナル    |
| `Super + Alt + Return` | Tmux ターミナル |
| `Super + Ctrl + Return` | Herdr (エージェントマネージャー) |
| `Super + Shift + Return` または `Super + Shift + B`  | ブラウザ    |
| `Super + Shift + Alt + B`           | ブラウザ (プライベート/シークレット)    |
| `Super + Shift + F`           | ファイルマネージャー    |
| `Super + Shift + Alt + F`           | ターミナルの cwd でファイルマネージャー    |
| `Super + Shift + M`           | 音楽 (Spotify)    |
| `Super + Shift + Alt + M`           | 音楽 (cliamp)    |
| `Super + Shift + /`           | パスワードマネージャー (1password)    |
| `Super + Shift + Q` または `Calculator` キー  | 電卓 (Omacalc)    |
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
| `Super + Shift + W`           | ライティング (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (新規投稿) |
| `Super + Shift + Y`           | YouTube |

バインドは `~/.config/hypr/bindings.lua` で変更/追加する。

## ユニバーサルクリップボード

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` に対応するアプリで全て選択    |
| `Super + C`           | コピー    |
| `Super + X`           | カット (ターミナルでは不可)    |
| `Super + V`           | ペースト    |
| `Super + Ctrl + V`           | クリップボードマネージャー    |

Linux では通常、ターミナルでコピー＆ペーストするには `Ctrl + Shift + C/V` が必要で、それ以外では `Ctrl + C/V` を使う。これらの Omarchy の統合クリップボード用ホットキーはどこでも使える。

## キャプチャ

| ホットキー              | 機能                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | スクリーンショット                      |
| `Super + Ctrl + Alt + C`            | スクリーンショット (同じ撮影、Print Screen キーがないキーボード用) |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen`            | 画面録画                     |
| `Super + Shift + Ctrl + Alt + C` | 音声なしで画面録画、メニューをスキップ (もう一度押すと停止) |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキスト抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカメラのオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカメラのオーバーレイを大きくする |
| `Alt + Shift + L` | ウェブアプリまたはブラウザから現在の URL をコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` にダウンロード |
| `Alt + Space` | ディクテーションの開始/停止 (_Setup > Defaults > Dictation_ が必要) |
| `Right Alt` | 押している間ディクテーション (_Setup > Defaults > Dictation_ が必要) |

画面録画では、ホットキーを押すとまずどの音声が欲しいか聞かれ、それから録画が始まる。もう一度押すと停止する。詳細は [スクリーンショットと録画](12-screenshots-recording.md) を見よ。

すべてのキャプチャオプションは、Omarchy メニュー (`Super + Space`) の _Trigger > Capture_ からも使える。

## 通知

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対応する: 開くか、唯一のボタンを押すか、選択肢から選ぶか、どれもない場合は閉じる  |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を操作する  |
| `Super + Alt + ,` | 最新の通知を閉じる  |
| `Super + Shift + Alt + ,` | 通知履歴を開く  |
| `Super + Ctrl + Alt + ,` | 通知のサイレンスを切り替え  |

## スタイル

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ (`Super + Ctrl + Shift + Space` でも可) |
| `Super + Ctrl + W` | テーマの背景を選ぶ (`Super + Ctrl + Space` でも可) |
| `Super + Backspace` | ウィンドウの透明度を切り替え |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替え |

追加の背景画像は `~/.config/omarchy/backgrounds/<theme name>` にある。Omarchy メニューの _Install > Style > Background_ からも使える。

すべてのスタイルオプションは、Omarchy メニュー (`Super + Space`) の _Appearance_ からも使える。

## 切り替え

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替え |
| `Super + Ctrl + Delete` | ラップトップディスプレイのオン/オフを切り替え |
| `Super + Ctrl + Alt + Delete` | ラップトップディスプレイのミラーリングを切り替え |
| `Super + Shift + Space` | トップバーを切り替え  |
| `Shift + Mute` | 次のオーディオ出力に切り替え |
| `Shift + Play` | 次のメディアソースに切り替え |
| `Super + Shift + Backspace` | ウィンドウのギャップを切り替え |
| `Super + Ctrl + Alt + F` | 全画面デスクトップを切り替え (トップバー + ウィンドウのギャップ) |

## リマインダー

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定  |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを見る  |
| `Super + Ctrl + Shift + R` | すべてのリマインダーをクリア  |

## お知らせ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示  |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示  |
| `Super + Ctrl + Alt + W` | 天気を通知として切り替え  |

## Tmux

プレフィックスキーは `Ctrl + Space` だ (`Ctrl + B` も使える)。これらのバインドは `~/.config/tmux/tmux.conf` で変更できる。

### ペイン

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + v` | ペインを横に分割 (垂直) |
| `Prefix + h` | ペインを下に分割 (水平) |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインのズームを切り替え (全画面) |
| `Alt + Enter` | ペインを下に分割 (プレフィックスなし) |
| `Alt + Shift + Enter` | ペインを横に分割 (プレフィックスなし) |
| `Alt + Escape` | ペインを終了 (プレフィックスなし) |
| `Ctrl + Alt + Arrows` | ペイン間を移動 |
| `Ctrl + Alt + Shift + Arrows` | ペインをリサイズ |

### ウィンドウ

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + c` | 新しいウィンドウ |
| `Prefix + k` | ウィンドウを終了 |
| `Prefix + r` | ウィンドウ名を変更 |
| `Alt + 1-9` | 特定のウィンドウへ移動 |
| `Alt + Arrow Left/Right` | ウィンドウ間を移動 |
| `Alt + Shift + Arrow Left/Right` | ウィンドウを左/右へ移動 |

### セッション

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + C` | 新しいセッション |
| `Prefix + K` | セッションを終了 |
| `Prefix + R` | セッション名を変更 |
| `Prefix + N` | 次のセッション |
| `Prefix + P` | 前のセッション |
| `Alt + Arrow Up/Down` | セッション間を移動 |
| `Prefix + s` | セッション一覧 |
| `Prefix + d` | セッションからデタッチ |

### コピーモード (vi スタイル)

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始 (コピーモード中) |
| `y` | 選択をコピー (コピーモード中) |

### 一般

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込み |
| `Prefix + ?` | Tmux のキーバインドを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッション内で実行しなければならない。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディター、AI、ターミナルを使った開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tsl <count> <command>` | マルチペインの swarm レイアウトを作成 |

## Ghostty Terminal

Ghostty ターミナルは Omarchy メニューの _Install > Terminal_ からインストールする。

| ホットキー                  | 機能              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割 |
| `Ctrl + Shift + O` | 横に新しい分割 |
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
| `Space`               | ファイルをプレビュー (矢印で移動) |
| `Alt + Up`       | 親フォルダーへ上がる        |

## Neovim (w/ lazyvim)

### ナビゲーション

| ホットキー                   | 機能                        |
| ------------------------ | ------------------------------- |
| `Space`                    | コマンドオプションを表示            |
| `Space Space`              | あいまい検索でファイルを開く      |
| `Space E`                  | サイドバーを切り替え                  |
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
| `D`                        | ハイライトされたファイル/ディレクトリを削除     |
| `M`                        | ハイライトされたファイル/ディレクトリを移動       |
| `R`                        | ハイライトされたファイル/ディレクトリ名を変更     |
| `?`                        | 全コマンドのヘルプを表示      |

[LazyVim で設定されている Neovim のホットキーをすべて見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと完全な絵文字ピッカーを表示でき、選択したものがクリップボードに入る。あるいは、こちらのクイックアクセスも使える。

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
| `Shift + CapsLock M E` | 🙄 | アイロール    |
| `Shift + CapsLock M I` | 😉 | ウインク       |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ      |
| `Shift + CapsLock M M` | 💰 | お金      |
| `Shift + CapsLock M X` | 🎉 | お祝い |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | 乾杯      |
| `Shift + CapsLock M O` |👌 | オーケー |
| `Shift + CapsLock M G` |👋 | 挨拶 |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 衝撃 |

## クイック補完

| ホットキー       | 補完       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (emダッシュ)   |
| `Shift + CapsLock Space N` | あなたの名前 (セットアップ時に入力したもの)  |
| `Shift + CapsLock Space E` | あなたのメールアドレス (セットアップ時に入力したもの)  |

自分のものを追加するには `~/.XCompose` を編集し、ターミナルで `omarchy restart xcompose` を実行して変更を反映させる。
