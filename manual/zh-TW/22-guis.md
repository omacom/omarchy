# GUIs

## Files

Files (Folio) 是圖形化檔案管理器。按 `Super + Shift + F` 開啟它，按 `Super + Shift + Alt + F` 則會在你終端機目前所在目錄開啟它，能省下不少點擊功夫。`Ctrl + L` 讓你輸入路徑，在任何檔案上按 `Space` 就能以原尺寸預覽，不需要真正開啟。

插上 USB 隨身碟或 SD 卡就會自動掛載，直接出現在側邊欄。若要做更進階的事——格式化磁碟、檢查 SMART 健康狀態、建立分割區——從應用程式啟動器（`Super + Space`）啟動 _Disks_。

加密磁碟插入時會要求輸入密碼。若要讓它自動解鎖，用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 將金鑰檔案加入其中，並把該金鑰檔案放在 `~/.config/omarchy/drive-keys/<UUID>`，以 `lsblk -dno UUID /dev/sdX1` 為加密分割區印出的 UUID 命名，且只能由你讀取（`chmod 600`）。如果該金鑰檔案遺失或遭拒，系統就會照常要求你輸入密碼。

雙擊的預設行為合乎常理：圖片、影片和音樂會在 Omaview 開啟，PDF 會在 Document Viewer 開啟，Markdown 會在 Omawrite 開啟，純文字則會在你的編輯器開啟，除非你在 _Setup > Defaults > Editor_ 另選其他編輯器，否則就是 Plain。

## Disktree

