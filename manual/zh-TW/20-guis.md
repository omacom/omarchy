# 桌面應用程式

這些是 Omarchy 隨附的圖形應用程式，適合用在你不想用終端機處理的事情上。大多數都可以從 Omarchy 選單啟動（`Super + Space`，然後輸入名稱），而你每天都會用到的那些則有自己的快捷鍵。瀏覽器有[專屬章節](18-browsers.md)，[網頁應用程式](19-web-apps.md) 和[終端機應用程式](29-tuis.md) 也是。

## 檔案與磁碟

### Files

Files (Folio) 是圖形化檔案管理器。`Super + Shift + F` 會開啟它，而 `Super + Shift + Alt + F` 會在終端機目前所在的目錄開啟它，這可以省下很多點擊。`Ctrl + L` 讓你輸入路徑，在任何檔案上按 `Space` 就能以完整大小預覽，而不用開啟它。

![Files 以欄位模式顯示 Pictures 資料夾，並預覽所選圖片與其詳細資訊](images/guis-folio.webp)

插入 USB 隨身碟或 SD 卡後，它會自動掛載，所以會直接出現在側邊欄中。對於更進階的操作——格式化磁碟機、檢查 SMART 健康狀態、建立分割區——請從 Omarchy 選單啟動 _Disks_（`Super + Space`）。SMART 是磁碟機自身的健康報告。

加密磁碟機在插入時會要求輸入密碼。若要讓它自動解鎖：

1. 使用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 為它新增金鑰檔案。
2. 使用 `lsblk -dno UUID /dev/sdX1` 找出加密分割區的 UUID。
3. 將金鑰檔案放在 `~/.config/omarchy/drive-keys/<UUID>`，並設為只有你能讀取（`chmod 600`）。

如果該金鑰檔案遺失或被拒絕，系統會照常要求你輸入密碼。

連按兩下會遵循合理的預設行為：圖片、影片和音樂會在 Omaview 中開啟，PDF 會在 Document Viewer 中開啟，Markdown 會在 Omawrite 中開啟，純文字則會在你的編輯器中開啟，預設是 Plain，除非你在 _Setup > Defaults > Editor_ 下選了其他編輯器。

#### 其他電腦、網路分享與手機

