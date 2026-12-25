# 桌面應用程式

這些是 Omarchy 隨附的圖形應用程式，專門處理那些你比較不想在終端機裡做的事。大多數都可以從 Omarchy 選單啟動 (`Super + Space`，然後輸入名稱)，而你每天都會用到的那些，則有各自的快捷鍵。瀏覽器有[專屬章節](18-browsers.md)，[網頁應用程式](19-web-apps.md) 和[終端機應用程式](29-tuis.md) 也是如此。

## 檔案與磁碟

### Files

Files (Folio) 是圖形化檔案管理員。`Super + Shift + F` 會開啟它，`Super + Shift + Alt + F` 則會在你終端機目前所在的目錄開啟它，可以省下很多點擊。`Ctrl + L` 讓你輸入路徑，在任何檔案上按下 `Space` 就能以完整大小預覽它，不必真的開啟它。

![Files 顯示以欄位排列的 Pictures 資料夾，並預覽與顯示所選圖片的詳細資訊](images/guis-folio.webp)

插上 USB 隨身碟或 SD 卡後，它會自動掛載，所以會直接出現在側邊欄。若要做更進階的事 — 格式化磁碟機、檢查 SMART 健康狀態、建立分割區 — 請從 Omarchy 選單 (`Super + Space`) 啟動 _Disks_。SMART 是磁碟機自己的健康報告。

加密磁碟機在插入時會要求輸入它的密碼。若要讓它自行解鎖：

1. 用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 為它新增一個金鑰檔案。
2. 用 `lsblk -dno UUID /dev/sdX1` 找出加密分割區的 UUID。
3. 將金鑰檔案放在 `~/.config/omarchy/drive-keys/<UUID>`，並設為只有你能讀取 (`chmod 600`)。

如果該金鑰檔案遺失或被拒絕，系統會照常要求你輸入密碼。

連按兩下會遵循合理的預設行為：圖片、影片和音樂會在 Omaview 中開啟，PDF 會在 Document Viewer 中開啟，Markdown 會在 Omawrite 中開啟，純文字則會在你的編輯器中開啟，預設是 Plain，除非你在 _Setup > Defaults > Editor_ 底下選了其他編輯器。

#### 其他電腦、網路分享與手機

