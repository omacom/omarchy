# 導覽

在 Omarchy 裡，一切都要靠鍵盤完成 — _一切都是！_ 系統首次啟動時，你會看到一個空的工作區，只有頂部列和 Dock，你可以點選 Dock 裡的應用程式，或頂部列上的 Omarchy 標誌。不過最快的方法是按下 `Super + Space` 叫出 Omarchy 選單，從這裡你幾乎能做所有事情。

但 Omarchy 選單本來就不是要讓你大多數時候都靠它來操作系統。我們還可以更快！所有最重要的應用程式都直接綁定到各自的快捷鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接一個啟動，你就會看到 Hyprland 平鋪功能的魔力：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

接著你可以按下 `Super + J`，讓它們上下堆疊，而不是並排顯示：

 ![navigation-stacked](images/navigation-stacked.webp)

再按一次 `Super + J`，就會讓它們回到並排的位置。然後在瀏覽器裡試試 `Super + Shift + Arrow Right` 來交換視窗。

現在試著按下 `Super + Shift + T` 啟動 Activity monitor。它會以浮動視窗出現，帶有一條可以拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都會有這樣一條，無論它在哪裡。你可以用它的平鋪按鈕或 `Super + T` 把它平鋪（再按一次就會讓它恢復浮動，因為平鋪的視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理員。你就會得到一個整齊的四分割畫面：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你可以用 `Super + Arrow` 在想啟用的視窗之間導覽。這會切換焦點，並把游標移到新應用程式的中央。在螢幕邊緣，它會繼續移到那一側的顯示器。

如果你按下 `Super + Shift + 2`，就會把目前焦點所在的應用程式移到第二個工作區。`Super + Shift + 1` 會把它移回來。（而 `Super + Shift + Alt + 2` 會把目前焦點所在的應用程式移到第二個工作區，但不會切換過去）。

有多台顯示器時，每台顯示器都有自己專屬的 1 到 10 號工作區。`Super + 2` 會前往你所在顯示器的第二個工作區，而且每台顯示器的頂部列都會顯示它自己的工作區，以及它目前顯示的是哪一個。`Super + Tab` 會循環切換你所在顯示器上的工作區。`Super + Shift + Ctrl + Arrows` 會把你所在的視窗移到該方向的顯示器上，進入它目前顯示的工作區，而 `Super + Shift + Alt + Arrows` 會把你所在的工作區移到該方向的顯示器上，並在那裡佔用相同編號（如果該編號空著的話）。顯示器拔除時，它的工作區會保留下來：它們會加入另一台螢幕的工作區，編號接在它原有工作區之後，等顯示器重新接回時，就會恢復成原來的編號。

如果你按住 `Super` 並用滑鼠點選視窗，就能重新安排它的位置。如果你按住 `Super` 並使用滑鼠右鍵，就能自由調整視窗大小。

你可以用 `Super + W` 或 `Super + Q` 關閉視窗（並用 `Ctrl + Alt + Delete` 關閉所有視窗）。

你也可以用 `Super + F` 切換為全螢幕，甚至可以用 `Super + Alt + F` 只切換為全寬（保留頂部列），或是用 `Super + Ctrl + F` 在視窗內全螢幕（看 YouTube 時很好用！）。

### Dwindle 與捲動版面配置

Omarchy 的預設版面配置叫做 dwindle。它會讓你在同一個工作區開啟的所有視窗隨時都看得到，就算得把它們縮小也一樣。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以選擇把工作區改成捲動版面配置，讓視窗並排排列，一路排到顯示畫面可見邊緣之外。或者你也可以把它改成浮動模式，讓視窗自由重疊，由你自己擺放它們。

按下 `Super + L` 會把單一工作區變成浮動模式，再按一次會變成捲動模式，第三次按下則回到 dwindle。`Super + Alt + L` 則會沿著相反方向循環切換。本身就浮動的視窗 — 你用 `Super + T` 彈出的視窗，或總是以浮動方式開啟的應用程式 — 在工作區回到平鋪模式時仍會保持浮動。頂部列會用標記表示你所在工作區的版面配置：正方形代表 dwindle，三角形代表浮動，圓形代表捲動。點選該標記也會循環切換版面配置，配備顯示鍵的筆記型電腦按該鍵也是如此。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

這項選擇以工作區為單位，而且會保留下來。所以你可以讓工作區 1 用 dwindle 瀏覽網頁，工作區 2 用捲動模式寫程式，重新啟動後它們仍會以該模式回來。

如果你想把捲動版面配置當作預設，可以在 `~/.config/hypr/looknfeel.lua` 中這樣設定：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮動工作區

浮動工作區的運作方式就跟傳統桌面一樣：視窗互相重疊，由你自己移動和調整大小。每個視窗都會有一條配色跟隨你佈景主題的標題列，上面有最小化、最大化、平鋪和關閉按鈕。`Super + M` 也會最小化目前焦點所在的視窗。最小化的視窗會在 Dock 裡等待；點選它的應用程式就能把它叫回來。點選視窗就能把它帶到最前面。從任何一條邊或任一個角都能調整它的大小。在標題列上按兩下可以最大化視窗，同時保留頂部列可見，再按兩下就會恢復原來的大小。Chrome 和其他以 Chromium 為基礎的瀏覽器也會有相同的標題列，因為 Omarchy 將它們設定為使用系統標題列。你切換回使用自身邊框的瀏覽器，會略過這條標題列，改用它自己的標頭列；`Super + Alt + F` 會將它最大化，`Super + M` 會將它最小化。