你 [Tailscale](36-networking.md#tailscale) 網路上的機器會自行出現在 Files 的側邊欄中，並透過 SFTP 開啟。這是存取你自己電腦最簡單的方法。

Windows 分享或 NAS 需要先在終端機執行一個指令。Omarchy 隨附了掛載它們所需的工具，但 Files 沒有對應的按鈕：

```
gio mount smb://nas.local/photos
```

如果分享需要，它會要求輸入使用者名稱和密碼。該分享接著會以資料夾形式出現在 `/run/user/$UID/gvfs/` 下，你可以在 Files 中按 `Ctrl + L` 並輸入該路徑來開啟它，再用 `Ctrl + P` 將它釘選，這樣下次只要點一下就能開啟。NFS 的運作方式相同，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 會中斷它的連線。

Android 手機透過 USB 線也能以相同方式運作。當手機詢問這條線的用途時，將它設為 _File transfer_，然後執行 `gio mount -li` 查看它的位址（以 `mtp://` 開頭），用 `gio mount` 掛載該位址，它的儲存空間就會出現在同一個資料夾中。

iPhone 不支援透過傳輸線連接。請改用 [LocalSend](#localsend)，它適用於連上相同 Wi-Fi 的任何手機，完全不需要傳輸線。

#### 用不同的應用程式開啟檔案

若要用預設以外的應用程式開啟某個檔案，在 Files 中以右鍵點擊它（或按 `Alt + Enter`），然後選擇用其他應用程式開啟它。

你的瀏覽器、終端機和編輯器是在 Omarchy 選單的 _Setup > Defaults_ 下選取的，每個應用程式都會遵循該選擇。

對於任何其他類型的檔案，你要從終端機變更預設值。假設你想讓 PDF 在 Chrome 中開啟，而不是 Document Viewer：

1. 詢問它是什麼類型的檔案：`xdg-mime query filetype ~/Documents/report.pdf` 會回答 `application/pdf`。
2. 找出應用程式的名稱：`ls /usr/share/applications ~/.local/share/applications` 會將每個應用程式列為 `.desktop` 檔案，Chrome 的是 `google-chrome.desktop`。
3. 將兩者組合起來：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 會顯示目前的設定。

### Disktree

當磁碟機塞滿，而你完全不知道是什麼在吃掉空間時，從 Omarchy 選單啟動 [Disktree](https://github.com/tobi/disktree)（`Super + Space`）。它會顯示你家目錄的圖形化樹狀圖。越大的區塊佔用越多空間；用鍵盤或滑鼠走進目錄，標記應該刪除的內容，在移除任何東西之前先檢查你的選擇。執行 `disktree --disk` 可掃描整個磁碟。

## 寫作與辦公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家極其簡單的文字編輯器，專為設定檔而設計，配備 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 等一般按鍵。它是新安裝時的預設編輯器，所以除非你在 _Setup > Defaults > Editor_ 下選了其他編輯器，否則設定檔和文字檔案都會用它開啟。

![Plain 正在編輯 Lua 設定檔，側邊欄中顯示檔案列表](images/guis-plain.webp)

你可以用 `Super + Shift + N` 啟動 Plain，或透過 Omarchy 選單（`Super + Space`）以 _Text Editor_ 啟動它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家極其簡單的 Markdown 寫作應用程式。沒有保險庫，沒有外掛，只有你和文字。

你可以用 `Super + Shift + W` 啟動 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一款免費且高度可擴充的筆記應用程式，使用簡單的 Markdown 檔案儲存。

Obsidian 適用於所有用途都是免費的，包括個人、商業和非營利用途。它也提供一款[與行動應用程式同步的商業附加功能](https://obsidian.md/sync)，支援 iOS 和 Android（參見[定價](https://obsidian.md/pricing)）。

你可以用 `Super + Shift + O` 啟動 Obsidian。若要讓它遵循你的 Omarchy 主題，請在應用程式內的 _Appearance > Themes_ 選擇 Omarchy 主題。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一套完整的辦公套件，包括文書處理、試算表、簡報、繪圖應用程式等等。它與 Microsoft Office 的檔案相容，所以這是開啟那些 Word 文件的好方法。

你可以透過 Omarchy 選單（`Super + Space`）啟動 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的簡報應用程式。你的簡報是一份單一的 Markdown 檔案，圖片和影片就放在旁邊：在即時預覽下方撰寫每張投影片，將投影片拖曳排序，然後全螢幕簡報或匯出為 PDF 和 PowerPoint。它甚至會套用你的 Omarchy 主題。

![Hype 正在編輯投影片，左側是投影片縮圖，預覽下方是該投影片的 Markdown](images/guis-hype.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Hype。在裡面按 `?` 可查看所有快捷鍵。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家簽署 PDF 並填寫 PDF 的工具。將你儲存的簽名、文字和今天的日期放在頁面上的任何位置，然後將簽署後的副本儲存到原始檔案旁邊。參見[填寫 PDF](21-filling-out-pdfs.md) 了解如何操作。

![Signed，其中一份租賃協議已填入日期並簽名](images/guis-signed.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Signed，或從檔案管理器用它開啟 PDF。

## 圖片、影片與音樂

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的圖片檢視器和媒體播放器：一個視窗就能處理你的照片、影片和音樂。開啟一張照片後，方向鍵可逐步瀏覽同一資料夾中的其他照片，`N` 和 `P` 對任何內容都能這樣做，`Ctrl + M` 則會將整個資料夾顯示為網格。它也能顯示 HEIC、AVIF 和 JPEG XL 照片，並在任何較長的內容中從你上次停下的地方繼續。

![Omaview 以縮圖網格顯示一個圖片資料夾](images/guis-omaview.webp)

按 `F` 進入全螢幕，按 `E` 在 Omasnap 中編輯圖片或在 Omacut 中修剪影片，按 `Ctrl + P` 列印圖片，按 `Delete` 將檔案移到垃圾桶（`Ctrl + Z` 可將它還原）。在裡面按 `?` 可查看所有快捷鍵。

你可以透過 Omarchy 選單（`Super + Space`）以 _Media Viewer_ 啟動 Omaview，或直接在檔案管理器中連按兩下圖片、影片或歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的影片修剪工具。當你只需要剪掉一段影片的開頭和結尾時，它比啟動完整的影片編輯器好用多了。

你可以透過 Omarchy 選單（`Super + Space`）啟動 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的網路攝影機錄影工具。只需選擇一次你的攝影機和麥克風，然後按 `Space` 開始錄影，再按一次即可暫停並繼續同一段錄影。它一律以攝影機的最高解析度錄影，並配有即時麥克風音量表，讓你在開始之前就能檢查音量。

停止錄影後，它會立即在內建編輯器中開啟。連按兩下片段可將它分割，拖曳控制柄可修剪每個片段，並移除你不需要的部分。然後將它儲存為 MP4。你的原始錄影會保留，直到你捨棄它為止，所以你隨時可以回來用不同的方式剪輯。

你可以透過 Omarchy 選單（`Super + Space`）啟動 Monologue。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 會利用 Omarchy 的[本機模型](32-ai.md#local-models) 在你自己的機器上製作圖片、影片片段和歌曲。描述一幅畫面，看著它出現，然後說出應該改變什麼來修改它。

![Fantasi 顯示一張生成的圖片，側邊是先前的結果](images/guis-fantasi.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 會播放你所選曲風的無盡音樂，由本機音樂模型在你自己的機器上製作。

![Flowtunes 正在播放 lo-fi 曲調，顯示波形和播放控制](images/guis-flowtunes.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Flowtunes。

## 分享與通訊

### LocalSend

[LocalSend](https://localsend.org/) 讓你將檔案傳送到同一網路上執行該應用程式的其他裝置，就像 Apple 的 AirDrop 一樣。不過它是跨平台的，所以你可以與 Windows、macOS、Android、iOS，以及當然還有 Linux 之間互相傳送檔案。

你可以用 `Super + Ctrl + S` 開啟 Share 選單，或在 Omarchy 選單的 _Trigger > Share_ 下開啟。它提供你四個選項：

- **Clipboard** 會將你複製的任何內容以文字檔案傳送。很適合將連結或程式碼片段傳到手機上，不用寄電子郵件給自己。
- **File** 會開啟檔案選擇器，讓你一次選取多個檔案。
- **Folder** 會傳送整個目錄。
- **Receive** 會開啟 LocalSend 本身，讓其他裝置能傳送東西給你。

在終端機中也能做同樣的事，使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路徑就會開啟選擇器。

你也可以直接從檔案管理器傳送：在 Files 中以右鍵點擊任何選取項目，並用 LocalSend 分享它。

Omarchy 的防火牆預設是關閉的，僅 LocalSend 的連接埠除外，所以全新安裝後這項功能開箱即用。參見[安全性](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端對端加密通訊的先驅，對於任何不想透過大型科技集團通訊的人來說，都是很好的通訊選擇。

你可以用 `Super + Shift + G` 啟動 Signal。它不包含在基本安裝中，所以你第一次按下該快捷鍵時，Omarchy 會提議為你安裝它（它也位於 Omarchy 選單的 _Install > Service_ 下）。

## 工具程式與遊戲

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的計算機，會在浮動視窗中開啟。

你可以用 `Super + Shift + Q` 啟動 Omacalc（如果你的鍵盤有計算機鍵，也可以用那個鍵）。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一款主題應用程式，可以從背景圖片中擷取顏色，並將它們轉換成完整且一致的主題。這是[製作你自己的主題](43-making-your-own-theme.md) 最簡單的方法。

你可以透過 Omarchy 選單（`Super + Space`）啟動 Aether。

### Game Vibes

Game Vibes 位於 Omarchy 選單（`Super + Space`）中，是 Omarchy 小遊戲所在的地方。每個遊戲都是一個遵循你主題的單一網頁：

![Game Vibes 啟動器，已選取 Cards，右側還有更多遊戲](images/guis-game-vibes.webp)

- **Checkmate** 是一款 3D 西洋棋遊戲，可與朋友對戰或與內建對手對戰。
- **Cards** 是 Klondike 接龍。
- **Death Wish** 是一款像素級精準的平台遊戲，有十個充滿尖刺和鋸子的房間。
- **Neon Swarm** 是一款街機射擊遊戲。

Game Vibes 會以全螢幕開啟：`Super + F` 可將它變成視窗，`Super + W` 則會關閉它。

| 按鍵 | 功能 |
| --- | --- |
| 方向鍵和 `Return` | 選擇遊戲 |
| 從遊戲的標題畫面按 `Esc`，或在暫停時按 `Q` | 返回列表 |
| 在列表中按 `N` | 用你的 [agent](32-ai.md) 開始新遊戲 |
| 在列表中按 `T` | 切換啟動器的主題：Cracktro、Synthwave、Arcade 或 Terminal |
| 在某個遊戲上按 `V` | 開啟它，並在旁邊顯示 agent 聊天，持續即時處理它 |

你用 agent 製作的遊戲也會出現在這裡：在 agents 面板中選擇 _Vibe Studios > Game_ 並描述一個遊戲，或指定 Game Vibes 中已有的遊戲來繼續處理它。agent 會將它複製到 `~/Games/vibes`，在那裡你可以自由變更它，完成後就會開啟它。你可以用 `omarchy games vibes copy <game>` 自己複製一份。

別人分享的遊戲安裝方式與主題相同：選擇 _Install > Gaming > Game Vibes_ 並貼上它的 git 位址，或執行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可將遊戲移除，_Update > Game Vibes Games_ 會取得新版本。遊戲使用 Omarchy 隨附的 three.js 副本，所以沒有網路連線也能玩。
