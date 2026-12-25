# Shell 外掛

你在 Omarchy 桌面上看到的幾乎一切都是外掛：頂部列與其上的每個小工具、從頂部列下拉的面板、像 emoji 選擇器和剪貼簿管理員這類全螢幕覆蓋層、Omarchy 選單本身、鎖定畫面，以及在背景監看你的電池並在夜間讓螢幕色溫變暖的服務。它們全都在一個稱為 `omarchy-shell` 的常駐程式中執行，該程式建構於 Quickshell 之上。

這對你來說很重要，因為這代表你可以關閉桌面的一部分、將其換掉、加入別人製作的外掛，或撰寫你自己的外掛，而無需動到 Omarchy 原始碼的任何一行。

外掛有兩種：

- **內建外掛**隨 Omarchy 一同提供，位於 `$OMARCHY_PATH/shell/plugins/`。它們的 id 全都以 `omarchy.` 開頭，例如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。此前綴為保留字，因此其他任何人的外掛都無法使用它。
- **第三方外掛**是你自行加入的任何外掛，可以是你自己的實驗作品，或是你在網路上找到的東西。它們位於 `~/.config/omarchy/plugins/`，而且它們能看到的 shell 範圍比內建外掛更為有限。

## 查看你擁有的外掛

```
omarchy plugin list
```

這會列出每個外掛的 id、是否已啟用、是內建還是第三方、它的種類，以及它的顯示名稱。如果你要將輸出餵給其他程式，請加上 `--json`。

## 開啟與關閉外掛

使用 Omarchy 選單（`Super + Space`）中的 _設定 > 外掛_，其中有 Enable、Disable、Add、Clone 和 Remove，每個選項都有一個選擇器，只會提供對該操作有意義的外掛。或者從終端機執行：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

列本身也是一個外掛，但沒有關閉狀態。永遠都恰好只有一條列，因此你要透過啟用另一條列來取代它。小工具在列上的位置，請參見[頂部列](09-the-top-bar.md)。

## 加入別人製作的外掛

