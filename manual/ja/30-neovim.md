# Neovim

[Neovim](https://neovim.io/) はターミナルで動作する、キーボード操作中心のテキストエディターだ。新規インストール時のデフォルトエディターではない（それは[Plain](20-guis.md#plain)だ）が、設定を1行も書かなくても箱から出してすぐに使える最高の体験を見せられるよう、丁寧に調整された完全なセットアップである `omarchy-nvim` パッケージとしてインストール済みで付いてくる！土台は Neovim のプラグインと設定のディストリビューションである [LazyVim](https://www.lazyvim.org/) だ。最高だよ。

Neovim は、Bill Joy がはるか1976年に作った [vi エディター](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) の現代的な実装だ。挿入モードとコマンドモードが分かれたモーダルエディターで、信じられないほど奥深いキーコマンド群のほんの一部を覚えるだけでも、ちょっとした超能力になる。ただし、習得のハードルもなかなか高い！

## Neovim を起動する

Neovim を使うなら、ターミナルで作業したいディレクトリへ移動して `n` と入力するのがたいてい一番簡単だ。`n` は `nvim` のエイリアスで、デフォルトで現在のディレクトリを開く。`n myfile.txt` で単一のファイルを開くこともできる。

`Super + Shift + N` はデフォルトエディターを起動する。新規インストールでは Plain だ。代わりに Neovim を起動したければ、_Setup > Defaults > Editor_ で Neovim を選ぼう。

## vim を学ぶ

vim スタイルの編集がまったくの初めてなら、YouTube の [ThePrimeagen の Vim As Your Editor シリーズ](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) をおすすめする。基礎を教えてくれる。ただ、より馴染みのある主流のエディターとは違い、vim の基本的な操作に習熟するまでには時間がかかることは覚えておいてほしい。だが一度身につければ、見返りもまた大きい。

vim の基本的な言語を身につけたいなら、私が書いた[3部構成の構文](https://world.hey.com/dhh/wonderful-vi-a1d034d3)についての記事と、あのカッコいいコンボ技の決め方を読んでみてほしい！

Neovim は基本的に無限にカスタマイズできる。本気で突き詰めたいなら、自分の Neovim 設定をゼロから作ることもできる。[Typecraft による Neovim をゼロからセットアップする素晴らしいコース](https://www.youtube.com/watch?v=zHTeCSVAFNY)がある。[ThePrimeagen にも1つある](https://www.youtube.com/watch?v=w7i4amO_zaE)。

## LazyVim の基礎

この短い入門で vim を教えるつもりはないが、LazyVim の基礎をいくつかと、操作方法は紹介できる。

まず、Neovim にはリーダーキーという概念がある。要するに、すべてのコマンドへの入り口だ。LazyVim ではそれが `Space` に設定されている。だから押して1秒待てば、たくさんの選択肢がインラインで説明付きで表示される。

私がいつも使う基本コマンドをいくつか挙げておく：

- `Space Space` - 現在のディレクトリ内の任意のファイルをあいまい検索する。
- `Space S G` - プレビュー付きで grep を使ってすべてのファイルを検索する。
- `Space E` - ファイルツリーの表示／非表示を切り替える。
- `Ctrl + W W` - ファイルツリーとエディターの間を行き来する。
- `Shift + H` - 開いているタブ（vim ではバッファーと呼ぶ）の間を左へ移動する。
- `Shift + L` - 開いているタブの間を右へ移動する。
- `Space B D` - タブを閉じる。
- `Space B O` - 現在のタブ以外のすべてのタブを閉じる。
- `Space G G` - 現在のディレクトリからフローティングペインで LazyGit を起動する。
- `Space U W` - ソフトラップのオン／オフを切り替える。

ファイルツリー内では（表示するには `Space E`、そこへ移動するには `Ctrl + W W`）、`a` で新しいファイル、`A` で新しいディレクトリを追加できる。ツリーの中で `?` を押せば、すべてのコマンドが見られる。

可能なすべてのコマンドは [LazyVim Keymaps ページ](https://www.lazyvim.org/keymaps) で確認でき、上記のものは[ホットキー](10-hotkeys.md#neovim-w-lazyvim)リファレンスにも載っている。

## sudo 編集に Neovim を使う

管理者（root）としてしか変更できないファイルを編集する必要があるなら、`sudoedit /etc/sudoers.d/00-sudo-only-file` を実行しよう。デフォルトエディターが開くので、すべてのプラグインと一緒にそこで使いたいなら、_Setup > Defaults > Editor_ で Neovim を設定しておこう。