每個工作區都有一個 Dock，裡面有你釘選的應用程式、所有正在執行中的應用程式，以及應用程式按鈕後面收納著每個應用程式的網格，而 `Super + Alt + Space` 和 Omarchy 選單裡的 _Apps_ 也能開啟該網格。在網格上對一個應用程式按滑鼠右鍵，或按下 `Delete`，就能將它解除安裝。點選應用程式可開啟它，或將其視窗帶到最前面；再次點選則可在它的視窗之間循環切換。Files 只會從你所在的工作區帶回一個視窗，否則會開啟新視窗，而 Terminal 和 Agent 則總會再啟動一個，不過最小化的視窗會優先回來。按滑鼠中鍵會開啟新視窗。沿著 Dock 拖曳圖示就能移動它；把一個執行中的應用程式拖進其他應用程式之間，就會讓它留在那裡。按滑鼠右鍵可把應用程式留在 Dock 裡、把它移出 Dock，或結束它。工作區空白時，Dock 會保持顯示，一旦工作區有了視窗，它就會隱藏起來，直到指標抵達它的邊緣。全螢幕視窗則會讓它完全隱藏。把應用程式按鈕拖向螢幕的另一條邊，就能把 Dock 移到那裡。對它按滑鼠右鍵使用 _Position_ 選擇一條邊，使用 _Layout_ 設定預設版面配置，效果如同 _Appearance > Workspace Layout_，而使用 _Visibility_ 可讓 Dock 永遠顯示、在第一個應用程式出現時將它隱藏，或讓它永遠隱藏。在終端機裡執行 `omarchy dock visibility always` 也能設定該項。工作區空白時，圖示會直接獨立呈現，工作區有了視窗後，它們則會站在一片玻璃般的層架上，讓它們後面的內容變得模糊；同一個選單裡的 _Background_ 則可改為讓它們始終保持 _Glassy_ 或 _Clear_，效果如同 _Appearance > Dock > Dock Background_ 以及 `omarchy dock background glassy`。位置也能在 _Appearance > Dock > Dock Position_ 中設定，在終端機裡執行 `omarchy dock position left` 也能設定。你留在 Dock 裡的應用程式在未執行時會變得暗淡。若要關閉 Dock，使用 _Appearance > Dock > Dock Visibility > Disable Dock_，或執行 `omarchy dock visibility off`。

新的工作區，以及任何你沒有用 `Super + L` 為其指定專屬版面配置的工作區，都使用預設版面配置。變更預設版面配置，會把每個沒有視窗的工作區重設為該配置，而已有視窗的工作區則保留它目前的版面配置。最小化到 Dock 的視窗，仍算作其原來工作區上的視窗。在 _Appearance > Workspace Layout_ 底下選擇：Tiling、Floating 或 Scrolling。在終端機裡執行 `omarchy hyprland workspace layout default scrolling` 也能設定。

### 視窗分組

用 `Super + G` 可以把視窗分組。進入分組後，你在這種狀態下啟動的每個視窗都會屬於該群組。你可以用 `Super + Ctrl + Arrow Left/Right` 在這些分組視窗之間移動，或用 `Super + Alt + 1/2/3/4` 按順序直接前往分組視窗。

你可以用 `Super + Alt + G` 把視窗移出群組，或再按一次 `Super + G` 把整個群組解散。最後，你可以用 `Super + Alt + Arrows` 把群組外的視窗移入群組。

### 彈出視窗

你可以用 `Super + O` 把視窗從其工作區配置中彈出。那會把它釘選為浮動視窗，無論你前往哪個工作區都會跟著你。很適合影片播放器之類的應用程式。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊的全尺寸 Scratchpad 工作區，會覆蓋在你目前所在的工作區之上。用 `Super + S` 可存取裡面的內容，用 `Super + Alt + S` 可把視窗放進去。

它很適合放置你想快速互動，又不想離開目前工作區的控制項或一個終端機。

### Quake 控制台

最後，還有一個半高高度的 Quake 控制台，會在你目前所在的工作區之上下拉。用 `Super + the key above Tab`（在美式鍵盤配置上為 grave 鍵）切換它，用 `Super + Shift + the key above Tab` 把視窗放進去。

第一次開啟時，它會啟動你的預設 agent，或如果你還沒選擇，會要求你挑選一個。當控制台只有一個視窗時，它會以置中的面板下拉，而不是橫跨整個螢幕。把第二個應用程式放進去，它就會回到全寬，這樣兩個程式就有空間並排了。

若要把視窗移出 scratchpad 或控制台，直接用像 `Super + Shift + 1` 這樣的快捷鍵把它送到另一個工作區。

### 需要一點時間習慣！

這樣子導覽你的桌面需要一點時間習慣，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗了！
