# 視窗與工作區

Omarchy 是一種平鋪式桌面：視窗會自動排列來填滿螢幕，而不是彼此重疊，而且你可以透過鍵盤在視窗之間，以及在工作區（虛擬桌面）之間移動。在 Omarchy 裡，一切都透過鍵盤進行。_全部都是！_

系統第一次啟動時，你會看到一個空白的工作區，上方有頂部列，下方有 Dock，你可以點選 Dock 裡的應用程式，或是頂部列裡的 Omarchy 標誌。不過，更快的方法是按下 `Super + Space` 叫出 Omarchy 選單，從這裡你幾乎可以做任何事情。

![一個空白工作區，上方是頂部列，下方是已釘選應用程式的 Dock](images/navigation-dock.webp)

但 Omarchy 選單甚至不是設計來在大多數時候作為操作系統的主要方式。你可以比那還要更快！所有最重要的應用程式都直接綁定到個別的快速鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接著一個執行，你就會看到 Hyprland 平鋪功能的魔力正在發揮作用：

![瀏覽器和終端機並排平鋪](images/navigation-browser-terminal.webp)

接著你可以按下 `Super + J`，將它們上下堆疊，而不是並排：

![瀏覽器堆疊在終端機上方](images/navigation-stacked.webp)

再次按下 `Super + J`，讓它們回到並排的位置。接著，在瀏覽器中試著按下 `Super + Shift + Arrow Right` 來交換視窗。

現在試著按下 `Super + Shift + T` 啟動 Activity Monitor。它會以浮動視窗的形式出現，帶有可供拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都會有一個，無論它在哪裡。你可以使用它的平鋪按鈕或 `Super + T` 來平鋪它（並再次按下該按鍵讓它恢復浮動，因為平鋪視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理員。你將會得到一個整齊的四方佈局：

![四個平鋪視窗：瀏覽器、終端機、活動監視器和檔案管理員](images/navigation-fourway-tiling.webp)

### 在桌面中移動

這些是你整天都會用到的快速鍵。完整清單在 [快速鍵](10-hotkeys.md) 中，而 `Super + K` 會將它顯示在螢幕上。

| 快速鍵 | 功能 |
| --- | --- |
| `Super + Arrow` | 將焦點移到該方向的視窗。游標會移到它的中央，而在螢幕邊緣時，焦點會繼續移到該側的螢幕 |
| `Super + Shift + Arrow` | 將視窗與該方向的視窗交換 |
| `Super + 2` | 前往第二個工作區 |
| `Super + Shift + 2` | 將聚焦的視窗移到第二個工作區（`Super + Shift + 1` 會將它移回來） |
| `Super + Shift + Alt + 2` | 將聚焦的視窗移到第二個工作區，但不切換到該工作區 |
| `Super + W` 或 `Super + Q` | 關閉視窗 |
| `Ctrl + Alt + Delete` | 關閉所有視窗 |
| `Super + F` | 全螢幕 |
| `Super + Alt + F` | 填滿寬度，保留頂部列 |
| `Super + Ctrl + F` | 在視窗內全螢幕（看 YouTube 時很好用！） |

如果你按住 `Super` 並使用滑鼠點選視窗，你就能重新安排它所在的位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

### 使用多個螢幕

使用多個螢幕時，每個螢幕都有自己專屬的 1 到 10 號工作區，而且每個螢幕的頂部列都會顯示它自己的工作區，以及它目前正在顯示的那個。

- `Super + 2` 前往你目前所在螢幕的第二個工作區。
- `Super + Tab` 在你目前所在螢幕的工作區之間循環切換。
- `Super + Shift + Ctrl + Arrows` 將你目前所在的視窗移到該方向的螢幕，放到該螢幕正在顯示的工作區上。
- `Super + Shift + Alt + Arrows` 將你目前所在的工作區移到該方向的螢幕，在那裡如果該編號空著，它就會使用相同的編號。

螢幕在被拔除時會保留它的工作區：它們會加入另一個螢幕，編號排在該螢幕已經擁有的工作區之後，並在螢幕重新接上時，回到它們原來的編號之下。

