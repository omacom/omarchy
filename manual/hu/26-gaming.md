# Játék

Az Omarchy nem csak _pRoDUcTiVItY_-re való, hanem szórakozásra is, és mi szórakoztatóbb a játéknál? Az Omarchy játéklehetőségek egész csomagjával érkezik — a Steam és a RetroArch natív és retró játékhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem Steam áruházakhoz, a Moonlight PC-s streaminghez, az Xbox Cloud Gaming + NVIDIA GeForce NOW felhőhöz, plusz az örökzöld Minecraft.

A Valve hihetetlen munkájának köszönhetően a [proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)) ma már több tízezer modern játék játszható Linuxon. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menü _Telepítés > Játék_ pontja alatt található (`Super + Space`). Ha valaha vissza akarsz vonni egyet, használd az _Eltávolítás > Játék_ pontot. Az Epic Games, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86-os gépeken érhető el.

Amíg egy játék van fókuszban, az egérkurzor félreáll az útból: pár másodperc mozdulatlanság után eltűnik, és visszatér, amikor megmozdítod az egeret. Hasznos, amikor kontrollerrel játszol.

## Steam

Telepítsd a [Steamet](https://store.steampowered.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Steam_ pontjának kiválasztásával.

A telepítés után a Steamet a `Super + Space` billentyűkombinációval tudod majd elindítani.

Ne feledd, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem fog adni arról, hogy töltődik.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launchert](https://launcher.epicgames.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Epic Games_ pontjának kiválasztásával.

### Fortnite

A Fortnite az Epic Linux-bétájában fut Omarchyn, Intel és AMD PC-ken, beállított Secure Boot mellett:

1. Állítsd be a [Secure Bootot](48-security.md#secure-boot).
2. Telepítsd az Epic Games Launchert, jelentkezz be, és telepítsd a Fortnite-ot.
3. Indítsd el a Fortnite-ot, és kövesd az Easy Anti-Cheat esetleges utasításait.

A versenyek még nem érhetők el a Linux-bétában. Lásd az [Epic Linux-bétára vonatkozó GYIK-ját](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Telepítsd a [RetroArchot](https://www.retroarch.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > RetroArch_ pontjának kiválasztásával. A libretro magok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre van konfigurálva a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenéshez. A menüje képpontművészeti naplemente egy neonrács felett, az aktuális témád színeiben rajzolva, minden játék mellett borítóképpel, miután beolvastad a ROM-jaidat. Válts témát, és a menü követi azt, amikor legközelebb elindítod a RetroArchot.

A kezdéshez:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkombinációval, és írd be: `retro`.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az alkalmazásindítóban a _Telepítés > Játék > RetroArch Game Launcher_ ponttal, amellyel kiválaszthatsz egy magot és egy ROM-ot, és egyenesen a játékba ugorhatsz a `Super + Space` billentyűkombinációval.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menü (`Super + Space`) _Telepítés > Játék > Xbox Cloud Gaming_ pontjának kiválasztásával. Ez "csak" egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és nagyszerűen fut 1080p felbontásban.

Ahol a szolgáltatás elérhető, a Fortnite ingyen streamelhető Microsoft-fiókkal, a felhős játékot tartalmazó Game Pass csomagok pedig megnyitják a katalógus többi részét.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd a felhős játékszolgáltatást, az [NVIDIA GeForce NOW-t](https://www.nvidia.com/en-us/geforce-now/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > NVIDIA GeForce NOW_ pontjának kiválasztásával. Egy másik nagyszerű módja olyan címek játszásának, amelyek nem érhetők el natívan Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menü (`Super + Space`) _Telepítés > Játék > Minecraft_ pontjának kiválasztásával.

A Steamhez hasonlóan ne feledd, hogy bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem fogsz kapni.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrollerek

Az Xbox kontrollerek egyszerűen működnek. Csatlakoztass egyet USB-kábellel, vagy párosítsd Bluetoothon keresztül (`Super + Ctrl + B`).

Ha egy vezeték nélküli kontroller párosítás után tovább villog, futtasd az Omarchy menü (`Super + Space`) _Telepítés > Játék > Xbox kontrollerek_ pontját, ha ott van, majd felejtesd el a kontrollert, és párosítsd újra. Lehet, hogy más Bluetooth-eszközöket is újra kell párosítani.

Ha másik kernelt telepítettél, vagy visszatartottad az Omarchy kernelét a frissítésektől, a _Telepítés > Játék > Xbox kontrollerek_ Bluetooth-támogatást ad a Secure Boot kikapcsolt állapotában való használathoz. Az aláírt illesztőprogramra való átváltáshoz térj vissza csak az Omarchy kerneléhez, hagyd frissülni, majd futtasd ezt: `omarchy install gaming xbox-controllers`.

## Játékeszközök

Telepítsd a MangoHudot, a Gamescope-ot és a GameMode-ot egy menetben az Omarchy menü (`Super + Space`) _Telepítés > Játék > Játékeszközök_ pontjának kiválasztásával. Használd őket egy játék indítási beállításaiból a Steamben vagy egy másik indítóban: a `MANGOHUD=1 %command%` FPS-t és képkockaidőket mutató átfedést jelenít meg, a `gamemoderun %command%` CPU-prioritást ad a játéknak, a `gamescope -f -- %command%` pedig a saját mikrokompozitorában futtatja azt. Telepítés után jelentkezz ki és vissza, hogy a GameMode alkalmazhassa a prioritásnöveléseit.

## Moonlight (Játékstreaming PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Moonlight_ pontjának kiválasztásával, és streamelhetsz játékokat egy [Sunshine-t](https://app.lizardbyte.dev/Sunshine/) futtató Windows PC-ről.

Ha mindkét gép vezetékes kapcsolaton van, a stream helyinek érződik. Állítsd be a natív felbontást, a 120Hz-et és a maximális bitrátát, és olyan, csak Windowsra elérhető játékokkal játszhatsz az Omarchy asztalodról, mint a Valorant vagy a Call of Duty.

Az Omarchy gépedet hoszttá is alakíthatod az `omarchy install service sunshine` futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamingportjait a LAN-od és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.netet](https://eu.shop.battle.net/en-us) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Battle.net_ pontjának kiválasztásával. Ezzel olyan címeket kapsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutrist](https://lutris.net/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Lutris_ pontjának kiválasztásával. A Lutris a módja annak, hogy Windows-játékokkal játssz olyan áruházakból, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük fentebb.

A telepítés kicsit döcögős, és néha úgy tűnik, mintha semmi sem történne — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launchert](https://heroicgameslauncher.com/) az Omarchy menü (`Super + Space`) _Telepítés > Játék > Heroic Launcher_ pontjának kiválasztásával. A Heroic egy nyílt forráskódú indító GOG-ról és Amazon Prime Gamingről származó játékokhoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan lassúnak és döcögősnek érződhet játékok telepítése közben. Adj neki időt.
