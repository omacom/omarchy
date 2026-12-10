# 桌面應用程式

這些是 Omarchy 附帶的圖形應用程式，用來處理你比較不想在終端機裡做的事。大多數可以從 Omarchy 選單啟動（`Super + Space`，然後輸入名稱），而你每天都會用到的那幾個，還有專屬的快速鍵。瀏覽器有[專屬章節](18-browsers.md)，[web apps](19-web-apps.md) 和[終端機應用程式](29-tuis.md) 也一樣。

## 檔案與磁碟

### Files

Files (Folio) 是圖形化檔案管理員。按 `Super + Shift + F` 就能開啟，按 `Super + Shift + Alt + F` 則會在你終端機目前所在目錄開啟它，可以省下很多點擊。`Ctrl + L` 讓你輸入路徑，在任何檔案上按 `Space` 就能以全尺寸預覽，不必真的開啟它。

![Files 以欄式檢視顯示圖片資料夾，並同時顯示所選圖片的預覽與詳細資訊](images/guis-folio.webp)

插上 USB 隨身碟或 SD 卡後，它會自動掛載，所以會直接出現在側邊欄。碰到更進階的事——格式化磁碟機、檢查 SMART 健康狀態、建立分割區——就從 Omarchy 選單（`Super + Space`）啟動 _Disks_。SMART 是磁碟機自己的健康報告。

加密磁碟機在插入時會要求輸入密碼。若要讓某個磁碟機自己解鎖：

1. 用 `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` 把金鑰檔加入其中。
2. 用 `lsblk -dno UUID /dev/sdX1` 找出加密分割區的 UUID。
3. 把金鑰檔放在 `~/.config/omarchy/drive-keys/<UUID>`，並設成只有你能讀取（`chmod 600`）。

如果該金鑰檔不存在或遭到拒絕，系統就會照常要求你輸入密碼。

連按兩下會遵循合理的預設值：圖片、影片與音樂會在 Omaview 中開啟，PDF 會在 Document Viewer 中開啟，Markdown 會在 Omawrite 中開啟，純文字則會在你的編輯器中開啟，除非你在 _Setup > Defaults > Editor_ 底下另選一個，否則就是 Plain。

#### 其他電腦、網路分享與手機

