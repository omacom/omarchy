# Windows VM

當你有個非用不可的 Windows 程式，例如 Microsoft Office，你可以直接在 Omarchy 桌面上以虛擬機器（VM）執行 Windows 11。這是為了一般應用程式而設計：沒有 GPU passthrough，所以不適合拿來打遊戲或剪影片。它可在 x86_64 和 aarch64 機器上使用（在 aarch64 上安裝 Windows 11 on Arm，包括執行 Omarchy 的 Apple Silicon Mac）。

## 安裝

開始之前，先檢查兩件事：

- **虛擬化。** 你的機器需要 KVM，也就是 Linux 內建的虛擬化功能，大多數機器都支援。在 x86_64 上，它有時會在 BIOS 裡被關閉；在 aarch64 上，Linux 開機時必須能存取 hypervisor 模式（EL2）。如果 KVM 無法使用，安裝程式會告訴你。
- **磁碟空間。** 你需要你分配給 Windows 的空間，外加大約 10GB 給映像檔本身。

接著：

1. 從 Omarchy 選單（`Super + Space`）選取 _Install > Windows_。
2. 回答要交出多少 RAM、多少 CPU 核心，以及多少磁碟空間（64GB 或以上是合理的下限）。
3. 選取一個 Windows 使用者名稱和密碼。將它們留空，你就會得到 `docker` / `admin`。
4. 等待下載完成。10-15 分鐘是正常的，你可以在瀏覽器前往 `http://127.0.0.1:8006` 追蹤進度。瀏覽器會先提示你輸入相同的使用者名稱和密碼，才會開啟控制台。

![一個在 Omarchy 的視窗中執行、開啟了 Outlook 的 Windows 桌面](images/windows-vm.webp)

## 使用方式

安裝完成後，從 Omarchy 選單（`Super + Space`）啟動 _Windows_。如果 VM 尚未執行，這會將它啟動，並透過 RDP，也就是 Windows 自己的遠端桌面協定，以全螢幕連線到它。冷啟動時，給它 15-30 秒。

這個工作階段會帶有音效、你的麥克風，以及共用剪貼簿，所以在 Linux 和 Windows 之間複製文字就是能用。解析度會跟隨你的視窗，Omarchy 也會把你的顯示縮放傳遞過去，所以在 HiDPI 螢幕上不會糊成一團。

當你關閉視窗時，VM 會自動關機。如果你比較想讓它繼續執行，假設裡面有個東西還在跑，那就用 `omarchy windows vm launch --keep-alive` 來啟動它。

其餘的控制都在同一個命令上：

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## 分享檔案

你家目錄中的 `~/Windows` 目錄會自動與 VM 共用。如果你想讓 Windows 能存取檔案，就把它們放在那裡。VM 自己的虛擬磁碟位於 `~/.windows`。

Windows 無法存取你檔案系統上的其他任何東西，所以你不會受到 Windows 方面任何惡意東西的侵害。你的網路上的任何東西也無法存取 Windows：它的連接埠只在 localhost 上回應，而 8006 連接埠上的網頁控制台會要求輸入 Windows 使用者名稱和密碼，所以另一個本機帳號無法操作這個 VM。

這兩個資料夾都可以是連向你所擁有目錄的 symlink，當你想把虛擬磁碟放在更大的磁碟機上時，這就很方便。安裝程式會測量實際存放 `~/.windows` 的檔案系統上的可用空間。讓兩者保持為獨立的目錄，不要把一個放在另一個裡面：移除時會清掉磁碟目錄並保留共用的那個，而如果 Omarchy 無法分辨兩者，就會拒絕移除任何東西。

## 授權

安裝的版本是 Windows 11 Pro，未啟用。你需要自己的授權金鑰，才能使用設有授權門檻的功能。

如果這台電腦出廠時就搭載 Windows，即使在安裝 Omarchy 後，OEM 金鑰仍然在韌體中。用 `omarchy windows key` 來印出它。那把金鑰是綁定到這台機器的。它會啟用在這台硬體上重新安裝的 Windows，但通常無法啟用這個 VM。

## 變更或移除

若要稍後變更資源分配，請在終端機中執行 `omarchy windows vm install`，它會依你的回答重寫 VM 的設定。

VM 的 Docker Compose 檔案位於 `/var/lib/omarchy/windows/docker-compose.yml`，並由 root 擁有，所以以你的身分執行的處理程序無法重寫它。如果你需要手動編輯它（例如掛載 USB 裝置），請用 `sudo` 編輯，並在 [Dockur Windows 專案](https://github.com/dockur/windows) 查看所有選項。

想把整個東西清掉，請從 Omarchy 選單使用 _Remove > Windows_。這會刪除 `~/.windows` 中的 VM 磁碟以及 Windows 內部安裝的一切，所以請先把你需要的任何東西從 VM 中複製出來。你共用的 `~/Windows` 資料夾不會被動到。
