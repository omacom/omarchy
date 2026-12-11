# Igre

Omarchy ni samo za _pRoDUcTiVItY_, ampak je tudi za zabavo, in kaj je bolj zabavno od igranja iger? Zahvaljujoč neverjetnemu delu podjetja Valve na [združljivostni plasti Proton](https://en.wikipedia.org/wiki/Proton_(software)), ki omogoča, da igre za Windows tečejo na Linuxu, je zdaj tukaj mogoče igrati več deset tisoč sodobnih iger. Aja, in ali si vedel, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsak namestitveni program za igre najdeš pod _Install > Gaming_ v meniju Omarchy (`Super + Space`), pod _Remove > Gaming_ pa katerega koli od njih odstraniš. Ko je nameščen, ga zaženeš tako, da tam vneseš njegovo ime, tako kot vsako drugo aplikacijo.

| Namestitveni program | Čemu je namenjen | Naprave |
| --- | --- | --- |
| [Steam](#steam) | Tvoja knjižnica Steam, z igrami za Windows, ki tečejo prek Protona | Vse |
| [Epic Games](#epic-games) | Epic Games Launcher, vključno s Fortnite | samo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | samo x86 |
| [Lutris](#lutris-windows-games) | Igre za Windows iz trgovin, kot sta EA in Ubisoft Connect | samo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming in tvoja knjižnica Epic | samo x86 |
| [RetroArch](#retroarch) | Emulacija klasičnih sistemov | Vse |
| [Minecraft](#minecraft) | Minecraft | samo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Pretakanje v oblaku od Microsofta | Vse |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Pretakanje v oblaku od NVIDIA | samo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Pretakanje iz tvojega lastnega igralnega PC-ja | Vse |
| [Orodja za igre](#gaming-tools) | MangoHud, Gamescope in GameMode | Vse |
| [Krmilniki Xbox](#xbox-controllers) | Popravek za brezžične krmilnike, ki se nočejo seznaniti | Vse |

Medtem ko je igra v fokusu, se miškin kazalec umakne s poti: po nekaj sekundah mirovanja se skrije in se spet pojavi, ko premakneš miško. Priročno, kadar igraš s krmilnikom.

## Steam

Namesti [Steam](https://store.steampowered.com/) z _Install > Gaming > Steam_.

Upoštevaj, da lahko Steam za zagon potrebuje 10-20 sekund in da ne bo dal nobenega vidnega znaka, da se nalaga.

![Trgovina Steam, ki teče na Omarchyju](images/gaming-steam.webp)

## Epic Games

Namesti [Epic Games Launcher](https://launcher.epicgames.com/) z _Install > Gaming > Epic Games_.

### Fortnite

Fortnite na Omarchyju teče v Epicovi beta različici za Linux na računalnikih Intel in AMD z nastavljenim Secure Boot:

1. Nastavi [Secure Boot](49-security.md#secure-boot).
2. Namesti Epic Games Launcher, se prijavi in namesti Fortnite.
3. Zaženi Fortnite in sledi morebitnim pozivom Easy Anti-Cheat.

Turnirji v beta različici za Linux še niso na voljo. Glej [Pogosta vprašanja o Epicovi beta različici za Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Namesti [Battle.net](https://eu.shop.battle.net/en-us) z _Install > Gaming > Battle.net_. To ti prinese naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton (skupnostna gradnja Protona), zato ne potrebuješ Steama, Lutrisa ali Heroica.

![StarCraft, ki teče prek Battle.net](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

Namesti [Lutris](https://lutris.net/) z _Install > Gaming > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki tukaj nimata lastnega namestitvenega programa.

Namestitev je malo nerodna in včasih je videti, kot da se nič ne dogaja. Samo potrpi, v ozadju deluje.

## Heroic Launcher

Namesti [Heroic Launcher](https://heroicgameslauncher.com/) z _Install > Gaming > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, poganja pa lahko tudi tvojo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Daj mu čas.

## RetroArch

Namesti [RetroArch](https://www.retroarch.com/) z _Install > Gaming > RetroArch_. Priložena je celotna zbirka jeder libretro (samih emulatorjev), zato so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej nastavljen s čudovitim shaderjem CRT Royale za tisti popolni retro videz. Njegov meni je pikselni sončni zahod nad neonsko mrežo, narisan v barvah tvoje trenutne teme, s slikami ovitkov poleg vsake igre, potem ko pregledaš svoje ROM-e. Zamenjaj temo in meni ji bo sledil ob naslednjem zagonu RetroArch.

Za začetek:

1. Datoteke BIOS postavi v `~/Games/bios`, ROM-e pa v `~/Games/roms`.
2. Zaženi RetroArch tako, da pritisneš `Super + Space` in vneseš `retro`.
3. Preglej imenik `~/Games/roms` in lahko začneš igrati.

Najljubši igri lahko daš tudi lasten vnos v meni Omarchy z _Install > Gaming > RetroArch Game Launcher_, ki ti omogoča, da izbereš jedro in ROM ter skočiš naravnost v igro iz `Super + Space`.

![Arkadna igra, ki teče v RetroArchu s filtrom CRT](images/gaming-retroarch.webp)

## Minecraft

Namesti Minecraft z _Install > Gaming > Minecraft_.

Tako kot pri Steamu lahko tudi tu po prijavi ali zagonu traja nekaj časa, preden se pojavi naslednji zaslon, in med čakanjem ne boš dobil nobenih povratnih informacij.

![Zaganjalnik za Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Namesti spletno aplikacijo Xbox Cloud Gaming z _Install > Gaming > Xbox Cloud Gaming_. Je »samo« spletna aplikacija za storitev, vendar se hitro zažene in odlično teče pri 1080p.

Kjer je storitev na voljo, se Fortnite brezplačno pretaka z Microsoftovim računom, paketi Game Pass z igranjem v oblaku pa odklenejo preostali katalog.

![Knjižnica Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Namesti storitev za igranje v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) z _Install > Gaming > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki niso izvorno na voljo na Linuxu.

![Knjižnica iger NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (pretakanje iger iz PC-ja)

Namesti [odjemalec Moonlight](https://github.com/moonlight-stream/moonlight-qt) z _Install > Gaming > Moonlight_ in lahko pretakaš igre iz PC-ja z Windows, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta obe napravi žično povezani, se pretakanje zdi lokalno. Nastavi izvorno ločljivost, 120Hz in največjo bitno hitrost in lahko iz namizja Omarchy igraš igre, ki so samo za Windows, kot sta Valorant ali Call of Duty.

Napravo z Omarchyjem lahko spremeniš tudi v gostitelja tako, da zaženeš `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za tvoj LAN in Tailscale.

## Orodja za igre

Namesti MangoHud, Gamescope in GameMode naenkrat z _Install > Gaming > Gaming Tools_. Uporabljaš jih iz možnosti zagona igre v Steamu ali drugem zaganjalniku:

| Možnost zagona | Kaj naredi |
| --- | --- |
| `MANGOHUD=1 %command%` | Prikaže prekrivni prikaz s FPS in časi sličic |
| `gamemoderun %command%` | Igri dodeli prednost pri CPU |
| `gamescope -f -- %command%` | Zažene igro čez cel zaslon v lastnem majhnem compositorju, izolirano od namizja |

Po namestitvi se odjavi in znova prijavi, da lahko GameMode uveljavi svoja povečanja prednosti.

## Prenosniki z dvema GPU

Nekateri igralni prenosniki, kot je ASUS ROG Zephyrus G14, imajo tako integrirani GPU, ki porabi malo energije, kot namenskega za igre. Pri teh ima meni Omarchy stikalo pod _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ uporablja samo integrirani GPU, namenski pa ostane izklopljen. Ta možnost je za avtonomijo baterije.
- _Switch to dGPU_ se vrne v hibridni način, kjer je namenski GPU na voljo za igre.

Prikazana je samo tista možnost, v kateri trenutno nisi. Ko jo izbereš, te pozove k potrditvi, nato se naprava znova zažene, saj sprememba začne veljati šele ob svežem zagonu. Prvič namesti tudi orodje `supergfxctl`, ki izvede preklop.

Iz terminala enako naredi `omarchy device gpu hybrid`. Na napravi z enim GPU vnosa v meniju sploh ni.

## Krmilniki Xbox

Krmilniki Xbox delujejo brez težav. Priklopi enega s kablom USB ali ga seznani prek Bluetooth (`Super + Ctrl + B`).

Če brezžični krmilnik po seznanitvi še naprej utripa, zaženi _Install > Gaming > Xbox Controllers_, če je tam, nato krmilnik pozabi in ga znova seznani. Morda bo treba znova seznaniti tudi druge naprave Bluetooth.

Če si namestil drugo jedro ali si jedro Omarchy zadržal pred posodobitvami, _Install > Gaming > Xbox Controllers_ doda podporo za Bluetooth, ki deluje samo z izklopljenim [Secure Boot](49-security.md#secure-boot). Za preklop na podpisani gonilnik se vrni samo na jedro Omarchy, dovoli mu, da se posodobi, nato zaženi `omarchy install gaming xbox-controllers`.
