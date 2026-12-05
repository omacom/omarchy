# Mängimine

Omarchy pole mõeldud ainult _pRoDuKtIiVsUsEks_, see on ka lõbutsemiseks ja mis on lõbusam kui mängimine? Omarchyga tuleb kaasa terve hulk mänguvõimalusi — Steam ja RetroArch kohalikuks ja retromängimiseks, Epic Games Launcher, Battle.net, Lutris ja Heroic mitte-Steami poodide jaoks, Moonlight PC voogedastuseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilve jaoks ning lisaks igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihi](https://en.wikipedia.org/wiki/Proton_(software)) kallal on Linuxis nüüd kümneid tuhandeid mängitavaid kaasaegseid mänge. Ja kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archi peal!

Kõik mängude installerid asuvad Omarchy menüüs (`Super + Space`) jaotuses _Install > Gaming_. Kui tahad mõne neist kunagi tagasi võtta, kasuta _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic on saadaval ainult x86 masinatel.

Kui mäng on fookuses, läheb hiirekursor eest ära: see peidab end pärast paarisekundilist paigal seismist ja tuleb tagasi, kui hiirt liigutad. Mugav, kui mängid kontrolleriga.

## Steam

Installi [Steam](https://store.steampowered.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Steam_.

Pärast installimist saad Steami käivitada klahviga `Super + Space`.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset märku, et laadimine käib.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installi [Epic Games Launcher](https://launcher.epicgames.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Epic Games_.

### Fortnite

Fortnite töötab Omarchys Epicu Linuxi beetaversioonis Intel ja AMD arvutites, kus Secure Boot on seadistatud:

1. Seadista [Secure Boot](48-security.md#secure-boot).
2. Installi Epic Games Launcher, logi sisse ja installi Fortnite.
3. Käivita Fortnite ja järgi Easy Anti-Cheati juhiseid, kui neid kuvatakse.

Turniirid pole Linuxi beetaversioonis veel saadaval. Vaata [Epicu Linuxi beeta KKK-d](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installi [RetroArch](https://www.retroarch.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > RetroArch_. Sellega tuleb kaasa täielik libretro tuumade komplekt, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga, et saavutada täiuslik retro välimus. Selle menüü on pikselkunstis päikeseloojang neoonvõre kohal, joonistatud sinu praeguse teema värvides, koos iga mängu karbipildiga, kui oled oma ROM-id skanninud. Vaheta teemat ja menüü järgib seda järgmisel RetroArchi käivitamisel.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROM-id kausta `~/Games/roms`.
2. Käivita RetroArch klahviga `Super + Space` ja tippides `retro`.
3. Skanni kataloogi `~/Games/roms` ja oledki mängimiseks valmis.

Saad lemmikmängule anda ka oma kirje rakenduste käivitajas valikuga _Install > Gaming > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROM-i ning hüpata `Super + Space` abil otse mängu.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installi Xbox Cloud Gamingu veebirakendus, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. See on „lihtsalt“ veebirakendus selle teenuse jaoks, kuid käivitub kiiresti ja töötab suurepäraselt 1080p resolutsioonis.

Seal, kus teenus on saadaval, voogedastatakse Fortnite'i Microsofti kontoga tasuta ja pilvemängu sisaldavad Game Passi paketid avavad ülejäänud kataloogi.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installi pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida mänge, mis pole Linuxis kohalikult saadaval.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installi Minecraft, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Minecraft_.

Nagu Steami puhul, pane tähele, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine aega võtta ja ootamise ajal ei anna miski sulle sellest märku.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xboxi kontrollerid

Xboxi kontrollerid lihtsalt töötavad. Ühenda üks USB-kaabliga või seo see Bluetoothi kaudu (`Super + Ctrl + B`).

Kui juhtmevaba kontroller vilgub pärast sidumist edasi, käivita Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Controllers_, kui see seal on, seejärel unusta kontroller ja seo see uuesti. Ka teised Bluetoothi seadmed võivad vajada uuesti sidumist.

Kui oled installinud mõne muu kerneli või hoidnud Omarchy kerneli uuendustest tagasi, lisab _Install > Gaming > Xbox Controllers_ Bluetoothi toe kasutamiseks väljalülitatud Secure Bootiga. Allkirjastatud draiverile lülitumiseks mine tagasi ainult Omarchy kernelile, lase sellel uuenduda ja käivita seejärel `omarchy install gaming xbox-controllers`.

## Mängutööriistad

Installi MangoHud, Gamescope ja GameMode ühe korraga, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Gaming Tools_. Kasuta neid mängu käivitusvalikutest Steamis või mõnes muus käivitajas: `MANGOHUD=1 %command%` näitab FPS-i ja kaadriaegadega ülekatet, `gamemoderun %command%` annab mängule CPU prioriteedi ja `gamescope -f -- %command%` käitab seda selle enda mikrokomposiitoris. Pärast installimist logi välja ja uuesti sisse, et GameMode saaks oma prioriteeditõukeid rakendada.

## Moonlight (mängude voogedastus PC-st)

Installi [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Moonlight_, ja saad voogedastada mänge Windowsi PC-st, kus töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui mõlemad masinad on juhtmega ühendatud, tundub voog nagu kohalik. Määra kohalik resolutsioon, 120Hz ja maksimaalne bitikiirus ning saad oma Omarchy töölaualt mängida ainult Windowsi mänge nagu Valorant või Call of Duty.

Saad Omarchy masina muuta ka hostiks, käivitades `omarchy install service sunshine`, mis installib Sunshine'i ja avab Moonlighti voogedastuspordid sinu LAN-i ja Tailscale'i jaoks.

## Battle.net

Installi [Battle.net](https://eu.shop.battle.net/en-us), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Battle.net_. Nii saad mängud nagu Diablo, Starcraft ja World of Warcraft eraldiseisva installina, mis töötab GE-Protoni all — Steami, Lutrist ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Installi [Lutris](https://lutris.net/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Lutris_. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel pole eespool oma installerit.

Installimine on veidi kohmakas ja vahel tundub, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Installi [Heroic Launcher](https://heroicgameslauncher.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOG-i ja Amazon Prime Gamingu mängude jaoks ning suudab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib see mängude installimise ajal tunduda aeglane ja kohmakas. Anna sellele aega.
