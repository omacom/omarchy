# 導覽

Omarchy 裡的一切都透過鍵盤進行——_一切！_系統第一次啟動時，你真的沒辦法只靠滑鼠做任何事。但你可以按下 `Super + Space` 叫出 Omarchy Menu，從這裡你幾乎可以做所有事。

但 Omarchy 選單甚至不是設計來讓你大部分時間用它操作系統的。我們可以比那更快！所有最重要的應用程式都直接綁定到個別的快捷鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接一個執行，你就會看到 Hyprland 平鋪的魔法正在運作：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

接著你可以按下 `Super + J`，讓它們上下堆疊，而不是並排：

 ![navigation-stacked](images/navigation-stacked.webp)

再按一次 `Super + J`，讓它們回到並排的位置。接著在瀏覽器中試試 `Super + Shift + Arrow Right`，交換視窗位置。

現在試試 `Super + Shift + T` 啟動 Activity 監視器。它會以浮動視窗出現，帶有可拖曳的標題列，以及最小化、最大化和關閉按鈕。每個浮動視窗都有一個，無論它在哪裡。你可以用 `Super + T` 把它改為平鋪（再按一次則讓它再次浮動）。現在按下 `Super + Shift + F` 開啟檔案管理程式。你會有一個整齊的四格配置：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你用 `Super + Arrow` 在你想要啟用的視窗之間導覽。這會切換焦點，並將游標移到新應用程式的中央。在螢幕邊緣時，它會繼續前往那一側的螢幕。

如果你按下 `Super + Shift + 2`，你會把目前聚焦的應用程式移到第二個工作區。`Super + Shift + 1` 會把它移回來。（而且 `Super + Shift + Alt + 2` 會把目前聚焦的應用程式移到第二個工作區，但不會切換到該工作區）。

有多個螢幕時，每個螢幕都有自己獨立的 1 到 10 號工作區。`Super + 2` 會前往你所在螢幕的第二個工作區，而且每個螢幕的頂部列都會顯示它自己的工作區和目前顯示的那個。`Super + Tab` 會在你所在螢幕的工作區之間循環切換。`Super + Shift + Ctrl + Arrows` 會把你所在的視窗移到該方向的螢幕上、放到該螢幕正在顯示的工作區，而 `Super + Shift + Alt + Arrows` 會把你所在的工作區移到該方向的螢幕上，若該編號空著，便在那裡沿用相同編號。螢幕拔除時會保留它的工作區：它們會併入另一個螢幕，編排在該螢幕已有工作區之後的編號，螢幕回來時則回到它們原來的編號底下。

如果你按住 `Super` 並用滑鼠點擊視窗，你就能重新安排它的所在位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

你用 `Super + W` 或 `Super + Q` 關閉視窗（並用 `Ctrl + Alt + Delete` 關閉所有視窗）。

你也可以用 `Super + F` 進入全螢幕，甚至用 `Super + Alt + F` 只進入全寬模式（保留頂部列），或用 `Super + Ctrl + F` 在視窗內進入全螢幕（很適合 YouTube！）。

### Dwindle 與捲動版面配置

Omarchy 的預設版面配置稱為 dwindle。它讓你在單一工作區上開啟的所有視窗始終可見，即使必須把它們縮小也一樣。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以選擇將工作區變成捲動版面配置，讓視窗並排排列，延伸到顯示器可見邊緣之外。或者你可以讓它浮動，讓視窗自由重疊，並由你自己擺放它們。

按下 `Super + L` 會將單一工作區變成浮動，再按一次會變成捲動，第三次按下則回到 dwindle。`Super + Alt + L` 會以相反方向依序切換。本來就是浮動的視窗——你用 `Super + T` 彈出的視窗，或總是以浮動方式開啟的應用程式——在工作區回到平鋪時仍會保持浮動。頂部列會用版面配置標記你所在的工作區：正方形代表 dwindle，三角形代表浮動，圓形代表捲動。點擊該標記也可以循環切換版面配置，有顯示鍵的筆記型電腦也可以用該鍵切換。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

此選擇是依工作區分別設定的，而且會持續保留。所以你可以讓工作區 1 維持 dwindle 用於瀏覽，讓工作區 2 維持捲動用於寫程式，重新啟動後它們也會以該方式回來。

如果你希望使用捲動版面配置作為預設，你可以在 `~/.config/hypr/looknfeel.lua` 中設定：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮動工作區