### Dwindle 與捲動版面配置

Omarchy 的預設版面配置稱為 dwindle。它會讓你在單一工作區上開啟的所有視窗始終可見，即使它必須將它們縮小。

![dwindle 版面配置，三個視窗共享一個工作區](images/navigation-dwindle-layout.webp)

但你也可以選擇將工作區變成捲動版面配置，讓視窗並排排列，延伸到顯示器可見邊緣之外。或者你可以將它設為浮動，讓視窗自由重疊，並由你自己放置它們。

![捲動版面配置，有兩個全高視窗和一則通知，說明工作區版面配置已設定為捲動](images/navigation-scrolling-layout.webp)

按下 `Super + L` 會將單一工作區變成浮動，再按一次會變成捲動，第三次按下會回到 dwindle。`Super + Alt + L` 會以相反的方向循環切換。

頂部列會用它的版面配置標記你目前所在的工作區：正方形代表 dwindle，三角形代表浮動，圓形代表捲動。點選該標記也會循環切換版面配置，有顯示鍵的筆記型電腦也可以用該鍵切換。

此選擇是依工作區而定，而且會保留下來。所以你可以讓工作區 1 保持 dwindle 用於瀏覽，並讓工作區 2 保持捲動用於程式開發，它們在重新啟動後也會以那樣的方式回來。

無論如何都會浮動的視窗（你用 `Super + T` 彈出的視窗，或總是以浮動方式開啟的應用程式）在工作區回到平鋪時仍會保持浮動。

### 預設版面配置

新的工作區，以及任何你尚未用 `Super + L` 給予其專屬版面配置的工作區，都會使用預設版面配置。在 _Appearance > Workspace Layout_ 底下選擇它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 會從終端機設定它。

變更預設值會將每個沒有視窗的工作區重設為它，而有視窗的工作區會保留它擁有的版面配置。最小化到 Dock 的視窗仍然算作在它離開的那個工作區上的視窗。

### 浮動工作區

浮動工作區的運作方式就像傳統桌面：視窗重疊，而且你自己移動它們並調整它們的大小。每個視窗都會得到一個採用你的主題色彩的標題列，帶有最小化、最大化、平鋪和關閉按鈕。

![一個浮動工作區，有重疊的視窗，每個都有標題列和最小化、最大化、平鋪和關閉按鈕](images/navigation-floating-workspace.webp)

- 點選視窗將它 bring 到前方。
- 從任何邊緣或角落調整它的大小。
- 雙擊標題列將視窗最大化，同時保留頂部列可見，再次雙擊則讓它回到舊大小。
- `Super + M` 也會最小化聚焦的視窗。最小化的視窗會在 Dock 中等待；點選它的應用程式將它帶回來。

Chrome 和其他基於 Chromium 的瀏覽器會得到相同的標題列，因為 Omarchy 將它們設定為使用系統標題列。你已切換回使用其自身框架的瀏覽器會跳過標題列，改用它自己的標頭；`Super + Alt + F` 會最大化它，而 `Super + M` 會最小化它。

### Dock

每個工作區都有一個 Dock，裡面有你已釘選的應用程式、所有正在執行的程式，以及一個應用程式按鈕，按下後會開啟一個包含每個應用程式的網格。`Super + Alt + Space` 和 Omarchy 選單中的 _Apps_ 也會開啟該網格。當工作區空白時，Dock 會保持顯示，一旦工作區有了視窗，它就會隱藏，直到指標移到它的邊緣。全螢幕視窗會讓它完全隱藏。

![Dock 顯示在兩個平鋪視窗上方，即檔案管理員和 Neovim](images/navigation-dock-windows.webp)

![應用程式網格，帶有搜尋欄位和每個已安裝應用程式的圖示](images/navigation-apps-grid.webp)

