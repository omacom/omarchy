# Shell 外掛

你在 Omarchy 桌面上看到的幾乎所有東西都是外掛：頂部列和上面的每個小工具、從頂部列下拉的面板、像是表情符號選擇器和剪貼簿管理器這類全螢幕覆蓋層、Omarchy 選單本身、鎖定畫面，以及在背景監看你的電池並在夜間讓螢幕色溫變暖的服務。它們全都運行在一個名為 `omarchy-shell` 的長期運行程式裡，這個程式建立在 Quickshell 之上。

這件事對你之所以重要，是因為這代表你可以關閉桌面的某些部分、把它們換掉、加入別人製作的外掛，或是自己寫一個，完全不需要碰 Omarchy 原始碼的任何一行。

外掛有兩種：

- **內建外掛**隨 Omarchy 一起提供，位於 `$OMARCHY_PATH/shell/plugins/`。它們的 id 全都以 `omarchy.` 開頭，例如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。這個前綴是保留的，所以其他人的外掛都不能占用它。
- **第三方外掛**是你自己加入的任何東西，不管是你自己的實驗作品，還是你在網路上找到的東西。它們位於 `~/.config/omarchy/plugins/`，而且它們能看到的 shell 範圍比內建外掛更有限。

## 查看你有哪些外掛

```
omarchy plugin list
```

這會列出每個外掛的 id、是否已啟用、是內建還是第三方、它的種類，以及它的顯示名稱。如果你要把輸出餵給其他東西處理，加上 `--json`。

## 開啟與關閉

使用 Omarchy 選單（`Super + Space`）裡的 _設定 > 外掛_，裡面有啟用、停用、新增、複製和移除，每個動作都有一個選擇器，只會提供對該動作有意義的外掛。或是從終端機執行：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

頂部列本身也是一個外掛，而且沒有關閉狀態。永遠只會有一個頂部列，所以你要用啟用另一個頂部列的方式來取代它。小工具在頂部列上的位置，詳見[頂部列](09-the-top-bar.md)。

Omarchy 的桌面授權提示（Polkit）需要鎖定畫面來確認你已解鎖。如果你停用了 `omarchy.lock` 卻沒有可用的替代品，桌面就會直接拒絕請求而不顯示提示，即使你正在使用桌面也一樣。執行 `omarchy plugin enable omarchy.lock`，然後重試該動作。這不會改變 `sudo` 在終端機裡的運作方式。

## 新增別人製作的外掛

