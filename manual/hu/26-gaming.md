# Játék

Az Omarchy nem csak a _tErMeLéKeNySéG_-re való, szórakozásra is, és mi szórakoztatóbb a játéknál? Az Omarchy egy egész játékos csomaggal érkezik — Steam és RetroArch a natív és retró játékhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem steames áruházakhoz, a Moonlight a PC-s streameléshez, az Xbox Cloud Gaming + NVIDIA GeForce NOW a felhőhöz, plusz az örökzöld Minecraft.

A Valve [Proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)) végzett hihetetlen munkájának köszönhetően mára több tízezer modern játék játszható Linuxon. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat?

Minden játéktelepítő az Omarchy menü _Telepítés > Játék_ pontja alatt található (`Super + Space`). Ha valamelyiket vissza akarod vonni, használd az _Eltávolítás > Játék_ pontot. Az Epic Games, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86-os gépeken érhető el.

## Steam

Telepítsd a [Steamet](https://store.steampowered.com/) az Omarchy menü _Telepítés > Játék > Steam_ pontjának kiválasztásával (`Super + Space`).

Miután telepítetted, a Steamet a `Super + Space` billentyűkombinációval indíthatod el.

Ne feledd, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem ad arról, hogy éppen tölt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launchert](https://launcher.epicgames.com/) az Omarchy menü _Telepítés > Játék > Epic Games_ pontjának kiválasztásával (`Super + Space`). Ez az Epic saját natív Linux indítója, még előzetes verzióban, és magától beállítja a Protont, amikor egy Windows-játéknak először szüksége van rá. Az anti-cheatre támaszkodó játékok, mint a Fortnite, még nem futnak Linuxon.

## RetroArch

Telepítsd a [RetroArchot](https://www.retroarch.com/) az Omarchy menü _Telepítés > Játék > RetroArch_ pontjának kiválasztásával (`Super + Space`). A libretro core-ok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre be van állítva a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenésért.

Az induláshoz:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkombinációval, és gépeld be: `retro`.
3. Szkenneld be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az alkalmazásindítóban a _Telepítés > Játék > RetroArch Game Launcher_ ponttal, amivel kiválaszthatsz egy core-t és egy ROM-ot, és a `Super + Space` billentyűkombinációval egyenesen a játékba ugorhatsz.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menü _Telepítés > Játék > Xbox Cloud Gaming_ pontjának kiválasztásával (`Super + Space`). Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és 1080p-ben remekül fut.

Ha már van Xbox Game Pass előfizetésed, ez egy masszív módja annak, hogy Fortnite-tal és más olyan címekkel játssz, amelyeket natívan nem tudsz futtatni Linuxon.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd az [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) felhőalapú játékszolgáltatást az Omarchy menü _Telepítés > Játék > NVIDIA GeForce NOW_ pontjának kiválasztásával (`Super + Space`). Egy újabb remek módja annak, hogy olyan címekkel játssz, amelyek natívan nem érhetők el Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menü _Telepítés > Játék > Minecraft_ pontjának kiválasztásával (`Super + Space`).

A Steamhez hasonlóan ne feledd, hogy bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem kapsz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Telepítsd a Bluetooth Xbox kontrollerek támogatását az Omarchy menü _Telepítés > Játék > Xbox Controllers_ pontjának kiválasztásával (`Super + Space`). Párosítsd a kontrollereket Bluetoothon keresztül (`Super + Ctrl + B`), és minden játékodban működni fognak. Erre nincs szükséged, ha csak USB-C kábellel kötöd be a kontrolleredet.

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menü _Telepítés > Játék > Moonlight_ pontjának kiválasztásával (`Super + Space`), és streamelhetsz játékokat egy [Sunshine-t](https://app.lizardbyte.dev/Sunshine/) futtató Windows PC-ről.

Ha az Omarchy géped és a távoli játék-PC is vezetékkel csatlakozik, az élmény megkülönböztethetetlen a helyi játéktól. Tekerd fel a felbontást natívra, állítsd a frissítést 120Hz-re, és maxold ki a bitrátát — ez a legjobb módja annak, hogy kompetitív lövöldözős játékokkal, mint a Fortnite, Linuxon játssz.

Egy Omarchy gépből gazdagépet is csinálhatsz az `omarchy install service sunshine` parancs futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN-od és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.netet](https://eu.shop.battle.net/en-us) az Omarchy menü _Telepítés > Játék > Battle.net_ pontjának kiválasztásával (`Super + Space`). Így olyan címekhez jutsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futtatva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutrist](https://lutris.net/) az Omarchy menü _Telepítés > Játék > Lutris_ pontjának kiválasztásával (`Super + Space`). A Lutris a módja annak, hogy olyan áruházakból játssz Windows-játékokkal, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük fentebb.

A telepítés kicsit döcögős, és néha úgy tűnik, mintha nem történne semmi — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launchert](https://heroicgameslauncher.com/) az Omarchy menü _Telepítés > Játék > Heroic Launcher_ pontjának kiválasztásával (`Super + Space`). A Heroic egy nyílt forráskódú indító a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan a játékok telepítése közben lassúnak és döcögősnek érződhet. Adj neki időt.