| 這樣做 | 來 |
| --- | --- |
| 點選應用程式 | 開啟它，或將它的視窗 bring 到前方。再次點選會在其視窗之間循環切換 |
| 中鍵點選應用程式 | 開啟一個新視窗 |
| 右鍵點選應用程式 | 將它保留在 Dock 中、將它移出，或結束它 |
| 沿著 Dock 拖曳圖示 | 移動它。將一個正在執行的應用程式拖進其他圖示之間會將它保留在那裡 |
| 將應用程式按鈕拖向螢幕的另一邊邊緣 | 將 Dock 移到那裡 |
| 右鍵點選應用程式按鈕 | 設定 _Position_、_Layout_、_Visibility_ 和 _Background_ |
| 右鍵點選網格上的應用程式，或按下 `Delete` | 解除安裝它 |

少數應用程式對點選的反應不同。Files 只會從你目前所在的工作區帶回一個視窗，否則會開啟一個新視窗。Terminal 和 Agent 總是啟動另一個視窗，不過最小化的視窗會先回來。你保留在 Dock 中的應用程式在它們未執行時會變淡。

應用程式按鈕的選單、Omarchy 選單中的 _Appearance_，以及在終端機中的命令，都會變更相同的設定：

| 設定 | 它做什麼 | 在 Omarchy 選單中 | 從終端機 |
| --- | --- | --- | --- |
| _Position_ | 選擇 Dock 所在螢幕的邊緣 | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | 設定 [the default layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | 保持 Dock 永遠開啟、讓第一個應用程式隱藏它，或保持它永遠隱藏 | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | 讓圖示永遠保持 _Glassy_ 或 _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

除非你設定了背景，否則這些圖示會在空白工作區上裸露地站著，而一旦工作區有了視窗，它們就會站在一層玻璃般的架子上，那層架子會模糊它後方的任何東西。

要關閉 Dock，請使用 _Appearance > Dock > Visibility > Disable_ 或 `omarchy dock visibility off`。

### 桌面圖示

桌面開箱即是空白的。_Appearance > Desktop Icons_ 會將圖示放在它的左側或右側，分別用於你的電腦、家目錄、文件、磁碟、網路、瀏覽器、終端機、設定和垃圾桶。雙擊其中一個來開啟它。

若只想要其中一部分，按順序命名你想要的那些：

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### 將視窗組成群組

群組是幾個共用一個圖塊的視窗，就像分頁一樣。你使用 `Super + G` 將視窗組成群組。一旦你進入群組，你在該狀態處於作用中時啟動的每個視窗都將屬於該群組。你可以使用 `Super + Ctrl + Arrow Left/Right` 在這些分組視窗之間移動，或使用 `Super + Alt + 1/2/3/4` 按順序直接前往分組視窗。

你可以用 `Super + Alt + G` 將視窗移出群組，或透過再次按下 `Super + G` 拆解整個群組。最後，你可以用 `Super + Alt + Arrows` 將群組外的視窗移入群組中。

### 彈出視窗

你可以用 `Super + O` 將視窗從它的工作區分配中彈出。那會將它釘選為浮動視窗，無論你前往哪個工作區，它都會跟著你。非常適合影片播放器之類的東西。

![活動監視器被彈出並浮動在兩個平鋪視窗上方](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊的全尺寸 scratchpad 工作區，會覆蓋在你目前所在的任何工作區之上。你使用 `Super + S` 存取上面有的東西，並使用 `Super + Alt + S` 將視窗放在那裡。

它很適合用於你想快速互動，而不需要離開目前工作區的控制項或終端機。

### Quake 主控台

最後，有一個半高的 Quake 主控台，會在你目前所在的任何工作區上方降下來。用 `Super + the key above Tab` 切換它（美式鍵盤配置上的 grave 鍵），並使用 `Super + Shift + the key above Tab` 將視窗放在那裡。

它第一次開啟時，會啟動你的預設 [agent](32-ai.md)，或如果你尚未選擇一個，會要求你選擇一個。當主控台只容納單一視窗時，它會以置中的面板降下來，而不是橫跨螢幕。在它上面放第二個應用程式，它就會回到全寬，這樣兩個程式就有空間並排坐著。

要將視窗從 scratchpad 或主控台移開，請使用像是 `Super + Shift + 1` 之類的按鍵，將它直接傳送到另一個工作區。

### 需要一點時間適應！

需要一點時間來習慣像這樣在桌面中導覽，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗！
