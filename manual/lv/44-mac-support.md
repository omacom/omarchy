# Mac atbalsts

## Omarchy Apple Silicon ierīcēm

Omarchy Apple Silicon ierīcēm ir oficiāls Omacom risinājums, kas pirmo reizi izlaists kopā ar Omarchy 4.5. Tas tiek instalēts līdzās macOS, un, startējot Mac, jūs izvēlaties vienu no abām sistēmām.

Saņēmāt paziņojumu par Omarchy Mac? Dodieties uz [Pāreja no Omarchy Mac](#coming-from-omarchy-mac).

Tas darbojas šādos Mac datoros:

| Mac | Mikroshēmas |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 un jaunāki Mac datori vēl netiek atbalstīti. M4 atbalsts tiek testēts edge kanālā un būs nākamais. Instalētājs pārbauda jūsu Mac, pirms tas kaut ko maina.

Jebkurā Apple Silicon Mac datorā, tostarp M4 un jaunākos, varat palaist Omarchy virtuālajā mašīnā ar [Try Omarchy](https://github.com/omacom/try-omarchy).

### Kas jums nepieciešams

- macOS 15 Sequoia vai jaunāka versija un administratora konts
- Brīva vieta diskā Omarchy vajadzībām. Instalētājs iesaka lielumu un ļauj to mainīt.
- Jūsu Mac dublējums, barošana un interneta savienojums. Instalēšanas laikā tiek lejupielādēti vairāki gigabaiti.

### Instalēšana

Instalēšana notiek no macOS. Instalējiet Omarchy Installer ar [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Vai lejupielādējiet Omarchy Installer no [omarchy.org](https://omarchy.org/#install) un atveriet to.

Instalētājs pārbauda jūsu Mac, parāda plānu un atbrīvo vietu Omarchy, samazinot macOS nodalījumu. macOS paliek diskā, un USB disks nav nepieciešams. Kad pirmais posms ir pabeigts, tas soli pa solim palīdz pabeigt iestatīšanu macOS Recovery vidē: izslēdziet datoru, turiet nospiestu barošanas pogu, līdz parādās "Loading startup options", izvēlieties Omarchy un izpildiet norādītās darbības.

Pirmajā startēšanas reizē Omarchy prasa paroli, kas šifrē tā disku. Atkopšanas atslēgas nav: ja aizmirsīsiet paroli, jūsu Omarchy failus nevarēs atgūt.

Lai vēlāk pārslēgtos starp Omarchy un macOS, izslēdziet datoru, pēc tam turiet nospiestu barošanas pogu, līdz parādās startēšanas opcijas, un izvēlieties vienu no tām.

### Pāreja no Omarchy Mac

Omarchy Mac tagad ir daļa no Omarchy Apple Silicon ierīcēm, un tiek atbalstīts ikviens Mac, kurā tas darbojās. Jūsu pašreizējā instalācija turpina darboties, un tās sistēmas pakotnes joprojām tiek atjauninātas, taču tā vairs nesaņem Omarchy atjauninājumus. Termiņa nav, un atjaunināšanas uz vietas nav: jūs izveidojat dublējumu, noņemat veco instalāciju, instalējat no jauna un atjaunojat datus. 2.–5. darbība notiek macOS vidē, tāpēc atveriet šo lapu tālrunī, pirms restartējat datoru.

1. **Izveidojiet dublējumu no Omarchy ārpus Mac.** Vecās instalācijas noņemšana to izdzēš, un macOS nevar nolasīt Omarchy disku. Kopējiet savu mājas mapi uz ārējo disku vai citu datoru, tostarp SSH un GPG atslēgas, pārlūkprogrammu profilus un vēl nenosūtīto darbu. Saglabājiet savu pakotņu sarakstu ar `pacman -Qqe > ~/packages.txt`. Izveidojiet dublējumu arī macOS, jo gan noņemšana, gan instalēšana maina tās diska lielumu.
2. **Startējiet Mac macOS vidē.** Izslēdziet datoru, turiet nospiestu barošanas pogu, līdz parādās startēšanas opcijas, un izvēlieties macOS.
3. **Instalējiet Omarchy Installer**, kā parādīts sadaļā [Instalēšana](#installing).
4. **Noņemiet veco instalāciju.** Atveriet Omarchy Installer un izvēlieties Installation > Remove Omarchy. Tas parāda, ko tas dzēsīs, un atgriež vietu macOS. Ja tas neatpazīst jūsu instalāciju, tas apstājas, nemainot disku. Lūdziet palīdzību [Discord](https://discord.gg/tXFUdasqhY), nevis dzēsiet nodalījumus manuāli, jo tā var izdzēst macOS.
5. **Instalējiet Omarchy Apple Silicon ierīcēm** ar instalētāju.
6. **Atjaunojiet savus failus.** Atjaunojiet iestatījumus pa vienam, nevis kopējiet visu `~/.config` pāri jaunajiem noklusējumiem, jo vecie iestatījumi var tos pārrakstīt.

### Noderīgi zināt

- M1 un M2 MacBook datoros pamodiniet datoru no miega režīma, atverot vāku vai nospiežot barošanas pogu.
- Jautājumi vai problēmas: jautājiet mūsu [Discord](https://discord.gg/tXFUdasqhY).

[Instalētāja README](https://github.com/omacom/omarchy-mac-installer#readme) aptver izlaidumu kanālus, instalētāja atjaunināšanu un Omarchy noņemšanu.

## Intel Mac datori

Vienkāršā testā tikai ar Omarchy instalēšanu 2019. gada MacBook Pro izdevās panākt 36% veiktspējas pieaugumu.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy instalēšana Mac datorā

Omarchy pašlaik atbalsta tikai to, ka tā ir **vienīgā** instalētā OS. Instalēšanas laikā disks tiks pilnībā notīrīts, un MacOS vairs nebūs iespējams startēt.

Ja vēlaties, vēlāk to joprojām varat atjaunot, izmantojot Internet Recovery.

Šīs daļas vajadzībām pieņemsim, ka jau esat izlasījis [Darba sākšana](02-getting-started.md) un jūsu USB disks ir gatavs. Ja neesat, dariet to tagad.

#### Secure Boot atspējošana

Lai startētu no startējamā USB, kā arī startētu OS, ir jāatspējo Apple Secure Boot. Lai to atspējotu, veiciet šādas darbības:

1. Izslēdziet savu Mac
2. Ieslēdziet to un _nekavējoties_ nospiediet un turiet nospiestu Command-R, līdz parādās ielādes ekrāns
3. Atlasiet savu lietotāju un, ja tiek prasīts, ievadiet paroli
4. Kad esat atkopšanas ekrānā, izvēļņu joslā izvēlieties **Utilities > Startup Security Utility**
5. Ievadiet paroli, kad tiek prasīts autentificēties
6. Secure Boot opcijās izvēlieties "No Security"
7. External Boot opcijās izvēlieties "Allow booting from external or removable media"

#### Instalēšanas sākšana

1. Ievietojiet USB disku
2. Restartējiet savu Mac un _nekavējoties_ nospiediet un turiet nospiestu Option, līdz parādās startēšanas ierīču ekrāns
3. Atlasiet oranžo EFI Boot ierīci
4. Turpiniet ar [instalēšanu kā parasti](02-getting-started.md)

Instalētājs nosaka Mac aparatūru un automātiski piemēro nepieciešamos labojumus: Broadcom Wi-Fi draiverus un programmaparatūru, FaceTime HD kameras draiveri ierīcēs ar Broadcom 1570 (tā programmaparatūra tiek lejupielādēta no Apple, kad Mac ir tiešsaistē, jo instalētājs darbojas bezsaistē), SPI tastatūras draiveri MacBook modeļos, kuriem tas nepieciešams, un NVMe iemidzināšanas labojumu tiem pašiem modeļiem.

### Zināmie ierobežojumi

Kopienas dalībnieki pastāvīgi strādā pie šo problēmu risinājumiem, tāpēc, ja tās jums sagādā grūtības, pievienojieties #omarchy-on-other mūsu [Discord](https://discord.gg/tXFUdasqhY) un noskaidrojiet, vai ir kādas aktuālas metodes to novēršanai.

#### FaceTime HD kamera

Kameras draiveris liek ierīcei uzkārties, ja tas ir ielādēts, kad Mac pāriet hibernācijā, tāpēc tas vispirms tiek izlādēts. To nevar izlādēt, kamēr lietotne tur kameru atvērtu, tāpēc hibernācija tiek atcelta ar paziņojumu, kurā nosaukta lietotne: aizveriet to un mēģiniet hibernēt vēlreiz. Tas attiecas arī uz automātisku hibernāciju kritiska akumulatora līmeņa gadījumā un uz suspend-then-hibernate, kas tiek noraidīta pirms iemidzināšanas. Parastu iemidzināšanu pats draiveris noraida, kamēr kamera ir atvērta, bez paziņojuma.

Kameras programmaparatūra tiek lejupielādēta no Apple, tāpēc kamera darbojas tikai pēc tam, kad Mac ir bijis tiešsaistē. Lejupielāde sākas startēšanas laikā un, kamēr problēma ir tīkls, tiek atkārtota ik pēc 15 minūtēm; ja Apple fails ir mainījies, tā apstājas un gaida Omarchy atjauninājumu. Ja kamera neparādās, `journalctl -u facetimehd-firmware-fetcher` pasaka, kāpēc, `sudo systemctl restart facetimehd-firmware-fetcher` mēģina vēlreiz, un restartēšana ielādē draiveri, ja lejupielāde ir pabeigta, bet kameras joprojām nav.

#### Ierīces ar T1 mikroshēmu

Apple T1 mikroshēma tika prezentēta 2016. gada beigās un tika izmantota tikai pirmās paaudzes MacBook Pro modeļos ar Touch Bar.
- MacBook Pro 13 collu (2016, divi Thunderbolt 3 porti) – Modelis: A1706
- MacBook Pro 13 collu (2016, četri Thunderbolt 3 porti) – Modelis: A1708
- MacBook Pro 15 collu (2016) – Modelis: A1707

#### Zināmās problēmas

- Touch Bar nedarbojas
- Skaņa nedarbojas

#### Ierīces ar T2 mikroshēmu

Apple T2 Security Chip tika prezentēta 2017. gadā. T2 mikroshēmas lietošana tika pārtraukta līdz ar pāreju uz Apple silicon (M sērijas mikroshēmām), sākot ar 2020. gadu.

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

Šajos modeļos instalētājs automātiski iestata laboto `linux-t2` kodolu, T2 audio konfigurāciju, Apple Broadcom Wi-Fi/Bluetooth programmaparatūru un ventilatoru vadību ar `t2fanrd`. Touch Bar darbojas ar kodolā iebūvēto Boot Camp stila atbalstu.

#### iMac Retina 5K (2017)

2017. gada 27 collu iMac nav T2 mikroshēmas, tāpēc instalētājs to iestata tāpat kā pārējos Intel Mac datorus.

- iMac (Retina 5K, 27 collu, 2017) – Modelis: A1419

#### Zināmās problēmas

- Displejs nedarbojas tā sākotnējā 5120×2880 izšķirtspējā: panelis sastāv no divām daļām, un standarta draiveris izgaismo tikai vienu
- Skaņa nedarbojas
- Spilgtuma regulēšanai nav nekādas ietekmes
- Miega režīms liek ierīcei uzkārties; atgūt to var tikai, izslēdzot un atkal ieslēdzot barošanu

Kopienas izveidots labotājs šim modelim novērš displeja, skaņas un spilgtuma problēmas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
