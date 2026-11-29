# ホットキー

主要なキーバインドはすべて `Super + K` で確認できる（Tmux のバインドは `Super + Alt + K`、Herdr のバインドは `Super + Ctrl + K`）。

## ホットキーの配置の仕方

すべてのホットキーは、修飾キーで決まる平面の上にあり、各平面には1つの役割がある。だからホットキーがごちゃ混ぜにならず、たいていはどこに何があるか推測できる。

| 平面 | そこにあるもの | 例 |
| --- | --- | --- |
| `Super + key` | システム：ウィンドウ、ワークスペース、レイアウト、コアメニュー | `Super + Space` Omarchy メニュー、`Super + W` ウィンドウを閉じる、`Super + F` 全画面 |
| `Super + Shift + key` | アプリ | `Super + Shift + B` ブラウザ、`Super + Shift + E` メール、`Super + Shift + N` エディタ |
| `Super + Ctrl + key` | パネルとシステムメニュー | `Super + Ctrl + A` オーディオ、`Super + Ctrl + N` ネットワーク、`Super + Ctrl + C` キャプチャメニュー |
| `Super + Ctrl + Alt + key` | クイックアクションとお知らせ | `Super + Ctrl + Alt + T` 時刻を表示、`Super + Ctrl + Alt + B` バッテリー、`Super + Ctrl + Alt + C` スクリーンショット |

ホットキーに `Alt` を追加すると、同じもののバリエーションになる。決して無関係なものにはならない：

- `Super + Shift + B` はブラウザを開く。`Super + Shift + Alt + B` はプライベートウィンドウを開く
- `Super + Shift + E` はメールを開く。`Super + Shift + Alt + E` は新しいメールを作成する
- `Super + F` は全画面になる。`Super + Alt + F` は全幅になる
- `Super + Ctrl + C` はキャプチャメニューを開く。`Super + Ctrl + Alt + C` はメニューをスキップしてスクリーンショットを撮る

ホットキーを追加するとき：

1. 何をするかから平面を選び、次にキーを選ぶ。
2. 場所を空けるために既存のホットキーを移動させるな。適切な平面で空いているキーを探せ。
3. `Alt` は、それがないホットキーのバリエーションにだけ使え。

便利だからという理由で、これらのルールを破るホットキーがいくつかある。矢印や `Tab` との `Shift` は、アプリを開く代わりに移動したり逆方向にしたりするし、`Print`、メディアキー、`Alt + Tab`、`Ctrl + Alt + Del` は他のどこでもそうであるように動作する。これらは例外であり、真似すべきパターンではない。

デフォルトが気に入らなければ（たとえば Windows のようにスクリーンショットに `Super + Shift + S` を使いたければ）、`~/.config/hypr/bindings.lua` で再バインドせよ。

