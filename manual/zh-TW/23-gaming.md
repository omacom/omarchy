# 遊戲

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了玩樂，而有什麼比打遊戲更好玩？感謝 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software)) 上令人驚嘆的工作，它讓 Windows 遊戲能在 Linux 上執行，現在這裡有數萬款可玩的現代遊戲。喔，你知道嗎，[Steam Deck](https://store.steampowered.com/steamdeck/) 實際上跑的是 Arch！

所有遊戲安裝程式都位於 Omarchy 選單的 _Install > Gaming_ 之下（`Super + Space`），而 _Remove > Gaming_ 會將它們全部移除。安裝後，只要像其他應用程式一樣在那裡輸入名稱，就能啟動它們。

| 安裝程式 | 用途 | 機器 |
| --- | --- | --- |
| [Steam](#steam) | 你的 Steam 遊戲庫，Windows 遊戲透過 Proton 執行 | 全部 |
| [Epic Games](#epic-games) | Epic Games Launcher，包含 Fortnite | 僅 x86 |
| [Battle.net](#battlenet) | Diablo、Starcraft、World of Warcraft | 僅 x86 |
| [Lutris](#lutris-windows-games) | 來自 EA 和 Ubisoft Connect 等商店的 Windows 遊戲 | 僅 x86 |
| [Heroic Launcher](#heroic-launcher) | GOG、Amazon Prime Gaming 和你的 Epic 遊戲庫 | 僅 x86 |
| [RetroArch](#retroarch) | 經典系統的模擬 | 全部 |
| [Minecraft](#minecraft) | Minecraft | 僅 x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | 來自 Microsoft 的雲端串流 | 全部 |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | 來自 NVIDIA 的雲端串流 | 僅 x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | 從你自己的遊戲 PC 串流 | 全部 |
| [Gaming Tools](#gaming-tools) | MangoHud、Gamescope 和 GameMode | 全部 |
| [Xbox Controllers](#xbox-controllers) | 專門修復無法配對的無線控制器的修正 | 全部 |

當遊戲取得焦點時，滑鼠游標會自動讓開：靜止幾秒後就會隱藏，移動滑鼠時便會重新出現。使用控制器遊玩時很方便。

## Steam

使用 _Install > Gaming > Steam_ 安裝 [Steam](https://store.steampowered.com/)。

請注意，Steam 啟動可能需要 10-20 秒，而且不會提供任何載入中的視覺提示。

![在 Omarchy 上執行的 Steam 商店](images/gaming-steam.webp)

## Epic Games

使用 _Install > Gaming > Epic Games_ 安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 可在 Omarchy 上透過 Epic 的 Linux beta 版執行，適用於已設定好 Secure Boot 的 Intel 與 AMD PC：

1. 設定 [Secure Boot](49-security.md#secure-boot)。
2. 安裝 Epic Games Launcher，登入，然後安裝 Fortnite。
3. 啟動 Fortnite，並依照 Easy Anti-Cheat 的提示操作。

錦標賽在 Linux beta 版中尚不可用。請參閱 [Epic 的 Linux beta 版 FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## Battle.net

使用 _Install > Gaming > Battle.net_ 安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這會以獨立安裝的方式提供 Diablo、Starcraft 和 World of Warcraft 等遊戲，並在 GE-Proton（Proton 的社群版本）下執行，因此不需要 Steam、Lutris 或 Heroic。

![透過 Battle.net 執行的 StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

使用 _Install > Gaming > Lutris_ 安裝 [Lutris](https://lutris.net/)。若要遊玩來自 EA 和 Ubisoft Connect 等在這裡沒有專屬安裝程式的商店的 Windows 遊戲，Lutris 就是辦法。

安裝過程有點粗糙，有時看起來像是什麼都沒發生。請耐心等待，它正在背景執行。

## Heroic Launcher

使用 _Install > Gaming > Heroic Launcher_ 安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一款開源啟動器，適用於來自 GOG 和 Amazon Prime Gaming 的遊戲，也能執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，安裝遊戲時可能會感覺緩慢又粗糙。給它一點時間。

## RetroArch

使用 _Install > Gaming > RetroArch_ 安裝 [RetroArch](https://www.retroarch.com/)。它附帶完整的 libretro cores（即模擬器本身），因此所有的經典系統都涵蓋在內。

RetroArch 已完全預先設定好精美的 CRT Royale shader，帶來完美的復古外觀。它的選單是霓虹網格上的像素藝術落日，以你當前主題的顏色繪製，掃描 ROMs 後，每款遊戲旁邊都會顯示封面藝術。切換主題後，下次啟動 RetroArch 時選單會跟著改變。

開始使用：

1. 將 BIOS 檔案放入 `~/Games/bios`，將 ROMs 放入 `~/Games/roms`。
2. 按下 `Super + Space` 並輸入 `retro` 來啟動 RetroArch。
3. 掃描 `~/Games/roms` 目錄，就可以開始玩了。

你也可以使用 _Install > Gaming > RetroArch Game Launcher_，為喜歡的遊戲在 Omarchy 選單中建立專屬項目，讓你選取 core 和 ROM，並直接從 `Super + Space` 進入遊戲。

![在 RetroArch 中以 CRT 濾鏡執行的街機遊戲](images/gaming-retroarch.webp)

## Minecraft

使用 _Install > Gaming > Minecraft_ 安裝 Minecraft。

和 Steam 一樣，登入或啟動後，可能需要一段時間才會出現下一個畫面，而且等待期間不會有任何提示。

![Minecraft 啟動器](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

使用 _Install > Gaming > Xbox Cloud Gaming_ 安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」該服務的一個網頁應用程式，但啟動快速，而且在 1080p 下執行效果很好。

在服務可用的地區，使用 Microsoft 帳戶即可免費串流遊玩 Fortnite，而支援雲端遊玩的 Game Pass 方案則能解鎖其餘的遊戲目錄。

![Xbox Cloud Gaming 遊戲庫](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

使用 _Install > Gaming > NVIDIA GeForce NOW_ 安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是遊玩那些無法原生在 Linux 上執行的遊戲的又一個好方法。

![NVIDIA GeForce NOW 遊戲庫](images/gaming-geforce-now.webp)

## Moonlight (Game streaming from a PC)

使用 _Install > Gaming > Moonlight_ 安裝 [Moonlight client](https://github.com/moonlight-stream/moonlight-qt)，你就能從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果兩台機器都使用有線連接，串流玩起來就像在本機一樣。設定為原生解析度、120Hz 和最高位元率，你就能從 Omarchy 桌面遊玩 Valorant 或 Call of Duty 等僅限 Windows 的遊戲。

你也可以執行 `omarchy install service sunshine`，將一台 Omarchy 機器變成主機，該指令會安裝 Sunshine，並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Gaming Tools

使用 _Install > Gaming > Gaming Tools_ 一次安裝 MangoHud、Gamescope 和 GameMode。你可以在 Steam 或其他啟動器中，透過遊戲的啟動選項來使用它們：

| 啟動選項 | 功能 |
| --- | --- |
| `MANGOHUD=1 %command%` | 顯示包含 FPS 和畫面時間的覆蓋層 |
| `gamemoderun %command%` | 賦予遊戲 CPU 優先權 |
| `gamescope -f -- %command%` | 在遊戲專屬的小型 compositor 中以全螢幕執行遊戲，與桌面隔離 |

安裝後請登出再重新登入，讓 GameMode 能套用其優先權提升。

## 配備兩顆 GPU 的筆記型電腦

有些遊戲筆電，例如 ASUS ROG Zephyrus G14，同時配備省電的整合 GPU 和專門用於遊戲的獨立 GPU。在這些機器上，Omarchy 選單的 _Trigger > Hardware_（`Super + Ctrl + H`）下有一個切換選項：

- _Switch to iGPU_ 僅使用整合 GPU，並保持獨立 GPU 關閉。這是為了電池續航力。
- _Switch to dGPU_ 會回到 hybrid 模式，屆時獨立 GPU 可用於遊戲。

只會顯示你目前不在的那個模式。選取後會要求你確認，然後重新開機，因為變更只能在重新啟動後才會生效。第一次使用時，還會安裝負責切換的 `supergfxctl` 工具。

從終端機執行 `omarchy device gpu hybrid` 也能達到相同效果。在只有一顆 GPU 的機器上，選單中根本不會出現這個項目。

## Xbox Controllers

Xbox 控制器直接就能用。使用 USB 線插上，或透過 Bluetooth 配對（`Super + Ctrl + B`）。

如果無線控制器配對後持續閃爍，請執行 _Install > Gaming > Xbox Controllers_（如果有的話），然後取消配對控制器並重新配對。其他 Bluetooth 裝置可能也需要重新配對。

如果你已安裝其他 kernel，或阻止 Omarchy 的 kernel 更新，_Install > Gaming > Xbox Controllers_ 會新增僅在關閉 [Secure Boot](49-security.md#secure-boot) 時才能運作的 Bluetooth 支援。若要切換到已簽署的驅動程式，請回到只使用 Omarchy 的 kernel，讓它更新，然後執行 `omarchy install gaming xbox-controllers`。
