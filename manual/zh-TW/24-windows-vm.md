# Windows VM

當有個 Windows 程式你非用不可，像是 Microsoft Office，你可以直接在 Omarchy 桌面上以虛擬機器（VM）執行 Windows 11。它是為一般應用程式而設計：沒有 GPU passthrough，所以不適合玩遊戲或剪輯影片。它僅適用於 x86_64 機器。

## 安裝

開始之前，請檢查兩件事：

- **虛擬化。** 你的機器需要 KVM，也就是 Linux 內建的虛擬化功能，大多數機器都支援。它有時會在 BIOS 中被關閉，若是如此，安裝程式會告訴你。
- **磁碟空間。** 你需要你分配給 Windows 的空間，外加約 10GB 給映像檔本身。

接著：

1. 從 Omarchy 選單（`Super + Space`）選取 _Install > Windows_。
2. 回答要交出多少 RAM、幾個 CPU 核心，以及多少磁碟空間（64GB 或以上是合理的下限）。
3. 選取一個 Windows 使用者名稱和密碼。將它們留空，你就會得到 `docker` / `admin`。
4. 等待下載完成。10-15 分鐘是正常情況，你可以在瀏覽器於 `http://127.0.0.1:8006` 追蹤進度。瀏覽器在開啟主控台之前，會提示輸入相同的使用者名稱和密碼。

![在 Omarchy 上的一個視窗中執行的 Windows 桌面，開啟了 Outlook](images/windows-vm.webp)

## 使用方式

安裝完成後，從 Omarchy 選單（`Super + Space`）啟動 _Windows_。若 VM 尚未執行，這會啟動它，並透過 RDP（Windows 自己的遠端桌面通訊協定）以全螢幕連線到它。冷啟動時，請給它 15-30 秒。

工作階段會傳遞聲音、你的麥克風和共用剪貼簿，所以在 Linux 和 Windows 之間複製文字就是能直接運作。解析度會跟隨你的視窗，Omarchy 也會傳遞你的顯示縮放設定，所以在 HiDPI 螢幕上不會是一團模糊。

當你關閉視窗時，VM 會自動關機。若你寧願讓它繼續執行，例如你在裡面有東西正在運作，請改用 `omarchy windows vm launch --keep-alive` 啟動它。

其餘控制都在同一個命令上：

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## 分享檔案

你家目錄中的目錄 `~/Windows` 會自動與 VM 共用。若你想讓 Windows 能存取檔案，就把它們放在那裡。VM 自己的虛擬磁碟位於 `~/.windows`。

Windows 無法存取你檔案系統上的其他任何東西，所以你很安全，不受 Windows 端任何惡意東西的影響。你網路上的任何東西也無法存取 Windows：它的連接埠僅在 localhost 回應，而且連接埠 8006 上的 Web 主控台會要求輸入 Windows 使用者名稱和密碼，所以另一個本機帳號無法操控該 VM。

這兩個資料夾都可以是連向你所擁有目錄的符號連結，當你想把虛擬磁碟放在更大的磁碟機上時，這很方便。安裝程式會測量實際存放 `~/.windows` 的檔案系統上的可用空間。讓這兩者保持為分開的目錄，而且不要把一個放在另一個裡面：移除時會清空磁碟目錄並保留共用的那個，而且若 Omarchy 無法分辨這兩者，它會拒絕移除任何東西。

## 授權

安裝的版本是 Windows 11 Pro，未啟用。你需要自己的授權金鑰才能使用受限制的功能。

若這台電腦出貨時隨附 Windows，即使安裝 Omarchy 之後，OEM 金鑰仍在韌體中。用 `omarchy windows key` 將它印出來。該金鑰與這台機器綁定。它能啟用在此硬體上重新安裝的 Windows，但通常無法啟用 VM。

## 變更或移除

若要稍後變更資源分配，請在終端機中執行 `omarchy windows vm install`，它會根據你的回答重寫 VM 的設定。

VM 的 Docker Compose 檔案位於 `/var/lib/omarchy/windows/docker-compose.yml`，且由 root 擁有，所以以你的身分執行的處理程序無法重寫它。若你需要手動編輯它（例如要掛載 USB 裝置），請用 `sudo` 編輯它，並在 [Dockur Windows 專案](https://github.com/dockur/windows) 查看所有選項。

若要把整個東西移除，請從 Omarchy 選單使用 _Remove > Windows_。那會刪除 `~/.windows` 中的 VM 磁碟和安裝在 Windows 內的所有東西，所以請先把你需要的任何東西從 VM 複製出來。你共用的 `~/Windows` 資料夾不會被動到。
