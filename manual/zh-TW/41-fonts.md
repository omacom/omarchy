# 字型

Omarchy 全系統只用一種等寬字型：終端機、頂欄，以及其他任何需要等寬字型的地方皆然。開箱預設是 JetBrainsMono Nerd Font，但簡體中文安裝則改以 Maple Mono CN 起始（見下文）。

![Neovim 以 JetBrainsMono Nerd Font 顯示 Ruby 程式碼](images/fonts-jetbrainsmono.webp)

可在 Omarchy 選單（`Super + Space`）的 _Appearance > Font_ 底下變更。

可透過 _Appearance > Font > Install_ 安裝其他熱門的程式設計字型：Cascadia Mono、Meslo LG Mono、Fira Code、Victor Code、Bitstream Vera Mono、Iosevka 與 Maple Mono CN 都只要點一下就能裝好。它們都是 Nerd Font 版本，附帶頂欄和終端機所仰賴的圖示字元。安裝其中一種也會把整個系統切換為該字型，之後隨時都能在 _Appearance > Font_ 底下切換回來。

## 中文、日文與韓文

中文、日文與韓文共用許多漢字，但其中一些漢字的寫法各有不同，因此同一個字對某種語言的讀者看起來很正確，對另一種語言的讀者卻很陌生。在 _Setup > Region > Language_ 底下選取這幾種語言之一，或選取其輸入法，系統就會為你設定相符的字形。

若要自行選擇，請在終端機執行 `omarchy font cjk`，並加上以下其中一個引數：

| 引數 | 字形 |
| --- | --- |
| `jp` | 日文 |
| `kr` | 韓文 |
| `sc` | 簡體中文 |
| `tc` | 繁體中文（台灣） |
| `hk` | 繁體中文（香港） |
| `default` | 系統的選擇，即日文字形 |

無論你如何設定，有兩種情況會維持各自的字形：網頁或文件以自身語言標記的文字，以及桌面語言屬於這三種語言之一時，整個桌面環境的字形。

若終端機會顯示中文，請使用 Maple Mono CN。它自行繪製漢字，每個漢字正好佔兩格寬，風格與其拉丁字母和圖示一致。以簡體中文安裝的 Omarchy 一開始就使用它，之後切換語言也不會改變字型。

Maple Mono CN 一律以中國大陸的字形繪製漢字。因此，只要它擔任你的等寬字型，等寬漢字文字就會呈現它的樣子，上述字形設定和網頁自身的語言標籤都改變不了這一點。那些設定只會影響其他字型。
