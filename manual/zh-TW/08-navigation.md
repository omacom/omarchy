# 視窗與工作區

Omarchy 是平鋪式桌面：視窗會自動排列以填滿螢幕，而不是彼此重疊，而且你能從鍵盤在視窗之間、以及工作區（虛擬桌面）之間移動。在 Omarchy 中，一切都透過鍵盤完成。_一切！_

系統首次啟動時，你會得到一個空白的工作區，上面有頂部列，下面有 dock，而且你可以點擊 dock 中的某個 app，或頂部列中的 Omarchy 標誌。但快速的做法是按下 `Super + Space` 顯示 Omarchy 選單，從這裡你幾乎可以做所有事情。

![上方有頂部列、下方有已釘選 app 的 dock 的空白工作區](images/navigation-dock.webp)

但 Omarchy 選單甚至不是設計來在大多數時候作為操作系統的主要方式。你還可以更快！所有最重要的 app 都直接綁定到個別的快速鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著接連執行這兩個動作，你就會看到 Hyprland 平鋪功能的魔力：

![瀏覽器和終端機並排平鋪](images/navigation-browser-terminal.webp)

接著你可以按下 `Super + J`，將它們上下堆疊，而不是並排：

![瀏覽器堆疊在終端機上方](images/navigation-stacked.webp)

再次按下 `Super + J` 可將它們恢復到並排位置。接著在瀏覽器中試著按下 `Super + Shift + Arrow Right` 來交換視窗。

現在試著按下 `Super + Shift + T` 啟動 Activity Monitor。它會以浮動視窗的形式出現，帶有可拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都會有一個，無論它在哪裡。你可以使用它的平鋪按鈕或 `Super + T` 將它平鋪（再按一次則可讓它再次浮動，因為平鋪視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理員。你會得到一個整齊的四格配置：

![四個平鋪視窗：瀏覽器、終端機、活動監視器和檔案管理員](images/navigation-fourway-tiling.webp)

### 四處移動

這些是你整天都會用到的快速鍵。完整清單在 [快速鍵](10-hotkeys.md) 中，按下 `Super + K` 就會在螢幕上顯示它。

| 快速鍵 | 功能 |
| --- | --- |
| `Super + Arrow` | 將焦點移到該方向的視窗。游標會移到它的中央，在螢幕邊緣時，焦點會繼續移到該側的螢幕 |
| `Super + Shift + Arrow` | 將視窗與該方向的視窗交換 |
| `Super + 2` | 前往第二個工作區 |
| `Super + Shift + 2` | 將焦點所在的視窗移到第二個工作區（`Super + Shift + 1` 將它移回） |
| `Super + Shift + Alt + 2` | 將焦點所在的視窗移到第二個工作區，而不切換到該工作區 |
| `Super + W` 或 `Super + Q` | 關閉視窗 |
| `Ctrl + Alt + Delete` | 關閉所有視窗 |
| `Super + F` | 全螢幕 |
| `Super + Alt + F` | 全寬，保留頂部列 |
| `Super + Ctrl + F` | 在視窗內全螢幕（很適合 YouTube！） |

如果你按住 `Super` 並用滑鼠點擊某個視窗，你就能重新安排它的位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

### 不只一台螢幕

如果有不只一台螢幕，每台螢幕都有自己的 1 到 10 號工作區，而且每台螢幕的頂部列都顯示自己的工作區和目前顯示的工作區。

- `Super + 2` 前往你所在螢幕的第二個工作區。
- `Super + Tab` 在你所在螢幕的工作區之間循環切換。
- `Super + Shift + Ctrl + Arrows` 將你所在的視窗移到該方向的螢幕，放到它正在顯示的工作區上。
- `Super + Shift + Alt + Arrows` 將你所在的工作區移到該方向的螢幕，如果該編號空著，它會在那裡佔用相同的編號。

