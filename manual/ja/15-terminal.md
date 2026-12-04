# ターミナル

[Foot](https://codeberg.org/dnkl/foot) は Omarchy のデフォルトターミナルだ。高速で軽量で、古いコンピューターでも動作する。ただし、ネイティブのタブや分割には対応していない。

Tmux を使っているなら気にならないかもしれないが、そうでないなら、_Alacritty_、_Ghostty_、_Kitty_ も選択肢として完全にサポートしている。Omarchy メニューの _Install > Terminal_ で好みのものを選んでほしい。

新しいターミナルは `Super + Return` で起動する。(このキーバインドは _Install > Terminal_ でインストールした Terminal を自動的に指すようになり、インストール済みのターミナル間の切り替えは _Setup > Defaults > Terminal_ で行える。)

## Tmux

Tmux は、ターミナルを問わず、ペイン、ウィンドウ (タブとも呼ばれる)、再開可能なセッションのための一貫したプログラム可能なインターフェースを提供する。リモートホストでも動作するので、サーバーに SSH 接続しているときも同じやり方を使える。

`Super + Alt + Return` を押すと、新しいターミナルで Tmux が開く。初回は Work というセッションが開始される。Tmux は常駐プロセスなので、そのターミナルを閉じてもセッションは終了せず、同じホットキーですぐにそこへ戻れる。`Ctrl + Space` (プレフィックスキーと呼ばれる) の後に `s` を押すと、アクティブなセッションをすべて確認できる。

Omarchy には人間工学的に最適化された Tmux 設定が同梱されている。覚えるべきキーバインドは多いので、[チートシートを手元に置いておこう](07-hotkeys.md#tmux)。

## Tmux レイアウト関数

Tmux はプログラム可能なので、関数を使ってレイアウトを作成できる。Omarchy には、一般的な開発者向けレイアウト用の関数が 4 つ同梱されている。

`tdl [agent]` は、左にエディター、右に選択した AI agent (opencode なら `c`、Claude なら `cx`、OpenAI なら `codex` のような)、そして下にターミナルを配置した 3 分割の IDE 風インターフェースを起動する。エディターは `$EDITOR` が指すものになるので、まず _Setup > Defaults > Editor_ で Neovim (または別のターミナルエディター) を選んでおくこと。新規インストール時のデフォルトである Plain は、ペイン内ではなく独自のウィンドウで開く。

つまり `tdl c` でこれが起動する (または単に `ic` でもよい):

 ![tmux-tdl](images/tmux-tdl.webp)

`tdl c cx` (opencode + claude) で 2 つ目の agent も起動できる (または単に `icx` でもよい):

 ![tmux-tdl2](images/tmux-tdl2.webp)

`tds` もある。これは左上に Neovim、右上にライブ diff ウォッチャー、左下にターミナル、右下に opencode を配置した 4 分割だ。_Install > CLI_ の Hunk と _Install > AI > CLI_ の OpenCode が必要だ。

`tdlm [agent]` を使えば、現在のディレクトリー内のすべてのサブディレクトリーに対してこのレイアウト設定を起動でき、その後 `alt + 1/2/3/4/5/...` で移動できる:

 ![tmux-tdlm](images/tmux-tdlm.webp)

最後に、`tsl [panes] [command]` を使えば agent の群れを起動できる。つまり `tsl 4 c` で opencode agent の 4 分割グリッドが得られる:

 ![tmux-tsl](images/tmux-tsl.webp)
