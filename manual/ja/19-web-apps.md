# ウェブアプリ

ウェブアプリは、独自のフレームレスウィンドウで開くウェブサイトで、Omarchy メニューとアプリグリッドに独自のエントリがあり、必要なら独自のホットキーも持てる。見た目はアプリだが、裏側はブラウザだ。Omarchy には一式が最初から入っており、任意のサイトを追加できる。

## 自分で追加する

Omarchy メニュー（`Super + Space`）の _Install > Web App_ を使ってウェブアプリを追加する。アプリ名、アプリ URL、そしてサイト自体からアイコンを取得できない場合はアイコン URL の入力を求められる。人気のある多くのウェブアプリ向けの優れた PNG アイコンは [Dashboard Icons](https://dashboardicons.com) で入手できる。

その後は Omarchy メニュー（`Super + Space`）からアクセスできるようになる。ホットキーを割り当てたり、既存のホットキーを変更したりするには、_Setup > Keyboard > Keybindings_ へ移動する。

ウェブアプリを削除したい場合は、Omarchy メニューの _Remove > Web App_ へ移動するだけだ。

知っておくべきことが 2 つある:

- ウェブアプリを使う前に、通常のブラウザですべてのアカウントにログインしておくのがよい。フレームレスウィンドウは 1Password との相性がよくないため、あらかじめログインしておく方が楽だ。
- ウェブアプリ使用中は、`Alt + Shift + L` で現在の URL をクリップボードにコピーできる。

## 最初から入っているウェブアプリ

| ウェブアプリ | ホットキー | どんなものか |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E`（新しいメールは `Super + Shift + Alt + E`） | Gmail、Outlook、Apple Mail にうんざりした人にとって優れた代替となるメールサービス。Omarchy が生まれた [37signals](https://37signals.com/) 製 |
| HEY Calendar | `Super + Shift + C` | HEY に付属するカレンダー |
| [Basecamp](https://basecamp.com/) | Omarchy メニュー | 小さなチームの動きを速くするプロジェクト管理サービス。Trello、Slack、Asana、Notion などの寄せ集めではなく、すべてが 1 か所に収まる。こちらも 37signals 製 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 世界で最も人気のある AI チャットボット |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI のチャットボット |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 世界で最も人気のあるメッセージングサービスのひとつ。Omarchy の WhatsApp Slim 拡張機能付きで開き、テーマに合わせ、ウィンドウ幅が狭いときはチャットリストを折りたたむ |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X`（新しい投稿は `Super + Shift + Alt + X`） | ニュースが速報される場所 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 世界で最も人気のある動画プラットフォーム |
| [Netflix](https://www.netflix.com/) | Omarchy メニュー | 新規インストールに含まれる |
| [Zoom](https://zoom.us/) | Omarchy メニュー | アメリカで最も人気のあるビデオチャットシステム。Omarchy は Zoom のウェブクライアントをラップしており、Zoom の会議リンクは直接これで開く。有料アカウントがなくても 40 分の会議ができる |
| [Discord](https://discord.com/) | Omarchy メニュー | ほとんどのゲームやオープンソースのコミュニティが集まる場所で、[Omarchy 自身](https://discord.gg/tXFUdasqhY) も含む |

[Spotify](22-commercial-apps-services.md#spotify) もウェブアプリで、`Super + Shift + M` で開く。中国版では、中国本土で使えないサービスを現地のサービスに置き換えている。詳しくは[アプリの起動](10-hotkeys.md#launching-apps)を参照。

## Google アプリ

新規インストールでは、Omarchy メニューに _Google Services_ ランチャーが入っている。それを開くと、下記のウェブアプリに置き換わる。

_Install > Service > Google_ を選択すると、Gmail、Calendar、Contacts、Docs、Drive、Meet、Messages、Photos、Sheets、Slides をウェブアプリとして追加できる。バンドルは _Remove > Service > Google_ で削除でき、個別のアプリは _Remove > Web App_ で削除できる。_Remove > Preinstalls_ を使ってもバンドルはそのまま残る。

うち 2 つにはホットキーがあり、バンドルをインストールしているかどうかに関わらずサイトを開く。Messages は `Super + Shift + Ctrl + G`、Photos は `Super + Shift + P` だ。

## Microsoft アプリ

_Install > Service > Microsoft_ を選択すると、Outlook、Word、Excel、PowerPoint、Teams、OneDrive をウェブアプリとして追加できる。各アプリには独自のランチャーがあり、商用 Microsoft 365 URL と既存のブラウザプロファイルを使って直接開く。他の Omarchy ウェブアプリと同じフレームレスウィンドウで開く。別の Teams for Linux クライアントはインストールしない。

バンドルは _Remove > Service > Microsoft_ で削除でき、個別のアプリは _Remove > Web App_ で削除できる。_Install > Web App_ から、欲しいアプリだけをインストールすることもできる。

### その他の Microsoft クラウドと仕事用プロファイル

政府機関向けクラウドやソブリンクラウド向けには、所属組織から指定された URL を使って、`~/.local/share/applications/` 配下の該当するランチャー（`Microsoft Teams.desktop` など）の `Exec=` 行の URL を編集する。その行にリテラルの `%` が含まれる場合は `%%` と書く。変更は次回起動時に適用される。バンドルインストーラーを再び実行すると、そのランチャーはデフォルト URL に置き換わる。

仕事用のサインインを分けておくには、各ランチャーの `Exec=` 行にブラウザのデータディレクトリを追加する:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

例のディレクトリを任意の絶対パスに置き換え、6 つのランチャーすべてで同じパスを使えば、仕事用のサインインを共有できる。ウェブアプリは Omarchy で選択された対応ブラウザを使い、デフォルトブラウザが対応していない場合は Chrome、次に Chromium にフォールバックする。
