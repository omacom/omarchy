# Shell Tools

標準のLinuxツールに加えて、Omarchyにはシェル、つまりターミナルで入力するコマンドライン向けの強化ツールも多数同梱されている。ここでは主要なものを紹介する。

| Tool | What it does |
| --- | --- |
| `ff` (fzf) | ファイルをあいまい検索する |
| `cd` (Zoxide) | 以前訪れたディレクトリへジャンプする |
| `rg` (ripgrep) | ファイルの内容を検索する |
| `ls` (eza) | ディレクトリを一覧表示する |
| `fd` | 名前でファイルを検索する |
| `bat` | 構文ハイライト付きでファイルを表示する |
| `tldr` | あらゆるコマンドの短い使用例を表示する |
| `yt-dlp` | 動画をダウンロードする |
| `try` | プログラミングの実験を整理しておく |

## fzf

[fzf](https://junegunn.github.io/fzf/)は、`ff`エイリアスによるファイルのあいまい検索を提供する。任意のディレクトリに移動して`ff`と入力すれば、そのツリー内のあらゆるファイルまであいまい検索でたどり着ける。絞り込み中は、右側にファイルのプレビューが表示される。

`Ctrl + R`を使えば、fzfでコマンド履歴をあいまい検索できる。

Neovimにも、`Space Space`で同じ種類のあいまいファイルファインダーが組み込まれている。

完全なマニュアルは`man fzf`で確認できる。

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide)はcdの代替だ。以前訪れたディレクトリを記憶しているため、次回はより簡単にそこへジャンプできる。たとえば一度`cd ~/.config/omarchy`を実行すれば、次回は`cd omarchy`（あるいは単に`cd oma`）だけで、Zoxideが直接そこへ連れて行ってくれる。

完全なマニュアルは`man zoxide`で確認できる。

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep)は、`rg <pattern> <path>`を使ってファイルの内容を検索する。たとえば`rg Controller app/`とすれば、ディレクトリapp内の`Controller`への言及をすべて見つける。

このツールは、Neovimで`Space S G`と入力したときにも使われる。

完全なマニュアルは`man rg`で確認できる。

## eza

[eza](https://eza.rocks/)はlsの代替だ。より多くの情報、色、アイコンを備えたディレクトリ一覧を提供する。デフォルトでは、ezaはlsとしてエイリアスされている。`lt`を使えば、2段階の深さまでの入れ子一覧が得られる。`lsa`では隠しファイルを含む一覧が得られる。そして`lta`は隠しファイルを含む入れ子一覧だ。

完全なマニュアルは`man eza`で確認できる。

## fd

[fd](https://github.com/sharkdp/fd)は、`find`のより使いやすい代替だ。`fd person.rb`を使えば、現在のツリー内で`person.rb`というファイルを見つけられる。`fd person.rb /`はファイルシステム全体を検索する。`fd person.rb / -H`は、隠しディレクトリも含めてファイルシステム全体を検索する。

完全なマニュアルは`man fd`で確認できる。

## bat

[bat](https://github.com/sharkdp/bat)は、構文ハイライト、行番号、ページングを備えた`cat`だ。`bat somefile.rb`を実行すれば、なぜもう元には戻れないかが分かるだろう。batは他の場所でも静かに仕事をしている。manページ（`man`で開くマニュアル）に色を付けているのも、`ff`のプレビューを描画しているのもbatだ。

完全なマニュアルは`man bat`で確認できる。

## tldr

[tldr](https://tldr.sh/)は、たった1つの使用例を示す前に3画面分の歴史から始まるmanページへの解毒剤だ。`tldr tar`とすれば、本当に欲しかった数少ない呼び出し例が得られる。

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp)は、YouTubeやその他数百のサイトから動画をダウンロードする。`yt-dlp <url>`とすれば、入手可能な最高画質で現在のディレクトリに取得する。

完全なマニュアルは`man yt-dlp`で確認できる。

## try

[try](https://github.com/tobi/try)は、日付スタンプ付きディレクトリでプログラミングの実験を簡単に管理できるようにする。すべての実験は`~/Work/tries`にあり、`try`経由でアクセスできる。

## Project bin directories

Omarchyは、プロジェクトの`bin/`ディレクトリを自動的に`PATH`に追加しない。信頼できるプロジェクトローカルのツールは、`bin/rails`や`./bin/dev`のように、明示的な相対パスで実行すること。
