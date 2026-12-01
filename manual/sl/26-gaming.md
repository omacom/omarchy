# Igranje iger

Omarchy ni samo za _pRoDUcTiVItY_, ampak tudi za zabavo, in kaj je bolj zabavno od igranja iger? Omarchy ima celo zbirko možnosti za igranje iger — Steam in RetroArch za izvirno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje z računalnika, Xbox Cloud Gaming + NVIDIA GeForce NOW za oblak, poleg tega pa še večni Minecraft.

Zahvaljujoč neverjetnemu delu Valve pri [kompatibilnostni plasti Proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj na Linuxu mogoče igrati na desettisoče sodobnih iger. Oh, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so pod _Install > Gaming_ v meniju Omarchy (`Super + Space`). Če želite katerega kdaj razveljaviti, uporabite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na računalnikih x86.

## Steam

Namestite [Steam](https://store.steampowered.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Steam_.

Po namestitvi boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da se Steam lahko zaganja 10-20 sekund in da ne bo dal nobenega vidnega odziva, da se nalaga.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Namestite [Epic Games Launcher](https://launcher.epicgames.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Epic Games_. To je Epicov lastni izvirni zaganjalnik za Linux, še vedno v predogledu, in ob prvi potrebi po igri za Windows sam nastavi Proton. Igre, ki se zanašajo na zaščito proti goljufanju, kot je Fortnite, na Linuxu še ne delujejo.

## RetroArch

Namestite [RetroArch](https://www.retroarch.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > RetroArch_. Na voljo je s celotnim naborom jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej konfiguriran z lepim senčilnikom CRT Royale za tisti popoln retro videz.

Za začetek:

1. Datoteke BIOS odložite v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. Zaženite RetroArch s `Super + Space` in vtipkajte `retro`.
3. Preglejte imenik `~/Games/roms` in pripravljeni ste na igranje.

Priljubljeni igri lahko daste tudi lasten vnos v zaganjalniku aplikacij z _Install > Gaming > RetroArch Game Launcher_, ki vam omogoča, da izberete jedro in ROM ter skočite naravnost v igro iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Namestite spletno aplikacijo Xbox Cloud Gaming tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Xbox Cloud Gaming_. Je »samo« spletna aplikacija za storitev, vendar se hitro zažene in odlično deluje pri 1080p.

Če že imate Xbox Game Pass, je to soliden način za igranje Fortnite in drugih naslovov, ki jih na Linuxu ne morete poganjati izvirno.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Namestite storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki na Linuxu niso na voljo izvirno.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Namestite Minecraft tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Minecraft_.

Tako kot pri Steamu upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in da med čakanjem ne boste dobili nobenega odziva.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Krmilniki Xbox

Namestite podporo za krmilnike Xbox prek Bluetootha tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Xbox Controllers_. Krmilnike seznanite prek Bluetootha (`Super + Ctrl + B`) in delovali bodo v vseh vaših igrah. Tega ne potrebujete, če krmilnik preprosto povežete s kablom USB-C.

## Moonlight (pretakanje iger z računalnika)

Namestite [odjemalec Moonlight](https://github.com/moonlight-stream/moonlight-qt) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Moonlight_, in lahko pretakate igre z računalnika z Windows, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta tako vaš računalnik z Omarchy kot oddaljeni igralni računalnik povezana z žico, se izkušnja ne razlikuje od lokalnega igranja. Ločljivost dvignite na izvirno, osveževanje nastavite na 120Hz in bitno hitrost na najvišjo vrednost — to je najboljši način za igranje tekmovalnih streljačin, kot je Fortnite, na Linuxu.

Računalnik z Omarchy lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za vaš LAN in Tailscale.

## Battle.net

Namestite [Battle.net](https://eu.shop.battle.net/en-us) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Battle.net_. To vam omogoča naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton — brez Steama, Lutrisa ali Heroica.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namestite [Lutris](https://lutris.net/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimata lastnega namestitvenega programa.

Namestitev je nekoliko nerodna in včasih je videti, kot da se nič ne dogaja — samo potrpite, deluje v ozadju.

## Heroic Launcher

Namestite [Heroic Launcher](https://heroicgameslauncher.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, poganja pa lahko tudi vašo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Dajte mu čas.
