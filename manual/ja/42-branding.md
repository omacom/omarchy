# ブランディング

スクリーンセーバーとAbout画面はどちらも、テキスト文字で描かれたOmarchyロゴを表示します。これを会社のロゴ、自分のアート、あるいは短い言葉に置き換えることができます。どちらもOmarchyメニュー（`Super + Space`）の_Appearance > Branding_で変更します。

### スクリーンセーバー

スクリーンセーバーのロゴは_Appearance > Branding > Screensaver_で変更します。これはASCIIロゴなのでテキストを直接編集できますが、pngやsvg画像を渡すこともでき、OmarchyがそれをASCIIに変換します。かなりかっこいいです。

![テキスト文字でOmarchyロゴをアニメーション表示するスクリーンセーバー](images/branding-screensaver.webp)

そのメニューには3つの項目があります：

- **Edit Text**は`~/.config/omarchy/branding/screensaver.txt`をエディタで開きます。好きなものを入力または貼り付けてください：ASCIIアート、自分の名前、下品な言葉でも構いません。保存して終了すると、すぐにスクリーンセーバーが起動して確認できます。
- **Set From Image**はpngまたはsvg用のファイルピッカーを開き、ASCIIに変換して結果を表示します。写真よりも、シルエットがはっきりしたロゴの方がはるかにうまくいきます。
- **Restore Default**はOmarchyロゴに戻します。

### About画面

Omarchyメニューから開く_About_画面についても、_Appearance > Branding > About_に同じ3つのオプションがあり、まったく同じように動作します。ファイルは`~/.config/omarchy/branding/about.txt`で、変更のたびにAboutウィンドウがポップアップします。About用のアートは、ディスプレイ全体を埋めるのではなくウィンドウに収まる必要があるため、スクリーンセーバー用よりも小さいサイズに変換されます。

ウィンドウが開いている間、数秒ごとに明るい白い光の帯がアートを横切って流れます。自分のアートも、すべての文字が1列幅であれば同様になります。_Set From Image_で生成されたものはすべてそうなります。絵文字や全角文字で作られたアートは静止したままですし、自分用のfastfetch設定を保持している場合も画面は静止します。これは意図した仕様で、バグではありません。

![ハードウェアとソフトウェアの詳細の横にOmarchyロゴを表示したAbout画面](images/branding-about.webp)

### 自分で画像を変換する

_Set From Image_の2つのオプションはどちらも単に`omarchy transcode ascii`を呼び出しているだけなので、変換を自分で制御したい場合は直接実行できます：

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

これはターミナルの列数と行数で指定する`--width`と`--height`、`braille`（デフォルトで、はるかに細かい）か`block`のいずれかの`--mode`、どのピクセルをロゴの一部とみなすかを決めるパーセンテージの`--threshold`、そしてロゴが暗い背景に明るい色の場合のための`--invert`を受け取ります。変換結果が塊のようになってしまったら、通常はthresholdを調整するのが効きます。

### ロゴの代わりに言葉を使う

`omarchy ascii`は、Omarchyのワードマーク自体が描かれているFIGletフォントであるDelta Corps Priest 1でテキストを描くので、スクリーンセーバーに絵ではなく何か言葉を表示させることができます：

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

テキストを引数として受け取り、引数が与えられない場合はパイプから読み取ります。このフォントにあるのは英字とスペースだけで、数字や句読点はないため、それ以外は除外され、コマンドはどの文字を落としたかを知らせます。
