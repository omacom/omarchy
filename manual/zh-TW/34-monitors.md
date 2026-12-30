# 螢幕

關於螢幕的幾乎所有設定都集中在同一個地方：頂部列中的顯示面板，點擊顯示圖示或按下 `Super + Ctrl + D` 即可開啟。它可以設定每台螢幕的縮放、亮度、解析度、更新率、旋轉和位置，還能設定整個桌面的文字大小。本章涵蓋這個面板、與之搭配的快捷鍵，以及面板無法觸及的少數幾項設定所用的設定檔。

![顯示面板，包含文字大小滑桿、從 1x 到 4x 的縮放按鈕，以及兩台螢幕的版面配置](images/monitors-display-panel.webp)

### 縮放

縮放決定所有內容繪製的大小。Omarchy 讓 Hyprland 為每台螢幕挑選縮放比例，因此密度較低的顯示器不會被迫使用 2x。如果挑選結果不符合你的喜好，例如在 27" 或 32" 4K 螢幕上，可以這樣更改：

- 在顯示面板（`Super + Ctrl + D`）中挑選縮放比例，或
- 使用 `Super + /` 往上、`Super + Alt + /` 往下，逐一踏過主要比例（1x、1.25x、1.5x、2x、3x、4x）。

不論哪種方式，變更都只會套用到你目前聚焦的螢幕，因此筆電螢幕和外接顯示器可以各自擁有自己的縮放比例。

你在面板中的選擇會依實體螢幕儲存在 `~/.local/state/omarchy/monitors/settings`，因此重新開機後依然保留，而且螢幕下次接到任何連接埠或擴充基座時都會跟著它。

#### 當某些應用程式看起來過大時

GTK 和 X11 應用程式在所有螢幕上共用同一個縮放比例。Omarchy 會根據已連接螢幕中最低的縮放比例，四捨五入到整數，來設定 `GDK_SCALE`，甚至在你開啟顯示面板之前就這麼做。在兩台不同的螢幕上，那些應用程式在密度較高的一台上可能看起來有點小。

如果自動縮放不適合你的顯示器，在面板中挑選一個縮放比例，並重新啟動看起來不對的應用程式。如果從啟動器開啟的應用程式仍然使用先前的縮放比例，請登出再重新登入。你也可以在 `~/.config/hypr/monitors.lua` 中用像 `hl.env("GDK_SCALE", "1")` 這樣的行來設定 `GDK_SCALE`。面板中為已連接螢幕儲存的縮放比例具有優先權。

### 放大或縮小文字

螢幕縮放會改變所有內容的大小。如果你只想放大或縮小_文字_，請使用顯示面板中的文字大小滑桿，或是它背後的命令：

```
omarchy display text size 14
```

該命令接受 9 到 20 之間的像素大小，會同步調整 Omarchy shell、GTK 應用程式和你的終端機，讓整個桌面保持比例。不帶引數執行它可以查看目前設定，`omarchy display text size reset` 則可以回到預設值。Foot 是唯一跟不上的：它沒有辦法重新載入設定，因此正在運行的終端機會保留舊大小，直到你開啟新的終端機。

### 控制亮度

螢幕亮度由專用的亮度調高／調低功能鍵控制。按住 `Shift` 再按這些鍵，可以直接跳到最高或最低亮度。這些鍵控制你目前聚焦的顯示器，因此外接螢幕的調整方式與筆電螢幕相同，可能透過螢幕提供的核心背光，或透過 DDC/CI（透過纜線控制螢幕的標準）來進行。

### 延伸和鏡像筆電顯示器

當你將外接螢幕連接到筆電時，顯示會自動延伸。你可以使用顯示面板中的 _Extend_ | _Mirror_、Omarchy 選單中的 _Trigger > Hardware_，或是 `Super + Ctrl + Alt + Delete`，將其改為鏡像。這在外接螢幕是投影機、而你想一邊工作一邊放映內容時特別有幫助。

當你使用延伸模式時，闔上筆電上蓋會自動關閉內建螢幕，掀開上蓋則會重新開啟。你也可以使用 Omarchy 選單中的 _Trigger > Hardware_ 或 `Super + Ctrl + Delete` 手動控制。

闔上上蓋會做什麼，取決於電源和螢幕：

