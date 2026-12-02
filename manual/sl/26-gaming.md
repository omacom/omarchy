# Igranje

Omarchy ni samo za _pRoDUcTiVItY_, ampak tudi za zabavo, kaj pa je bolj zabavno kot igranje? Omarchy ima cel nabor možnosti za igranje — Steam in RetroArch za izvorno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za oblak, pa še večni Minecraft.

Zahvaljujoč neverjetnemu delu podjetja Valve na [združljivostni plasti Proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj na Linuxu mogoče igrati na deset tisoče sodobnih iger. Aja, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so v meniju Omarchy pod _Namesti > Igre_ (`Super + Space`). Če želite katerega kdaj razveljaviti, uporabite _Odstrani > Igre_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na računalnikih x86.

## Steam

[Steam](https://store.steampowered.com/) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Steam_.

Ko ga namestite, boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da se Steam lahko zaganja 10-20 sekund in med nalaganjem ne boste dobili nobenega vidnega odziva.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Epic Games Launcher_. To je Epicov lastni izvorni zaganjalnik za Linux, še vedno v predogledu, in sam nastavi Proton, ko ga igra za Windows prvič potrebuje. Igre, ki se zanašajo na anti-cheat, kot je Fortnite, na Linuxu še ne delujejo.

## RetroArch

[RetroArch](https://www.retroarch.com/) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > RetroArch_. Priložen je celoten nabor jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej nastavljen s čudovitim senčilnikom CRT Royale za tisti popoln retro videz.

Za začetek:

1. Datoteke BIOS kopirajte v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. RetroArch zaženite s `Super + Space` in vnosom `retro`.
3. Preiščite imenik `~/Games/roms` in pripravljeni ste na igranje.

Priljubljeni igri lahko z _Namesti > Igre > RetroArch Game Launcher_ daste tudi lasten vnos v zaganjalniku aplikacij, ki vam omogoča, da izberete jedro in ROM ter iz `Super + Space` skočite naravnost v igro.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Spletno aplikacijo Xbox Cloud Gaming namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Xbox Cloud Gaming_. Je "zgolj" spletna aplikacija za to storitev, vendar se hitro zažene in odlično deluje pri 1080p.

Če že imate Xbox Game Pass, je to dober način za igranje Fortnita in drugih naslovov, ki jih na Linuxu ne morete poganjati izvorno.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki na Linuxu niso na voljo izvorno.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Minecraft_.

Tako kot Steam upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in med čakanjem ne boste dobili nobenega odziva.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Podporo za kontrolerje Xbox prek Bluetootha namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Xbox Controllers_. Kontrolerje povežite prek Bluetootha (`Super + Ctrl + B`) in delovali bodo v vseh vaših igrah. Tega ne potrebujete, če kontroler preprosto povežete s kablom USB-C.

## Moonlight (pretakanje iger s PC-ja)

[Odjemalec Moonlight](https://github.com/moonlight-stream/moonlight-qt) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Moonlight_, in lahko pretakate igre z računalnika z Windowsi, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta tako vaš računalnik z Omarchyjem kot oddaljeni igralni PC povezana z žico, izkušnje ni mogoče ločiti od lokalnega igranja. Ločljivost dvignite na izvorno, osveževanje nastavite na 120Hz in bitno hitrost na največ — to je najboljši način za igranje tekmovalnih streljačin, kot je Fortnite, na Linuxu.

Računalnik z Omarchyjem lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine in za vaš LAN in Tailscale odpre vrata za pretakanje Moonlight.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Battle.net_. To vam omogoča naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton — brez Steama, Lutrisa ali Heroica.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

[Lutris](https://lutris.net/) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimata lastnega namestitvenega programa.

Namestitev je nekoliko nerodna in včasih se zdi, da se nič ne dogaja — samo potrpite, v ozadju deluje.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) namestite tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igre > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, poganja pa lahko tudi vašo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Dajte mu čas.
