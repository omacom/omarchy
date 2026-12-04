# Mängimine

Omarchy pole ainult _pRoDUkTiIvSuSe_ jaoks, see on ka lõbutsemiseks, ja mis oleks lõbusam kui mängimine? Omarchyga on kaasas terve komplekt mänguvõimalusi — Steam ja RetroArch natiivseks ja retromänguks, Epic Games Launcher, Battle.net, Lutris ja Heroic mitte-Steami poodide jaoks, Moonlight arvutist voogedastuseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvemänguks ning igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihi](https://en.wikipedia.org/wiki/Proton_(software)) kallal on Linuxis nüüd kümneid tuhandeid mängitavaid kaasaegseid mänge. Ja kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archil!

Kõik mängude paigaldajad asuvad Omarchy menüüs (`Super + Space`) jaotises _Paigalda > Mängimine_. Kui tahad mõne neist kunagi tagasi võtta, kasuta _Eemalda > Mängimine_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic on saadaval ainult x86 masinatel.

Kui mäng on fookuses, läheb hiirekursor eest ära: see peidab end pärast paarisekundilist paigal seismist ja tuleb tagasi, kui hiirt liigutad. Mugav, kui mängid kontrolleriga.

## Steam

Paigalda [Steam](https://store.steampowered.com/), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Steam_.

Pärast paigaldamist saad Steami käivitada klahvikombinatsiooniga `Super + Space`.

Pea meeles, et Steami käivitumine võib võtta 10–20 sekundit ja see ei anna mingit visuaalset märku, et see laeb.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Paigalda [Epic Games Launcher](https://launcher.epicgames.com/), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Epic Games_. See on Epicu enda natiivne Linuxi käivitaja, mis on veel eelvaates, ja see seab Protoni ise üles esimesel korral, kui mõni Windowsi mäng seda vajab. Petusevastast kaitset kasutavad mängud, nagu Fortnite, Linuxis veel ei tööta.

## RetroArch

Paigalda [RetroArch](https://www.retroarch.com/), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > RetroArch_. See sisaldab kõiki libretro tuumi, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga selle täiusliku retrovälimuse jaoks. Selle menüü on pikselkunstis päikeseloojang neoonvõrgu kohal, joonistatud sinu praeguse teema värvides, iga mängu kõrval karbipildiga, kui oled oma ROMid skanninud. Vaheta teemat ja menüü järgib seda järgmisel RetroArchi käivitamisel.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROMid kausta `~/Games/roms`.
2. Käivita RetroArch klahvikombinatsiooniga `Super + Space` ja kirjuta `retro`.
3. Skanni `~/Games/roms` kataloog ja oledki mängimiseks valmis.

Lemmikmängule saad anda ka oma kirje rakenduste käivitajas valikuga _Paigalda > Mängimine > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROMi ning hüpata otse mängu klahvikombinatsioonist `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Paigalda Xbox Cloud Gamingu veebirakendus, valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Xbox Cloud Gaming_. See on teenuse jaoks „lihtsalt“ veebirakendus, kuid see käivitub kiiresti ja töötab 1080p juures suurepäraselt.

Kui sul on juba Xbox Game Pass, on see kindel viis mängida Fortnite'it ja muid mänge, mida sa Linuxis natiivselt käitada ei saa.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Paigalda pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida mänge, mis pole Linuxis natiivselt saadaval.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Paigalda Minecraft, valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Minecraft_.

Nagu Steamigi puhul, pea meeles, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine aega võtta ja sa ei saa ootamise ajal mingit tagasisidet.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xboxi kontrollerid

Paigalda Bluetooth Xboxi kontrollerite tugi, valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Xbox Controllers_. Ühenda kontrollerid Bluetoothi kaudu (`Super + Ctrl + B`) ja need töötavad kõigis su mängudes. Seda pole vaja, kui ühendad kontrolleri lihtsalt USB-C kaabliga.

## Moonlight (mängude voogedastus arvutist)

Paigalda [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Moonlight_, ja saad voogedastada mänge Windowsi arvutist, kus töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui nii sinu Omarchy masin kui ka kaugem mänguarvuti on juhtmega ühendatud, ei erine kogemus kohalikust mängimisest. Keera eraldusvõime natiivse peale, sea värskendussageduseks 120Hz ja bitikiirus maksimumi — see on parim viis mängida Linuxis võistluslikke tulistamismänge nagu Fortnite.

Omarchy masina saad muuta ka hostiks, käivitades `omarchy install service sunshine`, mis paigaldab Sunshine'i ja avab Moonlighti voogedastuspordid sinu LANi ja Tailscale'i jaoks.

## Battle.net

Paigalda [Battle.net](https://eu.shop.battle.net/en-us), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Battle.net_. See annab sulle sellised mängud nagu Diablo, Starcraft ja World of Warcraft eraldiseisva paigaldusena, mis töötab GE-Protoni all — Steami, Lutrist ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Paigalda [Lutris](https://lutris.net/), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Lutris_. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel pole ülal oma paigaldajat.

Paigaldamine on natuke kohmakas ja aeg-ajalt tundub, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Paigalda [Heroic Launcher](https://heroicgameslauncher.com/), valides Omarchy menüüs (`Super + Space`) _Paigalda > Mängimine > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOGi ja Amazon Prime Gamingu mängude jaoks ning see saab käitada ka sinu Epic Gamesi teeki.

Nagu Lutriski, võib see mängude paigaldamisel tunduda aeglane ja kohmakas. Anna sellele aega.
