# Shell 外掛程式

Omarchy 桌面是以單一且長期執行的 Quickshell 程序在運作，名稱為 `omarchy-shell`，而你在螢幕上看到的幾乎所有東西，都是其中的外掛程式。頂部列是外掛程式。從頂部列下拉的面板是外掛程式，像表情符號選擇器和剪貼簿管理器這類全螢幕覆蓋介面是外掛程式，Omarchy 選單本身是外掛程式，鎖定畫面、polkit 對話框，以及在背景監看電池狀態並在夜間調暖螢幕的無介面服務，也全都是外掛程式。

這不只是實作細節。這代表你可以關閉桌面的某些部分、把它們換掉，或是自己編寫新的外掛程式，全都不必碰 Omarchy 原始碼的任何一行。

第一方外掛程式隨 Omarchy 一同發布，位於 `$OMARCHY_PATH/shell/plugins/`。你自己加入的任何東西——你自己的實驗作品，或是你在 GitHub 上找到的東西——則位於 `~/.config/omarchy/plugins/`。兩者在啟動時都以相同方式被發現，但內建外掛程式會取得受信任的 shell 介面，第三方外掛程式則只會取得受限的介面，範圍僅限於其自身的服務與生命週期。內建外掛程式的複製版本，只會保留原有行為所需的來源專屬設定與 UI 呼叫。

## 查看你擁有什麼

```
omarchy plugin list
```

這會列出所有已發現的外掛程式，包括其 id、是否已啟用、屬於第一方還是第三方、其 kinds，以及其顯示名稱。如果你要把輸出餵給其他程式，加上 `--json`。

外掛程式 id 具備命名空間。內建外掛程式全都以 `omarchy.` 開頭——`omarchy.clock`、`omarchy.network`、`omarchy.notifications`——而且這個命名空間是保留的，第三方外掛程式永遠不能宣稱使用它。

## 啟用與停用外掛程式

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

或是使用選單：_Setup > Plugins_ 裡有 Enable、Disable、Add、Clone 和 Remove，每個選項都有一個選擇器，只會提供對該操作合理的選項。

啟用狀態儲存在 `~/.config/omarchy/shell.json`，而兩種類型的外掛程式，其規則略有不同。第三方外掛程式只有在其 id 出現在該檔案的某處時才算啟用——作為頂部列版面配置項目、作為 `plugins[]` 中的項目，或是作為 `bar.id`。不是頂部列小工具的第一方外掛程式則正好相反：它們預設為啟用，只有被列在 `disabledPlugins[]` 中時才會關閉。

完整的頂部列外掛程式根本沒有關閉狀態。永遠都只會恰好有一個頂部列，所以你要用啟用另一個頂部列來取代它。頂部列小工具的 placement 說明位於[頂部列](05-the-top-bar.md)。

## 從 git 新增外掛程式

第三方外掛程式就是一個 git 儲存庫，其根目錄有一個 `manifest.json`。

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

在做任何事之前，它會直白地告訴你，外掛程式會以任意、未經沙箱隔離的程式碼形式，在你長期執行的 shell 程序內運行，並向你顯示 URL，然後要求你確認。請認真看待這件事。第三方外掛程式介面不會直接暴露驗證服務，而取代用的頂部列只會取得有限的功能，用於已設定的非驗證 UI。視覺外掛程式仍然共用 shell 的 QML 場景，而且可以走訪一般的父物件，同時所有外掛程式程式碼都能存取你的使用者帳號所能存取的一切。驗證狀態則另行受到保護，方法是讓這些服務置於可到達的宿主物件圖之外。只新增你願意執行的儲存庫，而且在啟用它們之前先讀過內容。

取代用的頂部列可以呈現已安裝的小工具，但以服務為後盾的第三方小工具在該頂部列上可能功能受限，因為頂部列不被允許要求另一個外掛程式的即時服務物件。若某個小工具需要其配套服務，請切換回內建的 `omarchy.bar`。

接著它會把儲存庫複製到暫存目錄，驗證 manifest，若另一個外掛程式已宣稱使用該 id 就拒絕安裝，然後把它移到 `~/.config/omarchy/plugins/<id>/`。若沒有 `--enable`，它會問你是否要現在啟用它，你可以說不要，先去讀程式碼。若要指定頂部列小工具的位置，請給它一個 placement——`--section tray`、`--index 2`，或是在另一個小工具 `--before`/`--after`——它就會直接在那裡啟用，不再多問。它永遠不會執行外掛程式中的任何東西，永遠不會執行安裝 hook，也永遠不會要求 sudo——它只會複製檔案、檢查 manifest，並透過 IPC 翻轉一個位元。

