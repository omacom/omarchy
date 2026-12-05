# Spēles

Omarchy nav paredzēts tikai _pRoDUcTiVItY_, tas ir paredzēts arī izklaidei, un kas gan ir izklaidējošāks par spēlēm? Omarchy komplektā ir vesels spēļu iespēju klāsts — Steam un RetroArch vietējām un retro spēlēm, Epic Games Launcher, Battle.net, Lutris un Heroic veikaliem ārpus Steam, Moonlight datora straumēšanai, Xbox Cloud Gaming + NVIDIA GeForce NOW mākoņspēlēm, kā arī mūžzaļais Minecraft.

Pateicoties Valve neticamajam darbam pie [proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), tagad operētājsistēmā Linux ir spēlējamas desmitiem tūkstošu mūsdienīgu spēļu. Ak, un vai zināji, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu instalētāji atrodas Omarchy izvēlnes sadaļā _Install > Gaming_ (`Super + Space`). Ja kādreiz vēlies kādu no tiem atcelt, izmanto _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic tiek piedāvāti tikai x86 datoros.

Kamēr spēle ir fokusā, peles kursors pazūd no ceļa: pēc pāris sekundēm nekustēšanās tas paslēpjas un atgriežas, tiklīdz pakustini peli. Ērti, ja spēlē ar kontrolleri.

## Steam

Instalē [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Steam_.

Kad būsi to instalējis, Steam varēsi palaist ar `Super + Space`.

Ņem vērā, ka Steam palaišana var aizņemt 10-20 sekundes, un tas nerādīs nekādu vizuālu atgriezenisko saiti, ka ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalē [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Epic Games_.

### Fortnite

Fortnite uz Omarchy darbojas Epic Linux beta versijā, Intel un AMD datoros ar iestatītu Secure Boot:

1. Iestati [Secure Boot](48-security.md#secure-boot).
2. Instalē Epic Games Launcher, pieraksties un instalē Fortnite.
3. Palaid Fortnite un seko visiem Easy Anti-Cheat norādījumiem.

Turnīri Linux beta versijā vēl nav pieejami. Skaties [Epic Linux beta versijas biežāk uzdotos jautājumus](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instalē [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > RetroArch_. Tas nāk komplektā ar pilnu libretro kodolu komplektu, tāpēc visas klasiskās sistēmas ir nodrošinātas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale šeideri tam perfektajam retro izskatam. Tā izvēlne ir pikseļu mākslas saulriets virs neona režģa, uzzīmēta tavas pašreizējās tēmas krāsās, ar vāka attēliem blakus katrai spēlei, tiklīdz būsi noskenējis savus ROM. Nomaini tēmas, un izvēlne sekos līdzi nākamreiz, kad palaidīsi RetroArch.

Lai sāktu:

1. Ievieto savus BIOS failus `~/Games/bios` un savus ROM `~/Games/roms`.
2. Palaid RetroArch ar `Super + Space` un ierakstot `retro`.
3. Noskenē `~/Games/roms` direktoriju, un esi gatavs spēlēt.

Iemīļotai spēlei vari arī piešķirt atsevišķu ierakstu lietotņu palaidējā ar _Install > Gaming > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un lēkt tieši spēlē no `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalē Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Xbox Cloud Gaming_. Tā ir "tikai" pakalpojuma tīmekļa lietotne, bet tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Kur pakalpojums ir pieejams, Fortnite ar Microsoft kontu straumējas bez maksas, un Game Pass plāni ar mākoņspēlēšanu atver pārējo katalogu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalē mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas Linux nav pieejamas vietēji.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalē Minecraft, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Minecraft_.

Tāpat kā ar Steam, ņem vērā, ka pēc pierakstīšanās vai palaišanas var paiet krietns laiks, līdz parādās nākamais ekrāns, un gaidīšanas laikā nesaņemsi nekādu atgriezenisko saiti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrolleri

Xbox kontrolleri vienkārši darbojas. Pievieno vienu ar USB kabeli vai savieno pārī, izmantojot Bluetooth (`Super + Ctrl + B`).

Ja bezvadu kontrolleris pēc savienošanas pārī turpina mirgot, palaid Omarchy izvēlnē (`Super + Space`) _Install > Gaming > Xbox Controllers_, ja tāda tur ir, pēc tam aizmirsti kontrolleri un savieno to pārī vēlreiz. Arī citas Bluetooth ierīces, iespējams, vajadzēs savienot pārī vēlreiz.

Ja esi instalējis citu kodolu vai esi atturējis Omarchy kodolu no atjauninājumiem, _Install > Gaming > Xbox Controllers_ pievieno Bluetooth atbalstu lietošanai ar izslēgtu Secure Boot. Lai pārietu uz parakstīto draiveri, atgriezies tikai pie Omarchy kodola, ļauj tam atjaunināties un pēc tam palaid `omarchy install gaming xbox-controllers`.

## Spēļu rīki

Instalē MangoHud, Gamescope un GameMode vienā rāvienā, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Gaming Tools_. Izmanto tos spēles palaišanas opcijās Steam vai citā palaidējā: `MANGOHUD=1 %command%` rāda pārklājumu ar FPS un kadru laikiem, `gamemoderun %command%` piešķir spēlei CPU prioritāti, un `gamescope -f -- %command%` palaiž to tās pašas mikrokompozitorā. Pēc instalēšanas izraksties un pieraksties atpakaļ, lai GameMode varētu piemērot savus prioritātes paaugstinājumus.

## Moonlight (spēļu straumēšana no datora)

Instalē [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Moonlight_, un tu varēsi straumēt spēles no Windows datora, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja abas ierīces ir savienotas ar vadu, straume šķiet kā vietēja. Iestati vietējo izšķirtspēju, 120Hz un maksimālo bitu pārraides ātrumu, un tu varēsi spēlēt tikai Windows paredzētas spēles, piemēram, Valorant vai Call of Duty, no sava Omarchy darbvirsmas.

Omarchy datoru vari arī pārvērst par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus tavam LAN un Tailscale.

## Battle.net

Instalē [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Battle.net_. Tas nodrošina tādas spēles kā Diablo, Starcraft un World of Warcraft kā atsevišķu instalāciju, kas darbojas zem GE-Proton — Steam, Lutris vai Heroic nav vajadzīgs.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalē [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem augstāk nav sava instalētāja.

Instalēšana ir mazliet ķepīga un brīžiem izskatās, ka nekas nenotiek — vienkārši esi pacietīgs, tas darbojas fonā.

## Heroic Launcher

Instalē [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Heroic Launcher_. Heroic ir atvērtā koda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī tavu Epic Games bibliotēku.

Tāpat kā Lutris, tas, instalējot spēles, var šķist lēns un ķepīgs. Dod tam laiku.