你 [Tailscale](36-networking.md#tailscale) 網路上的機器會自己出現在 Files 的側邊欄，並透過 SFTP 開啟。這是連上你自己電腦最簡單的方法。

Windows 分享或 NAS 則需要先在終端機下一個指令。Omarchy 已附帶掛載它們所需的東西，但 Files 沒有對應的按鈕：

```
gio mount smb://nas.local/photos
```

如果分享需要使用者名稱與密碼，它會向你詢問。接著該分享會以資料夾形式出現在 `/run/user/$UID/gvfs/` 底下，你可以在 Files 中按 `Ctrl + L` 並輸入該路徑來開啟它，再用 `Ctrl + P` 將它釘選，下次只要點一下就行。NFS 的用法相同，使用 `nfs://server/path`。`gio mount -u smb://nas.local/photos` 就能將它中斷連線。

Android 手機透過 USB 線也能用相同方式。當它詢問這條線的用途時，將手機設為 _檔案傳輸_，然後執行 `gio mount -li` 查看它的位址（開頭是 `mtp://`），用 `gio mount` 掛載該位址，它的儲存空間就會出現在同一個資料夾中。

iPhone 不支援透過傳輸線連接。改用 [LocalSend](#localsend)，它能與連上相同 Wi-Fi 的任何手機搭配使用，完全不需要傳輸線。

#### 用不同的應用程式開啟檔案

若要用預設以外的應用程式開啟某個檔案，在 Files 中對它按右鍵（或按 `Alt + Enter`），然後選擇用其他應用程式開啟它。

你的瀏覽器、終端機與編輯器是在 Omarchy 選單的 _Setup > Defaults_ 底下選定的，每個應用程式都會遵循該選擇。

對於任何其他類型的檔案，你要從終端機變更預設值。比方說，你想讓 PDF 改用 Chrome 開啟，而不是 Document Viewer：

1. 詢問它是哪種檔案：`xdg-mime query filetype ~/Documents/report.pdf` 會回答 `application/pdf`。
2. 找出應用程式的名稱：`ls /usr/share/applications ~/.local/share/applications` 會把每個應用程式以 `.desktop` 檔案的形式列出，Chrome 的是 `google-chrome.desktop`。
3. 把兩者湊在一起：`xdg-mime default google-chrome.desktop application/pdf`。

`xdg-mime query default application/pdf` 會顯示目前的設定。

### Disktree

當磁碟機塞滿，而你完全不知道是什麼在吃空間時，從 Omarchy 選單（`Super + Space`）啟動 [Disktree](https://github.com/tobi/disktree)。它會顯示你家目錄的圖形化樹狀圖。區塊越大，佔用的空間就越多；用鍵盤或滑鼠進入各個目錄，標記該刪除的內容，並在移除任何東西之前檢查你的選擇。執行 `disktree --disk` 可以掃描整個磁碟。

## 寫作與辦公

### Plain

[Plain](https://github.com/omacom/plain) 是 Omarchy 自家極其簡單的文字編輯器，專門用來編輯設定檔，並採用 `Ctrl + S`、`Ctrl + Z` 與 `Ctrl + F` 這類一般按鍵。它是全新安裝時的預設編輯器，所以除非你在 _Setup > Defaults > Editor_ 底下另選一個，否則設定檔與文字檔都會用它開啟。

![Plain 正在編輯 Lua 設定檔，側邊欄中有檔案清單](images/guis-plain.webp)

你可以用 `Super + Shift + N` 啟動 Plain，或從 Omarchy 選單（`Super + Space`）以 _Text Editor_ 啟動它。

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) 是 Omarchy 自家極其簡單的 Markdown 寫作應用程式。沒有資料庫，沒有外掛，只有你和文字。

你可以用 `Super + Shift + W` 啟動 Omawrite。

### Obsidian

[Obsidian](https://obsidian.md/) 是一款免費且高度可擴充的筆記應用程式，使用簡單的 Markdown 檔案儲存資料。

Obsidian 適用於所有用途都是免費的，包括個人、商業與非營利用途。它也提供一款[用於同步的商業附加功能](https://obsidian.md/sync)，可與 iOS 和 Android 上的行動應用程式搭配使用（見[定價](https://obsidian.md/pricing)）。

你可以用 `Super + Shift + O` 啟動 Obsidian。若要讓它遵循你的 Omarchy 主題，在應用程式內透過 _Appearance > Themes_ 選取 Omarchy 主題。

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) 是一套完整的辦公室軟體包，包含文書處理器、試算表、簡報、繪圖應用程式等。它與 Microsoft Office 的檔案相容，所以這是開啟那些 Word 文件的好方法。

你可以透過 Omarchy 選單（`Super + Space`）啟動 LibreOffice。

### Hype

[Hype](https://github.com/omacom/hype) 是 Omarchy 自家的簡報應用程式。你的簡報就是單一 Markdown 檔案，圖片與影片放在它旁邊：在即時預覽下方撰寫每一張投影片，把投影片拖曳成想要的順序，然後全螢幕簡報，或匯出為 PDF 與 PowerPoint。它甚至會採用你的 Omarchy 主題。

![Hype 正在編輯投影片，左側有投影片縮圖，預覽下方有該投影片的 Markdown](images/guis-hype.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Hype。在裡面按 `?` 就能看到所有快速鍵。

### Signed

[Signed](https://github.com/omacom/signed) 是 Omarchy 自家簽署 PDF 並填寫 PDF 的工具。把你儲存的簽名、文字與今天日期放在頁面上的任何位置，然後在原始檔案旁邊儲存一份已簽署的副本。作法見[填寫 PDF](21-filling-out-pdfs.md)。

![Signed 中有一份已填入日期與簽名的租賃契約](images/guis-signed.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Signed，或從檔案管理員用它開啟 PDF。

## 圖片、影片與音樂

### Omaview

[Omaview](https://github.com/omacom/omaview) 是 Omarchy 自家的圖片檢視器與媒體播放器：用一個視窗看你的照片、影片與音樂。開啟一張照片後，方向鍵會在該資料夾的其餘照片之間切換，`N` 與 `P` 對任何內容都能這樣做，`Ctrl + M` 則會把整個資料夾以格狀方式顯示。它也能顯示 HEIC、AVIF 與 JPEG XL 照片，而且對於任何較長的內容，都會從你上次離開的地方接著播放。

![Omaview 以縮圖格狀方式顯示裝滿圖片的資料夾](images/guis-omaview.webp)

按 `F` 切換全螢幕，按 `E` 在 Omasnap 中編輯圖片或在 Omacut 中剪輯影片，按 `Ctrl + P` 列印圖片，按 `Delete` 把檔案移到垃圾桶（`Ctrl + Z` 可以把它復原）。在裡面按 `?` 就能看到所有快速鍵。

你可以透過 Omarchy 選單（`Super + Space`）以 _Media Viewer_ 啟動 Omaview，或直接在檔案管理員中連按兩下圖片、影片或歌曲。

### Omacut

[Omacut](https://github.com/omacom-io/omacut) 是 Omarchy 自家的影片剪輯工具。當你只需要剪掉一段影片的開頭與結尾時，它比啟動完整的影片編輯器好用多了。

你可以透過 Omarchy 選單（`Super + Space`）啟動 Omacut。

### Monologue

[Monologue](https://github.com/omacom/monologue) 是 Omarchy 自家的網路攝影機錄影工具。只要選好你的攝影機與麥克風，然後按 `Space` 開始錄影，再按一次就能暫停並繼續同一段錄影。它一律以你的攝影機最高解析度錄影，並有即時麥克風音量表，讓你在開始之前就能確認音量。

停止該段錄影後，它會立即在內建編輯器中開啟。連按兩下片段就能將它分割，拖曳把手來修剪每個片段，並移除你不要的部分。然後把它儲存為 MP4。你的原始錄影會保留到你丟棄它為止，所以你隨時都能回來用不同方式剪輯。

你可以透過 Omarchy 選單（`Super + Space`）啟動 Monologue。

### Pinta

[Pinta](https://www.pinta-project.com/) 是一款基本的圖片編輯工具，很適合裁剪、調整大小與其他基本操作。只是不要期待它能代替 Photoshop。但它仍然有魔術棒和圖層！

你可以透過 Omarchy 選單（`Super + Space`）啟動 Pinta。

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) 利用 Omarchy 的[本機模型](32-ai.md#local-models)，在你自己的機器上製作圖片、影片片段與歌曲。描述一張圖片，看著它出現，然後說出應該改變什麼來修改它。

![Fantasi 顯示一張生成的圖片，側邊排列著先前的結果](images/guis-fantasi.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Fantasi。

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) 會播放你所選曲風的無盡音樂，這些音樂是由本機音樂模型在你自己的機器上製作的。

![Flowtunes 正在播放 lo-fi 曲調，並顯示波形與播放控制](images/guis-flowtunes.webp)

你可以透過 Omarchy 選單（`Super + Space`）啟動 Flowtunes。

## 分享與通訊

### LocalSend

[LocalSend](https://localsend.org/) 讓你把檔案傳送到同一網路上執行這款應用程式的其他裝置，就像 Apple 的 AirDrop 一樣。不過它是跨平台的，所以你可以在 Windows、macOS、Android、iOS，以及當然 Linux 之間互相傳送檔案。

你可以按 `Super + Ctrl + S` 開啟 Share 選單，或在 Omarchy 選單的 _Trigger > Share_ 底下開啟。它提供四個選項：

- **Clipboard** 會把你複製的任何東西以文字檔傳送。很適合把連結或程式碼片段傳到手機上，不必寄信給自己。
- **File** 會開啟檔案選擇器，讓你一次選取多個檔案。
- **Folder** 會傳送整個目錄。
- **Receive** 會開啟 LocalSend 本身，讓其他裝置把東西傳送給你。

從終端機也能做同樣的事，使用 `omarchy share clipboard`、`omarchy share file [path]` 與 `omarchy share folder [path]`。省略路徑，就會開啟選擇器。

你也可以直接從檔案管理員傳送：在 Files 中對任何選取項目按右鍵，用 LocalSend 分享它。

Omarchy 的防火牆預設是關閉的，只有 LocalSend 的連接埠例外，所以在全新安裝中開箱就能使用。見[安全性](49-security.md)。

### Signal

[Signal](https://signal.org/) 是端對端加密訊息的先驅，對於任何不想透過大型科技集團通訊的人來說，都是很好的通訊選擇。

你可以用 `Super + Shift + G` 啟動 Signal。它不包含在基本安裝中，所以你第一次按這個快速鍵時，Omarchy 會主動提議幫你安裝它（它也位於 Omarchy 選單的 _Install > Service_ 底下）。

## 工具程式與遊戲

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) 是 Omarchy 自家的計算機，會在浮動視窗中開啟。

你可以用 `Super + Shift + Q` 啟動 Omacalc（如果你的鍵盤有計算機鍵，也可以用那個鍵）。

### Aether

[Aether](https://github.com/bjarneo/aether) 是一款主題應用程式，可以從背景圖片萃取顏色，並把它們變成一套完整、協調的主題。這是[製作你自己的主題](43-making-your-own-theme.md)最簡單的方法。

你可以透過 Omarchy 選單（`Super + Space`）啟動 Aether。

### Game Vibes

Omarchy 選單（`Super + Space`）中的 Game Vibes，是 Omarchy 小遊戲所在的地方。每個遊戲都是一個會遵循你主題的單一網頁：

![Game Vibes 啟動器已選取 Cards，右側還有更多遊戲](images/guis-game-vibes.webp)

- **Checkmate** 是一款 3D 西洋棋遊戲，可以和朋友對戰，或和內建對手對戰。
- **Cards** 是 Klondike 接龍。
- **Death Wish** 是一款像素精準的平台遊戲，有十個滿是尖刺與鋸子的房間。
- **Neon Swarm** 是一款街機射擊遊戲。

Game Vibes 會以全螢幕開啟：`Super + F` 會把它變成視窗，`Super + W` 會將它關閉。

| 按鍵 | 功能 |
| --- | --- |
| 方向鍵與 `Return` | 選擇遊戲 |
| 在遊戲標題畫面按 `Esc`，或在暫停時按 `Q` | 回到清單 |
| 在清單中按 `N` | 用你的 [agent](32-ai.md) 開始新遊戲 |
| 在遊戲上按 `V` | 開啟它，並在旁邊顯示 agent 聊天，讓你即時繼續製作它 |

你用 agent 製作的遊戲也會出現在這裡：在 agents 面板中選擇 _Make something cool > Game_ 並描述一個，或指出一個已經在 Game Vibes 中的遊戲來繼續製作它。agent 會把它複製到 `~/Games/vibes`，在那裡你可以任意變更它，並在完成時開啟它。你可以用 `omarchy games vibes copy <game>` 自己複製一份。

別人分享的遊戲，安裝方式和主題一樣：選擇 _Install > Gaming > Game Vibes_ 並貼上它的 git 位址，或執行 `omarchy games vibes install <git-repo-url>`。_Remove > Gaming_ 可以再次移除遊戲，_Update > Game Vibes Games_ 則會取得新版本。遊戲會使用 Omarchy 附帶的 three.js 副本，所以沒有連線也能玩。
