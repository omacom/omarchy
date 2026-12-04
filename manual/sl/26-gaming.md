# Igre

Omarchy ni samo za _pRoDUcTiVItY_, ampak je tudi za zabavo, in kaj je bolj zabavno od igranja iger? Omarchy prinaša cel nabor možnosti za igre — Steam in RetroArch za izvorno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje z računalnika, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje v oblaku ter brezčasni Minecraft.

Zahvaljujoč neverjetnemu delu podjetja Valve na [združljivostni plasti proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj na Linuxu mogoče igrati več deset tisoč sodobnih iger. Oh, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so v meniju Omarchy pod _Install > Gaming_ (`Super + Space`). Če želite katerega kdaj odstraniti, uporabite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na računalnikih x86.

Medtem ko je igra v fokusu, se miškin kazalec umakne s poti: po nekaj sekundah mirovanja se skrije in se vrne, ko premaknete miško. Priročno, kadar igrate s krmilnikom.

## Steam

Namestite [Steam](https://store.steampowered.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Steam_.

Po namestitvi boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da se Steam lahko zaganja 10–20 sekund in da med nalaganjem ne boste dobili nobene vizualne povratne informacije.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Namestite [Epic Games Launcher](https://launcher.epicgames.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Epic Games_. To je Epicov lastni izvorni zaganjalnik za Linux, še vedno v predogledu, ki ob prvi potrebi igre za Windows sam nastavi Proton. Igre, ki se zanašajo na zaščito pred goljufanjem, kot je Fortnite, na Linuxu še ne delujejo.

## RetroArch

Namestite [RetroArch](https://www.retroarch.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > RetroArch_. Priložen je celoten nabor jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej konfiguriran s čudovitim senčilnikom CRT Royale za popoln retro videz. Njegov meni je piksel-art sončni zahod nad neonsko mrežo, narisan v barvah vaše trenutne teme, z ovitki ob vsaki igri, ko pregledate svoje ROM-e. Zamenjajte temo in meni bo ob naslednjem zagonu RetroArcha sledil njej.

Za začetek:

1. Datoteke BIOS odložite v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. Zaženite RetroArch s `Super + Space` in vpisom `retro`.
3. Preglejte imenik `~/Games/roms` in pripravljeni ste na igranje.

Priljubljeni igri lahko daste tudi lasten vnos v zaganjalniku aplikacij z _Install > Gaming > RetroArch Game Launcher_, s katerim lahko izberete jedro in ROM ter skočite naravnost v igro iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Namestite spletno aplikacijo Xbox Cloud Gaming tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Xbox Cloud Gaming_. To je »samo« spletna aplikacija za to storitev, vendar se hitro zažene in odlično deluje pri ločljivosti 1080p.

Če že imate Xbox Game Pass, je to soliden način za igranje Fortniteja in drugih naslovov, ki jih na Linuxu ne morete poganjati izvorno.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Namestite storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki na Linuxu niso na voljo izvorno.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Namestite Minecraft tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Minecraft_.

Podobno kot pri Steamu upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in da med čakanjem ne boste dobili nobene povratne informacije.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Namestite podporo za krmilnike Xbox prek Bluetootha tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Xbox Controllers_. Krmilnike seznanite prek Bluetootha (`Super + Ctrl + B`) in delovali bodo v vseh vaših igrah. Tega ne potrebujete, če krmilnik samo priključite s kablom USB-C.

## Moonlight (pretakanje iger z računalnika)

Namestite [odjemalec Moonlight](https://github.com/moonlight-stream/moonlight-qt) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Moonlight_, in lahko pretakate igre z računalnika z Windowsi, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta tako vaš računalnik Omarchy kot oddaljeni igralni računalnik povezana z žico, se izkušnja ne razlikuje od lokalnega igranja. Povečajte ločljivost na izvorno, nastavite osveževanje na 120Hz in najvišjo bitno hitrost — to je najboljši način za igranje tekmovalnih streljačin, kot je Fortnite, na Linuxu.

Računalnik Omarchy lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine ter odpre vrata za pretakanje Moonlight za vaše omrežje LAN in Tailscale.

## Battle.net

Namestite [Battle.net](https://eu.shop.battle.net/en-us) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Battle.net_. Tako dobite naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton — brez Steama, Lutrisa ali Heroica.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namestite [Lutris](https://lutris.net/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimajo lastnega namestitvenega programa.

Namestitev je nekoliko okorna in včasih se zdi, kot da se nič ne dogaja — samo potrpežljivo počakajte, saj deluje v ozadju.

## Heroic Launcher

Namestite [Heroic Launcher](https://heroicgameslauncher.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, poganja pa lahko tudi vašo knjižnico Epic Games.

Podobno kot Lutris se lahko med nameščanjem iger zdi počasen in okoren. Dajte mu čas.
