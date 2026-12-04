# 遊戲

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了玩得開心，還有什麼比打遊戲更開心？Omarchy 內建一整套遊戲選項 — Steam 和 RetroArch 供原生與復古遊戲，Epic Games Launcher、Battle.net、Lutris 和 Heroic 供非 Steam 商店，Moonlight 供 PC 串流，Xbox Cloud Gaming + NVIDIA GeForce NOW 供雲端遊戲，外加歷久不衰的 Minecraft。

感謝 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software)) 上令人驚嘆的努力，現在 Linux 上已經有數以萬計可玩的現代遊戲。喔，你知道 [Steam Deck](https://store.steampowered.com/steamdeck/) 其實跑的是 Arch 嗎！

所有遊戲安裝程式都位於 Omarchy 選單（`Super + Space`）的 _Install > Gaming_ 底下。如果你想撤銷其中一項安裝，請使用 _Remove > Gaming_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 僅在 x86 機器上提供。

當遊戲取得焦點時，滑鼠游標會自動讓開：靜止幾秒後就會隱藏，移動滑鼠時又會出現。用控制器玩的時候很方便。

## Steam

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Steam_ 來安裝 [Steam](https://store.steampowered.com/)。

安裝完成後，你就能用 `Super + Space` 啟動 Steam。

請注意，Steam 啟動可能需要 10-20 秒，而且載入期間不會提供任何視覺回饋。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Epic Games_ 來安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。這是 Epic 自家的原生 Linux 啟動器，目前仍在預覽階段，第一次有 Windows 遊戲需要時，它會自行設定好 Proton。依賴反作弊機制的遊戲，例如 Fortnite，目前還無法在 Linux 上執行。

## RetroArch

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > RetroArch_ 來安裝 [RetroArch](https://www.retroarch.com/)。它隨附完整的 libretro 核心套件，所以所有經典系統都涵蓋在內。

RetroArch 已完整預先設定好漂亮的 CRT Royale 著色器，帶來完美的復古外觀。

開始使用：

1. 將你的 BIOS 檔案放入 `~/Games/bios`，並將你的 ROM 放入 `~/Games/roms`。
2. 用 `Super + Space` 啟動 RetroArch，並輸入 `retro`。
3. 掃描 `~/Games/roms` 目錄，就可以開始玩了。

你也可以透過 _Install > Gaming > RetroArch Game Launcher_，為喜歡的遊戲在應用程式啟動器中建立專屬項目，它能讓你選取核心和 ROM，並直接從 `Super + Space` 跳進遊戲。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Xbox Cloud Gaming_ 來安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」該服務的網頁應用程式，但啟動快速，而且在 1080p 下執行效果很好。

如果你已經有 Xbox Game Pass，這是遊玩 Fortnite 和其他無法在 Linux 上原生執行的遊戲的好方法。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > NVIDIA GeForce NOW_ 來安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這也是遊玩無法在 Linux 上原生取得的遊戲的好方法。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Minecraft_ 來安裝 Minecraft。

和 Steam 一樣，請注意登入或啟動後，可能需要等上一段時間下一個畫面才會出現，而且等待期間你不會得到任何回饋。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Xbox Controllers_ 來安裝 Bluetooth Xbox 控制器支援。透過 Bluetooth（`Super + Ctrl + B`）配對控制器，它們就能在你所有遊戲中使用。如果你只是用 USB-C 線有線連接控制器，就不需要這個。

## Moonlight (Game streaming from a PC)

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Moonlight_ 來安裝 [Moonlight client](https://github.com/moonlight-stream/moonlight-qt)，你就能從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果你的 Omarchy 機器和遠端遊戲 PC 都使用有線連接，體驗與在本機遊玩幾乎沒有區別。將解析度拉到原生、將更新率設為 120Hz，並將位元率拉到最高 — 這是在 Linux 上玩 Fortnite 這類競技射擊遊戲的最佳方式。

你也可以執行 `omarchy install service sunshine`，將一台 Omarchy 機器變成主機，該指令會安裝 Sunshine，並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Battle.net

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Battle.net_ 來安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這讓你能以獨立安裝的形式取得 Diablo、Starcraft 和 World of Warcraft 等遊戲，在 GE-Proton 下執行 — 不需要 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Lutris_ 來安裝 [Lutris](https://lutris.net/)。Lutris 是遊玩 EA 和 Ubisoft Connect 等商店的 Windows 遊戲的方法，那些商店在上面沒有自己的安裝程式。

安裝過程有點卡卡的，有時看起來像是什麼事都沒發生 — 耐心等一下，它正在背景執行。

## Heroic Launcher

透過 Omarchy 選單（`Super + Space`）選取 _Install > Gaming > Heroic Launcher_ 來安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是用於 GOG 和 Amazon Prime Gaming 遊戲的開源啟動器，也能執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，安裝遊戲時可能會感覺緩慢又卡頓。給它一點時間。
