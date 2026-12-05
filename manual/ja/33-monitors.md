# モニター

Omarchy が最も力を発揮するのは、2x 対応の Retina クラスのディスプレイだ。あの美しく、くっきりしたプログラマー向けフォントを得るにはこれが要る。高解像度画面を備えたほぼすべての新しいプレミアムノートパソコンは、これに最適化されている。27" 5K の [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) や、32" 6K の [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) で使いたくなるのもこれだ。

Omarchy では Hyprland がモニターごとにスケールを選ぶので、密度の低いディスプレイが無理に 2x にされることはない。その選択が気に入らない場合、たとえば 27" や 32" の 4K では、トップバーのディスプレイパネル（`Super + Ctrl + D`）から小数スケールを選ぶか、`~/.config/hypr/monitors.lua` を開いてその組み合わせ向けの推奨値に切り替えることで、すべてのモニターのデフォルトを設定する：

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK および X11 アプリは例外だ：ディスプレイパネルでスケールを選ぶまでは、2x ディスプレイ向けに描画された状態で起動する。1080p や 1440p のディスプレイを使っていて、それらが大きすぎる表示になるなら、パネルで 1x を選ぶか、自分でこう設定する：

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` の変更は、その変更の後に起動したアプリケーションに適用される（そして GTK は整数しか受け付けないので、モニターのスケールに最も近い整数にしておくこと）。だから変更後は、大きすぎる表示になっているウィンドウを必ず終了すること（あるいは `Ctrl + Alt + Del` ですべてのウィンドウを閉じること！）。

`Super + /` で上へ、`Super + Alt + /` で下へと、主なモニタースケーリング比（1x、1.25x、1.6x、2x、3x、4x）をすばやく切り替えることもできるし、トップバーのディスプレイパネルから選ぶこともできる。これらはフォーカスのあるモニターだけを変更するので、ノートパソコンの画面と外部ディスプレイにそれぞれ独自のスケールを持たせられる。このパネルでは各モニターの明るさ、解像度、リフレッシュレート、回転も設定でき、下で説明するテキストサイズのスライダーもある。あなたの選択は、その物理モニターについて `~/.local/state/omarchy/monitors/settings` に保存されるので、再起動後も残り、次にそのモニターをどのポートやドックにつないでもついて回る。これらは、Omarchy が決して編集しない `~/.config/hypr/monitors.lua` 内の同じモニターに対するあらゆるルールより優先される。モニターをすべてそのファイルで設定したいなら、そこに `omarchy_monitor_panel_settings = false` を追加すれば、パネルの変更は Hyprland がリロードされるまでしか持たない。`GDK_SCALE` はすべての画面で 1 つの値なので、選ばれたスケールは最も低いスケールのモニターからそれを設定する。そのため X11 アプリは、もう一方で大きすぎる表示になるのではなく、高密度な画面で少し小さく表示される。

### テキストを大きくしたり小さくしたりする

モニタースケーリングはすべてのサイズを変える。欲しいのが大きい、または小さい_テキスト_だけなら、そのためのつまみは 1 つだけだ：

```
omarchy display text size 14
```

これは 9 から 20 の間のピクセルサイズを取り、Omarchy シェル、GTK アプリケーション、ターミナルを一緒に動かすので、デスクトップ全体のバランスが保たれる。引数なしで実行すれば現在の値が分かり、`omarchy display text size reset` でデフォルトに戻せる。Foot だけが遅れて残る：設定をリロードする方法がないので、実行中のターミナルは新しいものを開くまで古いサイズのままになる。

### ノートパソコンのディスプレイを拡張・ミラーリングする

外部画面をノートパソコンに接続すると、ディスプレイは自動的に拡張される。だが、トップバーのディスプレイパネルにある _Extend_ | _Mirror_、Omarchy メニューの _Trigger > Hardware_、または `Super + Ctrl + Alt + Delete` で、代わりにミラーリングに変更できる。その外部画面がプロジェクターで、作業しながら何かを見せたい場合に特に役立つ。

拡張しているとき、ノートパソコンの蓋を閉じると内蔵画面は自動的にオフになる。蓋を開けると再びオンになる。Omarchy メニューの _Trigger > Hardware_ や `Super + Ctrl + Delete` を使って手動で制御することもできる。

ノートパソコンが電源に接続されている間は、蓋を閉じても決してスリープしないので、外部画面が一時的に切断されてもドックにつないだノートパソコンは起きたままになる。外部画面が接続されていない場合、電源接続時に蓋を閉じるとロックだけされる。バッテリー駆動時は、蓋を閉じると通常どおりサスペンドする。

### 複数の画面を配置する

Hyprland は複数の画面で素晴らしく動作する。トップバーのディスプレイパネルは、それらが置かれている場所に描く：1 つをもう 1 つの側面にドラッグすればそこへ移動し、その配置は各モニターの他の設定と一緒に保存される。パネルでカバーできないことについては、[Hyprland のモニタードキュメント](https://wiki.hypr.land/Configuring/Basics/Monitors/)で配置方法をさらに読むこと。Omarchy では、これらは `~/.config/hypr/monitors.lua` に `hl.monitor` エントリとして入る。このファイルには、モニターをオフのままにする方法、パネルが提供しないモード、10-bit カラー、可変リフレッシュレートについてのコメント付きの例が同梱されている。

すべてのモニターはそれぞれ 1 から 10 までのワークスペースを持つので、`Super + 1` は常に対象のモニターの最初のワークスペースを意味する。内部では、Hyprland は依然としてすべてのモニターを通してワークスペースに番号を付ける：ノートパソコンの画面（または最初のモニター）には 1–10、次のモニターには 11–20、という具合になり、各モニターは接続するたびに自分のブロックを保持する。特定のモニター向けに [ワークスペースルール](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) やウィンドウルールを書く場合はそれらの番号を使うこと。つまり、ワークスペース 12 は 2 台目のモニターの 2 番目のワークスペースだ。`~/.local/state/omarchy/monitors/workspaces` に、各モニターがどのブロックを持っているかが一覧されている。

矢印キーは、レイアウトで辺を共有するモニター間で機能する。角でしか接していない画面や、間に隙間がある画面は隣接していないので、それらの間を行き来するには `Ctrl + Alt + Tab` を使う。

| ホットキー | モニター間 |
| --- | --- |
| `Super + Arrow` | その方向にウィンドウがもうなくなると、その側のモニターにフォーカスを移動する |
| `Super + Shift + Arrow` | その側のモニター上のウィンドウと入れ替える |
| `Super + Alt + Arrow` | ウィンドウをその側のモニター上のグループへ移動する |
| `Super + Shift + Ctrl + Arrow` | ウィンドウをその側のモニターへ、そのモニターが表示しているワークスペース上に移動する |
| `Super + Shift + Alt + Arrow` | ワークスペースをその側のモニターへ移動し、空いていればその番号を保持する |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | レイアウトにかかわらず、次のモニターまたは前のモニターにフォーカスを移動する |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 対象のモニターにとどまる |

複数画面の配置を助ける TUI が欲しいなら、[Hyprmon](https://github.com/erans/hyprmon/) もチェックしてみるといい。

### 明るさを制御する

モニターの明るさは、明るさを上げる／下げる専用のファンクションキーで制御する。これらを押しながら Shift を押さえると、最大または最小の明るさになる。キーはフォーカスのあるディスプレイを制御するので、DDC/CI を扱える外部モニターもノートパソコンの画面と同じ方法で調整される。

### Apple ディスプレイ

Apple ディスプレイを使っている場合、Apple ディスプレイにフォーカスしていれば、通常のキーボードの明るさキーも自動的に機能する。これは `asdcontrol` コマンドによって行われる。

Apple 6K XDR ディスプレイを使っている場合、`hyprctl monitors` の一覧に幻の画面が見えることがある。これは、`~/.config/hypr/monitors.lua` に `hl.monitor({ output = "DP-2", disabled = true })` のようなものを書くことでオフにできる。

Intel マシンでは、通常の Thunderbolt ケーブルを使って Apple ディスプレイに接続すべきだ。Thunderbolt のない他のマシンでは、動作させるために通常 [DP + USB-A -> USB-C ケーブル](https://www.amazon.com/dp/B0BNX7MS6N) を使わなければならない。
