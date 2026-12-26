# ブラウザ

Omarchy には、デフォルトのブラウザとして [Google Chrome](https://www.google.com/chrome/) が付属しています。`Super + Shift + Return`（または `Super + Shift + B`）で起動し、`Super + Shift + Alt + B` でプライベートウィンドウが開きます。システムの他の部分に合わせてテーマが適用され、すべての [ウェブアプリ](19-web-apps.md) はこの中で動作します。

![Google Chrome in the Omarchy theme showing omarchy.org](images/browsers-chrome.webp)

Chrome はブラウザウィンドウを直接開きます。ウェルカム画面やサインインを求める画面はなく、使用統計やクラッシュレポートが Google に送信されることもなく、広告プライバシーに関するプロンプトもオフになっています。同期したくなったら、プロフィールボタンからいつでも Google アカウントにサインインできます。

Chrome が好みでなくても、それを使い続ける必要はありません。Omarchy メニューの _Install > Browser_ では、[Chromium](https://www.chromium.org/)（Chrome の元になったプレーンなオープンソースビルド）、Edge、Brave、Brave Origin、Firefox、[Zen](https://zen-browser.app/)、[Ladybird](https://ladybird.org/) が見つかります（Edge は x86 マシンでのみ利用できます）。1つ選べば、Omarchy がインストールし、適切なデフォルト設定を行い、現在のテーマを適用します。

## デフォルトに設定する

ブラウザをインストールしても、それがデフォルトになるわけではありません。切り替えるには、_Setup > Defaults > Browser_ に移動して1つ選びます。現在のデフォルトにはチェックマークが付き、まだインストールしていないブラウザを選ぶと、まずそれがインストールされます。

ターミナルからは次のようにします。

```bash
omarchy default browser firefox
```

引数なしで実行すると、現在のデフォルトが表示されます。これによりシステム全体のデフォルトが設定されるため、Omarchy のホットキーだけが従うわけではありません。チャットアプリからターミナルコマンドまで、リンクを開くものはすべて、選んだブラウザで開きます。

## Copy URL と Download Video

Chromium 系ブラウザ（Chromium 自体、Chrome、Edge、Brave、Brave Origin）には、Omarchy の拡張機能が3つ付属しています。2つはブラウザの外に手を伸ばしてシステムの他の部分と連携し、1つは WhatsApp をすっきりさせます。

**Copy URL** は `Alt + Shift + L` で現在のタブのアドレスをクリップボードにコピーします。アドレスバーをクリックしてコピーするより速く、ブラウザではなくシステムのクリップボードを経由するため、Omarchy の通知で確認でき、URL はすぐに [クリップボード履歴](11-unified-clipboard-history.md) や他のすべてのアプリで利用できます。クリック派のためにツールバーボタンもあります。

**Download Video** は `Alt + Shift + D` で、閲覧中のページで再生されている動画を取得します。URL を [yt-dlp](https://github.com/yt-dlp/yt-dlp) に渡すため、YouTube 以外のずっと多くのサイトで動作し、ダウンロードは `~/Videos` に保存されます。ダウンロードに続いてファイル名とサイズを示す通知が表示され、最後にそれをクリックすると動画が再生されます。ダウンロードが失敗した場合は、その理由を表示し、再試行を提案します。ファイルを別の場所に保存したい場合は `OMARCHY_YTDLP_DIR` を設定してください。環境変数をどこに記述するかについては [FAQ](51-faq.md) を参照してください。

どちらの拡張機能も、ブラウザと一緒にインストールされる小さなヘルパーを介して Omarchy と通信します。これがあるからこそ、ウェブページの動画がホームディレクトリに保存され、URL がクリップボード履歴に入るのです。通常の拡張機能だけではできません。

**WhatsApp Slim** は WhatsApp Web をシステムテーマに従わせ、ウィンドウが狭いときにチャットリストを折りたたみます。

これらは Chromium 系のみです。Firefox と Zen には付きません。

## Firefox と Zen

Firefox と Zen は別の系統なので、扱いも異なります。Omarchy は適切なデフォルト設定を行い、ネイティブ Wayland モードに切り替えます（Wayland は Omarchy が動作するディスプレイシステムです）。これはフラクショナルスケーリングやスムーズなトラックパッドスクロールのために必要です。

上記の Chromium 拡張機能は付かず、Omarchy によるテーマ適用もないため、その部分の体験は自分で設定してください。

## Ladybird

Ladybird はゼロから書かれたブラウザで、Chromium や Firefox のものではなく独自のエンジンを備えています。まだアルファ版なので、まだ動作しないサイトがあることを想定してください。Omarchy はそのままインストールします。拡張機能も、テーマも、ポリシーもありません。プライベートウィンドウもないため、`Super + Shift + Alt + B` を押すと一時プロファイルで開き、閉じると削除されます。[ウェブアプリ](19-web-apps.md) は引き続き Chrome または Chromium で動作します。

## ブラウザを削除する

Chrome を含め、これらのブラウザはどれも _Remove > Browser_ で再び削除できます。その場合、リンクは Chrome または Chromium のうち、もう一方がまだインストールされていればそちらで開きます。
