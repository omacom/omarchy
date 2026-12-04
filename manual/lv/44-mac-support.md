# Mac atbalsts

## Omarchy Apple Silicon ierīcēm

Omarchy Apple Silicon ierīcēm ir oficiāls Omacom risinājums, kas pirmo reizi tika izlaists kopā ar Omarchy 4.5. Tas tiek instalēts blakus macOS, un, startējot Mac, jūs izvēlaties starp abām sistēmām.

Saņēmāt paziņojumu par Omarchy Mac? Dodieties uz [Pārnākšana no Omarchy Mac](#coming-from-omarchy-mac).

Tas darbojas šajos Mac datoros:

| Mac | Mikroshēmas |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 un jaunāki Mac datori vēl netiek atbalstīti. M4 atbalsts tiek testēts edge kanālā un nāks nākamais. Instalētājs pārbauda jūsu Mac, pirms tas kaut ko maina.

Jebkurā Apple Silicon Mac datorā, tostarp M4 un jaunākos, Omarchy var palaist virtuālajā mašīnā ar [Try Omarchy](https://github.com/omacom/try-omarchy).

### Kas jums nepieciešams

- macOS 15 Sequoia vai jaunāka versija un administratora konts
- Brīva vieta diskā Omarchy vajadzībām. Instalētājs iesaka lielumu un ļauj to mainīt.
- Mac dublējums, barošana un interneta savienojums. Instalēšana lejupielādē vairākus gigabaitus.

### Instalēšana

Jūs instalējat no macOS. Instalējiet Omarchy Installer ar [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Vai lejupielādējiet Omarchy Installer no [omarchy.org](https://omarchy.org/#install) un atveriet to.

Instalētājs pārbauda jūsu Mac, parāda plānu un atbrīvo vietu Omarchy, samazinot macOS nodalījumu. macOS paliek diskā, un USB disks nav nepieciešams. Kad pirmais posms ir pabeigts, tas jūs ved cauri iestatīšanas pabeigšanai macOS Recovery režīmā: izslēdziet datoru, turiet nospiestu barošanas pogu, līdz parādās "Loading startup options", izvēlieties Omarchy un izpildiet darbības.

Pirmajā startēšanās reizē Omarchy prasa paroli, kas šifrē tā disku. Atkopšanas atslēgas nav: ja aizmirstat paroli, jūsu Omarchy failus nevarēs atgūt.

Lai vēlāk pārslēgtos starp Omarchy un macOS, izslēdziet datoru, pēc tam turiet nospiestu barošanas pogu, līdz parādās startēšanas opcijas, un izvēlieties vienu no tām.

### Pārnākšana no Omarchy Mac

Omarchy Mac tagad ir daļa no Omarchy Apple Silicon ierīcēm, un tiek atbalstīts ikviens Mac, kurā tas darbojās. Jūsu pašreizējā instalācija turpina darboties, un tās sistēmas pakotnes joprojām tiek atjauninātas, taču tā vairs nesaņem Omarchy atjauninājumus. Termiņa nav un jauninājuma uz vietas nav: jūs izveidojat dublējumu, noņemat veco instalāciju, instalējat no jauna un atjaunojat datus. 2.–5. darbība notiek macOS, tāpēc atveriet šo lapu tālrunī, pirms restartējat datoru.

1. **Izveidojiet dublējumu no Omarchy, ārpus Mac.** Vecās instalācijas noņemšana to izdzēsīs, un macOS nevar nolasīt Omarchy disku. Nokopējiet savu mājas mapi uz ārēju disku vai citu datoru, tostarp SSH un GPG atslēgas, pārlūkprogrammu profilus un neiespiesto darbu. Saglabājiet savu pakotņu sarakstu ar `pacman -Qqe > ~/packages.txt`. Dublējiet arī macOS, jo gan noņemšana, gan instalēšana maina tā diska lielumu.
2. **Startējiet Mac macOS sistēmā.** Izslēdziet datoru, turiet nospiestu barošanas pogu, līdz parādās startēšanas opcijas, un izvēlieties macOS.
3. **Instalējiet Omarchy Installer**, kā parādīts sadaļā [Instalēšana](#installing).
4. **Noņemiet veco instalāciju.** Atveriet Omarchy Installer un izvēlieties Installation > Remove Omarchy. Tas parāda, ko tas dzēsīs, un atgriež vietu macOS. Ja tas neatpazīst jūsu instalāciju, tas apstājas, nemainot disku. Lūdziet palīdzību [Discord](https://discord.gg/tXFUdasqhY), nevis dzēsiet nodalījumus ar roku, jo tā var izdzēst macOS.
5. **Instalējiet Omarchy Apple Silicon ierīcēm** ar instalētāju.
6. **Atjaunojiet savus failus.** Atgrieziet iestatījumus pa daļai, nevis kopējiet visu `~/.config` pāri jaunajiem noklusējumiem, jo vecie iestatījumi tos var pārrakstīt.

### Noderīgi zināt

- M1 un M2 MacBook datoros pamodiniet datoru no miega režīma, atverot vāku vai nospiežot barošanas pogu.
- Omarchy Apple Silicon ierīcēm ir stabils kanāls tāpat kā ikvienai citai Omarchy mašīnai. Pārslēdzieties sadaļā _Update > Channel_ Omarchy izvēlnē.
- Jautājumi vai problēmas: jautājiet mūsu [Discord](https://discord.gg/tXFUdasqhY).

[Instalētāja README](https://github.com/omacom/omarchy-mac-installer#readme) aptver izlaidumu kanālus, instalētāja atjaunināšanu un Omarchy noņemšanu.

## Intel Mac datori

Vienkāršā testā mums izdevās panākt 36% veiktspējas pieaugumu 2019. gada MacBook Pro, vienkārši instalējot Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy instalēšana Mac datorā

Omarchy pašlaik atbalsta tikai to, ka tā ir **vienīgā** instalētā OS. Instalēšanas laikā disks tiks notīrīts, un MacOS vairs nebūs startējama.

Vēlāk to joprojām varēsiet atjaunot, izmantojot Internet Recovery, ja vēlaties.

Šajā daļā pieņemsim, ka jau esat izlasījis [Darba sākšana](02-getting-started.md) un jūsu USB disks ir gatavs. Ja neesat, dodieties un izdariet to tagad.

#### Secure Boot atspējošana

Lai startētu startējamo USB, kā arī OS, ir jāatspējo Apple Secure Boot. Lai to atspējotu, veiciet šādas darbības:

1. Izslēdziet Mac
2. Ieslēdziet to un _nekavējoties_ nospiediet un turiet Command-R, līdz redzat ielādes ekrānu
3. Izvēlieties savu lietotāju un ievadiet paroli, ja tiek prasīts
4. Kad esat atkopšanas ekrānā, izvēlnes joslā izvēlieties **Utilities > Startup Security Utility**
5. Ievadiet paroli, kad tiek prasīts autentificēties
6. Secure Boot opcijās izvēlieties "No Security"
7. External Boot opcijās izvēlieties "Allow booting from external or removable media"

#### Instalēšanas sākšana

1. Ievietojiet USB disku
2. Restartējiet Mac un _nekavējoties_ nospiediet un turiet Option, līdz redzat startēšanas ierīču ekrānu
3. Izvēlieties oranžo EFI Boot ierīci
4. Turpiniet ar [instalēšanu kā parasti](02-getting-started.md)

Instalētājs nosaka Mac aparatūru un automātiski piemēro nepieciešamos labojumus: Broadcom Wi-Fi draiverus un aparātprogrammatūru, FaceTime HD kameras draiveri mašīnās ar Broadcom 1570 (tā aparātprogrammatūra tiek lejupielādēta no Apple, kad Mac ir tiešsaistē, jo instalētājs darbojas bezsaistē), SPI tastatūras draiveri MacBook modeļos, kuriem tas nepieciešams, un NVMe apturēšanas labojumu tiem pašiem modeļiem.

### Zināmie ierobežojumi

Kopienas dalībnieki pastāvīgi strādā pie šo problēmu risinājumiem, tāpēc, ja tās jums sagādā grūtības, pievienojieties #omarchy-on-other mūsu [Discord](https://discord.gg/tXFUdasqhY) un noskaidrojiet, vai ir kādas aktuālas to novēršanas metodes.

#### FaceTime HD kamera

Kameras draiveris aptur mašīnu, ja tas ir ielādēts, kad Mac pārziemo, tāpēc tas vispirms tiek izlādēts. To nevar izlādēt, kamēr kādai lietotnei ir atvērta kamera, tāpēc pārziemošana tiek atcelta ar paziņojumu, kurā nosaukta lietotne: aizveriet to un pārziemojiet vēlreiz. Tas attiecas arī uz automātisku pārziemošanu kritiska akumulatora līmeņa gadījumā un uz suspend-then-hibernate, kas tiek atteikts, pirms tas tiek apturēts. Parastu apturēšanu pats draiveris atsaka, kamēr kamera ir atvērta, bez paziņojuma.

Kameras aparātprogrammatūra tiek lejupielādēta no Apple, tāpēc kamera darbojas tikai tad, kad Mac ir bijis tiešsaistē. Lejupielāde sākas startēšanās laikā un tiek mēģināta atkārtoti ik pēc 15 minūtēm, kamēr problēma ir tīkls; ja Apple fails ir mainījies, tā apstājas un gaida Omarchy atjauninājumu. Ja kamera neparādās, `journalctl -u facetimehd-firmware-fetcher` pasaka, kāpēc, `sudo systemctl restart facetimehd-firmware-fetcher` mēģina vēlreiz, un pārstartēšana ielādē draiveri, ja lejupielāde ir pabeigta, bet kameras joprojām nav.

#### Ierīces ar T1 mikroshēmu

Apple T1 mikroshēma tika ieviesta 2016. gada beigās un tika izmantota tikai pirmās paaudzes MacBook Pro modeļos ar Touch Bar.
- MacBook Pro 13 collu (2016, divi Thunderbolt 3 porti) – Modelis: A1706
- MacBook Pro 13 collu (2016, četri Thunderbolt 3 porti) – Modelis: A1708
- MacBook Pro 15 collu (2016) – Modelis: A1707

#### Zināmās problēmas

- Touch Bar nedarbojas
- Skaņa nedarbojas

#### Ierīces ar T2 mikroshēmu

Apple T2 Security Chip tika ieviesta 2017. gadā. T2 mikroshēmas ražošana tika pārtraukta līdz ar pāreju uz Apple silicon (M sērijas mikroshēmām), sākot no 2020. gada.

- iMac Pro (2017) – Modelis: A1862
- MacBook Pro 13 collu (2018, četri Thunderbolt 3 porti) – Modelis: A1989
- MacBook Pro 15 collu (2018) – Modelis: A1990
- MacBook Air (Retina, 13 collu, 2018) – Modelis: A1932
- Mac mini (2018) – Modelis: A1998
- MacBook Pro 13 collu (2019, divi Thunderbolt 3 porti) – Modelis: A2159
- MacBook Pro 13 collu (2019, četri Thunderbolt 3 porti) – Modelis: A2178
- MacBook Pro 15 collu (2019) – Modelis: A1990
- iMac (Retina 5K, 27 collu, 2020) – Modelis: A2115 (iMac20,1 un iMac20,2)
- MacBook Pro 13 collu (2020, divi Thunderbolt 3 porti) – Modelis: A2265
- MacBook Pro 15 collu (2020) – Modelis: A1990

Šajos modeļos instalētājs automātiski iestata ielāpoto `linux-t2` kodolu, T2 audio konfigurāciju, Apple Broadcom Wi-Fi/Bluetooth aparātprogrammatūru un ventilatoru vadību ar `t2fanrd`. Touch Bar darbojas ar kodolā iebūvēto Boot Camp stila atbalstu.

#### iMac Retina 5K (2017)

2017. gada 27 collu iMac nav T2 mikroshēmas, tāpēc instalētājs to iestata tāpat kā pārējos Intel Mac datorus.

- iMac (Retina 5K, 27 collu, 2017) – Modelis: A1419

#### Zināmās problēmas

- Displejs nedarbojas tā sākotnējā 5120×2880 izšķirtspējā: panelis sastāv no divām daļām, un standarta draiveris izgaismo tikai vienu
- Skaņa nedarbojas
- Spilgtuma vadībai nav nekādas ietekmes
- Miega režīms aptur mašīnu; to var atgūt tikai ar barošanas ciklu

Kopienas ielāpotājs šim modelim novērš displeja, skaņas un spilgtuma problēmas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
