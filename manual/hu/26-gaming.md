# Játék

Az Omarchy nem csak a _tErMeLéKeNySéG_ miatt van, hanem a szórakozás miatt is, és mi lehet szórakoztatóbb a játéknál? Az Omarchy a játéklehetőségek egész csomagjával érkezik — Steam és RetroArch a natív és retró játékhoz, az Epic Games Launcher, a Battle.net, a Lutris és a Heroic a nem Steam áruházakhoz, a Moonlight PC-s streameléshez, az Xbox Cloud Gaming + NVIDIA GeForce NOW a felhőhöz, plusz az örökzöld Minecraft.

A Valve hihetetlen munkájának köszönhetően a [proton kompatibilitási rétegen](https://en.wikipedia.org/wiki/Proton_(software)) ma már több tízezer játszható modern játék van Linuxon. Ó, és tudtad, hogy a [Steam Deck](https://store.steampowered.com/steamdeck/) valójában Archot futtat!

Minden játéktelepítő a _Telepítés > Játék_ alatt található az Omarchy menüben (`Super + Space`). Ha valaha vissza akarod vonni valamelyiket, használd az _Eltávolítás > Játék_ lehetőséget. Az Epic Games, a Minecraft, az NVIDIA GeForce NOW, a Battle.net, a Lutris és a Heroic csak x86-os gépeken érhető el.

## Steam

Telepítsd a [Steam](https://store.steampowered.com/) alkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Steam_ kiválasztásával.

Miután telepítetted, a Steamet a `Super + Space` billentyűkombinációval tudod elindítani.

Ne feledd, hogy a Steam indulása 10-20 másodpercet is igénybe vehet, és semmilyen vizuális visszajelzést nem fog adni arról, hogy éppen betölt.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Telepítsd az [Epic Games Launcher](https://launcher.epicgames.com/) alkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Epic Games_ kiválasztásával. Ez az Epic saját natív Linux indítója, még előzetesben van, és magától beállítja a Protont, amikor egy Windows-játéknak először szüksége van rá. Az anti-cheatre támaszkodó játékok, mint a Fortnite, még nem futnak Linuxon.

## RetroArch

Telepítsd a [RetroArch](https://www.retroarch.com/) alkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > RetroArch_ kiválasztásával. A libretro magok teljes készletével érkezik, így minden klasszikus rendszer le van fedve.

A RetroArch teljesen előre be van állítva a gyönyörű CRT Royale shaderrel a tökéletes retró megjelenéshez.

A kezdéshez:

1. Dobd a BIOS-fájljaidat a `~/Games/bios` mappába, a ROM-jaidat pedig a `~/Games/roms` mappába.
2. Indítsd el a RetroArchot a `Super + Space` billentyűkombinációval, és gépeld be: `retro`.
3. Olvasd be a `~/Games/roms` könyvtárat, és már játszhatsz is.

Kedvenc játékodnak saját bejegyzést is adhatsz az alkalmazásindítóban a _Telepítés > Játék > RetroArch Game Launcher_ lehetőséggel, amellyel kiválaszthatsz egy magot és egy ROM-ot, és egyenesen a játékba ugorhatsz a `Super + Space` billentyűkombinációból.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Telepítsd az Xbox Cloud Gaming webalkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Xbox Cloud Gaming_ kiválasztásával. Ez „csak” a szolgáltatás webalkalmazása, de gyorsan indul, és 1080p-ben nagyszerűen fut.

Ha már van Xbox Game Pass előfizetésed, ez egy megbízható módja annak, hogy Fortnite-tal és más olyan címekkel játssz, amelyeket natívan nem tudsz futtatni Linuxon.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Telepítsd az [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) felhőalapú játékszolgáltatást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > NVIDIA GeForce NOW_ kiválasztásával. Egy másik nagyszerű módja annak, hogy olyan címekkel játssz, amelyek natívan nem érhetők el Linuxon.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Telepítsd a Minecraftot az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Minecraft_ kiválasztásával.

A Steamhez hasonlóan vedd figyelembe, hogy bejelentkezés vagy indulás után eltarthat egy ideig, amíg megjelenik a következő képernyő, és várakozás közben semmilyen visszajelzést nem kapsz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrollerek

Telepítsd a Bluetooth Xbox kontrollerek támogatását az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Xbox Controllers_ kiválasztásával. Párosítsd a kontrollereket Bluetoothon keresztül (`Super + Ctrl + B`), és minden játékodban működni fognak. Erre nincs szükséged, ha csak USB-C kábellel kötöd be a kontrollert.

## Moonlight (Játékstreamelés PC-ről)

Telepítsd a [Moonlight klienst](https://github.com/moonlight-stream/moonlight-qt) az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Moonlight_ kiválasztásával, és streamelhetsz játékokat egy [Sunshine](https://app.lizardbyte.dev/Sunshine/) alkalmazást futtató Windows PC-ről.

Ha mind az Omarchy géped, mind a távoli játék-PC vezetékkel csatlakozik, az élmény megkülönböztethetetlen a helyi játéktól. Tekerd fel a felbontást natívra, állítsd a frissítést 120Hz-re, és maxold ki a bitrátát — ez a legjobb módja annak, hogy kompetitív lövöldözős játékokkal, mint a Fortnite, játssz Linuxon.

Egy Omarchy gépből hosztot is csinálhatsz az `omarchy install service sunshine` futtatásával, amely telepíti a Sunshine-t, és megnyitja a Moonlight streamelési portjait a LAN-od és a Tailscale számára.

## Battle.net

Telepítsd a [Battle.net](https://eu.shop.battle.net/en-us) alkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Battle.net_ kiválasztásával. Ez olyan címeket ad neked, mint a Diablo, a Starcraft és a World of Warcraft, önálló telepítésként, GE-Proton alatt futtatva — nincs szükség Steamre, Lutrisra vagy Heroicra.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-játékok)

Telepítsd a [Lutris](https://lutris.net/) alkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Lutris_ kiválasztásával. A Lutris a módja annak, hogy Windows-játékokkal játssz olyan áruházakból, mint az EA és a Ubisoft Connect, amelyeknek nincs saját telepítőjük fent.

A telepítés egy kicsit döcögős, és néha úgy néz ki, mintha semmi sem történne — csak légy türelmes, a háttérben dolgozik.

## Heroic Launcher

Telepítsd a [Heroic Launcher](https://heroicgameslauncher.com/) alkalmazást az Omarchy menüben (`Super + Space`) a _Telepítés > Játék > Heroic Launcher_ kiválasztásával. A Heroic egy nyílt forráskódú indító a GOG és az Amazon Prime Gaming játékaihoz, és az Epic Games könyvtáradat is tudja futtatni.

A Lutrishoz hasonlóan játékok telepítése közben lassúnak és döcögősnek érződhet. Adj neki időt.
