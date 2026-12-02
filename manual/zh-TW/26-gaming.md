# 遊戲

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了好玩，而有什麼比打遊戲更好玩？Omarchy 內建一整套遊戲選項 — Steam 和 RetroArch 用於原生與復古遊戲、Epic Games Launcher、Battle.net、Lutris 和 Heroic 用於非 Steam 商店、Moonlight 用於 PC 串流、Xbox Cloud Gaming + NVIDIA GeForce NOW 用於雲端，再加上歷久不衰的 Minecraft。

感謝 Valve 在 [Proton 相容層](https://en.wikipedia.org/wiki/Proton_(software)) 上的出色工作，現在 Linux 上能玩的現代遊戲已經有數萬款。喔，而且你知道嗎，[Steam Deck](https://store.steampowered.com/steamdeck/) 實際上跑的就是 Arch！

所有遊戲安裝程式都位在 Omarchy 選單 (`Super + Space`) 的 _Install > Gaming_ 底下。如果你之後想移除其中任何一個，請使用 _Remove > Gaming_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 僅在 x86 機器上提供。

## Steam

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Steam_ 來安裝 [Steam](https://store.steampowered.com/)。

安裝完成之後，你就能用 `Super + Space` 啟動 Steam。

請注意，Steam 啟動可能需要 10-20 秒，而且在載入期間，它不會提供任何視覺上的回饋。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Epic Games_ 來安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。這是 Epic 自家的原生 Linux 啟動器，目前仍處於預覽階段，第一次有 Windows 遊戲需要時，它會自行設定好 Proton。倚賴反作弊的遊戲，例如 Fortnite，目前還無法在 Linux 上執行。

## RetroArch

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > RetroArch_ 來安裝 [RetroArch](https://www.retroarch.com/)。它隨附了完整的 libretro 核心組，所以所有經典系統都涵蓋在內。

RetroArch 已完整預先設定好漂亮的 CRT Royale shader，帶來完美的復古外觀。

開始使用的方法：

1. 將你的 BIOS 檔案放入 `~/Games/bios`，並將你的 ROM 放入 `~/Games/roms`。
2. 用 `Super + Space` 啟動 RetroArch，然後輸入 `retro`。
3. 掃描 `~/Games/roms` 目錄，你就可以開始玩了。

你也可以透過 _Install > Gaming > RetroArch Game Launcher_，為喜愛的遊戲在應用程式啟動器中建立專屬項目，讓你選擇核心和 ROM，並直接從 `Super + Space` 進入遊戲。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Xbox Cloud Gaming_ 來安裝 Xbox Cloud Gaming 網頁應用程式。它「只是」一個該服務的網頁應用程式，但啟動快速，而且在 1080p 下執行效果很好。

如果你已經有 Xbox Game Pass，這是一個穩妥的方法，可以遊玩 Fortnite 和其他無法在 Linux 上原生執行的遊戲。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > NVIDIA GeForce NOW_ 來安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是另一種遊玩無法在 Linux 上原生取得的遊戲的好方法。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Minecraft_ 來安裝 Minecraft。

和 Steam 一樣，請注意，登入或啟動之後，可能需要等上一會兒下一個畫面才會出現，而且在等待期間，你不會得到任何回饋。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Xbox Controllers_ 來安裝 Bluetooth Xbox 手把的支援。透過 Bluetooth (`Super + Ctrl + B`) 配對手把之後，它們就能在你所有的遊戲中使用。如果你只是用 USB-C 線將手把有線連接，就不需要安裝這個。

## Moonlight (Game streaming from a PC)

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Moonlight_ 來安裝 [Moonlight client](https://github.com/moonlight-stream/moonlight-qt)，你就能從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果你的 Omarchy 機器和遠端遊戲 PC 都是有線連接，體驗將和在本機遊玩無異。將解析度拉高到原生解析度、將更新率設定為 120Hz，並將位元率調到最高 — 這是在 Linux 上遊玩 Fortnite 這類競技射擊遊戲的最佳方式。

你也可以執行 `omarchy install service sunshine`，將一台 Omarchy 機器變成主機主機，它會安裝 Sunshine，並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Battle.net

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Battle.net_ 來安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這讓你能以獨立安裝的方式，在 GE-Proton 下執行 Diablo、Starcraft 和 World of Warcraft 這類遊戲 — 不需要 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Lutris_ 來安裝 [Lutris](https://lutris.net/)。Lutris 是遊玩來自 EA 和 Ubisoft Connect 這類商店的 Windows 遊戲的方式，這些商店在上面沒有自己的安裝程式。

安裝過程有點不順，有時看起來像什麼事都沒有發生 — 請耐心等候，它正在背景中運作。

## Heroic Launcher

透過 Omarchy 選單 (`Super + Space`) 選擇 _Install > Gaming > Heroic Launcher_ 來安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一個開源啟動器，用於來自 GOG 和 Amazon Prime Gaming 的遊戲，它也可以執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，在安裝遊戲時它可能會讓人覺得緩慢又不順。給它一點時間。
