# 電源、睡眠與休眠

本章介紹你的機器如何省電：它運行的電源設定檔、暫停（睡眠，工作階段保留在記憶體中），以及休眠（工作階段儲存到磁碟，機器完全關機）。暫停功能預設開啟。休眠只需一個指令即可設定。如果其中任何一項在你的硬體上運作異常，你可以將它關閉。

### 電源設定檔

電源設定檔是在效能與電池續航之間取捨。在筆記型電腦上，Omarchy 會分別記住你接上電源時和用電池供電時的設定檔，並在你插上或拔下電源時在兩者之間切換。開箱即用的設定是接上交流電源時使用效能模式，用電池時使用平衡模式。

最快的變更方式是頂部欄的電源面板（`Super + Ctrl + P`），它會列出你的機器提供的設定檔。如果你的筆電有一個效能鍵，它會循環切換這些設定檔。在支援的筆電上，它也會設定充電上限，並提供充至 100% 的選項，供你出門旅行時使用。

![電源面板，顯示電池電量、健康度、一整天的電池歷史記錄，以及三種電源設定檔](images/power-panel.webp)

在終端機中：

| 指令 | 說明 |
| --- | --- |
| `omarchy powerprofiles list` | 顯示你的機器提供的設定檔 |
| `omarchy powerprofiles set autodetect power-saver` | 設定你目前所在狀態的設定檔 |
| `omarchy powerprofiles set battery power-saver` | 依名稱設定某個狀態的設定檔，不必拔下任何東西 |

你選的設定，就是下次你進入該狀態時會得到的設定。

在記憶體非常少的機器上，或應該把所有資源都給單一工作的機器上，你可以完全不用頂部欄、面板和動畫來運行 Omarchy。請參閱 [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it)。

### 切換暫停功能

暫停位於系統選單中，在 Omarchy 選單的 _System_ 底下，或按下 `Super + Esc`。用電池時闔上筆電螢幕也會暫停（接上電源時闔上螢幕的行為，請參閱[螢幕](34-monitors.md#extending-and-mirroring-laptop-displays)）。

如果暫停在你的機器上無法穩定運作，在終端機執行 `omarchy toggle suspend`，將該選項從系統選單隱藏。同一個指令可以把它帶回來。

### 切換休眠功能

在你主動要求之前，休眠不會完成設定：

1. 確認你有足夠的磁碟空間。休眠會在你的開機磁碟上建立一個大小等於記憶體容量的 `/swap` 磁區，所以在 32GB 記憶體的機器上，你永遠需要至少 32GB 以上的可用空間。
2. 在終端機執行 `omarchy hibernation setup`。
3. 在系統選單（_System_ 或 `Super + Esc`）中找休眠選項，看看它在你的系統上是否能穩定運作。

如果不行，用 `omarchy hibernation remove` 再次將它移除。

休眠可搭配任一開機載入器（systemd-boot 或 Limine）運作，但 [Secure Boot](49-security.md#secure-boot) 開啟時無法使用，在 Apple Silicon Mac 上也無法使用。

### NVIDIA DGX Spark 與其他 GB10 機器

在 NVIDIA GB10 機器上，例如 DGX Spark 和 ASUS Ascent GX10，暫停和休眠都已關閉，NVIDIA 的 DGX OS 也是如此，因為睡眠尚未證實能在該硬體上運作。暫停切換和休眠設定在這些機器上不適用。

如果你還是想重新開啟睡眠，用 `sudo rm` 移除 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`。暫停隨後會回到選單，休眠也可以像在其他機器上一樣設定。執行 `sudo omarchy apply hardware --install-user "$USER"` 會把該檔案放回去。