## 移動

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy メニュー（アプリとその他すべて） |
| `Super + Alt + Space` | アプリグリッド |
| `Super + Escape` | システムメニュー（サスペンド、再起動など） |
| `Super + Ctrl + L` | コンピュータをロック |
| `Super + W` または `Super + Q` | ウィンドウを閉じる |
| `Ctrl + Alt + Del` | すべてのウィンドウを閉じる |
| `Super + K` | すべてのホットキーを表示 |
| `Super + Alt + K` | tmux ホットキーを表示 |
| `Super + Ctrl + K` | herdr ホットキーを表示 |
| `Super + M` | ウィンドウをドックに最小化 |
| `Super + T` | ウィンドウのタイリング／フローティングを切り替え |
| `Super + J` | ウィンドウ位置を切り替え（水平／垂直） |
| `Super + O` | ウィンドウのポップアウトを sticky'n'floating に切り替え |
| `Super + L` | dwindle、floating、scrolling レイアウトを順に切り替え |
| `Super + Alt + L` | レイアウトを逆順に切り替え |
| `Super + P` | 疑似ウィンドウスタイルを切り替え（natural v stretch） |
| `Super + F` | 全画面にする |
| `Super + Alt + F` | 全幅にする |
| `Super + Ctrl + F` | ウィンドウ内で全画面にする |
| `Super + 1…9/0` | フォーカス中のモニターで特定のワークスペースへ移動（0 は 10） |
| `Super + Tab` | フォーカス中のモニターで次のワークスペースへ移動 |
| `Super + Shift + Tab` | フォーカス中のモニターで前のワークスペースへ移動 |
| `Super + Ctrl + Tab` | フォーカス中のモニターで以前のワークスペースへ移動 |
| `Super + Shift + 1…9/0` | フォーカス中のモニターでウィンドウをワークスペースへ移動 |
| `Super + Shift + Alt + 1…9/0` | フォーカス中のモニターでウィンドウをワークスペースへ移動（追従しない） |
| `Super + S` | フルスクラッチパッドを切り替え |
| `Super + Alt + S` | ウィンドウをフルスクラッチパッドへ移動 |
| `Super + the key above Tab` (grave on US layouts) | Quake コンソールを切り替え |
| `Super + Shift + the key above Tab` (grave on US layouts) | ウィンドウを Quake コンソールへ移動 |
| `Super + Shift + Ctrl + Arrows` | その方向のモニターへウィンドウを移動 |
| `Super + Shift + Alt + Arrows` | その方向のモニターへワークスペースを移動 |
| `Super + Arrow` | 矢印の方向のウィンドウへフォーカスを移動し、画面端ではその側のモニターへ渡る |
| `Super + Shift + Arrow` | 矢印の方向の別のウィンドウと入れ替え（その側のモニター上にあるものを含む） |
| `Super + Minus` | ウィンドウを左へ拡大 |
| `Super + Equal` | ウィンドウを左へ縮小 |
| `Super + Shift + Minus` | ウィンドウを上へ縮小 |
| `Super + Shift + Equal` | ウィンドウを下へ拡大 |
| `Super + Alt + Minus/Equal` | 同じリサイズをより細かいステップで |
| `Super + Ctrl + Minus/Equal` | 同じリサイズをより大きなステップで |
| `Super + Alt + Home` | ウィンドウ幅を保存 |
| `Super + Home` | 保存したウィンドウ幅を復元 |
| `Super + Left Mouse` | ウィンドウをドラッグ |
| `Super + Right Mouse` | ウィンドウをリサイズ |
| `Super + Scroll Wheel` | フォーカス中のモニターでワークスペースをスクロール |
| `Super + G` | ウィンドウのグループ化を切り替え |
| `Super + Alt + G` | ウィンドウをグループ化から外す |
| `Super + Alt + Tab` | グループ内のウィンドウを順に切り替え |
| `Super + Alt + Shift + Tab` | グループ内のウィンドウを逆順に切り替え |
| `Super + Alt + Scroll Wheel` | グループ内のウィンドウを順に切り替え |
| `Super + Alt + 1/2/3/4/5` | グループ内の特定のウィンドウへ移動 |
| `Super + Alt + Arrow` | 矢印の方向へウィンドウをグループ化に移動（その側のモニター上にあるものを含む） |
| `Super + Ctrl + Left/Right` | タイリンググループ内のウィンドウ間を移動 |
| `Super + Ctrl + Z` | 画面をズームイン（繰り返すとさらにズーム） |
| `Super + Ctrl + Alt + Z` | 画面を完全にズームアウト |
| `Super + /` | モニターのスケーリング選択肢を前方へ進める |
| `Super + Alt + /` | モニターのスケーリング選択肢を後方へ進める |
| `Alt + Tab` | アクティブなワークスペースでウィンドウを前方へ順に切り替え |
| `Alt + Shift + Tab` | アクティブなワークスペースでウィンドウを逆方向へ順に切り替え |
| `Ctrl + Alt + Tab`| モニター間でフォーカスを前方へ順に切り替え |
| `Ctrl + Alt + Shift + Tab`| モニター間でフォーカスを後方へ順に切り替え |
| `Super + I` | 入力言語を切り替え（レイアウトまたは入力方式が複数ある場合） |
| `Super + Shift + I` | 入力言語を元に戻す |