更新就是對同一個 checkout 執行一次 fast-forward 拉取：

```
omarchy plugin update acme.weather
omarchy plugin update
```

若未提供 id，它會更新你擁有的每一個由 git 管理的外掛程式。它會在套用前向你顯示 diff，若你有它無法 fast-forward 越過的本機變更就拒絕更新，而且若新版本未通過驗證，就會回復到先前版本。

```
omarchy plugin remove acme.weather
```

移除時會先停用外掛程式，然後若它是一個 git checkout 就把它刪除（該儲存庫仍然存在於上游），若它是一個符號連結就解除連結。一個手動建立、沒有 git 儲存庫的外掛程式資料夾，會被移到外掛程式目錄內一個帶時間戳記的備份，而不是直接刪除。

## 複製內建外掛程式來加以修改

這是我最喜歡的部分。如果你想改變一個內建小工具的行為，不要編輯 `$OMARCHY_PATH` 下的檔案——那些檔案屬於套件，下一次更新就會覆寫它們。改為複製它：

```
omarchy plugin clone omarchy.clock
```

這會把整個外掛程式複製到 `~/.config/omarchy/plugins/dhh.clock`（那是你的使用者名稱，不是我的），把它改名為 "My Clock"，啟用它，並將 shell 從內建版本切換到你的複製品——同時保留現有頂部列小工具的位置與設定。加上 `--edit` 就能立刻在你的 `$EDITOR` 中開啟新目錄，這正是選單的 _Setup > Plugins > Clone Plugin_ 為你做的事。

使用者名稱前綴讓你的複製版本的 id 屬於你，因此分享它時不會與其他任何人的發生衝突。對原始內建 id 發出的呼叫會被導向你的複製版本，所以任何提及 `omarchy.clock` 的東西都不必更新。而且如果你把它弄得一團糟，`omarchy plugin remove dhh.clock` 就會把內建版本恢復回來。

在 `~/.config/omarchy/plugins/` 下的任何地方儲存檔案，都會自動重新載入外掛程式程式碼，所以你可以讓編輯器開著，看著你的變更即時生效。

## 編寫你自己的外掛程式

一個外掛程式就是一個目錄，裡面有一個 `manifest.json` 和一些 QML。manifest 會宣告 `schemaVersion: 1`、一個 `id`、`name`、`version`、一個或多個 `kinds`，以及一個 `entryPoints` 物件，指向每種 kind 的 QML 檔案：

| Kind | 這是什麼 |
|------|------------|
| `bar-widget` | 目前頂部列可以放入某個 section 的元件 |
| `panel` | 常駐或被召喚的浮動視窗 |
| `overlay` | 全螢幕覆蓋介面 |
| `menu` | 被召喚的選單介面 |
| `service` | 沒有 UI 的無介面單例 |
| `bar` | 取代內建頂部列的完整頂部列 |

一個外掛程式可以一次宣告多個 kinds——媒體外掛程式就同時是 `service` 和 `bar-widget`。頂部列小工具會取得一個額外的 `barWidget` 區塊，其中包含顯示名稱、分類、可選的 `defaultSection`，以及 `allowMultiple`，後者表示在頂部列上放一個以上是否有意義。大多數小工具會將其設為 `false`；間隔元件和指示器則將其設為 `true`。

在你發布任何東西之前，先檢查它：

```
omarchy plugin validate ./my-plugin
```

這會執行 shell 在載入時所執行的相同檢查：schema 版本、必填欄位、不是保留名稱的 id、安全且實際存在的相對路徑 entry points、你所宣稱的每種 kind 都要有一個 entry point，以及資料夾內任何地方都沒有符號連結。

關於外掛程式開發，請參閱 [shell 參考文件](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) 和[第一方外掛程式目錄](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)。

## 與全世界分享你的外掛程式

一旦你做出自己喜歡的東西，就把它放在一個公開的 git 儲存庫中。這就是完整的發行機制——任何人接著都能對你的 URL 執行 `omarchy plugin add`，並在幾秒內讓它運行起來。

為了幫助人們真正找到它，請把它列在 [plugins.omarchy.org](https://plugins.omarchy.org)。那是 Omarchy shell 外掛程式的市集，當你在想是否已有人打造出你正準備編寫的小工具時，那裡是首先要去查看的地方。在你開始之前先去逛逛！
