# ターミナルアプリ

TUI（terminal user interface）は、ターミナルの中で動作し、キーボードで操作するフルスクリーンアプリだ。Omarchy がこれらを多用するのは、高速で、テーマに従い、SSH 越しでも同じように動作するからだ。ここに挙げるのは、インストール済みのものだ。

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) は、GitHub Desktop のようなアプリに代わる愉快な選択肢で、ターミナルの中で動作する。

直接実行するには、Git で管理されている任意のディレクトリへ移動して `lazygit` を実行する。あるいは、[Neovim](30-neovim.md) の中で実行することもでき、その場合は `Space G G` で起動できる。

異なるペイン間の移動は `Tab` で行う。Files ペインでは `Space` でステージングするファイルを選択し、`c` で新しいコミットを作成できる。利用可能なすべてのコマンドは `?` で確認できる。

## Btop

[Btop](https://github.com/aristocratos/btop) は、メモリ、CPU、ディスク、ネットワークの使用状況を表示する美しいリソースマネージャーだ。アクティブなプロセスをすべて一覧表示し、それらを管理することもできる。

Omarchy ではこれを Activity Monitor（Windows から来た人にとっての Task Manager）と呼び、アプリランチャーから、または `Super + Shift + T` を押して起動する。フローティングウィンドウとして開き、`Super + T` でタイル表示にできる。

## Herdr

[Herdr](https://herdr.dev) は、コーディング[エージェント](32-ai.md) を実行するために作られたターミナルワークスペースマネージャーだ。ワークスペース、タブ、ペインを提供し、すべてを持続的なセッションの中で実行し続けるため、セッションから切り離して後で戻ってくることができる。[Tmux](25-terminal.md#tmux) によく似ている。

アプリランチャーから、または `Super + Ctrl + Return` で起動する（あるいは既存のセッションに再接続する）。Omarchy には Tmux の設定を反映した Herdr の設定が付属しているため、ここでもプレフィックスキーは `Ctrl + Space` だ。すべてのホットキーは `Super + Ctrl + K` で閲覧できる。

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) は、カーネルのバージョン、稼働時間、テーマ、CPU、メモリなどのシステム情報を表示する。人気のあった neofetch ツールの後継だ。

Omarchy では、これは Omarchy メニュー（`Super + Space`）の _System > About_ としてパッケージ化されている。

## Cliamp

[Cliamp](https://www.cliamp.stream/) は、Winamp 2.x にインスパイアされたレトロなターミナル音楽プレイヤーで、lo-fi ビート向けのラジオ局を内蔵している。`Super + Shift + Alt + M` で、または Omarchy メニューの _Apps_ から起動する。キーの完全なリストは `?` を押して確認する。

## Wi-Fi と Bluetooth はどうなのか？

Wi-Fi と Bluetooth 向けの TUI はない。それらの仕事は[トップバー](09-the-top-bar.md#the-panels)のパネルが担う。トップバーの Wi-Fi アイコンをクリックする（または `Super + Ctrl + N` を押す）とネットワークを表示して接続でき、Bluetooth アイコンをクリックする（または `Super + Ctrl + B` を押す）とデバイスをペアリングして接続できる。詳しくは[ネットワーク](36-networking.md)を参照のこと。

## 独自のものを追加する

どんなターミナルプログラムでも、本格的なアプリとしての扱いを受けられる。Omarchy メニュー（`Super + Space`）の _Install > TUI_ へ移動し、名前、起動コマンド、ウィンドウスタイル、アイコンを指定すれば、他のアプリケーションと同じようにアプリランチャーに表示される。再び削除するには _Remove > TUI_ を使う。
