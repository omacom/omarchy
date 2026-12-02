# 導覽

在 Omarchy 裡，所有事情都靠鍵盤完成——_一切！_ 系統剛啟動時，你真的光靠滑鼠什麼都做不了。但你可以按下 `Super + Space` 叫出 Omarchy Menu，從這裡你幾乎什麼都能做。

不過，Omarchy 選單多數時候甚至不是設計來當作操作系統的主要方式。我們可以比那更快！所有最重要的應用程式都直接綁定到個別快捷鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接著一個啟動，你就會看到 Hyprland 平鋪的魔法實際運作：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

然後你可以按下 `Super + J`，讓它們上下堆疊，而不是並排：

 ![navigation-stacked](images/navigation-stacked.webp)

再次按下 `Super + J`，讓它們回到並排位置。接著在瀏覽器中試試 `Super + Shift + Arrow Right`，交換這兩個視窗。

現在試試 `Super + Shift + T` 啟動 Activity 監視器。它會以浮動視窗出現，帶有可供拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都有一個，無論它在哪裡。你可以用它的平鋪按鈕或 `Super + T` 將它平鋪（再按一次就會讓它再次浮動，因為平鋪視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理員。你將會有一個整齊的四格配置：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你用 `Super + Arrow` 在想要啟用的視窗之間導覽。這會切換焦點，並將游標移到新應用程式的中央。在螢幕邊緣時，它會繼續前往那一側的螢幕。

如果你按下 `Super + Shift + 2`，你會將目前聚焦的應用程式移到第二個工作區。`Super + Shift + 1` 會將它移回來。（而 `Super + Shift + Alt + 2` 會將目前聚焦的應用程式移到第二個工作區，但不會切換過去）。

有多個螢幕時，每個螢幕都有自己專屬的 1 到 10 號工作區。`Super + 2` 會前往你所在螢幕的第二個工作區，每個螢幕的頂部列都會顯示它自己的工作區，以及它正在顯示的那一個。`Super + Tab` 會在你所在螢幕的工作區之間循環切換。`Super + Shift + Ctrl + Arrows` 會將你所在的視窗移到那個方向的螢幕，放到它正在顯示的工作區上，而 `Super + Shift + Alt + Arrows` 會將你所在的工作區移到那個方向的螢幕，在那裡，如果該編號空著，它就會使用相同的編號。當你拔掉一個螢幕時，它會保留它的工作區：它們會加入另一個螢幕的工作區，編號接在它已有的工作區之後，當螢幕回來時，它們就會回到舊編號之下。

如果你按住 `Super` 並用滑鼠點按視窗，你就能重新安排它的位置。如果你按住 `Super` 並使用滑鼠右鍵，你就能自由調整視窗大小。

你用 `Super + W` 或 `Super + Q` 關閉視窗（並用 `Ctrl + Alt + Delete` 關閉所有視窗）。

你也可以用 `Super + F` 進入全螢幕，甚至用 `Super + Alt + F` 只進入全寬（保留頂部列），或用 `Super + Ctrl + F` 在視窗內全螢幕（很適合 YouTube！）。

### Dwindle 與滾動式版面配置

Omarchy 的預設版面配置叫做 dwindle。它會讓你在單一工作區上開啟的所有視窗始終可見，即使必須將它們縮小也一樣。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以選擇將工作區改為滾動式版面配置，讓視窗並排排列，超出顯示器的可見邊緣。或者你可以將它設為浮動式，讓視窗自由重疊，由你自己放置它們。

按下 `Super + L` 會將單一工作區變為浮動式，再按一次會變為滾動式，第三次按下則會回到 dwindle。`Super + Alt + L` 會以相反方向依序切換。一個本來就浮動的視窗——一個你用 `Super + T` 抽出的視窗，或一個總是以浮動方式開啟的應用程式——當工作區回到平鋪時，仍會保持浮動。頂部列會用它的版面配置標記你所在的工作區：方形代表 dwindle，三角形代表浮動式，圓形代表滾動式。點按該標記也會循環切換版面配置，在有顯示鍵的筆記型電腦上，該按鍵也是如此。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

這個選擇是以每個工作區為單位的，而且會保留下來。所以你可以讓工作區 1 保持 dwindle 用於瀏覽，讓工作區 2 保持滾動式用於寫程式，重新啟動後它們會以相同方式回來。

如果你希望將滾動式版面配置作為預設，你可以在 `~/.config/hypr/looknfeel.lua` 中這樣設定：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮動工作區

