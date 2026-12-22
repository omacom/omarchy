# 螢幕

關於螢幕的幾乎所有設定都集中在同一個地方：頂部列中的顯示面板，點擊顯示圖示或按下 `Super + Ctrl + D` 即可開啟。它可以設定每台螢幕的縮放、亮度、解析度、更新率、旋轉與位置，還能設定整個桌面的文字大小。本章將介紹這個面板、與之搭配的快捷鍵，以及面板無法涵蓋的少數設定所用的設定檔。

![顯示面板，包含文字大小滑桿、從 1x 到 4x 的縮放按鈕，以及兩台螢幕的版面配置](images/monitors-display-panel.webp)

### 縮放

縮放決定所有內容繪製的大小。Omarchy 讓 Hyprland 為每台螢幕挑選縮放比例，因此密度較低的顯示器不會被迫使用 2x。如果挑選結果不符合你的喜好，例如在 27" 或 32" 4K 螢幕上，你可以這樣更改：

- 在顯示面板中挑選縮放比例（`Super + Ctrl + D`），或
- 使用 `Super + /` 往上、`Super + Alt + /` 往下，在主要比例（1x、1.25x、1.6x、2x、3x、4x）之間逐步切換。

不論用哪種方式，變更只會套用到你目前聚焦的螢幕，因此筆記型電腦螢幕和外接顯示器可以各自擁有自己的縮放比例。

你在面板中的選擇會依實體螢幕儲存在 `~/.local/state/omarchy/monitors/settings`，因此重新開機後仍會保留，而且螢幕下次接到任何連接埠或擴充座時都會跟著套用。

#### 當某些應用程式顯示得過大時

GTK 與 X11 應用程式是每台螢幕獨立縮放的例外。它們在所有螢幕上共用同一個縮放比例，由名為 `GDK_SCALE` 的環境變數設定，而且在你於顯示面板中選擇縮放比例之前，一開始會以 2x 顯示器的方式繪製。因此在 1080p 或 1440p 顯示器上，它們可能會顯示得過大。

解決方法是：在面板中為該螢幕挑選 1x，然後結束並重新開啟那些過大的應用程式，因為這項變更只會影響在變更後啟動的應用程式。（你可以用 `Ctrl + Alt + Del` 一次關閉所有視窗！）

一旦你選好縮放比例，`GDK_SCALE` 就會跟隨縮放比例最低的螢幕，因此使用兩台不同的螢幕時，這些應用程式在密度較高的那台上會顯示得稍小一點，而不是在另一台上過大。

### 放大或縮小文字

螢幕縮放會改變所有內容的大小。如果你只想放大或縮小_文字_，請使用顯示面板中的文字大小滑桿，或其背後的指令：

```
omarchy display text size 14
```

該指令接受 9 到 20 之間的像素大小，並會同時調整 Omarchy shell、GTK 應用程式與你的終端機，讓整個桌面保持一致的比例。不帶參數執行它，就能查看目前的設定；執行 `omarchy display text size reset` 則可回到預設值。Foot 是唯一的落後者：它沒有重新載入設定的方式，因此正在執行中的終端機會保持舊大小，直到你開啟新的終端機為止。

### 控制亮度

螢幕亮度由專用的亮度調高／調低功能鍵控制。按住 `Shift` 再按這些鍵，就能直接跳到最高或最低亮度。這些鍵控制的是你目前聚焦的顯示器，因此外接螢幕的調整方式與筆記型電腦螢幕相同，可能透過螢幕提供的核心背光，或透過 DDC/CI（透過連接線控制螢幕的標準）來調整。

### 延伸與鏡像筆記型電腦顯示器

當你將外接螢幕連接到筆記型電腦時，顯示畫面會自動延伸。你可以在顯示面板中使用 _延伸_ | _鏡像_、在 Omarchy 選單中使用 _Trigger > 硬體_，或按下 `Super + Ctrl + Alt + Delete`，將其改為鏡像。如果那台外接螢幕是投影機，而你想一邊工作一邊展示內容，這會特別有幫助。

當你使用延伸模式時，闔上筆記型電腦的上蓋會自動關閉內建螢幕，打開上蓋則會重新開啟。你也可以在 Omarchy 選單中使用 _Trigger > 硬體_，或按下 `Super + Ctrl + Delete` 手動控制。

闔上上蓋會有什麼反應，取決於電源與螢幕狀況：

