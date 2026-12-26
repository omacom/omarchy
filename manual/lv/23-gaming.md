# Spēles

Omarchy nav paredzēts tikai _pRoDuKtIvItĀtEi_, tas ir paredzēts arī izklaidei, un kas gan var būt jautrāks par spēlēm? Pateicoties Valve paveiktajam neticamajam darbam pie [Proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), kas ļauj Windows spēlēm darboties uz Linux, šeit tagad ir spēlējami desmitiem tūkstošu mūsdienīgu spēļu. Ak, un vai zinājāt, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu instalētāji atrodas Omarchy izvēlnes sadaļā _Instalēt > Spēles_ (`Super + Space`), un _Noņemt > Spēles_ jebkuru no tiem atceļ. Pēc instalēšanas katru no tiem palaižat, tur ierakstot tā nosaukumu, tāpat kā jebkuru citu lietotni.

| Instalētājs | Kam tas paredzēts | Ierīces |
| --- | --- | --- |
| [Steam](#steam) | Jūsu Steam bibliotēka, kur Windows spēles darbojas caur Proton | Visas |
| [Epic Games](#epic-games) | Epic Games Launcher, tostarp Fortnite | Tikai x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Tikai x86 |
| [Lutris](#lutris-windows-games) | Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect | Tikai x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming un jūsu Epic bibliotēka | Tikai x86 |
| [RetroArch](#retroarch) | Klasisko sistēmu emulācija | Visas |
| [Minecraft](#minecraft) | Minecraft | Tikai x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Mākoņa straumēšana no Microsoft | Visas |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Mākoņa straumēšana no NVIDIA | Tikai x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Straumēšana no jūsu paša spēļu PC | Visas |
| [Xbox kontrolieri](#xbox-controllers) | Labojums bezvadu kontrolieriem, kas nesavienojas pārī | Visas |

Kamēr spēlei ir fokuss, peles kursors pazūd no ceļa: pēc pāris sekunžu nekustēšanās tas paslēpjas un atgriežas, kad pakustināt peli. Ērti, ja spēlējat ar kontrolieri.

## Steam

Instalējiet [Steam](https://store.steampowered.com/) ar _Instalēt > Spēles > Steam_.

Ņemiet vērā, ka Steam palaišana var aizņemt 10-20 sekundes, un tas nesniegs nekādu vizuālu atgriezenisko saiti, ka tas ielādējas.

![Steam veikals, kas darbojas uz Omarchy](images/gaming-steam.webp)

## Epic Games

Instalējiet [Epic Games Launcher](https://launcher.epicgames.com/) ar _Instalēt > Spēles > Epic Games_.

### Fortnite

Fortnite uz Omarchy darbojas Epic Linux beta versijā, Intel un AMD datoros ar iestatītu Secure Boot:

1. Iestatiet [Secure Boot](49-security.md#secure-boot).
2. Instalējiet Epic Games Launcher, pierakstieties un instalējiet Fortnite.
3. Palaidiet Fortnite un izpildiet visus Easy Anti-Cheat norādījumus.

Turnīri Linux beta versijā vēl nav pieejami. Skatiet [Epic Linux beta BUJ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instalējiet [Battle.net](https://eu.shop.battle.net/en-us) ar _Instalēt > Spēles > Battle.net_. Tas nodrošina tādas spēles kā Diablo, Starcraft un World of Warcraft kā atsevišķu instalāciju, kas darbojas zem GE-Proton (Proton kopienas būvējuma), tāpēc Steam, Lutris vai Heroic nav nepieciešams.

![StarCraft, kas darbojas caur Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalējiet [Lutris](https://lutris.net/) ar _Instalēt > Spēles > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem šeit nav sava instalētāja.

Instalācija ir nedaudz neveikla un brīžiem izskatās, ka nekas nenotiek. Vienkārši esiet pacietīgi, tas darbojas fonā.

## Heroic Launcher

Instalējiet [Heroic Launcher](https://heroicgameslauncher.com/) ar _Instalēt > Spēles > Heroic Launcher_. Heroic ir atvērtā koda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var darbināt arī jūsu Epic Games bibliotēku.

Tāpat kā Lutris, arī tas spēļu instalēšanas laikā var šķist lēns un neveikls. Dodiet tam laiku.

## RetroArch

Instalējiet [RetroArch](https://www.retroarch.com/) ar _Instalēt > Spēles > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu (pašiem emulatoriem), tāpēc visas klasiskās sistēmas ir aptvertas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale ēnotāju tam perfektajam retro izskatam. Tā izvēlne ir pikseļu mākslas saulriets virs neona režģa, uzzīmēts jūsu pašreizējās tēmas krāsās, ar kastīšu attēliem blakus katrai spēlei, kad esat noskenējuši savus ROM. Pārslēdziet tēmas, un izvēlne sekos nākamajā RetroArch palaišanas reizē.

Lai sāktu:

1. Ievietojiet savus BIOS failus `~/Games/bios` un savus ROM `~/Games/roms`.
2. Palaidiet RetroArch, nospiežot `Super + Space` un ierakstot `retro`.
3. Noskenējiet `~/Games/roms` direktoriju, un esat gatavi spēlēt.

Varat arī iecienītākajai spēlei piešķirt savu ierakstu Omarchy izvēlnē ar _Instalēt > Spēles > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un lēkt tieši spēlē no `Super + Space`.

![Arkādes spēle, kas darbojas RetroArch ar CRT filtru](images/gaming-retroarch.webp)

## Minecraft

Instalējiet Minecraft ar _Instalēt > Spēles > Minecraft_.

Tāpat kā Steam, arī šeit pēc pierakstīšanās vai palaišanas var paiet kāds laiks, līdz parādās nākamais ekrāns, un gaidīšanas laikā nesaņemsiet nekādu atgriezenisko saiti.

![Minecraft palaidējs](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instalējiet Xbox Cloud Gaming tīmekļa lietotni ar _Instalēt > Spēles > Xbox Cloud Gaming_. Tā ir "tikai" šī pakalpojuma tīmekļa lietotne, taču tā ātri palaižas un lieliski darbojas 1080p izšķirtspējā.

Vietās, kur pakalpojums ir pieejams, Fortnite straumējas bez maksas ar Microsoft kontu, un Game Pass plāni ar mākoņspēli atver pārējo katalogu.

![Xbox Cloud Gaming bibliotēka](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instalējiet mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ar _Instalēt > Spēles > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas Linux nav pieejamas oriģināli.

![NVIDIA GeForce NOW spēļu bibliotēka](images/gaming-geforce-now.webp)

## Moonlight (Spēļu straumēšana no PC)

Instalējiet [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt) ar _Instalēt > Spēles > Moonlight_, un varēsiet straumēt spēles no Windows PC, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja abas ierīces ir savienotas ar vadu, straume šķiet lokāla. Iestatiet oriģinālo izšķirtspēju, 120Hz un maksimālo bitu pārraides ātrumu, un varēsiet spēlēt tikai Windows paredzētas spēles, piemēram, Valorant vai Call of Duty, no sava Omarchy darbvirsmas.

Varat arī pārvērst Omarchy ierīci par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus jūsu LAN un Tailscale.

## Klēpjdatori ar diviem GPU

Dažiem spēļu klēpjdatoriem, piemēram, ASUS ROG Zephyrus G14, ir gan enerģiju taupošs integrēts GPU, gan atsevišķs GPU spēlēm. Tajos Omarchy izvēlnē ir slēdzis sadaļā _Trigeris > Aparatūra_ (`Super + Ctrl + H`):

- _Pārslēgties uz iGPU_ izmanto tikai integrēto GPU un atsevišķo tur izslēgtu. Tas ir paredzēts akumulatora darbības laikam.
- _Pārslēgties uz dGPU_ atgriežas hibrīda režīmā, kur atsevišķais GPU ir pieejams spēlēm.

Tiek rādīts tikai tas, kurā pašlaik neatrodaties. Tā izvēlēšanās lūdz apstiprināt, pēc tam pārstartējas, jo izmaiņas stājas spēkā tikai pēc jaunas palaišanas. Pirmajā reizē tas instalē arī `supergfxctl` rīku, kas veic pārslēgšanu.

No termināļa `omarchy device gpu hybrid` dara to pašu. Ierīcē ar vienu GPU šī ieraksta izvēlnē vispār nav.

## Xbox kontrolieri

Xbox kontrolieri vienkārši darbojas. Pievienojiet vienu ar USB kabeli vai savienojiet pārī, izmantojot Bluetooth (`Super + Ctrl + B`).

Ja bezvadu kontrolieris pēc savienošanas pārī turpina mirgot, palaidiet _Instalēt > Spēles > Xbox kontrolieri_, ja tas tur ir, pēc tam aizmirstiet kontrolieri un savienojiet to pārī vēlreiz. Arī citas Bluetooth ierīces, iespējams, vajadzēs savienot pārī vēlreiz.

Ja esat instalējis citu kodolu vai atturējis Omarchy kodolu no atjauninājumiem, _Instalēt > Spēles > Xbox kontrolieri_ pievieno Bluetooth atbalstu, kas darbojas tikai ar izslēgtu [Secure Boot](49-security.md#secure-boot). Lai pārslēgtos uz parakstīto draiveri, atgriezieties tikai pie Omarchy kodola, ļaujiet tam atjaunināties, pēc tam palaidiet `omarchy install gaming xbox-controllers`.
