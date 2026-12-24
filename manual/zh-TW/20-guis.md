# 桌面應用程式

這些是 Omarchy 附帶的圖形應用程式，適合用在你不想在終端機裡處理的事情上。大多數可以從 Omarchy 選單啟動 (`Super + Space`，然後輸入名稱)，而你每天都會用到的那些則有專屬的快速鍵。瀏覽器有[專屬章節](18-browsers.md)，[網頁應用程式](19-web-apps.md) 和[終端機應用程式](29-tuis.md) 也是。

## 檔案與磁碟

### Files

Files (Folio) 是圖形化檔案管理程式。`Super + Shift + F` 開啟它，`Super + Shift + Alt + F` 則會在你的終端機目前所在的目錄開啟它，可以省下很多點擊。`Ctrl + L` 讓你輸入路徑，在任何檔案上按 `Space` 就能以全尺寸預覽，不需要打開它。

![Files 以欄位方式顯示 Pictures 資料夾，並預覽所選圖片與其詳細資訊](images/guis-folio.webp)

插入 USB 隨身碟或 SD 卡後，它會自動掛載，所以會直接出現在側邊欄。若要做更進階的事 — 格式化磁碟機、檢查 SMART 健康狀態、建立分割區 — 從 Omarchy 選單 (`Super + Space`) 啟動 _Disks_。SMART 是磁碟機自己的健康報告。

加密磁碟機會在插入時要求輸入密碼。若要讓它自動解鎖：

1. 用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 為它新增金鑰檔案。
2. 用 `lsblk -dno UUID /dev/sdX1` 找出加密分割區的 UUID。
3. 將金鑰檔案放在 `~/.config/omarchy/drive-keys/<UUID>`，並設為只有你能讀取 (`chmod 600`)。

如果該金鑰檔案遺失或被拒絕，系統會照常要求你輸入密碼。

連按兩下會遵循合理的預設行為：圖片、影片和音樂會在 Omaview 中開啟，PDF 會在 Document Viewer 中開啟，Markdown 會在 Omawrite 中開啟，純文字則會在你的編輯器中開啟，除非你在 _Setup > Defaults > Editor_ 下另選其他編輯器，否則預設是 Plain。

#### 其他電腦、網路分享與手機

