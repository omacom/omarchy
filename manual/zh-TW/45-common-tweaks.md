# 常見微調

這些是大家最常對 Omarchy 外觀做的小幅調整。關於設定檔的存放位置與運作方式，請參閱[設定檔](44-dotfiles.md)。

系統更新偶爾必須將某個設定還原成原始狀態。如果發生這種情況，你的變更不會遺失，而是會被放進原始檔案旁邊的 `.bak.<timestamp>` 檔案中。

如果你把什麼搞砸了，可以透過 Omarchy 選單（`Super + Space`）中的 _Update > Config_ 還原單一設定。如果你把一切都搞得一團糟，請參閱[重置為預設值](44-dotfiles.md#resetting-to-the-defaults)。

### 讓所有系統匣圖示隨時顯示

依預設，像 Dropbox、1Password 或 Steam 這類系統匣圖示會被藏在頂部列的系統匣展開箭頭後面，將游標移到上面時才會顯示出來。如果你希望它們隨時都露在外面，請在展開箭頭上按右鍵，開啟系統匣圖示管理工具，然後釘選你想保持可見的圖示。你也可以隱藏那些你永遠不想看到的圖示。

### 視窗圓角

Omarchy 的預設設計採用直角，但如果你喜歡讓它柔和一點，可以在 Omarchy 選單中選取 _Appearance > Windows > Window Corners > Rounded Corners_，或執行 `omarchy hyprland corners rounded`。_Theme Corners_ 則會回復為主題所使用的設定。

若要自訂半徑，請維持在 _Theme Corners_（`omarchy hyprland corners theme`），因為 Rounded 和 Sharp 會在你的設定載入後才載入，並覆蓋它。接著在 `~/.config/hypr/looknfeel.lua` 中取消 rounding 的註解：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### 移除視窗間隙

在筆記型電腦螢幕上，有些人不喜歡把任何像素浪費在視窗間隙上（甚至連頂部列也一樣，你可以用 `Super + Shift + Space` 將它關閉）。透過 Omarchy 選單中的 _Appearance > Windows > Window Gaps Off_，或按下 `Super + Shift + Backspace`，即可關閉所有間隙和邊框。在你重新開啟它們之前，它們會一直保持關閉狀態。

### 讓畫面更容易看清

當畫面難以閱讀或太過雜亂時，Omarchy 提供了一些設定可供使用：

- **縮放整個畫面。** `Super + Ctrl + Z` 會放大游標所在的位置，視角也會隨著你移動游標而跟著移動。再按一次可進一步放大，按 `Super + Ctrl + Alt + Z` 則可一路縮小回原狀。
- **放大所有文字。** 頂部列的顯示面板有一項文字大小設定，可在不放大其他所有內容的情況下，縮放 Omarchy 自己的選單與面板、應用程式和終端機中的文字。從終端機執行 `omarchy display text size 16` 也可達到相同效果，而 `omarchy display text size reset` 可回復原狀。
- **放大所有內容。** `Super + /` 會調大顯示縮放比例，而 `Super + Alt + /` 會調小。請參閱[顯示器](34-monitors.md)。
- **關閉動態效果。** Omarchy 選單中的 _Appearance > Animations Off_ 會關閉動畫、模糊和陰影。
- **不透明視窗。** _Appearance > Windows > Window Opacity > Opaque Windows_ 會讓任何內容都無法在你正在閱讀的內容後方透出來。
- **用聽寫取代打字。** 按住 `Right Alt` 並開口說話。請參閱[聽寫](15-text-extraction-dictation.md)。

Omarchy 並未內建螢幕閱讀器、螢幕鍵盤或黏性按鍵。
