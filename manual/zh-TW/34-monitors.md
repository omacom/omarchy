# 顯示器

關於你的螢幕，幾乎所有設定都集中在同一個地方：頂部列中的顯示面板，點擊顯示圖示或按 `Super + Ctrl + D` 即可開啟。它可設定每台顯示器的縮放、亮度、解析度、更新率、旋轉和位置，以及整個桌面的文字大小。本章將介紹該面板、與之搭配的快速鍵，以及面板無法涵蓋的少數幾項設定所需的設定檔。

![顯示面板，包含文字大小滑桿、從 1x 到 4x 的縮放按鈕，以及兩台顯示器的版面配置](images/monitors-display-panel.webp)

### 縮放

縮放決定所有內容繪製的大小。Omarchy 讓 Hyprland 為每台顯示器各自挑選縮放比例，因此密度較低的顯示器不會被迫使用 2x。如果挑選的結果不合你的喜好，例如在 27" 或 32" 4K 顯示器上，可以這樣更改：

- 在顯示面板（`Super + Ctrl + D`）中挑選縮放比例，或
- 使用 `Super + /` 往上切換、使用 `Super + Alt + /` 往下切換，依序切換主要比例（1x、1.25x、1.6x、2x、3x、4x）。

無論哪種方式，變更只會套用到你目前聚焦的顯示器，因此筆電螢幕和外接顯示器可以各有自己的縮放比例。

你在面板中的選擇會依實體顯示器儲存在 `~/.local/state/omarchy/monitors/settings`，因此重新開機後仍會保留，而且無論該顯示器下次接到哪個連接埠或擴充基座，都會跟著該顯示器。

#### 當某些應用程式顯示過大時

GTK 和 X11 應用程式是逐台顯示器縮放的例外。它們在所有螢幕上共用同一個縮放比例，由名為 `GDK_SCALE` 的環境變數設定，而且在你在顯示面板中選擇縮放比例之前，一開始會以針對 2x 顯示器繪製。因此在 1080p 或 1440p 顯示器上，它們可能會顯示得過大。

修正方法是針對那台顯示器在面板中選擇 1x，然後結束並重新開啟過大的應用程式，因為變更只會影響在變更之後啟動的應用程式。（你可以用 `Ctrl + Alt + Del` 一次關閉所有視窗！）

一旦你選擇了縮放比例，`GDK_SCALE` 就會跟隨縮放比例最低的顯示器，因此在兩台不同的螢幕上，這些應用程式會在密度較高的一台上顯示得稍小一點，而不是在另一台上顯示得過大。

### 放大或縮小文字

顯示器縮放會改變所有內容的大小。如果你只想放大或縮小_文字_，可以使用顯示面板中的文字大小滑桿，或其背後的指令：

```
omarchy display text size 14
```

該指令接受 9 到 20 之間的像素大小，並會同時調整 Omarchy shell、GTK 應用程式和你的終端機，讓整個桌面保持比例。不帶引數執行它可以查看目前的值，而 `omarchy display text size reset` 可回到預設值。Foot 是唯一的落隊者：它沒有重新載入設定的方法，因此已在執行的終端機會保持舊的大小，直到你開啟新的終端機。

### 控制亮度

顯示器亮度由專用的亮度調高／調低功能鍵控制。按住 `Shift` 再按這些鍵，可直接跳到最大或最小亮度。這些鍵控制你目前聚焦的顯示器，因此支援 DDC/CI（透過連接線控制顯示器的標準）的外接顯示器，調整方式與筆電螢幕相同。

### 延伸與鏡像筆電顯示器

當你將外接螢幕連接到筆電時，顯示會自動延伸。你可以改成鏡像，方法是使用顯示面板中的 _Extend_ | _Mirror_、Omarchy 選單中的 _Trigger > Hardware_，或按 `Super + Ctrl + Alt + Delete`。如果那台外接螢幕是投影機，而你想一邊工作一邊展示內容，這特別有幫助。

當你使用延伸模式時，蓋上筆電上蓋會自動關閉內建螢幕，打開上蓋則會重新開啟。你也可以使用 Omarchy 選單中的 _Trigger > Hardware_ 或按 `Super + Ctrl + Delete` 手動控制。

蓋上上蓋會有什麼作用，取決於電源和螢幕：

