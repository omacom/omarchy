# 顯示器

你的螢幕幾乎所有設定都集中在同一個地方：頂部欄的顯示面板，點一下顯示圖示或按下 `Super + Ctrl + D` 就能開啟。它能設定每部顯示器的縮放、亮度、解析度、更新率、旋轉和位置，還有整個桌面的文字大小。 本章會說明這個面板、搭配它的快捷鍵，以及面板沒辦法處理的少數幾件事要改的設定檔。

![顯示面板，有文字大小滑桿、從 1x 到 4x 的縮放按鈕，以及兩部顯示器的版面配置](images/monitors-display-panel.webp)

### 縮放

縮放決定所有東西繪製的大小。Omarchy 讓 Hyprland 為每部顯示器挑選縮放比例，因此密度較低的顯示器不會被迫使用 2x。如果挑的比例不合你的口味，例如在 27" 或 32" 4K 上，你可以自己改：

- 在顯示面板（`Super + Ctrl + D`）裡挑一個縮放比例，或
- 用 `Super + /` 往上、用 `Super + Alt + /` 往下，逐一走過主要的比例（1x、1.25x、1.5x、2x、3x、4x）。

無論哪種方式，變更都只會套用到你目前焦點所在的顯示器，所以筆電螢幕和外接顯示器可以各有自己的縮放比例。

你在面板裡的選擇會依實體顯示器儲存在 `~/.local/state/omarchy/monitors/settings`，所以重新開機後仍會保留，而且不管這部顯示器下次接在哪個接孔或擴充座上，都會跟著它走。

#### 當某些應用程式顯示過大時

GTK 和 X11 應用程式是每部顯示器獨立縮放的例外。它們所有螢幕共用一個縮放比例，由名為 `GDK_SCALE` 的環境變數設定，而且在你在顯示面板裡挑選縮放比例之前，它們一開始會以 2x 顯示器的方式繪製。所以在 1080p 或 1440p 顯示器上，它們可能會顯示得過大。

解決辦法是在面板裡為那部顯示器挑 1x，然後退出並重新開啟那些顯示過大的應用程式，因為這項變更只會影響在變更之後啟動的應用程式。（你可以用 `Ctrl + Alt + Del` 一次關閉所有視窗！）

一旦你挑好縮放比例，`GDK_SCALE` 就會跟著縮放比例最低的顯示器，所以當你有兩部不同的螢幕時，這些應用程式會在密度較高的那一部上顯示得稍微小一點，而不是在另一部上顯示得過大。

### 讓文字變大或變小

顯示器縮放會改變所有東西的大小。如果你只想要文字變大或變小，請用顯示面板裡的文字大小滑桿，或它背後的指令：

```
omarchy display text size 14
```

它接受 9 到 20 之間的像素大小，並會讓 Omarchy shell、GTK 應用程式和你的終端機一起調整，所以整個桌面能保持比例。 不帶任何引數執行，就能看你目前的值，而 `omarchy display text size reset` 則可以回到預設值。 Foot 是唯一跟不上的：它沒有辦法重新載入設定，所以已經在執行的終端機會保持舊大小，直到你開啟一個新的。

### 控制亮度

顯示器亮度由專用的亮度增減功能鍵控制。按住 `Shift` 再按這些鍵，就能直接跳到最高或最低亮度。這些鍵控制的是你焦點所在的顯示器，所以外接顯示器會用跟筆電螢幕相同的方式調整，不論是透過顯示器提供的核心背光，還是透過 DDC/CI（透過連接線控制顯示器的標準）。

### 延伸與鏡像筆電顯示器

當你把外接螢幕接到筆電上時，顯示會自動延伸。你可以在顯示面板裡用 _Extend_ | _Mirror_、在 Omarchy 選單裡用 _Trigger > Hardware_，或按 `Super + Ctrl + Alt + Delete`，改成鏡像。這在外接螢幕是投影機、而且你想一邊工作一邊展示畫面時特別有用。

當你在延伸時，闔上筆電上蓋會自動關閉內建螢幕，打開上蓋則會把它重新開啟。你也可以在 Omarchy 選單裡用 _Trigger > Hardware_，或按 `Super + Ctrl + Delete`，手動控制這件事。

闔上上蓋會做什麼，取決於電源和螢幕：

