# Spēles

Omarchy nav tikai _pRoDUkTiViTāTei_, tas ir paredzēts arī izklaidei, un kas gan ir jautrāk par spēlēšanu? Omarchy komplektā ir vesels spēļu iespēju klāsts — Steam un RetroArch vietējai un retro spēlēšanai, Epic Games Launcher, Battle.net, Lutris un Heroic veikaliem ārpus Steam, Moonlight PC straumēšanai, Xbox Cloud Gaming + NVIDIA GeForce NOW mākonim, kā arī mūžzaļais Minecraft.

Pateicoties Valve neticamajam darbam pie [Proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), Linux tagad ir desmitiem tūkstošu spēlējamu mūsdienu spēļu. Ak, un vai zināji, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu uzstādītāji atrodas Omarchy izvēlnē sadaļā _Install > Gaming_ (`Super + Space`). Ja kādreiz vēlies kādu no tiem atcelt, izmanto _Remove > Gaming_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic tiek piedāvāti tikai x86 iekārtās.

## Steam

Uzstādi [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Steam_.

Pēc uzstādīšanas varēsi palaist Steam ar `Super + Space`.

Ņem vērā, ka Steam startēšanās var aizņemt 10–20 sekundes, un tas nesniegs nekādu vizuālu atgriezenisko saiti par to, ka tas ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Uzstādi [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Epic Games Launcher_. Tas ir Epic pašu vietējais Linux palaidējs, joprojām priekšskatījumā, un tas pats uzstāda Proton pirmo reizi, kad Windows spēlei tas ir vajadzīgs. Spēles, kas paļaujas uz pretkrāpšanās sistēmu, piemēram, Fortnite, Linux vēl nedarbojas.

## RetroArch

Uzstādi [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu, tāpēc visas klasiskās sistēmas ir aptvertas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale ēnotāju tam perfektajam retro izskatam.

Lai sāktu:

1. Iemet savus BIOS failus `~/Games/bios` un savus ROM failus `~/Games/roms`.
2. Palaid RetroArch ar `Super + Space` un ieraksti `retro`.
3. Skenē `~/Games/roms` direktoriju, un esi gatavs spēlēt.

Vari arī piešķirt iecienītai spēlei savu ierakstu lietotņu palaidējā ar _Install > Gaming > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un lēkt tieši spēlē no `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Uzstādi Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Xbox Cloud Gaming_. Tā ir "tikai" pakalpojuma tīmekļa lietotne, bet tā ātri startējas un lieliski darbojas 1080p.

Ja tev jau ir Xbox Game Pass, tas ir pamatīgs veids, kā spēlēt Fortnite un citas spēles, kuras nevar palaist vietēji Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Uzstādi mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas nav pieejamas vietēji Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Uzstādi Minecraft, Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Minecraft_.

Tāpat kā Steam, ņem vērā, ka pēc pieteikšanās vai startēšanās var paiet zināms laiks, līdz parādās nākamais ekrāns, un gaidīšanas laikā nesaņemsi nekādu atgriezenisko saiti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrolieri

Uzstādi Bluetooth Xbox kontrolieru atbalstu, Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Xbox Controllers_. Savieno kontrolierus pārī, izmantojot Bluetooth (`Super + Ctrl + B`), un tie darbosies visās tavās spēlēs. Tev tas nav vajadzīgs, ja kontrolieri vienkārši pievieno ar vadu, izmantojot USB-C kabeli.

## Moonlight (spēļu straumēšana no PC)

Uzstādi [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Moonlight_, un vari straumēt spēles no Windows PC, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja gan tava Omarchy iekārta, gan attālais spēļu PC ir savienoti ar vadu, pieredze ir neatšķirama no spēlēšanas lokāli. Palielini izšķirtspēju līdz vietējai, iestati atsvaidzi uz 120Hz un maksimālu bitu pārraides ātrumu — tas ir labākais veids, kā spēlēt sacensību šāvējus, piemēram, Fortnite, Linux sistēmā.

Vari arī pārvērst Omarchy iekārtu par resursdatoru, palaižot `omarchy install service sunshine`, kas uzstāda Sunshine un atver Moonlight straumēšanas portus tavam LAN un Tailscale.

## Battle.net

Uzstādi [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Battle.net_. Tas sniedz tev tādas spēles kā Diablo, Starcraft un World of Warcraft kā atsevišķu uzstādīšanu, kas darbojas ar GE-Proton — Steam, Lutris vai Heroic nav vajadzīgi.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Uzstādi [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem augstāk nav sava uzstādītāja.

Uzstādīšana ir nedaudz neveikla, un reizēm izskatās, ka nekas nenotiek — vienkārši esi pacietīgs, tas darbojas fonā.

## Heroic Launcher

Uzstādi [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) izvēloties _Install > Gaming > Heroic Launcher_. Heroic ir atvērtā koda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī tavu Epic Games bibliotēku.

Tāpat kā Lutris, spēļu uzstādīšanas laikā tas var šķist lēns un neveikls. Dod tam laiku.