タッチパッドでは、3本指と4本指のスワイプでワークスペースの切り替え、ウィンドウの移動、メニューと Quake コンソールを開くことができる。ジェスチャーについては[キーボード、マウス、トラックパッド](34-keyboard-mouse-trackpad.md)を見よ。

リサイズには 0 の右にある2つのキーを使う。キーボードに何と印字されていてもだ：US キーボードでは `-` と `=`、デンマークとスウェーデンでは `+` と `´`、ノルウェーでは `+` と `\`、ドイツでは `ß` と `´`、スペインでは `'` と `¡`、日本（JIS）では `-` と `^`。`Super + K` はキーボードに印字されている通りに一覧表示する。JIS では、`Super + ^` が `Super + Equal` であり、`Super + Shift + -`（`=` を入力する）は `Super + Shift + Minus` である。モニターのスケーリングとパスワードマネージャーは `/` を使う。ほとんどのヨーロッパのレイアウトのように Shift でのみ `/` を入力するレイアウトでは、代わりに右 Shift の左にあるキーを使う（デンマークとドイツでは `-`）。

## システムコントロール

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | オーディオパネル |
| `Super + Ctrl + B` | Bluetooth パネル |
| `Super + Ctrl + N` | Wifi/network パネル |
| `Super + Ctrl + D` | ディスプレイパネル |
| `Super + Ctrl + P` | 電源パネル |
| `Super + Ctrl + X` | Agents パネル |
| `Super + Ctrl + Alt + D` | カレンダーパネル |
| `Super + Ctrl + Alt + E` | 世界時計パネル |
| `Super + Ctrl + 1-9` | 位置でバーパネルを切り替え |
| `Super + Ctrl + S` | 共有メニュー（LocalSend 経由） |
| `Super + Ctrl + C` | キャプチャコントロール（スクリーンショット／録画／ピッカー） |
| `Super + Ctrl + O` | メニューを切り替え |
| `Super + Ctrl + H` | ハードウェアメニュー |
| `Super + Ctrl + E` | 絵文字ピッカー |
| `Super + Ctrl + .` | メディアをトランスコード |
| `Super + Shift + Ctrl + A` | デフォルトの agent を起動 |
| `Power` キー | システムメニュー |
| `Super + Shift + Copilot` キー | Omarchy メニュー |

## 調整

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | 画面の明るさを最大に |
| `Shift + Brightness Down` | 画面の明るさを最小に |
| `Alt + Brightness Up/Down` | 明るさを正確に1%ずつ変更 |
| `Alt + Volume Up/Down` | 音量を正確に1%ずつ変更 |
| `Keyboard Brightness Up/Down` | キーボードバックライトを明るく／暗く |
| `Keyboard Backlight` | キーボードバックライトのレベルを順に切り替え |
| `Ctrl + Brightness Up/Down` | 独自のキーがないキーボードで、キーボードバックライトを明るく／暗く |
| `Mic Mute` | マイクをミュート |
| `Shift + Mute` | オーディオ出力を切り替え |
| `Touchpad Toggle` | タッチパッドのオン／オフ |
| `Display` キー | ワークスペースレイアウトを順に切り替え |
| `Alt + Play` | 次のトラック |
| `Alt + Shift + Play` | 前のトラック |

