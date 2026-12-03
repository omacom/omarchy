# Spēles

Omarchy nav paredzēts tikai _pRoDUkTiViTāTeI_, tas ir paredzēts arī izklaidei, un kas gan ir jautrāk par spēlēm? Omarchy komplektā ir vesels spēļu iespēju klāsts — Steam un RetroArch vietējām un retro spēlēm, Epic Games Launcher, Battle.net, Lutris un Heroic veikaliem ārpus Steam, Moonlight PC straumēšanai, Xbox Cloud Gaming + NVIDIA GeForce NOW mākoņspēlēm, kā arī mūžzaļais Minecraft.

Pateicoties Valve neticamajam darbam pie [proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), tagad uz Linux ir desmitiem tūkstošu spēlējamu modernu spēļu. Ak, un vai zinājāt, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu instalētāji atrodas zem _Install > Gaming_ Omarchy izvēlnē (`Super + Space`). Ja kādreiz vēlaties kādu no tiem atcelt, izmantojiet _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic tiek piedāvāti tikai x86 datoros.

## Steam

Instalējiet [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Steam_.

Pēc instalēšanas varēsiet palaist Steam ar `Super + Space`.

Ņemiet vērā, ka Steam palaišana var aizņemt 10-20 sekundes, un tas nesniegs nekādu vizuālu atgriezenisko saiti par to, ka tas ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalējiet [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Epic Games_. Tas ir Epic paša vietējais Linux palaidējs, joprojām priekšskatījuma stadijā, un tas pats iestata Proton pirmo reizi, kad Windows spēlei tas ir nepieciešams. Spēles, kas balstās uz anti-cheat, piemēram, Fortnite, uz Linux vēl nedarbojas.

## RetroArch

Instalējiet [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu, tāpēc visas klasiskās sistēmas ir nodrošinātas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale shader tam perfektajam retro izskatam.

Lai sāktu:

1. Ievietojiet savus BIOS failus `~/Games/bios` un savus ROM failus `~/Games/roms`.
2. Palaidiet RetroArch ar `Super + Space` un ierakstot `retro`.
3. Skenējiet `~/Games/roms` direktoriju, un esat gatavs spēlēt.

Varat arī iecienītai spēlei piešķirt savu ierakstu lietotņu palaidējā ar _Install > Gaming > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un pāriet tieši spēlē no `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalējiet Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Xbox Cloud Gaming_. Tā ir "tikai" tīmekļa lietotne šim pakalpojumam, taču tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Ja jums jau ir Xbox Game Pass, tas ir lielisks veids, kā spēlēt Fortnite un citas spēles, kuras nevarat palaist vietēji uz Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalējiet mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas nav pieejamas vietēji uz Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalējiet Minecraft, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Minecraft_.

Tāpat kā ar Steam, ņemiet vērā, ka pēc pieteikšanās vai palaišanas var paiet kāds laiks, līdz parādās nākamais ekrāns, un jūs nesaņemsiet nekādu atgriezenisko saiti, kamēr gaidāt.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Instalējiet atbalstu Bluetooth Xbox kontrolieriem, Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Xbox Controllers_. Savienojiet kontrolierus pārī, izmantojot Bluetooth (`Super + Ctrl + B`), un tie darbosies visās jūsu spēlēs. Tas jums nav nepieciešams, ja kontrolieri vienkārši pievienojat ar vadu, izmantojot USB-C kabeli.

## Moonlight (spēļu straumēšana no PC)

Instalējiet [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Moonlight_, un varat straumēt spēles no Windows PC, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja gan jūsu Omarchy dators, gan attālais spēļu PC ir savienoti ar vadu, pieredze neatšķirsies no spēlēšanas lokāli. Palieliniet izšķirtspēju līdz vietējai, iestatiet atsvaidzes intensitāti uz 120Hz un maksimālo bitreitu — tas ir labākais veids, kā uz Linux spēlēt sacensību šāvējus, piemēram, Fortnite.

Varat arī pārvērst Omarchy datoru par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus jūsu LAN un Tailscale.

## Battle.net

Instalējiet [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Battle.net_. Tas nodrošina tādas spēles kā Diablo, Starcraft un World of Warcraft kā patstāvīgu instalāciju, kas darbojas ar GE-Proton — nav nepieciešams ne Steam, ne Lutris, ne Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalējiet [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem iepriekš nav sava instalētāja.

Instalēšana ir nedaudz neveikla, un reizēm izskatās, ka nekas nenotiek — vienkārši esiet pacietīgi, tas darbojas fonā.

## Heroic Launcher

Instalējiet [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Install > Gaming > Heroic Launcher_. Heroic ir atvērtā pirmkoda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī jūsu Epic Games bibliotēku.

Tāpat kā Lutris, tas var šķist lēns un neveikls, instalējot spēles. Dodiet tam laiku.
