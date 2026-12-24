# Igranje iger

Omarchy ni samo za _pRoDUkTiVnOsT_, ampak tudi za zabavo, in kaj je bolj zabavno od igranja iger? Zahvaljujoč neverjetnemu delu Valve pri [združljivostni plasti Proton](https://en.wikipedia.org/wiki/Proton_(software)), ki omogoča, da igre za Windows tečejo na Linuxu, je zdaj tukaj mogoče igrati več deset tisoč sodobnih iger. Aha, in ali si vedel, da [Steam Deck](https://store.steampowered.com/steamdeck/) dejansko poganja Arch!

Vsak namestitveni program za igre se nahaja pod _Namesti > Igre_ v meniju Omarchy (`Super + Space`), _Odstrani > Igre_ pa katerega koli od njih razveljavi. Ko je nameščen, vsakega zaženeš tako, da tam vtipkaš njegovo ime, kot katero koli drugo aplikacijo.

| Namestitveni program | Čemu je namenjen | Naprave |
| --- | --- | --- |
| [Steam](#steam) | Tvoja knjižnica Steam, z igrami za Windows, ki tečejo prek Protona | Vse |
| [Epic Games](#epic-games) | Zaganjalnik Epic Games, vključno s Fortnite | Samo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Samo x86 |
| [Lutris](#lutris-windows-games) | Igre za Windows iz trgovin, kot sta EA in Ubisoft Connect | Samo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming in tvoja knjižnica Epic | Samo x86 |
| [RetroArch](#retroarch) | Emulacija klasičnih sistemov | Vse |
| [Minecraft](#minecraft) | Minecraft | Samo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Pretakanje v oblaku od Microsofta | Vse |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Pretakanje v oblaku od NVIDIA | Samo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Pretakanje z lastnega igralnega PC-ja | Vse |
| [Xbox Controllers](#xbox-controllers) | Popravek za brezžične krmilnike, ki se nočejo seznaniti | Vse |

Medtem ko ima igra fokus, se miškin kazalec umakne iz poti: skrije se po nekaj sekundah mirovanja in se vrne, ko premakneš miško. Priročno, ko igraš s krmilnikom.

## Steam

[Steam](https://store.steampowered.com/) namestiš z _Namesti > Igre > Steam_.

Upoštevaj, da lahko zagon Steama traja 10-20 sekund in da ne bo nobenega vizualnega odziva, da se nalaga.

![Trgovina Steam, ki teče na Omarchy](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) namestiš z _Namesti > Igre > Epic Games_.

### Fortnite

Fortnite na Omarchy teče v Epicovi beti za Linux, na PC-jih Intel in AMD z nastavljenim Secure Boot:

1. Nastavi [Secure Boot](49-security.md#secure-boot).
2. Namesti Epic Games Launcher, se prijavi in namesti Fortnite.
3. Zaženi Fortnite in sledi morebitnim pozivom Easy Anti-Cheat.

Turnirji v beti za Linux še niso na voljo. Glej [pogosta vprašanja o Epicovi beti za Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) namestiš z _Namesti > Igre > Battle.net_. S tem dobiš naslove, kot so Diablo, Starcraft in World of Warcraft, kot samostojno namestitev, ki teče pod GE-Proton (skupnostna različica Protona), tako da ne potrebuješ Steama, Lutrisa ali Heroica.

![StarCraft, ki teče prek Battle.net](images/gaming-starcraft.webp)

## Lutris (igre za Windows)

[Lutris](https://lutris.net/) namestiš z _Namesti > Igre > Lutris_. Lutris je način za igranje iger za Windows iz trgovin, kot sta EA in Ubisoft Connect, ki tukaj nimata lastnega namestitvenega programa.

Namestitev je malo nerodna in včasih je videti, kot da se nič ne dogaja. Samo potrpi, v ozadju deluje.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) namestiš z _Namesti > Igre > Heroic Launcher_. Heroic je odprtokodni zaganjalnik za igre iz GOG in Amazon Prime Gaming, lahko pa poganja tudi tvojo knjižnico Epic Games.

Tako kot Lutris se lahko med nameščanjem iger zdi počasen in neroden. Daj mu čas.

## RetroArch

[RetroArch](https://www.retroarch.com/) namestiš z _Namesti > Igre > RetroArch_. Priložen je celoten nabor jeder libretro (samih emulatorjev), tako da so pokriti vsi klasični sistemi.

RetroArch je v celoti vnaprej konfiguriran s čudovitim senčilnikom CRT Royale za tisti popolni retro videz. Njegov meni je piksel-art sončni zahod nad neonsko mrežo, narisan v barvah tvoje trenutne teme, z naslovno sliko ob vsaki igri, ko pregledaš svoje ROM-e. Zamenjaj temo in meni ji bo sledil ob naslednjem zagonu RetroArcha.

Za začetek:

1. Spusti datoteke BIOS v `~/Games/bios` in ROM-e v `~/Games/roms`.
2. Zaženi RetroArch tako, da pritisneš `Super + Space` in vtipkaš `retro`.
3. Preglej mapo `~/Games/roms` in pripravljen si na igranje.

Priljubljeni igri lahko daš tudi lasten vnos v meniju Omarchy z _Namesti > Igre > RetroArch Game Launcher_, ki ti omogoča izbiro jedra in ROM-a ter skok naravnost v igro iz `Super + Space`.

![Arkádna igra, ki teče v RetroArch s filtrom CRT](images/gaming-retroarch.webp)

## Minecraft

Minecraft namestiš z _Namesti > Igre > Minecraft_.

Tako kot pri Steamu lahko po prijavi ali zagonu traja nekaj časa, preden se prikaže naslednji zaslon, in med čakanjem ne boš dobil nobenega odziva.

![Zaganjalnik Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Spletno aplikacijo Xbox Cloud Gaming namestiš z _Namesti > Igre > Xbox Cloud Gaming_. Je "samo" spletna aplikacija za storitev, ampak se hitro zažene in odlično deluje pri 1080p.

Kjer je storitev na voljo, se Fortnite brezplačno pretaka z Microsoftovim računom, paketi Game Pass s igranjem v oblaku pa odprejo preostali katalog.

![Knjižnica Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Storitev igranja v oblaku [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) namestiš z _Namesti > Igre > NVIDIA GeForce NOW_. Še en odličen način za igranje naslovov, ki niso izvorno na voljo na Linuxu.

![Knjižnica iger NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (pretakanje iger z PC-ja)

Odjemalca [Moonlight](https://github.com/moonlight-stream/moonlight-qt) namestiš z _Namesti > Igre > Moonlight_ in lahko pretakaš igre z PC-ja z Windows, na katerem teče [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Če sta obe napravi povezani z žico, je pretakanje kot lokalno. Nastavi izvorno ločljivost, 120Hz in najvišjo bitno hitrost in z namizja Omarchy lahko igraš igre, ki so samo za Windows, kot sta Valorant ali Call of Duty.

Napravo z Omarchy lahko spremeniš tudi v gostitelja tako, da zaženeš `omarchy install service sunshine`, kar namesti Sunshine in odpre vrata za pretakanje Moonlight za tvoj LAN in Tailscale.

## Prenosniki z dvema GPU

Nekateri igralni prenosniki, kot je ASUS ROG Zephyrus G14, imajo tako varčni integrirani GPU kot namenskega za igre. Na teh ima meni Omarchy stikalo pod _Sprožilec > Strojna oprema_ (`Super + Ctrl + H`):

- _Preklop na iGPU_ uporablja samo integrirani GPU in namenski ostane izklopljen. To je tista za življenjsko dobo baterije.
- _Preklop na dGPU_ se vrne v hibridni način, kjer je namenski GPU na voljo za igre.

Prikazana je samo tista, v kateri nisi. Ko jo izbereš, te pozove k potrditvi, nato se znova zažene, saj sprememba velja šele ob svežem zagonu. Prvič namesti tudi orodje `supergfxctl`, ki izvede preklop.

Iz terminala isto naredi `omarchy device gpu hybrid`. Na napravi z enim GPU vnosa v meniju sploh ni.

## Krmilniki Xbox

Krmilniki Xbox preprosto delujejo. Enega priključi s kablom USB ali ga seznani prek Bluetooth (`Super + Ctrl + B`).

Če brezžični krmilnik po seznanjanju še naprej utripa, zaženi _Namesti > Igre > Krmilniki Xbox_, če je tam, nato krmilnik pozabi in ga znova seznani. Morda bo treba znova seznaniti tudi druge naprave Bluetooth.

Če si namestil drugo jedro ali jedru Omarchy preprečil posodobitve, _Namesti > Igre > Krmilniki Xbox_ doda podporo za Bluetooth, ki deluje samo z izklopljenim [Secure Boot](49-security.md#secure-boot). Za preklop na podpisani gonilnik se vrni samo na jedro Omarchy, pusti, da se posodobi, nato zaženi `omarchy install gaming xbox-controllers`.
