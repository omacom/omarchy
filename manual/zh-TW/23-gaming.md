# Gaming

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了玩樂，而有什麼比 gaming 更好玩？多虧 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software))上不可思議的努力，讓 Windows 遊戲能在 Linux 上執行，現在這裡有數以萬計可玩的現代遊戲。哦，你知道 [Steam Deck](https://store.steampowered.com/steamdeck/) 實際上跑的是 Arch 嗎！

每個 gaming 安裝程式都位於 Omarchy 選單的 _Install > Gaming_ 底下（`Super + Space`），而 _Remove > Gaming_ 會移除其中任何一個。安裝後，你只要像其他應用程式一樣，在那裡輸入它的名稱就能啟動它。

| 安裝程式 | 用途 | 適用機器 |
| --- | --- | --- |
| [Steam](#steam) | 你的 Steam 遊戲庫，Windows 遊戲透過 Proton 執行 | 全部 |
| [Epic Games](#epic-games) | Epic Games Launcher，包含 Fortnite | 僅 x86 |
| [Battle.net](#battlenet) | Diablo、Starcraft、World of Warcraft | 僅 x86 |
| [Lutris](#lutris-windows-games) | 來自 EA 和 Ubisoft Connect 等商店的 Windows 遊戲 | 僅 x86 |
| [Heroic Launcher](#heroic-launcher) | GOG、Amazon Prime Gaming，以及你的 Epic 遊戲庫 | 僅 x86 |
| [RetroArch](#retroarch) | 經典系統的模擬 | 全部 |
| [Minecraft](#minecraft) | Minecraft | 僅 x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | 來自 Microsoft 的雲端串流 | 全部 |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | 來自 NVIDIA 的雲端串流 | 僅 x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | 從你自己的 gaming PC 串流 | 全部 |
| [Xbox Controllers](#xbox-controllers) | 無法配對的無線控制器的修復方法 | 全部 |

當遊戲取得焦點時，滑鼠游標會自動讓開：靜止幾秒後它會隱藏，移動滑鼠時又會出現。用控制器玩的時候很方便。

## Steam

用 _Install > Gaming > Steam_ 安裝 [Steam](https://store.steampowered.com/)。

請注意，Steam 可能需要 10-20 秒才能啟動，而且它不會提供任何正在載入的視覺回饋。

![在 Omarchy 上執行的 Steam 商店](images/gaming-steam.webp)

## Epic Games

用 _Install > Gaming > Epic Games_ 安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 在 Omarchy 上透過 Epic 的 Linux beta 執行，適用於已設定 Secure Boot 的 Intel 和 AMD PC：

1. 設定 [Secure Boot](49-security.md#secure-boot)。
2. 安裝 Epic Games Launcher，登入，然後安裝 Fortnite。
3. 啟動 Fortnite 並按照任何 Easy Anti-Cheat 提示操作。

錦標賽在 Linux beta 中還無法使用。請參閱 [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## Battle.net

用 _Install > Gaming > Battle.net_ 安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這會讓你以獨立安裝的方式取得 Diablo、Starcraft 和 World of Warcraft 等作品，在 GE-Proton（Proton 的社群版本）下執行，所以不需要 Steam、Lutris 或 Heroic。

![透過 Battle.net 執行的 StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

用 _Install > Gaming > Lutris_ 安裝 [Lutris](https://lutris.net/)。Lutris 是玩來自 EA 和 Ubisoft Connect 等商店的 Windows 遊戲的方法，這些商店在這裡沒有自己的安裝程式。

安裝過程有點粗糙，有時看起來像是什麼事都沒發生。請耐心等待，它正在背景運作。

## Heroic Launcher

用 _Install > Gaming > Heroic Launcher_ 安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是個開源啟動器，用於來自 GOG 和 Amazon Prime Gaming 的遊戲，它也可以執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，它在安裝遊戲時可能感覺緩慢又粗糙。給它一點時間。

## RetroArch

用 _Install > Gaming > RetroArch_ 安裝 [RetroArch](https://www.retroarch.com/)。它附帶完整的 libretro cores（模擬器本身），所以所有經典系統都涵蓋在內。

RetroArch 已完整預先設定好漂亮的 CRT Royale shader，帶來完美的復古外觀。它的選單是像素藝術風格的日落，覆蓋在霓虹網格上，以你目前主題的顏色繪製，一旦你掃描了你的 ROMs，每個遊戲旁邊就會有盒裝封面藝術。切換主題，下次啟動 RetroArch 時選單就會跟著變。

開始使用：

1. 把你的 BIOS 檔案放進 `~/Games/bios`，把你的 ROMs 放進 `~/Games/roms`。
2. 按下 `Super + Space` 並輸入 `retro` 來啟動 RetroArch。
3. 掃描 `~/Games/roms` 目錄，你就可以開始玩了。

你也可以用 _Install > Gaming > RetroArch Game Launcher_ 為一款最愛的遊戲在 Omarchy 選單中建立它自己的項目，讓你挑選 core 和 ROM，並直接從 `Super + Space` 跳進遊戲。

![一款在 RetroArch 中以 CRT 濾鏡執行的街機遊戲](images/gaming-retroarch.webp)

## Minecraft

用 _Install > Gaming > Minecraft_ 安裝 Minecraft。

和 Steam 一樣，登入或啟動後下一個畫面可能需要一段時間才會出現，而且你在等待時不會得到任何回饋。

![Minecraft 啟動器](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

用 _Install > Gaming > Xbox Cloud Gaming_ 安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」該服務的一個網頁應用程式，但它啟動快速，而且在 1080p 下執行得很好。

在該服務可用的地區，Fortnite 可用 Microsoft 帳戶免費串流，而具備雲端遊玩的 Game Pass 方案則開啟了其餘的目錄。

![Xbox Cloud Gaming 遊戲庫](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

用 _Install > Gaming > NVIDIA GeForce NOW_ 安裝雲端 gaming 服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是另一個玩那些無法在 Linux 上原生取得的作品的好方法。

![NVIDIA GeForce NOW 遊戲庫](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

用 _Install > Gaming > Moonlight_ 安裝 [Moonlight client](https://github.com/moonlight-stream/moonlight-qt)，你就可以從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果兩台機器都是有線連接，串流感覺就像在本機一樣。設定原生解析度、120Hz 和最大位元率，你就可以從你的 Omarchy 桌面玩 Valorant 或 Call of Duty 等僅限 Windows 的遊戲。

你也可以執行 `omarchy install service sunshine`，把一台 Omarchy 機器變成主機，這會安裝 Sunshine 並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Laptops with two GPUs

有些 gaming 筆電，例如 ASUS ROG Zephyrus G14，同時有省電的整合 GPU 和供遊戲用的獨立 GPU。在那些機器上，Omarchy 選單在 _Trigger > Hardware_（`Super + Ctrl + H`）底下有個切換開關：

- _Switch to iGPU_ 只用整合 GPU，並讓獨立 GPU 保持關閉。那是為了電池續航力。
- _Switch to dGPU_ 回到混合模式，獨立 GPU 可供遊戲使用。

只會顯示你目前不在的那個模式。選擇它會要求你確認，然後重新開機，因為變更只會在全新啟動時生效。第一次時，它也會安裝負責切換的 `supergfxctl` 工具。

從終端機執行 `omarchy device gpu hybrid` 也是一樣的。在只有一顆 GPU 的機器上，選單裡完全不會有這個項目。

## Xbox Controllers

Xbox 控制器直接就能用。用 USB 連接線插上一個，或透過 Bluetooth 配對它（`Super + Ctrl + B`）。

如果無線控制器在配對後一直閃爍，如果有 _Install > Gaming > Xbox Controllers_ 的話就執行它，然後忘記該控制器並重新配對。其他 Bluetooth 裝置可能也需要重新配對。

如果你安裝了另一個 kernel，或阻止了 Omarchy 的 kernel 更新，_Install > Gaming > Xbox Controllers_ 新增的 Bluetooth 支援只會在 [Secure Boot](49-security.md#secure-boot) 關閉時運作。若要切換到已簽署的驅動程式，回到只用 Omarchy 的 kernel，讓它更新，然後執行 `omarchy install gaming xbox-controllers`。
