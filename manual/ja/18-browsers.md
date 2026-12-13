# ブラウザ

Omarchy には、既定のブラウザとして [Google Chrome](https://www.google.com/chrome/) が標準で入っています。`Super + Shift + Return`（または `Super + Shift + B`）で開き、`Super + Shift + Alt + B` でプライベートウィンドウを開きます。システムの他の部分に合うテーマが適用され、すべての [Web アプリ](19-web-apps.md) はこの中で動作します。

![Omarchy のテーマで omarchy.org を表示している Google Chrome](images/browsers-chrome.webp)

Chrome はブラウザウィンドウでそのまま開きます。ウェルカム画面もサインインの案内もなく、使用統計やクラッシュレポートが Google に送信されることもなく、広告プライバシーの案内もオフになっています。同期を使いたくなったら、プロフィールボタンからいつでも Google アカウントにサインインできます。

Chrome が好みでなくても、それに縛られることはありません。Omarchy メニューの _Install > Browser_ には、[Chromium](https://www.chromium.org/)（Chrome の元になった、素のオープンソースビルド）、Edge、Brave、Brave Origin、Firefox、[Zen](https://zen-browser.app/)、[Ladybird](https://ladybird.org/) があります（Edge は x86 マシンのみ）。どれかを選べば、Omarchy がインストールし、まともな既定値でセットアップし、現在のテーマを適用します。

## どれかを既定にする

ブラウザをインストールしても、それが既定になるわけではありません。切り替えるには、_Setup > Defaults > Browser_ へ進んで1つ選んでください。現在の既定にはチェックが付いています。まだインストールしていないブラウザを選ぶと、先にインストールされます。

ターミナルからは次のとおりです。

```bash
omarchy default browser firefox
```

引数なしで実行すると、現在の既定を教えてくれます。これはシステム全体の既定を設定するので、従うのは Omarchy のホットキーだけではありません。チャットアプリからターミナルコマンドまで、リンクを開くものはすべて、選んだブラウザを使います。

## Copy URL と Download Video

Chromium 系のブラウザ（Chromium 自体、Chrome、Edge、Brave、Brave Origin）には、Omarchy の拡張機能が3つ付属しています。2つはブラウザの外へ手を伸ばしてシステムの他の部分と連携し、1つは WhatsApp をすっきりさせます。

**Copy URL** は、現在のタブのアドレスを `Alt + Shift + L` でクリップボードに入れます。アドレスバーをクリックしてコピーするより速く、ブラウザのクリップボードではなくシステムのクリップボードを通すので、Omarchy の通知で確認でき、URL はすぐに[クリップボード履歴](11-unified-clipboard-history.md)や他のすべてのアプリで使えます。クリックするほうが好みなら、ツールバーボタンもあります。

**Download Video** は、見ているページで再生中のビデオを `Alt + Shift + D` で取得します。URL を [yt-dlp](https://github.com/yt-dlp/yt-dlp) に渡すので、YouTube よりはるかに多くのサイトで使え、ダウンロードしたファイルは `~/Videos` に入ります。進捗は音量や明るさに使うのと同じオンスクリーンディスプレイに表示され、通知を積み重ねるのではなく、その場で更新されます。ファイルを別の場所に入れたい場合は、`OMARCHY_YTDLP_DIR` を設定してください。環境変数をどこに書くかは [FAQ](51-faq.md) を参照してください。

どちらの拡張機能も、ブラウザと一緒に自動でインストールされる小さなヘルパーを通して Omarchy と通信します。これがあるからこそ、Web ページのビデオがホームディレクトリに入り、URL がクリップボード履歴に入るのです。通常の拡張機能だけではできないことです。

**WhatsApp Slim** は、WhatsApp Web をシステムテーマに従わせ、ウィンドウが狭いときにはチャットリストを折りたたみます。

これらは Chromium 系専用です。Firefox と Zen には付きません。

## Firefox と Zen

Firefox と Zen は別の系統なので、扱いも異なります。Omarchy はまともな既定値でセットアップし、ネイティブの Wayland モードに切り替えます（Wayland は Omarchy が動作するディスプレイシステムです）。これは、分数スケーリングや滑らかなトラックパッドスクロールのために必要です。

上記の Chromium 拡張機能は付かず、Omarchy によるテーマ適用もありません。そのあたりは自分でセットアップしてください。

## Ladybird

Ladybird は、Chromium や Firefox のエンジンではなく独自のエンジンを持ち、一から書かれたブラウザです。まだアルファ版なので、動作しないサイトがあると思ってください。Omarchy はそのままの状態でインストールします。拡張機能なし、テーマなし、ポリシーなしです。プライベートウィンドウもありません。そのため、`Super + Shift + Alt + B` で開くと一時プロファイルで起動し、閉じるとそのプロファイルは削除されます。[Web アプリ](19-web-apps.md) は引き続き Chrome または Chromium で動作します。

## ブラウザを削除する

これらのブラウザは、Chrome を含め、どれも _Remove > Browser_ から削除できます。その後、リンクは、Chrome か Chromium のうちまだインストールされているほうで開きます。
