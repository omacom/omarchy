# Web アプリ

Web アプリとは、独自のフレームレスウィンドウで開くウェブサイトであり、Omarchy メニューとアプリグリッドに独自の項目を持ち、必要なら独自のホットキーも持てる。その見た目はアプリそのものだが、その裏ではブラウザが動いている。Omarchy には一式が同梱されており、任意のサイトを追加することもできる。

## 独自の Web アプリを追加する

Web アプリの追加は、Omarchy メニュー（`Super + Space`）の _Install > Web App_ から行う。アプリ名とアプリの URL、それにサイト自体からアイコンを取得できない場合はアイコンの URL を聞かれる。多くの人気 Web アプリ向けの優れた PNG アイコンは [Dashboard Icons](https://dashboardicons.com) で入手できる。

追加した Web アプリには Omarchy メニュー（`Super + Space`）からアクセスできるようになる。ホットキーを割り当てたり、既存のものを変更したりするには、_Setup > Keyboard > Keybindings_ へ進む。

Web アプリを削除したい場合は、Omarchy メニューの _Remove > Web App_ へ進むだけだ。

知っておくべきことが 2 つある。

- Web アプリを使う前に、通常のブラウザですべてのアカウントにログインしておくのが最善だ。フレームレスウィンドウは 1Password との相性が良くないため、あらかじめログインしておいた方が楽になる。
- Web アプリの中では、`Alt + Shift + L` を使って現在の URL をクリップボードにコピーできる。

## 最初からインストールされている Web アプリ

| Web アプリ | ホットキー | どんなものか |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E`（新しいメールは `Super + Shift + Alt + E`） | Gmail、Outlook、Apple Mail にうんざりした人にとって優れた代替となるメールサービス。Omarchy が生まれた [37signals](https://37signals.com/) 製 |
| HEY Calendar | `Super + Shift + C` | HEY に付属するカレンダー |
| [Basecamp](https://basecamp.com/) | Omarchy メニュー | 小規模チームがより速く動けるよう助けてくれるプロジェクト管理サービス。Trello、Slack、Asana、Notion、その他もろもろの寄せ集めではなく、すべてが 1 か所に収まっている。これも 37signals 製 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 世界で最も人気のある AI チャットボット |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI のチャットボット |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 世界で最も人気のあるメッセージングサービスの 1 つ。Omarchy の WhatsApp Slim 拡張機能とともに開き、テーマに従うようになり、ウィンドウが狭いときはチャットリストを折りたたむ |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy メニュー | |
| X | `Super + Shift + X`（新しい投稿は `Super + Shift + Alt + X`） | ニュースが速報される場所 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 世界で最も人気のある動画プラットフォーム |
| [Netflix](https://www.netflix.com/) | Omarchy メニュー | 新規インストールに含まれる |
| [Zoom](https://zoom.us/) | Omarchy メニュー | 米国で使われている最も人気のあるビデオチャットシステム。Omarchy は Zoom の Web クライアントをラップしており、Zoom の会議リンクはそのままこのアプリで開く。有料アカウントがなくても 40 分の会議を開ける |
| [Discord](https://discord.com/) | Omarchy メニュー | ほとんどのゲーミングコミュニティとオープンソースコミュニティが集まる場所。[Omarchy 自身のコミュニティ](https://discord.gg/tXFUdasqhY) も含む |

[Spotify](22-commercial-apps-services.md#spotify) も Web アプリであり、`Super + Shift + M` で開く。中国版では、中国本土で動作しないサービスを現地のサービスに置き換えている。[アプリの起動](10-hotkeys.md#launching-apps) を参照のこと。

## Microsoft アプリ

_Install > Service > Microsoft_ を選択すると、Outlook、Word、Excel、PowerPoint、Teams、OneDrive が Web アプリとして追加される。各アプリには独自のランチャーがあり、商用 Microsoft 365 の URL と既存のブラウザプロファイルを使って直接開く。これらは Omarchy の他の Web アプリと同じフレームレスウィンドウで開く。別の Teams for Linux クライアントをインストールするものではない。

バンドルの削除は _Remove > Service > Microsoft_ から行い、個別のアプリの削除は _Remove > Web App_ から行う。_Install > Web App_ から、欲しいアプリだけをインストールすることもできる。

### その他の Microsoft クラウドと仕事用プロファイル

政府向けクラウドやソブリンクラウド向けには、`~/.local/share/applications/` 配下の該当するランチャー、たとえば `Microsoft Teams.desktop` の `Exec=` 行にある URL を、組織から提供された URL を使って編集する。その行にリテラルの `%` を書く場合は `%%` と書くこと。変更は次回起動時に適用される。バンドルのインストーラーを再度実行すると、そのランチャーはデフォルトの URL に置き換わる。

仕事用のサインインを分けておくには、各ランチャーの `Exec=` 行にブラウザのデータディレクトリを追記する。

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

例示のディレクトリを、任意の絶対パスに置き換え、6 つのランチャーすべてで同じパスを使えば、仕事用のサインインをそれらの間で共有できる。Web アプリは Omarchy で選択された対応ブラウザを使い、デフォルトのブラウザが対応していない場合は Chrome、次に Chromium へとフォールバックする。
