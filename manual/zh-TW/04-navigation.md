# 導覽

Omarchy 裡的一切都靠鍵盤操作——_一切都是！_系統剛啟動時，你光靠滑鼠真的什麼都做不了。但你可以按下 `Super + Space` 叫出 Omarchy Menu，從這裡幾乎什麼都能做。

不過，Omarchy 選單本來就不是設計來當作大多數時候操作系統的主要方式。我們還能更快！所有最重要的應用程式都直接綁定到個別快速鍵。你用 `Super + Return` 啟動終端機，用 `Super + Shift + Return` 啟動瀏覽器。試著一個接一個啟動，你就會看到 Hyprland 平鋪的魔法實際運作：

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

接著你可以按下 `Super + J`，讓它們上下堆疊，而不是並排：

 ![navigation-stacked](images/navigation-stacked.webp)

再按一次 `Super + J`，讓它們回到並排的位置。然後在瀏覽器裡試試 `Super + Shift + Arrow Right`，交換這些視窗。

現在試試 `Super + Shift + T` 啟動 Activity monitor。它會以浮動視窗出現，帶有可用來拖曳的標題列，以及最小化、最大化、平鋪和關閉按鈕。每個浮動視窗都有一個，不管它在哪裡。你可以用它的平鋪按鈕或 `Super + T` 將它平鋪（再按一次就會讓它再度浮動，因為平鋪的視窗沒有標題列）。現在按下 `Super + Shift + F` 開啟檔案管理員。你會得到一個整齊的四格配置：

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

你可以用 `Super + Arrow` 在你想啟用的視窗之間導覽。這會切換焦點，並將游標移到新應用程式的中央。在螢幕邊緣時，它會接著前往那一側的螢幕。

如果你按下 `Super + Shift + 2`，你會將目前聚焦的應用程式移到第二個工作區。`Super + Shift + 1` 會將它移回來。（而 `Super + Shift + Alt + 2` 會將目前聚焦的應用程式移到第二個工作區，但不會切換過去。）

有多個螢幕時，每個螢幕都有自己專屬的 1 到 10 號工作區。`Super + 2` 會前往你所在螢幕的第二個工作區，每個螢幕的頂部列都會顯示自己的工作區，以及它正在顯示的那一個。`Super + Tab` 會在你所在螢幕的工作區之間循環切換。`Super + Shift + Ctrl + Arrows` 會將你所在的視窗移到該方向的螢幕上，放到它正在顯示的工作區，而 `Super + Shift + Alt + Arrows` 會將你所在的工作區移到該方向的螢幕上，在那裡如果同一個編號還空著，就會沿用同一個編號。當你拔掉一個螢幕時，它會保留自己的工作區：它們會加入另一個螢幕的工作區，編號排在它已有的工作區之後，等螢幕回來時，又會回到原來的編號底下。

如果你按住 `Super` 並用滑鼠點按一個視窗，你就能重新安排它所在的位置。如果你按住 `Super` 並使用滑鼠右鍵，你可以自由調整視窗大小。

你用 `Super + W` 或 `Super + Q` 關閉一個視窗（並用 `Ctrl + Alt + Delete` 關閉所有視窗）。

你也可以用 `Super + F` 進入全螢幕，甚至用 `Super + Alt + F` 只進入全寬（保留頂部列），或用 `Super + Ctrl + F` 在視窗內進入全螢幕（很適合 YouTube！）。

### Dwindle 與 scrolling 版面配置

Omarchy 的預設版面配置叫做 dwindle。它會讓你在單一工作區開啟的所有視窗始終保持可見，即使必須將它們縮小也一樣。

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

但你也可以選擇將一個工作區改為 scrolling 版面配置，讓視窗並排排列，延伸到顯示器可見邊緣之外。或者你可以將它改為 floating，讓視窗自由重疊，並由你自己擺放。

按下 `Super + L` 會將單一工作區變為 floating，再按一次會變為 scrolling，第三次則回到 dwindle。`Super + Alt + L` 會以相反方向依序切換。一個本來就會浮動的視窗——你用 `Super + T` 彈出的視窗，或總是以浮動方式開啟的 app——當工作區回到平鋪時，仍會保持浮動。頂部列會用你所在工作區的版面配置來標示它：dwindle 用方形，floating 用三角形，scrolling 用圓形。點按那個標記也會循環切換版面配置，筆記型電腦上如果有顯示鍵，也能這樣做。

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

這個選擇是以工作區為單位的，而且會保持下去。所以你可以讓工作區 1 用 dwindle 瀏覽網頁，工作區 2 用 scrolling 寫程式，重新啟動後它們還會以同樣方式回來。

如果你希望將 scrolling 版面配置用作預設值，你可以在 `~/.config/hypr/looknfeel.lua` 中這樣設定：

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### 浮動工作區

