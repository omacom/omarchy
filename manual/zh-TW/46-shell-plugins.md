# Shell 外掛程式

幾乎你在 Omarchy 桌面上看到的一切都是外掛程式：頂部列以及上面的每個小工具、從它下拉出來的面板、全螢幕覆蓋層（例如表情符號選擇器和剪貼簿管理器）、Omarchy 選單本身、鎖定畫面，以及在背景監視你的電池並在夜間讓螢幕變暖的服務。它們全都運行在一個名為 `omarchy-shell` 的常駐程式裡，這個程式建構於 Quickshell 之上。

這對你來說很重要，因為這表示你可以關閉桌面的某些部分、把它們換掉、加入其他人製作的外掛程式，或是寫你自己的外掛程式，完全不用碰 Omarchy 原始碼的任何一行。

外掛程式有兩種：

- **內建外掛程式**隨 Omarchy 一起提供，位於 `$OMARCHY_PATH/shell/plugins/`。它們的 id 全都以 `omarchy.` 開頭，例如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。這個前綴是保留的，所以其他任何人的外掛程式都不能占用它。
- **第三方外掛程式**是你自己加入的任何東西，不管是你自己的實驗作品，還是你在網路上找到的東西。它們位於 `~/.config/omarchy/plugins/`，而且它們對 shell 的存取權限比內建外掛程式更受限。

## 查看你有哪些外掛程式

```
omarchy plugin list
```

這會列出每個外掛程式的 id、是否已啟用、是內建還是第三方、它的種類，以及它的顯示名稱。如果你要把輸出餵給其他東西處理，加上 `--json`。

## 開啟與關閉它們

使用 Omarchy 選單（`Super + Space`）裡的 _Setup > Plugins_，裡面有 Enable、Disable、Add、Clone 和 Remove，每個動作都有一個選擇器，只會列出對該動作來說合理的選項。或是從終端機執行：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

頂部列本身也是一個外掛程式，但它沒有關閉狀態。頂部列永遠恰好只有一個，所以你只能透過啟用另一個頂部列來替換它。小工具在頂部列上的位置，請見[頂部列](09-the-top-bar.md)。

Omarchy 的桌面授權提示（Polkit）需要鎖定畫面來確認你已解鎖。如果你停用了 `omarchy.lock` 又沒有一個可用的替代品，桌面會直接拒絕請求，不顯示任何提示，即使你正在使用桌面也一樣。執行 `omarchy plugin enable omarchy.lock`，然後再重試該操作。這不會改變 `sudo` 在終端機中的運作方式。

## 加入別人製作的外掛程式

