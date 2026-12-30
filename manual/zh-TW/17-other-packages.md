# 安裝與移除軟體

Omarchy 以 Arch 為基礎，Arch 擁有驚人豐富的軟體，全部都已打包好，隨時可以安裝。軟體有兩個來源：官方 Arch 套件庫，以及 Arch User Repository (AUR)，社群在那裡打包了幾乎所有其他軟體。

所有操作都透過 Omarchy 選單 (`Super + Space`) 進行：

| 你想做的事 | 選單 | 終端機 |
| --- | --- | --- |
| 安裝官方套件 | _安裝 > 套件_ | `omarchy pkg add [package]` |
| 從 AUR 安裝 | _安裝 > AUR_ | |
| 移除套件 | _移除 > 套件_ | `omarchy pkg drop [package]` |

每個選單項目都會開啟一份套件清單，並在你輸入時即時進行模糊篩選。若要移除你在應用程式格狀清單中看得到的應用程式，有一個更快捷的方法：請參閱[解除安裝應用程式](#uninstalling-an-app)。移除套件時，也會一併移除它所安裝的全系統設定檔，以及不再被其他套件需要的自動安裝相依套件。你在主目錄中為它保留的個人設定則會留下來。

請記住，AUR 並未經過 Arch 團隊審核。它就像 RubyGems 或 npm 一樣，任何人都可以上傳。

_安裝_選單也提供常見精選項目的一鍵安裝程式，都已設定成符合 Omarchy 的方式：請參閱[瀏覽器](18-browsers.md)、[開發工具](31-development-tools.md)、[AI](32-ai.md)、[商業應用程式與服務](22-commercial-apps-services.md)、[網頁應用程式](19-web-apps.md)以及[遊戲](23-gaming.md)。若要清除 Omarchy 預先附帶的軟體，請參閱[常見問題](51-faq.md#how-do-i-get-rid-of-all-the-extra-software)。

## Flatpak

Omarchy 開箱即未設定 Flatpak，因為幾乎所有東西都已經是 Arch 或 AUR 套件，而且這些套件會透過與系統其他部分相同的更新機制保持在最新狀態。但有些應用程式只提供 Flatpak 版本，而加入它只需要一個指令：

```
omarchy install flatpak
```

之後，`flatpak install` 就能像在其他任何地方一樣運作，而且應用程式會出現在 Omarchy 選單和應用程式格狀清單中，與其他所有應用程式並列。它們不會受到 Omarchy 自身更新的影響，所以請不時自行執行 `flatpak update`。位於_安裝 > 遊戲_底下的 NVIDIA GeForce NOW 以 Flatpak 形式提供，並會為你完成這項設定。

## AppImages

AppImage 是單一檔案，也就是整個應用程式本身。沒有什麼需要安裝：將它設為可執行，然後執行它即可。

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

如果它抱怨 FUSE 的問題，請在執行時加上 `--appimage-extract-and-run`，或是使用 `omarchy pkg add fuse2` 安裝它缺少的元件。

它不會出現在 Omarchy 選單或應用程式格狀清單中，而且它要嘛會自行更新，要嘛完全不會更新。如果相同的應用程式在 AUR 中有提供，那通常是更好的選擇。

## 解除安裝應用程式

移除應用程式最快的方法是從應用程式格狀清單 (`Super + Alt + Space`) 操作：在應用程式上按一下右鍵，或選取它並按下 `Delete`。不論它來自套件、Flatpak，或是你的一個[網頁應用程式](19-web-apps.md)，這個方法都適用。

你透過_安裝_選單安裝的大多數項目，在_移除_底下都有對應的項目，而其他任何項目則由_移除 > 套件_處理。解除安裝應用程式時會要求你輸入密碼，並在移除完成時通知你。
