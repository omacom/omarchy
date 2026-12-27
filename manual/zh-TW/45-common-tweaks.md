# 常見微調

這些是大家最常對 Omarchy 的外觀所做的小幅變更。關於設定檔的位置和運作方式，請參閱[設定檔](44-dotfiles.md)。

有時候，系統更新必須將某個設定還原成原始狀態。如果發生這種情況，你的變更並不會遺失，而是會放在原始檔案旁邊的 `.bak.<timestamp>` 檔案中。

如果你把某個東西搞砸了，你可以透過 Omarchy 選單（`Super + Space`）中的 _Update > Config_ 還原單一設定檔。如果你真的把一切都搞砸了，請參閱[重設為預設值](44-dotfiles.md#resetting-to-the-defaults)。

### 隨時顯示所有系統匣圖示

依預設，像 Dropbox、1Password 或 Steam 這類系統匣圖示會藏在頂部列中的系統匣展開箭頭後面，當你將滑鼠游標移到箭頭上時，它們才會顯示出來。如果你想讓它們一直顯示，請在展開箭頭上按右鍵開啟系統匣圖示管理工具，然後釘選你想要保持顯示的圖示。你也可以隱藏那些你永遠不想看到的圖示。

### 視窗圓角

Omarchy 的預設設計採用方形邊角，但如果你想讓它柔和一點，請在 Omarchy 選單中選取 _Appearance > Windows > Corners > Rounded_，或執行 `omarchy hyprland corners rounded`。_Theme_ 會回到該主題所使用的設定。

若要自行挑選圓角半徑，請保持使用 _Theme_（`omarchy hyprland corners theme`），因為 Rounded 和 Sharp 會在你的設定之後載入，並覆寫你的設定。接著，取消 `~/.config/hypr/looknfeel.lua` 中 rounding 的註解：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### 移除視窗間隙

在筆記型電腦的螢幕上，有些人不喜歡把任何像素浪費在視窗間隙上（甚至連頂部列都不想要，你可以用 `Super + Shift + Space` 切換關閉頂部列）。透過 Omarchy 選單中的 _Appearance > Windows > Gaps Off_，或按 `Super + Shift + Backspace`，就能關閉所有間隙和邊框。它們會一直保持關閉，直到你重新將它們開啟為止。

### 讓畫面更容易看清楚

當螢幕難以閱讀或畫面太雜亂時，Omarchy 提供了一些設定可供使用：

- **將整個螢幕放大。** `Super + Ctrl + Z` 會放大指標所在的位置，而且畫面會隨著你移動指標而跟著移動。再按一次可放大更多，按 `Super + Ctrl + Alt + Z` 則可完全縮放回原始大小。
- **讓所有地方的文字都變大。** 頂部列中的顯示面板有一個文字大小設定，可縮放 Omarchy 自家選單和面板、應用程式以及終端機中的文字，但不會讓其他所有東西也跟著變大。在終端機中用 `omarchy display text size 16` 就能做到，`omarchy display text size reset` 則可恢復原狀。
- **讓所有東西都變大。** `Super + /` 會逐步調高顯示縮放比例，`Super + Alt + /` 則會逐步調低。請參閱[顯示器](34-monitors.md)。
- **沒有動態效果。** Omarchy 選單中的 _Appearance > Animations Off_ 會關閉動畫、模糊和陰影。
- **不透明視窗。** _Appearance > Windows > Opacity > Opaque_ 會讓你正在閱讀的內容後方不再透出任何東西。
- **用語音聽寫取代打字。** 按住 `Right Alt` 並開口說話。請參閱[語音聽寫](15-text-extraction-dictation.md)。

Omarchy 並未隨附螢幕閱讀器、螢幕鍵盤或黏性按鍵。