在你的 [Tailscale](36-networking.md#tailscale) 網路上的機器會自己出現在 Files 的側邊欄，並透過 SFTP 開啟。這是連上你自己電腦最簡單的方式。

Windows 分享或 NAS 需要先在終端機執行一個指令。Omarchy 已經附帶掛載它們所需的工具，但 Files 沒有對應的按鈕：

```
gio mount smb://nas.local/photos
```

如果分享要求，它會詢問使用者名稱和密碼。該分享隨後會以資料夾形式出現在 `/run/user/$UID/gvfs/` 下，你可以在 Files 中按 `Ctrl + L` 並輸入該路徑來開啟它，再用 `Ctrl + P` 釘選，讓下次只要點一下就能開啟。NFS 也是相同方式，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 會將它中斷連線。

Android 手機透過 USB 線也是相同方式。當手機詢問這條線的用途時，將它設為 _File transfer_，然後執行 `gio mount -li` 查看它的位址 (它以 `mtp://` 開頭)，用 `gio mount` 掛載該位址，它的儲存空間就會出現在同一個資料夾中。

iPhone 不支援透過傳輸線連接。請改用 [LocalSend](#localsend)，它適用於在相同 Wi-Fi 上的任何手機，而且完全不需要傳輸線。

#### 以其他應用程式開啟檔案

若要以預設以外的應用程式開啟某個檔案，在 Files 中對它按右鍵 (或按 `Alt + Enter`)，然後選擇以其他應用程式開啟。

你的瀏覽器、終端機和編輯器是在 Omarchy 選單的 _Setup > Defaults_ 下選取的，所有應用程式都會遵循該選擇。

對於任何其他類型的檔案，你可以從終端機變更預設值。比方說，你想讓 PDF 在 Chrome 中開啟，而不是 Document Viewer：

1. 詢問它是什麼類型的檔案：`xdg-mime query filetype ~/Documents/report.pdf` 會回答 `application/pdf`。
2. 找出應用程式的名稱：`ls /usr/share/applications ~/.local/share/applications` 會將每個應用程式列為 `.desktop` 檔案，而 Chrome 的是 `google-chrome.desktop`。
3. 將兩者組合起來：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 會顯示目前的設定。

### Disktree

當磁碟塞滿，而你完全不知道是什麼在吃空間時，從 Omarchy 選單 (`Super + Space`) 啟動 [Disktree](https://github.com/tobi/disktree)。它會顯示你家目錄的圖形化樹狀圖。越大的區塊佔用的空間越多；用鍵盤或滑鼠走進目錄，標記應該刪除的內容，並在移除任何東西前先檢視你的選擇。執行 `disktree --disk` 可以掃描整個磁碟。

## 寫作與辦公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家極簡的文字編輯器，專為設定檔而設計，具有 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 等一般快速鍵。它是新安裝時的預設編輯器，所以除非你在 _Setup > Defaults > Editor_ 下另選其他編輯器，否則設定檔和文字檔都會用它開啟。

![Plain 正在編輯 Lua 設定檔，側邊欄有檔案清單](images/guis-plain.webp)

你可以用 `Super + Shift + N` 啟動 Plain，或透過 Omarchy 選單 (`Super + Space`) 以 _Text Editor_ 啟動它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家極簡的 Markdown 寫作應用程式。沒有資料庫，沒有外掛，只有你和文字。

你可以用 `Super + Shift + W` 啟動 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一款免費且高度可擴充的筆記應用程式，使用簡單的 Markdown 檔案儲存。

Obsidian 免費供所有用途使用，包括個人、商業和非營利用途。它也提供[與行動應用程式同步的商業附加功能](https://obsidian.md/sync)，適用於 iOS 和 Android (請參閱[定價](https://obsidian.md/pricing))。

你可以用 `Super + Shift + O` 啟動 Obsidian。若要讓它遵循你的 Omarchy 主題，在應用程式中透過 _Appearance > Themes_ 選取 Omarchy 主題。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一套完整的辦公套裝軟體，包含文書處理器、試算表、簡報、繪圖應用程式等。它與 Microsoft Office 的檔案相容，所以這是開啟那些 Word 文件的好方法。

你可透過 Omarchy 選單 (`Super + Space`) 啟動 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的簡報應用程式。你的簡報是一份單一的 Markdown 檔案，圖片和影片就放在旁邊：在即時預覽下方撰寫每一張投影片，將投影片拖曳排序，然後全螢幕簡報，或匯出為 PDF 和 PowerPoint。它甚至會套用你的 Omarchy 主題。

![Hype 正在編輯投影片，左側有投影片縮圖，預覽下方有該投影片的 Markdown](images/guis-hype.webp)

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Hype。在其中按 `?` 可以查看所有快速鍵。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家簽署 PDF 並填寫 PDF 的方式。將你儲存的簽名、文字和今天的日期放在頁面上的任何位置，然後在原始檔案旁儲存一份已簽署的副本。做法請參閱[填寫 PDF](21-filling-out-pdfs.md)。

![Signed 中有一份已填入日期和簽名的租賃合約](images/guis-signed.webp)

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Signed，或從檔案管理程式以它開啟 PDF。

## 圖片、影片與音樂

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的圖片檢視器和媒體播放器：一個視窗就能處理你的照片、影片和音樂。開啟一張照片後，方向鍵會依序瀏覽該資料夾中的其餘照片，`N` 和 `P` 對任何內容都有相同作用，而 `Ctrl + M` 會將整個資料夾以格狀顯示。它也支援 HEIC、AVIF 和 JPEG XL 照片，並且會在任何長內容中從你上次離開的地方繼續。

![Omaview 將一個圖片資料夾以縮圖格狀顯示](images/guis-omaview.webp)

按 `F` 進入全螢幕，按 `E` 在 Omasnap 中編輯圖片，或在 Omacut 中修剪影片，按 `Ctrl + P` 列印圖片，按 `Delete` 將檔案移到 Trash (`Ctrl + Z` 可將它還原)。在其中按 `?` 可以查看所有快速鍵。

你可透過 Omarchy 選單 (`Super + Space`) 以 _Media Viewer_ 啟動 Omaview，或直接在檔案管理程式中連按兩下圖片、影片或歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的影片修剪工具。當你只需要剪掉片段的開頭和結尾時，它比啟動一套完整的影片編輯器要好得多。

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的網路攝影機錄影工具。選擇一次你的攝影機和麥克風，然後按 `Space` 開始錄影，再按一次即可暫停並繼續同一段錄影。它一律以攝影機的最高解析度錄影，並有即時麥克風音量表，讓你在開始前檢查音量。

停止錄影後，它會立即在內建編輯器中開啟。連按兩下片段即可將它分割，拖曳控制點修剪每個片段，並移除你不需要的部分。然後將它儲存為 MP4。你的原始錄影會保留到你捨棄它為止，所以你隨時可以回來以不同方式剪輯。

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Monologue。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 使用 Omarchy 的[本機模型](32-ai.md#local-models) 在你自己的機器上製作圖片、影片片段和歌曲。描述一張圖片，看著它出現，然後說出應該改變什麼來修改它。

![Fantasi 顯示一張生成的圖片，側邊有先前的結果](images/guis-fantasi.webp)

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 會播放你所選曲風的無盡音樂，由本機音樂模型在你自己的機器上製作。

![Flowtunes 正在播放一首 lo-fi 曲目，帶有波形和播放控制](images/guis-flowtunes.webp)

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Flowtunes。

## 分享與傳訊

### LocalSend

[LocalSend](https://localsend.org/) 讓你將檔案傳送到在相同網路上執行該應用程式的其他裝置，就像 Apple 的 AirDrop 一樣。不過它是跨平台的，所以你可以與 Windows、macOS、Android、iOS，以及當然還有 Linux 之間互相傳送檔案。

你可以用 `Super + Ctrl + S` 開啟 Share 選單，或在 Omarchy 選單的 _Trigger > Share_ 下開啟。它提供四個選項：

- **Clipboard** 會將你複製的任何內容以文字檔傳送。非常適合將連結或片段傳到手機上，不需要寄電子郵件給自己。
- **File** 會開啟檔案選擇器，讓你一次選取多個檔案。
- **Folder** 會傳送整個目錄。
- **Receive** 會開啟 LocalSend 本身，讓其他裝置可以傳送東西給你。

從終端機也可以做同樣的事，使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路徑就會開啟選擇器。

你也可以直接從檔案管理程式傳送：在 Files 中對任何選取項目按右鍵，並以 LocalSend 分享它。

Omarchy 的防火牆預設處於封閉狀態，僅 LocalSend 的連接埠例外，所以在全新安裝上開箱即用。請參閱[安全性](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端對端加密傳訊的先驅，對於任何不想透過大型科技集團的人來說，都是一個很好的通訊選擇。

你可以用 `Super + Shift + G` 啟動 Signal。它不是基礎安裝的一部分，所以你第一次按下該快速鍵時，Omarchy 會主動為你安裝它 (它也在 Omarchy 選單的 _Install > Service_ 下)。

## 工具程式與遊戲

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的計算機，會在浮動視窗中開啟。

你可以用 `Super + Shift + Q` 啟動 Omacalc (或者計算機鍵，如果你的鍵盤有這個鍵)。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一款主題應用程式，可以從背景圖片中擷取顏色，並將它們轉換成完整且一致的主題。這是[製作你自己的主題](43-making-your-own-theme.md)最簡單的方式。

你可透過 Omarchy 選單 (`Super + Space`) 啟動 Aether。

### Game Vibes

Omarchy 選單 (`Super + Space`) 中的 Game Vibes 是 Omarchy 小遊戲所在的地方。每款遊戲都是一個單一網頁，會遵循你的主題：

![Game Vibes 啟動器，已選取 Cards，右側有更多遊戲](images/guis-game-vibes.webp)

- **Checkmate** 是一款 3D 西洋棋遊戲，可與朋友或內建對手對戰。
- **Cards** 是 Klondike 接龍。
- **Death Wish** 是一款像素精準的平台遊戲，有十個充滿尖刺和鋸子的房間。
- **Neon Swarm** 是一款街機射擊遊戲。

Game Vibes 會以全螢幕開啟：`Super + F` 將它變成視窗，`Super + W` 將它關閉。

| 按鍵 | 功能 |
| --- | --- |
| 方向鍵和 `Return` | 選擇一款遊戲 |
| 在遊戲的標題畫面按 `Esc`，或在暫停時按 `Q` | 回到清單 |
| 在清單中按 `N` | 與你的 [agent](32-ai.md) 開始一場新遊戲 |
| 在一款遊戲上按 `V` | 開啟它，並在旁邊顯示 agent 聊天，繼續即時處理它 |

你用 agent 製作的遊戲也會出現在這裡：在 agents 面板中選擇 _Make something cool > Game_ 並描述一款遊戲，或指定一款已經在 Game Vibes 中的遊戲來繼續處理它。agent 會將它複製到 `~/Games/vibes`，在那裡它歸你所有，可以任意變更，並在完成時開啟它。你可以用 `omarchy games vibes copy <game>` 自己製作該副本。

別人分享的遊戲安裝方式就像主題一樣：選擇 _Install > Gaming > Game Vibes_ 並貼上它的 git 位址，或執行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可以再次移除一款遊戲，而 _Update > Game Vibes Games_ 會取得新版本。遊戲使用 Omarchy 附帶的 three.js 副本，所以沒有連線也能玩。