從 [plugins.omarchy.org](https://plugins.omarchy.org) 開始逛，那是 Omarchy shell 外掛的市集。第三方外掛就是一個根目錄裡有 `manifest.json` 的 git 儲存庫，所以你可以用它的 URL 來新增，透過 _設定 > 外掛 > 新增_ 或終端機都可以：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在它做任何事之前，它會顯示 URL 並要求你確認。請認真看待這一步：外掛是未經沙箱隔離的程式碼，在你的桌面裡運行，而且能存取你的使用者帳號能碰到的一切。Omarchy 讓它的驗證服務超出第三方外掛能觸及的範圍，但那是唯一的防線。只加入你願意運行的儲存庫，而且在啟用之前先讀過它們的程式碼。

新增外掛只會複製檔案。它會下載儲存庫、檢查它是不是有效的外掛、如果有另一個外掛已經占用同一個 id 就拒絕加入，然後把它移到 `~/.config/omarchy/plugins/<id>/`。它永遠不會運行外掛裡的任何東西、永遠不會執行安裝鉤子，也永遠不會要求 sudo。沒有 `--enable` 的話，它會問你現在是否要開啟它，你可以說不要，先去讀程式碼。

若要指定頂部列小工具的位置，給它一個放置方式：`--section tray`、`--index 2`，或是用 `--before`/`--after` 放在另一個小工具的前面或後面。這會直接在那個位置把它開啟，不再多問。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

沒有給 id 的話，它會更新你從 git 加入的每個外掛。它在套用更新之前會先讓你看 diff，而且會拒絕會覆蓋本機編輯或被忽略檔案的更新。它會把更新和任何保留下來的本機編輯一起驗證，然後才變更已安裝的副本。如果驗證失敗，已安裝的版本和本機編輯都會保持原樣。

### 移除

```
omarchy plugin remove acme.weather
```

移除時會先停用外掛，然後如果它來自 git，就刪除它（儲存庫還在線上），如果是符號連結，就解除連結。手動製作、沒有 git 儲存庫的外掛資料夾，會被移到外掛目錄裡一個帶有時間戳記的備份，而不是直接刪除。

## 複製內建外掛來修改

這是我最喜歡的部分。如果你想改變某個內建小工具的行為，不要編輯 `$OMARCHY_PATH` 底下的檔案。那些檔案屬於套件，下一次更新就會覆蓋掉它們。改成複製一份：

```
omarchy plugin clone omarchy.clock
```

這會把整個外掛複製到 `~/.config/omarchy/plugins/dhh.clock`（是你的使用者名稱，不是我的），把它重新命名為 "My Clock"，啟用它，並把 shell 從內建版本切換到你的副本，同時保留既有頂部列小工具的位置和設定。加上 `--edit` 就會立刻在你的 `$EDITOR` 裡開啟新目錄，這也是選單裡的 _設定 > 外掛 > 複製_ 會為你做的事。

使用者名稱前綴讓你的複製版 id 屬於你自己，所以分享它時不會和任何其他人的衝突。任何參照 `omarchy.clock` 的東西都會被導向你的複製版，所以其他東西都不需要更新。而且如果你把它搞砸了，`omarchy plugin remove dhh.clock` 就會把內建版本恢復回來。

在 `~/.config/omarchy/plugins/` 底下的任何位置儲存檔案，都會自動重新載入外掛，所以你可以讓編輯器一直開著，看著你的變更即時生效。

## 自己撰寫外掛

外掛是一個目錄，裡面有一個 `manifest.json` 和一些 QML，QML 是撰寫 Quickshell 介面所用的語言。manifest 會宣告 `schemaVersion: 1`、一個 `id`、`name`、`version`、一個或多個 `kinds`，以及一個 `entryPoints` 物件，指向每種種類對應的 QML 檔案：

| Kind | What it is |
|------|------------|
| `bar-widget` | 使用中的頂部列可以放入某個區段的元件 |
| `panel` | 常駐或可喚出的浮動視窗 |
| `overlay` | 全螢幕覆蓋層 |
| `menu` | 可喚出的選單介面 |
| `service` | 沒有 UI 的無介面單例 |
| `bar` | 取代內建頂部列的完整頂部列 |

一個外掛可以同時宣告好幾種種類：媒體外掛同時是 `service` 和 `bar-widget`。頂部列小工具會多得到一個 `barWidget` 區塊，裡面有顯示名稱、分類、選用的 `defaultSection`，以及 `allowMultiple`，用來表示在頂部列上放一個以上是否有意義。大多數小工具會把它設為 `false`；間隔元件和指示器會把它設為 `true`。

在你發布任何東西之前，先檢查它：

```
omarchy plugin validate ./my-plugin
```

這會執行 shell 在載入時所做的相同檢查：schema 版本、必填欄位、不是保留名稱的 id、安全的相對路徑且確實存在的入口點、你所宣告的每種種類都有一個入口點，以及資料夾裡任何地方都沒有符號連結。

如需外掛開發資訊，請參閱 [shell 參考文件](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方外掛目錄](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方外掛能做什麼、不能做什麼

- 第三方外掛會得到一個限定在其自身服務和生命週期範圍內的介面，無法直接存取驗證服務。視覺外掛仍會共用 shell 的 QML 場景，而且所有外掛程式碼都是以你的使用者帳號能存取的一切來運行。
- 內建外掛的複製版只會保留其原始版本所需的設定和 UI 呼叫。
- 替代頂部列可以顯示已安裝的小工具，但依賴自身背景服務的第三方小工具在替代頂部列上可能功能受限，因為頂部列不被允許要求另一個外掛的即時服務。如果這樣的小工具需要它的配套服務，請切換回內建的 `omarchy.bar`。

### 啟用狀態如何儲存

啟用狀態存放在 `~/.config/omarchy/shell.json`。第三方外掛的 id 只要出現在該檔案的任何地方，它就是已啟用的狀態：作為頂部列版面配置項目、作為 `plugins[]` 裡的一個項目，或是作為 `bar.id`。不是頂部列小工具的內建外掛則剛好相反：它們預設是開啟的，只有被列在 `disabledPlugins[]` 裡時才會關閉。

## 與全世界分享你的作品

一旦你做出了自己喜歡的東西，把它放進一個公開的 git 儲存庫。這就是整個發布機制：任何人都可以對你的 URL 執行 `omarchy plugin add`，幾秒鐘內就能讓它運行起來。

為了幫助人們真的找到它，把它列到 [plugins.omarchy.org](https://plugins.omarchy.org) 上。當你在想是不是已經有人做出了你正要寫的小工具時，那裡也是第一個該去看的地方。開始動手之前先逛一逛！
