# 導覽

Omarchy 裡的一切都透過鍵盤完成——_一切！_ 系統剛啟動時，你光靠滑鼠真的什麼都做不了。但你可以按下 `Super + Space` 叫出 Omarchy Menu，從這裡你幾乎可以做任何事。

但 Omarchy 選單多數時候甚至不打算成為操作系統的主要方式。我們可以比那更快！所有最重要的應用程式都直接綁定到個別快速鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接一個地做，你就會看到 Hyprland 平鋪的魔法正在運作：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

你接著可以按下 `Super + J`，把它們上下堆疊，而不是並排：

 ![navigation-stacked](images/navigation-stacked.webp)

再按一次 `Super + J`，讓它們回到並排位置。然後在瀏覽器中試試 `Super + Shift + Arrow Right`，來交換視窗。

現在試試 `Super + Shift + T` 來啟動 Activity monitor。那會以浮動視窗出現，帶有一條可供拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都會有一條，無論它在哪裡。你可以用它的平鋪按鈕或 `Super + T` 將它平鋪（再按一次就會讓它再次浮動，因為平鋪視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理員。你將會有一個整齊的四格配置：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你用 `Super + Arrow` 在你想要啟用的視窗之間導覽。這會切換焦點，並將游標移到新應用程式的中央。在螢幕邊緣，它會繼續前往那一側的螢幕。

如果你按下 `Super + Shift + 2`，你會將目前聚焦的應用程式移到第二個工作區。`Super + Shift + 1` 會將它移回來。（而 `Super + Shift + Alt + 2` 會將目前聚焦的應用程式移到第二個工作區，但不切換到該工作區）。

使用多台螢幕時，每台螢幕都各自擁有 1 到 10 號工作區。`Super + 2` 會前往你所在螢幕的第二個工作區，每台螢幕的頂部列都顯示它自己的工作區以及它目前正在顯示的那一個。`Super + Tab` 會循環切換你所在螢幕上的工作區。`Super + Shift + Ctrl + Arrows` 會將你所在的視窗移到該方向的螢幕上，移到它正在顯示的工作區，而 `Super + Shift + Alt + Arrows` 會將你所在的工作區移到該方向的螢幕上，在那裡，如果該編號是空的，它就會取得相同的編號。螢幕在你拔掉它時會保留它的工作區：它們會加入另一台螢幕的工作區，編號排在它已經擁有的工作區之後，當螢幕回來時，則會回到它們舊的編號之下。

如果你按住 `Super` 並用滑鼠點擊一個視窗，你將能夠重新安排它的位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

你用 `Super + W` 或 `Super + Q` 關閉視窗（並用 `Ctrl + Alt + Delete` 關閉所有視窗）。

你也可以用 `Super + F` 全螢幕，甚至用 `Super + Alt + F` 只作全寬（保留頂部列），或用 `Super + Ctrl + F` 在視窗內全螢幕（很適合 YouTube！）。

### Dwindle 與捲動版面配置

Omarchy 的預設版面配置稱為 dwindle。它讓你在單一工作區上開啟的所有視窗隨時都保持可見，即使它必須把它們縮小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以選擇將工作區變為捲動版面配置，其中視窗並排排列，超出顯示器的可見邊緣。或者你可以讓它浮動，其中視窗自由重疊，並由你自己放置它們。

按下 `Super + L` 會將單一工作區變為浮動，再按一次會將它變為捲動，第三次按下則會讓它回到 dwindle。`Super + Alt + L` 會以相反的方向依序切換它們。一個本來就浮動的視窗——一個你用 `Super + T` 彈出的視窗，或一個總是以浮動方式開啟的應用程式——當工作區回到平鋪時，仍會保持浮動。頂部列會以其版面配置標記你所在的工作區：方形代表 dwindle，三角形代表浮動，圓形代表捲動。點擊該標記也會循環切換版面配置，擁有顯示鍵的筆記型電腦上的顯示鍵也是如此。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

這項選擇是依每個工作區而定的，而且會保留下來。所以你可以讓工作區 1 保持 dwindle 來瀏覽，工作區 2 保持捲動來寫程式，它們在重新啟動後還會以那種方式回來。

如果你希望使用捲動版面配置作為預設，你可以在 `~/.config/hypr/looknfeel.lua` 中這樣設定：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮動工作區

浮動工作區的運作方式就像傳統桌面：視窗重疊，你自己移動和調整它們的大小。每個視窗都有一條採用你主題顏色的標題列，帶有最小化、最大化、平鋪和關閉按鈕。`Super + M` 也會最小化聚焦的視窗。最小化的視窗會在 dock 中等待；點擊它的應用程式就能把它帶回來。點擊一個視窗，把它帶到前面。從任何邊緣或角落調整它的大小。雙擊標題列，在保持頂部列可見的同時最大化視窗，再雙擊一次則讓它回復舊的大小。Chrome 和其他以 Chromium 為基礎的瀏覽器、Disks 和 Document Viewer 會跳過標題列，改用它們自己的標頭；`Super + Alt + F` 會最大化它們，`Super + M` 會最小化它們。