當你拔除一台螢幕時，它會保留它自己的工作區：它們會加入另一台螢幕的工作區，編號排在它已有的工作區之後，而且當該螢幕回來時，它們會回到舊的編號之下。

### Dwindle 與滾動式版面配置

Omarchy 的預設版面配置稱為 dwindle。它讓你在單一工作區上開啟的所有視窗始終可見，即使它得因此將它們縮小。

![Dwindle 版面配置中三個視窗共用一個工作區](images/navigation-dwindle-layout.webp)

但你也可以選擇將工作區轉變成滾動式版面配置，其中視窗並排排列，延伸到顯示器可見邊緣之外。或者你也可以將它設為浮動式，其中視窗自由重疊，由你自己放置它們。

![滾動式版面配置中有兩個全高視窗和一則工作區版面配置已設為滾動式的工作區的通知](images/navigation-scrolling-layout.webp)

按下 `Super + L` 會將單一工作區變成浮動式，再按一次會將它變成滾動式，第三次則將它恢復到 dwindle。`Super + Alt + L` 會以相反的方向循環。

頂部列會用其版面配置標記你所在的工作區：正方形代表 dwindle，三角形代表浮動式，圓形代表滾動式。點擊該標記也可以循環切換版面配置，具有顯示鍵的筆記型電腦上的該按鍵也可以。

此選擇是依工作區分別設定的，而且會持續保留。所以你可以讓工作區 1 在 dwindle 上瀏覽，工作區 2 在滾動式上寫程式，而且它們在重新啟動後會以那樣回來。

無論如何都會浮動的視窗（你用 `Super + T` 彈出的視窗，或總是以浮動方式開啟的 app）在工作區回到平鋪式時仍會保持浮動。

### 預設版面配置

新工作區，以及任何你尚未用 `Super + L` 給它自己版面配置的工作區，都使用預設版面配置。在 _Appearance > Workspace Layout_ 下選擇它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 從終端機設定它。

變更預設值會將每個沒有視窗的工作區重設為它，而有視窗的工作區會保留它擁有的版面配置。已最小化到 dock 的視窗仍算作它離開的工作區上的視窗。

### 浮動工作區

浮動工作區像傳統桌面一樣運作：視窗會重疊，你可以自行移動它們並調整它們的大小。每個視窗都會獲得你主題色彩的標題列，以及最小化、最大化、平鋪和關閉按鈕。

![浮動工作區中有重疊視窗，每個視窗都帶有標題列和最小化、最大化、平鋪和關閉按鈕](images/navigation-floating-workspace.webp)

- 點擊視窗即可將它帶到前方。
- 從任何邊緣或角落調整它的大小。
- 雙擊標題列可最大化視窗同時保持頂部列可見，再雙擊一次則可恢復其舊大小。
- `Super + M` 也能最小化焦點所在的視窗。最小化的視窗會等在 dock 中；點擊它的 app 即可將它帶回。

Chrome 及其他基於 Chromium 的瀏覽器會獲得相同的標題列，因為 Omarchy 將它們設定為使用系統標題列。你已切換回它自己的框架的瀏覽器會略過標題列並改用自己的標頭；`Super + Alt + F` 可將它最大化，`Super + M` 可將它最小化。

### Dock

每個工作區都有一個 dock，裡面有你已釘選的 app、所有正在執行的內容，以及一個開啟每個 app 網格的 apps 按鈕。`Super + Alt + Space` 和 Omarchy 選單中的 _Apps_ 也會開啟該網格。工作區空白時 dock 會保持顯示，一旦工作區有視窗，它就會隱藏，直到指標到達它的邊緣。全螢幕視窗會將它完全隱藏。

![Dock 顯示在兩個平鋪視窗（檔案管理員和 Neovim）上方](images/navigation-dock-windows.webp)

![Apps 網格帶有搜尋欄位和每個已安裝 app 的圖示](images/navigation-apps-grid.webp)

