# 常見調整

這些是大家最常對 Omarchy 做的一些小改動。關於設定檔存放的位置以及運作方式，請參閱[設定檔](44-dotfiles.md)。

系統更新偶爾必須將某個設定還原成原始狀態。如果發生這種情況，你的變更不會遺失，而是會另存成原檔旁邊的 `.bak.<timestamp>` 檔案。

如果你把某個東西搞砸了，可以透過 Omarchy 選單 (`Super + Space`) 中的 _更新 > 設定_ 還原個別設定。如果你真的把一切都搞砸了，請參閱[重設為預設值](44-dotfiles.md#resetting-to-the-defaults)。

### 隨時顯示所有系統匣圖示

預設情況下，像 Dropbox、1Password 或 Steam 這類系統匣圖示會藏在頂部列的系統匣展開箭頭後面，將滑鼠游標移到箭頭上時才會顯示。如果你想讓它們隨時都露出來，用滑鼠右鍵按一下展開箭頭，開啟系統匣圖示管理器，然後釘選你想保持顯示的圖示。你也可以隱藏那些你永遠不想看到的圖示。

### 視窗圓角

Omarchy 的預設設計採用方角，但如果你想讓它稍微柔和一點，可以在 Omarchy 選單中選擇 _外觀 > 視窗 > 圓角 > 圓角_，或是執行 `omarchy hyprland corners rounded`。_主題_ 則會回到主題所用的設定。

如果你想自訂圓角半徑，請保持在 _主題_ (`omarchy hyprland corners theme`)，因為 Rounded 和 Sharp 會在你的設定之後載入並覆寫它。接著取消註解 `~/.config/hypr/looknfeel.lua` 中的 rounding：

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### 移除視窗間距

在筆記型電腦螢幕上，有些人不喜歡把任何像素浪費在視窗間距上（甚至連頂部列都不想要，你可以用 `Super + Shift + Space` 將它關閉）。透過 Omarchy 選單中的 _外觀 > 視窗 > 關閉間距_，或是 `Super + Shift + Backspace`，就能關閉所有間距和邊框。在你重新開啟之前，它們會一直保持關閉。

### 讓畫面更容易看清

當螢幕難以閱讀或畫面太過雜亂時，Omarchy 提供了幾項設定：

- **縮放整個畫面。** `Super + Ctrl + Z` 會放大游標所在的位置，畫面會隨著你移動游標而跟著移動。再按一次可進一步放大，按 `Super + Ctrl + Alt + Z` 則可一次縮回原始大小。
- **讓所有文字變大。** 頂部列的顯示面板有一項文字大小設定，可調整 Omarchy 自家選單和面板、應用程式以及終端機中的文字大小，而不會把其他東西也一起放大。從終端機執行 `omarchy display text size 16` 也能做到，`omarchy display text size reset` 則可還原。
- **讓所有東西都變大。** `Super + /` 會調高顯示縮放比例，`Super + Alt + /` 則會調低。請參閱[顯示器](34-monitors.md)。
- **無動態效果。** Omarchy 選單中的 _外觀 > 關閉動畫_ 會關閉動畫、模糊和陰影。
- **不透明視窗。** _外觀 > 視窗 > 不透明度 > 不透明_ 會讓你正在閱讀的內容背後不再透出任何東西。
- **用口述代替打字。** 按住 `Right Alt` 並開口說話。請參閱[聽寫](15-text-extraction-dictation.md)。

Omarchy 並未內建螢幕閱讀器、螢幕鍵盤或黏性按鍵。

### 語言與地區

Omarchy 支援 50 種語言，與 omarchy.org 提供的語言集合相同，預設為英文。若要切換，請開啟 Omarchy 選單並前往 _設定 > 地區 > 語言_，或在終端機中執行 `omarchy language <code>` (`omarchy language list` 會顯示各語言代碼)。選單、桌面和 Omarchy 自家的通知會立即切換語言，之後開啟的每個應用程式也會跟著切換。已經開啟的應用程式則要在重新啟動後才會切換。

![Omarchy 選單在英文、加泰隆尼亞文、希臘文、波蘭文和僧伽羅文之間切換](images/language-menu.webp)

若你想保留語言，但希望日期、時間、數字、金錢、單位和紙張大小採用另一個地區的寫法（例如使用歐洲日期格式和 24 小時制的英文），可以在 _設定 > 地區 > 格式_ 下選擇一個地區，每個選項都會顯示範例，或執行 `omarchy region formats <code>` (`omarchy region formats list` 會顯示各地區代碼)。_與語言相同_ 會回到該語言自己的格式。與切換語言一樣，這也會套用到你之後開啟的應用程式。

Omarchy 提供兩種版本。中國版包含 Omarchy 的中國鏡像站（更新下載所用的伺服器），並以可在中國大陸使用的應用程式取代被封鎖的應用程式，同時提供其快捷鍵。全球版則是其他所有內容。安裝程式會根據中國大陸時區來選擇中國版。

若要切換，請在 _設定 > 地區 > 版本_ 下選擇 _中國_ 或 _全球_，或執行 `omarchy region set cn` 或 `omarchy region set global`。它會立即加入該版本的應用程式和快捷鍵，並從其鏡像站更新系統；npm、pip 和 Go 等開發者工具則會在你下次重新啟動後跟著切換。
