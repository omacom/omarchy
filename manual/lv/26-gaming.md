# Spēles

Omarchy nav paredzēts tikai _pRoDUkTiViTāTeI_, tas ir paredzēts arī izklaidei, un kas gan ir izklaidējošāks par spēlēm? Omarchy komplektā ir vesels spēļu iespēju klāsts — Steam un RetroArch vietējai un retro spēlēšanai, Epic Games Launcher, Battle.net, Lutris un Heroic veikaliem ārpus Steam, Moonlight PC straumēšanai, Xbox Cloud Gaming + NVIDIA GeForce NOW mākoņspēlēm, kā arī mūžzaļais Minecraft.

Pateicoties Valve neticamajam darbam pie [Proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), tagad Linux vidē ir spēlējami desmitiem tūkstošu mūsdienu spēļu. Ak, un vai zinājāt, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu instalētāji atrodas Omarchy izvēlnes sadaļā _Instalēšana > Spēles_ (`Super + Space`). Ja kādreiz vēlaties kādu no tiem likvidēt, izmantojiet _Noņemt > Spēles_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic tiek piedāvāti tikai x86 datoros.

Kamēr spēle ir fokusā, peles kursors netraucē: pēc pāris sekunžu nekustēšanās tas pazūd un atkal parādās, kad pakustināt peli. Noderīgi, ja spēlējat ar kontrolieri.

## Steam

Instalējiet [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Steam_.

Pēc instalēšanas Steam varēsiet palaist ar `Super + Space`.

Ņemiet vērā, ka Steam startēšana var aizņemt 10-20 sekundes un tas nesniegs nekādu vizuālu atgriezenisko saiti par to, ka tas ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalējiet [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Epic Games_. Tas ir paša Epic vietējais Linux palaidējs, kas joprojām ir priekšskatījumā, un pirmo reizi, kad Windows spēlei tas nepieciešams, tas pats iestata Proton. Spēles, kas paļaujas uz pretkrāpšanās aizsardzību, piemēram, Fortnite, Linux vidē vēl nedarbojas.

## RetroArch

Instalējiet [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu, tāpēc visas klasiskās sistēmas ir aptvertas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale ēnotāju tam perfektajam retro izskatam. Tā izvēlne ir pikseļmākslas saulriets virs neona režģa, uzzīmēta jūsu pašreizējās tēmas krāsās, ar kastīšu attēliem blakus katrai spēlei, tiklīdz būsiet ieskenējuši savus ROM. Mainiet tēmas, un izvēlne sekos nākamajā RetroArch startēšanas reizē.

Lai sāktu:

1. Ievietojiet savus BIOS failus mapē `~/Games/bios` un savus ROM mapē `~/Games/roms`.
2. Palaidiet RetroArch ar `Super + Space` un ierakstiet `retro`.
3. Ieskenējiet `~/Games/roms` direktoriju, un esat gatavi spēlēt.

Mīļākajai spēlei varat piešķirt arī atsevišķu ierakstu lietotņu palaidējā ar _Instalēšana > Spēles > RetroArch Game Launcher_, kas ļauj izvēlēties kodolu un ROM un uzreiz ielēkt spēlē no `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalējiet Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Xbox Cloud Gaming_. Tā ir "tikai" šī pakalpojuma tīmekļa lietotne, taču tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Ja jums jau ir Xbox Game Pass, tas ir pamatīgs veids, kā spēlēt Fortnite un citas spēles, kuras nevarat palaist vietēji Linux vidē.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalējiet mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas Linux vidē vietēji nav pieejamas.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalējiet Minecraft, Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Minecraft_.

Tāpat kā Steam gadījumā, ņemiet vērā, ka pēc pieteikšanās vai startēšanas nākamā ekrāna parādīšanās var kādu laiku aizņemt, un gaidīšanas laikā nesaņemsiet nekādu atgriezenisko saiti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Instalējiet Bluetooth Xbox kontrolieru atbalstu, Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Xbox Controllers_. Savienojiet kontrolierus pārī, izmantojot Bluetooth (`Super + Ctrl + B`), un tie darbosies visās jūsu spēlēs. Tas nav nepieciešams, ja kontrolieri vienkārši pievienojat ar USB-C kabeli.

## Moonlight (Game streaming from a PC)

Instalējiet [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Moonlight_, un varat straumēt spēles no Windows PC, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja gan jūsu Omarchy dators, gan attālais spēļu PC ir savienoti ar vadu, pieredze neatšķiras no spēlēšanas uz vietas. Palieliniet izšķirtspēju līdz vietējai, iestatiet atsvaidzes intensitāti uz 120Hz un maksimālo bitreitu — tas ir labākais veids, kā Linux vidē spēlēt sacensību šāvējus, piemēram, Fortnite.

Omarchy datoru varat pārvērst arī par resursdatoru, palaižot `omarchy install service sunshine`, kas instalē Sunshine un atver Moonlight straumēšanas portus jūsu LAN un Tailscale.

## Battle.net

Instalējiet [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Battle.net_. Tas sniedz jums tādas spēles kā Diablo, Starcraft un World of Warcraft kā atsevišķu instalāciju, kas darbojas ar GE-Proton — Steam, Lutris vai Heroic nav nepieciešami.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Instalējiet [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no veikaliem, piemēram, EA un Ubisoft Connect, kuriem iepriekš nav sava instalētāja.

Instalēšana ir nedaudz neveikla un reizēm izskatās, ka nekas nenotiek — vienkārši esiet pacietīgi, tas darbojas fonā.

## Heroic Launcher

Instalējiet [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēšana > Spēles > Heroic Launcher_. Heroic ir atvērtā koda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī jūsu Epic Games bibliotēku.

Tāpat kā Lutris gadījumā, spēļu instalēšanas laikā tas var šķist lēns un neveikls. Dodiet tam laiku.
