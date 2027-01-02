# 視窗與工作區

Omarchy 是平鋪式桌面：視窗會自己排好來填滿螢幕，而不是彼此重疊，而且你用鍵盤在視窗之間移動，也用鍵盤在工作區（虛擬桌面）之間移動。Omarchy 裡的一切都透過鍵盤完成。_一切！_

學會這套操作最快的方法，就是讓 Omi 秀給你看：在 Omarchy 選單裡選 _學習 > 跟 Omi 一起導覽_，或是點一下新安裝時你會收到的通知。她會開啟幾個應用程式，把它們移來移去，然後讓你親自試試快捷鍵。整個過程只要幾分鐘，如果你的聲音被靜音了，她會幫你打開，而且最後會用 `Super + D` 停下來。

當系統第一次啟動時，你會看到一個空的工作區，上方有頂部列，下方有 dock，而且你可以點 dock 裡的應用程式，或頂部列裡的 Omarchy 標誌。但快得多的方法是按 `Super + Space` 叫出 Omarchy 選單，從這裡你幾乎什麼都能做。

![上方有頂部列、下方有已釘選應用程式 dock 的空工作區](images/navigation-dock.webp)

但 Omarchy 選單本來就不是要讓你大多數時間都靠它來操作系統。你還可以更快！所有最重要的應用程式都直接綁定到個別快捷鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接一個地按，你就會看到 Hyprland 平鋪的魔法開始發揮作用：

![瀏覽器和終端機並排平鋪](images/navigation-browser-terminal.webp)

接著你可以按 `Super + J`，把它們堆疊起來，一個在上，一個在下，而不是並排：

![瀏覽器堆疊在終端機上方](images/navigation-stacked.webp)

再按一次 `Super + J`，讓它們回到並排的位置。然後在瀏覽器裡試試 `Super + Shift + Arrow Right`，交換這兩個視窗。

現在試試 `Super + Shift + T` 來啟動 Activity Monitor。它會以浮動視窗出現，帶有可以拖曳的標題列，還有最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都會有一個，不管它在哪裡。你可以用它的平鋪按鈕或 `Super + T` 來平鋪它（再按一次就會讓它變回浮動，因為平鋪視窗沒有標題列）。現在按 `Super + Shift + F` 打開檔案管理程式。你會有一個整齊的四方配置：

![四個平鋪視窗：瀏覽器、終端機、活動監視器和檔案管理程式](images/navigation-fourway-tiling.webp)

### 四處移動

這些是你每天都會用到的快捷鍵。完整清單在[快捷鍵](10-hotkeys.md)裡，`Super + K` 會把它顯示在螢幕上。

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | 將焦點移到那個方向的視窗。游標會移到它的中央，而且在螢幕邊緣時，焦點會繼續移到那一側的顯示器 |
| `Super + Shift + Arrow` | 把視窗和那個方向的視窗交換 |
| `Super + 2` | 前往第二個工作區 |
| `Super + Shift + 2` | 把已聚焦的視窗移到第二個工作區（`Super + Shift + 1` 會把它移回來） |
| `Super + Shift + Alt + 2` | 把已聚焦的視窗移到第二個工作區，但不切換過去 |
| `Super + W` or `Super + Q` | 關閉視窗 |
| `Ctrl + Alt + Delete` | 關閉所有視窗 |
| `Super + F` | 全螢幕 |
| `Super + Alt + F` | 全寬度，保留頂部列 |
| `Super + Ctrl + F` | 在視窗內全螢幕（很適合 YouTube！） |

如果你按住 `Super` 並用滑鼠點擊視窗，你就能重新安排它所在的位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

### 使用多台顯示器

使用多台顯示器時，每台顯示器都有自己的工作區 1 到 10，而且每台顯示器的頂部列都會顯示它自己的工作區，以及它正在顯示的那一個。

- `Super + 2` 會前往你所在顯示器的第二個工作區。
- `Super + Tab` 會輪流切換你所在顯示器上的工作區。
- `Super + Shift + Ctrl + Arrows` 會把你所在的視窗移到那個方向的顯示器，放到它正在顯示的工作區上。
- `Super + Shift + Alt + Arrows` 會把你所在的工作區移到那個方向的顯示器去，在那裡如果同樣的編號是空的，就用同樣的編號。

