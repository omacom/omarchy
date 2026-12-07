# Spēles

Omarchy nav paredzēts tikai _pRoDUkTiViTāTeI_, tas ir paredzēts arī izklaidei, un kas gan var būt izklaidējošāks par spēlēm? Pateicoties Valve neticamajam darbam pie [Proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), kas ļauj Windows spēlēm darboties Linux vidē, tagad šeit ir spēlējamas desmitiem tūkstošu mūsdienīgu spēļu. Ak, un vai zināji, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Katrs spēļu instalētājs atrodas Omarchy izvēlnes sadaļā _Install > Gaming_ (`Super + Space`), un _Remove > Gaming_ atceļ jebkuru no tiem. Kad instalēts, katru palaiž, tur ierakstot tā nosaukumu, tāpat kā jebkuru citu lietotni.

| Instalētājs | Kam tas paredzēts | Ierīces |
| --- | --- | --- |
| [Steam](#steam) | Tava Steam bibliotēka, ar Windows spēlēm, kas darbojas caur Proton | Visas |
| [Epic Games](#epic-games) | Epic Games Launcher, tostarp Fortnite | Tikai x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Tikai x86 |
| [Lutris](#lutris-windows-games) | Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect | Tikai x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming un tava Epic bibliotēka | Tikai x86 |
| [RetroArch](#retroarch) | Klasisko sistēmu emulācija | Visas |
| [Minecraft](#minecraft) | Minecraft | Tikai x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Mākoņa straumēšana no Microsoft | Visas |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Mākoņa straumēšana no NVIDIA | Tikai x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Straumēšana no tava paša spēļu datora | Visas |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope un GameMode | Visas |
| [Xbox Controllers](#xbox-controllers) | Labojums bezvadu kontrolieriem, kas nesavienojas pārī | Visas |

Kamēr spēle ir fokusā, peles kursors pazūd no ceļa: tas paslēpjas pēc pāris sekundēm, kurās ir stāvējis nekustīgi, un atgriežas, kad pakustini peli. Noder, kad spēlē ar kontrolieri.

## Steam

Instalē [Steam](https://store.steampowered.com/) ar _Install > Gaming > Steam_.

Ņem vērā, ka Steam startēšana var aizņemt 10-20 sekundes, un tas nesniegs nekādu vizuālu atgriezenisko saiti, ka tas tiek ielādēts.

![Steam veikals, kas darbojas Omarchy vidē](images/gaming-steam.webp)

## Epic Games

Instalē [Epic Games Launcher](https://launcher.epicgames.com/) ar _Install > Gaming > Epic Games_.

### Fortnite

Fortnite darbojas Omarchy vidē Epic Linux beta versijā Intel un AMD datoros ar iestatītu Secure Boot:

1. Iestati [Secure Boot](49-security.md#secure-boot).
2. Instalē Epic Games Launcher, pieraksties un instalē Fortnite.
3. Palaid Fortnite un izpildi visus Easy Anti-Cheat norādījumus.

Turnīri Linux beta versijā vēl nav pieejami. Skat. [Epic Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instalē [Battle.net](https://eu.shop.battle.net/en-us) ar _Install > Gaming > Battle.net_. Tas nodrošina tādas spēles kā Diablo, Starcraft un World of Warcraft kā atsevišķu instalāciju, kas darbojas ar GE-Proton (Proton kopienas būvējumu), tāpēc Steam, Lutris vai Heroic nav vajadzīgs.

![StarCraft, kas darbojas caur Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalē [Lutris](https://lutris.net/) ar _Install > Gaming > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem šeit nav sava instalētāja.

Instalēšana ir nedaudz ķēpīga un brīžiem izskatās, ka nekas nenotiek. Vienkārši esi pacietīgs, tas darbojas fonā.

## Heroic Launcher

Instalē [Heroic Launcher](https://heroicgameslauncher.com/) ar _Install > Gaming > Heroic Launcher_. Heroic ir atvērtā pirmkoda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī tavu Epic Games bibliotēku.

Tāpat kā Lutris gadījumā, spēļu instalēšanas laikā tas var šķist lēns un ķēpīgs. Dod tam laiku.

## RetroArch

Instalē [RetroArch](https://www.retroarch.com/) ar _Install > Gaming > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu (pašiem emulatoriem), tāpēc visas klasiskās sistēmas ir nodrošinātas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale šeideri, lai iegūtu perfektu retro izskatu. Tā izvēlne ir pikseļu mākslas saulriets virs neona režģa, uzzīmēts pašreizējās tēmas krāsās, ar kastīšu attēliem blakus katrai spēlei, tiklīdz būsi ieskenējis savus ROM failus. Nomaini tēmu, un izvēlne tai sekos nākamajā RetroArch palaišanas reizē.

Lai sāktu:

1. Iemet savus BIOS failus `~/Games/bios` un savus ROM failus `~/Games/roms`.
2. Palaid RetroArch, nospiežot `Super + Space` un ierakstot `retro`.
3. Ieskenē `~/Games/roms` direktoriju, un vari spēlēt.

Vari arī iecienītākajai spēlei izveidot savu ierakstu Omarchy izvēlnē ar _Install > Gaming > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM failu un lēkt tieši spēlē no `Super + Space`.

![Arkādes spēle, kas darbojas RetroArch ar CRT filtru](images/gaming-retroarch.webp)

## Minecraft

Instalē Minecraft ar _Install > Gaming > Minecraft_.

Tāpat kā Steam gadījumā, pēc pierakstīšanās vai startēšanas nākamā ekrāna parādīšanās var aizņemt kādu laiku, un, kamēr gaidi, nesaņemsi nekādu atgriezenisko saiti.

![Minecraft palaidējs](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instalē Xbox Cloud Gaming tīmekļa lietotni ar _Install > Gaming > Xbox Cloud Gaming_. Tā ir „tikai” tīmekļa lietotne pakalpojumam, taču tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Kur pakalpojums ir pieejams, Fortnite var straumēt bez maksas ar Microsoft kontu, un Game Pass plāni ar mākoņspēļu atbalstu atver pārējo katalogu.

![Xbox Cloud Gaming bibliotēka](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instalē mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ar _Install > Gaming > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt nosaukumus, kas Linux vidē dabiski nav pieejami.

![NVIDIA GeForce NOW spēļu bibliotēka](images/gaming-geforce-now.webp)

## Moonlight (Spēļu straumēšana no datora)

Instalē [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt) ar _Install > Gaming > Moonlight_, un vari straumēt spēles no Windows datora, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja abas ierīces ir pievienotas ar vadu, straume šķiet lokāla. Iestati dabisko izšķirtspēju, 120Hz un maksimālo bitu pārraides ātrumu, un no sava Omarchy darbvirsmas vari spēlēt tikai Windows paredzētas spēles, piemēram, Valorant vai Call of Duty.

Vari arī pārvērst Omarchy ierīci par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus tavam LAN un Tailscale.

## Spēļu rīki

Instalē MangoHud, Gamescope un GameMode vienā reizē ar _Install > Gaming > Gaming Tools_. Tu tos izmanto no spēles palaišanas opcijām Steam vai citā palaidējā:

| Palaišanas opcija | Ko tā dara |
| --- | --- |
| `MANGOHUD=1 %command%` | Rāda pārklājumu ar FPS un kadru laikiem |
| `gamemoderun %command%` | Piešķir spēlei CPU prioritāti |
| `gamescope -f -- %command%` | Palaiž spēli pilnekrāna režīmā savā mazajā kompozitorā, izolēti no darbvirsmas |

Pēc instalēšanas izraksties un pieraksties atpakaļ, lai GameMode varētu piemērot savus prioritātes palielinājumus.

## Klēpjdatori ar diviem GPU

Dažiem spēļu klēpjdatoriem, piemēram, ASUS ROG Zephyrus G14, ir gan enerģiju taupošs integrētais GPU, gan atsevišķs GPU spēlēm. Tajos Omarchy izvēlnē ir slēdzis zem _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ izmanto tikai integrēto GPU un atsevišķo tur izslēgtu. Tas ir paredzēts akumulatora darbības laikam.
- _Switch to dGPU_ atgriežas hibrīda režīmā, kur atsevišķais GPU ir pieejams spēlēm.

Tiek rādīta tikai tā opcija, kurā pašlaik neesi. To izvēloties, tev tiks lūgts apstiprinājums, un pēc tam dators tiks pārstartēts, jo izmaiņas stājas spēkā tikai pēc jauna starta. Pirmajā reizē tas instalē arī `supergfxctl` rīku, kas veic pārslēgšanu.

No termināļa `omarchy device gpu hybrid` dara to pašu. Ierīcē ar vienu GPU šī ieraksta izvēlnē vispār nav.

## Xbox kontrolieri

Xbox kontrolieri vienkārši darbojas. Pievieno vienu ar USB kabeli vai savieno to pārī, izmantojot Bluetooth (`Super + Ctrl + B`).

Ja bezvadu kontrolieris pēc savienošanas pārī turpina mirgot, palaid _Install > Gaming > Xbox Controllers_, ja tas tur ir, pēc tam aizmirsti kontrolieri un savieno to pārī vēlreiz. Citām Bluetooth ierīcēm, iespējams, arī vajadzēs atkārtotu savienošanu pārī.

Ja esi instalējis citu kodolu vai atturējis Omarchy kodolu no atjauninājumiem, _Install > Gaming > Xbox Controllers_ pievieno Bluetooth atbalstu, kas darbojas tikai ar izslēgtu [Secure Boot](49-security.md#secure-boot). Lai pārslēgtos uz parakstīto draiveri, atgriezies tikai pie Omarchy kodola, ļauj tam atjaunināties, pēc tam palaid `omarchy install gaming xbox-controllers`.