| 情況 | 闔上上蓋 |
| --- | --- |
| 已插電、已連接外接螢幕 | 筆電保持清醒，即使外接螢幕短暫斷線也一樣 |
| 已插電、沒有外接螢幕 | 筆電會鎖定，但不會睡眠 |
| 使用電池 | 筆電會照常暫停 |

### 安排多台螢幕

顯示面板會依螢幕實際位置繪製它們：將一台拖到另一台旁邊即可把它移到那裡，排列方式會與每台螢幕的其他設定一起儲存。

對於面板未涵蓋的任何設定，請在 `~/.config/hypr/monitors.lua` 中加入 `hl.monitor` 條目。該檔案附帶了註解範例，涵蓋保持螢幕關閉、面板未提供的模式、10 位元色彩和可變更新率，其餘內容見 [Hyprland 螢幕文件](https://wiki.hypr.land/Configuring/Basics/Monitors/)。你也可以看看 [Hyprmon](https://github.com/erans/hyprmon/)，如果你想用 TUI 來協助你定位多台螢幕。

Omarchy 永遠不會編輯 `monitors.lua`，而且在面板中做的選擇優先於該檔案中同一台螢幕的任何規則。如果你寧願完全在該檔案中設定螢幕，請在其中加入 `omarchy_monitor_panel_settings = false`，面板的變更就只會持續到 Hyprland 重新載入為止。

### 在螢幕之間移動

方向鍵可以在版面配置中共用一條邊的螢幕之間運作。只在角落相觸，或是之間有間隙的螢幕，並不是鄰居，因此請使用 `Ctrl + Alt + Tab` 在它們之間移動。

| 快捷鍵 | 跨螢幕 |
| --- | --- |
| `Super + Arrow` | 當該方向已經沒有視窗時，將焦點移到該側的螢幕 |
| `Super + Shift + Arrow` | 與該側螢幕上的一個視窗交換 |
| `Super + Alt + Arrow` | 將視窗移到該側螢幕上的一個群組中 |
| `Super + Shift + Ctrl + Arrow` | 將視窗移到該側的螢幕，放到它正在顯示的工作區上 |
| `Super + Shift + Alt + Arrow` | 將工作區移到該側的螢幕，如果編號未被占用就保持原編號 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 不論版面配置為何，將焦點移到下一台或上一台螢幕 |
| `Super + 1-0`、`Super + Tab`、`Super + Scroll Wheel` | 停留在你目前所在的螢幕 |

### 每台螢幕上的工作區

每台螢幕都有自己的工作區 1 到 10，因此 `Super + 1` 永遠代表你目前所在螢幕的第一個工作區。

只有當你為特定螢幕撰寫 Hyprland [工作區規則](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) 或視窗規則時，才需要了解其餘內容。在幕後，Hyprland 仍然會跨所有螢幕為工作區編號：你的筆電螢幕（或第一台螢幕）得到 1–10，下一台螢幕得到 11–20，依此類推，而且每台螢幕每次接上時都會保留它的區塊。在你的規則中使用那些編號，因此工作區 12 是第二台螢幕的第二個工作區。`~/.local/state/omarchy/monitors/workspaces` 會列出每台螢幕擁有哪個區塊。

### Apple 顯示器

如果你使用的是 Apple 顯示器，當你聚焦在它上面時，一般的鍵盤亮度鍵也會自動運作。這是透過顯示器提供的核心背光來完成，否則就透過 `asdcontrol` 命令。

在 Intel 機器上，使用一般的 Thunderbolt 纜線連接 Apple 顯示器。在其他沒有 Thunderbolt 的機器上，你通常必須使用 [DP + USB-A -> USB-C 纜線](https://www.amazon.com/dp/B0BNX7MS6N) 才能讓它運作。這條纜線也是讓 Studio Display 的喇叭和網路攝影機可靠運作的關鍵。

如果你使用的是 Apple 6K XDR 顯示器，你可能會在 `hyprctl monitors` 清單中看到一台幻影螢幕。你可以在 `~/.config/hypr/monitors.lua` 中用像 `hl.monitor({ output = "DP-2", disabled = true })` 這樣的設定將它關閉。

### 該買哪台螢幕

Omarchy 在支援 2x 的 Retina 級顯示器上表現最佳。這是你獲得那種漂亮、銳利的程式設計字型所需要的，也是幾乎所有配備高解析度螢幕的新款高階筆電所針對優化的。在桌上型電腦上，那意味著 27" 5K 的 [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 或 32" 6K 的 [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)。
