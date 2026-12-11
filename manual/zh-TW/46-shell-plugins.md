# Shell 外掛

你在 Omarchy 桌面上看到的幾乎所有東西都是外掛：頂部列和上面的每個小工具、從它垂落下來的面板、像是表情符號選擇器和剪貼簿管理員這類全螢幕覆蓋層、Omarchy 選單本身、鎖定畫面，以及在背景監看你的電池並在夜間讓螢幕變暖的服務。它們全都運行在一個名為 `omarchy-shell` 的長期運作程式裡，該程式以 Quickshell 為基礎打造。

這對你的重要性在於，這表示你可以關閉桌面的某些部分、將它們換掉、加入其他人製作的外掛，或是撰寫你自己的外掛，全都不用動到 Omarchy 原始碼的任何一行。

外掛共有兩種：

- **內建外掛**隨 Omarchy 一同提供，位於 `$OMARCHY_PATH/shell/plugins/`。它們的 id 全都以 `omarchy.` 開頭，例如 `omarchy.clock`、`omarchy.network` 和 `omarchy.notifications`。該前綴是保留的，所以其他人的外掛都無法宣稱使用它。
- **第三方外掛**是你自己加入的任何東西，你自己的實驗成果，或是你在網路上找到的東西。它們位於 `~/.config/omarchy/plugins/`，而且相較於內建外掛，它們能看到的 shell 範圍更受限。

## 查看你擁有的外掛

```
omarchy plugin list
```

這會列出每個外掛的 id、是否已啟用、是內建還是第三方、它的 kinds，以及它的顯示名稱。如果你要將輸出餵給其他程式，請加上 `--json`。

## 開啟與關閉外掛

使用 Omarchy 選單（`Super + Space`）中的 _Setup > Plugins_，其中有 Enable、Disable、Add、Clone 和 Remove，每一個都有一個選擇器，只會提供對該操作有意義的外掛。或是從終端機操作：

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

頂部列本身就是一個沒有關閉狀態的外掛。頂部列永遠恰好只有一個，所以你只能透過啟用另一個頂部列來取代它。至於小工具在頂部列上的位置，請參閱[頂部列](09-the-top-bar.md)。

## 加入其他人製作的外掛

