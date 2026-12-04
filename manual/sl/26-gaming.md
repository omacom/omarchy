# Igranje iger

Omarchy ni samo za _pRoDUcTiVItY_, namenjen je tudi zabavi, in kaj je bolj zabavno kot igranje iger? Omarchy prinaša celo zbirko možnosti za igranje iger — Steam in RetroArch za izvorno in retro igranje, Epic Games Launcher, Battle.net, Lutris in Heroic za trgovine zunaj Steama, Moonlight za pretakanje z računalnika, Xbox Cloud Gaming + NVIDIA GeForce NOW za igranje v oblaku, poleg tega pa še brezčasni Minecraft.

Zahvaljujoč neverjetnemu delu podjetja Valve na [plasti združljivosti Proton](https://en.wikipedia.org/wiki/Proton_(software)) je zdaj v Linuxu mogoče igrati na deset tisoče sodobnih iger. Ah, in ali ste vedeli, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsi namestitveni programi za igre so na voljo pod _Namesti > Igranje iger_ v meniju Omarchy (`Super + Space`). Če želite katerega kdaj odstraniti, uporabite _Odstrani > Igranje iger_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris in Heroic so na voljo samo na računalnikih x86.

Medtem ko je igra v ospredju, se kazalec miške umakne: po nekaj sekundah mirovanja se skrije in se vrne, ko premaknete miško. Priročno, kadar igrate s krmilnikom.

## Steam

Namestite [Steam](https://store.steampowered.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Steam_.

Po namestitvi boste Steam lahko zagnali s `Super + Space`.

Upoštevajte, da se Steam lahko zaganja 10-20 sekund in da ne bo nobenega vidnega znaka, da se nalaga.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Namestite [Epic Games Launcher](https://launcher.epicgames.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Epic Games_.

### Fortnite

Fortnite deluje na Omarchyju v Epicovi beta različici za Linux, na računalnikih Intel in AMD z nastavljenim Secure Boot:

1. Nastavite [Secure Boot](48-security.md#secure-boot).
2. Namestite Epic Games Launcher, se prijavite in namestite Fortnite.
3. Zaženite Fortnite in sledite morebitnim pozivom Easy Anti-Cheat.

Turnirji v beta različici za Linux še niso na voljo. Oglejte si [pogosta vprašanja o Epicovi beta različici za Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Namestite [RetroArch](https://www.retroarch.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > RetroArch_. Priložena je celotna zbirka jeder libretro, tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej konfiguriran s čudovitim senčilnikom CRT Royale za popoln retro videz. Njegov meni je pikselna umetnost sončnega zahoda nad neonsko mrežo, narisana v barvah vaše trenutne teme, z naslovnico poleg vsake igre, ko pregledate svoje ROM-e. Zamenjajte temo in meni ji bo sledil ob naslednjem zagonu RetroArcha.

Za začetek:

1. Datoteke BIOS odložite v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. Zaženite RetroArch s `Super + Space` in vnosom `retro`.
3. Preglejte imenik `~/Games/roms` in pripravljeni ste na igranje.

Priljubljeni igri lahko daste tudi lasten vnos v zaganjalniku aplikacij z _Namesti > Igranje iger > Zaganjalnik iger RetroArch_, ki vam omogoča izbiro jedra in ROM-a ter skok naravnost v igro iz `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Namestite spletno aplikacijo Xbox Cloud Gaming tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Xbox Cloud Gaming_. Je »samo« spletna aplikacija za storitev, vendar se hitro zažene in odlično deluje pri 1080p.

Kjer je storitev na voljo, se Fortnite brezplačno pretaka z Microsoftovim računom, naročnine Game Pass s igranjem v oblaku pa odprejo preostali katalog.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Namestite storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki niso na voljo izvorno v Linuxu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Namestite Minecraft tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Minecraft_.

Tako kot pri Steamu upoštevajte, da lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in med čakanjem ne boste dobili nobenih povratnih informacij.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Krmilniki Xbox

Krmilniki Xbox preprosto delujejo. Enkrat priklopite s kablom USB ali ga seznanite prek Bluetootha (`Super + Ctrl + B`).

Če brezžični krmilnik po seznanjanju še naprej utripa, zaženite _Namesti > Igranje iger > Krmilniki Xbox_ v meniju Omarchy (`Super + Space`), če je tam, nato krmilnik pozabite in ga znova seznanite. Tudi druge naprave Bluetooth bo morda treba znova seznaniti.

Če ste namestili drugo jedro ali jedru Omarchy preprečili posodobitve, _Namesti > Igranje iger > Krmilniki Xbox_ doda podporo za Bluetooth za uporabo z izklopljenim Secure Boot. Če želite preklopiti na podpisan gonilnik, se vrnite samo na jedro Omarchy, pustite, da se posodobi, nato zaženite `omarchy install gaming xbox-controllers`.

## Moonlight (pretakanje iger z računalnika)

Namestite [odjemalec Moonlight](https://github.com/moonlight-stream/moonlight-qt) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Moonlight_, in lahko pretakate igre iz računalnika z Windows, na katerem deluje [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta obe napravi povezani z žico, je pretakanje videti kot lokalno. Nastavite izvorno ločljivost, 120Hz in največjo bitno hitrost, in z namizja Omarchy lahko igrate igre, ki so samo za Windows, kot sta Valorant ali Call of Duty.

Računalnik Omarchy lahko spremenite tudi v gostitelja tako, da zaženete `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za vaš LAN in Tailscale.

## Battle.net

Namestite [Battle.net](https://eu.shop.battle.net/en-us) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Battle.net_. To vam omogoča naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki deluje pod GE-Proton — brez potrebe po Steamu, Lutrisu ali Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namestite [Lutris](https://lutris.net/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki zgoraj nimajo lastnega namestitvenega programa.

Namestitev je nekoliko nerodna in včasih je videti, kot da se nič ne dogaja — bodite potrpežljivi, deluje v ozadju.

## Heroic Launcher

Namestite [Heroic Launcher](https://heroicgameslauncher.com/) tako, da v meniju Omarchy (`Super + Space`) izberete _Namesti > Igranje iger > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, z njim pa lahko poganjate tudi svojo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Dajte mu čas.
