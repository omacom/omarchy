# 從 Mac 或 Windows 轉過來

如果你在 macOS 或 Windows 上用了很多年，你的手指知道一百件大腦早就忘了自己學過的事。這一章就是那層轉譯：那些直覺在 Omarchy 裡該往哪裡去。功能本身在其他地方有深入說明。這裡只是地圖。

### Super 是一切的中心

你圍繞 Cmd 或 Windows 鍵建立起來的所有肌肉記憶，都轉移到一個鍵上：Super。那就是 PC 鍵盤上的 Windows 鍵，也是 Omarchy 裡幾乎每個快速鍵的錨點。

你找 Spotlight、Raycast 或「開始」選單的反射動作，會變成 `Super + Space`。那會開啟 Omarchy 選單，它能啟動應用程式、變更設定、安裝軟體、擷取螢幕，還有幾乎所有其他事。開始打字就能篩選。`Super + Alt + Space` 會把每個應用程式顯示在一個格狀檢視裡，就像 Launchpad 那樣。請參見[視窗與工作區](08-navigation.md)。

### 沒有桌面圖示，dock 也不擋路

桌面上沒有要你排列的圖示。dock 是有，但只要工作區裡有視窗，它就會隱藏起來，直到你把指標推到它所在的那一側螢幕邊緣（除非你移動過，否則是在底部）。請參見[dock](08-navigation.md#the-dock)。

應用程式從快速鍵或選單啟動：`Super + Return` 開終端機，`Super + Shift + Return` 開瀏覽器，`Super + K` 則列出所有已對應的項目。

唯一常駐的使用者介面是[頂部列](09-the-top-bar.md)，它涵蓋了以前選單列、系統匣和通知中心為你做的那些事。它上面的每個小工具幾乎都能在左鍵、右鍵和中鍵點擊時做點什麼。

### 視窗會自己就定位

最大的心態轉變是：你不用拖曳視窗，也不用把它們貼齊到螢幕的一半。打開一個視窗，它就佔滿整個螢幕。再打開第二個，它們就平分螢幕。你永遠不必從另一個視窗底下把某個視窗撈出來，因為視窗不會重疊。

當你真的需要浮動視窗時，`Super + T` 會把目前的視窗切出平鋪模式（再按一次切回去）。但先給平鋪模式一個真正的機會。它是整件事的核心。[視窗與工作區](08-navigation.md)會帶你走一遍。

工作區會讓你覺得熟悉：它們就是 macOS 的 Spaces 或 Windows 的虛擬桌面，只是你真的會去用，因為 `Super + 1/2/3/4` 能直接跳到某一個，`Super + Shift + 1/2/3/4` 會把目前的視窗送過去。沒有動畫延遲，只有瞬間跳轉。這表示，如果你以前習慣那樣，你甚至可能不需要多台顯示器。

### 複製貼上就是能用

在 Mac 上，你到處用 Cmd + C。在 Windows 上，你到處用 Ctrl + C，除了終端機，在那裡它會終止你的程式。Omarchy 給你 `Super + C`、`Super + X` 和 `Super + V`，而且它們到處都能用，包括終端機。你不需要為了 shell 再學一套單獨的反射動作。

Windows 來的各位：你的 Win + V 剪貼簿記錄在 `Super + Ctrl + V` 上，而且它除了文字，也能保存圖片。請參見[剪貼簿](11-unified-clipboard-history.md)。

### 對照表

| 你想找的 | 在 Omarchy 裡 |
| ------------- | ---------- |
| Spotlight / Raycast /「開始」選單 | `Super + Space`，Omarchy 選單 |
| AirDrop | LocalSend，透過 `Super + Ctrl + S`。請參見[桌面應用程式](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` 或 Print Screen。請參見[截圖與錄影](14-screenshots-recording.md) |
| 在通話中分享螢幕 | 從通話裡啟動它，然後選一個螢幕、視窗或區域。請參見[螢幕分享](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| 印表機與掃描器 | 應用程式格狀檢視（`Super + Alt + Space`）裡的 _Print Settings_。請參見[如何新增印表機？](51-faq.md#how-do-i-add-a-printer) |
| 通知中心 | `Super + Shift + Alt + ,` 上的通知記錄 |
| Time Machine（系統用的） | 每次更新時自動建立[系統快照](48-system-snapshots.md) |
| App Store / 下載安裝程式 | 選單裡的 _Install_，或 `omarchy pkg add`。請參見[其他套件](17-other-packages.md) |
| 系統設定 / 控制台 | 選單裡的 _Setup_，它會編輯純文字設定檔。請參見[dotfiles](44-dotfiles.md) |
| Finder / 檔案總管 | Files，在 `Super + Shift + F` 上。請參見[桌面應用程式](20-guis.md#files) |
| Safari / Edge | `Super + Shift + Return` 上的 Google Chrome；在 _Setup > Defaults > Browser_ 下選另一個。請參見[瀏覽器](18-browsers.md) |
| 預覽程式 / 照片 | Omaview 用來看圖片、影片和音樂，Document Viewer 用來看 PDF。請參見[桌面應用程式](20-guis.md#omaview) |
| TextEdit / 記事本 | Plain，在 `Super + Shift + N` 上；在 _Setup > Defaults > Editor_ 下選另一個 |

### 有些事真的是不一樣

很多設定住在你編輯的文字檔裡，不是你點來點去的面板裡。這聽起來很原始，直到你意識到這表示每個調整都能被看見、複製到你的下一台機器，並放進版本控制裡。_Setup_ 選單會直接把你送進正確的檔案，並在你完成時重新啟動任何需要重新啟動的東西。

更新透過一個命令而來，_Update > Omarchy_，它會更新 Omarchy 本身和系統上的每個套件，而且會先建立一個快照。沒有每個應用程式各自的更新程式隨機來煩你。請參見[更新](47-updates.md)。

軟體來自套件管理器，不是下載來的安裝程式。請參見[其他套件](17-other-packages.md)。

而且當你關閉一個視窗時，應用程式真的會結束。沒有那種 macOS 的暧昧狀態，程式沒有視窗了還繼續執行。`Super + W`（或者 `Super + Q`，如果你帶來的手指記憶是那個）就表示消失。

### 在 Mac 硬體上

Omarchy 在 Intel Mac 上執行得很好，在配備 Omarchy for Apple Silicon 的 M1、M2 和 M3 Mac 上也一樣。請參見[Mac 支援](05-mac-support.md)。而且鍵盤對你很友善：Omarchy 不會重新對應任何東西，而 Linux 會把 Command 鍵當作 Super，所以 Super 就在 Cmd 一直所在的位置。你的拇指不會察覺這次搬移。

### 給它兩週時間

這些直覺轉移得比你想像中更快。把[快速鍵](10-hotkeys.md)那一章快速看過一次，之後每當你想不起一個綁定時，就按 `Super + K`。它會把全部都顯示給你。那是你唯一真正必須背起來的快速鍵。
