# Játék

Az Omarchy nem csak _tErMeLéKeNySéGrE_ való, hanem szórakozásra is, és mi szórakoztatóbb a játéknál? A Valve hihetetlen munkájának köszönhetően a [Proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)), amely lehetővé teszi, hogy a Windows-játékok Linuxon fussanak, ma már több tízezer modern játék játszható itt. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menü _Install > Gaming_ pontja alatt található (`Super + Space`), az _Remove > Gaming_ pedig visszavonja bármelyiket. Telepítés után mindegyiket úgy indítod el, hogy ott beírod a nevét, mint bármely más appot.

| Telepítő | Mire való | Gépek |
| --- | --- | --- |
| [Steam](#steam) | A Steam-könyvtárad, a Windows-játékok Protonon keresztül futnak | Mind |
| [Epic Games](#epic-games) | Az Epic Games Launcher, a Fortnite-tal együtt | Csak x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Csak x86 |
| [Lutris](#lutris-windows-games) | Windows-játékok olyan áruházakból, mint az EA és a Ubisoft Connect | Csak x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming és az Epic-könyvtárad | Csak x86 |
| [RetroArch](#retroarch) | A klasszikus rendszerek emulációja | Mind |
| [Minecraft](#minecraft) | Minecraft | Csak x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Felhős streaming a Microsofttól | Mind |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Felhős streaming az NVIDIA-tól | Csak x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming a saját játék-PC-dről | Mind |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope és GameMode | Mind |
| [Xbox Controllers](#xbox-controllers) | Javítás olyan vezeték nélküli kontrollerekhez, amelyek nem akarnak párosodni | Mind |

Amíg egy játék van fókuszban, az egérkurzor félreáll: eltűnik, miután pár másodpercig mozdulatlanul áll, és visszajön, amikor megmozdítod az egeret. Hasznos, amikor kontrollerrel játszol.

## Steam

Telepítsd a [Steam](https://store.steampowered.com/) alkalmazást az _Install > Gaming > Steam_ menüponttal.

Ne feledd, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem ad arról, hogy éppen tölt.

![A Steam áruház Omarchyn futva](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launcher](https://launcher.epicgames.com/) alkalmazást az _Install > Gaming > Epic Games_ menüponttal.

### Fortnite

A Fortnite az Epic Linux-bétájában fut Omarchyn, Intel és AMD PC-ken, beállított Secure Boot mellett:

1. Állítsd be a [Secure Boot](49-security.md#secure-boot) funkciót.
2. Telepítsd az Epic Games Launchert, jelentkezz be, és telepítsd a Fortnite-ot.
3. Indítsd el a Fortnite-ot, és kövesd az Easy Anti-Cheat utasításait.

A versenyek még nem érhetők el a Linux-bétában. Lásd az [Epic Linux-béta GYIK-jét](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Telepítsd a [Battle.net](https://eu.shop.battle.net/en-us) alkalmazást az _Install > Gaming > Battle.net_ menüponttal. Így olyan címekhez jutsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton (a Proton közösségi buildje) alatt futva, így nincs szükség Steamre, Lutrisra vagy Heroicra.

![StarCraft Battle.neten keresztül futva](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutris](https://lutris.net/) alkalmazást az _Install > Gaming > Lutris_ menüponttal. A Lutris segítségével játszhatsz olyan áruházak Windows-játékaival, mint az EA és a Ubisoft Connect, amelyeknek itt nincs saját telepítőjük.

A telepítés kicsit döcögős, és időnként úgy tűnik, mintha semmi sem történne. Légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launcher](https://heroicgameslauncher.com/) alkalmazást az _Install > Gaming > Heroic Launcher_ menüponttal. A Heroic egy nyílt forráskódú indítóprogram a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games-könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan játékok telepítése közben lassúnak és döcögősnek érződhet. Adj neki időt.

## RetroArch

Telepítsd a [RetroArch](https://www.retroarch.com/) alkalmazást az _Install > Gaming > RetroArch_ menüponttal. A libretro core-ok (maguk az emulátorok) teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre be van állítva a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenéshez. A menüje pixel-art naplemente egy neonrács felett, az aktuális témád színeiben rajzolva, minden játék mellett borítóképpel, miután beolvastad a ROM-jaidat. Válts témát, és a menü követi azt, amikor legközelebb elindítod a RetroArchot.

Az induláshoz:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` megnyomásával és a `retro` beírásával.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az Omarchy menüben az _Install > Gaming > RetroArch Game Launcher_ segítségével, amellyel kiválaszthatsz egy core-t és egy ROM-ot, és egyenesen a játékba ugorhatsz a `Super + Space` menüből.

![Arcade játék RetroArchban CRT-szűrővel futva](images/gaming-retroarch.webp)

## Minecraft

Telepítsd a Minecraftot az _Install > Gaming > Minecraft_ menüponttal.

A Steamhez hasonlóan bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem kapsz.

![A Minecraft indítóprogramja](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az _Install > Gaming > Xbox Cloud Gaming_ menüponttal. Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és 1080p-ben nagyszerűen fut.

Ahol a szolgáltatás elérhető, a Fortnite ingyen streamelhető Microsoft-fiókkal, a felhős játékot tartalmazó Game Pass-csomagok pedig megnyitják a katalógus többi részét.

![Az Xbox Cloud Gaming könyvtára](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Telepítsd a felhős játékszolgáltatást, az [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) szolgáltatást az _Install > Gaming > NVIDIA GeForce NOW_ menüponttal. Újabb nagyszerű módja annak, hogy olyan címekkel játssz, amelyek natívan nem érhetők el Linuxon.

![Az NVIDIA GeForce NOW játékkönyvtára](images/gaming-geforce-now.webp)

## Moonlight (Játékstreaming PC-ről)

Telepítsd a [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) klienst az _Install > Gaming > Moonlight_ menüponttal, és streamelhetsz játékokat egy [Sunshine](https://app.lizardbyte.dev/Sunshine/) szolgáltatást futtató Windows PC-ről.

Ha mindkét gép vezetékes, a stream olyan érzés, mintha helyben futna. Állítsd be a natív felbontást, 120Hz-et és a maximális bitrátát, és olyan, csak Windowson elérhető játékokkal játszhatsz az Omarchy asztalodról, mint a Valorant vagy a Call of Duty.

Omarchy gépet gazdagéppé is tehetsz az `omarchy install service sunshine` futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamingportjait a LAN-od és a Tailscale számára.

## Gaming Tools

Telepítsd a MangoHud, Gamescope és GameMode eszközöket egyetlen menetben az _Install > Gaming > Gaming Tools_ menüponttal. Egy játék indítási beállításaiból használod őket a Steamben vagy egy másik indítóprogramban:

| Indítási beállítás | Mire való |
| --- | --- |
| `MANGOHUD=1 %command%` | Fedvényt jelenít meg FPS-sel és képkockaidőkkel |
| `gamemoderun %command%` | CPU-prioritást ad a játéknak |
| `gamescope -f -- %command%` | A játékot teljes képernyőn, a saját kis compositorában futtatja, az asztaltól elkülönítve |

Telepítés után jelentkezz ki, majd vissza, hogy a GameMode alkalmazhassa a prioritásnöveléseit.

## Két GPU-s laptopok

Néhány játék-laptopnak, például az ASUS ROG Zephyrus G14-nek egyszerre van energiatakarékos integrált GPU-ja és játékokhoz való dedikált GPU-ja is. Ezeken az Omarchy menüben van egy kapcsoló a _Trigger > Hardware_ (`Super + Ctrl + H`) alatt:

- A _Switch to iGPU_ csak az integrált GPU-t használja, és kikapcsolva tartja a dedikáltat. Ez való az akkumulátoros üzemidőhöz.
- A _Switch to dGPU_ visszatér hibrid módba, ahol a dedikált GPU elérhető a játékokhoz.

Csak az jelenik meg, amelyikben éppen nem vagy. Ha kiválasztod, megerősítést kér, majd újraindít, mivel a változás csak friss induláskor lép életbe. Első alkalommal telepíti a `supergfxctl` eszközt is, amely a váltást végzi.

Terminálból az `omarchy device gpu hybrid` ugyanezt teszi. Egy GPU-s gépen a bejegyzés egyáltalán nincs ott a menüben.

## Xbox Controllers

Az Xbox kontrollerek egyszerűen működnek. Csatlakoztass egyet USB-kábellel, vagy párosítsd Bluetoothon keresztül (`Super + Ctrl + B`).

Ha egy vezeték nélküli kontroller párosítás után tovább villog, futtasd az _Install > Gaming > Xbox Controllers_ menüpontot, ha ott van, majd felejtesd el a kontrollert, és párosítsd újra. Lehet, hogy más Bluetooth-eszközöket is újra kell párosítani.

Ha másik kernelt telepítettél, vagy visszatartottad az Omarchy kernelét a frissítésektől, az _Install > Gaming > Xbox Controllers_ olyan Bluetooth-támogatást ad hozzá, amely csak kikapcsolt [Secure Boot](49-security.md#secure-boot) mellett működik. Az aláírt driverre váltáshoz térj vissza csak az Omarchy kerneléhez, hagyd frissülni, majd futtasd az `omarchy install gaming xbox-controllers` parancsot.
