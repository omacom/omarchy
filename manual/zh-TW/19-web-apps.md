# 網頁應用程式

網頁應用程式就是在自己專屬的無邊框視窗中開啟的網站，在 Omarchy 選單和應用程式格狀檢視裡都有自己的項目，如果你想要，也可以有自己的快捷鍵。用起來感覺像個應用程式，但底層其實是你的瀏覽器。Omarchy 內建了一組這樣的應用程式，你也可以加入任何網站。

## 加入你自己的

使用 Omarchy 選單（`Super + Space`）中的 _安裝 > Web App_ 來加入網頁應用程式。它會要求你輸入應用程式名稱、應用程式 URL，以及圖示 URL（如果它無法從網站本身取得圖示的話）。你可以在 [Dashboard Icons](https://dashboardicons.com) 上找到許多熱門網頁應用程式的優質 PNG 圖示。

之後就可以透過 Omarchy 選單（`Super + Space`）存取它。若要為它指定快捷鍵，或變更現有的其中一個快捷鍵，請前往 _設定 > 鍵盤 > 按鍵綁定_。

如果你想移除某個網頁應用程式，只要前往 Omarchy 選單中的 _移除 > Web App_ 即可。

有兩件事要知道：

- 最好先用一般瀏覽器登入你所有的帳號，再使用網頁應用程式。無邊框視窗和 1Password 配合得不太好，所以先登入好會輕鬆很多。
- 當你在網頁應用程式中時，可以使用 `Alt + Shift + L` 將目前的 URL 複製到剪貼簿。

## 預先安裝的網頁應用程式

| 網頁應用程式 | 快捷鍵 | 簡介 |
| --- | --- | --- |
| [HEY](https://www.hey.com/) 電子郵件 | `Super + Shift + E`（`Super + Shift + Alt + E` 撰寫新郵件） | 一項電子郵件服務，對於厭倦了 Gmail、Outlook 或 Apple Mail 的人來說，是個很棒的替代選擇。它由 [37signals](https://37signals.com/) 打造，Omarchy 也源自於此 |
| HEY Calendar | `Super + Shift + C` | 隨 HEY 附帶的行事曆 |
| [Basecamp](https://basecamp.com/) | Omarchy 選單 | 一項專案管理服務，能幫助小團隊更快推進工作，把所有東西集中在一處，而不是 Trello、Slack、Asana、Notion 或什麼都混在一起的大雜燴。同樣由 37signals 打造 |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | 全球最受歡迎的 AI 聊天機器人 |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI 的聊天機器人 |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | 全球最受歡迎的訊息服務之一。它會以 Omarchy 的 WhatsApp Slim 擴充功能開啟，讓它跟隨你的主題，並在視窗變窄時收合聊天清單 |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy 選單 | |
| X | `Super + Shift + X`（`Super + Shift + Alt + X` 發布新貼文） | 新聞第一時間出現的地方 |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | 全球最受歡迎的影片平台 |
| [Netflix](https://www.netflix.com/) | Omarchy 選單 | 新安裝時會包含 |
| [Zoom](https://zoom.us/) | Omarchy 選單 | 在美國最受歡迎的視訊聊天系統。Omarchy 包裝了 Zoom 的網頁客戶端，Zoom 會議連結會直接在其中開啟。沒有付費帳號也可以進行 40 分鐘的會議 |
| [Discord](https://discord.com/) | Omarchy 選單 | 大多數遊戲和開源社群聚集的地方，包括 [Omarchy 自己的社群](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) 也是個網頁應用程式，快捷鍵是 `Super + Shift + M`。中國版會把在中國大陸無法使用的服務換成本地服務；請參閱[啟動應用程式](10-hotkeys.md#launching-apps)。

## Microsoft 應用程式

選擇 _安裝 > 服務 > Microsoft_，將 Outlook、Word、Excel、PowerPoint、Teams 和 OneDrive 以網頁應用程式的形式加入。每個應用程式都有自己的啟動器並直接開啟，使用商用 Microsoft 365 URL 和你現有的瀏覽器設定檔。它們會像 Omarchy 的其他網頁應用程式一樣，在相同的無邊框視窗中開啟；它們不會安裝獨立的 Teams for Linux 客戶端。

使用 _移除 > 服務 > Microsoft_ 移除整組套件，或使用 _移除 > Web App_ 移除個別應用程式。你也可以透過 _安裝 > Web App_ 只安裝你想要的應用程式。

### 其他 Microsoft 雲端與工作設定檔

若是政府或主權雲端，請使用你的組織提供的 URL，編輯 `~/.local/share/applications/` 下相關啟動器中 `Exec=` 那一行的 URL，例如 `Microsoft Teams.desktop`。該行中的任何字面 `%` 都要寫成 `%%`。變更會在下次啟動時生效。再次執行套件安裝程式，會把它的啟動器換回預設 URL。

若要讓工作登入保持獨立，請在每個啟動器的 `Exec=` 行後面附加一個瀏覽器資料目錄：

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

將範例目錄換成你自選的絕對路徑，並在全部六個啟動器中使用相同的路徑，讓它們共用工作登入。這些網頁應用程式會使用 Omarchy 所選的受支援瀏覽器；當預設瀏覽器不受支援時，會依序退回到 Chrome，再退回到 Chromium。
