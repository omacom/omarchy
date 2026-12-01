# Spēles

Omarchy nav paredzēts tikai _pRoDUkTiViTāTeI_, tas ir paredzēts arī izklaidei, un kas gan ir jautrāk par spēlēm? Omarchy komplektā ir vesels spēļu iespēju klāsts — Steam un RetroArch vietējām un retro spēlēm, Epic Games Launcher, Battle.net, Lutris un Heroic veikaliem ārpus Steam, Moonlight PC straumēšanai, Xbox Cloud Gaming + NVIDIA GeForce NOW mākoņspēlēm, kā arī mūžzaļais Minecraft.

Pateicoties Valve neticamajam darbam pie [Proton saderības slāņa](https://en.wikipedia.org/wiki/Proton_(software)), tagad Linux vidē ir desmitiem tūkstošu spēlējamu mūsdienu spēļu. Ak, un vai zināji, ka [Steam Deck](https://store.steampowered.com/steamdeck/) patiesībā darbojas ar Arch!

Visi spēļu instalētāji atrodas Omarchy izvēlnes sadaļā _Instalēt > Spēles_ (`Super + Space`). Ja kādreiz vēlies kādu no tiem atcelt, izmanto _Noņemt > Spēles_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris un Heroic ir pieejami tikai x86 datoros.

## Steam

Instalē [Steam](https://store.steampowered.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Steam_.

Pēc instalēšanas Steam varēsi palaist ar `Super + Space`.

Ņem vērā, ka Steam startēšana var aizņemt 10-20 sekundes, un tas nesniegs nekādu vizuālu atgriezenisko saiti par to, ka tas ielādējas.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instalē [Epic Games Launcher](https://launcher.epicgames.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Epic Games_. Šis ir Epic pašu vietējais Linux palaidējs, kas joprojām ir priekšskatījuma stadijā, un tas pats iestata Proton, kad Windows spēlei tas pirmoreiz nepieciešams. Spēles, kas paļaujas uz anti-cheat, piemēram, Fortnite, Linux vidē vēl nedarbojas.

## RetroArch

Instalē [RetroArch](https://www.retroarch.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > RetroArch_. Tas nāk ar pilnu libretro kodolu komplektu, tāpēc ir aptvertas visas klasiskās sistēmas.

RetroArch ir pilnībā iepriekš konfigurēts ar skaisto CRT Royale šeideri tam perfektajam retro izskatam.

Lai sāktu:

1. Iemet savus BIOS failus mapē `~/Games/bios` un savus ROM mapē `~/Games/roms`.
2. Palaid RetroArch ar `Super + Space` un ieraksti `retro`.
3. Skenē mapi `~/Games/roms`, un vari sākt spēlēt.

Mīļākajai spēlei vari arī piešķirt atsevišķu ierakstu lietotņu palaidējā ar _Instalēt > Spēles > RetroArch Game Launcher_ — tas ļauj izvēlēties kodolu un ROM un no `Super + Space` uzreiz ielēkt spēlē.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instalē Xbox Cloud Gaming tīmekļa lietotni, Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Xbox Cloud Gaming_. Tā ir "tikai" tīmekļa lietotne šim pakalpojumam, taču tā ātri startējas un lieliski darbojas 1080p izšķirtspējā.

Ja tev jau ir Xbox Game Pass, šis ir pamatīgs veids, kā spēlēt Fortnite un citas spēles, kuras Linux vidē vietēji palaist nevari.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instalē mākoņspēļu pakalpojumu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > NVIDIA GeForce NOW_. Vēl viens lielisks veids, kā spēlēt spēles, kas Linux vidē vietēji nav pieejamas.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instalē Minecraft, Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Minecraft_.

Tāpat kā Steam gadījumā, ņem vērā, ka pēc pieteikšanās vai startēšanas nākamā ekrāna parādīšanās var kādu laiku aizkavēties, un gaidīšanas laikā tu nesaņemsi nekādu atgriezenisko saiti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Instalē Bluetooth Xbox kontrolieru atbalstu, Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Xbox Controllers_. Savieno kontrolierus pārī, izmantojot Bluetooth (`Super + Ctrl + B`), un tie darbosies visās tavās spēlēs. Tas tev nav vajadzīgs, ja kontrolieri vienkārši pievieno ar vadu, izmantojot USB-C kabeli.

## Moonlight (spēļu straumēšana no PC)

Instalē [Moonlight klientu](https://github.com/moonlight-stream/moonlight-qt), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Moonlight_, un varēsi straumēt spēles no Windows PC, kurā darbojas [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ja gan tavs Omarchy dators, gan attālais spēļu PC ir savienoti ar vadu, pieredze neatšķirsies no spēlēšanas uz vietas. Uzgriez izšķirtspēju līdz vietējai, iestati atsvaidzi uz 120Hz un bitu pārraides ātrumu uz maksimumu — šis ir labākais veids, kā Linux vidē spēlēt sacensību šāvējspēles, piemēram, Fortnite.

Omarchy datoru vari pārvērst arī par resursdatoru, palaižot `omarchy install service sunshine` — tas instalē Sunshine un atver Moonlight straumēšanas portus tavam LAN un Tailscale.

## Battle.net

Instalē [Battle.net](https://eu.shop.battle.net/en-us), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Battle.net_. Tas nodrošina tādas spēles kā Diablo, Starcraft un World of Warcraft kā savrupu instalāciju, kas darbojas zem GE-Proton — Steam, Lutris vai Heroic nav vajadzīgi.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows spēles)

Instalē [Lutris](https://lutris.net/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Lutris_. Lutris ir veids, kā spēlēt Windows spēles no tādiem veikaliem kā EA un Ubisoft Connect, kuriem augstāk nav sava instalētāja.

Instalēšana ir mazliet ķepīga un brīžiem izskatās, ka nekas nenotiek — vienkārši esi pacietīgs, tā darbojas fonā.

## Heroic Launcher

Instalē [Heroic Launcher](https://heroicgameslauncher.com/), Omarchy izvēlnē (`Super + Space`) atlasot _Instalēt > Spēles > Heroic Launcher_. Heroic ir atvērtā koda palaidējs spēlēm no GOG un Amazon Prime Gaming, un tas var palaist arī tavu Epic Games bibliotēku.

Tāpat kā Lutris, arī tas spēļu instalēšanas laikā var šķist lēns un ķepīgs. Dod tam laiku.
