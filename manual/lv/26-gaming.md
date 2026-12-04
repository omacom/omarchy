# Spēlēšana

Omarchy nav tikai _pRoDUkTiViTāTeI_, tas ir arī izklaidei, un kas gan ir jautrāk par spēlēšanu? Omarchy nāk komplektā ar veselu spēlēšanas iespēju klāstu — Steam un RetroArch vietējām un retro spēlēm, Epic Games Launcher, Battle.net, Lutris un Heroic veikaliem ārpus Steam, Moonlight PC straumēšanai, Xbox Cloud Gaming + NVIDIA GeForce NOW mākoņspēlēm, kā arī mūžzaļo Minecraft.

Pateicoties Valve neticamajam darbam pie [proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), tagad Linux vidē ir spēlējami desmitiem tūkstošu modernu spēļu. Ak, un vai zināji, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu instalētāji atrodas Omarchy izvēlnes (`Super + Space`) sadaļā _Install > Gaming_. Ja kādreiz vēlies kādu no tiem atcelt, izmanto _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic tiek piedāvāti tikai x86 iekārtām.

Kamēr spēle ir fokusā, peles kursors atkāpjas malā: tas paslēpjas pēc pāris sekundēm nekustīguma un atgriežas, kad pakustini peli. Noderīgi, kad spēlē ar kontrolieri.

## Steam

Instalē [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Steam_.

Pēc instalēšanas varēsi palaist Steam ar `Super + Space`.

Ņem vērā, ka Steam startēšana var aizņemt 10-20 sekundes un tas nesniegs nekādu vizuālu atgriezenisko saiti par to, ka tas ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalē [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Epic Games_.

### Fortnite

Fortnite darbojas Omarchy sistēmā Epic Linux beta versijā, Intel un AMD datoros ar iestatītu Secure Boot:

1. Iestati [Secure Boot](48-security.md#secure-boot).
2. Instalē Epic Games Launcher, pieraksties un instalē Fortnite.
3. Startē Fortnite un seko visiem Easy Anti-Cheat norādījumiem.

Turnīri Linux beta versijā vēl nav pieejami. Skati [Epic Linux beta biežāk uzdotos jautājumus](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instalē [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu, tāpēc visas klasiskās sistēmas ir nodrošinātas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale ēnotāju tam perfektajam retro izskatam. Tā izvēlne ir pikseļu mākslas saulriets pāri neona režģim, uzzīmēta pašreizējās tēmas krāsās, ar spēles iepakojuma attēlu pie katras spēles, tiklīdz esi noskenējis savus ROM. Pārslēdz tēmas, un izvēlne sekos līdz nākamreiz, kad startēsi RetroArch.

Lai sāktu:

1. Ievieto BIOS failus `~/Games/bios` un ROM failus `~/Games/roms`.
2. Palaid RetroArch ar `Super + Space` un ieraksti `retro`.
3. Noskenē `~/Games/roms` direktoriju, un vari sākt spēlēt.

Vari arī iecienītai spēlei piešķirt atsevišķu ierakstu lietotņu palaidējā ar _Install > Gaming > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un lēkt uzreiz spēlē no `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalē Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Xbox Cloud Gaming_. Tā ir "vienkārši" šī pakalpojuma tīmekļa lietotne, bet tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Kur pakalpojums ir pieejams, Fortnite var straumēt bez maksas ar Microsoft kontu, bet Game Pass plāni ar mākoņspēlēšanu atver piekļuvi pārējam katalogam.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalē mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt nosaukumus, kas Linux vidē nav pieejami kā vietējās versijas.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalē Minecraft, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Minecraft_.

Tāpat kā ar Steam, ņem vērā, ka pēc pierakstīšanās vai startēšanas var paiet kāds laiks, līdz parādās nākamais ekrāns, un gaidīšanas laikā nesaņemsi nekādu atgriezenisko saiti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrolieri

Xbox kontrolieri vienkārši darbojas. Pievieno vienu ar USB kabeli vai savieno to pārī, izmantojot Bluetooth (`Super + Ctrl + B`).

Ja bezvadu kontrolieris pēc savienošanas pārī turpina mirgot, palaid _Install > Gaming > Xbox Controllers_ no Omarchy izvēlnes (`Super + Space`), ja tas tur ir, pēc tam aizmirsti kontrolieri un savieno to pārī vēlreiz. Arī citas Bluetooth ierīces, iespējams, vajadzēs savienot pārī vēlreiz.

Ja esi instalējis citu kodolu vai atturējis Omarchy kodolu no atjauninājumiem, _Install > Gaming > Xbox Controllers_ pievieno Bluetooth atbalstu lietošanai ar izslēgtu Secure Boot. Lai pārietu uz parakstīto draiveri, atgriezies tikai pie Omarchy kodola, ļauj tam atjaunināties un pēc tam palaid `omarchy install gaming xbox-controllers`.

## Moonlight (spēļu straumēšana no PC)

Instalē [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Moonlight_, un vari straumēt spēles no Windows PC, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja abas iekārtas ir pievienotas ar vadu, straume šķiet lokāla. Iestati vietējo izšķirtspēju, 120Hz un maksimālo bitu pārraides ātrumu, un no sava Omarchy darbvirsmas vari spēlēt tikai Windows paredzētas spēles, piemēram, Valorant vai Call of Duty.

Vari arī pārvērst Omarchy iekārtu par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus tavam LAN un Tailscale.

## Battle.net

Instalē [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Battle.net_. Tas sniedz tev tādus nosaukumus kā Diablo, Starcraft un World of Warcraft kā atsevišķu instalāciju, kas darbojas ar GE-Proton — Steam, Lutris vai Heroic nav vajadzīgs.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalē [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem augstāk nav sava instalētāja.

Instalēšana ir mazliet ķēpīga, un reizēm šķiet, ka nekas nenotiek — vienkārši esi pacietīgs, tas darbojas fonā.

## Heroic Launcher

Instalē [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Heroic Launcher_. Heroic ir atvērtā pirmkoda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī tavu Epic Games bibliotēku.

Tāpat kā Lutris, tas var šķist lēns un ķēpīgs, instalējot spēles. Dod tam laiku.
