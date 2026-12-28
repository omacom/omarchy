# テキスト抽出と音声入力

タイプせずにテキストを得る方法は2つある。画面上のあらゆるものから取り出すか、話して入力するかだ。

### テキスト抽出

`Super + Ctrl + Print Screen` を押して、テキスト抽出する画面上の範囲を選択する。オープンソースの OCR（文字認識）エンジンである Tesseract が、その選択範囲をすばやくテキストに変換してクリップボードに置く。あとは `Super + V` を押して貼り付けるだけだ。Omarchy メニューの _Trigger > Capture_ にもあり、残りの [キャプチャツール](14-screenshots-recording.md) と一緒になっている。

これは、画像のフッターにある住所や、ウェブサイトの見出しに埋め込まれた電話番号を取り出すのにとても便利だ。

![選択範囲のテキストがクリップボードにコピーされたことを確認する通知](images/text-extraction.webp)

### 音声入力

`Right Alt` を押し続けて話すと、離したときに音声入力したテキストがフォーカスのある入力エリアに表示される。または `Alt + Space` を押して音声入力を開始し、もう一度押して停止する。

4つの音声入力バックエンド（文字起こしを行うプログラム）に対応しており、どのバックエンドでも同じホットキーが使える。Omarchy メニューの _Setup > Defaults > Dictation_ から1つ選ぶ。バックエンドを選択すると、必要ならインストールされ、音声入力のデフォルトになる。

| バックエンド | 仕組み | 設定 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 新規インストール時のデフォルトで、オフラインモデルのダウンロードなしでクラウド処理を使う | 独自の設定ウィンドウで、クラウド処理かローカル処理かを選べる。`omarchy update` で最新に保たれる |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 完全にあなたのマシン上で動作し、アカウントもバックグラウンドサービスも不要だ。420MB のダウンロード。英語のみだが、「um」のような言いよどみや言いかけも取り除く | 設定は何もない。聞き取り中は、上部バーにマイクアイコンが表示され、ウィンドウ下部にあなたの声に合わせて光が追従する |
| [Voxtype](https://voxtype.io/) | あなたのマシン上で動作する。150MB を使う基本の英語モデルを読み込む | `voxtype setup model` でモデルを変更し、その他の設定は `~/.config/voxtype/config.toml` で行う |
| [Hex](https://anoma.ly/hex/) | あなたのマシン上で動作する。セットアップ中に音声モデルをダウンロードし、`hex.service` ユーザーサービスとして動作する | 上部バーのトレイアイコンからウィンドウを開くか、`hex` を実行して、モデルやその他の設定を変更する |

`omarchy default dictation` を実行すると、どれが選択されているか分かる。

キーについて知っておくべきことがいくつかある:

- `Right Alt` は別の修飾キーと一緒に使ったときも音声入力を開始するので、Alt が必要なホットキーには `Left Alt` を使うこと。
- `Right Alt` が AltGr になるキーボードレイアウトでは、切り替えて使うレイアウトがそれである場合も含め、音声入力するにはそれを単独でしばらく押し続ける。AltGr を別のキーと一緒に押すと、その文字がそのまま入力される。
- Superwhisper を選択すると、Superwhisper 自身の長押しホットキーは無効になり、自身の切り替えは `Ctrl + Alt + Space` に設定され、Omarchy の録音キーとは分離される。Superwhisper には最低1つの録音ホットキーが必要で、キャンセル用ホットキーは引き続き使える。`~/.config/hypr/` に Superwhisper の設定は不要だ。
- `Alt + Space` がデフォルトになる前に音声入力を設定した場合、プッシュトゥトーク用の `F9` や、音声入力を切り替える `Super + Ctrl + X` がまだ残っているかもしれない。エージェントパネルも `Super + Ctrl + X` を使う。それらのキーをアプリとパネルに空けるには、_Setup > Keyboard > Keybindings_ で従来の音声入力の割り当てをすべて削除すること。

独自のホットキーやスクリプトには、`omarchy dictation start`、`omarchy dictation stop`、`omarchy dictation toggle` を使う。選択したバックエンドが録音と文字起こしを担当する。

### 別のバックエンドの追加

Omarchy を変更せずに、追加のバックエンドを統合できる:

- `start`、`stop`、`toggle` を受け付け、すぐに終了し、失敗時にはゼロでないステータスを返す、`omarchy-dictation-<backend>` という名前の実行ファイルを `PATH` 上に提供すること。プロバイダーがアイドル状態か利用できないときも、`stop` は成功しなければならない。
- セットアップ用に `omarchy-install-dictation-<backend>` を提供すること。`omarchy default dictation <backend>` がそれを起動する。それがプロバイダーを設定し、セットアップが成功した後に `omarchy-dictation-use <backend>` を呼び出す。これにより前のバックエンドが停止し、選択が保存される。
- バックエンド名には小文字、数字、ハイフンを使う。
- Omarchy メニュー拡張を通じて Defaults メニュー項目を追加し、そのセレクターを呼び出すようにすること。
- 任意のデスクトップ統合は `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` に置ける。