浮動工作區的運作方式就像傳統桌面：視窗重疊，而且你自行移動和調整它們的大小。每個視窗都有一個以你的主題顏色顯示的標題列，帶有最小化、最大化和關閉按鈕。`Super + M` 也會最小化聚焦的視窗。最小化的視窗會在 Dock 中等待；點擊它的應用程式即可將它帶回來。點擊視窗即可將它帶到前方。從任何邊緣或角落調整它的大小。雙擊標題列可最大化視窗，同時保持頂部列可見，再雙擊一次則恢復它原本的大小。Chrome 和其他以 Chromium 為基礎的瀏覽器、Disks 以及 Document Viewer 會跳過標題列，改用它們自己的標頭；用 `Super + Alt + F` 最大化它們，並用 `Super + M` 最小化它們。

每個工作區都有一個 Dock，裡面有你已釘選的應用程式、所有正在執行的應用程式，以及位於應用程式按鈕後面的所有應用程式網格，`Super + Alt + Space` 和 Omarchy 選單中的 _Apps_ 也會開啟它。在網格上對應用程式按右鍵，或按下 `Delete`，即可解除安裝它。點擊應用程式即可開啟它，或將它的視窗帶到前方；再次點擊則依序切換它的視窗。Files 只會從你所在的工作區帶回一個視窗，否則會開啟一個新視窗，而 Terminal 和 Agent 總是會啟動另一個，不過最小化的視窗會先回來。中鍵點擊會開啟新視窗。沿著 Dock 拖曳圖示即可移動它；將正在執行的應用程式拖曳到其他應用程式之間會讓它留在那裡。按右鍵可將應用程式保留在 Dock 中、將它從 Dock 移除，或結束它。當工作區是空的時，Dock 會保持顯示，一旦工作區有了視窗，它就會隱藏，直到指標到達它的邊緣。全螢幕視窗會讓它完全隱藏。將應用程式按鈕朝螢幕的另一個邊緣拖曳，即可將 Dock 移到那裡。對它按右鍵可選擇 _Position_ 來選擇邊緣，選擇 _Layout_ 來像 _Appearance > Workspace Layout_ 那樣設定預設版面配置，以及選擇 _Visibility_ 來讓 Dock 始終開啟、讓第一個應用程式隱藏它，或讓它始終隱藏。`omarchy dock visibility always` 可從終端機設定該選項。位置也可在 _Appearance > Dock > Dock Position_ 下找到，而且 `omarchy dock position left` 可從終端機設定它。你保留在 Dock 中的應用程式在未執行時會變淡。若要讓 Dock 只保留在浮動工作區中，請使用 _Appearance > Dock > Dock Only on Floating_ 或 `omarchy dock tiling off`。

新工作區，以及任何尚未用 `Super + L` 賦予自己版面配置的工作區，都會使用預設版面配置。變更預設值會將每個沒有視窗的工作區重設為該預設值，而有視窗的工作區則會保留它現有的版面配置。最小化到 Dock 的視窗仍會計為它所離開工作區上的一個視窗。在 _Appearance > Workspace Layout_ 下選擇它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可從終端機設定它。

### 將視窗分組

可以使用 `Super + G` 將視窗分組。一旦你進入一個群組，在該群組啟用時啟動的每個視窗都會屬於該群組。你可以使用 `Super + Ctrl + Arrow Left/Right` 在這些已分組的視窗之間移動，或使用 `Super + Alt + 1/2/3/4` 直接按順序前往已分組的視窗。

你可以用 `Super + Alt + G` 將一個視窗移出分組，或再次按下 `Super + G` 拆散整個群組。最後，你可以用 `Super + Alt + Arrows` 將群組外的視窗移入群組。

### 彈出視窗

你可以用 `Super + O` 將視窗彈出它的工作區分配。這會將它釘選為浮動視窗，跟著你到你前往的任何工作區。非常適合影片播放器之類的應用程式。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### 暫存工作區

有一個特殊的全尺寸暫存工作區，會覆蓋你目前所在的任何工作區。你用 `Super + S` 存取上面的內容，並用 `Super + Alt + S` 把視窗放在那裡。

它非常適合用於你想快速互動、卻不想離開目前工作區的控制項或終端機。

### Quake 主控台

最後，有一個半高式的 Quake 主控台，會在你目前所在的工作區上方滑下來。用 `Super + the key above Tab` 切換它（美式鍵盤配置上是 grave），並用 `Super + Shift + the key above Tab` 把視窗放在那裡。

第一次開啟時，它會啟動你的預設 agent，或如果你尚未選擇一個，它會要求你選擇一個。當主控台只容納單一視窗時，它會以置中面板的形式滑下來，而不是橫跨整個螢幕。在上面放第二個應用程式，它就會回到全寬，這樣兩者就有空間並排放置。

若要將視窗移出暫存工作區或主控台，請用像 `Super + Shift + 1` 這樣的組合直接將它傳送到另一個工作區。

### 需要一點時間適應！

適應像這樣在桌面上導覽需要一點時間，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗！