你 [Tailscale](36-networking.md#tailscale) 網路上的機器會自行出現在 Files 的側邊欄，並透過 SFTP 開啟。這是連上你自己電腦最簡單的方式。

Windows 分享或 NAS 需要先在終端機執行一個指令。Omarchy 已隨附掛載它們所需的一切，但 Files 沒有對應的按鈕：

```
gio mount smb://nas.local/photos
```

如果分享需要，它會要求輸入使用者名稱和密碼。接著分享會以資料夾形式出現在 `/run/user/$UID/gvfs/` 底下，你可以在 Files 中按下 `Ctrl + L` 並輸入該路徑來開啟它，再用 `Ctrl + P` 將它釘選，下次就能一鍵開啟。NFS 也以相同方式運作，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 會中斷它的連線。

Android 手機透過 USB 線也能用相同方式運作。當手機詢問這條線的用途時，將它設為 _File transfer_，然後執行 `gio mount -li` 查看它的位址 (它會以 `mtp://` 開頭)，用 `gio mount` 掛載該位址後，它的儲存空間就會出現在同一個資料夾中。

iPhone 不支援透過傳輸線連接。請改用 [LocalSend](#localsend)，它能與連上同一個 Wi-Fi 的任何手機搭配使用，完全不需要傳輸線。

#### 用不同的應用程式開啟檔案

若要用預設以外的應用程式開啟某個檔案，在 Files 中對它按右鍵 (或按下 `Alt + Enter`)，然後選擇用其他應用程式開啟它。

你的瀏覽器、終端機和編輯器是在 Omarchy 選單的 _Setup > Defaults_ 底下選取的，每個應用程式都會遵循該選擇。

對於任何其他類型的檔案，你要從終端機變更預設值。比方說，你想讓 PDF 改用 Chrome 開啟，而不是 Document Viewer：

1. 詢問它是什麼類型的檔案：`xdg-mime query filetype ~/Documents/report.pdf` 會回答 `application/pdf`。
2. 找出應用程式的名稱：`ls /usr/share/applications ~/.local/share/applications` 會將每個應用程式列為一個 `.desktop` 檔案，而 Chrome 的是 `google-chrome.desktop`。
3. 將兩者放在一起：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 會顯示目前的設定。

### Disktree

當磁碟塞滿，而你完全不知道是什麼在吃掉空間時，從 Omarchy 選單 (`Super + Space`) 啟動 [Disktree](https://github.com/tobi/disktree)。它會以圖形化樹狀圖顯示你的家目錄。較大的區塊佔用更多空間；用鍵盤或滑鼠走進各個目錄，標記應該刪除的內容，並在移除任何東西之前先檢視你的選取項目。執行 `disktree --disk` 可掃描整個磁碟。

## 寫作與辦公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家極其簡單的文字編輯器，專為設定檔而設計，採用 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 這類常見按鍵。它是新安裝時的預設編輯器，所以設定檔和文字檔都會用它開啟，除非你在 _Setup > Defaults > Editor_ 底下選了其他編輯器。

![Plain 編輯一個 Lua 設定檔，側邊欄中有檔案清單](images/guis-plain.webp)

你可以用 `Super + Shift + N` 啟動 Plain，或透過 Omarchy 選單 (`Super + Space`) 以 _Text Editor_ 的名稱啟動它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家極其簡單的 Markdown 寫作應用程式。沒有 vault、沒有外掛，只有你和文字。

你可以用 `Super + Shift + W` 啟動 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一款免費且高度可擴充的筆記應用程式，使用簡單的 Markdown 檔案作為儲存方式。

Obsidian 可免費使用於所有用途，包括個人、商業和非營利用途。它也提供可在 iOS 和 Android 行動應用程式上同步的[商業同步附加元件](https://obsidian.md/sync) (請參閱[定價](https://obsidian.md/pricing))。

你可以用 `Super + Shift + O` 啟動 Obsidian。若要讓它遵循你的 Omarchy 主題，請在應用程式內透過 _Appearance > Themes_ 選取 Omarchy 主題。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一套完整的辦公室軟體包，包含文書處理、試算表、簡報、繪圖應用程式，以及更多功能。它與 Microsoft Office 的檔案相容，所以這是開啟那些 Word 文件的絕佳方式。

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的簡報應用程式。你的簡報就是一個 Markdown 檔案，圖片和影片就放在它旁邊：在即時預覽下方撰寫每張投影片，將投影片拖曳排序，然後全螢幕簡報或匯出為 PDF 和 PowerPoint。它甚至會套用你的 Omarchy 主題。

![Hype 編輯一張投影片，左側是投影片縮圖，預覽下方是該投影片的 Markdown](images/guis-hype.webp)

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Hype。在裡面按下 `?` 就能查看所有快捷鍵。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家簽署 PDF 並填寫 PDF 的工具。把你儲存的簽名、文字和今天日期放在頁面上的任何位置，然後在原始檔案旁邊儲存一份已簽署的副本。操作方式請參閱[填寫 PDF](21-filling-out-pdfs.md)。

![Signed 中顯示一份已填入日期並簽名的租賃合約](images/guis-signed.webp)

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Signed，或從檔案管理員用它開啟 PDF。

## 圖片、影片與音樂

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的圖片檢視器和媒體播放器：用一個視窗就能看你的照片、影片和音樂。開啟一張照片後，方向鍵可以依序瀏覽同一資料夾中的其他照片，`N` 和 `P` 對任何內容都能這樣做，而 `Ctrl + M` 會將整個資料夾顯示為格狀檢視。它也能顯示 HEIC、AVIF 和 JPEG XL 照片，而且對於任何較長的內容，它會從你上次離開的地方繼續。

![Omaview 將一個資料夾的圖片顯示為縮圖格](images/guis-omaview.webp)

按下 `F` 可進入全螢幕，按下 `E` 可在 Omasnap 中編輯圖片或在 Omacut 中修剪影片，按下 `Ctrl + P` 可列印圖片，按下 `Delete` 可將檔案移到垃圾桶 (`Ctrl + Z` 可將它復原)。在裡面按下 `?` 就能查看所有快捷鍵。

你可以透過 Omarchy 選單 (`Super + Space`) 以 _Media Viewer_ 的名稱啟動 Omaview，或直接在檔案管理員中連按兩下圖片、影片或歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的影片修剪工具。當你只需要剪掉一段影片的開頭和結尾時，用它比開啟一套完整的影片編輯器好得多。

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的網路攝影機錄影工具。只要選好你的攝影機和麥克風，然後按下 `Space` 就能錄影，再按一次就能暫停並繼續同一個片段。它一律以你的攝影機的最高解析度錄製，並提供即時麥克風音量表，讓你在開始之前就能確認你的音量。

停止錄製後，它會立即在內建編輯器中開啟。連按兩下一個片段就能分割它，拖曳控制點可修剪每一小段，並移除你不要的部分。然後將它儲存為 MP4。你的原始錄影會保留到你丟棄它為止，所以你隨時都能回來以不同方式重新剪輯。

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Monologue。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 利用 Omarchy 的[本地模型](32-ai.md#local-models) 在你自己的機器上製作圖片、影片片段和歌曲。描述一幅畫面，看著它出現，然後說出應該改變的地方來修改它。

![Fantasi 顯示一張生成的圖片，側邊排列著先前的結果](images/guis-fantasi.webp)

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 會播放你所選曲風的無盡音樂，這些音樂由本地音樂模型在你自己的機器上製作。

![Flowtunes 播放一首 lo-fi 曲目，顯示波形和播放控制項](images/guis-flowtunes.webp)

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Flowtunes。

## 分享與傳訊

### LocalSend

[LocalSend](https://localsend.org/) 讓你將檔案傳送到同一網路上執行這款應用程式的其他裝置，就像 Apple 的 AirDrop 一樣。不過它是跨平台的，所以你可以在 Windows、macOS、Android、iOS 以及當然還有 Linux 之間互相傳送檔案。

你可以用 `Super + Ctrl + S` 開啟 Share 選單，或從 Omarchy 選單的 _Trigger > Share_ 開啟。它提供四個選項：

- **Clipboard** 會將你複製的任何內容以文字檔形式傳送。這非常適合把連結或一段文字傳到你的手機上，不必再寄電子郵件給自己。
- **File** 會開啟檔案選擇器，讓你可以一次選取多個檔案。
- **Folder** 會傳送整個目錄。
- **Receive** 會開啟 LocalSend 本身，讓其他裝置能傳送東西給你。

在終端機一樣可以做到，使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路徑的話，你會看到檔案選擇器。

你也可以直接從檔案管理員傳送：在 Files 中對任何選取項目按右鍵，然後用 LocalSend 分享它。

Omarchy 的防火牆預設為封閉狀態，僅 LocalSend 的連接埠例外，所以這在全新安裝中就能開箱即用。請參閱[安全性](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端對端加密傳訊的先驅，對於任何不想透過大型科技集團通訊的人來說，都是一個很棒的通訊選項。

你可以用 `Super + Shift + G` 啟動 Signal。它不是基本安裝的一部分，所以你第一次按下該快捷鍵時，Omarchy 會提議為你安裝它 (它也位於 Omarchy 選單的 _Install > Service_ 底下)。

## 工具程式與遊戲

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的計算機，會在浮動視窗中開啟。

你可以用 `Super + Shift + Q` 啟動 Omacalc (或是計算機鍵，如果你的鍵盤有的話)。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一款主題應用程式，可以從背景圖片中提取顏色，並將它們轉換成一套完整且協調的主題。這是[製作你自己的主題](43-making-your-own-theme.md) 最簡單的方式。

你可以透過 Omarchy 選單 (`Super + Space`) 啟動 Aether。

### Game Vibes

Game Vibes 位於 Omarchy 選單 (`Super + Space`) 中，是 Omarchy 小遊戲所在的地方。每款遊戲都是一個會遵循你的主題的單一網頁：

![Game Vibes 啟動器，已選取 Cards，右側還有更多遊戲](images/guis-game-vibes.webp)

- **Checkmate** 是一款 3D 西洋棋遊戲，可與朋友或內建對手對戰。
- **Cards** 是 Klondike 接龍。
- **Death Wish** 是一款要求像素級精準操作的平台遊戲，包含十個滿是尖刺和鋸子的房間。
- **Neon Swarm** 是一款街機射擊遊戲。

Game Vibes 會以全螢幕開啟：`Super + F` 可將它變成視窗，`Super + W` 可關閉它。

| 按鍵 | 功能 |
| --- | --- |
| 方向鍵和 `Return` | 選取一款遊戲 |
| 在遊戲的標題畫面按下 `Esc`，或在暫停時按下 `Q` | 回到清單 |
| 在清單中按下 `N` | 與你的 [agent](32-ai.md) 開始一場新遊戲 |
| 在清單中按下 `T` | 切換啟動器的主題：Cracktro、Synthwave、Arcade 或 Terminal |
| 在一款遊戲上按下 `V` | 開啟它，並在旁邊顯示 agent 聊天室，即時繼續開發它 |

你用 agent 製作的遊戲也會出現在這裡：在 agents 面板中選擇 _Make something cool > Game_ 並描述一款遊戲，或指定一款已在 Game Vibes 中的遊戲來繼續開發它。agent 會將它複製到 `~/Games/vibes`，在那裡它歸你所有，可以自由更改，並在完成後開啟它。你也可以用 `omarchy games vibes copy <game>` 自己複製一份。

別人分享的遊戲安裝方式就像主題一樣：選擇 _Install > Gaming > Game Vibes_ 並貼上它的 git 位址，或執行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可以再將一款遊戲移除，而 _Update > Game Vibes Games_ 會取得新版本。遊戲使用 Omarchy 隨附的 three.js 副本，所以沒有網路連線也能玩。
