# 網頁應用程式

網頁應用程式就是放在獨立無邊框視窗中的網站，在 Omarchy 選單和應用程式格狀清單中都有自己的條目，如果你想的話，還可以有自己的快捷鍵。它用起來像應用程式，但底層就是你的瀏覽器。Omarchy 隨附了一組網頁應用程式，你也可以新增任何網站。

## 新增你自己的網頁應用程式

使用 Omarchy 選單（`Super + Space`）中的 _安裝 > 網頁應用程式_ 來新增網頁應用程式。它會向你詢問應用程式名稱、應用程式 URL，以及圖示 URL（如果它無法直接從網站取得圖示的話）。你可以在 [Dashboard Icons](https://dashboardicons.com) 找到許多熱門網頁應用程式的優質 PNG 圖示。

之後你就可以透過 Omarchy 選單（`Super + Space`）存取它。若要為它指定快捷鍵，或變更現有其中一個網頁應用程式的快捷鍵，請前往 _設定 > 鍵盤 > 按鍵綁定_。

若你想移除網頁應用程式，只要前往 Omarchy 選單中的 _移除 > 網頁應用程式_ 即可。

有兩件事要知道：

- 最好先用一般瀏覽器登入你所有的帳號，再使用網頁應用程式。無邊框視窗和 1Password 搭配得不太好，所以先登入好會輕鬆得多。
- 當你在網頁應用程式中時，你可以使用 `Alt + Shift + L` 將目前的 URL 複製到剪貼簿。

## 預先安裝的網頁應用程式

| 網頁應用程式 | 快捷鍵 | 簡介 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E`（`Super + Shift + Alt + E` 可撰寫新郵件） | 一項電子郵件服務，對於厭倦 Gmail、Outlook 或 Apple Mail 的人來說，是很好的替代選擇。它由 [37signals](https://37signals.com/) 打造，Omarchy 也發源於此 |
| HEY Calendar | `Super + Shift + C` | 隨附於 HEY 的行事曆 |
| [Basecamp](https://basecamp.com/) | Omarchy 選單 | 一項專案管理服務，協助小型團隊更快推進工作，所有東西都集中在一個地方，不必再拼湊 Trello、Slack、Asana、Notion 或其他什麼工具。同樣由 37signals 打造 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 全球最熱門的 AI 聊天機器人 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI 的聊天機器人 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 全球最熱門的通訊服務之一。它會以 Omarchy 的 WhatsApp Slim 擴充功能開啟，讓它跟隨你的主題，並在視窗較窄時收合聊天清單 |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X`（`Super + Shift + Alt + X` 可發表新貼文） | 新聞第一時間傳開的地方 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 全球最熱門的影片平台 |
| [Netflix](https://www.netflix.com/) | Omarchy 選單 | 新安裝時隨附 |
| [Zoom](https://zoom.us/) | Omarchy 選單 | 美國最常用的視訊聊天系統。Omarchy 包裝了 Zoom 的網頁客戶端，Zoom 會議連結會直接在其中開啟。沒有付費帳號也能舉行 40 分鐘的會議 |
| [Discord](https://discord.com/) | Omarchy 選單 | 大多數遊戲和開放原始碼社群聚集的地方，包括 [Omarchy 自己的社群](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) 也是一個網頁應用程式，快捷鍵為 `Super + Shift + M`。中國版將在中國大陸無法使用的服務換成當地服務；請參閱 [啟動應用程式](10-hotkeys.md#launching-apps)。

## Google 應用程式

新安裝會在 Omarchy 選單中隨附一個 _Google Services_ 啟動器。開啟它之後，它會被下面的網頁應用程式取代。

選擇 _安裝 > 服務 > Google_，即可將 Gmail、Calendar、Contacts、Docs、Drive、Meet、Messages、Photos、Sheets 和 Slides 新增為網頁應用程式。使用 _移除 > 服務 > Google_ 可移除整組套件，或使用 _移除 > 網頁應用程式_ 移除個別應用程式。_移除 > 預先安裝項目_ 會保留這組套件。

其中兩個有快捷鍵，無論你是否已安裝這組套件，都能用快捷鍵開啟網站：Messages 使用 `Super + Shift + Ctrl + G`，Photos 使用 `Super + Shift + P`。

## Microsoft 應用程式

選擇 _安裝 > 服務 > Microsoft_，即可將 Outlook、Word、Excel、PowerPoint、Teams 和 OneDrive 新增為網頁應用程式。每個應用程式都有自己的啟動器並會直接開啟，使用商用 Microsoft 365 URL 和你現有的瀏覽器設定檔。它們會在與 Omarchy 其他網頁應用程式相同的無邊框視窗中開啟；它們不會安裝獨立的 Teams for Linux 客戶端。

使用 _移除 > 服務 > Microsoft_ 可移除整組套件，或使用 _移除 > 網頁應用程式_ 移除個別應用程式。你也可以透過 _安裝 > 網頁應用程式_ 只安裝你想要的應用程式。

### 其他 Microsoft 雲端與工作設定檔

若使用政府或主權雲端，請編輯 `~/.local/share/applications/` 下相關啟動器中 `Exec=` 行的 URL，例如 `Microsoft Teams.desktop`，並使用你的組織提供的 URL。該行中任何字面上的 `%` 都要寫成 `%%`。變更會在下次啟動時生效。再次執行套件安裝程式，會將其啟動器換回預設 URL。

若要將工作登入分開保存，請在每個啟動器的 `Exec=` 行後面加上瀏覽器資料目錄：

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

將範例目錄換成你選擇的絕對路徑，並讓六個啟動器都使用相同路徑，以便在它們之間共用工作登入。這些網頁應用程式會使用 Omarchy 所選的受支援瀏覽器；當預設瀏覽器不受支援時，會依序改用 Chrome，再改用 Chromium。
