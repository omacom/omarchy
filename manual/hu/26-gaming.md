# Játék

Az Omarchy nem csak a _pRoDUcTiVItY_ kedvéért van, hanem a szórakozás kedvéért is, és mi lehetne szórakoztatóbb a játéknál? Az Omarchy egy egész játékos csomaggal érkezik — Steam és RetroArch a natív és retró játékokhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem Steam áruházakhoz, a Moonlight a PC-s streameléshez, az Xbox Cloud Gaming + NVIDIA GeForce NOW a felhőhöz, plusz az örökzöld Minecraft.

A Valve hihetetlen munkájának köszönhetően a [proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)) ma már több tízezer modern játék játszható Linuxon. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menüben (`Super + Space`) az _Install > Gaming_ alatt található. Ha valaha vissza akarod vonni valamelyiket, használd a _Remove > Gaming_ lehetőséget. Az Epic Games Launcher, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86 gépeken érhető el.

## Steam

Telepítsd a [Steam](https://store.steampowered.com/) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Steam_ kiválasztásával.

Miután telepítetted, a `Super + Space` billentyűkombinációval indíthatod el a Steamet.

Vedd figyelembe, hogy a Steam indulása 10-20 másodpercet is igénybe vehet, és semmilyen vizuális visszajelzést nem ad arról, hogy tölt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launcher](https://launcher.epicgames.com/) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Epic Games Launcher_ kiválasztásával. Ez az Epic saját natív Linux launchere, még előzetes verzióban, és magától beállítja a Protont, amikor egy Windows-játéknak először szüksége van rá. Az anti-cheatre támaszkodó játékok, mint a Fortnite, még nem futnak Linuxon.

## RetroArch

Telepítsd a [RetroArch](https://www.retroarch.com/) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > RetroArch_ kiválasztásával. A libretro magok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre konfigurálva érkezik a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenésért.

A kezdéshez:

1. Másold a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkombinációval, majd gépeld be: `retro`.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az alkalmazásindítóban az _Install > Gaming > RetroArch Game Launcher_ segítségével, amellyel kiválaszthatsz egy magot és egy ROM-ot, és a `Super + Space` billentyűkombinációval egyenesen a játékba ugorhatsz.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Xbox Cloud Gaming_ kiválasztásával. Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul és remekül fut 1080p felbontásban.

Ha már van Xbox Game Pass előfizetésed, ez egy remek módja annak, hogy Fortnite-tal és más olyan címekkel játssz, amelyeket nem tudsz natívan futtatni Linuxon.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd a felhős játékszolgáltatást, az [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > NVIDIA GeForce NOW_ kiválasztásával. Egy újabb remek módja annak, hogy olyan címekkel játssz, amelyek nem érhetők el natívan Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menüben (`Super + Space`) az _Install > Gaming > Minecraft_ kiválasztásával.

A Steamhez hasonlóan vedd figyelembe, hogy bejelentkezés vagy indulás után eltarthat egy ideig, mire megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem kapsz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Telepítsd a Bluetooth Xbox kontrollerek támogatását az Omarchy menüben (`Super + Space`) az _Install > Gaming > Xbox Controllers_ kiválasztásával. Párosítsd a kontrollereket Bluetooth-on keresztül (`Super + Ctrl + B`), és minden játékodban működni fognak. Erre nincs szükséged, ha a kontrollert csak USB-C kábellel vezetékesen csatlakoztatod.

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Moonlight_ kiválasztásával, és streamelhetsz játékokat egy Windows PC-ről, amelyen [Sunshine](https://app.lizardbyte.dev/Sunshine/) fut.

Ha mind az Omarchy géped, mind a távoli játék-PC vezetékesen csatlakozik, az élmény megkülönböztethetetlen a helyi játéktól. Tekerd fel a felbontást natívra, állítsd a frissítést 120Hz-re, és maxold ki a bitrátát — így lehet a legjobban kompetitív lövöldözős játékokkal, mint a Fortnite, játszani Linuxon.

Az Omarchy gépedet hoszttá is alakíthatod az `omarchy install service sunshine` parancs futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.net](https://eu.shop.battle.net/en-us) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Battle.net_ kiválasztásával. Így olyan címekhez jutsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futtatva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutris](https://lutris.net/) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Lutris_ kiválasztásával. A Lutris segítségével játszhatsz Windows-játékokkal olyan áruházakból, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük fentebb.

A telepítés egy kicsit döcögős, és néha úgy tűnik, mintha semmi sem történne — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launcher](https://heroicgameslauncher.com/) alkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Heroic Launcher_ kiválasztásával. A Heroic egy nyílt forráskódú launcher a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan játékok telepítése közben lassúnak és döcögősnek tűnhet. Adj neki időt.
