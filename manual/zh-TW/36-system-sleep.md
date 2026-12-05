# 系統睡眠

Omarchy 預設啟用暫停，設定好後也會啟用休眠，但如果你的機器在使用其中任何一項時遇到問題，你可以將它們關閉。

在 NVIDIA GB10 機器上，例如 DGX Spark 和 ASUS Ascent GX10，暫停和休眠都是關閉的，就像在 NVIDIA 的 DGX OS 裡一樣，因為目前尚未證實睡眠能在那種硬體上運作。暫停切換和休眠設定在那裡都不適用。若要重新開啟睡眠，請用 `sudo rm` 移除 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`；暫停就會重新回到選單，休眠也可以像在其他機器上一樣設定。執行 `sudo omarchy apply hardware --install-user "$USER"` 會把該檔案放回去。

### 電源設定檔

在筆記型電腦上，Omarchy 會分別記住你插電時和用電池運作時的電源設定檔，並在你插上和拔掉電源時在兩者之間切換。開箱即用的設定是 AC 時為效能，電池時為平衡。

最快的變更方式是頂部列中的電源面板（`Super + Ctrl + P`），它會列出你的機器所提供的設定檔。在支援的筆記型電腦上，它也會設定充電上限，並提供可在旅行時補充到 100% 的功能。

你可以用 `omarchy powerprofiles list` 查看你的機器提供哪些設定檔，並用 `omarchy powerprofiles set autodetect power-saver` 為你目前所處的狀態設定你想要的那一項。若要在不拔掉任何東西的情況下設定另一個狀態，請直接指名它：`omarchy powerprofiles set battery power-saver`。不論你選哪一項，下次你進入那個狀態時，拿回來的就是那一項。

### 切換暫停

你在終端機執行 `omarchy toggle suspend` 來切換暫停。這只會顯示／隱藏 _系統_（或 `Super + Esc`）底下的選項，然後你就能看看它在你的系統上是否能穩定運作。如果不行，你可以用同一個指令再把它隱藏起來。

### 切換休眠

你在終端機執行 `omarchy hibernation setup` 來設定休眠（在 Apple Silicon Macs 上無法使用）。休眠會在你的開機磁碟上建立一個 /swap 子磁碟區，大小與你的實體 RAM 配置相同，所以請確保你有充裕的剩餘空間。在 32GB 的機器上，你永遠都需要為這個磁碟區保留 32GB+ 的可用空間。休眠同時支援 systemd-boot 和 Limine，但在 [安全開機](48-security.md#secure-boot) 開啟時無法運作。

設定好後，你會在 _系統_（或 `Super + Esc`）底下看到休眠選項，然後你就能看看它在你的系統上是否能穩定運作。如果不行，你可以執行 `omarchy hibernation remove` 再將它移除。
