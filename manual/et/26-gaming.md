# Mängimine

Omarchy ei ole ainult _tOOtLiKkUsEks_, see on mõeldud ka lõbutsemiseks, ja mis oleks lõbusam kui mängimine? Omarchyga tuleb kaasa terve hulk mänguvõimalusi — Steam ja RetroArch natiivseks ja retromänguks, Epic Games Launcher, Battle.net, Lutris ja Heroic mitte-Steami poodide jaoks, Moonlight arvutist striimimiseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilve jaoks ning lisaks igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihiga](https://en.wikipedia.org/wiki/Proton_(software)) on Linuxis nüüd mängitavaid kaasaegseid mänge kümneid tuhandeid. Ah jaa, kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archi peal!

Kõik mängude paigaldajad asuvad Omarchy menüüs (`Super + Space`) jaotuses _Install > Gaming_. Kui tahad mõne neist kunagi tagasi võtta, kasuta jaotust _Remove > Gaming_. Epic Games Launcherit, Minecrafti, NVIDIA GeForce NOW'd, Battle.neti, Lutrist ja Heroicut pakutakse ainult x86 masinatele.

## Steam

Paigalda [Steam](https://store.steampowered.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Steam_.

Pärast paigaldamist saad Steami käivitada klahvikombinatsiooniga `Super + Space`.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset tagasisidet, et see laeb.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Paigalda [Epic Games Launcher](https://launcher.epicgames.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Epic Games Launcher_. See on Epicu enda natiivne Linuxi käivitaja, mis on veel eelvaates, ja see seadistab Protoni ise esimesel korral, kui mõni Windowsi mäng seda vajab. Pettusevastasele kaitsele tuginevad mängud, nagu Fortnite, Linuxis veel ei tööta.

## RetroArch

Paigalda [RetroArch](https://www.retroarch.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > RetroArch_. Sellega tuleb kaasa täielik komplekt libretro tuumi, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga, et saavutada see täiuslik retro välimus.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROM-id kausta `~/Games/roms`.
2. Käivita RetroArch klahvikombinatsiooniga `Super + Space` ja tippides `retro`.
3. Skanni kausta `~/Games/roms` ja oledki mängimiseks valmis.

Saad ka lemmikmängule anda rakenduste käivitajas oma kirje valikuga _Install > Gaming > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROM-i ning hüpata `Super + Space` kaudu otse mängu.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Paigalda Xbox Cloud Gamingu veebirakendus, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. See on „lihtsalt" veebirakendus selle teenuse jaoks, aga käivitub kiiresti ja töötab 1080p juures suurepäraselt.

Kui sul on juba Xbox Game Pass, on see kindel viis mängida Fortnite'it ja muid pealkirju, mida sa Linuxis natiivselt käitada ei saa.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Paigalda pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida pealkirju, mis Linuxis natiivselt saadaval ei ole.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Paigalda Minecraft, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Minecraft_.

Nagu Steami puhul, pane tähele, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine aega võtta ja sa ei saa ootamise ajal mingit tagasisidet.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Paigalda Bluetooth Xboxi kontrollerite tugi, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Controllers_. Seo kontrollerid Bluetoothi kaudu (`Super + Ctrl + B`) ja need töötavad kõigis su mängudes. Seda pole vaja, kui ühendad kontrolleri lihtsalt USB-C kaabliga.

## Moonlight (Mängude striimimine arvutist)

Paigalda [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Moonlight_, ja saad striimida mänge Windowsi arvutist, kus töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui nii su Omarchy masin kui ka kauge mänguarvuti on juhtmega ühendatud, ei erine kogemus kohalikust mängimisest. Keera eraldusvõime natiivse peale, sea värskendussageduseks 120Hz ja pane bitikiirus maksimumi peale — see on parim viis mängida Linuxis võistluslikke tulistamismänge nagu Fortnite.

Saad Omarchy masina muuta ka hostiks, käivitades käsu `omarchy install service sunshine`, mis paigaldab Sunshine'i ja avab Moonlighti striimimispordid sinu LAN-i ja Tailscale'i jaoks.

## Battle.net

Paigalda [Battle.net](https://eu.shop.battle.net/en-us), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Battle.net_. See annab sulle sellised pealkirjad nagu Diablo, Starcraft ja World of Warcraft eraldiseisva paigaldusena, mis töötab GE-Protoni all — Steami, Lutrist ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Paigalda [Lutris](https://lutris.net/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Lutris_. Lutris on viis mängida Windowsi mänge sellistest poodidest nagu EA ja Ubisoft Connect, millel ülal oma paigaldajat ei ole.

Paigaldamine on natuke kohmakas ja vahel tundub, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Paigalda [Heroic Launcher](https://heroicgameslauncher.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOG-i ja Amazon Prime Gamingu mängude jaoks ning suudab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib see mängude paigaldamise ajal tunduda aeglane ja kohmakas. Anna sellele aega.
