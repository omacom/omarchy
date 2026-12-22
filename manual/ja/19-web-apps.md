# Webアプリ

Webアプリとは、独自のフレームレスウィンドウで開くWebサイトで、Omarchyメニューとアプリグリッドに独自のエントリがあり、必要なら独自のホットキーも割り当てられます。見た目や使い勝手はアプリそのものですが、下で動いているのはブラウザです。Omarchyにはあらかじめ一式が入っていて、任意のサイトを追加できます。

## 独自のWebアプリを追加する

Webアプリは、Omarchyメニュー（`Super + Space`）の_Install > Web App_から追加します。アプリ名、アプリのURL、そしてサイト自体からアイコンを取得できない場合はアイコンのURLを聞かれます。人気のWebアプリ向けの優れたPNGアイコンは、[Dashboard Icons](https://dashboardicons.com)でたくさん手に入ります。

追加したWebアプリには、Omarchyメニュー（`Super + Space`）からアクセスできます。ホットキーを割り当てたり、既存のものを変更したりするには、_Setup > Keyboard > Keybindings_へ進んでください。

Webアプリを削除したい場合は、Omarchyメニューの_Remove > Web App_へ進むだけです。

知っておくべきことが2つあります：

- Webアプリを使う前に、通常のブラウザですべてのアカウントにログインしておくのが一番です。フレームレスウィンドウは1Passwordとうまく連携しないので、あらかじめログインしておくほうが楽です。
- Webアプリを使っているときは、`Alt + Shift + L`で現在のURLをクリップボードにコピーできます。

## 最初から入っているWebアプリ

| Webアプリ | ホットキー | 内容 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E`（新しいメールは`Super + Shift + Alt + E`） | Gmail、Outlook、Apple Mailにうんざりした人にとって、優れた代替手段になるメールサービス。Omarchy発祥の地である[37signals](https://37signals.com/)製 |
| HEY Calendar | `Super + Shift + C` | HEYに付属するカレンダー |
| [Basecamp](https://basecamp.com/) | Omarchyメニュー | 小さなチームがより速く前進できるよう支援するプロジェクト管理サービス。Trello、Slack、Asana、Notionなどが雑然と混ざる代わりに、すべてが1か所にまとまります。これも37signals製 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 世界で最も人気のあるAIチャットボット |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAIのチャットボット |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 世界で最も人気のあるメッセージングサービスの1つ。OmarchyのWhatsApp Slim拡張機能付きで開き、あなたのテーマに沿った見た目になり、ウィンドウが狭いときはチャットリストが折りたたまれます |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchyメニュー | |
| X | `Super + Shift + X`（新しい投稿は`Super + Shift + Alt + X`） | ニュース速報が流れるところ |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 世界で最も人気のある動画プラットフォーム |
| [Netflix](https://www.netflix.com/) | Omarchyメニュー | 新規インストールに含まれる |
| [Zoom](https://zoom.us/) | Omarchyメニュー | 米国で最も使われているビデオチャットシステム。OmarchyはZoomのWebクライアントをラップしており、Zoom会議リンクがそのまま開きます。有料アカウントがなくても40分間の会議が可能 |
| [Discord](https://discord.com/) | Omarchyメニュー | ゲームやオープンソースのコミュニティのほとんどが集まるところ。[Omarchy自身](https://discord.gg/tXFUdasqhY)のコミュニティも含む |

[Spotify](22-commercial-apps-services.md#spotify)もWebアプリで、`Super + Shift + M`で開きます。中国版では、中国本土で使えないサービスが現地のサービスに置き換えられています。[アプリの起動](10-hotkeys.md#launching-apps)を参照してください。

## Microsoftアプリ

_Install > Service > Microsoft_を選択すると、Outlook、Word、Excel、PowerPoint、Teams、OneDriveがWebアプリとして追加されます。各アプリには独自のランチャーがあり、商用Microsoft 365のURLと既存のブラウザプロファイルを使って直接開きます。Omarchyの他のWebアプリと同じフレームレスウィンドウで開きます。別途Teams for Linuxクライアントがインストールされることはありません。

バンドルは_Remove > Services > Microsoft_で削除でき、個別のアプリは_Remove > Web App_で削除できます。欲しいアプリだけを_Install > Web App_からインストールすることもできます。

### その他のMicrosoftクラウドと仕事用プロファイル

政府機関向けクラウドやソブリンクラウド向けには、`~/.local/share/applications/`配下の該当するランチャー（`Microsoft Teams.desktop`など）で、`Exec=`行のURLを、組織から提供されたURLに編集してください。その行にリテラルの`%`を書く場合は、`%%`として記述します。変更は次回起動時に適用されます。バンドルインストーラーを再実行すると、そのランチャーはデフォルトのURLに置き換えられます。

仕事用サインインを分けておくには、各ランチャーの`Exec=`行にブラウザデータディレクトリを追加します：

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

例のディレクトリを、任意の絶対パスに置き換え、6つのランチャーすべてで同じパスを使って仕事用サインインを共有します。WebアプリはOmarchyで選択された対応ブラウザを使い、デフォルトブラウザが対応していない場合はChrome、それからChromiumへとフォールバックします。
