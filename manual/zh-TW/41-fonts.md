# 字體

Omarchy 所有地方都只用一種等寬字體：終端機、頂欄，以及任何需要等寬字體的地方。開箱即用的是 JetBrainsMono Nerd Font，不過簡體中文安裝則會以 Maple Mono CN 開始（見下文）。

![Neovim 以 JetBrainsMono Nerd Font 顯示 Ruby 程式碼](images/fonts-jetbrainsmono.webp)

在 Omarchy 選單 (`Super + Space`) 的 _外觀 > 字體_ 下變更它。

清單裡還有其他熱門的程式設計字體：Cascadia Mono（以 CaskaydiaMono 的形式提供）、Meslo LG Mono、Fira Code、Victor Mono、Bitstream Vera Mono（以 BitstromWera 的形式提供）、Iosevka，以及 Maple Mono CN。挑一個你還沒有的字體，Omarchy 會先下載它，再切換過去。它們都是 Nerd Font 版本，額外加入了頂欄和終端機所仰賴的圖示字元。

## 中文、日文與韓文

中文、日文與韓文共用許多字，但其中有些字的寫法不同，所以同一個字在某位讀者眼中看起來很正確，在另一位讀者眼中卻很陌生。在 _設定 > 地區 > 語言_ 下選取其中一種語言，或選取它的輸入法，就會為你設定相符的字形。

要自己選擇，請在終端機執行 `omarchy font cjk`，並加上以下其中一個引數：

| 引數 | 字形 |
| --- | --- |
| `jp` | 日文 |
| `kr` | 韓文 |
| `sc` | 簡體中文 |
| `tc` | 繁體中文（台灣） |
| `hk` | 繁體中文（香港） |
| `default` | 系統的選擇，也就是日文字形 |

有兩種東西不管你怎麼設定，都會保留自己的字形：網頁或文件以自身語言標記的文字，以及桌面語言為這三種語言其中之一時的整個桌面。

如果是會顯示中文的終端機，請使用 Maple Mono CN。它會自行繪製漢字，每個漢字正好佔兩格寬，風格與它的拉丁字母和圖示相同。以簡體中文安裝的 Omarchy 一開始就會使用它，之後切換語言也不會變更字體。

Maple Mono CN 永遠以中國大陸的字形繪製漢字。所以只要它擔任你的等寬字體，等寬的漢字文字看起來就是它的樣子，上面的字形設定和頁面自身的語言標籤都不會改變這一點。那些設定只會影響其他字體。
