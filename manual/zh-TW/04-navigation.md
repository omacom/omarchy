# 導覽

Omarchy 裡的一切都透過鍵盤完成——_一切事情_！系統剛啟動時，你光靠滑鼠真的什麼都做不了。但你可以按下 `Super + Space` 叫出 Omarchy 選單，從這裡你幾乎什麼都能做。

但 Omarchy 選單本來就不是用來當作大部分時間操作系統的主要方式。我們可以比那更快！所有最重要的應用程式都直接綁定到各自的快捷鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接著一個啟動，你就會看到 Hyprland 平鋪的魔法實際運作：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

接著你可以按下 `Super + J`，讓它們上下堆疊，而不是左右並排：

 ![navigation-stacked](images/navigation-stacked.webp)

再按一次 `Super + J`，讓它們回到左右並排的位置。接著在瀏覽器中試試 `Super + Shift + Arrow Right`，交換這些視窗。

現在試試 `Super + Shift + T` 啟動 Activity monitor。它會以浮動視窗出現，帶有可供拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都有一個，不管它在哪裡。你可以用它的平鋪按鈕或 `Super + T` 將它平鋪（再按一次就會讓它再次浮動，因為平鋪視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理器。你會得到一套整齊的四格配置：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你可以用 `Super + Arrow` 在想要啟用的視窗之間導覽。這會切換焦點，並把游標移到新應用程式的中央。在螢幕邊緣時，它會繼續前往那一側的螢幕。

如果你按下 `Super + Shift + 2`，你會把目前聚焦的應用程式移到第二個工作區。`Super + Shift + 1` 會把它移回來。（而 `Super + Shift + Alt + 2` 會把目前聚焦的應用程式移到第二個工作區，但不會切換過去。）

當你有多台螢幕時，每台螢幕都有各自的 1 到 10 號工作區。`Super + 2` 會前往你所在螢幕的第二個工作區，每台螢幕的頂部列都會顯示它自己的工作區以及目前正在顯示的那一個。`Super + Tab` 會在你所在螢幕的工作區之間循環切換。`Super + Shift + Ctrl + Arrows` 會把你所在的視窗移到該方向的螢幕上，放到它正在顯示的工作區，而 `Super + Shift + Alt + Arrows` 會把你所在的工作區移到該方向的螢幕上，如果該編號是空的，它在那裡就會取得相同的編號。當你拔掉一台螢幕時，它會保留它的工作區：它們會加入另一台螢幕的工作區，編號排在它已經有的工作區之後，等螢幕回來時，再回到它們原來的編號之下。

如果你按住 `Super` 並用滑鼠點選一個視窗，你就能重新安排它所在的位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

你可以用 `Super + W` 或 `Super + Q` 關閉視窗（並用 `Ctrl + Alt + Delete` 關閉所有視窗）。

你也可以用 `Super + F` 進入全螢幕，甚至可以用 `Super + Alt + F` 只進入全寬模式（保留頂部列），或用 `Super + Ctrl + F` 在視窗內進入全螢幕（很適合 YouTube！）。

### Dwindle 與捲動版面配置

Omarchy 的預設版面配置稱為 dwindle。它讓你在單一工作區開啟的所有視窗隨時都保持可見，即使它必須把視窗縮小。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以選擇把工作區轉成捲動版面配置，讓視窗左右並排排列，延伸到顯示器可見邊緣之外。或者你可以讓它浮動，讓視窗自由重疊，由你自己放置它們。

按下 `Super + L` 會讓單一工作區變成浮動，再按一次會讓它變成捲動，第三次按下會讓它回到 dwindle。`Super + Alt + L` 會以相反方向依序切換。一個本來就會浮動的視窗——你用 `Super + T` 彈出的視窗，或永遠以浮動方式開啟的應用程式——在工作區回到平鋪時仍會保持浮動。頂部列會用它的版面配置標示你所在的工作區：正方形代表 dwindle，三角形代表浮動，圓形代表捲動。點擊該標示也會循環切換版面配置，有顯示鍵的筆記型電腦上的該按鍵也會這樣做。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

這個選擇是依工作區分別設定的，而且會保留下來。所以你可以讓工作區 1 保持 dwindle 用來瀏覽，讓工作區 2 保持捲動用來寫程式，它們在重新啟動後也會以這種方式回來。

如果你想把捲動版面配置當成預設，你可以在 `~/.config/hypr/looknfeel.lua` 裡這樣設定：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮動工作區

