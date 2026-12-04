# Játék

Az Omarchy nem csak a _pRoDUcTiVItY_-hez való, hanem szórakozáshoz is, és mi lehet szórakoztatóbb a játéknál? Az Omarchy játéklehetőségek egész csomagjával érkezik — Steam és RetroArch natív és retró játékhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem Steames áruházakhoz, a Moonlight PC-s streameléshez, az Xbox Cloud Gaming + NVIDIA GeForce NOW felhőhöz, plusz az örökzöld Minecraft.

Hála a Valve hihetetlen munkájának a [proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)), ma már több tízezer modern játék játszható Linuxon. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menü _Telepítés > Játék_ pontja alatt található (`Super + Space`). Ha valaha vissza akarsz vonni egyet, használd az _Eltávolítás > Játék_ pontot. Az Epic Games, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86-os gépeken érhető el.

Amíg egy játék van fókuszban, az egérkurzor félreáll: pár másodpercnyi mozdulatlanság után eltűnik, és visszatér, amikor megmozdítod az egeret. Hasznos, amikor kontrollerrel játszol.

## Steam

Telepítsd a [Steamet](https://store.steampowered.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Steam_ pontjának kiválasztásával.

Miután telepítetted, a Steamet a `Super + Space` billentyűkombinációval indíthatod el.

Vedd figyelembe, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem fog adni arról, hogy éppen tölt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launchert](https://launcher.epicgames.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Epic Games_ pontjának kiválasztásával. Ez az Epic saját natív Linux launchere, még előzetes verzióban, és magától beállítja a Protont, amikor egy Windows-játéknak először szüksége van rá. Az anti-cheatet használó játékok, mint a Fortnite, még nem futnak Linuxon.

## RetroArch

Telepítsd a [RetroArchot](https://www.retroarch.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > RetroArch_ pontjának kiválasztásával. A libretro magok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre van konfigurálva a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenéshez.

Első lépések:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkombinációval, és gépeld be: `retro`.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az alkalmazásindítóban a _Telepítés > Játék > RetroArch Game Launcher_ ponttal, amivel kiválaszthatsz egy magot és egy ROM-ot, és egyenesen a játékba ugorhatsz a `Super + Space` billentyűkombinációval.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menü (`Super + Space`) _Telepítés > Játék > Xbox Cloud Gaming_ pontjának kiválasztásával. Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és nagyszerűen fut 1080p felbontásban.

Ha már van Xbox Game Pass előfizetésed, ez egy remek módja annak, hogy Fortnite-tal és más olyan címekkel játssz, amelyeket nem tudsz natívan futtatni Linuxon.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd a [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) felhős játékszolgáltatást az Omarchy menü (`Super + Space`) _Telepítés > Játék > NVIDIA GeForce NOW_ pontjának kiválasztásával. Egy másik nagyszerű módja annak, hogy olyan címekkel játssz, amelyek nem érhetők el natívan Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menü (`Super + Space`) _Telepítés > Játék > Minecraft_ pontjának kiválasztásával.

Mint a Steamnál, vedd figyelembe, hogy bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem fogsz kapni.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-kontrollerek

Telepítsd a Bluetooth Xbox-kontrollerek támogatását az Omarchy menü (`Super + Space`) _Telepítés > Játék > Xbox Controllers_ pontjának kiválasztásával. Párosítsd a kontrollereket Bluetoothon keresztül (`Super + Ctrl + B`), és minden játékodban működni fognak. Erre nincs szükséged, ha csak USB-C kábellel kötöd be a kontrolleredet.

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Moonlight_ pontjának kiválasztásával, és streamelhetsz játékokat egy [Sunshine](https://app.lizardbyte.dev/Sunshine/)-t futtató Windows PC-ről.

Ha mind az Omarchy-géped, mind a távoli játék-PC vezetékkel csatlakozik, az élmény megkülönböztethetetlen a helyi játéktól. Tekerd fel a felbontást natívra, állítsd a frissítést 120Hz-re, és maxold ki a bitrátát — ez a legjobb módja annak, hogy kompetitív lövöldözős játékokkal, például Fortnite-tal játssz Linuxon.

Omarchy-gépből gazdagépet is csinálhatsz az `omarchy install service sunshine` parancs futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN-od és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.netet](https://eu.shop.battle.net/en-us) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Battle.net_ pontjának kiválasztásával. Így olyan címekhez jutsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futtatva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutrist](https://lutris.net/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Lutris_ pontjának kiválasztásával. A Lutris a módja annak, hogy Windows-játékokkal játssz olyan áruházakból, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük fentebb.

A telepítés kicsit döcögős, és néha úgy tűnik, mintha semmi sem történne — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launchert](https://heroicgameslauncher.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Heroic Launcher_ pontjának kiválasztásával. A Heroic egy nyílt forráskódú launcher a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan a játékok telepítése közben lassúnak és döcögősnek érződhet. Adj neki időt.