每個工作區都有一條 dock，裡面有你釘選的應用程式、所有正在執行的應用程式，以及 apps 按鈕後面一個包含每個應用程式的格子，`Super + Alt + Space` 和 Omarchy 選單中的 _Apps_ 也會開啟它。在格子上的應用程式上按右鍵，或按下 `Delete`，即可解除安裝它。點擊一個應用程式來開啟它，或將它的視窗帶到前面；再次點擊則循環切換它的視窗。Files 只會從你所在的工作區帶回一個視窗，否則會開啟一個新的視窗，而 Terminal 和 Agent 總是會啟動另一個，不過最小化的視窗會先回來。以滑鼠中鍵點擊會開啟新視窗。沿著 dock 拖曳圖示來移動它；將一個正在執行的應用程式拖曳到其他應用程式之中，會讓它保留在那裡。按右鍵將一個應用程式保留在 dock 中、將它從中移除，或結束它。當工作區是空的時，dock 會保持在外，一旦工作區有了視窗，它就會隱藏，直到指標到達它的邊緣。全螢幕視窗則會將它完全隱藏。將 apps 按鈕朝螢幕的另一個邊緣拖曳，即可將 dock 移到那裡。在它上面按右鍵，選擇 _Position_ 來挑選一個邊緣，選擇 _Layout_ 來設定預設版面配置，如同 _Appearance > Workspace Layout_ 所做的那樣，以及選擇 _Visibility_ 來讓 dock 始終開啟、讓第一個應用程式將它隱藏，或讓它始終隱藏。`omarchy dock visibility always` 會從終端機設定這一點。這些圖示在空白工作區上會單獨站立，而一旦工作區有了視窗，它們就會站在一層玻璃質感的層架上，該層架會模糊它後面的任何東西；同一個選單中的 _Background_ 則會改為讓它們始終保持 _Glassy_ 或 _Clear_，如同 _Appearance > Dock > Dock Background_ 和 `omarchy dock background glassy` 所做的那樣。位置也在 _Appearance > Dock > Dock Position_ 之下，`omarchy dock position left` 會從終端機設定它。你保留在 dock 中的應用程式在它們沒有執行時會變淡。要關閉 dock，請使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新的工作區，以及任何你尚未以 `Super + L` 賦予其自身版面配置的工作區，都會使用預設版面配置。變更預設會將每一個沒有視窗的工作區重設為該版面配置，而有視窗在其上的工作區則會保留它所擁有的版面配置。一個最小化到 dock 的視窗仍然算作它所離開的工作區上的一個視窗。在 _Appearance > Workspace Layout_ 之下挑選它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 會從終端機設定它。

### 將視窗分組

視窗可以使用 `Super + G` 來分組。一旦你進入一個群組，在該群組啟用期間你啟動的每個視窗都將屬於該群組。你可以使用 `Super + Ctrl + Arrow Left/Right` 在這些分組的視窗之間移動，或使用 `Super + Alt + 1/2/3/4` 依順序直接前往分組的視窗。

你可以用 `Super + Alt + G` 將一個視窗移出該群組，或者再次按下 `Super + G` 來拆解整個群組。最後，你可以用 `Super + Alt + Arrows` 將群組外的視窗移入其中。

### 彈出視窗

你可以用 `Super + O` 將一個視窗彈出它的工作區配置。那會將它釘選為一個浮動視窗，無論你前往哪個工作區，它都會跟著你。非常適合影片播放器之類的東西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊的全尺寸 scratchpad 工作區，它會覆蓋你目前所在的任何工作區。你使用 `Super + S` 來存取上面的內容，你使用 `Super + Alt + S` 將視窗放在那裡。

它很適合用於你想要在不離開目前工作區的情況下快速互動的控制項或終端機。

### Quake 主控台

最後，有一個半高式的 Quake 主控台，它會在你目前所在的任何工作區上降下來。用 `Super + the key above Tab`（在美式版面配置上為 grave）切換它，並使用 `Super + Shift + the key above Tab` 將視窗放在那裡。

它第一次開啟時，會啟動你預設的 agent，或者，如果你還沒有選擇任何一個，它會要求你挑選一個。當主控台只容納單一視窗時，它會以居中的面板形式降下來，而不是橫跨整個螢幕。在上面放第二個應用程式，它就會回到全寬，讓這兩個應用程式有空間並排放置。

若要將視窗從 scratchpad 或主控台移出，請使用像 `Super + Shift + 1` 這樣的操作，將它直接送到另一個工作區。

### 這需要一點時間來習慣！

習慣以這種方式導覽你的桌面需要一點時間，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗了！
