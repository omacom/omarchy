# Igranje iger

Omarchy ni le za _pRoDuKtIvNoSt_, je tudi za zabavo, in kaj je bolj zabavno kot igranje iger? Omarchy ima cel nabor možnosti za igranje iger — Steam in RetroArch za izvorno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje z računalnika PC, Xbox Cloud Gaming + NVIDIA GeForce NOW za oblak ter zimzeleni Minecraft.

Zahvaljujoč neverjetnemu delu podjetja Valve na [združljivostni plasti Proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj na Linuxu mogoče igrati več deset tisoč sodobnih iger. Oh, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so pod _Namesti > Igranje iger_ v meniju Omarchy (`Super + Space`). Če želite katerega kdaj razveljaviti, uporabite _Odstrani > Igranje iger_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na napravah x86.

## Steam

Namestite [Steam](https://store.steampowered.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Steam_.

Po namestitvi boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da lahko zagon Steama traja 10-20 sekund in da ne bo nobenega vizualnega odziva, da se nalaga.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Namestite [Epic Games Launcher](https://launcher.epicgames.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Epic Games_. To je Epicov lastni izvorni zaganjalnik za Linux, ki je še v predogledu, in ob prvem zagonu igre za Windows, ki ga potrebuje, sam nastavi Proton. Igre, ki se zanašajo na zaščito pred goljufanjem, kot je Fortnite, na Linuxu še ne delujejo.

## RetroArch

Namestite [RetroArch](https://www.retroarch.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > RetroArch_. Priložen je celoten nabor jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti prednastavljen s čudovitim senčilnikom CRT Royale za tisti popoln retro videz.

Za začetek:

1. Datoteke BIOS odložite v `~/Games/bios`, svoje ROM-e pa v `~/Games/roms`.
2. Zaženite RetroArch s `Super + Space` in vpisom `retro`.
3. Preiščite imenik `~/Games/roms` in pripravljeni ste na igranje.

Najljubši igri lahko daste tudi lasten vnos v zaganjalniku aplikacij z _Namesti > Igranje iger > RetroArch Game Launcher_, ki vam omogoča, da izberete jedro in ROM ter skočite naravnost v igro iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Namestite spletno aplikacijo Xbox Cloud Gaming tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Xbox Cloud Gaming_. To je »samo« spletna aplikacija za storitev, vendar se hitro zažene in odlično deluje pri 1080p.

Če že imate Xbox Game Pass, je to dober način za igranje Fortnite in drugih naslovov, ki jih na Linuxu ne morete poganjati izvorno.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Namestite storitev za igranje iger v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki na Linuxu niso na voljo izvorno.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Namestite Minecraft tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Minecraft_.

Tako kot pri Steamu upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in med čakanjem ne boste dobili nobenega odziva.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Krmilniki Xbox

Namestite podporo za krmilnike Xbox Bluetooth tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Xbox Controllers_. Krmilnike seznanite prek Bluetooth (`Super + Ctrl + B`) in delovali bodo v vseh vaših igrah. Tega ne potrebujete, če krmilnik preprosto povežete s kablom USB-C.

## Moonlight (pretakanje iger iz računalnika PC)

Namestite [odjemalca Moonlight](https://github.com/moonlight-stream/moonlight-qt) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Moonlight_, in lahko pretakate igre iz računalnika PC z Windows, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta tako vaša naprava Omarchy kot oddaljeni igralni računalnik PC povezana žično, se izkušnja ne razlikuje od lokalnega igranja. Ločljivost dvignite na izvorno, osveževanje nastavite na 120Hz in bitno hitrost na maksimum — to je najboljši način za igranje tekmovalnih streljačin, kot je Fortnite, na Linuxu.

Napravo Omarchy lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za vaš LAN in Tailscale.

## Battle.net

Namestite [Battle.net](https://eu.shop.battle.net/en-us) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Battle.net_. To vam omogoča naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton — brez potrebe po Steamu, Lutrisu ali Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namestite [Lutris](https://lutris.net/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimata lastnega namestitvenega programa.

Namestitev je nekoliko okorna in včasih je videti, kot da se nič ne dogaja — le potrpežljivi bodite, deluje v ozadju.

## Heroic Launcher

Namestite [Heroic Launcher](https://heroicgameslauncher.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, lahko pa poganja tudi vašo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in okoren. Dajte mu čas.