從 [plugins.omarchy.org](https://plugins.omarchy.org) 開始，那是 Omarchy shell 外掛的市集。第三方外掛就是一個在根目錄有 `manifest.json` 的 git 儲存庫，所以你可以透過它的 URL 來加入它，從 _Setup > Plugins > Add Plugin_ 或終端機操作：

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在它做任何事之前，它會先顯示該 URL，並要求你確認。請認真看待這件事：外掛是在你的桌面內運行的未受沙箱隔離的程式碼，能觸及你的使用者帳號所能觸及的一切。Omarchy 會讓它的驗證服務遠離第三方外掛的觸及範圍，但那是唯一的防護牆。只加入你願意運行的儲存庫，並在啟用之前先閱讀它們的內容。

加入外掛只會複製檔案。它會下載該儲存庫，檢查它是否為有效的外掛，如果已有另一個外掛宣稱使用相同的 id 就拒絕，並將它移入 `~/.config/omarchy/plugins/<id>/`。它絕不會運行外掛中的任何東西，絕不會執行安裝 hook，也絕不會要求 sudo 權限。沒有加上 `--enable` 的話，它會詢問你是否要現在就開啟它，你可以說不，然後先去閱讀程式碼。

若要指定列小工具的位置，可以給它一個 placement：`--section tray`、`--index 2`，或是相對於另一個小工具的 `--before`/`--after`。這樣就會直接在該位置開啟它，不再多問。

### 更新

```
omarchy plugin update acme.weather
omarchy plugin update
```

如果不帶 id，它會更新所有你從 git 加入的外掛。它會在套用前先讓你看 diff，如果你有它無法 fast-forward 越過的本地變更，它會拒絕更新，而且如果新版本未通過驗證，它會回復到先前的狀態。

### 移除

```
omarchy plugin remove acme.weather
```

移除時會先停用該外掛，然後如果它是從 git 來的，就將它刪除（該儲存庫依然存在於網路上），如果是符號連結，則取消連結。沒有 git 儲存庫的手工外掛資料夾，則會被移往外掛目錄內一個帶有時間戳記的備份，而不是直接刪除。

## 複製內建外掛以便修改

這是我最喜歡的部分。如果你想改變某個內建小工具的行為，不要編輯 `$OMARCHY_PATH` 底下的檔案。那些檔案屬於該套件，下一次更新就會將它們覆寫掉。改用複製的方式：

```
omarchy plugin clone omarchy.clock
```

這會把整個外掛複製到 `~/.config/omarchy/plugins/dhh.clock`（那是你的使用者名稱，不是我的），將它重新命名為 "My Clock"，啟用它，並將 shell 從內建外掛切換到你的複本，同時保留現有列小工具的位置與設定。加上 `--edit` 就可以立刻在你的 `$EDITOR` 中開啟新目錄，這正是選單中的 _Setup > Plugins > Clone Plugin_ 為你做的事。

使用者名稱前綴能讓你的複本 id 保持專屬於你，所以分享它時不會和任何其他人的相衝突。任何原本參照 `omarchy.clock` 的東西都會被導向你的複本，所以其他地方都不需要更新。而且如果你把它弄得一團糟，`omarchy plugin remove dhh.clock` 就會把內建外掛還原回來。

在 `~/.config/omarchy/plugins/` 底下任何地方儲存檔案，都會自動重新載入該外掛，所以你可以讓編輯器保持開啟，親眼看著你的變更落地生效。

## 撰寫你自己的外掛

外掛就是一個包含 `manifest.json` 和一些 QML 的目錄，QML 是 Quickshell 介面的撰寫語言。該 manifest 宣告了 `schemaVersion: 1`、一個 `id`、`name`、`version`、一個或多個 `kinds`，以及一個 `entryPoints` 物件，該物件指向每一種 kind 對應的 QML 檔案：

| Kind | 它是什麼 |
|------|------------|
| `bar-widget` | 作用中頂部列可以放入某個區塊的元件 |
| `panel` | 常駐或被召喚的浮動視窗 |
| `overlay` | 全螢幕覆蓋層 |
| `menu` | 被召喚的選單介面 |
| `service` | 沒有 UI 的無頭 singleton |
| `bar` | 用來取代內建頂部列的完整頂部列 |

一個外掛可以同時宣告多種 kinds：媒體外掛同時是 `service` 和 `bar-widget`。列小工具會多得到一個 `barWidget` 區塊，其中包含顯示名稱、類別、選擇性的 `defaultSection`，以及 `allowMultiple`，後者表示在頂部列上放置多個是否合理。大多數小工具會將它設為 `false`；分隔間隔與指示器則會設為 `true`。

在你發佈任何東西之前，先檢查它：

```
omarchy plugin validate ./my-plugin
```

這會執行 shell 在載入時會執行的相同檢查：schema 版本、必填欄位、未被保留的 id、安全且確實存在的相對路徑進入點、你所宣告的每一種 kind 都有一個進入點，以及資料夾內任何地方都不存在符號連結。

如需外掛開發資訊，請參閱 [shell 參考文件](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方外掛目錄](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

### 第三方外掛能做與不能做的事

- 第三方外掛會取得一個範圍限定在其自身服務與生命週期內的介面，無法直接存取驗證服務。視覺外掛仍會共用 shell 的 QML 場景，且所有外掛程式碼都會以能觸及你的使用者帳號所能觸及一切的權限運行。
- 內建外掛的複本只保留其原本所需的設定與 UI 呼叫。
- 替代的頂部列可以顯示已安裝的小工具，但依賴其自身背景服務的第三方小工具在該頂部列上可能會功能受限，因為該頂部列不被允許去請求另一個外掛的即時服務。如果這樣的小工具需要它的配套服務，請切換回內建的 `omarchy.bar`。

### 啟用狀態如何儲存

啟用狀態儲存在 `~/.config/omarchy/shell.json` 裡。第三方外掛只有在它的 id 出現在該檔案某處時，才算是啟用：作為列版面配置的一筆資料、作為 `plugins[]` 中的一筆資料，或是作為 `bar.id`。不是列小工具的內建外掛則剛好相反：它們預設為開啟，只有在被列入 `disabledPlugins[]` 時才會關閉。

## 與全世界分享你的外掛

當你做出了自己喜歡的東西後，把它放進一個公開的 git 儲存庫。這就是整個散佈機制：之後任何人都能對你的 URL 執行 `omarchy plugin add`，並在幾秒鐘內讓它運行起來。

為了幫助人們真正找到它，請將它列在 [plugins.omarchy.org](https://plugins.omarchy.org) 上。當你好奇是否已經有人做出了你正準備要寫的那個小工具時，那也是第一個該去查看的地方。在你開始之前，先去逛一逛！
