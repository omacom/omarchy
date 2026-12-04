# Játék

Az Omarchy nem csak a _pRoDUcTiVItY_-re való, hanem szórakozásra is, és mi lehet szórakoztatóbb a játéknál? Az Omarchy játéklehetőségek egész csomagjával érkezik — Steam és RetroArch a natív és retró játékhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem steames áruházakhoz, a Moonlight a PC-s streameléshez, az Xbox Cloud Gaming + NVIDIA GeForce NOW a felhőhöz, plusz az örökzöld Minecraft.

A Valve hihetetlen munkájának köszönhetően a [proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)) ma már modern játékok tízezrei játszhatók Linuxon. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menü _Install > Gaming_ pontja alatt található (`Super + Space`). Ha valaha vissza akarod vonni valamelyiket, használd a _Remove > Gaming_ pontot. Az Epic Games, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86-os gépeken érhető el.

Amíg egy játék van fókuszban, az egérkurzor félreáll az útból: pár másodpercnyi mozdulatlanság után eltűnik, és visszatér, amikor megmozdítod az egeret. Jól jön, amikor kontrollerrel játszol.

## Steam

Telepítsd a [Steamet](https://store.steampowered.com/) az Omarchy menü (`Super + Space`) _Install > Gaming > Steam_ pontjának kiválasztásával.

Miután telepítetted, a `Super + Space` billentyűkombinációval indíthatod el a Steamet.

Ne feledd, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem ad arról, hogy éppen tölt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launchert](https://launcher.epicgames.com/) az Omarchy menü (`Super + Space`) _Install > Gaming > Epic Games_ pontjának kiválasztásával. Ez az Epic saját natív Linux launchere, még előzetes verzióban, és magától beállítja a Protont, amikor egy Windows-játéknak először szüksége van rá. Az anti-cheatre támaszkodó játékok, mint a Fortnite, még nem futnak Linuxon.

## RetroArch

Telepítsd a [RetroArchot](https://www.retroarch.com/) az Omarchy menü (`Super + Space`) _Install > Gaming > RetroArch_ pontjának kiválasztásával. A libretro core-ok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre konfigurálva érkezik a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenéshez. A menüje pixel-art naplemente egy neonrács fölött, az aktuális témád színeiben rajzolva, minden játék mellett a borítóképével, miután beolvastad a ROM-jaidat. Válts témát, és amikor legközelebb elindítod a RetroArchot, a menü követni fogja.

Az induláshoz:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkombinációval, és írd be, hogy `retro`.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az alkalmazásindítóban az _Install > Gaming > RetroArch Game Launcher_ ponttal, amellyel kiválaszthatsz egy core-t és egy ROM-ot, és a `Super + Space` segítségével egyenesen a játékba ugorhatsz.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menü (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ pontjának kiválasztásával. Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és 1080p-ben nagyszerűen fut.

Ha már van Xbox Game Passod, ez egy remek módja annak, hogy Fortnite-tal és más olyan címekkel játssz, amelyeket nem tudsz natívan futtatni Linuxon.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd a felhőalapú játékszolgáltatást, az [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)-t az Omarchy menü (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ pontjának kiválasztásával. Egy másik nagyszerű módja annak, hogy olyan címekkel játssz, amelyek nem érhetők el natívan Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menü (`Super + Space`) _Install > Gaming > Minecraft_ pontjának kiválasztásával.

A Steamhez hasonlóan ne feledd, hogy bejelentkezés vagy indulás után eltarthat egy ideig, mire megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem kapsz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Telepítsd a Bluetooth Xbox kontrollerek támogatását az Omarchy menü (`Super + Space`) _Install > Gaming > Xbox Controllers_ pontjának kiválasztásával. Párosítsd a kontrollereket Bluetoothon keresztül (`Super + Ctrl + B`), és minden játékodban működni fognak. Erre nincs szükséged, ha csak USB-C kábellel kötöd be a kontrollert.

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menü (`Super + Space`) _Install > Gaming > Moonlight_ pontjának kiválasztásával, és streamelhetsz játékokat egy [Sunshine](https://app.lizardbyte.dev/Sunshine/)-t futtató Windows PC-ről.

Ha az Omarchy géped és a távoli játék-PC is vezetékkel csatlakozik, az élmény megkülönböztethetetlen a helyi játéktól. Tekerd fel a felbontást natívra, állítsd a frissítést 120Hz-re, és maxold ki a bitrátát — ez a legjobb módja annak, hogy kompetitív lövöldözős játékokkal, például Fortnite-tal játssz Linuxon.

Omarchy gépedet hoszttá is alakíthatod az `omarchy install service sunshine` futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN-od és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.netet](https://eu.shop.battle.net/en-us) az Omarchy menü (`Super + Space`) _Install > Gaming > Battle.net_ pontjának kiválasztásával. Ez olyan címeket ad neked, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutrist](https://lutris.net/) az Omarchy menü (`Super + Space`) _Install > Gaming > Lutris_ pontjának kiválasztásával. A Lutris a módja annak, hogy olyan áruházak Windows-játékaival játssz, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük a fentiek között.

A telepítés egy kicsit nyögvenyelős, és időnként úgy tűnik, mintha semmi sem történne — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launchert](https://heroicgameslauncher.com/) az Omarchy menü (`Super + Space`) _Install > Gaming > Heroic Launcher_ pontjának kiválasztásával. A Heroic egy nyílt forráskódú launcher a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan a játékok telepítése közben lassúnak és nyögvenyelősnek tűnhet. Adj neki időt.