先去 [plugins.omarchy.org](https://plugins.omarchy.org) 看看，那是 Omarchy shell 外掛程式的市集。第三方外掛程式就是一個 git 儲存庫，根目錄有一個 `manifest.json`，所以你只要用它的 URL 就能加入，從 _Setup > Plugins > Add_ 或終端機都可以：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在它做任何事之前，它會先顯示 URL 並要求你確認。請認真看待這一步：外掛程式是在你的桌面裡運作的未受沙箱保護的程式碼，能存取你的使用者帳戶能碰到的一切。Omarchy 會讓它的驗證服務超出第三方外掛程式的存取範圍，但那是唯一的牆。只加入你願意執行的儲存庫，並在啟用前先讀過它們的程式碼。

加入外掛程式只會複製檔案。它會下載該儲存庫、檢查它是不是有效的外掛程式、如果已有另一個外掛程式占用相同 id 就拒絕，然後把它移入 `~/.config/omarchy/plugins/<id>/`。它永遠不會執行外掛程式裡的任何東西，永遠不會執行安裝 hook，也永遠不會要求 sudo。沒有加上 `--enable` 時，它會問你要不要現在就啟用，你可以說不要，先去讀程式碼。

若要指定頂部列小工具的位置，給它一個 placement：`--section tray`、`--index 2`，或是相對於另一個小工具的 `--before`/`--after`。這樣就會直接在那個位置把它開啟，不再另外詢問。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

不給 id 時，它會更新你從 git 加入的每個外掛程式。它會在套用前先顯示 diff，如果你有它無法 fast-forward 過去的本機變更，它會拒絕更新，而如果新版本未通過驗證，它會回復原狀。

### 移除

```
omarchy plugin remove acme.weather
```

移除會先停用該外掛程式，然後如果它來自 git 就刪除它（儲存庫還在線上），如果是符號連結就解除連結。手動建立、沒有 git 儲存庫的外掛程式資料夾，則會被移到外掛程式目錄裡一個帶時間戳記的備份，而不是直接刪除。

## 複製內建外掛程式來修改

這是我最喜歡的部分。如果你想改變某個內建小工具的行為，不要編輯 `$OMARCHY_PATH` 底下的檔案。那些檔案屬於套件，下一次更新就會把它們覆寫掉。改成複製它：

```
omarchy plugin clone omarchy.clock
```

這會把整個外掛程式複製到 `~/.config/omarchy/plugins/dhh.clock`（那是你的使用者名稱，不是我的），把它重新命名為 "My Clock"，啟用它，並把 shell 從內建版本切換到你的副本，同時保留既有頂部列小工具的位置和設定。加上 `--edit` 就能馬上在你的 `$EDITOR` 裡開啟新目錄，這正是選單裡 _Setup > Plugins > Clone_ 幫你做的事。

使用者名稱前綴讓你的副本的 id 屬於你，所以分享出去時不會跟任何其他人的撞在一起。任何參照 `omarchy.clock` 的東西都會被導向你的副本，所以其他東西都不用更新。而如果你把它搞砸了，`omarchy plugin remove dhh.clock` 就會把內建版本放回來。

只要把檔案儲存在 `~/.config/omarchy/plugins/` 底下的任何地方，外掛程式就會自動重新載入，所以你可以把編輯器開著，看著你的變更即時生效。

## 撰寫你自己的外掛程式

外掛程式是一個目錄，裡面有一個 `manifest.json` 和一些 QML，QML 是 Quickshell 介面所用的語言。manifest 會宣告 `schemaVersion: 1`、一個 `id`、`name`、`version`、一個或多個 `kinds`，以及一個 `entryPoints` 物件，指向每個種類對應的 QML 檔案：

| Kind | What it is |
|------|------------|
| `bar-widget` | 作用中的頂部列可以放進某個區段的元件 |
| `panel` | 持續存在或被喚出的浮動視窗 |
| `overlay` | 全螢幕覆蓋層 |
| `menu` | 被喚出的選單介面 |
| `service` | 沒有 UI 的 headless singleton |
| `bar` | 替換內建頂部列的完整頂部列 |

一個外掛程式可以同時宣告多個種類：媒體外掛程式同時是 `service` 和 `bar-widget`。頂部列小工具還會多一個 `barWidget` 區塊，裡面有顯示名稱、分類、選用的 `defaultSection`，以及 `allowMultiple`，用來表示在頂部列上放一個以上是否有意義。大多數小工具會把它設為 `false`；間隔元件和指示器則把它設為 `true`。

在發布任何東西之前，先檢查它：

```
omarchy plugin validate ./my-plugin
```

這會執行 shell 在載入時所做的相同檢查：schema 版本、必填欄位、id 不是保留的、entry points 是安全的相對路徑且實際存在、你宣告的每個種類都有一個 entry point，以及資料夾裡任何地方都沒有符號連結。

有關外掛程式開發，請參閱 [shell 參考文件](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方外掛程式目錄](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方外掛程式能做與不能做的事

- 第三方外掛程式會取得一個限定於它自身服務和生命週期的介面，無法直接存取驗證服務。視覺外掛程式仍然共用 shell 的 QML scene，而且所有外掛程式程式碼都以你的使用者帳戶能碰到的一切權限運行。
- 內建外掛程式的副本只保留它原本所需的設定和 UI 呼叫。
- 替代的頂部列可以顯示已安裝的小工具，但一個依賴自己背景服務的第三方小工具，在那裡可能會功能受限，因為頂部列不被允許要求另一個外掛程式的即時服務。如果這樣的小工具需要它的配套服務，請切換回內建的 `omarchy.bar`。

### 啟用狀態如何儲存

啟用狀態存放在 `~/.config/omarchy/shell.json`。第三方外掛程式只有在它的 id 出現在那個檔案的某處時才算啟用：作為頂部列版面配置項目、作為 `plugins[]` 裡的一個項目，或作為 `bar.id`。不是頂部列小工具的內建外掛程式則剛好相反：它們預設開啟，只有被列入 `disabledPlugins[]` 時才會關閉。

## 與全世界分享你的作品

一旦你做出了一個你喜歡的東西，把它放進一個公開的 git 儲存庫。這就是整個發布機制：任何人接著都能對你的 URL 執行 `omarchy plugin add`，幾秒內就能讓它跑起來。

為了幫助人們真的找到它，把它列在 [plugins.omarchy.org](https://plugins.omarchy.org) 上。當你在想是不是已經有人做出了你正要寫的那個小工具時，那裡也是第一個該去看的地方。開始動手之前，先去逛逛！
