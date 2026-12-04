# Játék

Az Omarchy nem csak a _pRoDUcTiVItY_-re való, szórakozásra is, és mi lehetne szórakoztatóbb a játéknál? Az Omarchy egy egész játékos csomaggal érkezik — Steam és RetroArch natív és retró játékhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem-Steames áruházakhoz, a Moonlight PC-s streameléshez, az Xbox Cloud Gaming + NVIDIA GeForce NOW a felhőhöz, plusz az örökzöld Minecraft.

Köszönet a Valve hihetetlen munkájának a [proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)), ma már több tízezer modern játék játszható Linuxon. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menüben az _Install > Gaming_ alatt található (`Super + Space`). Ha valamelyiket vissza akarod vonni, használd a _Remove > Gaming_ pontot. Az Epic Games, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86-os gépeken érhető el.

Amíg egy játék van fókuszban, az egérkurzor félreáll: pár másodperc mozdulatlanság után eltűnik, és visszatér, ha megmozdítod az egeret. Hasznos, ha kontrollerrel játszol.

## Steam

Telepítsd a [Steamet](https://store.steampowered.com/) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Steam_ kiválasztásával.

Miután telepítetted, a Steamet a `Super + Space` billentyűkkel indíthatod el.

Ne feledd, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem ad arról, hogy tölt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launchert](https://launcher.epicgames.com/) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Epic Games_ kiválasztásával.

### Fortnite

A Fortnite az Epic Linux bétájában fut az Omarchyn, Intel és AMD PC-ken, beállított Secure Boot mellett:

1. Állítsd be a [Secure Boot](48-security.md#secure-boot) funkciót.
2. Telepítsd az Epic Games Launchert, jelentkezz be, és telepítsd a Fortnite-ot.
3. Indítsd el a Fortnite-ot, és kövesd az Easy Anti-Cheat kéréseit.

A versenyek még nem érhetők el a Linux bétában. Lásd az [Epic Linux béta GYIK-ját](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Telepítsd a [RetroArchot](https://www.retroarch.com/) az Omarchy menüben (`Super + Space`) az _Install > Gaming > RetroArch_ kiválasztásával. A libretro magok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre be van állítva a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenéshez. A menüje egy pixel-art naplemente egy neonrács felett, az aktuális témád színeiben rajzolva, minden játék mellett borítóképpel, miután beolvastad a ROM-jaidat. Válts témát, és a menü követi azt a RetroArch következő indításakor.

A kezdéshez:

1. Tedd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkkel, és gépeld be: `retro`.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Egy kedvenc játéknak saját bejegyzést is adhatsz az alkalmazásindítóban az _Install > Gaming > RetroArch Game Launcher_ segítségével, amellyel kiválaszthatsz egy magot és egy ROM-ot, és egyenesen a játékba ugorhatsz a `Super + Space` billentyűkkel.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menüben (`Super + Space`) az _Install > Gaming > Xbox Cloud Gaming_ kiválasztásával. Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és remekül fut 1080p-ben.

Ahol a szolgáltatás elérhető, a Fortnite ingyen streamelhető egy Microsoft-fiókkal, a felhős játékot tartalmazó Game Pass csomagok pedig megnyitják a katalógus többi részét.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd a [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) felhős játékszolgáltatást az Omarchy menüben (`Super + Space`) az _Install > Gaming > NVIDIA GeForce NOW_ kiválasztásával. Egy másik remek módja azoknak a címeknek a játszására, amelyek nem érhetők el natívan Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menüben (`Super + Space`) az _Install > Gaming > Minecraft_ kiválasztásával.

A Steamhez hasonlóan ne feledd, hogy bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem kapsz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrollerek

Az Xbox kontrollerek egyszerűen működnek. Csatlakoztass egyet USB-kábellel, vagy párosítsd Bluetoothon keresztül (`Super + Ctrl + B`).

Ha egy vezeték nélküli kontroller párosítás után tovább villog, futtasd az Omarchy menüből (`Super + Space`) az _Install > Gaming > Xbox Controllers_ pontot, ha ott van, majd felejtesd el a kontrollert, és párosítsd újra. Más Bluetooth-eszközöket is újra kellhet párosítani.

Ha másik kernelt telepítettél, vagy visszatartottad az Omarchy kernelét a frissítésektől, az _Install > Gaming > Xbox Controllers_ Bluetooth-támogatást ad a kikapcsolt Secure Boot melletti használathoz. Az aláírt illesztőprogramra váltáshoz térj vissza csak az Omarchy kerneléhez, hagyd frissülni, majd futtasd a következőt: `omarchy install gaming xbox-controllers`.

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Moonlight_ kiválasztásával, és streamelhetsz játékokat egy [Sunshine](https://app.lizardbyte.dev/Sunshine/)-t futtató Windows PC-ről.

Ha mindkét gép vezetékes, a stream helyinek érződik. Állítsd be a natív felbontást, a 120Hz-et és a maximális bitrátát, és olyan, csak Windowsra elérhető játékokkal játszhatsz az Omarchy asztalodról, mint a Valorant vagy a Call of Duty.

Egy Omarchy gépet gazdagéppé is tehetsz a `omarchy install service sunshine` futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN-od és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.netet](https://eu.shop.battle.net/en-us) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Battle.net_ kiválasztásával. Így olyan címekhez jutsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsos játékok)

Telepítsd a [Lutrist](https://lutris.net/) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Lutris_ kiválasztásával. A Lutris a módja annak, hogy Windowsos játékokat játssz olyan áruházakból, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük fentebb.

A telepítés kicsit döcögős, és időnként úgy tűnik, mintha semmi sem történne — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launchert](https://heroicgameslauncher.com/) az Omarchy menüben (`Super + Space`) az _Install > Gaming > Heroic Launcher_ kiválasztásával. A Heroic egy nyílt forráskódú indító a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan játékok telepítése közben lassúnak és döcögősnek érződhet. Adj neki időt.
