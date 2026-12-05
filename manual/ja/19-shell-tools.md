# シェルツール

標準の Linux ツールに加えて、Omarchy には強化されたシェルツールも多数同梱されている。ここでは主なものを紹介する。

## fzf

[fzf](https://junegunn.github.io/fzf/) では、`ff` エイリアスでファイルのあいまい検索ができる。任意のディレクトリに移動して `ff` と入力すれば、そのツリー内の任意のファイルまであいまい検索でたどり着くことができ、右側には絞り込み中のファイルのプレビューが表示される。

`Ctrl + R` を使えば、fzf でコマンド履歴をあいまい検索できる。

Neovim には `Space Space` で同じようなファイルのあいまい検索が組み込まれている。

完全なマニュアルは `man fzf` で読める。

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) は cd の置き換えだ。過去に訪れたディレクトリを覚えているので、次回はより簡単にそこへジャンプできる。たとえば一度 `cd ~/.config/omarchy` を実行したとする。次回は `cd omarchy`（あるいは `cd oma` だけでも）と入力すれば、Zoxide が直接そこへ連れて行ってくれる。

完全なマニュアルは `man zoxide` で読める。

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) は `rg <pattern> <path>` を使ってファイルの内容を検索する。たとえば `rg Controller app/` とすれば、ディレクトリ app 内で `Controller` への言及をすべて見つけることができる。

このツールは、Neovim で `Space S G` と入力したときにも使われる。

完全なマニュアルは `man rg` で読める。

## eza

[eza](https://eza.rocks/) は ls の置き換えだ。より多くの情報、色、アイコンを備えたディレクトリ一覧を表示してくれる。デフォルトでは、eza は ls としてエイリアスされている。`lt` を使えば、2階層の深さまでの入れ子の一覧を取得できる。`lsa` は隠しファイルを含む一覧を表示する。そして `lta` は隠しファイルを含む入れ子の一覧を表示する。

完全なマニュアルは `man eza` で読める。

## fd

[fd](https://github.com/sharkdp/fd) は、より使いやすい `find` の置き換えだ。`fd person.rb` を使えば、現在のツリー内で `person.rb` というファイルを検索できる。`fd person.rb /` はファイルシステム全体を検索する。`fd person.rb / -H` は隠しディレクトリを含め、ファイルシステム全体を検索する。

完全なマニュアルは `man fd` で読める。

## bat

[bat](https://github.com/sharkdp/bat) は、構文ハイライト、行番号、ページング機能を備えた `cat` だ。`bat somefile.rb` を実行すれば、なぜもう元には戻れなくなるのか分かるだろう。ほかの場所でも静かに仕事をしてくれている。man ページに色を付けているのも、`ff` でプレビューを描画しているのもこれだ。

完全なマニュアルは `man bat` で読める。

## tldr

[tldr](https://tldr.sh/) は、たった1つの例を示す前に3画面分もの歴史から始まる man ページへの解毒剤だ。`tldr tar` を実行すれば、本当に欲しかった数少ない呼び出し例が手に入る。

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) は YouTube やその他数百のサイトから動画をダウンロードする。`yt-dlp <url>` を実行すれば、現在のディレクトリに利用可能な最高画質で取得できる。

完全なマニュアルは `man yt-dlp` で読める。

## try

[try](https://github.com/tobi/try) は、日付スタンプ付きのディレクトリでプログラミングの実験を簡単に管理できるようにする。すべての実験は `~/Work/tries` に置かれ、`try` でアクセスできる。

Omarchy はプロジェクトの `bin/` ディレクトリを自動的に `PATH` に追加しない。信頼できるプロジェクトローカルのツールは、`bin/rails` や `./bin/dev` のように、明示的な相対パスで実行すること。