| 情況 | 闔上上蓋 |
| --- | --- |
| 接上電源，有連接外接螢幕 | 筆電保持喚醒狀態，即使外接螢幕短暫斷線也一樣 |
| 接上電源，沒有外接螢幕 | 筆電會鎖定，但不會進入睡眠 |
| 使用電池 | 筆電會照常暫停 |

### 安排多部螢幕

顯示面板會依螢幕實際的位置把它們畫出來：把一部拖到另一部的邊側，就能把它移到那裡，這個安排會跟每部顯示器的其他設定一起儲存。

面板沒有涵蓋的任何事，就在 `~/.config/hypr/monitors.lua` 裡加上 `hl.monitor` 項目。那個檔案附有註解範例，說明如何讓一部顯示器保持關閉、面板沒有提供的模式、10-bit 色彩，以及可變更新率，其餘的可以在 [Hyprland 顯示器文件](https://wiki.hypr.land/Configuring/Basics/Monitors/) 找到。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想要一個 TUI 來幫你安排多部螢幕的位置。

Omarchy 絕不會編輯 `monitors.lua`，而且面板裡做的選擇，優先順序高於該檔案裡針對同一部顯示器的任何規則。如果你寧可在那個檔案裡完全設定你的顯示器，就在裡面加上 `omarchy_monitor_panel_settings = false`，這樣面板的變更就只會持續到 Hyprland 重新載入為止。

### 在螢幕之間移動

方向鍵可以在版面配置中共用一條邊的顯示器之間運作。只在角落相觸、或中間有空隙的螢幕，彼此不算相鄰，所以請用 `Ctrl + Alt + Tab` 在它們之間移動。

| 快捷鍵 | 在螢幕之間 |
| --- | --- |
| `Super + Arrow` | 在那個方向已經沒有視窗時，把焦點移到那一側的顯示器 |
| `Super + Shift + Arrow` | 與那一側顯示器上的一個視窗交換 |
| `Super + Alt + Arrow` | 把視窗移到那一側顯示器上的一個群組裡 |
| `Super + Shift + Ctrl + Arrow` | 把視窗移到那一側的顯示器，放到它正在顯示的工作區上 |
| `Super + Shift + Alt + Arrow` | 把工作區移到那一側的顯示器，如果編號空著的話就保持原編號 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 不管版面配置如何，把焦點移到下一部或上一部顯示器 |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | 停留在你目前所在的顯示器 |

### 每部顯示器上的工作區

每部顯示器都有自己專屬的 1 到 10 號工作區，所以 `Super + 1` 永遠代表你所在顯示器的第一個工作區。

只有當你在為指定顯示器撰寫 Hyprland [工作區規則](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或視窗規則時，你才需要了解下面這段。在幕後，Hyprland 仍然會跨所有顯示器為工作區編號：你的筆電螢幕（或第一部顯示器）拿到 1–10，下一部顯示器拿到 11–20，依此類推，而且每部顯示器每次接上時都會保留自己的區塊。請在你的規則裡使用那些編號，所以工作區 12 就是你第二部顯示器的第二個工作區。`~/.local/state/omarchy/monitors/workspaces` 會列出每部顯示器擁有哪個區塊。

### Apple 顯示器

如果你使用的是 Apple 顯示器，當你的焦點在它上面時，一般的鍵盤亮度鍵也會自動運作。這是透過顯示器提供的核心背光來做的，否則就是透過 `asdcontrol` 指令。

在 Intel 機器上，請用一般的 Thunderbolt 線連接 Apple 顯示器。在沒有 Thunderbolt 的其他機器上，你通常得用一條 [DP + USB-A -> USB-C 連接線](https://www.amazon.com/dp/B0BNX7MS6N)，才能讓它運作。 那條線也是讓 Studio Display 的喇叭和網路攝影機能可靠運作的關鍵。

如果你使用的是 Apple 6K XDR 顯示器，你可能會在 `hyprctl monitors` 清單裡看到一個幽靈螢幕。你可以在 `~/.config/hypr/monitors.lua` 裡用像 `hl.monitor({ output = "DP-2", disabled = true })` 這樣的設定把它關掉。

### 該買哪部顯示器

Omarchy 在支援 2x 的 Retina 等級顯示器上表現最好。這正是你拿到那些漂亮、銳利的程式設計師字體所需要的條件，也是幾乎所有新的高階筆電搭配高解析度螢幕都在最佳化的方向。在桌上型電腦上，那就是 27" 5K 的 [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/)，或 32" 6K 的 [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
