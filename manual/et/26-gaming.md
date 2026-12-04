# Mängimine

Omarchy pole mõeldud ainult _tOoTLiKkUsEks_, vaid ka lõbutsemiseks, ja mis oleks lõbusam kui mängimine? Omarchyga tuleb kaasa terve hulk mänguvõimalusi — Steam ja RetroArch natiivseks ja retromängimiseks, Epic Games Launcher, Battle.net, Lutris ja Heroic muude kui Steami poodide jaoks, Moonlight arvutist striimimiseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvemängimiseks ning lisaks igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Proton ühilduvuskihiga](https://en.wikipedia.org/wiki/Proton_(software)) on Linuxis nüüd mängitavaid kümneid tuhandeid kaasaegseid mänge. Oh, ja kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archi peal!

Kõik mängude installijad asuvad Omarchy menüüs jaotises _Install > Gaming_ (`Super + Space`). Kui soovid mõne neist kunagi eemaldada, kasuta _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic on saadaval ainult x86 masinatel.

Kuni mäng on fookuses, ei jää hiirekursor ette: see peitub paari sekundi paigalseisu järel ja tuleb tagasi, kui hiirt liigutad. Mugav, kui mängid kontrolleriga.

## Steam

Paigalda [Steam](https://store.steampowered.com/) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Steam_.

Pärast installimist saad Steami käivitada vajutades `Super + Space`.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset märku, et see laeb.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Paigalda [Epic Games Launcher](https://launcher.epicgames.com/) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Epic Games_. See on Epicu enda natiivne Linuxi käivitaja, mis on endiselt eelvaates, ja see seadistab Protoni ise esimesel korral, kui mõni Windowsi mäng seda vajab. Petmisvastasele kaitsele tuginevad mängud, nagu Fortnite, Linuxis veel ei tööta.

## RetroArch

Paigalda [RetroArch](https://www.retroarch.com/) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > RetroArch_. Sellega tuleb kaasa täielik libretro tuumade komplekt, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga, et saavutada see täiuslik retro välimus.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROM-id kausta `~/Games/roms`.
2. Käivita RetroArch vajutades `Super + Space` ja sisestades `retro`.
3. Skanni `~/Games/roms` kausta ja oledki mängimiseks valmis.

Lemmikmängule saad anda ka oma kirje rakenduste käivitajas valikuga _Install > Gaming > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROM-i ning hüpata otse mängu vajutades `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Paigalda Xbox Cloud Gaming veebirakendus valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. See on "lihtsalt" teenuse veebirakendus, kuid käivitub kiiresti ja töötab 1080p juures suurepäraselt.

Kui sul on juba Xbox Game Pass, on see kindel viis mängida Fortnite'it ja teisi tiitleid, mida Linuxis natiivselt käitada ei saa.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Paigalda pilvemänguteenuse [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida tiitleid, mis pole Linuxis natiivselt saadaval.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Paigalda Minecraft valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Minecraft_.

Nagu Steami puhul, pane tähele, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine võtta aega ja sa ei saa ootamise ajal mingit tagasisidet.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Paigalda Bluetooth Xboxi kontrollerite tugi valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Controllers_. Ühenda kontrollerid Bluetoothi kaudu (`Super + Ctrl + B`) ja need töötavad kõigis su mängudes. Sul pole seda vaja, kui ühendad kontrolleri lihtsalt USB-C kaabliga.

## Moonlight (Mängude striimimine arvutist)

Paigalda [Moonlight klient](https://github.com/moonlight-stream/moonlight-qt) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Moonlight_ ja saad striimida mänge Windowsi arvutist, millel töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui nii sinu Omarchy masin kui ka kaugmänguarvuti on juhtmega ühendatud, ei erine kogemus kohalikust mängimisest. Seadista eraldusvõime natiivseks, värskendussagedus 120Hz peale ja bitikiirus maksimumi — see on parim viis mängida Linuxis võistluslikke tulistamismänge nagu Fortnite.

Saad Omarchy masina muuta ka hostiks, käivitades `omarchy install service sunshine`, mis installib Sunshine'i ja avab Moonlighti striimimise pordid sinu LAN-i ja Tailscale'i jaoks.

## Battle.net

Paigalda [Battle.net](https://eu.shop.battle.net/en-us) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Battle.net_. See annab sulle tiitlid nagu Diablo, Starcraft ja World of Warcraft eraldiseisva installina, mis töötab GE-Protoni all — Steami, Lutrist ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Paigalda [Lutris](https://lutris.net/) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Lutris_. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel puudub ülalpool oma installija.

Installimine on veidi kohmakas ja tundub kohati, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Paigalda [Heroic Launcher](https://heroicgameslauncher.com/) valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOG ja Amazon Prime Gaming mängude jaoks ning suudab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib see mängude installimisel tunduda aeglane ja kohmakas. Anna sellele aega.
