# Mängimine

Omarchy pole mõeldud ainult _tOoTLiKkUsEks_, see on mõeldud ka lõbutsemiseks, ja mis oleks lõbusam kui mängimine? Omarchyga tuleb kaasa terve hulk mänguvõimalusi — Steam ja RetroArch kohalike ja retromängude jaoks, Epic Games Launcher, Battle.net, Lutris ja Heroic muude poodide jaoks peale Steami, Moonlight arvutist voogesituseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilvemängudeks ning lisaks igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihiga](https://en.wikipedia.org/wiki/Proton_(software)) on Linuxis nüüd mängitavad kümned tuhanded kaasaegsed mängud. Oo, ja kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archi peal!

Kõik mängude installerid asuvad Omarchy menüüs jaotise _Install > Gaming_ all (`Super + Space`). Kui tahad mõne neist kunagi eemaldada, kasuta _Remove > Gaming_. Epic Gamesi, Minecrafti, NVIDIA GeForce NOW, Battle.neti, Lutrisi ja Heroicut pakutakse ainult x86 masinatele.

## Steam

Installi [Steam](https://store.steampowered.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Steam_.

Pärast installimist saad Steami käivitada klahvikombinatsiooniga `Super + Space`.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset märku, et see laeb.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installi [Epic Games Launcher](https://launcher.epicgames.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Epic Games_. See on Epicu enda kohalik Linuxi käivitaja, veel eelvaates, ja see seadistab Protoni ise esimesel korral, kui mõni Windowsi mäng seda vajab. Mängud, mis tuginevad anti-cheat'ile, näiteks Fortnite, Linuxis veel ei tööta.

## RetroArch

Installi [RetroArch](https://www.retroarch.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > RetroArch_. Sellega tuleb kaasa kõigi libretro tuumade täiskomplekt, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale shader'iga täiusliku retro välimuse jaoks.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROM-id kausta `~/Games/roms`.
2. Käivita RetroArch klahvikombinatsiooniga `Super + Space` ja kirjuta `retro`.
3. Skanni kausta `~/Games/roms` ja oledki mängimiseks valmis.

Saad lemmikmängule anda ka rakenduste käivitajas oma kirje valikuga _Install > Gaming > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROM-i ning hüpata `Super + Space` kaudu otse mängu.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installi Xbox Cloud Gamingu veebirakendus, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. See on „lihtsalt“ teenuse veebirakendus, kuid see käivitub kiiresti ja töötab suurepäraselt 1080p resolutsioonil.

Kui sul juba on Xbox Game Pass, on see kindel viis mängida Fortnite'i ja teisi mänge, mida sa Linuxis kohalikult käitada ei saa.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installi pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida mänge, mis Linuxis kohalikult saadaval ei ole.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installi Minecraft, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Minecraft_.

Sarnaselt Steamiga pane tähele, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine aega võtta ja ootamise ajal ei saa sa mingit tagasisidet.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xboxi kontrollerid

Installi Bluetoothi Xboxi kontrollerite tugi, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Controllers_. Ühenda kontrollerid Bluetoothi kaudu (`Super + Ctrl + B`) ja need töötavad kõigis su mängudes. Seda pole sul vaja, kui ühendad kontrolleri lihtsalt USB-C kaabliga.

## Moonlight (mängude voogesitus arvutist)

Installi [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Moonlight_, ja saad voogesitada mänge Windowsi arvutist, kus töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui nii su Omarchy masin kui ka kaugem mänguarvuti on juhtmega ühendatud, ei erine kogemus kohalikult mängimisest. Keera resolutsioon kohalikule tasemele, sea värskendussagedus 120Hz peale ja pane bitikiirus maksimumi — see on parim viis mängida Linuxis võistluslikke tulistamismänge nagu Fortnite.

Saad Omarchy masina muuta ka hostiks, käivitades käsu `omarchy install service sunshine`, mis installib Sunshine'i ja avab Moonlighti voogesituse pordid sinu LAN-i ja Tailscale'i jaoks.

## Battle.net

Installi [Battle.net](https://eu.shop.battle.net/en-us), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Battle.net_. See annab sulle mängud nagu Diablo, Starcraft ja World of Warcraft eraldiseisva installina, mis töötab GE-Protoni all — Steami, Lutrisi ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Installi [Lutris](https://lutris.net/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Lutris_. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel pole ülal oma installerit.

Installimine on veidi kohmakas ja aeg-ajalt tundub, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Installi [Heroic Launcher](https://heroicgameslauncher.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOG-i ja Amazon Prime Gamingu mängude jaoks ning sellega saab käitada ka sinu Epic Gamesi teeki.

Nagu Lutriski, võib see mängude installimisel tunduda aeglane ja kohmakas. Anna sellele aega.