顯示器拔掉時，它會保留它的工作區：它們會加入另一台螢幕的工作區，編號排在它已經有的工作區之後，而且等顯示器回來時，再回到它們原來的編號。

### Dwindle 與捲動式版面

Omarchy 的預設版面叫做 dwindle。它會讓你單一工作區上開啟的所有視窗一直保持可見，就算必須把它們縮小也一樣。

![dwindle 版面，三個視窗共用一個工作區](images/navigation-dwindle-layout.webp)

但你也可以選擇把工作區變成捲動式版面，視窗會並排排列，一直延伸到顯示器可見邊緣之外。或者你可以把它變成浮動式，視窗自由重疊，你自己決定它們的位置。

![捲動式版面，有兩個全高度視窗，還有一個通知說工作區版面設定為捲動式](images/navigation-scrolling-layout.webp)

按 `Super + L` 會把單一工作區變成浮動式，再按一次會變成捲動式，第三次按則回到 dwindle。`Super + Alt + L` 會以相反方向依序切換。

頂部列會用版面來標記你所在的工作區：dwindle 是方形，浮動式是三角形，捲動式是圓形。點一下那個標記也會循環切換版面，有些筆電上的顯示器按鍵也可以。

每個工作區的選擇都是獨立的，而且會保留下來。所以你可以讓工作區 1 用 dwindle 來瀏覽網頁，讓工作區 2 用捲動式來寫程式，而且重開機後它們還會以那個方式回來。

一個本來就會浮動的視窗（你用 `Super + T` 彈出來的視窗，或永遠以浮動方式開啟的應用程式），在工作區回到平鋪式時，仍然會保持浮動。

### 預設版面

新的工作區，以及任何還沒用 `Super + L` 給它自己版面的工作區，都會使用預設版面。在 _外觀 > 工作區版面_ 底下選它：平鋪、浮動或捲動。`omarchy hyprland workspace layout default scrolling` 從終端機設定它。

變更預設值會把每個沒有視窗的工作區重設為那個版面，而有視窗的工作區則會保留它現在的版面。最小化到 dock 的視窗仍然算是它離開的那個工作區上的一個視窗。

### 浮動工作區

浮動工作區的運作方式就像傳統桌面：視窗重疊，而且你自己移動它們並調整大小。每個視窗都會有你主題顏色的標題列，帶有最小化、最大化、平鋪和關閉按鈕。

![浮動工作區，視窗彼此重疊，每個都有標題列和最小化、最大化、平鋪和關閉按鈕](images/navigation-floating-workspace.webp)

- 點擊視窗，把它帶到前面。
- 從任何邊緣或角落調整它的大小。
- 連按兩下標題列，讓視窗最大化，同時保留頂部列可見，再連按兩下讓它回到原來的大小。
- `Super + M` 也會最小化已聚焦的視窗。最小化的視窗會在 dock 裡等待；點擊它的應用程式，把它帶回來。

Chrome 和其他以 Chromium 為基礎的瀏覽器會有同樣的標題列，因為 Omarchy 把它們設定為使用系統標題列。你切換回它自己外框的瀏覽器會跳過標題列，改用它自己的標頭；`Super + Alt + F` 會把它最大化，`Super + M` 會把它最小化。

### Dock

每個工作區都有 dock，裡面有你已釘選的應用程式、所有正在運行的東西，還有一個應用程式按鈕，會開啟每個應用程式的格狀清單。`Super + Alt + Space` 和 Omarchy 選單裡的 _應用程式_ 也會開啟那個格狀清單。工作區是空的時候，dock 會留在外面，一旦工作區有了視窗，它就會隱藏起來，直到指標抵達它的邊緣。全螢幕視窗會把它完全隱藏。

![dock 顯示在兩個平鋪視窗上方，那兩個視窗是檔案管理程式和 Neovim](images/navigation-dock-windows.webp)

![應用程式格狀清單，有搜尋欄位和每個已安裝應用程式的圖示](images/navigation-apps-grid.webp)