先到 [plugins.omarchy.org](https://plugins.omarchy.org)，那是 Omarchy shell 外掛的市集。第三方外掛就是一個在根目錄有 `manifest.json` 的 git 儲存庫，所以你可以用它的 URL 來加入它，從 _設定 > 外掛 > Add_ 或終端機執行：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在執行任何動作之前，它會顯示該 URL 並要求你確認。請認真看待這一步：外掛是在你的桌面內執行的未受沙箱隔離程式碼，能觸及你的使用者帳號所能觸及的一切。Omarchy 讓第三方外掛無法觸及其驗證服務，但那是唯一的牆。只加入你願意執行的儲存庫，並在啟用它們之前先閱讀它們。

加入外掛只會複製檔案。它會下載儲存庫、確認它是一個有效的外掛、若另一個外掛已使用相同的 id 則拒絕加入，並將它移動到 `~/.config/omarchy/plugins/<id>/`。它永遠不會執行外掛中的任何東西，永遠不會執行安裝 hook，也永遠不會要求 sudo。沒有 `--enable` 時，它會詢問你是否要立即啟用它，你可以說不，先去閱讀程式碼。

若要指定列小工具的位置，請給它一個放置方式：`--section tray`、`--index 2`，或相對於另一個小工具的 `--before`/`--after`。這樣會直接在該位置啟用它，而不會再詢問。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

不帶 id 時，它會更新所有你從 git 加入的外掛。它會在套用之前顯示 diff，若你有它無法 fast-forward 越過的本機變更則拒絕更新，並且在新版本未通過驗證時回復原狀。

### 移除

```
omarchy plugin remove acme.weather
```

移除時會先停用該外掛，然後若它來自 git 則將其刪除（儲存庫仍在線上），若它是符號連結則將其解除連結。沒有 git 儲存庫的手工外掛資料夾，會被移動到外掛目錄內帶有時間戳記的備份中，而不是直接刪除。

## 複製內建外掛來修改

這是我最喜歡的部分。如果你想改變某個內建小工具的行為，不要編輯 `$OMARCHY_PATH` 底下的檔案。那些檔案屬於套件，下一次更新就會覆寫它們。改用複製的方式：

```
omarchy plugin clone omarchy.clock
```

這會將整個外掛複製到 `~/.config/omarchy/plugins/dhh.clock`（是你的使用者名稱，不是我的）、將其重新命名為 "My Clock"、將其啟用，並將 shell 從內建版本切換到你的副本，同時保留現有列小工具的位置與設定。加上 `--edit` 可立即在你的 `$EDITOR` 中開啟新目錄，而選單中的 _設定 > 外掛 > Clone_ 就會為你這樣做。

使用者名稱前綴讓你的複製品的 id 維持為你的，因此分享它時不會與其他任何人的衝突。任何原本參照 `omarchy.clock` 的東西，都會被導向到你的複製品，所以其他任何東西都不需要更新。而且如果你把它弄得一團糟，`omarchy plugin remove dhh.clock` 就能把內建版本恢復回來。

將檔案儲存在 `~/.config/omarchy/plugins/` 底下的任何位置，都會自動重新載入該外掛，所以你可以開著編輯器，看著你的變更生效。

## 撰寫你自己的外掛

外掛是一個帶有 `manifest.json` 和一些 QML 的目錄，QML 是撰寫 Quickshell 介面所用的語言。manifest 會宣告 `schemaVersion: 1`、一個 `id`、`name`、`version`、一個或多個 `kinds`，以及一個 `entryPoints` 物件，指向每種種類的 QML 檔案：

| 種類 | 它是什麼 |
|------|------------|
| `bar-widget` | 目前的列可以放入某個區段的元件 |
| `panel` | 常駐或喚出的浮動視窗 |
| `overlay` | 全螢幕覆蓋層 |
| `menu` | 喚出的選單介面 |
| `service` | 沒有 UI 的無頭單例 |
| `bar` | 取代內建列的完整列 |

一個外掛可以同時宣告多個種類：媒體外掛同時是 `service` 和 `bar-widget`。列小工具會多得到一個 `barWidget` 區塊，其中有顯示名稱、分類、選用的 `defaultSection`，以及 `allowMultiple`，用來說明在列上放多個是否有意義。大多數小工具將它設為 `false`；間隔元件和指示器則將它設為 `true`。

在你發布任何東西之前，先檢查它：

```
omarchy plugin validate ./my-plugin
```

這會執行 shell 在載入時所做的相同檢查：schema 版本、必要欄位、不是保留字的 id、安全且確實存在的相對路徑進入點、你所宣告的每個種類都有一個進入點，以及資料夾內任何地方都沒有符號連結。

如需外掛開發資訊，請參見 [shell 參考文件](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方外掛目錄](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方外掛能做與不能做的事

- 第三方外掛會獲得一個限定在其自身服務與生命週期範圍內的介面，無法直接存取驗證服務。視覺外掛仍共享 shell 的 QML 場景，而且所有外掛程式碼都是以你的使用者帳號所能觸及的一切來執行。
- 內建外掛的複製品只會保留其原版所需的設定與 UI 呼叫。
- 替代列可以顯示已安裝的小工具，但依賴自身背景服務的第三方小工具在那裡功能可能受限，因為列不被允許要求另一個外掛的即時服務。若這樣的小工具需要其配套服務，請切換回內建的 `omarchy.bar`。

### 啟用狀態的儲存方式

啟用狀態位於 `~/.config/omarchy/shell.json`。第三方外掛恰好在其 id 出現在該檔案某處時才啟用：作為列版面配置項目、作為 `plugins[]` 中的項目，或作為 `bar.id`。不是列小工具的內建外掛則恰好相反：它們預設為開啟，只有在列在 `disabledPlugins[]` 中時才會關閉。

## 與全世界分享你的外掛

一旦你做出了一個你喜歡的東西，把它放入一個公開的 git 儲存庫。那就是整個散布機制：任何人之後都可以對你的 URL 執行 `omarchy plugin add`，並在幾秒內讓它執行起來。

為了幫助人們真的找到它，請將它列在 [plugins.omarchy.org](https://plugins.omarchy.org)。當你在想是否已有人做出了你正要撰寫的小工具時，那也是第一個該去看的地方。在你開始之前先逛一逛！
