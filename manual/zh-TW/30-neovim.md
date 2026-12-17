# Neovim

[Neovim](https://neovim.io/) 是一款在終端機中執行的鍵盤導向文字編輯器。它不是新安裝時的預設編輯器（那是 [Plain](20-guis.md#plain)），但它隨附安裝了一套完整的設定，也就是 `omarchy-nvim` 套件，經過用心調校，展現開箱即用所能達到的最佳效果。讓你不必寫任何一行設定！它建構於 [LazyVim](https://www.lazyvim.org/) 之上，這是一套 Neovim 外掛與設定的發行版。超厲害。

Neovim 是 [vi 編輯器](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) 的現代實作，vi 是 Bill Joy 早在 1976 年就創造出來的。它是一款模式編輯器，插入模式與命令模式彼此分離；一旦你學會那套深不可測的鍵盤命令中哪怕只是一小部分，它也會變成一種超能力。但它的學習曲線也確實相當陡峭！

## 啟動 Neovim

通常最簡單的做法，是從終端機操作 Neovim：先切換到你想工作的目錄，然後輸入 `n`。`n` 是 `nvim` 的別名，預設會開啟目前的目錄。你可以用 `n myfile.txt` 開啟單一檔案。

`Super + Shift + N` 會啟動你的預設編輯器，在新安裝時是 Plain。在 _設定 > 預設值 > 編輯器_ 底下選擇 Neovim，就能改為啟動 Neovim。

## 學習 vim

如果你完全沒接觸過 vim 風格的編輯方式，我推薦你去看看 YouTube 上的 [ThePrimeagen 的 Vim As Your Editor 系列](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R)。那會教你基本功。只是要知道，它和你比較熟悉的主流編輯器不同，你需要花更長的時間才能掌握 vim 的基本熟練度。但一旦學會，回報也更大。

如果你想學會 vim 的基本語言，我寫過關於 [三段式語法](https://world.hey.com/dhh/wonderful-vi-a1d034d3) 的文章，說明如何使出那些帥氣的連續技！

Neovim 基本上可以無限自訂。如果你真的想玩到極致，你可以從零開始打造自己的 Neovim 設定。這裡有一門很棒的課程，是 [Typecraft 講授如何從零設定 Neovim](https://www.youtube.com/watch?v=zHTeCSVAFNY)。而 [ThePrimeagen 也有一門](https://www.youtube.com/watch?v=w7i4amO_zaE)。

## LazyVim 基礎

我不會在這篇簡短的介紹裡教你 vim，但我可以示範一些 LazyVim 的基本用法，以及如何四處移動。

首先，Neovim 有 leader 鍵的概念。那基本上是通往所有命令的入口。LazyVim 已將它設為 `Space`。所以只要按下它，等一秒，你就會看到一堆選項直接在畫面上說明。

以下是我一直都在用的一些基本命令：

- `Space Space` - 模糊搜尋目前目錄中的任何檔案。
- `Space S G` - 使用 grep 搜尋所有檔案，並提供預覽。
- `Space E` - 開關檔案樹。
- `Ctrl + W W` - 在檔案樹與編輯器之間來回切換。
- `Shift + H` - 在開啟的分頁之間向左移動（vim 稱之為 buffers）。
- `Shift + L` - 在開啟的分頁之間向右移動。
- `Space B D` - 關閉一個分頁。
- `Space B O` - 關閉目前分頁以外的所有其他分頁。
- `Space G G` - 從目前目錄在浮動窗格中啟動 LazyGit。
- `Space U W` - 切換軟換行。

當你在檔案樹中時（按 `Space E` 顯示，再按 `Ctrl + W W` 切換過去），你可以用 `a` 新增檔案，或用 `A` 新增目錄。在檔案樹中按 `?` 就能看到所有命令。

你可以在 [LazyVim Keymaps 頁面](https://www.lazyvim.org/keymaps) 查看所有可用的命令，上面這些也收錄在 [快捷鍵](10-hotkeys.md#neovim-w-lazyvim) 參考中。

## 用 Neovim 進行 sudo 編輯

如果你需要編輯只有管理員（root）才能變更的檔案，請執行 `sudoedit /etc/sudoers.d/00-sudo-only-file`。它會開啟你的預設編輯器，所以如果你想在那裡使用 Neovim 並搭配你所有的外掛，請在 _設定 > 預設值 > 編輯器_ 底下將它設為 Neovim。
