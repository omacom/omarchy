# 安裝與移除軟體

Omarchy 建立在 Arch 之上，而 Arch 擁有豐富得驚人的軟體，都已經打包好、隨時可以安裝。軟體有兩個來源：Arch 官方套件庫，以及 Arch User Repository (AUR)，社群幾乎把其他所有東西都打包到那裡了。

一切都透過 Omarchy 選單（`Super + Space`）進行：

| 你想要 | 選單 | 終端機 |
| --- | --- | --- |
| 安裝官方套件 | _Install > Package_ | `omarchy pkg add [package]` |
| 從 AUR 安裝 | _Install > AUR_ | |
| 移除套件 | _Remove > Package_ | `omarchy pkg drop [package]` |

每個選單項目都會開啟一份套件清單，並在你輸入時進行模糊篩選。若要移除你在應用程式格狀清單中看得到的 app，還有一個更快的辦法：參見[移除應用程式](#uninstalling-an-app)。移除套件時，也會一併移除它安裝的系統層級設定檔，以及任何不再被其他套件需要的自動安裝相依套件。你放在主目錄中的個人設定會保留下來。

只是要記住，AUR 並未經過 Arch 團隊審查。它就像 RubyGems 或 npm。任何人都可以上傳。

_Install_ 選單也提供常用選擇的一鍵安裝程式，都已設定成符合 Omarchy 的方式：參見[瀏覽器](18-browsers.md)、[開發工具](31-development-tools.md)、[AI](32-ai.md)、[商業應用程式與服務](22-commercial-apps-services.md)、[網頁應用程式](19-web-apps.md)與[遊戲](23-gaming.md)。若要清除 Omarchy 預裝的軟體，請參見[常見問題](51-faq.md#how-do-i-get-rid-of-all-the-extra-software)。

## Flatpak

Omarchy 並未開箱就設定 Flatpak，因為幾乎所有東西都已經是 Arch 或 AUR 套件，而且會透過與系統其他部分相同的更新來保持在最新狀態。但有些 app 只以 Flatpak 形式提供，而加入它只需要一個指令：

```
omarchy install flatpak
```

在那之後，`flatpak install` 就能像在其他任何地方一樣運作，這些 app 也會和其他所有東西並列出現在 Omarchy 選單與應用程式格狀清單中。它們不會受到 Omarchy 本身更新的影響，所以請不時自行執行 `flatpak update`。_Install > Gaming_ 下的 NVIDIA GeForce NOW 就是以 Flatpak 形式提供，而且會為你設定好這一切。

## AppImages

一個 AppImage 就是一個檔案，整個 app 就在裡面。沒有任何東西需要安裝：把它設為可執行，然後執行它。

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

如果它抱怨 FUSE 的問題，就加上 `--appimage-extract-and-run` 來執行它，或是用 `omarchy pkg add fuse2` 安裝它缺少的元件。

它不會出現在 Omarchy 選單或應用程式格狀清單中，而且它要嘛會自行更新，要嘛完全不會更新。如果同一個 app 在 AUR 裡有，通常走那條路會比較好。

## 移除應用程式

移除 app 最快的方法是從應用程式格狀清單（`Super + Alt + Space`）著手：在 app 上按滑鼠右鍵，或是選取它之後按下 `Delete`。無論它是來自套件、Flatpak，或是你的一個[網頁應用程式](19-web-apps.md)，這個方法都適用。

你透過 _Install_ 選單安裝的大多數東西，在 _Remove_ 底下都有對應的項目，而其他任何東西都可以由 _Remove > Package_ 處理。
