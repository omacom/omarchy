# 更新

Omarchy 和你的套件會透過 Omarchy 選單（`Super + Space`）中的 _更新 > Omarchy_ 保持最新。

Omarchy 本身是以一般的 pacman 套件形式，從 [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) 安裝，所以更新會安裝 [最新的 Omarchy 版本](https://github.com/omacom/omarchy/releases)，執行所有待處理的遷移，讓你的系統與最新版同步，並從 [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) 和 [AUR](https://aur.archlinux.org/) 更新所有系統套件（如果你有安裝任何 AUR 套件）。

有新版本推出時，時鐘右側會出現一個圓形箭頭圖示。點它，更新程序就會開始。

![update-available](images/update-available.webp)

### 四個頻道

Omarchy 會沿著四個頻道更新：stable、RC、edge 和 dev。新安裝預設從 stable 頻道開始（Apple Silicon 上是 edge，你可以在 _更新 > 頻道_ 底下選擇 stable），它追蹤 [官方版本](https://github.com/omacom/omarchy/releases/)，以及落後最新版一個月的 [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror)，這樣我們就能在任何需要改設定的新版不相容問題害到大家之前，先把它攔下來。

但如果你想幫忙找出那些潛在問題，你可以改用 edge 頻道。這會讓你的 Omarchy 套件追蹤最新的開發建置版，也讓你能一有最新 Arch 套件就立刻更新。只有在你熟悉 Linux，而且知道怎麼救回出問題的系統時，才應該這麼做。

在任何新的主要版本推出前，我們會用 RC 頻道做最後驗證。如果你有興趣幫忙做最後打磨，歡迎來 Discord 的 #omarchy-release-candidates 晃晃。

最後是 dev 頻道，它會把 Omarchy 直接連結到 `~/omarchy` 中原始碼的 git checkout，並搭配 edge 套件。只有在你是經驗豐富的 Linux 使用者、直接參與 Omarchy 開發，而且願意容忍損壞時，才應該使用這個頻道。

你可以使用 Omarchy 選單中的 _更新 > 頻道_ 來切換頻道（或在終端機執行 `omarchy channel set <stable|rc|edge|dev>`，並用 `omarchy channel current` 查看你目前在哪個頻道）。

### 切換核心

Omarchy 開機會使用它自己的 `linux-omarchy` 核心，但你可以讓其他核心與它並存安裝，像是 Arch 原廠的 `linux` 核心，或你正在測試的實驗版建置。當有一個以上的核心時，Omarchy 選單中的 _更新 > 核心_ 會列出它們，並在預設開機的那一個旁邊打勾。選另一個，輸入一次密碼，下次重新開機後就會用它開機。其他核心仍會留在開機選單中，所以如果新預設讓你遇到麻煩，你還是可以手動選一個。在終端機中，用 `omarchy kernel` 查看目前的預設，`omarchy kernel list` 查看已安裝的核心，`omarchy kernel set <kernel>` 進行切換。

### 韌體更新

會過期的不只有你的套件。許多筆電和周邊設備會透過 Linux Vendor Firmware Service 提供 BIOS、SSD 和擴充基座韌體，而 Omarchy 選單中的 _更新 > 韌體_ 會取得並安裝你的硬體正在等待的任何更新。第一次執行時，它會安裝 `fwupd`。很多韌體只能在重新開機期間寫入，所以如果被要求重新開機，不要感到意外。

當你需要變更 BIOS 本身的設定時，在系統選單（`Super + Escape`）中按住 `Alt`，_重新開機_ 就會變成 _重新開機至 BIOS_，直接重新開機進入韌體設定，不用在開機時抓時機按對按鍵。在終端機中，執行 `omarchy system firmware` 即可。

### 關於直接用 pacman/yay 更新的警告

如果你已經熟悉 Arch，你可能會想自己直接執行 `pacman -Syu` 或 `yay -Syu`，但如果你這麼做，你會錯過 Omarchy 在更新新套件時一併執行的快照、遷移和設定更新。這就是為什麼 Omarchy 實際上會阻止直接進行系統升級，並指引你改用 `omarchy update`。（如果你真的知道自己在做什麼，這道防護會告訴你如何繞過它，僅用於單次交易。）

### 回復有問題的更新

如果你在更新後遇到問題，你可以將系統回復到更新前拍攝的快照。在新安裝上，在 Omarchy 選單中選 _系統 > 快照_，或在機器啟動時按住 `Space`，然後選更新前的快照。在使用 Limine 開機的舊安裝上，在 Limine 啟動時按任意鍵，然後在那裡選快照。請參閱 [系統快照](47-system-snapshots.md) 了解如何讓快照再次成為你的系統。

![bootloader](images/bootloader.webp)

如果你的設定檔不知怎麼損壞了，你也可以在終端機使用 `omarchy reinstall` 執行 Omarchy 重新安裝。這會重新安裝所有預設的 Omarchy 套件，讓你回到 stable（Apple Silicon 上是 edge），降級任何太新的套件，並重設所有設定檔。請注意，這麼做會覆寫你對 Omarchy 預設所做的所有使用者設定變更！
