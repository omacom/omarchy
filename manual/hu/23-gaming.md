# Játék

Az Omarchy nem csak _pRoDuKtIvItÁsRa_ való, szórakozásra is, és mi szórakoztatóbb a játéknál? A Valve hihetetlen munkájának köszönhetően a [Proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)), amely lehetővé teszi, hogy a Windows-játékok Linuxon fussanak, ma már több tízezer modern játék játszható itt. Ja, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő az Omarchy menü (`Super + Space`) _Telepítés > Játék_ pontja alatt található, és az _Eltávolítás > Játék_ visszavonja bármelyiket. Telepítés után mindegyiket a nevének beírásával indíthatod el ott, mint bármely más alkalmazást.

| Telepítő | Mire való | Gépek |
| --- | --- | --- |
| [Steam](#steam) | A Steam-könyvtárad, a Windows-játékok Protonon keresztül futnak | Összes |
| [Epic Games](#epic-games) | Az Epic Games Launcher, a Fortnite-tal együtt | Csak x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Csak x86 |
| [Lutris](#lutris-windows-games) | Windows-játékok olyan áruházakból, mint az EA és a Ubisoft Connect | Csak x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming és az Epic-könyvtárad | Csak x86 |
| [RetroArch](#retroarch) | A klasszikus rendszerek emulációja | Összes |
| [Minecraft](#minecraft) | Minecraft | Csak x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Felhős streamelés a Microsofttól | Összes |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Felhős streamelés az NVIDIA-tól | Csak x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamelés a saját játék-PC-dről | Összes |
| [Xbox Controllers](#xbox-controllers) | Javítás olyan vezeték nélküli kontrollerekhez, amelyek nem akarnak párosodni | Összes |

Amíg egy játék van fókuszban, az egérkurzor félreáll az útból: pár másodperc mozdulatlanság után eltűnik, és visszatér, amikor megmozdítod az egeret. Praktikus, amikor kontrollerrel játszol.

## Steam

Telepítsd a [Steamet](https://store.steampowered.com/) a _Telepítés > Játék > Steam_ menüponttal.

Ne feledd, hogy a Steam indulása 10-20 másodpercig is eltarthat, és semmilyen vizuális visszajelzést nem fog adni arról, hogy töltődik.

![A Steam áruház Omarchy-n futva](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launchert](https://launcher.epicgames.com/) a _Telepítés > Játék > Epic Games_ menüponttal.

### Fortnite

A Fortnite az Epic Linux-bétájában fut Omarchy-n, Intel és AMD PC-ken, beállított Secure Boot mellett:

1. Állítsd be a [Secure Bootot](49-security.md#secure-boot).
2. Telepítsd az Epic Games Launchert, jelentkezz be, és telepítsd a Fortnite-ot.
3. Indítsd el a Fortnite-ot, és kövesd az Easy Anti-Cheat esetleges utasításait.

A versenyek még nem érhetők el a Linux-bétában. Lásd az [Epic Linux-bétával kapcsolatos GYIK-jét](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Telepítsd a [Battle.netet](https://eu.shop.battle.net/en-us) a _Telepítés > Játék > Battle.net_ menüponttal. Így olyan címekhez jutsz, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton (a Proton közösségi buildje) alatt futva, így nincs szükség Steamre, Lutrisra vagy Heroicra.

![StarCraft a Battle.neten keresztül futva](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutrist](https://lutris.net/) a _Telepítés > Játék > Lutris_ menüponttal. A Lutris segítségével játszhatsz olyan áruházak Windows-játékaival, mint az EA és a Ubisoft Connect, amelyeknek itt nincs saját telepítőjük.

A telepítés kicsit döcögős, és időnként úgy tűnik, mintha semmi sem történne. Légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launchert](https://heroicgameslauncher.com/) a _Telepítés > Játék > Heroic Launcher_ menüponttal. A Heroic egy nyílt forráskódú indító GOG-ról és Amazon Prime Gamingről származó játékokhoz, és az Epic Games-könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan, játékok telepítése közben lassúnak és döcögősnek érződhet. Adj neki időt.

## RetroArch

Telepítsd a [RetroArchot](https://www.retroarch.com/) a _Telepítés > Játék > RetroArch_ menüponttal. A libretro magok teljes készletével érkezik (magukkal az emulátorokkal), így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előkonfigurált a gyönyörű CRT Royale shaderrel a tökéletes retro megjelenéshez. A menüje egy pixel-art naplemente egy neonrács felett, az aktuális témád színeiben rajzolva, minden játék mellett borítóképpel, miután beolvastad a ROM-jaidat. Válts témát, és a menü követi azt, amikor legközelebb elindítod a RetroArchot.

Az induláshoz:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` megnyomásával és a `retro` beírásával.
3. Olvasd be a `~/Games/roms` könyvtárat, és máris játszhatsz.

Kedvenc játékodnak saját bejegyzést is adhatsz az Omarchy menüben a _Telepítés > Játék > RetroArch Game Launcher_ menüponttal, amellyel kiválaszthatsz egy magot és egy ROM-ot, és egyenesen a játékba ugorhatsz a `Super + Space` segítségével.

![Egy árkádjáték RetroArchban, CRT-szűrővel futva](images/gaming-retroarch.webp)

## Minecraft

Telepítsd a Minecraftot a _Telepítés > Játék > Minecraft_ menüponttal.

A Steamhez hasonlóan, bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem fogsz kapni.

![A Minecraft indítója](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást a _Telepítés > Játék > Xbox Cloud Gaming_ menüponttal. Ez „csak” egy webalkalmazás a szolgáltatáshoz, de gyorsan indul, és nagyszerűen fut 1080p-ben.

Ahol a szolgáltatás elérhető, a Fortnite ingyen streamelhető Microsoft-fiókkal, a felhős játékot tartalmazó Game Pass-csomagok pedig megnyitják a katalógus többi részét.

![Az Xbox Cloud Gaming könyvtára](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Telepítsd a felhőjáték-szolgáltatást, az [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) szolgáltatást a _Telepítés > Játék > NVIDIA GeForce NOW_ menüponttal. Egy újabb nagyszerű módja olyan címek játszásának, amelyek nem érhetők el natívan Linuxon.

![Az NVIDIA GeForce NOW játékkönyvtára](images/gaming-geforce-now.webp)

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) a _Telepítés > Játék > Moonlight_ menüponttal, és streamelhetsz játékokat egy [Sunshine](https://app.lizardbyte.dev/Sunshine/)-t futtató Windows PC-ről.

Ha mindkét gép vezetékes, a stream helyinek érződik. Állíts be natív felbontást, 120Hz-et és maximális bitrátát, és játszhatsz kizárólag Windowson elérhető játékokkal, mint a Valorant vagy a Call of Duty, az Omarchy asztalodról.

Egy Omarchy gépet gazdagéppé is alakíthatsz a `omarchy install service sunshine` futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN-od és a Tailscale számára.

## Két GPU-val rendelkező laptopok

Egyes gamer laptopoknak, mint az ASUS ROG Zephyrus G14, energiatakarékos integrált GPU-juk és játékokhoz való dedikált GPU-juk is van. Ezeken az Omarchy menüben van egy kapcsoló az _Indítás > Hardver_ (`Super + Ctrl + H`) alatt:

- A _Váltás iGPU-ra_ csak az integrált GPU-t használja, és kikapcsolva tartja a dedikáltat. Ez való az akkumulátoros üzemidőhöz.
- A _Váltás dGPU-ra_ visszatér hibrid módba, ahol a dedikált GPU elérhető a játékokhoz.

Csak az jelenik meg, amelyikben éppen nem vagy. Ennek kiválasztása megerősítést kér, majd újraindít, mivel a változás csak friss induláskor lép életbe. Első alkalommal a váltást végző `supergfxctl` eszközt is telepíti.

Terminálból az `omarchy device gpu hybrid` ugyanezt teszi. Egy GPU-val rendelkező gépen ez a bejegyzés egyáltalán nincs a menüben.

## Xbox Controllers

Az Xbox kontrollerek egyszerűen működnek. Csatlakoztass egyet USB-kábellel, vagy párosítsd Bluetoothon keresztül (`Super + Ctrl + B`).

Ha egy vezeték nélküli kontroller párosítás után tovább villog, futtasd a _Telepítés > Játék > Xbox Controllers_ menüpontot, ha ott van, majd felejtesd el a kontrollert, és párosítsd újra. Lehet, hogy más Bluetooth-eszközöket is újra kell párosítani.

Ha másik kernelt telepítettél, vagy visszatartottad az Omarchy kernelét a frissítésektől, a _Telepítés > Játék > Xbox Controllers_ olyan Bluetooth-támogatást ad hozzá, amely csak kikapcsolt [Secure Boot](49-security.md#secure-boot) mellett működik. Az aláírt illesztőprogramra váltáshoz térj vissza csak az Omarchy kerneléhez, hagyd frissülni, majd futtasd a `omarchy install gaming xbox-controllers` parancsot.
