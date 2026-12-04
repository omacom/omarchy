# 遊戲

Omarchy 不只是為了 _pRoDUcTiVItY_，也是為了好玩，而有什麼比玩遊戲更好玩？Omarchy 內建一整套遊戲選項 — Steam 和 RetroArch 提供原生與復古遊戲、Epic Games Launcher、Battle.net、Lutris 和 Heroic 支援非 Steam 商店、Moonlight 提供 PC 串流、Xbox Cloud Gaming + NVIDIA GeForce NOW 提供雲端遊戲，還有歷久不衰的 Minecraft。

感謝 Valve 在 [proton 相容層](https://en.wikipedia.org/wiki/Proton_(software)) 上令人驚嘆的成果，現在 Linux 上已有數以萬計可玩的現代遊戲。喔，你知道嗎，[Steam Deck](https://store.steampowered.com/steamdeck/) 實際上跑的是 Arch！

所有遊戲安裝程式都位於 Omarchy 選單 (`Super + Space`) 中的 _安裝 > 遊戲_ 底下。如果你想還原其中任何一項，請使用 _移除 > 遊戲_。Epic Games、Minecraft、NVIDIA GeForce NOW、Battle.net、Lutris 和 Heroic 僅在 x86 機器上提供。

遊戲取得焦點時，滑鼠游標會自動讓開：靜止幾秒後便會隱藏，移動滑鼠時又會重新出現。用控制器玩遊戲時相當方便。

## Steam

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Steam_，即可安裝 [Steam](https://store.steampowered.com/)。

安裝完成後，你就能用 `Super + Space` 啟動 Steam。

請注意，Steam 啟動可能需要 10-20 秒，而且載入期間不會提供任何視覺回饋。

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Epic Games_，即可安裝 [Epic Games Launcher](https://launcher.epicgames.com/)。

### Fortnite

Fortnite 可透過 Epic 的 Linux beta 在 Omarchy 上執行，適用於已設定 Secure Boot 的 Intel 和 AMD PC：

1. 設定 [Secure Boot](48-security.md#secure-boot)。
2. 安裝 Epic Games Launcher，登入，然後安裝 Fortnite。
3. 啟動 Fortnite，並依照任何 Easy Anti-Cheat 提示操作。

Linux beta 尚未提供錦標賽。詳見 [Epic 的 Linux beta 常見問題](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)。

## RetroArch

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > RetroArch_，即可安裝 [RetroArch](https://www.retroarch.com/)。它隨附完整的 libretro 核心，因此所有經典系統都涵蓋在內。

RetroArch 已完整預先設定精美的 CRT Royale 著色器，帶來完美的復古外觀。其選單是霓虹格線上的像素藝術日落，以你目前主題的色彩繪製，掃描 ROM 後，每款遊戲旁邊還會顯示封面圖。切換主題後，下次啟動 RetroArch 時，選單也會跟著改變。

開始使用：

1. 將 BIOS 檔案放入 `~/Games/bios`，並將 ROM 放入 `~/Games/roms`。
2. 用 `Super + Space` 啟動 RetroArch，並輸入 `retro`。
3. 掃描 `~/Games/roms` 目錄，你就可以開始玩了。

你也可以透過 _安裝 > 遊戲 > RetroArch Game Launcher_，為喜愛的遊戲在應用程式啟動器中建立專屬項目，讓你選取核心和 ROM，並直接從 `Super + Space` 進入遊戲。

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Xbox Cloud Gaming_，即可安裝 Xbox Cloud Gaming 網頁應用程式。這「只是」該服務的網頁應用程式，但啟動快速，而且在 1080p 下執行效果很好。

在提供該服務的地區，使用 Microsoft 帳戶即可免費串流 Fortnite，而包含雲端遊戲的 Game Pass 方案則可開啟其餘遊戲目錄。

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > NVIDIA GeForce NOW_，即可安裝雲端遊戲服務 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)。這是遊玩無法在 Linux 上原生執行的遊戲的另一種好方法。

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Minecraft_，即可安裝 Minecraft。

和 Steam 一樣，請注意，登入或啟動後，可能需要一段時間下一個畫面才會出現，而且等待期間你不會收到任何回饋。

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox 控制器

Xbox 控制器隨插即用。用 USB 連接線插上，或透過 Bluetooth 配對 (`Super + Ctrl + B`)。

如果無線控制器在配對後持續閃爍，請從 Omarchy 選單 (`Super + Space`) 執行 _安裝 > 遊戲 > Xbox Controllers_（如果有的話），然後取消配對控制器，再重新配對。其他 Bluetooth 裝置可能也需要重新配對。

如果你已安裝其他核心，或讓 Omarchy 的核心停止更新，_安裝 > 遊戲 > Xbox Controllers_ 會新增 Bluetooth 支援，供關閉 Secure Boot 時使用。若要切換至已簽名的驅動程式，請回到僅使用 Omarchy 的核心，讓它更新，然後執行 `omarchy install gaming xbox-controllers`。

## Moonlight（從 PC 串流遊戲）

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Moonlight_，即可安裝 [Moonlight 用戶端](https://github.com/moonlight-stream/moonlight-qt)，你就可以從執行 [Sunshine](https://app.lizardbyte.dev/Sunshine/) 的 Windows PC 串流遊戲。

如果兩台機器都使用有線連線，串流感受就如同在本機遊玩。設定原生解析度、120Hz 和最高位元率，你就可以從 Omarchy 桌面遊玩 Valorant 或 Call of Duty 等僅限 Windows 的遊戲。

你也可以執行 `omarchy install service sunshine`，將 Omarchy 機器變成主機；該指令會安裝 Sunshine，並為你的 LAN 和 Tailscale 開啟 Moonlight 串流連接埠。

## Battle.net

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Battle.net_，即可安裝 [Battle.net](https://eu.shop.battle.net/en-us)。這讓你可以獨立安裝 Diablo、Starcraft 和 World of Warcraft 等遊戲，並在 GE-Proton 下執行 — 無需 Steam、Lutris 或 Heroic。

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris（Windows 遊戲）

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Lutris_，即可安裝 [Lutris](https://lutris.net/)。Lutris 是遊玩 EA 和 Ubisoft Connect 等商店的 Windows 遊戲的方式，那些商店在上面沒有自己的安裝程式。

安裝過程有點不流暢，有時看起來像什麼事都沒發生 — 耐心等一下就好，它正在背景運作。

## Heroic Launcher

透過 Omarchy 選單 (`Super + Space`) 選取 _安裝 > 遊戲 > Heroic Launcher_，即可安裝 [Heroic Launcher](https://heroicgameslauncher.com/)。Heroic 是一款開源啟動器，可遊玩 GOG 和 Amazon Prime Gaming 的遊戲，也能執行你的 Epic Games 遊戲庫。

和 Lutris 一樣，它在安裝遊戲時可能會感覺緩慢又不流暢。給它一點時間。
