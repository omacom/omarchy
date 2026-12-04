# Mängimine

Omarchy pole ainult _pRoDuKtIiVsUsE_ jaoks, see on ka lõbutsemiseks, ja mis on lõbusam kui mängimine? Omarchyga tuleb kaasa terve hulk mänguvõimalusi — Steam ja RetroArch natiivseks ja retromängimiseks, Epic Games Launcher, Battle.net, Lutris ja Heroic mitte-Steami poodide jaoks, Moonlight arvutist voogedastamiseks, Xbox Cloud Gaming + NVIDIA GeForce NOW pilve jaoks, pluss igihaljas Minecraft.

Tänu Valve'i uskumatule tööle [Protoni ühilduvuskihi](https://en.wikipedia.org/wiki/Proton_(software)) kallal on Linuxis nüüd kümneid tuhandeid mängitavaid kaasaegseid mänge. Oh, ja kas teadsid, et [Steam Deck](https://store.steampowered.com/steamdeck/) töötab tegelikult Archi peal!

Kõik mängude paigaldajad asuvad Omarchy menüüs (`Super + Space`) jaotise _Install > Gaming_ all. Kui tahad mõne neist kunagi tagasi võtta, kasuta _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ja Heroic on saadaval ainult x86 masinatel.

Kui mäng on fookuses, hoiab hiirekursor eemale: see peidab end pärast paari sekundit paigal seismist ja tuleb tagasi, kui hiirt liigutad. Mugav, kui mängid kontrolleriga.

## Steam

Paigalda [Steam](https://store.steampowered.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Steam_.

Pärast paigaldamist saad Steami käivitada klahvikombinatsiooniga `Super + Space`.

Pane tähele, et Steami käivitumine võib võtta 10-20 sekundit ja see ei anna mingit visuaalset märku, et see laeb.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Paigalda [Epic Games Launcher](https://launcher.epicgames.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Epic Games_.

### Fortnite

Fortnite töötab Omarchys Epicu Linuxi beetaversioonis Intel ja AMD arvutitel, millel on Secure Boot seadistatud:

1. Seadista [Secure Boot](48-security.md#secure-boot).
2. Paigalda Epic Games Launcher, logi sisse ja paigalda Fortnite.
3. Käivita Fortnite ja järgi kõiki Easy Anti-Cheat viipasid.

Turniirid pole Linuxi beetaversioonis veel saadaval. Vaata [Epicu Linuxi beeta KKK-d](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Paigalda [RetroArch](https://www.retroarch.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > RetroArch_. See tuleb koos libretro tuumade täiskomplektiga, nii et kõik klassikalised süsteemid on kaetud.

RetroArch on täielikult eelkonfigureeritud kauni CRT Royale varjutajaga selle täiusliku retrovälimuse jaoks. Selle menüü on pikselkunsti päikeseloojang neoonvõre kohal, joonistatud sinu praeguse teema värvides, koos iga mängu kaanepildiga, kui oled oma ROMid skanninud. Vaheta teemat ja menüü järgib seda järgmisel RetroArchi käivitamisel.

Alustamiseks:

1. Pane oma BIOS-failid kausta `~/Games/bios` ja ROMid kausta `~/Games/roms`.
2. Käivita RetroArch klahvikombinatsiooniga `Super + Space` ja tippides `retro`.
3. Skanni `~/Games/roms` kataloogi ja oledki mängimiseks valmis.

Saad lemmikmängule anda ka oma kirje rakenduste käivitajas valikuga _Install > Gaming > RetroArch Game Launcher_, mis laseb sul valida tuuma ja ROMi ning hüpata otse mängu klahvikombinatsioonist `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Paigalda Xbox Cloud Gamingu veebirakendus, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_. See on „lihtsalt“ teenuse veebirakendus, aga see käivitub kiiresti ja töötab suurepäraselt 1080p juures.

Kus teenus on saadaval, voogedastatakse Fortnite'i tasuta Microsofti kontoga ja pilvemänguga Game Pass paketid avavad ülejäänud kataloogi.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Paigalda pilvemänguteenus [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_. Veel üks suurepärane viis mängida tiitleid, mis pole Linuxis natiivselt saadaval.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Paigalda Minecraft, valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Minecraft_.

Nagu Steami puhul, pane tähele, et pärast sisselogimist või käivitamist võib järgmise ekraani ilmumine aega võtta ja sa ei saa ootamise ajal mingit tagasisidet.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xboxi kontrollerid

Xboxi kontrollerid lihtsalt töötavad. Ühenda üks USB-kaabliga või seo see Bluetoothi kaudu (`Super + Ctrl + B`).

Kui juhtmevaba kontroller pärast sidumist vilgub edasi, käivita Omarchy menüüst (`Super + Space`) _Install > Gaming > Xbox Controllers_, kui see seal on, seejärel unusta kontroller ja seo see uuesti. Ka teised Bluetooth-seadmed võivad vajada uuesti sidumist.

Kui oled paigaldanud teise kerneli või hoidnud Omarchy kerneli uuendustest tagasi, lisab _Install > Gaming > Xbox Controllers_ Bluetoothi toe kasutamiseks väljalülitatud Secure Bootiga. Allkirjastatud draiverile lülitumiseks mine tagasi ainult Omarchy kerneli juurde, lase sellel uuendada ja seejärel käivita `omarchy install gaming xbox-controllers`.

## Moonlight (mängude voogedastus arvutist)

Paigalda [Moonlighti klient](https://github.com/moonlight-stream/moonlight-qt), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Moonlight_, ja saad voogedastada mänge Windowsi arvutist, millel töötab [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kui mõlemad masinad on juhtmega ühendatud, tundub voog kohalikuna. Määra natiivne eraldusvõime, 120Hz ja maksimaalne bitikiirus ning saad oma Omarchy töölaualt mängida ainult Windowsi mänge nagu Valorant või Call of Duty.

Saad Omarchy masina ka hostiks muuta, käivitades `omarchy install service sunshine`, mis paigaldab Sunshine'i ja avab Moonlighti voogedastuspordid sinu LANi ja Tailscale'i jaoks.

## Battle.net

Paigalda [Battle.net](https://eu.shop.battle.net/en-us), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Battle.net_. See annab sulle sellised tiitlid nagu Diablo, Starcraft ja World of Warcraft eraldiseisva paigaldusena, mis töötab GE-Protoni all — Steami, Lutrist ega Heroicut pole vaja.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windowsi mängud)

Paigalda [Lutris](https://lutris.net/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Lutris_. Lutris on viis mängida Windowsi mänge poodidest nagu EA ja Ubisoft Connect, millel pole ülal oma paigaldajat.

Paigaldamine on natuke kohmakas ja vahel tundub, et midagi ei toimu — ole lihtsalt kannatlik, see töötab taustal.

## Heroic Launcher

Paigalda [Heroic Launcher](https://heroicgameslauncher.com/), valides Omarchy menüüst (`Super + Space`) _Install > Gaming > Heroic Launcher_. Heroic on avatud lähtekoodiga käivitaja GOGi ja Amazon Prime Gamingu mängude jaoks ja see saab käitada ka sinu Epic Gamesi teeki.

Nagu Lutris, võib see mängude paigaldamisel tunduda aeglane ja kohmakas. Anna sellele aega.