浮動工作區的運作方式像傳統桌面：視窗重疊，並由你自己移動和調整大小。每個視窗都會獲得一個採用你的主題顏色的標題列，帶有最小化、最大化、平鋪和關閉按鈕。`Super + M` 也會將聚焦的視窗最小化。最小化的視窗會在 Dock 裡等待；點按它的 app 就能將它帶回來。點按一個視窗將它帶到前面。從任何邊緣或角落調整它的大小。連按兩下標題列，在保持頂部列可見的同時將視窗最大化，再連按兩下就恢復它原來的大小。Chrome 和其他以 Chromium 為基礎的瀏覽器、Disks 和 Document Viewer 會跳過標題列，改用它們自己的標頭列；`Super + Alt + F` 會將它們最大化，`Super + M` 會將它們最小化。

每個工作區都有一個 Dock，裡面有你固定的 app、所有正在執行的 app，以及一個在 app 按鈕後面的所有 app 網格，`Super + Alt + Space` 和 Omarchy 選單中的 _Apps_ 也會開啟它。在網格上以右鍵點按一個 app，或按下 `Delete`，就能將它解除安裝。點按一個 app 來開啟它，或將它的視窗帶到前面；再點按一次會在其視窗之間循環切換。Files 只會從你所在的工作區帶回一個視窗，否則就開啟一個新的，而 Terminal 和 Agent 總會再啟動一個，不過最小化的視窗會先回來。按滑鼠中鍵會開啟一個新視窗。沿著 Dock 拖曳一個圖示來移動它；將正在執行的 app 拖到其他 app 之間，會讓它留在那裡。以右鍵點按可以將一個 app 留在 Dock 裡、將它移出，或結束它。工作區空白時 Dock 會保持顯示，一旦工作區有了一個視窗，它就會隱藏，直到指標抵達它的邊緣。全螢幕視窗會讓它完全隱藏。將 app 按鈕朝螢幕的另一個邊緣拖曳，就能將 Dock 移到那裡。以右鍵點按它可以選擇 _Position_ 來挑選一個邊緣、選擇 _Layout_ 來像 _Appearance > Workspace Layout_ 那樣設定預設版面配置，以及選擇 _Visibility_ 來讓 Dock 永遠顯示、讓第一個 app 將它隱藏，或讓它永遠隱藏。`omarchy dock visibility always` 可以從終端機設定這一點。這些圖示立在一個玻璃質感的架面上，會將它們後方的任何東西模糊化；同一選單中的 _Background > Clear_ 會讓它們改為沒有背景，就像 _Appearance > Dock > Dock Background > Clear Dock_ 和 `omarchy dock background none` 那樣。位置也位於 _Appearance > Dock > Dock Position_ 底下，`omarchy dock position left` 可以從終端機設定它。你留在 Dock 裡的 app 在未執行時會以淡色顯示。若要關閉 Dock，請使用 _Appearance > Dock > Dock Visibility > Disable Dock_ 或 `omarchy dock visibility off`。

新的工作區，以及任何你尚未用 `Super + L` 給予其專屬版面配置的工作區，都會使用預設版面配置。變更預設值會將每個沒有視窗的工作區重置為它，而有視窗的工作區則會保持它已有的版面配置。一個最小化到 Dock 的視窗，仍算是它所離開的工作區上的一個視窗。在 _Appearance > Workspace Layout_ 底下挑選它：Tiling、Floating 或 Scrolling。`omarchy hyprland workspace layout default scrolling` 可以從終端機設定它。

### 將視窗群組化

視窗可以用 `Super + G` 群組化。一旦你進入一個群組，在它啟用期間你啟動的每個視窗都會屬於這個群組。你可以用 `Super + Ctrl + Arrow Left/Right` 在這些群組視窗之間移動，或用 `Super + Alt + 1/2/3/4` 依序直接前往群組視窗。

你可以用 `Super + Alt + G` 將一個視窗移出群組，或再次按下 `Super + G` 解散整個群組。最後，你可以用 `Super + Alt + Arrows` 將群組外的視窗移入其中。

### 將視窗彈出

你可以用 `Super + O` 將一個視窗從它的工作區分配中彈出。那會將它固定為一個浮動視窗，無論你前往哪個工作區都會跟著你。很適合影片播放器之類的東西。

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad 工作區

有一個特殊的全尺寸 scratchpad 工作區，它會覆蓋在你目前所在的工作區之上。你用 `Super + S` 存取它上面的東西，並用 `Super + Alt + S` 將視窗放在那裡。

它很適合用於你想快速互動、又不必離開目前工作區的控制項或終端機。

### Quake 主控台

最後，有一個半高 Quake 主控台，它會從上方降下，覆蓋在你目前所在的工作區之上。用 `Super + the key above Tab` 切換它（美式版面配置上是 grave），並用 `Super + Shift + the key above Tab` 將一個視窗放在那裡。

它第一次開啟時，會啟動你的預設 agent，或如果你尚未選擇一個，它會請你挑選一個。當主控台只容納單一視窗時，它會以降下的置中面板形式出現，而不是橫跨整個螢幕。在上面放第二個 app，它就會回到全寬，這樣兩者就有空間並排坐在一起。

若要將一個視窗從 scratchpad 或主控台移開，請像 `Super + Shift + 1` 那樣，直接將它送到另一個工作區。

### 需要一點時間適應！

像這樣導覽你的桌面需要一點時間來適應，但一旦你適應了，要再回去使用傳統滑鼠驅動的桌面體驗就會很難了！