| 狀況 | 闔上上蓋 |
| --- | --- |
| 已接上電源，且連接外接螢幕 | 筆記型電腦保持清醒，即使外接螢幕短暫中斷連線也一樣 |
| 已接上電源，且未連接外接螢幕 | 筆記型電腦會鎖定，但不會進入睡眠 |
| 使用電池 | 筆記型電腦會照常暫停 |

### 安排多台螢幕

顯示面板會依螢幕實際所在位置繪製它們：將一台螢幕拖到另一台的側邊，就能把它移到那裡，這個安排會與每台螢幕的其他設定一同儲存。

對於面板未涵蓋的任何設定，請在 `~/.config/hypr/monitors.lua` 中加入 `hl.monitor` 項目。該檔案隨附了註解範例，說明如何讓螢幕保持關閉、使用面板未提供的模式、10 位元色彩與可變更新率，其餘內容請見 [Hyprland 螢幕文件](https://wiki.hypr.land/Configuring/Basics/Monitors/)。如果你想用 TUI 協助安排多台螢幕的位置，也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)。

Omarchy 絕不會編輯 `monitors.lua`，而且在面板中所做的選擇，優先順序高於該檔案中對同一台螢幕的任何規則。如果你寧願完全在該檔案中設定螢幕，請在其中加入 `omarchy_monitor_panel_settings = false`，這樣面板的變更就只會持續到 Hyprland 重新載入為止。

### 在螢幕之間移動

方向鍵可以在版面配置中共用一條邊緣的螢幕之間運作。只在角落相接、或彼此之間有間隙的螢幕並不相鄰，因此請使用 `Ctrl + Alt + Tab` 在它們之間移動。

| 快捷鍵 | 跨螢幕 |
| --- | --- |
| `Super + Arrow` | 當該方向已沒有視窗時，將焦點移到該側的螢幕 |
| `Super + Shift + Arrow` | 與該側螢幕上的一個視窗交換 |
| `Super + Alt + Arrow` | 將視窗移到該側螢幕上的一個群組 |
| `Super + Shift + Ctrl + Arrow` | 將視窗移到該側的螢幕，並放到它目前顯示的工作區上 |
| `Super + Shift + Alt + Arrow` | 將工作區移到該側的螢幕，如果編號未被占用則保持原編號 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 將焦點移到下一台或上一台螢幕，不受版面配置影響 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你目前所在的螢幕 |

### 每台螢幕上的工作區

每台螢幕都擁有各自的 1 到 10 號工作區，因此 `Super + 1` 永遠代表你目前所在螢幕的第一個工作區。

只有當你針對特定螢幕撰寫 Hyprland [工作區規則](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或視窗規則時，才需要了解接下來的內容。在幕後，Hyprland 仍會在所有螢幕之間為工作區編號：你的筆記型電腦螢幕（或第一台螢幕）會得到 1–10，下一台螢幕是 11–20，依此類推，而且每台螢幕每次接上時都會保留自己的編號區段。請在規則中使用那些編號，例如工作區 12 就是你第二台螢幕的第二個工作區。`~/.local/state/omarchy/monitors/workspaces` 會列出每台螢幕擁有的編號區段。

### Apple 顯示器

如果你使用的是 Apple 顯示器，當你聚焦在該顯示器上時，一般的鍵盤亮度鍵也會自動運作。這會透過顯示器提供的核心背光來完成，否則就透過 `asdcontrol` 指令。

在 Intel 機器上，請使用一般的 Thunderbolt 連接線連接 Apple 顯示器。在其他沒有 Thunderbolt 的機器上，你通常必須使用 [DP + USB-A -> USB-C 連接線](https://www.amazon.com/dp/B0BNX7MS6N) 才能讓它運作。這條連接線也能讓 Studio Display 的喇叭與網路攝影機可靠運作。

如果你使用的是 Apple 6K XDR 顯示器，你可能會在 `hyprctl monitors` 清單中看到一個幻影螢幕。你可以在 `~/.config/hypr/monitors.lua` 中使用類似 `hl.monitor({ output = "DP-2", disabled = true })` 的設定將它關閉。

### 該買哪台螢幕

Omarchy 在支援 2x 的 retina 等級顯示器上表現最佳。這正是你取得漂亮、清晰的程式設計師字型所需要的，也是幾乎所有搭載高解析度螢幕的新款高階筆記型電腦所針對的目標。在桌上型電腦方面，這意味著 27" 5K 的 [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/)，或 32" 6K 的 [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
