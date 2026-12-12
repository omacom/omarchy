# 電源、睡眠與休眠

本章說明你的機器如何省電：它運行的電源設定檔、暫停（睡眠，工作階段保留在記憶體中），以及休眠（工作階段儲存到磁碟並關機）。暫停預設啟用。休眠只需要一個指令就能設定。如果任一功能在你的硬體上運作異常，你可以把它關掉。

### 電源設定檔

電源設定檔是在效能與電池續航之間取捨。在筆記型電腦上，Omarchy 會分別記住你插電時和使用電池時的設定檔，並在你插上或拔除電源時在兩者之間切換。開箱即用的設定是插電時使用效能模式，使用電池時使用平衡模式。

最快的變更方式是使用頂部列的電源面板（`Super + Ctrl + P`），其中會列出你的機器提供的設定檔。在支援的筆記型電腦上，它還能設定充電上限，並提供外出旅行時充至 100% 的補充充電功能。

![電源面板，顯示電池電量、健康狀態、一整天的電池使用歷史，以及三種電源設定檔](images/power-panel.webp)

在終端機中：

| 指令 | 用途 |
| --- | --- |
| `omarchy powerprofiles list` | 顯示你的機器提供的設定檔 |
| `omarchy powerprofiles set autodetect power-saver` | 設定你目前所處狀態的設定檔 |
| `omarchy powerprofiles set battery power-saver` | 依名稱設定某個狀態的設定檔，無需拔除任何東西 |

無論你選擇哪個設定，下次進入該狀態時都會恢復成該設定。

在記憶體非常少的機器上，或應該把全部資源都投入單一工作的機器上，你可以完全不用頂部列、面板和動畫來運行 Omarchy。請參閱 [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it)。

### 切換暫停

暫停位於系統選單中，在 Omarchy 選單的 _System_ 底下，或透過 `Super + Esc` 開啟。使用電池時合上筆記型電腦的螢幕也會進入暫停（插電時合上螢幕的作用，請參閱[螢幕](34-monitors.md#extending-and-mirroring-laptop-displays)）。

如果暫停在你的機器上無法穩定運作，請在終端機執行 `omarchy toggle suspend`，將該選項從系統選單中隱藏。再次執行同一個指令即可把它恢復。

### 切換休眠

在你主動要求之前，休眠不會被設定好：

1. 確認你有足夠的磁碟空間。休眠會在你的開機磁碟上建立一個大小與你的 RAM 相同的 `/swap` 磁碟區，所以在 32GB 的機器上，你永遠都需要 32GB 以上的可用空間。
2. 在終端機執行 `omarchy hibernation setup`。
3. 在系統選單（_System_ 或 `Super + Esc`）中尋找休眠選項，並查看它在你的系統上是否能穩定運作。

如果不能，請使用 `omarchy hibernation remove` 再次將它移除。

休眠可搭配任一開機載入程式（systemd-boot 或 Limine）運作，但在 [Secure Boot](49-security.md#secure-boot) 開啟時無法使用，且無法在 Apple Silicon Mac 上使用。

### NVIDIA DGX Spark 與其他 GB10 機器

在 NVIDIA GB10 機器上，例如 DGX Spark 和 ASUS Ascent GX10，暫停和休眠都已關閉，NVIDIA 的 DGX OS 也是如此，因為睡眠功能尚未證實能在該硬體上運作。暫停切換和休眠設定在這類機器上不適用。

若仍要重新開啟睡眠功能，請使用 `sudo rm` 移除 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`。之後暫停就會回到選單中，休眠也能像在其他機器上一樣設定。執行 `sudo omarchy apply hardware --install-user "$USER"` 即可把該檔案放回。