浮動工作區的運作方式就像傳統桌面：視窗重疊，由你自己移動和調整大小。每個視窗都有一個採用你主題顏色的標題列，帶有最小化、最大化、平鋪和關閉按鈕。`Super + M` 也會最小化聚焦的視窗。最小化的視窗會在 Dock 裡等待；點擊它的應用程式就能把它帶回來。點擊一個視窗就能把它帶到前面。從任何邊緣或角落調整它的大小。雙擊標題列可最大化視窗，同時保持頂部列可見，再雙擊一次可恢復它原來的大小。Chrome 和其他以 Chromium 為基礎的瀏覽器、Disks 和 Document Viewer 會跳過標題列，改用它們自己的標頭；`Super + Alt + F` 會最大化它們，`Super + M` 會最小化它們。

每個工作區都有一個 Dock，裡面有你釘選的應用程式、所有正在執行的應用程式，以及在應用程式按鈕後面的每個應用程式網格，`Super + Alt + Space` 和 Omarchy 選單裡的 _Apps_ 也會開啟它。在網格上對應用程式按右鍵，或按下 `Delete`，就能解除安裝它。點擊應用程式來開啟它，或把它的視窗帶到前面；再點擊一次可在它的視窗之間循環切換。Files 只會把你所在工作區的視窗帶回來，否則會開啟一個新的，而 Terminal 和 Agent 永遠會再啟動一個，不過最小化的視窗會先回來。中鍵點擊會開啟新視窗。沿著 Dock 拖曳圖示來移動它；把一個執行中的應用程式拖到其他應用程式之間會讓它留在那裡。按右鍵可把應用程式留在 Dock 裡、把它移出，或結束它。工作區空白時 Dock 會保持顯示，一旦工作區有視窗，它就會隱藏，直到指標到達它的邊緣。全螢幕視窗會讓它完全隱藏。把應用程式按鈕往螢幕的另一邊拖曳，就能把 Dock 移到那裡。對它按右鍵可使用 _Position_ 來選擇邊緣、使用 _Layout_ 來像 _Appearance > Workspace Layout_ 一樣設定預設版面配置，以及使用 _Visibility_ 來讓 Dock 保持開啟、讓第一個應用程式隱藏它，或讓它保持隱藏。`omarchy dock visibility always` 可從終端機設定這一點。位置也位於 _Appearance > Dock > Dock Position_ 之下，`omarchy dock position left` 可從終端機設定它。你留在 Dock 裡的應用程式在未執行時會變淡。若要讓 Dock 只保留在浮動工作區，請使用 _Appearance > Dock > Dock Only on Floating_ 或 `omarchy dock tiling off`。

新的工作區，以及任何你尚未用 `Super + L` 給它自己版面配置的工作區，都會使用預設版面配置。更改預設值會把每個沒有視窗的工作區重設為該預設值，而有視窗的工作區會保留它現有的版面配置。最小化到 Dock 的視窗仍算作它所離開工作區上的一個視窗。在 _Appearance > Workspace Layout_ 之下選擇它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可從終端機設定它。

### 將視窗分組

視窗可以用 `Super + G` 分組。一旦你進入一個群組，在該群組啟用期間你啟動的每個視窗都會屬於該群組。你可以用 `Super + Ctrl + Arrow Left/Right` 在這些已分組的視窗之間移動，或用 `Super + Alt + 1/2/3/4` 按順序直接前往已分組的視窗。

你可以用 `Super + Alt + G` 把一個視窗移出群組，或再按一次 `Super + G` 拆散整個群組。最後，你可以用 `Super + Alt + Arrows` 把群組外的視窗移進群組裡。

### 彈出視窗

你可以用 `Super + O` 把一個視窗從它的工作區配置中彈出。那會把它釘選為浮動視窗，無論你前往哪個工作區它都會跟著你。非常適合影片播放器之類的東西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊全尺寸的 scratchpad 工作區，會覆蓋在你目前所在的任何工作區之上。你用 `Super + S` 存取它上面的東西，並用 `Super + Alt + S` 把視窗放到那裡。

它很適合用在你想快速互動、又不想離開目前工作區的控制項或終端機上。

### Quake 主控台

最後，有一個半高 Quake 主控台，會從你目前所在工作區的上方降下來。用 `Super + Tab 上方的按鍵`（美式鍵盤配置上的 grave）切換它，並用 `Super + Shift + Tab 上方的按鍵` 把視窗放到那裡。

它第一次開啟時，會啟動你的預設 agent，或如果你尚未選擇一個，會要求你挑選一個。當主控台只有單一視窗時，它會以置中的面板降下來，而不是橫跨螢幕。在上面放第二個應用程式，它就會回到全寬，這樣兩個應用程式就有空間左右並排。

若要把視窗移出 scratchpad 或主控台，請用像 `Super + Shift + 1` 這樣的快捷鍵直接把它送到另一個工作區。

### 需要一點時間適應！

習慣像這樣導覽你的桌面需要一點時間，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗了！
