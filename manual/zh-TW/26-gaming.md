# 遊戲

Omarchy 不只是為了 _pRoDUcTiVItY_，也可以用來玩樂，而有什麼比玩遊戲更好玩？Omarchy 內建一整套遊戲選項 — Steam 和 RetroArch 供原生與復古遊戲使用、Epic Games Launcher、Battle.net、Lutris 和 Heroic 供非 Steam 商店使用、Moonlight 供 PC 串流使用、Xbox Cloud Gaming + NVIDIA GeForce NOW 供雲端遊戲使用，還有歷久不衰的 Minecraft。

由於 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software)) 上的出色成果，現在 Linux 上有數以萬計可玩的現代遊戲。噢，你知道 [Steam Deck](https://store.steampowered.com/steamdeck/) 其實跑的是 Arch 嗎！

所有遊戲安裝程式都位於 Omarchy 選單（`Super + Space`）的 _Install > Gaming_ 底下。如果你想移除其中任何一個，請使用 _Remove > Gaming_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 僅在 x86 機器上提供。

當遊戲取得焦點時，滑鼠游標會自動讓開：靜止幾秒後便會隱藏，移動滑鼠時便會重新出現。使用控制器遊玩時非常方便。

## Steam

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Steam_，來安裝 [Steam](https://store.steampowered.com/)。

安裝後，你便能使用 `Super + Space` 啟動 Steam。

請注意，Steam 可能需要 10-20 秒才能啟動，而且載入期間不會提供任何視覺回饋。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Epic Games_，來安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 可在 Omarchy 上透過 Epic 的 Linux beta 版運行，適用於已設定 Secure Boot 的 Intel 和 AMD PC：

1. 設定 [Secure Boot](48-security.md#secure-boot)。
2. 安裝 Epic Games Launcher，登入，然後安裝 Fortnite。
3. 啟動 Fortnite，並依照任何 Easy Anti-Cheat 提示操作。

Linux beta 版尚未提供賽事。請參閱 [Epic 的 Linux beta 版常見問題](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## RetroArch

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > RetroArch_，來安裝 [RetroArch](https://www.retroarch.com/)。它隨附完整的 libretro 核心套裝，因此所有經典系統都涵蓋在內。

RetroArch 已完整預先設定美麗的 CRT Royale shader，帶來完美的復古外觀。它的選單是霓虹格線上的像素藝術日落，採用你目前主題的色彩繪製，掃描 ROM 後，每款遊戲旁邊便會顯示盒裝封面藝術。切換主題後，下次啟動 RetroArch 時，選單便會跟著改變。

開始使用：

1. 將 BIOS 檔案放入 `~/Games/bios`，並將 ROM 放入 `~/Games/roms`。
2. 使用 `Super + Space` 並輸入 `retro` 來啟動 RetroArch。
3. 掃描 `~/Games/roms` 目錄，你便可以開始玩了。

你也可以透過 _Install > Gaming > RetroArch Game Launcher_，為喜愛的遊戲在應用程式啟動器中建立專屬條目，讓你選取核心和 ROM，並直接從 `Super + Space` 進入遊戲。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Xbox Cloud Gaming_，來安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」該服務的網頁應用程式，但啟動快速，而且在 1080p 下運行出色。

在提供該服務的地區，使用 Microsoft 帳戶便可免費串流 Fortnite，而具備雲端遊玩功能的 Game Pass 方案則可開啟其餘的目錄。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > NVIDIA GeForce NOW_，來安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是遊玩無法在 Linux 原生提供的遊戲的另一個好方法。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Minecraft_，來安裝 Minecraft。

與 Steam 一樣，請注意，登入或啟動後，可能需要一段時間下一個畫面才會出現，而且等待期間你不會收到任何回饋。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox 控制器

Xbox 控制器開箱即用。使用 USB 線插上，或透過 Bluetooth（`Super + Ctrl + B`）配對。

如果無線控制器在配對後持續閃爍，請從 Omarchy 選單（`Super + Space`）執行 _Install > Gaming > Xbox Controllers_（如果有的話），然後忘記該控制器並重新配對。其他 Bluetooth 裝置可能也需要重新配對。

如果你已安裝其他 kernel，或阻止 Omarchy 的 kernel 更新，_Install > Gaming > Xbox Controllers_ 會在 Secure Boot 關閉時加入 Bluetooth 支援。若要切換至已簽署的驅動程式，請回到只使用 Omarchy 的 kernel，讓它更新，然後執行 `omarchy install gaming xbox-controllers`。

## 遊戲工具

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Gaming Tools_，一次安裝 MangoHud、Gamescope 和 GameMode。從 Steam 或其他啟動器中的遊戲啟動選項使用它們：`MANGOHUD=1 %command%` 會顯示包含 FPS 和幀時間的覆蓋層，`gamemoderun %command%` 會給予遊戲 CPU 優先權，而 `gamescope -f -- %command%` 會在它自己的 micro-compositor 中運行它。安裝後請登出再重新登入，以便 GameMode 套用其優先權提升。

## Moonlight (從 PC 串流遊戲)

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Moonlight_，來安裝 [Moonlight 用戶端](https://github.com/moonlight-stream/moonlight-qt)，你便可從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果兩台機器都使用有線連線，串流感覺就像在本機一樣。設定原生解析度、120Hz 和最高位元率，你便可從 Omarchy 桌面遊玩 Valorant 或 Call of Duty 等僅限 Windows 的遊戲。

你也可以執行 `omarchy install service sunshine`，將 Omarchy 機器變成主機，它會安裝 Sunshine，並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Battle.net

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Battle.net_，來安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這讓你可以獨立安裝 Diablo、Starcraft 和 World of Warcraft 等遊戲，並在 GE-Proton 下運行 — 無需 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows 遊戲)

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Lutris_，來安裝 [Lutris](https://lutris.net/)。Lutris 是遊玩來自 EA 和 Ubisoft Connect 等商店的 Windows 遊戲的方法，這些商店在上面沒有自己的安裝程式。

安裝過程有點粗糙，有時看起來像什麼事都沒發生 — 請耐心等候，它正在背景運作。

## Heroic Launcher

透過 Omarchy 選單（`Super + Space`）選擇 _Install > Gaming > Heroic Launcher_，來安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是用於 GOG 和 Amazon Prime Gaming 遊戲的開放原始碼啟動器，它也可以執行你的 Epic Games 遊戲庫。

與 Lutris 一樣，它在安裝遊戲時可能感覺緩慢且粗糙。給它一點時間。