## アプリの起動

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Return` | ターミナル |
| `Super + Alt + Return` | Tmux ターミナル |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` または `Super + Shift + B` | ブラウザ |
| `Super + Shift + Alt + B` | ブラウザ（プライベート／シークレット） |
| `Super + Shift + F` | ファイルマネージャー |
| `Super + Shift + Alt + F` | ターミナルの cwd でファイルマネージャー |
| `Super + Shift + M` | 音楽 (Spotify) |
| `Super + Shift + Alt + M` | 音楽 (cliamp) |
| `Super + Shift + /` | パスワードマネージャー (1password) |
| `Super + Shift + Q` または `Calculator` キー | 計算機 (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker、インストール後） |
| `Super + Shift + T` | アクティビティ (btop) |
| `Super + Shift + N` | エディタ (Plain、または選択したデフォルト) |
| `Super + Shift + C` | カレンダー ([HEY](https://hey.com/)) |
| `Super + Shift + E` | メール ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | 新しいメール ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | メッセンジャー (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | メッセンジャー (WhatsApp) |
| `Super + Shift + Ctrl + G` | メッセンジャー (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | ライティング (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (新しい投稿) |
| `Super + Shift + Y` | YouTube |

`~/.config/hypr/bindings.lua` でバインドを変更／追加せよ。

## ユニバーサルクリップボード

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + A` | `Ctrl + A` に対応するアプリですべて選択 |
| `Super + C` | コピー |
| `Super + X` | 切り取り（ターミナルでは不可） |
| `Super + V` | 貼り付け |
| `Super + Ctrl + V` | クリップボードマネージャー |

通常 Linux では、ターミナルでコピー＆ペーストするには `Ctrl + Shift + C/V` が必要で、それ以外では `Ctrl + C/V` が必要だ。これらの Omarchy の統一クリップボードホットキーは、どこでも使える。

## キャプチャ

| ホットキー | 機能 |
| ------------------- | ------------------------------ |
| `Print Screen` | スクリーンショット |
| `Super + Ctrl + Alt + C` | スクリーンショット（同じ撮影、Print Screen キーがないキーボード向け） |
| `Super + Ctrl + C` | キャプチャメニュー |
| `Alt + Print Screen` | 画面録画 |
| `Super + Shift + Ctrl + Alt + C` | 音声なしで画面録画、メニューをスキップ（もう一度押すと停止） |
| `Super + Print Screen` | カラーピッカー |
| `Super + Ctrl + Print Screen` | テキストを抽出してクリップボードへ |
| `Super + Alt + [` | 録画中にウェブカメラオーバーレイを小さくする |
| `Super + Alt + ]` | 録画中にウェブカメラオーバーレイを大きくする |
| `Alt + Shift + L` | webapp またはブラウザから現在の URL をコピー |
| `Alt + Shift + D` | 現在のページの動画を `~/Videos` にダウンロード |
| `Alt + Space` | ディクテーションを開始／停止（_Setup > Defaults > Dictation_ が必要） |
| `Right Alt` | 押し続けてディクテーション（_Setup > Defaults > Dictation_ が必要） |

画面録画では、ホットキーはまずどのオーディオを使うか尋ね、それから録画を開始する。もう一度押すと停止する。詳細は[スクリーンショットと録画](12-screenshots-recording.md)を見よ。

すべてのキャプチャオプションは、Omarchy メニュー（`Super + Space`）の _Trigger > Capture_ からも利用できる。

## 通知

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + ,` | 最新の通知に対応する：開くか、その唯一のボタンを押すか、その選択肢から選ぶか、選択肢がない場合は閉じる |
| `Super + Shift + ,` | すべての通知を閉じる |
| `Super + Ctrl + ,` | キーボードで通知を制御 |
| `Super + Alt + ,` | 最新の通知を閉じる |
| `Super + Shift + Alt + ,` | 通知履歴を開く |
| `Super + Ctrl + Alt + ,` | 通知の消音を切り替え |

## スタイル

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | 新しいテーマを選ぶ（`Super + Ctrl + Shift + Space` でも可能） |
| `Super + Ctrl + W` | テーマの背景を選ぶ（`Super + Ctrl + Space` でも可能） |
| `Super + Backspace` | ウィンドウの透明度を切り替え |
| `Super + Ctrl + Backspace` | 単一ウィンドウの正方形アスペクトを切り替え |

追加の背景画像は `~/.config/omarchy/backgrounds/<theme name>` にある。Omarchy メニューの _Install > Style > Background_ からも利用できる。

すべてのスタイルオプションは、Omarchy メニュー（`Super + Space`）の _Appearance_ からも利用できる。

## トグル

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | アイドル時のロックを切り替え |
| `Super + Ctrl + Delete` | ラップトップディスプレイのオン／オフを切り替え |
| `Super + Ctrl + Alt + Delete` | ラップトップディスプレイのミラーリングを切り替え |
| `Super + Shift + Space` | トップバーを切り替え |
| `Shift + Mute` | 次のオーディオ出力に切り替え |
| `Shift + Play` | 次のメディアソースに切り替え |
| `Super + Shift + Backspace` | ウィンドウのギャップを切り替え |
| `Super + Ctrl + Alt + F` | フルスクリーンデスクトップを切り替え（トップバー＋ウィンドウのギャップ） |

## リマインダー

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | リマインダーを設定 |
| `Super + Ctrl + Alt + R` | すべてのリマインダーを表示 |
| `Super + Ctrl + Shift + R` | すべてのリマインダーをクリア |

## 告知

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | 時刻を通知として表示 |
| `Super + Ctrl + Alt + B` | バッテリーを通知として表示 |
| `Super + Ctrl + Alt + W` | 天気を通知として切り替え表示 |

## Tmux

プレフィックスキーは `Ctrl + Space` だ（`Ctrl + B` も使える）。これらのバインドは `~/.config/tmux/tmux.conf` で変更できる。

### ペイン

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Prefix + v` | ペインを横に分割（垂直） |
| `Prefix + h` | ペインを下に分割（水平） |
| `Prefix + x` | ペインを終了 |
| `Prefix + z` | ペインのズームを切り替え（フルスクリーン） |
| `Alt + Enter` | ペインを下に分割（プレフィックスなし） |
| `Alt + Shift + Enter` | ペインを横に分割（プレフィックスなし） |
| `Alt + Escape` | ペインを終了（プレフィックスなし） |
| `Ctrl + Alt + Arrows` | ペイン間を移動 |
| `Ctrl + Alt + Shift + Arrows` | ペインをリサイズ |

### ウィンドウ

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Prefix + c` | 新しいウィンドウ |
| `Prefix + k` | ウィンドウを終了 |
| `Prefix + r` | ウィンドウ名を変更 |
| `Alt + 1-9` | 特定のウィンドウへ移動 |
| `Alt + Arrow Left/Right` | ウィンドウ間を移動 |
| `Alt + Shift + Arrow Left/Right` | ウィンドウを左／右へ移動 |

### セッション

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Prefix + C` | 新しいセッション |
| `Prefix + K` | セッションを終了 |
| `Prefix + R` | セッション名を変更 |
| `Prefix + N` | 次のセッション |
| `Prefix + P` | 前のセッション |
| `Alt + Arrow Up/Down` | セッション間を移動 |
| `Prefix + s` | セッション一覧 |
| `Prefix + d` | セッションからデタッチ |

### コピーモード（vi スタイル）

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Prefix + [` | コピーモードに入る |
| `v` | 選択を開始（コピーモード内） |
| `y` | 選択をコピー（コピーモード内） |

### 全般

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Prefix + q` | 設定を再読み込み |
| `Prefix + ?` | Tmux キーバインドを表示 |
| `Prefix + :` | コマンドプロンプト |

### Tmux レイアウト関数

これらの関数は Tmux セッション内で実行しなければならない。

| コマンド | 機能 |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | エディタ、AI、ターミナルで開発レイアウトを作成 |
| `tdlm <ai> [<second_ai>]` | サブディレクトリごとに開発レイアウトを作成 |
| `tsl <count> <command>` | マルチペインの swarm レイアウトを作成 |

## Ghostty ターミナル

Ghostty ターミナルは、Omarchy メニューの _Install > Terminal_ でインストールする。

| ホットキー | 機能 |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | 下に新しい分割 |
| `Ctrl + Shift + O` | 横に新しい分割 |
| `Ctrl + Alt + Arrows` | 分割間を移動 |
| `Super + Ctrl + Shift + Arrows` | 分割を10行分リサイズ |
| `Super + Ctrl + Shift + Alt + Arrows` | 分割を100行分リサイズ |
| `Ctrl + Shift + T` | 新しいタブ |
| `Ctrl + Shift + Arrows` | タブ間を移動 |
| `Alt + Numbers` | 特定のタブへ移動 |
| `Shift + Pg Up/Down` | 履歴をスクロール |
| `Ctrl + Left mouse` | リンクをブラウザで開く |

## ファイルマネージャー

| ホットキー | 機能 |
| ------------------- | ------------------------------ |
| `Ctrl + L` | パスへ移動 |
| `Space` | ファイルをプレビュー（矢印で移動） |
| `Alt + Up` | 親フォルダへ上がる |

## Neovim (w/ lazyvim)

### 移動

| ホットキー | 機能 |
| ------------------------ | ------------------------------- |
| `Space` | コマンドオプションを表示 |
| `Space Space` | ファジー検索でファイルを開く |
| `Space E` | サイドバーを切り替え |
| `Space G G` | git コントロールを表示 |
| `Space S G` | ファイル内容を検索 |
| `Ctrl + W W` | サイドバーとエディタ間を移動 |
| `Ctrl + Left/right arrow` | サイドバーのサイズを変更 |
| `Shift + H` | 左のファイルタブへ移動 |
| `Shift + L` | 右のファイルタブへ移動 |
| `Space B D` | ファイルタブを閉じる |

### サイドバー内では

| ホットキー | 機能 |
| ------------------------ | ------------------------------- |
| `A` | 親ディレクトリに新しいファイルを追加 |
| `Shift + A` | 親ディレクトリに新しいサブディレクトリを追加 |
| `D` | ハイライトしたファイル／ディレクトリを削除 |
| `M` | ハイライトしたファイル／ディレクトリを移動 |
| `R` | ハイライトしたファイル／ディレクトリ名を変更 |
| `?` | すべてのコマンドのヘルプを表示 |

[LazyVim で設定された Neovim ホットキーをすべて見る](https://www.lazyvim.org/keymaps)。

## クイック絵文字

`Super + Ctrl + E` を使うと、選択をクリップボードに入れる完全な絵文字ピッカーを表示できる。または、これらのクイックアクセスオプションを使える。

| ホットキー | EM | ヒント |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | 笑顔 |
| `Shift + CapsLock M C` | 😂 | 泣く |
| `Shift + CapsLock M L` | 😍 | 愛 |
| `Shift + CapsLock M V` | ✌️ | 勝利 |
| `Shift + CapsLock M H` | ❤️ | ハート |
| `Shift + CapsLock M Y` | 👍 | はい |
| `Shift + CapsLock M N` | 👎 | いいえ |
| `Shift + CapsLock M F` | 🖕 | ファック |
| `Shift + CapsLock M W` | 🤞 | 願い |
| `Shift + CapsLock M R` | 🤘 | ロック |
| `Shift + CapsLock M K` | 😘 | キス |
| `Shift + CapsLock M E` | 🙄 | 白目 |
| `Shift + CapsLock M I` | 😉 | ウインク |
| `Shift + CapsLock M P` | 🙏 | 祈る |
| `Shift + CapsLock M D` | 🤤 | よだれ |
| `Shift + CapsLock M M` | 💰 | お金 |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | 乾杯 |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | 挨拶 |
| `Shift + CapsLock M A` |💪 | 腕 |
| `Shift + CapsLock M B` |🤯 | 爆発 |

## クイック補完

| ホットキー | 補完 |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | あなたの名前（セットアップ時に入力したもの） |
| `Shift + CapsLock Space E` | あなたのメールアドレス（セットアップ時に入力したもの） |

`~/.XCompose` を編集して自分用にさらに追加できる。その後、ターミナルで `omarchy restart xcompose` を実行すると変更が反映される。
