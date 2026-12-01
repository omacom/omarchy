# Gaming

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了玩樂，而有什麼比打電動更好玩？Omarchy 附帶了一整套遊戲選項 — Steam 和 RetroArch 提供原生與復古遊戲、Epic Games Launcher、Battle.net、Lutris 和 Heroic 支援非 Steam 商店、Moonlight 支援 PC 串流、Xbox Cloud Gaming + NVIDIA GeForce NOW 支援雲端遊戲，還有歷久不衰的 Minecraft。

多虧 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software))上的傑出工作，現在在 Linux 上已經有數以萬計可玩的現代遊戲。哦，對了，你知道 [Steam Deck](https://store.steampowered.com/steamdeck/) 其實就是跑 Arch 嗎！

所有遊戲安裝程式都位於 Omarchy 選單（`Super + Space`）的 _Install > Gaming_ 下。如果你之後想移除任何一個，請使用 _Remove > Gaming_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 僅在 x86 機器上提供。

## Steam

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Steam_ 來安裝 [Steam](https://store.steampowered.com/)。

安裝完成後，你就能用 `Super + Space` 啟動 Steam。

請注意，Steam 啟動可能需要 10-20 秒，而且在載入期間不會提供任何視覺回饋。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Epic Games_ 來安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。這是 Epic 自家的原生 Linux 啟動器，目前仍在預覽階段，而且它會在 Windows 遊戲第一次需要 Proton 時自行設定好。仰賴反作弊系統的遊戲，例如 Fortnite，目前還無法在 Linux 上運行。

## RetroArch

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > RetroArch_ 來安裝 [RetroArch](https://www.retroarch.com/)。它附帶完整的 libretro 核心套組，因此所有經典主機都有涵蓋。

RetroArch 已完整預先設定好漂亮的 CRT Royale 著色器，帶來那種完美的復古質感。

開始使用：

1. 將你的 BIOS 檔案放入 `~/Games/bios`，並將你的 ROMs 放入 `~/Games/roms`。
2. 以 `Super + Space` 啟動 RetroArch 並輸入 `retro`。
3. 掃描 `~/Games/roms` 目錄，你就可以開始玩了。

你也可以使用 _Install > Gaming > RetroArch Game Launcher_，為喜愛的遊戲在應用程式啟動器中建立專屬項目，讓你選取核心與 ROM，並直接從 `Super + Space` 跳進遊戲。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Xbox Cloud Gaming_ 來安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」該服務的一個網頁應用程式，但啟動快速，而且在 1080p 下執行效果很好。

如果你已經有 Xbox Game Pass，這是遊玩 Fortnite 和其他無法在 Linux 上原生執行的遊戲的一個可靠方式。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > NVIDIA GeForce NOW_ 來安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是另一種遊玩無法在 Linux 上原生取得的遊戲的絕佳方式。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Minecraft_ 來安裝 Minecraft。

和 Steam 一樣，請注意在登入或啟動之後，下一個畫面出現可能需要一段時間，而且在等待期間你不會收到任何回饋。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Xbox Controllers_ 來安裝 Bluetooth Xbox 控制器的支援。透過 Bluetooth（`Super + Ctrl + B`）配對控制器，它們就能在你所有的遊戲中運作。如果你只是用 USB-C 線有線連接控制器，就不需要這個。

## Moonlight（從 PC 串流遊戲）

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Moonlight_ 來安裝 [Moonlight client](https://github.com/moonlight-stream/moonlight-qt)，你就可以從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果你的 Omarchy 機器和遠端遊戲 PC 都是有線連接，體驗將與在本機遊玩無異。把解析度拉高到原生解析度、更新率設為 120Hz，並將位元率拉到最高 — 這是在 Linux 上遊玩 Fortnite 等競技射擊遊戲的最佳方式。

你也可以執行 `omarchy install service sunshine`，將 Omarchy 機器變成主機，它會安裝 Sunshine 並為你的 LAN 和 Tailscale 開放 Moonlight 串流連接埠。

## Battle.net

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Battle.net_ 來安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這讓你能以 GE-Proton 執行的獨立安裝方式遊玩 Diablo、Starcraft 和 World of Warcraft 等遊戲 — 不需要 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windows 遊戲）

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Lutris_ 來安裝 [Lutris](https://lutris.net/)。Lutris 是遊玩來自 EA 和 Ubisoft Connect 等商店的 Windows 遊戲的方式，這些商店在上面沒有自己的安裝程式。

安裝過程有點不流暢，有時看起來像是什麼都沒發生 — 請耐心一點，它正在背景運作。

## Heroic Launcher

透過在 Omarchy 選單（`Super + Space`）中選取 _Install > Gaming > Heroic Launcher_ 來安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一款開源啟動器，支援來自 GOG 和 Amazon Prime Gaming 的遊戲，它也能執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，它在安裝遊戲時可能會感覺緩慢且不流暢。給它一點時間。
