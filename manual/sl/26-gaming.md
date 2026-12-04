# Igranje iger

Omarchy ni samo za _pRoDUkTiVnOsT_, ampak tudi za zabavo, in kaj je bolj zabavno kot igranje iger? Omarchy prinaša celo zbirko možnosti za igranje iger — Steam in RetroArch za izvorno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje s PC-ja, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje v oblaku, poleg tega pa še zimzeleni Minecraft.

Zahvaljujoč neverjetnemu delu podjetja Valve na [združljivostni plasti Proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj na Linuxu mogoče igrati več deset tisoč sodobnih iger. Oh, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so v meniju Omarchy (`Super + Space`) pod _Install > Gaming_. Če želite kdaj katerega odstraniti, uporabite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na računalnikih x86.

Medtem ko je igra v fokusu, se miškin kazalec umakne s poti: po nekaj sekundah mirovanja se skrije in se vrne, ko premaknete miško. Priročno, ko igrate s krmilnikom.

## Steam

Namestite [Steam](https://store.steampowered.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Steam_.

Po namestitvi boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da lahko zagon Steama traja 10-20 sekund in da med nalaganjem ne boste videli nobene vizualne povratne informacije.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Namestite [Epic Games Launcher](https://launcher.epicgames.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Epic Games_.

### Fortnite

Fortnite deluje na Omarchyju v Epicovi beta različici za Linux, na PC-jih Intel in AMD z nastavljenim Secure Boot:

1. Nastavite [Secure Boot](48-security.md#secure-boot).
2. Namestite Epic Games Launcher, se prijavite in namestite Fortnite.
3. Zaženite Fortnite in sledite morebitnim pozivom Easy Anti-Cheat.

Turnirji v beta različici za Linux še niso na voljo. Glejte [pogosta vprašanja o Epicovi beta različici za Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Namestite [RetroArch](https://www.retroarch.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > RetroArch_. Priložena je celotna zbirka jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej konfiguriran s čudovitim senčilnikom CRT Royale za popoln retro videz. Njegov meni je piksel-art sončni zahod nad neonsko mrežo, narisan v barvah vaše trenutne teme, z naslovno sliko ob vsaki igri, ko pregledate svoje ROM-e. Zamenjajte temo in meni ji bo sledil ob naslednjem zagonu RetroArcha.

Za začetek:

1. Datoteke BIOS odložite v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. Zaženite RetroArch s `Super + Space` in vpisom `retro`.
3. Preglejte imenik `~/Games/roms` in pripravljeni ste na igranje.

Priljubljeni igri lahko daste tudi lasten vnos v zaganjalniku aplikacij z _Install > Gaming > RetroArch Game Launcher_, ki vam omogoča izbiro jedra in ROM-a ter skok naravnost v igro iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Namestite spletno aplikacijo Xbox Cloud Gaming tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Xbox Cloud Gaming_. Je »samo« spletna aplikacija za storitev, vendar se hitro zažene in odlično deluje pri 1080p.

Kjer je storitev na voljo, se Fortnite pretaka brezplačno z Microsoftovim računom, paketi Game Pass z igranjem v oblaku pa odprejo preostali katalog.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Namestite storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki niso na voljo izvorno na Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Namestite Minecraft tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Minecraft_.

Tako kot pri Steamu upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, med čakanjem pa ne boste dobili nobene povratne informacije.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Krmilniki Xbox

Krmilniki Xbox preprosto delujejo. Enega priključite s kablom USB ali ga seznanite prek Bluetootha (`Super + Ctrl + B`).

Če brezžični krmilnik po seznanjanju še naprej utripa, zaženite _Install > Gaming > Xbox Controllers_ v meniju Omarchy (`Super + Space`), če je na voljo, nato krmilnik pozabite in ga znova seznanite. Morda bo treba znova seznaniti tudi druge naprave Bluetooth.

Če ste namestili drugo jedro ali jedro Omarchyja zadržali pred posodobitvami, _Install > Gaming > Xbox Controllers_ doda podporo za Bluetooth za uporabo z izklopljenim Secure Boot. Za preklop na podpisani gonilnik se vrnite samo na jedro Omarchyja, pustite, da se posodobi, nato zaženite `omarchy install gaming xbox-controllers`.

## Orodja za igranje iger

Namestite MangoHud, Gamescope in GameMode v enem koraku tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Gaming Tools_. Uporabite jih v možnostih zagona igre v Steamu ali drugem zaganjalniku: `MANGOHUD=1 %command%` prikaže prekrivni element s FPS in časi sličic, `gamemoderun %command%` igri dodeli prednost pri uporabi CPU, `gamescope -f -- %command%` pa jo zažene v lastnem mikro-sestavljalniku. Po namestitvi se odjavite in znova prijavite, da bo GameMode lahko uporabil svoje povečanje prednosti.

## Moonlight (pretakanje iger s PC-ja)

Namestite [odjemalca Moonlight](https://github.com/moonlight-stream/moonlight-qt) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Moonlight_, in lahko pretakate igre s PC-ja z Windows, na katerem deluje [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta oba računalnika povezana z žico, pretakanje deluje, kot da bi igrali lokalno. Nastavite izvorno ločljivost, 120Hz in največjo bitno hitrost in z namizja Omarchy lahko igrate igre samo za Windows, kot sta Valorant ali Call of Duty.

Računalnik z Omarchyjem lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za vaš LAN in Tailscale.

## Battle.net

Namestite [Battle.net](https://eu.shop.battle.net/en-us) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Battle.net_. To vam omogoča naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki deluje pod GE-Proton — brez potrebe po Steamu, Lutrisu ali Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namestite [Lutris](https://lutris.net/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimata lastnega namestitvenega programa.

Namestitev je nekoliko nerodna in včasih je videti, kot da se nič ne dogaja — le potrpežljivo počakajte, deluje v ozadju.

## Heroic Launcher

Namestite [Heroic Launcher](https://heroicgameslauncher.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Install > Gaming > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, lahko pa poganja tudi vašo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Dajte mu čas.
