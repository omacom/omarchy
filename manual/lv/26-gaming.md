# Spēlēšana

Omarchy nav paredzēts tikai _pRoDUkTiViTāTeI_ — tas ir paredzēts arī izklaidei, un kas gan ir izklaidējošāks par spēlēšanu? Omarchy komplektā ir vesels spēļu iespēju klāsts — Steam un RetroArch vietējām un retro spēlēm, Epic Games Launcher, Battle.net, Lutris un Heroic spēlēm no veikaliem ārpus Steam, Moonlight spēļu straumēšanai no datora, Xbox Cloud Gaming + NVIDIA GeForce NOW mākoņspēlēm, kā arī mūžzaļais Minecraft.

Pateicoties Valve neticamajam darbam pie [Proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), Linux vidē tagad ir spēlējami desmitiem tūkstošu mūsdienīgu spēļu. Ak, un vai zinājāt, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbina Arch!

Visi spēļu instalētāji atrodas Omarchy izvēlnes (`Super + Space`) sadaļā _Install > Gaming_. Ja kādreiz vēlaties kādu no tiem atcelt, izmantojiet _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic tiek piedāvāti tikai x86 datoros.

Kamēr spēle ir fokusā, peles kursors netraucē: pēc pāris sekundēm nekustīgā stāvoklī tas paslēpjas un atgriežas, tiklīdz pakustināt peli. Ērti, ja spēlējat ar kontrolleri.

## Steam

Instalējiet [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Steam_.

Pēc instalēšanas Steam varēsiet palaist ar `Super + Space`.

Ņemiet vērā, ka Steam startēšana var aizņemt 10-20 sekundes un tas nesniegs nekādu vizuālu atgriezenisko saiti par to, ka tas ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalējiet [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Epic Games_. Šis ir Epic pašu vietējais Linux palaidējs, kas joprojām ir priekšskatījuma stadijā, un tas pirmo reizi, kad Windows spēlei tas ir nepieciešams, pats iestata Proton. Spēles, kas paļaujas uz pretkrāpšanās sistēmu, piemēram, Fortnite, Linux vidē vēl nedarbojas.

## RetroArch

Instalējiet [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > RetroArch_. Tas tiek piegādāts ar pilnu libretro kodolu komplektu, tāpēc ir aptvertas visas klasiskās sistēmas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale ēnotāju tam perfektajam retro izskatam.

Lai sāktu:

1. Ievietojiet BIOS failus mapē `~/Games/bios` un ROM failus mapē `~/Games/roms`.
2. Palaidiet RetroArch ar `Super + Space` un ierakstiet `retro`.
3. Skenējiet direktoriju `~/Games/roms`, un esat gatavs spēlēt.

Iecienītai spēlei varat arī piešķirt atsevišķu ierakstu lietotņu palaidējā, izmantojot _Install > Gaming > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un ar `Super + Space` pāriet tieši spēlē.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalējiet Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Xbox Cloud Gaming_. Tā ir "tikai" šī pakalpojuma tīmekļa lietotne, taču tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Ja jums jau ir Xbox Game Pass, šis ir labs veids, kā spēlēt Fortnite un citas spēles, kuras nevarat vietēji darbināt Linux vidē.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalējiet mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas Linux vidē nav pieejamas vietēji.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalējiet Minecraft, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Minecraft_.

Tāpat kā Steam gadījumā, ņemiet vērā, ka pēc pieteikšanās vai startēšanas nākamā ekrāna parādīšanās var kādu laiku aizkavēties un gaidīšanas laikā jūs nesaņemsiet nekādu atgriezenisko saiti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrolleri

Instalējiet Bluetooth Xbox kontrolleru atbalstu, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Xbox Controllers_. Savienojiet kontrollerus pārī, izmantojot Bluetooth (`Super + Ctrl + B`), un tie darbosies visās jūsu spēlēs. Tas nav nepieciešams, ja kontrolleri vienkārši pievienojat ar USB-C kabeli.

## Moonlight (spēļu straumēšana no datora)

Instalējiet [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Moonlight_, un varēsiet straumēt spēles no Windows datora, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja gan jūsu Omarchy dators, gan attālais spēļu dators ir savienoti ar kabeli, pieredze neatšķirsies no spēlēšanas lokāli. Palieliniet izšķirtspēju līdz vietējai, iestatiet atsvaidzes intensitāti uz 120Hz un maksimālo bitu pārraides ātrumu — tas ir labākais veids, kā Linux vidē spēlēt sacensību šauteņus, piemēram, Fortnite.

Omarchy datoru varat arī pārvērst par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus jūsu LAN un Tailscale tīkliem.

## Battle.net

Instalējiet [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Battle.net_. Tas nodrošina tādas spēles kā Diablo, Starcraft un World of Warcraft kā atsevišķu instalāciju, kas darbojas ar GE-Proton — Steam, Lutris vai Heroic nav nepieciešams.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalējiet [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no tādiem veikaliem kā EA un Ubisoft Connect, kuriem iepriekš nav sava instalētāja.

Instalēšana ir nedaudz ķēpīga, un brīžiem izskatās, ka nekas nenotiek — vienkārši esiet pacietīgs, tā darbojas fonā.

## Heroic Launcher

Instalējiet [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Heroic Launcher_. Heroic ir atvērtā koda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var darbināt arī jūsu Epic Games bibliotēku.

Tāpat kā Lutris, spēļu instalēšanas laikā tas var šķist lēns un ķēpīgs. Dodiet tam laiku.
