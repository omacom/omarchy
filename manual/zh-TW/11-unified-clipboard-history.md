# 剪貼簿

Omarchy 提供給你一組（幾乎）在任何地方都能用的剪貼簿快速鍵，包括終端機在內，另外還有同時保存文字和圖片的剪貼簿歷史記錄。

| 快速鍵 | 功能 |
| ------- | ----------- |
| `Super + A` | 全選 |
| `Super + C` | 複製 |
| `Super + X` | 剪下 |
| `Super + V` | 貼上 |
| `Super + Ctrl + V` | 剪貼簿歷史記錄 |

通常在 Linux 上，你在終端機裡需要用 `Ctrl + Shift + C/V` 來複製貼上，在其他地方則要用 `Ctrl + C/V`。對於不是從小在 Linux 環境長大的人來說，這真的很難習慣！如果你是從 Mac 轉過來的，從 Super 切換到 Ctrl 也一樣。這組統一的快速鍵同時解決了這兩個問題。

先用 `Super + A`，再用 `Super + C`，就能複製已聚焦的文字欄位或支援 `Ctrl + A` 的其他應用程式裡的全部內容。在終端機裡，`Ctrl + A` 會移動到命令列開頭，而不是選取其中的文字。

_請注意，大多數[程式碼代理](32-ai.md)貼上圖片會用 `Ctrl + V`，但貼上文字會用 `Super + V`。_

### 剪貼簿歷史記錄

`Super + Ctrl + V` 會開啟剪貼簿歷史記錄，這是由 Omarchy shell 提供的，文字和圖片都適用。

| 按鍵 | 功能 |
| --- | --- |
| `Return` | 直接將該項目貼到你原本所在的應用程式 |
| `Shift + Return` | 僅複製到剪貼簿 |
| `Alt + Return` | 開啟它 |
| `Delete` | 從歷史記錄中將它移除 |
| `Shift + Delete` | 清除全部歷史記錄 |

![剪貼簿歷史記錄列出近期複製的內容，並預覽所選的項目](images/clipboard-history.webp)

你也可以直接開始輸入，來搜尋歷史記錄：

![透過輸入 "reminder"，將剪貼簿歷史記錄縮小到只剩一個項目](images/clipboard-history-search.webp)