| 這樣做 | 就能 |
| --- | --- |
| 點擊某個 app | 開啟它，或將其視窗帶到前方。再次點擊以循環瀏覽其視窗 |
| 中鍵點擊某個 app | 開啟新視窗 |
| 右鍵點擊某個 app | 將它保留在 dock 中、將它移出，或結束它 |
| 沿著 dock 拖曳圖示 | 移動它。將執行中的 app 拖曳到其他 app 之間會將它保留在那裡 |
| 將 apps 按鈕拖向螢幕的另一邊緣 | 將 dock 移到那裡 |
| 右鍵點擊 apps 按鈕 | 設定 _Position_、_Layout_、_Visibility_ 和 _Background_ |
| 在網格上右鍵點擊某個 app，或按下 `Delete` | 解除安裝它 |

有些 app 對點擊的回應方式不同。Files 僅會從你所在的工作區帶回一個視窗，否則會開啟新視窗。Terminal 和 Agent 總是啟動另一個視窗，不過最小化的視窗會先回來。已保留在 dock 中的 app 在未執行時會變淡。

Apps 按鈕的選單、Omarchy 選單中的 _Appearance_，以及終端機中的命令，都變更相同的設定：

| 設定 | 作用 | 在 Omarchy 選單中 | 從終端機 |
| --- | --- | --- | --- |
| _Position_ | 選擇 dock 位於螢幕的哪個邊緣 | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | 設定[預設版面配置](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | 讓 dock 始終顯示、讓第一個 app 隱藏它，或讓它始終保持隱藏 | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | 讓圖示始終保持 _Glassy_ 或 _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

除非你設定了背景，否則圖示會在空白工作區上裸立著，而在一旦工作區有了視窗，就會將背後任何東西模糊化的玻璃質感置架上。

若要關閉 dock，請使用 _Appearance > Dock > Visibility > Disable_ 或 `omarchy dock visibility off`。

### 將視窗分組

群組是共用一個方格的多個視窗，像分頁一樣。你使用 `Super + G` 將視窗分組。一旦你進入群組，你在該狀態處於作用中時啟動的每個視窗都將屬於該群組。你可以使用 `Super + Ctrl + Arrow Left/Right` 在這些已分組視窗之間移動，或使用 `Super + Alt + 1/2/3/4` 直接依序前往已分組視窗。

你可以使用 `Super + Alt + G` 將視窗移出群組，或是再次按下 `Super + G` 將整個群組解散。最後，你可以使用 `Super + Alt + Arrows` 將群組外的視窗移入其中。

### 彈出視窗

你可以使用 `Super + O` 將視窗彈出其工作區配置。那會將它釘選為浮動視窗，無論你前往哪個工作區，它都會跟著你。非常適合影片播放器之類的東西。

![Activity Monitor 已彈出並浮動在兩個平鋪視窗上方](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊的全尺寸 scratchpad 工作區會疊加在你目前所在的工作區上。你使用 `Super + S` 存取它上面的內容，你使用 `Super + Alt + S` 在那裡放置視窗。

它很適合控制介面或你想在快速互動的同時不需離開目前工作區的終端機。

### Quake console

最後，有一個半高的 Quake console 會從上方拉下覆蓋在你目前所在的工作區上。用 `Super + the key above Tab`（在 US 布局上為 grave）切換它，並使用 `Super + Shift + the key above Tab` 在那裡放置視窗。

第一次開啟時，它會啟動你的預設 [agent](32-ai.md)，或是如果你尚未選擇一個，它會要求你挑一個。當 console 只有一個視窗時，它會以下拉的置中面板形式出現，而不是橫跨螢幕。在上面放第二個 app，它就會恢復全寬，如此兩個 app 就有空間可以並排排列。

若要將視窗移出 scratchpad 或 console，請使用像 `Super + Shift + 1` 這樣的快速鍵將它直接送到另一個工作區。

### 需要一點時間習慣！

需要一點時間習慣像這樣在你的桌面上進行導航，但一旦你習慣了，就很難再回去體驗傳統的滑鼠驅動桌面了！