當磁碟塞滿，而你完全不知道是什麼在吃空間時，從應用程式啟動器（`Super + Space`）啟動 [Disktree](https://github.com/tobi/disktree)。它會顯示你家目錄的圖形化樹狀區塊圖。區塊越大，佔用空間越多；用鍵盤或滑鼠進入目錄，標記要刪除的內容，並在移除任何東西之前先檢查你的選擇。執行 `disktree --disk` 即可掃描整個磁碟。

## Obsidian

[Obsidian](https://obsidian.md/) 是一款免費且高度可擴充的筆記應用程式，使用簡單的 Markdown 檔案儲存資料。

Obsidian 免費適用於所有用途，包括個人、商業和非營利用途。

Obsidian 也提供 [用於同步的商業附加服務](https://obsidian.md/sync)，可與 iOS 和 Android 上的行動應用程式搭配使用。(https://obsidian.md/pricing)。

你可以用 `Super + Shift + O` 啟動 Obsidian。若要使用主題同步，你必須在設定中選擇 `Omarchy` 主題。

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家簡單到不行的 Markdown 寫作應用程式。沒有資料庫，沒有外掛，只有你和文字。

你可以用 `Super + Shift + W` 啟動 Omawrite。

## Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家簡單到不行的文字編輯器，專為設定檔而設，具備 `Ctrl + S`、`Ctrl + Z` 和 `Ctrl + F` 這類一般按鍵。它是新安裝時的預設編輯器，所以除非你在 _Setup > Defaults > Editor_ 另選其他編輯器，否則設定檔和文字檔都會用它開啟。

你可以用 `Super + Shift + N` 啟動 Plain，或透過應用程式啟動器（`Super + Space`）以 _Text Editor_ 啟動它。

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) 利用 Omarchy 的[本機模型](17-ai.md#local-models) 在你自己的機器上製作圖片、影片片段和歌曲。描述一幅畫面並看著它出現，再說出該改變什麼來修改它。

你可以透過應用程式啟動器（`Super + Space`）啟動 Fantasi。

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 會以你選擇的類型播放源源不絕的音樂，由本機音樂模型在你自己的機器上生成。

你可以透過應用程式啟動器（`Super + Space`）啟動 Flowtunes。

## Pinta

[Pinta](https://www.pinta-project.com/) 是一款基本的圖片編輯工具，非常適合裁剪、調整大小和其他基本操作。只是別指望它能替代 Photoshop。但它仍然有魔術棒和圖層！

你可以透過應用程式啟動器（`Super + Space`）啟動 Pinta。

## Aether

[Aether](https://github.com/bjarneo/aether) 是一款主題應用程式，可以從背景圖片提取顏色，並將其轉換成完整且一致的主題。這是[製作你自己的主題](43-making-your-own-theme.md)最簡單的方法。

你可以透過應用程式啟動器（`Super + Space`）啟動 Aether。

## LocalSend

[LocalSend](https://localsend.org/) 讓你將檔案傳送到同一網路上執行該應用程式的其他裝置，就像 Apple 的 AirDrop。只是它跨平台，所以你可以與 Windows、macOS、Android、iOS，以及當然還有 Linux 之間互相傳送檔案。

你可以在 `Super + Ctrl + S` 開啟 Share 選單，或在 Omarchy 選單下的 _Trigger > Share_ 開啟。它提供四個選項：

- **Clipboard** 會將你複製的任何內容以文字檔傳送。很適合把連結或程式碼片段傳到手機上，不需要寄電子郵件給自己。
- **File** 會開啟檔案選擇器，讓你一次選取多個檔案。
- **Folder** 會傳送整個目錄。
- **Receive** 會開啟 LocalSend 本體，讓其他裝置能向你傳送內容。

同樣的事也能從終端機完成，使用 `omarchy share clipboard`、`omarchy share file [path]` 和 `omarchy share folder [path]`。省略路徑，你就會得到選擇器。

你也可以直接從檔案管理器傳送：在 Files 中對任何選取項目按右鍵，並用 LocalSend 分享它。

Omarchy 的防火牆預設關閉，除了 LocalSend 的連接埠以外，所以這在全新安裝時開箱即用。請參見 [security](48-security.md)。

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一套完整的辦公室套裝軟體，包含文字處理、試算表、簡報、繪圖應用程式等等。它相容於 Microsoft Office 的檔案，所以這是開啟那些 Word 文件的好方法。

你可以透過應用程式啟動器（`Super + Space`）啟動 LibreOffice。

## Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家簡單到不行的簡報應用程式。你的簡報是一個單獨的 Markdown 檔案，圖片和影片放在旁邊：在即時預覽下方撰寫每張投影片，將投影片拖曳排序，然後全螢幕播放或匯出為 PDF 和 PowerPoint。它甚至會採用你的 Omarchy 主題。

你可以透過應用程式啟動器（`Super + Space`）啟動 Hype。在裡面按 `?` 就能看到所有快捷鍵。

## Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家簡單到不行簽署 PDF 並填寫 PDF 的方式。把你儲存的簽名、文字和今天日期放在頁面上的任何位置，然後在原始檔案旁邊儲存一份已簽署副本。關於做法，請參見 [Filling out PDFs](27-filling-out-pdfs.md)。

你可以透過應用程式啟動器（`Super + Space`）啟動 Signed，或從檔案管理器用它開啟 PDF。

## Game Vibes

Game Vibes 位於應用程式啟動器（`Super + Space`）中，是 Omarchy 小遊戲所在之處：Checkmate，一款可與朋友或內建對手對戰的 3D 西洋棋遊戲；Cards，Klondike 接龍；Death Wish，一款像素精準、擁有十個滿是尖刺和鋸子房間的平臺遊戲；以及 Neon Swarm，一款街機射擊遊戲。每款都是一個遵循你主題的單一網頁。用方向鍵和 `Enter` 挑選一款，從遊戲的標題畫面按 `Esc`，或在暫停時按 `Q`，即可回到列表。它會全螢幕開啟：`Super + F` 將其變成視窗，`Super + W` 將其關閉。在列表中按 `N` 可與你的 agent 開始新遊戲，或在遊戲上按 `V` 即可開啟它並在旁邊顯示 agent 聊天，繼續即時進行遊戲開發。

你與 agent 一起製作的遊戲也會出現在這裡：在 agents 面板中選擇 _Make something cool → Game_ 並描述一款遊戲，或說出一款已在 Game Vibes 中的遊戲名稱以繼續開發它。agent 會將它複製到 `~/Games/vibes`，在那裡它歸你所有，可任意修改，並在完成後開啟它。你可以用 `omarchy games vibes copy <game>` 自己複製這份副本。別人分享的遊戲安裝方式與主題相同：選擇 _Install > Gaming > Game Vibes_ 並貼上其 git 地址，或執行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可再次移除一款遊戲，而 _Update > Game Vibes Games_ 會抓取新版本。遊戲使用 Omarchy 隨附的 three.js 副本，所以不需要連線就能玩。

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家簡單到不行的計算機，會在浮動視窗中開啟。

你可以用 `Super + Shift + Q` 啟動 Omacalc（如果你的鍵盤有計算機鍵，也可以用那個鍵）。

## Signal

[Signal](https://signal.org/) 是端到端加密通訊的先驅，對於任何不想透過大型科技集團的人來說，都是很好的通訊選擇。

你可以用 `Super + Shift + G` 啟動 Signal。它不包含在基本安裝中，所以第一次按下該快捷鍵時，Omarchy 會主動為你安裝它（它也位於 Omarchy 選單的 _Install > Service_ 下）。

## Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家簡單到不行的圖片檢視器和媒體播放器：用一個視窗查看你的照片、影片和音樂。開啟一張照片後，方向鍵會依序瀏覽同一資料夾中的其餘照片，`N` 和 `P` 對任何內容都能這樣做，`Ctrl + M` 會以網格方式顯示整個資料夾。它也能顯示 HEIC、AVIF 和 JPEG XL 照片，並從你上次在任何長內容中離開的位置繼續播放。

按 `F` 進入全螢幕，按 `E` 在 Omasnap 中編輯圖片或在 Omacut 中修剪影片，按 `Ctrl + P` 列印圖片，按 `Delete` 將檔案移至垃圾桶（`Ctrl + Z` 可將它還原）。在裡面按 `?` 就能看到所有快捷鍵。

你可以透過應用程式啟動器（`Super + Space`）以 _Media Viewer_ 啟動 Omaview，或直接在檔案管理器中雙擊圖片、影片或歌曲。

## Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家簡單到不行的影片修剪器。當你只需要剪掉片段的開頭和結尾時，它比啟動完整的影片編輯器好用得多。

你可以透過應用程式啟動器（`Super + Space`）啟動 Omacut。

## Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家簡單到不行的網路攝影機錄影程式。只需選擇一次攝影機和麥克風，然後按 `Space` 開始錄影，再按一次即可暫停並恢復同一次錄影。它一律以攝影機的最高解析度錄製，並配備即時的麥克風電平表，讓你在開始之前就能確認你的音量。

停止錄影後，它會立即在內建編輯器中開啟。雙擊片段以分割它，拖曳控制柄來修剪每個部分，並移除你不需要的部分。然後將它儲存為 MP4。你的原始錄影會保留到你丟棄它為止，所以你隨時可以回來以不同方式剪輯。

你可以透過應用程式啟動器（`Super + Space`）啟動 Monologue。