| 狀況 | 蓋上上蓋 |
| --- | --- |
| 已接上電源，且連接外接螢幕 | 筆電保持清醒，即使外接螢幕短暫斷線也一樣 |
| 已接上電源，且沒有外接螢幕 | 筆電會鎖定，但不會睡眠 |
| 使用電池 | 筆電會照常暫停 |

### 安排多台螢幕

顯示面板會依螢幕實際位置繪製它們：將一台拖到另一台的側邊，即可把它移到那裡，而且這個安排會與每台顯示器的其他設定一起儲存。

若有面板未涵蓋的任何需求，請將 `hl.monitor` 項目加入 `~/.config/hypr/monitors.lua`。該檔案隨附了註解範例，說明如何讓顯示器保持關閉、使用面板未提供的模式、10-bit 色彩和可變更新率，其餘內容請參閱 [Hyprland 顯示器文件](https://wiki.hypr.land/Configuring/Basics/Monitors/)。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想要一個 TUI 來協助你定位多台螢幕。

Omarchy 絕不會編輯 `monitors.lua`，而且在面板中所做的選擇會優先於該檔案中針對同一台顯示器的任何規則。如果你寧願完全在那個檔案中設定顯示器，請在其中加入 `omarchy_monitor_panel_settings = false`，面板的變更就只會持續到 Hyprland 重新載入為止。

### 在螢幕之間移動

方向鍵可以在版面配置中共用一條邊的顯示器之間運作。只在角落相接，或之間有間隙的螢幕，並不是鄰居，因此請使用 `Ctrl + Alt + Tab` 在它們之間移動。

| 快速鍵 | 跨顯示器 |
| --- | --- |
| `Super + Arrow` | 在該方向沒有剩下任何視窗時，將焦點移至該側的顯示器 |
| `Super + Shift + Arrow` | 與該側顯示器上的一個視窗交換 |
| `Super + Alt + Arrow` | 將視窗移到該側顯示器上的一個群組中 |
| `Super + Shift + Ctrl + Arrow` | 將視窗移到該側的顯示器，並放到它目前顯示的工作區上 |
| `Super + Shift + Alt + Arrow` | 將工作區移到該側的顯示器，若編號未被占用則保持其編號 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 無論版面配置如何，將焦點移到下一台或上一台顯示器 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你目前所在的顯示器 |

### 每台顯示器上的工作區

每台顯示器都有自己的 1 到 10 號工作區，因此 `Super + 1` 永遠表示你目前所在顯示器的第一個工作區。

只有當你為特定顯示器編寫 Hyprland [工作區規則](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或視窗規則時，你才需要了解本節其餘內容。在幕後，Hyprland 仍然會跨所有顯示器為工作區編號：你的筆電螢幕（或第一台顯示器）得到 1–10，下一台顯示器得到 11–20，依此類推，而且每台顯示器每次接上時都會保留自己的區塊。在你的規則中使用那些編號，因此工作區 12 就是你的第二台顯示器的第二個工作區。`~/.local/state/omarchy/monitors/workspaces` 會列出每台顯示器擁有哪個區塊。

### Apple 顯示器

如果你使用的是 Apple 顯示器，當你聚焦於它時，一般的鍵盤亮度鍵也會自動運作。這是透過 `asdcontrol` 指令完成的。

在 Intel 機器上，使用一般的 Thunderbolt 連接線連接 Apple 顯示器。在其他沒有 Thunderbolt 的機器上，你通常必須使用 [DP + USB-A -> USB-C 連接線](https://www.amazon.com/dp/B0BNX7MS6N) 才能讓它運作。那條連接線也是讓 Studio Display 的喇叭和網路攝影機可靠運作的關鍵。

如果你使用的是 Apple 6K XDR 顯示器，你可能會在 `hyprctl monitors` 清單中看到一台幻影螢幕。你可以在 `~/.config/hypr/monitors.lua` 中加入類似 `hl.monitor({ output = "DP-2", disabled = true })` 的內容來關閉它。

### 該買哪台顯示器

Omarchy 在支援 2x 的 retina 等級顯示器上表現最佳。這正是你獲得那些漂亮、清晰的程式設計師字體所需要的，也是幾乎所有搭載高解析度螢幕的新款高階筆電所針對優化的規格。在桌上型電腦上，這意味著一台 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 或一台 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