| Do this | To |
| --- | --- |
| Click an app | 開啟它，或把它的視窗帶到前面。再點一次，在它的視窗之間輪流切換 |
| Middle-click an app | 開啟新視窗 |
| Right-click an app | 讓它留在 dock 裡、把它移出 dock，或結束它 |
| Drag an icon along the dock | 移動它。把正在運行的應用程式拖進其他應用程式之間，會讓它留在那裡 |
| Drag the apps button toward another edge of the screen | 把 dock 移到那裡 |
| Right-click the apps button | 設定 _Position_、_Layout_、_Visibility_ 和 _Background_ |
| Right-click an app on the grid, or press `Delete` | 解除安裝它 |

有幾個應用程式回應點擊的方式不一樣。Files 只會從你所在的工作區帶回一個視窗，不然就開啟新的視窗。Terminal 和 Agent 永遠都會啟動另一個視窗，不過最小化的視窗會先回來。你留在 dock 裡的應用程式，在它們沒有運行時會變淡。

應用程式按鈕的選單、Omarchy 選單裡的 _外觀_，以及終端機裡的命令，變更的都是相同的設定：

| Setting | What it does | In the Omarchy menu | From a terminal |
| --- | --- | --- | --- |
| _Position_ | 選擇 dock 位於螢幕哪一邊 | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | 設定[預設版面](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | 讓 dock 一直開著、讓第一個應用程式隱藏它，或讓它一直隱藏 | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | 讓圖示永遠保持 _Glassy_ 或 _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

除非你設定背景，不然圖示在空工作區上會直接裸露地站著，而一旦工作區有了視窗，它們就會站在玻璃質感的架子上，模糊背後的任何東西。

若要關閉 dock，使用 _Appearance > Dock > Visibility > Disable_ 或 `omarchy dock visibility off`。這樣它就只會在視窗最小化時出來，好讓你把那個視窗帶回來，除非該列有[視窗清單或選單列](09-the-top-bar.md#a-taskbar-or-a-menu-bar)。

### 桌面圖示

桌面剛來的時候是 bare 的。_外觀 > 桌面圖示_ 會把圖示放在它的左側或右側，給你的電腦、家目錄、文件、磁碟、網路、瀏覽器、終端機、設定和垃圾桶。連按兩下其中一個來開啟它。

若只要其中一些，就依序說出你想要的那些名稱：

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### 將視窗分組

群組是幾個視窗共用一個磚塊，就像分頁一樣。你使用 `Super + G` 來將視窗分組。一旦你進入群組，你在那個狀態下啟動的每個視窗都會屬於該群組。你可以使用 `Super + Ctrl + Arrow Left/Right` 在這些分組視窗之間移動，或使用 `Super + Alt + 1/2/3/4` 依序直接前往分組視窗。

你可以使用 `Super + Alt + G` 把視窗移出群組，或再次按下 `Super + G` 來拆解整個群組。最後，你可以使用 `Super + Alt + Arrows` 把群組外的視窗移進去。

### 將視窗彈出

你可以使用 `Super + O` 把視窗彈出它在工作區的分配。那會把它釘選為浮動視窗，無論你前往哪個工作區，它都會跟著你。非常適合影片播放器之類的東西。

![活動監視器彈出並浮動在兩個平鋪視窗上方](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊的全尺寸 scratchpad 工作區，會覆蓋在你目前所在的工作區上。你使用 `Super + S` 存取上面的東西，並使用 `Super + Alt + S` 把視窗放在那裡。

它很適合用於你想快速互動、又不必離開目前工作區的控制項或終端機。

### Quake 主控台

最後，有一個半高度的 Quake 主控台，會在你目前所在的工作區上方垂降下來。用 `Super + the key above Tab` 切換它（美式鍵盤配置上是 grave 鍵），並使用 `Super + Shift + the key above Tab` 把視窗放在那裡。

它第一次開啟時，會啟動一個終端機。如果你寧願讓你的預設 [agent](32-ai.md) 在那裡，就在 _Setup > Keyboard > Qconsole_ 底下選它。在這個設定存在之前安裝的機器，會留在 agent 上，直到你變更它為止。

當主控台只容納單一視窗時，它會以置中的面板垂降下來，而不是橫跨螢幕。在上面放第二個應用程式，它就會回到全寬度，這樣兩個應用程式才有空間並排坐好。

若要把視窗從 scratchpad 或主控台移走，就用像 `Super + Shift + 1` 這樣的快捷鍵，直接把它送到另一個工作區。

### 需要一點時間適應！

習慣像這樣瀏覽你的桌面需要一點時間，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗了！
