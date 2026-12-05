# 顯示器

Omarchy 在支援 2x 的 retina 等級顯示器上表現最佳。這正是讓你獲得那種美觀、銳利的程式設計字體所需要的。幾乎所有配備高解析度螢幕的新款高階筆電都是為此最佳化的。你會想在 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 或 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) 上運行它。

Omarchy 讓 Hyprland 為每台顯示器挑選縮放比例，因此密度較低的顯示器不會被迫使用 2x。如果挑選的結果不符合你的喜好，例如在 27" 或 32" 4K 上，請從頂部列的顯示面板（`Super + Ctrl + D`）選擇分數縮放，或開啟 `~/.config/hypr/monitors.lua` 並切換到該組合的建議值，來設定每台顯示器的預設值：

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK 與 X11 應用程式是例外：在你在顯示面板中選擇縮放比例之前，它們一開始會以 2x 顯示器的方式繪製。如果你使用的是 1080p 或 1440p 顯示器，而它們看起來過大，請在面板中選擇 1x，或自行設定：

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` 的變更只會套用到變更後啟動的應用程式（而且 GTK 只接受整數，所以請將其保持為最接近你顯示器縮放比例的整數）。所以變更後，請務必結束你那些過大的視窗（或用 `Ctrl + Alt + Del` 關閉所有視窗！）。

你也可以使用 `Super + /` 往上、`Super + Alt + /` 往下，快速切換主要的顯示器縮放比例（1x、1.25x、1.6x、2x、3x、4x），或從頂部列的顯示面板中挑選一個。這些只會變更你目前聚焦的顯示器，因此筆電螢幕和外接顯示器可以各自擁有自己的縮放比例。該面板也能設定每台顯示器的亮度、解析度、更新率和旋轉，並有下文所述的文字大小滑桿。你的選擇會針對該實體顯示器儲存在 `~/.local/state/omarchy/monitors/settings`，因此重啟後仍會保留，並會跟著顯示器到下次插入的任何連接埠或擴充座。它們的優先順序高於 `~/.config/hypr/monitors.lua` 中針對同一台顯示器的任何規則，而 Omarchy 永遠不會編輯該檔案。如果你寧願完全在該檔案中設定顯示器，請將 `omarchy_monitor_panel_settings = false` 加入其中，面板的變更就只會持續到 Hyprland 重新載入為止。由於 `GDK_SCALE` 是所有螢幕共用的一個值，所選的縮放會以縮放比例最低的顯示器來設定它，因此 X11 應用程式在密度較高的螢幕上會稍微小一點，而不是在另一台上過大。

### 讓文字變大或變小

顯示器縮放會改變所有東西的大小。如果你只想要更大或更小的_文字_，只有一個調整鈕可以做到：

```
omarchy display text size 14
```

它接受 9 到 20 之間的像素大小，並會同時調整 Omarchy shell、GTK 應用程式和你的終端機，讓整個桌面保持比例。不帶參數執行它可以查看目前的值，而 `omarchy display text size reset` 可以回到預設值。Foot 是唯一跟不上的：它沒有重新載入其設定的方法，因此正在執行的終端機會保留舊大小，直到你開啟新的一個為止。

### 延伸與鏡像筆電顯示器

當你將外接螢幕連接到筆電時，顯示會自動延伸。但你可以使用頂部列顯示面板中的 _Extend_ | _Mirror_、Omarchy 選單中的 _Trigger > Hardware_，或 `Super + Ctrl + Alt + Delete`，將其改為鏡像。如果那台外接螢幕是投影機，而你想在工作時展示某樣東西，這特別有用。

當你正在延伸時，蓋上筆電上蓋會自動關閉內建螢幕。打開上蓋會將它重新開啟。你也可以使用 Omarchy 選單中的 _Trigger > Hardware_ 或 `Super + Ctrl + Delete` 手動控制這一點。

筆電接著電源時，蓋上上蓋永遠不會讓它進入睡眠，因此已接上擴充座的筆電即使外接螢幕短暫斷線也會保持喚醒。沒有連接外接螢幕時，在接著電源的情況下蓋上上蓋只會鎖定它。使用電池時，蓋上上蓋會如常暫停。

### 安排多台螢幕

Hyprland 與多台螢幕搭配得很好。頂部列中的顯示面板會將它們畫在所在位置：將一台拖到另一台的側邊即可將其移到那裡，而該排列會與每台顯示器的其他設定一起儲存。對於面板未涵蓋的任何內容，請在 [Hyprland 顯示器文件](https://wiki.hypr.land/Configuring/Basics/Monitors/) 中進一步了解如何排列它們。在 Omarchy 中，這些會以 `hl.monitor` 條目的形式放在 `~/.config/hypr/monitors.lua` 中 — 該檔案附有註解範例，說明如何讓一台顯示器保持關閉、面板未提供的模式、10-bit 色彩，以及可變更新率。

每台顯示器都擁有自己的 1 到 10 號工作區，因此 `Super + 1` 永遠表示你所在顯示器的第一個工作區。在背後，Hyprland 仍然會跨所有顯示器為工作區編號：你的筆電螢幕（或第一台顯示器）獲得 1–10，下一台顯示器獲得 11–20，依此類推，而且每台顯示器每次插入時都會保留其區塊。如果你為特定顯示器撰寫[工作區規則](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)或視窗規則，請使用這些編號，因此工作區 12 是第二台顯示器的第二個工作區。`~/.local/state/omarchy/monitors/workspaces` 列出了每台顯示器擁有的區塊。

方向鍵可以在你的版面配置中共用一條邊緣的顯示器之間運作。只在角落相觸，或之間有間隙的螢幕，並不是鄰居，因此請使用 `Ctrl + Alt + Tab` 在它們之間移動。

| 快速鍵 | 跨顯示器 |
| --- | --- |
| `Super + Arrow` | 當該方向已沒有視窗時，將焦點移到該側的顯示器 |
| `Super + Shift + Arrow` | 與該側顯示器上的視窗交換 |
| `Super + Alt + Arrow` | 將視窗移到該側顯示器上的群組中 |
| `Super + Shift + Ctrl + Arrow` | 將視窗移到該側的顯示器，移到它正在顯示的工作區上 |
| `Super + Shift + Alt + Arrow` | 將工作區移到該側的顯示器，若其編號空閒則保留該編號 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 不論版面配置為何，都將焦點移到下一台或上一台顯示器 |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | 停留在你所在的顯示器上 |

你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想要一個 TUI 來幫助你安排多台螢幕的位置。

### 控制亮度

顯示器亮度由專用的亮度增加/減少功能鍵控制。如果你按住 shift 再按這些鍵，你會直接到最大或最小亮度。這些鍵控制你目前聚焦的顯示器，因此支援 DDC/CI 的外接顯示器的調整方式與筆電螢幕相同。

### Apple 顯示器

如果你使用 Apple 顯示器，當你聚焦在 Apple 顯示器上時，一般的鍵盤亮度鍵也會自動運作。這是透過 `asdcontrol` 命令完成的。

請注意，如果你使用 Apple 6K XDR 顯示器，你可能會在 `hyprctl monitors` 清單中看到一個幻影螢幕。你可以在 `~/.config/hypr/monitors.lua` 中使用像 `hl.monitor({ output = "DP-2", disabled = true })` 這樣的設定將其關閉。

在 Intel 機器上，你應該使用一般的 Thunderbolt 連接線連接到 Apple 顯示器。在沒有 Thunderbolt 的其他機器上，你通常必須使用 [DP + USB-A -> USB-C 連接線](https://www.amazon.com/dp/B0BNX7MS6N) 才能讓它運作。