浮動工作區的運作方式像傳統桌面：視窗會重疊，由你自己移動它們並調整大小。每個視窗都會得到一個使用你的主題顏色的標題列，帶有最小化、最大化、平鋪和關閉按鈕。`Super + M` 也會將聚焦的視窗最小化。最小化的視窗會在 dock 中等待；點按它的應用程式即可將它帶回來。點按一個視窗將它帶到前面。從任何邊緣或角落調整它的大小。雙擊標題列可最大化視窗，同時保持頂部列可見，再雙擊一次則恢復它原本的大小。Chrome 和其他以 Chromium 為基礎的瀏覽器、Disks 以及 Document Viewer 會跳過標題列，改用它們自己的標頭；`Super + Alt + F` 會將它們最大化，`Super + M` 會將它們最小化。

每個工作區都有一個 dock，裡面有你釘選的應用程式、所有正在執行的應用程式，以及位於 apps 按鈕後面的每個應用程式的格狀檢視，`Super + Alt + Space` 和 Omarchy 選單中的 _Apps_ 也會開啟它。在格狀檢視上以滑鼠右鍵點按一個應用程式，或按下 `Delete`，即可解除安裝它。點按一個應用程式來開啟它，或將它的視窗帶到前面；再次點按則在它的視窗之間循環切換。Files 只會從你所在的工作區帶回一個視窗，否則就會開啟一個新視窗，而 Terminal 和 Agent 總會再啟動另一個，不過最小化的視窗會先回來。中鍵點按會開啟新視窗。沿著 dock 拖曳圖示來移動它；將正在執行的應用程式拖到其他應用程式之中，就會讓它留在那裡。以滑鼠右鍵點按，可將應用程式保留在 dock 中、將它移出，或結束它。工作區空白時 dock 會保持顯示，一旦工作區有視窗，它就會隱藏，直到指標到達它的邊緣。全螢幕視窗會將它完全隱藏。將 apps 按鈕拖向螢幕的另一個邊緣，即可將 dock 移到那裡。以滑鼠右鍵點按它以開啟 _Position_，來選擇一個邊緣；開啟 _Layout_，來像 _Appearance > Workspace Layout_ 那樣設定預設版面配置；以及開啟 _Visibility_，來讓 dock 永遠開啟、讓第一個應用程式隱藏它，或讓它永遠隱藏。`omarchy dock visibility always` 可從終端機設定這一點。這些圖示會直接站在它們後面的任何東西上；同一個選單中的 _Backdrop_ 會在它們下方放置一個模糊的層架，如同 _Appearance > Dock > Dock Backdrop_ 以及 `omarchy dock backdrop on` 所做的一樣。位置也位於 _Appearance > Dock > Dock Position_ 下方，而 `omarchy dock position left` 可從終端機設定它。你保留在 dock 中的應用程式在未執行時會變淡。要關閉 dock，請使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新的工作區，以及任何你尚未用 `Super + L` 賦予其專屬版面配置的工作區，都使用預設版面配置。更改預設值會將每個沒有視窗的工作區重設為該預設值，而有視窗的工作區則保留它所擁有的版面配置。最小化到 dock 的視窗仍然算作它所離開的工作區上的一個視窗。在 _Appearance > Workspace Layout_ 下選擇它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可從終端機設定它。

### 視窗群組

視窗可以使用 `Super + G` 組成群組。一旦你進入一個群組，你在該狀態啟動的每個視窗都將屬於該群組。你可以使用 `Super + Ctrl + Arrow Left/Right` 在這些群組視窗之間移動，或使用 `Super + Alt + 1/2/3/4` 按順序直接前往群組視窗。

你可以用 `Super + Alt + G` 將一個視窗移出群組，或再次按下 `Super + G` 來拆解整個群組。最後，你可以用 `Super + Alt + Arrows` 將群組外的視窗移入群組。

### 抽出視窗

你可以用 `Super + O` 將視窗抽出它所在的工作區分配。那會將它釘選為浮動視窗，無論你前往哪個工作區，它都會跟著你。非常適合影片播放器之類的東西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊全尺寸的 scratchpad 工作區，它會覆蓋在你目前所在的任何工作區之上。你用 `Super + S` 存取上面有什麼，並用 `Super + Alt + S` 將視窗放在那裡。

它非常適合用於你想快速互動、又不離開目前工作區的控制項或終端機。

### Quake 主控台

最後，有一個半高的 Quake 主控台，它會在你目前所在的任何工作區上降下來。用 `Super + the key above Tab` 切換它（美式鍵盤配置上的 grave 鍵），並用 `Super + Shift + the key above Tab` 將視窗放在那裡。

第一次開啟時，它會啟動你的預設 agent，或如果你尚未選擇一個，它會要求你選擇一個。當主控台只有單一視窗時，它會以置中的面板形式降下來，而不是橫跨螢幕。在上面放第二個應用程式，它就會回到全寬，這樣兩者就有空間並排放置。

若要將視窗從 scratchpad 或主控台移開，請用像是 `Super + Shift + 1` 這樣的組合直接將它送到另一個工作區。

### 需要一點時間習慣！

像這樣導覽你的桌面需要一點時間來習慣，但一旦你習慣了，就很難再回到傳統以滑鼠驅動的桌面體驗！
