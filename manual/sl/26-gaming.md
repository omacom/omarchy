# Igranje iger

Omarchy ni samo za _pRoDUkTiVnOsT_, je tudi za zabavo, in kaj je bolj zabavno kot igranje iger? Omarchy je opremljen s celotno zbirko možnosti za igranje iger — Steam in RetroArch za izvorno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje z računalnika, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje v oblaku, poleg tega pa še večni Minecraft.

Zahvaljujoč neverjetnemu delu podjetja Valve na [združljivostni plasti proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj na Linuxu mogoče igrati več deset tisoč sodobnih iger. Aha, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so v meniju Omarchy (`Super + Space`) pod _Namesti > Igranje_. Če želite kdaj katerega razveljaviti, uporabite _Odstrani > Igranje_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na računalnikih x86.

Medtem ko je igra v fokusu, se miškin kazalec umakne s poti: po nekaj sekundah mirovanja se skrije in se vrne, ko premaknete miško. Priročno, kadar igrate s krmilnikom.

## Steam

Namestite [Steam](https://store.steampowered.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Steam_.

Ko ga namestite, boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da lahko zagon Steama traja 10-20 sekund in da ne bo nobenega vizualnega odziva, da se nalaga.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Namestite [Epic Games Launcher](https://launcher.epicgames.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Epic Games_. To je Epicov lasten izvorni zaganjalnik za Linux, ki je še vedno v predogledu, in ob prvi potrebi sam nastavi Proton za igro za Windows. Igre, ki se zanašajo na sistem proti goljufanju, kot je Fortnite, na Linuxu še ne delujejo.

## RetroArch

Namestite [RetroArch](https://www.retroarch.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > RetroArch_. Priložena je celotna zbirka jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej konfiguriran s čudovitim senčilnikom CRT Royale za tisti popoln retro videz.

Za začetek:

1. Datoteke BIOS odložite v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. Zaženite RetroArch s `Super + Space` in vtipkanjem `retro`.
3. Preglejte imenik `~/Games/roms` in pripravljeni ste na igranje.

Priljubljeni igri lahko daste tudi lasten vnos v zaganjalniku aplikacij z _Namesti > Igranje > Zaganjalnik iger RetroArch_, ki vam omogoča, da izberete jedro in ROM ter skočite naravnost v igro iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Namestite spletno aplikacijo Xbox Cloud Gaming tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Xbox Cloud Gaming_. Je »samo« spletna aplikacija za storitev, vendar se hitro zažene in odlično deluje pri 1080p.

Če že imate Xbox Game Pass, je to zanesljiv način za igranje Fortnita in drugih naslovov, ki jih na Linuxu ne morete poganjati izvorno.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Namestite storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki na Linuxu niso na voljo izvorno.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Namestite Minecraft tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Minecraft_.

Podobno kot pri Steamu upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in da med čakanjem ne boste dobili nobenega odziva.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Krmilniki Xbox

Namestite podporo za krmilnike Xbox prek Bluetootha tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Krmilniki Xbox_. Krmilnike povežite prek Bluetootha (`Super + Ctrl + B`) in delovali bodo v vseh vaših igrah. Tega ne potrebujete, če krmilnik preprosto povežete s kablom USB-C.

## Moonlight (pretakanje iger z računalnika)

Namestite [odjemalec Moonlight](https://github.com/moonlight-stream/moonlight-qt) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Moonlight_, in lahko pretakate igre z računalnika z Windowsi, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta tako vaš računalnik z Omarchyjem kot oddaljeni igralni računalnik povezana z žico, je izkušnja nerazločljiva od lokalnega igranja. Ločljivost dvignite na izvorno, hitrost osveževanja nastavite na 120Hz in bitno hitrost na največ — to je najboljši način za igranje tekmovalnih streljačin, kot je Fortnite, na Linuxu.

Računalnik z Omarchyjem lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za vaše omrežje LAN in Tailscale.

## Battle.net

Namestite [Battle.net](https://eu.shop.battle.net/en-us) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Battle.net_. To vam omogoča naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton — brez potrebe po Steamu, Lutrisu ali Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namestite [Lutris](https://lutris.net/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimajo lastnega namestitvenega programa.

Namestitev je nekoliko nerodna in včasih je videti, kot da se nič ne dogaja — bodite potrpežljivi, v ozadju deluje.

## Heroic Launcher

Namestite [Heroic Launcher](https://heroicgameslauncher.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, z njim pa lahko poganjate tudi svojo knjižnico Epic Games.

Podobno kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Dajte mu čas.
