# Mängimine

Omarchy ei ole mõeldud ainult _pRoDUcTiVItY_ jaoks, see on mõeldud ka lõbutsemiseks, ja mis oleks lõbusam kui mängimine? Omarchyga on kaasas terve komplekt mänguvõimalusi — Steam ja RetroArch natiivseks ja retromängimiseks, Epic Games Launcher, Battle.net, Lutris ja Heroic mitte-Steam poodide jaoks, Moonlight arvutist striimimiseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvemängimiseks ning lisaks igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihiga](https://en.wikipedia.org/wiki/Proton_(software)) on Linuxis nüüd mängitavaid kaasaegseid mänge kümneid tuhandeid. Oh, ja kas sa teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archil!

Kõik mängude installijad asuvad Omarchy menüüs (`Super + Space`) jaotuses _Install > Gaming_. Kui tahad mõne neist kunagi tagasi võtta, kasuta valikut _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic on saadaval ainult x86 masinatel.

## Steam

Installi [Steam](https://store.steampowered.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Steam_.

Pärast selle installimist saad Steami käivitada klahvikombinatsiooniga `Super + Space`.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna laadimise ajal mingit visuaalset tagasisidet.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installi [Epic Games Launcher](https://launcher.epicgames.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Epic Games_. See on Epicu enda natiivne Linuxi käivitaja, veel eelvaates, ja see seadistab Protoni ise esimesel korral, kui mõni Windowsi mäng seda vajab. Mängud, mis tuginevad anti-cheat'ile, nagu Fortnite, Linuxis veel ei tööta.

## RetroArch

Installi [RetroArch](https://www.retroarch.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > RetroArch_. Sellega on kaasas täielik libretro tuumade komplekt, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud ilusa CRT Royale shaderiga, et saavutada see täiuslik retrovälimus.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROM-id kausta `~/Games/roms`.
2. Käivita RetroArch klahvikombinatsiooniga `Super + Space` ja tippides `retro`.
3. Skanni `~/Games/roms` kataloog ja oledki mängimiseks valmis.

Saad ka lemmikmängule rakenduste käivitajas oma kirje anda valikuga _Install > Gaming > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROM-i ning hüpata `Super + Space` kaudu otse mängu.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installi Xbox Cloud Gaming veebirakendus, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. See on „lihtsalt“ selle teenuse veebirakendus, kuid see käivitub kiiresti ja töötab suurepäraselt 1080p juures.

Kui sul on juba Xbox Game Pass, on see kindel viis mängida Fortnite'it ja teisi mänge, mida sa ei saa Linuxis natiivselt käitada.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installi pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida mänge, mis pole Linuxis natiivselt saadaval.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installi Minecraft, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Minecraft_.

Nagu Steami puhul, pane tähele, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine aega võtta ja sa ei saa ootamise ajal mingit tagasisidet.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xboxi kontrollerid

Installi Bluetooth Xboxi kontrollerite tugi, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Controllers_. Paarista kontrollerid Bluetoothi kaudu (`Super + Ctrl + B`) ja need töötavad kõigis su mängudes. Seda pole vaja, kui ühendad kontrolleri lihtsalt USB-C kaabliga.

## Moonlight (mängude striimimine arvutist)

Installi [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Moonlight_, ja saad striimida mänge Windowsi arvutist, kus töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui nii su Omarchy masin kui ka kaugmänguarvuti on juhtmega ühendatud, ei erine kogemus kohalikust mängimisest. Keera eraldusvõime natiivseks, pane värskendussageduseks 120Hz ja bitikiirus maksimumi peale — see on parim viis mängida Linuxis võistluslikke tulistamismänge nagu Fortnite.

Saad Omarchy masina ka hostiks muuta, käivitades käsu `omarchy install service sunshine`, mis installib Sunshine'i ja avab Moonlighti striimimise pordid sinu LAN-i ja Tailscale'i jaoks.

## Battle.net

Installi [Battle.net](https://eu.shop.battle.net/en-us), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Battle.net_. See annab sulle mängud nagu Diablo, Starcraft ja World of Warcraft eraldiseisva installina, mis töötab GE-Protoni all — Steami, Lutrist ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Installi [Lutris](https://lutris.net/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Lutris_. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel pole ülal oma installijat.

Installimine on veidi kohmakas ja vahel tundub, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Installi [Heroic Launcher](https://heroicgameslauncher.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOG-i ja Amazon Prime Gamingu mängude jaoks ning see saab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib see mängude installimisel tunduda aeglane ja kohmakas. Anna sellele aega.
