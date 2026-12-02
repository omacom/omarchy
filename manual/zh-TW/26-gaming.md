# 遊戲

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了好玩，還有什麼比玩遊戲更好玩？Omarchy 內建一整套遊戲選項 — Steam 和 RetroArch 用於原生與復古遊戲，Epic Games Launcher、Battle.net、Lutris 和 Heroic 用於非 Steam 商店，Moonlight 用於 PC 串流，Xbox Cloud Gaming + NVIDIA GeForce NOW 用於雲端，再加上歷久不衰的 Minecraft。

感謝 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software)) 上令人難以置信的努力，現在 Linux 上有數以萬計可玩的現代遊戲。喔，你知道嗎，[Steam Deck](https://store.steampowered.com/steamdeck/) 其實就是跑 Arch 的！

所有遊戲安裝程式都位於 Omarchy 選單 (`Super + Space`) 中的 _安裝 > 遊戲_ 底下。如果你想還原其中任何一項，請使用 _移除 > 遊戲_。Epic Games Launcher、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 僅在 x86 機器上提供。

## Steam

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Steam_ 來安裝 [Steam](https://store.steampowered.com/)。

安裝完成後，你將能使用 `Super + Space` 啟動 Steam。

請注意，Steam 可能需要 10-20 秒才能啟動，而且載入過程中不會提供任何視覺回饋。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Epic Games Launcher_ 來安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。這是 Epic 自家的原生 Linux 啟動器，仍在預覽階段，第一次 Windows 遊戲需要時，它會自行設定 Proton。仰賴反作弊的遊戲，例如 Fortnite，還無法在 Linux 上執行。

## RetroArch

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > RetroArch_ 來安裝 [RetroArch](https://www.retroarch.com/)。它附有完整的一套 libretro 核心，因此涵蓋了所有經典系統。

RetroArch 已完整預先設定好漂亮的 CRT Royale 著色器，帶來完美的復古外觀。

開始使用：

1. 將你的 BIOS 檔案放入 `~/Games/bios`，並將你的 ROM 放入 `~/Games/roms`。
2. 使用 `Super + Space` 並輸入 `retro` 來啟動 RetroArch。
3. 掃描 `~/Games/roms` 目錄，你就可以開始玩了。

你也可以透過 _安裝 > 遊戲 > RetroArch Game Launcher_ 為喜愛的遊戲在應用程式啟動器中建立自己的條目，讓你選擇核心和 ROM，並直接從 `Super + Space` 跳進遊戲。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Xbox Cloud Gaming_ 來安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」一個該服務的網頁應用程式，但啟動快速，而且在 1080p 下執行得非常好。

如果你已經有 Xbox Game Pass，這是遊玩 Fortnite 和其他無法在 Linux 上原生執行的遊戲的穩妥方式。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > NVIDIA GeForce NOW_ 來安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是遊玩無法在 Linux 上原生提供的遊戲的另一個好方法。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Minecraft_ 來安裝 Minecraft。

和 Steam 一樣，請注意登入或啟動後，可能需要一段時間下一個畫面才會出現，而且等待期間你不會收到任何回饋。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox 控制器

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Xbox Controllers_ 來安裝 Bluetooth Xbox 控制器支援。透過 Bluetooth (`Super + Ctrl + B`) 配對控制器後，它們就能在你所有的遊戲中使用。如果你只是使用 USB-C 線有線連接控制器，就不需要安裝這個。

## Moonlight（從 PC 串流遊戲）

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Moonlight_ 來安裝 [Moonlight 用戶端](https://github.com/moonlight-stream/moonlight-qt)，你就能從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果你的 Omarchy 機器和遠端遊戲 PC 都是有線連接，體驗將與在本機遊玩無異。將解析度拉高到原生解析度，將更新率設定為 120Hz，並將位元率調到最高 — 這是在 Linux 上遊玩 Fortnite 等競技射擊遊戲的最佳方式。

你也可以執行 `omarchy install service sunshine` 將 Omarchy 機器變成主機，這會安裝 Sunshine 並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Battle.net

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Battle.net_ 來安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這讓你獲得 Diablo、Starcraft 和 World of Warcraft 等遊戲，作為在 GE-Proton 下執行的獨立安裝 — 不需要 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windows 遊戲）

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Lutris_ 來安裝 [Lutris](https://lutris.net/)。Lutris 是遊玩來自 EA 和 Ubisoft Connect 等商店的 Windows 遊戲的方式，那些商店在上面沒有自家的安裝程式。

安裝過程有點粗糙，有時看起來像是什麼事都沒發生 — 請耐心等候，它正在背景運作。

## Heroic Launcher

透過從 Omarchy 選單 (`Super + Space`) 選擇 _安裝 > 遊戲 > Heroic Launcher_ 來安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一個開源啟動器，用於來自 GOG 和 Amazon Prime Gaming 的遊戲，它也可以執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，它在安裝遊戲時可能感覺緩慢且粗糙。給它一點時間。
